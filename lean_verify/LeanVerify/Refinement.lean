import LeanVerify.Correctness
namespace LeanVerify
def stakeagg_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakeagg_lensMint stakeagg_lensInit 2 (2 * stakeagg_lensUnitCostWei)).isSome = true := by decide
example : stakeagg_lensMint { stakeagg_lensInit with locked := 2 } 1 stakeagg_lensUnitCostWei = none := by decide
example : stakeagg_lensAcceptOwner stakeagg_lensInit 0 = none := by decide
end LeanVerify
