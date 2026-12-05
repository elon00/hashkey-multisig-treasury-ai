import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_multisig_treasury_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_multisig_treasury_aiMint st amt val = none := by
  simp [hashkey_multisig_treasury_aiMint, hLock]

theorem hashkey_multisig_treasury_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_multisig_treasury_aiUnitCostWei) : hashkey_multisig_treasury_aiMint st amt val = none := by
  unfold hashkey_multisig_treasury_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_multisig_treasury_ai_zero_owner_rejected (st : ContractState) :
    hashkey_multisig_treasury_aiAcceptOwner st 0 = none := by
  simp [hashkey_multisig_treasury_aiAcceptOwner]
end LeanVerify
