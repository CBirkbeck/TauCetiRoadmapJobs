import TauCeti.Probability.Exchangeability.Basic

/-- 1.6. The prediction identity for finitely exchangeable families: if the first `n` draws of
`X` are measurable and exchangeable under a probability measure `μ`, `k < n`, and `h ∘ X k` is
integrable for a measurable real `h`, then every `h ∘ X i` with `i < n` is integrable, and given
the σ-algebra `ℐ` of the events `{(X 0, …, X (n - 1)) ∈ B}`, with `B` measurable and invariant
under every permutation of `Fin n` that fixes the coordinates below `k`, the conditional
expectation of `h (X k)` is the mean `(n - k)⁻¹ ∑_{k ≤ i < n} h (X i)` almost surely. -/
theorem TauCetiRoadmap.PolyaUrnsAndExchangeableSequences.exchangeableAt_condExp_ae_eq_blockMean
    {Ω S : Type*} [MeasurableSpace Ω] [MeasurableSpace S] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {X : ℕ → Ω → S} {n k : ℕ} (hX : ∀ i < n, Measurable (X i))
    (hexch : TauCeti.Probability.ExchangeableAt μ X n) (hk : k < n) {h : S → ℝ}
    (hh : Measurable h) (hint : Integrable (fun ω => h (X k ω)) μ) :
    (∀ i < n, Integrable (fun ω => h (X i ω)) μ) ∧
      μ[fun ω => h (X k ω) |
          MeasurableSpace.comap (fun ω (i : Fin n) => X i ω)
            (⨅ p : {p : Equiv.Perm (Fin n) // ∀ i : Fin n, (i : ℕ) < k → p i = i},
              MeasurableSpace.invariants (fun x : Fin n → S => x ∘ (p : Equiv.Perm (Fin n))))]
        =ᵐ[μ] fun ω => ((n - k : ℕ) : ℝ)⁻¹ * ∑ i ∈ Finset.Ico k n, h (X i ω) := by
  sorry
