//! sbpf-diff — differential oracle, Rust side (solana-lean issue #3).
//!
//! Reads case lines produced by `sbpf-oracle gen` (Lean):
//!     family <TAB> bytecode-hex <TAB> expected-outcome
//! runs each bytecode in the solana-sbpf 0.13.1 interpreter (SBPF v0), and
//! compares the observable outcome — r0..r9 on exit, or the fault kind —
//! with the Lean semantics' expected outcome. On divergence it minimizes the
//! stream (greedy slot deletion, re-asking the Lean side via
//! `sbpf-oracle eval HEX` for every candidate) and writes the smallest
//! reproducer to the regressions directory.
//!
//! usage: sbpf-diff <path-to-sbpf-oracle> <regressions-dir> < cases.tsv
//! Prints a per-family equivalence table (markdown) and exits 1 on any
//! divergence.

use std::collections::BTreeMap;
use std::io::{BufRead, Write};
use std::process::Command;
use std::sync::Arc;

use solana_sbpf::{
    aligned_memory::AlignedMemory,
    ebpf,
    elf::Executable,
    error::EbpfError,
    interpreter::Interpreter,
    memory_region::{MemoryMapping, MemoryRegion},
    program::{BuiltinProgram, FunctionRegistry, SBPFVersion},
    verifier::{RequisiteVerifier, VerifierError},
    vm::{ContextObject, EbpfVm},
};

/// Minimal instruction meter (generous budget; streams are straight-line).
struct Meter {
    remaining: u64,
}
impl ContextObject for Meter {
    fn consume(&mut self, amount: u64) {
        self.remaining = self.remaining.saturating_sub(amount);
    }
    fn get_remaining(&self) -> u64 {
        self.remaining
    }
}

fn render_regs(regs: &[u64]) -> String {
    let parts: Vec<String> = regs.iter().map(|r| format!("{:016x}", r)).collect();
    format!("ok:{}", parts.join(","))
}

/// Run one bytecode string in solana-sbpf; render its outcome in the same
/// vocabulary as `Sbpf.Outcome.render`.
fn run_sbpf(text: &[u8]) -> String {
    let loader = Arc::new(BuiltinProgram::<Meter>::new_mock());
    let executable = match Executable::<Meter>::from_text_bytes(
        text,
        loader.clone(),
        SBPFVersion::V0,
        FunctionRegistry::default(),
    ) {
        Ok(e) => e,
        Err(e) => return format!("load-error:{e:?}"),
    };
    // The verifier is part of the semantics: DIV/MOD by an immediate zero is
    // rejected before execution (VerifierError::DivisionByZero).
    if let Err(e) = executable.verify::<RequisiteVerifier>() {
        return match e {
            EbpfError::VerifierError(VerifierError::DivisionByZero(_)) => "fault:divzero".to_string(),
            other => format!("verify-error:{other:?}"),
        };
    }
    let mut meter = Meter { remaining: 1_000_000 };
    let sbpf_version = executable.get_sbpf_version();
    let mut stack =
        AlignedMemory::<{ ebpf::HOST_ALIGN }>::zero_filled(executable.get_config().stack_size());
    let stack_len = stack.len();
    let mut heap = AlignedMemory::<{ ebpf::HOST_ALIGN }>::with_capacity(0);
    let mut input: Vec<u8> = vec![0u8; 64];
    let regions: Vec<MemoryRegion> = vec![
        executable.get_ro_region(),
        MemoryRegion::new_writable(stack.as_slice_mut(), ebpf::MM_STACK_START),
        MemoryRegion::new_writable(heap.as_slice_mut(), ebpf::MM_HEAP_START),
        MemoryRegion::new_writable(&mut input, ebpf::MM_INPUT_START),
    ];
    let mapping = match MemoryMapping::new(regions, executable.get_config(), sbpf_version) {
        Ok(m) => m,
        Err(e) => return format!("mapping-error:{e:?}"),
    };
    let mut vm = EbpfVm::new(loader, sbpf_version, &mut meter, mapping, stack_len);
    // Mirror EbpfVm::execute_program's prologue (we drive the interpreter
    // ourselves so that r0..r9 stay observable after exit).
    vm.registers[11] = executable.get_entrypoint_instruction_offset() as u64;
    vm.previous_instruction_meter = vm.context_object_pointer.get_remaining();
    vm.due_insn_count = 0;
    vm.program_result = solana_sbpf::error::ProgramResult::Ok(0);
    let init = vm.registers;
    // Drive the interpreter directly so that all of r0..r9 are observable
    // after `exit` (execute_program copies back only r0..r5).
    let regs = {
        let mut interp = Interpreter::new(&mut vm, &executable, init);
        while interp.step() {}
        interp.reg
    };
    match &vm.program_result {
        solana_sbpf::error::ProgramResult::Ok(_) => render_regs(&regs[0..10]),
        solana_sbpf::error::ProgramResult::Err(EbpfError::DivideByZero) => {
            "fault:divzero".to_string()
        }
        solana_sbpf::error::ProgramResult::Err(e) => format!("error:{e:?}"),
    }
}

fn hex_decode(s: &str) -> Option<Vec<u8>> {
    if s.len() % 2 != 0 {
        return None;
    }
    (0..s.len())
        .step_by(2)
        .map(|i| u8::from_str_radix(&s[i..i + 2], 16).ok())
        .collect()
}

fn hex_encode(b: &[u8]) -> String {
    b.iter().map(|x| format!("{:02x}", x)).collect()
}

fn lean_eval(oracle: &str, text: &[u8]) -> Option<String> {
    let out = Command::new(oracle).arg("eval").arg(hex_encode(text)).output().ok()?;
    if !out.status.success() {
        return None;
    }
    Some(String::from_utf8_lossy(&out.stdout).trim().to_string())
}

/// Split bytecode into instructions (lddw = two slots).
fn split_insns(text: &[u8]) -> Vec<Vec<u8>> {
    let mut out = Vec::new();
    let mut i = 0;
    while i + 8 <= text.len() {
        let w = if text[i] == 0x18 { 16 } else { 8 };
        let end = (i + w).min(text.len());
        out.push(text[i..end].to_vec());
        i = end;
    }
    out
}

/// Greedy delta-debugging: drop one instruction at a time (never the final
/// exit) while the Lean and solana-sbpf outcomes still disagree.
fn minimize(oracle: &str, text: &[u8]) -> Vec<u8> {
    let mut insns = split_insns(text);
    let mut changed = true;
    while changed {
        changed = false;
        let mut k = 0;
        while k + 1 < insns.len() {
            let mut cand = insns.clone();
            cand.remove(k);
            let bytes: Vec<u8> = cand.concat();
            let rust = run_sbpf(&bytes);
            if let Some(lean) = lean_eval(oracle, &bytes) {
                if lean != rust {
                    insns = cand;
                    changed = true;
                    continue;
                }
            }
            k += 1;
        }
    }
    insns.concat()
}

/// Minimize and record at most this many divergences per run.
const MAX_REGRESSIONS: u64 = 25;

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.len() < 3 {
        eprintln!("usage: sbpf-diff <sbpf-oracle> <regressions-dir> < cases.tsv");
        std::process::exit(2);
    }
    let oracle = &args[1];
    let regdir = std::path::Path::new(&args[2]);
    let mut tally: BTreeMap<String, (u64, u64)> = BTreeMap::new();
    let mut divergences = 0u64;
    let stdin = std::io::stdin();
    for line in stdin.lock().lines() {
        let line = line.expect("read stdin");
        let cols: Vec<&str> = line.split('\t').collect();
        if cols.len() != 3 {
            continue;
        }
        let (family, hex, expected) = (cols[0], cols[1], cols[2]);
        let text = hex_decode(hex).expect("bytecode hex");
        let got = run_sbpf(&text);
        let entry = tally.entry(family.to_string()).or_insert((0, 0));
        entry.1 += 1;
        if got == expected {
            entry.0 += 1;
        } else {
            divergences += 1;
            if divergences > MAX_REGRESSIONS {
                continue;
            }
            let small = minimize(oracle, &text);
            std::fs::create_dir_all(regdir).expect("mkdir regressions");
            let path = regdir.join(format!("{family}-{divergences:04}.txt"));
            let mut f = std::fs::File::create(&path).expect("create regression");
            writeln!(
                f,
                "family: {family}\noriginal: {hex}\nminimized: {}\nlean: {}\nsolana-sbpf: {}",
                hex_encode(&small),
                lean_eval(oracle, &small).unwrap_or_default(),
                run_sbpf(&small)
            )
            .unwrap();
            eprintln!("DIVERGENCE {family}: wrote {}", path.display());
        }
    }
    println!("| family | cases | equal | equivalence |");
    println!("| --- | ---: | ---: | ---: |");
    let (mut te, mut tn) = (0u64, 0u64);
    for (fam, (eq, n)) in &tally {
        te += eq;
        tn += n;
        println!("| {fam} | {n} | {eq} | {:.2}% |", 100.0 * (*eq as f64) / (*n as f64));
    }
    if tn > 0 {
        println!(
            "| **total** | {tn} | {te} | {:.2}% |",
            100.0 * (te as f64) / (tn as f64)
        );
    }
    if divergences > 0 {
        eprintln!("{divergences} divergence(s); first {} minimized into {}", divergences.min(MAX_REGRESSIONS), regdir.display());
        std::process::exit(1);
    }
}
