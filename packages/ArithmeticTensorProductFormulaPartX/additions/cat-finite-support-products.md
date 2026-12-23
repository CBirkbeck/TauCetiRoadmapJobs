### 6.5 Finite-support ℓ² products

Prove `exists_pseudoMetricSpace_withLp_dfinsupp`: let `(X_i, o_i)`, `i ∈ I`, be pointed
pseudometric spaces, and `X` the set of families `(x_i)` with `x_i = o_i` for all but finitely
many `i`, with `d(x, y)² = Σ_i d(x_i, y_i)²`. Then `X` is a pseudometric space, a metric space when
every `X_i` is one, and CAT(0) when every `X_i` is. If in each `X_i` any two points lie in the
image of a distance-preserving map of a real inner product space sending `0` to `o_i`, the same
holds in `X` with base point `(o_i)`. In Lean the base points are the zeros of `Zero` instances,
`X` is `WithLp 2 (Π₀ i, X i)` (Mathlib `DFinsupp`) and its pseudometric structure is asserted to
exist; for copies of one space `Y`, `X` is Mathlib's `ℓ²` space `WithLp 2 (I →₀ Y)`, with the
distance of `Finsupp.dist_def`. (Proved here.)

Route.

- For finite `J ⊆ I` the families equal to `o_i` off `J` form a subset isometric to the `ℓ²`
  product of the `X_i`, `i ∈ J` (Mathlib `PiLp`, `PiLp.dist_eq_sum`), CAT(0) when every `X_i` is,
  by 6.1 and induction on `|J|`. Any three families lie
  in one such subset, so the triangle inequality holds and `X` is a pseudometric space; a family at
  distance `0` from another agrees with it at every `i` when the `X_i` are metric spaces.
- Finitely many families lie in one such subset. A geodesic segment of the subset is one of `X`,
  and the CN inequality at a metric midpoint `m` of `x, y` against `z` is that of a subset
  containing `x, y, m` and `z`.
- For the charts, let `J` be the finite set off which `x` and `y` are at the base points, take
  maps `g_i : F_i → X_i` through `x_i` and `y_i` for `i ∈ J`, and send `v` in the `ℓ²` sum of the
  `F_i`, `i ∈ J`, to the family equal to `g_i(v_i)` on `J` and to `o_i` off `J`. By Pythagoras it
  preserves distances, and it sends `0` to `(o_i)`.

**Checks.**

- Not complete: for `X_i = ℝ`, `o_i = 0` and `I = ℕ`, `X` is the space of finitely supported
  sequences with the `ℓ²` distance, CAT(0) and not complete: the partial sums of
  `Σ_n 2^(−n) e_n` form a Cauchy sequence with no limit in it.
- `ℓ²` and not `ℓ¹`: the sum of the distances in place of the root of the sum of their squares is
  not CAT(0) (6.1, Checks).
- One factor: for `I` a single point, `X` is `X_i`.

*Needs:* 6.1; Tau Ceti `TauCeti.IsCATZeroSpace`; Mathlib `DFinsupp`, `PiLp`, `PiLp.dist_eq_sum`,
`Finsupp.dist_def`.
