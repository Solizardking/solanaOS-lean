# Contribution log

The permanent, append-only record of what landed and who landed it. One entry per merged PR (or direct commit, while the repo is young). Maintainers append the entry at merge time from the PR template's "Contribution record" section — no entry, no merge.

Format: `YYYY-MM-DD · @contributor · area · what landed · link`

---

- 2026-11-29 · @Solizardking · jit · Phase 3 JIT track integration of aeyakovenko/lean-svm-jit @ e87de67e (upstream author: Anatoly Yakovenko, credited in docs — integration only, no upstream code vendored): pinned references + fetch script, track page + hands-on evaluation, differential harness running lean-svm's Counter through the SbpfSem semantics and the native Rust JIT engine — recorded AGREE · https://github.com/Solizardking/solana-lean/tree/main/jit
- 2026-11-29 · @Solizardking · docs · animated README: SMIL-animated SVG hero + proof-flow assets, badges, Lean-client onboarding section (how lsc and the client were built and how they work), clawdcompute.us/lean feature tour · https://github.com/Solizardking/solana-lean#readme
- 2026-11-29 · @Solizardking · founding · repo created: README, roadmap, contributing guide, evaluation summary, Spike S1 credit example (conservation + no-double-redeem theorems, LiteSVM-validated) · initial commit

- 2026-11-30 · @Solizardking · docs · JIT license notes corrected: upstream lean-svm-jit added its Apache-2.0 LICENSE file (f98c548, after the e87de67e pin) — stale "no LICENSE / reference-only" caveat updated in docs/JIT.md, docs/JIT-EVAL.md, jit/PINNED.md · https://github.com/Solizardking/solana-lean/blob/main/docs/JIT.md
- 2026-11-30 · @Solizardking · docs · SPEC v0.1 (draft): normative model, conformance + proof bars, status table — the contract for building a conforming client · https://github.com/Solizardking/solana-lean/blob/main/SPEC.md

- 2026-12-01 · @Solizardking · proofs · the nine-PoC library published: `Poc/` modules + lakefile + `proofs/` end-to-end dark-pool corollaries — perps, x402, compressed airdrop, AMM, swap router, dark pool (91 theorems), attestations (31), RWA / tokenized equities (16), p-token specification of Anza's SIMD-0266 program (48); 196 theorems across the theorem-bearing modules, zero `sorry`, full `lake build` green, all nine demos green · https://github.com/Solizardking/solanaOS-lean/tree/main/Poc
- 2026-12-01 · @Solizardking · docs · README shine: nine-PoC showcase with theorem counts, demo results and live links; Acknowledgments section crediting Anza (Agave, Pinocchio, p-token); TowerBFT-retirement accuracy note (Alpenglow/Votor successor framing) in README + ROADMAP · https://github.com/Solizardking/solanaOS-lean#readme
- 2026-11-30 · @Solizardking · lattices · Phase 5 study track: pin anthropics/formal-math lattices @ 487d5598 (sparse-checkout fetcher, track charter, docs/LATTICES.md) — self-contained side track, never a dependency of the verified core · https://github.com/Solizardking/solanaOS-lean/tree/main/lattices

- 2026-12-02 · @Solizardking · proofs · AMM CPI-isolation slice published (tenth PoC): `Poc/AmmCpi.lean` — `transferChecked` CPI ownership isolation for the AMM, adapted from aeyakovenko/lean-svm Milestone 3 (`LeanSVM/Verify/Cpi.lean` @ f57d3edc, credited in poc/README.md §4b); 37 theorems, zero `sorry`, demo 21/21 PASS; theorem total now 233 across the theorem-bearing modules · https://github.com/Solizardking/solanaOS-lean/tree/main/Poc/AmmCpi.lean

- 2026-12-04 · @Solizardking · infra / docs · health check after PR #7: `proofs/` is a default `lake build` target (three dark-pool corollaries kernel-checked with the core); axiom audit covers `proofs` as well as `Poc` and `Sbpf`; SPEC bumped to v0.2 so the status table matches landed Phase 0/1 work; README theorem count corrected (AMM 7→6, 233→232); ROADMAP / CLIENT stale "nine-app" and "until Phase 0 lands" wording fixed · https://github.com/Solizardking/solanaOS-lean/pull/8

<!-- New entries go directly above this line, newest first. -->
