-- Grounded in scale (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def scaleUnitCostWei : Nat := 1
def scaleMaxCap : Nat := 10000
def scaleDecimals : Nat := 9
inductive ScaleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
