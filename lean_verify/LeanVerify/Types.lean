-- Grounded in genpack-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def genpack_gateUnitCostWei : Nat := 100000
def genpack_gateMaxCap : Nat := 10000
def genpack_gateDecimals : Nat := 18
inductive GenpackGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
