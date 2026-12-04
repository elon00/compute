import LeanVerify.Transitions
namespace LeanVerify
def computeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= computeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
