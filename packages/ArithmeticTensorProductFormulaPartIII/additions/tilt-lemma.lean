/-- 3.9, the tilt lemma: let `f` be a real function on an abelian group, subadditive and
homogeneous for natural multiples. If `x₁, …, x_m` and `b` satisfy
`Σ_i (f z - f (z - x_i)) ≤ b` for every `z`, then `f (x₁ + ⋯ + x_m) ≤ b`. -/
theorem TauCetiRoadmap.ConvexAnalysisAndDuality.le_of_forall_sum_sub_le {G : Type*}
    [AddCommGroup G] {f : G → ℝ} (hadd : ∀ x y, f (x + y) ≤ f x + f y)
    (hsmul : ∀ (n : ℕ) (x : G), f (n • x) = n * f x) {m : ℕ} (x : Fin m → G) {b : ℝ}
    (h : ∀ z, ∑ i, (f z - f (z - x i)) ≤ b) : f (∑ i, x i) ≤ b := by
  sorry
