/-- 3.5 Penalised barycentres with values in an ordered field, the gap inequality: let `d` be a
pseudometric on `X` with values in a linearly ordered field `K` whose points `p t x y`
(`0 ≤ t ≤ 1`) satisfy the CAT(0) inequality at every `z`, let `L` be convex along these points and
`wᵢ ≥ 0`. If `b` minimizes `G_x(y) = L(y) + ½ ∑ wᵢ d(y, xᵢ)²`, then
`G_x(b) + (∑ wᵢ)/2 · d(y, b)² ≤ G_x(y)` for every `y`. -/
theorem TauCetiRoadmap.CATZeroSpaces.penalisedBarycentre_gap {K X ι : Type*} [Field K]
    [LinearOrder K] [IsStrictOrderedRing K] [Fintype ι] (d : X → X → K)
    (d_nonneg : ∀ x y, 0 ≤ d x y) (d_self : ∀ x, d x x = 0) (d_comm : ∀ x y, d x y = d y x)
    (d_triangle : ∀ x y z, d x z ≤ d x y + d y z) (p : K → X → X → X)
    (hp : ∀ (t : K) (x y z : X), 0 ≤ t → t ≤ 1 →
      d z (p t x y) ^ 2 ≤ (1 - t) * d z x ^ 2 + t * d z y ^ 2 - t * (1 - t) * d x y ^ 2)
    (L : X → K) (hL : ∀ (t : K) (x y : X), 0 ≤ t → t ≤ 1 → L (p t x y) ≤ (1 - t) * L x + t * L y)
    (w : ι → K) (hw : ∀ i, 0 ≤ w i) (x : ι → X) {b : X}
    (hb : ∀ y, L b + (∑ i, w i * d b (x i) ^ 2) / 2 ≤ L y + (∑ i, w i * d y (x i) ^ 2) / 2)
    (y : X) :
    L b + (∑ i, w i * d b (x i) ^ 2) / 2 + (∑ i, w i) / 2 * d y b ^ 2 ≤
      L y + (∑ i, w i * d y (x i) ^ 2) / 2 := sorry

/-- 3.5 Penalised barycentres with values in an ordered field, the Lipschitz bound: in the setting
of `penalisedBarycentre_gap`, if `b` minimizes `G_x` and `b'` minimizes `G_x'`, for the same `L`
and weights, then `(∑ wᵢ) d(b, b') ≤ ∑ wᵢ d(xᵢ, x'ᵢ)`. -/
theorem TauCetiRoadmap.CATZeroSpaces.penalisedBarycentre_dist_le {K X ι : Type*} [Field K]
    [LinearOrder K] [IsStrictOrderedRing K] [Fintype ι] (d : X → X → K)
    (d_nonneg : ∀ x y, 0 ≤ d x y) (d_self : ∀ x, d x x = 0) (d_comm : ∀ x y, d x y = d y x)
    (d_triangle : ∀ x y z, d x z ≤ d x y + d y z) (p : K → X → X → X)
    (hp : ∀ (t : K) (x y z : X), 0 ≤ t → t ≤ 1 →
      d z (p t x y) ^ 2 ≤ (1 - t) * d z x ^ 2 + t * d z y ^ 2 - t * (1 - t) * d x y ^ 2)
    (L : X → K) (hL : ∀ (t : K) (x y : X), 0 ≤ t → t ≤ 1 → L (p t x y) ≤ (1 - t) * L x + t * L y)
    (w : ι → K) (hw : ∀ i, 0 ≤ w i) (x x' : ι → X) {b b' : X}
    (hb : ∀ y, L b + (∑ i, w i * d b (x i) ^ 2) / 2 ≤ L y + (∑ i, w i * d y (x i) ^ 2) / 2)
    (hb' : ∀ y, L b' + (∑ i, w i * d b' (x' i) ^ 2) / 2 ≤ L y + (∑ i, w i * d y (x' i) ^ 2) / 2) :
    (∑ i, w i) * d b b' ≤ ∑ i, w i * d (x i) (x' i) := sorry
