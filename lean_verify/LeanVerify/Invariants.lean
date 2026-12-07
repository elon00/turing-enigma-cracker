import LeanVerify.Transitions
namespace LeanVerify
def turing_enigma_crackerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= turing_enigma_crackerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
