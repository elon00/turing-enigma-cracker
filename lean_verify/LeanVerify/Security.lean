import LeanVerify.Invariants
namespace LeanVerify
theorem turing_enigma_cracker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : turing_enigma_crackerMint st amt val = none := by
  simp [turing_enigma_crackerMint, hLock]

theorem turing_enigma_cracker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * turing_enigma_crackerUnitCostWei) : turing_enigma_crackerMint st amt val = none := by
  unfold turing_enigma_crackerMint
  simp [Nat.not_le_of_lt hUnder]

theorem turing_enigma_cracker_zero_owner_rejected (st : ContractState) :
    turing_enigma_crackerAcceptOwner st 0 = none := by
  simp [turing_enigma_crackerAcceptOwner]
end LeanVerify
