-- Grounded in socgate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def socgate_kitUnitCostWei : Nat := 100000
def socgate_kitMaxCap : Nat := 10000
def socgate_kitDecimals : Nat := 18
inductive SocgateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
