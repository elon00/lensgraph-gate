import LeanVerify.Transitions
namespace LeanVerify
def lensgraph_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lensgraph_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
