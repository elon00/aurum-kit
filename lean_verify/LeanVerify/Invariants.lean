import LeanVerify.Transitions
namespace LeanVerify
def aurum_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aurum_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
