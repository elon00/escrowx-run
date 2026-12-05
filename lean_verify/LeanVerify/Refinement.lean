import LeanVerify.Correctness
namespace LeanVerify
def escrowx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escrowx_runMint escrowx_runInit 2 (2 * escrowx_runUnitCostWei)).isSome = true := by decide
example : escrowx_runMint { escrowx_runInit with locked := 2 } 1 escrowx_runUnitCostWei = none := by decide
example : escrowx_runAcceptOwner escrowx_runInit 0 = none := by decide
end LeanVerify
