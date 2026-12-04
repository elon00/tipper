import LeanVerify.Invariants
namespace LeanVerify
theorem tipper_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tipperMint st amt val = none := by
  simp [tipperMint, hLock]

theorem tipper_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tipperUnitCostWei) : tipperMint st amt val = none := by
  unfold tipperMint
  simp [Nat.not_le_of_lt hUnder]

theorem tipper_zero_owner_rejected (st : ContractState) :
    tipperAcceptOwner st 0 = none := by
  simp [tipperAcceptOwner]
end LeanVerify
