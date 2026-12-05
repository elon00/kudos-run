import LeanVerify.Invariants
namespace LeanVerify
theorem kudos_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kudos_runMint st amt val = none := by
  simp [kudos_runMint, hLock]

theorem kudos_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kudos_runUnitCostWei) : kudos_runMint st amt val = none := by
  unfold kudos_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem kudos_run_zero_owner_rejected (st : ContractState) :
    kudos_runAcceptOwner st 0 = none := by
  simp [kudos_runAcceptOwner]
end LeanVerify
