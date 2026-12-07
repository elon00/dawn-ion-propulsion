import LeanVerify.Transitions
namespace LeanVerify
def dawn_ion_propulsionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dawn_ion_propulsionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
