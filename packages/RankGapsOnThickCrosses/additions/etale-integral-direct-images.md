### 2.26 Étale direct images along integral morphisms: exactness, geometric lifts and stalks

Let `f : X → Y` be a morphism of schemes and `F` a sheaf on `X_ét`. A geometric point here has an
algebraically closed field. §2.11's `finite_pushforward_exact` treats finite `f`. Prove:

- *integral_pushforward_exact*: if `f` is integral, `f_*` sends surjections of sheaves of sets or
  of abelian sheaves to surjections and is exact on abelian sheaves, so `R^q f_*F = 0` for `q > 0`
  and `H^q(Y, f_*F) ≅ H^q(X, F)` for every `q`, by the Leray spectral sequence of §2.2 (Stacks,
  Lemma 59.43.5 (04C2)).
- *integral_geometricLifts*: if `f` is integral and `ȳ : Spec Ω → Y` is a geometric point, the
  geometric points `x̄ : Spec Ω → X` with `f ∘ x̄ = ȳ` correspond one to one to the points of the
  fibre `X ×_Y Spec Ω`, all of whose residue fields are `Ω`, since that fibre is integral over `Ω`.
  If `f` is also universally injective there is at most one such `x̄`, and exactly one when `ȳ`
  lies over a point of `f(X)`.
- *finite_pushforward_stalk*: if `f` is finite, the stalk `(f_*F)_ȳ` at a geometric point `ȳ` is
  the product (for abelian sheaves, the direct sum) of the stalks `F_x̄` over the geometric points
  `x̄` with `f ∘ x̄ = ȳ` and the same field (Stacks, Proposition 59.55.2 (03QP), whose proof
  describes the strict henselisation of a finite algebra over a strictly henselian local ring).
- *integral_pushforward_offImage*: if `f` is integral, the restriction of `f_*F` to `Y ∖ f(X)` is
  the final sheaf (zero for abelian sheaves); `f(X)` is closed, `f` being universally closed.
- *integral_universallyInjective_pushforward*: if `f` is integral and universally injective, the
  counit `f^{−1}f_*F → F` is an isomorphism, `f_*` is fully faithful, and its essential image is the
  sheaves whose restriction to `Y ∖ f(X)` is final (for abelian sheaves, those supported in `f(X)`)
  (Stacks, Proposition 59.47.1 (04FZ)).

*Needs:* §§2.1, 2.2 and 2.11; Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`; Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing`.

**Checks.**
- For `f : Spec ℂ → Spec ℝ` and the constant sheaf `ℤ`, the stalk of `f_*ℤ` at the geometric point
  `Spec ℂ → Spec ℝ` is `ℤ²`, one summand for each of the two lifts (the identity and complex
  conjugation). Counting points of `X` instead of geometric lifts would give `ℤ`.
- For the finite map `Spec k ⊔ Spec k → Spec k`, which is not universally injective, the counit is
  not an isomorphism: on each copy `f^{−1}f_*F` is the sum of the stalks of both copies.
- *The field of the geometric point must be algebraically closed.* Let `k = 𝔽₃(t)^sep`, separably
  closed and not perfect, and `f : Spec k(t^{1/3}) → Spec k`, finite, flat and radicial of degree 3.
  The point `id : Spec k → Spec k` has no lift to `Spec k(t^{1/3})` with the field `k`, since `t` has
  no cube root in `k`, so the product over such lifts is `0` for the constant sheaf `ℤ`, while the
  stalk of `f_*ℤ` there is `ℤ`. With the field `k̄` the fibre is one point and the formula gives `ℤ`.
