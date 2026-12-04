import LeanVerify.Transitions
namespace LeanVerify
def celestSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= celestMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
