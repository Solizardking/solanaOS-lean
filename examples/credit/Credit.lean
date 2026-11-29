/-
  Credit — Spike S1: a minimal SPL-backed credit-token program written in
  lean-svm's idiom, with kernel-checked conservation + no-double-redeem
  theorems over `SvmState`. Scratch spike code — not part of the client repo.

  Model (phase 1, per LEAN-SVM-EVAL §7): credits are SPL tokens issued
  against payment (1 lamport per credit in this spike), transferred between
  agents, and burned on redemption; the service honours the burn off-chain
  (no CPI into arbitrary service programs).

  Ledger account (program-owned, 72 bytes):
    [0]     initialized : u8
    [1]     bump        : u8   (PDA mint authority: ["cred", ledger_key, bump])
    [2]     decimals    : u8
    [8..40] mint        : Pubkey
    [40..48] paidIn     : u64  (total credits issued against payment)
    [48..56] redeemed   : u64  (total credits burned on redemption)
    [56..64] outstanding: u64  (paidIn - redeemed, maintained explicitly)

  Receipt account (program-owned, 16 bytes) — one per redemption right:
    [0]     used        : u8   (0 = fresh, 1 = redeemed)
    [8..16] amount      : u64  (amount redeemed through this receipt)

  Instructions (1-byte opcode):
    0 InitLedger   ix: [0, bump, decimals]
                   accounts: [ledger(W), mint]
    1 Issue        ix: [1, amount:u64, payment:u64]   (payment == amount, 1:1 spike rate)
                   accounts: [buyer(S), ledger(W), pdaAuth, mint(W), buyerAta(W), tokenProg, systemProg]
    2 Transfer     ix: [2, amount:u64]
                   accounts: [owner(S), ledger, fromAta(W), mint, toAta(W), tokenProg]
    3 Redeem       ix: [3, amount:u64]
                   accounts: [redeemer(S), ledger(W), receipt(W), userAta(W), mint(W), tokenProg]
-/
import LeanSVM
import Std.Tactic.BVDecide

open LeanSVM
open LeanSVM.CPI

namespace Credit

private abbrev tagCred : UInt32 := 0x64657263 -- "cred" LE

private abbrev lInit     : UInt64 := 0
private abbrev lBump     : UInt64 := 1
private abbrev lDec      : UInt64 := 2
private abbrev lMint     : UInt64 := 8
private abbrev lPaidIn   : UInt64 := 40
private abbrev lRedeemed : UInt64 := 48
private abbrev lOut      : UInt64 := 56
private abbrev lSize     : UInt64 := 72

private abbrev rUsed   : UInt64 := 0
private abbrev rAmount : UInt64 := 8
private abbrev rSize   : UInt64 := 16

/-- Custom error: this receipt has already been redeemed. -/
abbrev errDoubleRedeem : UInt64 := Err.custom 6001

/-! ### Factored accounting core (the state transitions the theorems cover) -/

/-- Issue step: `paidIn += amount`, `outstanding += amount` (checked). -/
@[inline] def issueStep (ledger : AccountView) (amount : UInt64) : SolanaM Unit := do
  let paidIn ← AccountView.readDataU64 ledger lPaidIn
  let out    ← AccountView.readDataU64 ledger lOut
  let newPaid ← checkedAdd64 paidIn amount
  let newOut  ← checkedAdd64 out amount
  AccountView.writeDataU64 ledger lPaidIn newPaid
  AccountView.writeDataU64 ledger lOut newOut

/-- Redeem step: requires a fresh receipt (`used == 0`), then
    `redeemed += amount`, `outstanding -= amount` (checked), and marks the
    receipt used with the redeemed amount. -/
@[inline] def redeemStep (ledger receipt : AccountView) (amount : UInt64) : SolanaM Unit := do
  let used ← AccountView.readDataU8 receipt rUsed
  SolanaM.require (used == 0) errDoubleRedeem
  let red ← AccountView.readDataU64 ledger lRedeemed
  let out ← AccountView.readDataU64 ledger lOut
  let newRed ← checkedAdd64 red amount
  let newOut ← checkedSub64 out amount Err.insufficientFunds
  AccountView.writeDataU64 ledger lRedeemed newRed
  AccountView.writeDataU64 ledger lOut newOut
  AccountView.writeDataU8 receipt rUsed 1
  AccountView.writeDataU64 receipt rAmount amount

/-! ### Instruction handlers -/

@[noinline] private def handleInit (a0 : AccountView) (progId ixPtr : Ptr) (ixLen : UInt64) : SolanaM Unit := do
  SolanaM.require (ixLen >= 3) Err.invalidInstructionData
  let ledger := a0
  let mint ← AccountView.nextCursor ledger
  SolanaM.require (← AccountView.isWritable ledger) Err.invalidAccountData
  SolanaM.require (← pubkeyEq (AccountView.ownerPtr ledger) progId) Err.illegalOwner
  SolanaM.require ((← AccountView.dataLen ledger) == lSize) Err.invalidAccountData
  SolanaM.require ((← AccountView.readDataU8 ledger lInit) == 0) Err.accountAlreadyInitialized
  let bump ← loadU8 ixPtr 1
  let dec  ← loadU8 ixPtr 2
  zeroWords (AccountView.dataPtr ledger) 0 (lSize >>> 3)
  AccountView.writeDataU8  ledger lInit 1
  AccountView.writeDataU8  ledger lBump bump
  AccountView.writeDataU8  ledger lDec dec
  pubkeyCopy (AccountView.dataPtr ledger + lMint) (AccountView.keyPtr mint)
  log "credit: ledger initialized"

@[noinline] private def handleIssue (a0 : AccountView) (progId ixPtr : Ptr) (ixLen : UInt64) : SolanaM Unit := do
  SolanaM.require (ixLen >= 17) Err.invalidInstructionData
  let buyer    := a0
  let ledger   ← AccountView.nextCursor buyer
  let pdaAuth  ← AccountView.nextCursor ledger
  let mint     ← AccountView.nextCursor pdaAuth
  let buyerAta ← AccountView.nextCursor mint
  let tokProg  ← AccountView.nextCursor buyerAta
  let sysProg  ← AccountView.nextCursor tokProg
  SolanaM.require (← AccountView.isSigner buyer) Err.missingRequiredSignature
  SolanaM.require (← AccountView.isWritable ledger) Err.invalidAccountData
  SolanaM.require (← pubkeyEq (AccountView.ownerPtr ledger) progId) Err.illegalOwner
  SolanaM.require ((← AccountView.dataLen ledger) == lSize) Err.invalidAccountData
  SolanaM.require ((← AccountView.readDataU8 ledger lInit) == 1) Err.uninitializedAccount
  checkTokenOr2022Prog tokProg
  checkSystemProg sysProg
  SolanaM.require (← pubkeyEq (AccountView.dataPtr ledger + lMint) (AccountView.keyPtr mint)) Err.invalidAccountData
  let amount  ← loadU64 ixPtr 1
  let payment ← loadU64 ixPtr 9
  SolanaM.require (amount > 0) Err.invalidArgument
  SolanaM.require (payment == amount) Err.invalidArgument
  systemTransfer sysProg buyer ledger payment
  let bump ← AccountView.readDataU8 ledger lBump
  tokenMintToSigned tokProg mint buyerAta pdaAuth amount tagCred (AccountView.keyPtr ledger) bump
  issueStep ledger amount
  log "credit: issued"

@[noinline] private def handleTransfer (a0 : AccountView) (progId ixPtr : Ptr) (ixLen : UInt64) : SolanaM Unit := do
  SolanaM.require (ixLen >= 9) Err.invalidInstructionData
  let owner   := a0
  let ledger  ← AccountView.nextCursor owner
  let fromAta ← AccountView.nextCursor ledger
  let mint    ← AccountView.nextCursor fromAta
  let toAta   ← AccountView.nextCursor mint
  let tokProg ← AccountView.nextCursor toAta
  SolanaM.require (← AccountView.isSigner owner) Err.missingRequiredSignature
  SolanaM.require (← pubkeyEq (AccountView.ownerPtr ledger) progId) Err.illegalOwner
  SolanaM.require ((← AccountView.dataLen ledger) == lSize) Err.invalidAccountData
  SolanaM.require ((← AccountView.readDataU8 ledger lInit) == 1) Err.uninitializedAccount
  checkTokenOr2022Prog tokProg
  SolanaM.require (← pubkeyEq (AccountView.dataPtr ledger + lMint) (AccountView.keyPtr mint)) Err.invalidAccountData
  let amount ← loadU64 ixPtr 1
  SolanaM.require (amount > 0) Err.invalidArgument
  let dec ← AccountView.readDataU8 ledger lDec
  tokenTransferChecked tokProg fromAta mint toAta owner amount dec
  log "credit: transferred"

@[noinline] private def handleRedeem (a0 : AccountView) (progId ixPtr : Ptr) (ixLen : UInt64) : SolanaM Unit := do
  SolanaM.require (ixLen >= 9) Err.invalidInstructionData
  let redeemer := a0
  let ledger   ← AccountView.nextCursor redeemer
  let receipt  ← AccountView.nextCursor ledger
  let userAta  ← AccountView.nextCursor receipt
  let mint     ← AccountView.nextCursor userAta
  let tokProg  ← AccountView.nextCursor mint
  SolanaM.require (← AccountView.isSigner redeemer) Err.missingRequiredSignature
  SolanaM.require (← AccountView.isWritable ledger) Err.invalidAccountData
  SolanaM.require (← AccountView.isWritable receipt) Err.invalidAccountData
  SolanaM.require (← pubkeyEq (AccountView.ownerPtr ledger) progId) Err.illegalOwner
  SolanaM.require (← pubkeyEq (AccountView.ownerPtr receipt) progId) Err.illegalOwner
  SolanaM.require ((← AccountView.dataLen ledger) == lSize) Err.invalidAccountData
  SolanaM.require ((← AccountView.dataLen receipt) == rSize) Err.invalidAccountData
  SolanaM.require ((← AccountView.readDataU8 ledger lInit) == 1) Err.uninitializedAccount
  checkTokenOr2022Prog tokProg
  SolanaM.require (← pubkeyEq (AccountView.dataPtr ledger + lMint) (AccountView.keyPtr mint)) Err.invalidAccountData
  let amount ← loadU64 ixPtr 1
  SolanaM.require (amount > 0) Err.invalidArgument
  tokenBurn tokProg userAta mint redeemer amount
  redeemStep ledger receipt amount
  log "credit: redeemed (burn on-chain; service honours off-chain)"

def entrypoint (input : Ptr) : SolanaM Unit := do
  let (n, a0, ix, progId) ← Input.parseIxOnly input
  SolanaM.require (ix.len >= 1) Err.invalidInstructionData
  let op ← loadU8 ix.ptr 0
  if op == 0 then
    SolanaM.require (n >= 2) Err.notEnoughAccountKeys
    handleInit a0 progId ix.ptr ix.len
  else if op == 1 then
    SolanaM.require (n >= 7) Err.notEnoughAccountKeys
    handleIssue a0 progId ix.ptr ix.len
  else if op == 2 then
    SolanaM.require (n >= 6) Err.notEnoughAccountKeys
    handleTransfer a0 progId ix.ptr ix.len
  else if op == 3 then
    SolanaM.require (n >= 6) Err.notEnoughAccountKeys
    handleRedeem a0 progId ix.ptr ix.len
  else
    SolanaM.fail Err.invalidInstructionData

/-! ### Formal verification (kernel-checked, zero `sorry`)

The conservation invariant, in exact `Nat` arithmetic (no u64 wraparound —
the checked ops fail rather than wrap, and the theorems' hypotheses are
exactly those runtime checks):

  outstanding + redeemed = paidIn      ⟺      outstanding = paidIn − redeemed
-/

/-- Field addresses inside the serialized account, for theorem statements. -/
private abbrev paidAddr (ledger : AccountView) : Ptr := ledger + (ABI.accDataOffset + lPaidIn)
private abbrev redAddr  (ledger : AccountView) : Ptr := ledger + (ABI.accDataOffset + lRedeemed)
private abbrev outAddr  (ledger : AccountView) : Ptr := ledger + (ABI.accDataOffset + lOut)
private abbrev flagAddr (receipt : AccountView) : Ptr := receipt + (ABI.accDataOffset + rUsed)
private abbrev amtAddr  (receipt : AccountView) : Ptr := receipt + (ABI.accDataOffset + rAmount)

/-- (a) Conservation under issue: a successful `issueStep` preserves
    `outstanding + redeemed = paidIn`, advancing `paidIn` and `outstanding`
    by exactly `amount` and leaving `redeemed` untouched. -/
theorem issueStep_preserves_conservation
    (ledger amount : UInt64) (s : SvmState)
    (hbP : paidAddr ledger ≤ 0xFFFFFFFFFFFFFFF7)
    (hbR : redAddr ledger ≤ 0xFFFFFFFFFFFFFFF7)
    (hbO : outAddr ledger ≤ 0xFFFFFFFFFFFFFFF7)
    (hnoovfP : s.readU64 (paidAddr ledger) + amount ≥ s.readU64 (paidAddr ledger))
    (hnoovfO : s.readU64 (outAddr ledger) + amount ≥ s.readU64 (outAddr ledger))
    (hinv : (s.readU64 (outAddr ledger)).toNat + (s.readU64 (redAddr ledger)).toNat
          = (s.readU64 (paidAddr ledger)).toNat) :
    let (code, s') := SolanaM.runEntry (issueStep ledger amount) s
    code = 0 ∧
    (s'.readU64 (outAddr ledger)).toNat + (s'.readU64 (redAddr ledger)).toNat
      = (s'.readU64 (paidAddr ledger)).toNat ∧
    s'.readU64 (paidAddr ledger) = s.readU64 (paidAddr ledger) + amount ∧
    s'.readU64 (outAddr ledger) = s.readU64 (outAddr ledger) + amount ∧
    s'.readU64 (redAddr ledger) = s.readU64 (redAddr ledger) := by
  unfold SolanaM.runEntry issueStep
  unfold AccountView.readDataU64 AccountView.writeDataU64
  unfold checkedAdd64 SolanaM.require SolanaM.fail
  unfold rawLoadU64 rawStoreU64
  simp only [Bind.bind, Pure.pure, SolanaM.bind, SolanaM.pure, hnoovfP, hnoovfO, decide_true, ↓reduceIte]
  have hdPR : paidAddr ledger + 8 ≤ redAddr ledger ∨ redAddr ledger + 8 ≤ paidAddr ledger := by
    unfold paidAddr redAddr; bv_decide
  have hdPO : paidAddr ledger + 8 ≤ outAddr ledger ∨ outAddr ledger + 8 ≤ paidAddr ledger := by
    unfold paidAddr outAddr; bv_decide
  have hdRO : redAddr ledger + 8 ≤ outAddr ledger ∨ outAddr ledger + 8 ≤ redAddr ledger := by
    unfold redAddr outAddr; bv_decide
  rw [SvmState.readU64_writeU64_disjoint _ (outAddr ledger) (paidAddr ledger) _ hdPO.symm hbO hbP,
      SvmState.readU64_writeU64_same _ (paidAddr ledger) _,
      SvmState.readU64_writeU64_same _ (outAddr ledger) _,
      SvmState.readU64_writeU64_disjoint _ (outAddr ledger) (redAddr ledger) _ hdRO.symm hbO hbR,
      SvmState.readU64_writeU64_disjoint _ (paidAddr ledger) (redAddr ledger) _ hdPR hbP hbR]
  refine ⟨trivial, ?_, rfl, rfl, rfl⟩
  have hP : (s.readU64 (paidAddr ledger) + amount).toNat
      = (s.readU64 (paidAddr ledger)).toNat + amount.toNat := by
    rw [UInt64.toNat_add]
    exact Nat.mod_eq_of_lt (by
      have h := UInt64.le_iff_toNat_le.mp hnoovfP
      rw [UInt64.toNat_add] at h
      have hb1 : (s.readU64 (paidAddr ledger)).toNat < 2 ^ 64 := UInt64.toNat_lt _
      have hb2 : amount.toNat < 2 ^ 64 := UInt64.toNat_lt _
      omega)
  have hO : (s.readU64 (outAddr ledger) + amount).toNat
      = (s.readU64 (outAddr ledger)).toNat + amount.toNat := by
    rw [UInt64.toNat_add]
    exact Nat.mod_eq_of_lt (by
      have h := UInt64.le_iff_toNat_le.mp hnoovfO
      rw [UInt64.toNat_add] at h
      have hb1 : (s.readU64 (outAddr ledger)).toNat < 2 ^ 64 := UInt64.toNat_lt _
      have hb2 : amount.toNat < 2 ^ 64 := UInt64.toNat_lt _
      omega)
  rw [hP, hO]
  omega

/-- Helper frame lemma: a single-byte write outside `[b, b+8)` does not
    disturb a `readU64` at `b` (with the usual no-wrap bound on `b`). -/
private theorem readU64_writeU8_outside (s : SvmState) (a : UInt64) (v : UInt8) (b : UInt64)
    (hb : b ≤ 0xFFFFFFFFFFFFFFF7)
    (h : b + 8 ≤ a ∨ a + 1 ≤ b) :
    (s.writeU8 a v).readU64 b = s.readU64 b := by
  have hk : ∀ k : UInt64, k < 8 → (b + k == a) = false := by
    intro k _
    rw [beq_eq_false_iff_ne]
    bv_decide
  unfold SvmState.readU64 SvmState.readU32 SvmState.writeU8
  simp only
  have p41 : b + 4 + 1 = b + 5 := by bv_decide
  have p42 : b + 4 + 2 = b + 6 := by bv_decide
  have p43 : b + 4 + 3 = b + 7 := by bv_decide
  have p0 : b + 0 = b := by bv_decide
  have e0 := hk 0 (by decide); rw [p0] at e0
  have e1 := hk 1 (by decide)
  have e2 := hk 2 (by decide)
  have e3 := hk 3 (by decide)
  have e4 := hk 4 (by decide)
  have e5 := hk 5 (by decide)
  have e6 := hk 6 (by decide)
  have e7 := hk 7 (by decide)
  simp [p41, p42, p43, e0, e1, e2, e3, e4, e5, e6, e7]

/-- (a) Conservation under redeem: a successful `redeemStep` preserves
    `outstanding + redeemed = paidIn`, advancing `redeemed` by `amount`,
    decreasing `outstanding` by `amount`, leaving `paidIn` untouched.
    `hdisj` says the receipt's data region and the ledger's counter region
    do not overlap (true for any two distinct serialized accounts). -/
theorem redeemStep_preserves_conservation
    (ledger receipt amount : UInt64) (s : SvmState)
    (hbP : paidAddr ledger ≤ 0xFFFFFFFFFFFFFFF7)
    (hbR : redAddr ledger ≤ 0xFFFFFFFFFFFFFFF7)
    (hbO : outAddr ledger ≤ 0xFFFFFFFFFFFFFFF7)
    (hbA : amtAddr receipt ≤ 0xFFFFFFFFFFFFFFF7)
    (hbL : ledger ≤ 0xFFFFFFFFFFFFFF67)
    (hbRc : receipt ≤ 0xFFFFFFFFFFFFFF97)
    (hdisj : amtAddr receipt + 8 ≤ paidAddr ledger ∨ outAddr ledger + 8 ≤ flagAddr receipt)
    (hfresh : s.readU8 (flagAddr receipt) = 0)
    (hnoovfR : s.readU64 (redAddr ledger) + amount ≥ s.readU64 (redAddr ledger))
    (hsuff : s.readU64 (outAddr ledger) ≥ amount)
    (hinv : (s.readU64 (outAddr ledger)).toNat + (s.readU64 (redAddr ledger)).toNat
          = (s.readU64 (paidAddr ledger)).toNat) :
    let (code, s') := SolanaM.runEntry (redeemStep ledger receipt amount) s
    code = 0 ∧
    (s'.readU64 (outAddr ledger)).toNat + (s'.readU64 (redAddr ledger)).toNat
      = (s'.readU64 (paidAddr ledger)).toNat ∧
    s'.readU64 (paidAddr ledger) = s.readU64 (paidAddr ledger) ∧
    s'.readU64 (redAddr ledger) = s.readU64 (redAddr ledger) + amount ∧
    s'.readU64 (outAddr ledger) = s.readU64 (outAddr ledger) - amount := by
  unfold SolanaM.runEntry redeemStep
  unfold AccountView.readDataU8 AccountView.readDataU64 AccountView.writeDataU64 AccountView.writeDataU8
  unfold checkedAdd64 checkedSub64 SolanaM.require SolanaM.fail
  unfold rawLoadU8 rawLoadU64 rawStoreU64 rawStoreU8
  have hbeq : (s.readU8 (flagAddr receipt) == 0) = true := beq_iff_eq.mpr hfresh
  simp only [Bind.bind, Pure.pure, SolanaM.bind, SolanaM.pure, hbeq, hnoovfR, hsuff, decide_true, ↓reduceIte]
  have hdPR : paidAddr ledger + 8 ≤ redAddr ledger ∨ redAddr ledger + 8 ≤ paidAddr ledger := by
    unfold paidAddr redAddr; bv_decide
  have hdPO : paidAddr ledger + 8 ≤ outAddr ledger ∨ outAddr ledger + 8 ≤ paidAddr ledger := by
    unfold paidAddr outAddr; bv_decide
  have hdRO : redAddr ledger + 8 ≤ outAddr ledger ∨ outAddr ledger + 8 ≤ redAddr ledger := by
    unfold redAddr outAddr; bv_decide
  unfold amtAddr paidAddr outAddr flagAddr at hdisj
  have hAP : amtAddr receipt + 8 ≤ paidAddr ledger ∨ paidAddr ledger + 8 ≤ amtAddr receipt := by
    unfold amtAddr paidAddr; bv_decide
  have hAR : amtAddr receipt + 8 ≤ redAddr ledger ∨ redAddr ledger + 8 ≤ amtAddr receipt := by
    unfold amtAddr redAddr; bv_decide
  have hAO : amtAddr receipt + 8 ≤ outAddr ledger ∨ outAddr ledger + 8 ≤ amtAddr receipt := by
    unfold amtAddr outAddr; bv_decide
  have hFP : paidAddr ledger + 8 ≤ flagAddr receipt ∨ flagAddr receipt + 1 ≤ paidAddr ledger := by
    unfold paidAddr flagAddr; bv_decide
  have hFR : redAddr ledger + 8 ≤ flagAddr receipt ∨ flagAddr receipt + 1 ≤ redAddr ledger := by
    unfold redAddr flagAddr; bv_decide
  have hFO : outAddr ledger + 8 ≤ flagAddr receipt ∨ flagAddr receipt + 1 ≤ outAddr ledger := by
    unfold outAddr flagAddr; bv_decide
  rw [SvmState.readU64_writeU64_disjoint _ (amtAddr receipt) (paidAddr ledger) _ hAP hbA hbP,
      readU64_writeU8_outside _ (flagAddr receipt) 1 (paidAddr ledger) hbP hFP,
      SvmState.readU64_writeU64_disjoint _ (outAddr ledger) (paidAddr ledger) _ hdPO.symm hbO hbP,
      SvmState.readU64_writeU64_disjoint _ (redAddr ledger) (paidAddr ledger) _ hdPR.symm hbR hbP,
      SvmState.readU64_writeU64_disjoint _ (amtAddr receipt) (redAddr ledger) _ hAR hbA hbR,
      readU64_writeU8_outside _ (flagAddr receipt) 1 (redAddr ledger) hbR hFR,
      SvmState.readU64_writeU64_disjoint _ (outAddr ledger) (redAddr ledger) _ hdRO.symm hbO hbR,
      SvmState.readU64_writeU64_same _ (redAddr ledger) _,
      SvmState.readU64_writeU64_disjoint _ (amtAddr receipt) (outAddr ledger) _ hAO hbA hbO,
      readU64_writeU8_outside _ (flagAddr receipt) 1 (outAddr ledger) hbO hFO,
      SvmState.readU64_writeU64_same _ (outAddr ledger) _]
  refine ⟨trivial, ?_, rfl, rfl, rfl⟩
  have hR : (s.readU64 (redAddr ledger) + amount).toNat
      = (s.readU64 (redAddr ledger)).toNat + amount.toNat := by
    rw [UInt64.toNat_add]
    exact Nat.mod_eq_of_lt (by
      have h := UInt64.le_iff_toNat_le.mp hnoovfR
      rw [UInt64.toNat_add] at h
      have hb1 : (s.readU64 (redAddr ledger)).toNat < 2 ^ 64 := UInt64.toNat_lt _
      have hb2 : amount.toNat < 2 ^ 64 := UInt64.toNat_lt _
      omega)
  have hSub : (s.readU64 (outAddr ledger) - amount).toNat
      = (s.readU64 (outAddr ledger)).toNat - amount.toNat :=
    UInt64.toNat_sub_of_le _ _ (UInt64.le_iff_toNat_le.mpr (by
      have h := UInt64.le_iff_toNat_le.mp hsuff
      omega))
  have hSuffNat : amount.toNat ≤ (s.readU64 (outAddr ledger)).toNat :=
    UInt64.le_iff_toNat_le.mp hsuff
  rw [hR, hSub]
  omega

/-- (b) No double-redeem, part 1: a receipt whose `used` flag is set makes
    `redeemStep` fail with `errDoubleRedeem` and leave the state untouched. -/
theorem redeemStep_rejects_used_receipt
    (ledger receipt amount : UInt64) (s : SvmState)
    (hused : s.readU8 (flagAddr receipt) ≠ 0) :
    SolanaM.runEntry (redeemStep ledger receipt amount) s = (errDoubleRedeem, s) := by
  unfold SolanaM.runEntry redeemStep
  unfold AccountView.readDataU8 SolanaM.require SolanaM.fail
  unfold rawLoadU8
  have hbeq : (s.readU8 (flagAddr receipt) == 0) = false := beq_false_of_ne hused
  simp only [Bind.bind, Pure.pure, SolanaM.bind, SolanaM.pure, hbeq, Bool.false_eq_true, ↓reduceIte]

/-- (b) No double-redeem, part 2: a successful `redeemStep` marks its
    receipt `used = 1` and records the redeemed amount on it. -/
theorem redeemStep_marks_receipt
    (ledger receipt amount : UInt64) (s : SvmState)
    (hbA : amtAddr receipt ≤ 0xFFFFFFFFFFFFFFF7)
    (hbRc : receipt ≤ 0xFFFFFFFFFFFFFF97)
    (hfresh : s.readU8 (flagAddr receipt) = 0)
    (hnoovfR : s.readU64 (redAddr ledger) + amount ≥ s.readU64 (redAddr ledger))
    (hsuff : s.readU64 (outAddr ledger) ≥ amount) :
    let (code, s') := SolanaM.runEntry (redeemStep ledger receipt amount) s
    code = 0 ∧ s'.readU8 (flagAddr receipt) = 1 ∧ s'.readU64 (amtAddr receipt) = amount := by
  unfold SolanaM.runEntry redeemStep
  unfold AccountView.readDataU8 AccountView.readDataU64 AccountView.writeDataU64 AccountView.writeDataU8
  unfold checkedAdd64 checkedSub64 SolanaM.require SolanaM.fail
  unfold rawLoadU8 rawLoadU64 rawStoreU64 rawStoreU8
  have hbeq : (s.readU8 (flagAddr receipt) == 0) = true := beq_iff_eq.mpr hfresh
  simp only [Bind.bind, Pure.pure, SolanaM.bind, SolanaM.pure, hbeq, hnoovfR, hsuff, decide_true, ↓reduceIte]
  refine ⟨trivial, ?_, ?_⟩
  · -- The amount write (at `flagAddr + 8`) cannot touch the flag byte;
    -- beneath it, the flag write itself set the byte to 1.
    have hlt : flagAddr receipt < amtAddr receipt := by unfold flagAddr amtAddr; bv_decide
    unfold SvmState.readU8
    rw [SvmState.mem_writeU64_outside _ _ _ _ hbA (Or.inl hlt)]
    simp [SvmState.writeU8]
  · exact SvmState.readU64_writeU64_same _ _ _

/-- (b) No double-redeem: after a successful redemption through a receipt,
    running `redeemStep` again on the same receipt fails with
    `errDoubleRedeem` and leaves the state untouched. -/
theorem no_double_redeem
    (ledger receipt amount : UInt64) (s : SvmState)
    (hbA : amtAddr receipt ≤ 0xFFFFFFFFFFFFFFF7)
    (hbRc : receipt ≤ 0xFFFFFFFFFFFFFF97)
    (hfresh : s.readU8 (flagAddr receipt) = 0)
    (hnoovfR : s.readU64 (redAddr ledger) + amount ≥ s.readU64 (redAddr ledger))
    (hsuff : s.readU64 (outAddr ledger) ≥ amount) :
    let (code, s') := SolanaM.runEntry (redeemStep ledger receipt amount) s
    code = 0 ∧
    SolanaM.runEntry (redeemStep ledger receipt amount) s' = (errDoubleRedeem, s') := by
  have hm := redeemStep_marks_receipt ledger receipt amount s hbA hbRc hfresh hnoovfR hsuff
  obtain ⟨hcode, hflag, -⟩ := hm
  refine ⟨hcode, ?_⟩
  apply redeemStep_rejects_used_receipt
  rw [hflag]
  decide

end Credit
