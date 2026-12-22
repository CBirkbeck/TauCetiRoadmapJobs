/-- 2.3: the potential `Φ j = Σ_{S ∈ 𝒮} Σ_b Π_{i ∈ S, i ≤ j} (1 + ε (2 [c i = b] − 1))` of a
colouring `c` by `Bool` of the family `𝒮` at step `j`. -/
def TauCetiRoadmap.RegretMinimizationAndEquilibria.splitPotential (𝒮 : Finset (Finset ℕ))
    (ε : ℝ) (c : ℕ → Bool) (j : ℕ) : ℝ :=
  ∑ S ∈ 𝒮, ∑ b : Bool, ∏ i ∈ S.filter (· ≤ j), (1 + ε * if c i = b then 1 else -1)

/-- 2.3: balanced splits by multiplicative weights. If each colour `c j`, `1 ≤ j ≤ n`, minimises
the potential given the earlier colours, the potential ends at most `2 |𝒮|`, and each colour takes
at most `(1/2 + ε) |S| + log (2 |𝒮|) / (2ε)` elements of every `S ∈ 𝒮`. -/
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
