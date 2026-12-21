<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40847#issuecomment-7903693830 -->
Review (codex) of 97ecdf3

Verdict: accepted

**Source independence:** 21 passages compared with 1 source, LSABC26; no copied expression or reused source material found. Largest share LSABC26, 18 of 18 substantive locator groups. Its module overview and contents were readable and the comparison found an independent organization.

**Research link:** The downstream-consumer paragraph and LSABC26 (Sernau, with Claude; proofs credited to Alpöge et al., 2026), `src/New/Foundations/RankModule/Filtration.lean`, lines 11–27, use these filtrations as random-variable analogues in arithmetic Gaussian rank-module geometry, with means, pairings and convolution feeding local height constructions. The finite-set endpoint connects to MatroidOptimization §4.2.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian filtration theory carried by AAC26 and rewritten in LSABC26. The field is lattice theory and analysis, and the downstream rank-module use is explicit. The finite-set endpoint is classical Lovász theory (Bach, Foundations and Trends in Machine Learning 6(2–3), 2013).

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Both previous findings are repaired, including the related rank-zero error found during repair. The sampled sources, current supplier contracts, computed adversarial cases and Lean acceptance signatures support acceptance; no blocking finding remains. There are zero small corrections and zero format notes.

## Previous findings

- **F01 — repaired.** The comparison Check in `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md:429` now begins “Let val(⊤) > 0, so that ⊤ ≠ ⊥” and ends “When ⊤ = ⊥, deg′ = deg = 0 and both sides are 0.” On a two-element lattice the negative constant has degree integrals 0 and −1; on the one-point lattice both are 0. The explicit distinction repairs the original counterexample without changing §5.2(b). The one-point computation also elaborated as a proved Lean example using the package's definitions.
- **F02 — repaired.** The join-map Check in `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md:368` now says “all the hypotheses of (d) other than the preservation of joins hold, with f(x_a) = u_a and f(y_a) = v_a for every a”. On the subspaces of 𝔽₂², collapsing the three lines to one gives join ranks 1 and 1/2; the two convolution values at level 1 likewise have ranks 1 and 1/2. It is now correctly described as a counterexample to removing join preservation.
- **Related repair — sound.** The orientation Check in `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md:127` now assumes “val(⊤) = v > 0”. Its wrongly oriented gap has infinite integral only for v > 0; at rank zero it is identically zero. The correctly oriented gap has integral v/2 in either case.

I checked all three changed passages against their surrounding formulas and searched the remaining Checks for the same two patterns. The positive-rank assumptions in §§1.2, 3.3 and 4.3, the explicitly nontrivial lattice in §1.3, and the named finite-dimensional examples cover the remaining uses. No other negative control claims to satisfy the hypothesis it deliberately violates. There are no findings, small corrections, format notes or questions for the author.

## Verified sound

All sixteen numbered sections, their standing conventions, routes, Checks and dependencies were read, as were all twenty-five Lean declarations, the metadata, source manifest and empty additions list. The fifteen seeded sections were checked against the source texts again, and §5.1 was checked as well. Earlier computed rows were used only as corroboration; the table below records the actual instances checked here, including fresh enumerations for sorting, the six-gap identity and the signed Lovász integral.

No route-specific restriction, computational algorithm, admitted data, `set_option`, unowned prerequisite, upward dependency, copied passage or private machine path was found in the author files. The definitions have real bodies and use native carriers. `core = true` agrees with the algebra/analysis subject and the content repository's filing rule. The package is an extension of the earlier filtration roadmaps, not a second plan of them, and no Part IV folder exists on main. The author files were left unchanged, including the sources manifest; all required LSABC26 texts were already legally cached.

The library pins checked are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, with content main `a47988c64e2e`.

### Source verification

LSABC26 is the source recorded in `packages/ContinuousRankLatticesAndFiltrationsPartIV/sources.toml`, at commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16`. Its public locators are file and declaration names, not theorem numbers or printed pages. The cached raw files identify that same commit. In the table, Basic, Metric, Sum and Lovasz abbreviate `src/Lib/ValuedLattice/RealFiltration/<name>.lean`. No individually flagged unread locator remains. The source's repository-wide compilation warning is not being treated as certification of its proofs.

| section | source locator read | hypotheses and comparison |
|---|---|---|
| 1.1 | Basic, `Antitone.tendsto_iff_val`, `Antitone.tendsto_nhdsLT_iInf`, `Antitone.continuousWithinAt_Iio_of_iInf_le`, `Antitone.countable_not_continuousAt_of_val`, `Antitone.stronglyMeasurable_of_val`, `RealFiltration.tendsto_step_nhdsGT`, `RealFiltration.step_mem_of_ae`; LSABC26 lines 44–74, 209–211, 246–249 | Monotonicity, the valuation metric and left continuity give the asserted limits and closed a.e. condition. Second countability is needed on the real domain, not on the whole lattice. |
| 1.2 | Basic, `MetricLattice.tail`, `tail_eq`, `Antitone.integrable_mul_tail`, `Antitone.integrable_mul_of_mem_uIcc`, `RealFiltration.integrable_tail`; lines 83–107, 120–145, 195–197; Metric, `Real.integral_posPart_mul_exp`, `Antitone.integrable_mul_of_tails_le_exp`, lines 93–123 | The sign at zero, second-moment normalization and integrable weights agree. The source's pointwise squeeze is extended to an a.e. squeeze by the README's measurable domination argument. |
| 1.3 | Basic, `RealFiltration.integrable_sub_of_lipschitzWith`, `RealFiltration.relVal_step_mul_le`; lines 201–206, 332–345 | Lipschitz and b ≤ a hypotheses retained; the integral bound is supplied by the base roadmap's §5.2. |
| 1.4 | Metric, `RealFiltration.levelGap`, `integrable_levelGap`, `dist_sq_eq_integral`, `integral_levelGap_truncate`, `dist_truncate_sq_eq_integral`, `dist_zero_sq_eq_integral`, `dist_truncate_sq_le`; lines 135–242 | Correct half-plane orientation, factor 2 and truncation interval, including the endpoint a = −A. The base distance is identified by the stated shear substitution. |
| 2.1 | Metric, `IsSortingLattice.dist_sq_add_dist_sq_le`, `dist_inf_sq_add_dist_sup_sq`, `map_sup_and_inf`; lines 46–83 | Source uses metrics. The README's extension to a pseudometric on the domain is justified by its displayed argument; equality in the target still requires separation. |
| 2.2 | Metric, sorting instance for `RealFiltration`, lines 371–378 | Source covers filtrations. General shift sorting is expressly a new consequence of PartIII §2.1(h), preservation of meet/join by shifts, and integrability of both oriented relative ranks. |
| 2.3 | Basic, levelwise lattice, lines 215–243; Metric, sorting instance, lines 371–378 | The shift-lattice supplier's §2.4 identifies the actual order and distance. All four inputs are L²; the exponent remains 2. |
| 3.1 | Metric, `RealFiltration.tendsto_of_tendsto_step`, `tendsto_truncate`; lines 418–449 | Source has the special interval between x and y. The wider fixed interval in the README is dominated by the sum of two oriented gap functions. A.e. convergence is against real Lebesgue measure. |
| 3.2 | Metric, `RealFiltration.exists_tendsto_of_monotone_or_antitone`; lines 453–489 | Source proves the filtration case. The general shift-lattice theorem is separately derived: rank-distance bound, monotone valuation limit, Fatou, then domination by ρ(F,F₀). No positive-rank division is used. |
| 3.3 | Metric, the same convergence theorem and `CompleteSpace` instance; lines 453–494 | Left regularization of the increasing limit and the levelwise meet of a decreasing family agree with the source and supplier §2.4. |
| 4.1 | Metric, `normSqAddSub`, `tripleGap`, `tripleGap_eq`, `integrable_and_integral_tripleGap`, `normSqAddSub_nonneg`; lines 298–351; Sum, `normSqAddSub_shift`, lines 128–132 | The six terms, two shears, factor 2 and shift polynomial match, for three L² filtrations. |
| 4.2 | Sum, `sup_inf_le_iInf_sup`, `iInf_sup_mem_uIcc`, `ConeAdd`, `normSqAddSub_coneAdd`, `mean_coneAdd`; lines 41–71, 122–142 | Source constructs the meet of joins. The README identifies it with the supplier's existing sup-convolution through comparison and equal means, without consuming the later cone theory. |
| 4.3 | Sum, `step_inf_step_le_step_coneAdd`, `step_coneAdd_le_sup`, `step_coneAdd_le`, `le_coneAdd`, `map_step_coneAdd_le`, `coneAdd_mono`, `coneAdd_le`, `eq_coneAdd_of_step_mem_uIcc`; lines 82–114, 263–270 | The map needs binary joins, not arbitrary meets. The README's larger leastness class follows directly from regularized sup-convolution; the source itself states leastness among L² filtrations. |
| 5.1 | Basic, `lovasz`, `lovasz_indicator`, `lovasz_zero`, `lovasz_mapLipschitz`, `lovasz_shift`, `lovasz_smul`, `mean_const`; lines 275–292, 394–415, 432–433, 489–496; Lovasz, `lovasz_const_mul`, lines 52–54 | README distinguishes convergence from the total Lean integral, requires endpoints for transport, and excludes zero in the scalar convergence equivalence. Its finite-step calculation and wider integrand identity justify the stated extensions. |
| 5.2 | Basic, `integrable_sub_of_lipschitzWith`; Lovasz, `IsFinite.integrable_sub`, `lovasz_sum`, `lovasz_add`, `lovasz_mono`, `continuous_lovasz`, lines 38–89; Metric, `continuous_mean`, lines 399–401 | The finite-source hypotheses are stated honestly. General convergent additivity/comparison and the Lipschitz estimate are derived in the route; equal top degrees are retained. The corrected Check now handles both trivial and nontrivial lattices. |
| 5.3 | Basic, `lovasz`, line 275; MatroidOptimization §4.2, `TauCetiRoadmap/MatroidOptimization/README.md:575` | Source supplies the integral, and the supplier supplies the finite-sum extension. The threshold bijection and summation-by-parts bridge are the roadmap's derivation. Strict positivity of weights is retained; the second theorem does not require weights. |

### Computed adversarial pass

Each value below is a computation, not a claim that finite testing proves a general theorem. In subspace examples the lattice is that of 𝔽₂², including all three lines; ranks are normalized only where stated. Sequence examples using 1/n take n ≥ 1.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions; 1.1(a–c), limits and measurability | Rank-one const₀; rank-zero one-point lattice | At 0, left meet = value = ⊤, right join = ⊥, rank gap 1. In rank zero, all three values coincide and every distance is 0. Discontinuity set of const₀ is {0} in rank one. | Correct one-sided convention and countability. | None |
| 1.1(d), closed a.e. condition | Chain [0,1], value 1 for a<0, 1/2 at 0, 0 for a>0; K={0,1} | Left limit 1 ≠ 1/2; outside 0 values belong to K, at 0 they do not. For a left-continuous threshold the value at 0 is 1 ∈ K. | Left continuity excludes the counterexample. | None |
| 1.2(a,c), tail moments | Rank-v constants c=0,1,−2 | Weighted-tail integral = vc²/2, squared norm = vc²: for v=1 the pairs are (0,0), (1/2,1), (2,4). Unweighted integrals are 0,1,2. For v=0 every value is 0. | Endpoint and signs agree. | None |
| 1.2(b), domination | const₁/₂ between const₀ and const₁; exponential majorant | Weighted-tail integrals 1/8 ≤ 0+1/2; ∫ abs(a) exp(C−abs(a)) = 2 exp C. Constant top in rank one has positive-tail integral ∞. | Both sides of the squeeze matter. | None |
| 1.3(a), differences | χ=val, rank-one const₋₂ versus const₀; χ(t)=t^(1/3), xₐ=a^(−5/2) for a>1 | Signed difference integral −2; absolute integral and distance bound both 2. In the second example weighted tail on (1,∞) integrates to 2, whereas χ-difference a^(−5/6) has integral ∞. | Lipschitz hypothesis has content. | None |
| 1.3(b), Markov | x=const₁, y=const₀; (a,b)=(1,1/2),(1,1),(1,0) | Left/right are 1/2≤1, 0≤1, 0≤1; as b↓0 with b>0, left tends to 1. | Correct interval orientation, including zero length. | None |
| 1.4(a), repaired orientation | const₁,const₀, v=1 and v=0 | Correct gap has area integral v/2, so 2∫G=v=d². Wrong orientation equals v on {a≤1,b>0,a<b}: integral ∞ for v=1, 0 for v=0. | Revised v>0 hypothesis is sufficient. | Repair verified |
| 1.4(b), truncation | const₋₂, A=1, rank one; C−A=−3/5 | 2∫(abs(a)−1)⁺τ = 1 = d(const₋₂,const₋₁)². Exponential integral is 2 exp(−3/5)=1.097623…; twice it is 2.195247…. | Truncation sign and factor agree. | None |
| 2.1(a,b), chain/Pythagoras | Real chain 0≤1≤2; singleton subsets with count distance and square-root count distance | Chain: 1+1≤4. Count-distance squared legs 1+1=2, diagonal 4; square-root metric gives 1+1=2=diagonal². | Exponent 1 alone does not give the result. | None |
| 2.1(c), distance-preserving pair | Projection of (1,0),(0,1) onto diagonal | Original d²=2, image d²=0; projection of join (1,1), join of images (1/2,1/2). Identity map gives equal joins and d²=2 on both sides. | Pairwise equality hypothesis excludes the failure. | None |
| 2.2, shift sorting | F=0,G=3,F′=2,G′=1; all 625 scalar quadruples in {−2,…,2}; rank zero | Displayed case: sorted squares 1+1=2≤4+4=8. In enumeration RHS−LHS ranges from 0 to 32. Rank-zero L² set is {base}, so both sides 0. | General shift convention survives rank zero. | None |
| 2.3, filtration sorting/Pythagoras | Indicators of distinct lines, normalized dimension | Meet const₀, join const₁; squared legs 1/2+1/2=1=d². At exponent 4, sorting against two zeros would require 1≤1/2. | Exponent 2 is sharp. | None |
| 3.1, dominated convergence | const₁/ₙ with fixed envelope; escaping spikes n·1_[0,1/n²] | First squared distances 1/n²→0. Spikes' level ranks tend to 0 for each positive level, but their squared norms are n²/n²=1; the supremum has infinite second moment. | Fixed L² envelope rules out escape. | None |
| 3.2, monotone convergence | Fₙ=−1/n in real shift lattice; Fₙ=n; truncations of Pareto-tail X | First limit 0, distances 1/n→0; second distances n are unbounded. For tail a^(−2), E[min(X,n)]=2−1/n while E[min(X,n)²]=1+2 log n→∞. At n=2 values are 3/2 and 1+2 log 2. | First-moment boundedness is insufficient. | None |
| 3.3, left-regularized limit | const₋₁/ₙ; decreasing const₁/ₙ | Increasing raw supremum at 0 is ⊥, regularized supremum and const₀ at 0 are ⊤; distances 1/n. Decreasing levelwise meet already equals const₀. | Both directions and the exceptional level agree. | None |
| 4.1, pointwise six-gap identity | Every x,y,z in the five-element subspace lattice and a,b in {−2,…,2} | All 3,125 values of T minus twice the six-gap sum are 0. At three distinct lines with ordinary dimension, T=2+2−2=2 despite weak inclusion. | Strong inclusion is needed for zero defect. | None |
| 4.1, integral and shift polynomial | w=(1,2,3), X=(1,0,−1), Y=(0,1,1), Z=(1,1,1); scalar X=Y=0,Z=1, shift t=2 | Norm squares 4,5,6 and pair distances squared 15,14,1 give Q=3=Σw(X+Y−Z)²=∫T. Scalar shifted defect: (2−1)²=1; polynomial 1−4+4=1. | Normalization and shift sign agree. | None |
| 4.2, meet formula and zero defect | Scalar thresholds X=2,Y=−1; distinct lines and repeated line; uniform X,Y=−X | Scalar threshold 1 in both formulas, Q=0. Distinct lines give const₁; repeated line has thresholds 0,2 and equals 2·1ℓ. Uniform opposite pair at c=0 gives meet of joins ⊤ versus raw join of null singletons ⊥. | Regularization belongs only to the supremum formula. | None |
| 4.3(a–c), extrema | x=y=const₀, candidates const₁ and const₋₁ | At a=b=1/2 upper bound is ⊥ but const₁(1)=⊤. At a=b=0 lower bound is ⊤ but const₋₁(0)=⊥. For uniform opposite pair, modifying z₀ from ⊤ to ⊥ preserves lower inclusions but destroys left continuity. | Each inclusion and left continuity do independent work. | None |
| 4.3(d), repaired map Check | Collapse all lines of 𝔽₂² to one, fix endpoints | f(xₐ)=uₐ and f(yₐ)=vₐ at all levels; join ranks 1≠1/2. At c=1, image of source convolution has rank 1, target convolution rank 1/2. | Fails precisely the removed join condition. | Repair verified |
| 5.1, finite steps and transport | Flag levels 1,4, degree values 2,1; levels −1,1, degree values 1,2; inclusion [0,1]→[0,2] | Finite sums/integrals: 1·2+3·1=5 and −1·1+2·2=3=2+1. Shift adds c·deg(⊤) on both sides. Inclusion gives pullback integral 1 but negative-tail integrand −1 on an infinite half-line in target. | Endpoint, normalization and sign hypotheses work. | None |
| 5.2(a–c), revised comparison and continuity | Zero degree versus nonbottom indicator at const₋₁; one-point lattice; uniform degree spikes | Nontrivial case integrals 0 and −1; trivial case 0 and 0. For spikes degₙ→0 pointwise but ID=n·(1/n)=1. Lipschitz val at const₋₁ has absolute difference 1=√1·d. | Repair correct; unrestricted pointwise continuity is not claimed. | Repair verified |
| 5.3(a), thresholds and weighted distance | Empty α; w=(1,2,3), X=(3/2,−2,1/2); w=(1,2), X=(0,1),Y=(2,0) | Empty case has one function and one filtration, norm 0. Weighted norm²=9/4+8+3/4=11. Last distance²=4+2=6. Distinct thresholds differ on a nonempty interval, so representation is unique. | Empty carrier and positive weights covered. | None |
| 5.3(b), signed Lovász bridge | χ(empty)=χ(full)=0, χ(singletons)=1; X=(−1,3),(1,1),(2,0); all 759 cases with n=0,1,2, coordinates {−2,0,3}, χ-values {−1,0,2} | Direct signed integrals and finite sums give respectively 4,0,2; every enumerated residual is 0. Constant χ=1 normalizes to 0 on both sides. | Negative coordinates, ties and arbitrary set functions agree. | None |

### Lean acceptance and headline coverage

`lake env lean` on `packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean`, from the pinned content environment, exited 0 with exactly twelve `declaration uses 'sorry'` warnings and no other diagnostics. No Tau Ceti import required building. A separate copy with `#check @name` for every one of the twenty-five declarations also elaborated: all explicit lattice, rank, metric-identification, L², monotonicity and positive-weight hypotheses agree with the README. No binder or generality changed.

The twelve admitted theorems were each tested with complete-proof attempts by `simp`, `rfl` and `infer_instance`. All thirty-six attempts failed to close their target. Local searches and inspection of the near-matches found no single pinned lemma supplying a headline. None is a boundary computation, a restated definition, or a Check promoted into a headline. The thirteen definitions are needed by the headlines and match the bodies in their cited supplier Lean files; they use this package's namespace. The Lovász definition moves the supplier's existing type binders into its explicit signature without changing the body.

| README headline | acceptance declarations in `packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean` | coverage |
|---|---|---|
| Summary: sorting and Pythagoras | `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` (165), `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` (177), `filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` (186) | General shift and filtration sorting, plus Pythagoras. |
| Summary: dominated and monotone convergence | `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc` (198), `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone` (211), `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone` (223) | The three convergence results, with the regularized filtration limit. |
| Summary: defect, convolution and extremal characterization | `integrable_and_integral_triangleDefect` (238), `supConv_eq_iInf_sup` (252), `rankDist_add_rankDist_supConv` (260), `isGreatest_and_isLeast_supConv` (269) | Integrability and the defect identity, meet formula, strong inclusion, and both extrema. |
| Summary: finite subsets and Lovász identification | `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` (281), `degreeIntegral_sub_eq_lovaszExtension` (290) | Unique threshold representation, then normalized integral identification for every finite set function. |

All four headline groups in the summary are statable and represented. The twelve theorem names appear at their matching README sections. In particular, the first theorem covers arbitrary shift lattices, the convergence theorem's metric is explicitly tied to rank distance, and the Lovász identity uses χ−χ(∅) with no unneeded weight hypothesis. No stand-in, missing headline or undeclared locally attributed identifier was found.

The downstream join-map interface was also written and elaborated against these definitions. It needed no extra topological or infinite-meet-preservation hypothesis:

```lean
theorem downstream_join_map {L L' : Type*} [CompleteLattice L] [CompleteLattice L']
    {val : L → ℝ} {val' : L' → ℝ} (hL : IsContinuousRankLattice val)
    (hL' : IsContinuousRankLattice val') (x y : ℝ → L) (u v : ℝ → L')
    (hx : IsSquareIntegrableFiltration val x) (hy : IsSquareIntegrableFiltration val y)
    (hu : IsSquareIntegrableFiltration val' u) (hv : IsSquareIntegrableFiltration val' v)
    (f : L → L') (hf : ∀ a b, f (a ⊔ b) = f a ⊔ f b)
    (hxu : ∀ a, f (x a) ≤ u a) (hyv : ∀ a, f (y a) ≤ v a) :
    ∀ c, f (supConv x y c) ≤ supConv u v c := by
  sorry
```

Downstream use: convolution with its defect and order characterization (summary and downstream-consumer paragraph), 7 clauses: continuous rank lattice → ContinuousRankLatticesAndFiltrations §1.1; L² inputs → its §3.1; convolution → its §7.1; integrable defect and its value → §4.1 here; meet formula and strong inclusion → §4.2; least left-continuous majorant and greatest minorant → §4.3(b); transport under join-preserving maps → §4.3(d), with the elaborated interface above.

Downstream use: sorting and convergence (summary and downstream-consumer paragraph), 6 clauses: shift carrier → LatticeSystemsWithRealScalingAndPlaces §1.1; L² points and distance → its §§1.2 and 1.4; sorting exponent 2 and Pythagoras → §§2.2–2.3 here; a.e. convergence under a fixed L² interval → §3.1; monotone sequence with distance bound → §3.2; filtration limit and left regularization → §3.3 and the supplier's §2.4. The three convergence and three sorting signatures cover these clauses.

Downstream use: the integrated degree equals the Lovász extension (summary), 6 clauses: finite carrier with positive weights → §5.3 and ContinuousRankLatticesAndFiltrations §1.4; unique coordinate thresholds → §5.3(a) and its Lean theorem; integrability of finite-step degree → §5.1(a); arbitrary χ normalized at the empty set → Layer 5 convention and §5.3; finite-sum extension → MatroidOptimization §4.2; equality with the integral → §5.3(b) and its Lean theorem. Empty finite sets, repeated values and negative thresholds are included.

### Pinned library audit

The following declarations were opened at the pins. Paths are relative to the named library root. These supply general order and integration tools, not the package's new filtration theorems.

| pinned file and line | declaration or definition read | what it supplies, and its limit |
|---|---|---|
| `Mathlib/Topology/Order/Monotone.lean:181` | `Antitone.countable_not_continuousAt` | Real monotone scalar functions have countably many discontinuities; passage from rank to lattice distance is a supplier argument. |
| `Mathlib/MeasureTheory/Function/StronglyMeasurable/Basic.lean:870` | `StronglyMeasurable.of_countable_not_continuousAt` | Strong measurability with the stated topological hypotheses. The domain ℝ supplies the required second-countability alternative. |
| `Mathlib/MeasureTheory/Measure/OpenPos.lean:108` | `Measure.dense_of_ae` | Density from an a.e. condition for an open-positive measure, as holds for real Lebesgue measure. |
| `Mathlib/MeasureTheory/Constructions/BorelSpace/Order.lean:887` | `Antitone.measurable` | Scalar monotone measurability. |
| `Mathlib/MeasureTheory/Function/L1Space/Integrable.lean:107` | `Integrable.mono'` | Requires a.e. strong measurability and an a.e. norm bound; the README supplies both. |
| `Mathlib/Topology/EMetricSpace/Lipschitz.lean:59` | `LipschitzWith` | A nonnegative Lipschitz constant bounds every pair of extended distances; it contains no measurability or integrability assumption by itself. |
| `Mathlib/MeasureTheory/Measure/Prod.lean:1040` | `lintegral_prod` | Nonnegative Fubini with the measure hypotheses, satisfied by volume. |
| `Mathlib/MeasureTheory/Integral/Prod.lean:443` | `integral_prod` | Integrable real Fubini; the gap integrability argument precedes its use. |
| `Mathlib/MeasureTheory/Group/Prod.lean:81` and `:357` | additive declarations `measurePreserving_prod_add`, `measurePreserving_add_prod`, generated from the adjacent multiplicative declarations | The two shear coordinate changes for invariant volume. |
| `Mathlib/MeasureTheory/Measure/Prod.lean:724` | `Measure.measurePreserving_swap` | Swapping coordinates of product volume. |
| `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:58` | `tendsto_integral_of_dominated_convergence` | Integrable fixed envelope and a.e. convergence, both retained. |
| `Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean:238` | `lintegral_liminf_le` | Fatou's inequality for the monotone L² bound. |
| `Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean:1239` | `integral_comp_mul_left_Ioi` | Positive scaling on the positive half-line. |
| `Mathlib/MeasureTheory/Measure/Lebesgue/Integral.lean:80` | `integral_comp_neg_Iic` | Reflection of the negative half-line. |
| `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean:115`, `:153`, `:163`, `:168`, `:316` | finite-measure-set subtype, pseudometric, `dist_def`, `inseparable_iff`, quotient `dist_mk_mk` | The native carrier consists of measurable finite-measure sets, not classes modulo null sets. The quotient separates them; base §1.4 owns the continuous-rank-lattice packaging. |
| `TauCeti/Order/HarderNarasimhan/Basic.lean:88` | `RankDegree`, especially natural-valued rank at 90 and strictness/modularity at 94–96 | Supplies discrete rank-degree data, not the real-valued L² filtration or shift-lattice analytic results of this package. |

The native finite-measure-set definition includes measurability and finite measure but does not identify null-equivalent sets. Its separation quotient supplies that identification; ContinuousRankLatticesAndFiltrations §1.4 supplies the real-rank-lattice packaging. `RankDegree.rank` is natural-valued, so it is not the continuous real-rank carrier used here. The `iInf`, set-coercion and extrema-duality near-matches only change notation or transport an existing extremum; none provides the analytic hypotheses or conclusions of these headlines.

Object searches covered relative rank, shift lattices, sorting, square-integrable filtrations, convolution, integrated degrees and the Lovász extension in the pinned libraries, main, the readable board packages and the open roadmap heads. No pinned declaration supplies a new headline of this package. The open progress revision of MatroidOptimization mentions future Tau Ceti Lovász declarations; those are not at the supplied library pin and do not replace the main-roadmap supplier here.

### Ownership and current supplier citations

The supplier READMEs and the relevant supplier Lean definitions were reopened through the roadmap service. ContinuousRankLatticesAndFiltrations (#6941), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/README.md:42`, owns the rank-lattice carrier; its §§3.1, 5.1, 7.1 and 8.1 own filtrations, distance, sup-convolution and integrated degrees. ContinuousRankLatticesAndFiltrationsPartIII (#7443), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md:45`, owns abstract sorting and, at §2.1, relative-rank inequalities. LatticeSystemsWithRealScalingAndPlaces (#7030), `TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/README.md:41`, owns shift lattices, their L² carriers and the filtration identification (§2.4, line 237). Its §1.5(a) is the common-reference-point sorting case, not the four-point result of §2.2 here. Its completeness theorem does not state the order-bounded convergence theorem of §3.2 here. Their natural home is acknowledged, with these extensions stated here while the supplier is open.

ContinuousRankLatticesAndFiltrationsPartII (#7002), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/README.md:755`, §§7.2–7.3, owns cone structure, the box-sum/mixed-moment identification and mixed superadditivity; §§8.1–8.2 own functional calculus and metric map comparisons. This package's meet formula uses the earlier base and PartIII, with no Needs edge to PartII. ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#7271), `TauCetiRoadmap/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/README.md:69`, §§1.1–1.2, owns the error-controlled grid inequality and grid-filtration formulas; its degree-height applications at Layer 3 are distinct from arbitrary convergent integrated degrees here. MatroidOptimization on main owns the finite-sum Lovász extension (§4.2, line 575); this package owns its identification with the filtration integral. EffectiveCountsOfNumberFieldsAndClassGroupTorsion on main owns arithmetic tangent constructions and counting under a hypothesis, not these lattice-analytic targets.

No existing main item is being removed or renumbered. The supplied overlap inventory reports no conflicting head, dropped cited id, id supplied only by an open revision, or colliding supplier addition; inspection of the named owners found no second ownership requiring a change. The board-package inventory was read. For repository practice, the main READMEs MatroidOptimization, CATZeroSpaces and EffectiveCountsOfNumberFieldsAndClassGroupTorsion were also read.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrationsPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, and EffectiveCountsOfNumberFieldsAndClassGroupTorsion from all three closest-roadmap lists; rank lattices/filtrations/convolution/integrated degree belong to ContinuousRankLatticesAndFiltrations, abstract sorting/relative rank to PartIII, shift-L² carriers to LatticeSystemsWithRealScalingAndPlaces, cone geometry to PartII, and grid-height applications to ArakelovDegreesOnArithmeticGaussianGeometriesPartII. No shared construction was found with EffectiveCountsOfNumberFieldsAndClassGroupTorsion. MatroidOptimization owns the Lovász extension; PartIV owns the refinements and integral comparison reviewed here.

### Supplier-order and section checks

The prescribed dependency check returned:

```text
depcheck: 56 roadmaps, 193 edges, 0 problem(s)
```

The prescribed section check returned:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED diagnostic. Every numbered section has prerequisites, and every supplier is available in the permitted direction. There is no supplier addition, gap token or “must provide” contract. The following table resolves the external citations in the numbered sections, including their Checks. Repeated dependencies and the final supplier contracts use the same resolutions. “Found” gives the section and line of `TauCetiRoadmap/<cited roadmap>/README.md` at its authorized head, or main for MatroidOptimization.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §3.1 | §3.1, line 219 | Yes | L² filtrations. |
| 1.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | §2.2, line 143 | Yes | The rank pseudometric. |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.3 | §1.3, line 99 | Yes | Directed joins, completeness and intervals. |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.1 | §1.1, line 42 | Yes | Real-valued lattices. |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.2 | §1.2, line 69 | Yes | The rank distance. |
| 1.1 | ContinuousRankLatticesAndFiltrations §1.4 | §1.4, line 129 | Yes | Classical continuous rank lattices. |
| 1.2 | ContinuousRankLatticesAndFiltrations §3.1 | §3.1, line 219 | Yes | L² filtrations. |
| 1.2 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.3 | §1.3, line 99 | Yes | Directed joins, completeness and intervals. |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.1 | §1.1, line 42 | Yes | Real-valued lattices. |
| 1.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | §2.3, line 188 | Yes | Isotone valuations vanishing at the bottom. |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 1.3 | ContinuousRankLatticesAndFiltrations §5.2 | §5.2, line 470 | Yes | The levelwise L¹ bound. |
| 1.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | §2.1, line 104 | Yes | Relative ranks. |
| 1.3 | ContinuousRankLatticesAndFiltrations §1.2 | §1.2, line 69 | Yes | The rank distance. |
| 1.4 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 1.4 | ContinuousRankLatticesAndFiltrations §1.2 | §1.2, line 69 | Yes | The rank distance. |
| 1.4 | ContinuousRankLatticesAndFiltrations §3.3 | §3.3, line 269 | Yes | Reparametrisation. |
| 1.4 | ContinuousRankLatticesAndFiltrations §1.4 | §1.4, line 129 | Yes | Classical continuous rank lattices. |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | §1.1, line 45 | Yes | The sorting inequality. |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | §2.2, line 143 | Yes | The rank pseudometric. |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.5 | §1.5, line 139 | Yes | Meets, joins and morphisms. |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | §1.4, line 108 | Yes | The distance. |
| 2.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | §2.1, line 104 | Yes | Relative ranks. |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.1 | §1.1, line 42 | Yes | Real-valued lattices. |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | §1.1, line 41 | Yes | Shift lattices. |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | §1.2, line 64 | Yes | L² points and shifted relative ranks. |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 2.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | §1.1, line 45 | Yes | The sorting inequality. |
| 2.3 | ContinuousRankLatticesAndFiltrations §5.3 | §5.3, line 485 | Yes | d is a metric. |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | §2.4, line 237 | Yes | Example: the filtrations of a continuous rank lattice. |
| 2.3 | ContinuousRankLatticesAndFiltrations §7.1 | §7.1, line 595 | Yes | The sup-convolution and its measure. |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.2 | §1.2, line 69 | Yes | The rank distance. |
| 3.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | §2.1, line 104 | Yes | Relative ranks. |
| 3.1 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §1.5 | §1.5, line 139 | Yes | Meets, joins and morphisms. |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §2.4 | §2.4, line 237 | Yes | Example: the filtrations of a continuous rank lattice. |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.1 | §1.1, line 42 | Yes | Real-valued lattices. |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.3 | §1.3, line 99 | Yes | Directed joins, completeness and intervals. |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.4 | §1.4, line 108 | Yes | The distance. |
| 3.2 | ContinuousRankLatticesAndFiltrations §1.2 | §1.2, line 69 | Yes | The rank distance. |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.1 | §1.1, line 41 | Yes | Shift lattices. |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.2 | §1.2, line 64 | Yes | L² points and shifted relative ranks. |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §1.5 | §1.5, line 139 | Yes | Meets, joins and morphisms. |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §2.4 | §2.4, line 237 | Yes | Example: the filtrations of a continuous rank lattice. |
| 3.3 | ContinuousRankLatticesAndFiltrations §1.3 | §1.3, line 99 | Yes | Directed joins, completeness and intervals. |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §2.4 | §2.4, line 237 | Yes | Example: the filtrations of a continuous rank lattice. |
| 3.3 | ContinuousRankLatticesAndFiltrations §3.1 | §3.1, line 219 | Yes | L² filtrations. |
| 3.3 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 3.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.2 | §1.2, line 72 | Yes | Completeness from monotone Cauchy sequences. |
| 3.3 | ContinuousRankLatticesAndFiltrations §6.2 | §6.2, line 529 | Yes | Completeness. |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.2 | §1.2, line 69 | Yes | The rank distance. |
| 4.1 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | §2.2, line 143 | Yes | The rank pseudometric. |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.3 | §3.3, line 269 | Yes | Reparametrisation. |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.4 | §4.4, line 416 | Yes | Joint measures of reparametrised filtrations. |
| 4.1 | ContinuousRankLatticesAndFiltrations §4.3 | §4.3, line 389 | Yes | Properties of the joint rank measure. |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.2 | §7.2, line 628 | Yes | Laws of convolution. |
| 4.2 | ContinuousRankLatticesAndFiltrations §1.3 | §1.3, line 99 | Yes | Directed joins, completeness and intervals. |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.3 | §3.3, line 269 | Yes | Reparametrisation. |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | §2.2, line 143 | Yes | The rank pseudometric. |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.2 | §3.2, line 244 | Yes | Constants, one-step and finite-step filtrations. |
| 4.2 | ContinuousRankLatticesAndFiltrations §7.1 | §7.1, line 595 | Yes | The sup-convolution and its measure. |
| 4.2 | ContinuousRankLatticesAndFiltrations §8.1 | §8.1, line 666 | Yes | Pairings with one-step filtrations. |
| 4.2 | ContinuousRankLatticesAndFiltrations §3.1 | §3.1, line 219 | Yes | L² filtrations. |
| 4.3 | ContinuousRankLatticesAndFiltrations §7.1 | §7.1, line 595 | Yes | The sup-convolution and its measure. |
| 4.3 | ContinuousRankLatticesAndFiltrations §3.1 | §3.1, line 219 | Yes | L² filtrations. |
| 4.3 | ContinuousRankLatticesAndFiltrations §7.2 | §7.2, line 628 | Yes | Laws of convolution. |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.2 | §3.2, line 244 | Yes | Constants, one-step and finite-step filtrations. |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.4 | §3.4, line 299 | Yes | Images under maps of controlled rank. |
| 5.1 | ContinuousRankLatticesAndFiltrations §3.3 | §3.3, line 269 | Yes | Reparametrisation. |
| 5.1 | ContinuousRankLatticesAndFiltrations §8.1 | §8.1, line 666 | Yes | Pairings with one-step filtrations. |
| 5.2 | ContinuousRankLatticesAndFiltrations §8.1 | §8.1, line 666 | Yes | Pairings with one-step filtrations. |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | §2.2, line 143 | Yes | The rank pseudometric. |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.4 | §1.4, line 129 | Yes | Classical continuous rank lattices. |
| 5.3 | MatroidOptimization §4.2 | §4.2, line 575 | Yes | The Lovász extension. |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.2 | §3.2, line 244 | Yes | Constants, one-step and finite-step filtrations. |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.1 | §3.1, line 219 | Yes | L² filtrations. |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.2 | §4.2, line 365 | Yes | The joint rank measure. |
| 5.3 | ContinuousRankLatticesAndFiltrations §5.1 | §5.1, line 446 | Yes | Integrated relative ranks and the second moment. |
| 5.3 | ContinuousRankLatticesAndFiltrations §1.1 | §1.1, line 42 | Yes | Real-valued lattices. |
| 5.3 | ContinuousRankLatticesAndFiltrations §3.3 | §3.3, line 269 | Yes | Reparametrisation. |
| 5.3 | ContinuousRankLatticesAndFiltrations §4.3 | §4.3, line 389 | Yes | Properties of the joint rank measure. |
| 5.3 | ContinuousRankLatticesAndFiltrations §7.1 | §7.1, line 595 | Yes | The sup-convolution and its measure. |

The conventions and ownership boundaries also cite the base roadmap's §§2.1–2.2 (finite-chain identities), §6.2 (completeness), §6.3 (closed conditions), and §8.2 (normalization of the degree); these were opened and retain those subjects. PartIII §1.2 gives the alternative completeness criterion. PartII §§7.2–7.3 and 8.1–8.2 are boundary citations, not prerequisites. All referenced suppliers still state the hypotheses the package uses. The current citation resolver reports no unresolved roadmap citation or Lean name; its library search was unavailable, so the pinned declarations were checked directly as recorded above.

### Source independence and scope

I compared the sixteen numbered sections with the source at the locators above, plus five further passages: the opening motivation, tail conventions, square-defect route, Layer 5 integral convention, and Lean filtration-definition docstring. Shared formulas and standard terms do not amount to copied expression. No copied sentence, example list, table or figure was found. The Lean target names and signatures do not reproduce the source's declarations with the same names, binders and statements; the simple definitions restated from roadmap suppliers are explicitly credited.

LSABC26 supplies all 18 substantive locator groups: conventions, sixteen numbered sections and downstream discussion, excluding the bibliography entry. Its module overview (Basic, lines 10–28) orders Basic, Lovasz, Metric, Sum and further cone/map material. PartIV instead combines Basic and Metric for tails, separates sorting and convergence, combines Metric and Sum for the convolution comparison, then proves the arbitrary-degree finite-set bridge. Dependencies 1.4→3.1 and 1.4→4.1→4.2→5.3 force the relevant analytic order; this is not a one-to-one reproduction of source modules or their scope. No claim is made that freely ordered independent sections must have another arrangement.

Source independence: 21 passages compared with 1 source, LSABC26; no copied expression or reused source material found. Largest share LSABC26, 18 of 18 substantive locator groups. Its module overview and contents were readable and the comparison found an independent organization.

Research link: The downstream-consumer paragraph and LSABC26 (Sernau, with Claude; proofs credited to Alpöge et al., 2026), `src/New/Foundations/RankModule/Filtration.lean`, lines 11–27, use these filtrations as random-variable analogues in arithmetic Gaussian rank-module geometry, with means, pairings and convolution feeding local height constructions. The finite-set endpoint connects to MatroidOptimization §4.2.

The earlier scope determination is retained under the unchanged maintainers' decision. The source's mathematical subject and downstream rank-module use were confirmed again; this decision is specific to the named original development and its carried notions, not a blanket exemption for unrefereed mathematics. The lowest rung uses the pinned order and integration libraries and the explicitly named earlier lattice roadmaps. No source was fetched or manifest entry rewritten in this round.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian filtration theory carried by AAC26 and rewritten in LSABC26. The field is lattice theory and analysis, and the downstream rank-module use is explicit. The finite-set endpoint is classical Lovász theory (Bach, Foundations and Trends in Machine Learning 6(2–3), 2013).

## Not verifiable

All sampled LSABC26 texts were readable in the legal cache. There is no missing-reference request and no source-dependent condition on acceptance. The external source repository was not rebuilt: this review verifies its stated declarations and the package's mathematical routes, not compilation of the whole external development. The package acceptance file and both signature/downstream probes were elaborated at the supplied pins.

The package does not identify its author's personal identity, so a comparison with the named source authors cannot be completed. The retained scope decision and the mathematical checks above do not infer an identity match.

Automatic checks set aside as false positives: the two originally reported qualified names, `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` and `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone`, are declared locally at `packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean:165` and `:211`; both elaborated, and the fresh resolver no longer reports them. The unavailable remote near-match search was supplemented by direct pinned-source searches and inspection.

## Source issues

- none

## For the human reviewers

- `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md` does not identify the package author. The personal-mathematics identity comparison with LSABC26's named authors therefore remains unavailable; no identity match is inferred.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "97ecdf39e0ae47c515e09594248a2560f694fb47", "job": "REV-PKG-ContinuousRankLatticesAndFiltrationsPartIV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
