# Differential harness — semantics vs JIT, on a real program

The JIT track's working artifact: run one real program through the executable
semantics and through the natively executing JIT, compare what an observer
can see. If they ever disagree, one of them is wrong, and the disagreement —
minimized — becomes a regression case in this repo.

## Scenario (v1)

- **Program:** `Examples.Counter` from pinned `aeyakovenko/lean-svm`,
  compiled by lean-svm itself to an sBPF ELF (`counter.so`).
- **Input:** one writable, program-owned counter account holding `41`;
  instruction `Increment` (op `1`). The Lean side serializes the account
  input byte-for-byte the way the Rust engine's `serialize_parameters` does.
- **Observables compared:** JIT-compiled byte digest (FNV-1a) across three
  producers — upstream's Lean conformance oracle, this harness's Lean side,
  and the Rust JIT; then execution results: semantics exit code / `r0` /
  counter post-state vs the native engine's success / counter post-state.
  Expected: exit `0`, `r0 = 0`, counter `41 → 42` on both sides.

## Honest scope

- The semantics used here are **upstream's** `SbpfSem` — the very semantics
  the JIT is proved against. So v1 checks *proved-refinement vs actual
  execution* (and Lean↔Rust compiler conformance) on a real program; it is
  not yet an independent-implementation differential. When solana-lean's own
  Phase 0 semantics land, they slot in as the reference and this becomes the
  Phase 1 oracle pointed at JIT output.
- The Rust engine runs with default features **off** (zero-dependency core
  only) — no LiteSVM/Solana SDK crates are pulled in.
- One program, one instruction, one account. Breadth (more programs, more
  instructions, fuzzed inputs) is follow-up work; the harness shape is what
  v1 establishes.

## Run it

```bash
jit/fetch.sh            # once: pinned upstreams into jit/.deps/
jit/difftest/run.sh     # builds, runs all three sides, writes RESULTS.md
```

`run.sh` exits non-zero on any divergence. `RESULTS.md` in this directory is
the recorded output of an actual run — regenerate it by re-running, never by
editing it.
