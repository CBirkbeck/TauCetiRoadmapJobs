/-- 3.3 Unbalanced random bipartite expanders. Let `n, m, K ≥ 1` and `r ≥ 2` with `K ≤ n`, and
`1 ≤ A < r − 1` real with `e^(1+A)·A^(r−A)·n·K^(r−A−1) ≤ m^(r−A)/3`. Among the tuples
`M : [r] → ([n] → [m])`, at least half give a left-regular bipartite multigraph
`(i, ℓ) ↦ M ℓ i` in which every set `S` of at most `K` left vertices has at least `A·|S|`
distinct out-neighbours. -/
theorem TauCetiRoadmap.ExpanderGraphsPartII.unbalanced_bipartite_expanders_exist
    (n m K r : ℕ) (A : ℝ) (hK : 1 ≤ K) (hKn : K ≤ n) (hm : 1 ≤ m) (hr : 2 ≤ r)
    (hA : 1 ≤ A) (hAr : A < (r : ℝ) - 1)
    (h : Real.exp (1 + A) * A ^ ((r : ℝ) - A) * n * (K : ℝ) ^ ((r : ℝ) - A - 1) ≤
      (m : ℝ) ^ ((r : ℝ) - A) / 3) :
    (1 / 2 : ℝ) ≤
      (Nat.card {M : Fin r → Fin n → Fin m // ∀ S : Finset (Fin n), S.card ≤ K →
          A * S.card ≤ ((S ×ˢ (Finset.univ : Finset (Fin r))).image
            fun p : Fin n × Fin r => M p.2 p.1).card} : ℝ) /
        (Nat.card (Fin r → Fin n → Fin m) : ℝ) := by
  sorry
