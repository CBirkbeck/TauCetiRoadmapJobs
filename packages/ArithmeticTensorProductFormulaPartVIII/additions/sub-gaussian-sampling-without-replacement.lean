/-- 5.3 (1) Sampling without replacement is sub-Gaussian. For a population `x : κ → [a, b]` on a
finite nonempty `κ` and a sample index `ι` that embeds in `κ`, the sample sum without replacement,
centred at its mean `|ι| · (∑ₖ xₖ) / |κ|`, has moment generating function at most
`exp (t² |ι| (b - a)² / 8)` for every real `t`. -/
theorem TauCetiRoadmap.ChernoffBoundsForBoundedSums.mgf_sum_sub_le_sampleWithoutReplacement
    {ι κ : Type*} [Fintype ι] [Fintype κ] [Nonempty κ] [MeasurableSpace κ]
    [MeasurableSingletonClass κ] (x : κ → ℝ) {a b : ℝ} (hx : ∀ k, x k ∈ Set.Icc a b)
    (e : ι ↪ κ) (t : ℝ) :
    ProbabilityTheory.mgf
        (fun y : ι → ℝ ↦ ∑ i, y i - Fintype.card ι * ((∑ k, x k) / Fintype.card κ))
        (TauCeti.Probability.sampleWithoutReplacement (ι := ι) (MeasureTheory.Measure.dirac x)) t ≤
      Real.exp (t ^ 2 * Fintype.card ι * (b - a) ^ 2 / 8) := by
  sorry

/-- 5.3 (2) The permutation form, with a union bound. For finitely many populations
`x_k : I → [a, b]` on a finite nonempty `I` and subsets `z_k ⊆ I`, and reals `t` and `v` with
`|K| ≤ eᵛ`, some permutation `σ` of `I` has
`t (∑_{i ∈ z_k} x_k (σ i) - |z_k| μ_k) ≤ v + t² |I| (b - a)² / 8` for every `k`, where `μ_k` is
the mean of `x_k`. -/
theorem TauCetiRoadmap.ChernoffBoundsForBoundedSums.exists_perm_forall_mul_sum_sub_le
    {I K : Type*} [Fintype I] [Nonempty I] [Fintype K] (x : K → I → ℝ) {a b : ℝ}
    (hx : ∀ k i, x k i ∈ Set.Icc a b) (z : K → Finset I) (t v : ℝ)
    (hv : (Fintype.card K : ℝ) ≤ Real.exp v) :
    ∃ σ : Equiv.Perm I, ∀ k,
      t * (∑ i ∈ z k, x k (σ i) - (z k).card * ((∑ i, x k i) / Fintype.card I)) ≤
        v + t ^ 2 * Fintype.card I * (b - a) ^ 2 / 8 := by
  sorry
