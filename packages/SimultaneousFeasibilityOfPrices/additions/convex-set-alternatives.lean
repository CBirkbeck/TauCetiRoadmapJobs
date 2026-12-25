/-- 1.5, separation from the open negative orthant: if `ι` is a finite nonempty type and `s` a
convex set of vectors `ι → ℝ` none of whose points has every coordinate negative, then some
probability vector `p` (every `p i ≥ 0`, `∑ i, p i = 1`) has `0 ≤ p ⬝ᵥ x` for every `x ∈ s`. -/
theorem TauCetiRoadmap.ConvexAnalysisAndDuality.exists_simplex_dotProduct_nonneg {ι : Type*}
    [Fintype ι] [Nonempty ι] {s : Set (ι → ℝ)} (hs : Convex ℝ s)
    (hneg : Disjoint s {x | ∀ i, x i < 0}) :
    ∃ p : ι → ℝ, (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧ ∀ x ∈ s, 0 ≤ p ⬝ᵥ x := by
  sorry

/-- 1.5, strict separation from the closed negative orthant: if `ι` is a finite nonempty type
and `K` a compact convex set of vectors `ι → ℝ` none of whose points has every coordinate
nonpositive, then some probability vector `p` has `0 < p ⬝ᵥ x` for every `x ∈ K`. -/
theorem TauCetiRoadmap.ConvexAnalysisAndDuality.exists_simplex_dotProduct_pos {ι : Type*}
    [Fintype ι] [Nonempty ι] {K : Set (ι → ℝ)} (hK : IsCompact K) (hKc : Convex ℝ K)
    (hnonpos : Disjoint K {x | ∀ i, x i ≤ 0}) :
    ∃ p : ι → ℝ, (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧ ∀ x ∈ K, 0 < p ⬝ᵥ x := by
  sorry
