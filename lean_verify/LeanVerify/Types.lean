-- Grounded in multinet-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multinet_runUnitCostWei : Nat := 100000
def multinet_runMaxCap : Nat := 10000
def multinet_runDecimals : Nat := 18
inductive MultinetRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
