
/-- 1.6: approachability of the nonpositive orthant with pure responses. If every nonnegative
weight on the finite nonempty `X` has a response whose weighted payoff is at most `0`, then for
every `K` some `K` responses keep the sum of the squared positive parts of the cumulative payoff
at most `K n R²`, where `n = Fintype.card X` and `R` bounds `|u|`. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.pureResponse_approach
    {X C : Type*} [Fintype X] [Nonempty X] (u : C → X → ℝ) {R : ℝ}
    (hu : ∀ c x, |u c x| ≤ R)
    (hresp : ∀ w : X → ℝ, 0 ≤ w → ∃ c, ∑ x, w x * u c x ≤ 0) (K : ℕ) :
    ∃ c : Fin K → C,
      ∑ x, max (∑ k, u (c k) x) 0 ^ 2 ≤ (K : ℝ) * Fintype.card X * R ^ 2 :=
  sorry

/-- 1.6: histograms suffice. For `M ≥ 1`, if every `h : X → ℕ` of total `M` has a response `c`
with `Σ_x h x · u c x ≤ -n R`, then every nonnegative weight has a response whose weighted payoff
is at most `0`. The hypothesis `1 ≤ M` makes the scaling `M / Σ_x w x` of the proof positive; at
`M = 0` the implication holds only trivially, its hypothesis forcing `R = 0` and `u = 0`. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.pureResponse_of_histogram
    {X C : Type*} [Fintype X] [Nonempty X] (u : C → X → ℝ) {R : ℝ}
    (hu : ∀ c x, |u c x| ≤ R) {M : ℕ} (hM : 1 ≤ M)
    (hhist : ∀ h : X → ℕ, ∑ x, h x = M →
      ∃ c, ∑ x, (h x : ℝ) * u c x ≤ -((Fintype.card X : ℝ) * R)) :
    ∀ w : X → ℝ, 0 ≤ w → ∃ c, ∑ x, w x * u c x ≤ 0 :=
  sorry
