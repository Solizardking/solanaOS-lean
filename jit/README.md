# JIT track — working directory

Phase 3 of the [roadmap](../ROADMAP.md), built on Anatoly Yakovenko's
[`lean-svm-jit`](https://github.com/aeyakovenko/lean-svm-jit). Start with
[docs/JIT.md](../docs/JIT.md) (what upstream built, what we add) and
[docs/JIT-EVAL.md](../docs/JIT-EVAL.md) (our hands-on evaluation).

- `PINNED.md` — the exact upstream commits this track builds on, and why we
  pin + fetch instead of vendoring or taking a dependency.
- `fetch.sh` — clone the pinned upstreams into `.deps/` (gitignored).
- `difftest/` — the differential harness: semantics vs natively-executing
  JIT on real programs, with recorded results.
- `collaboration-draft.md` — a draft note for upstream (not posted).
