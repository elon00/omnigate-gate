-- Grounded in omnigate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def omnigate_gateUnitCostWei : Nat := 100000
def omnigate_gateMaxCap : Nat := 10000
def omnigate_gateDecimals : Nat := 18
inductive OmnigateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
