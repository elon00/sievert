-- Grounded in sievert (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sievertUnitCostWei : Nat := 1
def sievertMaxCap : Nat := 10000
def sievertDecimals : Nat := 9
inductive SievertErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
