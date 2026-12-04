import LeanVerify.Invariants
namespace LeanVerify
theorem reputex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reputexMint st amt val = none := by
  simp [reputexMint, hLock]

theorem reputex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reputexUnitCostWei) : reputexMint st amt val = none := by
  unfold reputexMint
  simp [Nat.not_le_of_lt hUnder]

theorem reputex_zero_owner_rejected (st : ContractState) :
    reputexAcceptOwner st 0 = none := by
  simp [reputexAcceptOwner]
end LeanVerify
