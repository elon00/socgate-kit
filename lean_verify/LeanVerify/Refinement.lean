import LeanVerify.Correctness
namespace LeanVerify
def socgate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (socgate_kitMint socgate_kitInit 2 (2 * socgate_kitUnitCostWei)).isSome = true := by decide
example : socgate_kitMint { socgate_kitInit with locked := 2 } 1 socgate_kitUnitCostWei = none := by decide
example : socgate_kitAcceptOwner socgate_kitInit 0 = none := by decide
end LeanVerify
