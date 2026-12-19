### 6.4 Four-point spaces

Prove `isCATZeroSpace_of_fourPoint`: a geodesic pseudometric space in which every four points
satisfy Gromov's four-point condition `d(x, y) + d(z, w) ≤ max(d(x, z) + d(y, w), d(x, w) + d(y, z))`
is CAT(0) (`TauCeti.IsCATZeroSpace`). In particular complete ℝ-trees, among them Tau Ceti's
`Λ`-trees at `Λ = ℝ` with `d = dist`, are Hadamard spaces (Sturm, Prop 3.4, p. 10, for metric
trees). (Proved here.)

Route. Let `m` be a metric midpoint of `x` and `y`, `z` any point, `a = d(z, x)`, `b = d(z, y)`
and `c = d(x, y)`. The four-point condition for `x, y, z, m` reads
`c + d(z, m) ≤ max(a + c/2, c/2 + b)`, so `d(z, m) ≤ max(a, b) − c/2`, and the right side is
nonnegative. For `a ≥ b`, `(a − c/2)² ≤ (a² + b²)/2 − c²/4` is equivalent to `(a − c)² ≤ b²`,
which is the triangle inequality `|a − c| ≤ b`; squaring the bound on `d(z, m)` gives the CN
inequality at `m`. The geodesic clause of `TauCeti.IsCATZeroSpace` is the hypothesis. This is the
argument of the remark on metric trees in the Examples of Layer 1, made a target.

**Checks.**

- ℝ-trees: in a `Λ`-tree at `Λ = ℝ` the four-point condition is Tau Ceti
  `TauCeti.LambdaMetric.IsTree.four_point`, and the tree is geodesic, so the tripod (three copies
  of `[0, ∞)` glued at `0`, with the path metric) is CAT(0).
- On `ℝ` with `|s − t|`, for `x = 0`, `y = 2`, `m = 1` and `z = 3`: `a = 3`, `b = 1`, `c = 2`,
  `d(z, m) = 2 = max(a, b) − c/2`, and the CN inequality is the equality `4 ≤ (9 + 1)/2 − 1 = 4`.
- The geodesic hypothesis is needed: the two-point space `{0, 1} ⊂ ℝ` satisfies the four-point
  condition, as every subset of `ℝ` does, and is not geodesic, so it is not CAT(0).
- The converse fails: the Euclidean plane is CAT(0), while the vertices `(0, 0)`, `(1, 1)`,
  `(1, 0)` and `(0, 1)` of the unit square give `2√2` on the left of the four-point condition and
  `2` on the right.

*Needs:* Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`, and
`TauCeti.LambdaMetric.IsTree.four_point` for a Check.
