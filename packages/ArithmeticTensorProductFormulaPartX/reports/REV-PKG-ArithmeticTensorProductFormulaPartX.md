<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44000#issuecomment-7998663469 -->
Review (claude) of 6574443

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources, none shared; largest share OAI26lib, named in 30 of 31 locator lines; contents compared with the file tree of OAI26lib and Section 3.3 of OAI26RHE: independent.

**Research link:** 4.2 is the scene hypothesis in the formal proofs of the Riemann hypothesis for elliptic curves over ℚ, rank equals order of vanishing, and finiteness of Ш (OpenAI, 2026 preprints and Lean library); 1.2 extends the comparison of OpenAI, *Arithmetic tensor geometry* (2026), Definition 5.1. Rests on the README's Summary, OAI26RHE §3.3 and ATG.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26lib, OAI26RHE and ATG, all unrefereed (read at the repository openai/math); the field is mathematics (number theory, metric geometry); no cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unowned statement, no departure from the filed text, and `Suggested.lean` elaborates with `sorry` as its only warning, as do the three units it adds to CATZeroSpaces when appended to that roadmap's Lean file. Every sampled locator was read at its source and holds, and every supplier section cited on a `*Needs:*` line exists and states what is used. There are two small corrections (the form in which the needs lines cite the three added CATZeroSpaces sections, and a sentence of the Conventions that names the wrong roadmaps) and three format notes, none blocking.

## C01 — Four needs lines cite the added CATZeroSpaces sections as a whole layer with a description, although the routes, the statuses and the supplier contracts cite them by id

A scheduler that reads the needs lines sees 3.1, 3.2 and 3.4 waiting for all of CATZeroSpaces Layer 6 (which includes the positive definite cone of its 6.3 and, through it, OperatorMonotoneFunctionsAndMatrixMeans) and 3.10 waiting for all of Layer 5, where one section each is used. The needs lines of 3.1 (line 415), 3.2 (line 442), 3.4 (line 484) and 3.10 (line 622), and the Dependencies paragraph of Layer 3 (line 670), read "CATZeroSpaces Layer 6 (its section on wedges of rays)", "… (its section on finite-support ℓ² products)" and "CATZeroSpaces Layer 5 (its section on rigidity across two half-spaces)"; the routes and statuses of the same sections (lines 404, 419, 440, 480, 620, 626) and the supplier contracts (lines 873–875) say `CATZeroSpaces §6.4`, `§6.5` and `§5.3`, the ids the units carry.

The smallest change: once the units stand in CATZeroSpaces, write `CATZeroSpaces §6.4` in the needs of 3.1, `CATZeroSpaces §6.5` in those of 3.2 and 3.4, `CATZeroSpaces §5.3` in those of 3.10, and the same three in the Dependencies paragraph.

## C02 — The Conventions say that the other parts of the family cite this roadmap in the numbering §1–§13; no part of the family cites a section of this roadmap, and the roadmaps that use that numbering are others

A reader who looks for these citations in Parts I–IX finds none, and does not learn which texts the table of old and new numbers is for. In the bullet "Clause labels" (line 19) the subject is "The other parts of the family". I searched the roadmaps on main and at the open heads for a citation of this roadmap followed by a section sign: there is none; Parts I, II, III and IX name this roadmap only in their lists of consumers, without section numbers. The texts that cite §5, §7 and §12(a) of this roadmap in that numbering are the board packages PressureLawsAndTaggedPacketsPartII, SimultaneousArithmeticRealization and InterpolationAtRetainedPlacesPartV.

The smallest change: replace the subject by "Roadmaps written against an earlier numbering of this roadmap (among them PressureLawsAndTaggedPacketsPartII, SimultaneousArithmeticRealization and InterpolationAtRetainedPlacesPartV)". The table itself is right: I checked each pair against the filed text (the table under `## Filed text` below).

## N01 — The needs line of the unit "6.4 Wedges of rays" names a remark, not a section

Its first item is "the remark on the four-point condition in the Examples of Layer 1", which no heading id carries. The route of the unit already repeats the derivation (the inequality at a midpoint and the squaring), so the item can go, or the route can say "as in the Examples of Layer 1" and the needs line keep only the sections and declarations.

## N02 — `Suggested.lean` declares a global instance on a Mathlib type

`instance : Fact (1 ≤ (2 : ℝ≥0))` (line 357) is needed for Mathlib's metric on `WithLp 2 (I →₀ X)` (Mathlib has no such instance at the pin), but as a global instance it would reach every file that imports the ported module. A `local instance`, or a named instance in the roadmap's namespace that the port scopes, would do the same work.

## N03 — Two Layer 3 definitions stand under the Layer 4 section comment

`GroveSpace` and `StarSceneSite` (lines 361 and 365), whose docstrings say README 3.2, are declared in the section "Layer 4"; moving them (with the instance of N02) to the end of the section "Layer 3" would put the file in README order.

## Verified sound

**Principles.** No route-specific shortcut (stars with more than three rays and number fields are said to be outside, with the reason, in 4.1 Checks and 4.4); no re-planned roadmap (layouts, prices, flats, ⪯₂, dual-test prices, scenes and CAT(0) facts are cited to their owners; the Lean file restates Part II's definitions as the earlier parts do, and I compared `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `PriceFn`, `softMax`, `logCharge`, `IsPrice` with ArithmeticTensorProductFormulaPartII's `Suggested.lean` at its open head: identical bodies); single direction of supply (checks below); no copied passage; no algorithm; no sorry'd data; no `set_option`; no machine path, pull-request number or date in the README, the Lean file or the units.

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartX/Suggested.lean`: eight warnings "declaration uses `sorry`" (lines 217, 232, 263, 319, 327, 340, 348, 371), nothing else. The three unit files, appended in the order 5.3, 6.4, 6.5 to a copy of `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`, elaborate with `sorry` warnings only (three new ones, plus the supplier's own). The elaborated types of the 38 declarations were compared with the README statements: every hypothesis is an explicit binder of its own declaration; none lost.

**One-tactic probe, all eight theorems.** On a copy, each `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | trivial | (intros; simp_all; done) | exact?`. None closed: seven end in "`exact?` could not close the goal", `IsRichSpace.withLp_prod_tripod` in a timeout. No padding found. No declaration computes a value, mirrors a Check or treats a boundary case.

**Headline theorems.** From the Summary: the duality (1.6(ii)) is `modularLE_iff_forall_respectsComparison`; products of lines and tripods (4.1) are `isRichSpace_of_isometry` and `exists_isPrice_respectsComparison_of_isometry`; the star scene (4.2(a′), with (a) its case I = ℕ) is `exists_isPrice_respectsComparison_starSceneSite`. Also stated: 1.3(ii), 2.8, 3.6, 3.11. Named as not statable: 2.6, because dual-test prices are defined in no pinned library; I confirmed that ArithmeticTensorPricesPartII §8.4 itself says they are not in its Lean file. All 38 backticked names the README attributes to this roadmap are declared; the four names of the units are declared in the unit files.

**Library declarations opened at the pin.** Mathlib: `Finsupp.dist_def` and the pseudometric and metric instances on `WithLp p (ι →₀ X)` for `p : ℝ≥0` with `Fact (1 ≤ p)` (`Mathlib/Analysis/Normed/Lp/Finsupp.lean`; the distance is the p-th root of the sum of p-th powers, as the README says); `WithLp.prod_dist_eq_add` (`Mathlib/Analysis/Normed/Lp/ProdLp.lean`); `PiLp.dist_eq_sum` (`Mathlib/Analysis/Normed/Lp/PiLp.lean`); `ProbabilityTheory.stdGaussian` (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`); `isClosed_iff_ultrafilter` (`Mathlib/Topology/Ultrafilter.lean`); `Metric.gromovProduct` (`Mathlib/Topology/MetricSpace/GromovProduct.lean`); `intermediate_value_Icc` (`Mathlib/Topology/Order/IntermediateValue.lean`). Tau Ceti: `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`; the latter is `d(z, γ t)² ≤ (1 − t) d(z, x)² + t d(z, y)² − t(1 − t) d(x, y)²`, the form the unit 5.3 uses), `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`). Tau Ceti has a mean width over the sphere (`TauCeti/Analysis/Convex/MeanWidth.lean`) and no Gaussian width, tripod, wedge or real tree; nothing of this roadmap is already proved there.

**Dependency check.** Output: `depcheck: 96 roadmaps, 422 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

**Section check.** Output: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it read the citations of ArithmeticTensorProductFormula, its Parts II, III and IX, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, PlanarPricesInPositiveCharacteristic and PressureLawsAndTaggedPackets at the heads of the open pull requests that add them.

**Supplier citations of the needs lines** (each opened on main or at the open head; the three added CATZeroSpaces sections are the units of this package).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | layouts, products, "seen at a", support |
| 1.1 | ArithmeticTensorPrices §3.1 | yes | yes | closeness with integer multiple for reals; heights: same definition |
| 1.2 | ArithmeticTensorPrices §§3.1, 4.1 | yes | yes | ⪯₂ with ε, c, C; J of at least two parties |
| 1.2 | ArithmeticTensorPrices §4.2 | yes | yes | Check only: I_N ⋠₂ ⟨1⟩ is its first Check |
| 1.3 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | pure kernels c·Π f_a, image U(y) = Σ_x T(x) f(x, y) |
| 1.3 | ArithmeticTensorPrices §3.1 | yes | yes | heights under products and sums |
| 1.4 | ArithmeticTensorProductFormulaPartII §3.1 | yes | yes | labels Δ_S(2) |
| 1.5 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | laws (1)–(5); its Check has the entry size |
| 1.6 | ArithmeticTensorProductFormulaPartII §§3.2, 3.3, 3.5 | yes | yes | crude prices with a flag; 3.5(v) |
| 1.6 | ArithmeticTensorProductFormulaPartIII §8.1 | yes | yes | dominated homomorphisms, rate clause |
| 1.6 | ArithmeticTensorPricesPartII §8.4 | yes | yes | objects up to relabelling |
| 1.6 | ArithmeticTensorPrices §9.3 | yes | yes | (a): 0 ≤ F ≤ W(S)·log₂ R_S |
| 1.7 | ArithmeticTensorPrices §§4.1, 4.2, 9.3 | yes | yes | 9.3(b): H_S a price with sum constant W(S), S of at least two points |
| 1.7 | ArithmeticTensorProductFormulaPartII §3.2 | yes | yes | dictionary with local prices |
| 2.1 | ArithmeticTensorProductFormulaPartII §§3.1, 3.2 | yes | yes | transport is a layout |
| 2.2 | ArithmeticTensorProductFormulaPartII §§4.1, 4.2, 4.6 | yes | yes | (a), (b), (c); r·P at r·W for v^r, trivial for trivial v |
| 2.3 | ArithmeticTensorProductFormulaPartII §4.3 | yes | yes | (e), with the same boundedness hypothesis |
| 2.4 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scene, frame, site_F |
| 2.6 | ArithmeticTensorProductFormulaPartII §§3.3, 3.5 | yes | yes | (v), (vi) |
| 2.6 | ArithmeticTensorPricesPartII §8.4 | yes | yes | transaction law, (a) |
| 2.6 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | API bullet "Pull-backs and multiples" |
| 2.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats |
| 2.7 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Example and Check only: (d), the plane |
| 2.8 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | (i); its Check has (F_0) |
| 2.8 | ArithmeticTensorProductFormulaPartIX §2.2 | yes | yes | (c), with no hypothesis |
| 3.1 | CATZeroSpaces Layer 6 (the added §6.4) | unit of this package | yes | C01 |
| 3.2 | CATZeroSpaces Layer 6 (the added §6.5) | unit of this package | yes | C01 |
| 3.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | axioms of a scene |
| 3.4 | CATZeroSpaces Layer 6 (the added §6.5) | unit of this package | yes | C01; the binary case is also proved in the route |
| 3.5 | ArithmeticTensorProductFormulaPartII §§3.2, 3.5, 4.3 | yes | yes | |
| 3.5 | ArithmeticTensorProductFormulaPartIII §8.1 | yes | yes | |
| 3.5 | ArithmeticTensorPrices §9.3 | yes | yes | (b): shared-bit price is W |
| 3.5 | SpectralPointsOfPlacedTensors §§7.1, 7.2, 7.3 | yes | yes | intersecting submodular; δ monotone |
| 3.6 | ArithmeticTensorProductFormula §1.1 | yes | yes | w(S) = √(2π)∫max⟨g, x⟩dγ, w(∅) = 0 |
| 3.7 | ArithmeticTensorProductFormula §1.1 | yes | yes | |
| 3.7 | ArithmeticTensorProductFormulaPartII §§3.2, 4.3, 4.4, 4.6, 9.1, 9.2 | yes | yes | (d) insertion at every fraction; 9.2(b) |
| 3.7 | ArithmeticTensorPricesPartII §1.1 | yes | yes | joint convexity in the placement |
| 3.9 | ArithmeticTensorPrices §9.2 | yes | yes | (c) moving a leg |
| 3.10 | CATZeroSpaces Layer 5 (the added §5.3) | unit of this package | yes | C01 |
| 4.3 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames |
| CATZeroSpaces §6.4 (unit) | ContinuumRandomTrees §§1.1, 1.3 | yes (main) | yes | real trees; geodesic + four-point ⟺ real tree |

ContinuumRandomTrees names CATZeroSpaces only in a sentence of its scope (the remark of Layer 1), not as a need, so the new edge CATZeroSpaces §6.4 → ContinuumRandomTrees makes no cycle. PressureLawsAndTaggedPacketsPartII, a consumer of 2.4–2.5, stands earlier in the merge order than this roadmap; that is for its own dependency check, and nothing in this README cites it as a supplier.

**The three units added to CATZeroSpaces.** Ids 5.3, 6.4, 6.5 are the next free ones (the layers end at 5.2 and 6.3, and the README on main mentions none of the three). Each is in the supplier's style ("Prove `name`: …", "(Proved here.)", Checks, then the needs line), carries no record line and no gap, and is stated for the supplier's generality (pseudometric spaces; any index set; any real inner product space). 5.3: I redid the proof: `≤` by a zero of k on the segment; `≥` at (x, b) from the CN inequality at f(b) with f(a) at fraction 1/s between f(x) and f(y), which gives (1 − t)‖x − b‖² ≤ (1 − t) d(f x, f b)²; then the same with b interior to {k < 0}. Its preliminary claim (CAT(0) implies CN at every fraction) computes to `(1 − t)t² + t(1 − t)² − t(1 − t) = 0`. 6.4 and 6.5 derive from 6.1, the remark of Layer 1 and ContinuumRandomTrees §1.3, with visible routes. Not already stated: no roadmap has a wedge of infinitely many rays or a rigidity statement across half-spaces; Mathlib has the metric of 6.5 for copies of one space (said in the unit), and ContinuousRankLatticesAndFiltrationsPartII §6.1(a) has finite ℓ² products of CAT(0) metric spaces (said in the Scope of this README).

**Sources: the seeded sample.** The manifest's OAI26lib text is one file; I read the other 56 cited files at the same commit through the sources service (the package's manifest is unchanged). For each sampled target every declaration named in its locator line exists in the named file, and the statements agree:

- 1.1: Comparison.lean has Small, Pure (a pointwise `finprod` over sites), Mixture, Error, applyK, Approx, Comparison, with the README's parameters `(c·n, k·n, n/c)`.
- 1.3: Calculus.lean map, of_pure, trans, of_res, refl, scalar, unscale, swap, spectator, spectator_left, tmul: the four clauses.
- 1.4: Additivity.lean comparison_add (u integral with an entry 1, target `M × shared Bool`), Normalization.lean Comparison.ne_zero, Comparison.zero, normalize, exists_price; Padding.lean Comparison.of_blocks (t integral, u with an entry 1, the blocks `p·n`), Comparison.root_base.
- 1.7: no locator, as the README says; ArithmeticTensorPricesPartII §5.2 does list this duality as not claimed.
- 2.1, 2.4: Preserves, Respects, Distances, MPrice, distances_iff; Scene, Site, Apt, core, shift, site, Step with its four lemmas, Mix with its two.
- 2.7: Euclidean.lean euclidean. 3.1: Hub.lean, all nine names.
- 3.4, 3.8: Fire.lean Duo, Rich, Flats, Rich.ahead, Rich.sub, flats_inner, Flats.mul, Rich.fire (hypotheses `dist z (w i) ∈ (0, A]` and `D + A < dist t z`, as 3.8).
- 3.7: Test.lean test (`|I| ≤ ρ^(|ι|+1)`, `W(insert z …) ≤ W(…)`, conclusion `d(f 0, z) ≤ ρA`), Dual.lean screen and dual, Sample.lean Hit, CV.lean cv.
- 3.9: Cut.lean Cut, Cut.wall, Fork; Money.lean Together (the README's definition); Compact.lean Ready (eight fields, as listed) and Ready.clone (conclusion as stated).
- 3.11: Step.lean cut (left = direction 1, right = direction 2, root (o, 0)), fold, ready, fill, grow, Rich.step.
- 4.2: OAI26lib lines 19–54: growAxes, prices, `star_done : Goal := prices`, no hypothesis. 4.3: Spec.lean tip, tripodsOn (for an embedding of the seven axes), tripods; Tripods.lean Tripods on `Fin 7`.
- OAI26RHE: Section 3.3, Definition 3.41, Example 3.42 and Theorem 3.43 on printed p. 156 (lines 8005–8029); Definition 3.44 on p. 157 (line 8045); Definition 3.45 on p. 158 (line 8136); Definitions 3.46–3.48 on p. 166 (lines 8533–8555); the proof ends in Section 3.3.7 on p. 172 (line 8846). The four assertions of 4.4(a) are what Theorem 3.43 with Theorem 3.27 (line 6342) says. ATG Definition 5.1 and Lemma 5.2 on printed p. 12 (lines 577, 587), as described in 1.2.

No author-flagged unverified locator exists in the package.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 heights, closeness | 3/4; 5; 1/3; 2^b + 2^(−b); 1.5·2^(−b), b = 1 | 4·3/4 = 3, 2·3/4 = 3/2; 5 ≤ 8, 5 > 4; no 2^k/3 integral; z = 1 error 2^(−b); z = 0 error 0.75 > 0.5, z = ±1 error ≥ 1.25 | Checks true | none |
| 1.1 finite product against `finprod` | infinitely many off-support constant factors ≠ 1 | every point then has infinite multiplicative support, so the value is 1 everywhere | classes agree for layouts of finite sets (support finite) | none |
| 1.2 Remark, ⪯ against ⪯₂ | ε < 1/c; c′ = max(c, ⌈1/ε⌉) | εn ≤ ⌊n/c⌋ for large n; ⌊n/c′⌋ ≤ εn and c′n ≥ cn; all-ones matrix (height 0) at sites off s₀ | both directions hold | none |
| 1.2 Checks | entry 1 against u = 0, c = 1 | z = 0: 1 > 2^(−n); z ≠ 0: ≥ 2^n − 1 | true | none |
| 1.3(ii) `ModularLE.trans` | X or Y empty; one site | empty X: approximations vacuous; one site: both sides "t = 0 or u ≠ 0" | consistent | none |
| 1.4(v) and its remark | t = e₀⊗e₀, t′ = e₁⊗e₁, u = ⟨1⟩ on two sites; u = 0 | sum I₂; u⊗β = Δ(2) = I₂; rank 2 > 1 forbids I₂ ⪯ ⟨1⟩; u = 0 forces t = t′ = 0 | label needed; general u follows | none |
| 1.4(vi) | t = (τ), u = 0, τ = 2 and 1/2, empty set of sites | τ = 2: c = 1 passes (z = 1), c = 2 fails (4^n − 2^n > 4^(−n)); τ = 1/2: c = 2 fails (2^(−n) > 4^(−n)) | holds, also on no sites | none |
| 1.5(i′) | S infinite; S empty; c = 0 in law (3) | block family: disjoint supports, soft_0 = max; no nonempty s on empty S; −∞ on both sides | a price | none |
| 1.6(ii) Lean form | one site; Y empty with t ≠ 0 | left "t = 0 or u ≠ 0"; right: P(⟨1⟩) = 0 by law (2), all nonzero values 0; Y empty: both sides false | iff holds in both directions | none |
| 1.6 route, step 2 | W(S) > 0 | P(β) = soft_W(0, 0) = W ln 2; P(t) ≤ P(w) − W ln 2 < ln 2 | sound | none |
| 1.7(a), (b) | I₂ against ⟨1⟩ | log₂ flattening rank 1 > 0; chain H ≤ ⇒ P ≤ ⇒ ⪯ (1.6) ⇒ ⪯₂ (Remark) | sound given 1.6 | none |
| 2.1(i), zero table | I empty; S empty | transported data all ⊤ on a subsingleton; (vi) after transport to a point | true | none |
| 2.2 Check | ℓ∞: a = (0,0), b = (2,0), m = (1,1), z = (1,−1) | d(a,m) = d(m,b) = 1, d(m,z) = 2: 4 ≤ ½ + ½ − 1 = 0 false | excluded | none |
| 2.4(i), (ii) | t = 0; x = y | 0·a(v) = a(0) = 0; p = q gives r = 0 | true | none |
| 2.5 Check | Y = ℝ², c ∈ {1, 2} | q = (0, 1) gives r = 1; q = (0, ½) gives r = ½ | no modular prices | none |
| 2.7 Check | P_i = i·P | P_i(wire(2)) = i‖a − b‖ ln 2 → +∞ | bound needed | none |
| 2.8 Lean form | E = 0 | W({x, x}) = 0 = dist | true | none |
| 3.1 | tripod distances; line_(1,1); ρ = {0}; (−1)·(1,1); line(−τ) | 3, 1, 2; 0 against 2; half-line; origin; equals line_(δ′,δ)(τ) in the three cases τ > 0, = 0, < 0 | true | none |
| 3.3 Checks | three tips; I = ∅ | pairwise D = 2; ⟨v_r, v_s⟩ = (1 + 1 − 4)/2 = −1 forces v₁ = −v₀ = v₂ = −v₁; no apartment of ℝ | true | none |
| 3.4 Check | tripod, o = (1,1), points (1,2), (1,0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints go to the origin; ‖v/2 − w/2‖ = 1 | no chart through o | none |
| 3.5(v) | A = u, B = s ∪ v | W(u∪v) + W(A∩B) ≤ W(u) + W(s∪v), W(s) ≤ W(A∩B); then telescoping | displayed form follows | none |
| 3.5 Checks; (iv) at D < 0 | width 0; a = 0 | 0 + bD ln 2 < P(cv) ≤ 0 fails for D ≥ 0; for D < 0 Hit holds (0 + bD ln 2 < 0 ≤ P), so (iv) is not vacuously false | consistent | none |
| 3.6 | n = 0; c = 0 with n = 1, D = 1.9; I empty | gain = a·√(2π)·E ξ⁺ = a; 1.9 ≤ 2 but 3.61 > 2; gain > 0 so hypothesis false | theorem and Checks agree; sup c^n·gain(c, a) = a^(n+1)·M | none |
| 3.7 | ι = ∅, one apex | d(w, z) = 0, d(g(0), z) = a ≤ ρA; step 5: D′² − ρ²r² ≤ ρ²A² | true | none |
| 3.8 | pillar from a chart | h(x, τ) = (g(v + τ(v_i − v)), x): d² = ‖x − y‖² + (τ − σ)² d(z, w_i)²; |I| ≤ ρ^n ≤ ρ^(n+1) | hypotheses of 3.7(ii) met | none |
| 3.9 Checks | root; x ∈ left, y ∈ right | root in neither side; cross pair not together | true | none |
| 3.11 route | readiness of (tip 1, tip 2, tip 0); H large | d(a, b) = 0 after folding; distances to the root 1; d(z, w_i) ≈ H − ρ_i + a²/2H < H + 1 − D; the chart sends (0, ±1) to the tips because j(0) = o | route closes | none |
| 3.12, 4.1, 4.2 | A = ∅; m = 0; s = ∅; I = ∅ | P = ℝ; x ↦ (0, x); price on no sites exists (values 0 and −∞ on subsingletons); sites reduce to ℝ | true | none |
| 4.1 Check (four rays) | factor with v_i > 0 | four rays at one speed from one point; ℝ has 2 directions, T at most 3 | no embedding | none |
| 4.3 Check | e(i) = e(j) | G(x) = G(y) forces x = y, then tip(1) = tip(2) | injection needed | none |
| unit 5.3 Checks | ℓ¹ staircase; tripod fold | f(2) = (2,0), f(−3) = (2,1): 1 against 5, cross pair (1, −1) at ℓ¹ distance 2; fold: 0 against 2 | true | none |
| unit 6.4 Checks | four rays; tripod | all pairing sums 4; 1 ≤ (4 + 4)/2 − 4/4 = 3 | true | none |
| unit 6.5 | I empty; I one point; ℓ² of finite sequences | a point; X_i; partial sums of Σ 2^(−n)e_n Cauchy without limit | true | none |

**Duplication audit.** By object, in Mathlib, Tau Ceti, main and the open heads: modular comparison of placed rational tensors, modular tables, scenes with modular prices, groves, richness, wedges of rays: no other owner (searches for these objects return only consumer notes in Parts I, II, III and IX of the family, which say that this roadmap states them). ⪯₂ and the modular prices of ArithmeticTensorPrices §4.2 stay with that roadmap; 1.2 and 1.7 relate the two notions and the Conventions keep the two "modular prices" apart. The Gaussian width stays with ArithmeticTensorProductFormula §1.1 (restated in Lean only, as Part II does). No id cited is dropped by an open pull request, no open pull request changes this roadmap, and no other package adds the ids 5.3, 6.4 or 6.5 to CATZeroSpaces.

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and ArithmeticTensorPrices; shared objects and owners: layouts and prices at a width (ArithmeticTensorProductFormulaPartII), flats (PartIII, PartIX), dual-test prices and the duality on 0/1 tensors against modular functionals (ArithmeticTensorPricesPartII), ⪯₂ and its modular prices (ArithmeticTensorPrices); modular comparison on layouts, modular prices of site sets and scenes, stars and richness are owned here alone.

**Completeness.** Every section has a needs line and a locator line or the statement "none in OAI26lib; written here"; every theorem has its hypotheses in the sentence; every layer ends with Examples and Dependencies. The organisation is the roadmap's own: the four layers are forced by the dependency lines (2.1 needs 1.3 and 1.5; 3.4 needs 2.8; 4.1 needs 3.12).

Downstream use: the star scene has modular prices (4.2(a), the hypothesis PressureLawsAndTaggedPacketsPartII and ActivationOfProjectedProducts take), 7 clauses: scene → PressureLawsAndTaggedPackets §1.1; star scene → 3.1–3.3; sites and Step → 2.4; width function and price for the trivial absolute value → ArithmeticTensorProductFormulaPartII §3.2 and Mathlib `AbsoluteValue.trivial`; respects ⪯ → 1.1, 1.2, 1.5; modular table → 2.1(b); Step(x, y, r) ⟺ r = D(x, y) → 3.3(iii). In Lean as `exists_isPrice_respectsComparison_starSceneSite`; writing it needed the zero of `TripodSpace` and the instance of N02, nothing the README hides.

Downstream use: the duality 1.6(ii) (used in 1.7 and 3.9), 4 clauses: tensors on a finite nonempty S → ArithmeticTensorProductFormulaPartII §3.1; ⪯ → 1.2; price at W → PartII §3.2; respects → 1.5(a). In Lean as `modularLE_iff_forall_respectsComparison`.

Downstream use: the tripods datum (4.3, taken by PressureLawsAndTaggedPacketsPartV), 3 clauses: scene and frame → PressureLawsAndTaggedPackets §1.1; tips → 3.2; apartments on one and two axes → 3.2(ii). Not in Lean: scenes are defined in no pinned library; it is not a headline of the Summary.

**Copyright.** Wording: the README's 4.4, the Check of 3.3 and the paragraph of 1.2 on ATG were set beside OAI26RHE lines 8011–8029, 8045–8055, 8136–8139, 8533–8561 and ATG lines 577–589; the definitions of 1.1, 3.4, 3.5, 3.9 beside the docstrings and definitions of Comparison.lean, Fire.lean, Sample.lean, Compact.lean. No sentence is reproduced or followed clause by clause; what coincides is formulae. Arrangement: OAI26lib has the largest share; it is a tree of Lean files, and each layer draws on several of its folders (Layer 2 on RankCircuits/Modular, ModGeo, Scene and Star/Base), in an order the dependency lines force; the manuscript's Section 3.3 runs 3.3.1–3.3.7 in another order (height bound, metric extension, cube tensor, permutations) than Layer 3. Reuse: no table, figure or list is taken over.

Source independence: 11 passages compared with 3 sources, none shared; largest share OAI26lib, named in 30 of 31 locator lines; contents compared with the file tree of OAI26lib and Section 3.3 of OAI26RHE: independent.

Research link: 4.2 is the scene hypothesis in the formal proofs of the Riemann hypothesis for elliptic curves over ℚ, rank equals order of vanishing, and finiteness of Ш (OpenAI, 2026 preprints and Lean library); 1.2 extends the comparison of OpenAI, *Arithmetic tensor geometry* (2026), Definition 5.1. Rests on the README's Summary, OAI26RHE §3.3 and ATG.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance for OAI26lib, OAI26RHE and ATG, all unrefereed (read at the repository openai/math); the field is mathematics (number theory, metric geometry); no cited author matches the pull request's author.

Filed text: 13 sections compared; departures: none.

## Filed text

| Filed section (board issue 40876) | In the roadmap | Result |
| --- | --- | --- |
| §1 (a), (b), Remark, Check | 1.1, 1.2 | carried; the product over sites written over a finite set, with the reason it is the same class |
| §2 (i)–(viii) | 1.3, 1.4 | carried as filed, (v) with its hypothesis on u; the remark that it holds for every u is an addition |
| §3 (a), (i), (ii), Remark | 1.5, 1.6, 1.7 | carried; statuses as filed |
| §4 (a), (b), (i)–(v) | 2.1–2.3 | carried |
| §5 | 2.4, 2.5 | carried; cites PressureLawsAndTaggedPackets §1.1 for the filed §1(a) |
| §6 (a), (b) | 2.6, 2.8 | carried; statuses as filed |
| §7 (a), (b), (i)–(iii), two additions | 3.1–3.3; units 6.4 and 6.5 of CATZeroSpaces | carried; "flat" maps are "apartments of the star scene"; ℕ kept as the filed case of any set of axes |
| §8 (i)–(iv) | 3.4, 3.11, 3.12 | carried; "flats through o" are "Euclidean charts through o" |
| §9 (i)–(v) | 3.8, 3.7, 3.5 | carried; statuses as filed |
| §10 | 3.9 | carried |
| §11 (a), (b), addition | 3.10, 3.11; unit 5.3 of CATZeroSpaces | carried |
| §12 (a), (b) | 4.2(a), 4.3(b) | carried; statuses as filed |
| §13 (a), (b), (c) | 4.4; Scope, last paragraph | carried; the thirteen differences are all there |

Beyond the filed text: 1.5(i′), the remark after 1.4(v), 2.2(iii′), 2.7, the Gaussian inequality as its own section 3.6, 4.1, 4.2(a′), 4.3(b′), the Checks, and the Lean file. Each was reviewed above.

## Not verifiable

- The sentence of the Summary that the collection's assemblies for the three end results take the star scene's modular prices as a hypothesis: it is the filed text's, and the assemblies are in files of the library I did not open.
- The detailed proofs behind the sections of status T2 (1.3, 1.4, 1.6, 2.6, 3.5(iv), 3.7, 3.9, 3.11): I checked the statements against the library's declarations and the routes for consistency, not the library's proofs, and nothing was built.
- That the supplier sections cited prove what they state (ArithmeticTensorProductFormulaPartIX §2.2(c) rests on Parts IV–VIII): outside this review.

## Source issues

- none

## For the human reviewers

- Licence: several Lean definitions have the shape of the library's under other names (`IsCloseToMultiple`/Error, `ModularLE`/Comparison, `HasEuclideanCharts`/Flats, `IsRichSpace`/Rich; RankCircuits/Modular/Comparison.lean, EllipticRank/Star/Growth/Fire.lean of openai/math, Apache-2.0).
- Licence: the filed text reports that the repository's Apache licence has an unfilled copyright placeholder and that the library files carry no header.
- Not tested: every statement marked "proved in the collection's Lean development" rests on a library read as text, never built.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6574443e96327cd30000e13632c8d4301bc9a746", "job": "REV-PKG-ArithmeticTensorProductFormulaPartX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
