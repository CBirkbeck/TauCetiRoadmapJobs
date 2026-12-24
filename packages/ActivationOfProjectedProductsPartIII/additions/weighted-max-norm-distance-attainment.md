### 1.5 Distances for weighted max-norms

Target: let `K` be a field with a nonarchimedean absolute value `|·|`, with no completeness
hypothesis and no condition on its value group, `ι` a finite set and `c ∈ (0,∞)^ι`. Prove that
the weighted max-norm `‖x‖_c = max_i c_i |x_i|` attains its infimum on every nonempty affine
subspace of `K^ι`. More generally, let `F ⊇ K` be a field with a nonarchimedean absolute value
extending that of `K`: the infimum of `‖·‖_c` over the `F`-points of a nonempty affine subspace
defined over `K` is attained at a point of `K^ι`. Only the finiteness of `ι` and the form of the
norm, for which the standard basis is orthogonal, are used. For `c ≡ 1` and a linear subspace, the
statement over `F` says that the max-norm distance from a `K`-rational vector to the span of
`K`-rational vectors does not drop when the coefficients range over `F`. Route: elimination along
a direction of the subspace. If the subspace has two `K`-points `y ≠ z`, choose `k` with
`c_k |y_k − z_k| = ‖y − z‖_c`; the map `x ↦ x − λ(x)(y − z)` with `λ(x) = x_k/(y_k − z_k)` sends
the subspace, and its `F`-points, into the part where `x_k = 0`, and it does not raise `‖·‖_c`,
since the ultrametric inequality gives
`c_i |x_i − λ(x)(y_i − z_i)| ≤ max(‖x‖_c, |λ(x)| c_k |y_k − z_k|) = ‖x‖_c`. That part is a
nonempty affine subspace defined over `K` of smaller dimension, so induction on the dimension ends
at a single `K`-point, whose norm is at most that of every point of the subspace and of every
`F`-point of it. *Needs:* Mathlib `AbsoluteValue`, `IsNonarchimedean`.

**Checks.**

- Over `ℚ` with the trivial absolute value, on the line `x₀ + x₁ = 1` with `c = (1, 2)`, the
  points `(1, 0)`, `(0, 1)` and `(a, 1 − a)` with `a ≠ 0, 1` have norms `1`, `2` and `2`, and the
  infimum `1` is attained at `(1, 0)`.
- The ultrametric inequality is needed. For the usual absolute value on `ℝ ⊇ ℚ` and
  `c = (1, √2)`, the norm `max(|x₀|, √2 |1 − x₀|)` on the real points of that line is least only
  at `x₀ = 2 − √2 ≈ 0.585786`, which is not rational, so the infimum over the real points is not
  attained at a rational point.
