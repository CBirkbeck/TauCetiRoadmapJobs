### 6.4 Wedges of rays

Prove `wedgeOfRays_properties`: for a nonempty set `ρ`, let `X_ρ` be the wedge of copies of
`[0, ∞)` indexed by `ρ`, glued at `0`: the vertex and the points `(δ, r)` with `δ ∈ ρ` and
`r > 0`, where `(δ, r)` is at distance `r` from the vertex, `|r − r′|` from `(δ, r′)` and `r + r′`
from `(δ′, r′)` for `δ′ ≠ δ`. Then `X_ρ` is complete, geodesic and satisfies the four-point
condition, so it is a complete real tree (ContinuumRandomTrees §1.3), and it is CAT(0). If `ρ` has
at least two elements, any two points of `X_ρ` lie on the image of a geodesic line `c : ℝ → X_ρ`
with `c 0` the vertex. In Lean `X_ρ` is `wedgeOfRays ρ`, the union of the coordinate half-axes
`{r · e_δ : r ≥ 0}` of `ℓ¹(ρ)` (Mathlib `lp`), which carries this distance. (Proved here.)

Route.

- *Geodesic and complete.* Two points on one ray are joined along it, and points on two rays
  through the vertex. A Cauchy sequence whose radii tend to `0` converges to the vertex; otherwise
  its terms are eventually on one ray, since points on two different rays are at distance at least
  the larger radius, and that ray is isometric to `[0, ∞)`.
- *The four-point condition.* With `(x | y)` the Gromov product at the vertex (Mathlib
  `Metric.gromovProduct`), equal to `min(r, r′)` for two points on one ray and to `0` across,
  `d(x, y) = r + r′ − 2 (x | y)`. For four points, of the three sums `(x | y) + (z | w)` over the
  pairings the two smallest are equal, by cases on the rays that carry the points; this is the
  four-point condition.
- *CAT(0).* A geodesic space with the four-point condition is CAT(0), by the remark in the
  Examples of Layer 1: at a metric midpoint `m` of `x, y` it gives
  `d(z, m) ≤ max(d(z, x), d(z, y)) − d(x, y)/2`, and squaring gives the CN inequality by the
  triangle inequality.
- *Lines.* For two points take their rays, completed by another ray when they agree or a point is
  the vertex, and parametrize the union of the two rays by signed radius.

**Checks.**

- One ray: for `ρ` a single element, `X_ρ` is `[0, ∞)`, which contains no isometric image of `ℝ`;
  the last clause needs two elements.
- Four rays: the four points at radius `1` on four rays have all three pairing sums
  `d(x, y) + d(z, w)` equal to `4`, so the four-point condition holds with equality.
- A tripod: with legs of length `1` to `x, y, z`, the vertex is the midpoint of `x` and `y`, and
  the CN inequality at `z` reads `1 ≤ (4 + 4)/2 − 4/4 = 3`.

*Needs:* the remark on the four-point condition in the Examples of Layer 1; ContinuumRandomTrees
§§1.1 and 1.3; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`; Mathlib `lp`,
`Metric.gromovProduct`, `Isometry`.
