import LeanVerify.Invariants
namespace LeanVerify
theorem graviton_curvature_anchor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : graviton_curvature_anchorMint st amt val = none := by
  simp [graviton_curvature_anchorMint, hLock]

theorem graviton_curvature_anchor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * graviton_curvature_anchorUnitCostWei) : graviton_curvature_anchorMint st amt val = none := by
  unfold graviton_curvature_anchorMint
  simp [Nat.not_le_of_lt hUnder]

theorem graviton_curvature_anchor_zero_owner_rejected (st : ContractState) :
    graviton_curvature_anchorAcceptOwner st 0 = none := by
  simp [graviton_curvature_anchorAcceptOwner]
end LeanVerify
