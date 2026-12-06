import LeanVerify.Invariants
namespace LeanVerify
theorem synckit_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synckit_lensMint st amt val = none := by
  simp [synckit_lensMint, hLock]

theorem synckit_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synckit_lensUnitCostWei) : synckit_lensMint st amt val = none := by
  unfold synckit_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem synckit_lens_zero_owner_rejected (st : ContractState) :
    synckit_lensAcceptOwner st 0 = none := by
  simp [synckit_lensAcceptOwner]
end LeanVerify
