/-- 3.6 The width increment along a polyhedral cone: for a finite set `N` of nonzero vectors of
`ℝⁿ`, the cone `C = {q | ⟪a, q⟫ ≤ 0 for a ∈ N}` and finite sets `U ⊆ U'` with `U` nonempty,
`gaussianWidth (t • N ∪ U') - gaussianWidth (t • N ∪ U)`, where `t • N` is the image of `N` under
`a ↦ t • a`, tends as `t → ∞` to the integral over `C` of `h_{U'} - h_U` against the standard
Gaussian measure, where `h_X q = max_{x ∈ X} ⟪x, q⟫`. -/
theorem _root_.TauCetiRoadmap.LowRankRandomizedAndTensorApproximation.tendsto_gaussianWidth_union_smul_sub
    {n : ℕ} (N U U' : Finset (EuclideanSpace ℝ (Fin n)))
    (hN : (0 : EuclideanSpace ℝ (Fin n)) ∉ N) (hU : U.Nonempty) (hUU' : U ⊆ U') :
    Filter.Tendsto
      (fun t : ℝ =>
        TauCetiRoadmap.LowRankRandomizedAndTensorApproximation.gaussianWidth
            ((fun a => t • a) '' (N : Set (EuclideanSpace ℝ (Fin n))) ∪
              (U' : Set (EuclideanSpace ℝ (Fin n)))) -
          TauCetiRoadmap.LowRankRandomizedAndTensorApproximation.gaussianWidth
            ((fun a => t • a) '' (N : Set (EuclideanSpace ℝ (Fin n))) ∪
              (U : Set (EuclideanSpace ℝ (Fin n)))))
      Filter.atTop
      (nhds (∫ q in {q : EuclideanSpace ℝ (Fin n) | ∀ a ∈ N, inner ℝ a q ≤ 0},
        ((U'.sup' (hU.mono hUU') fun x => inner ℝ x q) - U.sup' hU fun x => inner ℝ x q)
          ∂ProbabilityTheory.stdGaussian (EuclideanSpace ℝ (Fin n)))) := by
  sorry
