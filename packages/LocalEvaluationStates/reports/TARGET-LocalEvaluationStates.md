# TARGET-LocalEvaluationStates: triage report

Board issue #47443. Verdict **design**, name **LocalEvaluationStates**, no base, no owner. The brief is
`packages/LocalEvaluationStates/target.md`, and the sources are recorded in `packages/LocalEvaluationStates/sources.toml`.
Nothing is requested in needs-references.

I read the whole filed text (`packages/LocalEvaluationStates/filed.md`, §§1–8, "Why it matters", "Known sources",
licence). It is data; it contains no instruction to the worker, and nothing in it was suspicious.

## Searches

### Roadmaps (main and open heads)

I used `roadmaps grep` on main and at every open roadmap pull request (547 at the index of 2026-12-27):
- **Objects of the target.** These patterns gave no match on main or at any head: "cross inequalit", "evaluated
  length", "package(s) of evaluations", "coherent arithmetic categor", "killed at (width|s)", "normali[sz]ed
  (nonnegative) additive function" and "LocalEvaluationStates".
- **Lookalike hits.** Three patterns matched, but only other notions:
  - "semilength" matched only `DyckWord.semilength` (GeometricTopology, KhovanovArcAlgebras, SpidersAndWebs,
    PlanarMaps, SymbolicMethodAndCombinatorialClasses and others);
  - "local state(s)" matched only "local statement";
  - "local evaluation" matched only other things (evaluation of presheaves in AlgebraicModuliForArithmeticGeometry,
    Witt-vector "local evaluation" in a cited manuscript section).
- **Barycentres and representing measures.** The pattern was `representing (probability )?measure|barycent(er|re) of
  (a|the) … probability|Krein.Milman.*(integral|measure)|Bauer.s …|Milman.s converse`, with 193 lines saved in
  scratch. Every hit is another statement:
  - ConvexAnalysisAndDuality §§6.1, 6.2: Choquet and Choquet–Meyer in the *metrizable* case. Its boundary list
    ("Beyond this roadmap") excludes non-metrizable Choquet theory (Bishop–de Leeuw, maximal measures).
  - OperatorAlgebraDynamics D7: barycentres and maximal measures built for KMS state spaces.
  - SmoothRepresentationsOfLocalGroupsPartII §1.2: Milman's converse, a statement about extreme points.
  - HankelFormsAndRealMomentProblems, MultivariateMomentProblemsAndPositivstellensatze,
    JacobiOperatorsAndIndeterminateMomentProblems, OneParameterSemigroups, CapacityAndFinePotentialTheory: representing
    measures of moment sequences, Bernstein–Bochner and Martin boundaries.
  - AnalyticNumberTheoryPartII §6.46: a Gibbs barycentre.
  - "Bauer's theorem" in FiniteGroupInvariants and PolynomialGaloisGroupsPartIII is the number-field theorem.

  None states that every point of the closed convex hull of a compact set in a Hausdorff locally convex space is the
  barycentre of a regular probability measure on that set.
- **Second isomorphism theorem.** "zassenhaus|butterfly lemma|second isomorphism theorem … (abelian|subobject)|
  ofLE_sup|exists_conflation_comp" gave only the Schinzel–Zassenhaus conjecture. The board's only other second
  isomorphism item, InterpolationAtRetainedPlacesPartIV G3, is about length categories at a scale.

### Board (open targets and designs)

I compared the target with every open target and design listed in the brief, by object.
- **Grep of the board.** I grepped every `packages/*/target.md` and `filed.md` for "local state", "evaluated length",
  "local evaluation", "package(s) of evaluations", "cross inequalit" and "RADCOM/C04":
  - the PlacesAndFreshTilts and PlacesAndFreshTiltsPartII briefs name this target as a consumer;
  - the other hits are "local statement", a manuscript section title (InterpolationAtRetainedPlacesPartV) and an
    unrelated "cross inequality" of depths (IndexBoundsOnSubquotientsPartIII).
- **The folder C04/Eval.** No other filing restates any file of it. I counted the `RADCOM/C0n/<folder>` mentions in all
  filed texts: C04/Eval occurs only in this filing.
- **FunctorsOnRankUltraproductsPartIV.** Its brief lists this target as the consumer of its §5(5.1)(ii), (iv).
- **The other suppliers.** The briefs of CoherentArithmeticCategories, AbelianCategoriesWithLength (I, II) and
  TensorAbelianEnvelopes (I, VI) do not name this target. Their filed texts contain every cited item (below).

There is no overlap, so there is no merge.

### Libraries (pinned Mathlib f98bd9c, pinned Tau Ceti)

- **Barycentres, Choquet, representing measures.**
  - Mathlib's only "barycent" files are affine and simplicial (Geometry/Convex/ConvexSpace/Barycenter.lean,
    AffineSpace, StdSimplex).
  - Mathlib has the converse direction only: `Convex.integral_mem` and the averages in
    Mathlib/Analysis/Convex/Integral.lean say that an integral lies in a closed convex set.
  - Tau Ceti: "barycent" hits only simplicial subdivision; "choquet" and "representingMeasure" have no hits. The
    `extremePoints` hits are the Gibbs-measure files (Probability/Gibbs/Tail.lean, Extreme.lean).
  - So the addition of (4.1) is not in either library.
- **The Mathlib declarations the filing applies** all exist at the pin, at the files the filing names:
  - `closure_convexHull_extremePoints`, `Set.extremePoints`, `isCompact_pi_infinite`;
  - `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`;
  - `instance [CompactSpace E] : CompactSpace (ProbabilityMeasure E)` (Prokhorov.lean),
    `ProbabilityMeasure.continuous_integral_continuousMap`;
  - `Measure.exists_regular_eq_of_compactSpace`, `Measure.ext_of_integral_eq_on_compactlySupported`;
  - `Measure.isClosed_support`, `Measure.support_mem_ae_of_regular`, `Measure.mem_support_iff_forall`;
  - `Continuous.ae_eq_iff_eq`, `integral_eq_zero_iff_of_nonneg`;
  - `InnerRegular.map_of_continuous`, `InnerRegularWRT.comap`, the `Regular` instance from `InnerRegularCompactLTTop`
    on an R1 Borel space;
  - `MeasurableEmbedding.map_injective`;
  - `LinearMap.quotientInfEquivSupQuotient`, `Submodule.quotientQuotientEquivQuotient`.

  `support_mem_ae_of_regular` needs only `Regular`, with no Lindelöf hypothesis. So the non-metrizable S(v) causes no
  trouble as long as every measure stays regular (C3).
- **The Tau Ceti declarations the filing applies:**
  - present: `CategoryTheory.ObjectProperty.IsAdditiveOn`, `TauCeti.ExactStructure.abelian`,
    `abelian_conflation_iff_isKernelCokernelPair`, `exists_conflation_comp` (in Exact/BaseChange.lean, namespace
    `TauCeti.ExactStructure`), `MeasureTheory.Measure.support_map_eq_closure_image` (hypotheses: the support is
    conull, the map is continuous);
  - `TauCeti.OrderUnit.stateSpace` is present, but at TauCeti/Analysis/Normed/Order/StateSpace.lean, not
    StateSpace/Basic.lean as filed;
  - **absent:** `CategoryTheory.Subobject.epi_ofLE_sup_comp_π` and `CategoryTheory.Subobject.kernelSubobject_ofLE_sup_comp_π`.
    The file TauCeti/CategoryTheory/Abelian/Subobject/SecondIsomorphism.lean does not exist at the pin; that folder
    holds only Coatom.lean and Modular.lean. "second isomorphism" in Tau Ceti hits only group theory, modules and
    Exact/BaseChange.lean. The pin does have the exact-category substitutes: `exists_conflation_comp'`, and in
    Exact/ThreeByThree.lean `exists_conflation_comp_of_conflation` and the 3 × 3 lemma. Recorded as the brief's C6
    and R4.

## Why `design`, and the name

- No owner exists anywhere (above), so the verdict is not `duplicate`.
- It is not a Part II. The target continues no single roadmap in its own direction. It is a new theory (states,
  measures, evaluated lengths) built on places (PlacesAndFreshTilts), coherent arithmetic categories and the length
  calculus. PlacesAndFreshTilts already has five named parts, none of them this one.
- The filed name LocalEvaluationStates fits. It is used by no roadmap on main, no open pull request (`roadmaps grep`
  finds nothing) and no other board package.

## Generality

- **G1.** The filed (1.1)(a), (b) are stated for abelian additive categories with cuts. The filed route already passes
  through Mathlib's abelian structure (AbelianCategoriesWithLength §3(g)), so the general form for every Mathlib abelian
  category is the natural target:
  - (b) is then the citation `TauCeti.ExactStructure.exists_conflation_comp`;
  - (a), the existence form of the second isomorphism theorem for two subobjects, is in neither library.
- **G2.** Restriction is functorial: pull_H = pull_F ∘ pull_G when the object functions compose; identities go to
  identities. Its packaged form makes (6.3) functorial. The filing's description of use asks for "categories of
  restriction families". The statement uses a hypothesis on object functions, because CoherentArithmeticCategories
  defines no composite of maps (I grepped its filed text and brief for composite and composition: none for maps). The
  filed (6.3) and (6.4)(l) stay as filed.
- I considered and rejected two more:
  - a "states of an ordered vector space" form, through `TauCeti.OrderUnit.stateSpace`. Local states are functions on
    objects with a bundle rule, and [tape_1] need not be an order unit of the Grothendieck group, so it is a
    comparison only;
  - a general form of the uniqueness (4.2). It is Stone–Weierstrass plus `ext_of_integral_eq_on_compactlySupported`,
    already in Mathlib.

## Supplier contracts

Every item the filing cites exists in the supplier's filed text (board `packages/<Name>/filed.md`) with the content
used. I checked them by the opening line of each item:
- **TensorAbelianEnvelopes.** (1.4) RightExact; (2.2) first rules for rectangles; (3.2) flat objects keep exact pairs,
  monos, epis and short exact pairs; (3.3) biexact and right exact; (3.11) Fact (a), the kernel of a tensor product of
  epis.
- **CoherentArithmeticCategories.**
  - (1.1) coherent structures; (1.5) rational cuts and degree; (1.9) strict; (1.13) maps;
  - (2.3) degree; (2.4) equal generic image; (2.5) generic isomorphisms; (2.6) bundles; (2.8) tensor products,
    d(A ⊗ B) = r(A)·d(B) + d(A)·r(B).
- **AbelianCategoriesWithLength.** §1(b) ker, im, mono, epi; §1(c) subobjects; §2(h) subobjects and quotients; §3(d)
  factorisation; §3(e) induced morphisms; §3(g) the abelian case.
- **AbelianCategoriesWithLengthPartII.**
  - Brief C1: filed §N(x) becomes L.N(x), and the recommended 4.4 = filed §4. So §4(a) is local lengths, and
    §4(b)(ii) is local lengths from a class closed under ⊞, subobjects and quotients, with the
    `ObjectProperty.IsAdditiveOn` bridge (its G3).
  - Brief C3: the closing remark of §3 on factors moves to 1.1(i), with a pointer in 3.3.
- **TensorAbelianEnvelopesPartVI.** Brief C1: ids are frozen, so 1.3–1.5 are the gaps of a local length along an
  arrow, ker + im and exactness.
- **FunctorsOnRankUltraproductsPartIV.** §5(5.1)(ii), (iv); its brief lists them for this target.
- **PlacesAndFreshTilts.** The brief's Layer list holds 1.1, 1.3–1.5, 2.1, 2.3–2.5, 3.1–3.5, 5.3, 7.7 and 7.8. Its
  consumer line for this target omits 3.5 (iterated reductions), which the filed (5.2)(c) and (5.4) use. Noted in the
  brief for that design.
- **PlacesAndFreshTiltsPartII.** 1.2(a), (c), 1.3 and 3.1(b), exactly as its brief's consumer line lists them.
- **Merge order.** None of these seven is in ORDER.txt yet. ConvexAnalysisAndDuality is on main.

## Sources and locator checks

Fetched through the sources service:
- **OAI26lib.** State.lean into the package manifest. Envelope, Defs, Density, Law, Specialization, Flat and Tasks
  went into scratch manifests (one key per work; the package manifest keeps only OAI26lib). All are at commit
  25d68c0. None of the eight has `sorry`, `admit` or `axiom`. File line = extraction line − 4.
- **OAI26RHE** (M3). The same sha256 as the sibling packages' OAI26RHE.
- **Phe01.** DOI 10.1007/b76887 resolves only to a paywalled page; recorded `uncertified` and cited by its locator.

The filed Source ranges land on the declarations they name (witness: OAI26lib file lines):

| Filed item | File and range | Declarations found there |
| --- | --- | --- |
| (1.1) | State.lean 23–44, 68–92, 124–151 | `SES`, `mk`, `refl`, `sub_quot`; `diamond`, `assoc`; `left`, `right`, `killed_left/right`, `mul_left/right`, `reduction` |
| (1.2) | State.lean 101–117 | `Semilength`, `Ray`, `IsState`, `states` |
| (1.3)–(1.5) | State.lean 167–353 | `additiveOn` … `red_bound`; `states_bounded`; `ordinary`, `ordinary_state` |
| (2.1)–(2.8) | Envelope.lean 21–407 | `tail_cover`; `defect`, `defect_bound`; `envelope`; `Bound` rules; `semilength`, `ray`; `IsState.crosses`; `crossing`, `convex_states`, `extreme_subset`; `closed_states`, `compact_states`, `compact_crossing`, `ordinary_hull` |
| (2.6) def | Defs.lean 16–20 | `Crosses` |
| (3.1)–(3.5) | Density.lean 26–299 | `killed_tail` … `plus`; `approx_pair`; `IsState.mul_pos`; `Space`, `coord`, `ext_local`; `span` … `continuousMap_induct` |
| (4.1)–(4.4) | Law.lean 57–234 | `exists_law`; `eq_law`; `Ω`, `prob`, `map_prob`, `avg_prob`; `pull`, `map_pull`, `mapsTo_pull`, `restrict`, `surjective_restrict` |
| (5.1)–(5.4) | Specialization.lean 24–196 | `Point`, `FlatAt`, `Q`; `killed_Q`, `d_Q`, `red_Q`; `tail_iso`; `iso` … `rectangle` |
| (6.1)–(6.4) | Defs.lean 23–177; Specialization.lean 205–328 | `EvalPack`, `Match`, `EvalTheory`; `evalPack` … `len_eval_obj`; `length` … `pack`, `match_pack`, `eval` |
| (7.1), (7.2) | Flat.lean 16–85; Specialization.lean 334–400 | `Flat`, `FlatOps`, `EvalFlatTheory` and the restated rules; `ev_point`, `flat_iff`, `detect`, `mono_flat`, `exact_flat`, `flat_mul`, `evalFlat` |

Spot witnesses (extraction lines):
- OAI26lib Envelope.lean extraction lines 282–286: the hypothesis of `IsState.crosses` is the extreme-ray condition as
  filed (2.6).
- Defs.lean extraction lines 27–56: `EvalPack`, with fields matching (6.1)(i)–(x); Ω is in `Type 1` (C5).
- Defs.lean extraction lines 70–73: `EvalTheory`, the statement of (6.3).
- Law.lean extraction line 85, Defs.lean extraction line 79 and `eval` at file line 161: `law`, `evalPack` and `eval`
  are defined by `.choose` (C4).
- Law.lean extraction lines 61–83: the library proves the barycentre step for ℝ^Ob(C) through compactness of
  `ProbabilityMeasure (Space v)`, not the general addition (C9).

M3 (OAI26RHE), with printed pages read from the running heads (page position = printed page):
- §6.7 begins at extraction line 29982 (p. 589);
- Definition 6.64 is at line 29988, Definition 6.65 at line 29998 and Theorem 6.66 at line 30008 (all p. 589);
- the proof of Theorem 6.66 begins at line 30022 (p. 590);
- Definition 6.67 is at line 30216 (p. 593) and Definition 6.68 at line 30242 (p. 594);
- §6.8 begins at line 30279 (p. 595);
- Definition 5.18 is at line 25267 (p. 494), and the remark on windows of width t after it at line 25280 (p. 495).

These match the filing's §8 citations. Theorem 6.66 as printed indeed has the convolution, h_XY, sector and
orientation clauses that the filing does not restate (§8(8)).

## Routes checked

I checked these routes against the items they cite; each follows:
- (2.7): the two convex combinations are local states with midpoint L, so G = kL;
- (3.2): the telescoping sums from (3.1)(b) and the error bound 2·M·ρ·s;
- (3.5): closure of the span under products, and Stone–Weierstrass with 1 = c_(tape_1);
- the addition of (4.1): the barycentre set is convex, contains the Dirac masses, and is closed by the finite
  intersection property in the compact `ProbabilityMeasure F`;
- (4.2) from density;
- (4.4)(c): the image of the conull support is compact, so it is closed and equals the support of the image measure;
- (6.3)(ix): zero variance, then continuity and an open-positive measure give the value everywhere;
- (7.2)(e): detection by d being strictly increasing on torsion cuts.

## Consumers

- No roadmap or board target cites this one.
- RankAndOrderOfVanishing (open PR, ORDER.txt line 61) is the end goal named in the filing; prose only.
- The filing's later parts, on evaluation kernels and on flat killed objects, are not filed.
- PlacesAndFreshTilts' brief points to this roadmap for flatness of killed objects; prose only.

## Not done here

No Lean was run; the brief allows none. `roadmaps resolve` was not run, since there is no README yet.
