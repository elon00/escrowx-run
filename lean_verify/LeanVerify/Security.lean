import LeanVerify.Invariants
namespace LeanVerify
theorem escrowx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escrowx_runMint st amt val = none := by
  simp [escrowx_runMint, hLock]

theorem escrowx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escrowx_runUnitCostWei) : escrowx_runMint st amt val = none := by
  unfold escrowx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem escrowx_run_zero_owner_rejected (st : ContractState) :
    escrowx_runAcceptOwner st 0 = none := by
  simp [escrowx_runAcceptOwner]
end LeanVerify
