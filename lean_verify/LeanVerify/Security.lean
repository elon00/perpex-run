import LeanVerify.Invariants
namespace LeanVerify
theorem perpex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : perpex_runMint st amt val = none := by
  simp [perpex_runMint, hLock]

theorem perpex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * perpex_runUnitCostWei) : perpex_runMint st amt val = none := by
  unfold perpex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem perpex_run_zero_owner_rejected (st : ContractState) :
    perpex_runAcceptOwner st 0 = none := by
  simp [perpex_runAcceptOwner]
end LeanVerify
