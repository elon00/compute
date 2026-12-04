-- Grounded in compute (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def computeUnitCostWei : Nat := 100000
def computeMaxCap : Nat := 10000
def computeDecimals : Nat := 18
inductive ComputeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
