-- Grounded in darkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def darkxUnitCostWei : Nat := 1
def darkxMaxCap : Nat := 10000
def darkxDecimals : Nat := 9
inductive DarkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
