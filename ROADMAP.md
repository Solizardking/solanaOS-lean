# Roadmap

The rewrite proceeds in phases. Each phase lands as code + proofs in this repo; nothing here is vapor — if it isn't merged, it isn't claimed.

## Phase 0 — Semantics skeleton

- sBPF machine state: 11 registers, program counter, memory regions (program, stack, heap, input)
- Instruction decoding: the 64-bit sBPF instruction format, opcodes classes (ALU64, ALU32, jump, load/store, syscall)
- Step function over machine state, executable in Lean
- Unit proofs for individual instruction semantics as they land

## Phase 1 — Verified differential oracle

- Generate instruction streams (random + structured) and run them through both the Lean semantics and LiteSVM
- Grade equivalence: exact state match, or a minimized counterexample checked into the repo as a regression
- This is the highest-leverage early artifact: it turns "we think the model matches Agave" into a continuously tested claim

## Phase 2 — Verified example programs

- Port small real programs to the model: counter, AMM, credit (one already seeded in `examples/credit/`)
- Prove the properties users actually care about: conservation of funds, access control, no double-redemption, invariant preservation across every instruction
- Honest scoping rule: theorems cover the model's accounting steps; SPL/Agave internals are covered by the oracle (Phase 1), not by pretending to re-prove them

## Phase 3 — JIT verification track

- Align with the verified-JIT work in `aeyakovenko/lean-svm-jit` (sBPF v0..v3 → x86-64, zero UB)
- Goal: the semantics in this repo and the JIT's source semantics provably agree, so a compiled program inherits the model's theorems

## Phase 4 — Validator integration spikes

- Verified preconfirmation: optimistic execution checked against the Lean semantics before finalization
- Differential fuzzing as a validator-side service: candidate blocks executed in both Agave and the Lean model, divergences flagged pre-vote
- Explicitly experimental — spikes report measurements, not promises

## Non-goals

- Replacing Agave. The production validator is Rust and stays Rust; this repo gives it a formal counterpart.
- Proving all of Solana at once. The model grows instruction by instruction, syscall by syscall, each with its proof.
