import LeanVerify.Transitions
namespace LeanVerify
def scaleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= scaleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
