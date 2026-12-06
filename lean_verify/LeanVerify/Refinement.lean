import LeanVerify.Correctness
namespace LeanVerify
def turing_enigma_crackerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (turing_enigma_crackerMint turing_enigma_crackerInit 2 (2 * turing_enigma_crackerUnitCostWei)).isSome = true := by decide
example : turing_enigma_crackerMint { turing_enigma_crackerInit with locked := 2 } 1 turing_enigma_crackerUnitCostWei = none := by decide
example : turing_enigma_crackerAcceptOwner turing_enigma_crackerInit 0 = none := by decide
end LeanVerify
