import LeanVerify.Invariants
namespace LeanVerify
theorem rwagate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rwagate_runMint st amt val = none := by
  simp [rwagate_runMint, hLock]

theorem rwagate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rwagate_runUnitCostWei) : rwagate_runMint st amt val = none := by
  unfold rwagate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem rwagate_run_zero_owner_rejected (st : ContractState) :
    rwagate_runAcceptOwner st 0 = none := by
  simp [rwagate_runAcceptOwner]
end LeanVerify
