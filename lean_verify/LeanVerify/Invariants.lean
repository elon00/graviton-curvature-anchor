import LeanVerify.Transitions
namespace LeanVerify
def graviton_curvature_anchorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= graviton_curvature_anchorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
