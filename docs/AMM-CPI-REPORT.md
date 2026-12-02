# AMM CPI-isolation slice — report

Branch `poc-amm-cpi`, worktree `~/workspace/lean-amm-cpi-wt`, off master
`415781b`. Built 2026-12-02 on the dev's order "Let's update ours to
match" (toly's lean-svm Milestone 3), scoped by the dev's correction
"Do the focused Alice" / "Slice" / "What you recommended" — the focused
slice only. **No full port**: no `WorldTrace` / `VaultLedgerTrace`;
that follows only if the dev orders it.

## Source material

- Toly's lean-svm Milestone 3, commit `f57d3edc` ("feat(verify):
  Milestone 3 — Agave CPI ownership isolation, defaultCpiHandler specs,
  PdaInjective, WorldTrace, and VaultLedgerTrace"), at lean-svm main
  `8b11ba10`. Key file `LeanSVM/Verify/Cpi.lean` (889 lines):
  `isSplTokenV1Inv`, `defaultCpiHandler_splTransferChecked_ok` /
  `_succeeds`, `sysInvokeSignedC_preserves_caller_frame`, `pdaDerive` /
  `PdaInjective` / `pda3SeedsBytes_injective` / `pda_domain_separation`.
  `LeanSVM/Verify/World.lean` was background only, not ported.
- Our code: `Poc/Amm.lean` (pool, `swap`, `quoteOut`, `feeAfter`) plus
  the `Poc/AmmExe.lean` + lakefile exe conventions. Adapted, not copied:
  toly's code is SolanaM / SvmState-based; ours is an abstract state
  model (`AcctId → Option TokAcct`), so the concepts were translated —
  caller-frame preservation becomes a no-write-outside-the-invoked-
  accounts theorem over the abstract state, and the PDA machinery is
  rebuilt over our own seed scheme.

## What was built

New module `Poc/AmmCpi.lean` (**921 lines**) + thin exe root
`Poc/AmmCpiExe.lean` (7 lines) + `poc-amm-cpi` exe entry in
`lakefile.lean` + a section in `poc/README.md`.

- **§1 Token-account layer.** `AcctId` / `Pubkey` / `Mint` as `Nat`;
  `TokAcct` (mint, owner, decimals, balance, frozen); `State :=
  AcctId → Option TokAcct`; point update `upd` as a lambda (Lean 4.36
  core has no `Function.update`) with `upd_same` / `upd_ne`.
- **§2 `transferChecked` CPI.** `transferCheckedPre`: an 8-conjunct
  `Prop` (both accounts unfrozen, both mints match, signer = source
  owner, both decimals match, `amt ≤ src.balance`) with an explicit
  `Decidable` instance. `transferCheckedOn`: `dite` on the
  precondition; self-transfer is a successful no-op.
  `transferChecked`: `Option.bind` lookup of both accounts.
- **§3 Map-level lemmas.** `transferChecked_eq_some` characterization
  plus the numbered theorems below.
- **§4 PDA seed scheme.** Our `Amm.lean` had no explicit PDA seed
  scheme, so one was defined minimally: `vaultSeeds = [tag, keySeed,
  bump]` (3-field `Nat` lists); `pdaMarker` = the ASCII codes of
  `"ProgramDerivedAddress"`; `pdaDerive = seeds ++ progId ++ marker`;
  tags `tagVault0` = `0x76617530` ("vau0"), `tagVault1` = `0x76617531`
  ("vau1"), `tagAuth` = `0x61757468` ("auth"); `ammVaultPda`,
  `vaultAuthPda`.
- **§5 AMM↔CPI integration.** `ammSwapCpi`: two `transferChecked`
  legs via `Option.bind` (user pays the input leg, the vault authority
  pays the output leg); returns the new `Pool` + `State`, or `none`.
- **Demo driver** `Poc.AmmCpi.demoMain` (after `end Poc.AmmCpi`,
  following `Amm.lean`'s pattern): 1M/1M pool @ 30 bps, vault0 id 0
  mint 100, vault1 id 1 mint 200, user0 id 2, user1 id 3, vault auth
  pubkey 7, user pubkey 8, 6 decimals. Expected numbers cross-checked
  against `Amm.lean`'s own demo (quote 9,871 for 10,000 in).

## Theorems — 37 total, zero `sorry` / `admit` / `native_decide`

§1 update lemmas (2): `upd_same`, `upd_ne`.

§2 on-level handler lemmas (16): `transferCheckedOn_ok`,
`transferCheckedOn_none_of_not_pre`, `transferCheckedOn_self`,
`transferCheckedOn_some_pre`, `transferCheckedOn_some_no_write`,
`transferCheckedOn_some_src_balance`,
`transferCheckedOn_some_dst_balance`,
`transferCheckedOn_some_conserves`, `transferCheckedOn_some_self`,
`transferCheckedOn_rejects_frozen_src`,
`transferCheckedOn_rejects_frozen_dst`,
`transferCheckedOn_rejects_wrong_mint_src`,
`transferCheckedOn_rejects_wrong_mint_dst`,
`transferCheckedOn_rejects_bad_auth`,
`transferCheckedOn_rejects_wrong_dec`,
`transferCheckedOn_rejects_insufficient`.

§3 map-level (10): `transferChecked_eq_some` (characterization) plus
numbered theorems **1–6** — `transferChecked_no_write_outside`
(isolation), `transferChecked_src_balance` (exact debit),
`transferChecked_dst_balance` (exact credit),
`transferChecked_conserves`, `transferChecked_self_noop`,
`transferChecked_auth_gate` — plus `transferChecked_insufficient_none`,
`transferChecked_frozen_none`, `transferChecked_wrong_mint_none`.

§4 PDA (6): `vaultSeeds_injective`, `pdaDerive_injective`, numbered
theorems **7–8** — `vaultPda_unique`, `vaultPda_domain_separation` —
plus `vault0_ne_vault1`, `vault_ne_auth`.

§5 swap-through-CPI (3): numbered theorems **9–11** —
`ammSwapCpi_no_write_outside`,
`ammSwapCpi_vault_tracks_reserves_in0`,
`ammSwapCpi_vault_tracks_reserves_out0`.

## Build + demo evidence

Toolchain Lean v4.36.0 (`lean-toolchain` in the worktree). All commands
run in `~/workspace/lean-amm-cpi-wt` with `PATH="$HOME/.elan/bin:$PATH"`.

```bash
$ lake build
Build completed successfully (26 jobs).          # exit 0

$ lake build poc-amm-cpi
Build completed successfully (11 jobs).          # exit 0

$ ./.lake/build/bin/poc-amm-cpi
== Poc.AmmCpi demo: CPI ownership isolation for the AMM ==
pool: r0=1000000 r1=1000000 shares=1000000 feeBps=30
vault0 (id 0, mint 100): 1000000 · vault1 (id 1, mint 200): 1000000
user0  (id 2, mint 100): 50000  · user1  (id 3, mint 200): 0
leg 1: user0 -> vault0, 10000 of mint 100 (auth 8): vault0 now (some 1010000), user0 now (some 40000)
swap: 10000 token0 in -> pool r0=(some 1010000), r1=(some 990129)
  vault0 balance after: (some 1010000), vault1 balance after: (some 990129)
  user1 received: (some 9871) token1
== Poc.AmmCpi tests ==
PASS transferChecked success: vault0 1000000 -> 1010000
PASS transferChecked success: user0 50000 -> 40000
PASS theorem transferChecked_conserves (instance): 40000 + 1010000 = 50000 + 1000000
PASS theorem transferChecked_no_write_outside (instance): vault1 untouched at 1000000
PASS theorem transferChecked_no_write_outside (instance): user1 untouched at 0
PASS theorem transferChecked_auth_gate (instance): wrong signer rejects
PASS rejection: insufficient funds (60000 > 50000) rejects
PASS rejection: frozen source vault rejects
PASS rejection: wrong mint rejects
PASS rejection: wrong decimals rejects
PASS theorem transferChecked_self_noop (instance): self-transfer leaves balance
PASS theorem vaultPda_domain_separation (instance): vault0 PDA ≠ vault1 PDA
PASS theorem vaultPda_domain_separation (instance): vault0 PDA ≠ authority PDA
PASS theorem vaultPda_unique (instance): same tag/mint/bump gives same PDA
PASS theorem ammSwapCpi_vault_tracks_reserves (instance): pool r0 1000000 -> 1010000
PASS theorem ammSwapCpi_vault_tracks_reserves (instance): pool r1 1000000 -> 990129
PASS theorem ammSwapCpi_vault_tracks_reserves (instance): vault0 balance = new r0
PASS theorem ammSwapCpi_vault_tracks_reserves (instance): vault1 balance = new r1
PASS swap-through-CPI: user1 receives exactly the 9871 quote
PASS swap-through-CPI: user0 paid exactly 10000
PASS theorem ammSwapCpi_no_write_outside (instance): swap rejects with wrong user auth
SUMMARY: 21/21 checks passed
RESULT: PASS                                        # exit 0
```

Demo re-run immediately after: `SUMMARY: 21/21 checks passed` /
`RESULT: PASS`, exit 0.

```bash
$ grep -nE "sorry|admit|native_decide" Poc/AmmCpi.lean Poc/AmmCpiExe.lean
NONE
```

`lake build Poc.AmmCpi` alone is also clean — zero errors, zero
warnings (four linter warnings about unused `Option.bind` simp args
were eliminated during the build by using `dsimp only` at the
iota-reduction sites).

## Lean 4.36.0 notes (for the next slice / full port)

Established by scratch files while building (do not re-derive):

- `Function.update` does not exist in Lean 4.36 core — own lambda
  `upd` required. `Option.bind_eq_some` does not exist.
- Bind extraction that works: `by_cases h : <call> = none` → none
  branch `rw [h] at h'; simp at h'` (full simp closes it); some
  branch `obtain ⟨x, hx⟩ := Option.ne_none_iff_exists.mp h` (gives
  `∃ x, some x = <call>`, flipped), then `rw [← hx] at h'; simp only
  [Option.bind] at h'` — or `dsimp only at h'` where the reduction is
  iota only.
- `cases h : e` does not substitute `e` in hypotheses (goal only);
  `cases <var>` on a variable does substitute everywhere. `subst`
  eliminates the RHS variable when both sides are free variables —
  use `rw [h] at h'` for equation hypotheses instead.
- `if_true` / `if_false` / `if_pos` / `if_neg` / `dif_pos` /
  `dif_neg` are deprecated — use `ite_eq_left rfl`, `ite_eq_right (by
  simp)`, `dite_eq_left hproof`, `dite_eq_right hproof`.
- A module docstring `/-! -/` must come AFTER the `import` lines.
- `rw`'s auto-`rfl` uses reducible transparency only, so it cannot
  close a goal that needs `swap` unfolded; an explicit `rfl` after
  the `rw` chain (default transparency) closes it.
  `(swap p true amtIn).1.r0 ≡ p.r0 + amtIn` definitionally (verified
  by `rfl` in scratch), because `swap` is unconditional — no failure
  branch — so the reserve-tracking theorems hold for every pool and
  input.
- `Option.some.inj` and `Prod.mk.inj` work for extracting equalities.
  `List.append_inj` and `List.cons.inj` exist.

## HONEST LIMITS

- This is a **specification of CPI semantics for our abstract AMM
  model**, not a proof about Agave's runtime, the Solana runtime's
  `invoke_signed` implementation, or any deployed program. Nothing
  here executes on-chain; there is no ELF, no account-layout
  compatibility, and no claim about real CPI gas / compute units.
- **`pdaDerive` is list concatenation, not SHA-256.** Toly's
  `PdaInjective` assumption (that the real SHA-256-based derivation is
  injective) is *not* re-proven; injectivity is proven only for the
  concatenation model (`List.append_inj` + length arithmetic). A real
  collision argument would need the hash function, which is out of
  scope for this slice.
- **Pubkeys, mints, and seeds are abstract `Nat`.** Byte-level
  little-endian seed encodings are abstracted to 3-field `Nat` lists;
  the 21-byte `"ProgramDerivedAddress"` marker is modeled as its ASCII
  codes. No claim is made about real seed serialization or the
  32-byte program-id prefix.
- **Only `TransferChecked` is modeled** — no other SPL Token or
  System instructions, no `invoke_signed` seed signing beyond the
  authority check, no account-info borrowing / aliasing model, no
  rent, no native SOL wrapping, no delegate authorities (owner-only).
- The AMM side reuses `Poc/Amm.lean`'s `swap`/`quoteOut` as-is,
  including its modeling choices (unconditional swap, `Nat`
  arithmetic, fee on input).
- The demo exercises concrete instances of the theorems; the theorems
  themselves are proven in full generality over the abstract model.
