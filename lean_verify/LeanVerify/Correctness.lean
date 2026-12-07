import LeanVerify.Security
namespace LeanVerify
theorem turing_enigma_cracker_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : turing_enigma_crackerMint st amt val = some st') :
    st'.totalSupply <= turing_enigma_crackerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold turing_enigma_crackerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem turing_enigma_cracker_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : turing_enigma_crackerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold turing_enigma_crackerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
