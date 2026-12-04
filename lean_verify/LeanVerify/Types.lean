-- Grounded in immuni (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def immuniUnitCostWei : Nat := 1
def immuniMaxCap : Nat := 10000
def immuniDecimals : Nat := 9
inductive ImmuniErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
