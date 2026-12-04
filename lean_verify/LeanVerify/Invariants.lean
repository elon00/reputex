import LeanVerify.Transitions
namespace LeanVerify
def reputexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reputexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
