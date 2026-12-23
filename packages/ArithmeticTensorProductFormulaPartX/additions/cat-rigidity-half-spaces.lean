/-- 5.3 Rigidity across two half-spaces: let `X` be a pseudometric space with the CN inequality at
every fraction, `E` a real inner product space, `k : E → ℝ` continuous and `f : E → X` preserving
distances on `{k ≥ 0}`, on `{k ≤ 0}` and at one pair `a, b` with `k a > 0 > k b`. Then `f`
preserves the distance of every pair `x, y` with `k x ≥ 0 ≥ k y`. -/
theorem TauCetiRoadmap.CATZeroSpaces.dist_eq_norm_of_halfSpaces {X E : Type*}
    [PseudoMetricSpace X] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (hX : ∀ a b m z : X, ∀ t ∈ Icc (0 : ℝ) 1, dist a m = t * dist a b →
      dist m b = (1 - t) * dist a b →
        dist m z ^ 2 ≤ (1 - t) * dist a z ^ 2 + t * dist b z ^ 2 - t * (1 - t) * dist a b ^ 2)
    {k : E → ℝ} (hk : Continuous k) {f : E → X}
    (hpos : ∀ ⦃x y : E⦄, 0 ≤ k x → 0 ≤ k y → dist (f x) (f y) = ‖x - y‖)
    (hneg : ∀ ⦃x y : E⦄, k x ≤ 0 → k y ≤ 0 → dist (f x) (f y) = ‖x - y‖)
    {a b : E} (ha : 0 < k a) (hb : k b < 0) (hab : dist (f a) (f b) = ‖a - b‖)
    {x y : E} (hx : 0 ≤ k x) (hy : k y ≤ 0) : dist (f x) (f y) = ‖x - y‖ := sorry
