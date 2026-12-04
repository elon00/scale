import LeanVerify.Correctness
namespace LeanVerify
def scaleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (scaleMint scaleInit 2 (2 * scaleUnitCostWei)).isSome = true := by decide
example : scaleMint { scaleInit with locked := 2 } 1 scaleUnitCostWei = none := by decide
example : scaleAcceptOwner scaleInit 0 = none := by decide
end LeanVerify
