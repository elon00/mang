import LeanVerify.Transitions
namespace LeanVerify
def mangSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mangMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
