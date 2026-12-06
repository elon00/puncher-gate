-- Grounded in puncher-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def puncher_gateUnitCostWei : Nat := 100000
def puncher_gateMaxCap : Nat := 10000
def puncher_gateDecimals : Nat := 18
inductive PuncherGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
