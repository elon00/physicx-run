import LeanVerify.Invariants
namespace LeanVerify
theorem physicx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : physicx_runMint st amt val = none := by
  simp [physicx_runMint, hLock]

theorem physicx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * physicx_runUnitCostWei) : physicx_runMint st amt val = none := by
  unfold physicx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem physicx_run_zero_owner_rejected (st : ContractState) :
    physicx_runAcceptOwner st 0 = none := by
  simp [physicx_runAcceptOwner]
end LeanVerify
