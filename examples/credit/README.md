# Example: SPL-backed credit program (Spike S1)

`Credit.lean` is a complete, working example of the style this repo aims for: a Solana program written against the Lean SVM model, with the properties that matter proved in the same file.

**The program.** Credits are SPL tokens issued against payment (1 lamport per credit in this spike), transferable between accounts, and burned on redemption; the issuing service honours the burn off-chain. A program-owned ledger tracks `paidIn`, `redeemed`, and `outstanding`; each redemption right is a one-shot receipt PDA.

**The theorems** (kernel-checked, zero `sorry`):

- *Conservation* — `outstanding + redeemed = paidIn` is preserved by both issue and redeem.
- *No double redeem* — a used receipt rejects with error 6001 and leaves state untouched.

**Validation.** The program compiles to a 7,640-byte sBPF ELF (881 instructions) and passes a full LiteSVM lifecycle run: init (284 CU) → issue (2,836 CU) → transfer (1,595 CU) → redeem (1,610 CU), with balances asserted at each step (outstanding 350 = 500 issued − 150 redeemed) and a second redeem failing with no state change.

**Honest scope.** The theorems cover the program's factored accounting steps over the model state — not SPL token internals. One subtlety worth stealing: the first proof attempt found that cross-account disjointness is *false* in address-wraparound corners, so the redeem theorems carry explicit no-wrap base bounds. That is the kind of bug a proof assistant exists to catch.

**Provenance.** Built as "Spike S1" against `aeyakovenko/lean-svm` pinned at `0b534f9d`, November 2026. It builds against that harness; treat this copy as the reference source and worked example for contributors.
