### 3.9 Riemann–Roch along a divisor and interpolation of germs on curves

Prove: let `X` be proper of dimension at most one over a field `k`, `M` a coherent module, and `s` a
section of a line bundle `A` that is a nonzerodivisor of `O_X` at every point, with zero scheme `Z`,
finite over `k`. (1) If `M` is free of rank `r` at the points of `Z`, then
`χ(M ⊗ A^n) = χ(M) + n·r·dim_k Γ(Z, O_Z)` for every `n ∈ ℤ`. (2) For a line bundle `L`, finitely many
points `x_i`, elements `u_i ∈ O_(X,x_i)` and `l_i ∈ ℕ` such that each quotient `O_(X,x_i)/(u_i^(l_i))`
is of finite dimension over `k`, and with `h⁰(L) > Σ_i dim_k O_(X,x_i)/(u_i^(l_i))`, some nonzero
section of `L` has germ in `u_i^(l_i)·L_(x_i)` for every `i`. (3) If
`H¹(X, M ⊗ A⁻¹) = 0`, restriction `Γ(X, M) → Γ(Z, M|_Z)` is onto; `M` need not be free along `Z`.
Route: (1) multiplication by `s` maps `M ⊗ A^(j−1)` injectively into `M ⊗ A^j`, `s` being a unit off
`Z` and a nonzerodivisor on the free stalks along `Z`, with cokernel `(M ⊗ A^j)|_Z`, a module of finite
support whose sections have dimension `r·dim_k Γ(Z, O_Z)`, line bundles on the finite scheme `Z` being
trivial; Euler characteristics are additive on short exact sequences and a module of finite support
has no higher cohomology (§2.6); induct on `n` in both directions. For a vector bundle `M` the step is
the difference formula of Tau Ceti's
`AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf` with
`AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`; here `M` need only be
free along `Z`. (2) is linear algebra: the map from `Γ(X, L)` to the finite-dimensional
`⊕_i L_(x_i)/u_i^(l_i)L_(x_i)` has a nonzero kernel. (3) The image `I` of `M ⊗ A⁻¹` in `M` gives
`0 → I → M → M|_Z → 0`, and `H¹(I)` is a quotient of `H¹(M ⊗ A⁻¹) = 0` because `H²` of the kernel
vanishes on a noetherian space of dimension at most one (§2.6). *Needs:* §§2.6 and 3.3; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf`,
`AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`.

**Checks.**
- On `ℙ¹` with `A = O(1)`, `s` a linear form and `M = O`, (1) gives `χ(O(n)) = 1 + n`.
- One rank `r` at all points of `Z` is needed: on the union `X` of two lines `L₁`, `L₂` in `ℙ²` with
  `A = O(1)` and `s` a linear form meeting them at `a ∈ L₁ ∖ L₂` and `b ∈ L₂ ∖ L₁`, `Z = {a, b}` has
  `dim Γ(Z, O_Z) = 2`, and `M = O_(L₁)` is free of rank 1 at `a` and of rank 0 at `b`;
  `χ(O_(L₁)(n)) = 1 + n`, while the formula with `r = 1` would give `1 + 2n`.
- In (2) the quotients must be finite-dimensional: on `ℙ¹` with `L = O(1)`, one point `x`, `u = 0` and
  `l = 1`, the quotient is the local ring `O_(ℙ¹,x)`, of infinite dimension over `k`, and no nonzero
  section of `L` has zero germ at `x`; read as `0`, that dimension would make (2) false.
- In (2) the inequality is needed: on `ℙ¹` with `L = O(1)`, one point `x`, `u` a uniformiser there and
  `l = 2`, `h⁰(L) = 2` is not more than `dim O_(ℙ¹,x)/(u²) = 2`, and no nonzero linear form vanishes to
  order 2 at a point.
