import LeanVerify.Security
namespace LeanVerify
theorem atlas_weight_balancer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : atlas_weight_balancerMint st amt val = some st') :
    st'.totalSupply <= atlas_weight_balancerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold atlas_weight_balancerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem atlas_weight_balancer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : atlas_weight_balancerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold atlas_weight_balancerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
