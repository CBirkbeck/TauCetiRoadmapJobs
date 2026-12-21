### 0.32 Fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms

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
- *affineProjectionFormula*: for `f` affine, `M` quasi-coherent on `X` and `G` quasi-coherent on
  `Y`, the canonical projection morphism `G ⊗ f_*M → f_*(f^*G ⊗ M)` (Tau Ceti's
  `AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom`) is an isomorphism; with the symmetry of the
  tensor product on both sides, `f_*(M ⊗ f^*G) ≅ f_*M ⊗ G`. Neither flatness nor finiteness is asked
  of `G`. For finite locally free `G` the morphism is invertible for every `f`
  (`AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom`), and it is the forward map of the
  projection formula cited above.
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

Route for *affineProjectionFormula*: affine opens form a basis of `Y`, so it suffices that the
morphism is bijective on sections over every affine open `V = Spec A` of `Y`. There `f⁻¹V = Spec B`
is affine, `f_*M` is quasi-coherent (§0.4, `f` being quasi-compact and separated) and so is `f^*G`
(`AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pullback`). The sections over an affine open of a
tensor product of quasi-coherent modules are the tensor product of the sections
(`AlgebraicGeometry.Scheme.Modules.bijective_μ_sectionsFunctor`), and those of `f^*G` over `f⁻¹V`
are `B ⊗_A G(V)` (`AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackTildeSections`). So the
morphism on sections over `V` is `G(V) ⊗_A M(f⁻¹V) → (B ⊗_A G(V)) ⊗_B M(f⁻¹V)`,
`g ⊗ m ↦ (1 ⊗ g) ⊗ m`, the inverse of the cancellation isomorphism
`(B ⊗_A G(V)) ⊗_B M(f⁻¹V) ≅ G(V) ⊗_A M(f⁻¹V)`.

Route for *finiteFlatDualizing*: `B = f_*O_X` is a finite locally free `O_Y`-algebra, and `f_*`
identifies quasi-coherent `O_X`-modules with quasi-coherent `B`-modules (§0.2). As `B` is finite
locally free, `Hom_{O_Y}(B, G) ≅ Hom_{O_Y}(B, O_Y) ⊗_{O_Y} G` compatibly with the `B`-actions, and
the right side is `f_*ω_f ⊗_B (B ⊗_{O_Y} G)`, the direct image of `ω_f ⊗ f^*G`. Restriction of
scalars from `B` to `O_Y` is left adjoint to `Hom_{O_Y}(B, −)`, so `Hom_{O_Y}(N, O_Y) ≅ Hom_B(N, f_*ω_f)`
for `B`-modules `N` locally of finite presentation; for `N = f_*M` this is
`f_*Hom_{O_X}(M, ω_f) = f_*(M^∨ ⊗ ω_f)`. The same adjunction for `g`, followed by the first formula
with `G = ω_g`, gives `ω_{g∘f}`. Over a locally noetherian `Y`, `f_*ω_f` is finite locally free, so
`ω_f` is coherent.

*Needs:* §§0.2 and 0.4; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`,
`AlgebraicGeometry.IsAffineHom`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`,
`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`,
`AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom`,
`AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom`,
`AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pullback`,
`AlgebraicGeometry.Scheme.Modules.bijective_μ_sectionsFunctor`,
`AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackTildeSections`,
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`.

**Checks.**
- *The coefficient need not be locally free.* For `f : Spec ℤ[t] → Spec ℤ`, `M = O` and `G` the
  module `ℤ/2`, both sides of *affineProjectionFormula* are `𝔽₂[t]` and the morphism is
  `1 ⊗ t^i ↦ (1 ⊗ 1) ⊗ t^i`; `G` is torsion, so it is not finite locally free and the Tau Ceti
  formula does not apply.
- *Affineness is needed.* For the open immersion `j : U = 𝔸² ∖ {0} → 𝔸² = Spec k[x, y]` over a
  field (quasi-compact and separated, not affine), `M = O_U` and `G = O/(x)`: `j_*O_U = O` (Hartogs),
  so `G ⊗ j_*O_U` has global sections `k[y]`, while `j^*G` is the structure sheaf of the punctured
  line `{x = 0, y ≠ 0}`, so `j_*(j^*G)` has global sections `k[y, y⁻¹]`. The projection morphism is
  the inclusion `k[y] → k[y, y⁻¹]`, which misses `y⁻¹`.
- For `f : Spec k[s, t]/(s, t)² → Spec k` (rank 3), `ω_f` is the `k`-dual of `A = k[s, t]/(s, t)²`,
  which needs two generators over `A` (the duals of `s` and `t`). So `ω_f ≇ O_X`, and
  `(f_*O_X)^∨ ≇ f_*(O_X^∨)` as `f_*O_X`-modules: the rule "the dual of a direct image is the direct
  image of the dual" fails. For the Gorenstein algebra `k[t]/(t²)`, `ω_f ≅ O_X`.
- For `t ↦ t^p` on `𝔸¹` over a field of characteristic `p`, the rank is `p`, and the direct image
  of a rank-2 bundle has rank `2p`.
