import LeanVerify.Transitions
namespace LeanVerify
def omnigate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnigate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
