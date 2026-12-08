Verdict: design
Name: WeakFactorizationOfBirationalMaps
Base: none
Owner: none

# Weak factorization of birational maps in characteristic zero: quotients by diagonalizable groups, birational cobordisms, torification and the factorization theorems

Filed as board issue #26543. The triage evidence (searches, verified locators, supplier sections and
their current numbering) is in `reports/TARGET-WeakFactorizationOfBirationalMaps.md`. A design job
starts from the decisions D1–D12 below, the headline targets T1–T5, the supporting areas A–H and the
renumbering table. The filed text is long and precise; it stays an input of the design, read through
the decisions here, which supersede it where they differ (D6, D7, D10, D11).

## Scope

### What the roadmap owns

The roadmap owns the passage from a birational map of regular schemes in characteristic zero to a
chain of blowings up and down along regular centres, and the geometry of actions of the
multiplicative group and of diagonalizable groups that the passage runs through:

- **Vocabulary.** Proper birational maps of reduced separated schemes, "an isomorphism on U", weak
  and strong factorizations respecting U, the projectivity index, and the regular surjective
  categories of blowings up and of weak factorizations (AKMW Definition 1.5.3; Abramovich–Temkin
  2019 §§1.2, 1.3, Definitions 1.3.1, 1.3.2, §1.6).
- **Actions of diagonalizable groups beyond the affine quotient.** Relatively affine actions and
  their quotients `X ⫽ G` over a non-affine base, special orbits, geometric quotients, the loci
  `X₊`, `X₋` of a `𝔾_m`-action, limits at `0` and `∞` and the sets `B₊`, `B₋`, `F⁺`, `F⁻`;
  strongly equivariant, strongly étale and inert morphisms, and Luna's fundamental lemma for
  diagonalizable groups (Abramovich–Temkin 2018 §§3.1.3, 5.1, 5.3, 5.5, Theorem 5.6.4).
- **Variation of quotients of `ℙ(E)`.** The semistable loci of a graded coherent sheaf twisted by a
  character, their quotients and the walls between them (Abramovich–Temkin 2019 §§4.1–4.2).
- **Birational cobordisms.** Definition, the order on fixed components, collapsibility and its
  decomposition into quasi-elementary pieces, compactified relatively projective cobordisms of a
  projective birational morphism, the toric model of an elementary piece, regular birational
  cobordisms of blowings up of quasi-excellent schemes (Włodarczyk 2000; AKMW §2; Abramovich–Temkin
  2019 §§4.3–4.4).
- **Locally toric and toroidal actions** of `𝔾_m`, tightly locally toric and tightly toroidal
  birational transformations, and the local description of a quasi-elementary step (AKMW §§1.5,
  1.7, 2.6).
- **Torification.** Torific ideals, torific blowings up, toroidal and `G`-simple actions of
  diagonalizable groups on toroidal schemes and their toroidal quotients (Abramovich–Temkin 2017;
  AKMW §3 as its case of varieties).
- **Toroidal weak factorization** of toroidal birational maps of regular toroidal schemes, with its
  functorial form (T4). The combinatorics is imported from ToricWeakFactorization, the dictionary
  from ToroidalEmbeddings; this roadmap states the geometric theorem, which neither of them states.
- **The factorization theorems** T1, T2, T3, T5 below.

### Owned elsewhere and imported (current numbering; the table in D10 maps the filed labels)

- **ToricWeakFactorization** (open pull request #4746; merge order 464): elementary steps and chains
  (§§0.1–0.4), cobordisms of fans and circuits (Layer 2), collapsibility and chains versus
  cobordisms (Layer 3, §3.7), π-desingularization (§4.5) and over a base (§5.4), level fans (§5.3),
  relative and weak factorization of regular fans (§§6.1, 6.2), simultaneous star subdivisions and
  factorization of regular (generalized) cone complexes with functoriality and equivariance
  (§§7.1–7.4). Its Scope assigns every geometric statement (cobordisms with a `𝔾_m`-action,
  torification, blow-ups of orbit closures) to this roadmap.
- **ToroidalEmbeddings** (board design, accepted 2026-12-08; merge order 460): toroidal schemes
  (§2.2), the cone complex (§3.4), modifications of subdivisions, toroidal modifications, the
  dictionary and toroidal birational maps (§§4.1–4.5), toroidal ideals, toroidal blow-ups,
  saturation and projectivity (§§5.1–5.4), blow-ups of closures of strata as star subdivisions and the
  barycentric modification (§§6.2, 6.3), toroidal morphisms (§7.1) and chart-based toroidal
  embeddings and morphisms over a field (§§9.1–9.3). Its README lists exactly these as what this
  roadmap consumes, and names toroidal weak factorization, torification and toroidal group actions
  as this roadmap's.
- **ConeComplexesAndSubdivisions** (open pull request #4702; merge order 459): through the two above;
  directly common refinements (§2.2), projective subdivisions and the relative Chow lemma
  (§§4.2–4.4), generalized cone complexes (§§6.1–6.3), regular projective subdivisions (§8.2).
- **WeightedBlowUps** (open pull request #4787; merge order 462): gradings of quasi-coherent algebras
  as actions of `D_S(M)` on relative spectra, invariants and homogeneous ideals (§0.2), the affine
  quotient `[Spec A/D(M)] → Spec A₀` with base change and universal closedness (§0.3), change of
  group (§0.4); coarse spaces and the toric model of weighted blow-ups (§§6.3, 6.4); blow-ups of
  algebraic stacks along ideal sheaves (§4.7, for T5).
- **ResolutionOfSingularitiesCharacteristicZero** (main): SNC boundaries and permissible centres
  (§§1.3, 1.5), principalization (§5.1), relative embedded resolution with a boundary (§5.6),
  regular morphisms (§7.0), the smooth-functorial invariant for varieties (§7.1), strong
  non-embedded resolution of quasi-excellent schemes and its functoriality for regular morphisms
  (§§7.5, 7.6), quasi-excellent principalization (§7.7). The missing statements are gaps (D8).
- **SchemeAndStackFoundations** (main): relative Proj (§0.3), quasi-excellent schemes and regular
  ring maps (§0.21), algebraic spaces (Layer 1), actions of group spaces (§1.13), contracted
  products (§1.16), categorical and geometric quotients (§1.17), quotient stacks, quasi-coherent
  modules on stacks, cohomologically affine morphisms (§§1.21–1.22a), modifications and strict
  transforms (§4.11), flattening by blow-up, `modification_domination` and Chow's lemma (§4.12),
  regular schemes (§4.13), strict and non-strict normal crossings divisors with `nc_to_snc` (§4.17).
- **GroupSchemesOverABase** §§1.1, 1.4 (diagonalizable groups and kernels); **ReductiveGroups**
  Layer 4 (tori and cocharacters); **EquivariantIntersectionTheory** Conventions item 2 and §1.2
  (the sign rule for gradings; `𝔾_m` on an affine scheme); **DynamicalDegreesOfRationalMaps**
  Conventions and §1.2 (birational maps of varieties, graphs); **ModularCurves** §0.7 (projective
  morphisms, Stacks 01W8); **CrystallineCohomology** CR.5:log-algebra.2, .3 (log smooth and strict
  morphisms, through ToroidalEmbeddings).
- Library at the pins: Tau Ceti blow-ups `AlgebraicGeometry.Scheme.IdealSheafData.blowup` with
  `blowupToBase`, the universal property, base change and strict transforms
  (`TauCeti/AlgebraicGeometry/Blowup/`); `TauCeti.AlgebraicGeometry.IsModification`;
  `AlgebraicGeometry.Scheme.IsRegular`; orbits, closed orbits and stabilizers of `ModObj` actions
  (`TauCeti/AlgebraicGeometry/GroupAction/`); `TauCeti.DiagonalizableGroup.groupScheme`;
  `TauCeti.IsFixedPoint`; `TauCeti.AffineInvariantQuotient` (finite groups); toric schemes of fans
  over ℂ (`TauCeti/Geometry/Toric/Algebraic/`); Mathlib `Scheme.PartialIso`, `Scheme.RationalMap`,
  `Scheme.BirationalOver`, `ModObj`, and the relative normalization `Scheme.Hom.normalization`.

### Not treated

Strong factorization (open in dimension at least three, also for toric varieties: AKMW Conjecture
0.2.1 and §6.1; Abramovich–Temkin 2019 §1.2); its two-dimensional case is already EllipticKTheory
§6.4 (Stacks 0C5R, 0C5S) and NeronModelsAndSemistableAbelianVarietiesPartII §4.0. Weak
factorization in positive or mixed characteristic (conditional only: AKMW Remark (3) after Theorem
0.3.1; Abramovich–Temkin 2019 Theorem 1.3.3 (2)). The compact complex case (AKMW Theorem 0.3.1,
case (2)) and the other categories of Abramovich–Temkin 2019 (Theorems 6.1.3, 6.4.5: stacks, formal
schemes, analytic germs, Berkovich and rigid spaces): named, the natural content of a Part II.
Stratified toroidal varieties and semicomplexes (Włodarczyk 2003 §§3–9): named only. The classical
Luna lemma for reductive groups, Białynicki-Birula decompositions, Sumihiro's theorem and general
geometric invariant theory: not treated (D6). Toroidalization of morphisms and semistable reduction
(ToroidalSemistableReduction), stack-theoretic weighted blow-ups (WeightedBlowUps), the Sarkisov
program, flips, and local factorization along a valuation. The presentation of the Grothendieck
ring of varieties by blow-ups (Bittner) belongs to its consumer (see Consumers).

### Decisions of this triage

- **D1 (new roadmap, not a duplicate).** No roadmap on main, no open roadmap pull request, no board
  package and no pinned declaration states weak factorization of birational maps of varieties or
  schemes, birational cobordisms with a `𝔾_m`-action, torification, or Luna's lemma for diagonalizable
  groups. The neighbours own adjacent statements and say so: ToricWeakFactorization the theorem on
  fans (its Scope, "Geometric statements are not made here"); ToroidalEmbeddings the dictionary (it
  lists toroidal weak factorization and torification as this roadmap's); WeightedBlowUps excludes
  "birational cobordisms and weak factorization"; MotivesAndAlgebraicCycles §4.20 defines the scissor
  ring with "no characteristic-zero blow-up presentation". The model-category "weak factorization
  systems" (WeakFactorizationSystems, OrthogonalFactorization) are unrelated objects.
- **D2 (no merge).** The only other open target or design on the board, DESIGN-ToroidalSemistableReduction,
  plans semistable reduction; it shares suppliers (ToroidalEmbeddings, ConeComplexesAndSubdivisions)
  and its own triage (its D2) recorded that this filing needs nothing from it (the filed citation of
  its Layer 0 (d) is ToroidalEmbeddings §7.1 now). No board package in design
  (WeightedResolutionCharacteristicZero, NormalizedLinksAndModelFunctions, the four suppliers above)
  plans these objects.
- **D3 (not a Part II).** ToricWeakFactorization is combinatorics of fans and complexes and stays so;
  this roadmap's objects are schemes with group actions, their quotients and blow-ups, and it consumes
  ToricWeakFactorization as one supplier among five. Verdict `design`.
- **D4 (generality).** The filing states each result in its source's setting. The targets below are
  the most general unconditional statements the sources support: existence for proper birational
  maps of regular quasi-excellent ℚ-schemes (T1, which answers the filing's "to be established
  before design" item on Abramovich–Temkin 2019 §1.6 by the route given under T1); functoriality for
  regular surjective morphisms for blowings up (T2); functoriality for absolute isomorphisms over any
  field of characteristic 0 (T3, T5); toroidal factorization without a characteristic hypothesis
  (T4). AKMW Theorem 0.1.1 (algebraically closed field, irreducible centres) and the toroidal theorems
  over an algebraically closed field become Checks.
- **D5 (one proof).** The factorization is proved once, along the general route: regular birational
  cobordisms of blowings up (Abramovich–Temkin 2019 §§4–5) with torification of toroidal actions
  (Abramovich–Temkin 2017), Luna's lemma for diagonalizable groups (Abramovich–Temkin 2018) and T4.
  The variety statements follow from T1–T2 and the reduction of maps to blowings up (AKMW §1.2.4,
  Lemma 1.3.1; Abramovich–Temkin 2019 §1.6). AKMW's variety apparatus (filed Layers 1 (a), (b), (d),
  (e); 2 (f); 3 (a)–(c)) is kept as definitions with comparison Checks against the general notions
  (for instance the filing's own remark that AKMW's torific ideal is the `𝔾_m`, normal-variety case of
  Abramovich–Temkin 2017 §4.2.1 up to the sign rule), not as a second proof. The design may reverse
  the choice if the general route fails, but must not plan both.
- **D6 (quotients).** WeightedBlowUps §§0.2–0.4 now owns the correspondence between gradings and
  actions of diagonalizable groups on relative spectra and the affine quotient with its base change;
  the filed sentence "which roadmap owns the invariant quotient is not settled" is superseded. This
  roadmap imports those sections and owns the rest of Abramovich–Temkin 2018 §5.1 (independence of
  the auxiliary base, submersive universal categorical quotient among schemes, special orbits,
  geometric quotients and their comparison with SchemeAndStackFoundations §1.17
  `IsGeometricQuotient`, `X₊`, `X₋`). Quotients by reductive and by finite groups stay with the owners
  the filing names (ArithmeticGaloisRepresentations §1.11 with LanglandsParameterStacks §2.2;
  ModularCurves §0.3). No general interface for geometric invariant theory is planned: the only
  projective quotients used are those of `ℙ(E)` by `𝔾_m` (Abramovich–Temkin 2019 Lemma 4.1.2),
  built directly from relative Proj of invariants.
- **D7 (normalized blow-ups have no owner).** The filing cites "ReesValuationsAndNormalizedBlowUps
  Layer 7"; that triage became IntegralClosureOfIdealsAndReductionsPartII (open pull request #4686),
  whose Scope puts normalized blow-ups of ideal sheaves outside it, as a later continuation. Here the
  normalized blow-up of a coherent ideal on a scheme is defined as Mathlib's relative normalization of
  the Tau Ceti blow-up; its toroidal case is ToroidalEmbeddings §5.2 (with §1.3 for monomial ideals).
  What is needed beyond the definition is its compatibility with regular (in particular smooth and
  étale) base change, for torific blowings up and for the arrows of T2 and T4 (b). The design
  announces it as a gap (`normalized-blowup-regular-base-change`) for the continuation of
  IntegralClosureOfIdealsAndReductionsPartII if that has been filed when the design runs, and
  otherwise states and proves it in its vocabulary layer.
- **D8 (inputs from resolution are gaps).** ResolutionOfSingularitiesCharacteristicZero lacks:
  (a) principalization of a triple (X, D, I) with D a strict normal crossings divisor, by blowings
  up along regular centres having normal crossings with D and with the exceptional divisors,
  compatible with smooth morphisms, over a field of characteristic 0 and, through Abramovich–Temkin
  2019 Proposition 2.3.9, for ℚ-absolute triples on regular quasi-excellent schemes
  (`functorial-principalization-with-boundary`; AKMW §§1.2.1–1.2.3); (b) functorial resolution of
  pairs (X, Z) on reduced quasi-excellent ℚ-schemes satisfying Abramovich–Temkin 2019 Assumption 2.2.7
  (`functorial-resolution-of-pairs`; their Theorem 2.2.10, from Temkin 2018); (c) Hironaka's form of
  Chow's lemma, in which the dominating blow-up's ideal is the unit ideal on U and the construction is
  functorial for absolute isomorphisms (`functorial-elimination-of-indeterminacy`; AKMW §1.2.4,
  Lemma 1.3.1; SchemeAndStackFoundations §4.12 `modification_domination` gives existence without
  functoriality). The lifting of a group action through a resolution is not a gap: it follows from
  functoriality for smooth and regular morphisms (§§7.1, 7.6) and is proved here.
- **D9 (open conventions of the filing, settled for the targets).** (i) Toroidal carrier: the toroidal
  schemes of ToroidalEmbeddings §2.2 (Zariski log regular), with the chart-based embeddings of AKMW
  compared through its §§9.1–9.3; the supplier has decided this. (ii) A regular closed subscheme Z of a
  regular scheme has normal crossings with a normal crossings divisor D when, at every point of Z,
  some regular system of parameters cuts out Z by a subset of the parameters and every local branch of
  D by one of them (a centre may lie in a component); over a field of characteristic 0 this agrees
  with the coordinate form of ResolutionOfSingularitiesCharacteristicZero §§1.3, 1.5 (a Check).
  (iii) Birational maps are Mathlib `Scheme.PartialIso`s with dense domain and image, and every
  morphism the targets produce is a blow-up of a nowhere dense centre, so the choice between
  `Scheme.BirationalOver` and "isomorphism over a dense open" does not arise in the targets.
  (iv) Projectivity over an end is stated as "is the blow-up of a coherent ideal that is the unit ideal
  on U", which is what Abramovich–Temkin 2019 prove and, over a regular base, is equivalent to
  projectivity (their §2.1.8); where `ℙ(E)` is needed, projective morphisms are ModularCurves §0.7's.
  (v) Weighted blow-ups enter only through their coarse spaces, which are schemes (WeightedBlowUps
  §§6.3, 6.4). (vi) Inverse images of normal crossings divisors are reduced, as filed. (vii) The sign
  rule is EquivariantIntersectionTheory Conventions item 2, which WeightedBlowUps also uses.
- **D10 (supplier labels).** The filing cites its siblings by their filed letters; the design cites
  the current sections (table below) and the merge order puts this roadmap after all five siblings.
- **D11 (items the filing reserved "to be established before design").** Settled here: existence for
  proper birational maps of regular quasi-excellent ℚ-schemes (T1). Left to the design, each a lemma
  with a source: `B₋`, `B₊` against `X₊`, `X₋` on toric charts (proof of AKMW Lemma 4.2.2;
  Abramovich–Temkin 2018 §5.1.17); that `X/G` satisfies `IsGeometricQuotient`; the closing assertion
  of AKMW Example 2.2.1 and the matching of its signs with ToricWeakFactorization Layer 2 (whose
  Conventions already record that the base sits at the upper boundary in AKMW's proof of Theorem
  2.7.1); the ideals `J_i` of the toroidal factorization (Abramovich–Temkin 2019 §3.1). Not a target:
  Abramovich–Temkin 2017 Theorem 5.4.2 without the freeness hypothesis of its Introduction's Theorem
  1.1.2 (read in arXiv version 4 only).
- **D12 (size).** The filing has about ninety statements across seven layers. If the design cannot
  keep one reviewable roadmap, the cut is: this roadmap through T1, T2 and T4 (areas A–G and the
  existence theorem); a Part II for T3 and T5 (functoriality for absolute isomorphisms of maps, the
  normal crossings refinements for maps, algebraic spaces), which also waits on the gap D8 (c), and
  for the other categories of Abramovich–Temkin 2019 §6.

### Filed supplier labels and the current sections (D10)

| filed citation | current section |
|---|---|
| ToricWeakFactorization T2; "Layer 7" (deferred geometric form) | §6.2; Scope and ownership ("Geometric statements are not made here") |
| ToricWeakFactorization Layer 2 | Layer 2, §§2.1–2.5 |
| ToricWeakFactorization Layer 4 (π-desingularization, fan form of relative projectivity) | §4.5; §5.4 over a base |
| ToricWeakFactorization Layer 6 (b) / (c) / (d) / (e) | §7.2 / §7.3 / §7.4 (b) / §7.4 (c) |
| ToroidalEmbeddings 0 (a), (b) (formal, étale definitions) | §§9.1, 9.2 |
| ToroidalEmbeddings 1 (c) (the complex) | §3.4 |
| ToroidalEmbeddings 2 (a)–(e) (modifications, dictionary, regularity, projective subdivisions) | §§4.1–4.4, 6.1, 5.4 |
| ToroidalEmbeddings 2 (g) (toroidal birational maps) | §4.5 |
| ToroidalEmbeddings 3 (a), (g) (toroidal morphisms, log smooth reading) | §§7.1, 9.3 |
| ToroidalEmbeddings 4 (a) (toroidal schemes) | §2.2 |
| ToroidalEmbeddings 4 (e), (e3), (e5) (toroidal blow-ups, saturation) | §§5.2, 5.3 |
| ToroidalEmbeddings 5 (a)–(c) (centres, star subdivisions, barycentric) | §§6.2, 6.3 |
| ConeComplexesAndSubdivisions Layer 0 (d) (generalized cone complexes) | §§6.1–6.3 |
| WeightedBlowUps Layer 5 (c), (f) (coarse spaces; toric model) | §§6.3, 6.4 |
| WeightedBlowUps on quotients by diagonalizable groups | §§0.2–0.4 (now owned there, D6) |
| ReesValuationsAndNormalizedBlowUps Layer 7 | no owner (D7) |
| ToroidalSemistableReduction Layer 0 (d) | ToroidalEmbeddings §§7.1, 9.3 |

## Final targets

### Conventions used by the targets

Schemes are Mathlib's. A variety over a field k is an integral separated scheme of finite type over
k; complete means proper over k; nonsingular means regular (`IsRegular`), which over a field of
characteristic 0 is smoothness over k. A proper birational map `φ : X₁ ⇢ X₂` of reduced separated
schemes is an isomorphism of dense open subschemes whose graph closure in `X₁ × X₂` is proper over both
factors (AKMW Definition 1.5.3; Abramovich–Temkin 2019 §1.6); it is an isomorphism on an open U of
`X₁` when U lies in its domain and φ restricts to an open immersion of U. A step "ϕ or ϕ⁻¹ is the
blow-up of Z" means that one of the two maps is a morphism isomorphic, over its target, to the Tau Ceti
blow-up of the ideal of the closed subscheme Z. A weak factorization of φ respecting U is a chain
`X₁ = V₀ ⇢ V₁ ⇢ ⋯ ⇢ V_l = X₂` (l ≥ 0) of proper birational maps of regular schemes composing to φ, each
an isomorphism on the image of U, each step or its inverse the blow-up of a regular closed subscheme
disjoint from the image of U (centres need not be irreducible; an empty centre is allowed). Its
*projectivity index* is an `i₀` such that `V_i ⇢ X₁` for `i ≤ i₀` and `V_i ⇢ X₂` for `i ≥ i₀` are
morphisms, each the blow-up of a coherent ideal that is the unit ideal on U, respectively on φ(U)
(D9 (iv)).

### Headline targets (for `Suggested.lean`)

**T1 — existence for proper birational maps of regular quasi-excellent ℚ-schemes.** Let `X₁`, `X₂` be
separated regular Noetherian quasi-excellent schemes over ℚ (SchemeAndStackFoundations §0.21), `φ :
X₁ ⇢ X₂` a proper birational map and U an open of `X₁` on which φ is an isomorphism. Then φ has a
weak factorization respecting U, through regular Noetherian quasi-excellent schemes, with a
projectivity index. *Source and route.* Abramovich–Temkin 2019, Theorem 1.2.1 for blowings up, and the
reduction of its §1.6, which prints no statement; the triage settles the statement by this route, and
the design re-checks it: resolve the graph closure by blowings up that are isomorphisms over its
regular locus (ResolutionOfSingularitiesCharacteristicZero §7.5), so over U; dominate each of the two
resulting proper birational morphisms by a blow-up whose ideal is the unit ideal on U
(SchemeAndStackFoundations §4.12, `modification_domination`, componentwise), resolve again, and use
that composites of U-admissible blow-ups are U-admissible blow-ups (Stacks 080L) and that a blow-up
of `X₂` dominating a birational `X₁ → X₂` is the blow-up of the pulled-back ideal on `X₁`; this yields
a regular R that is a U-admissible blow-up of both `X₁` and `X₂`; apply Theorem 1.2.1 to `R → X₁` and
`R → X₂` and join the two chains at R, which is the index. *Checks.* (a) AKMW Theorem 0.1.1:
complete nonsingular varieties over an algebraically closed field of characteristic 0, with
irreducible centres, obtained by splitting each regular centre into its connected components, which are
disjoint and irreducible, and blowing them up one at a time (each intermediate scheme stays a blow-up
of the same end); in particular all `V_i` are projective when `X₁` and `X₂` are. (b) Bonavero, the
refinements after Théorème 1.1: proper birational maps of nonsingular varieties not assumed complete,
over a field not assumed algebraically closed. (c) Włodarczyk 2009 Theorem 0.0.1 (1), (3). (d) The
quadratic Cremona map of `ℙ²_ℚ`: three point blow-ups, then three blow-downs, `i₀ = 3`. (e) A proper
birational map of regular schemes of dimension one is an isomorphism, with `l = 0`.

**T2 — functorial weak factorization of blowings up (Abramovich–Temkin 2019, Theorem 1.2.1, Theorem
1.3.3 (1), Definitions 1.3.1, 1.3.2).** The objects of `Bl_rs` are triples `(X₂, I, D₂)`: `X₂` a
regular Noetherian quasi-excellent ℚ-scheme, I a coherent ideal with `X₁ = Bl_I X₂` regular and
`X₁ → X₂` birational, `D₂` a normal crossings divisor on `X₂` whose (reduced) preimage `D₁` is a normal
crossings divisor, and `U = X₂ ∖ (D₂ ∪ V(I))`; the arrows are regular surjective morphisms `g : X₂′ →
X₂` with `g*I = I′` and `g⁻¹D₂ = D₂′`. Statement: there is a section of the forgetful functor from
weak factorizations to `Bl_rs`, assigning to each object regular schemes `V₀ = X₁, …, V_l = X₂`,
regular centres `Z_i` and coherent ideals `J_i` on `X₂` (`J₀ = I`) such that the steps compose to
`X₁ → X₂`; each `V_i → X₂` is a morphism, the blow-up of `J_i`, with `J_i` the unit ideal on U; each step
or its inverse is the blow-up of `Z_i`, disjoint from U; the preimage `D_{V_i}` of `D₂` is a normal
crossings divisor and `Z_i` has normal crossings with the preimage of `D₂` in the scheme containing it
(D9 (ii)); and every arrow g induces `J_i′ = J_i·O_{X₂′}` and `Z_i′` the preimage of `Z_i`. *Checks.*
`D₂ = ∅`; `V(I) ⊆ D₂`, where the exceptional divisors lie in `D_{V_i}`; for `X₂` of finite type over a
field of characteristic 0 and g an automorphism, the factorization is g-equivariant.

**T3 — varieties over any field of characteristic 0, functorial for absolute isomorphisms (AKMW
Theorem 0.3.1, case (1), clauses (1)–(6) and Remarks (1), (2), read for schemes; Włodarczyk 2009
Theorem 0.0.1 (1)–(4)).** Let L be a field of characteristic 0. To every birational L-map `φ : X₁ ⇢
X₂` of complete nonsingular varieties over L and open U of `X₁` on which φ is an isomorphism, one
can assign a weak factorization respecting U, through complete nonsingular varieties over L, such that:
(a) an absolute isomorphism (an isomorphism `Spec L → Spec L′` with compatible isomorphisms `X_i →
X_i′` over it carrying U to U′ and φ to φ′) induces absolute isomorphisms `V_i → V_i′` commuting with
the steps; (b) there is an index `i₀` with `V_i → X₁` projective for `i ≤ i₀` and `V_i → X₂` projective
for `i ≥ i₀` (so each `V_i` is a scheme, projective when `X₁`, `X₂` are); (c) with `E_i` the exceptional
divisor of `V_i → X₁` (`i ≤ i₀`) or `V_i → X₂` (`i ≥ i₀`), the centres in `V_i` have normal crossings with
`E_i`, and with the reduced preimage of `X₁ ∖ U` (respectively `X₂ ∖ U`) when that is a normal crossings
divisor; (d) if `X₁ ∖ U` and `X₂ ∖ U` are strict normal crossings divisors, every `V_i ∖ U` is one and
every centre has normal crossings with its components (Włodarczyk 2009 (2); Włodarczyk 2003,
statement 0.0.1). Supporting consequence: (e) if a group G acts on `X₁` and `X₂` by absolute
automorphisms commuting with φ and preserving U, it acts on every `V_i`, the steps are G-equivariant and
the centres G-stable (AKMW Remark (2)). *Checks.* AKMW Theorem 0.1.1 is the case of an algebraically
closed L after splitting centres; functoriality forbids irreducible centres (AKMW Remark (1)): for the
Cremona map of `ℙ²` with the symmetric group on three letters permuting coordinates on both sides, the
first equivariant step blows up the three coordinate points at once.

**T4 — toroidal weak factorization (Abramovich–Temkin 2019, Proposition 3.1.1 with Lemma 3.5.1; AKMW
Theorems 1.6.1, 2.7.1; Matsuki, Correction, item 2).** (a) Let `(X₁, U₁)`, `(X₂, U₂)` be regular toroidal
schemes (ToroidalEmbeddings §2.2) and `ψ : X₁ ⇢ X₂` a proper toroidal birational map (§4.5). Then ψ is a
composite of toroidal birational maps of regular toroidal schemes `(V_i, U)`, each an isomorphism on U,
each step or its inverse the blow-up of a union of pairwise disjoint closures of strata of codimension
at least two (ToroidalEmbeddings §6.2), with an index `i₀` such that `V_i → X₁` (`i ≤ i₀`) and `V_i → X₂`
(`i ≥ i₀`) are toroidal blow-ups (ToroidalEmbeddings §5.4). (b) If `X₁ → X₂` is the normalized blow-up
of a toroidal ideal on a regular toroidal `X₂` with `X₁` regular, the factorization can be chosen
functorially for regular surjective morphisms `g : X₂′ → X₂` with `g⁻¹(U_{X₂}) = U_{X₂′}`, the ideal being
pulled back, all terms toroidal blow-ups of `X₂`. No characteristic hypothesis: Abramovich–Temkin 2019
§3 imposes none and the route is combinatorial (ToricWeakFactorization §§7.2–7.4 through
ToroidalEmbeddings §§4.4, 5.4, 6.2); the design re-checks this reading. *Checks.* AKMW Theorem 2.7.1
for nonsingular toroidal embeddings without self-intersection over an algebraically closed field of
characteristic 0 (ToroidalEmbeddings §§9.1–9.3), with irreducible centres after splitting; the
quadratic Cremona map of `ℙ²` with its toric boundary (ToroidalEmbeddings §4.5, Checks).

**T5 — algebraic spaces (AKMW Theorem 0.3.1, case (1)).** T3 for complete nonsingular algebraic spaces
over a field L of characteristic 0 (SchemeAndStackFoundations Layer 1), blow-ups of algebraic spaces
along ideal sheaves being WeightedBlowUps §4.7's blow-ups of algebraic stacks restricted to spaces and
regularity being tested on an étale atlas. The last has no statement on main; the design places it with
SchemeAndStackFoundations as a gap or states it in its vocabulary layer (a definition and its étale
locality). T3 is the case of schemes. Whether T5 enters `Suggested.lean` depends on the carriers at the
pin (Risks).

### Supporting targets by area

The areas follow what the headline targets need, worked backwards (D5); the design orders and names
its own layers.

- **A. Vocabulary.** Proper birational maps and their composition, weak and strong factorizations,
  the index, the categories `Bl_rs` and `Fact_rs`; blowing up a disjoint union is blowing up its parts
  in turn; the normalized blow-up (D7). Sources as in Conventions; Abramovich–Temkin 2019 §§2.1.2,
  2.1.8, 2.1.10.
- **B. Diagonalizable groups.** Relatively affine actions and `X ⫽ G` (Abramovich–Temkin 2018 §5.1.1,
  Theorem 5.1.2, §§5.1.7, 5.1.8, 5.1.17); stabilizers of arbitrary points (§§3.1.3, 3.1.4); limits,
  `B₊`, `B₋`, `F⁺`, `F⁻` (Włodarczyk 2009 Definition 1.1.2; AKMW Definitions 2.1.1, 2.1.2; Bonavero §2.1);
  strongly equivariant, strongly étale and inert morphisms (Abramovich–Temkin 2018 §§5.3.1, 5.3.3,
  5.5.1, 5.5.3, 5.5.5; AKMW Definition 1.7.1); Luna's fundamental lemma for diagonalizable groups
  (Abramovich–Temkin 2018 Theorem 5.6.4; Luna 1973, II §2, Lemme fondamental, cited).
- **C. Quotients of `ℙ(E)`.** Abramovich–Temkin 2019 Assumption 4.1.1, Lemma 4.1.2, Lemma 4.2.1 (2),
  (4); parts (1), (3) of Lemma 4.2.1 only under Assumption 4.2.3 (the filing's warning stands).
- **D. Birational cobordisms.** Definition and respecting U (Włodarczyk 2000 Definition 2; AKMW
  Definition 2.1.1; Bonavero §2.2); order, quasi-elementary, elementary, collapsible (AKMW
  Definitions 2.1.3–2.1.6; Włodarczyk 2000 Definition 4; Bonavero Lemme 2.2); decomposition (AKMW Lemma
  2.4.1, Definition 2.4.2, Proposition 2.4.3; Włodarczyk 2009 Lemma 1.7.2); compactified relatively
  projective cobordisms (AKMW Theorem 2.3.1, Proposition 2.4.4, Lemma 2.5.1, Proposition 2.5.2;
  Włodarczyk 2009 Proposition 1.3.2, Lemmas 1.6.1, 1.10.1); the toric model (AKMW §1.4, Example 2.2.1,
  with ToricWeakFactorization Layer 2 and WeightedBlowUps §§6.3, 6.4); regular birational cobordisms of
  blowings up (Abramovich–Temkin 2019 §4.3, Assumptions 4.2.2, 4.2.3, Proposition 4.4.1, Appendix A).
- **E. Locally toric and toroidal actions** (AKMW Definitions 1.5.1, 1.5.5, 1.7.2, Lemma 1.7.3;
  Bonavero Proposition 2.5) and the local description of a quasi-elementary step (AKMW Lemma 2.6.1,
  Theorem 2.6.2; Włodarczyk 2009 Proposition 1.11.1), as comparisons (D5).
- **F. Torification.** `G`-simple and toroidal actions, torific ideals, full actions, toroidal quotients
  (Abramovich–Temkin 2017 §§2.3.16, 3.1.1, 3.1.4, Remark 3.1.5 (i), §3.1.7, §3.3.1, Theorem 3.3.12,
  §§4.2.1, 4.6.1, Theorem 5.4.2 in the form of its Introduction's Theorem 1.1.2, Proposition 5.5.2;
  Theorem 4.6.5 named); AKMW Definition 3.1.1, Lemmas 3.1.2, 3.1.3, Definition 3.1.4, Proposition
  3.2.5, Corollary 3.2.7, §4.1, Lemma 4.1.1, Proposition 4.2.1 and Bonavero Propositions 4.1, 4.4,
  Lemme 4.2, Corollaire 4.6 as the variety case.
- **G. Toroidal weak factorization** (T4).
- **H. The theorems** (T1–T3, T5) with the reduction of maps to blowings up (AKMW §1.2.4, Lemma 1.3.1;
  Bonavero Théorèmes 5.3, 5.5; Abramovich–Temkin 2019 §1.6) and the proof of T2 (Abramovich–Temkin 2019
  §5).

## Suppliers

All are on main or earlier in the merge order than this roadmap, which goes after ToricWeakFactorization
(position 464).

- On main: ResolutionOfSingularitiesCharacteristicZero (§§1.3, 1.5, 5.1, 5.6, 7.0, 7.1, 7.5–7.7);
  SchemeAndStackFoundations (§§0.3, 0.21, Layer 1, 1.13, 1.16, 1.17, 1.21–1.22a, 4.11–4.13, 4.17);
  GroupSchemesOverABase §§1.1, 1.4; ReductiveGroups Layer 4; EquivariantIntersectionTheory
  Conventions, §1.2; DynamicalDegreesOfRationalMaps Conventions, §1.2; ModularCurves §0.7;
  CrystallineCohomology CR.5:log-algebra.2, .3. Cited for comparison only: ArithmeticGaloisRepresentations
  §1.11 and LanglandsParameterStacks §2.2 (reductive quotients), ModularCurves §0.3 and the library's
  `TauCeti.AffineInvariantQuotient` (finite quotients), CountingBundlesAndHallAlgebrasOfCurves §8.1
  and KloostermanSheavesAndBesselIsocrystals §1.2 (attracting loci), LefschetzPencilsAndVanishingCycles
  §0.10 (very tame actions) and AdicCoefficientsAndComparisonsPartII, From
  TauCetiRoadmap.LefschetzPencilsAndVanishingCycles (inert morphisms), EllipticKTheory §6.4 and
  NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (dimension two).
- Earlier in the merge order: ConeComplexesAndSubdivisions (459, #4702), ToroidalEmbeddings (460,
  board design), WeightedBlowUps (462, #4787), ToricWeakFactorization (464, #4746), with the sections
  of the Scope above.
- Gaps to announce: D7 (normalized blow-ups), D8 (a)–(c) (resolution and Chow), regularity of
  algebraic spaces (T5).

## Consumers

- MotivesAndAlgebraicCycles, through its gap `equivariant-grothendieck` requested by
  TopologicalMirrorSymmetryForHitchinSystems (its contract "From TauCetiRoadmap.MotivesAndAlgebraicCycles"):
  the equivariant Bittner presentation by smooth projective G-varieties for a finite group G, which
  rests on T3 (e) with projective ends, and the non-equivariant presentation (Bittner Theorem 3.1),
  which rests on T1 or T3. MotivesAndAlgebraicCycles is on main and earlier in the order, so the
  presentation will come in its later revision or Part II, after this roadmap.
- Proofs that an invariant of complete nonsingular varieties in characteristic 0 does not depend on a
  compactification or a resolution; candidates on main that currently avoid the theorem are
  MixedHodgeModulesAndIrregularHodgeTheory (its independence of the good model, where Yu's proof uses
  weak factorization) and LogCalabiYauPairs (dual complexes of crepant birational pairs, where de
  Fernex–Kollár–Xu use it).
- The destackification Part II proposed by WeightedBlowUps (Bergh–Rydh's weak factorization of
  orbifolds, which WeightedBlowUps cites) is a likely consumer of T2 and of the stack forms named under
  Not treated.

## Sources

Every text below was read legally through the sources service and is recorded in
`packages/WeakFactorizationOfBirationalMaps/sources.toml`; no text is missing.

| id | work | used for | access |
|---|---|---|---|
| akmw2002 | Abramovich–Karu–Matsuki–Włodarczyk, J. Amer. Math. Soc. 15 (2002) 531–572 | T1 Checks, T3, T4, T5; areas B, D, E, F, H | published text on the page of an author (Karu); cited by the published numbering |
| abramovich-temkin2019 | Abramovich–Temkin, Algebra Number Theory 13 (2019) 379–424 | T1, T2, T4; areas A, C, D, H | arXiv 1606.08414v1, numbering agreeing at every locator used |
| abramovich-temkin2017 | Abramovich–Temkin, J. Algebra 472 (2017) 279–338 | area F | arXiv 1407.2629v4 only |
| abramovich-temkin2018 | Abramovich–Temkin, Algebr. Geom. 5 (2018) 77–113 | area B | arXiv 1505.00754 (it says "fiberwise inert" where the filing says "pointwise inert") |
| bonavero2002 | Bonavero, Séminaire Bourbaki exp. 880, Astérisque 282 (2002) | T1 Checks; areas B, D, E, F, H | Numdam |
| wlodarczyk2000 | Włodarczyk, J. Algebraic Geom. 9 (2000) 425–449 | area D | arXiv math/9904074v1 |
| wlodarczyk2003 | Włodarczyk, Invent. Math. 154 (2003) 223–331 | T3 (d) | arXiv math/9904076v5 |
| wlodarczyk2009 | Włodarczyk, Proc. Sympos. Pure Math. 80 (2009) 957–1004 | T1 Checks, T3; areas B, D, E | arXiv math/0601649v1 |
| matsuki2000 | Matsuki, Correction, Tohoku Math. J. 52 (2000) 629–631 | T4 | arXiv math/0006038v1 |
| luna1973 | Luna, Slices étales, Bull. SMF Mém. 33 (1973) 81–105 | area B (cited) | Numdam |
| temkin2018 | Temkin, Israel J. Math. 224 (2018) 455–504 | D8 (b) | arXiv 0912.2570v3; Abramovich–Temkin cite "Theorem 1.1.7" of an earlier version, which is Theorem 1.1.11 in v3 |
| bittner2004 | Bittner, Compos. Math. 140 (2004) 1011–1032 | Consumers | arXiv math/0111062v1 |
| stacks | The Stacks project | T1 route (080L); Not treated (0C5R, 0C5S) | open |

## Risks

1. **Resolution inputs (D8).** Every route to T1–T3 and T5 uses functorial principalization with a
   boundary and functorial resolution of pairs; T3 and T5 also need the functorial form of Hironaka's
   Chow lemma. ResolutionOfSingularitiesCharacteristicZero states resolution compatible with smooth
   and regular morphisms (§§7.1, 7.6) but principalization only without functoriality (§§5.1, 5.6) or
   without regular centres (§7.7). These are large statements, owned there (probably by a Part II),
   and the main risk: the design can state T1–T3 and prove areas B–G and T4 without them, but the
   headline proofs wait on them.
2. **Normalized blow-ups (D7)** have no owner after IntegralClosureOfIdealsAndReductionsPartII left
   them out.
3. **Carriers for `Suggested.lean`.** At the pins there are no quasi-excellent schemes (Tau Ceti has
   `IsGRing` for rings only), no normal crossings divisors and no toroidal schemes. T2 and T4 need
   simple definitions of these or a narrower `Suggested.lean` form (for instance T1 and T3 for
   varieties over a field of characteristic 0, where quasi-excellence is automatic), with the general
   statements in the README; T5 needs blow-ups of algebraic spaces, which are not in the library.
4. **Moving suppliers.** ToroidalEmbeddings is an accepted design without a roadmap pull request;
   ToricWeakFactorization, ConeComplexesAndSubdivisions and WeightedBlowUps are open pull requests and
   may renumber again. The design checks each cited section at its head when it runs.
5. **Versions.** Abramovich–Temkin 2017 was read in arXiv version 4 only; Abramovich–Temkin 2019 cite
   its published Theorems 1.1.2, 1.1.3 and Proposition 5.5.2. The Włodarczyk papers were read in arXiv
   versions only. AKMW's arXiv version 4, which ToricWeakFactorization and ToroidalEmbeddings read,
   numbers §§1.5, 3.1, 3.2 differently from the published text (published Proposition 3.2.5 and
   Corollary 3.2.7 are 3.2.3 and 3.2.6 there; Definitions 1.5.4 (1) and 1.5.5 there are about locally
   toric maps); this roadmap cites the published numbering and must not copy a sibling's AKMW locator
   in those sections without checking it.
6. **Size (D12).** One reviewable roadmap may not hold everything; the cut is given in D12.
