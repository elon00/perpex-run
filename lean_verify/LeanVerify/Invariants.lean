import LeanVerify.Transitions
namespace LeanVerify
def perpex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= perpex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
