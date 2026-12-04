-- Grounded in drivex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def drivexUnitCostWei : Nat := 1
def drivexMaxCap : Nat := 10000
def drivexDecimals : Nat := 9
inductive DrivexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
