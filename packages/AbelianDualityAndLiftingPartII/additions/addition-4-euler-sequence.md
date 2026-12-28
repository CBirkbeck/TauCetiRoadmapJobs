### 5.14 The Euler sequence and first-order motions of maps to projective space

Prove *euler_sequence* and *first_order_motion*. Let `ι` be a finite set, `ℙ = ℙ^ι = Proj ℤ[X_j : j ∈ ι]`
over `ℤ` with its coordinates `X_j`, `f : X → ℙ` a morphism of schemes and `L = f^*O(1)`, with `L^ι`
the direct sum of copies of `L` indexed by `ι`.

- (a) The sequence `0 → O_X → L^ι → f^*T_ℙ → 0` is exact; its first map sends `1` to `(f^*X_j)_j`, its
  second map sends `(s_j)_j` to the tangent section of the point of `ℙ` over `X[ε] = X ×_ℤ
  Spec ℤ[ε]/(ε²)` with coordinates `f^*X_j + ε s_j`, and it is the pullback along `f` of the same
  sequence on `ℙ`.
- (b) Let `a ∈ Γ(X, O_X)` with `a² = 0`, `g : X[ε] → ℙ` a morphism with reduction `f` and tangent
  section `τ ∈ Γ(X, f^*T_ℙ)`, and `f′ : X → ℙ` the composite of `g` with the morphism `X → X[ε]`
  given by `ε ↦ a`. If `τ` is the image of `s ∈ Γ(X, L^ι)`, then `f′` is the morphism given by the
  sections `f^*X_j + a s_j` of `L`; in particular `f′^*O(1) ≅ f^*O(1)`.

The route of (a): on the chart `X_i ≠ 0`, with `x_j = X_j/X_i`, the second map is
`(s_j) ↦ Σ_(j≠i) ((s_j − x_j s_i)/X_i) ∂/∂x_j`, which is onto with kernel spanned by `(X_j)`; the
charts glue (§0.3), and the relative tangent sheaf of `ℙ` over `ℤ` is that of §5.4's projective
bundle of the free module on `ι`. The route of (b): the point of `ℙ` over `X[ε]` with coordinates
`f^*X_j + ε s_j` has reduction `f` and tangent section `τ`, so it is `g`, the points over `X[ε]` with
given reduction forming a torsor under `Γ(X, f^*T_ℙ)` (§4.1); substitute `ε ↦ a`.
*Needs:* §0.3, §4.1, §5.4.

**Checks.**
- `ℙ¹` with coordinates `X₀, X₁` and the point `[1 : x]`: the coordinates `(1 + εs₀, x + εs₁)` give
  `x + ε(s₁ − xs₀)` in the chart, so `(s₀, s₁) ↦ (s₁ − xs₀) ∂/∂x`, with kernel spanned by `(1, x)`.
- `ι` with one element: `ℙ = Spec ℤ`, `T_ℙ = 0`, and the sequence is the isomorphism `O_X → L` given
  by the nowhere vanishing section `f^*X_j`.
