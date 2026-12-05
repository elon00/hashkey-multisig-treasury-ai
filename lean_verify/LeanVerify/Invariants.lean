import LeanVerify.Transitions
namespace LeanVerify
def hashkey_multisig_treasury_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_multisig_treasury_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
