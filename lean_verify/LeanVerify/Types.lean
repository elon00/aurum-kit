-- Grounded in aurum-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aurum_kitUnitCostWei : Nat := 100000
def aurum_kitMaxCap : Nat := 10000
def aurum_kitDecimals : Nat := 18
inductive AurumKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
