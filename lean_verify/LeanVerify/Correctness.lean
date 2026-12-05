import LeanVerify.Security
namespace LeanVerify
theorem parliament_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : parliament_aiMint st amt val = some st') :
    st'.totalSupply <= parliament_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold parliament_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem parliament_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : parliament_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold parliament_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
