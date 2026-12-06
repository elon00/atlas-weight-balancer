import LeanVerify.Invariants
namespace LeanVerify
theorem atlas_weight_balancer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : atlas_weight_balancerMint st amt val = none := by
  simp [atlas_weight_balancerMint, hLock]

theorem atlas_weight_balancer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * atlas_weight_balancerUnitCostWei) : atlas_weight_balancerMint st amt val = none := by
  unfold atlas_weight_balancerMint
  simp [Nat.not_le_of_lt hUnder]

theorem atlas_weight_balancer_zero_owner_rejected (st : ContractState) :
    atlas_weight_balancerAcceptOwner st 0 = none := by
  simp [atlas_weight_balancerAcceptOwner]
end LeanVerify
