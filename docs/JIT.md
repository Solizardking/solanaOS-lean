# The JIT track — building on `aeyakovenko/lean-svm-jit`

Phase 3 of the [roadmap](../ROADMAP.md) is the JIT verification track. It does
not start from a blank page: it starts from Anatoly Yakovenko's
[`lean-svm-jit`](https://github.com/aeyakovenko/lean-svm-jit), published
2026-11-29, and this repo's job is to stand next to it — semantics, differential
testing, and verified programs — not to rebuild it.

Credit where due: everything in this track that executes fast exists because
[`aeyakovenko/lean-svm`](https://github.com/aeyakovenko/lean-svm) (the
Lean → sBPF compiler our examples are written against) and
[`aeyakovenko/lean-svm-jit`](https://github.com/aeyakovenko/lean-svm-jit) (the
verified sBPF → x86-64 JIT) exist. This page describes what upstream built,
what we pin, and what this repo adds.

## What `lean-svm-jit` is

Pinned at commit
[`e87de67ea11e88ba068924e11eb03000abfa1251`](https://github.com/aeyakovenko/lean-svm-jit/commit/e87de67ea11e88ba068924e11eb03000abfa1251)
(2026-11-29; see [JIT-EVAL.md](JIT-EVAL.md) for our hands-on evaluation and
[`jit/PINNED.md`](../jit/PINNED.md) for the pin record):

- A **sBPF v0..v3 → x86-64 JIT compiler written and verified in Lean 4**
  (~8,200 lines of Lean): an sBPF ISA + static verifier (`Sbpf.lean`), an
  executable operational semantics (`SbpfSem.lean`), a canonical 77-instruction
  x86-64 subset with encoder/decoder (`X64.lean`), the JIT itself (`Jit.lean`),
  and proof files covering encoder roundtrip, `#UD`/`#DE`/`#GP`/`#SS`-freedom,
  CU-metered termination, ALU/branch refinement, IX/CPI runtime boundaries, and
  constant-memory-per-transaction — 0 `sorry`, 0 custom axioms, 0 external Lean
  dependencies, toolchain `leanprover/lean4:v4.36.0` (the same pin as this
  repo).
- A **self-compilation path**: the JIT, ELF loader, verifier, and a LiteSVM C
  ABI are emitted directly from Lean into a standalone zero-dependency `-fPIC`
  x86-64 ELF64 shared library (`libleansvm_jit.so`, ~25 KB, no `DT_NEEDED`).
- A **zero-dependency Rust engine** (`crates/lean-svm-jit`, ~10,400 lines): the
  same JIT plus a runtime that is a drop-in `LiteSVM` replacement, with
  differential fuzzing against real `litesvm 0.18.2` and head-to-head
  benchmarks against Agave's `solana-sbpf 0.26.0` (upstream numbers, measured
  on GitHub Actions x86-64; see upstream's `BENCHMARKS.md`).

Input: compiled sBPF ELF programs (e.g. the `.so` files `lean-svm` emits).
Output: native x86-64 machine code, executed in a W^X arena with inline
four-region guest bounds checks.

## What this repo adds (the contribution lane)

1. **Semantics agreement.** Our Phase 0 executable sBPF semantics and the JIT's
   source semantics (`SbpfSem.lean`) must provably agree; where they differ,
   the difference is a bug in one of them and gets filed as such. Until our
   semantics land, the differential harness below uses upstream's own
   semantics as the reference — labelled as such, never passed off as ours.
2. **A differential oracle over JIT output.** [`jit/difftest/`](../jit/difftest/)
   runs real programs (starting with upstream's Counter, compiled by
   `lean-svm`) through the Lean semantics and through the natively executing
   Rust JIT engine, and compares observable results — exit code, return value,
   and post-execution account data. Divergences become minimized regression
   cases in this repo.
3. **Verified programs through the JIT.** The example programs of Phase 2
   (credit is seeded in [`examples/credit/`](../examples/credit/)) get compiled
   by `lean-svm` and run through the JIT under the same harness, so a program
   whose accounting theorems are proved in Lean is also the program whose
   native execution is differentially tested.

## Build and run it

Upstream builds standalone — this repo does not vendor it (see the license
note below):

```bash
# fetch the pinned upstreams into jit/.deps/ (gitignored)
jit/fetch.sh

# upstream's own build + proof check
cd jit/.deps/lean-svm-jit && lake build

# compile a program with lean-svm, then inspect it with the JIT's
# conformance oracle (parse + verify + eager/on-the-fly compile digests)
cd jit/.deps/lean-svm
lake exe lean-svm build Examples.Counter Examples.Counter.entrypoint -o build/counter.so
../lean-svm-jit/.lake/build/bin/lean-svm-jit-conformance --elf build/counter.so

# this repo's differential harness (semantics vs native JIT execution)
jit/difftest/run.sh
```

## License and attribution

`lean-svm` ships the Apache-2.0 license text and is used under it.
`lean-svm-jit` is likewise Apache-2.0: upstream added the `LICENSE` file in
`f98c548`, after our pinned commit `e87de67e` — the pinned snapshot itself
predates the license text (its Rust crate's `Cargo.toml` already declared
`license = "Apache-2.0"`). We pin, fetch, build, and test against the JIT
sources, but we do **not** copy them into this repo; if vendoring ever
happens, it will carry the upstream `LICENSE` and attribution verbatim and
mark vendored paths clearly. Everything in `jit/` that is ours —
the harness, the pins, these docs — is this repo's own work under this repo's
Apache-2.0 license.
