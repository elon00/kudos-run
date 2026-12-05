import LeanVerify.Transitions
namespace LeanVerify
def kudos_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kudos_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
