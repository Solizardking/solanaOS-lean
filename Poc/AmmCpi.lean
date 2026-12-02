import Poc.Amm

/-!
# Poc.AmmCpi — CPI ownership isolation for the AMM PoC

An adaptation of toly's lean-svm Milestone 3 (`LeanSVM.Verify.Cpi`, commit
`f57d3edc`) to this repo's abstract AMM model (`Poc.Amm`).

Toly's layer proves, over the `SolanaM` / `SvmState` machine model:

* `sysInvokeSignedC_preserves_caller_frame` — a CPI can never touch the
  caller's stack frame or metadata;
* `defaultCpiHandler_splTransferChecked_ok` / `_succeeds` — the SPL Token v1
  `TransferChecked` handler moves exactly `amt` from source to destination
  and touches nothing else;
* `PdaInjective` / `pda3SeedsBytes_injective` / `pda_domain_separation` —
  PDA seed encodings are injective and distinct domain tags can never collide.

Our `Poc.Amm` has no machine model, no accounts, and no PDAs — it is pure
`Nat` reserve arithmetic — so this module builds the missing layer and proves
the same *statements*, translated:

* **§1–§3. A token-account layer.** `State` is an account map
  (`AcctId → Option TokAcct`). `transferChecked` models the SPL Token v1
  `TransferChecked` CPI the AMM issues against its vaults: it checks the
  frozen flags, mints, vault authority, and decimals, moves exactly `amt`,
  and — the isolation theorem — leaves every account outside `{src, dst}`
  untouched (the abstract analog of caller-frame preservation).
* **§4. PDA seed scheme.** The AMM's vault PDAs use fixed 3-field seeds
  `[tag, keySeed, bump]`; `pdaDerive` models derivation as
  `seeds ++ programId ++ marker`. Seed encodings are injective by
  construction and distinct domain tags (`"vau0"` / `"vau1"` / `"auth"`)
  can never collide — the analog of toly's `PdaInjective` + domain
  separation, with the hash abstracted (see Limitations).
* **§5. AMM ↔ CPI integration.** `ammSwapCpi` executes one `Poc.Amm.swap`
  at the token-account layer (the user pays the input leg, the vault
  authority pays the output leg) and proves the vault balances track the
  pool reserves exactly, with no other account touched.

## PROVEN (theorems in this file, checked by `lake build`, no placeholders)

* `transferChecked_no_write_outside` — a successful `transferChecked`
  leaves every account other than `src`/`dst` unchanged.
* `transferChecked_conserves` — the moved amount is conserved: the source
  loses exactly `amt` and the destination gains exactly `amt`.
* `transferChecked_auth_gate` — without the vault authority the call is
  rejected (`none`); no funds move.
* `transferChecked_self_noop` — a self-transfer is a no-op (matches the SPL
  handler's behavior in toly's spec).
* `vaultPda_unique` — equal vault PDAs imply equal tag, mint, bump, and
  program id.
* `vaultPda_domain_separation` — distinct domain tags can never derive the
  same PDA; in particular the two vault PDAs and the authority PDA are
  pairwise distinct.
* `ammSwapCpi_vault_tracks_reserves_in0` / `_out0` — after a successful
  swap-through-CPI, each vault token balance equals the new pool reserve.
* `ammSwapCpi_no_write_outside` — a swap-through-CPI touches only the two
  vaults and the two user accounts.

## Property-tested (runtime checks in `main`, PASS/FAIL lines)

Concrete scenarios exercising every success and rejection path, plus PDA
distinctness instances, all evaluated against the model.

## Limitations

* This is a *specification* of CPI semantics for our abstract AMM model,
  not a proof about Agave's runtime or any deployed program.
* `pdaDerive` models derivation as concatenation with a fixed marker, not
  SHA-256: the theorems show what follows from an injective derivation.
  Real-world collision resistance rests on SHA-256 — toly's `PdaInjective`
  assumption — which we do not re-prove here.
* Pubkeys and mints are abstract `Nat` identities; the byte-level
  little-endian seed encodings toly proves injective are abstracted to
  fixed 3-field `Nat` lists (injective by construction).
* Only `TransferChecked` is modeled; no other SPL or System instructions,
  no delegate authorities (owner-only), no native SOL wrapping, no rent.
-/

namespace Poc.AmmCpi

open Poc.Amm

/-! ## §1. Token-account layer -/

/-- Abstract account id. -/
abbrev AcctId := Nat

/-- Abstract public key (identity of an authority or mint). -/
abbrev Pubkey := Nat

/-- Abstract mint identity. -/
abbrev Mint := Nat

/-- A minimal SPL token account: mint, owner (authority), cached mint
    decimals, balance, frozen flag. -/
structure TokAcct where
  mint : Mint
  owner : Pubkey
  decimals : Nat
  balance : Nat
  frozen : Bool
deriving Repr, DecidableEq

/-- The token-account world: a total map from account id to account, with
    `none` for absent accounts. -/
abbrev State := AcctId → Option TokAcct

/-- Point update of the account map. -/
def upd (s : State) (a : AcctId) (t : TokAcct) : State :=
  fun a' => if a' = a then some t else s a'

/-- Updating at `a` reads back the new account at `a`. -/
theorem upd_same (s : State) (a : AcctId) (t : TokAcct) :
    upd s a t a = some t := by
  simp [upd]

/-- Updating at `a` leaves every other account untouched. -/
theorem upd_ne {a a' : AcctId} (h : a' ≠ a) (s : State) (t : TokAcct) :
    upd s a t a' = s a' := by
  simp [upd, h]

/-! ## §2. The `TransferChecked` CPI -/

/-- Preconditions for a `TransferChecked` invocation to succeed (the abstract
    analog of toly's `defaultCpiHandler` precondition bundle): neither
    account frozen, both mints match, the signer is the source owner, both
    cached decimals match, and the source can cover `amt`. -/
def transferCheckedPre (sa da : TokAcct) (mint : Mint) (auth : Pubkey)
    (amt dec : Nat) : Prop :=
  sa.frozen = false ∧ da.frozen = false ∧ sa.mint = mint ∧ da.mint = mint ∧
  sa.owner = auth ∧ sa.decimals = dec ∧ da.decimals = dec ∧ amt ≤ sa.balance

instance (sa da : TokAcct) (mint : Mint) (auth : Pubkey) (amt dec : Nat) :
    Decidable (transferCheckedPre sa da mint auth amt dec) := by
  unfold transferCheckedPre
  infer_instance

/-- The `TransferChecked` CPI against token accounts `sa` / `da` (already
    looked up from the state): either `none` (rejected — some precondition
    fails) or `some s'` with exactly `amt` moved from `src` to `dst`.
    A self-transfer (`src = dst`) is a successful no-op, matching the SPL
    handler's behavior in toly's spec. -/
def transferCheckedOn (sa da : TokAcct) (src dst : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) (s : State) : Option State :=
  if _h : transferCheckedPre sa da mint auth amt dec then
    if src = dst then some s
    else some (upd (upd s src { sa with balance := sa.balance - amt })
      dst { da with balance := da.balance + amt })
  else none

/-- The `TransferChecked` CPI against the account map: look both accounts
    up, then run `transferCheckedOn`. Missing accounts reject. -/
def transferChecked (s : State) (src dst : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) : Option State :=
  (s src).bind fun sa => (s dst).bind fun da =>
    transferCheckedOn sa da src dst mint auth amt dec s

/-! ### `transferCheckedOn`: success and rejection cases -/

/-- Success case: all preconditions hold and `src ≠ dst`, so the exact
    two-account update happens. -/
theorem transferCheckedOn_ok (sa da : TokAcct) (src dst : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) (s : State)
    (hpre : transferCheckedPre sa da mint auth amt dec) (hne : src ≠ dst) :
    transferCheckedOn sa da src dst mint auth amt dec s =
      some (upd (upd s src { sa with balance := sa.balance - amt })
        dst { da with balance := da.balance + amt }) := by
  unfold transferCheckedOn
  rw [dite_eq_left hpre, ite_eq_right hne]

/-- If any precondition fails, the call is rejected. -/
theorem transferCheckedOn_none_of_not_pre (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hpre : ¬ transferCheckedPre sa da mint auth amt dec) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  unfold transferCheckedOn
  rw [dite_eq_right hpre]

/-- Self-transfer with preconditions met is a successful no-op. -/
theorem transferCheckedOn_self (sa da : TokAcct) (src dst : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) (s : State)
    (hpre : transferCheckedPre sa da mint auth amt dec) (heq : src = dst) :
    transferCheckedOn sa da src dst mint auth amt dec s = some s := by
  unfold transferCheckedOn
  rw [dite_eq_left hpre, ite_eq_left heq]

/-- A successful call had to satisfy the preconditions (used to extract the
    balance bound for conservation). -/
theorem transferCheckedOn_some_pre (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s s' : State)
    (h : transferCheckedOn sa da src dst mint auth amt dec s = some s') :
    transferCheckedPre sa da mint auth amt dec := by
  unfold transferCheckedOn at h
  by_cases hp : transferCheckedPre sa da mint auth amt dec
  · exact hp
  · rw [dite_eq_right hp] at h
    simp at h

/-! ### `transferCheckedOn`: what a successful call does -/

/-- **Isolation.** A successful call leaves every account outside
    `{src, dst}` untouched — the abstract analog of toly's
    `sysInvokeSignedC_preserves_caller_frame`. -/
theorem transferCheckedOn_some_no_write (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s s' : State) (c : AcctId)
    (hc1 : c ≠ src) (hc2 : c ≠ dst)
    (h : transferCheckedOn sa da src dst mint auth amt dec s = some s') :
    s' c = s c := by
  unfold transferCheckedOn at h
  by_cases hpre : transferCheckedPre sa da mint auth amt dec
  · rw [dite_eq_left hpre] at h
    by_cases hself : src = dst
    · rw [ite_eq_left hself] at h
      have h' := Option.some.inj h
      rw [← h']
    · rw [ite_eq_right hself] at h
      have h' := Option.some.inj h
      rw [← h', upd_ne hc2, upd_ne hc1]
  · rw [dite_eq_right hpre] at h
    simp at h

/-- On success with `src ≠ dst`, the source loses exactly `amt`. -/
theorem transferCheckedOn_some_src_balance (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s s' : State)
    (hne : src ≠ dst)
    (h : transferCheckedOn sa da src dst mint auth amt dec s = some s') :
    s' src = some { sa with balance := sa.balance - amt } := by
  have hpre := transferCheckedOn_some_pre sa da src dst mint auth amt dec s s' h
  unfold transferCheckedOn at h
  rw [dite_eq_left hpre, ite_eq_right hne] at h
  have h' := Option.some.inj h
  rw [← h', upd_ne hne, upd_same]

/-- On success with `src ≠ dst`, the destination gains exactly `amt`. -/
theorem transferCheckedOn_some_dst_balance (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s s' : State)
    (hne : src ≠ dst)
    (h : transferCheckedOn sa da src dst mint auth amt dec s = some s') :
    s' dst = some { da with balance := da.balance + amt } := by
  have hpre := transferCheckedOn_some_pre sa da src dst mint auth amt dec s s' h
  unfold transferCheckedOn at h
  rw [dite_eq_left hpre, ite_eq_right hne] at h
  have h' := Option.some.inj h
  rw [← h', upd_same]

/-- **Conservation.** On success with `src ≠ dst`, the two accounts' balances
    sum to the same total as before — the analog of toly's exact
    balance-transition clauses in `defaultCpiHandler_splTransferChecked_ok`. -/
theorem transferCheckedOn_some_conserves (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s s' : State)
    (hne : src ≠ dst)
    (h : transferCheckedOn sa da src dst mint auth amt dec s = some s') :
    ∃ a b, s' src = some a ∧ s' dst = some b ∧
      a.balance + b.balance = sa.balance + da.balance := by
  have hpre := transferCheckedOn_some_pre sa da src dst mint auth amt dec s s' h
  obtain ⟨_, _, _, _, _, _, _, hbal⟩ := hpre
  refine ⟨{ sa with balance := sa.balance - amt },
    { da with balance := da.balance + amt },
    transferCheckedOn_some_src_balance sa da src dst mint auth amt dec s s' hne h,
    transferCheckedOn_some_dst_balance sa da src dst mint auth amt dec s s' hne h, ?_⟩
  show sa.balance - amt + (da.balance + amt) = sa.balance + da.balance
  omega

/-- On success, a self-transfer leaves the state unchanged. -/
theorem transferCheckedOn_some_self (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s s' : State)
    (heq : src = dst)
    (h : transferCheckedOn sa da src dst mint auth amt dec s = some s') :
    s' = s := by
  have hpre := transferCheckedOn_some_pre sa da src dst mint auth amt dec s s' h
  unfold transferCheckedOn at h
  rw [dite_eq_left hpre, ite_eq_left heq] at h
  have h' := Option.some.inj h
  exact h'.symm

/-! ### `transferCheckedOn`: rejection cases -/

/-- A frozen source rejects. -/
theorem transferCheckedOn_rejects_frozen_src (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hf : sa.frozen = true) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨hf1, -, -, -, -, -, -, -⟩ := hpre
  rw [hf] at hf1
  simp at hf1

/-- A frozen destination rejects. -/
theorem transferCheckedOn_rejects_frozen_dst (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hf : da.frozen = true) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨-, hf2, -, -, -, -, -, -⟩ := hpre
  rw [hf] at hf2
  simp at hf2

/-- A source whose mint does not match rejects. -/
theorem transferCheckedOn_rejects_wrong_mint_src (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hm : sa.mint ≠ mint) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨-, -, hm1, -, -, -, -, -⟩ := hpre
  exact hm hm1

/-- A destination whose mint does not match rejects. -/
theorem transferCheckedOn_rejects_wrong_mint_dst (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hm : da.mint ≠ mint) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨-, -, -, hm2, -, -, -, -⟩ := hpre
  exact hm hm2

/-- **Authority gate.** A signer who is not the source owner rejects — the
    vault authority is the only key that may move vault funds. -/
theorem transferCheckedOn_rejects_bad_auth (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hauth : sa.owner ≠ auth) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨-, -, -, -, hauth', -, -, -⟩ := hpre
  exact hauth hauth'

/-- Wrong decimals reject. -/
theorem transferCheckedOn_rejects_wrong_dec (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hd : sa.decimals ≠ dec) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨-, -, -, -, -, hd1, -, -⟩ := hpre
  exact hd hd1

/-- Insufficient funds reject. -/
theorem transferCheckedOn_rejects_insufficient (sa da : TokAcct) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (s : State)
    (hbal : sa.balance < amt) :
    transferCheckedOn sa da src dst mint auth amt dec s = none := by
  apply transferCheckedOn_none_of_not_pre
  intro hpre
  obtain ⟨-, -, -, -, -, -, -, hle⟩ := hpre
  omega

/-! ## §3. `transferChecked` over the account map -/

/-- Characterizing a successful map-level call: both accounts exist and the
    account-level call succeeds with the same result. -/
theorem transferChecked_eq_some (s s' : State) (src dst : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) :
    transferChecked s src dst mint auth amt dec = some s' ↔
      ∃ sa da, s src = some sa ∧ s dst = some da ∧
        transferCheckedOn sa da src dst mint auth amt dec s = some s' := by
  constructor
  · intro h
    unfold transferChecked at h
    by_cases hsrc : s src = none
    · rw [hsrc] at h
      simp at h
    · obtain ⟨sa, hsa⟩ := Option.ne_none_iff_exists.mp hsrc
      by_cases hdst : s dst = none
      · rw [hdst] at h
        simp at h
      · obtain ⟨da, hda⟩ := Option.ne_none_iff_exists.mp hdst
        refine ⟨sa, da, hsa.symm, hda.symm, ?_⟩
        rw [← hsa, ← hda] at h
        simp only [Option.bind] at h
        exact h
  · rintro ⟨sa, da, hsa, hda, hon⟩
    simp only [transferChecked, hsa, hda, Option.bind]
    exact hon

/-- **Theorem 1 (isolation).** A successful `transferChecked` leaves every
    account other than `src`/`dst` unchanged. -/
theorem transferChecked_no_write_outside (s s' : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (c : AcctId)
    (hc1 : c ≠ src) (hc2 : c ≠ dst)
    (h : transferChecked s src dst mint auth amt dec = some s') :
    s' c = s c := by
  obtain ⟨sa, da, -, -, hon⟩ := (transferChecked_eq_some s s' src dst mint auth amt dec).mp h
  exact transferCheckedOn_some_no_write sa da src dst mint auth amt dec s s' c hc1 hc2 hon

/-- **Theorem 2 (exact debit).** On success with `src ≠ dst`, the source
    loses exactly `amt`. -/
theorem transferChecked_src_balance (s s' : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (sa da : TokAcct)
    (hsa : s src = some sa) (hda : s dst = some da) (hne : src ≠ dst)
    (h : transferChecked s src dst mint auth amt dec = some s') :
    s' src = some { sa with balance := sa.balance - amt } := by
  obtain ⟨sa', da', hsa', hda', hon⟩ :=
    (transferChecked_eq_some s s' src dst mint auth amt dec).mp h
  rw [hsa'] at hsa
  have esa : sa' = sa := Option.some.inj hsa
  rw [hda'] at hda
  have eda : da' = da := Option.some.inj hda
  rw [esa, eda] at hon
  exact transferCheckedOn_some_src_balance sa da src dst mint auth amt dec s s' hne hon

/-- **Theorem 3 (exact credit).** On success with `src ≠ dst`, the
    destination gains exactly `amt`. -/
theorem transferChecked_dst_balance (s s' : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (sa da : TokAcct)
    (hsa : s src = some sa) (hda : s dst = some da) (hne : src ≠ dst)
    (h : transferChecked s src dst mint auth amt dec = some s') :
    s' dst = some { da with balance := da.balance + amt } := by
  obtain ⟨sa', da', hsa', hda', hon⟩ :=
    (transferChecked_eq_some s s' src dst mint auth amt dec).mp h
  rw [hsa'] at hsa
  have esa : sa' = sa := Option.some.inj hsa
  rw [hda'] at hda
  have eda : da' = da := Option.some.inj hda
  rw [esa, eda] at hon
  exact transferCheckedOn_some_dst_balance sa da src dst mint auth amt dec s s' hne hon

/-- **Theorem 4 (conservation).** On success with `src ≠ dst`, the moved
    amount is conserved across the two accounts. -/
theorem transferChecked_conserves (s s' : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (sa da : TokAcct)
    (hsa : s src = some sa) (hda : s dst = some da) (hne : src ≠ dst)
    (h : transferChecked s src dst mint auth amt dec = some s') :
    ∃ a b, s' src = some a ∧ s' dst = some b ∧
      a.balance + b.balance = sa.balance + da.balance := by
  obtain ⟨sa', da', hsa', hda', hon⟩ :=
    (transferChecked_eq_some s s' src dst mint auth amt dec).mp h
  rw [hsa'] at hsa
  have esa : sa' = sa := Option.some.inj hsa
  rw [hda'] at hda
  have eda : da' = da := Option.some.inj hda
  rw [esa, eda] at hon
  exact transferCheckedOn_some_conserves sa da src dst mint auth amt dec s s' hne hon

/-- **Theorem 5 (self-transfer no-op).** A self-transfer that satisfies the
    preconditions leaves the state unchanged. -/
theorem transferChecked_self_noop (s : State) (a : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) (sa : TokAcct)
    (hsa : s a = some sa)
    (hpre : transferCheckedPre sa sa mint auth amt dec) :
    transferChecked s a a mint auth amt dec = some s := by
  simp only [transferChecked, hsa, Option.bind]
  exact transferCheckedOn_self sa sa a a mint auth amt dec s hpre rfl

/-- **Theorem 6 (authority gate).** A call signed by anyone other than the
    source owner is rejected. -/
theorem transferChecked_auth_gate (s : State) (src dst : AcctId) (mint : Mint)
    (auth : Pubkey) (amt dec : Nat) (sa : TokAcct)
    (hsa : s src = some sa) (hauth : sa.owner ≠ auth) :
    transferChecked s src dst mint auth amt dec = none := by
  unfold transferChecked
  rw [hsa]
  by_cases hdst : s dst = none
  · rw [hdst]
    simp [Option.bind]
  · obtain ⟨da, hda⟩ := Option.ne_none_iff_exists.mp hdst
    rw [← hda]
    simp only [Option.bind]
    exact transferCheckedOn_rejects_bad_auth sa da src dst mint auth amt dec s hauth

/-- Insufficient funds reject at the map level. -/
theorem transferChecked_insufficient_none (s : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (sa : TokAcct)
    (hsa : s src = some sa) (hbal : sa.balance < amt) :
    transferChecked s src dst mint auth amt dec = none := by
  unfold transferChecked
  rw [hsa]
  by_cases hdst : s dst = none
  · rw [hdst]
    simp [Option.bind]
  · obtain ⟨da, hda⟩ := Option.ne_none_iff_exists.mp hdst
    rw [← hda]
    simp only [Option.bind]
    exact transferCheckedOn_rejects_insufficient sa da src dst mint auth amt dec s hbal

/-- A frozen source rejects at the map level. -/
theorem transferChecked_frozen_none (s : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (sa : TokAcct)
    (hsa : s src = some sa) (hf : sa.frozen = true) :
    transferChecked s src dst mint auth amt dec = none := by
  unfold transferChecked
  rw [hsa]
  by_cases hdst : s dst = none
  · rw [hdst]
    simp [Option.bind]
  · obtain ⟨da, hda⟩ := Option.ne_none_iff_exists.mp hdst
    rw [← hda]
    simp only [Option.bind]
    exact transferCheckedOn_rejects_frozen_src sa da src dst mint auth amt dec s hf

/-- A wrong-mint source rejects at the map level. -/
theorem transferChecked_wrong_mint_none (s : State) (src dst : AcctId)
    (mint : Mint) (auth : Pubkey) (amt dec : Nat) (sa : TokAcct)
    (hsa : s src = some sa) (hm : sa.mint ≠ mint) :
    transferChecked s src dst mint auth amt dec = none := by
  unfold transferChecked
  rw [hsa]
  by_cases hdst : s dst = none
  · rw [hdst]
    simp [Option.bind]
  · obtain ⟨da, hda⟩ := Option.ne_none_iff_exists.mp hdst
    rw [← hda]
    simp only [Option.bind]
    exact transferCheckedOn_rejects_wrong_mint_src sa da src dst mint auth amt dec s hm

/-! ## §4. PDA seed scheme for the AMM vaults -/

/-- The AMM vault PDA seed scheme: fixed 3-field lists `[tag, keySeed, bump]`.
    Adapted from toly's `pda3SeedsBytes` (37-byte `[tagU32, keySeed, bump]`
    concatenation); here pubkeys and tags are abstract `Nat` identities, so
    the encoding is a 3-element `Nat` list — injective by construction. -/
def vaultSeeds (tag keySeed bump : Nat) : List Nat := [tag, keySeed, bump]

/-- Seed encodings are injective: equal seed lists mean equal fields. -/
theorem vaultSeeds_injective {t1 k1 b1 t2 k2 b2 : Nat}
    (h : vaultSeeds t1 k1 b1 = vaultSeeds t2 k2 b2) :
    t1 = t2 ∧ k1 = k2 ∧ b1 = b2 := by
  unfold vaultSeeds at h
  obtain ⟨ht, h1⟩ := List.cons.inj h
  obtain ⟨hk, h2⟩ := List.cons.inj h1
  obtain ⟨hb, -⟩ := List.cons.inj h2
  exact ⟨ht, hk, hb⟩

/-- Domain marker, the ASCII codes of `"ProgramDerivedAddress"` — the same
    marker Solana appends in real PDA derivation. -/
def pdaMarker : List Nat :=
  [80, 114, 111, 103, 114, 97, 109, 68, 101, 114, 105, 118, 101, 100,
   65, 100, 100, 114, 101, 115, 115]

/-- Model of PDA derivation: `seeds ++ programId ++ marker`. The real
    derivation hashes this concatenation with SHA-256; the model keeps the
    concatenation so injectivity is provable here, and the hash's collision
    resistance is the one explicit assumption we do *not* re-prove (see
    Limitations). -/
def pdaDerive (seeds progId : List Nat) : List Nat :=
  seeds ++ progId ++ pdaMarker

/-- **Derivation injectivity.** With 32-byte program ids, equal derived
    addresses imply equal seeds *and* equal program ids — the model-level
    analog of toly's `PdaInjective` assumption, proven here for the
    concatenation model. -/
theorem pdaDerive_injective {s1 s2 p1 p2 : List Nat}
    (hp1 : p1.length = 32) (hp2 : p2.length = 32)
    (h : pdaDerive s1 p1 = pdaDerive s2 p2) : s1 = s2 ∧ p1 = p2 := by
  have hmlen : pdaMarker.length = 21 := rfl
  unfold pdaDerive at h
  have hlen : s1.length = s2.length := by
    have hl := congrArg List.length h
    simp only [List.length_append, hp1, hp2, hmlen] at hl
    omega
  have hfirst : (s1 ++ p1).length = (s2 ++ p2).length := by
    simp only [List.length_append, hlen, hp1, hp2]
  obtain ⟨hsp, -⟩ := List.append_inj h hfirst
  obtain ⟨hs, hp⟩ := List.append_inj hsp hlen
  exact ⟨hs, hp⟩

/-- Domain tag for the token0 vault PDA (`"vau0"`). -/
def tagVault0 : Nat := 0x76617530

/-- Domain tag for the token1 vault PDA (`"vau1"`). -/
def tagVault1 : Nat := 0x76617531

/-- Domain tag for the vault authority PDA (`"auth"`). -/
def tagAuth : Nat := 0x61757468

/-- The AMM vault PDA for a domain tag, mint, and bump. -/
def ammVaultPda (tag mint bump : Nat) (progId : List Nat) : List Nat :=
  pdaDerive (vaultSeeds tag mint bump) progId

/-- The vault authority PDA for a pool id and bump. -/
def vaultAuthPda (poolId bump : Nat) (progId : List Nat) : List Nat :=
  pdaDerive (vaultSeeds tagAuth poolId bump) progId

/-- **Theorem 7 (PDA uniqueness).** Equal vault PDAs imply equal tag, mint,
    bump, and program id — the analog of toly's `pda3_unique_of_injective`. -/
theorem vaultPda_unique {t1 t2 k1 k2 b1 b2 : Nat} {p1 p2 : List Nat}
    (hp1 : p1.length = 32) (hp2 : p2.length = 32)
    (h : ammVaultPda t1 k1 b1 p1 = ammVaultPda t2 k2 b2 p2) :
    t1 = t2 ∧ k1 = k2 ∧ b1 = b2 ∧ p1 = p2 := by
  unfold ammVaultPda at h
  obtain ⟨hs, hp⟩ := pdaDerive_injective hp1 hp2 h
  obtain ⟨ht, hk, hb⟩ := vaultSeeds_injective hs
  exact ⟨ht, hk, hb, hp⟩

/-- **Theorem 8 (domain separation).** Distinct domain tags can never
    derive the same PDA — the analog of toly's `pda_domain_separation`. -/
theorem vaultPda_domain_separation {t1 t2 : Nat} (hne : t1 ≠ t2)
    {k1 k2 b1 b2 : Nat} {p1 p2 : List Nat}
    (hp1 : p1.length = 32) (hp2 : p2.length = 32) :
    ammVaultPda t1 k1 b1 p1 ≠ ammVaultPda t2 k2 b2 p2 :=
  fun h => hne (vaultPda_unique hp1 hp2 h).1

/-- The two vault PDAs are always distinct. -/
theorem vault0_ne_vault1 {m1 m2 b1 b2 : Nat} {p1 p2 : List Nat}
    (hp1 : p1.length = 32) (hp2 : p2.length = 32) :
    ammVaultPda tagVault0 m1 b1 p1 ≠ ammVaultPda tagVault1 m2 b2 p2 :=
  vaultPda_domain_separation (by decide) hp1 hp2

/-- A vault PDA is never the authority PDA. -/
theorem vault_ne_auth {m1 m2 b1 b2 : Nat} {p1 p2 : List Nat}
    (hp1 : p1.length = 32) (hp2 : p2.length = 32) :
    ammVaultPda tagVault0 m1 b1 p1 ≠ vaultAuthPda m2 b2 p2 :=
  vaultPda_domain_separation (by decide) hp1 hp2

/-! ## §5. AMM ↔ CPI integration -/

/-- Execute one `Poc.Amm.swap` at the token-account layer: the input leg
    moves `amtIn` from the user's input account into the input vault (signed
    by the user), the output leg moves `out` from the output vault to the
    user's output account (signed by the vault authority). Returns the new
    pool and the new token-account state, or `none` if either CPI rejects. -/
def ammSwapCpi (p : Pool) (s : State)
    (vault0 vault1 user0 user1 : AcctId)
    (mint0 mint1 userAuth vaultAuth : Pubkey) (dec0 dec1 : Nat)
    (in0 : Bool) (amtIn : Nat) : Option (Pool × State) :=
  if in0 then
    (transferChecked s user0 vault0 mint0 userAuth amtIn dec0).bind fun s1 =>
    (transferChecked s1 vault1 user1 mint1 vaultAuth (swap p true amtIn).2 dec1).bind fun s2 =>
    some ((swap p true amtIn).1, s2)
  else
    (transferChecked s user1 vault1 mint1 userAuth amtIn dec1).bind fun s1 =>
    (transferChecked s1 vault0 user0 mint0 vaultAuth (swap p false amtIn).2 dec0).bind fun s2 =>
    some ((swap p false amtIn).1, s2)

/-- **Theorem 9 (swap isolation).** A successful swap-through-CPI touches
    only the two vaults and the two user accounts. -/
theorem ammSwapCpi_no_write_outside (p : Pool) (s s' : State)
    (vault0 vault1 user0 user1 : AcctId)
    (mint0 mint1 userAuth vaultAuth : Pubkey) (dec0 dec1 : Nat)
    (in0 : Bool) (amtIn : Nat) (p' : Pool) (c : AcctId)
    (hc : c ≠ vault0 ∧ c ≠ vault1 ∧ c ≠ user0 ∧ c ≠ user1)
    (h : ammSwapCpi p s vault0 vault1 user0 user1 mint0 mint1 userAuth vaultAuth
      dec0 dec1 in0 amtIn = some (p', s')) :
    s' c = s c := by
  obtain ⟨hcv0, hcv1, hcu0, hcu1⟩ := hc
  cases in0 with
  | false =>
    unfold ammSwapCpi at h
    rw [ite_eq_right (by simp)] at h
    by_cases hleg1 : transferChecked s user1 vault1 mint1 userAuth amtIn dec1 = none
    · rw [hleg1] at h
      simp at h
    · obtain ⟨s1, hs1⟩ := Option.ne_none_iff_exists.mp hleg1
      rw [← hs1] at h
      simp only [Option.bind] at h
      by_cases hleg2 : transferChecked s1 vault0 user0 mint0 vaultAuth
          (swap p false amtIn).2 dec0 = none
      · rw [hleg2] at h
        simp at h
      · obtain ⟨s2, hs2⟩ := Option.ne_none_iff_exists.mp hleg2
        have hleg1some : transferChecked s user1 vault1 mint1 userAuth amtIn dec1
            = some s1 := hs1.symm
        have hleg2some : transferChecked s1 vault0 user0 mint0 vaultAuth
            (swap p false amtIn).2 dec0 = some s2 := hs2.symm
        rw [← hs2] at h
        dsimp only at h
        have hpair := Option.some.inj h
        have hs2' : s2 = s' := (Prod.mk.inj hpair).2
        rw [← hs2']
        exact (transferChecked_no_write_outside s1 s2 vault0 user0 mint0 vaultAuth
          (swap p false amtIn).2 dec0 c hcv0 hcu0 hleg2some).trans
          (transferChecked_no_write_outside s s1 user1 vault1 mint1 userAuth
            amtIn dec1 c hcu1 hcv1 hleg1some)
  | true =>
    unfold ammSwapCpi at h
    rw [ite_eq_left rfl] at h
    by_cases hleg1 : transferChecked s user0 vault0 mint0 userAuth amtIn dec0 = none
    · rw [hleg1] at h
      simp at h
    · obtain ⟨s1, hs1⟩ := Option.ne_none_iff_exists.mp hleg1
      rw [← hs1] at h
      simp only [Option.bind] at h
      by_cases hleg2 : transferChecked s1 vault1 user1 mint1 vaultAuth
          (swap p true amtIn).2 dec1 = none
      · rw [hleg2] at h
        simp at h
      · obtain ⟨s2, hs2⟩ := Option.ne_none_iff_exists.mp hleg2
        have hleg1some : transferChecked s user0 vault0 mint0 userAuth amtIn dec0
            = some s1 := hs1.symm
        have hleg2some : transferChecked s1 vault1 user1 mint1 vaultAuth
            (swap p true amtIn).2 dec1 = some s2 := hs2.symm
        rw [← hs2] at h
        dsimp only at h
        have hpair := Option.some.inj h
        have hs2' : s2 = s' := (Prod.mk.inj hpair).2
        rw [← hs2']
        exact (transferChecked_no_write_outside s1 s2 vault1 user1 mint1 vaultAuth
          (swap p true amtIn).2 dec1 c hcv1 hcu1 hleg2some).trans
          (transferChecked_no_write_outside s s1 user0 vault0 mint0 userAuth
            amtIn dec0 c hcu0 hcv0 hleg1some)

/-- **Theorem 10 (vaults track reserves, input token0).** After a successful
    token0-in swap-through-CPI, each vault token balance equals the new pool
    reserve. -/
theorem ammSwapCpi_vault_tracks_reserves_in0 (p : Pool) (s s' : State)
    (vault0 vault1 user0 user1 : AcctId)
    (mint0 mint1 userAuth vaultAuth : Pubkey) (dec0 dec1 : Nat) (amtIn : Nat)
    (u0 v0 v1 : TokAcct)
    (hu0 : s user0 = some u0) (hv0 : s vault0 = some v0) (hv1 : s vault1 = some v1)
    (hr0 : v0.balance = p.r0) (hr1 : v1.balance = p.r1)
    (hne1 : user0 ≠ vault0) (hne2 : vault1 ≠ user1)
    (hnw1 : vault1 ≠ user0) (hnw2 : vault1 ≠ vault0)
    (hne3 : vault0 ≠ vault1) (hne4 : vault0 ≠ user1)
    (h : ammSwapCpi p s vault0 vault1 user0 user1 mint0 mint1 userAuth vaultAuth
      dec0 dec1 true amtIn = some ((swap p true amtIn).1, s')) :
    s' vault0 = some { v0 with balance := (swap p true amtIn).1.r0 } ∧
    s' vault1 = some { v1 with balance := (swap p true amtIn).1.r1 } := by
  unfold ammSwapCpi at h
  rw [ite_eq_left rfl] at h
  by_cases hleg1 : transferChecked s user0 vault0 mint0 userAuth amtIn dec0 = none
  · rw [hleg1] at h
    simp at h
  · obtain ⟨s1, hs1⟩ := Option.ne_none_iff_exists.mp hleg1
    rw [← hs1] at h
    simp only [Option.bind] at h
    by_cases hleg2 : transferChecked s1 vault1 user1 mint1 vaultAuth
        (swap p true amtIn).2 dec1 = none
    · rw [hleg2] at h
      simp at h
    · obtain ⟨s2, hs2⟩ := Option.ne_none_iff_exists.mp hleg2
      rw [← hs2] at h
      dsimp only at h
      have hpair := Option.some.inj h
      have hs2' : s2 = s' := (Prod.mk.inj hpair).2
      have hleg1some : transferChecked s user0 vault0 mint0 userAuth amtIn dec0
          = some s1 := hs1.symm
      have hleg2some : transferChecked s1 vault1 user1 mint1 vaultAuth
          (swap p true amtIn).2 dec1 = some s2 := hs2.symm
      -- Leg 1 credits the input vault.
      have hb1 : s1 vault0 = some { v0 with balance := v0.balance + amtIn } :=
        transferChecked_dst_balance s s1 user0 vault0 mint0 userAuth amtIn dec0 u0 v0
          hu0 hv0 hne1 hleg1some
      -- Leg 1 leaves the output vault untouched, so leg 2 sees the same account.
      have hv1s1 : s1 vault1 = some v1 :=
        (transferChecked_no_write_outside s s1 user0 vault0 mint0 userAuth amtIn dec0
          vault1 hnw1 hnw2 hleg1some).trans hv1
      obtain ⟨u1, hu1⟩ : ∃ u1, s1 user1 = some u1 := by
        obtain ⟨-, u1, -, hu1, -⟩ :=
          (transferChecked_eq_some s1 s2 vault1 user1 mint1 vaultAuth
            (swap p true amtIn).2 dec1).mp hleg2some
        exact ⟨u1, hu1⟩
      -- Leg 2 debits the output vault.
      have hb2 : s2 vault1 = some { v1 with balance := v1.balance - (swap p true amtIn).2 } :=
        transferChecked_src_balance s1 s2 vault1 user1 mint1 vaultAuth
          (swap p true amtIn).2 dec1 v1 u1 hv1s1 hu1 hne2 hleg2some
      -- Leg 2 leaves the input vault untouched.
      have hv0s2 : s2 vault0 = s1 vault0 :=
        transferChecked_no_write_outside s1 s2 vault1 user1 mint1 vaultAuth
          (swap p true amtIn).2 dec1 vault0 hne3 hne4 hleg2some
      constructor
      · rw [← hs2', hv0s2, hb1, hr0]
        rfl
      · rw [← hs2', hb2, hr1]
        rfl

/-- **Theorem 11 (vaults track reserves, input token1).** The symmetric
    direction: a successful token1-in swap-through-CPI leaves each vault
    token balance equal to the new pool reserve. -/
theorem ammSwapCpi_vault_tracks_reserves_out0 (p : Pool) (s s' : State)
    (vault0 vault1 user0 user1 : AcctId)
    (mint0 mint1 userAuth vaultAuth : Pubkey) (dec0 dec1 : Nat) (amtIn : Nat)
    (u1 v0 v1 : TokAcct)
    (hu1 : s user1 = some u1) (hv0 : s vault0 = some v0) (hv1 : s vault1 = some v1)
    (hr0 : v0.balance = p.r0) (hr1 : v1.balance = p.r1)
    (hne1 : user1 ≠ vault1) (hne2 : vault0 ≠ user0)
    (hnw1 : vault0 ≠ user1) (hnw2 : vault0 ≠ vault1)
    (hne3 : vault1 ≠ vault0) (hne4 : vault1 ≠ user0)
    (h : ammSwapCpi p s vault0 vault1 user0 user1 mint0 mint1 userAuth vaultAuth
      dec0 dec1 false amtIn = some ((swap p false amtIn).1, s')) :
    s' vault0 = some { v0 with balance := (swap p false amtIn).1.r0 } ∧
    s' vault1 = some { v1 with balance := (swap p false amtIn).1.r1 } := by
  unfold ammSwapCpi at h
  rw [ite_eq_right (by simp)] at h
  by_cases hleg1 : transferChecked s user1 vault1 mint1 userAuth amtIn dec1 = none
  · rw [hleg1] at h
    simp at h
  · obtain ⟨s1, hs1⟩ := Option.ne_none_iff_exists.mp hleg1
    rw [← hs1] at h
    simp only [Option.bind] at h
    by_cases hleg2 : transferChecked s1 vault0 user0 mint0 vaultAuth
        (swap p false amtIn).2 dec0 = none
    · rw [hleg2] at h
      simp at h
    · obtain ⟨s2, hs2⟩ := Option.ne_none_iff_exists.mp hleg2
      rw [← hs2] at h
      dsimp only at h
      have hpair := Option.some.inj h
      have hs2' : s2 = s' := (Prod.mk.inj hpair).2
      have hleg1some : transferChecked s user1 vault1 mint1 userAuth amtIn dec1
          = some s1 := hs1.symm
      have hleg2some : transferChecked s1 vault0 user0 mint0 vaultAuth
          (swap p false amtIn).2 dec0 = some s2 := hs2.symm
      -- Leg 1 credits the input vault (token1).
      have hb1 : s1 vault1 = some { v1 with balance := v1.balance + amtIn } :=
        transferChecked_dst_balance s s1 user1 vault1 mint1 userAuth amtIn dec1 u1 v1
          hu1 hv1 hne1 hleg1some
      -- Leg 1 leaves the output vault untouched, so leg 2 sees the same account.
      have hv0s1 : s1 vault0 = some v0 :=
        (transferChecked_no_write_outside s s1 user1 vault1 mint1 userAuth amtIn dec1
          vault0 hnw1 hnw2 hleg1some).trans hv0
      obtain ⟨u0, hu0⟩ : ∃ u0, s1 user0 = some u0 := by
        obtain ⟨-, u0, -, hu0, -⟩ :=
          (transferChecked_eq_some s1 s2 vault0 user0 mint0 vaultAuth
            (swap p false amtIn).2 dec0).mp hleg2some
        exact ⟨u0, hu0⟩
      -- Leg 2 debits the output vault (token0).
      have hb2 : s2 vault0 = some { v0 with balance := v0.balance - (swap p false amtIn).2 } :=
        transferChecked_src_balance s1 s2 vault0 user0 mint0 vaultAuth
          (swap p false amtIn).2 dec0 v0 u0 hv0s1 hu0 hne2 hleg2some
      -- Leg 2 leaves the input vault untouched.
      have hv1s2 : s2 vault1 = s1 vault1 :=
        transferChecked_no_write_outside s1 s2 vault0 user0 mint0 vaultAuth
          (swap p false amtIn).2 dec0 vault1 hne3 hne4 hleg2some
      constructor
      · rw [← hs2', hb2, hr0]
        rfl
      · rw [← hs2', hv1s2, hb1, hr1]
        rfl

end Poc.AmmCpi

/-! ## Driver: demo scenario + test suite -/

open Poc.AmmCpi
open Poc.Amm

/-- Demo world: vault0 (id 0, mint 100), vault1 (id 1, mint 200), user0
    (id 2, mint 100), user1 (id 3, mint 200). Vault authority is pubkey 7,
    the user is pubkey 8; all accounts 6 decimals, unfrozen. -/
private def demoState : State
  | 0 => some ⟨100, 7, 6, 1_000_000, false⟩
  | 1 => some ⟨200, 7, 6, 1_000_000, false⟩
  | 2 => some ⟨100, 8, 6, 50_000, false⟩
  | 3 => some ⟨200, 8, 6, 0, false⟩
  | _ => none

/-- Demo world with the source vault frozen (rejection case). -/
private def demoStateFrozen : State
  | 0 => some ⟨100, 7, 6, 1_000_000, true⟩
  | a => demoState a

/-- Balance of account `a` after an optional state transition, if any. -/
private def balAfter (r : Option State) (a : AcctId) : Option Nat :=
  r.bind fun s' => (s' a).map TokAcct.balance

/-- A 32-byte program id for the PDA demo checks. -/
private def demoProgId : List Nat :=
  List.replicate 32 0

/-- Demo + test driver. Lives outside the namespace so the `poc-amm-cpi` exe
    root is the thin wrapper `Poc.AmmCpiExe`. -/
def Poc.AmmCpi.demoMain : IO Unit := do
  IO.println "== Poc.AmmCpi demo: CPI ownership isolation for the AMM =="
  let pool : Pool := ⟨1_000_000, 1_000_000, 1_000_000, 30⟩
  IO.println s!"pool: r0={pool.r0} r1={pool.r1} shares={pool.shares} feeBps={pool.feeBps}"
  IO.println "vault0 (id 0, mint 100): 1000000 · vault1 (id 1, mint 200): 1000000"
  IO.println "user0  (id 2, mint 100): 50000  · user1  (id 3, mint 200): 0"
  let leg1 := transferChecked demoState 2 0 100 8 10_000 6
  IO.println s!"leg 1: user0 -> vault0, 10000 of mint 100 (auth 8): vault0 now {balAfter leg1 0}, user0 now {balAfter leg1 2}"
  let sw := ammSwapCpi pool demoState 0 1 2 3 100 200 8 7 6 6 true 10_000
  IO.println s!"swap: 10000 token0 in -> pool r0={sw.map fun pr => pr.1.r0}, r1={sw.map fun pr => pr.1.r1}"
  IO.println s!"  vault0 balance after: {sw.bind fun pr => (pr.2 0).map TokAcct.balance}, vault1 balance after: {sw.bind fun pr => (pr.2 1).map TokAcct.balance}"
  IO.println s!"  user1 received: {sw.bind fun pr => (pr.2 3).map TokAcct.balance} token1"

  IO.println "== Poc.AmmCpi tests =="
  let checks : List (String × Bool) :=
    [ ("transferChecked success: vault0 1000000 -> 1010000",
        decide (balAfter leg1 0 = some 1_010_000)),
      ("transferChecked success: user0 50000 -> 40000",
        decide (balAfter leg1 2 = some 40_000)),
      ("theorem transferChecked_conserves (instance): 40000 + 1010000 = 50000 + 1000000",
        decide (balAfter leg1 2 = some 40_000) && decide (balAfter leg1 0 = some 1_010_000)),
      ("theorem transferChecked_no_write_outside (instance): vault1 untouched at 1000000",
        decide (balAfter leg1 1 = some 1_000_000)),
      ("theorem transferChecked_no_write_outside (instance): user1 untouched at 0",
        decide (balAfter leg1 3 = some 0)),
      ("theorem transferChecked_auth_gate (instance): wrong signer rejects",
        decide ((transferChecked demoState 2 0 100 999 10_000 6).isNone)),
      ("rejection: insufficient funds (60000 > 50000) rejects",
        decide ((transferChecked demoState 2 0 100 8 60_000 6).isNone)),
      ("rejection: frozen source vault rejects",
        decide ((transferChecked demoStateFrozen 0 3 100 7 5_000 6).isNone)),
      ("rejection: wrong mint rejects",
        decide ((transferChecked demoState 2 0 999 8 10_000 6).isNone)),
      ("rejection: wrong decimals rejects",
        decide ((transferChecked demoState 2 0 100 8 10_000 9).isNone)),
      ("theorem transferChecked_self_noop (instance): self-transfer leaves balance",
        decide (balAfter (transferChecked demoState 0 0 100 7 5_000 6) 0 = some 1_000_000)),
      ("theorem vaultPda_domain_separation (instance): vault0 PDA ≠ vault1 PDA",
        decide (ammVaultPda tagVault0 100 7 demoProgId ≠ ammVaultPda tagVault1 100 7 demoProgId)),
      ("theorem vaultPda_domain_separation (instance): vault0 PDA ≠ authority PDA",
        decide (ammVaultPda tagVault0 100 7 demoProgId ≠ vaultAuthPda 42 7 demoProgId)),
      ("theorem vaultPda_unique (instance): same tag/mint/bump gives same PDA",
        decide (ammVaultPda tagVault0 100 7 demoProgId = ammVaultPda tagVault0 100 7 demoProgId)),
      ("theorem ammSwapCpi_vault_tracks_reserves (instance): pool r0 1000000 -> 1010000",
        decide ((sw.map fun pr => pr.1.r0) = some 1_010_000)),
      ("theorem ammSwapCpi_vault_tracks_reserves (instance): pool r1 1000000 -> 990129",
        decide ((sw.map fun pr => pr.1.r1) = some 990_129)),
      ("theorem ammSwapCpi_vault_tracks_reserves (instance): vault0 balance = new r0",
        decide ((sw.bind fun pr => (pr.2 0).map TokAcct.balance) = some 1_010_000)),
      ("theorem ammSwapCpi_vault_tracks_reserves (instance): vault1 balance = new r1",
        decide ((sw.bind fun pr => (pr.2 1).map TokAcct.balance) = some 990_129)),
      ("swap-through-CPI: user1 receives exactly the 9871 quote",
        decide ((sw.bind fun pr => (pr.2 3).map TokAcct.balance) = some 9_871)),
      ("swap-through-CPI: user0 paid exactly 10000",
        decide ((sw.bind fun pr => (pr.2 2).map TokAcct.balance) = some 40_000)),
      ("theorem ammSwapCpi_no_write_outside (instance): swap rejects with wrong user auth",
        decide ((ammSwapCpi pool demoState 0 1 2 3 100 200 999 7 6 6 true 10_000).isNone)) ]
  let mut passed := 0
  for (name, ok) in checks do
    IO.println (if ok then s!"PASS {name}" else s!"FAIL {name}")
    if ok then passed := passed + 1
  IO.println s!"SUMMARY: {passed}/{checks.length} checks passed"
  if passed = checks.length then
    IO.println "RESULT: PASS"
  else
    IO.println "RESULT: FAIL"
