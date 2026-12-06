# Example: SPL-backed credit program (Spike S1)

`Credit.lean` is a complete, working example of the style this repo aims for: a Solana program written against the Lean SVM model, with the properties that matter proved in the same file.

**The program.** Credits are SPL tokens issued against payment (1 lamport per credit in this spike), transferable between accounts, and burned on redemption; the issuing service honours the burn off-chain. A program-owned ledger tracks `paidIn`, `redeemed`, and `outstanding`; each redemption right is a one-shot receipt PDA.

**The theorems** (kernel-checked, zero `sorry`):

- *Conservation* — `outstanding + redeemed = paidIn` is preserved by issue, redeem **and transfer** (`issueStep_preserves_conservation`, `redeemStep_preserves_conservation`, `transferStep_preserves_conservation`).
- *No double redeem* — a used receipt rejects with error 6001 and leaves state untouched (`redeemStep_rejects_used_receipt`, `redeemStep_marks_receipt`, `no_double_redeem`).
- *Transfer moves credit, never mints or burns it* (issue #4) — `transferStep` models the SPL `TransferChecked` CPI's effect on the two token-account `amount` words:
  - `transferStep_run` — the exact post-state of a successful transfer;
  - `transferStep_insufficient_rejects` — an insufficient source balance fails with `insufficientFunds` and changes nothing;
  - `transferStep_frame` — every word disjoint from the two balances is untouched;
  - `transferStep_preserves_conservation` — `paidIn`, `redeemed`, `outstanding` unchanged, so the invariant survives;
  - `transferStep_preserves_pair_sum` — source −amount, destination +amount, sum preserved (exact `Nat` arithmetic);
  - `transferStep_preserves_total_supply` — for the two balances plus *any* list of other token-account balances, the total is preserved: transfer cannot create or destroy credit across all accounts.

**Build it.** This directory is its own Lake package, pinned to a fixed lean-svm commit (the root package stays dependency-free):

```bash
cd examples/credit && lake build     # fetches aeyakovenko/lean-svm @ f0de151e once, then checks every theorem
```

CI builds it on every PR (the `credit` job).

**Validation.** The program compiles to a 7,640-byte sBPF ELF (881 instructions) and passes a full LiteSVM lifecycle run: init (284 CU) → issue (2,836 CU) → transfer (1,595 CU) → redeem (1,610 CU), with balances asserted at each step (outstanding 350 = 500 issued − 150 redeemed) and a second redeem failing with no state change.

**Honest scope.** The theorems cover the program's factored accounting steps over the model state — not SPL token internals. `transferStep` is the balance effect of the token program's transfer, written in the same idiom; `handleTransfer` itself delegates to SPL by CPI and never writes the ledger, and owner/delegate/frozen/decimals checks belong to SPL, not to these theorems. The transfer theorems introduce no `bv_decide` of their own, and since the 2026-12-06 lean-svm pin bump (f0de151e, which eliminated `bv_decide` from lean-svm itself) they no longer inherit any either: `#print axioms` on the memory/frame theorems now shows only the standard axioms (propext, Classical.choice, Quot.sound). The issue/redeem theorems still carry auxiliary native-SAT-certificate axioms, but those come from this example's own `bv_decide` calls in `Credit.lean`, not from lean-svm. One subtlety worth stealing: the first proof attempt found that cross-account disjointness is *false* in address-wraparound corners, so the redeem theorems carry explicit no-wrap base bounds. That is the kind of bug a proof assistant exists to catch.

**Provenance.** Built as "Spike S1" against `aeyakovenko/lean-svm` pinned at `0b534f9d`, November 2026; the pin was bumped to `f0de151e` on 2026-12-06 (32 commits, conformance + difftest re-run recorded in [docs/LEANSVM-PIN-BUMP-2026-12-06.md](../../docs/LEANSVM-PIN-BUMP-2026-12-06.md)). It builds against that harness; treat this copy as the reference source and worked example for contributors.
