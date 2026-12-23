/-- 6.5 Finite-support `ℓ²` products: for pointed pseudometric spaces `(X i, 0)`, the finitely
supported families `Π₀ i, X i` carry a pseudometric with `d(x, y)² = Σ_i d(x i, y i)²`; it is a
metric when every `X i` is a metric space, CAT(0) when every `X i` is, and has Euclidean charts
through `0` when every `X i` has them. For copies of one space it is Mathlib's `ℓ²` metric on
`WithLp 2 (I →₀ Y)`. -/
theorem TauCetiRoadmap.CATZeroSpaces.exists_pseudoMetricSpace_withLp_dfinsupp {I : Type*}
    (X : I → Type*) [∀ i, PseudoMetricSpace (X i)] [∀ i, Zero (X i)] :
    ∃ m : PseudoMetricSpace (WithLp 2 (Π₀ i, X i)),
      (∀ x y : WithLp 2 (Π₀ i, X i), dist x y = √(∑ᶠ i, dist (x.ofLp i) (y.ofLp i) ^ 2)) ∧
      ((∀ i, ∀ p q : X i, dist p q = 0 → p = q) →
        ∀ x y : WithLp 2 (Π₀ i, X i), dist x y = 0 → x = y) ∧
      ((∀ i, IsCATZeroSpace (X i)) → IsCATZeroSpace (WithLp 2 (Π₀ i, X i))) ∧
      ((∀ i, ∀ p q : X i, ∃ (F : Type) (_ : NormedAddCommGroup F) (_ : InnerProductSpace ℝ F)
          (g : F → X i), Isometry g ∧ g 0 = 0 ∧ p ∈ range g ∧ q ∈ range g) →
        ∀ x y : WithLp 2 (Π₀ i, X i), ∃ (F : Type) (_ : NormedAddCommGroup F)
          (_ : InnerProductSpace ℝ F) (g : F → WithLp 2 (Π₀ i, X i)),
            Isometry g ∧ g 0 = WithLp.toLp 2 0 ∧ x ∈ range g ∧ y ∈ range g) :=
  sorry
