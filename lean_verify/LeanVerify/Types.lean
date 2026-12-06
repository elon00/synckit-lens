-- Grounded in synckit-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synckit_lensUnitCostWei : Nat := 100000
def synckit_lensMaxCap : Nat := 10000
def synckit_lensDecimals : Nat := 18
inductive SynckitLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
