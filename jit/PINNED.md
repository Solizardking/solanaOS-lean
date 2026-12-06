# Pinned upstream references — JIT track

The JIT track builds on Anatoly Yakovenko's Lean SVM work. This repo
**references** those repos at exact commits; it does not vendor or fork them.
`fetch.sh` (this directory) clones them into `jit/.deps/` (gitignored) and
checks out exactly the commits below. Bump a pin only with a conformance +
difftest re-run recorded in [docs/JIT-EVAL.md](../docs/JIT-EVAL.md) or a
successor note.

| Repo | Pin | Date | Why this pin |
| --- | --- | --- | --- |
| [aeyakovenko/lean-svm](https://github.com/aeyakovenko/lean-svm) | `f0de151ed2fea5da2008f1e67fd3383d6a499d3d` | 2026-12-06 | The Lean → sBPF v3 compiler our examples are written against; the credit example's stated provenance. Toolchain `leanprover/lean4:v4.36.0`, zero dependencies, Apache-2.0 (`LICENSE` in repo). Bumped 2026-12-06 from `0b534f9d` (2026-11-28; 32 commits) with the conformance + difftest re-run recorded in [docs/LEANSVM-PIN-BUMP-2026-12-06.md](../docs/LEANSVM-PIN-BUMP-2026-12-06.md). |
| [aeyakovenko/lean-svm-jit](https://github.com/aeyakovenko/lean-svm-jit) | `e87de67ea11e88ba068924e11eb03000abfa1251` | 2026-11-29 | First day of publication (7 commits, all 2026-11-29): verified sBPF v0..v3 → x86-64 JIT in Lean 4, self-compiled `libleansvm_jit.so`, zero-dependency Rust LiteSVM drop-in. Toolchain `leanprover/lean4:v4.36.0`, zero Lean dependencies. |

## Why a pinned reference + fetch script, not a submodule or a Lake dependency

- **Zero-dependency ethos.** This repo's verified core carries no third-party
  dependencies, and both upstreams are zero-dependency themselves
  (`lake-manifest.json` packages: `[]` in each). A Lake `require` on a moving
  upstream would quietly turn pin bumps into build inputs for the core; a
  submodule would do the same through the gitlink. A documented pin + fetch
  script keeps the dependency *visible and deliberate*: nothing builds against
  upstream unless a human ran `fetch.sh` and the pin in this file says which
  commit they got.
- **License hygiene.** Both upstreams are Apache-2.0. `lean-svm` carries
  the license text in-repo. `lean-svm-jit` gained its `LICENSE` file
  upstream in `f98c548`, after our pinned commit `e87de67e` — the pinned
  snapshot predates the license text (its Rust crate's `Cargo.toml`
  declares `license = "Apache-2.0"`). Referencing and building upstream in
  place is unaffected; we do not copy its code into this repo regardless —
  if vendoring ever happens, it carries the upstream `LICENSE` and
  attribution verbatim and marks vendored paths clearly. See
  [docs/JIT.md](../docs/JIT.md#license-and-attribution).
- **Churn.** Both repos are days old and moving daily. Exact-commit pins are
  how a young upstream stays a stable foundation instead of a moving target.

## Layout after `fetch.sh`

```
jit/.deps/lean-svm/       @ f0de151e  (compiler; produces the test ELFs)
jit/.deps/lean-svm-jit/   @ e87de67e  (JIT + semantics + Rust engine)
```
