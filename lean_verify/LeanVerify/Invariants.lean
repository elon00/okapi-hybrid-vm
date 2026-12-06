import LeanVerify.Transitions
namespace LeanVerify
def okapi_hybrid_vmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= okapi_hybrid_vmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
