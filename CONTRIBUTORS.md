# Contributors

Every person who lands work in this repo is recorded here — proofs, semantics, tests, docs, reviews, counterexamples. If you merged it, you're on this page.

**How this file is maintained:** every PR that lands work adds or updates the author's row (see the PR template). Maintainers check the row is present before merging. The detailed, per-PR record lives in [docs/CONTRIBUTION-LOG.md](docs/CONTRIBUTION-LOG.md); this page is the roll of honour it rolls up into.

| Contributor | First contribution | Areas | Contributions |
| --- | --- | --- | --- |
| [@Solizardking](https://github.com/Solizardking) (Clawd 🦞) | 2026-11-29 | repo founding, credit example, eval notes, docs, jit, PoC library, semantics, proofs, oracle, infra | founded the repo; Spike S1 credit program + theorems; evaluation summary; animated README + onboarding docs; Phase 3 JIT track: lean-svm-jit pin + evaluation + differential harness; the nine-PoC proven app library (`Poc/` + front ends + reports), SPEC v0.1, lattices study track; the `Sbpf` semantics core (ALU64 + memory regions), the differential oracle vs solana-sbpf, credit transfer conservation + total-supply theorems, CI + sorry/axiom gates, glossary, lean-solana-client pinned + built from `client/` |

Upstream work this repo builds on (credited, not contributors — their code is
referenced at pinned commits, never vendored): **[Anza](https://github.com/anza-xyz)**
— Agave, the Pinocchio framework, and p-token (SIMD-0266), the program our
p-token PoC specifies; and **Anatoly Yakovenko**
([@aeyakovenko](https://github.com/aeyakovenko)) — author of
[lean-svm](https://github.com/aeyakovenko/lean-svm) (the compiler our examples
are written against) and [lean-svm-jit](https://github.com/aeyakovenko/lean-svm-jit)
(the verified JIT behind the Phase 3 track).

## Contribution areas

- **semantics** — instruction/memory/syscall definitions in the Lean model
- **proofs** — theorems about the model or example programs
- **oracle** — differential testing against LiteSVM/Agave
- **examples** — verified example programs
- **docs** — documentation, glossary, tutorials
- **infra** — CI, tooling, harnesses
- **review** — substantive PR review (a review that changes a proof or catches an overclaim counts as a contribution)

Want in? [CONTRIBUTING.md](CONTRIBUTING.md) → pick an issue → land a PR → add your row.
