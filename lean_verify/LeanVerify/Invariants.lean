import LeanVerify.Transitions
namespace LeanVerify
def puncher_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= puncher_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
