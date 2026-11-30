# Draft — collaboration note for upstream (NOT POSTED)

Drafted 2026-11-29 for the maintainer of solana-lean to send (or adapt) as an
issue on `aeyakovenko/lean-svm-jit`. Nothing here has been posted anywhere.

---

**Title:** Differential harness offer: solana-lean is running lean-svm programs through the JIT and checking semantics-vs-native agreement

Hi Anatoly —

We're building [solana-lean](https://github.com/Solizardking/solana-lean), a
community repo for the Lean SVM rewrite (executable semantics, a differential
oracle against LiteSVM/Agave, verified example programs). Your `lean-svm` is
what our examples are written against (the seeded credit example is built on
it, pinned at `0b534f9d`), and we just made your new `lean-svm-jit` the
reference implementation for our Phase 3 JIT track — pinned at `e87de67e`,
evaluation notes public in our repo (`docs/JIT-EVAL.md`).

What we'd like to contribute back, if it's useful:

- **A differential harness** (`jit/difftest/` in solana-lean) that runs real
  lean-svm-compiled programs through `SbpfSem` and through the Rust engine's
  native JIT execution and compares observables (exit code, r0, account
  post-state), plus the Lean↔Rust compile-digest conformance re-run on every
  pin bump. First scenario: `Examples.Counter`, increment on a live account —
  agreement recorded in `jit/difftest/RESULTS.md`.
- **More programs through the JIT over time** — our verified examples (credit
  next) under the same harness, and any divergence we ever find filed here as
  a minimized case first, not as a claim.

Two small things we noticed while integrating, offered in the same spirit:

- The repo has no `LICENSE` file yet (the Rust crate's `Cargo.toml` declares
  Apache-2.0). We're referencing rather than vendoring until the text lands —
  adding it would make downstream reuse unambiguous.
  *(Resolved after drafting: upstream added the Apache-2.0 `LICENSE` file in
  `f98c548`.)*
- Our harness mirrors `serialize_parameters` byte-for-byte on the Lean side;
  if that layout ever changes, a note in the changelog would save us a
  debugging session. Happy to send a PR exposing the layout constants if
  that's welcome.

No asks beyond that — if the harness results are useful to you, we'll keep
them coming as the pins move. Thanks for building this in the open.

— solana-lean maintainers
