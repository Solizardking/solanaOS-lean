import Proof.AirdropDeployed
import Proof.PTokenDeployed

/-! `lake env lean Proof/Audit.lean`: what each top-level theorem rests on. Expected: propext, Classical.choice,
Quot.sound — nothing else (no sorryAx, no Lean.ofReduceBool / native_decide, no bv_decide). -/

#print axioms Airdrop.Deployed.bytecode_ok
#print axioms PToken.Deployed.bytecode_ok
#print axioms Airdrop.Spec.entrypoint_ok
#print axioms PToken.Spec.entrypoint_ok
