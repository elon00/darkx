import LeanVerify.Transitions
namespace LeanVerify
def darkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= darkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
