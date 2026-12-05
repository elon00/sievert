import LeanVerify.Security
namespace LeanVerify
theorem sievert_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sievertMint st amt val = some st') :
    st'.totalSupply <= sievertMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sievertMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sievert_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sievertMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sievertMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
