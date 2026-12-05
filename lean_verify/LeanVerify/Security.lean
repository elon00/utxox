import LeanVerify.Invariants
namespace LeanVerify
theorem utxox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : utxoxMint st amt val = none := by
  simp [utxoxMint, hLock]

theorem utxox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * utxoxUnitCostWei) : utxoxMint st amt val = none := by
  unfold utxoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem utxox_zero_owner_rejected (st : ContractState) :
    utxoxAcceptOwner st 0 = none := by
  simp [utxoxAcceptOwner]
end LeanVerify
