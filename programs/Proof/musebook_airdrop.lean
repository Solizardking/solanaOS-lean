import Spec.Auto
import Proof.Built.musebook_airdrop
import Airdrop

/-! musebook_airdrop: the build refines its Lean source, proven by `refine_auto` (scripts/proof-gen.mjs). -/

namespace Spec.Auto
open LeanSVM

theorem musebook_airdrop_loop_33 : SkipLoopAt Built.musebook_airdropIs 33 46 2 7 6 := by simp [SkipLoopAt]

set_option maxHeartbeats 0 in
set_option maxRecDepth 200000 in
theorem musebook_airdrop_refines : Refines Built.musebook_airdrop Airdrop.entrypoint := by
  refine_auto musebook_airdrop Airdrop [musebook_airdrop_loop_33]
    [5 => 14, 15 => 23, 24 => 32, 35 => 43]

end Spec.Auto
