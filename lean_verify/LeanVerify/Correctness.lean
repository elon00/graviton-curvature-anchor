import LeanVerify.Security
namespace LeanVerify
theorem graviton_curvature_anchor_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : graviton_curvature_anchorMint st amt val = some st') :
    st'.totalSupply <= graviton_curvature_anchorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold graviton_curvature_anchorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem graviton_curvature_anchor_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : graviton_curvature_anchorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold graviton_curvature_anchorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
