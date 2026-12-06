import LeanVerify.Transitions
namespace LeanVerify
def parliament_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parliament_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
