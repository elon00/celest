import LeanVerify.Invariants
namespace LeanVerify
theorem celest_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : celestMint st amt val = none := by
  simp [celestMint, hLock]

theorem celest_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * celestUnitCostWei) : celestMint st amt val = none := by
  unfold celestMint
  simp [Nat.not_le_of_lt hUnder]

theorem celest_zero_owner_rejected (st : ContractState) :
    celestAcceptOwner st 0 = none := by
  simp [celestAcceptOwner]
end LeanVerify
