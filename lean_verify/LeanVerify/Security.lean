import LeanVerify.Invariants
namespace LeanVerify
theorem mang_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mangMint st amt val = none := by
  simp [mangMint, hLock]

theorem mang_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mangUnitCostWei) : mangMint st amt val = none := by
  unfold mangMint
  simp [Nat.not_le_of_lt hUnder]

theorem mang_zero_owner_rejected (st : ContractState) :
    mangAcceptOwner st 0 = none := by
  simp [mangAcceptOwner]
end LeanVerify
