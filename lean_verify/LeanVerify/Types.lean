-- Grounded in mang (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mangUnitCostWei : Nat := 1
def mangMaxCap : Nat := 10000
def mangDecimals : Nat := 9
inductive MangErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
