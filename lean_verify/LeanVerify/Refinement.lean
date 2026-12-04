import LeanVerify.Correctness
namespace LeanVerify
def tipperInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tipperMint tipperInit 2 (2 * tipperUnitCostWei)).isSome = true := by decide
example : tipperMint { tipperInit with locked := 2 } 1 tipperUnitCostWei = none := by decide
example : tipperAcceptOwner tipperInit 0 = none := by decide
end LeanVerify
