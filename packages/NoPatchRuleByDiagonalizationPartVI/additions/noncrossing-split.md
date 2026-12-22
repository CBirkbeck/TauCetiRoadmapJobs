### 6.6 A triangle on every pair that crosses no member of a non-crossing set

*Needs:* §6.1.

- **Crossing pairs.** Pairs `(a, b)` and `(i, j)` of integers with `a < b` and `i < j` cross when
  `a < i < b < j` or `i < a < j < b`; for vertices of the convex `N`-gon this is `Polygon.Crosses`.
- **Splitting** (`exists_split_of_not_crosses`). Let `D` be a set of such pairs no two of which
  cross, and `a + 2 ≤ b` integers such that `(a, b)` crosses no member of `D`. Then some `m` with
  `a < m < b` has neither `(a, m)` nor `(m, b)` crossing a member of `D`.
- **Triangles of a triangulation.** In a triangulation of the convex `N`-gon, `N ≥ 3`, every
  diagonal `(a, b)`, and the side `(0, N − 1)`, is a side of a triangle with vertices `a < m < b`
  whose two other sides are sides of the polygon or diagonals of the triangulation. A prose
  corollary.

Route: let `m` be the largest integer with `a < m < b` such that `m = a + 1` or `(a, m) ∈ D`. Then
`(a, m)` crosses no member of `D`: for `m = a + 1` no integer lies strictly between `a` and `m`, and
otherwise `(a, m) ∈ D`. Let `(i, j) ∈ D` cross `(m, b)`. If `m < i < b < j`, then `(i, j)` crosses
`(a, b)`. If `i < m < j < b`, then `a < i` makes `(i, j)` cross `(a, m)`, `i < a` makes it cross
`(a, b)`, as `a < m < j < b`, and `i = a` gives `(a, j) ∈ D` with `m < j < b`, against the choice
of `m`. For a triangulation take for `D` its diagonals: `(a, b)` crosses none of them (for the side
`(0, N − 1)`, because no vertex lies outside `0, …, N − 1`), and each of `(a, m)` and `(m, b)` that
is not a side of the polygon is a diagonal, not being `(0, N − 1)` as `a < m < b`, that crosses no
diagonal of the triangulation, so it belongs to it by maximality.

**Checks.**
- For `D = {(0, 3)}` and `(a, b) = (0, 5)` the route takes `m = 3`, and `(0, 3)` and `(3, 5)` cross
  no member of `D`; `m = 1` would leave `(1, 5)`, which crosses `(0, 3)`.
- For every set `D` of pairwise non-crossing pairs `(i, j)` with `0 ≤ i < j ≤ 6` (25,216 sets) and
  every `(a, b)` with `0 ≤ a` and `a + 2 ≤ b ≤ 6` that crosses no member of `D` (164,992 cases), the
  route's `m` splits `(a, b)`.
- In the pentagon triangulated by `(0, 2)` and `(0, 3)`, the side `(0, 4)` lies in the triangle
  `0 < 3 < 4`.
- Negative control: `a + 2 ≤ b` is needed, as `(a, a + 1)` has no integer strictly inside.
