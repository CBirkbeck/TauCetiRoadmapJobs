/-- 3.4. Let `μ` be a Borel measure on `E`, invariant under every linear isometry of `E`, with
`∫ ‖x‖ dμ < ∞`, and let `f` be a measurable function on `E`, positively homogeneous of degree one
and bounded on the unit sphere. Then `∫ f dμ = (∫ ‖x‖ dμ) ∫ f dσ`, `σ` the uniform law on the
unit sphere. -/
theorem TauCetiRoadmap.MeanWidthAndCauchyFormulas.integral_eq_integral_norm_mul_integral_uniformSphereMeasure
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (μ : Measure E) (hμ : ∀ T : E ≃ₗᵢ[ℝ] E, μ.map T = μ)
    (hint : Integrable (fun x => ‖x‖) μ) (f : E → ℝ) (hf : Measurable f)
    (hhom : ∀ t : ℝ, 0 < t → ∀ x, f (t • x) = t * f x)
    (hbdd : ∃ M, ∀ x : E, ‖x‖ = 1 → |f x| ≤ M) :
    ∫ x, f x ∂μ =
      (∫ x, ‖x‖ ∂μ) * ∫ u, f (u : E) ∂TauCeti.Probability.uniformSphereMeasure E := by
  sorry
