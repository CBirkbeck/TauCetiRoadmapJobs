/-- 3.8 **Hinge determination.** On a separable real Hilbert space, two s-finite Borel measures
with no mass at `0` are equal when every hinge `k ↦ (⟪x, k⟫ - a)⁺` with `a > 0` is integrable for
both, with a common integral `f(x, a)`, and `a ↦ f(x, a)` is integrable on `(0, ∞)` for every
`x`. Separability is second countability of the topology. -/
theorem TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.measure_eq_of_integral_hinge_eq
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    [SecondCountableTopology E] [MeasurableSpace E] [BorelSpace E] (μ ν : Measure E) [SFinite μ]
    [SFinite ν] (hμ0 : μ {0} = 0) (hν0 : ν {0} = 0)
    (hμ : ∀ (x : E) (a : ℝ), 0 < a → Integrable (fun k => max (inner ℝ x k - a) 0) μ)
    (hν : ∀ (x : E) (a : ℝ), 0 < a → Integrable (fun k => max (inner ℝ x k - a) 0) ν)
    (heq : ∀ (x : E) (a : ℝ), 0 < a →
      ∫ k, max (inner ℝ x k - a) 0 ∂μ = ∫ k, max (inner ℝ x k - a) 0 ∂ν)
    (hint : ∀ x : E, IntegrableOn (fun a => ∫ k, max (inner ℝ x k - a) 0 ∂μ) (Set.Ioi 0)) :
    μ = ν := by
  sorry
