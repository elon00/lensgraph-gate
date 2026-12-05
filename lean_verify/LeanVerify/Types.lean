-- Grounded in lensgraph-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lensgraph_gateUnitCostWei : Nat := 100000
def lensgraph_gateMaxCap : Nat := 10000
def lensgraph_gateDecimals : Nat := 18
inductive LensgraphGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
