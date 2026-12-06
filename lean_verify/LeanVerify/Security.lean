import LeanVerify.Invariants
namespace LeanVerify
theorem stakeagg_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakeagg_lensMint st amt val = none := by
  simp [stakeagg_lensMint, hLock]

theorem stakeagg_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakeagg_lensUnitCostWei) : stakeagg_lensMint st amt val = none := by
  unfold stakeagg_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakeagg_lens_zero_owner_rejected (st : ContractState) :
    stakeagg_lensAcceptOwner st 0 = none := by
  simp [stakeagg_lensAcceptOwner]
end LeanVerify
