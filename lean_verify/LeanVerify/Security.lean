import LeanVerify.Invariants
namespace LeanVerify
theorem compute_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : computeMint st amt val = none := by
  simp [computeMint, hLock]

theorem compute_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * computeUnitCostWei) : computeMint st amt val = none := by
  unfold computeMint
  simp [Nat.not_le_of_lt hUnder]

theorem compute_zero_owner_rejected (st : ContractState) :
    computeAcceptOwner st 0 = none := by
  simp [computeAcceptOwner]
end LeanVerify
