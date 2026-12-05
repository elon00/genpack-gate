import LeanVerify.Transitions
namespace LeanVerify
def genpack_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genpack_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
