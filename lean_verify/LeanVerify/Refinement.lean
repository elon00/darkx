import LeanVerify.Correctness
namespace LeanVerify
def darkxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (darkxMint darkxInit 2 (2 * darkxUnitCostWei)).isSome = true := by decide
example : darkxMint { darkxInit with locked := 2 } 1 darkxUnitCostWei = none := by decide
example : darkxAcceptOwner darkxInit 0 = none := by decide
end LeanVerify
