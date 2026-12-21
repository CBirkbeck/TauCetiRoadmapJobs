### 2.27 Godement cochains on the small étale site

§2.5 has the Godement resolution of a sheaf on a topological space; this subsection gives its form
on the small étale site, built from all geometric points. For a scheme `X`, let `P(X)` be the set of
geometric points `p : Spec Ω_p → X` with `Ω_p` an algebraically closed field in the universe of `X`
(Stacks, Definition 59.29.1 (03PO)); it is a set one universe higher, and so are the products below.
Each `p` is a point of the small étale site (Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`,
which needs only a separably closed field), with stalk functor `p^{−1}` left adjoint to the
skyscraper functor `p_*` (Mathlib
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction`). For an abelian sheaf `F` on
`X_ét` define *etaleGodement* `G(F) = ∏_{p ∈ P(X)} p_*p^{−1}F` with unit `η : F → G(F)`. The
augmented cosimplicial object `F → G(F) ⇉ G²(F) ⋯` has coface maps built from `η`, and its
differential is the alternating sum of the cofaces. Prove:

- *etaleGodement_resolution*: `η` is a monomorphism and the augmented cosimplicial object is exact.
- *etaleGodement_acyclic*: for `n ≥ 1`, `G^n(F)` is acyclic for `Γ(U, −)` on every étale `U → X`.
- *etaleGodement_cohomology*: `H^q(X, F)` is the `q`-th cohomology of `Γ(X, G^{•+1}(F))`, by the
  isomorphism of δ-functors that is the identity in degree 0; the same holds for the
  iterated-cokernel form of the resolution, Tau Ceti's `CategoryTheory.NatTrans.resolution` of `η`
  (`CategoryTheory.NatTrans.quasiIso_toResolution_app`).
- *etaleGodement_groups*: for a sheaf of groups `𝒢` (for instance `GL_I(O_X)` or `𝔾_m`), a
  1-cocycle of the Godement object of `𝒢` is étale-locally a coboundary.
- *etaleGodement_functorial*: for `f : Y → X`, the map `f^{−1}G_X(F) → G_Y(f^{−1}F)` given by
  projection onto the factors indexed by `f ∘ q`, `q ∈ P(Y)`, makes the construction strictly
  functorial: `(g ∘ f)^* = f^* ∘ g^*` on the Godement complexes.
- *etaleGodement_pointSystem*: let `P′` be a set of morphisms `Spec Ω → X` with `Ω` separably closed
  meeting every point of `X` (for instance one over a separable closure of each residue field, Tau
  Ceti's `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`). The four statements above hold
  for `G′ = ∏_{p ∈ P′}`. For `P″ ⊆ P′`, both meeting every point, the projection `G_{P′} → G_{P″}`
  induces the identity on cohomology; this applies to `P(X) ⊆ P(X) ∪ P′` and to
  `P′ ⊆ P(X) ∪ P′`.
- *etaleGodement_structureSheaf*: `Γ(X, G(O_X)) = ∏_p O^sh_{X,p}`, the product of the strict
  henselisations at the geometric points (§0.12's *Scheme.isHenselization_strictLocalRing*; Stacks,
  Lemma 59.33.1 (04HX)).

Route: the stalk functors at a family of separably closed points meeting every point of `X` are
jointly conservative (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`), and
`P(X)` is such a family. After applying `p^{−1}`, the augmented cosimplicial object has an extra
codegeneracy given by the counit of `p^{−1} ⊣ p_*`, so it is contractible; this gives exactness and
the local triviality of 1-cocycles of sheaves of groups. For `n ≥ 1`, `G^n(F)` is `G` of a sheaf,
so it is a product `∏_p p_*A_p` of skyscraper sheaves. For étale `U → X`, `U ×_X Spec Ω_p` is a
disjoint union of copies of `Spec Ω_p`, one for each lift of `p` to `U`, so the sections of `p_*A_p`
over `U` are a product of copies of `A_p`; abelian sheaves on `Spec Ω_p` are abelian groups, through
global sections, since `Ω_p` is separably closed (§2.15). So `p_*` is exact, and it preserves
injectives, having the exact left adjoint `p^{−1}`. The product over `p` of the direct images of
injective resolutions of the `A_p` is then a resolution of `∏_p p_*A_p` by injective sheaves, whose
sections over every étale `U` are a product of exact complexes of abelian groups, exact in positive
degrees; so `G^n(F)` is acyclic. The route forms no disjoint union of the `Spec Ω_p`, which would
lie one universe higher. Acyclic resolutions compute cohomology as in §2.5.

*Needs:* §§0.12, 2.1, 2.5, 2.15 and 2.26; Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`,
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction`; Tau Ceti
`CategoryTheory.NatTrans.resolution`, `CategoryTheory.NatTrans.quasiIso_toResolution_app`,
`TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`.

**Checks.**
- The equaliser of the two cofaces `Γ(X, G(O_X)) ⇉ Γ(X, G²(O_X))` is `Γ(X, O_X)`.
- For a separably closed field `k` and `X = Spec k`, with the one-point system `{id}`, the
  differentials of the Godement complex of `ℤ` alternate `0, id, 0, id, …`, so `H⁰ = ℤ` and the
  higher groups vanish.
- A point system that misses a point `x` fails: for the skyscraper sheaf `i_{x*}ℤ` at a closed
  point, `η` into `G′` is not injective.
- *Why `P(X)` uses algebraically closed fields.* With all separably closed fields instead, let
  `k = 𝔽₃(t)^sep` and `f : Spec k(t^{1/3}) → Spec k`, a universal homeomorphism. The point
  `id : Spec k → Spec k` is not `f ∘ q` for any such `q`, so the functoriality map of `G(O)` along
  `f` forgets its factor: the unit of `Γ(Spec k, G(O))` equal to `−1` at `id` and to `1` elsewhere is
  not `1` but pulls back to `1`, and pull-back along a universal homeomorphism is not injective on
  Godement cochains. With algebraically closed fields `q ↦ f ∘ q` is a bijection
  `P(Spec k(t^{1/3})) → P(Spec k)` (`integral_geometricLifts`, §2.26).
