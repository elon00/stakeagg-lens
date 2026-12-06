-- Grounded in stakeagg-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakeagg_lensUnitCostWei : Nat := 100000
def stakeagg_lensMaxCap : Nat := 10000
def stakeagg_lensDecimals : Nat := 18
inductive StakeaggLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
