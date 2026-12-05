-- Grounded in wifix (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wifixUnitCostWei : Nat := 1
def wifixMaxCap : Nat := 10000
def wifixDecimals : Nat := 9
inductive WifixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
