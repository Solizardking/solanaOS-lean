//! jit-difftest (Rust side) — differential harness for the JIT track.
//!
//! Loads an sBPF ELF (upstream lean-svm's Counter), then:
//!   1. compiles it with the Rust JIT (`compile_program`) and prints the
//!      size/FNV-1a digest of the emitted x86-64 bytes (the Lean side
//!      prints the same digest for the Lean JIT — byte equality is the
//!      upstream Lean↔Rust conformance claim, reproduced here);
//!   2. executes it natively through the zero-dependency `SvmEngine`
//!      (Eager JIT mode) on the same scenario the Lean semantics runs:
//!      a Counter account holding 41, instruction = Increment (op 1).
//!      Prints the observable result: success/error and the counter
//!      account's post-state.
//!
//! The engine serializes the account input itself (`serialize_parameters`);
//! the Lean side builds the identical buffer byte-for-byte by hand.

use lean_svm_jit::jit::compile_program;
use lean_svm_jit::memory::{InvokeAccount, RuntimeAccount};
use lean_svm_jit::runtime::SvmEngine;
use lean_svm_jit::sbpf::{parse_elf, verify_program};
use lean_svm_jit::JitMode;

/// FNV-1a 64-bit digest — the same fingerprint upstream's Lean conformance
/// oracle (`LeanSvmJit.Conformance.fnv1a64`) computes.
fn fnv1a64(bs: &[u8]) -> u64 {
    let mut h: u64 = 0xcbf29ce484222325;
    for &b in bs {
        h = (h ^ b as u64).wrapping_mul(0x100000001b3);
    }
    h
}

fn main() {
    let path = std::env::args().nth(1).expect("usage: jit-difftest-rust <program.so>");
    let bytes = std::fs::read(&path).expect("read program ELF");

    // (1) JIT compile digest
    let elf = parse_elf(&bytes).expect("parse_elf");
    let prog = verify_program(elf.version, &elf.text, elf.entry_pc).expect("verify_program");
    let asm = compile_program(&prog);
    println!(
        "eager_bytes={} eager_fnv={:016x}",
        asm.bytes.len(),
        fnv1a64(&asm.bytes)
    );

    // (2) Native JIT execution: Counter account holds 41, Increment (op 1)
    let prog_id = [0xC0u8; 32];
    let mut engine = SvmEngine::new().with_jit_mode(JitMode::Eager);
    engine.add_program_bytes(prog_id, &bytes).expect("add_program_bytes");
    let mut accounts = [InvokeAccount {
        key: [0xACu8; 32],
        is_signer: false,
        is_writable: true,
        account: RuntimeAccount {
            lamports: 1_000_000,
            data: 41u64.to_le_bytes().to_vec(),
            owner: prog_id,
            executable: false,
            rent_epoch: 0,
        },
    }];
    let mut cu: i64 = 200_000;
    let mut logs: Vec<String> = Vec::new();
    let mut ret: ([u8; 32], Vec<u8>) = ([0u8; 32], Vec::new());
    match engine.invoke_instruction(&prog_id, &[1u8], &mut accounts, &mut cu, &mut logs, &mut ret, 1) {
        Ok(()) => {
            let d = &accounts[0].account.data;
            let counter = u64::from_le_bytes(d[..8].try_into().unwrap());
            println!("jit_result=ok jit_counter={counter}");
        }
        Err(e) => {
            println!("jit_result=err jit_error={e:?}");
            std::process::exit(3);
        }
    }
}
