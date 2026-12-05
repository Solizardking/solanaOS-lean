/-
  Axiom audit: every theorem in the listed module roots may depend only on
  Lean's three standard axioms (propext, Classical.choice, Quot.sound).
  Anything else — `sorryAx`, a user `axiom`, `Lean.ofReduceBool` from
  `native_decide`, or the auxiliary axioms `bv_decide` emits for native
  SAT certificates — is reported and fails the run.

  Run via scripts/check-axioms.sh (it generates the import header).
-/
import Lean
open Lean Elab Command

def auditRoots : List Name := [`Poc, `Sbpf, `proofs]

def standardAxioms : List Name := [``propext, ``Classical.choice, ``Quot.sound]

elab "#audit_axioms" : command => do
  let env ← getEnv
  let mut checked := 0
  let mut bad : Array (Name × Name) := #[]
  for (name, ci) in env.constants.map₁.toList do
    let some idx := env.getModuleIdxFor? name | continue
    let some modName := env.header.moduleNames[idx.toNat]? | continue
    unless auditRoots.contains modName.getRoot do continue
    unless ci matches .thmInfo _ do continue
    if name.isInternal then continue
    checked := checked + 1
    let axs ← liftCoreM <| collectAxioms name
    for a in axs do
      unless standardAxioms.contains a do
        bad := bad.push (name, a)
  if bad.isEmpty then
    logInfo m!"axiom audit: {checked} theorems in {auditRoots}, all on the standard axioms only"
  else
    let lines := bad.toList.map fun (n, a) => s!"  {n} uses {a}"
    throwError m!"axiom audit FAILED ({bad.size} non-standard uses across {checked} theorems):\n{String.intercalate "\n" lines}"
