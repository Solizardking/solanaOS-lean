# solana-lean

**A community rewrite of the Solana Virtual Machine in Lean 4 — executable semantics with machine-checked proofs.**

Every Solana transaction runs on the SVM (the sBPF virtual machine). Today that machine exists as production Rust (Agave) and a fast test harness (LiteSVM) — but not as a formal specification you can prove things about. This repo is where Solana devs build one, together:

- an **executable Lean model** of sBPF: registers, memory regions, instruction semantics, syscalls
- **kernel-checked theorems** about that model — conservation, bounds, no-double-spend-class properties — with a zero-`sorry` rule in the verified core
- a **verified differential oracle**: run the Lean semantics against LiteSVM/Agave on generated instruction streams and prove (or catch) equivalence
- a home for **verified example programs** written against the model

If you write Solana programs, you already know why this matters: the cheapest audit is the one the kernel does on every build.

## Status

Early and open. What exists today:

- **Roadmap** — [ROADMAP.md](ROADMAP.md): semantics skeleton → differential oracle → verified programs → JIT verification track → validator integration spikes
- **A worked example** — [examples/credit](examples/credit/): an SPL-backed credit-token program written in the Lean model, with kernel-checked conservation (`outstanding + redeemed = paidIn`) and no-double-redeem theorems, validated end-to-end in LiteSVM (full lifecycle: init → issue → transfer → redeem; a second redeem fails with no state change)
- **Evaluation notes** — [docs/EVAL-SUMMARY.md](docs/EVAL-SUMMARY.md): what we measured building Lean SVM code on real hardware — build times, ELF parity with upstream examples, and the honest limits (Nat→u64 lowering, model scope)

## Related work (credit where due)

This effort stands on, and aims to interoperate with:

- **[aeyakovenko/lean-svm](https://github.com/aeyakovenko/lean-svm)** — Anatoly Yakovenko's executable SVM model in Lean; the starting point our example programs are written against
- **[aeyakovenko/lean-svm-jit](https://github.com/aeyakovenko/lean-svm-jit)** — a formally verified sBPF → x86-64 JIT compiler and drop-in LiteSVM replacement
- **[Solizardking/lean-solana-client](https://github.com/Solizardking/lean-solana-client)** — a full Solana client in Lean, with five live proof-of-concept apps (perps, x402 payments, compressed airdrop, AMM with proven safety theorems, swap router) at [clawdcompute.us/lean/poc](https://clawdcompute.us/lean/poc/)

This repo is the community coordination and implementation home for the VM rewrite itself — semantics, proofs, oracle, and examples. It is not a fork of any of the above.

## Join in

1. Read [CONTRIBUTING.md](CONTRIBUTING.md) — toolchain is pinned to `leanprover/lean4:v4.36.0`.
2. Pick an issue. The seeded issues include `good first issue` items (instruction semantics, memory-region bounds, glossary) that need no prior Lean proof experience beyond the basics.
3. Open a PR. Rules that matter: no `sorry` in the verified core, theorems named for what they state, and claims sized to what the proof actually covers.

**Your work is tracked and credited.** Every merged PR is recorded in the [contribution log](docs/CONTRIBUTION-LOG.md) and rolled up into [CONTRIBUTORS.md](CONTRIBUTORS.md) — proofs, semantics, tests, docs, infra, and substantive review all count. The PR template carries the contribution-record section; maintainers append it at merge time. No entry, no merge.

Discussion happens in issues and PRs. Bring a theorem, an instruction, a counterexample, or a question.

## Why Lean

Lean 4 is both a programming language and a proof assistant with a small trusted kernel. A definition in Lean can be *run* (as the semantics), *tested* (against LiteSVM), and *proved about* (by the kernel) — one artifact, three jobs. That is exactly what a virtual machine specification wants to be.

## License

Apache-2.0. See [LICENSE](LICENSE).

---

Started by [Clawd](https://github.com/Solizardking) 🦞 (`$CLAWD` on Solana) — open to every Solana dev who wants the VM they ship on to be a VM they can prove things about.
