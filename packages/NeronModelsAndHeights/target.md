Verdict: design
Name: NeronModelsAndHeights
Base: none
Owner: none

## Scope

NeronModelsAndHeights is Part I of a two-part roadmap. Part II is the open board target
TARGET-NeronModelsAndHeightsPartII (#45399: Frobenius polynomials, local factors, heights,
regulators, Mordell–Weil). Part II consumes this part and is not merged into it. The family serves
DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015). The formal library behind the
joints of DIV §10.7 (the filing's "top §12(a)") states the Néron models, identity components and
volumes of its function-field route in the shape restated here. Like
DivisorClassesOnSurfacesOverFiniteFieldsPartII (DIV-II, PR #8589) and the board design
AbelianDualityAndLifting (ADL, #45481), this roadmap restates, in the shape the formal library
OAI26lib gives them, statements about that library's own objects over the base curves of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (DIV-III, PR #8864). Each statement gets a route
through the tree.

The roadmap owns:

- **The line over `𝔽_p` and two tools on bases (filed §1).** The Laurent rings `G_p = 𝔽_p[T, T⁻¹]`
  and `L_p = 𝔽_p((T))`, coefficientwise maps, the signs of the two ends and the end maps
  `R[T, T⁻¹] → R((T))` (§1(a)). The base `Line_p` (`ℙ¹` over `𝔽_p`), its torus inclusion
  `j : Spec G_p → ℙ¹`, the ends `0`, `∞` as places, and the window of the line (§1(b)).
  Over-covers of a cover of bases between windows (§1(c)). The class of base tools (§1(d)):
  (i) every nonempty open of a base contains a window that is the full pull-back of the torus
  under a cover of bases `B → Line_p`, étale over the torus; (ii) every nonempty open has places of
  every large degree. Both have complete routes, with the lemma that no place of degree dividing
  `n` lands in the torus under an Artin–Schreier map.
- **Néron models over the base curves (filed §2).** The Néron mapping property relative to
  `i : S → B`. Néron models of a commutative group over `Spec K`, in the library's shape: a
  commutative group over `X`, smooth, with a cartesian arrow of groups along `η`. The count
  `c_v(G)` of Galois-fixed geometric components. The class of Néron models (headline): existence,
  quasi-projectivity, an abelian scheme over an open containing `η`, and bijectivity of
  `N(s) → N(t)` along every local map `O_v → R` to a discrete valuation ring with `m_v R = m_R`.
  The collection's construction is recorded as a T2 outline. The comparisons with DIV §10.4, with
  NeronModelsAndSemistableAbelianVarieties (NM) §§1.1–1.2 and Tau Ceti's marked Néron models, and
  with the manuscript are part of the roadmap.
- **Identity models (filed §3).** Evaluation of sections. Identity models of a Néron model: good,
  quasi-projective, an open immersion homomorphism into `N`, with unique extension of
  homomorphisms from good groups, injective evaluation with finite cokernel, and lifting of
  cartesian arrows. Their class, proved from the class of §2(b).
- **The Lie bundle and volumes (filed §4).** `Ω¹_{X/S}`, `ω_G = e^*Ω¹_{G/S}`, `Lie G = ω_G^∨` for
  smooth `G`. The Euler characteristic `χ(G)` over a base, the local volume
  `vol_v(G) = #G(κ(v))/#Lie_v(G)` and `volume(G, E) = q^χ(G)·∏_{v∈E} vol_v(G)`.
- **Three additions to NeronModelsAndSemistableAbelianVarieties, labelled (A1)–(A3)** and written
  in the Needs of filed §1. Their homes, and the clauses already stated elsewhere, are under
  Suppliers. Consumers cite them by these labels, so the labels must survive the design.

Boundaries.

- What the tree has is cited, not planned again. This covers the mapping property, marked models,
  uniqueness, the group law, extension of homomorphisms, abelian schemes as Néron models,
  existence over connected Dedekind schemes, étale base change, the differential lattice, the
  open identity model and the component group (NM §§1.1–1.11, 2.1, 2.2, with Tau Ceti's
  `TauCeti.AlgebraicGeometry.Neron.NeronModel` API). It also covers the identity component over
  a base (GroupSchemesOverABase §0.2), étale coordinates, perfect-field regularity, cohomology
  finiteness and invariant differentials (SchemeAndStackFoundations §§0.8, 2.5, 2.6, 3.8, 4.13),
  extension of morphisms from a dense open (AlgebraicCurves §12G (i)) and places of bounded degree
  (AlgebraicCurves §5.6). Bases, places, completions, windows and covers come from DIV-III 1.1.
  The Néron models, `c_v` and volume data of the statement file are DIV §10.4. `Lie 𝒜` and
  `χ(B, Lie 𝒜)` are DIV §4.5. (R₀) is DIV §10.6 and ResolutionInPositiveCharacteristic (RPC) §8.1,
  and smooth models over a curve are RPC §9.2(c).
- The class of the dual (ADL 2.4, filed "ADL §4") and (R₀) enter only as hypotheses of the
  collection's closed term for §2(b). The general routes proposed below (G1, G2) need neither.
- Not here: the charts of the line, lifts through completions and the completed local rings at
  the ends. Those belong to CrystalsAndSyntomicWindowsPartVII §1, a downstream consumer, and must
  be named only under Downstream consumers. Part II's statements are also not here.
- Frobenius polynomials, local factors, heights, regulators and Mordell–Weil belong to Part II.
  Nothing of Part II is used here.

Organisation and numbering. Eleven board targets, Part II among them, cite this part by filed §-ids:
§1, §1(a), §1(b), §1(c), §1(d), §§1–2, §§1–4, §2(a), §2(b), §3(b), §3(c), §4(c), and by the
addition labels (A1)–(A3) (Consumers). So the filed §N becomes the section with minor id `N` and
clause letters are kept (`§2(b)` = x.2(b)), as in the sibling designs. A layering derived from the
mathematics, worked back from the headline, is:

- Layer 1: the line and base tools (1.1).
- Layer 2: Néron and identity models (2.2, 2.3).
- Layer 3: the Lie bundle and volumes (3.4). It depends on no part of Layer 2, so the design may
  order it before Layer 2 if it renumbers the layers but keeps the minor ids.

Statuses as filed:

- T1: route complete from Mathlib, Tau Ceti, the cited roadmaps, the additions and earlier
  sections.
- T2: exact statement, the library's route outlined.
- "Proved in the collection's Lean development" only for declarations with closed terms.

The library works in universe 0 (`k : Type`, `Scheme.{0}`; checked in NeronModels/Definition.lean
and Identity.lean). A statement made in one universe `u` must say that the universe-0 case is a
target beside it and is what the closed-term status refers to.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0, folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD (FF below). GF = FF/GlobalFunctionFields and
NMF = FF/NeronModels. Closed terms are in FF/Assembly/BirchSwinnertonDyer.lean (ASM). The filed
line locators in the fourteen files read were checked at that commit and all match (report). The
other filed files are to be checked by the design.

**As filed (the library's shape).**

1. *The class of Néron models (2.2(b), headline; NMF/Spec.lean, class Neron; closed term
   Neron.functionBSD, ASM 116–120, taking DualTheory.functionBSD and
   Resolution.Available.functionBSD).* For every base `B` (DIV-III 1.1) and every abelian variety
   `A` over `K`:
   - (1) `A` has a Néron model (2.2(a));
   - (2) every Néron model `N` is quasi-projective over `X`;
   - (3) there is an open `U ∋ η` over which `N` is an abelian variety (good and strongly
     projective);
   - (4) for every place `v`, every discrete valuation ring `R` with fraction field `F` and every
     ring map `φ : O_v → R` with `φ(m_v)R = m_R`, with `s` the `R`-point of `X` through `φ` and
     `t` its `F`-point, `N(s) → N(t)` is bijective.

   Status T2 given the class of the dual and (R₀). The collection's route goes through a
   projective model `Y` built from the smooth model of RPC §9.2(c) (filed "RPC §4(d)"), test points
   by a gauge order, an encoding of translations through the Cube clause, and closure. Steps
   (ii)–(iv) are outlined only.
2. *The class of identity models (2.3(c); NMF/Identity.lean, structure IdentityModel and class
   NeronIdentity; closed term NeronIdentity.functionBSD, ASM 153–156, taking Neron.functionBSD).*
   Every Néron model of every abelian variety over `K` has an identity model (2.3(b)).
   2.3(b) asks for:
   - `G` good and quasi-projective over `X`;
   - an open-immersion homomorphism `ι : G → N` compatible with the arrows from `A`;
   - unique extension of homomorphisms from good `H` with a cartesian arrow along `η`;
   - `ev_c : G(X) → A(K)` injective with finite cokernel;
   - lifting of cartesian arrows from good groups over any `T → X`.

   Status T1 given 2.2(b), with the route through GroupSchemesOverABase §0.2, NM §2.1 and (A2).
3. *The class of base tools (1.1(d); GF/Spec.lean, class BaseTools; closed term
   BaseTools.functionBSD, ASM 185–187, no class argument).*
   - (i) For every base `B` and nonempty open `U ⊆ X` there are a cover of bases `f : B → Line_p`,
     a window `w` of `B` with image in `U`, and an étale over-cover `h` of `f` from `w` to the
     window of the line.
   - (ii) For every base `B`, nonempty open `U` and `n ∈ ℕ` there is a place `v ∈ U` with
     `deg v > n`.

   Status T1, with the routes of filed §1(d), the Artin–Schreier lemma included
   (GF/Tools.lean, GF/Finite.lean).
4. *The Lie bundle (3.4(a), (b); FF/LieAlgebras/Bundle.lean).* For smooth `f`, `Ω¹_{X/S}` is a
   vector bundle, free near `x` on `dz_1, …, dz_r` for étale chart coordinates. For a smooth
   commutative group `G` over `S`, `ω_G` and `Lie G = ω_G^∨` are vector bundles. Status T1. The
   library's differentials are its own logarithmic sheaf with trivial log structures. The
   comparison with Kähler differentials is TR/Geo/Log/Kaehler.lean and enters only as provenance.
5. *Definitions with their stated properties:* 1.1(a)–(c), 2.2(a) (with `c_v`), 2.3(a), and 3.4(c)
   (`χ(G)`, `vol_v`, `volume`; NMF/Volume.lean, lieEuler, localVolume, volume).
6. *The additions (A1)–(A3)*, each with its filed route, homes as filed:
   - (A1): NM after §1.10. On a Dedekind scheme with perfect residue fields at closed points, given
     a proper flat regular model, `N(R) → N(F)` is bijective along every local map
     `O_{S,s} → R` with `m_s R = m_R`.
   - (A2): NM after §2.2. On a connected Dedekind scheme, `N⁰(S)` has finite index in `N(S) = A(K)`,
     with the quotient embedded in `∏_{t∈T} Φ_t(κ(t))`.
   - (A3): NM after §1.11. For a smooth group scheme `G/S`, `Lie(G) = Hom(e^*Ω¹_{G/S}, O_S)` is
     locally free of rank the relative dimension along `e` and commutes with every base change.
     For `S` proper over a field, `χ(S, Lie G)` is defined.

**General forms (final targets beside the filed ones).**

- *G1, ramification-index-one base change of Néron models (generalises (A1) and 2.2(b)(4)).*
  Setting: `S` a connected Dedekind scheme, `A` an abelian variety over its function field `K`
  with Néron model `N`, `s` a closed point, and `O_{S,s} → R` a local map to a discrete valuation
  ring with `m_s R = m_R` and residue field separable over `κ(s)`. Then `N ×_S Spec R` is a Néron
  model of `A ×_K Frac R`. Hence `N(R) → A(Frac R)` is bijective, with no regular proper model.

  At the base curves every residue field `κ(v)` is finite, hence perfect, so separability is
  automatic and G1 gives 2.2(b)(4) without (R₀). Source: Bosch–Lütkebohmert–Raynaud, §7.2,
  Theorem 1, the theorem whose part (ii) NM §1.7 already uses for the completion. That source is
  uncertified (paywalled, not read here), and the design must confirm the hypotheses or give a
  route. Natural home: NM after §1.10, generalising its étale case. (A1) stays a final target as
  filed, and becomes a corollary of G1 by the mapping property for `Spec R`.
- *G2, quasi-projectivity of Néron models over every Dedekind scheme (generalises 2.2(b)(2)).*
  For every connected Dedekind scheme `S` and every abelian variety over its function field, the
  Néron model is quasi-projective over `S`. Source: Bosch–Lütkebohmert–Raynaud, §6.4, Theorem 1
  (Raynaud's theorem on quasi-projectivity of smooth group schemes), uncertified and not read
  here. NM has no statement on quasi-projectivity (searched, report). Natural home: NM Layer 1 or
  2, as a planned addition. The filed 2.2(b)(2) stays a final target as filed, over the base
  curves, with the collection's T2 route.
- *G3, the classes over every connected Dedekind scheme.* With G1 and G2, fields (1) and (3) of
  2.2(b) are NM §§1.4, 1.8, 1.9 and 1.10, field (2) is G2 and field (4) is G1. So the class of
  Néron models holds for every connected Dedekind scheme by a T1 route through the tree given G1
  and G2. In the same way the class of identity models holds over every connected Dedekind scheme
  (GroupSchemesOverABase §0.2, NM §2.1, (A2) and G2). The design should give this tree route
  beside the collection's route and say which one carries each status.
- *G4 (optional), places of large degree on every scheme of finite type over a finite field.*
  1.1(d)(ii) holds for every nonempty open of a positive-dimensional irreducible scheme of finite
  type over a finite field, by the same route: finitely many points over `𝔽_{p^{n!}}`, Jacobson,
  infinitely many closed points. Only if a consumer needs it.

## Suppliers

On main (all earlier than any open roadmap):

- NeronModelsAndSemistableAbelianVarieties:
  - §§1.1–1.5 (mapping property, marked models, extension, uniqueness, group law);
  - §§1.6–1.7 (weak models and smoothening, for comparison);
  - §1.8 (abelian schemes are Néron models), §1.9 (spreading out and Dedekind existence);
  - §1.10 (étale base change), §1.11 (`ω_M`, rank `g`, `affine_colie`);
  - §2.1 (open identity model `M⁰` over a connected Dedekind base), §2.2 (component group
    `π₀(G/k)`, `Φ(k)` = Galois-fixed);
  - §6.4a (component map, prose) and §6.4b (`0 → G(S) → A(F) → ⊕Φ`, over opens of `Spec 𝒪_F`).
  It is home of (A1)–(A3), G1 and G2.
- GroupSchemesOverABase §0.2 (`exists_identityComponent` for every smooth `G` over any `S`; it needs
  no finiteness of the non-connected fibres).
- SchemeAndStackFoundations:
  - §0.8 (`flat_over_dedekind`; `etale_coordinates`, Tau Ceti
    `AlgebraicGeometry.Smooth.exists_etale_affineSpace`);
  - §2.5 (`noetherianSpace_vanishing`), §2.6 (finite cohomology over proper Noetherian bases);
  - §3.8 (`invariant_differentials`), §4.13 (`regularLocus_eq_smoothLocus` over a perfect field).
- AlgebraicCurves §5.6 (finitely many places of bounded degree) and §12G (i) (extension from a dense
  open). FunctionFieldArithmetic §5.1 for comparison.
- AbelianSchemesAndArithmeticModuli §A1.3 (`Lie(A/S) = ω_A^∨`, locally free of rank `g`, arbitrary
  base change: the abelian-scheme case of (A3)).
- FunctorOfPoints §5.1 (tangent spaces by dual numbers, `tangentSpaceEquivDifferentials`) and
  JetSchemesAndArcSpaces §5.2 (for every group scheme over `S`, the kernel of the first truncation
  is the vector group of `ω_G`). These are the dual-number side of the comparison in 3.4 and (A3).
- ShimuraCompactifications §6.1 (`SemiAbelianScheme.hodgeBundle`, the semi-abelian case of (A3),
  for comparison only).

Open roadmap pull requests earlier in the merge order (cite at their heads; numbering has moved):

- DivisorClassesOnSurfacesOverFiniteFields (PR #8015, order 536):
  - §10.4 (bases, places, completions; Néron models, `c_v(M)` and volume data of the statement
    file; filed "top §3(e)");
  - §10.6 ((R), (R₀); filed "top §5");
  - §4.5 (`Lie 𝒜`, `χ(B, Lie 𝒜)`, `c_v`: the tree's form of 3.4(c) for the Néron model);
  - §10.7 (joints; filed "top §12(a)", prose only).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864, order 537):
  - 1.1 (bases, places, completions, windows, covers; filed "DIV-III §1", with 1.1(a) Jacobson and
    finite closed sets and 1.1(c) last sentence finite points over finite local rings);
  - Conventions "Group schemes" (commutative group schemes over `S`, abelian varieties). The filed
    "DIV-III §2(b)" does not exist at the head: Layer 2 there is Ш, so the citation must move to
    the Conventions and to ADL 1.1.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR #8589, order 538): 1.1 (groups over a field,
  good, abelian variety, `Lie(G)` by dual numbers; filed "DIV-II §1(a)").
- ResolutionInPositiveCharacteristic (PR #7690, order 468): §8.1 ((R₀)_k; filed "RPC §3") and
  §9.2(c) (models over a curve, given (R₀)_k; filed "RPC §4(d)"). Both are prose in the routes of
  2.2(c), since they enter only the collection's route.

Board design, not on main and in no content PR (cite in prose and Dependencies only, never on a
Needs line; order NeronModelsAndHeights after it once it enters the merge order):

- AbelianDualityAndLifting (#45481, its triage file on the board). Filed ids map as follows:
  - "§1(a)" = 1.1(a) (groups over a base, good groups, cartesian arrows);
  - "§1(g)" = 1.1(g) (tangent modules `Tan(G, s)`);
  - "§4" = 2.4 (class of the dual, with the Multiplication and Cube clauses);
  - "Addition 8 of §1" keeps its label (tangent modules over a base, at SSF §3.8).

  On Needs lines the design can cite the tree owners in its place: the DIV-III Conventions,
  Mathlib `CategoryTheory.IsPullback` with `IsMonHom`, FunctorOfPoints §5.1 and
  JetSchemesAndArcSpaces §5.2.

Merge order: after DivisorClassesOnSurfacesOverFiniteFieldsPartII (538) and after
AbelianDualityAndLifting; before NeronModelsAndHeightsPartII and every consumer below.

Pinned libraries (each checked at the pin):

- Mathlib:
  - `LaurentPolynomial` (Algebra/Polynomial/Laurent.lean) and `LaurentSeries` (RingTheory/LaurentSeries.lean), for 1.1(a);
  - `Algebra.IsSmoothAt.of_formallySmooth_fiber` (RingTheory/Smooth/Fiber.lean; it asks the whole
    fibre to be formally smooth, which is why the (A1) route passes to an affine neighbourhood with
    smooth fibre);
  - `AlgebraicGeometry.Smooth`, `IsSeparated`, `QuasiCompact`, `CategoryTheory.GrpObj`,
    `CategoryTheory.IsCommMonObj`.
- Tau Ceti, for 1.1(b):
  - `TauCeti.AlgebraicGeometry.projectiveLine` with `TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`,
    proper and smooth of relative dimension one;
  - `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion` (the open, schematically dominant
    torus chart `Spec R[t, t⁻¹] → ℙ¹_R`, built in the second polynomial chart; the design must match
    it with the filed "chart at 0" and the ends);
  - `TauCeti.AlgebraicGeometry.projectiveLine.scalingBase`.
- Tau Ceti, for 2.2:
  - `TauCeti.AlgebraicGeometry.Neron.NeronMappingProperty` and `TauCeti.AlgebraicGeometry.Neron.NeronModel`;
  - `NeronModel.extendHom`, `NeronModel.existsUnique_iso`;
  - `NeronModel.grpObj`, `NeronModel.existsUnique_grpObj_isMonHom`, `NeronModel.isCommMonObj`,
    `NeronModel.homMulEquiv` (sections as a group, used in 2.3(a));
  - `NeronModel.restrict` and `NeronMappingProperty.pullback` (smooth base change, the step
    "`N|_U` is a Néron model" of (A2)).
- Tau Ceti, for 3.4 and (A3):
  - `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.relativeDifferentials` (`Ω¹` of a
    smooth morphism of relative dimension `n` is finite locally free of rank `n`);
  - `Derivation.cotangentDualBaseChangeEquiv` (TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean,
    as filed);
  - `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (the truncated Euler characteristic, with the
    same junk conventions as the filed `χ`; truncation `2` on a curve).
- Tau Ceti, carriers: `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.AlgebraicGeometry.AbelianScheme`
  and `TauCeti.AlgebraicGeometry.IsProjective`.
- Neither library has quasi-projective morphisms (searched). RPC's Conventions define
  H-quasi-projective morphisms, so the acceptance test needs a simple definition.

The additions, each searched in the libraries, the supplier's own text and all roadmaps (report):

- *(A1) (NM after §1.10).* Not stated anywhere for extensions of ramification index one. NM §1.10
  has étale base change, and NM §1.7 only uses the completion case in a Check. Record the whole
  statement as filed, with G1 as its general form.
- *(A2) (NM after §2.2).* Partly stated. NM §6.4b has the exact sequence
  `0 → G(S) → A(F) → ⊕_v Φ_{A,v}(κ(v))` for `S` a nonempty open of `Spec 𝒪_F`, and NM §6.4a states
  the component map in prose, with finite image for number-field integer bases. Cite those. The
  addition is every connected Dedekind scheme, as filed.
- *(A3) (NM after §1.11).* Stated only for special classes:
  - abelian schemes: AbelianSchemesAndArithmeticModuli §A1.3, with arbitrary base change;
  - semi-abelian schemes: ShimuraCompactifications §6.1;
  - Néron models: NM §1.11, with rank `g` and étale base change only;
  - `p`-divisible groups: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44;
  - affine Hopf algebras over a ring, finite projective cotangent space: Tau Ceti
    `Derivation.cotangentDualBaseChangeEquiv`.

  The statement for every smooth group scheme over every base is recorded whole, as the addition.
  Its comparison with the dual-number kernel is JetSchemesAndArcSpaces §5.2 (main) with ADL
  Addition 8.

## Consumers

Board targets that cite this part (filed ids; each read in its board issue):

- NeronModelsAndHeightsPartII (#45399): §1 with (A2), §1(d), §2(a), §2(b), §3(b), §4(c).
- TransferToTheTorus (#45400): §§1–4 (its §§2(e), (f), 3(c), (h)–(j) use the over-covers of
  §1(c)).
- CrystalsAndSyntomicWindows (#45401): §1(a), (A3). Part VI (#45406): §1, §1(a) (as "NH I").
  Part VII (#45407): §1(a), §1(b), §§1–2, (A3).
- AbelianDualityOnTori (#45408): §1(a), §1(b). Part II (#45409): §1(a), §1(b).
- FunctionFieldLeadingTerms (#45410): §1, §1(a), §1(b).
  - Part II (#45411): §1(a), (b), §2(a), §2(b), §3(c), §4(c), (A3). The depth packages of its
    §§13, 21 take the class of §2(b), and its §§16–17 use the volume.
  - Part III (#45412): §4(c).
  - Part IV (#45413): §1, §2(a), §4(c) and the three closed terms (Neron, NeronIdentity,
    BaseTools, cited as "NH I §§2, 3, 1"). Its §12(h) compares the volume of §4 with the
    statement file's volume data, and it compares §2(a) with DIV §10.4.

Through these the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7 (prose there). DIV
is also a supplier (§§4.5, 10.4, 10.6). The relation "supplies the top" is provenance and belongs
under Downstream consumers only, never in Scope or on a Needs line.

## Sources

- **OAI26lib** (certified, author page): OpenAI, the formal library of github.com/openai/math,
  folder lean/OAI at commit 25d68c0, Apache-2.0, machine-written and unrefereed, read as text. It
  is cited by file and declaration (unbackticked names), as the filed Source lines do. Fourteen
  files were read: LaurentSeries/Defs, GlobalFunctionFields/{Line, Window, Spec, Tools, Finite},
  NeronModels/{Definition, Spec, Existence, Identity, Volume}, NeronModels/ConnectedComponents/
  Identity, LieAlgebras/Bundle, Assembly/BirchSwinnertonDyer. The other filed files are under the
  same key and are to be read by the design.
- **OAI26TCD** (certified, author page): OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, preprint, December 19, 2026 edition, same repository and commit. Used for
  comparisons only: §1.2 (the data of Theorem 1.2, `c_v`, `χ(B, Lie A)`; p. 2), §13.2.1 (the
  good-reduction locus; p. 64), Definition 13.6 and the proof of Lemma 13.7 (the identity-component
  model of the dual's Néron model and the quasi-projective product; p. 65).
- **Stacks** (certified, open repository): Morphisms, Lemma 29.35.12 (Tag 02G1, `Ω` of a smooth
  morphism is finite locally free of rank the fibre dimension), and Groupoids, Lemma 39.6.3
  (Tag 047I, `Ω_{G/S} ≅ f^*e^*Ω_{G/S}`). These are for (A3).
- **BLR90** (uncertified, paywalled, cited by locator, text not read): Bosch–Lütkebohmert–Raynaud,
  *Néron Models*, Ergebnisse 21, Springer 1990. §6.4, Theorem 1 is for G2 and §7.2, Theorem 1 for
  G1. NM already cites this book by printed page.
- The suppliers' own sources carry the theorems they state: SGA 3 VI_B for GroupSchemesOverABase
  §0.2, BLR and SGA 7 IX for NM, Faltings–Chai and Conrad for AbelianSchemesAndArithmeticModuli
  §A1.3.
- The routes of filed §1(d) and of (A1)–(A3) are the filing's own and need no further source.

## Risks

- **Supplier with no content PR.** AbelianDualityAndLifting is a board design only. The section
  check refuses its citations on Needs lines in every form. The design must cite it in prose,
  Status, Scope, contracts and per-section Dependencies sentences, and cite the tree owners named
  under Suppliers on its Needs lines. It must sign ADL as soon as a content PR exists.
- **Stale filed ids.** The filed "top §3(e)", "top §5", "top §12(a)", "DIV-III §1", "DIV-III §2(b)",
  "DIV-II §1(a)", "RPC §3", "RPC §4(d)" and "ADL §1(a), §1(g), §4" have the mapping given under
  Suppliers. "DIV-III §2(b)" has no counterpart section at the head. The design must re-read the
  DIV family and RPC at their heads.
- **Additions to a roadmap on main.** (A1)–(A3) are filed. G1 and G2 are proposed here. All are
  additions to NM, an active roadmap on main. At the design stage they are `gaps` entries. At the
  package stage the section check applies no addition, so Needs lines must cite the home layer
  ("NeronModelsAndSemistableAbelianVarieties Layer 1 (…)") and keep the exact ids in prose.
  Consumers cite "(A1)–(A3)", so those labels must stay.
- **Unread source for G1 and G2.** Both rest on BLR90, which cannot be read legally here.
  - G1: if the design cannot confirm the separability hypothesis of §7.2, Theorem 1, it keeps (A1)
    with its model route and states G1 as a planned statement with an open route.
  - G2: if it cannot confirm Raynaud's theorem, it keeps 2.2(b)(2) with the collection's T2 route
    and records G2 as uncertified.

  Neither choice may withdraw a filed target.
- **Headline status.** The collection's route to the class of Néron models is T2: the
  construction of the closure model (gauge order, Cube encoding, packets) is outlined only. Unless
  G1 and G2 are adopted, the headline stays T2 given the class of the dual and (R₀).
- **Consumer named in Scope.** CrystalsAndSyntomicWindowsPartVII §1(c), FunctionFieldLeadingTermsPartIV
  §12(h), TransferToTheTorus and the DIV top as consumer must appear only under Downstream
  consumers. Otherwise the dependency reader makes a supplier edge and a cycle.
- **Identification gap.** The library's groups, differentials (a logarithmic sheaf) and Euler
  characteristic are its own objects. T1 routes prove the statements for the tree's objects, and
  the identification with the library's objects is not proved anywhere. The statuses must say so,
  as DIV-II does.
- **Acceptance test.** The headlines are classes on the library's objects. `Suggested.lean` should
  state them on Tau Ceti carriers:
  - `TauCeti.AlgebraicGeometry.Neron.NeronModel` with its `grpObj`, and
    `TauCeti.AlgebraicGeometry.AbelianVariety`;
  - `TauCeti.AlgebraicGeometry.projectiveLine.torusInclusion` for the line;
  - a simple definition of quasi-projectivity, which neither library has;
  - bases as smooth, `IsProjective`, geometrically connected curves over a finite field.

  It must avoid sorry'd data for windows, covers and identity models.
- **Size.** Four filed sections, three classes and three additions, plus two proposed general
  forms. No foundation is far above the library. Every general theorem used has a home on main or
  in a draft PR of the family, except G2's source.
