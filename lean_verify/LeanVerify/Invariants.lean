import LeanVerify.Transitions
namespace LeanVerify
def autofx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= autofx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
