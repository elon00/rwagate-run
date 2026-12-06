-- Grounded in rwagate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rwagate_runUnitCostWei : Nat := 100000
def rwagate_runMaxCap : Nat := 10000
def rwagate_runDecimals : Nat := 18
inductive RwagateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
