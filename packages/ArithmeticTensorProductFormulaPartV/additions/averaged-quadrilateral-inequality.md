### 1.4 The averaged quadrilateral inequality

Prove `averaged_quadrilateral_inequality`: let `G` be a finite abelian group and `D` a real
function on `G × G` that is symmetric, `D(x, y) = D(y, x)`, and satisfies the quadrilateral
inequality `D(w, y) + D(x, z) ≤ D(w, x) + D(x, y) + D(y, z) + D(z, w)` for all `w, x, y, z`. Put
`E(a) = |G|⁻¹ Σ_x D(x, x + a)`. Then `E(a + b) + E(b − a) ≤ 2 E(a) + 2 E(b)` for all `a, b ∈ G`.
If `x + x = 0` for every `x ∈ G`, then `b − a = a + b` and this reads `E(a + b) ≤ E(a) + E(b)`.
For a map `ψ` of `G` into a CAT(0) pseudometric space, `D(x, y) = d(ψ x, ψ y)²` is symmetric and
satisfies the quadrilateral inequality by 1.3 (its direction ⇒, Reshetnyak's inequality with
`2 d(w, x) d(y, z) ≤ d(w, x)² + d(y, z)²`, which holds in every CAT(0) pseudometric space), so the
translation energies `a ↦ |G|⁻¹ Σ_x d(ψ x, ψ(x + a))²` satisfy the same inequality. (Proved here.)

Route. Apply the quadrilateral inequality to the four points `x, x + a, x + a + b, x + b`. Its two
diagonals join `x` to `x + (a + b)` and `x + a` to `(x + a) + (b − a)`, and its four sides join each
point to its translate by `a`, by `b`, by `−a` and by `−b`. Average over `x ∈ G`: each average is
invariant under the translation `x ↦ x + c`, and by symmetry `|G|⁻¹ Σ_x D(x, x − a) = E(a)`. So the
two diagonals average to `E(a + b) + E(b − a)` and the four sides to `2 E(a) + 2 E(b)`.

**Checks.**

- Exponent `2` is needed for the second form. On `ℤ/8`, with `D` the squared distance of the points
  `e^(2πix/8)` of `ℂ`, `E(a) = 4 sin²(πa/8)`, so `E(1) = 2 − √2 ≈ 0.585786` and `E(2) = 2`. Then
  `E(2) > E(1) + E(1) ≈ 1.171573`, while `E(2) + E(0) = 2 ≤ 4 E(1) ≈ 2.343146`.
- The second form can be an equality. On `(ℤ/2)²`, with `D` the squared distance of the corners
  `(a₁, a₂)` of the unit square in `ℝ²`, `E((1, 0)) = E((0, 1)) = 1` and `E((1, 1)) = 2`.

*Needs:* 1.3 (quadrilateral inequality); Mathlib `Finset.expect`.
