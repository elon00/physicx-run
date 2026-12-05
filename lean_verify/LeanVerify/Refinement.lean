import LeanVerify.Correctness
namespace LeanVerify
def physicx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (physicx_runMint physicx_runInit 2 (2 * physicx_runUnitCostWei)).isSome = true := by decide
example : physicx_runMint { physicx_runInit with locked := 2 } 1 physicx_runUnitCostWei = none := by decide
example : physicx_runAcceptOwner physicx_runInit 0 = none := by decide
end LeanVerify
