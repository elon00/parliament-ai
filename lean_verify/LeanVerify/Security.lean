import LeanVerify.Invariants
namespace LeanVerify
theorem parliament_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : parliament_aiMint st amt val = none := by
  simp [parliament_aiMint, hLock]

theorem parliament_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * parliament_aiUnitCostWei) : parliament_aiMint st amt val = none := by
  unfold parliament_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem parliament_ai_zero_owner_rejected (st : ContractState) :
    parliament_aiAcceptOwner st 0 = none := by
  simp [parliament_aiAcceptOwner]
end LeanVerify
