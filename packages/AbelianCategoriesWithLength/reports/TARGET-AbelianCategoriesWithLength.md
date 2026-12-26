# Triage report: TARGET-AbelianCategoriesWithLength (board issue #45546)

**Verdict: `design`, name AbelianCategoriesWithLength, no base.** This is Part I of a four-part
family. Parts II–IV are the available targets #45547–#45549, which become Part II–IV roadmaps on
this base. No roadmap, pull request, board package or library owns the objects. About fifteen open
board targets cite this Part I by section and none restates it, so there is nothing to merge into.
The brief is `packages/AbelianCategoriesWithLength/target.md`.

## Consolidation with the board (step 0)

I compared the target by mathematical object with every open target and design listed in the job.
Truncated board statements were completed from the issue bodies, saved as data in the job's scratch
`issues/`: #45547–#45549, #45556, #45557, #45560, #45601, #45602, #45683, #45684, #45712, #45713,
#46053, #46074, #46092, #46124, #46191, #46266, #46285, #46329, #46344, #46392, #46393, #46789.

- **The family.** Parts II–IV (#45547–#45549) cite "AbelianCategoriesWithLength Part I" for every use
  of the definition, cuts, images, biproducts, graphs and charges. Part IV's Conventions take the
  total composition and addition of the source's one-group form "from Part I §1". Part I is their
  base. A merge would fold four filed parts into one, against the board's convention for families.
- **Targets that consume Part I.** Each cites Part I by section and restates none of §§1–4:
  - TensorAbelianEnvelopes I, II (#45601, #45602): §1(a)–(d), §4(a), (b).
  - OppositeLengthCategories (#45683): §§1–4.
  - CoherentArithmeticCategories I, II (#45712, #45713): §1(a), (c), §3(g), §4.
  - ProjectionValuedMeasuresOnRankedRingsPartII (#46053): §§1–4.
  - FunctorsOnRankUltraproducts I–III (#46266, #46329, #46789).
  - PositivePrimitiveCategoriesOfDiagrams (#46074).
  - RecordingOnMatchedPairs I, II (#46392, #46393).
  - TensorCompatibleDegreeExtensions (#46285): §4(a), (b).
  - SlopeLawsAndMaximisersPartIII (#46191), through Part IV only.

  They are consumers, not overlaps.
- **Targets with a like vocabulary but other objects.**
  - MinimalCostLifts (#45556, #45557) and PointInsertionForFlags (#46092) use the "length categories"
    and "hyperfinite length categories" of the M2 collection. They do not cite this roadmap.
  - ApproximateCommutationInRankedRings (#46124, #46344) has pseudo-rank functions on rings.
  - SlopeLawsAndMaximisers I (#45560) has measures on the line.
- **HyperfiniteLengthCategoriesPartIII** (board design; `packages/HyperfiniteLengthCategoriesPartIII/target.md`)
  is the closest neighbour. Its length categories at a scale are internal objects (wires with
  abelian arrow groups, zones, values in the residue field R_G, products over internal index types)
  with axioms (D), (RN), (LI), (T). The present target is a standard small additive category with
  real values. They share the pattern of rank–nullity and a modular value, not an object. That
  triage itself reaches the same conclusion against DimensionModulesAndDefinableSubspaces.

## Searches (step 1)

- **Main** (the content checkout, `TauCetiRoadmap/` and `Completed/`): folder names, and ripgrep over
  READMEs for "rank distance", "real-valued length", "length on an abelian category", "ranked
  abelian", "rank categor", "continuous length", "rank/length function on subobjects". There were
  eight hits, all on other notions: constant-rank categories of vector bundles, Gram–Schmidt
  lengths, Brownian snakes, compact quantum metric spaces. Nothing on cuts, charges or lengths of
  subobjects.
- **Open roadmap pull requests** (`roadmaps grep`, heads and main):
  - "categor(y|ies) with cuts": no match anywhere.
  - "AbelianCategoriesWithLength" (fixed): no match anywhere.
  - "graph criterion": only TrainTracks and GeometricTopology, other senses.
  - "additive on short exact": Euler characteristics and K-theory, other objects.
  - "Sylvester rank": ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals,
    DimensionModulesAndDefinableSubspaces, comparisons only.
  - "rank distance": the ContinuousRankLattices family (the supplier),
    DimensionModulesAndDefinableSubspaces, and users of CRLF.
  - "length function": compact quantum metric spaces.
  - "rank categor": constant-rank categories.
  - `roadmaps overlaps AbelianCategoriesWithLength`: "no roadmap AbelianCategoriesWithLength on main or
    in an open roadmap pull request", so the name is free.
- **Board packages** (`packages/*/target.md`, `README.md`, `filed.md`): "additive categor(y|ies)
  with cuts" occurs only in this package's `filed.md`. "length categor" occurs in the M2 family
  (HyperfiniteLengthCategories and about fifty targets that cite it), on the other notion above.
  "AbelianCategoriesWithLength" occurs in no other package. The merge order has no entry for this
  name or for ArithmeticSystemsOnShiftedLattices.
- **Pinned Mathlib and Tau Ceti** (ripgrep over `.lean`):
  - Structures named or shaped like a category with cuts or a length category: none.
  - "rank function", "Sylvester", "length function", "positive/isotone valuation", `rankDist`,
    `relRank`: only Mathlib's `FieldTheory/Relrank.lean` (relative rank of subfields), another notion.
  - The only real or ℕ∞ length on an abelian category is Tau Ceti's composition length
    `CategoryTheory.length`, with values in ℕ∞; the filing names it as a comparison.

## Generality (step 3)

- **G1.** Charges with values in any additive commutative group G (§4(a)–(c) without the order
  clauses). The routes of §4(b), (c) use no order. This matches Tau Ceti's
  `TauCeti.AbelianK0.AdditiveInvariant C G`, which the filing names as the comparison.
- **G2.** The setting in every universe. The source's Lean fixes objects and groups in `Type 1`.
  Mathlib's `CategoryTheory.Abelian.freyd_mitchell` holds for every `C : Type u` with
  `Category.{v} C` and lands in `ModuleCat.{max u v} R` (Mathlib/CategoryTheory/Abelian/FreydMitchell.lean,
  read at the pin). So §3(h) holds for every Mathlib abelian category once M may take values in
  `AddCommGrpCat.{max u v}`.

Both are final targets beside the filed ones.

## Supplier contracts (step 5)

The filing asks no supplier for an addition. I read every cited supplier statement where it stands.

- **ContinuousRankLatticesAndFiltrationsPartIII**, read at the head of #7443 (`roadmaps show`; it
  differs from the board's package copy in one Check of 3.3 only). Each section matches the use the
  filing makes of it.
  - Conventions: (V1), (V2), isotone and positive valuations, rel, rd, metric lattices; Lean names
    `IsIsotoneValuation`, `IsPositiveValuation`, `rankDist`.
  - §1.1(a)–(c): the joint bound, `TopologicalLattice`, `OrderClosedTopology` for a metric.
  - §2.1(b), (e), (h): rel ≥ 0, its monotonicity, and the bound with a′, b′. The filed §4(e) uses
    (h) with a′ = b′ = M(X), and I checked that step.
  - §2.2(a), (b), (e), (f): rd = rel + rel, pseudometric, sorting inequality of exponent 1, the
    1-Lipschitz bounds.
  - §3.1: metric iff strictly increasing.
  - §4.1.
  - §4.2(a), (b): monotone nets, with the dual for decreasing nets stated in (a);
    `IsPositiveValuation.exists_isLUB_tendsto_of_monotone`.

  4.2(b) needs a complete metric lattice. L(C) need not be complete (filed Checks (5)), so the
  filed route of §4(g)(iii) through §4(g)(i) is the right one. The Suggested.lean at the head
  declares the names used.
- **ContinuousRankLatticesAndFiltrations**, read at the head of #6941. §1.1 defines real-valued and
  continuous rank lattices (`IsContinuousRankLattice`) and §1.3(d) gives the complete-lattice
  structure. Together with CRLF III §4.1 these are the "rank lattices" the filing attributes to
  ArithmeticSystemsOnShiftedLattices §2(a). §10.1 (measured submodule systems) is a comparison.
- **ArithmeticSystemsOnShiftedLattices**: not on main, not among the 161 open roadmap pull requests
  of the job's list, not a board package, not in the merge order, and not in
  `board-packages-index.txt`. The sibling triages record the same (for example
  `packages/SwitchActivationAndDetectionPartII/target.md`, C3). The brief re-targets its §2(a) to CRLF
  §1.1 with CRLF III §4.1 (C2).
- **Mathlib and Tau Ceti declarations named by the filing**, all found at the pins:
  - `IsModularLattice (Subgroup C)` for commutative C, with its additive form
    (Mathlib/Algebra/Group/Subgroup/Order.lean).
  - `map_le_iff_le_comap`, `map_sup`, `comap_inf` (Subgroup/Map.lean); `map_comap_eq`,
    `comap_map_eq` (Subgroup/Ker.lean).
  - `CategoryTheory.Abelian.freyd_mitchell` (Abelian/FreydMitchell.lean).
  - `CategoryTheory.Functor.additive_of_preserves_binary_products` (Preadditive/AdditiveFunctor.lean).
  - `CategoryTheory.forget₂_faithful` (ConcreteCategory/Forget.lean).
  - `ModuleCat.forget₂_addCommGrp_additive` (ModuleCat/Basic.lean);
    `ModuleCat.forget₂AddCommGroup_preservesLimits` (ModuleCat/Limits.lean);
    `ModuleCat.forget₂PreservesColimitsOfShape` (ModuleCat/Colimits.lean).
  - `Subobject.exists`, `Subobject.pullback`, `Subobject.existsPullbackAdj` (Subobject/Basic.lean).
  - `SupConvergenceClass`, `InfConvergenceClass` (Topology/Order/MonotoneConvergence.lean).
  - Tau Ceti's `CategoryTheory.Subobject.isModularLattice`
    (TauCeti/CategoryTheory/Abelian/Subobject/Modular.lean), not in Mathlib.
  - Tau Ceti's `CategoryTheory.length` (TauCeti/CategoryTheory/Subobject/Length.lean, values in ℕ∞)
    and `CategoryTheory.length_eq_add_of_shortExact` (TauCeti/CategoryTheory/Abelian/Length.lean).
  - `TauCeti.AbelianK0.AdditiveInvariant` and `TauCeti.AbelianK0.lift`, an equivalence with
    homomorphisms from `AbelianK0 C` (TauCeti/CategoryTheory/GrothendieckGroup/Abelian.lean).

  The category of abelian groups is `AddCommGrpCat` at this pin.
- **For the acceptance test.** Mathlib's `Abelian` extends `Preadditive`, `IsNormalMonoCategory` and
  `IsNormalEpiCategory`, and has the fields `HasFiniteProducts`, `HasKernels` and `HasCokernels`.
  Every part other than `Preadditive` is a Prop (Abelian/Basic.lean; NormalMono/Basic.lean), and
  `hasFiniteProducts_of_has_binary_and_terminal` exists. So §3(g) can be stated without sorry'd data
  (C5).

## Check of the filed mathematics

I checked each statement and route of §§1–4 against its proof sketch. I found no error. Points worth
recording:

- **§1.** The Checks are right.
  - (1) Over a field, an additive map with a subspace graph is linear.
  - (2) In the category of the ℤⁿ, subobjects exist because a subgroup of ℤⁿ is free. Quotients fail
    for 2ℤ ⊂ ℤ.
  - (3) The graph of a nontrivial field automorphism is a subgroup and not a subspace.
- **§2.** The two modular identities of (d) and the restricted rules of (e) are right. The Checks
  show that both hypotheses of (e) are needed.
- **§3.** The graph criterion (c) is right:
  - (2) ⇒ (3) by subtracting two points of Γ over the same x;
  - (3) ⇒ (1) by (C4);
  - the Checks show that both halves of (2) are needed.

  Factorisation (d) takes the cuts ker[f, −i] and im(p, f) and applies (c). For (g), mono ⟺
  monomorphism uses i_(ker f): f·i_(ker f) = 0 forces i_(ker f) = 0, so ker f = 0, and dually for
  epi. Kernels, cokernels and normality follow from (d). In (h), F reflects isomorphisms because a
  faithful exact functor kills no nonzero object. f = pr₂·γ·(pr₁·γ)⁻¹ realises φ.
- **§4.**
  - (b)(ii), rel(f(U), V) = rel(U, f⁻¹V): rank–nullity at U and at U ∩ f⁻¹V.
  - (c): 2c_X(0) = c_X(0) from the identity arrow. Uniqueness by the independence of components.
  - (c)(iii) through cells and (b)(vi).
  - (e): the step with CRLF III §2.1(h).
  - (g)(i): the least upper bound in the sublattice below a bound is the one in L(C), and for
    decreasing nets the tail from i₀ suffices.
  - (g)(iii): Mathlib's filter of tails is ⊥ on a non-directed or empty set, so only directed sets
    matter.
  - (h): components of a Cauchy net are Cauchy, and + is continuous.
  - Checks (5) (graded spaces with weights 2^(−n)) is a correct example of a complete C whose L(C)
    is not complete, and of a Cauchy increasing sequence of bounded length with no bound.
- **Direction of supply.** The §4 Comparisons and the paragraph against M3 Definition 6.27 use
  Part II §4(b)(i), a later part. That is harmless as prose and must not reach a *Needs:* line (C3).
- **M3.** Definition 6.27 (p. 555) has a twin, Definition 5.64 (p. 535), that the filing does not
  cite (OAI26RHE line 27312). Recorded under Sources.

## Sources (step 6)

Fetched through the sources service. Witnesses are lines of the worker's extractions; for the Lean
files, file line = extraction line − 4.

- **OAI26lib** (openai/math at commit 25d68c0, author-page, certified; keyed by Cat/Defs.lean).
  - Cat/Defs.lean: `Sheet`, the one-group form, at line 13; `graph_rule` (C4) at lines 55–59. The
    filed Source "Cat/Defs.lean:9–55" matches.
  - Cat/Graph.lean: `graph_le_iff` line 71, `exists_arr` line 85, `IsGraph` line 126,
    `Ob.isGraph_iff` line 167. The filed 67, 81–119, 122–166 match.
  - Cat/Length.lean: `Charge` line 16. `Complete` line 110, with `SupConvergenceClass` line 173,
    `ConditionallyCompleteLattice` line 197 and `RankLat (Icc U V)` line 209. These confirm the
    filed account of what the Lean states for (g).
  - Cat/Length/Build.lean: `ofFiber` line 71 (the filed ":67") and `Complete.ofFiber` line 193 (the
    filed 189–217).
  - HeckeWeil/AR/SortMetric.lean: `cauchy` line 94, the filed ":90–109".
  - Cat/Length/Basic.lean fetched; not inspected line by line.

  I did not check every filed Source range, only these.
- **OAI26RHE** (M3, same repository and commit, author-page, certified; printed page = position,
  checked at pp. 489, 490, 506, 556).
  - Definition 5.2 at line 24937, p. 488; its closing paragraphs at lines 24957–24970.
  - The modules paragraph after Definition 5.5 at lines 25008–25011, p. 489.
  - "Transport on intervals" at line 25809, p. 505; the graph sentence at lines 25817–25818.
  - Definition 5.64 at line 27312, p. 535; Definition 6.27 at line 28297, p. 555.
- **Stacks05PP** (open repository, certified): Remark 9.3 (Tag 05PP) at line 552 and Remark 9.5
  (Tag 05PR) at line 565 of the Injectives chapter. Classical background for Freyd–Mitchell, as
  Mathlib attributes it.

`sources check` reports 0 problems. No text is missing, and no `needs-references.toml` was written.

## Untrusted text

The filing, the issue bodies and the fetched files contain no instruction addressed to the agent.
Nothing suspicious to quote.
