Verdict: part-ii
Name: CrystalsAndSyntomicWindowsPartIII
Base: CrystalsAndSyntomicWindows
Owner: none

# Crystals and syntomic windows, Part III: weak universality of universal vector extensions on weakly complete test rings, gluing of points and points near zero, coordinates, and the weak logarithm

## Scope

CrystalsAndSyntomicWindows (CSW) is filed as seven board targets, one per part: Part I (#45401)
through Part VII (#45407). This entry (#45403) is Part III. It continues the family in the same
direction. It uses Part I's test rings, testers, descent to dagger-finite subrings, lifting of
points, tangent maps, lifts of homomorphisms of fibres and coordinates, and Part II's logarithmic
derivative along a derivation. It adds weak universality, points near zero and the weak logarithm,
which Parts IV, V and VI and FunctionFieldLeadingTermsPartIV use (Consumers). The new roadmap is
"CrystalsAndSyntomicWindows, Part III: weak universality of universal vector extensions on weakly
complete test rings, gluing of points along two quotients, points near zero of a group with a
tangent basis, coordinates of universal vector extensions, and the weak logarithm".

Like AbelianDualityAndLiftingPartII (ADL-II, triaged on this board), it restates statements of the
formal library OAI26lib in the shape that library gives them, each with a route through the tree.
The source is 51 files of OAI26lib at commit 25d68c0, listed under Sources. I read all 51. They
contain no `sorry`, `admit` or axiom. Every filed line locator points at the declaration the filing
names (report, §4).

**What this part owns.** Suggested ids: filed `§N` becomes the section with minor id `N`, so that
the consumers' citations ("Part III §2(c)", "§3(c)", "§4(f)", …) survive. One layering that
respects the dependencies is Layer 1 (1.1, 1.2, 1.3) and Layer 2 (2.4): §§1, 2 and 3 use no other
section of this part, and §4 uses §§2 and 3. The design names the layers by their mathematics and
may choose otherwise, provided the minor ids stay.

- **1.1** (filed §1), weak universality, the first headline. A universal vector extension over a
  dagger-finite base `K` keeps splitting (1), uniqueness (2) and rigidity (3) for cocycles and
  functions defined on test rings at `p` only. Its steps:
  - (a) probes of an abelian scheme;
  - (b) transitions, matched pairs, scalars and H¹-surjectivity;
  - (c) H¹-surjectivity at dagger-finite bases;
  - (d) descent of the base;
  - (e) splitting;
  - (f) functions on `E`;
  - (g) assembly.

  Its Check is kept.
- **1.2** (filed §2), gluing of points and points near zero:
  - (a) gluing along two surjections whose kernels meet in 0, and the joint quotient;
  - (b) jets and tiny points with their laws;
  - (c) faint points and the theorem identifying them with tiny points;
  - (d) multiples;
  - (e) first-order parts;
  - (f) the congruence for the coordinates `cLog_δ` of the logarithmic derivative.
- **1.3** (filed §3), coordinates:
  - (a) from a tangent basis of `A`;
  - (b) existence over rings with free flat modules;
  - (c) coordinates for a model at a prime and for its group over the weakly complete ring;
  - (d) tangent maps of lifted homomorphisms.
- **2.4** (filed §4), the weak logarithm, the second headline:
  - (a) definition;
  - (b) moments;
  - (c) arcs;
  - (d) arc-liftable groups;
  - (e) interpolation;
  - (f) existence for `p` prime, uniqueness, additivity and naturality;
  - (g) values on tiny points, jets and vector points.

  Its Known paragraph (HeightsRationalPointsAndObstructions §1.16 is a counterpart, not the
  statement) and its one manuscript contact are kept as comparisons.
- **One addition to a roadmap on main**: algebraic and weakly complete Čech cochains of a
  quasi-coherent module on a projective scheme over a dagger-finite ring, clauses (i) and (iii),
  at AdicSpacesPartIV §F1.8. It is filed in the Needs of §1. The design plans it as a gap.
  Clause (ii) is not added; it restates Tau Ceti (Suppliers).
- **Four general forms** G1–G4 (Final targets), beside the filed statements.

**Boundaries.** Owned elsewhere and cited, not planned again (every item was checked at its home;
Suppliers gives the ids):

- ADL-II:
  - 1.1(a): weak completeness, the dagger ring `A†`, test rings, dagger-finite rings, `1 − pr` a
    unit, and `p` a nonzerodivisor of `A†` when it is one of `A`;
  - 1.1(b): reductions;
  - 1.1(c): homomorphisms over two bases;
  - 1.1(d): rings with free flat modules;
  - 1.2(b), (c): vector extensions, normalised cocycles, splittings, universality for a class of
    rings, universal vector extensions;
  - 3.5(e): models at a prime;
  - Addition 5(a)–(c), at AdicSpacesPartIV §F1.5.
- CSW Part I:
  - §1(e), (f)(i): `W(R)` weakly complete with `p` regular, used in the Check of §4;
  - §2(a): finite projective algebras and dual numbers of weakly complete rings;
  - §2(d): testers;
  - §2(h): descent to dagger-finite subrings;
  - §2(i): lifting of points;
  - §3(a): tangent maps;
  - §3(e): lifts of homomorphisms of fibres;
  - §3(f): dimensions;
  - §3(g): tangent bases, the tangent sequence and coordinates.
- CSW Part II §1(c)–(e): edges, fixed points and the logarithmic derivative along a derivation.
- NeronModelsAndSemistableAbelianVarietiesPartII §1.1: Ferrand pushouts. §2(a) is their case of two
  surjections, as filed.
- Jouanolou's device. TransferToTheTorus writes it as Addition (4)(ii) in the Needs of its §2, at
  SchemeAndStackFoundations §4.1: an affine torsor under a vector bundle over a quasi-compact
  scheme with an ample line bundle. It is used here only through Part I §2(i) and in §1(a).
- The crystal, its data and laws: CSW Part IV (§4(e)).
- The Artin–Schreier sequence (Part I §4), the Cartier sequence (Part II §4): not here.
- The formal-group logarithm with its radius: HeightsRationalPointsAndObstructions §1.16. It is a
  comparison only, as filed.

**Statuses as filed.**

- T1: the route is complete from Mathlib, Tau Ceti, the cited roadmaps with the addition, the cited
  parts of the family and earlier sections.
- T2: the statement is exact and the route is the library's.
- 1.1: the headline and (a)–(g) are T2. The addition is T2 (the library's route, outlined).
- 1.2:
  - (a) is T2; its reduction to NeronModelsAndSemistableAbelianVarietiesPartII §1.1 is T1;
  - (b) is T2; the laws of tiny points from those of jets are T1;
  - (c)–(f) are T1.
- 1.3: (a)–(c) are T2; (d) is T1.
- 2.4:
  - (b)(i), (d), (e), (f), (g) are T1;
  - (b)(ii) and (c) are T2;
  - (a) is a definition.
- The library works in universe 0, with `Scheme.{0}` and rings in `Type`. "Proved in the
  collection's Lean development" refers to that case. The closed term of 1.1 is at
  FF/Assembly/BirchSwinnertonDyer.lean:365–367, WeakUniversality.functionBSD, with no class
  argument.

**Corrections for the design** (each checked; report, §5):

- C1: §4(c) proves inline that `p` is regular on `(R[X])†`. The second half of that argument (`p` a
  nonzerodivisor of `A†` when it is one of `A`) is ADL-II 1.1(a), through its Addition 5(a).
  Cite it; only the flatness of `R[X]` over `R` is used here.
- C2: the word "probe" names three different objects in the family:
  - here (§1(a)), an affine smooth cover `Spec B → A` through which affine schemes factor;
  - Part VI §2, a pair of rings with a Frobenius lift and a derivation;
  - Part VII §4, probes at an end.

  The design must qualify §1(a)'s object (for example "probe of an abelian scheme") so that a
  citation cannot be read as Part VI's.
- C3: Part VII §1(d), (e) (joint families of ring maps; the pair ring `Pair(w)` and "Matches") are
  close to §2(a) and §2(e) here. For `w` regular, `Pair(w) = R ×_{R/w} R` is a joint quotient as
  in §2(a). They are Part VII's statements, not an overlap to merge. The design may add a comparison
  line; it must not restate them.
- C4: AdicSpacesPartIV §F1.17 (weak formal schemes) proves, in its clause (a), the exactness of the
  Čech sequence of weakly complete localisations on an affine weak formal scheme over a complete
  discrete valuation ring. It is the nearest statement on main to the addition. The filed home
  §F1.8 holds the dagger GAGA over a complete field. Both sections are in Layer F1 of the same
  roadmap, so the edge is the same. The design keeps §F1.8 as filed or moves the addition to §F1.17
  with a reason.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0. FF stands for
lean/OAI/AlgebraicGeometry/FunctionFieldBSD, WK for FF/WeakCompletion, IL for
FF/InfinitesimalLifting, CR for FF/CrystallineCohomology and TR for lean/OAI/NumberTheory/Transcendence.
ASM is FF/Assembly/BirchSwinnertonDyer.lean.

**As filed (the library's shape).**

1. *Weak universality (1.1, headline; WK/WeakUniversality.lean:22–26, class WeakUniversality;
   instance WK/WeakUniversalityProof.lean:40; closed term ASM:365–367).*
   - Hypotheses:
     - `p ∈ ℕ`, any;
     - `K` dagger-finite at `p`;
     - `A` a commutative group over `Spec K`;
     - `U` a universal vector extension of `A` of rank `n`, with `q : E → A` and `i` (ADL-II 1.2(b),
       (c); the definition asks `A` to be an abelian scheme of relative dimension `n` and `E`
       smooth);
     - `R` a test ring at `p` (weakly complete, with `p = 0` or `p` regular);
     - `s : K → R`.
   - Conclusion: `U` is universal for the class of test rings at `p` over `s`. That is, over the
     category of test rings `T` with `i : R → T`:
     - (1) every normalised cocycle has a splitting;
     - (2) two splittings of one cocycle are equal;
     - (3) every natural `T`-valued function of two points of `A` is constant.
   - Nothing is asked of `p` in `K`, and `p` need not be prime.
2. *The steps of 1.1:*
   - (a) every abelian scheme has a probe, and two probes have a fibre product that is a probe
     (WK/Probe.lean:94, 135, 143); the base map of a probe is flat and Taylor-good (Probe.lean:67,
     86);
   - (c) H¹-surjectivity at dagger-finite bases (WK/H1.lean:163);
   - (d) descent to test rings (WK/H1Descend.lean:103);
   - (e) splitting (WK/Split.lean:130);
   - (f) the vanishing of functions on `E` over test rings and the uniqueness of splittings
     (WK/Unique.lean:220, 233), and rigidity;
   - (g) assembly (Unique.lean:265).
3. *Gluing (1.2(a); CR/Milnor.lean:77, glue; CR/MilnorLocal.lean:133, ext; CR/MilnorPt.lean:45, the
   joint quotient).*
   - Hypotheses: `X` a scheme; `f : R → A` and `g : R → B` surjective with `ker f ∩ ker g = 0`.
   - (i) Two `R`-points of `X` with equal images over `A` and over `B` are equal.
   - (ii) Points over `A` and `B` with one image over every common target glue to an `R`-point.
   - The same holds for points of a commutative group over a base map.
4. *Faint points (1.2(c); CR/TinyExact.lean:133–148, CR/Faint.lean:21–54).*
   - Hypotheses: `G` a commutative group over `Spec K` with a tangent basis indexed by `I`; `a ∈ R`
     with `a² = 0`.
   - Conclusion: the points of `G(s)` that die in `G(R/aR)` are exactly the tiny points
     `tiny_a(v)`, and `tiny_a(v) = tiny_a(w)` if and only if `a·v = a·w`.
   - With (d) (multiples, Faint.lean:72, 83, 91) and (e) (first-order parts,
     CR/First.lean:22–80).
5. *The congruence for the logarithmic derivative (1.2(f); CR/FirstD.lean:77, 88).*
   - Hypotheses: `δ` a derivation of `R` with `δ∘s = 0`; `v` a first-order part of `x` at `d`.
   - Conclusion: `d²` divides `cLog_δ(x) − d·δ(v)`. Hence `d` divides `cLog_δ(x)` when `x` is faint
     for `d`.
6. *Coordinates (1.3):*
   - (a) every tangent basis of `A` indexed by `{1, …, n}` is the first component of coordinates
     for `U` (CR/CoordMake.lean:105);
   - (b) existence over a nonzero ring with free flat modules (CR/ModelCoord.lean:24);
   - (c) for a model, `U` and `U_B` have coordinates (ModelCoord.lean:47, 52);
   - (d) tangent maps of lifts (CR/TanOver.lean:69, 75).
7. *The weak logarithm (2.4(f), headline; CR/HasLog.lean:38–40 the definition, 97 existence,
   111 uniqueness, 124 additivity, 130 naturality).*
   - Existence. Hypotheses: `p` prime; `G` arc-liftable at `p`; `R` a test ring at `p`;
     `x ∈ G(s)` faint for `p`. Conclusion: `x` has a weak logarithm.
   - For every `p ∈ ℕ`:
     - 0 is a weak logarithm of 0;
     - weak logarithms add;
     - they are natural along ring maps;
     - over a test ring they are unique.
   - `p = 2` is included; there is no radius and no estimate.
8. *The other statements of 2.4:*
   - (b)(i) `m + 1` divides `pᵐ` in a ring weakly complete at the prime `p` (CR/Moment.lean:84);
   - (b)(ii) the moment map `L` (Moment.lean:109);
   - (c) every good test ring at a prime has an arc (CR/Arc.lean:72);
   - (d) the total space of a universal vector extension is arc-liftable (CR/LogCoord.lean:23);
   - (e) interpolation (CR/Interpolate.lean:56);
   - (g) the values on tiny points, jets and vector points (CR/LogJet.lean:23, 37, 47;
     LogCoord.lean:45, 61).
9. *The addition at AdicSpacesPartIV §F1.8 (WK/ChartGAGA.lean:35–80, the statement as the Lean has
   it; proved as `gaga` at WK/WeakUniversalityProof.lean:23; the module form at
   WK/TwistAcyclic.lean:191).*
   - Setting: `p ∈ ℕ`; `R` dagger-finite at `p`; `X` with `(π, g) : X → Spec R × ℙ^ι` a closed
     immersion, `ι` finite.
   - (i) Compatible local functions and chart 1-cocycles for weakly complete rings come from all
     rings, up to a local function for weakly complete rings.
   - (iii) For every quasi-coherent `F`, the Čech complex of `F` on the chart cover maps
     quasi-isomorphically to the complex with terms `O(U_S)† ⊗ F(U_S)`.

**General forms (final targets beside the filed ones).** The filed statements stay final targets as
filed.

- **G1: weak universality over every base ring.**
  - Statement: target 1 with "`K` dagger-finite at `p`" replaced by "`K` any ring".
  - Route: the dagger-finiteness of `K` enters only in step (d), through Part I §2(h)(ii), to find
    a dagger-finite subring of `R` containing `s(K)`.
  - Descend `A` to an abelian scheme `A₀` over a subring `K₀ ⊂ K` of finite type over `ℤ`, and a
    probe `P₀` of `A₀`. This uses SchemeAndStackFoundations §0.9 (`finite_presentation_limits`)
    for the schemes, the morphisms, the group law, smoothness and properness. Projectivity, which
    §0.9 does not list, descends with a relatively ample line bundle; the design writes that step
    with its source.
  - `P = P₀ ×_{K₀} K` is a probe of `A`. Matched pairs, transitions and scalars over `s` are those
    of `P₀` over `s₀ = s|K₀`, because ring maps `B₀ ⊗_{K₀} K → T` over `i∘s` are ring maps
    `B₀ → T` over `i∘s₀`.
  - Steps (c) and (d) apply over `K₀`: `s₀(K₀)` is finitely generated, so it lies in a
    dagger-finite subring of `R`, the image of `ℤ[x₁, …, x_m]†`. So `P` is H¹-surjective for the
    test rings over `s`.
  - Steps (e) and (f) need only the universality of `U` over `K` on all rings.
  - Nothing in the tree states G1.
- **G2: the kernel of reduction along a square-zero ideal.**
  - Statement: let `G` be a commutative group over `Spec K` with a tangent basis indexed by `I`,
    `s : K → R`, and `J ⊂ R` an ideal with `J² = 0`. Then the kernel of `G(s) → G(R/J)` is
    identified with `J^I` as a group, naturally in `(R, J)`. The point attached to `w ∈ J^I` is the
    image, under `R ⊕ J → R`, `(r, j) ↦ r + j`, of the point of `G(R ⊕ J)` that reduces to 0 and
    has tangent coordinates `w`.
  - The filed theorem of §2(c) is the case `J = aR`: `tiny_a(v)` is the point attached to `a·v`.
    So "faint for `a`" is "dies modulo `aR`", and `tiny_a(v) = tiny_a(w)` if and only if
    `a·v = a·w`.
  - Route, step 1: kernel points are the lifts of the zero point along the first-order thickening
    `Spec R/J → Spec R`. They form a torsor, based at 0, under the derivations along the zero
    section into `J`. This is Tau Ceti `TauCeti.AlgebraicGeometry.ThickeningLift.instAddTorsor`,
    which assumes no smoothness. These derivations are `Hom(e_s^*Ω, J)` by the universal property
    of differentials, as the module docstring of that file records (the sheaf form is not
    formalised there).
  - Route, step 2: the tangent basis over `R ⊕ J`, by naturality along `R → R ⊕ J → R`, identifies
    `Hom(e_s^*Ω, J)` with `J^I`.
  - Route, step 3: the group law is addition, by the computation at the identity.
  - No finiteness of `Ω` is needed. Nothing in the tree states the kernel of reduction of a group
    along a square-zero ideal.
- **G3: two hypotheses of §4 weakened.**
  - (i) Let `p` be prime and `R` any ring with `p` in its Jacobson radical. Then every integer `l`
    with `0 < l ≤ m + 1` divides `pᵐ` in `R`. The filed route of §4(b)(i) uses weak completeness
    only for "`1 − pr` is a unit". This covers weakly complete, `p`-adically complete and
    henselian `(R, pR)`.
  - (ii) Uniqueness in §4(f) holds over every ring in which `p = 0`, or `p` is regular and
    `⋂ pⁿR = 0`. The filed route uses only these.
- **G4: coordinates exist exactly when the Lie module is free.**
  - Statement: let `U` be a universal vector extension of `A` over any ring `K`, of rank `n`. Then
    `U` has coordinates if and only if the tangent module of `A` at the identity point of `K` is
    free.
  - Route: a basis has `n` elements when `K ≠ 0`, by Part I §3(f) over a residue field and the
    base change of Part I §3(g). Part I §3(g) extends it to a tangent basis, and (a) gives
    coordinates. Conversely, coordinates contain a tangent basis of `A`.
  - The filed (b) (free flat modules) and (c) (models) are cases.

## Suppliers

On the board, earlier in the merge order (family parts and ADL-II; none is a roadmap pull request
yet):

- **CrystalsAndSyntomicWindows** (Part I, #45401, claimed, no triage file when this was written):
  - §1(e), (f)(i) (for the Check of §4);
  - §2(a), (d), (h), (i);
  - §3(a), (e), (f), (g);
  - its paragraph "Known, on weak completions" (Notation).
- **CrystalsAndSyntomicWindowsPartII** (#45402, claimed): §1(c)–(e).
- **AbelianDualityAndLiftingPartII** (#45397, triaged part-ii, `packages/AbelianDualityAndLiftingPartII/target.md`).
  Its triage keeps filed clause letters, with filed `§N` → section `k.N`:
  - filed `§1(a)` = 1.1(a), with the dagger-finite clauses and `p` nonzerodivisor of `W`;
  - `§1(b)` = 1.1(b);
  - `§1(c)` = 1.1(c);
  - `§1(d)` = 1.1(d);
  - `§2(b), (c)` = 1.2(b), (c);
  - `§5(d)` = 3.5(d) (through Part I §2(i));
  - `§5(e)` = 3.5(e);
  - "Addition 5(a)–(c)" (home AdicSpacesPartIV §F1.5) under that label.
- **TransferToTheTorus** (#45400, claimed): §2, Addition (4)(ii), home SchemeAndStackFoundations
  §4.1. Its filed statement: for `Y` quasi-compact with an ample line bundle, an affine `W → Y`
  that is a torsor under a vector bundle, through which every morphism from an affine scheme lifts.
  It is used in §1(a) and through Part I §2(i). TransferToTheTorus lists CSW among its consumers,
  so there is no cycle.

On main:

- **NeronModelsAndSemistableAbelianVarietiesPartII §1.1** (Ferrand geometric pushouts). Two of its
  bullets are §2(a):
  - for `B → C` surjective and `A′ → C` finite, `Spec(B ×_C A′)` is the pinching square;
  - for a Ferrand square, compatible maps to `T` induce a unique map.

  Here both maps to `C₀ = R/(ker f + ker g)` are surjective, so finite.
- **AdicSpacesPartIV**:
  - §F1.5 (weak completions; home of ADL-II Addition 5);
  - §F1.8 (the dagger–rigid comparison and dagger GAGA over a complete field; home of this part's
    addition);
  - §F1.17 (weak formal schemes; see C4).
- **SchemeAndStackFoundations**:
  - §0.9 (`finite_presentation_limits`, for G1);
  - §4.1 (thickenings; home of TransferToTheTorus's Addition (4)(ii)).
- **HeightsRationalPointsAndObstructions §1.16** (formal logarithm radius): comparison only.

Pinned libraries (each read at the pin):

- Tau Ceti, filed:
  - `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`;
  - `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (Leray for a cover with
    affine finite intersections).

  Both exist as filed; they give clause (ii) of the addition.
- Tau Ceti, found here, for the addition's route (the algebraic half of its monomial argument):
  - `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology` and
    `TauCeti.SymmetricAlgebra.LaurentCech.topHomologyIso`: the Čech cohomology of homogeneous
    Laurent polynomials, split by sets of negative exponents;
  - `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf` and
    `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf_kernel`: Serre
    presentations by sums of negative twists, for modules of finite type.
- Tau Ceti, the weak completion `TauCeti.Dagger.weakCompletion` over any ring `O`. With `O = ℤ` and
  `π = p` it is the filed `B†` for `B` of finite type over `ℤ` (ADL-II triage). Its API covers the
  finitely generated case of the dagger facts used here:
  - `TauCeti.Dagger.weakCompletion.quotientAlgEquiv` and
    `TauCeti.Dagger.weakCompletion.quotientKerMapAlgEquiv`: base change along a surjection when
    `R†` is Noetherian;
  - `TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul`;
  - `TauCeti.Dagger.weakCompletion.quotientPowEquiv`;
  - `TauCeti.Dagger.weakCompletion.algHom_ext`;
  - `TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion`.

  The base change along a surjection for `C` of finite type over a dagger-finite ring, which is not
  finitely generated over `ℤ`, is not stated there; it belongs to the addition's route.
- Tau Ceti, for G2: `TauCeti.AlgebraicGeometry.ThickeningLift.instAddTorsor` (lifts along a
  first-order thickening form a torsor under derivations, no smoothness) and
  `TauCeti.AlgebraicGeometry.IsFirstOrderThickening.SpecMap_iff`.
- Carriers for `Suggested.lean`: Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` (a group object
  in `Over S`, proper, smooth, geometrically connected fibres); Mathlib `GrpObj`, `DualNumber`,
  `TrivSqZeroExt`, `Derivation`, `IsRegular`, `IsHausdorff`.

The addition, searched in the libraries, the supplier's own text and all roadmaps (report, §3):

- *Addition at AdicSpacesPartIV §F1.8, clauses (i) and (iii).*
  - Not stated anywhere, for any base other than a field.
  - §F1.8 has dagger GAGA, `H^i(X, F) ≅ H^i(X^†, F^†)` for `X` proper over a complete
    nonarchimedean field.
  - §F1.17(a) has the affine Čech exactness for weakly complete localisations over a complete
    discrete valuation ring.
  - Tau Ceti has the algebraic Laurent computation and Serre presentations above, and no weak
    completion of a scheme or Čech comparison for one.
  - Record (i) and (iii) whole. Clause (ii) is the two Tau Ceti declarations above, as filed. The
    route's two facts on dagger rings: flatness of `C → C†` for `C` of finite type over a
    dagger-finite ring is ADL-II 1.1 (its flatness of `R′ → R′†`); base change along a surjection is
    Tau Ceti's `TauCeti.Dagger.weakCompletion.quotientAlgEquiv` in the finitely generated case, and
    the rest is the addition's.

## Consumers

Board targets that cite this part:

- CrystalsAndSyntomicWindowsPartIV (#45404):
  - Part III Notation (good test rings);
  - §1 (weak universality);
  - §2(b), (c), (f);
  - §3(c);
  - §4(a), (c)–(g) (in its §§2–4).
- CrystalsAndSyntomicWindowsPartV (#45405): §3(d).
- CrystalsAndSyntomicWindowsPartVI (#45406): Part III Notation (good test rings).
- FunctionFieldLeadingTermsPartIV (#45413): §1, through the closed term WeakUniversality at ASM:365.

Part VII, AbelianDualityOnTori I–II, FunctionFieldLeadingTerms I–III and NeronModelsAndHeights I–II
do not cite this part. Through Part IV and FunctionFieldLeadingTermsPartIV the family reaches
DivisorClassesOnSurfacesOverFiniteFields §10.7, in prose there.

## Sources

- **OAI26lib** (certified, author page; the family's key): OpenAI, the formal library of
  github.com/openai/math, folder lean/OAI at commit 25d68c0, the repository's head on 2026-12-25.
  - Apache-2.0, machine-written and unrefereed, read as text.
  - The 51 files of the manifest's locator were read at that commit through the sources service.
    The filed locators all point at the declarations named.
  - Cited by file and declaration, unbackticked, as the filed Source lines do.
- **OAI26TCD** (certified, author page; the family's key): OpenAI, *The Tate conjecture for divisors
  in positive characteristic*, December 19, 2026 edition, same repository and commit.
  - One contact, as filed: §13.3.1 (Curves in formal groups), Definition 13.10, printed p. 68.
    It concerns curves in a smooth commutative formal group over a finite field, with the p-typical
    projector and `V`, `F`: another object.
  - The manuscript has no weak universality, tiny or faint points, or weak logarithm.
- The cited roadmaps carry their own sources for the theorems cited from them:
  - Ferrand for NeronModelsAndSemistableAbelianVarietiesPartII §1.1;
  - Monsky–Washnitzer and Grosse-Klönne for AdicSpacesPartIV §§F1.5, F1.8, F1.17;
  - the Stacks project for SchemeAndStackFoundations §§0.9, 4.1;
  - Katz and Mattuck for HeightsRationalPointsAndObstructions §1.16.
- No book or paper is cited by the filing, and none is needed for the filed statements. No
  `needs-references.toml`. A classical source for the case of the addition over a complete discrete
  valuation ring may exist (report, §6); the design may request it if it wants a classical T1
  route.

## Risks

- **Board-only suppliers.**
  - CSW Parts I and II and TransferToTheTorus are claimed targets with no triage file yet.
  - ADL-II is triaged only.
  - Their section ids are the filed ones (and ADL-II's `k.N`). Until they are pull requests,
    citations of them are sequencing edges: the section check reports them as unresolved, which is
    not a defect of this part.
  - Re-read them when their designs land.
  - Part III must follow CSW I, CSW II, ADL-II and TransferToTheTorus in the merge order, and
    precede CSW IV–VI and FunctionFieldLeadingTermsPartIV.
- **The addition is the heaviest piece.**
  - It is a weakly complete Čech comparison over a dagger-finite base for every `p ∈ ℕ`, for every
    quasi-coherent module.
  - No published proof was read; the route is the library's (T2).
  - For composite `p` the Noetherianity of `B†` is the library's own step (as in ADL-II).
  - For `F` not of finite type the resolution by negative twists needs infinite sums or a colimit
    argument, while Tau Ceti's Serre presentation is for finite type.
  - The package-stage section check applies no addition: Needs lines cite "AdicSpacesPartIV
    Layer F1 (…)" and keep `§F1.8` in prose.
- **Two notions of universal vector extension** (ADL-II's risk carries over). Weak universality is
  about the cocycle form of ADL-II 1.2. It says nothing about `E(A)` of
  AbelianSchemesAndArithmeticModuli §A4.2 without a comparison.
- **Name clashes and near neighbours** (C2, C3): the three "probes" of the family, and Part VII's
  joint families and pair ring. The design must keep citations unambiguous.
- **G1** rests on descending the library's notion of abelian scheme (a projective group scheme) and
  a probe to a finitely generated subring. The design must check that the descended probe still
  has the factorisation property, which holds because `P₀ ×_{A₀} A = P₀ ×_{K₀} K`.
- **Acceptance test.** `Suggested.lean` needs, as simple definitions on Tau Ceti and Mathlib
  carriers:
  - points of a group object in `Over (Spec K)` over `s : K → R`;
  - a tangent basis;
  - jets and tiny points through `DualNumber`;
  - "faint" as dying modulo an ideal;
  - first-order parts and the weak logarithm as predicates;
  - weak completeness at `p` written out (`TauCeti.Dagger.weakCompletion` covers only finitely
    generated algebras).

  The weak logarithm (2.4(f)) and G2 are statable this way. Weak universality quantifies over all
  test rings in `Type`, which a `Prop` can do; the universal vector extension in cocycle form needs
  a structure (ADL-II's risk), kept free of sorry'd data.
- **Size.** Four sections, two headlines, one addition and four general forms. Every theory used has
  a home on main, in Tau Ceti or in a board part of the family, and none lies far above the library.
