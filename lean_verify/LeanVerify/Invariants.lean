import LeanVerify.Transitions
namespace LeanVerify
def marie_curie_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= marie_curie_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
