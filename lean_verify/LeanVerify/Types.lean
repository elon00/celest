-- Grounded in celest (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def celestUnitCostWei : Nat := 100000
def celestMaxCap : Nat := 10000
def celestDecimals : Nat := 18
inductive CelestErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
