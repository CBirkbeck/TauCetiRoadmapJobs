### 0.32 Fibres, ranks and duality of direct images along finite locally free morphisms

For `f : X → Y` affine and `M` quasi-coherent, Tau Ceti has `H^i(Y, f_*M) ≅ H^i(X, M)` for every
`i` (`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`) and the equality of
Euler characteristics over a field (`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`),
base change of `f_*` along every cartesian square
(`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`), and, for every
morphism `f` and every finite locally free `E` on `Y`, the projection formula
`f_*M ⊗ E ≅ f_*(M ⊗ f^*E)` (`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`). For `f`
finite, flat and locally of finite presentation, `f_*` keeps finite local freeness
(`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`) and the rank of `f_*O_X` at
`y` is Mathlib's `AlgebraicGeometry.Scheme.Hom.finrank f y`
(`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`). Prove the
following.

- *pushforward_fibre*: for `f` affine, `y ∈ Y` and `M` quasi-coherent on `X`, the fibre
  `(f_*M)_y ⊗ κ(y)` is the module of global sections of the restriction of `M` to the
  scheme-theoretic fibre `X_y`; this is base change along `Spec κ(y) → Y`.
- *rank_pushforward*: for `f` finite, flat and locally of finite presentation of constant rank `r`
  and `M` finite locally free of constant rank `m` on `X`, `f_*M` is finite locally free of constant
  rank `r·m`. The fibre `X_y` is the spectrum of an artinian `κ(y)`-algebra of dimension `r`, over
  which a projective module of constant rank `m` is free.
- *finiteFlatDualizing*: for `f` finite, flat and locally of finite presentation, let `ω_f` be the
  quasi-coherent `O_X`-module whose direct image is `Hom_{O_Y}(f_*O_X, O_Y)` with its
  `f_*O_X`-module structure (through `relativeSpec_modulesEquiv` of §0.2). Then
  `Hom_{O_Y}(f_*O_X, G) ≅ f_*(ω_f ⊗ f^*G)` for every quasi-coherent `G` on `Y`;
  `(f_*M)^∨ ≅ f_*(M^∨ ⊗ ω_f)` naturally in finite locally free `M` on `X`;
  `ω_{g∘f} ≅ ω_f ⊗ f^*ω_g` for a second such morphism `g : Y → Z`; `ω_f ≅ O_X` when `f` is an
  isomorphism; and `ω_f` is coherent when `Y` is locally noetherian. No noetherian hypothesis enters
  the first four statements.

Route for *finiteFlatDualizing*: `B = f_*O_X` is a finite locally free `O_Y`-algebra, and `f_*`
identifies quasi-coherent `O_X`-modules with quasi-coherent `B`-modules (§0.2). As `B` is finite
locally free, `Hom_{O_Y}(B, G) ≅ Hom_{O_Y}(B, O_Y) ⊗_{O_Y} G` compatibly with the `B`-actions, and
the right side is `f_*ω_f ⊗_B (B ⊗_{O_Y} G)`, the direct image of `ω_f ⊗ f^*G`. Restriction of
scalars from `B` to `O_Y` is left adjoint to `Hom_{O_Y}(B, −)`, so `Hom_{O_Y}(N, O_Y) ≅ Hom_B(N, f_*ω_f)`
for `B`-modules `N` locally of finite presentation; for `N = f_*M` this is
`f_*Hom_{O_X}(M, ω_f) = f_*(M^∨ ⊗ ω_f)`. The same adjunction for `g`, followed by the first formula
with `G = ω_g`, gives `ω_{g∘f}`. Over a locally noetherian `Y`, `f_*ω_f` is finite locally free, so
`ω_f` is coherent.

*Needs:* §§0.2 and 0.4; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`,
`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`,
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`.

**Checks.**
- For `f : Spec k[s, t]/(s, t)² → Spec k` (rank 3), `ω_f` is the `k`-dual of `A = k[s, t]/(s, t)²`,
  which needs two generators over `A` (the duals of `s` and `t`). So `ω_f ≇ O_X`, and
  `(f_*O_X)^∨ ≇ f_*(O_X^∨)` as `f_*O_X`-modules: the rule "the dual of a direct image is the direct
  image of the dual" fails. For the Gorenstein algebra `k[t]/(t²)`, `ω_f ≅ O_X`.
- For `t ↦ t^p` on `𝔸¹` over a field of characteristic `p`, the rank is `p`, and the direct image
  of a rank-2 bundle has rank `2p`.
