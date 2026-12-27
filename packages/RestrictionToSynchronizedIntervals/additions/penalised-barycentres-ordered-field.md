### 3.5 Penalised barycentres with values in an ordered field

Throughout, `K` is a linearly ordered field, `d` is a pseudometric on a set `X` with values in `K`
(`d ≥ 0`, `d(x, x) = 0`, `d` symmetric, and the triangle inequality), and for all `x, y ∈ X` and
`t ∈ [0, 1]` a point `p_t(x, y) ∈ X` satisfies
`d(z, p_t(x, y))² ≤ (1 − t) d(z, x)² + t d(z, y)² − t(1 − t) d(x, y)²` for every `z ∈ X`. Let
`L : X → K` satisfy `L(p_t(x, y)) ≤ (1 − t) L(x) + t L(y)` for all `x, y` and `t ∈ [0, 1]`, let
`wᵢ ≥ 0` be weights on a finite index type with `W = ∑ wᵢ`, and for a family `x = (xᵢ)` of points
put `G_x(y) = L(y) + ½ ∑ wᵢ d(y, xᵢ)²`.

Prove `penalizedBarycenter_gap`: if `b` minimizes `G_x`, then `G_x(b) + (W/2) d(y, b)² ≤ G_x(y)`
for every `y ∈ X`. So, if `W > 0`, two minimizers of `G_x` are at distance `0`.

Prove `penalizedBarycenter_dist_le`: if `b` minimizes `G_x` and `b'` minimizes `G_x'`, for the
same `L` and weights, then `W d(b, b') ≤ ∑ wᵢ d(xᵢ, x'ᵢ)`.

(Proved here.) At `K = ℝ`, with `p_t(x, y)` the points of geodesic segments and `L = 0`, the
second statement is the Lipschitz bound of barycentres in 3.4, and the first is the variance
inequality of 3.2 for `G_x`, which is midpoint `W/2`-strongly convex. At `K = ℝ`, one point `x₁`
and `w₁ = 1/τ` with `τ > 0`, the minimizers of `G_x` are the points of the Moreau–Yosida resolvent
of `L` at `x₁` and time `τ` (Tau Ceti `TauCeti.moreauYosidaResolvent`); the first statement is
then the inequality of `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` at
convexity parameter `0`, and the second says that the resolvent does not increase distances.

Route. First statement: for `0 < t < 1`, minimality of `b` at `p_t(b, y)`, the hypothesis on the
points at `z = xᵢ` weighted by `wᵢ ≥ 0`, and the inequality for `L` give
`G_x(b) ≤ (1 − t) G_x(b) + t G_x(y) − t(1 − t) W d(b, y)²/2`. Dividing by `t` gives
`G_x(b) + W d(b, y)²/2 ≤ G_x(y) + t W d(b, y)²/2` for every such `t`; with `k = W d(b, y)²/2 ≥ 0`
and, for `ε > 0`, `t = min(ε/(k + 1), 1/2)`, Mathlib's `le_of_forall_pos_le_add` concludes. Two
minimizers `b, b'` with `W > 0` give `G_x(b) + (W/2) d(b', b)² ≤ G_x(b') ≤ G_x(b)`, so
`d(b, b') = 0`. Second statement: add the first statement for `x` at `y = b'` and for `x'` at
`y = b`; `L` cancels and
`W d(b, b')² ≤ ½ ∑ wᵢ (d(b', xᵢ)² + d(b, x'ᵢ)² − d(b, xᵢ)² − d(b', x'ᵢ)²)`. Each bracket is at
most `2 d(b, b') d(xᵢ, x'ᵢ)`, by Reshetnyak's inequality for `d` at
`(a₁, a₂, a₃, a₄) = (b', b, xᵢ, x'ᵢ)`, which the hypothesis on the points and the triangle
inequality give: for any four points `a₁, a₂, a₃, a₄ ∈ X`, with `dⱼₖ = d(aⱼ, aₖ)`, it reads
`d₁₃² + d₂₄² ≤ d₁₄² + d₂₃² + 2 d₁₂ d₃₄`. If `d₁₂ = 0`, the triangle inequality gives `d₁₃ = d₂₃`
and `d₁₄ = d₂₄`; if `d₃₄ = 0`, it gives `d₁₃ = d₁₄` and `d₂₃ = d₂₄`; in both cases the inequality is
an equality. Otherwise put `η = d₁₂/(d₁₂ + d₃₄)`, which lies in `(0, 1)`, `q = p_η(a₂, a₄)`,
`u = d(a₁, q)` and `v = d(q, a₃)`. Then `d₁₃² ≤ (u + v)² ≤ u²/η + v²/(1 − η)`, by the triangle
inequality and because the difference of the last two is `(u(1 − η) − vη)²/(η(1 − η)) ≥ 0`. The
hypothesis on the points at `z = a₁` and at `z = a₃` gives
`u² ≤ (1 − η) d₁₂² + η d₁₄² − η(1 − η) d₂₄²` and `v² ≤ (1 − η) d₂₃² + η d₃₄² − η(1 − η) d₂₄²`, so
`d₁₃² ≤ ((1 − η)/η) d₁₂² + d₁₄² + d₂₃² + (η/(1 − η)) d₃₄² − d₂₄²`, and with this `η` the first and
the fourth term are each `d₁₂ d₃₄`. This is the route of Reshetnyak's inequality in 1.3, with the
point `p_η(a₂, a₄)` in place of a point of a geodesic segment. Summing the brackets with the weights
`wᵢ ≥ 0` gives `W d(b, b')² ≤ d(b, b') ∑ wᵢ d(xᵢ, x'ᵢ)`; divide by `d(b, b')` when it is positive;
when it is `0` the left side of the second statement is `0` and the right side is `≥ 0`.

**Checks.**

- On `K = ℝ` with `p_t(x, y) = (1 − t)x + ty`, `L = 0` and weights `(1/2, 1/2)` at `x = (0, 2)`,
  the minimizer is `1`, with `G_x(1) = 1/2`, and the first statement reads
  `1/2 + (y − 1)²/2 ≤ (y² + (y − 2)²)/4`, an equality for every `y`.
- With `W = 0`, `G_x = L`: the first statement is the minimality of `b`, and the second reads
  `0 ≤ 0`.
- The weights are not normalized: on `ℝ` with `L = 0`, the weights `(1, 1)` at `x = (0, 2)` and
  `x' = (0, 4)` have the minimizers `1` and `2`, and the second statement reads
  `2 · 1 ≤ 0 + 2`, an equality; the bound `d(b, b') ≤ ∑ wᵢ d(xᵢ, x'ᵢ)/W` is the normalized form.
- Reshetnyak's inequality in the route, computed: on `ℝ` with `p_t(x, y) = (1 − t)x + ty`, the
  points `(a₁, a₂, a₃, a₄) = (0, 1, 3, 2)` give `d₁₃² + d₂₄² = 9 + 1 = 10` and
  `d₁₄² + d₂₃² + 2 d₁₂ d₃₄ = 4 + 4 + 2 = 10`, an equality, while dropping the term `2 d₁₂ d₃₄`
  would give the false `10 ≤ 8`.

*Needs:* Mathlib `le_of_forall_pos_le_add`.
