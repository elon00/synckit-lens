import LeanVerify.Transitions
namespace LeanVerify
def synckit_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synckit_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
