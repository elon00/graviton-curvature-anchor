import LeanVerify.Correctness
namespace LeanVerify
def graviton_curvature_anchorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (graviton_curvature_anchorMint graviton_curvature_anchorInit 2 (2 * graviton_curvature_anchorUnitCostWei)).isSome = true := by decide
example : graviton_curvature_anchorMint { graviton_curvature_anchorInit with locked := 2 } 1 graviton_curvature_anchorUnitCostWei = none := by decide
example : graviton_curvature_anchorAcceptOwner graviton_curvature_anchorInit 0 = none := by decide
end LeanVerify
