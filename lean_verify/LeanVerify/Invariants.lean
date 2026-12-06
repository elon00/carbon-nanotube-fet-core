import LeanVerify.Transitions
namespace LeanVerify
def carbon_nanotube_fet_coreSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= carbon_nanotube_fet_coreMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
