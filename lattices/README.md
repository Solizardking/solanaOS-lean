# The Lattices track

A study track, not part of the verified core: Anthropic's
[`formal-math`](https://github.com/anthropics/formal-math) lattices project —
four papers on lattice problems and lattice-based cryptography, with every
main theorem formalized in Lean 4 — pinned, reproduced, and read closely
from this repo. Start with [PINNED.md](PINNED.md) (the exact upstream
commit and why we reference rather than vendor), then
[docs/LATTICES.md](../docs/LATTICES.md) (the track page: what upstream is,
what this repo adds, how to run the checks).

## The four papers, in plain English

| # | Paper | What it shows |
| --- | --- | --- |
| 1 | Galactic quasi-polynomial quantum algorithms for integral and module lattices | Quantum programs that solve certain lattice problems — including search Module-LWE — in quasi-polynomial time. "Galactic": asymptotically fast, not practical. |
| 2 | Approximate search SVP reduces to SIS and SIVP and, quantumly, to LWE and GapSVP | The classic hard problems of lattice crypto are connected by reductions — hardness flows between them. |
| 3 | A converse of the dual attack, and a quantum equivalence of SIVP and LWE at small noise rates | Two attack/equivalence results that tighten the map at small noise. |
| 4 | Public-key encryption from GapSVP within Õ(n), classically | A classical construction of public-key encryption whose security reduces to GapSVP, and adaptively to decision LWE. |

Per the upstream README, the results were discovered by an internal
research Claude model and the formalization was written by AI models. The
Lean project states 132 main theorems (`PaperDefs/`), 190 further
statements (`PaperDetails/`), and 63 theorems about the quantum word-RAM
machine the algorithms are programs of (`CryptoDefs/`, `Challenge/`).

## Why a Solana VM repo carries a lattice track

Blockchains run on signatures, and today's signatures (Ed25519 included)
are not post-quantum. The NIST post-quantum standards that would replace
them — ML-KEM, ML-DSA — are lattice-based: their security rests on exactly
the problems these papers study (SVP, LWE, SIS, GapSVP). When the hardness
map of lattice problems moves, the migration map for every chain moves
with it.

This project is also the same discipline this repo applies to the SVM —
statements first, proofs checked by the kernel, claims sized to what the
proof covers — pointed at research mathematics instead of a virtual
machine. Its proofs are checked twice over: by Lean's kernel, and by
replay in the independent `nanoda` kernel via the Comparator tool. That is
the standard worth learning from.

## What we do here

1. **Pin + reproduce.** `fetch.sh` materializes the pinned upstream;
   on suitable hardware we re-run upstream's own checks (`lake build`,
   `PrintAxioms`, Comparator) and record the outcome in
   [docs/LATTICES.md](../docs/LATTICES.md).
2. **Read the statements.** The trusted layer is small enough to actually
   read: `CryptoDefs/`, `PaperDefs/`, `PaperDetails/`,
   `ConsistencyDefs/`. Notes and plain-English restatements land in the
   track page; the public explainer lives at
   [clawdcompute.us/math](https://clawdcompute.us/math).
3. **Track the pin deliberately.** Upstream is a frozen research
   artifact; if it moves, a pin bump is a reviewed event, not an update.

## Honest limits

- The algorithms are **asymptotic results**. Upstream says it plainly:
  they are *not practical for the parameter sets of ML-KEM and ML-DSA*.
  Nothing here breaks deployed post-quantum cryptography, and this track
  claims nothing about the security of any live scheme.
- The project pins its own toolchain (`v4.34.1`) and full Mathlib; it is
  never built as part of this repo's core, and its checks need real
  hardware (upstream: >1 hour on 12 cores, 12 GB RAM, 21 GB disk for the
  build alone).
- What a reader has to trust is what upstream lists: the statements and
  the definitions they use, the `Challenge/` files, the configuration,
  and the checkers. Whether the Lean statements say what the papers say
  is, as upstream puts it, for the reader to judge — reading them is the
  work of this track.

## Status

- 2026-11-30 — track opened; upstream pinned at `487d5598` (the
  publication merge). Statement inventory verified at pin time (see
  [PINNED.md](PINNED.md)). Full build/Comparator reproduction is pending
  suitable hardware and will be recorded in
  [docs/LATTICES.md](../docs/LATTICES.md) when it runs.
