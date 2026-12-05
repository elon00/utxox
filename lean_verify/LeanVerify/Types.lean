-- Grounded in utxox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def utxoxUnitCostWei : Nat := 1
def utxoxMaxCap : Nat := 10000
def utxoxDecimals : Nat := 9
inductive UtxoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
