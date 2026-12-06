import LeanVerify.Correctness
namespace LeanVerify
def synckit_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synckit_lensMint synckit_lensInit 2 (2 * synckit_lensUnitCostWei)).isSome = true := by decide
example : synckit_lensMint { synckit_lensInit with locked := 2 } 1 synckit_lensUnitCostWei = none := by decide
example : synckit_lensAcceptOwner synckit_lensInit 0 = none := by decide
end LeanVerify
