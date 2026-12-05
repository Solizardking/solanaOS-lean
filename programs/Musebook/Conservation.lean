import Musebook.AirdropSpec
import Musebook.PTokenSpec

/-!
# Conservation, from the exact final states

The `…Done` properties give the exact final state; these corollaries read the balances back. The one assumption
is where the loader put the two 8-byte balances (`Apart`: they do not overlap and do not wrap), which holds for
distinct non-duplicate accounts (`Input.parseStrict3`) but is a fact about the loader, so it is stated.
-/

namespace Musebook

open LeanSVM Kit

theorem nowrap {a b : UInt64} (h : a ≤ a + b) : (a + b).toNat = a.toNat + b.toNat := by
  have e := UInt64.toNat_add a b
  have h' := UInt64.le_iff_toNat_le.mp h
  have ha : a.toNat < 2 ^ 64 := a.toBitVec.isLt
  have hb : b.toNat < 2 ^ 64 := b.toBitVec.isLt
  rw [e] at h' ⊢
  omega

theorem nosub {a b : UInt64} (h : b ≤ a) : (a - b).toNat = a.toNat - b.toNat :=
  UInt64.toNat_sub_of_le a b h

/-- p-token Transfer: the source loses exactly `x`, the destination gains exactly `x`, their sum is unchanged. -/
theorem PToken.transfer_conserves {src dst owner : AccountView} {pid : Ptr} {x : UInt64} {s s' : SvmState}
    (hap : Apart (src + (88 + 64)) (dst + (88 + 64))) (h : PToken.Spec.TransferDone src dst owner pid x s s') :
    (PToken.Spec.amount s' src).toNat = (PToken.Spec.amount s src).toNat - x.toNat ∧
    (PToken.Spec.amount s' dst).toNat = (PToken.Spec.amount s dst).toNat + x.toNat ∧
    (PToken.Spec.amount s' src).toNat + (PToken.Spec.amount s' dst).toNat =
      (PToken.Spec.amount s src).toNat + (PToken.Spec.amount s dst).toNat := by
  obtain ⟨hd, ha, hb⟩ := hap
  obtain ⟨_, _, _, _, _, _, _, hx, hno, rfl⟩ := h
  simp only [PToken.Spec.amount]
  rw [readU64_writeU64_disjoint _ _ _ _ hd.symm hb ha,
    readU64_writeU64_same, readU64_writeU64_same, nosub hx, nowrap hno]
  have := UInt64.le_iff_toNat_le.mp hx
  simp only [PToken.Spec.amount] at *
  exact ⟨trivial, trivial, by omega⟩

/-- p-token MintTo: supply and the destination balance both rise by exactly `x`. -/
theorem PToken.mint_moves {m a auth : AccountView} {pid : Ptr} {x : UInt64} {s s' : SvmState}
    (hap : Apart (m + (88 + 32)) (a + (88 + 64))) (h : PToken.Spec.MintToDone m a auth pid x s s') :
    (PToken.Spec.supply s' m).toNat = (PToken.Spec.supply s m).toNat + x.toNat ∧
    (PToken.Spec.amount s' a).toNat = (PToken.Spec.amount s a).toNat + x.toNat := by
  obtain ⟨hd, ha, hb⟩ := hap
  obtain ⟨_, _, _, _, _, _, _, h1, h2, rfl⟩ := h
  simp only [PToken.Spec.amount, PToken.Spec.supply]
  rw [readU64_writeU64_disjoint _ _ _ _ hd.symm hb ha,
    readU64_writeU64_same, readU64_writeU64_same, nowrap h1, nowrap h2]
  exact ⟨rfl, rfl⟩

/-- p-token Burn: the balance and the supply both fall by exactly `x`. -/
theorem PToken.burn_moves {m a owner : AccountView} {pid : Ptr} {x : UInt64} {s s' : SvmState}
    (hap : Apart (a + (88 + 64)) (m + (88 + 32))) (h : PToken.Spec.BurnDone m a owner pid x s s') :
    (PToken.Spec.amount s' a).toNat = (PToken.Spec.amount s a).toNat - x.toNat ∧
    (PToken.Spec.supply s' m).toNat = (PToken.Spec.supply s m).toNat - x.toNat := by
  obtain ⟨hd, ha, hb⟩ := hap
  obtain ⟨_, _, _, _, _, _, _, h1, h2, rfl⟩ := h
  simp only [PToken.Spec.amount, PToken.Spec.supply]
  rw [readU64_writeU64_disjoint _ _ _ _ hd.symm hb ha,
    readU64_writeU64_same, readU64_writeU64_same, nosub h1, nosub h2]
  exact ⟨rfl, rfl⟩

/-- Airdrop Claim: the distributor loses exactly the ticket's amount and the recipient gains exactly it (the
ticket's claimed word, written last, is apart from both balances). -/
theorem Airdrop.claim_conserves {d t u : AccountView} {pid : Ptr} {s s' : SvmState}
    (hdu : Apart (d + 72) (u + 72)) (hdt : Apart (d + 72) (t + (88 + 72))) (hut : Apart (u + 72) (t + (88 + 72)))
    (h : Airdrop.Spec.ClaimDone d t u pid s s') :
    let x := s.readU64 (t + (88 + 64))
    (bal s' d).toNat = (bal s d).toNat - x.toNat ∧ (bal s' u).toNat = (bal s u).toNat + x.toNat ∧
    (bal s' d).toNat + (bal s' u).toNat = (bal s d).toNat + (bal s u).toNat := by
  obtain ⟨hd1, ha, hb⟩ := hdu
  obtain ⟨hd2, _, hc⟩ := hdt
  obtain ⟨hd3, _, _⟩ := hut
  obtain ⟨_, _, _, _, _, _, _, _, _, hx, hno, rfl⟩ := h
  simp only [bal, ABI.accLamportsOffset]
  rw [readU64_writeU64_disjoint _ _ _ _ hd2.symm hc ha,
    readU64_writeU64_disjoint _ _ _ _ hd3.symm hc hb,
    readU64_writeU64_disjoint _ _ _ _ hd1.symm hb ha,
    readU64_writeU64_same, readU64_writeU64_same]
  simp only [bal, ABI.accLamportsOffset] at hx hno
  rw [nosub hx, nowrap hno]
  have := UInt64.le_iff_toNat_le.mp hx
  refine ⟨?_, ?_, ?_⟩ <;> omega

end Musebook
