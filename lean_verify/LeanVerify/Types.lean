-- Grounded in reputex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reputexUnitCostWei : Nat := 100000
def reputexMaxCap : Nat := 10000
def reputexDecimals : Nat := 18
inductive ReputexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
