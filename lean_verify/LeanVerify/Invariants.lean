import LeanVerify.Transitions
namespace LeanVerify
def atlas_weight_balancerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= atlas_weight_balancerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
