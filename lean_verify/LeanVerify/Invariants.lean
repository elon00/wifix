import LeanVerify.Transitions
namespace LeanVerify
def wifixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wifixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
