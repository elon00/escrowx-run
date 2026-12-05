-- Grounded in escrowx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escrowx_runUnitCostWei : Nat := 100000
def escrowx_runMaxCap : Nat := 10000
def escrowx_runDecimals : Nat := 18
inductive EscrowxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
