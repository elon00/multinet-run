import LeanVerify.Invariants
namespace LeanVerify
theorem multinet_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multinet_runMint st amt val = none := by
  simp [multinet_runMint, hLock]

theorem multinet_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multinet_runUnitCostWei) : multinet_runMint st amt val = none := by
  unfold multinet_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem multinet_run_zero_owner_rejected (st : ContractState) :
    multinet_runAcceptOwner st 0 = none := by
  simp [multinet_runAcceptOwner]
end LeanVerify
