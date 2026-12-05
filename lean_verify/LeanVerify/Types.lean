-- Grounded in kudos-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kudos_runUnitCostWei : Nat := 100000
def kudos_runMaxCap : Nat := 10000
def kudos_runDecimals : Nat := 18
inductive KudosRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
