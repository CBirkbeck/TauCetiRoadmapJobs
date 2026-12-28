### 2.27 Naturality of the Godement comparison on the Zariski and small étale sites

Let `X` be a scheme and `C` either the Zariski site of `X` (the opens of its underlying space) or its small
étale site. On the Zariski site, the points are the points of `X`; on the étale site, fix a set `P` of
geometric points `p : Spec Ω_p → X`, `Ω_p` separably closed, meeting every point of `X`, each a point of the
site (Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`) with stalk functor `p^{-1}` left adjoint to the
skyscraper functor `p_*`. For an abelian sheaf `F` on `C` let `G(F)` be the product over the points of the
skyscraper sheaves of the stalks of `F` (`∏_x (i_x)_* F_x` on the Zariski site, `∏_(p∈P) p_* p^{-1}F` on the
étale site), `F → G(F)` its unit, and `G^•(F)` the Godement resolution obtained by iterating it. Its terms
are acyclic for global sections (flasque on the Zariski site, §2.5; on the étale site, by the section of
this layer on Godement cochains on the small étale site, for the point system `P`), and `H^n` of
`Γ(X, G^•(F))` is identified with Mathlib's `Sheaf.H F n` by an isomorphism `γ_n(F)`, the identity in
degree `0`: on the Zariski site, the isomorphism induced by any map over `F` from `G^•(F)` into an injective
resolution of `F`; on the étale site, the isomorphism of `δ`-functors of that section (its
*etaleGodement_cohomology*, which its *etaleGodement_pointSystem* gives for `P`). Prove:

- *godement_comparison_natural*: on the Zariski site, `γ_n(F)` is natural in `F`, and for every short exact
  sequence `0 → F′ → F → F″ → 0` of abelian sheaves it carries the connecting map of the short exact
  sequence of complexes `0 → Γ(X, G^•(F′)) → Γ(X, G^•(F)) → Γ(X, G^•(F″)) → 0` to the connecting map of
  `Sheaf.H`; so the `γ_n` form an isomorphism of `δ`-functors, as they do on the étale site by the section
  on Godement cochains on the small étale site.
- *godement_comparison_pullback*: let `f : Y → X` be a morphism of schemes, `C_X`, `C_Y` the sites of the
  same kind, and, on the étale sites, the point sets chosen so that `f ∘ q` lies in the set of `X` for every
  `q` in the set of `Y`. The map `f^{-1}G_X(F) → G_Y(f^{-1}F)` that projects onto the factors indexed by the
  points `f(y)` (Zariski) or `f ∘ q` (étale), applied at each stage of the resolution, and the adjunction
  `Γ(X, −) → Γ(Y, f^{-1}(−))` give a map of complexes `Γ(X, G_X^•(F)) → Γ(Y, G_Y^•(f^{-1}F))`, natural in
  `F`; through `γ_n` on both sides it induces the pullback `Sheaf.H F n → Sheaf.H (f^{-1}F) n` of §2.1
  (Tau Ceti `CategoryTheory.Sheaf.H.pullback` for the inverse image of `f`). For the sets of all geometric
  points with algebraically closed fields, the projection map is that of *etaleGodement_functorial* in the
  section on Godement cochains on the small étale site.

Route. The functor `F ↦ G(F)` is exact, so `F ↦ G^•(F)` is an exact functor to complexes: stalks and
products of abelian groups are exact, and on the étale site the sections of `p_*A` over an étale `U → X`
are a product of copies of `A`, one for each lift of `p` to `U` (Mathlib
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafFunctor`). Its terms are acyclic for global
sections, as said above. On the Zariski site, a map of sheaves lifts to a map of injective resolutions
compatible with the comparison maps from the Godement resolutions, unique up to homotopy, which gives
naturality. For a short exact sequence,
the horseshoe lemma gives a short exact sequence `0 → I′^• → I^• → I″^• → 0` of injective resolutions,
split in each degree. Take any comparison map `G^•(F) → I^•` over `F`. Its composite to `I″^•` and the
composite `G^•(F) → G^•(F″) → I″^•` both lie over `F → F″`, so they are homotopic; the homotopy lifts along
the split surjection `I^• → I″^•`, and correcting by it makes the middle map induce that of `F″`. It then
carries `G^•(F′)` into `I′^•` over the identity of `F′`, so its restriction is homotopic to the comparison
map of `F′`; this homotopy extends along the termwise injection `G^•(F′) → G^•(F)`, which need not split,
because the terms of `I′^•` are injective, and correcting by it makes the middle map restrict to that of
`F′` without changing its composite to `I″^•`. `Γ(X, −)` keeps both sequences exact (the Godement terms
are acyclic, the sequence of resolutions is split), so this map of short exact sequences gives the connecting
maps. For pullback, inverse image is
exact, so both composites `Sheaf.H F n → Sheaf.H (f^{-1}F) n` are maps of `δ`-functors in `F` out of the
universal (effaceable) `δ`-functor `Sheaf.H (−) n`: the first because the map of complexes, natural in `F`,
is a map of short exact sequences of complexes for every short exact sequence of sheaves on `C_X` and its
inverse image on `C_Y`, and `γ_n` is an isomorphism of `δ`-functors on both sides (by the first statement on
the Zariski site, by the section on Godement cochains on the small étale site on the étale site); the
second by the compatibility of the pullback of §2.1 with connecting maps (Tau Ceti
`CategoryTheory.Sheaf.H.pullback_δ`). They agree in degree `0`, where both are the restriction of
sections; so they are equal. On a topological space, for sheaves of modules over a commutative ring, the
isomorphism and its naturality in `F` are Tau Ceti's: the inverse of
`TauCeti.Topology.rightDerivedΓIsoGodement` after forgetting the module structure, followed by
`TauCeti.Topology.moduleCohomologyForgetComparison`.

*Needs:* §2.1, §2.5 and the section of this layer on Godement cochains on the small étale site; Mathlib
`CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.pointSmallEtale`,
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafFunctor`; Tau Ceti `TauCeti.Topology.godementResolution`,
`TauCeti.Topology.rightDerivedΓIsoGodement`, `TauCeti.Topology.moduleCohomologyForgetComparison`,
`CategoryTheory.Sheaf.H.pullback`, `CategoryTheory.Sheaf.H.pullback_δ`.

**Checks.**
- In degree `0`, `H⁰` of `Γ(X, G^•(F))` is the equaliser of the two cofaces `Γ(X, G(F)) ⇉ Γ(X, G²(F))`,
  which is `Γ(X, F)`, and `γ_0(F)` is the identity of `Γ(X, F) = Sheaf.H F 0`; the first Godement term alone
  would not do: for `X = Spec 𝔽_p` on the étale site with `P` all geometric points, `Γ(X, G(ℤ))` has one
  factor `ℤ` for each point of `P`, while `Sheaf.H ℤ 0 = ℤ`.
- On a one-point space with coefficients `𝔽₂`, `γ_0` is the identity of the two-element group and both
  sides vanish in positive degrees.
- The injection of Godement complexes need not split. On a one-point space `G` is the identity, so for
  `0 → ℤ → ℤ → ℤ/2 → 0`, the first map multiplication by `2`, the injection `G(ℤ) → G(ℤ)` is
  multiplication by `2`, and a retraction would give an integer `m` with `2m = 1`; a map `h` from the source
  into an injective group still extends along it: for `h(1) = 1` in `ℚ` the extension is `m ↦ m/2`.
- For `f` the identity of `X`, the projection map is the identity of `Γ(X, G^•(F))` and the pullback is the
  identity; for the inclusion of an open `U ⊂ X` on the Zariski site, the projection onto the factors at
  the points of `U` is the restriction of sections of `G^•(F)` to `U`, and the statement is the
  compatibility of `γ_n` with restriction.
- A point set of `Y` whose images miss the set of `X` gives no projection map: for `f : Spec Ω → Spec k`
  with `Ω` a separably closed extension of `k` and the set of `Spec k` one point over another separably
  closed field, the factor at `f ∘ id_Ω` is absent.
