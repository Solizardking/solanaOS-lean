# Pinned upstream references — JIT track

The JIT track builds on Anatoly Yakovenko's Lean SVM work. This repo
**references** those repos at exact commits; it does not vendor or fork them.
`fetch.sh` (this directory) clones them into `jit/.deps/` (gitignored) and
checks out exactly the commits below. Bump a pin only with a conformance +
difftest re-run recorded in [docs/JIT-EVAL.md](../docs/JIT-EVAL.md) or a
successor note.

| Repo | Pin | Date | Why this pin |
| --- | --- | --- | --- |
| [aeyakovenko/lean-svm](https://github.com/aeyakovenko/lean-svm) | `0b534f9df7dbb53c39579a1c89f827b26ae20e42` | 2026-11-28 | The Lean → sBPF v3 compiler our examples are written against; the credit example's stated provenance. Toolchain `leanprover/lean4:v4.36.0`, zero dependencies, Apache-2.0 (`LICENSE` in repo). |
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
- **License hygiene.** `lean-svm` is Apache-2.0 with the license text in-repo.
  `lean-svm-jit` currently has **no `LICENSE` file** (its Rust crate's
  `Cargo.toml` declares `license = "Apache-2.0"`, but the Lean sources carry
  no license text). Referencing and building upstream in place is unaffected;
  copying its code into this repo is not something we do until the license
  text lands upstream. See [docs/JIT.md](../docs/JIT.md#license-and-attribution).
- **Churn.** Both repos are days old and moving daily. Exact-commit pins are
  how a young upstream stays a stable foundation instead of a moving target.

## Layout after `fetch.sh`

```
jit/.deps/lean-svm/       @ 0b534f9d  (compiler; produces the test ELFs)
jit/.deps/lean-svm-jit/   @ e87de67e  (JIT + semantics + Rust engine)
```
