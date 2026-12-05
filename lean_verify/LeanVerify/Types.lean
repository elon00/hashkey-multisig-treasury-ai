-- Grounded in hashkey-multisig-treasury-ai (contracts/HKTREASProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_multisig_treasury_aiUnitCostWei : Nat := 100000
def hashkey_multisig_treasury_aiMaxCap : Nat := 10000
def hashkey_multisig_treasury_aiDecimals : Nat := 9
inductive HashkeyMultisigTreasuryAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
