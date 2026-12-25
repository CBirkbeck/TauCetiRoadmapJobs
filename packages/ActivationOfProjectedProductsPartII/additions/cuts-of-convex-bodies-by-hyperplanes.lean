/-- 1.6, cuts of a convex body by finitely many hyperplanes: let `P` be a closed convex set with
nonempty interior in a finite-dimensional real normed space and `g i` nonconstant affine
functions. For a set `S` of indices, the piece `P_S` of the points of `P` where `g i ≥ 0` for
`i ∈ S` and `g i ≤ 0` for `i ∉ S` has as interior the points of the interior of `P` where these
inequalities are strict; and the pieces with nonempty interior cover `P`. -/
theorem TauCetiRoadmap.ConvexAnalysisAndDuality.interior_cut_eq_and_iUnion_cut_eq
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
    {P : Set V} (hPc : IsClosed P) (hP : Convex ℝ P) (hPi : (interior P).Nonempty)
    {m : ℕ} (g : Fin m → V →ᵃ[ℝ] ℝ) (hg : ∀ i, (g i).linear ≠ 0) :
    (∀ S : Finset (Fin m),
      interior {x | x ∈ P ∧ ∀ i, (i ∈ S → 0 ≤ g i x) ∧ (i ∉ S → g i x ≤ 0)} =
        {x | x ∈ interior P ∧ ∀ i, (i ∈ S → 0 < g i x) ∧ (i ∉ S → g i x < 0)}) ∧
      ⋃ (S : Finset (Fin m))
        (_ : (interior {x | x ∈ P ∧ ∀ i, (i ∈ S → 0 ≤ g i x) ∧ (i ∉ S → g i x ≤ 0)}).Nonempty),
        {x | x ∈ P ∧ ∀ i, (i ∈ S → 0 ≤ g i x) ∧ (i ∉ S → g i x ≤ 0)} = P := by
  sorry
