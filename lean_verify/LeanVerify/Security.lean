import LeanVerify.Invariants
namespace LeanVerify
theorem sievert_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sievertMint st amt val = none := by
  simp [sievertMint, hLock]

theorem sievert_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sievertUnitCostWei) : sievertMint st amt val = none := by
  unfold sievertMint
  simp [Nat.not_le_of_lt hUnder]

theorem sievert_zero_owner_rejected (st : ContractState) :
    sievertAcceptOwner st 0 = none := by
  simp [sievertAcceptOwner]
end LeanVerify
