/-- 2.3(a): multiplicative weights against best responses. For payoffs `M i j ∈ [0, R]` and
`0 < ε ≤ 1`, Hedge at `η = ε / R` against the payoffs `M (row s)` keeps the total of every
column within a factor `1 + ε` of the expected payoff, up to `(R / ε) log |J|`. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.hedge_sum_le_mul_add
    {I J : Type*} [Fintype J] [Nonempty J] {R ε : ℝ} (hR : 0 < R) (hε₀ : 0 < ε) (hε₁ : ε ≤ 1)
    (M : I → J → ℝ) (hM : ∀ i j, 0 ≤ M i j ∧ M i j ≤ R) (row : ℕ → I) (N : ℕ) (j : J) :
    ∑ t ∈ Finset.range N, M (row t) j ≤
      (1 + ε) * ∑ t ∈ Finset.range N,
          (TauCetiRoadmap.RegretMinimizationAndEquilibria.hedge (ε / R)).play
            (fun s ↦ M (row s)) t ⬝ᵥ M (row t) +
        R / ε * Real.log (Fintype.card J) :=
  sorry

/-- 2.3(a′): few rows of small mean. If every mixed strategy of the columns has a row of
expected payoff at most `v > 0`, then for every `N ≥ 1` with `N ≥ R log |J| / (ε² v)` some `N`
rows have mean payoff at most `(1 + 2ε) v` in every column. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.exists_rows_mean_le
    {I J : Type*} [Fintype J] [Nonempty J] {R ε v : ℝ} (hR : 0 < R) (hε₀ : 0 < ε)
    (hε₁ : ε ≤ 1) (hv : 0 < v) (M : I → J → ℝ) (hM : ∀ i j, 0 ≤ M i j ∧ M i j ≤ R)
    (hbest : ∀ q ∈ TauCetiRoadmap.RegretMinimizationAndEquilibria.simplex J, ∃ i, q ⬝ᵥ M i ≤ v)
    {N : ℕ} (hN₁ : 1 ≤ N) (hN : R * Real.log (Fintype.card J) / (ε ^ 2 * v) ≤ N) :
    ∃ row : ℕ → I, ∀ j, (∑ t ∈ Finset.range N, M (row t) j) / N ≤ (1 + 2 * ε) * v :=
  sorry

/-- 2.3(b): the potential `Φ j = Σ_{S ∈ 𝒮} Σ_b Π_{i ∈ S, i ≤ j} (1 + ε (2 [c i = b] − 1))` of a
colouring `c` by `Bool` of the family `𝒮` at step `j`. -/
def TauCetiRoadmap.RegretMinimizationAndEquilibria.splitPotential (𝒮 : Finset (Finset ℕ))
    (ε : ℝ) (c : ℕ → Bool) (j : ℕ) : ℝ :=
  ∑ S ∈ 𝒮, ∑ b : Bool, ∏ i ∈ S.filter (· ≤ j), (1 + ε * if c i = b then 1 else -1)

/-- 2.3(b): balanced splits. If each colour `c j`, `1 ≤ j ≤ n`, minimises the potential given
the earlier colours, the potential ends at most `2 |𝒮|`, and each colour takes at most
`(1/2 + ε) |S| + log (2 |𝒮|) / (2ε)` elements of every `S ∈ 𝒮`. -/
theorem TauCetiRoadmap.RegretMinimizationAndEquilibria.balancedSplit_le
    (𝒮 : Finset (Finset ℕ)) (n : ℕ) (h𝒮 : 𝒮.Nonempty) (hsub : ∀ S ∈ 𝒮, S ⊆ Finset.Icc 1 n)
    {ε : ℝ} (hε₀ : 0 < ε) (hε₁ : ε < 1) (c : ℕ → Bool)
    (hc : ∀ j ∈ Finset.Icc 1 n,
      TauCetiRoadmap.RegretMinimizationAndEquilibria.splitPotential 𝒮 ε c j ≤
        TauCetiRoadmap.RegretMinimizationAndEquilibria.splitPotential 𝒮 ε
          (Function.update c j (!c j)) j) :
    TauCetiRoadmap.RegretMinimizationAndEquilibria.splitPotential 𝒮 ε c n ≤ 2 * 𝒮.card ∧
      ∀ S ∈ 𝒮, ∀ b : Bool,
        ((S.filter (fun i ↦ c i = b)).card : ℝ) ≤
          (1 / 2 + ε) * S.card + Real.log (2 * 𝒮.card) / (2 * ε) :=
  sorry
