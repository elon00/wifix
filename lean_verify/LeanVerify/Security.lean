import LeanVerify.Invariants
namespace LeanVerify
theorem wifix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wifixMint st amt val = none := by
  simp [wifixMint, hLock]

theorem wifix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wifixUnitCostWei) : wifixMint st amt val = none := by
  unfold wifixMint
  simp [Nat.not_le_of_lt hUnder]

theorem wifix_zero_owner_rejected (st : ContractState) :
    wifixAcceptOwner st 0 = none := by
  simp [wifixAcceptOwner]
end LeanVerify
