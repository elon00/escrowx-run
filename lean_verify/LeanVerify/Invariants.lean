import LeanVerify.Transitions
namespace LeanVerify
def escrowx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escrowx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
