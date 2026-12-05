import LeanVerify.Transitions
namespace LeanVerify
def daogate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= daogate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
