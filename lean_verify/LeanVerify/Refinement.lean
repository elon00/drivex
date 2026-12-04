import LeanVerify.Correctness
namespace LeanVerify
def drivexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (drivexMint drivexInit 2 (2 * drivexUnitCostWei)).isSome = true := by decide
example : drivexMint { drivexInit with locked := 2 } 1 drivexUnitCostWei = none := by decide
example : drivexAcceptOwner drivexInit 0 = none := by decide
end LeanVerify
