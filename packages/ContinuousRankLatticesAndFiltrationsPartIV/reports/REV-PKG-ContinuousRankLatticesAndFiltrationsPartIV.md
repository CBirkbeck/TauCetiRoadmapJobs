<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40847#issuecomment-7902731245 -->
Review (codex) of 08f95a2

Verdict: needs_changes

**Source independence:** 21 passages compared with LSABC26; AAC26 and Bach13 additionally checked for original carriers and the classical endpoint. No copied expression found. Largest share LSABC26, 18 of 18 substantive locator groups. Its module overview and arrangement were read: the roadmap's organization is independent, with the dependencies described above.

**Research link:** The README's downstream discussion and LSABC26's `New/Foundations/RankModule/Filtration.lean`, lines 11–27, connect these filtration operations to arithmetic Gaussian rank-module filtrations and Witt vanishing. Bach (2013), Definition 3.1, connects the finite-set endpoint to the classical Lovász extension in submodular convex analysis.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian filtration theory carried by AAC26 and rewritten in LSABC26. The field is lattice theory and analysis, and the downstream rank-module use is explicit. The finite-set endpoint is classical Lovász theory (Bach, Foundations and Trends in Machine Learning 6(2–3), 2013).

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The negative-degree Check needs a nontrivial lattice.

   The Check about agreement at the top in §5.2, `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md:429`, asserts an integral value that fails under the standing hypotheses. Take the one-point lattice `Set (Fin 0)` with valuation zero. Its top equals its bottom, so the proposed degree, zero at the bottom and one elsewhere, is identically zero. Both integrals are therefore 0, whereas the Check says the second is −1. This is an allowed continuous rank lattice; strict monotonicity and the sequence conditions impose no nontriviality requirement.

   The smallest repair is to begin this Check “On the two-element lattice, let …”, or to assume `⊥ ≠ ⊤`. On that repaired instance, the integrand for `const_(−1)` is −1 on (−1, 0] and zero elsewhere, giving −1 as claimed. The following probe elaborated with a proof, without `sorry`, using the package's actual definitions:

   ```lean
   example : degreeIntegral
       (fun A : Set (Fin 0) => if A = ⊥ then (0 : ℝ) else 1)
       (constFiltration (-1)) = 0 := by
     simp [degreeIntegral, constFiltration]
   ```

2. **F02** (P2) The join-map counterexample does not satisfy all the hypotheses of (d).

   The Check in §4.3, `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md:368`, says “the hypotheses of (d) hold”, making its unequal outputs appear to refute the theorem. Its preceding computation explicitly violates the join-preservation hypothesis in line 354. For three distinct lines of 𝔽₂², `f(ℓ₂ ⊔ ℓ₃) = ⊤` has normalized rank 1, while `f(ℓ₂) ⊔ f(ℓ₃) = ℓ₁` has rank 1/2. Thus that hypothesis is false.

   Replace that phrase with “all the hypotheses of (d) other than preservation of joins hold”. The remaining counterexample is correct: the two pointwise comparisons are equalities, the source convolution at level 1 is the whole plane, and the target convolution at level 1 is ℓ₁. Their ranks are 1 and 1/2, so the proposed conclusion fails exactly when the omitted hypothesis is removed. No change to theorem (d) is needed.

**Summary.** Changes are needed in two Checks: the negative constant example omits nontriviality, and the join-map counterexample incorrectly says that all the theorem's hypotheses hold. Both are P2 findings with sentence-level repairs; no counterexample was found to a headline theorem. All twelve target theorems elaborate with only `sorry` warnings, all fifteen sampled sections were checked against their sources, and the dependency checks pass. There are no small corrections or format notes.

## Verified sound

The review covered all 16 numbered sections, their definitions, routes, Checks and dependencies, all 25 Lean declarations, the metadata and the empty supplier-additions list. There was no previous review and no maintainer note to resolve. No route-specific restriction, computational algorithm, source instruction, machine path, `set_option`, admitted data definition, or unowned supplier contract was found. The mathematical subject supports `core = true`. The author files were left unchanged; the sources manifest has only additional works used in this review, with the original entry preserved.

The review used Mathlib commit `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti commit `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, and the content repository at `a47988c64e2e`. Here and below a source declaration locator refers to the source version recorded in the manifest, not to an inferred theorem number or PDF page.

### Source verification

All fifteen seeded targets and the additional §2.1 were read against LSABC26 at commit `6b1a33c1a32933e35fb9584b09ac00f74f4eea16`. These are Lean sources, so file and declaration are the exact public locators; they have no printed page or theorem number. No individually flagged unread locator remained. The source's warning that its global test file does not exercise this library is not evidence that these statements are false; I checked the declarations and relevant proof text rather than treating a repository-level claim as a proof.

In the following table, `Basic`, `Metric`, `Sum` and `Lovasz` mean LSABC26's `src/Lib/ValuedLattice/RealFiltration/<name>.lean`. Extraction line references identify the inspected text in addition to the public declaration locators. A generalization attributed to the roadmap is checked through its displayed route and suppliers, rather than incorrectly attributed verbatim to the source.

| section | source inspected | hypotheses and support |
|---|---|---|
| 1.1 | Basic, `Antitone.tendsto_iff_val`, `tendsto_nhdsLT_iInf`, `continuousWithinAt_Iio_of_iInf_le`, `countable_not_continuousAt`, `stronglyMeasurable`; lines 44–73, `RealFiltration.step_mem_of_ae` at 246 | Monotonicity, the valuation metric and left limits supply the conclusions; closed a.e. conditions pass to every level by left limits. No separability assumption on the whole lattice is silently needed. |
| 1.2 | Basic, `MetricLattice.tail`, `tail_eq`, `integrable_mul_tail`, `Antitone.integrable_mul_of_mem_uIcc`, `integrable_tail`; lines 83–93, 133, 195 | Tail sign and weighted integrability agree. The source's squeeze is pointwise; the roadmap explicitly obtains the a.e. version using measurable domination. Exponential and first-moment bounds follow from the displayed integrable majorants. |
| 1.3 | Basic, `RealFiltration.integrable_sub_of_lipschitzWith`, `relVal_step_mul_le`; lines 201, 332 | Lipschitz hypothesis and the interval orientation `b ≤ a` are retained; the zero-length interval is harmless. |
| 1.4 | Metric, `levelGap`, its integrability, squared-distance identity, truncation and exponential estimate; lines 135, 169, 213–236 | Orientation is `a < b`. The factor 2 and the truncation region agree. The roadmap states the hypotheses needed for the real-valued integrals. |
| 2.1 | Metric, sorting consequences at lines 46–65 | Chains, Pythagoras and equality-preserving maps use sorting exponent 2. The pseudometric version concludes zero distance where the metric source concludes equality; the roadmap handles separation explicitly when equality is required. |
| 2.2 | Metric, filtration sorting instance, lines 371–378; PartIII §2.1(h), shift-lattice supplier §§1.1–1.5 | The source directly covers filtrations. General shift-lattice sorting is a new consequence of the cited relative-rank sorting inequality, preservation of lattice operations by shifts, and integrability of both shifted relative ranks. |
| 2.3 | Metric, sorting instance and preceding consequences, lines 46–65, 371–378 | The shift-lattice identification supplies exactly the levelwise order and distance. The four filtration hypotheses and exponent 2 are present. |
| 3.1 | Metric, dominated-convergence argument, lines 418–438 | Source domination uses an ordered interval. The README's unordered endpoints are handled by the sum of the two oriented gap functions. A.e. convergence and domination are sufficient; the Lean metric is tied explicitly to `rankDist`. |
| 3.2 | Metric, monotone convergence, lines 453–489; shift-lattice supplier §§1.1, 1.2, 1.4 and base §1.3 | The general shift-lattice statement is derived in the README, not falsely quoted as the source's filtration theorem. The L² bound, completeness for increasing bounded valuation chains and Fatou's inequality provide the missing integrability. |
| 3.3 | Metric, monotone convergence and completeness, lines 453–492 | Increasing filtrations require the stated left-continuous regularization of the levelwise supremum. The shift-lattice identification supplies the same distance. The decreasing case uses levelwise meets. |
| 4.1 | Metric, `normSqAddSub`, `tripleGap`, `tripleGap_eq`, its integral and nonnegativity; lines 298–349 | All three filtrations are L². The six gap terms, factor 2, coordinate changes and quadratic shift term agree. |
| 4.2 | Sum, strong inclusion, interval characterization and `ConeAdd`, lines 41–56; zero defect and shift, lines 122–135 | The source uses a meet of joins for its cone operation. The roadmap proves its identification with the already-owned regularized supremum convolution, without importing cone geometry. The stated route supplies the comparison via means and rank rigidity. |
| 4.3 | Sum, inclusions, bound, greatest property, join-map inequality and monotonicity, lines 82–113; `coneAdd_le` and uniqueness, lines 263–268 | The source's leastness is among L² filtrations. The roadmap's direct sup-of-meets proof correctly extends leastness to all left-continuous families. Join preservation is sufficient without preservation of arbitrary meets. R02 concerns only the wording of a Check. |
| 5.1 | Basic, `lovasz`, `lovasz_indicator`, `lovasz_zero`, `lovasz_mapLipschitz`, `lovasz_shift`, `lovasz_smul`, `mean_const`, lines 275–289, 394, 432, 489; Lovasz, `lovasz_const_mul`, line 52 | The README distinguishes convergent integrals from Lean's total integral. Its wider map statement is an equality of integrands with both endpoints preserved; its scalar equivalence excludes zero. The finite-step and shift arguments justify the stated generality. |
| 5.2 | Basic, integrable Lipschitz differences, line 201; Lovasz, finite integrability, finite sum, addition, comparison and continuity, lines 38, 62–79 | The source directly handles finite filtrations. The README explicitly derives the convergent-integral extension and Lipschitz-degree estimate. Equal top degrees are retained in comparison. R01 concerns the attempted negative-control example. |
| 5.3 | Basic, step integral at line 275; Lovasz, finite-sum calculation at line 62; MatroidOptimization §4.2 | Strictly positive weights give a genuine rank metric and unique real coordinate thresholds. The normalized set function is χ−χ(∅). The finite-set identification is a bridge to the supplier's extension, not a second ownership claim. |

As a separate classical cross-check, Bach13, Definition 3.1, equations (3.1)–(3.4), printed page 16, gives the finite sum and the signed layer-cake integral, with the set function zero at the empty set. Proposition 3.1, printed page 19, gives its elementary laws. These support the normalization and negative-coordinate conventions of §5.3. AAC26, `P/Framework/SubmoduleSystems/L2Filtrations/L2Filtration.lean`, lines 17–39, and `CAT0Geometry/L2Point.lean`, lines 19–27, were read to confirm the original development's filtration and shift-L² carriers underlying the source rewrite.

### Computed adversarial pass

Each row records actual values; these tests supplement the source and proof-route checks, rather than claiming that finite tests prove the general theorem. The non-distributive test lattice is the five-element lattice of subspaces of 𝔽₂². “Weighted sets” use valuation Σ weights; random-variable examples use the measure algebra, so null sets represent the bottom element. All 16 sections were inspected; the table includes every sampled section, every headline, and both findings.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| Conventions; 1.1 one-sided limits and left-continuity | Two-element lattice, `x = const_0`; one-point lattice | At 0, left meet and `x₀` are ⊤; right join is ⊥. On the one-point lattice all three are the same element and all rank distances are 0. | Correct left convention; rank zero is admitted. | R01 uses this degeneracy. |
| 1.1 measurable family and closed a.e. condition | Threshold `const_0`; a family changed only at 0 to ⊥ | The original has one discontinuity and its left limit at 0 is ⊤. The changed family still agrees a.e., but has value ⊥ rather than left limit ⊤. | Left-continuity excludes the wrong representative in the pointwise conclusion. | None. |
| 1.2 tail/second-moment normalization | Rank-v two-element lattice, `const_c`; c=0, 1, −2 | `∫ abs(a) τ da = v c²/2`; squared norm `v c²`. Values for v=1 are (0,0), (1/2,1), (2,4). | Both signs and the factor 2 agree. | None. |
| 1.2 squeeze and exponential bound | Constants 0 and 1, constant 1/2 between them; exponential tail `exp(C−abs(a))` | Middle weighted-tail integral is 1/8 ≤ 0+1/2; exponential weighted-tail integral is `2 exp(C)` < ∞. | Domination gives the claimed integrability; zero rank gives 0 throughout. | None. |
| 1.3 difference integrability and Markov bound | x=const_1, y=const_0, rank 1; a=1,b=1/2 and a=b=1 | `∫rd=1`; Lipschitz degree val has integral difference 1. Markov sides are 1/2 ≤ 1 and 0 ≤ 1. | Correct interval orientation and zero-length case. | None. |
| 1.3 Lipschitz necessity | On [0,1], xₐ=a^(−5/2) for a>1 and 1 otherwise; χ(t)=t^(1/3) | Weighted tail integral over (1,∞) is 2, but the χ-difference integral there is `∫a^(−5/6)=∞`. | A continuous degree alone does not give the asserted L¹ property. | None. |
| 1.4 plane gap and exponential truncation | x=const_1,y=const_0; C−A=−0.6 | Gap is 1 on a triangle of area 1/2: `2∫G=1=d²`. The stated exponential error integral is `2exp(−0.6)=1.097623…`, and its doubled bound is `4exp(−0.6)=2.195247…`. | Normalizations agree. | None. |
| 2.1 chain and Pythagoras | Counting symmetric-difference metric on {1,2}; square-root version; A={1},B={2} | Exponent-1 metric gives squared leg sum 1+1=2 versus diagonal squared 4. Square-root metric gives 1+1=2 on both sides. | Exponent 2 is essential to the stated Pythagoras consequence. | None. |
| 2.2 shift sorting | Real shift lattice, F=0,G=3,F′=2,G′=1; all quadruples in {−2,−1,0,1,2} | Sorted squared distances 1+1=2 versus original 4+4=8. In 625 cases, right-minus-left ranges from 0 to 32. | Four-point inequality holds in every tested case. | None. |
| 2.3 filtration sorting and Pythagoras | One-coordinate constants; distinct lines with normalized dimension | 25 scalar Pythagoras cases have residual 0. For the two lines, squared distance is 1 and the two squared legs are 1/2+1/2=1; exponent 4 would require 1≤1/2. | Metric and exponent agree with the transfer. | None. |
| 2.3 equality assumption for maps | Orthogonal projection of (1,0),(0,1) onto the diagonal | Original distance √2; image distance 0. Original meet (0,0) projects to (0,0), whereas meet of images is (1/2,1/2). | A contraction without the equality hypothesis need not preserve this meet. | None. |
| 3.1 dominated convergence | Constants 1/n → 0; escaping spikes n·1_[0,1/n²] | Constants have squared distance 1/n²→0 and bounded envelope. Spikes converge a.e. to 0 but have squared norm 1 for every n; their supremum is not L². | Domination is doing real work. | None. |
| 3.2 monotone convergence and its L² bound | Increasing constants −1/n; truncations min(X,n), with P(X>t)=t^(−2), t≥1 | Constant distances to 0 are 1/n→0. For truncations E[min(X,n)]=2−1/n, but E[min(X,n)²]=1+2log n→∞; at n=2 these are 3/2 and 1+2log2. | A first-moment bound cannot replace the stated L² bound. | None. |
| 3.3 regularized supremum | xₙ=const_(−1/n), n≥1 | Raw supremum at 0 is ⊥; `inf_(b<0) sup_n xₙ(b)=⊤`, the value of the limit const_0. Distances are 1/n. | The regularization is necessary and has the stated sign. | None. |
| 4.1 pointwise six-gap identity | Five-element subspace lattice; all x,y,z and a,b in {−2,…,2} | In 3,125 cases the expanded six-gap expression minus `T/2` is exactly 0. | Pointwise expansion checked in a non-distributive lattice. | None. |
| 4.1 integrated defect and shifts | Weights (1,2,3), X=(1,0,−1), Y=(0,1,1), Z=(1,1,1) | Norm squares 4,5,6; dXY²=15,dZX²=14,dZY²=1; Q=4+5−6−15+14+1=3. `∫T=Σw(X+Y−Z)²=3`. With scalar X=Y=0,Z=c, Q=c². | Both integral and quadratic shift normalization agree. | None. |
| 4.2 meet of joins and vanishing defect | Scalars X=2,Y=−1,Z=1; X uniform on [0,1],Y=−X | Scalar threshold of both convolution formulas is 1; Q=(2−1−1)²=0. In the uniform example at 0, meet of joins is ⊤ while the unregularized join of meets is ⊥. | Meet formula needs no regularization; supremum formula does. | None. |
| 4.3 inclusions and extremal properties | x=y=const_0; candidate const_1 or const_(−1) | At a=b=1/2, upper bound is ⊥ but const_1(1)=⊤. At a=b=0, lower bound is ⊤ but const_(−1)(0)=⊥. | Each inclusion alone permits the wrong candidate. | None. |
| 4.3 join-map negative control | Three distinct lines in 𝔽₂², all sent to ℓ₁ | Join ranks 1 versus 1/2; source-image convolution at level1 has rank1, target convolution rank1/2; pointwise comparisons are equalities. | Correct counterexample to dropping joins, not an instance of all hypotheses. | R02. |
| 5.1 finite steps, shifts and endpoint maps | Flag levels1,4 and ranks2,1; levels−1,1 with degree(top)=1,degree(line)=2 | First degree is 1·2+3·1=5. Second is −1·1+2·2=3, also 2+1 by direct integration. Shift of 1_S gives degree(S)+c degree(top) on both sides. | Signs and finite-sum coefficients agree. | None. |
| 5.1 top preservation | Inclusion [0,1]→[0,2], x=const_1, identity degree | Pullback degree integral is1; target's negative-half-line integrand is constantly −1 and is not integrable. | Endpoint condition excludes the wrong map. | None. |
| 5.2 comparison and continuity | Degree zero versus indicator of nonbottom; finite-step and uniform-variable examples | On the one-point lattice integrals are 0 and0, not0 and−1; on the two-element lattice they are0 and−1. For the uniform-variable degree spikes, pointwise limit is0 while each integral is n·(1/n)=1. | Comparison theorem correct; counterexample needs nontriviality. Finite-step restriction in pointwise degree continuity matters. | R01. |
| 5.3 threshold bijection, norm and distance | Empty α; weights(1,2,3), X=(3/2,−2,1/2); unit weights X=(−1,3),Y=(0,1) | Empty case has one function, one filtration and all integrals0. Weighted norm squared is 9/4+8+3/4=11. Last distance squared is1+4=5. For README X=(1,0,−1),Y=(0,1,1), unit-weight d²=1+1+4=6. | Empty carrier, positive weights and metric identification agree. | None. |
| 5.3 Lovász equality, ties and normalization | χ(singletons)=1, χ(empty)=χ(full)=0; X=(−1,3),(1,1),(2,0); all α of sizes0,1,2 with coordinates in {−2,0,3} and χ-values in {−1,0,2} | Integral and finite sum respectively give4,0,2. All759 enumerated cases have residual0. Constant χ=1 normalizes to0; its unnormalized positive-tail integral diverges. | Ties, negatives, arbitrary χ and empty α agree with the headline. | None. |

### Lean acceptance and headline coverage

`lake env lean` on the package's `Suggested.lean`, run from the pinned content checkout, returned exit code 0. Its only diagnostics were the twelve expected `sorry` warnings. No Tau Ceti import required a build. A separate copy with `#check @name` for every one of the 25 declarations also elaborated; comparison of the resulting types with the README found no lost standing hypothesis or changed generality. The metric in dominated convergence, the positive shift rank, all L² assumptions, strict positivity of the finite weights and the normalization of the Lovász input are present in the signatures.

| README headline | acceptance declarations in `packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean` | coverage |
|---|---|---|
| Summary: sorting and Pythagoras | `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` (165), `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` (177), `filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` (186) | General shift and filtration sorting, plus Pythagoras. |
| Summary: dominated and monotone convergence | `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc` (198), `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone` (211), `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone` (223) | The three convergence results, with the regularized filtration limit. |
| Summary: defect, convolution and extremal characterization | `integrable_and_integral_triangleDefect` (238), `supConv_eq_iInf_sup` (252), `rankDist_add_rankDist_supConv` (260), `isGreatest_and_isLeast_supConv` (269) | Integrability and the defect identity, meet formula, strong inclusion, and both extrema. |
| Summary: finite subsets and Lovász identification | `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` (281), `degreeIntegral_sub_eq_lovaszExtension` (290) | Unique threshold representation, then normalized integral identification for every finite set function. |

All twelve admitted theorems were probed individually on a copy with each of `simp`, `rfl` and `infer_instance`, using `solve` to reject partial progress. All twelve failed these probes. Inspection of the pinned object searches and candidate declarations found no one-library-lemma `exact` proof of these headlines. None is a boundary computation or a README Check promoted into an acceptance target. No deletion for padding is requested.

The thirteen retained definitions have actual bodies and serve those headlines. The imported definitions are explicitly credited to their roadmap owners, reproduced under this package's namespace because roadmap-module imports are forbidden, and were compared with the supplier signatures. All 25 locally attributed backticked names resolve to declarations in this Lean file, including the two qualified `IsShiftLattice` theorem names. No absent statable headline or substituted free predicate was found.

A further downstream signature for §4.3(d), on the actual native carriers, also elaborated with only its intended `sorry`. It needed neither a lattice homomorphism preserving arbitrary meets nor an extra continuity assumption:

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

Downstream use: convolution with its defect and order characterization, 7 clauses: continuous rank lattice → base §1.1; L² inputs → base §3.1; convolution → base §7.1; defect integral and its value → §4.1; meet of joins and strong inclusion → §4.2; least left-continuous majorant and greatest minorant → §4.3(b); transport under join-preserving maps → §4.3(d), with the signature above. These are the summary's convolution target and the structural input named by the downstream discussion.

Downstream use: sorting and convergence of L² filtrations, 6 clauses: shift carrier → LatticeSystemsWithRealScalingAndPlaces §1.1; L² point and distance → its §§1.2 and 1.4; sorting exponent 2 → §§2.2–2.3; a.e. convergence under a fixed L² interval envelope → §3.1; monotone sequence with L² distance bound → §3.2; filtration limit and its left regularization → §3.3 using the supplier's §2.4. These are the summary's analytic targets; the boundedness is second-moment boundedness, not first-moment boundedness.

Downstream use: the integrated degree equals the Lovász extension, 6 clauses: finite carrier with positive weights → §5.3 and base §1.4; unique coordinate thresholds → §5.3 and its first Lean theorem; integrability of finite-step degree → §5.1(a); arbitrary χ normalized by χ(∅) → Layer 5 convention and §5.3; supplier's finite-sum Lovász extension → MatroidOptimization §4.2; equality of integral and extension → §5.3 and its second Lean theorem. The empty finite set and negative coordinates are explicitly covered above.

### Library and ownership audit

The following pinned declarations were opened, with their actual hypotheses. Paths here are relative to the relevant pinned library root.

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

Object searches in the pinned libraries and all supplied open-roadmap heads used relative ranks, sorting, shift-L² points, convolution, integrated degrees, and the Lovász extension, rather than only proposed theorem names. The native integration facts above are cited, not reproposed as targets. No pinned real-filtration or shift-lattice headline duplicates were found. A progress branch mentioning future Lovász declarations was not mistaken for the pin.

Ownership is resolved as follows. ContinuousRankLatticesAndFiltrations (#6941), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrations/README.md`, owns the underlying rank metric (§1.2, line 69), filtration (§3.1, 219), distance and moments (§5.1, 446), convolution (§7.1, 595), and integrated-degree pairing (§8.1, 666). PartIII (#7443), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md`, owns abstract sorting (§1.1, 45) and relative-rank rules (§2.1, 104). LatticeSystemsWithRealScalingAndPlaces (#7030), `TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/README.md`, owns shift lattices and L² points (§§1.1–1.5, 41–139) and their filtration example (§2.4, 237). The new general shift sorting and bounded monotone convergence are not already statements of those sections; the package records their natural home while that supplier remains an open roadmap.

ContinuousRankLatticesAndFiltrationsPartII (#7002), `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/README.md:755`, §7.2, owns the cone operation and pairing; §§7.3, 8.1 and 8.2 at 789, 817 and 850 cover mixed superadditivity, functional calculus and maps. This package derives its meet formula from the existing sup convolution and defect identity rather than consuming the cone as an upward dependency. ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#7271), `TauCetiRoadmap/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/README.md:65`, owns grid filtrations and degree comparisons for arithmetic Gaussian heights; its grid approximation and downstream height results are distinct from the present arbitrary-degree integral identities. MatroidOptimization on main, `TauCetiRoadmap/MatroidOptimization/README.md:575`, §4.2, owns the Lovász extension; this package owns its identification with the filtration integral. EffectiveCountsOfNumberFieldsAndClassGroupTorsion's scope concerns arithmetic counting and contains no second ownership of these lattice-analytic targets.

The supplied open heads contain no second copy of this roadmap, conflicting revision, dropped cited section, or competing supplier addition requiring a merge-order correction. The board-package inventory was read before making that determination. The main-roadmap examples MatroidOptimization, EffectiveCountsOfNumberFieldsAndClassGroupTorsion and CATZeroSpaces were also read for repository practice; no shape requirement was imposed on this README.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrationsPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, and EffectiveCountsOfNumberFieldsAndClassGroupTorsion from the three closest-roadmap lists; rank lattices/filtrations/convolution/integrated degree belong to the base, abstract sorting/relative rank to PartIII, shift-L² carriers to LatticeSystemsWithRealScalingAndPlaces, cone geometry to PartII, and arithmetic grid-height applications to ArakelovDegreesOnArithmeticGaussianGeometriesPartII. No shared construction was found with EffectiveCountsOfNumberFieldsAndClassGroupTorsion. Separately, MatroidOptimization owns the Lovász extension; this package owns the analytic refinements and the comparison with that extension.

### Supplier-order and section audit

The prescribed dependency command returned:

```text
depcheck: 55 roadmaps, 189 edges, 0 problem(s)
```

The prescribed section command returned:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED diagnostic. Every external prerequisite below was opened at its current authorized head or on main. The table resolves each distinct external section citation of the numbered sections; repeated uses in their dependency summaries have the same resolution. “Found” gives the supplier README section and line; paths are `TauCetiRoadmap/<cited roadmap>/README.md`. These rows are checks of the mathematical contract, not reliance on the mechanical checker alone.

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

The opening conventions and the supplier contracts use the same sections. Their additional background references were also resolved: base §§2.1–2.2 for the finite-chain identities, §6.2 for completeness, §8.2 for the normalized-degree Check; PartIII §1.2 for the alternative completeness argument; and PartII §§7.2–7.3 and 8.1–8.2 only to mark ownership boundaries. The Needs clauses do not consume PartII. There are no supplier additions to assess (`additions.json` is empty), no gap token or “must provide” contract, and no proposed provider that is absent from the authorized inventory.

### Source independence and scope

The source comparisons covered the sixteen numbered sections and five further passages: the opening motivation, conventions, the square-defect proof route, the Layer 5 integral convention, and the Lean filtration-definition docstring. Shared formulas, binder-independent mathematical statements and standard terminology were distinguished from copied expression. No copied prose passage, table, example list or figure was found. Lean definitions using the supplier interfaces were credited; no target declaration matched an external formalization simultaneously in its name, binder names and statement.

LSABC26 supplies all 18 substantive source-locator groups in the author's README: the conventions, sixteen numbered sections and downstream discussion (the bibliography entry is not counted as a locator group). Its Basic file's overview at lines 13 onward and the source directory's modules were compared with the package organization. The package does not map its layers one-to-one onto those files: it draws tail results from Basic and Metric into Layer 1, separates general shift sorting and convergence from Metric into Layers 2 and 3, combines Metric's defect with Sum's operation in Layer 4, and postpones Basic/Lovasz's degree integral to Layer 5. Dependencies 1.4→3.1 and 1.4→4.1→4.2→5.3 explain the mathematical order; Layers 2 and 3 are separately needed analytic inputs, not a copied chapter sequence. The general shift-lattice extensions and the finite-set bridge are scoped around the final targets.

Source independence: 21 passages compared with LSABC26; AAC26 and Bach13 additionally checked for original carriers and the classical endpoint. No copied expression found. Largest share LSABC26, 18 of 18 substantive locator groups. Its module overview and arrangement were read: the roadmap's organization is independent, with the dependencies described above.

Research link: The README's downstream discussion and LSABC26's `New/Foundations/RankModule/Filtration.lean`, lines 11–27, connect these filtration operations to arithmetic Gaussian rank-module filtrations and Witt vanishing. Bach (2013), Definition 3.1, connects the finite-set endpoint to the classical Lovász extension in submodular convex analysis.

The field is mathematics: lattice theory, measure-theoretic analysis and combinatorial convexity. AAC26 directly carries the L² filtration and shift-point notions, and LSABC26 identifies itself as a rewrite of that development. This is within the subject covered by the maintainers' first scope decision, rather than an inference that all unpublished formal mathematics is covered. For the classical endpoint, the publisher records Bach's work in *Foundations and Trends in Machine Learning* 6(2–3), 145–373 (2013), DOI 10.1561/2200000039; its arXiv v2 has the checked definitions and equations. [Publisher record](https://www.emerald.com/ftmal/article-abstract/6/2-3/145/1332414/Learning-with-Submodular-Functions-A-Convex?redirectedFrom=fulltext). The lowest rung uses the pinned integration and order libraries plus the named earlier filtration roadmaps; it is not an isolated theory with no specified implementation base.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed arithmetic Gaussian filtration theory carried by AAC26 and rewritten in LSABC26. The field is lattice theory and analysis, and the downstream rank-module use is explicit. The finite-set endpoint is classical Lovász theory (Bach, Foundations and Trends in Machine Learning 6(2–3), 2013).

## Not verifiable

All sampled source texts were legally accessible; no missing-reference request is needed. The review did not rebuild the external LSABC26 or AAC26 formalization, and makes no claim that its full repository compiles against this project's pins. The package's own acceptance file and the stated probes were elaborated against the supplied pins.

The package and brief do not identify the package author's personal identity. I therefore could not compare that identity with the named source authors for the personal-mathematics test. No inference of an identity match was made.

Automatic checks set aside as false positives: the qualified names `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` and `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone` are local targets, declared at `packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean:165` and `:211`; their absence from the pinned library is intentional, and their elaborated declarations were read.

## Source issues

- none

## For the human reviewers

- The package does not identify its author, so the author's identity could not be compared with LSABC26's named authors. The mathematical scope determination above instead uses the supplied maintainers' decision and the original AAC26 carriers.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "08f95a29a48cfef439e1c47d3fabc956157c9a32", "job": "REV-PKG-ContinuousRankLatticesAndFiltrationsPartIV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
