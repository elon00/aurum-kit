import LeanVerify.Correctness
namespace LeanVerify
def aurum_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aurum_kitMint aurum_kitInit 2 (2 * aurum_kitUnitCostWei)).isSome = true := by decide
example : aurum_kitMint { aurum_kitInit with locked := 2 } 1 aurum_kitUnitCostWei = none := by decide
example : aurum_kitAcceptOwner aurum_kitInit 0 = none := by decide
end LeanVerify
