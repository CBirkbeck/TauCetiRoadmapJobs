# Roadmap: rank gaps on thick crosses, part I

**Summary.** This roadmap builds the machinery behind a uniform gap between normalised cohomology
counts of twisted bundles on the thickenings `D_n = {x^n = 0}` of an ample curve `D` on a
smooth projective surface `X` in positive characteristic. A twisted bundle is presented by an
invertible matrix of unit cochains in a canonical Godement cochain model of the étale site, and its
twisting is a unit 2-cochain `g`, its charge. Bundles are pushed along a tilt, a Frobenius-type
endomorphism that raises the curve's equation to a power. The gap itself is the subject of a
proposed continuation, RankGapsOnThickCrossesPartII.

The headline theorems are these.

- *The bridge.* Let `X` be noetherian, `n ≥ 1` invertible on `X`, and `g` a unit 2-cochain that is
  étale-locally a curvature with `g^n = 1`. The twisted lines with curvature `g` and `n`-th power 1
  form a gerbe banded by `μ_n`, and every class of `H²(X, μ_n)` arises this way. Twisted bundles of
  charge `g^a` are equivalent to the locally free twisted modules of finite constant rank and weight
  `a mod n` on that gerbe. For every `g`, `g` is a curvature at the generic point of an integral `X`
  exactly when its Brauer class vanishes there.
- *Uniform regularity.* Let `X` be proper over a noetherian ring and `L` ample. Then global
  generation, tensor products, pull-backs and pushes along finite flat maps move regularity bounds
  by constants that do not depend on the bundle or its rank. For a finite flat endomorphism `Q` with
  `Q^*L ≅ L^q`, `q ≥ 2`, one constant serves all iterates of `Q`.
- *The rank-one threshold.* Let `X` be integral, proper and Cohen–Macaulay of dimension at least 2
  over a field, with `L` ample and `s` a nonzero section of `L` whose zero scheme `D` is integral
  and Cohen–Macaulay. There is `C ≥ 0` with the following property. Let `A`, `B` be twisted bundles
  on `X` of opposite charges `g` and `g⁻¹` whose product `A ⊗ B`, which is neutral, has bound `b`.
  Let `E`, `F` be neutral twisted bundles on `dD`, with `d ≥ 2b + C`, whose product is the
  restriction of `A ⊗ B`, whose restrictions to `D` have bound `b`, and which both have nonzero
  sections. Then `g` is a curvature at the generic point of `X`.
- *Regular alphabets.* On a board over a perfect field of characteristic `p`, the rows of pushed
  letters are restrictions of the members of a batch: classes on `X` with a common bound
  `n³ − c` on the curve, whose balanced products, which are neutral, have the same bound on `X`,
  for all large `n`.

The roadmap sits in Tau Ceti as follows.

- AlgebraicModuliForArithmeticGeometry supplies gerbes, bands and their classification by `H²`.
- HeightsRationalPointsAndObstructions supplies the twisted modules of the bridge.
- SchemeAndStackFoundations supplies scheme Frobenius, étale and coherent cohomology, Serre
  duality and bundles on curves.
- The proposed continuations RankGapsOnThickCrossesPartII and TwistedBundlesAndHermitianPencils
  are intended to build on the cochain model, boards and the uniform estimates.

Layer 0 states the general inputs: direct images, étale Godement cochains, uniform regularity,
negative vanishing, divisor sequences, Frobenius and detection on thickenings. Layer 1 defines
boards, Layer 2 the cochain model and the bridge. Layer 3 moves bounds along pushes, and Layer 4
regularises alphabets. Layer 5 holds the threshold and the barrier, Layer 6 the reservoir and the
vacuum, and Layer 7 the slot and graph comparisons.

## Conventions

These four conventions keep their numbering, so that other roadmaps can cite them by number.

(i) *Schemes and counts.* Schemes are arbitrary; no universe restriction is part of any statement.
The cochain rings of §2.1 are products over the geometric points of a scheme with values in
algebraically closed fields of the scheme's universe, so they lie one universe higher. `k` denotes
a field. For `π : X → Spec k` proper and a vector bundle (finite locally free module) `M`,
`h^i(M) = dim_k H^i(X, M)` and `χ(M) = Σ_i (−1)^i h^i(M)`. Cohomology of quasi-coherent modules
is Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, and étale cohomology is
Mathlib's `CategoryTheory.Sheaf.H` on the small étale site.

(ii) *Line bundles and twists.* Line bundles are invertible sheaves. Relations such as `T^*x = x^r`
between sections of line bundles are asserted through specified isomorphisms of line bundles, as in
§1.3. `H^t` is the `t`-th tensor power of `H` and `M(t) = M ⊗ H^t`. `H^t` also denotes the neutral
rank-one class of `H^t` (§2.4).

(iii) *Étale direct images along integral maps.* "(EB)" names the package of facts of §0.2:

- direct image along an integral morphism commutes with every base change and has no higher direct
  images;
- along a finite morphism its stalk at a geometric point with algebraically closed field is the
  product of the stalks over the lifts with the same field;
- along an integral universally injective morphism, such a geometric point over the image has
  exactly one such lift;
- it vanishes off the image;
- for an integral universally injective morphism the counit `f^*f_* → id` is an isomorphism;
- a universal homeomorphism induces isomorphisms on étale cohomology.

These are theorems of §0.2, never hypotheses. A route that uses them says "(EB)".

(iv) *Notation.* `Pos q = {0, 1, …, q}`. `sign(0) = 1` and `sign(i) = −1` for `i ≠ 0`. "For all
large `n`" means for all `n` beyond some `n₀`. `#S` is the number of elements of a finite set `S`.
The cochain coface maps are named as in §2.1. "Cross" is the word of the manuscript (OAI26TCD),
whose configuration is two curves meeting in a corner. The configuration of Layer 1 is one ample
curve carrying `2d` marked points, which plays the same part.

*Section numbers.* The sections of each layer are numbered from 1. Other roadmaps may cite a section
by its layer and a letter that gives its position: §2(g) is §2.7, §6(b)(ii) is §6.2(ii), and §2
alone is Layer 2.

### Where the inputs of each section are stated

The general inputs that each section takes beyond the cited roadmaps are stated in Layer 0. Other
roadmaps may cite them by these numbers.

| Inputs of | Stated in |
|---|---|
| §1 (Frobenius as a tilt) | §0.8 |
| §2 (direct images along affine and finite locally free maps) | §0.1 |
| §2 (étale direct images along finite and integral maps, (EB)) | §0.2 |
| §2 (Godement cochains of the étale site) | §0.3 |
| §2 (direct images of twisted modules) | §0.10 |
| §3 (uniform regularity rules) | §0.4 |
| §3 (diagonal of a universally injective map) | §0.7 |
| §3 (Euler characteristic along a nilpotent ideal) | §0.6 |
| §5 (negative vanishing) | §0.5 |
| §5 (divisor sequences on `nD`) | §0.6 |
| §6 (fibres of Frobenius direct images) | §0.8 |
| §6 (detection of cohomology on thickenings) | §0.11 |
| §7 (right exactness of top cohomology, Euler characteristics under injections, subframes) | §0.9 |

## Layer 0: General inputs: direct images, Godement cochains, regularity, Frobenius

Each section states a general fact at the generality its uses need. The natural home of each is
named. What the home or the pinned libraries already contain is cited, and only the rest is stated
here.

### 0.1 Direct images along affine and finite locally free morphisms

The natural home is SchemeAndStackFoundations §0.4. Tau Ceti already has the following, all cited:

- for `f : X → Y` affine and `M` quasi-coherent, `H^i(Y, f_*M) ≅ H^i(X, M)` for all `i`
  (`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`), so Euler characteristics
  agree over a field (`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`);
- the projection formula `f_*M ⊗ E ≅ f_*(M ⊗ f^*E)` for every morphism `f` and every finite
  locally free `E` on `Y` (`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`);
- base change of `f_*` along every cartesian square with `f` affine
  (`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`);
- for `f` finite, flat and locally of finite presentation, `f_*` preserves finite locally free
  modules (`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`), and
  the rank of `f_*O_X` at `y` is Mathlib's rank `AlgebraicGeometry.Scheme.Hom.finrank f y`
  (`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`).

State and prove the rest.

- *Fibres.* For `f` affine, `y ∈ Y` and `M` quasi-coherent on `X`, the fibre
  `(f_*M)_y ⊗ κ(y)` is the module of global sections of the restriction of `M` to the
  scheme-theoretic fibre `X_y`. This is base change along `Spec κ(y) → Y`.
- *Ranks.* Let `f` be finite, flat and locally of finite presentation of constant rank `r`, and `M`
  a vector bundle of constant rank `m` on `X`. Then `f_*M` is a vector bundle of constant rank
  `r·m`. The fibre `X_y` is the spectrum of an artinian `κ(y)`-algebra of dimension `r`, and a
  projective module of constant rank `m` over it is free.
- *Duality for finite locally free maps.* For `f` finite, flat and locally of finite presentation,
  let `ω_f` be the quasi-coherent `O_X`-module with `f_*ω_f = Hom_{O_Y}(f_*O_X, O_Y)`, with its
  `f_*O_X`-module structure. Then `ω_f` is coherent when `Y` is locally noetherian. For every
  quasi-coherent `G` on `Y`, `Hom_{O_Y}(f_*O_X, G) ≅ f_*(ω_f ⊗ f^*G)`. For every vector bundle `M`
  on `X`, `(f_*M)^∨ ≅ f_*(M^∨ ⊗ ω_f)`, naturally in `M`. For a second such map `g : Y → Z`,
  `ω_{g∘f} ≅ ω_f ⊗ f^*ω_g`, and `ω_f ≅ O_X` when `f` is an isomorphism.

Route (duality). `B = f_*O_X` is a finite locally free `O_Y`-algebra, and `f_*` is an equivalence
from quasi-coherent `O_X`-modules onto quasi-coherent `B`-modules. Since `B` is finite locally free,
`Hom_{O_Y}(B, G) ≅ Hom_{O_Y}(B, O_Y) ⊗_{O_Y} G` compatibly with the actions of `B`, and the right
side is `f_*ω_f ⊗_B (B ⊗_{O_Y} G)`, the module of `ω_f ⊗ f^*G`. Restriction of scalars from `B` to
`O_Y` is left adjoint to `Hom_{O_Y}(B, −)`, so `Hom_{O_Y}(N, O_Y) ≅ Hom_B(N, f_*ω_f)` for
`B`-modules `N` locally of finite presentation. For `N = f_*M` this is
`f_*Hom_{O_X}(M, ω_f) = f_*(M^∨ ⊗ ω_f)`. The same adjunction for `g`, followed by the first formula
with `G = ω_g`, gives `ω_{g∘f}`. No noetherian hypothesis enters these formulas. Coherence of `ω_f`
over a locally noetherian `Y` holds because `f_*ω_f` is finite locally free over `O_Y`. Over an
affine `Y`, `ω_f` is the value at `O_Y` of the right adjoint of the derived direct image,
concentrated in degree 0 because `B` is projective; only the elementary form above is used here.

**Checks.**

- For `f : Spec k[s, t]/(s, t)² → Spec k` (rank 3), `ω_f` is the `k`-dual of `A = k[s, t]/(s, t)²`.
  It needs two generators over `A`, the duals of `s` and of `t`, so `ω_f ≇ O_X` and
  `(f_*O_X)^∨ ≇ f_*(O_X^∨)` as `f_*O_X`-modules. The plausible rule "the dual of a direct image is
  the direct image of the dual" fails here. For `A = k[t]/(t²)`, a Gorenstein algebra, `ω_f ≅ O_X`.
- For `f : 𝔸¹ → 𝔸¹`, `t ↦ t^p` over a field of characteristic `p`, the rank is `p`, and
  `f_*O(a)` on the line has rank `p` for every `a`.

Locator: OAI26lib, CoherentSheaves/BoundPush.lean (Regular.fwd, Map.IsPush.regular_iff), for
cohomology and regularity along affine direct images only; the duality statements rest on the
derivation above.
*Needs:* SchemeAndStackFoundations §0.4; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`,
`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`,
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`.

### 0.2 Étale direct images along finite and integral morphisms

The natural home is SchemeAndStackFoundations §2.11, whose `finite_pushforward_exact` is cited:
for `f` finite, `f_*` is exact on abelian sheaves on the small étale sites and `R^q f_* = 0` for
`q > 0`, and for `f` integral, `f_*` commutes with every base change. EtaleCohomologyFoundations
§F.0.4 is cited for topological invariance: a universal homeomorphism `f : X → Y` gives an
equivalence of small étale sites, it transports sheaves, and `H^q(Y, G) ≅ H^q(X, f^{−1}G)`.

State and prove the rest. Let `f : X → Y` be a morphism of schemes and `F` a sheaf on `X_ét`.

- If `f` is integral, `f_*` sends surjections of sheaves (of sets or abelian groups) to
  surjections and is exact on abelian sheaves. So `R^q f_*F = 0` for `q > 0` (the right derived
  functors of an exact functor vanish), and `H^q(Y, f_*F) ≅ H^q(X, F)` for every `q` (Leray).
- *Lifts.* Let `f` be integral and `ȳ : Spec Ω → Y` a geometric point with `Ω` algebraically
  closed. The geometric points `x̄ : Spec Ω → X` with `f ∘ x̄ = ȳ` correspond one to one to the
  points of the fibre `X ×_Y Spec Ω`, all of whose residue fields are `Ω`. So if `f` is also
  universally injective there is at most one such `x̄`, and exactly one when `ȳ` lies over a point
  of `f(X)`.
- If `f` is finite, then for every geometric point `ȳ : Spec Ω → Y` with `Ω` algebraically closed,
  the stalk `(f_*F)_ȳ` is the product (for abelian sheaves, the direct sum) of the stalks `F_x̄`
  over the geometric points `x̄ : Spec Ω → X` with `f ∘ x̄ = ȳ`.
- If `f` is integral, `f_*F` restricted to `Y ∖ f(X)` is the final sheaf (zero for abelian
  sheaves). The image `f(X)` is closed because `f` is universally closed.
- If `f` is integral and universally injective, the counit `f^{−1}f_*F → F` is an isomorphism,
  `f_*` is fully faithful, and its essential image is the sheaves whose restriction to `Y ∖ f(X)`
  is final (abelian sheaves supported in `f(X)`).

Route: exactness and the counit, StacksEtale Lemma 04C2 and Proposition 04FZ; the lifts, because
`X ×_Y Spec Ω` is integral over `Ω`, so its residue fields are algebraic over `Ω`; the stalk
formula, Proposition 03QP with the description of the strict henselisation of a finite algebra
over a strictly henselian local ring; the Leray spectral sequence, Proposition 03QC.

**Checks.**

- For `f : Spec ℂ → Spec ℝ` and the constant sheaf `ℤ`, the stalk of `f_*ℤ` at the geometric point
  `Spec ℂ → Spec ℝ` is `ℤ²`, one summand for each of the two lifts (the identity and complex
  conjugation). Counting points of `X` instead of geometric lifts would give `ℤ`.
- For the finite map `Spec k ⊔ Spec k → Spec k`, which is not universally injective, the counit
  is not an isomorphism: on each copy, `f^{−1}f_*F` is the sum of the stalks of both copies.
- *The field of the geometric point must be algebraically closed.* Let `k = 𝔽₃(t)^sep`, which is
  separably closed and not perfect, and `f : Spec k(t^{1/3}) → Spec k`, finite, flat and radicial
  of degree 3. The point `id : Spec k → Spec k` has no lift to `Spec k(t^{1/3})` with the field
  `k`, since `t` has no cube root in `k`, so the product over such lifts is 0 for the constant
  sheaf `ℤ`, while the stalk of `f_*ℤ` there is `ℤ`. With the field `k̄` the fibre is one point and
  the formula gives `ℤ`.

Locator: StacksEtale Lemma 04C2, Proposition 03QP, Lemmas 0959 and 0EYP, Proposition 04FZ,
Theorem 04DZ, Proposition 03SI, Proposition 03QC.
*Needs:* SchemeAndStackFoundations §§2.1 and 2.11; EtaleCohomologyFoundations §F.0.4; Mathlib
`AlgebraicGeometry.Scheme.pointSmallEtale`; Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`.

### 0.3 Godement cochains on the small étale site

The natural home is SchemeAndStackFoundations §2.5, which states the Godement resolution on
topological spaces (`quasiIso_toGodementResolution_app`, `sheafH_iso_godement`). The étale form
is stated here.

For a scheme `X`, let `P(X)` be the set of geometric points `p : Spec Ω_p → X`, with `Ω_p` an
algebraically closed field in the universe of `X`, as in StacksEtale Definition 03PO. Each is a
point of the small étale site (Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`, which needs only
a separably closed field), with stalk functor `p^{−1}` and skyscraper functor
`p_*` (Mathlib `CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction`). For an
abelian sheaf `F` on `X_ét`, let `G(F) = ∏_{p ∈ P(X)} p_*p^{−1}F`, with unit `η : F → G(F)`. The
cosimplicial Godement object `F → G(F) ⇉ G²(F) ⋯` has coface maps built from `η`, and its
differential is the alternating sum of the cofaces.

- *Resolution.* `η` is a monomorphism and the augmented cosimplicial object is exact.
- *Acyclicity.* For `n ≥ 1`, `G^n(F)` is acyclic for `Γ(U, −)` on every étale `U → X`.
- *Cohomology.* Hence `H^q(X, F)` is the `q`-th cohomology of `Γ(X, G^{•+1}(F))`, by the
  isomorphism of δ-functors that is the identity in degree 0. The same holds for the
  iterated-cokernel form of the resolution, Tau Ceti's `CategoryTheory.NatTrans.resolution` of `η`
  (`CategoryTheory.NatTrans.quasiIso_toResolution_app`).
- *Sheaves of groups.* For a sheaf of groups `𝒢` (for instance `GL_I(O_X)` or `𝔾_m`), a
  1-cocycle of the Godement object of `𝒢` is étale-locally a coboundary.
- *Functoriality.* For `f : Y → X`, the map `f^{−1}G_X(F) → G_Y(f^{−1}F)`, given by projection onto
  the factors indexed by `f ∘ q` for `q ∈ P(Y)`, makes the construction strictly functorial:
  `(g ∘ f)^* = f^* ∘ g^*` on the Godement complexes.
- *Point systems.* Let `P′` be a set of morphisms `Spec Ω → X` with `Ω` separably closed, meeting
  every point of `X` (for instance one over a separable closure of each residue field, Tau Ceti's
  `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`). The resolution, acyclicity,
  cohomology and sheaves-of-groups statements hold for `G′ = ∏_{p ∈ P′}`. For `P″ ⊆ P′`, both
  meeting every point, the projection `G_{P′} → G_{P″}` induces the identity on cohomology; this
  applies to `P(X) ⊆ P(X) ∪ P′` and to `P′ ⊆ P(X) ∪ P′`.
- For the structure sheaf, `Γ(X, G(O_X)) = ∏_p O^sh_{X,p}`, the strict henselisations at the
  geometric points (StacksEtale Lemma 04HX).

Route. The stalk functors at geometric points are jointly conservative (StacksEtale Theorem 03PU,
Remarks 040S). After applying `p^{−1}`, the augmented cosimplicial object has an extra codegeneracy,
given by the counit of `p^{−1} ⊣ p_*`, so it is contractible; this gives exactness, and also the
local triviality of 1-cocycles of sheaves of groups. `G^n(F)` is `P_*A` for the morphism
`P : ∐_p Spec Ω_p → X` and a sheaf `A` on the disjoint union. For étale `U → X`, `U ×_X Spec Ω_p`
is a disjoint union of spectra of `Ω_p`, which has no higher étale cohomology (StacksEtale
Lemma 03QU, the Galois group being trivial). So `R^qP_* = 0`, and `P_*A` is acyclic by Leray
(Proposition 03QC). Acyclic resolutions compute cohomology as in SchemeAndStackFoundations §2.5.

**Checks.**

- The equaliser of the two cofaces `Γ(X, G(O_X)) ⇉ Γ(X, G²(O_X))` is `Γ(X, O_X)`.
- A point system that misses a point `x` fails: for the skyscraper sheaf `i_{x*}ℤ` at a closed
  point, `η` into `G′` is not injective.
- *Why `P(X)` uses algebraically closed fields.* With all separably closed fields instead, let
  `k = 𝔽₃(t)^sep` and `f : Spec k(t^{1/3}) → Spec k`, a universal homeomorphism. The point
  `id : Spec k → Spec k` is not `f ∘ q` for any such `q`, so the functoriality map of `G(O)` along
  `f` forgets its factor: `Γ(Spec k, G(O))` is a product of copies of `k`, one for each point, and
  its unit equal to `−1` at `id` and 1 elsewhere is not constant but pulls back to 1, so the
  cochains of §2.1 would lose the uniqueness of §2.8(L2). With
  algebraically closed fields, `q ↦ f ∘ q` is a bijection `P(Spec k(t^{1/3})) → P(Spec k)` (§0.2).

Locator: StacksEtale Definition 03PO, Lemma 04FM, Theorem 03PU, Remarks 040S, Lemma 04HX,
Lemma 03QU, Proposition 03QC.
*Needs:* SchemeAndStackFoundations §§2.1 and 2.5; Mathlib
`AlgebraicGeometry.Scheme.pointSmallEtale`,
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction`,
`CategoryTheory.GrothendieckTopology.HasEnoughPoints`; Tau Ceti
`CategoryTheory.NatTrans.resolution`, `CategoryTheory.NatTrans.quasiIso_toResolution_app`,
`TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`.

### 0.4 Uniform regularity for an ample line bundle

The natural home is AlgebraicModuliForArithmeticGeometry §1.5, whose Castelnuovo–Mumford
regularity `cmRegularity` is stated on `ℙⁿ` over a field. The form needed here, for an ample line
bundle on a proper scheme over a noetherian ring with constants independent of rank, is stated
here.

Call `(X, L)` *polarised* if `X` is proper over a noetherian ring and `L` is an ample line bundle
on `X` (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`). Line bundles are Tau Ceti's
`TauCeti.AlgebraicGeometry.InvertibleSheaf`, with integer powers
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow`.

Define `IsRegularAt`: an `O_X`-module `M` is *`L`-regular at `b ∈ ℤ`* if `H^i(X, M ⊗ L^n) = 0` for
all `i > 0` and all integers `n ≥ b`. There is no shift by the dimension. Define `HasBound`: `M`
*has bound `b`* if `M` and its dual `M^∨ = Hom(M, O_X)`, the internal Hom into the structure sheaf,
are both `L`-regular at `b`. Bounds are used for vector bundles (finite locally free modules), where
`M^∨` is the dual bundle (Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`).

- Regularity is monotone: `L`-regular at `b` gives `L`-regular at every `b′ ≥ b`, and the same holds
  for bounds.
- The zero module is `L`-regular at every `b`, and isomorphic modules are regular at the same `b`.
- `M ⊗ L^t` is `L`-regular at `b − t` when `M` is `L`-regular at `b`.

Global generation of an `O_X`-module is the existence of a family of global sections generating it
(Mathlib `SheafOfModules.GeneratingSections`). Prove, with every constant depending only on the
polarised schemes and maps named before it:

- (a) *Existence.* Every coherent `M` is `L`-regular at some `b`; this is Serre vanishing, Tau Ceti
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`.
  A least such `b` need not exist (for `M = 0`). Every vector bundle has a bound.
- (b) *Generation* (`exists_generatingSections_of_isRegularAt`). For `(X, L)` polarised there is
  `C ≥ 0` such that, for every coherent `M` that is `L`-regular at `b`, `M ⊗ L^t` is globally
  generated for all `t ≥ b + C`.
- (c) *Tensor rule* (`exists_isRegularAt_tensor`). For `(X, L)` polarised there is `C ≥ 0` such that
  `M ⊗ N` is `L`-regular at `a + b + C` whenever `M` is finite locally free and `L`-regular at `a`
  and `N` is coherent and `L`-regular at `b`. So the tensor product of vector bundles of bounds `a`
  and `b` has bound `a + b + C`.
- (d) *Pull-back rule* (`exists_isRegularAt_pullback`). For `(X, L)` and `(Y, K)` polarised, over
  possibly different noetherian rings, there is `C ≥ 0` such that, for every morphism `f : Y → X`
  and every `q > 0` with `f^*L ≅ K^q`, and every finite locally free `M` on `X` that is `L`-regular
  at `b`, `f^*M` is `K`-regular at `q(b + C)`. The same holds for coherent `M` when `f` is flat.
- (e) *Push rule* (`exists_hasBound_pushforward`). Let `f : X → Y` be finite and flat, `(Y, K)`
  polarised, and `L` a line bundle on `X` with `f^*K ≅ L^r`, `r > 0`; then `X` is proper over the
  same ring, being finite over `Y`, and `L` is ample, since `L^r` is the pull-back of an ample line
  bundle along a finite morphism. There is `C ≥ 0` such that, for every finite locally free `M` on
  `X` with bound `r·d` for `L`, the direct image `f_*M` has bound `d + C` for `K`.

  *Iterates* (`exists_hasBound_pushforward_iterate`). For `(X, L)` polarised and a finite flat
  endomorphism `Q` of `X` with `Q^*L ≅ L^q` and `q ≥ 2`, one `C ≥ 0` serves all iterates: for every
  `n ≥ 0`, every finite locally free `M` with bound `q^n·d` has direct image `Q^n_*M` of bound
  `d + C`.
- (f) *Thickening rule.* For a surjective closed immersion `i : Z → X` there is `C ≥ 0` such that a
  vector bundle `M` on `X` has bound `b + C` whenever `i^*M` has bound `b` for `i^*L`.
- (g) *Comparison.* On `ℙ^N_k` over a field with `L = O(1)`, a coherent module that is
  Castelnuovo–Mumford `m`-regular (AlgebraicModuliForArithmeticGeometry §1.5) is `L`-regular at
  `m − 1`, and one that is `L`-regular at `b` is Castelnuovo–Mumford `(b + N)`-regular.

Route.

- *Koszul step.* Ampleness and quasi-compactness give `d > 0` and sections `s_0, …, s_N` of `L^d`
  whose non-vanishing loci are affine and cover `X`. So quasi-coherent cohomology vanishes above
  degree `N` (Tau Ceti
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le`; `X` is
  separated).
- *Generation (b).* The Koszul complex of `(s_i) : (L^{−d})^{N+1} → O_X` is exact. Twisting it by
  `M ⊗ L^t` and splitting it into short exact sequences shows that
  `H⁰(L^d) ⊗ H⁰(M ⊗ L^t) → H⁰(M ⊗ L^{t+d})` is onto once `t ≥ b + (N + 1)d`. Global generation
  for very large `t` (Serre) then descends one step of `d` at a time, dividing by `s_i` on the
  non-vanishing locus of `s_i`.
- *Regular resolutions.* By (b), a coherent `M` that is regular at `a` is the quotient of a finite
  sum of `L^{−c}` with `a ≤ c ≤ a + C′`, taking the sections of `M ⊗ L^{a+C′+e}` for
  `0 ≤ e < d`. The kernel is coherent and regular at `a + C″`, by the surjectivity of the Koszul
  step on `H⁰`; it is locally free when `M` is. Iterating gives, for every length `ℓ`, a resolution
  of length `ℓ` by sums of the `L^{−c}` whose twists and kernels are controlled by constants
  depending on `(X, L)` and `ℓ` only.
- *Tensor (c) and pull-back (d).* Take a resolution of length larger than the cohomological
  dimension bounds of `X` and `Y`. Tensor it with `N`, which keeps it exact because `M` and the
  kernels are locally free, or pull it back along `f`, which keeps it exact because the kernels are
  locally free or, for coherent `M`, because `f` is flat. Then shift dimensions, using the
  cohomological dimension bound and the regularity of the line bundles `L^{−c} ⊗ N` or
  `f^*L^{−c} = K^{−qc}`: for `n ≥ q(b + C)` every `K^{n−qc}` occurring has no higher cohomology, as
  `q ≥ 1`. No constant depends on `f` or `q`.
- *Push (e).* `H^i(Y, f_*M ⊗ K^n) = H^i(X, M ⊗ L^{rn})` (§0.1), so `f_*M` is regular at `d`. For
  the dual, `(f_*M)^∨ = f_*(M^∨ ⊗ ω_f)` (§0.1). The tensor rule bounds `M^∨ ⊗ ω_f` by
  `rd + b(ω_f) + C`, using that `M^∨` is locally free, which gives `d + C(f)`. For iterates, put
  `c = C(Q)` (`r = q`) and induct on `n`, starting from `Q^0_*M = M`. If `M` has bound `q^{n+1}·d`,
  the induction hypothesis, applied with `qd` in place of `d`, gives `Q^n_*M` the bound `qd + 2c`,
  which is at most `q(d + c)` since `q ≥ 2`. One more push by `Q` gives `Q^{n+1}_*M = Q_*(Q^n_*M)`
  the bound `d + 2c`. So `2c` serves every iterate. Only vector bundles are pushed, and no
  dualizing module of an iterate is used.
- *Thickening (f).* Filter `M` by `I^jM`, where `I` is the nilpotent ideal of `Z`. The graded
  pieces are `i^*M ⊗ I^j/I^{j+1}` on `Z`, which are bounded by the tensor rule on `(Z, i^*L)`; do
  the same for `M^∨`.
- *Comparison (g).* Nitsure's form of Castelnuovo's lemma (Nit05 Lemma 2.1(b), p. 10) gives
  `H^i(F(r)) = 0` for `r ≥ m − i`. Conversely, regularity at `b` gives the vanishing of
  `H^i(F(b + N − i))` for `1 ≤ i ≤ N`, and `H^i = 0` for `i > N`.

**Checks.**

- On `ℙ¹_k` with `L = O(1)`, `O(−1)` is `L`-regular at `0` but not at `−1`, since
  `H¹(O(−2)) = k ≠ 0`. Its Castelnuovo–Mumford regularity is `1`. The plausible identification
  "`L`-regular at `b` iff `b`-regular" fails by the shift of (g).
- *A bound needs the dual.* On `ℙ¹_k` with `L = O(1)`, `O(a)` is `L`-regular at `b` iff
  `b ≥ −a − 1`, and `O(−a)` iff `b ≥ a − 1`. For `a = 5` the least bound is `4`, while `O(5)` alone
  is regular at `−6`. Negative vanishing (§0.5, here `e = 1`, `i = 0`) asks `H⁰(O(a + n)) = 0`,
  which holds exactly for `n ≤ −a − 1`. Measured by the regularity `a − 1` of the dual, this is
  `n ≤ −(b + 2)` for every `a`, with the one constant `2`. Measured by the regularity `−a − 1` of
  `O(a)` alone, as the plausible definition "a bound is a regularity of `M`" would have it, it is
  `n ≤ −(b + 2a + 2)`, and no constant serves every `a`.
- On `ℙ¹_k`, `k` perfect of characteristic 2, with absolute Frobenius `F` (`F^*O(1) = O(2)`,
  `r = 2`), `O(1)` is regular at `−2 = 2·(−1)`, and `F_*O(1) ≅ O ⊕ O` (rank 2, `χ = 2`, and
  `H¹(F_*O(1) ⊗ O(−1)) = H¹(O(−1)) = 0`), which is regular at `−1`, as the first step of the route
  of (e) predicts: `f_*M` is regular at `d` whenever `M` is regular at `r·d`. Over the imperfect
  field `𝔽₂(s)` the absolute Frobenius has rank `2·[k : k²] = 4` and `F_*O(1)` has rank 4.

Locator: Nit05 Lemma 2.1 (p. 10), for the case of `ℙⁿ` over a field; OAI26lib,
CoherentSheaves/BoundExists.lean (VB.exists_bound), BoundTensor.lean (regular_tensor, bound_tensor),
BoundPull.lean (regular_pull, bound_pull), BoundPush.lean (bound_push), IterBound.lean (bound_iter),
NilBound.lean (bound_nil), Gerbes/ClassFrame.lean (eventually_ready).
*Needs:* 0.1; SchemeAndStackFoundations §2.6; AlgebraicModuliForArithmeticGeometry §1.5; Mathlib
`SheafOfModules.GeneratingSections`, `AlgebraicGeometry.Scheme.Modules.pullback`,
`AlgebraicGeometry.Scheme.Modules.pushforward`; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback`,
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le`.

### 0.5 Negative vanishing on Cohen–Macaulay proper schemes

The natural home is AlgebraicModuliForArithmeticGeometry §1.5, together with
SchemeAndStackFoundations §2.20. Let `X` be proper over a field, Cohen–Macaulay of pure dimension
`e` (height plus coheight equals `e` at every point), and `L` ample. Prove that there is `C ≥ 0`,
depending only on `(X, L)`, such that every vector bundle `M` whose dual is `L`-regular at `b` has
`H^i(X, M ⊗ L^n) = 0` for all `i < e` and all `n ≤ −(b + C)`. `C` does not depend on `M` or its
rank.

Route. Serre duality (SchemeAndStackFoundations §2.20, `cm_serre_duality`) identifies
`H^i(M ⊗ L^n)` with the dual of `H^{e−i}(M^∨ ⊗ ω_X ⊗ L^{−n})`, with `e − i > 0`. The tensor rule
(§0.4(c)) makes `M^∨ ⊗ ω_X` regular at `b + b(ω_X) + C_⊗`.

**Checks.**

- On `ℙ²` with `L = O(1)` and `M = O`, `M^∨` is regular at `−2`, and `H⁰(O(n))`, `H¹(O(n))` vanish
  for `n ≤ −1`, as the statement requires for `C ≥ 3`. `H²(O(n)) ≠ 0` for `n ≤ −3`, so the bound
  `i < e` cannot be relaxed.

Locator: OAI26lib, CoherentSheaves/Negative.lean (CMPure.negative, CMPure.negative_bound).
*Needs:* 0.4; SchemeAndStackFoundations §2.20.

### 0.6 Divisor sequences and Euler characteristics along nilpotent ideals

The natural home is SchemeAndStackFoundations §2.6, which makes the cohomology of coherent modules
on proper schemes over a field finite-dimensional, so Euler characteristics are defined. Tau Ceti
has the sequence `0 → J ⊗ O_{V(I)} → O_{V(IJ)} → O_{V(J)} → 0`
(`AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`) and the resulting additivity of
Euler characteristics on `V(IJ)` for vector bundles on `X` with `J` the ideal of an effective
Cartier divisor
(`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`). State
and prove the rest.

- Let `D` be an effective Cartier divisor on `X`, with ideal `O(−D)`, and `nD` the closed
  subscheme with ideal `O(−nD)`. For a vector bundle `M` on `X`, the sequence
  `0 → M(−nD) → M → M|_{nD} → 0` is exact. For a vector bundle `M` on `(a + b)D`, restricted from
  `X` or not, the sequence `0 → M|_{bD} ⊗ O(−aD) → M → M|_{aD} → 0` is exact. So a vector bundle
  `M` on `nD` is filtered with graded pieces `M|_D ⊗ O(−jD)`, `0 ≤ j < n`. When `nD` is proper
  over a field, `χ(M) = Σ_{j<n} χ(D, M|_D ⊗ O(−jD))`.
- Let `X` be proper over a field, `Z ⊆ X` a closed subscheme whose ideal `I` is nilpotent, and `M`
  a vector bundle on `X`. Then `χ(X, M) = Σ_{k≥0} χ(Z, M|_Z ⊗ I^k/I^{k+1})`. In particular `χ(X, M)`
  depends only on `M|_Z`, given `X` and `Z`.

Route. Locally `O(−D) = (s)` with `s` a nonzerodivisor, and multiplication by `s^a` identifies
`O/s^b` with `s^aO/s^{a+b}O`. Euler characteristics are additive on short exact sequences.

**Checks.**

- On `ℙ²` with `D` a line, `χ(O_{2D}) = χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1`, as the sequence
  `0 → O(−2) → O → O_{2D} → 0` confirms. With the twist `O(+jD)`, which is the plausible sign
  error, one would get `1 + 2 = 3`.

Locator: OAI26lib, CoherentSheaves/CutEuler.lean (IsHypersurface.euler_cut, VB.euler_thick),
NilBound.lean (euler_eq_nil).
*Needs:* SchemeAndStackFoundations §2.6; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`.

### 0.7 The diagonal of a universally injective morphism

The natural home is SchemeAndStackFoundations §0.23. Let `f : X → Y` be separated, locally of
finite type and universally injective. Prove that the diagonal `X → X ×_Y X` is a closed immersion
that is surjective (Mathlib `AlgebraicGeometry.universallyInjective_eq_diagonal`), whose ideal is
of finite type and so locally nilpotent, and nilpotent when `X ×_Y X` is noetherian. Two
consequences:

- for `f` finite and universally injective and `M` quasi-coherent on `X`, `f^*f_*M` is the direct
  image, along the first projection, of the pull-back of `M` along the second (§0.1), a module on a
  thickening of the diagonal;
- a section `j : S → P` of a separated, locally of finite type, universally injective `P → S` is a
  surjective closed immersion with locally nilpotent ideal.

Route. The diagonal of a separated map is a closed immersion. It is surjective by Mathlib's
criterion, and it is a section of a projection that is locally of finite type, so its ideal is of
finite type. A finitely generated ideal contained in the nilradical is nilpotent locally.

**Checks.**

- For `t ↦ t^p` on `𝔸¹` in characteristic `p`, `X ×_Y X = Spec k[t, u]/((u − t)^p)`, and the
  diagonal ideal `(u − t)` has nilpotency order exactly `p`.
- For `Spec k ⊔ Spec k → Spec k`, the diagonal is open and closed but not surjective.

Locator: OAI26lib, Gerbes/ClassTrade.lean and Gerbes/ClassSlab.lean (the diagonal filtration in
the radicial trade).
*Needs:* 0.1; SchemeAndStackFoundations §0.23; Mathlib
`AlgebraicGeometry.universallyInjective_eq_diagonal`.

### 0.8 Frobenius: line bundles, thickenings and fibres

The natural home is SchemeAndStackFoundations §0.29, whose scheme Frobenius, iterates and relative
Frobenius are cited. Let `X` be a scheme of characteristic `p` and `F = F_X^e` the absolute
`p^e`-Frobenius. Prove:

- (a) For a line bundle `L` there is a canonical isomorphism `F^*L ≅ L^{⊗p^e}` sending the
  pull-back of a local section `s` to `s^{⊗p^e}`.
- (b) For a section `x` of a line bundle and `m ≥ 1`, `F^{−1}(V(x^m)) = V(x^{m p^e})` as closed
  subschemes. So the square formed by `V(x^{mp^e}) → V(x^m)` over `F` is cartesian.
- (c) For `M` quasi-coherent and a point `x`, the fibre `(F_*M)_x ⊗ κ(x)` is
  `M_x/𝔪_x^{[p^e]}M_x`, where `𝔪_x^{[p^e]}` is the ideal generated by the `p^e`-th powers of the
  elements of `𝔪_x`, and `κ(x)` acts through its `p^e`-th power map. This is the fibre formula of
  §0.1 for the affine map `F`.
- (d) `F` sends `𝔪_{F(x)}` into `𝔪_x^{p^e}`, hence into `𝔪_x²` when `p^e ≥ 2`.
- (e) If `X` is smooth of pure relative dimension `n` over a perfect field `k`, then `F` is finite,
  flat and of rank `p^{ne}` at every point. It is the relative Frobenius (rank `p^{ne}`,
  SchemeAndStackFoundations §0.29 `finrank_relativeFrobenius_of_smoothOfRelativeDimension`)
  followed by the isomorphism of schemes from the Frobenius twist to `X`, which exists because `k`
  is perfect. `F` is a universal homeomorphism (`isUniversalHomeomorphism_frobenius`).

**Checks.**

- On `𝔸¹ = Spec k[t]`, `F^{−1}(V(t)) = V(t^p)`, not `V(t)`. For `k` perfect, the fibre of `F_*O`
  at the origin is `k[t]/(t^p)`, with `k` acting through its `p`-th power map, of dimension `p`,
  the rank of `F`. For `k = 𝔽₂(s)` it has dimension 4, with basis `1, s, t, st`, which is why (e)
  assumes `k` perfect.
- Over a perfect field, the rank of `F^e` is `p^{2e}` on a smooth surface and `p^e` on a smooth
  curve. So "rank `r²` for scale `r`" (§1.3) holds for the absolute Frobenius on surfaces only.

Locator: OAI26lib, HermitianEndpoint/Frob.lean (thickFrob, thickFrob_sq, thickFrob_lineMap,
frobD) and SurfaceFlags/Frobenius.lean (absTilt).
*Needs:* 0.1; SchemeAndStackFoundations §0.29; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`.

### 0.9 Top cohomology, Euler characteristics under injections, subframes

The natural homes are SchemeAndStackFoundations §2.5 (Grothendieck vanishing,
`noetherianSpace_vanishing`) and SchemeAndStackFoundations §3.3 (bundles on curves). Prove:

- (a) On a noetherian topological space of dimension at most `e`, `H^e(X, −)` is right exact on
  abelian sheaves. A morphism of abelian sheaves whose cokernel is supported on a closed subset of
  dimension less than `e` is surjective on `H^e`.
- (b) On `X` proper over a field `k` with `dim X ≤ 1`, an injective morphism `A → B` of coherent
  modules whose cokernel has finite support satisfies `χ(B) − χ(A) = dim_k H⁰(B/A) ≥ 0`.
- (c) *Subframes.* Let `X` be irreducible and proper over a field, `A`, `B` coherent, `r ≥ 0`, and
  `φ : A → B^{⊕r}` bijective at the generic point. Then the cokernel is supported on a proper
  closed subset, so `r·h^e(B) ≤ h^e(A)` for `e = dim X`. If `X` is integral and `A` is a vector
  bundle, `φ` is injective, so `h⁰(A) ≤ r·h⁰(B)`, and `χ(A) ≤ r·χ(B)` when `dim X ≤ 1`.

Route. (a) splits a morphism into an epimorphism onto its image and an injection, using
`H^{e+1} = 0` and the vanishing of `H^e` on the support of the cokernel. (b) is additivity of `χ`
with `χ(B/A) = h⁰(B/A)`. (c) applies (a) and (b), the kernel of `φ` being torsion.

**Checks.**

- On `ℙ¹`, `O(−2) → O` (a section of `O(2)`) gives `h¹(O(−2)) = 1 ≥ h¹(O) = 0`. Top cohomology
  grows from `B` to `A`, and the reverse inequality `1 ≤ 0` fails. Also `χ(O(−2)) = −1 ≤ χ(O) = 1`.

Locator: OAI26lib, CoherentSheaves/SubframeEuler.lean, CutEuler.lean (Sub.bot_euler) and
Gerbes/ClassFrame.lean (Subframe.h_top, Subframe.euler_le).
*Needs:* SchemeAndStackFoundations §§2.5 and 3.3; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`.

### 0.10 Direct images of twisted modules

The natural home is HeightsRationalPointsAndObstructions §2.6a. Let `X` be noetherian, `𝒢` a
`μ_n`-banded fppf gerbe on `X`, `f : X′ → X` finite and locally free, `𝒢′ = 𝒢 ×_X X′` and
`f_𝒢 : 𝒢′ → 𝒢` the projection. Prove:

- the direct image `f_{𝒢*}` sends twisted modules of weight `i` on `𝒢′` to twisted modules of
  weight `i` on `𝒢`;
- if `f` has constant degree `d` and the source is locally free of constant rank `r`, the image is
  locally free of constant rank `d·r`;
- the projection formula `f_{𝒢*}(F′ ⊗ f_𝒢^*E) ≅ f_{𝒢*}F′ ⊗ E` holds for locally free twisted
  modules `E` on `𝒢`;
- `f_{𝒢*}` commutes with base change along `X̃ → X`.

Route. `f_𝒢` is a base change of `f`, so the inertia of `𝒢′` is pulled back from that of `𝒢`, and
the band acts compatibly with the direct image. Local freeness, rank and the projection formula
are checked on a flat presentation of `𝒢` by §0.1, and descend.

**Checks.**

- On the trivial gerbe `Bμ_n × X`, a weight-`i` module is an `O`-module on which `μ_n` acts through
  `ζ ↦ ζ^i`; its direct image along `X′ → X` carries the same action, so the weight is not
  multiplied by the degree.

Locator: LIE08 Lemma 3.1.3.5 (proof) and Proposition 4.1.1.1 (proof).
*Needs:* 0.1; HeightsRationalPointsAndObstructions §2.6a; AlgebraicModuliForArithmeticGeometry
§§4.1 and 4.2.

### 0.11 Detection of cohomology on thickenings

The natural home is AlgebraicModuliForArithmeticGeometry §1.5, as for §§0.4 and 0.5. It rests on the
bounds of §0.4 and the negative vanishing of §0.5, which are stated here, so it is stated here too.
Let `X` be proper over a field, Cohen–Macaulay of pure dimension `e`, `L` ample, and `t` a section
of `L` that is a nonzerodivisor in every local ring. For `m ≥ 1` let `X_m = {t^m = 0}`. Let `P` be a
vector bundle on `X` and `σ` a section of `P` whose value in the fibre `P(x)` is nonzero at every
point `x`. Prove:

- (a) *Detection by a section.* For every `b ∈ ℤ` and every integer `i < e` there is `m₀`,
  depending only on `X`, `L`, `t`, `P`, `σ`, `b` and `i`, with the following property. For every
  `m ≥ m₀` and every vector bundle `M` on `X` that has bound `b` (§0.4) and satisfies
  `H^i(X, M) = 0`, multiplication by `σ`, `H^i(X_m, M|_{X_m}) → H^i(X_m, (P ⊗ M)|_{X_m})`, is
  injective.
- (b) *Sections of a line bundle.* Let `s_1, …, s_r` be sections of a line bundle `N` on `X` with
  no common zero. Then (a) applies to `P = N^{⊕r}` and `σ = (s_1, …, s_r)`: for `m ≥ m₀`, a class
  of `H^i(X_m, M|_{X_m})` that every `s_j` sends to 0 in `H^i(X_m, (M ⊗ N)|_{X_m})` is 0.
- (c) *A finite flat cover.* Let `g : Y → X` be finite, flat and surjective, `Y_m = g^{−1}(X_m)`
  and `g_m : Y_m → X_m` the base change. Then (a) applies to `P = g_*O_Y` and `σ = 1`: for
  `m ≥ m₀`, pull-back `H^i(X_m, M|_{X_m}) → H^i(Y_m, g_m^*(M|_{X_m}))` is injective.

In each case `m₀` is chosen before `M`.

Route.

- `σ` gives `O_X → P` with a left inverse at every stalk, since a vector of a free module over a
  local ring that is nonzero modulo the maximal ideal has a unit coordinate. So its cokernel `R` is
  a vector bundle, and `0 → M → P ⊗ M → R ⊗ M → 0` is exact and locally split, also on `X_m`.
- `R^∨` has a bound `b_R` (§0.4(a)), so the dual `R^∨ ⊗ M^∨` of `R ⊗ M` is regular at
  `b + b_R + C_⊗` (§0.4(c)), a value that does not depend on `M`. By §0.5, as `i < e`,
  `H^i(X, R ⊗ M ⊗ L^{−m}) = 0` for all large `m`. The sequence
  `0 → R ⊗ M ⊗ L^{−m} → R ⊗ M → (R ⊗ M)|_{X_m} → 0` (multiplication by `t^m`, §0.6) then makes
  restriction `H^{i−1}(X, R ⊗ M) → H^{i−1}(X_m, (R ⊗ M)|_{X_m})` surjective.
- `H^{i−1}(X, P ⊗ M) → H^{i−1}(X, R ⊗ M)` is surjective because `H^i(X, M) = 0`. Its composite
  with restriction to `X_m` is therefore surjective, and it factors through
  `H^{i−1}(X_m, (P ⊗ M)|_{X_m})`. So `H^{i−1}(X_m, (P ⊗ M)|_{X_m}) → H^{i−1}(X_m, (R ⊗ M)|_{X_m})`
  is surjective, the connecting map into `H^i(X_m, M|_{X_m})` is zero, and (a) follows.
- (b) At every point some `s_j` generates `N`, so `σ` is nonzero in the fibre.
- (c) `g_*O_Y` is a vector bundle, and its fibre at `x` is the ring of the fibre `Y_x`, which is
  nonempty, so `1 ≠ 0` there (§0.1). By base change and the projection formula,
  `(g_*O_Y ⊗ M)|_{X_m} = g_{m*}g_m^*(M|_{X_m})`, whose cohomology is that of `g_m^*(M|_{X_m})`
  because `g_m` is affine (§0.1). Through these identifications multiplication by 1 is pull-back.

**Checks.**

- *Detection is not vanishing.* On `ℙ²` over a field, with `L = O(1)`, `t = x`, `M = O` and
  `i = 1`, `H¹(ℙ², O) = 0`, while `H¹(O_{X_4}) ≅ H²(O(−4))` has dimension 3. Multiplication by a
  linear form `ℓ` into `H¹(O_{X_4}(1)) ≅ H²(O(−3))`, of dimension 1, is Serre dual to
  `ℓ : H⁰(O) → H⁰(O(1))`. For `x`, `y`, `w` the three maps are jointly dual to the surjection
  `(a, b, c) ↦ ax + by + cw`, so they are jointly injective, here already for `m = 4`. The section
  `y` alone has zeros, and multiplication by it, from dimension 3 to dimension 1, is not injective.
- *The cover must be surjective.* The empty scheme over `ℙ²` is finite and flat, and pull-back to
  it kills `H¹(O_{X_4})`, of dimension 3.

Locator: OAI26lib, CoherentSheaves/UnitDetect.lean (TensorDetect, detect_thick),
CoherentSheaves/LineDetect.lean (LineDetect, line_detect_thick) and
CoherentSheaves/FiniteDetect.lean (CoverDetect, cover_detect_thick).
*Needs:* 0.1; 0.4; 0.5; 0.6.

### Examples

- The absolute Frobenius of a smooth projective surface over a perfect field, with an ample `L`:
  `F^*L ≅ L^p` (§0.8), so §0.4(e) bounds all `F^n_*M` with one constant.
- `ℙ¹` and `ℙ²` with `O(1)`, the computed values in the Checks of §§0.4–0.6 and 0.9.

### Dependencies

§0.1 needs SchemeAndStackFoundations §0.4 and the cited Tau Ceti direct-image declarations. §0.2
needs SchemeAndStackFoundations §§2.1 and 2.11 and EtaleCohomologyFoundations §F.0.4. §0.3 needs
SchemeAndStackFoundations §§2.1 and 2.5. §0.4 needs §0.1, SchemeAndStackFoundations §2.6 and
AlgebraicModuliForArithmeticGeometry §1.5. §0.5 needs §0.4 and SchemeAndStackFoundations §2.20.
§0.6 needs SchemeAndStackFoundations §2.6. §0.7 needs §0.1 and SchemeAndStackFoundations
§0.23. §0.8 needs §0.1 and SchemeAndStackFoundations §0.29. §0.9 needs SchemeAndStackFoundations
§§2.5 and 3.3. §0.10 needs §0.1, HeightsRationalPointsAndObstructions §2.6a and
AlgebraicModuliForArithmeticGeometry §§4.1 and 4.2. §0.11 needs §§0.1, 0.4, 0.5 and 0.6.

## Layer 1: Boards: flags, panels and tilts

The configuration is a surface `X` with one ample curve `D = {x = 0}`, two further sections `y`, `w`
that cut `2d` marked points out of `D`, and a Frobenius-type endomorphism `Q` that raises `x`, `y`,
`w` to a power. Thickenings `D_m = {x^m = 0}` of `D` carry the twisted bundles of the later layers.

### 1.1 Flags

A *flag* on a scheme `X` consists of:

- line bundles `H_x` and `H`;
- a section `x` of `H_x` and sections `y`, `w` of `H` such that `x`, `y`, `w` have no common zero;
- for `b ∈ {Y, W}` and `i ∈ ℕ`, *marks* `m_{b,i}`, which are sections of `H ⊗ H_x^{−1}` over the
  open subscheme `U_z` where `z := y + w` generates `H`.

The *axes* are `a_Y = y` and `a_W = w`. `D_m ⊆ X` is the closed subscheme `x^m = 0`, `D = D_1`, and
`ι_m : D_m → X` is the inclusion. `K_{b,m,n} ⊆ D_m` is the closed subscheme `a_b^n = 0`. The
sections `y`, `w` generate `H` on every `D_m`. `Mark_d = {Y, W} × {0, …, d − 1}`.

API:

- `D_m ⊆ D_n` for `m ≤ n`, and `D_m ⊆ X` has the same underlying space as `D` for `m ≥ 1`;
- `[y : w] : D_m → ℙ¹` is defined on every `D_m`;
- pull-back of a flag along a morphism is a flag, with `D_m` pulled back to `D_m`.

**Checks.**

- On `ℙ²` with homogeneous coordinates `(x : y : w)`, `H_x = H = O(1)`, the three coordinates form a
  flag; `D` is the line `x = 0` and `D_2` its double line. The triple `(x, y, y)` has the common
  zero `(0 : 0 : 1)` and is not a flag.

Locator: OAI26lib, SurfaceFlags/Basic.lean (BFlag, BFlag.z, BFlag.axis, BFlag.pull) and
SurfaceFlags/Spec.lean (BFlag.D, BFlag.K, BFlag.generatesD).
*Needs:* nothing beyond Mathlib's schemes and Tau Ceti's invertible sheaves
(`TauCeti.AlgebraicGeometry.InvertibleSheaf`).

### 1.2 Flags over a base, split flags and panels

For `π : X → S` and `d ∈ ℕ`, the flag *lies over `π` in degree `d`* if:

- `d ≥ 2`;
- `π` is flat, quasi-compact, locally of finite type and separated;
- `x` is a nonzerodivisor in every local ring of `X`;
- `(π, [y : w]) : D → S × ℙ¹` is finite, flat and of rank `d` at every point.

It is *split* if moreover `H_x = H` and, for every `b` and `i < d`, some section `σ` of `π` has
`σ^*x = 0`, `σ^*a_b = 0` and `σ^*m_{b,j} = δ_{ij}` for `j < d`. A *panel of degree `d` over `k`* is
a scheme `X` with `π : X → Spec k` and a split flag of degree `d` over `π` such that:

- `π` is projective;
- `H` is ample;
- `X` and `D` are integral;
- `dim X = 2` and `dim D = 1`.

Its *marked points* `p_β`, `β ∈ Mark_d`, are the images of the closed point under the sections.
They lie on every `D_m` with `m ≥ 1`.

API:

- the marked points are `2d` distinct `k`-rational points of `D`: `d` on each axis, separated by
  the marks;
- `D_m` is proper over `k` and `H|_{D_m}` is ample, so `(D_m, H|_{D_m})` is polarised (§0.4);
- `x^m` is a section of `H^m` with zero scheme `D_m`, and `x` is a nonzerodivisor, so §0.6 applies
  to `D` as an effective Cartier divisor.

**Checks.**

- On `ℙ²` with `H_x = H = O(a)`, the rank of `[y : w] : D → ℙ¹` is `a²`, the degree of `O(a)` on
  the curve `D`. For `a = 1` (`D` a line) the rank is 1, so lines give no panel. For `a = 2`, three
  conics `x`, `y`, `w` with no common zero, such that `x` meets `y` and `w` in four distinct
  rational points each, give a split flag of degree 4.

Locator: OAI26lib, SurfaceFlags/Spec.lean (BFlag.onLine, BFlag.Over, BFlag.Split, BFlag.Surface,
Panel) and SurfaceFlags/Point.lean (BFlag.Mark, Split.σ, Split.point). The manuscript's
configuration is OAI26TCD Definition 3.5 (p. 19).
*Needs:* 1.1; Mathlib `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsFinite`; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`.

### 1.3 Tilts and boards

A *tilt of scale `r`* on a flag is an endomorphism `T` of `X` with `r > 0`, together with
isomorphisms `φ_x : T^*H_x ≅ H_x^{⊗r}` and `φ : T^*H ≅ H^{⊗r}`, such that:

- `φ_x(T^*x) = x^r`, `φ(T^*y) = y^r`, `φ(T^*w) = w^r` and `φ(T^*z) = z^r`;
- `T` is finite, flat, surjective and universally injective, of rank `r²` at every point
  (Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`).

On a panel a tilt must moreover fix the marked points: `T(p_β) = p_β` as points of `X` for every
`β ∈ Mark_d`. A general flag has no marked points (§1.2 defines them for a panel only), and a tilt
of it is subject to the two conditions above alone.

For a structure morphism `π : X → Spec k`, `T` is *over `k`* if `π ∘ T = π`. It is *contractive*
if, for every `p`, the local map `O_{X,T(p)} → O_{X,p}` sends the maximal ideal into the square of
the maximal ideal.

A *board of degree `d` and scale `q` over `k`* is a panel such that:

- `π` and `D → Spec k` are smooth;
- `q ≥ 2` is a power of the prime `p = char k`;
- `Q` is a tilt of scale `q` that is over `k` and contractive.

An endomorphism is *synchronised* if it commutes with `Q`.

API:

- `T^{−1}(D_n) = D_{rn}` as closed subschemes, so the square formed by `T_n : D_{rn} → D_n` over `T`
  is cartesian; for `m ≤ rn`, `T` maps `D_m` into `D_n`;
- `T_n` is finite, flat, surjective and universally injective, of rank `r²` at every point, as a
  base change of `T`. It is not the map `D → D` that `T` induces on the curve: for the Frobenius
  tilt of a board over a perfect field (§1.4(i)), that map is the Frobenius of the smooth curve `D`,
  of rank `r` (§0.8(e));
- the identity is a tilt of scale 1, composites of tilts of scales `r` and `s` are tilts of scale
  `rs`, and iterates `T^e` are tilts of scale `r^e`; over `k` is kept by composites and iterates; a
  composite is contractive when one of its factors is, so `T^e` is contractive for `e ≥ 1` when `T`
  is. The identity is contractive exactly when `𝔪 = 𝔪²` in every local ring of `X`; on a locally
  noetherian `X` this means, by Nakayama's lemma, that every local ring is a field. So on a panel
  `T^0`, the identity, is not contractive: a closed point has a local ring of dimension 2;
- on an integral `X` with `y ≠ 0`, `φ` is determined by `T` (two such isomorphisms agree on the
  dense open where `y` or `w` generates `H`). If also `x ≠ 0`, `φ_x` is determined as well (two
  choices agree on the dense open where `x` generates `H_x`), so the tilt data on `T`, when they
  exist, are unique. This holds on a panel, where `x` is a nonzerodivisor and `y` is nonzero on `D`;
- `φ(T^*z) = z^r` follows from the conditions on `y` and `w` when `r` is a power of `char k`, since
  `(y + w)^r = y^r + w^r` there.

**Checks.**

- The identity of a panel is a tilt of scale 1 (rank `1 = 1²`), and it is not contractive at a
  closed point. So `q ≥ 2` and contractivity exclude the trivial board.
- *On a general flag the identity can be contractive.* On `X = Spec k`, with `H_x = H = O`,
  `x = y = 1`, `w = 0` and all marks 0, the identity is a tilt of scale 1, and it is contractive,
  since the maximal ideal of `k` is `0 = 0²`. This is why the negative statement is made on a panel.
- In characteristic `3`, if `yw ≠ 0` as a section of `H^{⊗2}`, an isomorphism `φ : T^*H ≅ H^{⊗2}`
  with `φ(T^*y) = y²` and `φ(T^*w) = w²` has `φ(T^*z) = y² + w²`, which differs from `z²` by
  `2yw ≠ 0`, as 2 is invertible; so no tilt of scale 2 exists. On a panel `yw ≠ 0` holds, since `X`
  is integral and `y`, `w` are nonzero on `D`. On the point flag above over `𝔽₃`, where `yw = 0`,
  the identity with `φ = id` meets all three squaring equations (`1 = 1²`, `0 = 0²`, `1 = 1²`); it is
  no tilt of scale 2 only because its rank is 1, not 4.
- *Uniqueness of `φ_x` needs `x ≠ 0`.* On `X = Spec 𝔽₃` with `H_x = H = O`, `x = 0`, `y = 1`,
  `w = 0` and all marks 0 (a flag, since `y` has no zero), the identity with `φ = id` is a tilt of
  scale 1 with `φ_x = id` and also with `φ_x = 2·id`: both send `T^*x = 0` to `0 = x`. The two
  differ at 1 (values 1 and 2). On the point flag of the second Check, where `x = 1`, the equation
  `c·1 = 1` forces the multiplier `c = 1`.
- *A tilt of a general flag need not fix any point.* On `X = 𝔸¹ = Spec 𝔽₃[t]` with
  `H_x = H = O`, `x = 0`, `y = 1`, `w = 0` and all marks 0 (a flag, since `y` has no zero), the
  translation `t ↦ t + 1` with `φ_x = φ = id` meets the four equations (`0 = 0`, `1 = 1`, `0 = 0`,
  `1 = 1`) and is an automorphism, of rank `1 = 1²`. It is a tilt of scale 1, and it moves each of
  the three `𝔽₃`-rational points.
- *On a panel the marked-point condition is not implied by the others.* On `ℙ²` over `𝔽̄_p`, `p`
  odd, with coordinates `(X : Y : Z)`, `H_x = H = O(2)`, `x = Y² − XZ`, `y = X² − Z²` and
  `w = X² + Z²` (no common zero), the curve `D` is the conic `(s : t) ↦ (s² : st : t²)`, on which
  `y = s⁴ − t⁴` and `w = s⁴ + t⁴`. So `[y : w]` has degree 4, the marked points are `t/s = u` with
  `u⁴ = 1` on the axis `y = 0` and `u⁴ = −1` on the axis `w = 0`, all eight lie in the affine open
  `U_z = {X ≠ 0}`, where marks with the values `δ_{ij}` exist, and this is a panel of degree 4. The
  involution `(X : Y : Z) ↦ (X : −Y : Z)`, with `φ_x = φ` the isomorphism given by its linear lift
  `diag(1, −1, 1)`, sends `x`, `y`, `w`, `z` to themselves and has rank `1 = 1²`, but it acts on
  `D` by `u ↦ −u` and fixes none of the eight marked points: it meets every other condition of a
  tilt of scale 1 and is no tilt of the panel.
- The rank condition `r²` excludes the Frobenius of a smooth curve over a perfect field, which has
  rank `r` (§0.8).
- *The thickening map has rank `r²`.* On `𝔸² = Spec k[u, v]` over a perfect field of
  characteristic 2, with `D = V(u)` and `T` the Frobenius (`r = 2`), `T_1 : D_2 → D_1` is
  `k[v] → k[u, v]/(u²)`, `v ↦ v²`, and the target is free over the image with basis `1, u, v, uv`:
  rank 4. The induced map `D → D` is `k[v] → k[v]`, `v ↦ v²`, of rank 2.

Locator: OAI26lib, SurfaceFlags/Board.lean (Panel.Tilt, Tilt.Over, Tilt.Contractive, Tilt.onD,
Board).
*Needs:* 1.2; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`,
`AlgebraicGeometry.UniversallyInjective`.

### 1.4 Frobenius tilts and the existence of boards

Prove:

- (i) Let `k` be perfect of characteristic `p` and `X` a nonempty scheme with a flag, smooth of pure
  relative dimension 2 over `k` (for instance a panel with `π` smooth). Then for every `e ≥ 0` the
  absolute `p^e`-Frobenius of `X` is a tilt of scale `p^e`. For `e ≥ 1` it is contractive, and it
  is over `k` exactly when `k` is a subfield of `𝔽_{p^e}`. For `e = 0` it is the identity, which
  is over `k` and not contractive.
- (ii) Let `k` be perfect and algebraic over a finite field of characteristic `p`, and consider a
  panel with `X` and `D` smooth over `k`. Then there is `n₀ > 0` such that, for every positive
  multiple `n` of `n₀`, the panel carries a board of scale `p^n`. Its tilt `Q` is the base change
  to `k` of the `p^n`-power Frobenius of a model over the finite field `𝔽_{p^{n₀}}` of the finitely
  many data the tilt involves: `X` with `H_x` and `H`, the sections `x`, `y`, `w`, the marks
  `m_{b,i}` with `i < d`, and the `2d` sections `σ` of the split condition. The marks with `i ≥ d`
  need not descend.

Route.

- (i) By §0.8, the Frobenius `F` acts on `x`, `y`, `w`, `z` and `H` through the canonical
  isomorphisms `F^*L ≅ L^{p^e}`. It is the identity on points (so on a panel it fixes the marked
  points), it is a universal homeomorphism, and it is finite and flat of rank `p^{2e}`. It sends
  `𝔪` into `𝔪^{[p^e]}`, which lies in `𝔪²` when `e ≥ 1`.
- (ii) These finitely many data and the smoothness of `X` and `D` are of finite presentation, so
  they descend to a model `X₀` over a finite subfield `𝔽_{p^{n₀}}` of `k`
  (SchemeAndStackFoundations §0.9). For `n₀ | n`, the `p^n`-power Frobenius of `X₀` is linear over
  `𝔽_{p^{n₀}}`, and `Q` is its base change to `k`. Then `Q` is a `k`-morphism, the identity on
  `𝔽_{p^{n₀}}`-rational points (so it fixes the marked points), and it raises the descended
  sections to the `p^n`-th power. As a scheme map, `Q` is the absolute Frobenius followed by the
  automorphism `id × F_k^{−n}`, so (i) gives the rank, flatness and contraction.

**Checks.**

- For `X = ℙ²_k` over `k = 𝔽̄_p`, with the coordinate flag of §1.1 and all marks 0, the
  coordinatewise `p`-th power map is the base change to `k` of the Frobenius of the coordinate flag
  over `𝔽_p`, the descent construction of the route of (ii) with `n₀ = 1`; it is a tilt of scale `p`
  over `k`. It is no instance of (ii), whose flag is a panel: here `D` is a line and `[y : w]` has
  degree 1 (§1.2). The absolute Frobenius of `X` agrees with it on `𝔽_p`-points and differs on
  scalars.
- *Only finitely many data descend.* Over `𝔽̄_p` with `H_x = H`, the marks `m_{b,i}` with `i ≥ d`
  may be constants `a_i` of unbounded degree over `𝔽_p`. No finite field contains them all, so the
  whole flag has no model over a finite field, while the data of (ii) do.

Locator: OAI26lib, SurfaceFlags/Frobenius.lean (absTilt, high_tilt, high_board).
*Needs:* 1.3; 0.8; SchemeAndStackFoundations §§0.9 and 0.29.

### Examples

- `X = ℙ²` over `𝔽̄_p` with `H_x = H = O(2)`, and `x`, `y`, `w` conics defined over a finite field
  `𝔽` as in the Check of §1.2. Then `d = 4`, and the marked points are the four points of `D` on
  each of the conics `y = 0` and `w = 0`. The marks are functions on the affine open `U_z` taking
  the values `δ_{ij}` there. The `p^n`-power Frobenius over `𝔽` is the tilt.
- A smooth projective surface over `𝔽̄_p` with a smooth ample curve, by §1.4(ii).

### Dependencies

§1.1 needs nothing beyond the libraries; §1.2 needs §1.1; §1.3 needs §1.2; §1.4 needs §§1.3 and 0.8
and SchemeAndStackFoundations §§0.9 and 0.29.

## Layer 2: The cochain model of gerbes and twisted bundles

Twisted objects are written with explicit cochains: a twisting is a unit 2-cochain, a twisted
bundle is a matrix of unit 1-cochains, and every operation is a matrix operation. The bridge
(§2.7) identifies this model with the twisted modules on gerbes of the tree.

### 2.1 The cochain rings

For a scheme `X`, let `C^i(X) = Γ(X, G^{i+1}(O_X))` for `i = 0, 1, 2, 3`, where `G` is the
Godement functor of §0.3 on the small étale site, built over all geometric points with
algebraically closed fields. So
`C⁰(X) = ∏_{p ∈ P(X)} O^sh_{X,p}`, and each `C^{i+1}` is formed from the stalks of the term before.
These are commutative rings. Name the coface maps in the Čech manner: `d₀`, `d₁ : C⁰ → C¹` are
the cofaces `δ¹`, `δ⁰`, and `d₀₁`, `d₀₂`, `d₁₂ : C¹ → C²` are `δ²`, `δ¹`, `δ⁰`. In the Čech
picture of a covering `U`, they are the pull-backs along the projections of `U ×_X U` onto the
factors `0`, `1`, and of the triple product onto the factors `(0, 1)`, `(0, 2)`, `(1, 2)`. They
satisfy

    d₀₂ d₀ = d₀₁ d₀,   d₁₂ d₀ = d₀₁ d₁,   d₀₂ d₁ = d₁₂ d₁.

The multiplicative coboundaries on units are `∂u = d₁(u)/d₀(u)` on `C⁰`, and
`∂L = d₁₂(L)·d₀₁(L)/d₀₂(L)` on `C¹`. The coboundary on `C²` is the alternating product of the
four cofaces into `C³`.

API:

- strict functoriality: `f : Y → X` gives ring maps `f^* : C^i(X) → C^i(Y)` commuting with the
  cofaces, with `(g ∘ f)^* = f^* g^*` and `id^* = id` (§0.3);
- the equaliser of `d₀`, `d₁` is `Γ(X, O_X)`, and on units it contains `Γ(X, μ_n)` as the units
  `u` with `u^n = 1`;
- for `n` invertible on `X`, every unit of `C^i(X)` has an `n`-th root, because the stalks are
  strictly henselian and the Godement terms are products of stalks.

**Checks.**

- The three identities are the cosimplicial identities `δ²δ¹ = δ¹δ¹`, `δ²δ⁰ = δ⁰δ¹` and
  `δ¹δ⁰ = δ⁰δ⁰`. With the opposite naming `d₀ = δ⁰`, the second identity would read
  `d₁₂d₁ = d₀₁d₀`, which fails in the Čech picture.

Locator: OAI26lib, Gerbes/Rings.lean (R0, R1, R2, v0, v1, e01, e02, e12).
*Needs:* 0.3.

### 2.2 Twisted lines, curvature and gerbes

A *twisted line* on `X` is a unit `L` of `C¹(X)`. Its *curvature* is
`curv L = d₀₂(L)/(d₁₂(L)·d₀₁(L)) = (∂L)^{−1}`. `Gerb(X)` is the group of units `g` of `C²(X)` that
are étale-locally curvatures: for every `Y → X` and `y ∈ Y` there are an étale `U → Y` with `y` in
its image and a twisted line `L` on `U` with `curv L = g|_U`. A line bundle `M` with a choice of
generators `e` of its stalks at all geometric points gives the twisted line `L_M = d₁(e)/d₀(e)`,
of curvature 1. For `X` irreducible with generic point `η`, `g` *has a generic line* if `g`
restricted to `Spec O_{X,η}` is a curvature.

Prove:

- `curv` is a homomorphism, and `curv(∂u) = 1` for units `u` of `C⁰`;
- a unit `g` of `C²(X)` lies in `Gerb(X)` exactly when its coboundary in `C³(X)` is 1 (the
  Godement complex of `𝔾_m` is exact as a complex of sheaves, §0.3);
- the groups `Gerb(X)` and the curvatures are stable under pull-back: for `f : Y → X`, `f^*` sends
  `Gerb(X)` into `Gerb(Y)` and curvatures to curvatures;
- generic lines pull back along dominant morphisms of irreducible schemes.

**Checks.**

- For a line bundle `M`, replacing the frame `e` by `ue`, with `u` a unit of `C⁰`, changes `L_M`
  by `∂u`, so the class of `L_M` modulo coboundaries is the class of `M` in `H¹(X, 𝔾_m)` (§0.3).

Locator: OAI26lib, Gerbes/Gerb.lean (TL, TL.curv, IsGerb, Gerb) and Gerbes/GenericLine.lean
(Gerb.GenericLine).
*Needs:* 2.1; 0.3.

### 2.3 Twisted bundles

For a finite set `I`, a *twisted bundle of index `I`* on `X` is an invertible `I × I` matrix `A`
over `C¹(X)`. It *has charge* `g ∈ Gerb(X)` if `d₀₂(A) = g·d₁₂(A)·d₀₁(A)`, and it is *neutral* if
it has charge 1. A *section* is `s ∈ C⁰(X)^I` with `d₁(s) = A·d₀(s)`. A *morphism* `A → B`, with
`B` of index `J`, is a `J × I` matrix `F` over `C⁰(X)` with `d₁(F)·A = B·d₀(F)`, and an
isomorphism if `F` is invertible. The operations are matrix operations:

- *tensor product*: the Kronecker product `A ⊗ B`, of index `I × J`; charges multiply;
- *finite tensor products* `⊗_{j ∈ J} A_j`, of index `∏_j I_j`;
- *twist* by a twisted line `T`: the product `A·T`, whose charge is multiplied by `curv T`;
- *dual*: `A^∨ = (A^T)^{−1}`, the inverse transpose, of charge `g^{−1}`;
- *pull-back* along `f : Y → X`: `f^*A`, of charge `f^*g`.

Prove:

- (i) The sections of a neutral twisted bundle `A` of index `I` over the étale `X`-schemes form a
  vector bundle `V(A)` of rank `#I`. This is functorial for morphisms and compatible with
  isomorphisms, tensor products, duals and pull-backs. Every morphism of vector bundles
  `V(A) → V(B)` comes from a unique morphism `A → B`. Every vector bundle of constant rank `#I`
  is `V(A)` for some neutral `A` of index `I`.
- (ii) For twisted bundles `A`, `B` of the same charge, morphisms `A → B` are the sections of the
  neutral bundle `A^∨ ⊗ B`, through `vec(F)`, with the evaluation `(A^∨ ⊗ B) ⊗ A → B`.
- (iii) `h^i(A)` and `χ(A)` of a neutral bundle over a proper `X → Spec k` are those of `V(A)`.

Route. (i) Neutrality makes `A` étale-locally a coboundary `d₁(e)·d₀(e)^{−1}` with `e` invertible
over `C⁰`, by the local triviality of 1-cocycles of `GL_I` (§0.3). Then the sections are
`e·O^I`, locally free of rank `#I`. Full faithfulness compares sections locally. Essential
surjectivity chooses frames at all geometric points. (ii) The identity
`vec(B·X·A^{−1}) = (A^{−T} ⊗ B)·vec(X)` turns the morphism condition `d₁(F) = B·d₀(F)·A^{−1}`
into the section condition for `A^∨ ⊗ B`.

**Checks.**

- For the twisted line `L_M` of a line bundle `M` with frame `e`, the sections are the `s` with
  `s/e` in the equaliser of `d₀`, `d₁`, so `V(L_M) = M`. The inverse ratio `d₀(e)/d₁(e)` would
  present `M^∨`.
- The transpose `A^T` is not a twisted bundle of any charge in general:
  `d₀₂(A^T) = g·d₀₁(A)^T·d₁₂(A)^T` has its factors in the reversed order. The inverse transpose
  satisfies the charge condition with `g^{−1}`.
- A twisted bundle of empty index has every charge and rank 0.

Locator: OAI26lib, Gerbes/TB.lean (TB, TB.Charge, TB.Neutral, TB.Hom, TB.Iso, TB.sec),
Gerbes/Model.lean (TB.Neutral.vb, TB.Neutral.rank), Gerbes/Tensor.lean (TB.tensor, morphisms as
sections of the tensor with the dual) and Gerbes/Neutral.lean (TB.Neutral.local_frame).
*Needs:* 2.2; 0.3; Mathlib `Matrix`, `Matrix.kronecker`.

### 2.4 Classes

A *class* on `X` is a twisted bundle up to isomorphism together with the size of its index, so
that rank is kept on the empty scheme, where all matrices are isomorphic. Prove that classes form
a commutative monoid under the tensor product, with unit the class of `(1)` of index a point, and
that rank is a monoid map to `(ℕ, ·)`. Charge, neutrality, and `h^i` and `χ` of neutral classes
are properties of classes. Pull-back is a monoid map. `H^t` denotes the neutral rank-one class of
`L_{H^t}` (Conventions (ii)).

**Checks.**

- On `X = ∅`, `C⁰(X)` is the zero ring, so the twisted bundles of indices `I` and `J` are
  isomorphic. Their classes are distinct because the index sizes are kept, and the rank of the
  class of index `I` is `#I`.

Locator: OAI26lib, Gerbes/Classes.lean (TC, TC.rank, TC.Charge).
*Needs:* 2.3.

### 2.5 Direct images of classes

Let `f : X → Y` be finite, flat and of the same rank `r` at every point, with `Y` nonempty. Prove:

- every class `A` on `X` has a direct image `f_*A`, the unique class on `Y` represented by a
  twisted bundle `B` (index `J`) such that some morphism `F : f^*B → A` makes `v ↦ F·f^*v` a
  bijection from `C⁰(Y)^J` onto `C⁰(X)^I`, `I` the index of a representative of `A`;
- for neutral `A`, the sections of `B` over each étale `V → Y` are those of `A` over `V ×_Y X`;
- `(g ∘ f)_* = g_* f_*`;
- `f′_* p^*A = q^*f_*A` for a cartesian square of `f` with `q : Y′ → Y`, `Y′` nonempty,
  `p : X′ → X` and `f′ : X′ → Y′`;
- the projection formula `f_*(A·f^*B) = f_*A·B`;
- `f_*A` has charge `g` if and only if `A` has charge `f^*g`;
- `rank f_*A = r·rank A`;
- for neutral `A`, `V(f_*A) = f_*V(A)`, so `h^i(f_*A) = h^i(A)` and `χ(f_*A) = χ(A)` over a proper
  `Y → Spec k`.

Route ((EB) used). Every geometric point of `X` lies over exactly one geometric point of `Y` with
the same field. At a geometric point `q` of `Y`, `O^sh_{Y,q} ⊗ f_*O_X` is the product of the strict
henselisations at the lifts of `q` with the same field, which correspond to the points of the
fibre over `q` because the field of `q` is algebraically closed (§0.2), and it is free of rank
`r`. Choosing bases gives `B`. Uniqueness and the compatibilities follow from the stalk formula and
the matrix identities, and the neutral case is the sheaf direct image (§0.1).

**Checks.**

- For `f` the identity, `f_*A = A`. For `f : Spec k ⊔ Spec k → Spec k` (rank 2 over a separably
  closed `k`), the direct image of the class of index `I` is the block sum, of rank `2·#I`.

Locator: OAI26lib, Gerbes/ClassDirect.lean (Hom.TCFinite, TC.Direct, Hom.tcPush),
Gerbes/ClassPush.lean and UniformRankGap/TiltPush.lean (rank_tcPush).
*Needs:* 2.4; 0.1; 0.2.

### 2.6 Bounds, readiness and subframes

Let `L` be a line bundle on `X` (polarised as in §0.4 where bounds are used). A class *has bound
`b`* (for `L`) if it is neutral and its vector bundle has bound `b` (§0.4). It is *ready at `t`* if
it is neutral and the dual of its vector bundle, twisted by `L^t`, is globally generated. For `X`
irreducible, `A` is a *subframe of `r` copies of `B`* if both are neutral, `rank A = r·rank B`, and
some morphism of vector bundles `V(A) → V(B)^{⊕r}` is bijective at the generic point.

API:

- bounds are monotone: bound `b` gives bound `b′` for `b′ ≥ b`; when `L` is globally generated,
  readiness is monotone too: ready at `t` gives ready at `t′ ≥ t` (on a panel `H` is globally
  generated, by `x`, `y`, `w`);
- twisting by `L^t` turns bound `b` into bound `b + |t|`, since the dual is twisted by `L^{−t}`;
- a class of bound `b` is ready at every `t ≥ b + C` (§0.4(b) for the dual);
- a class `A` ready at `t` is a subframe of `rank A` copies of `L^t` on an integral `X`, and
  subframes are kept by tensoring with a neutral class.

**Checks.**

- On `ℙ¹` with `L = O(1)`, the class of `O(−1)` is ready at `t` iff `O(1 + t)` is globally
  generated, iff `t ≥ −1`. It has bound `0` and no smaller bound: `O(−1)` is regular at `0` and
  not at `−1`, while its dual `O(1)` is regular at `−2`.
- *Readiness needs a globally generated `L` to be monotone.* On an elliptic curve over an
  algebraically closed field, with `L = O(P)` for a point `P`, the class of `O` is ready at 0. But
  `h⁰(O(P)) = 1` and its section vanishes at `P`, so `O(P)` is not globally generated and `O` is
  not ready at 1.

Locator: OAI26lib, Gerbes/ClassMeasures.lean (TC.Bound, TC.h, TC.euler), Gerbes/ClassFrame.lean
(TC.Ready, TC.Subframe, eventually_ready, Ready.subframe, Subframe.mul) and
CoherentSheaves/Bound.lean (ModSh.Regular, ModSh.HasBound).
*Needs:* 2.4; 0.4.

### 2.7 The bridge to twisted modules

Sign conventions. A twisted module of *weight `i`* on a `μ_n`-banded gerbe is one on which every
automorphism `ζ ∈ μ_n(U)` of an object acts, through pull-back along `ζ`, as multiplication by
`ζ^i`. This is the convention of HeightsRationalPointsAndObstructions §2.6a read with LIE08, where
the inertial action is pull-back along automorphisms (Definition 2.2.1.6) and weight one is scalar
multiplication (Definition 3.1.1.1). The class of a gerbe in `H²` is that of
AlgebraicModuliForArithmeticGeometry §4.20, and étale cohomology is computed by the Godement
complex through the δ-functor isomorphism of §0.3.

Let `X` be noetherian, `n ≥ 1` invertible on `X`, and `g ∈ Gerb(X)` with `g^n = 1`. Then `g` is a
2-cocycle of the Godement complex of `μ_n`, with class `[g] ∈ H²(X, μ_n)`. Prove:

- (i) *The gerbe.* Consider the fibred category `𝒢_g` over the small étale site of `X` (and, by the
  same formulas, over all `X`-schemes). Its objects over `U` are the twisted lines `T` on `U` with
  `curv T = g|_U` and `T^n = 1`. Its morphisms `T → T′` are the units `u` of `C⁰(U)` with `u^n = 1`
  and `d₁(u)·T = T′·d₀(u)`. Then `𝒢_g` is a gerbe (AlgebraicModuliForArithmeticGeometry §4.1) banded
  by `μ_n` (AlgebraicModuliForArithmeticGeometry §4.2): the automorphisms of `T` are the `u` with
  `d₀u = d₁u`, which is `μ_n(U)`. It is also a gerbe for the fppf topology. Its class
  (AlgebraicModuliForArithmeticGeometry §4.20) is `[g]`. Every class of `H²(X, μ_n)` is the class of
  some `𝒢_g`, and the class of `𝒢_g` is 0 iff `g = curv T` for a twisted line `T` on `X` with
  `T^n = 1`.
- (ii) *The equivalence.* Fix `a ∈ ℤ`. Send a twisted bundle `A` of charge `g^a` to the module
  `Φ_a(A)` on `𝒢_g` whose value at an object `T` over `U` is `V((A ⊗ T^{−a})|_U)`, the vector bundle
  of the neutral bundle `A·T^{−a}` (§2.3). Pull-back along `u : T → T′` is multiplication by `u^a`,
  from the value at `T′` to the value at `T`. Then `Φ_a` is an equivalence from twisted bundles of
  charge `g^a`, with their morphisms, onto the twisted modules of weight `a mod n` on `𝒢_g` that are
  locally free of finite constant rank (HeightsRationalPointsAndObstructions §2.6a). It respects
  rank, tensor products (charges multiply, weights add), duals, pull-backs and the direct images of
  §2.5 (with §0.10). For `a = 0` it is the comparison of §2.3(i).
- (iii) *Brauer classes, for every `g`.* For every scheme `X` and every `g ∈ Gerb(X)`, `g` is a
  2-cocycle of the Godement complex of `𝔾_m`, with class `[g] ∈ H²(X, 𝔾_m)`. Then `g` is a
  curvature on `X` iff `[g] = 0`. For `X` integral with function field `K`, `g` has a generic line
  iff the image of `[g]` in `H²(Spec K, 𝔾_m)` vanishes. When `g^n = 1` with `n` invertible, this
  image is that of the class of `𝒢_g` under the change of band `μ_n → 𝔾_m` (LIE08
  Lemma 3.1.1.12). For every field `K`, `H²(Spec K, 𝔾_m) ≅ Br(K)`, by the comparison of étale and
  Galois cohomology of a field (SchemeAndStackFoundations §2.15) followed by Tau Ceti's
  `TauCeti.brauerCohomologyEquiv`.

Route.

- (i) Locally `g = curv L`, and `L^n` has curvature 1, so étale-locally `L^n = ∂w` for a unit `w`.
  Replacing `L` by `L·(∂v)^{−1}` with `v^n = w` gives an object (n-th roots exist, §2.1). Two
  objects differ by a twisted line of curvature 1 and `n`-th power 1, which is étale-locally `∂u`
  with `u^n` locally constant, and this gives a morphism. So the morphisms between two objects form
  a `μ_n`-torsor (SchemeAndStackFoundations §2.3). So `𝒢_g` is the gerbe of local primitives of the
  `μ_n`-cocycle `g`. Its class is `[g]`: compute both on a hypercovering by the Godement terms, as
  in the cocyclic description of LIE08 Remark 3.1.1.2, and compare with the derived class of
  AlgebraicModuliForArithmeticGeometry §4.20 through §0.3. The `μ_n`-cocycle classes modulo
  coboundaries are `H²(X, μ_n)` (§0.3), which gives the remaining clauses.
- (ii) If `u : T → T′`, then `T′ = T·∂u`, and for a section `s` of `A·T′^{−a}`, `u^a·s` is a
  section of `A·T^{−a}`; for `T′ = T` this is multiplication by `ζ^a`. The equivalence is proved
  for each `r ≥ 0` separately: the twisted bundles of charge `g^a` with index of size `r`, and the
  modules of weight `a` that are locally free of constant rank `r`, form stacks for the étale
  topology, since constant rank `r` is an étale-local condition. All ranks together form no stack
  when `X` is disconnected (Check below). Cochains glue, and a 1-cocycle of invertible matrices
  over `C⁰` is locally a coboundary (§0.3). Full faithfulness is §2.3(ii). For essential
  surjectivity: where `𝒢_g` has an object `T₀`, a module of weight `a` is determined by its value
  at `T₀`, a vector bundle `V(N)` of constant rank (§2.3(i)), and `A = N·T₀^a`.
- (iii) Units of the Godement complex compute `H^q(X, 𝔾_m)` (§0.3). By §2.2, `Gerb(X)` is the
  group of 2-cocycles and the curvatures are the coboundaries. Applied to `Spec O_{X,η} = Spec K`,
  this gives the generic-line clause. For a field `K` with separable closure `K^s`, the stalk
  comparison (SchemeAndStackFoundations §2.15, `etale_galois_comparison`) gives
  `H²(Spec K, 𝔾_m) ≅ H²_cont(G_K, K^{s×})`, the Galois module of `𝔾_m` being `K^{s×}`, and
  `TauCeti.brauerCohomologyEquiv` identifies `Br(K)`, Mathlib's `BrauerGroup K`, written
  additively, with the same group.

**Checks.**

- *Weight, not its negative.* Take `n = 3`, `a = 1` and an object `T` with automorphism `ζ`, a
  primitive cube root of unity. Then `ζ` acts on `Φ_1(A)(T)` as multiplication by `ζ`. The opposite
  convention, acting through `ζ^{−1} = ζ²`, would give weight `2 mod 3`.
- *Class sign.* On `ℙ¹` over a field with `n` invertible, let `S` be an `n`-th root of the twisted
  line of `O(1)` and `g = curv S`. Sending `T` to `S·T^{−1}` identifies `𝒢_g` with the gerbe of
  `n`-th roots of `O(1)` with its band inverted. AlgebraicModuliForArithmeticGeometry §4.20 gives
  the root gerbe the class `1 mod n`, so `𝒢_g` has class `−1 mod n`. The Kummer boundary of
  `[O(1)]` is `[∂S] = [g^{−1}]`, so `[g] = −1 mod n` as well. Keeping the band uninverted would
  give `+1` and contradict (i).
- `g = 1` gives the neutral gerbe `Bμ_n`. Its weight-`a` modules are the vector bundles on which
  `μ_n` acts through `ζ^a`, and twisted bundles of charge 1 are vector bundles, as (ii) says.
- *Constant rank.* On `X = Spec k ⊔ Spec k` with `n = 1` and `g = 1`, the module of rank 1 on one
  copy and rank 2 on the other is locally free of weight 0. A twisted bundle of index `I` has rank
  `#I` on both copies, so none represents it, while every module of ranks `(r, r)` is represented.
  The two restrictions of that module are descent data on the cover by the two copies with no
  object of constant rank, which is why the route works rank by rank. No connectedness of `X` is
  needed.
- *The field comparison.* For `K = ℝ`, `H²(Spec ℝ, 𝔾_m) ≅ H²(ℤ/2, ℂ^×) = ℝ^×/N(ℂ^×) = {±1}`, and
  `Br(ℝ)` has two classes: the quaternion algebra goes to `−1` and the split algebra to `+1`. So on
  `X = Spec ℝ` an element `g ∈ Gerb(X)` whose class is that of the quaternions has no generic line,
  although `H¹(Spec ℝ, 𝔾_m) = 0`.

Locator: OAI26lib, Gerbes/AbsClass.lean (Gerb.HasClass, exists_hasClass, HasClass.br_zero_iff,
zero_iff), for the case of a scheme carrying a primitive `n`-th root of unity; LIE08 Definitions
2.2.1.6 and 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12.
*Needs:* 2.3; 2.5; 0.3; 0.10; AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20;
HeightsRationalPointsAndObstructions §2.6a; SchemeAndStackFoundations §§2.3 and 2.15; Tau Ceti
`TauCeti.brauerCohomologyEquiv`.

### 2.8 Lifting of roots, and levels

*Lifting.* Let `f : X → Y` be integral and universally injective (for instance a closed
immersion), and `n ≥ 1` invertible on `Y`. Prove:

- (L1) For `i = 0, 1, 2`, `a` a unit of `C^i(Y)` and `b` a unit of `C^i(X)` with `b^n = f^*a`, some
  unit `c` of `C^i(Y)` has `c^n = a` and `f^*c = b`. In particular, a twisted line `T` on `X` with
  `T^n = f^*L`, for a twisted line `L` on `Y`, is `f^*S` for a twisted line `S` on `Y` with
  `S^n = L`.
- (L2) Let `f` also be surjective (a universal homeomorphism; for instance `D ⊆ D_m`).
  - Twisted lines `T`, `T′` on `Y` with `T^n = T′^n` and `f^*T = f^*T′` are equal. So are
    `g, g′ ∈ Gerb(Y)` with `g^n = g′^n` and `f^*g = f^*g′`. Hence `g^n = 1` and `f^*g = 1` force
    `g = 1`, and likewise for twisted lines.
  - For `g ∈ Gerb(Y)` and `h ∈ Gerb(X)` with `h^n = f^*g`, some `γ ∈ Gerb(Y)` has `γ^n = g` and
    `f^*γ = h`.
  - Let `g ∈ Gerb(Y)`, `L` a twisted line on `Y` with `curv L = g^n`, and `T` a twisted line on `X`
    with `curv T = f^*g` and `T^n = f^*L`. Then some `S` on `Y` has `curv S = g`, `S^n = L` and
    `f^*S = T`.

*Levels.* On a board, a *level* `L = (N, g, c)` consists of:

- `N ≥ 1` with `N ≠ 0` in `k`;
- `g ∈ Gerb(X)` with `g^N = 1` and `g|_D = 1`;
- a twisted line `c` on `X` with `c^N = 1`, `c|_D = 1` and `curv c = g^q/Q^*g`.

Through §2.7, this is a `μ_N`-gerbe trivialised along `D`, together with an isomorphism from
`Q^*𝒢_g` to `𝒢_g` (band changed by the `q`-th power), trivial along `D`. This is the form taken
here of the manuscript's lift of Frobenius to the pointed gerbe (OAI26TCD Section 3.5.1, p. 22).

- `L` is *bad at `x ∈ ℤ`* if `g^x` has no generic line.
- An endomorphism `f` *transports* `L` to `L′` if `f^*g′ = g` and `f^*c′ = c`.
- A class `E` *has weight `z`* for `L` if it has charge `g^z`.
- `E` is *calm* if `E|_{D_n}` is neutral for every `n ≥ 1`.
- A calm `E` has *shore bound `b`* if `E|_D` has bound `b` for `H|_D`.
- `h^i_n(E)` and `χ_n(E)` are `h^i` and `χ` of `E|_{D_n}` over `k`.

Prove:

- (i) `g|_{D_m} = 1` and `c|_{D_m} = 1` for every `m`, so classes of a weight are calm;
- (ii) a tilt synchronised with `Q` transports every level `L` to some level `L′` with the same `N`;
- (iii) if `f` is dominant and transports `L` to `L′`, then `L′` is bad wherever `L` is.

Route ((EB) used).

- At every geometric point `x` of `X`, `μ_n(O^sh_{Y,f(x)}) → μ_n(O^sh_{X,x})` is bijective, both
  rings being strictly henselian with `n` invertible. For `f` integral and universally injective,
  every geometric point of `Y` over `f(X)` has exactly one lift with the same field (§0.2), and
  (EB) carries this to the cochain rings. Every unit of `C^i(Y)` has an `n`-th root (§2.1),
  so roots lift in each degree after correcting by a root of unity lifted from `X`.
- For `f` surjective, `q ↦ f ∘ q` is a bijection `P(X) → P(Y)` (§0.2), and pull-back is injective
  on `μ_n`-valued cochains, which gives the uniqueness clauses. A lifted root of `g` has a
  `μ_n`-valued cocycle defect that dies on `X`, so it is trivial, and the lift lies in `Gerb(Y)`.
  The curvature clause combines the lift of a root of `L` with uniqueness for `g`.
- (i) is (L2) along `D → D_m`.
- (ii) Lift `g` and `c` along the tilt `T`, a universal homeomorphism (L2). Check the three
  relations by uniqueness on `D` and on `X`, using `T ∘ Q = Q ∘ T`.
- (iii) A generic line of `g′^x` pulls back to one of `g^x`.

**Checks.**

- On a board with `N = 1`, the only level is `(1, 1, 1)`, and no class is bad anywhere.
- For `f` the inclusion `D → D_2` and `n = 2` in characteristic `≠ 2`, the unit `1 + ε` with
  `ε²= 0` on `D_2` has the square root `1 + ε/2`, and a root of unity on `D` lifts uniquely, as
  (L1) and (L2) say.

Locator: OAI26lib, Gerbes/LiftRoot.lean (Hom.lift_mu, r0_lift_root, r1_lift_root, r2_lift_root,
tlMap_root_inj, gerbMap_root_inj, lift_curv), Gerbes/LiftGerb.lean, UniformRankGap/Level.lean
(Level, Level.Bad), UniformRankGap/LevelPush.lean (Transport, Transport.bad, exists_transport,
g_thick, c_thick) and UniformRankGap/Approx.lean (Level.Weight). The manuscript's form is OAI26TCD
Definitions 3.2–3.4 (p. 19) and Section 3.5.1 (p. 22).
*Needs:* 2.2; 2.3; 2.4; 2.6; 1.3; 0.2; EtaleCohomologyFoundations §F.0.4.

### 2.9 Warps, looms and batches

A *warp of scale `q`* on a finite set `J` marks each position as plain or twisted, with at least
one plain position. Put `scale(j) = q` at twisted positions and `1` at plain ones. Its *weight* is
`Σ_j scale(j)`. A function `a : J → ℤ` is *balanced* if `Σ_j scale(j)·a(j) = 0`. The *pair warp*
has `J = {0, 1}`, both plain (weight 2). The *full warp* has `J = Pos q` with only `0` twisted
(weight `2q`).

For a level `L`, the *loom* of `a` and classes `(E_j)` is

    ∏_{j plain} E_j · ∏_{j twisted} (Q^*E_j · c^{a(j)}).

A *batch at `L` with bound `b`* for classes `(E_i)_{i ∈ α}` and weights `(a_i)` requires:

- each `E_i` has weight `a_i` and shore bound `b`;
- for every warp of weight at most `2q` on a finite `J` and every `s : J → α` with `a ∘ s`
  balanced, the loom of `(a ∘ s, E ∘ s)` has bound `b` on `X` for `H`.

Prove that if `E_j` has weight `a(j)` for all `j` and `a` is balanced, the loom is neutral.

Route. `Q^*E_j·c^{a(j)}` has charge `(Q^*g)^{a(j)}·(g^q/Q^*g)^{a(j)} = g^{q·a(j)}`, so the loom has
charge `g^{Σ_j scale(j)·a(j)} = 1`.

**Checks.**

- On the full warp with `q = 2` and `a = (2, −1, −1)` (position 0 twisted), the sum is
  `2·2 − 1 − 1 = 2 ≠ 0`, so `a` is not balanced. `a = (1, −1, −1)` is balanced, and its loom has
  charge `g^{2 − 1 − 1} = 1`. Omitting the factor `c^{a(j)}` leaves the charge `(Q^*g)·g^{−2}`,
  which is not 1 in general.

Locator: OAI26lib, ThickenedCross/Warp.lean (Surf.Warp, Warp.scale, Warp.weight),
ThickenedCross/Warps.lean (Warp.pair, Warp.full) and UniformRankGap/Approx.lean (loom,
neutral_loom, Batch).
*Needs:* 2.8.

### 2.10 Change of point system

The cochain rings of §2.1 use all geometric points with algebraically closed fields, which makes
them strictly functorial. Let `P′` be a set of morphisms `Spec Ω → X`, with `Ω` separably closed,
meeting every point of `X`, for instance the geometric points over separable closures of the residue
fields given by Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`. Such a `P′`
need not lie in `P(X)`. Let `C^i_{P′}(X)` and `C^i_{P(X) ∪ P′}(X)` be the rings built from `P′` and
from `P(X) ∪ P′` as in §0.3. Prove that each of the two projections
`C^i_{P(X) ∪ P′}(X) → C^i(X)` and `C^i_{P(X) ∪ P′}(X) → C^i_{P′}(X)`:

- commute with the cofaces;
- send the group `Gerb(X)` formed in the source onto the one formed in the target, inducing a
  bijection on curvature classes, all identified with `H²(X, 𝔾_m)` (§2.7(iii));
- induce, for each charge, an equivalence between the categories of twisted bundles, compatible
  with tensor products, duals, sections and vector bundles of neutral bundles, and with the
  classes of the gerbes of §2.7.

Route. Each projection of Godement functors is a morphism of the monads of §0.3, so it commutes
with the cosimplicial structure and induces the identity on cohomology (§0.3). On neutral bundles
both sides present vector bundles fully faithfully (§2.3). Charged bundles are locally neutral after
a twist by a local twisted line.

**Checks.**

- For `X = Spec k`, `k` a field, and `P′` the single point `Spec k^sep → Spec k`, `C⁰_{P′}` is
  `k^sep`, and the twisted bundles of charge `g` for `P′` are the Galois-twisted forms classified by
  `H²(k, 𝔾_m) ≅ Br(k)` (§2.7(iii)), the same as for `P(X)`.

Locator: OAI26lib, Gerbes/Rings.lean (the large rings over all geometric points).
*Needs:* 2.3; 2.7; 0.3; Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`.

### Examples

- On a separably closed field every `g ∈ Gerb` is a curvature, and twisted bundles of every charge
  are isomorphic to neutral ones twisted by a twisted line.
- For a smooth projective surface over a finite field and `g` a unit 2-cocycle of order `n` prime
  to `p`, the gerbe `𝒢_g` represents the class of `g` in `H²(X, μ_n)`. Its image in `Br(K(X))`
  vanishes exactly when `g` has a generic line.

### Dependencies

§2.1 needs §0.3; §2.2 needs §§2.1 and 0.3; §2.3 needs §§2.2 and 0.3; §2.4 needs §2.3; §2.5 needs
§§2.4, 0.1 and 0.2; §2.6 needs §§2.4 and 0.4; §2.7 needs §§2.3, 2.5, 0.3 and 0.10,
AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20, HeightsRationalPointsAndObstructions §2.6a,
SchemeAndStackFoundations §§2.3 and 2.15 and Tau Ceti `TauCeti.brauerCohomologyEquiv`; §2.8 needs
§§2.2–2.4, 2.6, 1.3 and 0.2 and EtaleCohomologyFoundations §F.0.4; §2.9 needs §2.8; §2.10 needs
§§2.3, 2.7 and 0.3.

## Layer 3: Bounds, trades and motions

Bounds of classes are moved along pushes by tilts with costs that do not depend on the classes.
Trades compare a pushed and restricted class with a restricted one. Motions are the products of
pushed classes whose bounds compress.

### 3.1 Regularity, applied

Let `X` be proper over a noetherian ring with `L` polarised. The rules of §0.4 give, for classes:

- (i) every neutral class has a bound;
- (ii) for all large `c`, a product `∏_{i ∈ α} A_i` over a nonempty finite `α` of classes of bound
  `b` has bound `#α·(b + c)`;
- (iii) for `f : X → Y` finite, flat and of constant rank, `K` polarised on `Y` and `f^*K ≅ L^r`
  with `r > 0`, some `c ≥ 0` has: a class `A` of bound `b` with `b ≤ r·d` has `f_*A` of bound
  `d + c` for `K`;
- (iv) for a finite flat endomorphism `Q` with `Q^*L ≅ L^q`, `q ≥ 2`, one `C` serves all `n`: a
  vector bundle of bound `b` with `b ≤ q^n·d` has direct image under `Q^n` of bound `d + C`;
- (v) for a surjective closed immersion `i : Z → X` some `c ≥ 0` has: `A` neutral with `i^*A` of
  bound `b` for `i^*L` has bound `b + c`;
- (vi) for all large `c`, a class of bound `b` is ready at every `t ≥ b + c`;
- (vii) for `K` polarised on `Y`, some `C ≥ 0` has: for every `g : Y → X` and `q > 0` with
  `g^*L ≅ K^q`, a vector bundle of bound `b` pulls back to one of bound `q(b + C)`.

On a board they apply to `(X, H)` and to every `(D_m, H|_{D_m})`.

Route. Each case is the rule of §0.4 with the stated data. (ii) is induction over `α` with the
tensor rule, `#α·b + (#α − 1)·C ≤ #α·(b + c)` for `c ≥ C ≥ 0`. (iii) uses the push rule on the
vector bundle of `A`, which is that of `f_*A` (§2.5).

**Checks.**

- (ii) with `α` empty would be the unit class, whose bound is that of `O_X` and is not `0·(b + c)`
  in general; this is why `α` is nonempty.

Locator: OAI26lib, Gerbes/ClassBound.lean (Neutral.eventually_bound, eventually_prod_bound,
bound_nil). The manuscript's size rules are OAI26TCD Definition 4.1
(p. 22) and Lemma 4.2 (p. 23).
*Needs:* 2.5; 2.6; 0.4.

### 3.2 Trades

Let `π : X → Spec k`, `L` a line bundle, `c ∈ ℤ`, `g ∈ Gerb(X)` and `A`, `B`, `Δ` classes. Then `B`
is a *trade of `A` at cost `c` with bonus `Δ`* if:

- `A` and `B` have charge `g` and `Δ` is neutral;
- for every class `U` of charge `g^{−1}`, `χ(U·B) = χ(U·A·Δ)`;
- for every such `U` and every `b`, `U·A` of bound `b` gives `U·B` of bound `b + c`.

Trades multiply: costs add and bonuses multiply.

Prove the *radicial trade*. Let `f : X → Y` be finite, flat, of constant rank and universally
injective, with `Y` nonempty. Let `S` be nonempty, with `π : S → Spec k` proper and `L` polarised
on `S`, and let `i : S → X`, `q : S → Y` with `f ∘ i = q`. Then for all large `c`: for every class
`A` on `X` and `g ∈ Gerb(Y)` with `A` of charge `f^*g`, `q^*f_*A` is a trade of `i^*A`, for the
gerbe `q^*g`, at cost `c` with bonus `q^*f_*1`.

Route ((EB) used). `P = S ×_Y X` is finite, flat and universally injective over `S`, and `i` gives
a section `j : S → P`. This section is a surjective closed immersion with nilpotent ideal `I`
(§0.7). `q^*f_*A` is the direct image from `P` of the pull-back `A_P` (§2.5, base change). For
`U` of charge `(q^*g)^{−1}`, let `N₁ = f′^*U·A_P` and `N₂ = f′^*(U·i^*A)`, two neutral classes on
`P`. By the projection formula, `χ(U·q^*f_*A) = χ_P(N₁)` and `χ(U·i^*A·f′_*O_P) = χ_P(N₂)`. By
§0.6, `χ_P` of a vector bundle `N` is `Σ_k χ_S(j^*N ⊗ I^k/I^{k+1})`, which depends only on `j^*N`,
and `j^*N₁ = j^*N₂ = U·i^*A`, since `f′ ∘ j` is the identity and `j` followed by the projection
`P → X` is `i`. For bounds, a bound `b` of `U·i^*A` passes to `N₁` by the thickening rule
(§3.1(v)), and then to its direct image by the push rule (§3.1(iii), with `r = 1`).

**Checks.**

- For `f` the identity, `q = i`, `f_*1 = 1`, and `q^*f_*A = i^*A` is a trade of `i^*A` at cost 0
  with bonus 1.
- For `f` the Frobenius of `𝔸¹` over a perfect field and `S` a point, `P = Spec k[t]/(t^p)` and
  the bonus is `f′_*O_P`, of rank `p`: the trade multiplies `χ` by `p`, as the graded pieces
  `I^k/I^{k+1}`, `0 ≤ k < p`, each contribute once.

Locator: OAI26lib, Gerbes/ClassTrade.lean (TC.Trade, Trade.mul, Trade.prod) and
Gerbes/ClassSlab.lean. The manuscript's proof of OAI26TCD Lemma 5.3 (p. 26) uses the same
diagonal filtration.
*Needs:* 2.5; 3.1; 0.6; 0.7.

### 3.3 Motions

Fix a board, a warp `G` on `J` with a chosen plain position `j₀` (the *spindle*), and an
endomorphism `f` of `X` that is finite, flat and of constant rank. Let `τ_j = Q` at twisted
positions and `id` at plain ones. The *residual* of classes `(E_j)` is `∏_{j ≠ j₀} τ_j^*E_j`, and
`bonus(G, f) = f^*(residual of (f_*1)_j)`.

A *motion of `G` along `f` from `A` to `D`* is given by `g_j ∈ Gerb(X)`, classes `E_j` of charge
`f^*g_j`, and a class `H₀` of charge `f^*(∏_{j≠j₀} τ_j^*g_j)^{−1}`, such that
`A = H₀·residual(E)` and `D = f_*H₀·residual(f_*E)`.

A tilt `T` of scale `r` *compresses with cost `c`* if, for every warp `G` on `J`, every motion
`A` to `D` of `G` along `T` and every `b`, `A` of bound `r·b` gives `D` of bound `b + #J·c` (for
`H`). On a panel, `T` *compresses at the shore with cost `c`* if every class of shore bound `r·b`
has direct image of shore bound `b + c`.

Prove:

- (i) if `T` is synchronised and over `k`, every motion `A` to `D` along `T` has
  `χ(D) = χ(A·bonus(G, T))`;
- (ii) if `T` is synchronised and `r ≥ 2`, then for all large `c` every iterate `T^n` compresses
  with cost `c`;
- (iii) on a panel, if `r ≥ 2`, then for all large `c` every iterate compresses at the shore with
  cost `c`;
- (iv) if `f` is finite, flat, of constant rank and transports a level `L` to `L′`, the classes
  `E_j` have weights `a(j)` for `L`, and `a` is balanced for `G`, then the loom of `(a, E)` at `L`
  and the loom of `(a, f_*E)` at `L′` are the two ends of a motion of `G` along `f`, without any
  commutation of `f` with `Q`;
- (v) for a motion `A` to `D` of `G` along a tilt `T` of scale `r`:
  - `rank D = r^{2·#J}·rank A`;
  - `A·H^{r·t}` to `D·H^t` is a motion for every `t ∈ ℤ`;
  - for every neutral `A` there is the motion from `A` to `T_*(A·bonus(G, T))`.

Route ((EB) used).

- *Trades along `T`.* For all large `c` and every motion `A` to `D` along `T`, there is a neutral
  `M` with `T_*M = D`, `χ(M) = χ(A·bonus)`, and `A` of bound `b` giving `M` of bound
  `b + (#J − 1)c`. Trade each non-spindle factor `τ_j^*E_j` for `(τ_j ∘ T)^*T_*E_j` by §3.2, with
  `f = T`, `i = τ_j` and `q = T ∘ τ_j = τ_j ∘ T`. Multiply the trades, and absorb the result at the
  spindle by the projection formula.
- (i) follows because `T` over `k` keeps `χ` (§2.5).
- (ii) One step of §3.1(iii) for `T` gives a cost `x`. A motion along `T^{n+1}` splits into one
  along `T^n` and one along `T`. The excess `e` over `b` after each step becomes at most
  `x + ⌈e/r⌉`, and for `r ≥ 2` this map sends `[0, 2x + 2]` into itself, so the accumulated cost
  stays at most `2x + 2`.
- (iii) is the same on `D`: a shore bound passes to `D_r` with a fixed shift (§3.1(v)), followed by
  the push along `T_1 : D_r → D`.
- (iv) Take `g_j = g′^{a(j)}` and the `E_j` themselves, with the factors `c^{a(j)}` going to the
  spindle. The charge condition holds because `f^*Q^*g′ = f^*(g′^q·curv(c′)^{−1}) = Q^*g`, by the
  level relations for `L′` and `L` and `f^*c′ = c`. The projection formula gives the two ends.
- (v) The rank comes from §2.5, the twist from the projection formula and `T^*H ≅ H^r`, and the
  last motion takes all `g_j = 1` and `E_j = 1`.

**Checks.**

- For `f` the identity, a motion has `A = D`. A motion along a tilt of scale `r` on a warp with
  `#J = 2` multiplies the rank by `r⁴`.

Locator: OAI26lib, UniformRankGap/Motion.lean (residual, Motion, bonus, Compress),
UniformRankGap/MotionBasic.lean (Sync.balance, rank_residual, neutral_bonus, motion_anchored),
UniformRankGap/MotionCompression.lean, UniformRankGap/ShoreCompress.lean and
UniformRankGap/Approx.lean (Transport.motion).
*Needs:* 1.3; 2.8; 2.9; 3.1; 3.2.

### Examples

- On a board with `Q` the `q`-power Frobenius, iterates `Q^n` compress with one cost, by §3.3(ii),
  so the bound of a pushed product drops by the factor `q^n` up to an additive constant.

### Dependencies

§3.1 needs §§2.5, 2.6 and 0.4; §3.2 needs §§2.5, 3.1, 0.6 and 0.7; §3.3 needs §§1.3, 2.8, 2.9, 3.1
and 3.2.

## Layer 4: Regular alphabets

A finite alphabet of twisted bundles, pushed by a high Frobenius, gives rows of letters on the
thickenings that are restrictions of the members of a batch: classes on the surface with a common
bound on the curve, whose balanced looms, which are neutral, have the same bound on the surface.

### 4.1 The regularisation condition

Let a board over `k` of prime characteristic `p` be given, with `n ∈ ℕ` and `β ∈ ℤ`. The board
*regularises at `n` with bound `β`* if the following holds for every level `L`, every finite set
`I`, and every family `(G_z)_{z ∈ ℤ}` of twisted bundles of index `I` on `X` with finitely many
distinct values and `G_z` of charge `g^z`.

For all large `e`, consider any `h ≥ 1`, any finite set `M`, and any family `(E_z)` of neutral
twisted bundles of index `M` on `D_h` whose vector bundles are the direct images of those of
`G_z|_{D_{hp^e}}` along the absolute `p^e`-Frobenius `D_{hp^e} → D_h` (§0.8). Then for every finite
`J` with `n²` elements there are:

- a level `L′`, bad wherever `L` is;
- classes `F_f` on `X` for `f : J → ℤ`, forming a batch at `L′` with bound `β` and weights
  `Σ_j f(j)`;

such that the row `⊗_{j ∈ J} E_{f(j)}` has class `F_f|_{D_h}` for every `f`.

**Checks.**

- The vector bundles `E_z` exist only when `G_z|_{D_{hp^e}}` is neutral, which holds because `G_z`
  has a weight for `L` and is therefore calm (§2.8(i)).

Locator: OAI26lib, UniformRankGap/Approx.lean (Approx) and UniformRankGap/Master.lean.
*Needs:* 1.3; 2.8; 2.9; 0.8.

### 4.2 Regular alphabets

Prove: for a board over a perfect field of prime characteristic and every `c ∈ ℤ`, the board
regularises at `n` with bound `n³ − c` for all large `n`.

Route ((EB) used).

- The absolute `p`-Frobenius is a tilt (§1.4(i)), synchronised with `Q`, whose powers are the
  absolute `p^e`-Frobenii. One cost `x` serves compression (§3.3(ii)), shore compression (§3.3(iii))
  and products at the shore, for all its powers.
- Fix `L`, `G` and `n`. The looms of at most `2q·n²` letters from the finitely many values of `G`
  and of `Q^*G`, times powers of `c` (which is torsion), form a finite set. The balanced ones are
  neutral (§2.9), so they have a common bound `r` (§3.1(i)); an unbalanced loom need not be
  neutral and then has no bound. The letters have weights, so they are calm (§2.8(i)) and their
  restrictions to `D` have a common bound (§3.1(i) on `D`); take `r` at least this bound too.
- Take `p^e ≥ r` and transport `L` along the Frobenius (§2.8(ii)). Every balanced loom of the pushed
  letters is the far end of a motion of one of these balanced looms (§3.3(iv)), so it has bound at
  most `1 + 2q·n²·x`, which is `≤ n³ − c` for `n` large.
- A row is a product of `n²` pushed letters, of weight the sum of their weights, and is not
  balanced in general. By base change in the cartesian Frobenius square of §0.8(b), the class of a
  row on `D_h` is the restriction of the product of the pushed classes. These products are the
  members of the batch: each has a weight and a shore bound, and only their balanced looms are
  bounded on `X`.

**Checks.**

- The order of the quantifiers is the content: `n₀` depends on `c` and the board only, while the
  alphabet may have arbitrarily large bounds. Without the push, the looms of an alphabet of bound
  `b` have bound about `2q·n²·(b + c′)` (§3.1(ii)), which no single `n₀` controls for all `b`. After
  the push the bound is `1 + 2q·n²·x` with `x` fixed. For `q = 2`, `x = 3` and `c = 0`, the
  inequality `1 + 12n² ≤ n³` fails at `n = 12` (`1729 > 1728`) and holds from `n = 13` on
  (`2029 ≤ 2197`).

Locator: OAI26lib, UniformRankGap/Approx.lean (finite_pool, Approx) and UniformRankGap/Master.lean;
HermitianEndpoint/Frob.lean (frobD). The manuscript's counterpart is OAI26TCD Lemma 5.3 (p. 26),
which rests on its Lemmas 4.2–4.4 (pp. 23–24).
*Needs:* 4.1; 1.4; 2.8; 3.1; 3.3; 0.8.

### Examples

- On `ℙ²` over `𝔽̄_p` with the conic flag of §1, a level of order `N` prime to `p` and an alphabet
  of two letters of weights `±1` give rows of `n²` letters whose classes are restrictions of the
  members of a batch with bound `n³ − c`. A row with `a` letters of weight `1` has weight
  `2a − n²`; its member has shore bound `n³ − c`, and on `X` the bound applies to the balanced
  looms of the members.

### Dependencies

§4.1 needs §§1.3, 2.8, 2.9 and 0.8; §4.2 needs §§4.1, 1.4, 2.8, 3.1, 3.3 and 0.8.

## Layer 5: Opposite charges: the rank-one threshold and the barrier

Two twisted bundles of opposite charges whose product, which is neutral, is bounded on the
surface force the charge to be a curvature at the generic point, as soon as the restriction of
that product to a high thickening of the curve is the product of two neutral bundles with bounded
restrictions to the curve and nonzero sections.

### 5.1 The rank-one threshold

Let `X` be integral, `L` a line bundle, `s` a section of `L` with `D = {s = 0}` and
`dD = {s^d = 0}`, and `C ∈ ℤ`. Then `s` *has threshold `C`* if the following holds for all `d ≥ 1`
and `b` with `2b + C ≤ d`, all finite `I`, `J`, and all `g ∈ Gerb(X)`. Let `A` (index `I`, charge
`g`) and `B` (index `J`, charge `g^{−1}`) be twisted bundles on `X`, and `E` (index `I`) and `F`
(index `J`) neutral twisted bundles on `dD`, with `E ⊗ F` equal, as a matrix over `C¹(dD)`, to the
restriction of `A ⊗ B` to `dD`. Suppose:

- `A ⊗ B` has bound `b` for `L`;
- `E|_D` and `F|_D` have bound `b` for `L|_D`;
- `E` and `F` both have a nonzero section on `dD`.

Then `g` has a generic line.

Prove the *rank-one threshold*. Suppose:

- `X` is integral and proper over a field, Cohen–Macaulay of pure dimension `e ≥ 2`;
- `L` is ample;
- `s` is a section of `L` that is a nonzerodivisor in every local ring;
- `D` is integral and Cohen–Macaulay of pure dimension `e′ ≥ 1`.

Then `s` has a threshold `C ≥ 0`.

Route.

- Take `C = 2c_D + 2c_X + c_⊗`, with `c_D` and `c_X` constants of negative vanishing (§0.5) on `D`
  and on `X`, and `c_⊗` that of the tensor rule (§0.4(c)).
- On `D`, the bounds give negative vanishing on the layers `L^{−j}|_D` of `dD` beyond `d/2` (§0.6).
  So the leading terms of nonzero sections of `E` and of `F` have orders adding to less than `d`,
  and the tensor `σ` of the two sections is nonzero on `dD`.
- `σ` is a section of `P = A ⊗ B`, a neutral bundle, on `dD`. Since `H¹(X, P(−dD)) = 0` (§0.5,
  `1 < e`), `σ` extends to `X`. Since `H⁰(X, (P ⊗ P)(−dD)) = 0`, with `P ⊗ P` bounded by the
  tensor rule, the `2 × 2` minors of the extension vanish on `X`, because they vanish on `dD`.
- At the generic point, a nonzero matrix of rank one over a local ring with a unit entry is a
  column times a row (a matrix over a field has rank at most one iff its `2 × 2` minors vanish:
  Tau Ceti `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` with `p = 1`). The column is a twisted
  line of charge `g` there, which is a generic line.

**Checks.**

- Over a local ring, the matrix `((a, b), (c, d))` with `ad = bc` and `a` a unit is the column
  `(1, c/a)` times the row `(a, b)`. The column has the unit entry 1, which is what makes it a
  twisted line.
- The hypothesis `e ≥ 2` is used through `H¹(X, P(−dD)) = 0`. On a curve (`e = 1`), `H¹(O(−dD))`
  grows with `d`, and extension of sections fails.
- For `g = 1` the conclusion holds trivially (`1 = curv 1`).

Locator: OAI26lib, BrauerRestriction/RankOne.lean (Slab.Threshold, Slab.RankOne) and
BrauerRestriction/RankOneProof.lean. The manuscript's counterpart is OAI26TCD Lemma 5.5 (p. 28),
whose obstruction is the order of a Brauer class.
*Needs:* 2.2; 2.3; 2.6; 0.4; 0.5; 0.6; Mathlib `Matrix.rank`; Tau Ceti
`Matrix.rank_le_iff_forall_det_submatrix_eq_zero`.

### 5.2 The barrier

On a board, a class `A` *has no sections from `n`* if `h⁰_m(A) = 0` for all `m ≥ n`. The *barrier
holds at `(b, n)`* if the following holds for every `g ∈ Gerb(X)` without generic line. Let `A` be
a class of charge `g` and `A′` one of charge `g^{−1}`, both with shore bound `b`, such that `A·A′`
has bound `b` on `X`. Then `A` or `A′` has no sections from `n`.

Prove: for every `b`, the barrier holds at `(b, n)` for all large `n`.

Route. The board satisfies §5.1 with `L = H`, `s = x` (`H_x = H`): `X` is smooth of dimension 2 and
`D` integral of dimension 1, both Cohen–Macaulay of pure dimension. Let `C` be a threshold, `c` a
constant of negative vanishing on `D`, and `n ≥ max(1, 2b + C, b + c)`.

- If `h⁰_n(A) = 0`, then `h⁰_m(A) = 0` for every `m ≥ n`. The kernel of restriction from `D_m` to
  `D_n` is filtered by the `A|_D ⊗ H^{−j}`, `n ≤ j < m` (§0.6), which have no sections as
  `j ≥ b + c`. Likewise for `A′`.
- Otherwise `A|_{D_n}` and `A′|_{D_n}` are neutral (calm), of bound `b` on `D`, with nonzero
  sections, and the tensor of representatives restricts to their tensor on `D_n`. Then §5.1 with
  `d = n` gives a generic line of `g`, against the hypothesis.

**Checks.**

- The hypothesis "without generic line" cannot be dropped: for `g = 1` and `A = A′ = O_X`, all
  other hypotheses hold for `b` large, and both have sections on every `D_n`.

Locator: OAI26lib, UniformRankGap/Barrier.lean. The manuscript's counterpart is OAI26TCD Lemma 5.5
(p. 28).
*Needs:* 5.1; 1.3; 2.8; 3.1; 0.5; 0.6.

### Examples

- On `ℙ²` with `s` a smooth conic, §5.1 applies with `e = 2` and `e′ = 1`. Every `g` is a curvature
  at the generic point once two bundles of opposite charges, with bounded product, restrict on
  `dD` to a product of two neutral bundles as in §5.1 with nonzero sections. This matters only for
  `g` with nonzero Brauer class at the generic point. Over an algebraically closed field that class
  vanishes on `ℙ²` itself, since `Br(ℙ²) = 0` there. Over other fields it need not: for
  `k = 𝔽₃((t))` the quaternion class `(2, t)` is nonzero, as `t` is not a norm from the unramified
  extension `𝔽₉((t))`, and its pull-back to `ℙ²_k` stays nonzero, since a rational point gives a
  left inverse to pull-back.

### Dependencies

§5.1 needs §§2.2, 2.3, 2.6, 0.4, 0.5 and 0.6; §5.2 needs §§5.1, 1.3, 2.8, 3.1, 0.5 and 0.6.

## Layer 6: The reservoir, the vacuum and the correction

Frobenius-type direct images of a line bundle form a reservoir of bundles whose evaluation maps are
complete. Their restrictions to thickenings are vacuum bases. Rows of zero weight are corrected at
the marked points.

### 6.1 Pools, evaluation and reservoirs

On a board, for a tilt `U` and `w ∈ ℕ`, put `pool(U, w) = U_*(H^w)`, a vector bundle. For vector
bundles `M`, `N` on `X` over `k`:

- `M` is *evaluation-complete for `N`* if every `k`-linear map `H⁰(M) → H⁰(N)` is induced by a
  morphism `M → N`;
- `M` has *split evaluation* if, for some `k`-basis `v_1, …, v_r` of `H⁰(M)`, the map
  `O_X^r → M`, `e_i ↦ v_i`, has a left inverse at every stalk.

A *reservoir with data `(b, T, ρ)`* is a vector bundle `E` on `X` such that:

- `E` has bound `b`;
- `H¹(E) = 0` and `H¹(E(3T)) = 0`;
- `E` is evaluation-complete for `H^T`;
- `E` has constant rank `r` with `ρ·r ≤ h⁰(E)`.

**Checks.**

- On `ℙ¹_k`, `O(1)` has no split evaluation: its two sections `X`, `Y` map `O²` onto a line
  bundle, which is not injective on fibres. It is not evaluation-complete for `O` either: the
  nonzero linear maps `k² → k` are not induced, since `Hom(O(1), O) = H⁰(O(−1)) = 0`. `O_X` has
  split evaluation when `H⁰(O_X) = k`.

Locator: OAI26lib, UniformRankGap/Reservoir.lean (pool, Reservoir), UniformRankGap/EvalComplete.lean
(EvalComplete) and UniformRankGap/EvalEventual.lean (EvalSplit).
*Needs:* 1.3; 2.6.

### 6.2 Split evaluation and the supply

Prove:

- (i) Let `X` be integral and proper over an algebraically closed field `k`, `M` a vector bundle,
  and `Q` an endomorphism of `X` that maps the maximal ideal of `O_{X,Q(p)}` into the square of
  that of `O_{X,p}` for every `p`. Suppose the iterates `Q^n` are homeomorphisms and the `Q^n_*M`
  are vector bundles. Then `Q^n_*M` has split evaluation for all large `n`.
- (ii) Let `X` be proper over a field and `M` a vector bundle with split evaluation. Then, for `L`
  ample, `M` is evaluation-complete for `L^m` for all large `m`.
- (iii) *Supply.* For a board over an algebraically closed field there are `u, m ∈ ℕ`, `b ∈ ℤ` and
  `ρ > 0` (for instance `ρ = q^{−2m}`) such that, for all large `T`, all `n` and all
  `0 ≤ c ≤ q^n`, `pool(Q^{n+m}, q^n·u + c)` is a reservoir with data `(b, T, ρ)`.

Route.

- (i) Split evaluation is the injectivity of `H⁰(M) ⊗ κ(y) → (Q^n_*M)(y)` on all fibres (Nakayama).
  The locus where it holds is open, so it suffices to check closed points. At a closed point
  `y = Q^n(x)` the residue field is `k`, and the fibre is `M_x` modulo the image of `𝔪_y`, which
  lies in `𝔪_x^{2^n}`. A nonzero section has bounded order of vanishing, uniformly by
  compactness, so evaluation is injective for `n` large.
- (ii) With split evaluation `O^r → M` and locally free cokernel `Q′`, a `k`-linear map
  `H⁰(M) → H⁰(L^m)` is a map `O^r → L^m`. It extends to `M` once `H¹(Q′^∨ ⊗ L^m) = 0`, by Serre
  vanishing (SchemeAndStackFoundations §2.6).
- (iii) `Q^n_*(H^c)` has a bound independent of `n` for `c ≤ q^n` (§3.1(iv)). A fixed twist `H^u`
  makes it globally generated and acyclic. One further push by `Q^m` makes it evaluation-complete
  for `H^T` for all large `T`, with one `m` for all these bundles. Indeed, with `b′` their common
  bound and `C` from §3.1(vi), (i) applied to the single line bundle `H^{b′+C}` fixes `m`. Every
  vector bundle of bound `b′` has finitely many morphisms to `H^{b′+C}` that are jointly injective
  on sections (it is ready at `b′ + C`, and `X` is integral), and they carry evaluation-completeness
  from `Q^m_*(H^{b′+C})`. Then `Q^m_*(Q^n_*(H^c) ⊗ H^u) = Q^{n+m}_*(H^{q^n u + c})` by the
  projection formula. `h⁰` is kept by the push and is at least the rank for globally generated
  bundles, while the rank is multiplied by `q^{2m}`.

**Checks.**

- *Algebraic closure is needed in (i).* Let `X = ℙ¹_{𝔽_{p²}}`, viewed as an integral proper scheme
  over `k = 𝔽_p`, with `M = O_X` and `Q` the absolute Frobenius. All hypotheses hold except
  algebraic closure. `H⁰(M) = 𝔽_{p²}` has the `k`-basis `(1, ω)`. The map `O² → F^n_*O`,
  `(a, b) ↦ a^{p^n} + b^{p^n}·ω`, kills the nowhere-vanishing section `(ω^{p^n}, −1)` for every
  `n`, because `ω^{p^{2n}} = ω`. So split evaluation fails at every stalk.
- (ii) uses no integrality: on `X = Spec k ⊔ Spec k` every vector bundle with split evaluation is
  evaluation-complete for every `N`.

Locator: OAI26lib, UniformRankGap/EvalEventual.lean (VB.eventually_evalSplit),
UniformRankGap/EvalComplete.lean (EvalComplete.of_probes,
fwd_of_probes) and UniformRankGap/Supply.lean. The manuscript's counterpart is OAI26TCD Lemma 5.4
(p. 27): a reference bundle with fibrewise injective evaluation.
*Needs:* 6.1; 3.1; 0.1; 0.4; 0.8; SchemeAndStackFoundations §2.6.

### 6.3 Shadows and the vacuum

On a board, for `n ≥ 1`, a neutral twisted bundle `V` on `D_n` is a *shadow* of a vector bundle `E`
on `X` if its vector bundle is `E|_{D_n}`. `V` is *bounded by `C`* if it is neutral of bound `C` for
`H|_{D_n}`. The *normalised dimensions* of a neutral `V` are `nh^i(V) = h^i(V)/rank V` and
`nχ(V) = χ(V)/rank V` when `rank V ≥ 1`, and `nh^i(V) = nχ(V) = 0` when `rank V = 0` (then `V` is
the zero bundle and `h^i(V) = χ(V) = 0`). So they are defined for every neutral `V`; a vacuum base
with `ρ > 0` has positive rank, and the vacuum theorem below concerns shadows of positive rank.

For `A ≥ 1` and `V` on `D_{qA}`, `V` is a *vacuum base with data `(A, C, ρ)`* if:

- `V` is bounded by `C`;
- `ρ ≤ nh⁰(V)`;
- restriction of sections from `D_{qA}` to `D_{rA}` is bijective for `1 ≤ r ≤ q`.

`V` is *evaluation-good with data `(A, T)`* if:

- restriction of sections of `H^{3mT}` from `D_n` to `D_A` is bijective for `A ≤ n ≤ qA` and
  `m ≤ 4`;
- for every basis `(b_c)` of the sections of `V`, every index `a` and every `t ∈ {x, y, z}`, some
  section `v` of `V^∨(T)` has `⟨v, b_c⟩ = t^T` for `c = a` and `0` otherwise;
- a class of `H¹(V)` killed by multiplication by `x^{3T}`, `y^{3T}` and `z^{3T}` into
  `H¹(V(3T))` is 0, and the same holds for `V|_{D_A}`;
- pull-back along `Q_A : D_{qA} → D_A` is injective on `H¹` of `V|_{D_A}(3T)`.

Prove:

- *Vacuum.* For every `b` and `T`, for all large `A`, for all large `C`: every shadow on `D_{qA}`,
  of positive rank, of a reservoir with data `(b, T, ρ)` is a vacuum base with data `(A, C, ρ)` and
  evaluation-good with data `(A, T)`.
- *Pool shadows.* A neutral `V` on `D_{qA}` whose vector bundle is the direct image along `U_{qA}`
  of `H^w` on `D_{RqA}` (`U` a tilt of scale `R`) is a shadow of `pool(U, w)`.

Route.

- The sections of a reservoir are stable under restriction to all large thickenings and back:
  `H⁰` of the kernels `E ⊗ H^{−j}|_D` vanishes for large `j` (§0.6 and §0.5).
- The coefficient and section conditions descend to `D_{qA}` by that stability, with evaluation-
  completeness for `H^T` giving the dual sections `v`.
- The two `H¹` conditions are §0.11 on `(X, H)` with `t = x`, `e = 2` and `i = 1`, whose
  thresholds depend on `b` and `T` only. The sections `x^{3T}`, `y^{3T}`, `z^{3T}` of `H^{3T}` have
  no common zero (`x`, `y`, `w` have none, and `z = y + w`), and the reservoir `E` has bound `b`
  and `H¹(E) = 0`. So §0.11(b) gives the condition on multiplication by them, on `D_{qA}` and on
  `D_A`, for all large `A`. `E(3T)` has bound `b + 3T` (§2.6) and `H¹(E(3T)) = 0`, and `Q` is
  finite, flat and surjective with `Q^{−1}(D_A) = D_{qA}` (§1.3). So §0.11(c) makes pull-back along
  `Q_A` injective on `H¹` of `E(3T)|_{D_A}`, the vector bundle of `V|_{D_A}(3T)`.
- Pool shadows come from base change in the cartesian square of `U` over `D_{qA}` (§§1.3, 0.1).

**Checks.**

- `nh⁰` and `nχ` are invariant under direct sums of copies: `V^{⊕2}` has the same normalised
  dimensions as `V`. This is why the comparisons of Layer 7 use them and not `h^i`.

Locator: OAI26lib, UniformRankGap/Shadow.lean (Panel.Shadow), ThickenedCross/GapData.lean
(Panel.Bounded, nh, neuler, VacuumBase), EvaluationRecovery/Eval.lean (TestsSections, TestsH,
ScalarGood, EvalGood), UniformRankGap/Vacuum.lean and UniformRankGap/ShadowVac.lean.
*Needs:* 6.2; 1.3; 2.3; 2.6; 0.1; 0.5; 0.6; 0.8; 0.11.

### 6.4 Correction of rows

On a panel over `k` and for `n ≥ 1`, a twisted bundle `E` of index `M` on `D_n` is *correctable at
`t`* if some morphism from `E` to the trivial bundle of index `M` twisted by `H^t` has a matrix that
is invertible at every geometric point centred at a marked point. Prove: for `k` infinite, a class
`A` on `X` ready at `t` for `H`, and `E` on `D_n` with class `A|_{D_n}`, `E` is correctable at `t`.

Route. `V(A)^∨(t)` is globally generated. So for each marked point, some `rank A` sections form a
basis of its fibre there. Over an infinite field, a nonzero product of the finitely many
determinant polynomials has a non-root, which gives `rank A` sections forming a basis at every
marked point. Dualised and restricted to `D_n`, they give the morphism, invertible at the marks;
geometric points centred at a marked point see the same fibre.

**Checks.**

- *An infinite field is needed.* On `ℙ¹_{𝔽₂}` with the three rational points marked and `A` of
  rank 1 with `A^∨(t) = O(1)`, each of the three nonzero sections `X`, `Y`, `X + Y` of `O(1)`
  vanishes at one of the three points, so no section is invertible at all of them.

Locator: OAI26lib, UniformRankGap/Correct.lean (marked_frame) and UniformRankGap/Master.lean.
The manuscript's counterpart is OAI26TCD display (5.2) (p. 27), the injection of a zero-sum row
into copies of a line bundle.
*Needs:* 1.2; 2.3; 2.6.

### Examples

- On a board over `𝔽̄_p`, `pool(Q^{n+m}, q^n u + c)` is a reservoir (§6.2(iii)), and its restriction
  to `D_{qA}` is a vacuum base for large `A` (§6.3).

### Dependencies

§6.1 needs §§1.3 and 2.6; §6.2 needs §§6.1, 3.1, 0.1, 0.4 and 0.8 and SchemeAndStackFoundations
§2.6; §6.3 needs §§6.2, 1.3, 2.3, 2.6, 0.1, 0.5, 0.6, 0.8 and 0.11; §6.4 needs §§1.2, 2.3 and 2.6.

## Layer 7: Comparison conditions; slot and graph comparisons

Normalised cohomology counts of pushed classes on the thickenings are compared exactly: slot
counts through Euler characteristics and subframes on the curve, and graph counts through top
cohomology on the surface.

### 7.1 Charged data, graph bundles and the ahead condition

On a board, let `A ≥ 1`, let `V` (index `ι₀`) be a neutral twisted bundle on `D_{qA}`, the
vacuum, and let `E_i` (`i ∈ Pos q`, index `ι`) be twisted bundles on `D_{qA}`. The member `E_0` of
the family at `0` is not the vacuum `V`. The index sets may be empty; the normalised dimensions
of §6.3 are then 0.

- The `E_i` are *charged data with bound `C`* if all are bounded by `C` and, for some `i`,
  `h⁰(E_i|_{D_{rA}}) = 0` for `1 ≤ r ≤ q`.
- For a warp `G` on `J` and bundles `(W_j)` on `D_n`, the *graph bundle* is `⊗_{j ∈ J} W_j`, with
  `W_j` pulled back along `Q|_{D_n} : D_n → D_n` at the twisted positions.
- For neutral `E_i`, `(E_i)` is *ahead of `V` with twist `T`* if two conditions hold:
  - (slot) `nχ(E_i|_{D_{rA}}) ≤ nχ(V|_{D_{rA}})` for every `i` and `1 ≤ r ≤ q`;
  - (graph) for every warp `G` on a finite `J` of weight at most `2q` and every `s : J → Pos q`
    with `Σ_j scale(j)·sign(s(j)) = 0`, `nh¹` of the graph bundle of `(V(T))_j` is at most `nh¹`
    of the graph bundle of `(E_{s(j)}(T))_j`.

**Checks.**

- On the pair warp (`q` arbitrary, both positions plain), `s = (0, i)` with `i ≠ 0` has
  `sign(0) + sign(i) = 1 − 1 = 0`, so (graph) compares `V(T) ⊗ V(T)`, two copies of the vacuum,
  with `E_0(T) ⊗ E_i(T)`, the members of the family at `0` and at `i`.
- With `ι₀` and `ι` empty, every bundle is zero and every normalised dimension is 0, so the slot
  and graph conditions read `0 ≤ 0`; with normalised dimensions undefined at rank 0 they would
  involve `0/0`.

Locator: OAI26lib, ThickenedCross/GapData.lean (ChargedData, Ahead) and
ThickenedCross/GraphBundle.lean (warpD, graphBundle, neutral_graphBundle).
*Needs:* 1.3; 2.3; 2.9; 6.3.

### 7.2 Slot and graph comparisons

Statements (i)–(iii) hold on every panel, where calm classes, `χ_n` and tilts are defined in the
same way. In (i)–(iii) and (vi), `A` is a calm class and `n ≥ 1`. Prove:

- (i) For a tilt `T` of scale `r`, `rank T_*A = r²·rank A` (for every class `A`). If `T` is over
  `k`, then `χ_n(T_*A) = χ_{rn}(A)`.
- (ii) `χ_n(A) = Σ_{z<n} χ(D, A|_D(−z))`.
- (iii) If `A|_D` is ready at `t` for `H|_D`, then `χ_n(A(s)) ≤ rank A·χ_n(H^{s+t})` for every `s`.
- (iv) On a board, for `b ≤ t` and all large `n`: for classes `A`, `A′` of bound `b` on `X` with
  `χ(A(t − n)) = χ(A′(t − n))`, `h¹_n(A(t)) = h²(X, A′(t − n))`.
- (v) *Graph comparison.* Let `T` be a tilt of scale `r` on a board, synchronised and over `k`,
  compressing with cost `c`, with the conclusion of (iv) holding for `(b, n, t)` and
  `d′ + #J·c ≤ b`. Let `A₁` to `D₁` and `A₂` to `D₂` be motions of one warp `G` on `J` along `T`,
  with `A₁`, `A₂` of bound `r·d′` and `A₁` a subframe of `m` copies of `A₂`. Then
  `m·h¹_n(D₂(t)) ≤ h¹_n(D₁(t))`.
- (vi) *Slot comparison.* Let `rank A ≥ 1` with `A|_D` ready at `t`, `U` a tilt of scale `R` over
  `k`, and `W`, `V` neutral on `D_n` with classes `(U_*A(w))|_{D_n}` and `(U_*H^{w+t})|_{D_n}`.
  Then `nχ(W) ≤ nχ(V)`.

Route.

- (i) ((EB) used) The square of `T_n` over `T` is cartesian, so
  `(T_*A)|_{D_n} = (T_n)_*(A|_{D_{rn}})` (§2.5), and `χ` and rank behave as in §2.5.
- (ii) follows from the divisor sequences of §0.6 for `D_n = {x^n = 0}`.
- (iii) A ready class is a subframe of `rank A` copies of `H^t` on the integral curve `D` (§2.6).
  Twisting keeps subframes, `χ` decreases under subframes on an integral curve (§0.9(c)), and one
  sums over (ii).
- (iv) `x^n` is a section of `H^n` with zero scheme `D_n`, which gives
  `0 → A(t − n) → A(t) → A(t)|_{D_n} → 0`. Since `A(t)` is acyclic in positive degrees (`t ≥ b`),
  `h¹_n(A(t)) = h²(A(t − n))`. For `n ≥ t + b + C`, with `C` from negative vanishing on the surface
  (§0.5), `H⁰` and `H¹` of `A(t − n)` and of `A′(t − n)` vanish. `H^i = 0` for `i > 2 = dim X`
  (SchemeAndStackFoundations §2.5). So `h²(A(t − n)) = χ(A(t − n)) = χ(A′(t − n)) = h²(A′(t − n))`.
- (v) ((EB) used)
  - `D_i` has bound at most `b` by compression. `T_*(A_i·bonus(G, T))` also has bound at most
    `b`, and after twisting it has the same `χ` as `D_i` (§3.3(i), (v)).
  - (iv), applied to `D_i` and `T_*(A_i·bonus)`, gives
    `h¹_n(D_i(t)) = h²(X, T_*(A_i·bonus)(t − n)) = h²(X, A_i·bonus·H^{r(t−n)})`, by the
    projection formula and `T` over `k`.
  - `A₁·bonus·H^{r(t−n)}` is a subframe of `m` copies of `A₂·bonus·H^{r(t−n)}`, since the bonus
    is neutral. Top cohomology increases under subframes on the surface (§0.9(c)).
- (vi) From (i) and (iii), `χ(W) = χ_{Rn}(A(w)) ≤ rank A·χ(V)`. The ranks are `R²·rank A` and `R²`.

**Checks.**

- (ii) for `A = O` on `ℙ²` with `D` a line and `n = 2` gives `χ(O_{2D}) = 1 + 0 = 1` (§0.6).
- (iii) for `A = H^t` (ready at `t`, since `(H^t)^∨ ⊗ H^t = O` is globally generated; rank 1) is an
  equality, so the inequality is sharp. `A = H^{t−1}` is also ready at `t`, since `y`, `w`
  generate `H|_D`. With `δ` the degree of `H|_D`, each layer loses `δ` in `χ`, and the difference
  is `n·δ`.
- (i) for the absolute Frobenius of a board over a perfect field (`r = p`): the push of `H^t` has
  rank `p²`.

Locator: OAI26lib, UniformRankGap/TiltPush.lean (rank_tcPush, tcD_push, Over.eulerD_push,
Over.euler_push), UniformRankGap/ShoreEuler.lean, UniformRankGap/Shift.lean,
UniformRankGap/MotionCompare.lean, Gerbes/ClassFrame.lean (Subframe.h_top, Subframe.euler_le),
CoherentSheaves/SubframeEuler.lean and CoherentSheaves/CutEuler.lean. The manuscript's counterpart
is OAI26TCD Lemma 5.3(ii) (p. 26), an estimate up to `O(s/R)` where these are exact inequalities.
*Needs:* 7.1; 2.5; 2.6; 3.3; 0.5; 0.6; 0.9; SchemeAndStackFoundations §2.5.

### Examples

- For a board over `𝔽̄_p` with `U = Q^m`, (vi) compares a pushed ready class with the pushed line
  bundle `H^{w+t}` on every thickening: the slot condition of §7.1 holds for the pools of §6.2.

### Dependencies

§7.1 needs §§1.3, 2.3, 2.9 and 6.3; §7.2 needs §§7.1, 2.5, 2.6, 3.3, 0.5, 0.6 and 0.9 and
SchemeAndStackFoundations §2.5.

## Downstream consumers

The roadmaps below are proposed continuations of this one. The sections listed are their intended
inputs; the gap, its detection and the existence of positive-rank twisted bundles are their
subjects, and none of them is supplied here.

- *RankGapsOnThickCrossesPartII* is intended to carry the comparisons on boards to the gap itself,
  using §§1.2–1.4 (panels, tilts, boards), 2.1 and 2.3 (the cochain model), 2.8–2.9 (lifting,
  levels, warps and batches), 4.1–4.2 (regular alphabets), 5.1–5.2 (the threshold and the barrier),
  6.2–6.4 (supply, vacuum, correction), 7.1–7.2 (the comparisons) and Convention (iii).
- *TwistedBundlesAndHermitianPencils* is intended to use Layer 1, §§2.1–2.2, 2.7–2.8 and the
  Conventions.
- *TwistedBundlesAndHermitianPencilsPartII* is intended to use §§1.1–1.2 and Convention (ii).
- *TwistedBundlesAndHermitianPencilsPartIII* is intended to use §§1.1–1.2, 1.4 and Convention (iii).
- *TwistedBundlesAndHermitianPencilsPartIV* is intended to use Layer 1, §§2.1, 2.3, 2.7 and Layer 0.
- *TwistedBundlesAndHermitianPencilsPartV* is intended to use §§1.2, 1.4, 2.3, 2.6, 2.8, 3.1 and
  Layer 0. Its Frobenius on thickenings is §0.8.

A roadmap that cites the general inputs of a section here as "§n Needs" finds them in Layer 0
through the table at the end of the Conventions. Any later roadmap that needs uniform
regularity for an ample line bundle (§0.4), bounds for Frobenius direct images (§3.1) or a cochain
presentation of twisted sheaves (Layer 2) can cite the same sections.

## Scope and ownership

This roadmap owns:

- the general inputs of Layer 0, at the generality stated there. Each names its natural home and
  cites what that home or the pinned libraries already contain;
- flags, panels, tilts and boards, Frobenius tilts and the existence of boards (Layer 1);
- the cochain rings, twisted lines and curvature, `Gerb(X)` and generic lines, twisted bundles with
  charges, classes, direct images, bounds and readiness, the bridge to twisted modules, lifting of
  roots and levels, warps, looms and batches, and the change of point system (Layer 2);
- the uniform bounds on boards, the radicial trade, motions and compression (Layer 3);
- regular alphabets (Layer 4);
- the rank-one threshold and the barrier (Layer 5);
- pools and reservoirs, split evaluation and the supply, shadows and vacuum bases, and the
  correction of rows (Layer 6);
- the comparison conditions and the slot and graph comparisons (Layer 7).

Stated elsewhere and used here, not restated:

- Gerbes, bands, neutralisations and the classification of banded gerbes by `H²`:
  AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20.
- Castelnuovo–Mumford regularity on `ℙⁿ` over a field: AlgebraicModuliForArithmeticGeometry §1.5,
  which §0.4(g) compares with regularity for an ample line bundle.
- Twisted modules of a given weight on `μ_n`-banded gerbes: HeightsRationalPointsAndObstructions
  §2.6a.
- Direct images of quasi-coherent modules, spreading out, universal homeomorphisms and scheme
  Frobenius: SchemeAndStackFoundations §§0.4, 0.9, 0.23 and 0.29.
- Sites and cohomology pull-back, torsors, Godement resolutions on spaces and Grothendieck
  vanishing, quasi-coherent cohomology and Serre vanishing, finite pushforward of étale sheaves,
  Serre duality, and bundles on curves: SchemeAndStackFoundations §§2.1, 2.3, 2.5, 2.6, 2.11, 2.20
  and 3.3.
- The comparison of the étale cohomology of a field with continuous Galois cohomology:
  SchemeAndStackFoundations §2.15. The Brauer group of a field as continuous Galois `H²` with
  coefficients `K^{s×}` is already in Tau Ceti (`TauCeti.brauerCohomologyEquiv`). §2.7(iii)
  composes the two.
- Topological invariance of the étale site: EtaleCohomologyFoundations §F.0.4.

Not in this roadmap:

- *The gap and its route.* Laurent jets, the two lattices of a thick curve, slots and graph
  defects, detection, recovery, the score gap on a board, the push law, frames, letters, compressed
  carriers and bounded exponent are outside this roadmap, which neither states nor uses them. They
  are the subject of the proposed continuation RankGapsOnThickCrossesPartII.
- *Readout through a root of unity.* The passage from cochains of `ℤ/n` to unit cochains, pair
  classes and pointings are outside this roadmap; they are the subject of the proposed
  TwistedBundlesAndHermitianPencils. §2.7 does not use them: it computes classes in the Godement
  complex of `μ_n` (§0.3) and compares with AlgebraicModuliForArithmeticGeometry §4.20.
- *Existence of positive-rank twisted bundles.* Gabber's theorem in cochain form is outside this
  roadmap, which does not use it; it is the subject of the proposed
  TwistedBundlesAndHermitianPencilsPartIV.
- *The manuscript's source bundles.* OAI26TCD Definitions 3.7–3.10 (pp. 20–21) and Lemmas 4.3–4.4
  (pp. 23–24) are not stated here, and nothing here depends on them.
- *Joint inputs on surfaces.* DivisorClassesOnSurfacesOverFiniteFields states an input of the
  manuscript on the manuscript's configuration. This roadmap neither uses it nor supplies it.
  RankTestsAndBlockApproximation shares no object with this roadmap.

*Relation to the manuscript.* This roadmap proves no statement of the manuscript OAI26TCD. The
manuscript works on a cross `H = H₁ + H₂` of two curves, with corner `Spec k[x, y]/(x^d, y^d)`
(Definition 3.5, p. 19). Layer 1 replaces the cross by one ample curve `D = {x = 0}` carrying `2d`
marked points (§1.2 names the manuscript's definition), and the name keeps the manuscript's word
(Convention (iv)). Where a section names a manuscript counterpart (§§5.1–5.2, 6.2, 6.4 and 7.2), the
counterpart plays the same part in the manuscript's argument, but its hypotheses and conclusion
differ, and neither is deduced from the other here.

*Provenance.* OAI26lib, a formal library that is machine-written and not refereed, contains Lean
forms of most definitions and statements of Layers 1–7. Each section's Locator line names the file
and the declarations. Its proofs are not relied on: every section here carries its own route. Two
differences of form matter.

- OAI26lib assumes the facts of Convention (iii) as a class on schemes (EtIntegralBC and
  StrictIntegral, in NumberTheory/Transcendence/Deep/Et/LocalSpec.lean under lean/OAI). Here they
  are theorems (§0.2).
- OAI26lib states its cochain rings, as here, over all geometric points (Gerbes/Rings.lean), and
  assumes the finite stalk formula only at geometric points with algebraically closed field
  (EtIntegralBC). Here the indexing points have algebraically closed fields (§0.3), so that the
  lifts of §0.2 exist. The model with one geometric point over each point (§2.10) is a comparison,
  not the definition, because pull-back along a morphism has no canonical form there.

## Exact supplier contracts

### From Mathlib

- `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`: `AlgebraicGeometry.Scheme.Hom.finrank`
  (the rank at a point of the target of a finite flat morphism); used in 0.1, 0.8 and 1.3.
- `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsFinite` and
  `AlgebraicGeometry.UniversallyInjective`; used in 1.2 and 1.3.
  `Mathlib/AlgebraicGeometry/Morphisms/UniversallyInjective.lean`:
  `AlgebraicGeometry.universallyInjective_eq_diagonal` (a morphism is universally injective iff its
  diagonal is surjective); used in 0.7.
- `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`: `AlgebraicGeometry.Scheme.pointSmallEtale`
  (a morphism from the spectrum of a separably closed field is a point of the small étale site);
  used in 0.2 and 0.3.
- `Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean`:
  `CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction` (the stalk functor of a
  point is left adjoint to its skyscraper functor);
  `Mathlib/CategoryTheory/Sites/Point/Conservative.lean`:
  `CategoryTheory.GrothendieckTopology.HasEnoughPoints`; used in 0.3.
- `CategoryTheory.Sheaf.H`, the cohomology of an abelian sheaf on a site; Convention (i).
- `Mathlib/Algebra/Category/ModuleCat/Sheaf/Generators.lean`: `SheafOfModules.GeneratingSections`
  (a family of global sections whose map from the free sheaf is an epimorphism; its existence is
  global generation); used in 0.4(b).
- `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean`: `AlgebraicGeometry.Scheme.Modules.pullback` and
  `AlgebraicGeometry.Scheme.Modules.pushforward` (inverse and direct image of `O_X`-modules); used
  in 0.4(d) and 0.4(e).
- `Matrix`, `Matrix.kronecker` and `Matrix.rank`; used in 2.3 and 5.1.

### From Tau Ceti

- `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean`:
  `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (for `f` affine and `M`
  quasi-coherent, `H^n(Y, f_*M) ≅ H^n(X, M)`) and
  `AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom` (the same for Euler
  characteristics over a field); used in 0.1.
- `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`:
  `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso` (`f_*F ⊗ E ≅ f_*(F ⊗ f^*E)` for `E`
  finite locally free on the target); used in 0.1.
- `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`:
  `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom` (base change
  of the direct image along a cartesian square with `f` affine); used in 0.1.
- `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean`:
  `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward` (for `f` finite, flat and
  locally of finite presentation, `f_*` keeps finite local freeness) and
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply` (the rank of
  `f_*O_X` is `AlgebraicGeometry.Scheme.Hom.finrank`); used in 0.1.
- `TauCeti/RingTheory/Henselian/Strict.lean`: `TauCeti.IsStrictlyHenselianLocalRing`; used in 0.2.
- `TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean`: `CategoryTheory.NatTrans.resolution`
  and `CategoryTheory.NatTrans.quasiIso_toResolution_app` (the resolution built from a
  monomorphism into an endofunctor, and its augmentation is a quasi-isomorphism); used in 0.3.
- `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean`:
  `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint` (the geometric point over a separable
  closure of the residue field of a point); used in 0.3 and 2.10.
- `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`:
  `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`; used in 0.4 and 1.2.
  `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean`:
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`
  (Serre vanishing for an ample line bundle over a noetherian ring); used in 0.4.
- `TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean`:
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le` (on a
  scheme with affine diagonal covered by `m` affine opens, quasi-coherent cohomology vanishes in
  degrees at least `m`); used in 0.4.
- `TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean`:
  `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`;
  `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean`:
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`; used
  in 0.6.
- `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`: `TauCeti.AlgebraicGeometry.InvertibleSheaf`;
  used in 0.4, 1.1 and Convention (ii).
- `TauCeti/AlgebraicGeometry/LineBundle/Power.lean`:
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorZPow` (integer tensor powers `L^n`, `n ∈ ℤ`, of a
  line bundle); `TauCeti/AlgebraicGeometry/LineBundle/Pullback.lean`:
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullback` (pull-back of line bundles); used in 0.4.
- `TauCeti/AlgebraicGeometry/VectorBundle/FiniteLocallyFree.lean`:
  `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree` (locally free and of finite presentation);
  `TauCeti/AlgebraicGeometry/VectorBundle/Dual/Basic.lean`:
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.dual` (the dual `Hom(E, O_X)` of a finite
  locally free sheaf, the internal Hom into `O_X`); used in 0.4.
- `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean`:
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; Convention (i), 0.4 and 0.9.
- `TauCeti/Algebra/CrossedProduct/Comparison.lean`: `TauCeti.brauerCohomologyEquiv` (for a field
  `K`, an additive isomorphism from Mathlib's `BrauerGroup K` to Mathlib's continuous `H²` of
  `Gal(K^s/K)` with coefficients `K^{s×}`, sending the class of a crossed product to the inflated
  class of its cocycle); used in 2.7(iii).
- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`
  (over a field, a matrix with finite row and column types has rank at most `p` iff all its
  `(p + 1) × (p + 1)` minors vanish); used in 5.1.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.4: direct images of quasi-coherent modules along quasi-compact quasi-separated morphisms are
  quasi-coherent; used in 0.1.
- §0.9: noetherian approximation and spreading out of properties of finite presentation; used in
  1.4(ii).
- §0.23: universal homeomorphisms are surjective, universally closed and universally injective;
  used in 0.7.
- §0.29: absolute and relative Frobenius, the rank of the relative Frobenius of a smooth morphism of
  relative dimension `n` (`finrank_relativeFrobenius_of_smoothOfRelativeDimension`) and the
  absolute Frobenius as a universal homeomorphism (`isUniversalHomeomorphism_frobenius`); used in
  0.8 and 1.4.
- §2.1: pull-back of cohomology along morphisms of sites, the small étale site; used in 0.2 and
  0.3.
- §2.3: torsors under a sheaf of groups and their classes; used in 2.7.
- §2.5: the Godement resolution of a sheaf on a topological space computes its cohomology
  (`quasiIso_toGodementResolution_app`, `sheafH_iso_godement`), and Grothendieck vanishing on
  noetherian spaces (`noetherianSpace_vanishing`); used in 0.3, 0.9 and 7.2.
- §2.6: quasi-coherent cohomology, Serre vanishing for an ample line bundle and finiteness of the
  cohomology of coherent modules on proper schemes over a noetherian ring; used in 0.4, 0.6 and 6.2.
- §2.11: for `f` finite, `f_*` is exact on abelian sheaves on the small étale sites with
  `R^q f_* = 0` for `q > 0`, and for `f` integral it commutes with every base change
  (`finite_pushforward_exact`); used in 0.2.
- §2.15: for a field `K` with separable closure `K^s`, abelian sheaves on `(Spec K)_ét` are discrete
  `G_K`-modules through the stalk at `Spec K^s`, and `H^q((Spec K)_ét, F)` is the continuous
  cohomology of `G_K` with coefficients in that module (`etale_galois_comparison`); used in
  2.7(iii).
- §2.20: Serre duality on Cohen–Macaulay proper schemes over a field (`cm_serre_duality`); used in
  0.5.
- §3.3: degrees and Riemann–Roch for vector bundles on curves; used in 0.9.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §1.5: Castelnuovo–Mumford regularity on `ℙⁿ` over a field (`cmRegularity`); used in 0.4(g).
- §4.1: gerbes; used in 0.10 and 2.7.
- §4.2: bandings by an abelian sheaf; used in 0.10 and 2.7.
- §4.3: neutralisations; used in 2.7.
- §4.20: the class in `H²` of a banded gerbe, on arbitrary sites; used in 2.7.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §F.0.4: a universal homeomorphism induces an equivalence of small étale sites, which transports
  sheaves and keeps étale cohomology; used in 0.2 and 2.8.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §2.6a: twisted modules of weight `i` on a `μ_n`-banded fppf gerbe over a noetherian scheme, with
  pull-back, tensor products (weights add) and duals (weights negate); used in 0.10 and 2.7.

## References

- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition; not peer reviewed. Cited by printed statement
  numbers and pages.
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, at commit 25d68c0; machine-written and not refereed, cited by file
  and declaration name. File names in the Locator lines are relative to the folder
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD.
- [StacksEtale] The Stacks project authors, *The Stacks project*, chapter Étale Cohomology; cited
  by tag.
- [LIE08] M. Lieblich, *Twisted sheaves and the period-index problem*, Compos. Math. 144 (2008),
  no. 1, 1–31; cited with the numbering of arXiv math/0511244v4.
- [Nit05] N. Nitsure, *Construction of Hilbert and Quot schemes*, arXiv math/0504590v1 (2005);
  cited by statement number and page.
