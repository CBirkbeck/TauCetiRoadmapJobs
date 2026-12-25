/-- **Gauss valuations with a weight** (README 5.7(e)). For a valuation `u` of a field `K` with
values in `Γ₀` and a nonzero weight `t`, some valuation of `K(X)` takes on every polynomial
`Σ_j a_j X^j` the value `max_j u(a_j)·t^j`; its restriction to `K[X]` is the weighted Gauss
valuation `u_t`. -/
theorem TauCetiRoadmap.LocalFieldsRamificationPartII.exists_gaussValuation_weight {K Γ₀ : Type*}
    [Field K] [LinearOrderedCommGroupWithZero Γ₀] (u : Valuation K Γ₀) (t : Γ₀) (ht : t ≠ 0) :
    ∃ w : Valuation (RatFunc K) Γ₀, ∀ f : Polynomial K,
      w (algebraMap (Polynomial K) (RatFunc K) f) = f.support.sup fun j ↦ u (f.coeff j) * t ^ j := by
  sorry
