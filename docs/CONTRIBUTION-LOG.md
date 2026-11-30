# Contribution log

The permanent, append-only record of what landed and who landed it. One entry per merged PR (or direct commit, while the repo is young). Maintainers append the entry at merge time from the PR template's "Contribution record" section — no entry, no merge.

Format: `YYYY-MM-DD · @contributor · area · what landed · link`

---

- 2026-11-29 · @Solizardking · jit · Phase 3 JIT track integration of aeyakovenko/lean-svm-jit @ e87de67e (upstream author: Anatoly Yakovenko, credited in docs — integration only, no upstream code vendored): pinned references + fetch script, track page + hands-on evaluation, differential harness running lean-svm's Counter through the SbpfSem semantics and the native Rust JIT engine — recorded AGREE · https://github.com/Solizardking/solana-lean/tree/main/jit
- 2026-11-29 · @Solizardking · docs · animated README: SMIL-animated SVG hero + proof-flow assets, badges, Lean-client onboarding section (how lsc and the client were built and how they work), clawdcompute.us/lean feature tour · https://github.com/Solizardking/solana-lean#readme
- 2026-11-29 · @Solizardking · founding · repo created: README, roadmap, contributing guide, evaluation summary, Spike S1 credit example (conservation + no-double-redeem theorems, LiteSVM-validated) · initial commit

- 2026-11-30 · @Solizardking · docs · JIT license notes corrected: upstream lean-svm-jit added its Apache-2.0 LICENSE file (f98c548, after the e87de67e pin) — stale "no LICENSE / reference-only" caveat updated in docs/JIT.md, docs/JIT-EVAL.md, jit/PINNED.md · https://github.com/Solizardking/solana-lean/blob/main/docs/JIT.md
- 2026-11-30 · @Solizardking · docs · SPEC v0.1 (draft): normative model, conformance + proof bars, status table — the contract for building a conforming client · https://github.com/Solizardking/solana-lean/blob/main/SPEC.md

<!-- New entries go directly above this line, newest first. -->
