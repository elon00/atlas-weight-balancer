import LeanVerify.Correctness
namespace LeanVerify
def atlas_weight_balancerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (atlas_weight_balancerMint atlas_weight_balancerInit 2 (2 * atlas_weight_balancerUnitCostWei)).isSome = true := by decide
example : atlas_weight_balancerMint { atlas_weight_balancerInit with locked := 2 } 1 atlas_weight_balancerUnitCostWei = none := by decide
example : atlas_weight_balancerAcceptOwner atlas_weight_balancerInit 0 = none := by decide
end LeanVerify
