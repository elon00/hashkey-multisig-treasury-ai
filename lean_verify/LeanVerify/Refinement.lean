import LeanVerify.Correctness
namespace LeanVerify
def hashkey_multisig_treasury_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_multisig_treasury_aiMint hashkey_multisig_treasury_aiInit 2 (2 * hashkey_multisig_treasury_aiUnitCostWei)).isSome = true := by decide
example : hashkey_multisig_treasury_aiMint { hashkey_multisig_treasury_aiInit with locked := 2 } 1 hashkey_multisig_treasury_aiUnitCostWei = none := by decide
example : hashkey_multisig_treasury_aiAcceptOwner hashkey_multisig_treasury_aiInit 0 = none := by decide
end LeanVerify
