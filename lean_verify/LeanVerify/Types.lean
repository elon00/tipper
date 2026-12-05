-- Grounded in tipper (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tipperUnitCostWei : Nat := 100000
def tipperMaxCap : Nat := 10000
def tipperDecimals : Nat := 18
inductive TipperErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
