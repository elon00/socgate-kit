import LeanVerify.Invariants
namespace LeanVerify
theorem socgate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : socgate_kitMint st amt val = none := by
  simp [socgate_kitMint, hLock]

theorem socgate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * socgate_kitUnitCostWei) : socgate_kitMint st amt val = none := by
  unfold socgate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem socgate_kit_zero_owner_rejected (st : ContractState) :
    socgate_kitAcceptOwner st 0 = none := by
  simp [socgate_kitAcceptOwner]
end LeanVerify
