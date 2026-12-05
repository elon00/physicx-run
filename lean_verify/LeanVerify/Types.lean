-- Grounded in physicx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def physicx_runUnitCostWei : Nat := 100000
def physicx_runMaxCap : Nat := 10000
def physicx_runDecimals : Nat := 18
inductive PhysicxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
