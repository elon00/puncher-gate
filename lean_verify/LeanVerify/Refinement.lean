import LeanVerify.Correctness
namespace LeanVerify
def puncher_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (puncher_gateMint puncher_gateInit 2 (2 * puncher_gateUnitCostWei)).isSome = true := by decide
example : puncher_gateMint { puncher_gateInit with locked := 2 } 1 puncher_gateUnitCostWei = none := by decide
example : puncher_gateAcceptOwner puncher_gateInit 0 = none := by decide
end LeanVerify
