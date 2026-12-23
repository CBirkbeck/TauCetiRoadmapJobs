### 5.3 Rigidity across two half-spaces

Prove `dist_eq_norm_of_halfSpaces`: let `X` be a pseudometric space with the CN inequality at
every fraction, that is `d(m, z)² ≤ (1 − t) d(a, z)² + t d(b, z)² − t(1 − t) d(a, b)²` for every
`z` whenever `t ∈ [0, 1]`, `d(a, m) = t d(a, b)` and `d(m, b) = (1 − t) d(a, b)`. Let `E` be a real
inner product space, `k : E → ℝ` continuous and `f : E → X` with `d(f x, f y) = ‖x − y‖` whenever
`k x ≥ 0` and `k y ≥ 0`, whenever `k x ≤ 0` and `k y ≤ 0`, and for one pair `a, b` with
`k a > 0 > k b`. Then `d(f x, f y) = ‖x − y‖` whenever `k x ≥ 0 ≥ k y`. (Proved here.)

Every CAT(0) pseudometric space has the CN inequality at every fraction. If `m` is at fraction `t`
between `a` and `b` and `γ` is a geodesic segment from `a` to `b`, then
`TauCeti.IsGeodesicSegment.dist_sq_le` at the point `m` gives
`d(m, γ t)² ≤ (1 − t) t² d(a, b)² + t (1 − t)² d(a, b)² − t(1 − t) d(a, b)² = 0`, so `m` has the
distances of `γ t`, and the inequality at `γ t` is `TauCeti.IsGeodesicSegment.dist_sq_le` again.

Route.

- `≤`: `k` vanishes at a point `w` of the segment from `x` to `y` (`intermediate_value_Icc` along
  `AffineMap.lineMap x y`), and `d(f x, f y) ≤ d(f x, f w) + d(f w, f y) = ‖x − w‖ + ‖w − y‖`,
  which is `‖x − y‖`.
- `≥` for `x` with `k x ≥ 0` against `b`: for `s > 1` close to `1`, the point `y = x + s(a − x)` is
  close to `a`, so `k y > 0`, and `a = (1 − t) x + t y` with `t = 1/s ∈ (0, 1)`. The three points
  `x, a, y` lie in `{k ≥ 0}`, so `f a` is at fraction `t` between `f x` and `f y`. The CN
  inequality at `z = f b`, with `d(f a, f b) = ‖a − b‖`, `d(f y, f b) ≤ ‖y − b‖` (the first step)
  and the Euclidean identity `‖a − b‖² = (1 − t)‖x − b‖² + t‖y − b‖² − t(1 − t)‖x − y‖²`, gives
  `(1 − t) ‖x − b‖² ≤ (1 − t) d(f x, f b)²`.
- `≥` for `x` with `k x ≥ 0` and `y` with `k y ≤ 0`: the same argument with the half-spaces
  exchanged, `b` taking the place of `a` and the pair `(x, b)` of the second step that of the
  cross pair: for `s > 1` close to `1`, `y′ = y + s(b − y)` has `k y′ < 0`, `f b` is at fraction
  `1/s` between `f y` and `f y′`, and the CN inequality at `z = f x` gives
  `d(f y, f x) ≥ ‖y − x‖`.

**Checks.**

- The CN hypothesis is needed: in `ℝ²` with the `ℓ¹` distance, `f τ = (τ, 0)` for `τ ≥ 0`,
  `(0, −τ)` for `−1 ≤ τ ≤ 0` and `(−1 − τ, 1)` for `τ ≤ −1`, with `k τ = τ`, preserves distances on
  both half-lines and at the pair `(1, −1)`, but `d(f 2, f (−3)) = d((2, 0), (2, 1)) = 1` against
  `|2 − (−3)| = 5`.
- The cross pair is needed: on a tripod with centre `o`, the map sending `τ` to the point at
  distance `|τ|` from `o` on one leg preserves distances on both half-lines and sends `1` and `−1`
  to one point, at distance `0` against `2`.
- In `ℝ²` with `f` the identity and `k` the first coordinate, all hypotheses hold and the
  conclusion is the Euclidean distance.

*Needs:* Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le`; Mathlib `intermediate_value_Icc`,
`AffineMap.lineMap`.
