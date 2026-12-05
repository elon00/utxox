import LeanVerify.Correctness
namespace LeanVerify
def utxoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (utxoxMint utxoxInit 2 (2 * utxoxUnitCostWei)).isSome = true := by decide
example : utxoxMint { utxoxInit with locked := 2 } 1 utxoxUnitCostWei = none := by decide
example : utxoxAcceptOwner utxoxInit 0 = none := by decide
end LeanVerify
