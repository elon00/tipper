import LeanVerify.Transitions
namespace LeanVerify
def tipperSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tipperMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
