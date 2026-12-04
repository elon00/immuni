import LeanVerify.Transitions
namespace LeanVerify
def immuniSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= immuniMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
