# Pinned upstream reference — Lattices track

This track studies Anthropic's `formal-math` lattices project: four papers
on lattice problems and lattice-based cryptography, formalized in Lean 4.
This repo **references** that project at an exact commit; it does not vendor
or fork it. `fetch.sh` (this directory) clones the upstream repo into
`lattices/.deps/` (gitignored), sparse-checks out the `lattices/` folder,
and checks out exactly the commit below. Bump the pin only with a re-check
of the statement inventory (file counts, `sorry` confinement, axiom print)
recorded in [docs/LATTICES.md](../docs/LATTICES.md) or a successor note.

| Repo | Pin | Date | Why this pin |
| --- | --- | --- | --- |
| [anthropics/formal-math](https://github.com/anthropics/formal-math) (`lattices/` subproject) | `487d55985d80f85f6b749248c513ec43eae38336` | 2026-11-30 | The merge of upstream PR #66 (`lattice-papers`) — the commit that published the lattices project. Toolchain `leanprover/lean4:v4.34.1`, Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`, Apache-2.0 (root `LICENSE`; the subproject carries its own `LICENSE` + `NOTICE`). |

## Why a pinned reference + fetch script, not a submodule or a Lake dependency

- **Toolchain mismatch.** Upstream pins `leanprover/lean4:v4.34.1`; this
  repo pins `leanprover/lean4:v4.36.0`. A Lake `require` would force one
  toolchain on both projects. The lattices project is a self-contained Lake
  project upstream and stays one here — built and checked on its own pins,
  in its own directory.
- **Dependency weight.** Upstream requires full Mathlib; this repo's
  verified core is zero-dependency. Keeping lattices a side project keeps
  that ethos intact: nothing in the core builds against it.
- **Upstream's own posture.** The project is published as a research
  artifact — "not maintained and not accepting contributions." A pin plus
  study notes is the honest relationship: we read it, reproduce its checks,
  and write our own material against its statements. We do not fork a
  frozen artifact and pretend it is ours.
- **License hygiene.** Apache-2.0 throughout. We copy no upstream code into
  this repo. If vendoring ever happens, it carries the upstream `LICENSE`
  and `NOTICE` verbatim and marks vendored paths clearly.

## The pin, inventoried (verified 2026-11-30)

- 4,328 `.lean` files, ~895,000 lines. The trusted statement layer is
  small: `CryptoDefs/` (the quantum word-RAM machine, ~1,000 lines),
  `PaperDefs/` (132 main theorem statements), `PaperDetails/` (190 further
  statements), `ConsistencyDefs/`. The bulk is `proof/` — the proof
  library the statements are checked against.
- `sorry` appears **only** in `Challenge/` (3 files) — by design: those
  are the statement files the Comparator tool matches `Solution/` against.
  Everywhere else: zero `sorry` (grep-verified at pin time).
- Axioms behind the compared theorems, per upstream: `propext`,
  `Classical.choice`, `Quot.sound` — nothing else.
- Full check (upstream README): `lake exe cache get && lake build`, then
  `lake env lean scripts/PrintAxioms.lean`; the fuller Comparator check
  replays the proofs in Lean's kernel and in the independent `nanoda`
  kernel. Budget real hardware: upstream reports a little over an hour on
  12 cores, 12 GB RAM, 21 GB disk for the build alone.

## Layout after `fetch.sh`

```
lattices/.deps/formal-math/lattices/   @ 487d5598  (project root for all upstream commands)
```
