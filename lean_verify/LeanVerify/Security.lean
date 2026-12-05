import LeanVerify.Invariants
namespace LeanVerify
theorem aurum_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aurum_kitMint st amt val = none := by
  simp [aurum_kitMint, hLock]

theorem aurum_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aurum_kitUnitCostWei) : aurum_kitMint st amt val = none := by
  unfold aurum_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem aurum_kit_zero_owner_rejected (st : ContractState) :
    aurum_kitAcceptOwner st 0 = none := by
  simp [aurum_kitAcceptOwner]
end LeanVerify
