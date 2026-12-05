# Roadmap

The rewrite proceeds in phases. Each phase lands as code + proofs in this repo; nothing here is vapor — if it isn't merged, it isn't claimed.

## Phase 0 — Semantics skeleton

- sBPF machine state: 11 registers, program counter, memory regions (program, stack, heap, input)
- Instruction decoding: the 64-bit sBPF instruction format, opcodes classes (ALU64, ALU32, jump, load/store, syscall)
- Step function over machine state, executable in Lean
- Unit proofs for individual instruction semantics as they land
- **Landed:** ALU64 ADD/SUB/MUL/DIV/MOD with 37 unit theorems (`Sbpf/Alu64.lean`); memory regions with 15 bounds theorems (`Sbpf/Memory.lean`); straight-line programs + byte-exact encoding (`Sbpf/Program.lean`). Next: ALU32, shifts/bitwise, jumps, loads/stores over region contents

## Phase 1 — Verified differential oracle

- Generate instruction streams (random + structured) and run them through both the Lean semantics and LiteSVM
- Grade equivalence: exact state match, or a minimized counterexample checked into the repo as a regression
- This is the highest-leverage early artifact: it turns "we think the model matches Agave" into a continuously tested claim
- **Landed:** `oracle/` — Lean generators + semantics vs the `solana-sbpf` 0.13.1 interpreter (the VM inside LiteSVM/Agave), greedy minimizer, per-family equivalence table in `oracle/RESULTS.md`, run in CI on every PR. Next: LiteSVM-deployed ELFs as a second reference, faulting-pc comparison, more families

## Phase 2 — Verified example programs

- Port small real programs to the model: counter, AMM, credit (one already seeded in `examples/credit/`)
- The current worked set is the ten-app PoC library in `Poc/` (perps, x402, compressed airdrop, AMM, swap router, dark pool, attestations, tokenized equities, p-token, AMM CPI isolation) — application-level models with kernel-checked theorems, formally verified under documented assumptions, published 2026-12-01 and extended 2026-12-02; see `poc/README.md`
- Prove the properties users actually care about: conservation of funds, access control, no double-redemption, invariant preservation across every instruction
- Honest scoping rule: theorems cover the model's accounting steps; SPL/Agave internals are covered by the oracle (Phase 1), not by pretending to re-prove them

## Phase 3 — JIT verification track

Builds on Anatoly Yakovenko's `aeyakovenko/lean-svm-jit` (first published 2026-11-29; our evaluation: [docs/JIT-EVAL.md](docs/JIT-EVAL.md), track page: [docs/JIT.md](docs/JIT.md)). Upstream is the reference implementation line — a Lean-4-verified sBPF v0..v3 → x86-64 JIT (0 `sorry`, 0 custom axioms), a self-compiled zero-dependency `libleansvm_jit.so`, and a zero-dependency Rust engine that drops in for LiteSVM. This repo does not re-implement it; it pins it, tests it, and proves against it.

- **Pin + conformance:** `jit/PINNED.md` records the exact upstream commits for `lean-svm` and `lean-svm-jit`; `jit/fetch.sh` reproduces the checkouts. Upstream's conformance oracle digests (Lean JIT vs Rust JIT byte equality) are re-run here on every pin bump.
- **Differential oracle over JIT output:** `jit/difftest/` executes real programs (upstream's Counter first) through the executable semantics and through the natively executing JIT engine and compares observable results — exit code, return value, post-execution account data. A divergence is a bug in the semantics, the JIT, or the harness, and lands here as a minimized regression case.
- **Semantics agreement:** the goal is that the semantics in this repo and the JIT's source semantics (`SbpfSem.lean`) agree, so a compiled program inherits the model's theorems. That agreement is not yet a theorem. Phase 0 first slices have landed in `Sbpf/`; the JIT harness still uses upstream's `SbpfSem` as the labelled reference until the two are proved to agree.
- **Verified programs through the JIT:** Phase 2 examples (credit first) are compiled by `lean-svm` and run through the JIT under the same harness — proved in Lean, differentially tested in native code.

## Phase 4 — Validator integration spikes

- Consensus accuracy note: TowerBFT was retired on mainnet on 2026-10-21 (epoch 1064) when Alpenglow's Votor activated — votes are now off-chain, BLS-aggregated certificates (80%/60% thresholds). The Lean client's tower / vote-account model is therefore the **legacy** model, kept and labelled as such; **Votor is the successor research direction** — a formal model of its certificate aggregation is future work, not something this repo has today.

- Verified preconfirmation: optimistic execution checked against the Lean semantics before finalization
- Differential fuzzing as a validator-side service: candidate blocks executed in both Agave and the Lean model, divergences flagged pre-vote
- Explicitly experimental — spikes report measurements, not promises

## Phase 5 — Lattice & post-quantum formal-math track

A study track alongside the VM work, not part of the verified core. Anthropic's `formal-math` lattices project (published 2026-11-30) formalizes four papers on lattice problems and lattice-based cryptography in Lean 4 — the hardness results underneath the post-quantum standards (ML-KEM, ML-DSA) that chains will eventually migrate to. Track page: [docs/LATTICES.md](docs/LATTICES.md); pin record: [lattices/PINNED.md](lattices/PINNED.md).

- **Pin + reproduce:** the upstream project is pinned at an exact commit and fetched by `lattices/fetch.sh`; its own checks (`lake build`, axiom print, Comparator + `nanoda` replay) are re-run on suitable hardware and reported, never asserted.
- **Statement reading:** the trusted layer (`CryptoDefs`, `PaperDefs`, `PaperDetails`, `ConsistencyDefs`) is read closely, with plain-English restatements in the track page and a public explainer at [clawdcompute.us/math](https://clawdcompute.us/math).
- **Sized claims:** the results are asymptotic and, per upstream, not practical for ML-KEM / ML-DSA parameter sets. This track studies machine-checked hardness results; it claims nothing about the security of any deployed scheme.

## Non-goals

- Replacing Agave. The production validator is Rust and stays Rust; this repo gives it a formal counterpart.
- Proving all of Solana at once. The model grows instruction by instruction, syscall by syscall, each with its proof.
