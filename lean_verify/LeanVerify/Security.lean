import LeanVerify.Invariants
namespace LeanVerify
theorem drivex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : drivexMint st amt val = none := by
  simp [drivexMint, hLock]

theorem drivex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * drivexUnitCostWei) : drivexMint st amt val = none := by
  unfold drivexMint
  simp [Nat.not_le_of_lt hUnder]

theorem drivex_zero_owner_rejected (st : ContractState) :
    drivexAcceptOwner st 0 = none := by
  simp [drivexAcceptOwner]
end LeanVerify
