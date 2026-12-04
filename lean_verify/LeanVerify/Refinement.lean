import LeanVerify.Correctness
namespace LeanVerify
def fixedxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fixedxMint fixedxInit 2 (2 * fixedxUnitCostWei)).isSome = true := by decide
example : fixedxMint { fixedxInit with locked := 2 } 1 fixedxUnitCostWei = none := by decide
example : fixedxAcceptOwner fixedxInit 0 = none := by decide
end LeanVerify
