<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43523#issuecomment-7989038968 -->
Review (claude) of ee1f66d

Verdict: needs_changes

**Source independence:** the definitions and statements are restated in the design's own words and notation against Lean declarations; I compared the wording of all 13 sections with the 48 library files opened and with the manuscript passages at the 14 locators above and found no copied passage, no copied list of contents and no fenced quotation. The larger share of locators is to OAI26lib.

**Research link:** the sections are the instances of the pressure-law interfaces of the pressure chapter of OAI26RHE (its 3.4.18–3.4.34, §3.5 and §3.9), which that manuscript and its library use toward the Riemann hypothesis for L-functions of elliptic curves over ℚ; the classical inputs are the prime number theorem, simultaneous Dirichlet approximation and the multivariate t law.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are those of the OpenAI mathematics collection's library at a fixed commit. Other tests: the sources are machine-written and unrefereed, with no textbook treatment of reels, kits or estates; the general parts (4.8, 5.10) would pass alone.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII carry no section sign, so the two supplier edges are not read and the roadmap is placed ahead of both suppliers

   The `*Needs:*` lines of 2.2, 2.3, 2.12, 3.6, 3.7, 4.9, 4.12 and 5.11 (design/README.md lines 150, 187, 208, 312, 343, 417, 442 and 522) and the Dependencies paragraphs of Layers 2 to 5 (lines 220, 360, 454 and 539) cite these two roadmaps in the form "PressureLawsAndTaggedPacketsPartII 1.2; PressureLawsAndTaggedPacketsPartII 1.3; PressureLawsAndTaggedPacketsPartIII 4.9", while every other supplier on the same lines is cited with its sign ("PressureLawsAndTaggedPackets §§1.1, 1.5, …"). The consequence is that the dependency check sees no edge to either roadmap: it reports no problem and places this roadmap after ArithmeticTensorProductFormulaPartII, although 2.2(c), 2.12, 3.6, 3.7, 4.9(b), 4.12 and 5.11 cannot be stated without Part II 1.2, 1.3 and 1.13 and Part III 1.1, 1.2, 1.3, 3.6, 3.7, 3.8 and 4.9. The bare numbers are also ambiguous for a reader, since this roadmap has its own sections 1.1 and 3.6 and 3.7. I know the edges are unread because the dependency check's output (under Verified sound) lists no line for either roadmap, and neither is on main, in the merge order, or carried by an open pull request; `design/plan.json`, by contrast, writes the same prerequisites with their sign. The cited sections themselves are sound: I read both designs at their current heads on the board and each cited id exists and states what is used (listed under Verified sound). The smallest change is to write the citations with their sign on every line named above ("PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3", "PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 4.9", and so on), and to say in the Dependencies of Layer 2 that this roadmap is to be placed after PressureLawsAndTaggedPacketsPartIII; the unresolved-supplier lines that the checks then print state the true position, which is for the board to settle (see For the human reviewers).

**Summary.** The design states thirteen sections in five layers, and every statement I recomputed is correct: the flow calculus, the kit and its four classes, the prime windows and the recurrence, the harvest and rebates, the tiling counts and volumes, the Gaussian coupons, and the sector mass with its multivariate t law. Every cited section of a supplier exists and says what is used, and every library name resolves at the pins. One point blocks: the citations of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII are written without the section sign, so the two edges on which most of Layers 2 to 5 rest are not read and the roadmap is placed before these suppliers. Five small corrections and one format note follow.

## C01 — In 3.6 the overlap e_0 is claimed for j ≤ 0, but at j = 0 the two nodes coincide

The route of 3.6(a) (line 297) and the Check "The toll is capped at shift 0" (line 321) say that the nodes (0, σ) and (j, Frob_v^j σ) have overlap e_(max(j,0)), resp. e_0 "for j ≤ 0". At j = 0 the two nodes are the same node, and PressureLawsAndTaggedPacketsPartIII 3.7 sets c(i, i) = 0. The bound of (a) is still right at j = 0 (a tag of order m at a node gives the factor p^(−m) at that node directly, with toll(p, 0) = log p), so only the sentence needs changing: write "for j < 0" in the Check and "for j ≠ 0" in the route, with one clause for j = 0.

## C02 — 1.1(o), 1.1(a) and 1.1(f) restate facts that PressureLawsAndTaggedPackets §§1.6 and 1.8 already state

Scope (line 558) says that §1.6 of the base roadmap states reflexivity, S ≤ S + T, pull-backs and lower depths and that 1.1(o) "states the rest", yet 1.1(o) (line 60) lists these four again as its own, and 1.1(a) and (f) include the nonnegativity of Q and of ent, which is a bullet of §1.8 there. Mark the four facts of (o) and the two nonnegativities as cited ("by PressureLawsAndTaggedPackets §1.6", "§1.8") so that each has one owner.

## C03 — The second route of 3.4(b) uses AnalyticNumberTheoryPartI §0.8, which the `*Needs:*` line of 3.4 and the Dependencies of Layer 3 omit

Line 237 gives the route, `design/plan.json` lists the prerequisite on 3.4b, but line 239 lists only Mathlib and line 360 says "3.4 needs only the libraries". Add "AnalyticNumberTheoryPartI §0.8 (second route of (b))" to both, or drop it from the plan.

## C04 — The width-increment addition is stated on a general inner product space, while the supplier's Gaussian width lives on ℝⁿ

The addition to LowRankRandomizedAndTensorApproximation Layer 3 (line 646) takes "a finite-dimensional real inner product space V with standard Gaussian measure γ" and uses gaussianWidth there; §3.1 of that roadmap defines gaussianWidth for finite subsets of ℝⁿ with g standard Gaussian in ℝⁿ. State the addition on ℝⁿ, or say that the width on V is taken through a linear isometry with ℝⁿ, as ArithmeticTensorProductFormula §1.1 does; 5.10(e) then applies it to Mom through its chart.

## C05 — The Summary speaks of Parts V to XII in the present tense

Line 3 says the later parts "build packet estimates on these instances"; they are planned (as Downstream consumers, line 543, says). Write "are planned to build".

## N01 — Words of the filing process appear in the mathematical text

"The filed text of this roadmap numbers…", the column heading "Filed", "the filed clause labels" (lines 23 to 35), "The filed clause (b) of this section" (line 133) and "(the filed text gives them status T2, with the library's route)" (line 499). A reader of the roadmap needs only the mapping: "Other parts of the family cite sections §1–§11; here the minor id is that number", a column "Cited as", and at line 499 no parenthesis.

## Questions for the author

- In 5.10 a sector is a pair (K, A) and "everything below holds for every A", where the library fixes one A per K. I checked that cone(K), the interior and the mass do not depend on A, and that 5.10(e) and 5.11 hold for each A with its own normals. Is 5.11's "the fresh sector desk of K" meant for the library's chosen A, or for any A? One word in 5.11 would settle it.
- The report of the design says the intake should place this roadmap after PressureLawsAndTaggedPacketsPartIII. Is there a reason beyond the checks' silence for leaving the sign off (R01)?

## Adversarial table

| Target | Test | Computed value | Result |
| --- | --- | --- | --- |
| 1.1 additive tests | indicator test on ℤ/3 as a candidate | pulled back along the difference it is not ≤ the sum of the two projections | definition excludes it, as the Check says |
| 1.1(a)–(f) | derive each from the flow laws of PressureLawsAndTaggedPackets §1.8 and convexity | six clauses derived; no extra hypothesis used | pass |
| 2.2 clocks | tick of atTop | tick(atTop) ≤ atTop and ≠ atTop | pass |
| 2.2 credits | tight credit when the budget B is additive | the credit is B itself; Zorn step with the modified m′ closes | pass |
| 2.12(b), 4.12 | is WAPI available outright | PartIII 4.9(c): prism statement ⇒ WAPI; 3.8: prism statement holds; 4.9(d): WAPI holds | pass |
| 3.4 | window 11·13·17·19 | product 46189; ratio 1.07405 | pass |
| 3.4(b) second route | AnalyticNumberTheoryPartI §0.8 | bound 1/(2 log X) for X ≥ 319, as cited | pass |
| 3.5(a) | Dirichlet with empty index set | y = 1 is admissible in `TauCeti.simultaneous_dirichlet` | pass |
| 3.5(c) | induction, three-term split | the three terms sum to the claimed bound | pass |
| 3.5 Check | one period p | forces ε ≥ p/2 | pass |
| 3.6 toll | toll(3, 0), toll(3, 2), j = −1 | log 3 = 1.0986; (log 3)/9 = 0.1221; capped value log 3, not 3·log 3 | pass (wording at j = 0: C01) |
| 3.6 step 3 | limit of the reward | order·μ_b | pass |
| 3.7 | err, band constants | 2^(1/10) − 1 = 0.071773; log 1.1 = 0.095310; log(2/1.9) = 0.051293 | pass |
| 4.8(a) | packing and covering, e not injective, B not measurable | inequalities hold with outer measure; injectivity of g ↦ x_g follows from uniqueness | pass |
| 4.8(c) | K = ℚ(i) | Hartley determinant −2; 4 = \|d_K\| | pass |
| 4.8(d) | n = 1 and the disc | 2r ≤ √(2πe)·r; 2π ≤ 2πe; lower bound equals 2π at n = 1 | pass |
| 4.9 | clip | √span ≤ e^g for span(g) = 2⌈e^(2g)/4⌉; loss ≤ 4e^(−g) | pass |
| 5.10 c_d | Γ((d+2)/2)/π^(d/2) from the integral | c_0 = 1, c_1 = 1/2, c_2 = 1/π | pass |
| 5.10(g) | t density at ν = 2, scale I/2 | equals c_d·(1 + \|x\|²)^(−(d+2)/2) | pass |
| 5.10(f) | K = [−1, 1], d = 1 | mass = 1/√2 = 0.707107; √(2π)∫_cone max(p_∗, 0) dγ = 0.707107 (0.282095 without √(2π)) | pass |
| 5.10 cone | p_∗ = 0 on the cone | compactness of K forces the point to be 0; interior is the strict inequalities | pass |
| 5.10(e) addition | N empty; N = {e} | both sides gw(U′) − gw(U); gw({t·e, 0}) = t/√(2π) and the far-point limit gw(S ∪ {0})/2 | pass |
| chamber weight | PressureLawsAndTaggedPackets §2.4 Checks | weight(∅) = 1, weight({e₁}) = 0, weight({−e₁}) = 1 | consistent with 5.10(f) |

## Verified sound

- All 13 sections were read against their sources: 1.1, 2.2, 2.3, 2.12, 3.4, 3.5, 3.6, 3.7, 4.8, 4.9, 4.12, 5.10, 5.11. For each I opened the library files named on its locator line (48 files of OAI26lib at commit 25d68c0) and compared the definition or theorem: for example DeskTheory/Laws.lean `exists_laws` (WAPI, K Galois, Arenas ⇒ a setup with Laws), Estate.lean `exists_estate`, Analytic/Bloom.lean `harvest` (PrismAPI, the prime number theorem, Laws ⇒ Harvest), Rebate.lean `rebates` (PrismAPI, flow laws, Probing), Gaussian.lean `gaussian_of_place` with constant 2·(rad K + p), Step.lean `analyticStep`, Shadow.lean `toll p j = p^(−max j 0)·log p`, Tiling.lean and Box.lean (radius bounds R + 1), RMSVol.lean, Wind/Sector.lean, Faces.lean, Angular.lean, Mass.lean, Radial.lean ((1/10)^(d+2) ≤ c ≤ (d+1)^(d+2)), Width.lean `width_limit`, Fresh.lean `weight_eq_mass`. No statement of the design differs from the declaration it names.
- OAI26RHE: 14 printed locators of the References line checked against the page breaks of the text: Theorem 3.24 p. 122, 3.4.18 p. 200, 3.4.24 p. 209, 3.4.30 p. 222, 3.4.31 p. 223, 3.4.34 p. 228, §3.5 p. 231, Definition 3.141 p. 288, Definition 3.144 p. 290, Definition 3.145 p. 291, 3.9.2.5 p. 293, 3.9.2.6 p. 295, 3.9.2.7 p. 297, 3.9.2.8 p. 300 (OAI26RHE lines 6194, 10224, 10711, 11361, 11406, 11707, 11837, 14721, 14825, 14838, 14955, 15064, 15172, 15282). All agree.
- Pinned names, all resolving (Mathlib 9a422c5, Tau Ceti f98bd9c): `Chebyshev.theta`, `Chebyshev.tendsto_theta_div_atTop`, `Ultrafilter.of`, `zorn_le_nonempty₀`, `orderOf_dvd_card`, `lebesgue_number_lemma_of_metric`, `AddSubgroup.relIndex_mul_relIndex`, `ZSpan.fundamentalDomain`, `ZSpan.volume_fundamentalDomain`, `ZSpan.isAddFundamentalDomain`, `ZLattice.covolume_eq_measure_fundamentalDomain`, `NumberField.mixedEmbedding.covolume_integerLattice`, `InnerProductSpace.volume_ball`, `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant`, `Convex.addHaar_frontier`, `integral_rpow_mul_exp_neg_mul_rpow`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, `ProbabilityTheory.stdGaussian`, `TauCeti.simultaneous_dirichlet`, `TauCeti.Probability.hasLaw_multivariateT_of_gaussian_chiSquared`, `TauCeti.Probability.multivariateTMeasure_eq_withDensity` (22 names).
- Supplier sections, each opened and matching the use: PressureLawsAndTaggedPackets §§1.1, 1.2, 1.5–1.11, 2.1–2.8, 2.11, 2.12 and 5.8 (at the head of the pull request that adds it); PressureLawsAndTaggedPacketsPartII 1.2, 1.3, 1.13 and PressureLawsAndTaggedPacketsPartIII 1.1(c), 1.2, 1.3(c), 3.6(a), 3.6(b), 3.7, 3.8, 4.9(a), (c), (d) (at the current heads of their designs on the board); MetricUltraproductsOfNormedRings §4.3; ArithmeticTensorProductFormula §§1.1 and 1.2(c); ArithmeticTensorProductFormulaPartII §1.4(g); and on main DiophantineApproximationAndTranscendence §0.4, AnalyticNumberTheoryPartI §0.8, StandardDistributions §§10.4 and 11.1, LowRankRandomizedAndTensorApproximation §3.1, IdelicReciprocityCountsAndCyclotomicClassGroups §1.1, SieveMethodsAndPrimePatterns §0.11a, and the four comparisons (ExplicitPrimeCounting Layer 7, ConvexAnalysisAndDuality §1.4, GeometryOfNumbersAndQuadraticArithmetic §4.1, SpectralPointsOfPlacedTensors §8.1).
- The two planned additions are declared in `design/plan.json` (`tiling-counts` for 4.8a, `width-increment-cone` for 5.10e), are stated in full under Exact supplier contracts, are true by my own proof (table rows 4.8(a) and 5.10(e)), and are not already present: SieveMethodsAndPrimePatterns Layer 0 ends at §0.11a with counts by successive minima and no count by a tiling, and LowRankRandomizedAndTensorApproximation Layer 3 ends at §3.5 with no limit of widths along a cone.
- Dependency check, output: `candidate: PressureLawsAndTaggedPacketsPartIV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)` and `depcheck: 91 roadmaps, 379 edges, 0 problem(s)`. No upward citation and no cycle among the edges it reads; it does not read the two unsigned suppliers (R01).
- Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (7656 at 4300cfd); ArithmeticTensorProductFormula (7719 at f8019b2); MetricUltraproductsOfNormedRings (7675 at 7fcc237); ArithmeticTensorProductFormulaPartII (7877 at 06f62f9)` and `sections: 0 finding(s)`.
- Downstream use: 2.12(b) (pressure laws), 4 clauses: K Galois over ℚ → hypothesis of the consumer; costs C over (S, K) → PressureLawsAndTaggedPacketsPartII 1.3; Arenas for C → PressureLawsAndTaggedPacketsPartIII 1.3(c) for scenes with modular prices (PartII 1.13); WAPI → discharged by PartIII 4.9(d).
- Downstream use: 3.6(c) (harvest), 4 clauses: K Galois → hypothesis; Laws → 2.12(b); prism statement → PressureLawsAndTaggedPacketsPartIII 3.8; prime number theorem → Mathlib `Chebyshev.tendsto_theta_div_atTop`.
- Downstream use: 3.7(b) (rebates), 3 clauses: flow laws → 2.3(a); Probing → 2.3(b); prism statement → PressureLawsAndTaggedPacketsPartIII 3.8.
- Downstream use: 4.9(b) (Gaussian coupons), 2 clauses: Sensors → 2.3(d); a place with residues in ℤ/p → PressureLawsAndTaggedPacketsPartIII 3.6(b).
- Downstream use: PressureLawsAndTaggedPackets §5.8 through 4.12 (Destruction), 4 clauses: WAPI → PressureLawsAndTaggedPacketsPartIII 4.9(d); Laws → 2.12; Harvest → 3.6(c); Rebates → 3.7(b).
- Downstream use: 5.11(b) (fresh sector desks), 4 clauses: costs C → PressureLawsAndTaggedPacketsPartII 1.3; chart and sector → PressureLawsAndTaggedPackets §1.1 and 5.10; kit with an estate → 2.2(c) given Arenas (PartIII 1.3(c)); WAPI → PartIII 4.9(d).
- Every clause above has a provider, so no headline is conditional on something nobody supplies; the providers in Parts II and III are sections of designs that are themselves not yet accepted. The design has no Suggested.lean, and this review does not elaborate statements; nothing was compiled.
- Overlap check: read PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, SieveMethodsAndPrimePatterns, LowRankRandomizedAndTensorApproximation, StandardDistributions; the remaining roadmaps the overlap ranking lists (ArithmeticTensorProductFormulaPartVII and PartVIII, ArithmeticTensorPrices, QueueingNetworksAndReversibility) share vocabulary only at low score and were not opened; no pull request changes this roadmap and no section here has a second owner. The base roadmap states the interfaces (classes) and this one their instances; the far-point limit of ArithmeticTensorProductFormula §1.2(c) is cited as the case N = {e} of the addition, not restated; the t law is cited from StandardDistributions §11.1. The only restatements are those of C02.
- Filed text: 11 sections compared; departures: none. Recorded differences, all stated in the design: filed §2(b) is 2.12(a) (it needs 2.3, which needs the definitions of 2.2); the bounds on c in 5.10(b) have a complete route through (g) where the filed text had the library's; the filed pointer to MetricUltraproductsOfNormedRings is given as §4.3, where the compactness statement stands; added clauses 1.1(o), 2.2(o), 2.2(c), 2.12(b), 3.6(c), 3.7(b), 4.9(b), 5.10(g), 5.11(b) and section 4.12 strengthen and assemble and drop nothing. The filed text is that of board issue 40900.

Source independence: the definitions and statements are restated in the design's own words and notation against Lean declarations; I compared the wording of all 13 sections with the 48 library files opened and with the manuscript passages at the 14 locators above and found no copied passage, no copied list of contents and no fenced quotation. The larger share of locators is to OAI26lib.

Research link: the sections are the instances of the pressure-law interfaces of the pressure chapter of OAI26RHE (its 3.4.18–3.4.34, §3.5 and §3.9), which that manuscript and its library use toward the Riemann hypothesis for L-functions of elliptic curves over ℚ; the classical inputs are the prime number theorem, simultaneous Dirichlet approximation and the multivariate t law.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and notions are those of the OpenAI mathematics collection's library at a fixed commit. Other tests: the sources are machine-written and unrefereed, with no textbook treatment of reels, kits or estates; the general parts (4.8, 5.10) would pass alone.

## Not verifiable

- The internal steps of the T2 routes (2.2(c), 2.3, 3.6(a)–(b), 3.7(a), 4.9(a), 5.11(a)) through the library's intermediate objects: I checked that the named declarations exist with the stated hypotheses and conclusions, not their proofs, and the library was not built. DeskTheory/Soil.lean was not opened.
- Whether PressureLawsAndTaggedPacketsPartII and PartIII keep the cited numbers after the repairs their own reviews asked for.
- The citations that the planned consumers (Parts V to XII and the seven other families of Downstream consumers) are said to make: there is no text of theirs to read.

## Source issues

- none

## For the human reviewers

- Placement: this roadmap needs PressureLawsAndTaggedPacketsPartII and PartIII, which are designs under repair with no folder on main and no open pull request. It should enter the merge order after Part III (R01).
- Scope rests on decision 1 alone: both sources are machine-written and unrefereed, and all T2 routes defer to the collection's Lean library, which nobody here has built.
- PressureLawsAndTaggedPackets still says the instances proved here are "the subject of the planned PressureLawsAndTaggedPacketsPartII" and that the library gives no instance of WAPI; that pointer is stale and belongs to the base roadmap's author.
- The library's licence is Apache-2.0; the design restates and copies no code, which I confirmed on the files opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ee1f66d0bbfa99392ae01488d536c6e438fc0f20", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
