import Spec.Auto
import Proof.Built.musebook_ptoken
import PToken

/-! musebook_ptoken: the build refines its Lean source, proven by `refine_auto` (scripts/proof-gen.mjs). -/

namespace Spec.Auto
open LeanSVM

theorem musebook_ptoken_loop_33 : SkipLoopAt Built.musebook_ptokenIs 33 46 2 7 6 := by simp [SkipLoopAt]

set_option maxHeartbeats 0 in
set_option maxRecDepth 200000 in
theorem musebook_ptoken_refines : Refines Built.musebook_ptoken PToken.entrypoint := by
  refine_auto musebook_ptoken PToken [musebook_ptoken_loop_33]
    [5 => 14, 15 => 23, 24 => 32, 35 => 43]

end Spec.Auto
