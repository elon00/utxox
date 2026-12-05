import LeanVerify.Transitions
namespace LeanVerify
def utxoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= utxoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
