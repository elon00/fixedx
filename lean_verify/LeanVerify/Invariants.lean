import LeanVerify.Transitions
namespace LeanVerify
def fixedxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fixedxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
