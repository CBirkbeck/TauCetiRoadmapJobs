Verdict: design
Name: AbelianCategoriesWithLength
Base: none
Owner: none

# Abelian categories with a length, Part I: additive categories with cuts, images and preimages of cuts, the graph criterion and factorisation, the comparison with abelian categories, charges, lengths and the rank distance

## Scope

This is a new roadmap. It is Part I of a four-part family. Parts II–IV are their own board targets
(#45547, #45548, #45549, all available) and become Part II–IV roadmaps on this base, by the board's
convention for the later parts of a family. The filed text (`packages/AbelianCategoriesWithLength/filed.md`)
is the specification. The report (`reports/TARGET-AbelianCategoriesWithLength.md`) records the
searches and the check of the filed mathematics.

**Why `design`.** Nothing on main, in the open roadmap pull requests, on the board or in the pinned
Mathlib and Tau Ceti states an additive category with cuts, the calculus of its cuts, or real charges
and lengths on all cuts (report, "Searches"). Every open target that uses these objects cites this
Part I by section and none restates it: Parts II–IV, TensorAbelianEnvelopes (#45601, #45602, …),
OppositeLengthCategories (#45683), CoherentArithmeticCategories (#45712, #45713),
ProjectionValuedMeasuresOnRankedRingsPartII (#46053), FunctorsOnRankUltraproducts (#46266, #46329,
#46789), PositivePrimitiveCategoriesOfDiagrams (#46074), RecordingOnMatchedPairs (#46392, #46393) and
TensorCompatibleDegreeExtensions (#46285). So this target is their supplier, not a duplicate of any
of them, and there is nothing to merge into.

**Not a merge with the nearest neighbours.** These share a pattern (image–preimage adjunction,
modularity, rank–nullity, a modular real value) but plan other objects. They are comparisons only:

- HyperfiniteLengthCategoriesPartIII (board design): "length categories at a scale" are internal
  objects of an ultrapower, with values in a residue field R_G and products over internal index
  types. Here everything is standard: a small additive category, real values.
- DimensionModulesAndDefinableSubspaces (open PR #7645): submodule calculi over a commutative ring,
  with finite arities and matrices as arrows. Here the arrows are arbitrary and no ring acts.
- ContinuousRankLatticesAndFiltrations §10 (open PR #6941): measured submodule systems, with relative
  ranks in [0, ∞] on the distinguished submodules of the powers of one module.
- RealisationOfMatrixRankFunctionals (open PR #7014): Sylvester rank functions.

**What this part owns.** Four layers, as filed (§§1–4), each named by its mathematics. The minor id
of each statement is the filed § letter. The order is forced: §2 needs (C1)–(C3); the graph
criterion §3(c) needs (C4) and §2; factorisation §3(d) needs §3(c); the abelian comparison §3(g)
needs §3(d), (e); the rules for charges §4(b) need §2(d) and §3(a); §4(c)(ii), (iii) need §1(c),
§2(h) and §4(b)(vi); §§4(d)–(h) need the cited sections of ContinuousRankLatticesAndFiltrationsPartIII.

- **Layer 1, categories with cuts (filed §1).** The definition (C1)–(C4); ker, im, mono, epi, iso,
  exact and short exact; the three separate structures [subobjects], [quotients], [abelian], with
  cells; the lattice L(C) of all cuts (finitely supported families) and its modularity, the
  decomposition into components, and the extension of maps from the L(X) to L(C).
- **Layer 2, images and preimages of cuts (filed §2).** The adjunction, composition, the + and ∩
  rules, the modular identities f(U ∩ f⁻¹V) = f(U) ∩ V and f⁻¹(V + fU) = f⁻¹V + U with their
  restricted forms, mono and epi with cancellation, exactness on elements, and the chosen subobjects
  and quotients.
- **Layer 3, biproducts, graphs, factorisation and the abelian case (filed §3).** Matrices and boxes;
  the graph criterion; factorisation through a mono and through an epi, and inverses; induced maps on
  subobjects and quotients; sums of parallel arrows; the comparison with Mathlib's abelian categories
  in both directions (§3(g), (h), written here).
- **Layer 4, charges, lengths and the rank distance (filed §4).** Charges (real, modular, rank–nullity
  along every arrow) and their rules; charges from their values object by object; lengths, the rank
  distance and its Lipschitz bounds; strict lengths (ranked categories); complete lengths, with
  convergence of bounded monotone nets, conditional completeness of L(C), Mathlib's
  `SupConvergenceClass` and `InfConvergenceClass`, and intervals as continuous rank lattices; and
  completeness from the objects (§4(h)).

Filed §5 states nothing. It points to Parts II–IV and to the collection's use; it belongs in the
README's paragraph on consumers.

**Boundaries.** These are owned elsewhere and imported by name and section, never restated:

- ContinuousRankLatticesAndFiltrationsPartIII (open PR #7443; merge order 7): isotone and positive
  valuations, rel and rd, metric lattices, the sorting inequality and monotone nets (Suppliers).
- ContinuousRankLatticesAndFiltrations (open PR #6941; merge order 6): continuous rank lattices,
  §1.1 and §1.3(d), for §4(g)(iv) (C2).
- Mathlib and Tau Ceti: the declarations under Suppliers.
- Not in this part, as filed: exact maps between categories with cuts, extension of an exact action,
  charges from short exact sequences and lengths along maps (Part II); seeds, realization and
  simulations (Part III); rank ultraproducts (Part IV).

**Constraints for the design.**

- **C1, the formal setting is fixed here for the whole family.** The filing states §1(a) as a small
  additive category with a faithful additive functor M to abelian groups, while the source's Lean
  uses a one-group form: all M(X) as blocks of one abelian group, arrows as endomorphisms concentrated
  on a block, cuts of C as admissible subgroups, and total composition and addition (a composite of
  non-composable arrows is 0; a sum of non-parallel arrows is the first summand). Part IV's
  Conventions take that total composition and addition from Part I §1. The design chooses one form
  and states how the other is obtained. Recommended: state §1(a) on Mathlib's category theory (a
  category with `Preadditive`, a zero object and binary biproducts, and a faithful additive functor
  to `AddCommGrpCat`), so that §3(g) is literally about Mathlib's `Abelian`. Then define L(C) as the
  admissible subgroups of the direct sum of the M(X), and the total operations on the type of all
  arrows, in §1(d). The README says once which form Parts II–IV and the consumers cite.
- **C2, the missing supplier.** The filing cites ArithmeticSystemsOnShiftedLattices §2(a) for "rank
  lattices" and for the name d₁. That roadmap exists nowhere: not on main, not in an open pull
  request, not on the board, not in the merge order (report). By its description (a complete lattice
  with a positive valuation, 0 at the bottom, complete rank distance), a rank lattice is a continuous
  rank lattice of ContinuousRankLatticesAndFiltrations §1.1 (`IsContinuousRankLattice`), by
  ContinuousRankLatticesAndFiltrationsPartIII §4.1 and ContinuousRankLatticesAndFiltrations §1.3(d).
  §4(g)(iv) is stated against those. ArithmeticSystemsOnShiftedLattices appears in prose only, never
  on a *Needs:* line.
- **C3, direction of supply.** The filed Comparisons in §4 and the paragraph against M3 Definition
  6.27 use Part II §4(b)(i), which is later in the family. They stay prose comparisons, never on a
  *Needs:* line, or they move to Part II.
- **C4, terminology.** "Length" here is a real monotone charge on cuts. It is not the composition
  length of Mathlib and Tau Ceti (`CategoryTheory.length`, values in ℕ∞), not Gabriel's length
  categories, and not the "length category at a scale" of HyperfiniteLengthCategoriesPartIII.
  "Abelian" in brackets is the chosen-subobjects-and-quotients structure of §1(c); §3(g) relates it
  to Mathlib's `Abelian`. The README says this once, in its Conventions.
- **C5, the acceptance test states no sorry'd data.** The headlines whose natural form is data are
  stated in Prop form, with the data built by definitions that need no proof:
  - §3(g): `HasKernels`, `HasCokernels`, `IsNormalMonoCategory` and `IsNormalEpiCategory`. All
    fields of Mathlib's `Abelian` other than `Preadditive` are Props, and `HasFiniteProducts`
    follows from the zero object and binary biproducts (`hasFiniteProducts_of_has_binary_and_terminal`).
  - The lattice isomorphism Subobject X ≅ L(X) is stated as the image map being an order embedding
    and onto.
  - §4(g)(ii) is stated as existence of `IsLUB` and `IsGLB`.
  - The pseudometric of rd follows ContinuousRankLatticesAndFiltrationsPartIII's pattern: an
    existence statement, then a metric structure taken as a hypothesis with distance rd.
- **C6, the Source lines become declaration names.** The filed Source paragraphs cite the library by
  line range. The README cites files and declaration names (for example Cat/Graph.lean:
  `Ob.IsGraph`, `exists_arr`, `Ob.isGraph_iff`; Cat/Length/Build.lean: `ofFiber`,
  `Complete.ofFiber`), never `line N`.

## Final targets

C is an additive category with cuts (filed §1(a)) throughout; U, V, W are cuts; f : X → Y.

1. **The definition and the lattice of cuts** (filed §1(a)–(d); OAI26lib Cat/Defs.lean, the structure
   `Sheet`; Cat/Cut.lean). L(C) and every L(X) are modular lattices, L(X) the interval [0, M(X)].
   Every cut is the join of its components. A family of maps φ_X : L(X) → T into a join-semilattice
   with ⊥, with φ_X(0) = ⊥, extends uniquely to the join of components φ on L(C), and φ preserves
   binary joins when every φ_X does. Definition and T1.
2. **The image–preimage calculus** (filed §2(a)–(h); Cat/Arr, Image, Cancel, Sub). The adjunction
   f(U) ≤ V ⟺ U_X ≤ f⁻¹(V). The identities f(U ∩ f⁻¹V) = f(U) ∩ V and f⁻¹(V + fU) = f⁻¹V + U. The
   restricted distributive rules of §2(e) under ker f ≤ U′, resp. V′ ≤ im f; the Checks show both
   hypotheses are needed. Mono and epi are injectivity and surjectivity, with cancellation.
   Exactness reads on elements. T1.
3. **The graph criterion** (filed §3(c), a headline; Cat/Graph.lean, Cat/Box.lean). For a cut Γ of
   X ⊞ Y these are equivalent: Γ = Γ_f for a morphism f : X → Y; pr₁(Γ) = M(X) and in₂⁻¹(Γ) = 0;
   every x ∈ M(X) has exactly one y with in₁x + in₂y ∈ Γ. Then f is unique, Γ_f ≤ Γ_f′ forces
   f = f′, and (a ⊞ b)(Γ_f) ≤ Γ_f′ ⟺ bf = f′a. The Checks show both halves of the second condition
   are needed. T1.
4. **Factorisation and inverses** (filed §3(d), (e); Cat/Factor.lean, Cat/SubMap.lean). For i mono,
   f factors as i·g iff im f ≤ im i, uniquely. For p epi, f factors as g·p iff ker p ≤ ker f,
   uniquely. An iso has a unique two-sided inverse, and images under it are preimages under f. The
   induced maps on chosen subobjects and quotients exist iff f(U) ≤ V, are unique, and have the
   stated kernels and images. T1.
5. **Abelian categories with cuts are abelian categories** (filed §3(g), written here). If C is
   [abelian], then mono and epi are Mathlib's `Mono` and `Epi`, and i_(ker f) and p_(im f) are a
   kernel and a cokernel. C satisfies `HasKernels`, `HasCokernels`, `IsNormalMonoCategory` and
   `IsNormalEpiCategory`, hence carries Mathlib's `Abelian` extending its preadditive structure (C5).
   i ↦ im i is an order isomorphism from `Subobject X` onto L(X). Under it, f(·) and f⁻¹(·) are
   `Subobject.exists f` and `Subobject.pullback f`, §2(a) is `Subobject.existsPullbackAdj`, and the
   modularity of §1(d)(i) is Tau Ceti's `CategoryTheory.Subobject.isModularLattice`. T1.
6. **Abelian categories give abelian categories with cuts** (filed §3(h), written here). Let A be an
   abelian category with a zero object and binary biproducts, and F a faithful additive functor to
   abelian groups preserving finite limits and finite colimits. Then A with M = F and L(X) the images
   F(i) of the monomorphisms i into X is an additive category with cuts, and it is [abelian] after
   choices. Such an F exists for every abelian A: Mathlib's `CategoryTheory.Abelian.freyd_mitchell`
   followed by the forgetful functor from modules to abelian groups. T1.
7. **Charges from objects** (filed §4(a)–(c), a headline; Cat/Length.lean `Charge`, Cat/Length/Basic,
   Cat/Length/Build `ofFiber`, `ext_fiber`, `ext_obj`, `mono_of_nonneg`, `strict_of_pos`). Let a
   function c_X on each L(X) be modular on L(X) and satisfy c_Y(f(U)) + c_X(U ∩ ker f) = c_X(U)
   for every f : X → Y. Then there is exactly one charge on L(C) restricting to the c_X, namely
   U ↦ Σ_X c_X(U_X). Every charge is the sum of its components. The rules of §4(b) hold, with
   (b)(iv): c(Y) = c(X) + c(Z) on a short exact pair. Two more facts:
   - With [subobjects], a charge is determined by its values on objects.
   - With [abelian], c(X) ≥ 0 for all X makes c monotone, and c(X) > 0 whenever M(X) ≠ 0 makes it
     strictly monotone.

   T1.
8. **The rank distance of a length** (filed §4(d)–(f); Cat/Length.lean, Cat/Length/Basic). A length
   len (a monotone charge) is an isotone valuation on L(C) (ContinuousRankLatticesAndFiltrationsPartIII,
   Conventions). It is positive exactly when C is ranked.
   - rd(U, V) = len(U + V) − len(U ∩ V) is a pseudometric, and a metric if C is ranked;
     |len U − len V| ≤ rd(U, V).
   - ∩ and + with a fixed cut are 1-Lipschitz, and jointly 2-Lipschitz for the maximum distance.
   - L(C) is a `TopologicalLattice`; with C ranked the order is closed (`OrderClosedTopology`).
   - U ↦ f(U) and U ↦ f⁻¹(U) are 1-Lipschitz on L(C).
   - With C ranked, the criteria of §4(f) for zero, mono, epi and iso hold; the Checks show
     rankedness is needed.

   T1.
9. **Order-completeness for a complete length** (filed §4(g), a headline; Cat/Length.lean `Complete`
   and the instances after it). Let C be complete: ranked, with every {V : V ≤ U} complete for rd.
   (i) An increasing net of cuts bounded above converges for rd to its least upper bound, and a
   decreasing net converges to its greatest lower bound (written here, by
   ContinuousRankLatticesAndFiltrationsPartIII §4.2(a) in the sublattice below a bound). (ii) Every
   nonempty family bounded above has a least upper bound, the limit of its finite sums (that clause
   written here), and every nonempty family has a greatest lower bound. (iii) L(C) has Mathlib's
   `SupConvergenceClass` and `InfConvergenceClass`. (iv) A closed set bounded above is complete, and
   for U ≤ V the interval [U, V] with W ↦ len W − len U is a continuous rank lattice
   (ContinuousRankLatticesAndFiltrations §1.1; C2). Checks (5) shows "bounded above" cannot be
   weakened to "of bounded length", and that L(C) itself need not be complete. T1.
10. **Completeness from the objects** (filed §4(h); Cat/Length/Build.lean `Complete.ofFiber`). If C is
    ranked and every L(X) is complete for rd, then C is complete. T1.

General statements (principle 3), each a final target beside the filed one, which stays as filed:

- **G1, charges with values in any abelian group.** Final target 7 with ℝ replaced by an arbitrary
  additive commutative group G, without the order clauses ((c)(i) and (iii)): the definition §4(a),
  the rules §4(b) and the construction and uniqueness of §4(c), with (c)(ii). The routes use no
  order. The filed real charges are the case G = ℝ. This is the generality of Tau Ceti's
  `TauCeti.AbelianK0.AdditiveInvariant C G`, the comparison the filing names; Part II §4(b)(i)
  (charges from short exact sequences) then reads, for [abelian] C, as the universal property of
  `TauCeti.AbelianK0.lift`.
- **G2, the setting in every universe.** The source's Lean fixes objects and groups in `Type 1`. The
  definition is stated for objects in any universe u, arrows in v and groups in w. Final target 6 is
  then stated for every Mathlib abelian category `C : Type u` with `Category.{v} C`: Mathlib's
  `freyd_mitchell` needs no smallness and lands in `ModuleCat.{max u v} R`, so M takes values in
  `AddCommGrpCat.{max u v}`.

## Suppliers

The filing asks no supplier for an addition. Each cited supplier statement was read where it stands
(report, "Supplier contracts").

- **ContinuousRankLatticesAndFiltrationsPartIII** (open PR #7443 at its head; merge order 7, before
  this roadmap):
  - Conventions: (V1), (V2), isotone and positive valuations, rel, rd, metric lattices; Lean
    `IsIsotoneValuation`, `IsPositiveValuation`, `rankDist`.
  - §1.1(a)–(c): the joint bound, `TopologicalLattice`, closed order.
  - §2.1(b), (e), (h): rel ≥ 0, its monotonicity, and the bound used in §4(e).
  - §2.2(a), (b), (e), (f): rd = rel + rel, `IsIsotoneValuation.exists_pseudoMetricSpace`, the
    sorting inequality of exponent 1, and the 1-Lipschitz bounds.
  - §3.1: rd is a metric iff val is strictly increasing; `strictMono_iff_exists_metricSpace`.
  - §4.1: metric lattices with complete metric are the real-valued lattices.
  - §4.2(a), (b): monotone nets converge to their bounds; `IsPositiveValuation.exists_isLUB_tendsto_of_monotone`.
    4.2(b) is for a complete metric lattice. L(C) need not be complete, so §4(g)(iii) goes through
    §4(g)(i) as filed.
- **ContinuousRankLatticesAndFiltrations** (open PR #6941 at its head; merge order 6): §1.1
  (real-valued and continuous rank lattices, `IsContinuousRankLattice`) and §1.3(d) (the complete
  lattice structure), for §4(g)(iv) (C2). Comparison only: §10.1, measured submodule systems.
- **ArithmeticSystemsOnShiftedLattices §2(a)**: exists nowhere (C2). Prose only.
- **Mathlib** (pinned):
  - Subgroups and their lattice: the `IsModularLattice` instance on subgroups of a commutative group
    (Mathlib/Algebra/Group/Subgroup/Order.lean, additive form); `AddSubgroup.map`,
    `AddSubgroup.comap`, `map_le_iff_le_comap`, `map_sup`, `comap_inf`, `map_comap_eq`,
    `comap_map_eq`.
  - Category theory: `Preadditive`, `HasBinaryBiproducts`, `CategoryTheory.Abelian`,
    `IsNormalMonoCategory`, `IsNormalEpiCategory`, `HasKernels`, `HasCokernels`,
    `hasFiniteProducts_of_has_binary_and_terminal`.
  - Subobjects: `Subobject`, `Subobject.exists`, `Subobject.pullback`, `Subobject.existsPullbackAdj`.
  - Embedding and forgetful functors: `CategoryTheory.Abelian.freyd_mitchell`,
    `CategoryTheory.Functor.additive_of_preserves_binary_products`, `CategoryTheory.forget₂_faithful`,
    `ModuleCat.forget₂_addCommGrp_additive`, `ModuleCat.forget₂AddCommGroup_preservesLimits`,
    `ModuleCat.forget₂PreservesColimitsOfShape`, and `AddCommGrpCat`.
  - Topology and order: `TopologicalLattice`, `OrderClosedTopology`, `LipschitzWith`, `IsLUB`,
    `IsGLB`, `SupConvergenceClass`, `InfConvergenceClass`, `isLUB_of_tendsto_atTop`,
    `cauchySeq_tendsto_of_complete`, `IsComplete`.
- **Tau Ceti** (pinned):
  - `CategoryTheory.Subobject.isModularLattice` (TauCeti/CategoryTheory/Abelian/Subobject/Modular.lean),
    for §3(g).
  - Comparisons in §4: `CategoryTheory.length` (TauCeti/CategoryTheory/Subobject/Length.lean) with
    `CategoryTheory.length_eq_add_of_shortExact` (TauCeti/CategoryTheory/Abelian/Length.lean), and
    `TauCeti.AbelianK0.AdditiveInvariant` with `TauCeti.AbelianK0.lift`
    (TauCeti/CategoryTheory/GrothendieckGroup/Abelian.lean).

## Consumers

- **The family:** AbelianCategoriesWithLengthPartII (#45547) cites §§1–4 throughout. Part III
  (#45548) cites §1(a)–(d), §3(b), (g), §4(a), (c). Part IV (#45549) cites §§1–4, and its
  Conventions take the total composition and addition from §1 (C1).
- **Board targets that cite Part I by section** (each issue read as data; report):
  - TensorAbelianEnvelopes Parts I and II (#45601, #45602): §1(a)–(d), §§1–3, §4(a), (b).
  - OppositeLengthCategories (#45683): §§1(a)–(d), 2(a), 3(a), (c), (g), 4(a)–(d), (h).
  - CoherentArithmeticCategories Parts I and II (#45712, #45713): §1(a), (c), §3(g), §4(a), (b),
    (d), (f), (g).
  - ProjectionValuedMeasuresOnRankedRingsPartII (#46053): §§1–4, in particular §2(d), §3(f),
    §4(b), (d), (e), (g).
  - FunctorsOnRankUltraproducts Parts I–III (#46266, #46329, #46789): §1(a), §3(d), (g), §4(a),
    (b), (d), (f), (g).
  - PositivePrimitiveCategoriesOfDiagrams (#46074): §§1–4.
  - RecordingOnMatchedPairs Parts I and II (#46392, #46393): §§1–4.
  - TensorCompatibleDegreeExtensions (#46285): §4(a), (b).
  - SlopeLawsAndMaximisersPartIII (#46191) cites the family through Part IV.
- **End goal named by the filing:** RankAndOrderOfVanishing (open PR), through these roadmaps.

## Sources

Every text below was read through the sources service; none is missing.

- **OAI26lib**: OpenAI, the formal library of the openai/math repository, at commit 25d68c0,
  Apache-2.0, licence class author-page, certified.
  - The definition: lean/OAI/NumberTheory/BSD/RADCOM/Cat: Defs.lean, the structure `Sheet` and
    `Cut`, `Arr`.
  - §§2–3: Basic, Arr, Cut, Image, Cancel, Sub, Plus, Box, Graph, Factor, SubMap, ImageAdd.
  - §4: Length, Length/Basic, Length/Build.
  - Isotone valuations: lean/OAI/NumberTheory/HeckeWeil/AR: LatticeDefs, Gap, SortMetric, Rank.
  - Machine-written and unrefereed; consulted as text for definitions and routes. Same key as in the
    collection's other packages.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric
  powers*, December 19, 2026 edition (M3), same repository and commit, author-page, certified.
  Printed pages equal page positions. Compared only:
  - Definition 5.2, its closing paragraphs (p. 488): the distance |X + Y| − |X ∩ Y|, completeness,
    and contraction by meets, joins, images and preimages.
  - The paragraph on modules after Definition 5.5 (p. 489): Freyd–Mitchell.
  - The paragraph "Transport on intervals" (p. 505): the graph criterion (1) ⟺ (2), without a route.
  - Definition 6.27 (p. 555): rank categories. The same notion is Definition 5.64 (p. 535), which
    the filing does not cite and the design may add.
- **Stacks05PP**: The Stacks project, Tags 05PP and 05PR (chapter Injectives, Remarks 9.3 and 9.5),
  open repository, certified. Classical background for the Freyd–Mitchell theorem behind §3(h). It
  is the attribution Mathlib's `freyd_mitchell` carries. The route uses the Mathlib theorem.
- Roadmaps: ContinuousRankLatticesAndFiltrationsPartIII and ContinuousRankLatticesAndFiltrations at
  their pull-request heads (Suppliers).
- No book or paper is needed. The filed "written here" items are §1's one-group remark, §3(g), (h),
  §4(g)(i) with the last clause of (ii), the route of §4(g) and the Checks. Each has a complete route
  in the filing from Mathlib, the cited supplier sections and earlier sections (report, "Check of the
  filed mathematics").

## Risks

- **R1, the formal setting (C1).** Parts II–IV and about fifteen board targets will cite this part.
  A setting that does not give Part IV its total composition and addition, or that does not make
  §3(g) a statement about Mathlib's `Abelian`, forces a later revision of all of them. The design
  fixes the setting and the one-group construction in §1, and the README states it once.
- **R2, suppliers in open pull requests.** ContinuousRankLatticesAndFiltrationsPartIII (#7443) and
  ContinuousRankLatticesAndFiltrations (#6941) are not on main. They are earlier in the merge order
  (positions 7 and 6). A renumbering in either breaks the citations of §4(d)–(g). The design cites
  them by section and Lean name, as they stand at their heads.
- **R3, a supplier that exists nowhere (C2).** ArithmeticSystemsOnShiftedLattices §2(a) is replaced by
  ContinuousRankLatticesAndFiltrations §1.1 with ContinuousRankLatticesAndFiltrationsPartIII §4.1.
  A later triage of ArithmeticSystemsOnShiftedLattices should cite these, not restate them.
- **R4, universes (G2).** Mathlib's Freyd–Mitchell lands in `ModuleCat.{max u v} R`. A definition
  pinned to one universe, as in the source's Lean, would make §3(h) false as stated for most Mathlib
  abelian categories, or need a universe lift.
- **R5, sorry'd data (C5).** The natural forms of §3(g) (an `Abelian` instance), of the subobject
  comparison (an order isomorphism), of §4(g)(ii) (a `ConditionallyCompleteLattice`) and of the
  metric are data. The acceptance test states their Prop forms.
- **R6, name clashes (C4).** `CategoryTheory.length` in Mathlib and Tau Ceti, "length category" in
  HyperfiniteLengthCategoriesPartIII and in the literature, and "abelian" as a structure here. The
  Lean names live in the roadmap's namespace, and the README's Conventions disambiguate.
- **R7, sources.** The library and M3 are machine-written and unrefereed. No statement here rests on
  them: each has its own route, and they are cited for comparison and as locators. All are legally
  readable (Apache-2.0 on the authors' repository; the Stacks project). No text is missing.
