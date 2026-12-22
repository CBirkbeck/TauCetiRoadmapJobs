Verdict: design
Name: AmbientAbelianVarieties
Base: none
Owner: none

## Scope

AmbientAbelianVarieties is Part I of a four-part family. Parts II–IV are the open targets
AmbientAbelianVarietiesPartII–PartIV (#42678–#42680), triaged on their own. Part II covers lines,
the cube law, standard embeddings and the re-embedding kit. Part III covers chordal distances,
canonical weights and heights, and the metric class. Part IV covers arcs and discs and the torus
classes. This part restates the collection's Lean development in the folder
lean/OAI/NumberTheory/ShaAV (OAI26lib) in three layers, keeping the filed section numbers:

- **Layer 1, projective sets (§§1–5).** A projective set is a set with an injective map to the
  normalised vectors of a finite ordered coordinate space that satisfies the cut condition. On it:
  - coordinates, forms of degree d, the ideal I(X) and the Zariski topology (§1);
  - regular functions and regular maps, with presentations and a uniform degree (§2);
  - the Segre product and closed subsets (§3);
  - the base-point lemma (the Nullstellensatz in the form of graded systems of function spaces)
    and saturation (§4);
  - Noetherianity and T1, minors, openness of rank, closed projections, irreducible products,
    identity components of groups with a Noetherian topology, and constant global regular
    functions (§5).
- **Layer 2, ambient abelian varieties (§§6–8).** An ambient abelian variety is an irreducible
  projective set with a commutative group law whose addition (on the Segre square) and negation are
  regular. This layer also covers:
  - conjugation by automorphisms of ℂ, stability, "defined over F", rational points, and conjugate
    functions (§6);
  - pivots, equivariant representatives of forms, generating equations fixed by conjugation, and
    descent of the field of definition to a number field (§7);
  - tangent spaces, the dimension and linear parameters (§8).
- **Layer 3, points and the projective model (§§9–10).** It covers:
  - points of an abelian variety over k-algebras, Galois descent of points, the cocycle model of
    H¹, restriction along chosen lifts and the collection's Ш_loc (§9);
  - the chart axioms, coordinates and panels, the chart-bridge class (§10(a)–(c));
  - the headline, the projective-model class (§10(d)): every abelian variety over a field k with
    ℂ a k-algebra has an equivariant projective model.
  - The closing comparison with the manuscript M2 (filed §11).

The roadmap owns: the point-set calculus of projective sets over an algebraically closed field (G1);
ambient abelian varieties with conjugation by Aut(ℂ); the collection's Ш_loc and its identification
with the library's Ш (G3); the chart-bridge and projective-model classes with their instances; the
projective model over every algebraically closed field (G2).

**Owned elsewhere and cited, never restated:**
- **Abelian varieties.** Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety` (TateShafarevichFiniteness, Conventions).
  It has the same four fields as the collection's `SAV.AbVar`: an object over Spec k, a group
  object, properness and geometric integrality. Commutativity is Mathlib
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`.
- **Points over a field extension.** HeightsRationalPointsAndObstructions §1.0a.
- **Ш(A/K).** SelmerIwasawaCohomology §2.12a (Mathlib `ContinuousCohomology.tateShafarevich`
  on the discrete module A(K̄), with the local H¹ comparison).
- **The vocabulary of fields inside ℂ.** LocalDifferentsThroughEmbeddings (board design #43302),
  its Notation (Amb, AutC, alg, "g fixes K") and 1.1–1.2 (filed §§1–2). The collection's
  AV/Basic.lean imports that roadmap's Green/Galois.lean.
- **Proj and its base change.** SchemeAndStackFoundations §0.3 with Tau Ceti.
- **The projective Nullstellensatz and projective zero sets.** GroebnerEliminationAndBezout §4.4.
- **The Segre closed immersion.** Tau Ceti `AlgebraicGeometry.Proj.isClosedImmersion_segre`;
  the projective-space realisation is in DeligneWeightsAndPurityPartII §4.7.
- **Identity components of group schemes.** GroupSchemesOverABase §4.6.
- **Projectivity of abelian schemes over normal bases.** AbelianSchemesAndArithmeticModuli §§A0.1,
  A2.8(1).
- **Descent of abelian subvarieties along primary extensions.**
  HeightsRationalPointsAndObstructions §1.9.

TateShafarevichFiniteness (on main) lists this formulation under "Not planned here": the
collection's period bound on ambient complex abelian varieties, "a second model of complex
projective abelian varieties beside Tau Ceti's". This roadmap is where that model is stated and
compared with the library's.

**Not merged.** No open target or design plans projective sets, ambient abelian varieties or the
projective model. The roadmaps related to this one:
- *AmbientAbelianVarietiesPartII–IV* are later parts of the same family.
- *ArcsAndDiscsOnAmbientAbelianVarieties* I–III and *SmallSectionsOnAmbientAbelianVarieties* I–III
  are consumers.
- *LocalDifferentsThroughEmbeddings* is a supplier.
- *EllipticCurveTorsorPoints* and *EllipticCurveEnvironments* work on elliptic curves (theta
  models) and do not cite this part.

SmallSectionsOnAmbientAbelianVarieties §3 (base-point-free families generate, with an explicit
bound c·d) is the effective form of the consequence stated in §4(a) here. That is a consumer
refinement, not a second owner (C9).

### Conventions (binding on the design)

- **C1, section ids.** Nine open targets cite this part by its filed numbers (Consumers). Keep
  them:
  - Layer 1 is 1.1–1.5, Layer 2 is 2.6–2.8 and Layer 3 is 3.9–3.10. The comparison with the
    manuscript keeps the number 11, as a closing section 11 or as 3.11.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section
    with minor id n, and they carry a table from every filed §k(x) to its place.
  - The addition keeps the name (A1).
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name,
    never by line. The filed line ranges were checked and are lines of the files.
  - M2 (OAI26TSF) is cited by printed number and page: Lemma 1.3 is on p. 3, and the opening
    paragraphs of §2, before §2.1, are on p. 17. The filed "l.94–97" and "l.783" are lines of the
    manuscript's source text and are not used.
- **C3, one carrier for each object.** The design introduces no second carrier:
  - An abelian variety over k is `TauCeti.AlgebraicGeometry.AbelianVariety k`.
  - A(R) for a k-algebra R is the group of morphisms Spec R → A over Spec k, built with Mathlib
    `AlgebraicGeometry.algSpec`. For a field this is HeightsRationalPointsAndObstructions
    §1.0a's `AbelianVariety.Points`.
  - The places of a number field are Tau Ceti's `TauCeti.GlobalNumberFields.Place` (finite ⊕
    infinite), with its completions. The collection's `SAV.Place` is the same sum, in the other
    order.
  - The H¹ cocycle model of §9(c) is presented through Tau Ceti
    `TauCeti.ContCohomology.explicitH1AddEquivContinuousCohomology` and its discrete form
    `TopRep.explicitH1AddEquivContinuousCohomologyOfDiscrete`. Their `_res` and `_map`
    compatibilities are used, so that §9's H¹ is Mathlib's continuous cohomology in degree one.
  - A projective set and GroebnerEliminationAndBezout §4.4's `projectiveZeroLocus` are two
    presentations of the same subsets. The design states the comparison: the normalised
    representatives of the points of `projectiveZeroLocus I(X)` in ℙ(Ω^ι) are the image of coord.
    It does not add a second notion of zero set.
- **C4, order inside the part.** The filed text has three references to later sections. The
  census shows that no consumer cites the clauses that move, so ids stay stable:
  - §1(e)'s last clause ("regular at every point iff x ↦ [1 : f(x)] is regular") uses §2(a). Move
    that clause into §2.
  - §2(c) (uniform degree) needs §5(a). Move it after §5(a), for example as a last clause of 1.5,
    and leave a pointer at 1.2(c).
  - The paragraph "Classical forms" of §5 cites (A1) of §10. Move it to §10 or to the closing
    comparison.
- **C5, generality.** G1–G3 below are final targets beside the filed ones. Every consumer fixes
  ℂ, so the design keeps the ℂ-forms as the instances Ω = ℂ, under the filed names and ids.
- **C6, citations instead of restatements.** Where a clause is already a library declaration, the
  design cites it (Suppliers): the minor test for finite σ, the coordinate certificate in §4(a),
  Spec and open-immersion lifts in §9(a), and LocalDifferentsThroughEmbeddings 1.1(d).
- **C7, "Abelian subvarieties" (filed §7).** This paragraph restates no declaration of this part,
  and its subject (the collection's reduction to simple varieties, Poincare/Reduction.lean) is not
  restated here. Write it as a remark citing HeightsRationalPointsAndObstructions §1.9 (subvariety
  descent along the primary extension Ω/F̄) and SchemeAndStackFoundations §0.9 (spreading out to
  a finite extension). No new target.
- **C8, statuses.**
  - §10(d) is T1 by the route through (A1). It does not depend on the chart bridge.
  - The existence statement in §10(b) and the instance in §10(c) are T2: the Lean's route, through
    Projectivize/{ChartProof, Construct, Image, Operations}.lean, which are located and not
    restated.
  - §10(a) and the notions in §10(b) are definitions.
  - Every other lettered statement is T1.
- **C9, base-point lemma.** This part owns the qualitative base-point lemma and the saturation
  statement. SmallSections I §3 cites 1.4(a) for the qualitative form and adds the bound.
- **C10, homonym.** The topology of (A1)(iii) and of §10 is the Zariski topology on points: the
  points are the closed points of X_Ω, or the topology tested on affine opens. It is not Tau Ceti's
  analytic `TauCeti.SchemePointTopology.topology`, which carries `projPoint` and the compactness
  results.

## Final targets

Statuses follow C8. Locators are into OAI26lib by file and declaration (C2).

**Layer 1: projective sets** (PV/*.lean, Polar/{Minor, FormsDet}.lean, Poincare/Irreducible.lean).
- **1.1(a)–(e).** Normalisation, forms_0 and forms_1, products of forms, finite-dimensionality, and
  induction on forms. The ideal I(X) and its homogeneous components. Supports of forms are a basis
  of the Zariski topology, and closed sets are zero sets. Projective space is a projective set, and
  so is ℙ¹ with t ↦ [1 : t]. (PV/Basic, Coord, Forms, Homogeneous, Regular, Morphisms, Proj.)
- **1.2(a)–(c).** Regularity at a point is closed under the ring operations, inverses and
  quotients, and is local. The criterion is `regAt_of_fraction`. Regular maps are closed under
  composition, are continuous, pull back regular functions, and have closed equalisers. There is a
  uniform degree for a regular map; this clause moves after 1.5(a) by C4. (PV/Regular,
  Morphisms: `Presents`, `pull`; PV/Compact.)
- **1.3(a)–(b).** The Segre product X × Y is a projective set (the cut condition by rank one):
  - its projections and pairings are regular, and graphs are closed;
  - forms on X × Y are spanned by products, and slices of forms are forms;
  - closed subsets with the same coordinates are projective sets, with the subspace topology and
    the same irreducibility.

  (PV/Product, ProdMap, Biforms, Idx, Sub.)
- **1.4(a)–(b).** The base-point lemma for graded systems R_n with R_m·forms_n ⊆ R_(m+n), in its
  first form and in the form for a single f. The consequence: V ⊆ forms_d without common zero
  gives V·forms_n = forms_(d+n) for large n. Saturation in degree d, and saturation in every large
  degree without irreducibility. (PV/Basepoint: `eventually_pow_mem`, `eventually_forms_le`,
  `eventually_mul_forms_eq`, `Saturated`, `eventually_saturated`.)
- **1.5(a)–(g).** These are:
  - (a) Noetherian and T1;
  - (b) the minor tests over every field K and every index set σ, and determinants of matrices of
    forms (Polar/Minor: `minor_test`, `eval_minor_test`; Polar/FormsDet);
  - (c) openness of rank (PV/Rank);
  - (d) closed projections X × Y → Y, and closed images and ranges of regular maps
    (PV/Proper: `isClosedMap_snd`);
  - (e) products of irreducible projective sets are irreducible (PV/ProdIrred);
  - (f) identity components in an abelian group with a Noetherian topology and continuous
    x ↦ a − x, x ↦ x − a (Poincare/Irreducible);
  - (g) multiplication by everywhere-regular functions preserves forms_d under saturation;
    everywhere-regular functions on an irreducible X are constant, and X is saturated in degree 0
    (PV/Const).

**Layer 2: ambient abelian varieties** (AV/*.lean, Smooth/{Tangent, Basic}.lean).
- **2.6(a)–(d).** The definitions: act_g, `Stable`, `Defined` over F ∈ Amb, rational points, and
  ambient abelian varieties (`SAV.AV`) with `AV.Stable`, `AV.Defined` and `Algebraic`. Then:
  - (b) the calculus of stability, with `rat_iff` through LocalDifferentsThroughEmbeddings 1.1(d),
    the rational points form a subgroup, and `Defined.up`;
  - (c) componentwise conjugation on Segre products, and conjugate functions gal_g as g-semilinear
    ring automorphisms preserving forms_d and regularity;
  - (d) regular maps into an ambient abelian variety form a group, and translations and n· are
    regular.

  (AV/Basic, Act, Group.)
- **2.7(a)–(c).** Pivots (`exists_pivots`, `exists_fixed_basis`). Equivariant representatives P_d
  (`poly`, `poly_gal`, `poly_fixed`, `poly_coeff`). Equations: a finite set of generators of I(X)
  fixed by every stable g (`equations`, `cut_equations`, `coeff_equations`). "Defined over F" iff
  the equations have coefficients in F (`defined_of_equations`). A dense set of F-rational points
  gives definition over F (`defined_of_dense`). Definition over alg gives definition over a
  number field (`exists_numberField`). (AV/Pivot, Poly, Equations.) The "Abelian subvarieties"
  paragraph follows C7.
- **2.8(a)–(b).** Tangent spaces T(x, i), den = lead(0), the dimension g(X) = dim T(0, den), and
  linear parameters with their regularity. (Smooth/Tangent, Basic.)

**Layer 3: points and the projective model** (Statement/*.lean, Projectivize/*.lean).
- **3.9(a)–(c).** These are:
  - (a) Spec on k-algebras, affine patches, and lifts through affine opens;
  - (b) injectivity of X(K) → X(L) for field maps, descent of points fixed by endomorphisms with
    fixed field e(K) (`spec_injective`, `spec_descent_of_fixed`), and Galois descent with d_K P
    in characteristic 0;
  - (c) G_K acting on A(K̄); cocycles, coboundaries and H¹(K, A); lifts of field maps and
    restriction; lift-independence on classes (`resZ_conjugate`, `resZ_difference`, `res_eq`);
    Ш_loc(A/K) for a number field (`Sha`, `localization`, `Place.lift`); and `mem_Sha_iff`,
    `local_eq_zero_iff`.

  The comparison with the library's Ш is G3. The collection's Comparator.lean is located only.
  (Statement/AbVar, Galois, H1, Place, Finiteness, Spec, Points, Restrict.)
- **3.10(a)–(c).** Charts on an abelian group with a topology (`SAV.Projectivize.Chart`,
  `Chart.Compatible`), coordinates with panels and decoding (`Chart.Coordinates`; `Cross` from
  Box.lean). Every chart has coordinates, and the image is an irreducible projective set with
  regular subtraction (T2). The class `ChartBridge` and its instance `chartBridge` (T2).
  (Projectivize/Chart, Coordinates, ChartBridge.)
- **3.10(d), headline.** Let k be a field with a k-algebra structure on ℂ, and A an abelian
  variety over k. Then there are an ambient abelian variety X and an additive bijection
  e : A(ℂ) → X with coord(e(A(σ)p)) = σ∘coord(e(p)) for every k-automorphism σ of ℂ and every
  p ∈ A(ℂ). This is the class `SAV.HasProjectiveModel` (Projectivize/Interface.lean) with its
  instance (Projectivize/Projectivize.lean), which takes no class argument. Status T1 through (A1):
  - A is an abelian scheme by AbelianSchemesAndArithmeticModuli §A0.1, and projective by its
    §A2.8(1).
  - (A1) is applied to a closed immersion into ℙⁿ_k and to the addition and negation.
- **11, the closing comparison.** M2 Lemma 1.3 (p. 3) reduces to a geometrically simple,
  principally polarised A with the polarisation from a symmetric ample Θ. The opening of M2 §2
  (p. 17) fixes projectively normal embeddings by powers of Θ and Θ|Z. The Lean assumes neither
  and proves 3.10(d).

**General forms (final targets beside the filed ones; C5).**
- **G1, Layer 1 over every algebraically closed field.** For every algebraically closed field Ω,
  define projective sets over Ω with normalised coordinates in Ω^ι. Then every clause of 1.1–1.5
  holds over Ω. The filed statements are the case Ω = ℂ.
  - 1.1–1.3 and 1.5(a), (b), (c), (e) hold over every field, and 1.5(f) is pure topology. The
    Nullstellensatz enters only in 1.4, 1.5(d) and 1.5(g).
  - The minor tests 1.5(b) are stated over every field K and every index set σ, as filed.
    SmallSectionsOnAmbientAbelianVarietiesPartII uses them over the fields K and L of its §11,
    with σ the infinite set of exponents of power series.
  - Ambient abelian varieties over Ω (the first sentence of 2.6(a)) are defined at the same
    generality. The conjugation calculus of 2.6–2.7 stays over ℂ with Aut(ℂ), as filed, since it is
    written in LocalDifferentsThroughEmbeddings's vocabulary.
- **G2, the projective model over every algebraically closed field.** Let k be a field, Ω an
  algebraically closed field that is a k-algebra, and A an abelian variety over k (Tau Ceti
  `AbelianVariety k`, any universe). Then there are an irreducible projective set X over Ω with a
  commutative group law, whose addition and negation are regular, and an additive bijection
  e : A(Ω) → X with coord(e(A(σ)p)) = σ∘coord(e(p)) for every k-automorphism σ of Ω.
  - The route is the filed route of 3.10(d) word for word, since (A1) is already stated for every
    algebraically closed Ω.
  - For any closed immersion of a k-scheme X₀ into ℙⁿ_k, X₀(Ω) is a projective set over Ω; this is
    (A1)(ii).
  - 3.10(d) is the case Ω = ℂ, in the lowest universe.
- **G3, Ш_loc is the library's Ш.** For every number field K and every abelian variety A over K,
  the collection's Ш_loc(A/K) of 3.9(c) is identified with Ш(A/K) of SelmerIwasawaCohomology
  §2.12a (TateShafarevichFiniteness's `sha A`), by an additive isomorphism natural in A. The
  identification goes in three steps:
  - Tau Ceti's explicit H¹ comparison identifies the cocycle model with Mathlib's continuous
    cohomology. Its `_res` and `_map` lemmas identify restriction along the chosen lifts with
    restriction along `Field.absoluteGaloisGroup.map`.
  - 3.9(c)'s lift-independence removes the choice of lifts.
  - SelmerIwasawaCohomology §2.12a's local H¹ comparison passes from the coefficients A(K̄) of
    Mathlib's `tateShafarevich` to the coefficients A(K̄_v) of Ш_loc.

  The collection's Comparator.lean proves only an injection of the fixed-coefficient group into
  Ш_loc, in the lowest universe. The design fixes the status: T1 if the local comparison applies
  as stated there, else T2 with this route.

## Suppliers

All on main unless marked. Mathlib and Tau Ceti are at the pins of lake-manifest.json.

- **LocalDifferentsThroughEmbeddings** (board design #43302; must precede this roadmap in the
  merge order): Notation (Amb, AutC, alg, Fixes); 1.1(d) and 1.2(a), which are filed §1(d) and
  §2(a) of that roadmap. 1.1(d) is also Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`,
  which 2.6(b) and 2.7(c) may cite directly.
- **TateShafarevichFiniteness**: Conventions (the abelian-variety carrier, `sha A`); the 2.1 Check
  comparing the collection's abelian statement. Used by 3.9 and G3.
- **SelmerIwasawaCohomology** §2.12a: Ш(A/K) and the local H¹ comparison (3.9(c), G3).
- **HeightsRationalPointsAndObstructions**: §1.0a, native points over field extensions (3.9);
  §1.9, `abelianHom_primaryExtension` with its subvariety-descent API (C7).
- **AbelianSchemesAndArithmeticModuli**: §A0.1, the field adapter
  `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety`; §A2.8(1), projectivity of an abelian
  scheme over a Noetherian normal base, here Spec k (3.10(d), G2).
- **SchemeAndStackFoundations**:
  - §0.3, Proj and its base change: Tau Ceti `AlgebraicGeometry.Proj.isPullback_baseChange` and
    `AlgebraicGeometry.Proj.isPullback_symmetricAlgebra_baseChange`;
  - §0.9, spreading out (C7);
  - the addition (A1), below.
- **GroebnerEliminationAndBezout** §4.4: `projectiveZeroLocus`, the projective weak Nullstellensatz
  (C3 comparison; the route of 1.4(a)).
- **DeligneWeightsAndPurityPartII** §4.7: the Segre closed immersion of products of projective
  spaces (comparison in "Classical forms").
- **GroupSchemesOverABase** §4.6: identity components over a field (comparison for 1.5(f)).

**Mathlib:**
- `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (1.4);
- `AlgebraicGeometry.pointEquivClosedPoint` and `closure_closedPoints` ((A1)(iii));
- `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` (C3);
- `AlgebraicGeometry.algSpec.fullyFaithful` and `AlgebraicGeometry.IsOpenImmersion.lift` (3.9(a));
- `ContinuousCohomology.tateShafarevich` and `Field.absoluteGaloisGroup.map` (G3);
- `AlgebraicGeometry.GeometricallyIrreducible` and `AlgebraicGeometry.Proj` ("Classical forms");
- `MvPolynomial`, `MvPolynomial.IsHomogeneous`, `IrreducibleSpace`, `NoetherianSpace`,
  `Module.finrank`.

**Tau Ceti, cited instead of restated:**
- `Matrix.linearIndependent_row_iff_exists_det_submatrix_ne_zero` (rows independent iff some
  maximal minor is nonzero, for a finite column set): 1.5(b) when σ is finite. The case of an
  arbitrary σ reduces to it on finite subsets, and that reduction is this roadmap's.
- `TauCeti.exists_homogeneous_coordinate_certificate`: the step "one exponent N with every x_i^N in
  the ideal" of 1.4(a)'s route.
- `AlgebraicGeometry.Scheme.baseRingToGlobalSections_bijective_of_geometricallyIntegral`: the
  comparison for 1.5(g). The filed name omits the namespace `AlgebraicGeometry`.
- `TauCeti.ContCohomology.explicitH1AddEquivContinuousCohomology` (with `_res`, `_map`),
  `TopRep.explicitH1AddEquivContinuousCohomologyOfDiscrete` (C3, G3).
- `TauCeti.GlobalNumberFields.Place` and `Place.Completion` (C3).

**Addition (A1) to SchemeAndStackFoundations §0.3**, the equivariant point set of a closed
subscheme of projective space, with clauses (i)–(v) as filed and over every algebraically closed Ω.
The search found the following:
- **Cited, not added:**
  - (i), coordinates of points: Tau Ceti `TauCeti.SchemePointTopology.projPoint`,
    `exists_projPoint_eq` (every K-point of Proj(Sym_K(ι → K)) has coordinates with one coordinate
    equal to 1) and `projPoint_eq_projPoint_iff` (proportionality). With the base change of Proj
    (§0.3) these give the coordinate vector of an Ω-point of ℙⁿ_k. `TauCeti.exists_eq_projChartEval`
    gives chart homomorphisms as evaluations.
  - (iii), basis and closed points: Tau Ceti `AlgebraicGeometry.Proj.isBasis_basicOpen_pos` and
    `ProjectiveSpectrum.exists_ne_zero_forall_mem_symmetricAlgebra_iff_of_isClosed` (closed points
    of Proj(Sym N) over an algebraically closed field are rational), with the Mathlib declarations
    above.
  - (iv), the closed immersion: Tau Ceti `AlgebraicGeometry.Proj.segre` and
    `AlgebraicGeometry.Proj.isClosedImmersion_segre`, for any ring and any coordinate sets. This
    replaces the closed-immersion part of the filed route of (iv).
- **The addition** (in neither library):
  - equivariance under the k-automorphisms of Ω, and the uniqueness of the normalised vector
    (part of (i));
  - (ii) in full: the image is the set of normalised zeros of the ideal, and it satisfies the cut
    condition;
  - (iii)'s statement for X(Ω): the topology basis and irreducibility;
  - the coordinate formula of (iv), normalised lexicographically;
  - (v) in full: local homogeneous presentations of morphisms.

## Consumers

These targets cite this part by its filed numbers; C1 maps them.

- **AmbientAbelianVarietiesPartII** (#42678): Notation; 1.1(b); 1.2(a), (b); 1.3(a), (b);
  1.4(a), (b); 1.5(a), (b), (d), (e), (g); 2.6(a), (b), (c); 2.7(b); 3.10 with (A1)(iii); 3.10(d);
  11 (M2's locators "through Part I §11"); its Sources name "§§1–7, 10, 11".
- **AmbientAbelianVarietiesPartIII** (#42679): 1.5(b); 2.6(d); 3.10(d).
- **AmbientAbelianVarietiesPartIV** (#42680): 1.5(d); 2.8(b); 3.10(d).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (#42717): 2.6(a).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#42718): Notation; 1.2(a) (the criterion),
  1.2(b); 1.3(a); 2.6(a), (d); 2.8(a).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (#42719): 1.1(a); 1.2(a); 2.6(a); 2.8(b).
- **SmallSectionsOnAmbientAbelianVarieties** (#42739): Notation; 1.1(a), (c); 2.6(c);
  2.7(a), (b), (c); 2.8(b).
- **SmallSectionsOnAmbientAbelianVarietiesPartII** (#42740): Notation; 1.1(c); 1.5(b) (the second
  minor test, over arbitrary fields, σ infinite); 2.6(a); 2.8.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): 2.6(a), (b); 2.7(c).

No consumer cites 1.1(e), 1.2(c), 1.5(c), 1.5(f), 3.9 or 3.10(a)–(c) (C4). Through these
consumers, the family's end goal consumes this part: the collection's finiteness of Ш, compared
with TateShafarevichFiniteness 2.1. No roadmap on main or in an open pull request cites
AmbientAbelianVarieties.

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI/NumberTheory/ShaAV | files and declarations per section (Final targets) | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Lemma 1.3 (p. 3); §2, opening paragraphs (p. 17) | the authors' repository (author-page) | certified |

Both are recorded in packages/AmbientAbelianVarieties/sources.toml, with the same keys as in the
family's other manifests. 42 of the restated or located files were read at the same commit
through the sources service. The declarations named in the filed Source lines are at the stated
lines; the triage report lists the spot checks. Comparator.lean has a header from The Formal
Conjectures Authors (Apache-2.0); it is located, not restated. The filed text cites no book or
paper. The classical comparisons in "Classical forms" and in (A1)'s route cite roadmaps and
library declarations. The design may add Stacks Project tags for Proj and closed points, which are
open access. No text is missing.

## Risks

- **(A1) is a supplier addition to SchemeAndStackFoundations §0.3 (on main).** Until that
  roadmap's revision writes it, the Needs of 3.10(d) and G2 point at an unapplied addition. (A1)(ii)
  and (v) are real work: the normalised zeros, the cut condition, and local homogeneous
  presentations of morphisms of closed subschemes. The design should give their routes in full.
- **The chart bridge (3.10(b)–(c)) is T2.** The Lean's proof runs through about 700 lines of
  ChartProof.lean and through Construct, Image and Operations, none of them restated. The headline
  does not depend on it (C8); only the class and its instance do.
- **The supplier LocalDifferentsThroughEmbeddings is a board design**, not yet in the merge order.
  This part needs it earlier. Its ids are 1.1–1.2 for the filed §§1–2.
- **Generality G1 changes the carrier of Layer 1** from ℂ to an algebraically closed Ω. If the
  ℂ-forms are not kept as abbreviations under the filed names, nine consumers' citations break.
- **Universes.** The collection works in `Type`. Tau Ceti's `AbelianVariety` and Mathlib's
  continuous cohomology are universe-polymorphic. G2 and G3 should be stated at `Type u`, with the
  collection's statements as the lowest-universe instances.
- **The G3 status** depends on how SelmerIwasawaCohomology §2.12a states the local H¹ comparison.
  That comparison is planned there, not proved in the pinned libraries. If its statement does not
  match the change of coefficients A(K̄) → A(K̄_v) along the chosen lifts, G3 is T2.
- **The three forward references** inside the filed part (C4) must be removed. A gate that checks
  that every Need is an earlier section will refuse them as filed.
- **Sources.** None are missing. The library is machine-written and not refereed. It is consulted
  as text, and nothing is built.
