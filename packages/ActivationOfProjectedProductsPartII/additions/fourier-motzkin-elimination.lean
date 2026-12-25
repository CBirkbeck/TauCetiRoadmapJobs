/-- 1.5, Fourier–Motzkin elimination along a finite-dimensional factor: for a real vector space
`A`, a finite-dimensional real vector space `B` and linear forms `F i` on `A × B`, the projection
to `A` of the cone `{z | ∀ i, F i z ≤ 0}` is cut out by finitely many forms `G j (·, 0)`, where
each `G j` is a combination of the `F i` with nonnegative coefficients that vanishes on
`{0} × B`. -/
theorem TauCetiRoadmap.ConvexAnalysisAndDuality.exists_nonneg_combination_projection_eq
    {A B : Type*} [AddCommGroup A] [Module ℝ A] [AddCommGroup B] [Module ℝ B]
    [FiniteDimensional ℝ B] {n : ℕ} (F : Fin n → Module.Dual ℝ (A × B)) :
    ∃ (r : ℕ) (G : Fin r → Module.Dual ℝ (A × B)),
      (∀ j, ∃ μ : Fin n → ℝ, 0 ≤ μ ∧ G j = ∑ i, μ i • F i) ∧
      (∀ j, ∀ y : B, G j (0, y) = 0) ∧
      {x : A | ∃ y : B, ∀ i, F i (x, y) ≤ 0} = {x : A | ∀ j, G j (x, 0) ≤ 0} := by
  sorry
