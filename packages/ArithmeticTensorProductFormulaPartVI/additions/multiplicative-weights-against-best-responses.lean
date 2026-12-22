/-- 2.3: the multiplicative bound of Hedge. Against payoffs with values in `[0, R]`, Hedge at the
learning rate `ε / R`, `0 < ε ≤ 1`, has `Σ_{t<T} u t a ≤ (1 + ε) Σ_{t<T} ⟨p t, u t⟩ + (R/ε) log n`
for every action `a`. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.hedge_sum_le_mul_add {ι : Type*}
    [Fintype ι] [Nonempty ι] {R ε : ℝ} (hR : 0 < R) (hε : 0 < ε) (hε₁ : ε ≤ 1)
    (u : ℕ → ι → ℝ) (hu : ∀ t a, 0 ≤ u t a ∧ u t a ≤ R) (T : ℕ) (a : ι) :
    ∑ t ∈ Finset.range T, u t a ≤
      (1 + ε) * ∑ t ∈ Finset.range T,
          ((TauCetiRoadmap.RegretMinimizationAndEquilibria.hedge (ε / R)).play u t ⬝ᵥ u t) +
        R / ε * Real.log (Fintype.card ι) :=
  sorry

/-- 2.3: rows against best responses. If a matrix with entries in `[0, R]` has, against every mixed
strategy `q` of the columns, a row of mean payoff at most `v > 0`, then for every `N` with
`R log |κ| ≤ ε² v N`, `0 < ε ≤ 1`, some `N` rows have sum at most `(1 + 2ε) v N` in every
column. At `N = 0` both sides are `0`. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.exists_rows_sum_le_of_bestResponse
    {ι κ : Type*} [Fintype κ] [Nonempty κ] {R ε v : ℝ} (M : Matrix ι κ ℝ) (hR : 0 < R)
    (hε : 0 < ε) (hε₁ : ε ≤ 1) (hv : 0 < v) (hM : ∀ i j, 0 ≤ M i j ∧ M i j ≤ R)
    (hbest : ∀ q ∈ TauCetiRoadmap.RegretMinimizationAndEquilibria.simplex κ, ∃ i, M i ⬝ᵥ q ≤ v)
    {N : ℕ} (hNv : R * Real.log (Fintype.card κ) ≤ ε ^ 2 * v * N) :
    ∃ i : Fin N → ι, ∀ j, ∑ t, M (i t) j ≤ (1 + 2 * ε) * v * N :=
  sorry
