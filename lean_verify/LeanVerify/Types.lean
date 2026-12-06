-- Grounded in graviton-curvature-anchor (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def graviton_curvature_anchorUnitCostWei : Nat := 100000
def graviton_curvature_anchorMaxCap : Nat := 10000
def graviton_curvature_anchorDecimals : Nat := 18
inductive GravitonCurvatureAnchorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
