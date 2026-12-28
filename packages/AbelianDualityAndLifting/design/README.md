# Roadmap: abelian duality and lifting, part I: duality, isogenies, Frobenius and biextensions of abelian schemes

**Summary.** The result this roadmap serves is the Birch–Swinnerton-Dyer theorem over global function
fields: for every abelian variety `A` over a global function field `K`, the group `Ш(A/K)` is finite,
the order of `L(A, s)` at `s = 1` is the rank of `A(K)` and the leading coefficient is the one Birch and
Swinnerton-Dyer predict, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One
of those inputs, that the formula follows once one primary part of `Ш(A/K)` is finite, is to be derived
through the planned AbelianDualityAndLiftingPartII and the later roadmaps of the same family, among
them the planned FunctionFieldLeadingTerms roadmaps that write its route; this part gives them the
duality theory of abelian varieties and abelian schemes in the form that route takes. Over an arbitrary
base scheme `S` it builds commutative groups given by their points, line-bundle classes on fibre
products read as pairings, dual pairs, adjoint pairs and tangent modules through dual numbers; over a
field, isogenies and the dual; over a base of characteristic `p`, Frobenius and Verschiebung; and
biextensions of commutative groups by the multiplicative group `𝔾_m`.

The headline theorems are these.

- *The dual.* For every abelian variety `A` over a field `k` there are an abelian variety `D` and a class
  `P` on `A × D` such that `D` represents the algebraically trivial line bundles on `A` trivialised at
  the origin, with universal class `P`; then `A` is dual to `D` by the transposed class,
  `dim D = dim A`, every line class `L` on `A` has a homomorphism `f : A → D` with
  `P(x, f y) = (x + y)^*L − x^*L − y^*L` for all points `x`, `y`, every biadditive class on `A × B`, `B`
  an abelian variety, is `(1 × g)^*P` for exactly one homomorphism `g : B → D`, and duality by a
  biadditive class descends along every field extension. Moreover `h¹(A, O_A) = dim A`.
- *Openness of duality.* For abelian schemes `A`, `D` over a scheme `S` and a biadditive class `P` on
  `A ×_S D`, the points `s` at which `P_s` makes `D_s` dual to `A_s` form an open and closed subset of
  `S`, over which every base change of `(A, D, P)` is a dual pair.
- *Frobenius and Verschiebung.* If `p = 0` on `S`, `A` and `D` are abelian schemes, `P` is a biadditive
  class on `A ×_S D` and `a`, `d` are the base changes along the `n`-fold Frobenius of `S`, then
  `(1 × V_d)^*P = (F_a × 1)^*P′`, `P′` the base-changed class, and on an abelian scheme of relative
  dimension `g` the Verschiebung is an isogeny of degree `p^(ng)`.
- *Extension criteria.* If `B` is a biextension of `(A, D)` by `𝔾_m` whose class makes `(A, D)` a dual
  pair and `n ≠ 0`, then a point `y` of `D` lies in `n·D(S)` as soon as the inclusion `A[n] → A` lifts to
  the row extension at `y` of the transposed biextension, and every character `c` of `A[n]` is the
  restriction of a homomorphism `A → E` over multiplication by `n`, `E` the row extension at a point `y`
  with `n·y = 0` that vanishes only for `c = 0`.

It rests on AbelianSchemesAndArithmeticModuli, which supplies the dual abelian scheme with its Poincaré
bundle, the Mumford map, isogenies, Cartier-dual kernels and extensions by tori, and receives five
sections from this roadmap; on DivisorClassesOnSurfacesOverFiniteFieldsPartII, which supplies the
representing predicate, the representability of Picard varieties and their tangent spaces; on
JacobianChallenge for the dual abelian variety, the cube and multiplication over a field; and on
ShimuraCompactifications and HodgeTateAndCanonicalSubgroups for Frobenius and Verschiebung of group
schemes and of abelian schemes.

Layer 1 below sets up groups over a base, pairings, rows, faithful pairings, adjoint pairs and tangent
modules, and computes `h¹(A, O_A)`. Layer 2 gathers the isogeny theorems, proving the new ones and citing
the others from their owners, and proves the theorems on the dual over a field. Layer 3 passes to a base:
Frobenius and Verschiebung, biextensions by `𝔾_m` with the two extension criteria, and the openness of
duality.

## Conventions

- **Schemes and universes.** All schemes lie in one universe, rings in the matching type. The formal
  library OAI26lib works in universe `0` with rings in `Type`, so a statement proved there is the case
  of that universe.
- **Groups over a base.** For a scheme `S`, a *commutative group over `S`* is a commutative group object
  `G` of Mathlib's `CategoryTheory.Over` `S` (`CategoryTheory.GrpObj` with `CategoryTheory.IsCommMonObj`)
  whose structure morphism is separated and of finite type; homomorphisms are the morphisms of group
  objects (`CategoryTheory.IsMonHom`). For an `S`-scheme `s : X → S`, a *section of `G` over `s`* is a
  morphism from `(X, s)` to `G` in `Over S`; the sections over `s` form an abelian group under the
  group law of `G`, written additively, and pull back along every morphism `X′ → X` over `S`. The
  sections over `id_S` are the `S`-points, and for a ring `R` and an `R`-point `s : Spec R → S` the
  sections over `s` are the points of `G` over `s`. A morphism of group objects is the same as a family
  of additive maps on sections natural in `X` (AbelianSchemesAndArithmeticModuli §A0.1, the points
  API). For an integer `n`, `[n]` is multiplication by `n` and `G[n]` its kernel. A *Cartesian arrow*
  `G′ → G` along `u : T → S` is a homomorphism over `u` that identifies `G′` with `G ×_S T`.
- **Abelian schemes.** `G` is *good* when its structure morphism is smooth with geometrically connected
  fibres. An *abelian scheme* is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` of
  AbelianSchemesAndArithmeticModuli §A0.1 (proper, smooth, with geometrically connected fibres), which
  is commutative (AbelianSchemesAndArithmeticModuli §A1.2 (2)). A morphism `X → S` is *projective* in
  the sense of DivisorClassesOnSurfacesOverFiniteFields §10.1 when, for some finite set `I` and some
  `g : X → Proj ℤ[x_i : i ∈ I]`, the morphism `X → S × Proj ℤ[x_i : i ∈ I]` with components the
  structure morphism and `g` is a closed immersion. The abelian schemes of the formal library, which it
  calls abelian varieties over `S`, are the good projective commutative groups over `S`; they are the
  projective abelian schemes (§1.1 (a)). Over a field `k` an abelian scheme is the same as Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianVariety` (AbelianSchemesAndArithmeticModuli §A0.1, the field
  equivalence), and every one is projective (JacobianChallenge §E.2).
- **Line classes and pairings.** `Pic X` is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass` of
  `X`, written additively, with pullback `f^*` (`TauCeti.AlgebraicGeometry.LineBundleClass.pullback`).
  For a class `P` on `G ×_S H` and sections `x` of `G`, `y` of `H` over the same `s : X → S`, `P(x, y)`
  is the pullback of `P` along `(x, y) : X → G ×_S H`, a class in `Pic X`.
- **Cohomology and dimensions.** `H¹(X, O_X)` is Tau Ceti's
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` and `h¹(X, O_X)` its dimension over the base
  field, read as `0` when infinite, as in DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1. For a
  commutative group `G` over a field `k` and a point `x` of `G`, `rdim_x(G)` is the relative dimension
  of `G → Spec k` at `x`, the least Krull dimension of an open neighbourhood of `x`; `dim G` is the
  dimension over `k` of the Lie algebra `Lie(G)` of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1.
  For an abelian variety this is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety.dim`, by
  `TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`.
- **Frobenius.** `p` is a prime and `S` a scheme with `p = 0` in `Γ(S, O_S)`; `F_S^n` is the `n`-fold
  absolute Frobenius of `S` (Tau Ceti `AlgebraicGeometry.Scheme.iterateFrobenius`). A Cartesian arrow
  `c : H → G` along `F_S^n` exhibits `H` as the `n`-th Frobenius twist of `G`; the *relative Frobenius*
  `F_c : G → H` is the homomorphism whose composite with `c` is the `n`-fold absolute Frobenius of `G`.
  Its scheme morphism is the iterated relative Frobenius of `G → S` (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.iterateRelativeFrobenius`), a homomorphism of group schemes (Tau Ceti
  `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`).
- **Signs.** Four conventions are fixed, each pinned by a computed Check where it is used. (i) The
  Mumford map `φ_L` of AbelianSchemesAndArithmeticModuli §A2.3 has `(1 × φ_L)^*P` equal to
  `m^*L − p₁^*L − p₂^*L + π^*e^*L`, so over a field `P(x, φ_L y) = (x + y)^*L − x^*L − y^*L`; on an
  elliptic curve `φ_(O(0))(a) = O([−a] − [0])` (§2.4). (ii) The Cartier-dual kernel of a dual isogeny is
  read by the convention of AbelianSchemesAndArithmeticModuli §A3.5: a line bundle `M` descended along
  `f` has sections the functions `F` with `F(v + h) = β([M])(h)·F(v)` (§3.5 and Addition 3).
  (iii) The extension `E_y` of an abelian scheme `A` by `𝔾_m` attached to `y ∈ A^∨(S)` is the one of
  AbelianSchemesAndArithmeticModuli §A7.2, whose functions of weight one under `𝔾_m` are the sections
  of the line bundle of `y` (Addition 5). (iv) `𝔾_m` acts on the frames of a line by scaling, so the
  frames of the line of `y` form `E_(−y)` (§3.6).
- **Statuses.** Each section records its status. *T1*: the route written is complete from Mathlib, the
  pinned Tau Ceti, the cited sections of other roadmaps (with the sections this roadmap adds to them)
  and earlier sections; it proves the statement for Tau Ceti's line classes and cohomology, and reaches
  the formal library's statement, made for that library's own objects, only through the
  identifications described in DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 and, for
  biextensions, the dictionary of §3.6 (a), which no section here asserts. *T2*: the statement is exact
  and the route is the library's. "Proved in the collection's Lean development" means that OAI26lib
  has a declaration with a closed term; class arguments are named, and the section on provenance
  below gives the locators.
- **Instance arguments.** Three statements enter the formal library as class arguments. (Rig): for
  every locally Noetherian `S` and every abelian scheme `A → S`, the map `Γ(S, O_S) → Γ(A, O_A)` is
  bijective; it holds over every base, after any base change, by AbelianSchemesAndArithmeticModuli
  §A0.3 (1), the abelian-scheme case of AlgebraicModuliForArithmeticGeometry §7.2
  (`universal_functions`). (Pic) is the representability statement of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 and (Tan) the tangent statement of its §2.4.
- **Numbering.** Sections are numbered consecutively across the layers: Layer 1 holds §§1.1–1.2,
  Layer 2 §§2.3–2.4 and Layer 3 §§3.5–3.7. Clause letters and the labels in parentheses of §§2.3, 2.4
  and 3.6 (e) name the clauses. The general statements this roadmap writes into its suppliers keep the
  labels Addition 1 to Addition 8; §1.1 lists where each one stands.

## Layer 1: Groups over a base, pairings and `h¹`

### 1.1 Groups over a base, pairings, rows, adjoint pairs and tangent modules

Throughout, `S` is a scheme and groups are commutative groups over `S` (Conventions).

(a) *Groups over a base.* Prove (a1) and (a3); (a2) is cited:

- (a1) for a commutative group `G` over a field `k`, `G` is good and projective exactly when its
  structure morphism is proper and geometrically integral, so the good projective groups over `k` are
  Tau Ceti's abelian varieties, the abelian varieties of DivisorClassesOnSurfacesOverFiniteFields §10.4;
- (a2) (coverage) for every field `k` and every group object `X` of `Over Spec k`, commutativity not
  assumed, whose structure morphism is proper and geometrically integral, `X` with its group law is an
  abelian variety over `k`: it is commutative, smooth and projective. Cited: Tau Ceti's carrier is such a
  group object (`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, with group object `X`
  itself), commutative (`TauCeti.AlgebraicGeometry.AbelianVariety.isCommMonObj`) and smooth
  (`TauCeti.AlgebraicGeometry.AbelianVariety.smooth`), and projective by JacobianChallenge §E.2;
- (a3) a good projective commutative group over `S` is an abelian scheme, and an abelian scheme whose
  structure morphism is projective is a good projective commutative group. The projective abelian
  schemes are thus the abelian schemes of the formal library; projectivity of every abelian scheme over
  a general base is not asserted (AbelianSchemesAndArithmeticModuli §A2.1 asserts it nowhere).

Route. (a1) A closed immersion into a projective space over `k` is proper, so a projective `G` is
proper; a smooth scheme over `k` with geometrically connected fibres and a rational point (the origin)
is geometrically integral (Tau Ceti `TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`).
Conversely an abelian variety is smooth with geometrically connected fibre (AbelianSchemesAndArithmeticModuli
§A0.1, the field equivalence) and projective (JacobianChallenge §E.2). (a3) A closed immersion into
`S × ℙ^N` is proper, and the remaining conditions are those of AbelianSchemesAndArithmeticModuli §A0.1.

(b) *Pairings.* A *pairing* of `G` with `H` is a class `P ∈ Pic(G ×_S H)`. Its values `P(x, y)` are
defined in the Conventions; `(f × g)^*P` is its pullback along homomorphisms `f`, `g`; `P^t ∈ Pic(H ×_S G)`
is its pullback along the exchange of factors; and for Cartesian arrows `G_T → G`, `H_T → H` along
`u : T → S`, `P_T` is its pullback to `G_T ×_T H_T`. `P` is *biadditive* if `P(x + x′, y) = P(x, y) + P(x′, y)`
and `P(x, y + y′) = P(x, y) + P(x, y′)` for all sections over all `X → S`. Over a field `k`, `A` and `D`
are *in duality by `P`* if `A` and `D` are abelian varieties and `D` is dual to `A` with Poincaré class
`P` in the sense of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b): `D` represents `(A, 0)` with
family `P`. A *dual pair* `(A, D, P)` over `S` consists of abelian schemes `A`, `D` and a biadditive `P`
such that for every field `K`, every `u : Spec K → S` and all Cartesian arrows `A_K → A`, `D_K → D`
along `u`, `A_K` and `D_K` are in duality by `P_K`. The condition is on fibres only: it does not say that
`D` represents a functor over `S` (for that, see the comparison of §2.4). A dual pair of projective
abelian schemes is a dual pair in the formal library's sense.

(c) *Rows.* Prove: `P` is determined by its values, for `P` is the value at the two projections of
`G ×_S H`; the values are natural in `X`, additive in `P`, and commute with pullback, exchange and base
change. For an `S`-point `y` of `D` the *row* of `y` is the class `P(id_A, y) ∈ Pic A`, the pullback of `P`
along `a ↦ (a, y)`; `x^*(row y) = P(x, y)` for every section `x` of `A`, and rows commute with base
change and pullback. For biadditive `P`: `y ↦ row y` is additive, `P(0, y) = 0 = P(x, 0)`, and
`P(nx, y) = n·P(x, y) = P(x, ny)` for every integer `n`; `P^t`, `(f × g)^*P` and `P_T` are biadditive.

(d) *Same row and faithfulness.* Sections `y`, `z` of `D` over `u : T → S` have the *same row* if
`P(x, t^*y) = P(x, t^*z)` for every morphism `t : X → T` and every section `x` of `A` over `u ∘ t`. `P` is
*faithful* if, for every `T` and `u`, sections with the same row are equal. Prove: a faithful `P` has
injective rows; faithfulness is preserved by base change and by pullback along a homomorphism
`i : D′ → D` whose scheme morphism is a monomorphism.

(e) *Adjoint pairs.* For `P` on `A × D`, `Q` on `B × E`, `f : A → B` and `g : E → D`, `(f, g)` is an
*adjoint pair* if `P(x, g y) = Q(f x, y)` for all sections `x` of `A` and `y` of `E` over the same
`X → S`, equivalently `(1 × g)^*P = (f × 1)^*Q` in `Pic(A ×_S E)`. Prove: adjoint pairs compose and
commute with base change; `([n], [n])` is an adjoint pair of `P` with itself for biadditive `P` and every
integer `n`; if `P` is biadditive and `j : H → E` is a kernel of `g`, then `(f × j)^*Q = 0`; if `P` is
faithful, two homomorphisms into `D` with the same pairings are equal, so `g` is determined by `f`. For
abelian schemes `A`, `B` over `S` with their Poincaré classes on `A × A^∨` and `B × B^∨`
(AbelianSchemesAndArithmeticModuli §A2.2), the dual homomorphism `f^∨ : B^∨ → A^∨` is the unique `g`
adjoint to `f`; this last clause is argued here and is not in the formal library. Route for the last
clause: `f^∨` is pullback of rigidified line bundles along `f`, the
classifying map of `(f × 1)^*Q`, so `(1 × f^∨)^*P = (f × 1)^*Q`; uniqueness holds because two line
bundles on `A_T` rigidified along zero with the same class in `Pic(A_T)` are isomorphic as rigidified
bundles, by rescaling with a unit of `T` (AbelianSchemesAndArithmeticModuli §A0.3 (1)), so the
Poincaré class is faithful.

(f) *Representing classes.* Over a field `k`, let `D` represent `(A, 0)` with family `P`
(DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b)). Prove: `P` is faithful; `P(0, y) = 0 = P(x, 0)`;
`P` is additive in its second variable; for a geometrically connected commutative group `B` over `k`
and a biadditive `Q` on `A × B` there is exactly one homomorphism `g : B → D` with `(1 × g)^*P = Q`;
representing is preserved by every field extension; for a commutative group `D′` over `k` and a
homomorphism `i : D′ → D`, `(1 × i)^*P` represents `(A, 0)` exactly when `i` is an isomorphism. In
particular duality by `P` is faithful. Over a field a good group has relative dimension `dim G` at every
point. Route: DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c) (i) for faithfulness (sections
with the same row have the same image in `Pic⁰_0(T)`), (ii) for the homomorphism `g` (a biadditive `Q`
is neutral, based and primitive: its restriction to `A × {b}` over an algebraically closed field is
primitive, hence translation invariant, so it lies in the kernel of `L ↦ φ_L`, which is `Pic⁰`
(AbelianSchemesAndArithmeticModuli §A2.10), and is joined to `0` by the Poincaré family over the
connected dual), (iv) for the isomorphism criterion and (v) for field extensions; the relative dimension of a smooth group over `k` is constant
on the connected `G`, equal to `dim_k Lie(G)` at the origin (DivisorClassesOnSurfacesOverFiniteFieldsPartII
§1.1, Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`).

(g) *Tangent modules.* For `G` over `S`, a ring `R` and an `R`-point `s` of `S`, let `s_ε` be `s` composed
with `Spec R[ε] → Spec R`, `R[ε]` the dual numbers (Mathlib `DualNumber`). The *tangent module*
`Tan(G, s)` is the kernel of the reduction `G(s_ε) → G(s)`. Prove: `Tan(G, s)` is an `R`-module under the
group law, `a ∈ R` acting through `ε ↦ aε`; a ring map `R → R′` induces a semilinear map, a homomorphism
`f` an `R`-linear map, additively in `f` and functorially; a Cartesian arrow induces an `R`-linear
isomorphism; two elements are equal as soon as their images over every localisation of `R` at a prime
are. `Tan(G, s)` is, `R`-linearly, the tangent space of FunctorOfPoints §5.1 of the functor of points of
`G ×_S Spec R` at its zero point (Tau Ceti `TauCeti.FunctorOfPoints.tangentSpace`), and for `R` a field it is
the Lie algebra of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; for `R` local this is the
comparison with the formal library's tangent module at the origin. Route: the module structure with
addition the group law, its functoriality, the identification with `Hom_R(s^*ω_G, R)` and base change are
Addition 8 (SchemeAndStackFoundations §3.15, which this roadmap adds); the comparison with FunctorOfPoints
§5.1 holds because both are the elements of `G(s_ε)` over the zero point, the addition of FunctorOfPoints
§5.1 being computed through `R[ε₁, ε₂] → R[ε]` exactly as the group law is in Addition 8; locality is
that of `Hom_R(s^*ω_G, R)`.

*The additions.* The general statements that the sections of this roadmap use and that belong to its
suppliers are written out under the supplier contracts below, each as a section at the end of a layer of
its supplier:

- Addition 1: AbelianSchemesAndArithmeticModuli §A1.10, the isomorphism locus of a homomorphism of
  abelian schemes is open, and closed;
- Addition 2: AbelianSchemesAndArithmeticModuli §A2.11, the duality locus of a biadditive class is
  open, and closed;
- Addition 3 (i): AbelianSchemesAndArithmeticModuli §A3.14, line bundles with trivial pullback along an
  isogeny are its characters; Addition 3 (ii) is HodgeTateAndCanonicalSubgroups §0.27, cited, with its
  `n`-fold instance stated as §3.5 (d);
- Addition 4: ShimuraCompactifications §6.19, iterated Frobenius and Verschiebung;
- Addition 5: AbelianSchemesAndArithmeticModuli §A7.10, the boundary form of `A^∨[n]` and the
  splitting of extensions by `𝔾_m`;
- Addition 6: GroupSchemesOverABase §5.6, multiplication by an invertible integer is étale;
- Addition 7: AbelianSchemesAndArithmeticModuli §A2.12, biextensions by `𝔾_m`;
- Addition 8: SchemeAndStackFoundations §3.15, tangent modules of a group scheme over a base.

The formal library's commutative groups over `S` are functors of points with a group law natural in ring
maps; it compares them with commutative group objects of `Over S`, and over a field it shows that its
abelian varieties are those whose structure morphism is proper and geometrically integral. It has no
comparison of its abelian schemes over a general base with those of AbelianSchemesAndArithmeticModuli
§A0.1; (a3) is that comparison, argued here.

Status. T1 for the definitions, and for (a2) through JacobianChallenge §E.2; (a2) and (c)–(g) are proved
in the collection's Lean development with no class argument, except the last clause of (e), the
identification of the adjoint with the dual homomorphism of AbelianSchemesAndArithmeticModuli §A2.2,
which is T1 by the route written there, through the classifying property of the Poincaré class, and is
not in the formal library; Additions 1–8 are T1.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2; DivisorClassesOnSurfacesOverFiniteFields
§§10.1 and 10.4; AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10; JacobianChallenge §E.2;
FunctorOfPoints §§4.4 and 5.1; SchemeAndStackFoundations Layer 3 (its section on tangent modules
of a group scheme over a base, which this roadmap adds); Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.AlgebraicGeometry.AbelianVariety`,
`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`,
`TauCeti.AlgebraicGeometry.AbelianVariety.isCommMonObj`, `TauCeti.AlgebraicGeometry.AbelianVariety.smooth`,
`TauCeti.AlgebraicGeometry.LineBundleClass`, `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`,
`TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`,
`TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`, `TauCeti.FunctorOfPoints.tangentSpace`;
Mathlib `CategoryTheory.Over`, `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`,
`CategoryTheory.IsMonHom`, `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`,
`DualNumber`.

**Checks.**

- *Empty base.* For `S` empty every pairing is `0` and every triple of abelian schemes with a pairing is a
  dual pair, there being no field point.
- *Zero group.* For `G = S`, `Tan(G, s) = 0`; every biadditive pairing of `S` with `H` is `0`, since every
  section of `S` is `0` and `P(0, y) = 0`, while a pairing need not be (for `G = H = S` a pairing is a class
  in `Pic S`); and `(S, S, 0)` is a dual pair: its fibres are `Spec K`, dual to itself with `P = 0`
  (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2, Checks).
- *Biadditivity is not automatic.* On `E × E`, `E` an elliptic curve with origin `0`, the class
  `P = pr₁^*O(0)` has `P(x, y) = x^*O(0)`, so `P(id_E, 0) = O(0) ≠ 0`: `P(x, 0) = 0` fails and `P` is not
  biadditive.
- *Faithfulness is not automatic.* `P = 0` on `E × E` is biadditive but every row is `0`, so a point
  `y ≠ 0` and `0` have the same row: `P` is not faithful, and `E`, `E` are not in duality by `0`.
- *Direction of the scalar action.* For `G = 𝔾_m` over `Spec R`, `Tan(G, s) = {1 + bε}` with
  `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`, and `a ∈ R` sends `1 + bε` to `1 + abε`: the action multiplies `b` by
  `a`, not by `a⁻¹`, so `Tan(𝔾_m, s) ≅ R`.
- *Tangent modules see nilpotents.* For `G = μ_p` over an `𝔽_p`-algebra `R`, `(1 + bε)^p = 1` for every
  `b`, so `Tan(μ_p, s) = R` although `μ_p` has a single point over every field.
- *Adjoint pairs and kernels.* With `D = E` and `P` the Poincaré class transported along the positive
  self-duality, `([2], [2])` is adjoint, both sides being `2P`, and for the kernel `j : E[2] → E` of
  `g = [2]`, `([2] × j)^*P = (1 × 2j)^*P = 0`, as (e) asserts.
- *The isomorphism criterion of (f).* For `i = [2] : E → E`, `(1 × [2])^*P = 2P` does not represent
  `(E, 0)`: the morphism it classifies is `[2]`, which is not injective on `E[2]`.

### 1.2 `h¹(A, O_A)` and the dimension

Prove, for every field `k`, every abelian variety `A` over `k` and every point `x` of `A`:

- (a) (upper bound) `h¹(A, O_A) ≤ rdim_x(A)`;
- (b) (lower bound) `rdim_x(A) ≤ h¹(A, O_A)`.

So `h¹(A, O_A) = dim A`.

Route. By DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3, applied to `A`, which is projective, smooth
and geometrically connected (§1.1 (a1)), the identity component `D` of the Picard scheme of `A` represents
`(A, 0)`; by DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4, `Lie(D) ≅ H¹(A, O_A)`; `D` is the dual
abelian variety (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c) (iv) with
AbelianSchemesAndArithmeticModuli §A2.2 over a field), smooth of dimension `dim A`
(AbelianSchemesAndArithmeticModuli §A2.1 (2)); so `h¹(A, O_A) = dim_k Lie(D) = dim D = dim A`, and
`rdim_x(A) = dim A` at every point (§1.1 (f)). AbelianSchemesAndArithmeticModuli §A4.4 states more, the
exterior structure of all `R^iπ_*O_A`.

Status. T1; (a) is proved in the collection's Lean development given (Rig), and (b) given (Tan) and the
class of §2.4.

*Needs:* §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4;
AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2.

**Checks.**

- `A = Spec k`: `h¹ = 0 = rdim`.
- `A` an elliptic curve: both sides are `1`.
- `A = E₁ × E₂`: both sides are `2`, by coherent Künneth.
- *Smoothness is needed for (a).* For the proper geometrically connected commutative group `G = E × α_p`
  over a field of characteristic `p`, Künneth gives `h¹(G, O) = h¹(E, O)·h⁰(α_p, O) + h⁰(E, O)·h¹(α_p, O)
  = 1·p + 1·0 = p`, while `rdim_x(G) = 1`: the upper bound fails for this non-smooth group.
- *Properness is needed for (b).* For `𝔾_a`, affine, `h¹ = 0 < 1 = rdim`.

### Examples

The zero group; elliptic curves and products of two of them; `𝔾_m` and `μ_p` for tangent modules; the
non-smooth proper group `E × α_p` against the bound of §1.2 (a).

### Dependencies

§1.1 uses DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2, DivisorClassesOnSurfacesOverFiniteFields
§§10.1 and 10.4, AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10, JacobianChallenge §E.2,
FunctorOfPoints §§4.4 and 5.1, and SchemeAndStackFoundations Layer 3 (its section on tangent modules,
which this roadmap adds). §1.2 uses §1.1, DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4
and AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2.

## Layer 2: Isogenies and duality over a field

### 2.3 Isogenies

A homomorphism `f : G → H` of commutative groups is an *isogeny* if its scheme morphism is finite, flat and
surjective; over a field its *degree* is the rank of `f` at the origin of `H` (Mathlib
`AlgebraicGeometry.Scheme.Hom.finrank`). For abelian varieties this is Tau Ceti's
`TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny`, finite and surjective, flatness being automatic
(clause (flat)); for abelian schemes it is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny`.

The isogeny theory over a field consists of the following fourteen statements, for a field `k`,
commutative groups `A`, `B`, `C`, `G`, `H` over `k` and, in the last two, a base scheme `S`. Seven are
cited: (flat), (killed), (quasi-inverse), (positive degree), (rank), (residue degree) and (degree of a
composite) are each the statement of the declaration or section named at it, which this section uses and
does not prove again. (étale multiplication) is the section this roadmap adds to GroupSchemesOverABase
(Addition 6). Prove the other six.

- (image) For `A` an abelian variety and every `f : A → B` there are an abelian variety `C`, a surjective
  flat `q : A → C` and a closed immersion `i : C → B` with `i ∘ q = f`.
- (flat) A surjective homomorphism of abelian varieties is flat. Cited: Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`; AbelianSchemesAndArithmeticModuli §A3.1
  (surjectiveHom_flat) states it with faithful flatness.
- (finite) For `A` an abelian variety and `f : A → B` with finite kernel, `f` is finite.
- (finiteness criterion) For abelian varieties, a finite `f : A → B` with `dim B ≤ dim A` is an isogeny.
- (surjectivity criterion) For abelian varieties, a surjective `f : A → B` with `dim A ≤ dim B` is an
  isogeny.
- (dim) An isogeny of abelian varieties preserves dimension.
- (killed) A finite `G` is killed by some integer `n ≠ 0`. Cited: Tau Ceti's
  `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` and ModularCurves §0.2: a
  finite locally free commutative group scheme of constant rank `N` is killed by `N`.
- (quasi-inverse) For an isogeny `f : G → H` there are an integer `n ≠ 0` and `g : H → G` with
  `g ∘ f = [n]_G` and `f ∘ g = [n]_H`. Cited: Tau Ceti's `TauCeti.GroupScheme.factorisationDual`, with
  `TauCeti.GroupScheme.comp_factorisationDual` and `TauCeti.GroupScheme.factorisationDual_comp`, for `n`
  the degree of `f`.
- (positive degree) An isogeny has positive degree. Cited: Tau Ceti's `TauCeti.GroupScheme.degree_pos`.
- (rank) For `B` an abelian variety and an isogeny `f : G → B`, the rank of `f` at every point of `B` is
  its degree. Cited: Tau Ceti's `TauCeti.GroupScheme.finrank_hom_hom_left`, which holds for every target.
- (residue degree) For an isogeny `f : A → B` of abelian varieties and the generic point `x` of `A`,
  `[κ(x) : κ(f x)] = deg f`. Cited: AbelianSchemesAndArithmeticModuli §A6.1, the degree of an isogeny as
  the degree of the extension of function fields, inseparable degree included.
- (degree of a composite) `deg(g ∘ f) = deg f · deg g` for isogenies `f : A → B`, `g : B → C` of abelian
  varieties. Cited: Tau Ceti's `TauCeti.GroupScheme.degree_comp`, for finite flat homomorphisms of group
  schemes; AbelianSchemesAndArithmeticModuli §A6.1 for abelian varieties of equal dimension.
- (étale multiplication) For every scheme `S`, every smooth commutative group `G` over `S` and every
  integer `n` invertible in `Γ(S, O_S)`, `[n] : G → G` is étale. The filed form, over a locally
  Noetherian `S`, is its special case.
- (fibrewise criterion) For every scheme `S`, abelian schemes `A`, `B` over `S` and `f : A → B` whose base
  change along every `Spec K → S`, `K` a field, is an isogeny, `f` is an isogeny. The filed form, over a
  locally Noetherian `S` and for projective abelian schemes, is its special case.

Route, clause by clause; for a cited clause, how the citation covers it. (image) The factorisation of
GroupSchemesOverABase §4.9 (`exists_flat_closedImmersion_factorization`) writes `f` as the faithfully flat
`A → A/ker f` followed by a closed immersion into `B`; `C = A/ker f` is proper (the image of a proper
scheme in a separated one), geometrically connected and geometrically reduced, being faithfully flat under
`A`, hence smooth (Mathlib `AlgebraicGeometry.smooth_of_grpObj`) and an abelian variety. This is
AbelianSchemesAndArithmeticModuli §A6.3, whose proof uses of the target only that it is separated and of
finite type; for `B` an abelian variety it is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety.image`
with `TauCeti.AlgebraicGeometry.AbelianVariety.toImage`, `TauCeti.AlgebraicGeometry.AbelianVariety.imageι`
and `TauCeti.AlgebraicGeometry.AbelianVariety.toImage_imageι`. (flat) The cited theorem is this clause.
(finite) `f` is proper, `A` being proper and `B` separated, and its fibres over the points of `B` are empty
or torsors under the finite kernel, so `f` is locally quasi-finite, hence finite (Mathlib
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`). (finiteness criterion) `f(A)` is closed,
irreducible, of dimension `dim A ≥ dim B`, so `f` is surjective, and flat by (flat). (surjectivity
criterion) A surjective `f` has `dim B ≤ dim A`, so the dimensions are equal and Tau Ceti's
`TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_of_surjective_of_dim_eq` applies. (dim) A finite
surjective morphism preserves dimension. (killed) Over a field a finite group is finite locally free of
constant rank `N`, the base being one point, and `N ≥ 1` as it has the zero section; the cited theorem
gives `[N]_G = 0`. (positive degree), (rank) and (degree of a composite) Over `Spec k`, Tau Ceti's degree
`TauCeti.GroupScheme.degree` at the one point is the rank of `f` at the origin of the target
(`TauCeti.GroupScheme.degree_eq_finrank`), the degree here; the three cited theorems are stated for group
schemes over every base, so they need no abelian variety. (quasi-inverse) Over a field `f` is locally of
finite presentation and its degree is one integer `n`, positive by (positive degree), so `f` is an
isogeny of degree `n` in Tau Ceti's sense and its factorisation dual `g` has both composites `[n]`; this is
the route of ModularCurves §§0.2 and 0.10, the kernel being killed by its rank and `f` the fppf quotient by
it. (residue degree) `f` is finite and surjective, so it sends the generic point of `A` to that of `B`, and
`[κ(x) : κ(f x)] = [K(A) : K(B)]`, which the cited section equates with `deg f`. (étale multiplication)
Addition 6 (GroupSchemesOverABase §5.6, which this roadmap adds); for abelian schemes it is
AbelianSchemesAndArithmeticModuli §A3.2 (1), over a field JacobianChallenge §E.7, and for elliptic curves Tau
Ceti's `TauCeti.AlgebraicGeometry.EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero`.
(fibrewise criterion) `f` is proper, and its fibre over a point `b` of `B` lying over `s` is the fibre of
the isogeny `f_s` over `b`, finite and discrete, so `f` is locally quasi-finite and finite (Mathlib, as
above); it is surjective, each `f_s` being so; a finite surjective homomorphism of abelian schemes is an
isogeny over every base (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme.isIsogeny_iff_isFinite_and_surjective`).

Status. T1; proved in the collection's Lean development with no class argument.

*Needs:* §1.1; AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3; GroupSchemesOverABase §4.9;
GroupSchemesOverABase Layer 5 (its section on étale multiplication, which this roadmap adds); ModularCurves
§§0.2 and 0.10; JacobianChallenge §E.7; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny`,
`TauCeti.AlgebraicGeometry.AbelianVariety.image`, `TauCeti.AlgebraicGeometry.AbelianVariety.toImage`,
`TauCeti.AlgebraicGeometry.AbelianVariety.imageι`, `TauCeti.AlgebraicGeometry.AbelianVariety.toImage_imageι`,
`TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`,
`TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_of_surjective_of_dim_eq`,
`TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`,
`TauCeti.GroupScheme.factorisationDual`, `TauCeti.GroupScheme.comp_factorisationDual`,
`TauCeti.GroupScheme.factorisationDual_comp`, `TauCeti.GroupScheme.degree`,
`TauCeti.GroupScheme.degree_eq_finrank`, `TauCeti.GroupScheme.degree_pos`,
`TauCeti.GroupScheme.finrank_hom_hom_left`, `TauCeti.GroupScheme.degree_comp`,
`TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny`,
`TauCeti.AlgebraicGeometry.AbelianScheme.isIsogeny_iff_isFinite_and_surjective`; Mathlib
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`, `AlgebraicGeometry.Scheme.Hom.finrank`,
`AlgebraicGeometry.smooth_of_grpObj`.

**Checks.**

- `G = H = Spec k`: `f = id`, `n = 1`, degree `1`.
- `[2]` on an elliptic curve has degree `4` in every characteristic, `2` included, where it is not étale.
- *Inseparable degrees count.* For the relative Frobenius `F : E → E^(p)` of an elliptic curve in
  characteristic `p`, `[κ(x) : κ(F x)] = [K(E) : K(E)^p·k] = p = deg F`, although `F` is a bijection on
  points over every algebraically closed field.
- *`n = 1` is not always possible.* For the same `F`, a quasi-inverse is the Verschiebung, with
  `V ∘ F = [p]`; no `g` has `g ∘ F = 1`, `F` not being an isomorphism.
- *The dimension hypotheses are needed.* `x ↦ (x, 0) : E → E × E` is finite with `dim B = 2 > 1`, and the
  projection `E × E → E` is surjective with `dim A = 2 > 1`; neither is an isogeny.
- *Invertibility of `n` is needed.* `[2]` on `𝔾_a` over `𝔽_2` is the zero map, not étale; `[n]` on `𝔾_m`
  over `ℤ[1/n]` is étale.
- *Degrees multiply.* `[2] ∘ [3] = [6]` on `E` has degree `36 = 4 · 9`.

### 2.4 The dual

For abelian varieties over a field `k`: a homomorphism `f : A → D` satisfies the *polarisation equation*
for `L ∈ Pic A` with respect to `P ∈ Pic(A × D)` if `P(x, f y) = (x + y)^*L − x^*L − y^*L` for all sections
`x`, `y` of `A` over every `X → Spec k`. A finite family `(f_i : A → B_i)` *presents `A` as the biproduct of
the `B_i`* if there are `g_i : B_i → A` with `f_i ∘ g_i = 1`, `f_j ∘ g_i = 0` for `i ≠ j` and
`Σ g_i ∘ f_i = 1_A`, that is, a bicone whose total is the identity (Mathlib
`CategoryTheory.Limits.isBilimitOfTotal`).

The theory of the dual over a field consists of the following sixteen statements, for a field `k` and
abelian varieties over `k` unless said otherwise. Two are cited: (split) and (multiplication) are each the
statement of the section named at it, which this section uses and does not prove again. Prove the other
fourteen.

- *Existence, pairing, exchange, dimension.* (existence) Every abelian variety `A` has some `D`, `P` with
  `A`, `D` in duality by `P`. (pair) If `A`, `D` are in duality by `P`, then `(A, D, P)` is a dual pair over
  `Spec k`. (swap) If `A`, `D` are in duality by `P`, then `D`, `A` are in duality by `P^t`. (dim) If `A`, `D`
  are in duality by `P`, then `dim D = dim A`.
- *Polarisations.* Let `A`, `D` be in duality by `P`. (isogenous) Some isogeny `A → D` exists. (polar) For
  every `L ∈ Pic A` some `f : A → D` satisfies the polarisation equation. (diagonal) For every such `f`, the
  pullback of `P` along `(1, f) : A → A × D` is `L + [−1]^*L`.
- *Rows.* Let `A`, `D` be in duality by `P`. (injective rows) `y ↦ row y` is injective on `D(k)`. (injective
  rows after base change) For every scheme `S′` and `u : S′ → Spec k`, the rows of `P_(S′)` are injective on
  `D_(S′)(S′)`. (torsion) For an integer `n ≠ 0` and `L ∈ Pic A` with `nL = 0`, there is `y ∈ D(k)` with
  `ny = 0` and `row y = L`. (universal) For an abelian variety `B` and a biadditive `Q` on `A × B` there is
  exactly one homomorphism `g : B → D` with `(1 × g)^*P = Q`.
- *Products, descent, splitting.* (product) For abelian varieties `A`, `D`, finitely many pairs `B_i`, `C_i`
  in duality by `Q_i`, and families `(f_i : A → B_i)`, `(g_i : D → C_i)` presenting `A` and `D` as
  biproducts, `A` and `D` are in duality by `Σ_i (f_i × g_i)^*Q_i`. (descent) For abelian varieties `A`, `D`,
  a biadditive `P`, a field `K` over `k` and base changes `A_K`, `D_K`: if `A_K`, `D_K` are in duality by
  `P_K`, then `A`, `D` are in duality by `P`. (split) For abelian varieties `A`, `B` and a closed immersion
  `i : A → B` there are an integer `n ≠ 0` and `r : B → A` with `r ∘ i = [n]_A`. Cited:
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b), for every finite homomorphism of proper
  geometrically connected commutative group schemes over `k`.
- *Cube.* (cube) For an abelian variety `A`, `L ∈ Pic A` and sections `x`, `y` of `A` over every
  `X → Spec k`: `(x + y)^*L + (x − y)^*L = 2·x^*L + y^*L + (−y)^*L`.
- *Multiplication.* (multiplication) For every scheme `S`, every abelian scheme `A` over `S` and every
  integer `n ≠ 0`, `[n]` is an isogeny. The filed form, over a locally Noetherian `S`, is its special case.
  Cited: AbelianSchemesAndArithmeticModuli §A3.2 (1), for an abelian scheme of constant relative dimension
  `g`, where `[n]` is finite locally free of rank `|n|^(2g)`.

The formal library takes `n` natural in (torsion), (split) and (multiplication); those forms are the
cases `n > 0`, and the integer forms follow by `[−1]`.

(comparison) Prove, for abelian schemes `A`, `D` over a scheme `S` and a dual pair `(A, D, P)`: the
classifying homomorphism `D → A^∨` of `P` (AbelianSchemesAndArithmeticModuli §A2.2) is an isomorphism, under
which `P` is the Poincaré class. Over a field this is the uniqueness of representing pairs
(DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c) (iv)); over a base the classifying homomorphism is an
isomorphism on every fibre by the definition of a dual pair, hence an isomorphism by Addition 2
(AbelianSchemesAndArithmeticModuli §A2.11, which this roadmap adds). The formal library identifies duality
by `P` over a field with the duality predicate of DivisorClassesOnSurfacesOverFiniteFields §10.4 for its
Picard package (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (d)); it has no comparison of a dual pair
with the dual abelian scheme, which is this clause.

Route, with the homes. (existence), (swap), (dim): the identity component of the Picard scheme of `A` with
its universal class represents `(A, 0)` (DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3) and is the dual
abelian variety `A^∨` with its Poincaré class (AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2,
JacobianChallenge §E.3), smooth of dimension `dim A`; biduality `κ_A` (AbelianSchemesAndArithmeticModuli §A2.2)
gives (swap). (pair) Duality is preserved by field extension (DivisorClassesOnSurfacesOverFiniteFieldsPartII
§1.2 (c) (v)), and `P` is biadditive: additive in the second variable by primitivity (§1.1 (f)), and in the
first because each row lies in `Pic⁰` (AbelianSchemesAndArithmeticModuli §§A2.2, A2.3 and A2.10).
(isogenous) `φ_L` for `L` ample, which exists by JacobianChallenge §E.2, has degree `χ(L)² > 0`
(AbelianSchemesAndArithmeticModuli §§A2.4 and A2.5, JacobianChallenge §E.5), composed with the isomorphism
`A^∨ ≅ D` of (comparison). (polar) `φ_L` composed with `A^∨ ≅ D`: `(1 × φ_L)^*P` is the Mumford bundle
(AbelianSchemesAndArithmeticModuli §A2.3), whose base term `π^*e^*L` is pulled back from `Spec k` and vanishes.
(diagonal) Taking `x = y = id_A`, the pullback is `[2]^*L − 2L`, which is `L + [−1]^*L` by
`[2]^*L = 3L + [−1]^*L` (AbelianSchemesAndArithmeticModuli §A1.5; every class on `A` is rigidified, as
`Pic(Spec k) = 0`). (injective rows), also after base change: faithfulness (§1.1 (f)) and its base change
(§1.1 (d)). (torsion) `NS(A)` is torsion-free (AbelianSchemesAndArithmeticModuli §§A2.10 and A6.16), so
`L ∈ Pic⁰(A) = A^∨(k) ≅ D(k)`, additively (AbelianSchemesAndArithmeticModuli §A2.2), and the point `y` of `L`
has `ny = 0` by injectivity of rows. (universal) The universal property of `A^∨`
(AbelianSchemesAndArithmeticModuli §A2.2), or DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c) (ii),
`Q` being neutral, based and primitive (§1.1 (f)). (product) Duality of products
(AbelianSchemesAndArithmeticModuli §A2.2), transported along the isomorphisms `A ≅ Π B_i` and `D ≅ Π C_i` given
by the biproduct presentations. (descent) The classifying map `D → A^∨` of (universal) becomes an isomorphism
after `k → K` (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c) (iv)), and being an isomorphism descends
along the surjective, flat, quasi-compact `A^∨_K → A^∨` (Mathlib
`AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`). (split) An abelian
variety is a proper geometrically connected commutative group scheme and a closed immersion is finite, so
the cited statement applies; it also follows from AbelianSchemesAndArithmeticModuli §A6.5 and the
quasi-inverses of §2.3. (cube) The theorem of the cube (AbelianSchemesAndArithmeticModuli §A1.5,
JacobianChallenge §E.1) for the triple `(x, y, −y)`, the terms pulled back from `Spec k` vanishing.
(multiplication) The relative dimension of `A` is locally constant (AbelianSchemesAndArithmeticModuli
§A1.1), so `S` is the disjoint union of the open and closed sets on which it is a constant `g`; over each the
cited section makes `[n]` an isogeny, and being finite, flat and surjective is local on `S`.

Status. T1, by the routes through the homes above; proved in the collection's Lean development given (Rig),
(Pic), (Tan) and §1.2 (a). The comparison clause is T1, argued here; the formal library does not state it.

*Needs:* §§1.1, 1.2 and 2.3; DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6;
DivisorClassesOnSurfacesOverFiniteFields §10.4; AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2,
A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16; AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality
locus, which this roadmap adds); JacobianChallenge §§E.1, E.2, E.3 and E.5; Mathlib
`AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`,
`CategoryTheory.Limits.isBilimitOfTotal`.

**Checks.**

- `A = Spec k`: `D = Spec k`, `P = 0`, and every clause holds, with `n = 1` in (split).
- *Elliptic curves and the sign of the polarisation.* For `A = E` with origin `0` and `L = O(0)`,
  `f = φ_(O(0))` sends `a` to `O([−a] − [0])`; composing with `a ↦ O([a] − [0])` instead gives `−φ`, which
  fails the polarisation equation (it satisfies the one for `−L`, whose degree is `−1`).
- *Diagonal.* For `A = E`, `L = O(0)`: `(1, φ)^*P = O(0) + [−1]^*O(0) = 2·O(0)`, a class of degree `2`, as
  `[2]^*O(0) − 2·O(0)` has degree `4 − 2 = 2`.
- *Torsion.* For `E` over an algebraically closed field of characteristic `≠ 2` and `t ∈ E[2]` nonzero,
  `L = O([t] − [0])` has `2L = 0`, the divisor `2[t] − 2[0]` being principal; its point `y` is `t` under the
  self-duality, and `2t = 0`.
- *The cube clause is not the parallelogram law.* For `L = O([a])` on `E` with `2a ≠ 0` and `x = y = id`, the
  cube clause reads `[2]^*L = 3L + [−1]^*L`, true by AbelianSchemesAndArithmeticModuli §A1.5, while Tau Ceti's
  `TauCeti.AlgebraicGeometry.LineBundleClass.ParallelogramLaw` would ask `[2]^*L = 4L`, that is
  `O([−a]) = O([a])`, false as `[−a] − [a]` is principal only if `2a = 0`.
- *Biadditivity is needed in (universal).* For a nontrivial `M ∈ Pic B`, `Q = pr₂^*M` on `A × B` has
  `Q(0, y) = y^*M`, not `0`; no `g` has `(1 × g)^*P = Q`, whose restriction to `{0} × B` is `0`.

### Examples

`Spec k`; elliptic curves with `L = O(0)` and with the non-symmetric `O([a])`; the `2`-torsion line bundles
of an elliptic curve; products of elliptic curves for (product) and (split); the Frobenius of an elliptic
curve for inseparable degrees.

### Dependencies

§2.3 uses §1.1, AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3, GroupSchemesOverABase §4.9 and
GroupSchemesOverABase Layer 5 (its section on étale multiplication, which this roadmap adds), ModularCurves
§§0.2 and 0.10, JacobianChallenge §E.7 and the Tau Ceti isogeny API. §2.4 uses §§1.1, 1.2 and 2.3,
DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6, DivisorClassesOnSurfacesOverFiniteFields
§10.4, AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1–A2.5, A2.10, A3.2, A6.5 and A6.16,
AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality locus, which this roadmap adds) and
JacobianChallenge §§E.1, E.2, E.3 and E.5.

## Layer 3: Frobenius, biextensions and spreading over a base

### 3.5 Frobenius and Verschiebung

Let `p` be a prime, `S` a scheme with `p = 0` in `Γ(S, O_S)`, `n ≥ 0`, and `c : H → G` a Cartesian arrow
along `F_S^n`, with relative Frobenius `F_c : G → H` (Conventions). The scheme morphism of `F_c` is finite,
surjective and universally injective, and for `G` smooth of relative dimension `g` it is finite locally
free of rank `p^(ng)` (Addition 4; for `n = 1`, Tau Ceti
`AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`).

Prove:

- (a) (Verschiebung) if `G` is smooth over `S`, there is a homomorphism `V_c : H → G` with
  `V_c ∘ F_c = [pⁿ]_G` and `F_c ∘ V_c = [pⁿ]_H`, natural in ring maps; it is the only homomorphism `V`
  with `V ∘ F_c = [pⁿ]_G`, `F_c` being an epimorphism of fppf sheaves;
- (b) (adjunction) for `S` locally Noetherian, abelian schemes `A`, `D`, a biadditive `P` on `A × D` and
  Cartesian arrows `a : A′ → A`, `d : D′ → D` along `F_S^n`, with `P′` the base change of `P` along `(a, d)`:
  `(1 × V_d)^*P = (F_a × 1)^*P′` on `A × D′` and `(1 × F_d)^*P′ = (V_a × 1)^*P` on `A′ × D`;
- (b′) the identities of (b) for every scheme `S` with `p = 0`; (b) is the case of a locally Noetherian `S`;
- (c) (degree) for a field `k` of characteristic `p`, an abelian variety `A` and a Cartesian arrow
  `a : B → A` along the `n`-fold Frobenius of `Spec k`, `V_a` is an isogeny of degree `(pⁿ)^(dim A)`;
- (c′) for every scheme `S` with `p = 0` and an abelian scheme `A` of relative dimension `g` over `S`, `V` is
  an isogeny of degree `p^(ng)`; (c) is the case of a field;
- (d) (Addition 3 (ii), the `n`-fold instance) for an abelian scheme `A` of relative dimension `g` over `S`,
  under biduality and the base change of the dual along `F_S^n` (AbelianSchemesAndArithmeticModuli §A2.2),
  `F_A^∨ = V_(A^∨)` and `V_A^∨ = F_(A^∨)`, and `F_A` and `V_A` are isogenies of degree `p^(ng)`.

Route. (a) is Addition 4 (ShimuraCompactifications §6.19, which this roadmap adds). (d) For `n = 1` it is
HodgeTateAndCanonicalSubgroups §0.27, which defines `V_A` as the dual of the Frobenius of `A^∨` and proves its
agreement with the Verschiebung of ShimuraCompactifications §6.18 and its compatibility with base change,
read through biduality; the `n`-fold maps are composites of the one-fold maps of the successive twists,
whose duals compose in the opposite order (AbelianSchemesAndArithmeticModuli §A2.2) and whose degrees
multiply, the one-fold `F_A` having degree `p^g` (Tau Ceti
`AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`) and the dual isogeny
the degree of the isogeny (AbelianSchemesAndArithmeticModuli §§A3.5 and A6.1). (b′), hence (b): both sides
of the first identity are biadditive classes on `A × D′` (§1.1 (c)). Pulled back along `1 × F_d`, an
epimorphism, the left side becomes `(1 × [pⁿ])^*P = pⁿ·P`, and the right side becomes
`((a ∘ F_a) × (d ∘ F_d))^*P`, the pullback of `P` along the `n`-fold absolute Frobenius of `A ×_S D` (Tau Ceti
`AlgebraicGeometry.Scheme.iterateFrobenius_pullback`), which is `pⁿ·P`, the absolute Frobenius raising the
transition functions of a line bundle to the power `pⁿ`. Their difference `M` is trivial on both axes and its
pullback along `1 × F_d` is trivial; read over the base `A`, `M` is a line bundle on `D′_A` rigidified along zero whose pullback along the isogeny
`D_A → D′_A` is trivial, so by Addition 3 (i) (AbelianSchemesAndArithmeticModuli §A3.14, which this roadmap
adds) it is given by a character `χ` of `ker(F_d)_A`, a function on `A × ker F_d` that is trivial on
`{0} × ker F_d`; by AbelianSchemesAndArithmeticModuli §A0.3 (1) for the abelian scheme `A × ker F_d → ker F_d`
it is pulled back from `ker F_d`, so `χ = 1` and `M = 0`. The second identity is the first for `P^t`.
(c′), hence (c): (d). The filed route of (c): with `D` dual to `A` (§2.4), (b) makes `(V_a, F_d)` an adjoint
pair for the base-changed duality, so `V_a` is the dual of `F_d` (§1.1 (e)), an isogeny of the degree of
`F_d` (AbelianSchemesAndArithmeticModuli §§A3.5 and A6.1), which is `(pⁿ)^(dim D) = (pⁿ)^(dim A)` (Addition 4,
§2.4 (dim)).

Status. (a) T1, proved in the collection's Lean development with no class argument (the uniqueness clause is
not in it); (b) T1, proved there given (Rig); (c) T1, proved there given (Rig), the class of §2.4 and (b).
(b′), (c′) and (d) are T1 and are not in the formal library.

*Needs:* §§1.1, 2.3 and 2.4; AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1;
AbelianSchemesAndArithmeticModuli Layer A3 (its section on line bundles with trivial pullback along an isogeny,
which this roadmap adds); ShimuraCompactifications §6.18; ShimuraCompactifications Layer 6 (its section on
iterated Frobenius and Verschiebung, which this roadmap adds); HodgeTateAndCanonicalSubgroups §0.27; Tau Ceti
`AlgebraicGeometry.Scheme.iterateFrobenius`, `AlgebraicGeometry.Scheme.iterateFrobenius_pullback`,
`AlgebraicGeometry.Scheme.Hom.iterateRelativeFrobenius`, `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`,
`AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`.

**Checks.**

- `n = 0`: `F = V = 1` and `[p⁰] = 1`.
- `A = Spec k`: `V = 1`, of degree `1 = (pⁿ)^0`.
- `G = 𝔾_m` over `𝔽_p`, `n = 1`: `F` is `x ↦ x^p` onto the twist `𝔾_m`, and `V = 1`; then `V ∘ F = [p]` is
  `x ↦ x^p`.
- *The degree clause needs an abelian variety.* For `G = 𝔾_a`, smooth, `V = 0`, and `V ∘ F = 0 = [p]` in
  characteristic `p`; `V` is not an isogeny.
- *Uniqueness needs smoothness.* For `α_p` over `𝔽_p`, `F = 0` and `[p] = 0`, so every homomorphism `V`
  satisfies `V ∘ F = [p]`: without smoothness `F` is not an epimorphism and `V` is not unique.
- For a supersingular or an ordinary elliptic curve, `deg V = p` and `deg [p] = deg V · deg F = p²`, in
  agreement with (c) for `n = 1`, `dim A = 1`.

### 3.6 Biextensions by `𝔾_m` and the extension criteria

Here `S` is a scheme and groups are commutative groups over `S`. The formal library states (b)–(e) over
`S = Spec k`, `k` a commutative ring with `Spec k` locally Noetherian; those filed forms are the case
`S = Spec k` of the statements below. A *biextension* of
`(X, Y)` by `𝔾_m` is the object of Addition 7 (a): a line bundle `L` on `X ×_S Y` with partial composition
laws `L_(x+x′, y) ≅ L_(x, y) ⊗ L_(x′, y)` and `L_(x, y+y′) ≅ L_(x, y) ⊗ L_(x, y′)`, each associative and
commutative, compatible with each other and trivial on the axes; its *class* is the class of `L`. Its *row
extension* at an `S`-point `x` of `X` is the commutative extension of `Y` by `𝔾_m` formed by the frames of
the restriction of `L` to `x × Y`, `𝔾_m` acting on frames by scaling, with the group law given by the second
partial law (Addition 7, AbelianSchemesAndArithmeticModuli §A2.12, which this roadmap adds).

(a) *Frames on local-ring points: the formal library's coordinates.* For a line `L` on `X`, a map of local
rings `φ : R → R′` and a point `x` of `X` over `R`, `x` carries frames of `L`, and moving a frame along `φ`
multiplies it by a unit `tr(L, φ, x)` of `R′`, trivial for local `φ`, multiplicative in `L` and natural under
pullback; on `X × Y`, `gap(L, φ, x, y)` is `tr` at `(x, y)`. A trivialisation of `L` along a point is a frame,
an isomorphism of lines is a family of units on local-ring points moving by the difference of the gaps, and a
composition law is such a family on triples. So a biextension of the formal library is a triple `(L, l, r)`:
a line `L` on `X × Y` with `gap(L, φ, 0, y) = gap(L, φ, x, 0) = 0`, and unit families `l(x, x′, y)`,
`r(x, y, y′)` on local-ring points, written additively, which move under `φ` by the corresponding
differences of gaps, vanish when one summed variable is `0` or the other variable is `0`
(`l(0, x, y) = l(x, x′, 0) = r(0, y, y′) = r(x, 0, y′) = 0`), are symmetric in the two summed variables,
associative (`l(a + b, c, y) + l(a, b, y) = l(a, b + c, y) + l(b, c, y)`, and likewise for `r`), and
compatible (`r(x + x′, y, y′) + l(x, x′, y) + l(x, x′, y′) = l(x, x′, y + y′) + r(x, y, y′) + r(x′, y, y′)`).
This is a biextension of Addition 7 (a), the isomorphism `L_(x+x′, y) ≅ L_(x, y) ⊗ L_(x′, y)` being given by
`l` on frames and the other by `r`. A *gauge* `B → C` is a unit family `val(x, y)` moving by gap differences
and changing `l`, `r` by the difference of the laws; gauges are the morphisms of biextensions, and
biextensions pull back along homomorphisms, flip and base change. No section here asserts that this
dictionary is an equivalence.

(b) *Bends.* For biextensions `B` of `(X, Y)` and `C` of `(X′, Y′)` and homomorphisms `f : X → X′`,
`g : Y′ → Y`, a *bend* `B → C` over `(f, g)` is a morphism of biextensions `(1 × g)^*B → (f × 1)^*C`. In the
coordinates of (a) it is a unit family `val(x, y′)` on local-ring points with
`val(φx, φy′) = gap(C, φ, f x, y′) − gap(B, φ, x, g y′) + φ(val(x, y′))`,
`val(x + x′, y′) = l_C(f x, f x′, y′) − l_B(x, x′, g y′) + val(x, y′) + val(x′, y′)`, and the same in `y′`
with `r`. Prove: bends compose, flip (with a sign), base change, and vanish on the axes.

(c) *Classes.* Prove: the class of a biextension is biadditive; a bend over `(f, g)` makes `(f, g)` an
adjoint pair of the classes (§1.1 (e)); for abelian schemes `X`, `Y` every biadditive class on `X × Y` is the
class of a biextension; for biextensions `B` of `(X, Y)` and `C` of `(X′, Y′)` with `X` and `Y′` abelian
schemes and homomorphisms `f`, `g` with `(1 × g)^*[B] = (f × 1)^*[C]`, a bend over `(f, g)` exists. The last
two clauses are Addition 7 (b). The formal library proves the last two over a locally Noetherian `Spec k`
given (Rig); (Rig) holds over every base (AbelianSchemesAndArithmeticModuli §A0.3 (1)), so they hold with no
condition.

(d) *Row extensions.* For a biextension `B` of `(X, Y)` and `x ∈ X(S)`, a row extension at `x` is a
commutative group `E` over `S` with an exact sequence `𝔾_m → E → Y` realising the restriction `cut(B, x)` of
`L` along `y ↦ (x, y)` as the `𝔾_m`-torsor of frames of `E` (a point of `E` over `y` is a frame of the line at
`y`, scaled by `𝔾_m`), its composition given by `r(x, ·, ·)`. Prove: a row extension exists, and is smooth when `Y` is; along a bend over `(f, g)` with `f x = x′` there is a
homomorphism from the row extension of `C` at `x′` to that of `B` at `x` over `g`, the square being
Cartesian; the row extensions at `x` and `x′` map to the one at `x + x′` compatibly over `Y` (the Baer sum,
by `l`); at `x = 0` the splitting with frame value `0`; lifting criterion: for an `S`-scheme `T` and
`y : T → Y`, `y` lifts to the row extension at `x` exactly when the pullback of `cut(B, x)` along `y` is
trivial. These are Addition 7 (c) and (d).

(e) (extension criteria) Let `S` be a scheme, `A`, `D` commutative groups over `S`, `B` a biextension of
`(A, D)` by `𝔾_m` whose class makes `(A, D, [B])` a dual pair, and `n ≠ 0` an integer. Prove:

- (divide) for `y ∈ D(S)`, a row extension `E` of `B^t` at `y` and a homomorphism `f : A[n] → E` over the
  inclusion `A[n] → A`, there is `z ∈ D(S)` with `nz = y`;
- (realize) for every homomorphism `c : A[n] → 𝔾_m` there is `y ∈ D(S)` with `ny = 0`, `y = 0` only if
  `c = 0`, such that for every row extension `E` of `B^t` at `y` there is a homomorphism `s : A → E` over
  `[n]_A` whose restriction to `A[n]` is `c` followed by `𝔾_m → E`.

Over a locally Noetherian `Spec k`, `k` a commutative ring, these are the extension criteria of the formal
library.

Route. (a) is the dictionary; (b)–(d) are Addition 7 with AbelianSchemesAndArithmeticModuli §§A0.3 and A1.2.
(e): by (comparison) of §2.4, `D` is `A^∨` through the classifying map of `[B]`. A row extension of `B^t` at
`y` is the group of frames of the row of `y`; the extension `E_z` of AbelianSchemesAndArithmeticModuli §A7.2
with `c(1) = z` has as functions of weight one the sections of the line of `z`, and the frames of a line
under scaling have as functions of weight one the sections of its inverse, so the row extension at `y` is
`E_(−y)`. (divide) is Addition 5 (ii) (AbelianSchemesAndArithmeticModuli §A7.10, which this roadmap adds) for
`−y`, and (realize) holds with `y` the negative of the point of `c` given by Addition 5 (i).

Status. (a) and (b) T1: definitions, their API proved in the collection's Lean development; (c) and (d) T1
with Addition 7, proved there over a locally Noetherian `Spec k`, the existence clauses of (c) given (Rig);
(e) T1 with Addition 5, proved there over a locally Noetherian `Spec k` given (Rig) and the class of §2.4.

*Needs:* §§1.1 and 2.4; AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2;
AbelianSchemesAndArithmeticModuli Layer A2 (its section on biextensions by the multiplicative group, which this
roadmap adds); AbelianSchemesAndArithmeticModuli Layer A7 (its section on the boundary map and splittings of
extensions by the multiplicative group, which this roadmap adds).

**Checks.**

- `n = 1`: `A[1] = 0`, so (divide) gives `z = y` and (realize) gives `y = 0` with `s` the identity followed by
  the splitting at `0`.
- `A = D = S`: every group is `0`.
- *The trivial biextension.* `L = O` with `l = r = 0` is a biextension of every `(X, Y)`; its row extension at
  every `x` is the split `𝔾_m × Y`, and its class `0` makes `(A, D, 0)` a dual pair only for `A = D = S`.
- *The sign of the row extension.* For a point `y` of order `3` of `A^∨`, the frames of the line of `y` under
  scaling have weight-one functions the sections of the line of `−y`, so they form `E_(−y) ≠ E_y`; under the
  inverse action of Tau Ceti's frame torsor `AlgebraicGeometry.Scheme.Modules.frameTorsor`, where a unit `g`
  sends a frame `φ` to `φ ∘ g⁻¹`, the same frames form `E_y`.
- *The sign in (realize).* For `c` of order `3` the point `y` of (realize) is `−∂c ≠ ∂c`, `∂c` the point of
  the push-out along `c`: at `y = ∂c` the row extension is the push-out along `c⁻¹`, and a homomorphism over
  `[n]` from `A` restricts on `A[n]` to `c⁻¹`, not to `c`, since the restriction determines the extension
  class.

### 3.7 Openness of duality

Prove:

- (a) let `S` be locally Noetherian, `p` a prime with `p = 0` in `Γ(S, O_S)`, `A`, `D` abelian schemes over
  `S`, `P` biadditive on `A × D`, and `u : Spec k → S` a field point with `A_k`, `D_k` in duality by `P_k`.
  There is an open `U ⊆ S` containing the image of `u` such that for every `T` and `v : T → S` with image in
  `U`, and all Cartesian arrows along `v`, `(A_T, D_T, P_T)` is a dual pair;
- (b) for every scheme `S`, abelian schemes `A`, `D` over `S` and biadditive `P` on `A × D`, the duality locus
  `U_P`, the set of `s ∈ S` with `A_(κ(s))`, `D_(κ(s))` in duality by `P_(κ(s))`, is open and closed, and for
  every `v : T → S` with image in `U_P`, `(A_T, D_T, P_T)` is a dual pair. (a) follows with `U = U_P`, with no
  hypothesis on the characteristic; for `S` locally Noetherian the connected component of the image of `u`
  is an open subset of `U_P`.

Route. (b) Addition 2 (AbelianSchemesAndArithmeticModuli §A2.11, which this roadmap adds), which applies Addition 1
(AbelianSchemesAndArithmeticModuli §A1.10) to the classifying homomorphism of `P`, gives that `U_P` is open and closed; over it every fibre is a duality, by descent along
field extensions (§2.4 (descent)) and its converse (DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c)
(v)), and the fibres of a base change are base changes of fibres of `S`. (a) The image of `u` lies in `U_P`
by (descent) of §2.4.

Status. (a) T1 with Addition 2; proved in the collection's Lean development given (Rig) and the class of
§2.4. (b) is T1 and is not in the formal library.

*Needs:* §§1.1, 2.3 and 2.4; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2;
AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality locus, which this roadmap adds).

**Checks.**

- `S = Spec k`: `U = S`.
- `A = D = S`, of relative dimension `0`: `U = S`.
- *Closedness needs properness.* The homomorphism `x ↦ px` of `𝔾_a` over `ℤ_(p)` is an isomorphism exactly on
  the generic fibre, an open set that is not closed; for abelian schemes such a locus is closed (Addition 1).
- *Empty and full loci.* For `A = D = E` an elliptic curve over `ℤ_(p)` and `P` the Poincaré class transported
  by `[p]`, the classifying map is `[p]`, an isomorphism on no fibre, and `U_P = ∅`; for `P` the Poincaré class
  itself, `U_P = S`.

### Examples

`𝔾_m` and `𝔾_a` in characteristic `p` for Frobenius and Verschiebung, `α_p` against uniqueness; elliptic curves
for the degree of `V`; the trivial and the Poincaré biextensions; points of order `3` for the signs of row
extensions; `𝔾_a` over `ℤ_(p)` against the closedness of isomorphism loci.

### Dependencies

§3.5 uses §§1.1, 2.3 and 2.4, AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1,
AbelianSchemesAndArithmeticModuli Layer A3 (its section on line bundles with trivial pullback, which this roadmap
adds), ShimuraCompactifications §6.18 and ShimuraCompactifications Layer 6 (its section on iterated Frobenius and
Verschiebung, which this roadmap adds), HodgeTateAndCanonicalSubgroups §0.27, and the Tau Ceti Frobenius API.
§3.6 uses §§1.1 and 2.4, AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2, and
AbelianSchemesAndArithmeticModuli Layers A2 and A7 (their sections on biextensions and on boundaries and
splittings, which this roadmap adds). §3.7 uses §§1.1, 2.3 and 2.4, DivisorClassesOnSurfacesOverFiniteFieldsPartII
§1.2 and AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality locus, which this roadmap adds).

## Downstream consumers

Planned roadmaps of the same family use the sections above:

- AbelianDualityAndLiftingPartII: §§1.1 (a), (b) and (f), 1.2 and 2.4 (existence, pair, polar, swap), and the
  instance arguments, for universal vector extensions and the lifting of an abelian scheme with its dual to
  weakly complete rings;
- NeronModelsAndHeights and its second part: §§1.1 (a) and (g) and 2.4;
- TransferToTheTorus: §§1.1 (a), 1.1 (g) with Addition 8, 2.4 and 3.7;
- CrystalsAndSyntomicWindows and its parts: §§1.1 (a), (b), (f) and (g), 2.3, 2.4, 3.5 (a) and (c), 3.6 (a) and
  (c), and Addition 8;
- AbelianDualityOnTori and its second part: §§1.1 (b), 2.3, 2.4, 3.5 (b) and (c), and 3.6 (a)–(e);
- FunctionFieldLeadingTerms and its parts: §§1.1, 1.1 (a) and (g), 2.4, 3.6 and 3.6 (c), and Addition 6; its
  fourth part states the formal library's comparisons of §1.1 (a) and §2.4 with the notions of
  DivisorClassesOnSurfacesOverFiniteFields §10.4, the coverage statement of §1.1 (a2) being the first clause of
  its internal statement.

## Provenance: the formal library and the manuscript

The formal library OAI26lib (folder lean/OAI, read as text, machine-written and not refereed) states eight
classes of statements on its own commutative groups over a base, abelian varieties and line classes, and
proves them from three class arguments, (Rig), (Pic) and (Tan); its file
AlgebraicGeometry/FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean (the assembly file below) gives closed
terms. Paths below are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD unless they begin with
NumberTheory.

- §1.1: pairings and duality in AbelianVarieties/IsDual.lean; biadditivity, values, pullback, exchange,
  base change and dual pairs in AbelianVarieties/Bi.lean, with their API in AbelianVarieties/BiAPI.lean
  (rows); same rows and faithfulness in AbelianVarieties/Slice.lean; adjoint pairs in
  AbelianVarieties/PairAdj.lean; relative dimension in AbelianVarieties/Rdim.lean; sections in
  AbelianVarieties/Sec.lean and SecBase.lean and in
  NumberTheory/Transcendence/PeriodRelations/ModularPeriods/GroupSections.lean; the bridge of representing
  classes in AbelianVarieties/PicBridge.lean; tangent modules in LieAlgebras/Tan.lean; the dimension in
  NumberTheory/Transcendence/MixedTate/AV/Lie.lean; the coverage statement in
  NumberTheory/Transcendence/MixedTate/AV/CoverageGroupObj.lean and CoverageProper.lean; the comparisons in
  StatementComparison/Base.lean and BirchSwinnertonDyer.lean.
- §1.2: the classes AVUpper and AVLower of InfinitesimalLifting/HopSpec.lean, the instance of the first in
  InfinitesimalLifting/HopProof.lean given (Rig), with InfinitesimalLifting/Contract.lean, and of the second in
  AbelianVarieties/Lower.lean given (Tan) and the class of §2.4. The library's route for (a): on `A × A`, with
  its projections, addition and axes, coherent Künneth over a field (EllipticSurfacesAndUniruledness §0.4) and
  the constancy of global functions make `H¹(A × A, O) = H¹(A, O) ⊕ H¹(A, O)` with `m^*` the sum, so every class
  of `H¹(A, O)` is primitive, and a contraction argument on the cohomology ring, with vanishing above degree
  `rdim` and finiteness of `H¹`, bounds `h¹` by `rdim`; (b) is derived from the class of §2.4.
- §2.3: the class IsogenyTheory of AbelianVarieties/IsogenySpec.lean, with fourteen fields, instance in
  AbelianVarieties/IsogenyProof.lean with no class argument, through AbelianVarieties/ImageAV.lean, Killed.lean,
  Quasi.lean, Degree.lean and Fieldwise.lean and CompactSupportCohomology/Division.lean. The library's route:
  its own image factorisation, quasi-inverses by killing the kernel, flatness over a base by a fibrewise
  criterion of its own, and étaleness of `[n]` from bijectivity of `n` on tangent modules.
- §2.4: the class DualTheory of AbelianVarieties/DualSpec.lean, with sixteen fields, the polarisation equation
  (PolarEquation) and the biproduct presentation (IsProductFamily) defined there; its instance in
  AbelianVarieties/DualProof.lean, through DualCore.lean, DualExists.lean, DualConsequences.lean,
  DualTorsion.lean, AdjDegree.lean, Perfect.lean, Axes.lean, Cube.lean, Polar.lean and ClosedSmooth.lean, given
  (Rig), (Pic), (Tan) and the class AVUpper; the comparison with the duality predicate in
  StatementComparison/Dual.lean. The library's route differs in order: (Pic) gives `D` representing `(A, 0)`,
  geometrically connected, with `dim D ≤ h¹(A, O) ≤ dim A` by (Tan), §1.2 (a) and §1.1 (f); for `L` ample the
  polarisation is finite, its kernel carrying an ample line bundle trivial up to torsion, and its image is an
  abelian variety of dimension `dim A` closed in `D`, hence all of `D`; biadditivity comes from rigidity on a
  product, (polar) from (universal), the cube equation from the polarisation equation; (swap) uses an isogeny
  adjoint to a polarisation and a comparison of degrees through the perfect pairing of the kernels of adjoint
  isogenies; (torsion) uses descent characters on `A[n]` and the perfect pairing of `A[n]` with `D[n]`;
  (descent) is faithfully flat descent of isomorphy; (product) and (split) go through adjoints.
- §3.5: Frobenius and Verschiebung on points in RelativeFrobenius/Group.lean, the scheme morphism and its rank
  in RelativeFrobenius/Cart.lean, with RelativeFrobenius/Points.lean and Path.lean; (a) in
  RelativeFrobenius/Versch.lean with no class argument, its route: `[p]` has zero differential, so it is constant
  on pairs of points over local rings of characteristic `p` with equal Frobenius images, by a path through an
  infinitesimal Frobenius fibre; induction on `n`; `[pⁿ]` then descends along the relative Frobenius on points
  after a faithfully flat extension lifting points along Frobenius. (b) is the class FVAdjunction of
  AbelianVarieties/FrobSpec.lean, instance in AbelianVarieties/FrobAdj.lean given (Rig), its route: `1 × F` is an
  isogeny, cancellation on the right through descent characters, and Frobenius acts on the Picard group of a
  scheme over `𝔽_p` by `pⁿ`. (c) is the class VerschDegree of AbelianVarieties/VerschSpec.lean, instance in
  AbelianVarieties/VerschDegree.lean given (Rig), the class of §2.4 and (b), through adjoint degrees and the rank
  of relative Frobenius.
- §3.6: frames, gaps, the biextension structure and gauges in
  NumberTheory/Transcendence/PeriodRelations/PadicHeights/Frame.lean, gluing in PadicHeights/Gluing.lean, row
  extensions in PadicHeights/IntegralFrame.lean; bends in Biextensions/Bend.lean, classes in Biextensions/Pic.lean,
  the construction of biextensions from classes in Biextensions/Construct.lean, operations on rows in
  Biextensions/Skein.lean and SkeinFrame.lean; (e) is the class ExtensionCriteria of
  AbelianVarieties/ExtensionSpec.lean, instance in AbelianVarieties/Extension.lean given (Rig) and the class of
  §2.4, through AbelianVarieties/BendWeil.lean and BendDivide.lean. The library's route for (e): a bend of `B` to
  itself over `([n], [n])`, evaluated on `A[n] × D[n]`, is the Weil pairing up to sign, and the perfect pairing of
  `A[n]` with `D[n]` gives (realize); for (divide), a root of `y` over the finite flat cover `[n]` is corrected by a
  point of `D[n]` so that the bend agrees with the given lift, and descends.
- §3.7: base change of dual pairs and the class PairSpreadTheory in AbelianVarieties/PairSpec.lean, instance in
  AbelianVarieties/Spread.lean given (Rig) and the class of §2.4, through AbelianVarieties/SpreadCriterion.lean and
  WeilCriterion.lean. The library's route: on an affine open, for each prime `ℓ`, faithfulness of `P` on
  `A × D[ℓ]` at field points is open by a Weil criterion, and closed for `ℓ ≠ p`, `D[ℓ]` being finite étale and
  killed by a unit; on the intersection of the connected component of `u` with the open set for `ℓ = p`, duality
  on each fibre follows from equal dimensions and faithfulness on all prime torsion.
- (Rig): the class RigidTheory of AbelianVarieties/RigidSpec.lean, proved in AbelianVarieties/Rigid.lean with no
  class argument.
- Closed terms, in the assembly file: (Pic), from fpqc descent of lines, Weil restriction and the resolution
  statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6, whose library term comes from (R) by the
  implication of ResolutionInPositiveCharacteristic §8.1; (Rig), with no argument; §1.2 (a) given (Rig); §2.4
  given (Rig), (Pic), (Tan) and §1.2 (a); §2.3 with no argument; §3.5 (b) and (c); §1.2 (b); §3.6 (e); and §3.7.
  No statement of this roadmap needs (R) or (R₀): resolution enters the formal library only through the closed
  term of (Pic), which every closed term taking the class of §2.4 passes through.

The manuscript OAI26TCD has no counterpart of any statement of this roadmap. Four of its passages use the
objects above as known: the proof of Proposition 13.2 (pp. 62–63), for the finiteness of the kernel of a
polarisation and surjectivity by equal dimensions; §13.2.2 (p. 64), in the proof of Lemma 13.7 (p. 65), where the
Poincaré biextension is extended to the product, over the base curve, of the Néron model of `A` with the
fibrewise identity components of that of the dual, and used bilinearly; §13.3.1 (p. 68), for `V` and `F` on
curves in formal groups; and §13.4.1 (p. 70), for a rational projector built from a polarisation. The manuscript
takes the dual, the polarisation and the Poincaré biextension as known; the formal library proves them for its
own objects, and this roadmap states them for Tau Ceti's.

## Scope and ownership

This roadmap owns the notions of §1.1 over a general base (pairings, biadditivity, dual pairs, rows, same rows
and faithfulness, adjoint pairs, tangent modules of groups over a base as used here) with the comparison of
the formal library's abelian schemes with those of AbelianSchemesAndArithmeticModuli §A0.1; the equality
`h¹(A, O_A) = dim A` in the two inequalities of §1.2; of the isogeny statements of §2.3, the image theorem with a
target that is any commutative group, finiteness for a finite kernel, the two criteria for isogenies, the
invariance of dimension and the fibrewise criterion over a general base; the theorems on the dual of §2.4 that
compare the formal library's duality by a class with the dual abelian variety, all its clauses but (split) and
(multiplication), with the comparison of dual pairs with the dual abelian scheme; the
Verschiebung along the `n`-fold Frobenius, its adjunction and degree (§3.5); biextensions in the formal
library's frame coordinates, bends, row extensions and the two extension criteria (§3.6); and the openness and
closedness of the duality locus (§3.7). It writes eight general statements into the roadmaps that own their
subjects, listed in §1.1 and written out under the supplier contracts below: AbelianSchemesAndArithmeticModuli
§§A1.10, A2.11, A2.12, A3.14 and A7.10, ShimuraCompactifications §6.19, GroupSchemesOverABase §5.6 and
SchemeAndStackFoundations §3.15. The `n`-fold duality of Frobenius and Verschiebung, §3.5 (d), belongs beside
HodgeTateAndCanonicalSubgroups §0.27 and is stated here.

It leaves to named roadmaps:

- the dual abelian scheme, the Poincaré bundle, biduality, duality of products, the Mumford map, ample
  cohomology, polarisations, the Néron–Severi group, isogenies over a base, multiplication maps, dual isogenies
  with Cartier-dual kernels and Weil pairings, images, Poincaré reducibility, degrees and extensions of abelian
  schemes by tori: AbelianSchemesAndArithmeticModuli §§A0.1–A7.2 as cited above; the cube over a field, the dual
  abelian variety, polarisations and multiplication over a field: JacobianChallenge §§E.1–E.7;
- the representing predicate with its consequences, representability of the Picard variety of a smooth
  projective pointed variety, its tangent space and the splitting of finite homomorphisms of proper groups:
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1, 1.2, 2.3, 2.4 and 3.6; projectivity, the duality predicate
  of the statement file, the resolution statements and the joints of the formal route:
  DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.4, 10.6 and 10.7, the last two named in the section on
  provenance only; the implication from (R) to (R₀): ResolutionInPositiveCharacteristic §8.1, named in the section
  on provenance only;
- tangent spaces of functors of points through dual numbers: FunctorOfPoints §5.1; invariant differentials,
  torsors and the infinitesimal lifting criterion: SchemeAndStackFoundations §§1.15, 3.8 and 4.1; quotients and
  the flat factorisation of homomorphisms over a field: GroupSchemesOverABase §4.9 and ModularCurves §0.10;
  finite locally free groups killed by their rank: ModularCurves §0.2;
- Frobenius and Verschiebung of flat finitely presented commutative group schemes at level `p`:
  ShimuraCompactifications §6.18; the Verschiebung of an abelian scheme as the dual of the Frobenius of its dual:
  HodgeTateAndCanonicalSubgroups §0.27; the finite-group Verschiebung of truncated Barsotti–Tate groups:
  AbelianSchemesAndArithmeticModuli §A4.5a;
- the exterior structure of the cohomology of an abelian scheme: AbelianSchemesAndArithmeticModuli §A4.4; coherent
  Künneth: EllipticSurfacesAndUniruledness §0.4, named in the section on provenance only;
- the clauses carried above as citations: §1.1 (a2) to Tau Ceti and JacobianChallenge §E.2; (residue degree) and,
  for abelian varieties, (degree of a composite) of §2.3 to AbelianSchemesAndArithmeticModuli §A6.1; (split) of
  §2.4 to DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b); (multiplication) of §2.4 to
  AbelianSchemesAndArithmeticModuli §A3.2 (1); (étale multiplication) of §2.3 to the section this roadmap adds
  to GroupSchemesOverABase.

Already in the library, and cited rather than restated: abelian varieties from proper geometrically integral
group objects, with their commutativity and smoothness (§1.1 (a2)); images of homomorphisms of abelian varieties,
flatness of surjective homomorphisms, the surjectivity criterion for isogenies, finite flat groups killed by their
rank, the factorisation dual of a constant-degree isogeny with both composites, the positivity of the degree, the
rank of a finite flat surjective homomorphism as its degree and the multiplicativity of degrees (§2.3 (flat),
(killed), (quasi-inverse), (positive degree), (rank) and (degree of a composite)); finite surjective
homomorphisms of abelian schemes as isogenies, the iterated relative Frobenius as a homomorphism and the rank of
the relative Frobenius of a smooth morphism (Tau Ceti, under the supplier contracts below).

This roadmap does not treat Néron models, weakly complete rings, universal vector extensions, crystals or
Tate–Shafarevich groups, which are the subjects of the planned roadmaps under Downstream consumers above. No
statement here has a resolution statement, fpqc descent of lines or Weil restriction as a hypothesis, and no
section asserts an identification of the formal library's objects with Tau Ceti's.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Over`, `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`, `CategoryTheory.IsMonHom`, with
  the cartesian monoidal structure of `Over S` by fibre products (CategoryTheory/Monoidal/Cartesian/Over.lean) and
  the group of morphisms into a group object (CategoryTheory/Monoidal/Cartesian/Grp.lean): commutative groups over
  a base, homomorphisms and sections.
- `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` (AlgebraicGeometry/Group/Abelian.lean):
  proper geometrically integral group schemes over a field are commutative (§1.1 (a2)).
- `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (AlgebraicGeometry/ZariskisMainTheorem.lean), and
  `AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt` (same file), the openness of the quasi-finite locus of a
  morphism locally of finite type (§2.3, Addition 1).
- `AlgebraicGeometry.Scheme.Hom.finrank`: the rank of a finite locally free morphism, which defines the degree
  (§2.3).
- `AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`: being an isomorphism descends
  along surjective, flat, quasi-compact morphisms (§2.4 (descent), Addition 1).
- `CategoryTheory.Limits.isBilimitOfTotal` (CategoryTheory/Preadditive/Biproducts.lean): a bicone whose total is the
  identity is a biproduct (§2.4).
- `DualNumber` (Algebra/DualNumber.lean): the dual numbers (§1.1 (g)).
- `CategoryTheory.Abelian.Ext` and its long exact sequences: the Ext groups of abelian fppf sheaves of Addition 5.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.AbelianScheme` (AlgebraicGeometry/AbelianScheme/Basic.lean), with
  `TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny` and
  `TauCeti.AlgebraicGeometry.AbelianScheme.isIsogeny_iff_isFinite_and_surjective` (AbelianScheme/Isogeny.lean): abelian
  schemes and their isogenies; a finite surjective homomorphism of abelian schemes is flat, over every base (§2.3).
- `TauCeti.AlgebraicGeometry.AbelianVariety` (AbelianVariety/Basic.lean), `TauCeti.AlgebraicGeometry.AbelianVariety.dim`,
  `TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`,
  `TauCeti.AlgebraicGeometry.AbelianVariety.isCommMonObj`, `TauCeti.AlgebraicGeometry.AbelianVariety.smooth`
  (AbelianVariety/Basic.lean: the abelian variety of a proper geometrically integral group object over a field,
  with that group object, and its commutativity and smoothness, §1.1 (a2)),
  `TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim` (AbelianVariety/TangentSpace.lean),
  `TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny` (AbelianVariety/Isogeny/Basic.lean),
  `TauCeti.AlgebraicGeometry.AbelianVariety.image`, `TauCeti.AlgebraicGeometry.AbelianVariety.toImage`,
  `TauCeti.AlgebraicGeometry.AbelianVariety.imageι`, `TauCeti.AlgebraicGeometry.AbelianVariety.toImage_imageι`
  (AbelianVariety/Image.lean), `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`
  (AbelianVariety/FaithfullyFlat.lean), `TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_of_surjective_of_dim_eq`
  (AbelianVariety/Isogeny/Dimension.lean): abelian varieties, their dimension, isogenies, images, flatness of
  surjective homomorphisms and the surjectivity criterion (§§1.1, 2.3).
- `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` (GroupScheme/KilledByRank.lean): a finite
  flat commutative group scheme of constant rank `n` is killed by `n`, over every base (§2.3 (killed)).
- `TauCeti.GroupScheme.factorisationDual`, `TauCeti.GroupScheme.comp_factorisationDual` and
  `TauCeti.GroupScheme.factorisationDual_comp` (GroupScheme/Isogeny/FactorisationDual.lean): for a locally finitely
  presented isogeny of commutative group schemes of constant degree `n` over any base, the unique `g` with
  `g ∘ f = [n]`, which also has `f ∘ g = [n]` (§2.3 (quasi-inverse)).
- `TauCeti.GroupScheme.degree`, `TauCeti.GroupScheme.degree_eq_finrank`, `TauCeti.GroupScheme.degree_pos`,
  `TauCeti.GroupScheme.finrank_hom_hom_left` and `TauCeti.GroupScheme.degree_comp` (GroupScheme/Degree.lean): for a
  finite flat homomorphism of group schemes over a base `S`, the degree at `s ∈ S` is the rank of the kernel, which
  is the rank of the homomorphism at the unit over `s`, and is positive; for a surjective one the rank at every
  point is the degree at its image in `S`, and degrees multiply under composition (§2.3 (positive degree), (rank),
  (degree of a composite)).
- `TauCeti.AlgebraicGeometry.LineBundleClass` (LineBundle/Class.lean) with
  `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`: `Pic` and pullback. `TauCeti.AlgebraicGeometry.LineBundleClass.pairing`
  and `TauCeti.AlgebraicGeometry.LineBundleClass.ParallelogramLaw` (LineBundle/GroupPairing.lean): over a field the
  pairing is the right side of the polarisation equation, and the parallelogram law, which holds for symmetric
  classes only, differs from the cube clause (§2.4, Checks); `TauCeti.GroupScheme.mumfordClass`
  (GroupScheme/Mumford/Class.lean): the Mumford class `m^*L − p₁^*L − p₂^*L + π^*e^*L`.
- `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (Cohomology/Basic.lean): `H¹(X, O_X)` (§1.2).
- `TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section` (Morphisms/Smooth/GeometricallyIntegral.lean): a
  connected smooth scheme over a field with a rational point is geometrically integral (§1.1 (a1)).
- `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι` (Morphisms/Flat/Fiber.lean): for `f : X → Y` finite and
  locally of finite presentation and `g : Y → S` with `X` flat over `S`, `f` is flat if its base change to every fibre
  of `g` is flat (Addition 1).
- `AlgebraicGeometry.Scheme.iterateFrobenius` (Frobenius/Iterate.lean), `AlgebraicGeometry.Scheme.Hom.iterateRelativeFrobenius`
  and `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom` (Frobenius/Twist.lean),
  `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom` (Frobenius/Relative.lean) and
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` (Frobenius/Smooth.lean): the
  `n`-fold absolute Frobenius, the iterated relative Frobenius and its group-scheme homomorphism, and the rank `p^g`
  of the relative Frobenius of a smooth morphism of relative dimension `g` (§3.5, Addition 4).
- `TauCeti.AlgebraicGeometry.EllipticCurveGeom.verschiebung` (EllipticCurve/Scheme/Geom/Frobenius/Isogeny.lean) and
  `TauCeti.AlgebraicGeometry.EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero`
  (EllipticCurve/Scheme/Geom/MulBy/Etale.lean): the Verschiebung of an elliptic curve and the étaleness of `[n]` on it
  for `n` invertible, the elliptic cases of Additions 4 and 6.
- `TauCeti.tangentKer` and `TauCeti.derivationLinearEquivTangentKer` (Algebra/AlgebraicGroup/Tangent/Basic.lean): for a
  commutative Hopf algebra over a ring and an algebra `B`, the kernel of reduction on `B[ε]`-points is `B`-linearly the
  module of derivations at the identity, the affine case of Addition 8; `TauCeti.FunctorOfPoints.tangentSpace`
  (FunctorOfPoints/Infinitesimal/TangentSpace.lean): the tangent space of a functor through dual numbers (§1.1 (g)).
- `AlgebraicGeometry.Scheme.Modules.frameTorsor` (LineBundle/FrameTorsor.lean): the `𝔾_m`-torsor of frames of an
  invertible sheaf, with units acting through inverses (§3.6, Checks).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A0.1 (abelian schemes, the points API, the field equivalence), §A0.3 (Picard inputs; (1) is (Rig)), §A1.1 (relative
dimension, locally constant), §A1.2 (rigidity, commutativity), §A1.5 (the cube and `[n]^*L`), §A1.8 (extension of
morphisms over Dedekind bases), §A2.1 (Raynaud's representability, `Pic⁰` smooth proper of the relative dimension of
`A`), §A2.2 (the dual abelian scheme, the doubly rigidified Poincaré bundle, base change, dual homomorphisms,
biduality, products), §A2.3 (the Mumford map), §A2.4 (ample cohomology and `deg φ_L = χ(L)²`), §A2.5 (polarisations),
§A2.10 (the Néron–Severi group), §A3.1 (isogenies over a base, surjectiveHom_flat), §A3.2 (multiplication maps; (1) is
§2.4 (multiplication) in each constant relative dimension), §A3.5 (dual isogenies, Cartier-dual kernels with the
fibre-coordinate convention, Weil pairings), §A6.1 (degrees, as degrees of function-field extensions and
multiplicative in equal dimensions: §2.3 (residue degree), (degree of a composite)), §A6.3 (images), §A6.5 (Poincaré
complete reducibility), §A6.16 (finiteness and torsion-freeness of the Néron–Severi group), §A7.2 (extensions by tori,
with the sign of the Conventions).

Sections this roadmap adds to AbelianSchemesAndArithmeticModuli:

- **§A1.10 (end of Layer A1), the isomorphism locus (Addition 1).** Let `A`, `B` be abelian schemes over a scheme `S`
  and `f : A → B` a homomorphism. (a) The set `U_f` of `s ∈ S` with `f_s` an isomorphism is open, and `f` is an
  isomorphism over it. (b) `U_f` is also closed; so over a connected base, `f` is an isomorphism as soon as one fibre
  is. Route for (a): the kernel `K` of `f` is a closed subgroup, proper over `S`; the set `U₀` of `s` with `K_s` finite
  is open, being the complement of the image under the proper `K → S` of the closed complement of the quasi-finite
  locus (Mathlib `AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`), and `K` is finite over `U₀` (Mathlib
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`); by Nakayama's lemma for the finite algebra of `K`,
  the set `U ⊆ U₀` where its fibre rank is `1` is open, and over `U` the zero section of `K` is an isomorphism, so
  every `f_s` with `s ∈ U` is a monomorphism, proper, hence a closed immersion (EGA4-4, Corollaire 18.12.6). On the
  open `U′ ⊆ U` where the relative dimensions of `A` and `B` agree (§A1.1), `f_s` is a closed immersion of smooth
  connected schemes of equal dimension, an isomorphism; conversely an isomorphic fibre lies in `U′`, so `U′ = U_f`;
  `f` is finite over `U′`, of finite presentation, with `A` flat, so it is flat by the fibrewise criterion (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`), and an isomorphism over `U′` (EGA4-4, Corollaire 17.9.5).
  Route for (b): for `S` locally Noetherian, a specialisation `s′ ⇝ s` with `s′ ∈ U_f` is realised by a morphism
  `Spec R → S` from a discrete valuation ring (Stacks, Tag 054F); over `Spec R` the inverse of `f` on the generic fibre
  extends uniquely (§A1.8 (2)), and uniqueness of extensions makes both composites the identity, so `f_s` is an
  isomorphism after a field extension, hence an isomorphism (Mathlib
  `AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`). An open subset of a locally
  Noetherian scheme stable under specialisation is closed: on a Noetherian affine open, a point of the closure of the
  open set specialises the generic point of one of its finitely many irreducible components. A general base reduces to
  a Noetherian one by Noetherian approximation (SchemeAndStackFoundations §0.9), `A`, `B` and `f` being of finite
  presentation and `U_f` the preimage of the corresponding locus. Checks: for `f = id`, `U_f = S`; for `f = [n]`,
  `n ≠ ±1`, on an abelian scheme of positive relative dimension `U_f = ∅`, and on the abelian scheme `S` of relative
  dimension `0`, `U_f = S` for every `n`, `p` included; multiplication by `p` on `𝔾_a` over `ℤ_(p)` is an isomorphism
  exactly on the generic fibre, open and not closed, so (b) needs properness. *Needs:* §§A1.1 and A1.8;
  SchemeAndStackFoundations §0.9; Mathlib `AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`,
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`,
  `AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`; Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`.
- **§A2.11 (end of Layer A2), the duality locus (Addition 2).** Let `A`, `B` be abelian schemes over a scheme `S` and
  `P` a class on `A ×_S B` trivial on both axes, for instance a biadditive class; rigidify it along both zero sections,
  the two trivialisations agreeing at `(0, 0)`. The set of `s ∈ S` at which the classifying map `B_s → (A_s)^∨` of
  §A2.2 is an isomorphism is open and closed, and the classifying homomorphism `B → A^∨` is an isomorphism over it.
  Route: `b ↦ P|_(A × b)` is a morphism to the rigidified Picard scheme sending `0` to `0`, into the identity component
  as the fibres of `B` are connected, and a homomorphism by §A1.2 (1); apply §A1.10 to it. Checks: for `P` the
  Poincaré class of `A × A^∨` the locus is `S`; for `P = 0` and `A` of positive relative dimension it is empty.
  *Needs:* §§A1.2, A1.10 and A2.2.
- **§A2.12 (end of Layer A2), biextensions by the multiplicative group (Addition 7).** (a) A biextension of `(X, Y)`,
  commutative group schemes over `S`, by `𝔾_m` is a line bundle `L` on `X ×_S Y` with isomorphisms
  `L_(x+x′, y) ≅ L_(x, y) ⊗ L_(x′, y)` and `L_(x, y+y′) ≅ L_(x, y) ⊗ L_(x, y′)` on sections (the two partial composition
  laws), each associative and commutative, compatible with each other, and trivial on the axes; morphisms are the
  isomorphisms of line bundles respecting both laws; biextensions pull back along homomorphisms, commute with base
  change and with exchange of the factors; for an `S`-point `x` of `X`, the `𝔾_m`-torsor of frames of `L` restricted to
  `x × Y`, `𝔾_m` acting by scaling, with the second law, is a commutative extension of `Y` by `𝔾_m`, the row extension
  at `x`. (b) For abelian schemes `X`, `Y` over any `S`, a line bundle on `X ×_S Y` trivial on the axes whose two
  additivity bundles are trivial carries exactly one biextension structure with a given unit at the origin; the
  morphisms between two biextensions are exactly the isomorphisms of the line bundles that are trivial at the origin,
  each unique; `(1 × g)^*B ≅ (f × 1)^*C` defines adjoint pairs; the Mumford bundle of §A2.3 and the Poincaré bundle of
  §A2.2 are examples. (c) Row operations: for a morphism of biextensions over an adjoint pair `(f, g)`, the row
  extension at `x` pulls back to the row extension at `f x`; the Baer sum of the row extensions at `x` and `x′` is the
  row extension at `x + x′`; the row extension at `x = 0` is split by the units of the first law, and this is its only
  splitting when `Hom(Y, 𝔾_m) = 0`. (d) Lifting criterion: a `T`-point `y` of `Y` lifts to the row extension at `x`
  exactly when the line bundle `L_(x, y)` on `T` is trivial. Route: (a) is a definition (SGA7VII, Exposé VII, for the
  notion over a general site); (b) the structure is the unique trivialisation of the additivity bundles normalised at
  the origin, unique by §A0.3 (1) (units of an abelian scheme come from the base, after any base change), so
  associativity, commutativity and compatibility hold, each being an identity between two such trivialisations that
  agree at the origin; (c) and (d) are the definitions of extensions, Baer sums and splittings read through the laws,
  with torsors and their sections from SchemeAndStackFoundations §1.15. Checks: the trivial line bundle with the
  identity laws is a biextension whose row extensions are split; on `E × E`, the Mumford bundle of `O(0)` is a
  biextension, `(1 × φ_(O(0)))^*` of the Poincaré biextension. *Needs:* §§A0.3, A1.2, A2.2 and A2.3;
  SchemeAndStackFoundations §1.15.
- **§A3.14 (end of Layer A3), line bundles with trivial pullback along an isogeny (Addition 3 (i)).** Let `f : A → B`
  be an isogeny of abelian schemes over a scheme `S` with kernel `H`. The rigidified line bundles `M` on `B` with `f^*M`
  trivial correspond bijectively and additively to the characters `H → 𝔾_m`: in a trivialisation of `f^*M` the sections
  of `M` are the functions `F` on `A` with `F(v + h) = χ(h)·F(v)`, and the character `χ` does not depend on the
  trivialisation, by §A0.3 (1); conversely a character descends the trivial bundle along the `H`-torsor `f`. On the
  points of `ker f^∨` this is the isomorphism `β : ker f^∨ ≅ H^D` of §A3.5 with its fibre-coordinate convention, and every
  such `M` is such a point. Route: `f` is an `H`-torsor (§A3.1); descent data on `O_A` along it are functions on `H ×_S A`
  satisfying the cocycle condition, which by §A0.3 (1) for `A_H → H` are characters of `H`; descent along torsors is
  SchemeAndStackFoundations §1.15. Checks: for `f = id` the group is trivial; for `f = [2]` on an elliptic curve over an
  algebraically closed field of characteristic `≠ 2`, the four characters of `E[2]` correspond to the four line bundles
  `O([t] − [0])`, `t ∈ E[2]`. *Needs:* §§A0.3, A3.1 and A3.5; SchemeAndStackFoundations §1.15.
- **§A7.10 (end of Layer A7), the boundary form of `A^∨[n]` and splittings (Addition 5).** Let `A` be an abelian scheme
  over a scheme `S` and `n ≠ 0`; for `y ∈ A^∨(S)` let `E_y` be the extension of `A` by `𝔾_m` with class `y` (§A7.2 with
  `T = 𝔾_m`, `X = ℤ`, `c(1) = y`). (i) Boundary form: the map from the characters of `A[n]` to extension classes,
  `c ↦` the push-out of `0 → A[n] → A → A → 0` (the last map `[n]`) along `c`, is an isomorphism of fppf sheaves
  `Hom(A[n], 𝔾_m) ≅ A^∨[n]`, inverse to `β : ker([n]^∨) ≅ A[n]^D` of §A3.5 for `f = [n]` (as `[n]^∨ = [n]`). (ii) Splitting:
  if the inclusion `A[n] → A` lifts to `E_y`, then `y = nz` for some `z ∈ A^∨(S)`; and for every character `c` of `A[n]`
  the point `y` of `c` in (i) has `ny = 0`, is `0` only if `c` is, and `E_y` has a homomorphism `s : A → E_y` over `[n]`
  whose restriction to `A[n]` is `c` followed by `𝔾_m → E_y`. Route: `Hom(A, 𝔾_m) = 0` (§A0.3 (1)) and
  `Ext¹(A, 𝔾_m) = A^∨` (§A7.2) make the Ext sequence of `0 → A[n] → A → A → 0`, in abelian sheaves on the big fppf site
  (SchemeAndStackFoundations §§2.9 and 2.9a; Mathlib `CategoryTheory.Abelian.Ext`), read
  `0 → Hom(A[n], 𝔾_m) → A^∨ → A^∨ → Ext¹(A[n], 𝔾_m)`, the middle map `[n]`, the last restriction of `E_y` to `A[n]`; this gives
  (i), the inverse to `β` because the functions of weight one on the push-out are the functions `F` on `A` with
  `F(v + h) = c(h)·F(v)`, and the first clause of (ii) over `S` itself. The second clause: the push-out is
  `(𝔾_m × A)/{(c(h), −h)}`, `s(a)` is the class of `(1, a)`, and `s(h)` that of `(c(h), 0)`. Checks: for `n = 1`, both
  sides of (i) are `0`; for an elliptic curve over an algebraically closed field of characteristic `≠ 2` and `n = 2`, the
  four characters of `E[2]` correspond to the four points of `E^∨[2]`. *Needs:* §§A0.3, A3.5 and A7.2;
  SchemeAndStackFoundations §§2.9 and 2.9a; Mathlib `CategoryTheory.Abelian.Ext`.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

§1.1 (points, commutative group schemes over a field, good groups, abelian varieties, Lie algebras, line classes and
cohomology, with the description of the formal library's objects and what would identify them), §1.2 (families, the
representing predicate and duality with a Poincaré class, its consequences (c) (i)–(vii) and the comparison (d)), §2.3
(representability for smooth projective pointed varieties), §2.4 (the tangent space of a representing group) and §3.6
(abelian quotients and the splitting (b) of finite homomorphisms, which is §2.4 (split) for closed immersions), for
§§1.1, 1.2, 2.4 and 3.7.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§10.1 (projective morphisms) and §10.4 (abelian varieties and the duality predicate of the statement file), for §§1.1
and 2.4; §§10.6 and 10.7 are named in the section on provenance only.

### From TauCetiRoadmap.JacobianChallenge

§E.1 (cube and square), §E.2 (abelian varieties are projective; commutativity), §E.3 (the dual abelian variety), §E.5
(polarisations), §E.7 (multiplication by `n ≠ 0` is finite locally free of degree `|n|^(2g)`, étale iff `n` is nonzero in
the field).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§7.2 (`universal_functions`: for a proper flat finitely presented morphism with geometrically reduced and geometrically
connected fibres, `O_T → (f_T)_*O` is an isomorphism for every `T`), the general form of (Rig), through
AbelianSchemesAndArithmeticModuli §A0.3 (1).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.9 (limits and Noetherian approximation), §1.15 (torsors), §§2.9 and 2.9a (the big fppf site and its sheaves
`𝔾_m`), §3.8 (`invariant_differentials`: `Ω¹_(G/S) ≅ π^*e^*Ω¹_(G/S)` for a group scheme), §4.1 (`smooth_lifting_torsor`,
`etale_iff_formallyEtale`).

Section this roadmap adds to SchemeAndStackFoundations:

- **§3.15 (end of Layer 3), tangent modules of a group scheme over a base (Addition 8).** Let `G` be a group scheme over
  a scheme `S`, `R` a ring and `s` an `R`-point of `S`, and `ω_G = e^*Ω¹_(G/S)` (§3.8). The kernel of the reduction
  `G(R[ε]) → G(R)` on points over `s` is a group under the group law of `G`; the map to `Hom_R(s^*ω_G, R)` given by the
  universal property of differentials is a group isomorphism, `R`-linear for the action of `a ∈ R` through `ε ↦ aε`,
  natural in `G` and in `R` and compatible with base change of `G`. For `G` smooth these are the sections over
  `Spec R` of the pullback of `Lie(G) = Hom(ω_G, O_S)`, so for `s` an open immersion the sections of `Lie(G)` over the
  affine open `s(Spec R)`, compatibly with restriction. Route: a point of `G` over `R[ε]` reducing to the zero section
  over `s` is an `R`-linear map `s^*ω_G → R` by the universal property of differentials; `R[ε] ×_R R[ε] =
  R[ε₁, ε₂]/(ε₁, ε₂)²` gives the addition, and the group law agrees with it on the kernel because it restricts to the
  identity on `G × {0}` and on `{0} × G`; for `G` smooth `ω_G` is finite locally free, so forming `Hom(ω_G, O_S)`
  commutes with pullback along `s`. The affine case, a commutative Hopf algebra over a ring, is Tau Ceti's
  `TauCeti.derivationLinearEquivTangentKer`. Checks: for `G = 𝔾_m` over `Spec R`, the kernel is `{1 + bε}`, with
  `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε` and `ω_G = R·du/u`, so both structures give `R`; for `G = 𝔾_a`, the kernel `{bε}`
  with the addition of `𝔾_a`. *Needs:* §3.8; Tau Ceti `TauCeti.derivationLinearEquivTangentKer`; Mathlib `DualNumber`.

### From TauCetiRoadmap.GroupSchemesOverABase

§4.9 (`exists_flat_closedImmersion_factorization`: a homomorphism of groups over a field is a faithfully flat
homomorphism followed by a closed immersion), for §2.3 (image).

Section this roadmap adds to GroupSchemesOverABase:

- **§5.6 (end of Layer 5), multiplication by an invertible integer is étale (Addition 6).** For a smooth commutative
  group scheme `G` over any scheme `S` and an integer `n` invertible in `Γ(S, O_S)`, `[n] : G → G` is étale. Route: `[n]^*`
  acts on `ω_G = e^*Ω¹` by `n`, an isomorphism, and `Ω¹_(G/S) ≅ π^*ω_G` (SchemeAndStackFoundations §3.8,
  `invariant_differentials`) makes `[n]^*Ω¹ → Ω¹` an isomorphism; so on a first-order thickening `T → T′` of affine
  schemes with ideal `I`, `a′ ↦ [n] ∘ a′` is a bijection from the lifts of `a : T → G` to those of `[n] ∘ a`, torsors under
  `Hom(a^*Ω¹, I)` and `Hom(a^*[n]^*Ω¹, I)` (SchemeAndStackFoundations §4.1, `smooth_lifting_torsor`); `[n]` is formally
  étale and locally of finite presentation, hence étale (SchemeAndStackFoundations §4.1, `etale_iff_formallyEtale`). The
  case of elliptic curves is Tau Ceti's `TauCeti.AlgebraicGeometry.EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero`,
  that of abelian schemes AbelianSchemesAndArithmeticModuli §A3.2 (1). Checks: `[n]` on `𝔾_m` over `ℤ[1/n]` is étale;
  `[p]` on `𝔾_a` over `𝔽_p` is `0`, not étale, `p` not being invertible; the base need not be Noetherian. *Needs:*
  SchemeAndStackFoundations §§3.8 and 4.1.

### From TauCetiRoadmap.ModularCurves

§0.2 (finite locally free commutative group schemes and Cartier duality; such a group of rank `N` is killed by `N`) and
§0.10 (quotients by finite locally free subgroups, exact as fppf sheaves), for §2.3.

### From TauCetiRoadmap.FunctorOfPoints

§4.4 (the functor of points of a scheme is locally representable) and §5.1 (tangent spaces of functors through dual
numbers, their module structure, and the comparison with differentials), for §1.1 (g).

### From TauCetiRoadmap.ShimuraCompactifications

§6.18 (the relative Frobenius `F : G → G^(p)` and the Verschiebung `V : G^(p) → G` of a commutative group scheme flat and
of finite presentation over an `𝔽_p`-scheme, with `V ∘ F = [p]`, `F ∘ V = [p]`, naturality and base change; for `G`
smooth of relative dimension `g`, `F` finite locally free of degree `p^g` and `V` unique).

Section this roadmap adds to ShimuraCompactifications:

- **§6.19 (end of Layer 6), iterated Frobenius and Verschiebung (Addition 4).** Let `G`, `S`, `F`, `V` be as in §6.18. For
  `n ≥ 1` let `F_n : G → G^(pⁿ)` be the `n`-fold relative Frobenius and `V_n : G^(pⁿ) → G` the composite of the
  Verschiebungen of `G^(pⁿ⁻¹)`, …, `G^(p)`, `G`. Then `V_n ∘ F_n = [pⁿ]_G` and `F_n ∘ V_n = [pⁿ]`; for `G` smooth of relative
  dimension `g`, `F_n` is finite locally free of degree `p^(ng)`, an epimorphism of fppf sheaves, and `V_n` is the only
  homomorphism with `V_n ∘ F_n = [pⁿ]_G`. Route: induction on `n`, with `V_n ∘ F_n = V_1 ∘ [pⁿ⁻¹] ∘ F_1` and
  `F_n ∘ V_n = F′ ∘ [p] ∘ V′`, `F′`, `V′` the `(n − 1)`-fold maps of `G^(p)`; ranks multiply; a finite locally free
  surjection is an fppf epimorphism, which gives uniqueness. Tau Ceti has `F_n` as a homomorphism
  (`AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`) and the rank `p^g` of `F_1`
  (`AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`), and the Verschiebung of an
  elliptic curve (`TauCeti.AlgebraicGeometry.EllipticCurveGeom.verschiebung`). Checks: for `G = 𝔾_m`, `F_n` is
  `x ↦ x^(pⁿ)` and `V_n = 1`; for a supersingular elliptic curve, `F_n` has degree `pⁿ`. *Needs:* §6.18; Tau Ceti
  `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`,
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`.

### From TauCetiRoadmap.HodgeTateAndCanonicalSubgroups

§0.27 (the Verschiebung `V_A = (F_(A^∨))^∨ : A^(p) → A` of an abelian scheme over an `𝔽_p`-scheme, with `V ∘ F = [p] = F ∘ V`,
its agreement with the Verschiebung of ShimuraCompactifications §6.18, its compatibility with base change, and
`deg V = p^g`), Addition 3 (ii), for §3.5.

## References

- **OAI26lib** — OpenAI, formal library accompanying the OpenAI Math Release preprints (github.com/openai/math, folder
  lean/OAI), machine-written and not refereed, read as text: the files named in the section on provenance.
- **OAI26TCD** — OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release preprint,
  December 19, 2026 edition, not peer reviewed: Proposition 13.2 with its proof (pp. 62–63), §13.2.2 (p. 64), Lemma 13.7
  with its proof (p. 65), §13.3.1 (p. 68), §13.4.1 (p. 70).
- **EGA4-4** — A. Grothendieck and J. Dieudonné, *Éléments de géométrie algébrique IV. Étude locale des schémas et des
  morphismes de schémas (Quatrième partie)*, Publ. Math. IHÉS 32 (1967): Corollaire 17.9.5 (p. 80), Corollaire 18.12.6
  (p. 182).
- **Stacks** — The Stacks project authors, *The Stacks project*, chapter Properties of Schemes, Lemma 28.5.10 (Tag 054F).
- **SGA7VII** — A. Grothendieck, *Biextensions de faisceaux de groupes*, SGA 7 I, Exposé VII, Lecture Notes in Mathematics
  288 (1972), cited by its locator.
