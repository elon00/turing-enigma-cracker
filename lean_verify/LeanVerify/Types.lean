-- Grounded in turing-enigma-cracker (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def turing_enigma_crackerUnitCostWei : Nat := 100000
def turing_enigma_crackerMaxCap : Nat := 10000
def turing_enigma_crackerDecimals : Nat := 18
inductive TuringEnigmaCrackerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
