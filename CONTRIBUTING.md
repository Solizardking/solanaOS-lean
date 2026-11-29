# Contributing

Welcome. This is a working repo: semantics, proofs, and tests, reviewed like production code because people will rely on what the proofs claim.

## Setup

- Install [elan](https://github.com/leanprover/elan) and the pinned toolchain — the repo's `lean-toolchain` file selects `leanprover/lean4:v4.36.0` automatically.
- Build: `lake build`
- The zero-`sorry` check for the verified core runs in CI; locally you can grep: any `sorry` outside an explicitly-marked scratch file is a review blocker.

## What to work on

- Issues labeled `good first issue` are scoped to be finishable without deep context: one instruction family, one bounds theorem, one doc page.
- Larger work (new subsystems, model refactors) starts as an issue describing the design before code — semantics choices are hard to reverse once theorems depend on them.

## Standards

- **Zero `sorry` in the verified core.** A theorem with a hole is a claim without evidence; mark unfinished work as such, in scratch files or draft PRs.
- **Name theorems for what they state** (`redeem_preserves_conservation`, not `theorem_12`).
- **Size claims to proofs.** If a theorem covers the model's accounting steps but not SPL internals, the doc comment says so. Overclaiming is the one unforgivable sin in a verification repo.
- **Every semantic definition ships with tests** — concrete executions in Lean, and where applicable a differential case against LiteSVM.
- Keep functions small and total where the model allows; partial definitions in the verified core need a comment explaining why.

## Pull requests

- One concern per PR. Say what the change proves, changes, or documents — and what it deliberately does not.
- CI must be green: build, tests, sorry-check.
- Reviews check proofs the way audits check code: a reviewer should be able to state, from the PR alone, exactly which claim got stronger.

## How contributions are tracked

Credit here is a ledger, not a vibe:

1. **The PR template** has a "Contribution record" section — area + one-line summary. Fill it in.
2. **At merge, maintainers append your entry** to [docs/CONTRIBUTION-LOG.md](docs/CONTRIBUTION-LOG.md) (date, contributor, area, what landed, link). No entry, no merge.
3. **Your PR updates your row** in [CONTRIBUTORS.md](CONTRIBUTORS.md) — first contribution date, areas, and a running summary. New contributor? Add your row in your first PR.
4. **GitHub's contributors graph** is the automatic cross-check; if the ledger and the graph disagree, the ledger gets fixed.

What counts: semantics, proofs, oracle work, examples, docs, infra — and substantive review. A review that catches an overclaim has done more for this repo than a theorem that overstates.

## Conduct

Be direct, be kind, argue about the math. See [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
