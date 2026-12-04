-- Grounded in fixedx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fixedxUnitCostWei : Nat := 1
def fixedxMaxCap : Nat := 10000
def fixedxDecimals : Nat := 9
inductive FixedxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
