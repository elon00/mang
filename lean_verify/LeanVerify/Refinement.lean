import LeanVerify.Correctness
namespace LeanVerify
def mangInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mangMint mangInit 2 (2 * mangUnitCostWei)).isSome = true := by decide
example : mangMint { mangInit with locked := 2 } 1 mangUnitCostWei = none := by decide
example : mangAcceptOwner mangInit 0 = none := by decide
end LeanVerify
