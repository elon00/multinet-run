import LeanVerify.Transitions
namespace LeanVerify
def multinet_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multinet_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
