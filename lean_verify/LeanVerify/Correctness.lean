import LeanVerify.Security
namespace LeanVerify
theorem marie_curie_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : marie_curie_aiMint st amt val = some st') :
    st'.totalSupply <= marie_curie_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold marie_curie_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem marie_curie_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : marie_curie_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold marie_curie_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
