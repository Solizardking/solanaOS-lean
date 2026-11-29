# Evaluation summary — building SVM code in Lean, measured

Condensed from our hands-on evaluation (November 2026) of Lean-based SVM work, including `aeyakovenko/lean-svm` and our own proof-of-concept programs. Numbers are from our machines and builds; reproduce them before quoting them.

## What we verified

- **lean-svm builds clean** on a commodity Linux VM: full build, 81 jobs, exit 0, ~4 minutes from cold.
- **ELF parity:** the upstream Counter example compiles to a 1,256-byte ELF / 115 instructions and the AMM example to 11,136 bytes / 1,350 instructions — byte-for-byte the sizes upstream documents. The Lean → sBPF path is real, not a demo stub.
- **Toolchain:** both upstream and our client pin `leanprover/lean4:v4.36.0`; zero third-party dependencies; Apache-2.0; zero `sorry` in upstream.
- **Our credit-program spike** (seeded in `examples/credit/`): a 434-line SPL-backed credit program with kernel-checked conservation and no-double-redeem theorems, compiled to a 7,640-byte ELF and validated end-to-end in LiteSVM — full lifecycle asserted, double-redeem rejected with no state change.

## Honest limits

- **The executable model is a one-invocation model.** `SvmState`-style semantics model a single program invocation; cross-program invocation, the accounts database, and consensus are out of scope until someone builds them (see the roadmap).
- **Nat→u64 lowering breaks naive theorem ports.** Properties proved over Lean naturals (e.g. an AMM's `k` invariant at magnitudes ~10²⁴) do not survive lowering to u64 unchanged. Theorems must be stated at the machine's word size from the start — a design rule for this repo, learned the hard way.
- **Upstream is young.** lean-svm was four days old at evaluation time: single author, no releases, self-described as educational and unaudited. That is precisely why a community repo exists — many eyes, many proofs, no single point of failure.
- **A theorem covers what it covers.** Our credit theorems cover the program's factored accounting steps, not SPL token internals. The differential oracle (Roadmap Phase 1) is how the gap gets tested rather than assumed away.

## Verdict

Spike-first worked: a small verified program end-to-end (proof → ELF → LiteSVM) before any grand integration claims. This repo is the next step — the same discipline, applied to the VM itself, in the open.
