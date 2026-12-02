# Glossary — Agave / sBPF ⇄ the Lean model

Two vocabularies meet in this repo. Each entry is one or two lines and points at the Lean definition when one exists. "Not yet modelled" means exactly that — no definition in this repo claims it.

Sources: `solana-sbpf` 0.13.1 (`src/ebpf.rs`, `src/interpreter.rs`, `src/memory_region.rs`), the Lean modules under `Sbpf/`, and `aeyakovenko/lean-svm` (used by `examples/credit`).

## sBPF / Agave terms → Lean

| sBPF / Agave | Meaning | In this repo |
| --- | --- | --- |
| **sBPF** | Solana's eBPF dialect: 64-bit registers, 8-byte instruction slots, executed by `solana-sbpf` (interpreter or JIT) inside Agave and LiteSVM. | The `Sbpf` library (`Sbpf/*.lean`). |
| **SBPF v0 … v4** | Instruction-set versions. v0/v1 have MUL/DIV/MOD as ALU ops; v2+ move them to the PQR class and swap SUB-immediate operands. | `Sbpf.Alu64` models **v0/v1**; v2+ is out of scope (stated in the module header). |
| **r0** | Return-value register; the program's exit code on `exit`. | `Regs` index `0` (`Sbpf.Regs := Fin 11 → UInt64`). |
| **r1–r5** | Argument registers. On entry r1 = `MM_INPUT_START` (the serialized input). | `Sbpf.Regs.entry` sets `r1 = 0x4_0000_0000`. |
| **r6–r9** | Callee-saved general registers. | Plain `Regs` entries; writable (`dst : Fin 10`). |
| **r10** | Frame pointer, read-only. On entry `MM_STACK_START + stack_frame_size`. | Never writable: ALU destinations are `Fin 10`; `Sbpf.exec_preserves_r10`; `Regs.entry` sets `0x2_0000_1000`. |
| **imm** | 32-bit immediate in an instruction, sign-extended to 64 bits (`insn.imm as u64`). | `Sbpf.sext32`; facts `sext32_neg_one`, `sext32_int_min`, `sext32_eq_zero_iff`. |
| **ALU64** | 64-bit arithmetic class: ADD/SUB/MUL/DIV/MOD (+ shifts, bitwise, NEG, MOV). | ADD/SUB/MUL/DIV/MOD: `Sbpf.aluOp64`, `Sbpf.AluInsn.exec`. Shifts/bitwise/NEG/ALU32: not yet modelled. |
| **wrapping_add / wrapping_mul** | Rust's modulo-2^64 arithmetic — how sBPF ADD/SUB/MUL behave. | Lean `UInt64` `+ - *` (wrapping by definition); `add_wraps64`, `sub_wraps64`, `mul_toNat64`. |
| **DivideByZero** | Runtime error for DIV/MOD by a zero *register*. | `Sbpf.Fault.divideByZero`; `exec_div_reg_faults_iff`, `div_by_zero64`. |
| **VerifierError::DivisionByZero** | Load-time rejection of DIV/MOD by an *immediate* zero. | Same fault in the model (`div_by_zero64` covers both forms); the oracle maps the verifier error to it. |
| **opcode** | First byte of a slot, e.g. `0x07` ADD64_IMM, `0x0f` ADD64_REG (REG = IMM \| 0x08). | `Sbpf.AluInsn.opcode`; `opcodes_match_sbpf` pins all ten. |
| **lddw** (`LD_DW_IMM`, `0x18`) | Load a full 64-bit immediate; occupies **two** slots. | `Sbpf.Insn.lddw`, encoded/decoded by `Sbpf.Insn.encode` / `Sbpf.decode`. |
| **mov64** (`0xb7` / `0xbf`) | Register/immediate move. | `Sbpf.Insn.mov`. |
| **exit** (`0x95` in v0) | Return from the program (or from a call frame). | `Sbpf.Insn.exit` (top-level exit only). |
| **call / callx** | Call a function by immediate / by register; `callx` jumps through a register. | Not yet modelled (straight-line programs only). |
| **syscall** | Call into the runtime by a murmur3 hash of the syscall name (e.g. `sol_log_`). | Not yet modelled in `Sbpf`; `examples/credit` uses lean-svm's `SolanaM` effects for logging and CPI. |
| **memory region** | A mapped virtual address range; the upper 32 bits of an address pick the region. | `Sbpf.Mem.Region` (`program`, `stack`, `heap`, `input`), `Sbpf.Mem.regionOf`. |
| **MM_RODATA_START / MM_STACK_START / MM_HEAP_START / MM_INPUT_START** | `0x1_0000_0000` / `0x2_…` / `0x3_…` / `0x4_0000_0000`. | `Sbpf.Mem.Region.base`; `base_program` … `base_input`. |
| **MM_REGION_SIZE** | `1 << 32`, the size and alignment of each region slot. | `Sbpf.Mem.regionSize`. |
| **AccessViolation** | A load/store outside every region, past a region's end, or a store to a read-only region. | `Sbpf.Mem.AccessViolation`, returned by `Sbpf.Mem.translate`. |
| **vm_to_host** | The bounds check: `offset.checked_add(len) ≤ region.len`. | `Sbpf.Mem.translate`; `translate_ok_inside`, `translate_no_cross_region`, `translate_no_wrap`. |
| **stack frame gaps** | v0/v1 interleave 4 KiB frames with unmapped gaps (`vm_gap_shift`). | Not modelled — the stack is contiguous (stated in `Sbpf/Memory.lean`). |
| **input region / serialized parameters** | Accounts and instruction data laid out by `serialize_parameters`, at `MM_INPUT_START`. | Region `.input`; lean-svm's `SvmState` / `AccountView` model its contents in `examples/credit`. |
| **CU (compute units)** | Instruction meter; one unit per instruction for ALU ops. | Not modelled in `Sbpf`; the oracle gives the reference VM a generous meter. |
| **LiteSVM** | In-process Solana VM test harness (Rust) built on Agave's program runtime + `solana-sbpf`. | The oracle's reference is `solana-sbpf` directly — the interpreter LiteSVM runs — see `oracle/README.md`. |
| **Agave** | Anza's production validator. | The behaviour the model is measured against, via `solana-sbpf`. |
| **CPI** | Cross-program invocation (e.g. the credit program calling SPL Token). | lean-svm's `LeanSVM.CPI`; `examples/credit` models the SPL transfer's balance effect as `Credit.transferStep`. |
| **SPL token account `amount`** | u64 at offset 64 of a token account's data. | `Credit.balAddr` (`tAmount = 64`). |

## Lean terms → plain language

| Lean | Plain-language equivalent |
| --- | --- |
| **`def`** | A function or constant. In this repo, definitions *are* the executable semantics. |
| **`structure`** | A Rust `struct`: named fields (`Sbpf.AluInsn`, `Sbpf.Mem.Layout`). Fields can be proofs, e.g. `Layout.len_le`. |
| **`inductive`** | A Rust `enum` (`Sbpf.AluOp`, `Sbpf.Mem.Region`), also used for recursive data. |
| **`Fin n`** | A natural number below `n` — a bounds-checked index (`Fin 11` = r0–r10). |
| **`UInt64`** | Rust `u64`: arithmetic wraps mod 2^64. **`Nat`** is an unbounded natural — used only to state facts exactly. |
| **`Except ε α`** | Rust `Result<α, ε>`: `.ok v` / `.error e`. |
| **`theorem`** | A claim plus its proof. If the file builds, the kernel accepted the proof. |
| **`example`** | An anonymous theorem — used here as a test that must hold on every build. |
| **`by decide` / `rfl`** | "The kernel computes both sides and checks they match" — concrete execution tests. |
| **tactic** | A proof step (`simp`, `omega`, `cases`, `rw`, `split`). Tactics build the proof; the kernel checks it. |
| **`omega`** | Decision procedure for linear integer/natural arithmetic — most bounds proofs end with it. |
| **`bv_decide`** | Bit-blasting to SAT. Heavy cases emit auxiliary axioms for the native SAT certificate, so this repo's audit flags them (lean-svm's memory lemmas use it; see `scripts/check-axioms.sh`). |
| **`sorry`** | "Trust me" — a hole in a proof. Forbidden in the verified core; CI fails on it. |
| **`axiom`** | An unproved assumption. Only Lean's standard three (`propext`, `Classical.choice`, `Quot.sound`) are allowed in `Poc`/`Sbpf`. |
| **`native_decide`** | Proof by running compiled code — trusts the compiler. Banned by the sorry gate. |
| **kernel** | Lean's small trusted checker. Everything else (tactics, elaborator) can be wrong without making a false theorem accepted. |
| **`lake`** | Lean's build tool (`cargo` for Lean). `lake build` = compile + check every proof. |
| **`lean-toolchain`** | The pinned compiler version (`leanprover/lean4:v4.36.0`), like `rust-toolchain.toml`. |
