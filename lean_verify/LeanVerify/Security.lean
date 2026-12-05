import LeanVerify.Invariants
namespace LeanVerify
theorem marie_curie_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : marie_curie_aiMint st amt val = none := by
  simp [marie_curie_aiMint, hLock]

theorem marie_curie_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * marie_curie_aiUnitCostWei) : marie_curie_aiMint st amt val = none := by
  unfold marie_curie_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem marie_curie_ai_zero_owner_rejected (st : ContractState) :
    marie_curie_aiAcceptOwner st 0 = none := by
  simp [marie_curie_aiAcceptOwner]
end LeanVerify
