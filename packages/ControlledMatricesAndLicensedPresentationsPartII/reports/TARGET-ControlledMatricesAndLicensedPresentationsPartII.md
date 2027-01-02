# TARGET-ControlledMatricesAndLicensedPresentationsPartII — triage report

Verdict: **part-ii**. Name ControlledMatricesAndLicensedPresentationsPartII, base
ControlledMatricesAndLicensedPresentations. Brief:
`packages/ControlledMatricesAndLicensedPresentationsPartII/target.md`.

## What was read

- The whole filed text (`packages/ControlledMatricesAndLicensedPresentationsPartII/filed.md`:
  §§1–13 with routes, Needs and Source lines, the status paragraph, General inputs, Notation, Why it
  matters, Known sources, licence).
- Part I: its filed text, triage brief, report and manifest at board PR #50451 (head 7ec3899), read
  through `gh api` before it merged; it merged into board main at 12:52 on 2027-01-02 with the same
  head (`packages/ControlledMatricesAndLicensedPresentations/target.md`). Its design job #50456 was
  claimed at 12:57 and has no README yet.
- GrowthBoundsAndRankEstimatesForDepthMatrices: its board brief (`packages/GrowthBoundsAndRankEstimatesForDepthMatrices/target.md`),
  filed text §§1–6, and its submitted design README at board PR #50421 (head d9bbf43): Conventions,
  1.1, 1.2, the comparison section, Downstream consumers, Scope and ownership.
- ArtinAlgebras on main (`TauCetiRoadmap/RepresentationTheory/ArtinAlgebras/README.md`), Layer 0,
  §0.5 whole.
- Board briefs of BandsAndRealizationOfWideSystems, OperatorCostsGaugesAndLogVolume,
  EntropyTopologiesAndProbes, PlacedFormatsAndFrequencyMeasures, PairedComplexesAndTheCapacityDeterminant,
  DeckDescentForLocalCohomology, IndAndProObjects, PositiveHermiteInterpolation, MinimalCostLiftsPartII
  (grepped for the target's objects), and RelayPathsAndTimeProjections (merged into board main during
  this job, read at origin/main).
- The collection's Lean files restated by the filing, at openai/math commit a2bbc6f, through the
  sources service: BSD/Log/{BaseChange, Based, VPVector, VectorTensor, Scope, Relax, Bundle}.lean,
  BSD/ControlVector.lean, BSD/SharedCatVector.lean (blob shas equal at 0364b3e and a2bbc6f, checked
  with `gh api repos/openai/math/contents/...`).
- The manuscripts of filed §13: OAI26SAC1 Definitions 9.2 and 9.4, OAI26SAC2 Definition 8.11 and
  Corollary 8.13 with its proof.

## Consolidation and verdict

- The filing is Part II of a two-part roadmap whose Part I is board target #50376. Part I's triage
  (`design`) plans P(C), Idem(R)/Idem_S(R) with φ_*, the entrywise relation f ↦_φ f′ (its 3.8),
  budgets, tame structures, local nets of subrings, finite dual bases, V(L, b, S), pullbacks, the
  equivalence with P(C) and ⊠ over commuting supports, and lists every object of this target under
  "Not in this part", naming #50381 as its Part II. So the two do not plan the same theory: no merge.
- This target extends Part I in the same direction (ring homomorphisms, vectors and spanning on
  Part I's categories, families of admissible points and bundles of Part I's licensed families), and
  every section cites Part I. Hence `part-ii` with base ControlledMatricesAndLicensedPresentations,
  as the family names it.
- No other open item overlaps (brief, "No merge"). Checked by object: change of coefficients of
  licensed families, finite dual bases along φ, matching and comparison, vectors/pointed
  functors/spanning structures, selection along finite fibres, subpresheaves over a Grothendieck
  construction of preorders, allowed growth and relaxations of budgets, subpresheaves indexed by real
  parameters, bundles of licensed families.

## Searches

- `roadmaps grep -i --readme-only` over main and the open roadmap pull requests (mega PRs filtered
  by path):
  - "licensed (projective|famil)", "relaxation of a budget|budget relaxation", "virtual projective",
    "ControlledMatricesAndLicensed" (`--fixed`, README and Lean): no match anywhere.
  - "finite dual bas": module-level dual bases only (AdicSpacesPartIV, McKaySkewGroup,
    PhiGammaModulesAndIwasawaCohomology, SemisimpleCentralDoubleQuotients), none over an object of a
    category.
  - "dual basis (over|lemma)": no match.
  - "additive (closure|generator)": ArtinAlgebras and other RepresentationTheory roadmaps,
    TriangulatedGenerationAndDecompositionsDictionary (citing `TauCeti.additiveClosure`), DGAInfinity,
    Foams, QuantumTypeAWebs and others using additive closures of categories; none states finite dual
    bases over an object with vectors in a prescribed set.
  - "spanning (set|structure)|spans … finitely": linear-algebra spanning sets only; no spanning
    structure on a category.
  - "subpresheaf|subfunctor": subfunctors of schemes and moduli functors, O⁺ ⊂ O in DiamondsAndVStacks;
    nothing indexed by parameters or budgets.
  - "Grothendieck construction": EnhancedDerivedSheaves, FunctorOfPoints §1.2, GeneralizedCohomology,
    GeometricRepresentationCategories, AdjunctionsAndLocalizations; general constructions, not a
    category of parameters.
  - "tame structure": AnalyticStableMaps (almost complex structures), unrelated.
  - "idempotent matri": K-theory and module-theoretic uses; EntireCurvesAndGeneralTypePartII §7.4
    "idempotent matrix functions" (other object); none with budgets, tameness or licences.
  - "infinite (pigeonhole|fibre|fiber)", "natEmbedding", "coyonedaEquiv|pointed functor": unrelated
    uses (infinite fibres of morphisms; pointed categories in Straightening; Kan extensions).
- Board: `grep` of every package's target.md, filed.md and design README for
  "ControlledMatricesAndLicensedPresentations" (only GrowthBounds's brief, besides this job), for
  "licensed projective|licensed famil|virtual projective" (only this filing); grep of the neighbours
  listed above for subpresheaf, spanning set, separator, vectors, change of coefficients, bundle,
  licence, finite dual basis, idempotent matrix, budget, tame family, support subring (only word
  hits: "bundled category" in OperatorCosts, "change of coefficients" of label factors in
  PlacedFormats). `gh issue list --search '"ControlledMatricesAndLicensedPresentationsPartII" in:body'`:
  #50381 (this), #50376 (Part I, closed) and #50456 (Part I's design job).
- Name: ControlledMatricesAndLicensedPresentationsPartII is in no roadmap folder on main, no open
  roadmap pull request, no merge-order entry (local and origin/main) and no other package.
- Filed consumers: none of ProjectiveFramesAndHighTwists, SensorDescentAndColumnDetection,
  SheafOperationsAndBinomialCompression, CoefficientSystemsAndLocalConditions(PartIII),
  TwistGeometryAndCountingData(PartIII), RankTestsAndFrameConditions(PartII),
  PeriodsPackingAndTheExternalFactor(PartIV), RectangularVanishingAndDuality(PartIII),
  DisplacementAndTestsForFramesAndSharpPairs(PartIII), JetOperatorsAndFinitePlaceWindows(PartIV),
  MatrixSheavesAndScalarExtension(PartII) or LeadingTermsOfLFunctionsOfAbelianVarieties is on main,
  in an open pull request, in the merge order or on the board.
- Pinned Tau Ceti (source grep at the pin):
  - every Tau Ceti name of the filing exists: `TauCeti.additiveClosure_iff` and
    `TauCeti.additiveClosure_iff_exists_sum_comp_eq_id` (CategoryTheory/Preadditive/AdditiveClosure/Basic.lean),
    `TauCeti.IsAdditiveGenerator` (…/Preadditive/AdditiveGenerator.lean),
    `TauCeti.IsAdditiveGenerator.isSeparator` (…/Generator/GeneratorCogenerator.lean),
    `IsIdempotentElem.eq_sum_smul_col` (LinearAlgebra/Matrix/Idempotent/RightRange.lean);
  - `additiveClosure_iff_exists_sum_comp_eq_id` is stated under `[HasFiniteBiproducts C]` (the
    section variable), although its docstring says the form mentions no biproducts;
  - "sum_comp_eq_id" over the tree found `CategoryTheory.Functor.hom_ext_of_sum_comp_eq_id`
    (CategoryTheory/Preadditive/IdentityDecomposition.lean): for an additive F and
    Σ_k p_k ≫ q_k = 𝟙 X, arrows out of F(X) agreeing after every F(q_k) are equal, with no
    biproducts. With F the identity this is clause (iii) of the filed general result (G1). Also
    `CategoryTheory.Functor.isZero_obj_of_sum_comp_eq_id` (a neighbour), and module-level forms
    (LinearAlgebra/Pi/Retract.lean, RingTheory/Morita/Progenerator.lean) and semisimple dual bases
    (CategoryTheory/Semisimple/DualBasis.lean), which are other statements.
  - No predicate "finite dual basis of X over M in s" exists; no spanning structure, pointed functor
    or selection principle of §5's form.
- Pinned Mathlib (source grep at the pin): every Mathlib name of the filing exists, with the
  namespaces written in the brief: `Matrix.map`, `Matrix.map_mul`, `CategoryTheory.Retract.map`,
  `map_list_prod`, `CategoryTheory.coyonedaEquiv`, `CategoryTheory.prod'`, `CategoryTheory.isSeparator_def`,
  `CategoryTheory.moduleEndLeft` (a `Module (End X)ᵐᵒᵖ (X ⟶ Y)` instance, the right action the
  filing describes), `Module.Finite.exists_comp_eq_id_of_projective`,
  `CategoryTheory.Idempotents.Karoubi.decompId`, `Finite.exists_infinite_fiber` (finite codomain),
  `Set.Infinite.natEmbedding`, `CategoryTheory.Grothendieck`, `CategoryTheory.Subfunctor`,
  `CategoryTheory.Subfunctor.preimage`, `CategoryTheory.Limits.limitObjIsoLimitCompEvaluation`,
  `Asymptotics.isBigO_top`, `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.IsBigO.add`,
  `Asymptotics.IsBigO.mul`, `Filter.eventually_map`, `Filter.eventually_atTop`, `Filter.atTop_neBot`,
  `Filter.map_neBot` (an instance), `Equiv.ofInjective`. For §5 I looked for a Mathlib statement
  "infinite subset on which a map is injective or constant" (Data/Set/Finite/Basic.lean,
  Data/Set/Function.lean, Data/Fintype/Pigeonhole.lean, SetTheory/Cardinal/Pigeonhole.lean) and found
  only the ingredients; Tau Ceti's ModelTheory/Ramsey is structural Ramsey theory, not this.

## Checks of the filing

- **Source lines.** Every filed Source range was compared with the declarations at a2bbc6f (file
  line = extraction line − 4). All agree; witnesses: BaseChange.lean, OAI26lib line 78 (structure
  PlotHom, file line 74, filed §1(b) :74–151), line 181 (vp, file 177), lines 227–233 (vp_id,
  vp_trans, vp_pull; filed §2(c) :223–232), lines 244 and 275 (any, comap; filed §1(c) :240–287);
  Based.lean extraction lines 91 (Based), 133 (castMap), 153 (comparison), 165 (naturality);
  SharedCatVector.lean lines 257 (VectorSpan, filed :253–259), 293 (hom_ext, :289–291), 321
  (SpanProd, :317–319); ControlVector.lean line 36 (FiniteSpan), 53 (FiniteSpan.ext = clause (iii));
  VPVector.lean lines 86–90 (Hits, Spans), 182 (VectorSpanned instance); VectorTensor.lean line 208
  (Hits.prod); Scope.lean line 17 (Scope); Relax.lean lines 42–51 (Allowed, step, relax), 139
  (HardScope), 151 (HardScope.relax); Bundle.lean line 26 (VPBundle). No file contains sorry,
  admit or an axiom (one grep hit in BaseChange.lean is the word "admits" in a docstring).
- **Direction of linear bounds in §11(a).** HardScope's reindexing rule reads
  "Lin v (u ∘ f) → Fam v (x ∘ f)" (Relax.lean extraction line 144), and Allowed is "Poly b.v (w / scale)",
  so the first argument is the parameter: u∘f linearly bounded in the new parameter, as filed.
- **§10 by hand.** b⁽ⁿ⁾ ≤ b and b ≤ b⁽ⁿ⁾ for every n (scale ratios 1; |v| ≤ (2 + |v|)^(n+1)), so
  the filed extension of (2) from large n to every n holds; (3) uses an allowance below
  (2 + x)^m and (2 + |v|)^m ≤ (2 + |v|)^(n+1) for n ≥ m; (5) and (6) follow as routed.
- **§9(a) as a Grothendieck construction.** For a functor from (index sets)ᵒᵖ to preorders, an
  arrow (ι, b) → (κ, c) of Mathlib's `Grothendieck` is a map κ → ι with f*b ≤ c, as filed; Fun_X is
  covariant on it, so admissible families are a `Subfunctor` of Fun_X. Linear boundedness is a
  preorder on real families (reflexive with C = 1, transitive with constant C(1 + D)), and
  reindexing is monotone, so §11(a) is an instance.
- **GB 1.4 is an instance of §11(a).** A countably tested requirement G on a set X (GB filed §4:
  G(u, x) iff some n has ok_n(u_i, x_i) for all i; G(u, x) and u polynomially bounded in v give
  G(v, x)) is stable under reindexing (the test is pointwise) and under linear change of parameter,
  so, with every point good, it is a subpresheaf indexed by real parameters. GB plans neither the
  general notion nor the relaxation, so this is a neighbour and an instance, recorded in the brief.
- **§13 locators.** OAI26SAC1 line 2721 (Definition 9.2, starting on p. 54, rule (1) with
  u = O(u′) on p. 55, line 2728), line 2749 (Definition 9.4, p. 55). OAI26SAC2 line 2278
  (Definition 8.11, p. 46, fixing a controlled lattice W of rank one), line 2296 (Corollary 8.13,
  p. 47), lines 2322–2324 (the proof's remark that both rings give the same tameness bounds on
  integral maps). The filing's "l." numbers are from another extraction (about 90 lines lower);
  the brief tells the design to cite by number and printed page. Part I's manifest cites
  Definition 8.12 of OAI26SAC2 for its own comparison; this filing cites 8.11 (the endomorphism
  rings) and 8.13, both correct for what they are cited for.
- **Citations of Part I.** Each Part I clause the filing cites exists in Part I's filed text with
  the content used (table in the brief). Part I writes mat_(α,β), "local net of subrings",
  "idempotents modulo an ideal" and f ↦_φ f′ where this filing writes enc_(α,β), "support system",
  "projectors for an ideal" and Γ_φ; Part I's triage already asks its design to list these aliases.
- **Checks recorded in the brief** (my own witnesses): non-faithfulness of φ_* for ℤ → 𝔽₂; the
  support inclusion in §3(d) with id of ℚ and supports ℚ, ℤ; spanning stronger than spanning at
  each index (vectors e_j of F(1) over ℕ); the filed counterexamples of §5; relaxations at v = 0.

## Generality

- G1: clause (iii) of the §4 general result is Tau Ceti's `Functor.hom_ext_of_sum_comp_eq_id`
  (cited, not restated); the rest stays a general statement stated in place, since nothing states
  it without biproducts or with a prescribed set of vectors. ArtinAlgebras 0.5 is the nearest
  roadmap (additive generators under finite biproducts) and its Krull–Schmidt scope does not call
  for the statement, so no addition is recommended, matching the filing.
- G2: §5 stays a general statement (only ingredients in Mathlib).
- G3–G5: universes as a parameter (as Part I and GB decide), morphisms of tame structures as a
  property (the collection's extra datum is a Lean convenience), pointed functors acting by the
  filed formula (the collection carries the action as data).
- No filed statement is a special case of a wider one that the library would need: the filing
  itself already states the general forms (categories of parameters for §9, every n in §10(2), one n
  in §10(5)–(6), pointed functors between arbitrary categories in §4).

## Sources

`packages/ControlledMatricesAndLicensedPresentationsPartII/sources.toml`: OAI26lib (keyed by
BSD/Log/BaseChange.lean), OAI26SAC1, OAI26SAC2, all author-page (openai/math, Apache-2.0),
certified, at a2bbc6f; the keys are those of Part I's manifest. `sources check`: 0 problems. No
`needs-references.toml` was written: every text was read.

## Untrusted text

Nothing in the filing, the board items or the fetched files asked for any action; nothing
suspicious to quote.

## Notes for the design

- Read Part I's design README (job #50456) for its final ids and words before writing; the brief's
  table assumes filed §N = minor id, as Part I's triage fixes.
- Both suppliers are board-only: use the citation form the section check accepts at the time.
- Move the §4 general statement from the Needs line into the body of 2.4.
