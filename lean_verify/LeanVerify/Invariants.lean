import LeanVerify.Transitions
namespace LeanVerify
def physicx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= physicx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
