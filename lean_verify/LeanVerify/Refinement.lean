import LeanVerify.Correctness
namespace LeanVerify
def autofx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (autofx_kitMint autofx_kitInit 2 (2 * autofx_kitUnitCostWei)).isSome = true := by decide
example : autofx_kitMint { autofx_kitInit with locked := 2 } 1 autofx_kitUnitCostWei = none := by decide
example : autofx_kitAcceptOwner autofx_kitInit 0 = none := by decide
end LeanVerify
