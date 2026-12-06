import LeanVerify.Security
namespace LeanVerify
theorem carbon_nanotube_fet_core_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : carbon_nanotube_fet_coreMint st amt val = some st') :
    st'.totalSupply <= carbon_nanotube_fet_coreMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold carbon_nanotube_fet_coreMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem carbon_nanotube_fet_core_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : carbon_nanotube_fet_coreMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold carbon_nanotube_fet_coreMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
