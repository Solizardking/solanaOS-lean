# Evaluation — `aeyakovenko/lean-svm-jit` at `e87de67e`

Hands-on evaluation of Anatoly Yakovenko's
[`lean-svm-jit`](https://github.com/aeyakovenko/lean-svm-jit), performed
2026-11-29 (the day of its publication) as the basis for making it this
repo's Phase 3 reference implementation. Claims are labelled:
**(measured)** reproduced or read directly here, **(upstream)** stated in
the repo's README/BENCHMARKS and not independently reproduced here.

Subject: `aeyakovenko/lean-svm-jit` @
[`e87de67ea11e88ba068924e11eb03000abfa1251`](https://github.com/aeyakovenko/lean-svm-jit/commit/e87de67ea11e88ba068924e11eb03000abfa1251)
(main, 2026-11-29 21:31 UTC). Companion pin: `aeyakovenko/lean-svm` @
`0b534f9d` (unchanged from the credit example's provenance).

## 1. What it is

- **A sBPF v0..v3 → x86-64 JIT compiler written in Lean 4**, with the safety
  story proved in the same language: an sBPF ISA + ELF loader + static
  verifier (`Sbpf.lean`, 671 lines), an executable operational semantics
  with 4-region guest memory, 64-deep call frames, and CU metering
  (`SbpfSem.lean`, 490), a canonical 77-instruction x86-64 subset with
  encoder, exact decoder, and hardware semantics (`X64.lean`, 989), the JIT
  itself in eager and block-chaining on-the-fly modes (`Jit.lean`, 878), a
  pure-Lean `-fPIC` ELF64 emitter (`ElfX64.lean`, 520), and a self-compile
  unit (`SelfCompile.lean`, 1,726) that emits the whole JIT + loader +
  verifier + W^X executor + LiteSVM C ABI as a standalone shared library.
  8,241 lines of Lean total. **(measured — source read)**
- **Proofs:** 70 theorem declarations across `X64Proofs` (12),
  `SafetyProofs` (17), `BountyProofs` (25), `BoundaryProofs` (14), and
  `ElfX64` (3): encoder/decoder roundtrip, `#UD`/`#DE`/`#GP`/`#SS`-freedom
  of emitted code, CU-metered termination, ALU/branch refinement against
  the semantics, IX/CPI boundary rules (read-only immutability, owner-only
  debit, 10 KiB realloc cap, lamport conservation, CPI depth ≤ 4, no
  privilege escalation), and constant-memory-per-transaction.
  **(measured — grep + source read)**
- **A zero-dependency Rust engine** (`crates/lean-svm-jit`, ~10,400 lines
  incl. tests): the same JIT plus a runtime exposing a drop-in `LiteSVM`
  API behind a default feature; with `--no-default-features` it compiles
  with **0 external crates** (the Solana SDK types and `litesvm` itself
  are feature/dev-only). **(measured — Cargo.toml read; harness build
  below locked exactly 2 packages: the engine and our own bin)**
- **Inputs/outputs:** compiled sBPF ELF `.so` files in (the same artifacts
  `lean-svm` and the Agave toolchain produce); native x86-64 machine code
  out, executed from a W^X arena with inline four-region bounds checks.
  **(measured — source read)**

## 2. What we reproduced here

- **`lake build` clean** on this VM (1.5 shared CPUs): exit 0, no errors,
  no warnings — all proofs included. Toolchain pin
  `leanprover/lean4:v4.36.0`, identical to this repo's and to lean-svm's;
  `lake-manifest.json` packages `[]` — zero Lean dependencies.
  **(measured)**
- **Zero `sorry`, zero declared axioms:** the only `sorry` occurrences in
  the tree are doc comments asserting its absence; no `axiom` declarations
  exist. **(measured — grep)**
- **Axiom spot-checks** (`#print axioms`): `jit_bounty_bridge`,
  `ix_deserialize_lamport_conservation`, and `sbpf_terminates_within_cu`
  depend only on the three standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`). The encoder chain
  (`x64_decode_encode_roundtrip`, and `jit_assembled_no_ud` through it)
  additionally depends on five `bv_decide` native-reflection axioms from
  byte-encoding helper lemmas in `X64.lean` — see §4. **(measured)**
- **Self-compiled library:** `lean-svm-jit-build` emitted
  `libleansvm_jit.so` at **25,272 bytes** (18,224 B `.text`, 3,047
  instructions, 0 `DT_NEEDED`); `ldd` reports *statically linked*; running
  it directly prints `self-test PASS (r0=55, …)` — every figure identical
  to upstream's README. **(measured)**
- **Test program:** lean-svm (pinned) compiled `Examples.Counter` to a
  **1,256-byte** ELF, 115 instructions — the size upstream documents.
  **(measured)**
- **Differential run (this repo's harness, `jit/difftest/`):** Counter
  executed on an account holding 41 with an Increment instruction —
  semantics (`SbpfSem.runFuel`): exit 0, r0 = 0, counter **42**; native
  Rust JIT engine (Eager): success, counter **42**; JIT compile digest
  (11,147 bytes emitted) identical across upstream's conformance oracle,
  the Lean JIT, and the Rust JIT. Verdict **AGREE**, recorded in
  `jit/difftest/RESULTS.md`. **(measured)**

## 3. What we did not reproduce

- **Benchmarks vs Agave** (lazy JIT beating Agave's cached eager JIT on
  several workloads, 600-program differential fuzzing vs real
  `litesvm 0.18.2` with 0 divergences, 0-allocation `TxWorkspace` runs):
  plausible and CI-produced on x86-64 runners, but they need the
  `litesvm` dev-dependency tree; not re-run here. **(upstream)**
- **The full 55-theorem axiom audit** upstream's CI performs: we
  spot-checked four headline theorems (§2), not all 55. **(measured scope)**

## 4. Honest caveats

- **One day old.** The repo was created 2026-11-29 ~18:21 UTC; all 7
  commits landed the same day, single author, no releases, no tags.
  Expect the surface to move; that is what the pin in `jit/PINNED.md` is
  for. **(measured)**
- **License text landed after the pin.** At evaluation time the repo
  carried no `LICENSE` file: the Rust crate's `Cargo.toml` declared
  `license = "Apache-2.0"`, but there was no license text and the Lean
  sources carry no license headers (the sibling `lean-svm` ships the full
  Apache-2.0 text). Upstream has since added the `LICENSE` file in
  `f98c548`, after our pinned commit `e87de67e`. We reference and build —
  we do not vendor. **(measured; updated 2026-11-30)**
- **`bv_decide` native axioms in the encoder chain.** "0 custom axioms"
  holds in the sense that matters most — no `sorryAx`, no hand-declared
  axioms (and upstream's CI checks exactly that). But
  `x64_decode_encode_roundtrip`'s proof passes through five
  `bv_decide`-generated native-reflection axioms for byte-level helper
  lemmas, which extend the trusted base with the native-code evaluator
  for those lemmas. Small, standard, and mechanically removable (prove
  the helpers by kernel reduction) — but an evaluation that didn't say
  this wouldn't be an evaluation. **(measured)**
- **Semantics are single-invocation**, same scoping as lean-svm's model:
  no accounts database, no consensus. The JIT's boundary proofs model the
  IX/CPI rules; they are not a model of Agave's runtime as a whole.
  **(measured — source read)**

## 5. Verdict

Adopt as the Phase 3 reference implementation, pinned at `e87de67e`, on
the same terms the credit spike set for lean-svm: build on it visibly,
credit it prominently, test it differentially, and let pin bumps be
deliberate, recorded events. The integration shape — pinned reference +
fetch script + differential harness, no vendoring — is recorded in
`jit/PINNED.md`; the track page is `docs/JIT.md`.
