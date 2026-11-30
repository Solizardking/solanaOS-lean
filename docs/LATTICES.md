# The Lattices track — building on `anthropics/formal-math`

On 2026-11-30 Anthropic published
[`formal-math`](https://github.com/anthropics/formal-math), a set of
machine-checked Lean 4 formalizations. Its `lattices/` subproject
formalizes four papers on lattice problems and lattice-based cryptography
— results, per the upstream README, discovered by an internal research
Claude model, with the formalization written by AI models.

This repo's Phase 5 track pins that project at an exact commit
([lattices/PINNED.md](../lattices/PINNED.md)), reproduces its checks, and
studies its statements. It is a study track: nothing here is part of the
verified SVM core, and the upstream project is referenced, never vendored
or forked.

## What the lattices project is

A self-contained Lake project (toolchain `leanprover/lean4:v4.34.1`,
Mathlib pinned at `d13f23b7`) holding:

- **The statements.** 132 main theorems of the four papers in
  `PaperDefs/`, 190 further statements in `PaperDetails/`, stated under
  their printed numbers, assuming no conjecture and no published theorem —
  the cited results the proofs use are formalized too.
- **The machine.** Algorithms are programs of a quantum word RAM, defined
  in about 1,000 lines in `CryptoDefs/`; the machine defines the standard
  P, BPP, PSPACE and BQP, and time is the number of its steps.
- **The proofs.** A proof library under `proof/` showing, among other
  things, that explicit programs execute the printed algorithms.
- **The check.** `Challenge/` restates the theorems with `sorry` in place
  of proofs — the only `sorry` in the project — and the
  [Comparator](https://github.com/leanprover/comparator) tool verifies
  that `Solution/` proves exactly those statements, from the axioms
  `propext`, `Classical.choice` and `Quot.sound` alone, replaying the
  proofs in Lean's kernel and in the independent `nanoda` kernel.

A good entry point is `PaperDefs/P01/Cases.lean`, which states eight
results on paper 1 in a few lines each.

## What this repo adds (the contribution lane)

- **A deliberate pin.** `lattices/fetch.sh` materializes upstream at the
  pinned commit with the statement inventory verified (file counts,
  `sorry` confined to `Challenge/`, axiom list) — see
  [lattices/PINNED.md](../lattices/PINNED.md).
- **Reproduction reports.** Upstream's checks re-run on hardware that can
  hold them, with the outcome recorded here — timings, axiom prints,
  Comparator verdicts — rather than asserted.
- **Reading notes.** Plain-English restatements of the trusted statement
  layer (`CryptoDefs/`, `PaperDefs/`, `PaperDetails/`,
  `ConsistencyDefs/`), and a public explainer aimed at the Solana
  community at [clawdcompute.us/math](https://clawdcompute.us/math):
  what lattices are, why ML-KEM and ML-DSA rest on them, and what
  machine-checked hardness results do and do not mean.

## Build and run it

```sh
# fetch the pinned upstream into lattices/.deps/ (gitignored)
lattices/fetch.sh

# upstream's own checks, from the project root — budget real hardware:
# a little over an hour on 12 cores, 12 GB RAM, 21 GB disk (upstream README)
cd lattices/.deps/formal-math/lattices
lake exe cache get
lake build
lake env lean scripts/PrintAxioms.lean

# the fuller check (Linux): Comparator + nanoda kernel replay
bash ../.github/scripts/comparator-check.sh
```

Reproduction status: **not yet run** from this repo. The pin-time
inventory (statement counts, `sorry` confinement) is verified; the full
build and Comparator runs are pending suitable hardware and will be
recorded here when they happen.

## License and attribution

Upstream is Apache-2.0 (root `LICENSE` of `anthropics/formal-math`; the
`lattices/` subproject carries its own `LICENSE` and `NOTICE`, and the
four papers under `papers/` are included under the same license). This
repo copies no upstream code: the track is a pin, a fetch script, and our
own notes. The papers, the results, and the formalization are Anthropic's
work, and are credited as such wherever this repo describes them.
