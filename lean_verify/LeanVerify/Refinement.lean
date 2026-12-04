import LeanVerify.Correctness
namespace LeanVerify
def computeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (computeMint computeInit 2 (2 * computeUnitCostWei)).isSome = true := by decide
example : computeMint { computeInit with locked := 2 } 1 computeUnitCostWei = none := by decide
example : computeAcceptOwner computeInit 0 = none := by decide
end LeanVerify
