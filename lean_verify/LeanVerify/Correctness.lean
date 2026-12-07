import LeanVerify.Security
namespace LeanVerify
theorem okapi_hybrid_vm_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : okapi_hybrid_vmMint st amt val = some st') :
    st'.totalSupply <= okapi_hybrid_vmMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold okapi_hybrid_vmMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem okapi_hybrid_vm_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : okapi_hybrid_vmMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold okapi_hybrid_vmMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
