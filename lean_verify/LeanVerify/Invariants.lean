import LeanVerify.Transitions
namespace LeanVerify
def socgate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= socgate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
