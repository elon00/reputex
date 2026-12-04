import LeanVerify.Correctness
namespace LeanVerify
def reputexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reputexMint reputexInit 2 (2 * reputexUnitCostWei)).isSome = true := by decide
example : reputexMint { reputexInit with locked := 2 } 1 reputexUnitCostWei = none := by decide
example : reputexAcceptOwner reputexInit 0 = none := by decide
end LeanVerify
