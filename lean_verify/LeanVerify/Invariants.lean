import LeanVerify.Transitions
namespace LeanVerify
def sievertSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sievertMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
