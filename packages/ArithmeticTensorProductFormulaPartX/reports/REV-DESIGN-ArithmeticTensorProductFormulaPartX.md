<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43492#issuecomment-7984475590 -->
Review (claude) of dc7017d

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources, one too close (R01), eight independent; largest share OAI26lib, 29 of the 31 Locators lines; contents compared with OAI26lib (its folders Modular, ModGeo, Scene, Star/Base, Hub, Grove, Growth, Capacity, Screen, Twist, Clone) and with Section 3.3 of OAI26RHE (subsections 3.3.1–3.3.8): independent, the layers group several folders each and Layer 3 interleaves Growth, Capacity, Screen and Clone as its dependencies ask.

**Research link:** 4.2 is the scene hypothesis of the OpenAI Math Release (2026) formal assemblies for the zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Tate–Shafarevich groups; 1.2 is the placed form of ATG Definition 5.1. Rests on the README Summary, OAI26lib St/Main.lean and ATG p. 12.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed; `comparison_iff`, `Rich.step`, `prices` read at commit 25d68c0). Field: mathematics (tensor comparison, metric geometry). No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The report of the manuscript's Definition 3.41 and Theorem 3.43 in 4.4(a) follows the manuscript's own sentences clause by clause

   A roadmap is published under the project's licence, so its sentences must be its own even where it reports what a source states. In 4.4(a) (line 715) the two sentences on Definition 3.41 and Theorem 3.43 keep the source's clauses in the source's order with words exchanged. Against OAI26RHE line 8011 (Definition 3.41, p. 156) the README shares the run "choosing two rays in each of finitely many factors" (9 consecutive words) and then "gives a Euclidean apartment"; against OAI26RHE line 8024 (Theorem 3.43, p. 156) it shares "of at most countably many finite stars" (7 words), "laws of local functionals of" (5) and "jointly convex along simultaneous geodesics" (5), and its last clause lists the four properties of Section 3.2.1.1 in the source's order with the source's verb. The filed text (§13(a), board issue 40876) was further from the manuscript than the design is.

   The smallest change is to say the same facts in the roadmap's own objects, which also makes the comparison with 4.2 easier to read. For instance: "(a) OAI26RHE Definition 3.41 (p. 156) works with the star of 3.1 on any finite ρ with at least two elements, with the finite-support ℓ² product of such stars (the space of 3.2 with these stars in place of T), and takes as apartments the images of the charts of 3.2. For such a product with at most countably many factors, its Theorem 3.43 (p. 156) asserts: (1) there is one functional on the whole product with the laws that its Theorem 3.27 gives on a Euclidean space; (2) its pair distance is the product distance D; (3) on each apartment its widths are Gaussian widths, and it is convex when all sites move along geodesics at once; (4) the four properties of its Section 3.2.1.1 (homogeneity, the value on scalars, domination, the product formula) persist." I checked this wording against lines 8011–8029: no run of more than four words is shared, and nothing the thirteen differences below it rely on is lost.

**Summary.** The design is mathematically sound as far as I could compute and read: every sampled statement agrees with the library's declaration at its locator, every supplier section cited exists and states what is used, and the three planned additions to CATZeroSpaces are general, correctly placed and stated nowhere else. One finding blocks: the paragraph of 4.4 that reports the manuscript's Definition 3.41 and Theorem 3.43 follows the manuscript clause by clause, with runs of nine and seven consecutive words shared. There are three small corrections and three format notes, none blocking. This lane does not elaborate Lean, and a design has no Lean file.

## C01 — The proof of the manuscript's Theorem 3.43 ends on p. 172; it does not start there

4.4(a) (line 715), the Locators line of 4.4 (line 736) and the manifest entry for OAI26RHE say "the proof from p. 172". A reader who opens p. 172 finds the last paragraph of the proof ("… proves Theorem 3.43", OAI26RHE line 8846) followed by the next subsection. The proof is the subsections 3.3.2 to 3.3.7, which begin on p. 157 (OAI26RHE line 8041) and end on p. 172. Write "proof on pp. 157–172" in the three places.

## C02 — Two routes use something their *Needs:* lines do not list

In step 2 of the route of 1.6 (line 167) the case W(S) = 0 is settled "by the entry bound", which no cited section is named for. The fact used is ArithmeticTensorPrices §9.3(a) read through ArithmeticTensorProductFormulaPartII §3.2(b): a price for the trivial absolute value has 0 ≤ P ≤ W(S)·ln(rank) on nonzero tensors, so it vanishes when W(S) = 0. I opened §9.3(a) and it states this. Name it in the step and add ArithmeticTensorPrices §9.3 to the *Needs:* line and the Dependencies paragraph of 1.6.

The route of 4.2 (line 676) takes "richness at E = ℝ", the definition of 3.4, and its *Needs:* line (line 678) lists 3.12 but not 3.4. No scheduling changes, since 3.12 needs 3.4, but the line should list it.

## C03 — Two pointers of the filed text to ArithmeticTensorProductFormulaPartIII are not carried, and the report's table does not say so

The filed text (§6, board issue 40876) cites the pull-back of dual-test prices as "Part III §2(i), route"; step 1 of the route of 2.6 (line 319) cites PlanarPricesInPositiveCharacteristic §1.2 alone. I do not count this as a departure: the route of ArithmeticTensorProductFormulaPartIII §2.1(i) is exactly that citation (I opened it: "By PlanarPricesInPositiveCharacteristic §1.2 (API "Pull-backs and multiples", with c = 1)"), the statement of §2.1(i) covers only distance-preserving maps, and 2.6 needs arbitrary maps of sites, so the design cites the section that states what is used. The row of the design report for §6 should record it, and a clause in step 1 ("as in the route of ArithmeticTensorProductFormulaPartIII §2.1(i)") would keep the filed pointer.

The filed text (§3, route step (1)) also describes the monoid of objects "as in the route of Part III §10", and lists Part III §10 under what is owned elsewhere. Step 1 of the route of 1.6 (line 166) names ArithmeticTensorPricesPartII §8.4 only, and the Scope list for ArithmeticTensorProductFormulaPartIII (line 775) has §2.1 and §8.1 only. ArithmeticTensorProductFormulaPartIII §10.1, route step 2, is where the same monoid is used (I opened it). Add the pointer in prose in step 1, outside the *Needs:* line, and the row.

## N01 — Two phrases a reader of the published roadmap cannot resolve

"The numbers §1–§13 of its specification" in the Conventions (line 19) names a text the reader does not have; say what the numbers are (the numbering under which the other parts of the family cite this one). "The tree has" in 1.3 (line 102) means the roadmap repository; say so.

## N02 — The second clause of the tripods datum reads as if it had two objects

In 4.3 (line 693), "a frame G of Y (PressureLawsAndTaggedPackets §1.1), an apartment from a finite-dimensional E, and nonzero x, y ∈ E" reads as a frame and, separately, an apartment. A frame is an apartment there; "a frame G : E → Y of Y" says it.

## N03 — A suggested generality for 1.5(i)

The Check of 2.1 (line 237) uses the zero-width price on every set S, while 1.5(i) is stated for finite nonempty S. The route of 1.5(i) uses neither finiteness nor, for laws (1)–(4), nonemptiness, and law (5) only speaks of nonempty finite sets of sites; 1.5(i) could say "for every set S, and it respects ⪯ when S is finite and nonempty".

## Verified sound

**Source locators (the seeded sample and the headline theorems), each read in the library file at commit 25d68c0 or in the manuscript.**

- 1.2: OAI26lib RC/Modular/Comparison.lean, `Comparison` (extraction line 65): for every c > 0 some k, eventually in n, approximation at (c·n, k·n, n/c) with natural-number division; `Pure` uses a pointwise `finprod` over all sites, `Mixture` a finite index type of cardinality at most 2^r (the empty sum included), `Error` is |e − 2^b·z| ≤ 2^(−b). Agrees with 1.1 and 1.2. ATG Definition 5.1 and Lemma 5.2 are on p. 12 (ATG lines 577, 587) and say what 1.2 reports.
- 1.5: RC/MNP.lean `Respects` (line 20), for finite index types; RC/Modular/Normalization.lean `exists_price` (line 51), `[Finite S] [Nonempty S]`. Agrees.
- 2.2: RC/ModGeo/Basic.lean `laws`, `cat`, `real_pair`, `pull`, `scale`, `Extends`, `Extends.trans`, `Extends.pull` (lines 70–121); RC/PriceGeometry/Interface.lean `Geometry` (line 24). Agrees.
- 2.3: `Converges`, `compact` (line 142, the bound "for all a, b some C, eventually along u"), `closed_d`, `closed_distances` (line 183, `[Fintype S]`), `Distances.pull`, `Distances.smul`. Agrees with (iv) and (v).
- 2.4: RC/Scene.lean `Scene` (line 23; the five fields are the five axioms of 2.4), `Site`, `core`, `shift`, `site`, `Step` (line 149), `Mix` (line 168), `Step.horiz`, `Mix.horiz`. Agrees.
- 2.5: RC/Scene/Prices.lean `ModularPrices` (line 16): for every finite set of sites a table in `Modular.Distances` equal to r on every step. Agrees.
- 2.8: St/Base/Euclidean.lean `euclidean` (line 19), finite-dimensional E, through `HeckeWeil.Flats.api` (Flats/Proof.lean line 25) and the class `API` (Flats/Spec.lean line 15). Agrees.
- 3.3: St/Scene.lean `scene` (line 116); St/Main.lean `step`, the implication only, as the README says. Example 3.42 is on p. 156 (OAI26RHE line 8016) and is the three tips.
- 3.4: St/Growth/Fire.lean `Rich`, `Flats` (the chart from an inner product space of any dimension, with g 0 = o), `Rich.ahead`, `Rich.sub`, `Flats.mul`; Growth/Step.lean `flats_tripod` (line 23). Agrees.
- 3.6: St/Screen/Cube.lean `corners`, `gain`, `amplification` (line 190). The library's hypothesis is for every real r; the README asks it for c > 0 only, which is weaker, and the route written in 3.6 uses c > 0 only (recomputed below).
- 3.7: St/Screen/Test.lean `Pillar` (line 28), `test` (line 161); St/Capacity/Dual.lean `dual`, `screen`. Hypotheses |I| ≤ ρ^(|ι|+1), heights in (0, A], D + ρA < d(t, g(0)) agree.
- 3.8: Fire.lean `Rich.fire`: 0 < d(z, w_i) ≤ A, D + A < d(t, z), one price for every N. Agrees.
- 3.10: St/Growth/Rigid.lean `rigid`: k continuous, both closed half-spaces, one pair with strict signs. Agrees.
- 3.11: Growth/Step.lean `Rich.step` (line 174), with `cut`, `fold`, `unfold_dist`, `ready`, `fill`, `grow`. Agrees.
- 4.2: St/Main.lean `growAxes`, `prices`, `star_done`; St/Spec.lean `Goal`, `tip`, `tripodsOn`, `tripods`. The proof of `prices` is the route of 4.2. Agrees.
- 1.6 (headline): RC/Modular/Criterion.lean `comparison_iff` (line 114), `[Finite S] [Nonempty S]`, quantified over every width and every respecting price. Agrees.
- 4.4: Definition 3.41, Theorem 3.43 (p. 156), Definition 3.44 (p. 157), Definition 3.45 (p. 158), Definitions 3.46–3.48 (p. 166) are where the README puts them; the page of the proof is C01.

**Adversarial table (values computed for this review).**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 heights | 3/4; 5; sum of heights k, k′ | 4·3/4 = 3, 2·3/4 = 3/2; 5 > 4, 5 ≤ 8; with K = max: abs ≤ 2^(K+1), 2^(K+1)(x+y) ∈ ℤ | Checks and API true | none |
| 1.1 closeness | e = 1.5·2^(−b), b ≥ 1 and b = 0 | z = 0: 1.5·2^(−b) > 2^(−b); z ≠ 0: ≥ 2^b − 1.5·2^(−b) > 2^(−b) iff 4^b > 2.5; at b = 0, z = 1 gives 0.5 ≤ 1 | Check true, and "b ≥ 1" is needed | none |
| 1.1 `finprod` form | infinitely many constant factors c_s ≠ 1 off the support; finitely many | off the support (at most log₂ of the index set sites carry data) each factor is a constant, so the set of sites with factor ≠ 1 is the same at every argument: infinite gives the kernel 1, finite gives a finite product | the two classes agree, pointwise or kernel-valued | none |
| 1.2 Remark | c = 3; ε = 0.3, c = 2 | ε < 1/3: εn ≤ ⌊n/3⌋ once n ≥ 1/(1/3 − ε); c′ = max(2, 4) = 4: ⌊n/4⌋ ≤ 0.3n, 4n-close implies 2n-close | both directions | none |
| 1.2 entry 1 against 0 | n ≥ 1, c = 1 | z = 0: 1 > 2^(−n); z ≠ 0: ≥ 2^n − 1 ≥ 1 | fails as claimed | none |
| 1.3(iii), S = ∅ | scalars 3 and 1 on no site | mixture = integer m ≤ 2^⌊n/c⌋; c = 2 needs m ≡ 3^n mod 4^n, so m = 3^n > 2^(n/2): 3 ⋠ 1 on ∅, while after transport to a point 3 ⪯ 1 | (iii) is one-directional, as stated; transport is needed in 2.6 step 3 | none |
| 1.4(vii) | t′(x) = t(x)/t(x₀)·d^m(x) | x ≠ x₀ differs at m ≥ 1 sites (separation), so d clears the denominator; inverse kernel is local since d ≠ 0 | holds | none |
| 1.5(i) | laws at W = 0 | block family on nonempty s: disjoint supports, sum nonzero iff a member is, soft₀ = max; law (3) at c = 0 gives −∞ | a price; also on infinite S | N03 |
| 1.6(ii) | one site; t = 0 | left: t = 0 or u ≠ 0; right: every price is 0 at nonzero tensors, and the price of 1.5(i) separates u = 0 | both sides agree | none |
| 1.6 route step 2 | W(S) = 0; W(S) > 0 | P(u) ≤ ln 2 − W(S)·ln 2 < ln 2; at W(S) = 0, P = 0 on nonzero tensors (ArithmeticTensorPrices §9.3(a)) | holds | C02 |
| 1.7(a), (b) | zero tensors; I₂ against ⟨1⟩ | H(0) = 0 ≤ H(Y) since ⟨1⟩ restricts from Y; flattening rank log₂ 2 = 1 > 0 | modular price in the sense of §4.2 (nonzero 0/1 tensors); (b) follows from 1.6 | none |
| 2.2(ii) | ℓ∞: a = (0,0), b = (2,0), m = (1,1), z = (1,−1) | d(a,m) = d(m,b) = 1; 4 ≤ 1/2 + 1/2 − 1 = 0 false | excluded | none |
| 2.2(iii) multiples | r·P at trivial v | ArithmeticTensorProductFormulaPartII §4.1(a) gives a price for v^r, and v^r = v for the trivial v | holds | none |
| 2.4(i) | s, t ≥ 0, y = a(v) | s·(t·a(v)) = a(stv); t·a(0) = a(0) = 0 | holds | none |
| 2.5 Check | ℝ², apartments c·ι, c ∈ {1, 2} | axioms of a scene hold (closure under isometric embeddings, cover by ι(1) = y/‖y‖); steps r = 1 and r = 1/2 between (0,0) and (0,e) | no modular prices | none |
| 3.1 | line_(δ,δ′)(−τ) against line_(δ′,δ)(τ), τ > 0, = 0, < 0 | ray_δ′(τ); origin; ray_δ(−τ) on both sides | API true | none |
| 3.2 Check | tips on axes 0, 1 | gap = 1 + 1 = 2 = ‖(1,0) − (0,1)‖² | holds | none |
| 3.3 Checks | three tips; I = ∅ | ⟨v_r, v_s⟩ = (1 + 1 − 4)/2 = −1 for three unit vectors forces v₂ = −v₁ = v₀ and v₂ = −v₀; gap(a(1), a(0)) = 0 ≠ 1 | true | none |
| 3.4 Check | tripod, o = (1,1), points (1,2), (1,0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints at distance 1 from o towards the origin, so equal, against ‖v/2 − w/2‖ = 1 | no chart through (1,1) | none |
| 3.5 Hit | D < 0; b = 0; width 0 | a = 0, a vector at the one site t costs 0: 0 + bD·ln 2 < 0, so Hit holds for D < 0; b = 0 never hits (cv(v) is a restriction of λ_a); at width 0, 0 + bD·ln 2 < 0 fails for D ≥ 0 | (iv) is not contradicted at D < 0; Check true with "D ≥ 0" | none |
| 3.5(v) | s ⊆ u nonempty | from §7.1 at A = u, B = s ∪ v: W(u ∪ v) + W(A ∩ B) ≤ W(u) + W(s ∪ v), W(s) ≤ W(A ∩ B); then one f(i) at a time | displayed form and its consequence follow | none |
| 3.6 | n = 0; n = 1, D = 1.9, a = (1, 1); bound on M | √(2π)·E ξ⁺ = 1 so gain(c, a) = a; 1.9 ≤ 2 and 3.61 > 2; c^n·gain(c,1) ≤ √(2π)·(2/π)^(n/2)·E[(ξ⁺)^(n+1)]/n! | statement and both Checks true; hypothesis at c > 0 suffices | none |
| 3.7(iii) | ι = ∅, one apex; step 5 | d(w, z) = 0 and d(g(0), w) = a ≤ ρA; d(g(0), z)² ≤ D′² − ρ²r² ≤ ρ²(r² + A²) − ρ²r² | holds | none |
| 3.8 | pillar from a chart through z = g_i(u), w_i = g_i(u′) | h(x, τ) = (g_i(u + τ(u′ − u)), x): distances² = ‖x − y‖² + (τ − σ)²·d(z, w_i)² | pillar of height d(z, w_i) ∈ (0, A] | none |
| 3.9 | a on the wall; b on the wall | all legs at one site (after moving a leg at cost 0): both sides 0, so Hit needs bD·ln 2 < 0, false for 0 ≤ D < 1 | readiness fails exactly where the conclusion (0 and 2 at one together pair) would be contradictory | none |
| 3.11 step 2 | z = (o, −H), w_i = (p_i, −r_i) | d(z, w_i) ≤ H + d(o, p_i)²/(2(H − r_i)); d(t, z) = 1 + H | D + A < d(t, z) for large H when D < 1 | none |
| 4.1 Check | star on four rays | each factor sees all rays at one speed v_i, Σ v_i² = 1; ℝ has 2 directions at a point, T at most 3 | no distance-preserving map | none |
| Addition §5.3 | route; ℓ¹ Check; CAT(0) case | (1 − t)·‖x − b‖² ≤ (1 − t)·d(f(x), f(b))²; pieces isometric (σ − τ across −1), d((1,0),(0,1)) = 2, d((2,0),(2,1)) = 1 against 5; t(1 − t)D²(t + (1 − t) − 1) = 0 | true; both hypotheses needed | none |
| Addition §6.4 | one ray; four rays at radius 1 | [0, ∞) has no isometric ℝ; pairing sums 2 + 2 = 4 three times | true | none |
| Addition §6.5 | J = ∅; ℝ over ℕ | one point; finitely supported sequences are not complete, and the predicate does not ask completeness | true | none |

**Library declarations opened at the pin.** Mathlib: `isClosed_iff_ultrafilter` (Topology/Ultrafilter.lean), `WithLp.prod_dist_eq_add` (Analysis/Normed/Lp/ProdLp.lean), `PiLp.dist_eq_sum` (Analysis/Normed/Lp/PiLp.lean), `stdOrthonormalBasis` (Analysis/InnerProductSpace/PiL2.lean), `ProbabilityTheory.stdGaussian` (Probability/Distributions/Gaussian/Multivariate.lean), `intermediate_value_Icc` (Topology/Order/IntermediateValue.lean), `Metric.gromovProduct` (Topology/MetricSpace/GromovProduct.lean). Tau Ceti: `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le` (Topology/MetricSpace/CATZero.lean; the inequality is at the fraction t from x, as §5.3 uses it), `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment` (Topology/MetricSpace/Length.lean). The pinned Tau Ceti has no real trees, no wedge, no product of CAT(0) spaces and no tensor comparison; Mathlib has none of the targets.

**Cross-roadmap citations resolved (each section opened).** ArithmeticTensorProductFormula §1.1 (width with the factor √(2π), as 3.6 computes). ArithmeticTensorProductFormulaPartII §§3.1 (layouts of a finite set have support of at most log₂ of its size; pure kernels with a scalar), 3.2 (laws (1)–(5)), 3.3, 3.4, 3.5 (clauses (v), (vi)), 4.1, 4.2, 4.3, 4.4, 4.6 (CN with no hypothesis), 6.5, 9.1, 9.2 (finite-dimensional E). ArithmeticTensorProductFormulaPartIII §§2.1, 8.1. ArithmeticTensorPrices §§3.1, 4.1, 4.2, 9.2, 9.3. ArithmeticTensorPricesPartII §§1.1, 5.1, 5.2 (its "Not claimed" paragraph is what 1.7 answers), 8.4. SpectralPointsOfPlacedTensors §§7.1–7.3. PlanarPricesInPositiveCharacteristic §1.2 (the API on pull-backs). PressureLawsAndTaggedPackets §1.1 (a frame is an apartment). CATZeroSpaces §§1.1, 6.1 with its ℓ¹ Check, the remark of Layer 1 Examples on the four-point condition; Layers 5 and 6 end at 5.2 and 6.3, and the README names no 5.3, 6.4 or 6.5. ContinuumRandomTrees §§1.1, 1.3; it cites CATZeroSpaces on no *Needs:* line, so §6.4 creates no cycle. AsymptoticSpectra §1.2, CATZeroSpacesPartII §3.4 and ContinuousRankLatticesAndFiltrationsPartII §6.1(a) are cited for comparison only and say what is reported. ArithmeticTensorProductFormulaPartIX §2.2, clause (c): read in its accepted design and in its package on the board; the clause is there with the statement 2.8 uses.

**Planned additions.** Each of the three is general (pseudometric spaces with the CN inequality; any nonempty index set; any pointed pseudometric spaces), belongs to the layer its entry names in a roadmap on main, is stated by no roadmap, Mathlib or Tau Ceti (searched by object on main and at the open heads), is listed under CATZeroSpaces in the supplier contracts as a section the package adds, and expects a free id. Their routes were recomputed (table).

**Duplication and ownership.** Searched on main and at the open heads for the comparison of placed tensors, modular prices of scenes, the star scene, wedges of rays, finite-support ℓ² products and rigidity across half-spaces: no other owner. Ownership against the open pull requests was checked through the search of their heads.

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic (open) and ArithmeticTensorPrices (main), in the sections cited and their scope; ⪯₂ and its modular prices: ArithmeticTensorPrices §§4.1–4.2 (cited); dual-test prices and their pull-backs: ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.2 (cited); flats: ArithmeticTensorProductFormulaPartIII §2.1 (cited); the duality on 0/1 tensors against modular prices: this roadmap, 1.7 (ArithmeticTensorPricesPartII §5.2 lists it as not claimed); finite ℓ² products of CAT(0) spaces: CATZeroSpaces once §6.5 is added, with ContinuousRankLatticesAndFiltrationsPartII §6.1(a), an open roadmap, to cite it then.

**Dependency check.**

```
candidate: ArithmeticTensorProductFormulaPartX is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 90 roadmaps, 376 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The copy of the merge order this was run against does not list ArithmeticTensorProductFormulaPartIX; the board's merge order on its main branch does, after ArithmeticTensorProductFormulaPartVIII and before ZerosOfEllipticLFunctions, so this roadmap belongs right after it.

**Section check.**

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartX/README.md:359: ArithmeticTensorProductFormulaPartIX §2.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 1 finding(s) against 5a7612011ad7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The one UNRESOLVED line is discussed under "Not verifiable".

**Completeness and organisation.** Every section has a statement with its hypotheses, a locator (1.7 says it has none and is derived here), a status and a *Needs:* line; every layer ends with Examples and Dependencies. Every cross-roadmap citation on a *Needs:* line or in a Dependencies paragraph carries the roadmap's full name and a sign. The four layers are named by their mathematics, and their order is forced: 2.1 needs 1.3 and 1.5, 3.4 needs 2.8, 4.1 and 4.2 need 3.12. No Check I evaluated is false or passes for every candidate.

**Headline theorems.** Duality (1.6(ii)), products of lines and tripods (4.1), the star scene (4.2); the Summary states each with the hypotheses of its section. A design has no Lean file; the Conventions say which statements the Lean file will carry. Padding: not applicable at this stage.

Downstream use: "the star scene has modular prices" (4.2(a), the hypothesis the consumers take), 7 clauses: scene → PressureLawsAndTaggedPackets §1.1; the star scene → 3.3 (groves 3.2, tripod 3.1); sites and Step → 2.4; "for every finite set s of sites, some table" → 2.5; modular table → 2.1(b); price at a width for the trivial absolute value → ArithmeticTensorProductFormulaPartII §3.2; respects ⪯ → 1.5(a) with 1.2 and 1.1.

Downstream use: the tripods datum on seven axes (4.3(b)), 4 clauses: frame and apartment → PressureLawsAndTaggedPackets §1.1; the points tip_i(r) → 3.2; the line through two tips → 3.2(ii) with 3.1; the two-axis apartment with x = (1,0), y = (0,1) → 3.2(ii).

Downstream use: the duality 1.6(ii), 4 clauses: tensors on layouts → ArithmeticTensorProductFormulaPartII §3.1; ⪯ → 1.2; price at W → ArithmeticTensorProductFormulaPartII §3.2; respecting → 1.5(a).

**Copyright, licences and scope.**

Source independence: 9 passages compared with 3 sources, one too close (R01), eight independent; largest share OAI26lib, 29 of the 31 Locators lines; contents compared with OAI26lib (its folders Modular, ModGeo, Scene, Star/Base, Hub, Grove, Growth, Capacity, Screen, Twist, Clone) and with Section 3.3 of OAI26RHE (subsections 3.3.1–3.3.8): independent, the layers group several folders each and Layer 3 interleaves Growth, Capacity, Screen and Clone as its dependencies ask.

Research link: 4.2 is the scene hypothesis of the OpenAI Math Release (2026) formal assemblies for the zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Tate–Shafarevich groups; 1.2 is the placed form of ATG Definition 5.1. Rests on the README Summary, OAI26lib St/Main.lean and ATG p. 12.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed; `comparison_iff`, `Rich.step`, `prices` read at commit 25d68c0). Field: mathematics (tensor comparison, metric geometry). No cited author is the pull request's author.

Filed text: 13 sections compared, with the scope, notation and "Why it matters" paragraphs; departures: none (two pointers not carried are C03; the additions beyond the filed text, 1.7 as a section, 2.7, 3.6, 4.1, 4.2(a′), 4.3(b′) and the Checks, were reviewed like the rest and each filed clause stays a target beside its general form).

## Not verifiable

- The library files cited at their declarations that I did not open: RC/Modular/Cost.lean, Approx.lean, Additivity.lean, Padding.lean, Rates.lean, RC/Fan/Trim.lean, St/Power, St/Capacity/Cone.lean and Contract.lean, St/Screen/Chart.lean and Margin.lean, St/Twist other than Cut.lean, St/Clone, RC/ModGeo/Detector.lean. The outlines of 1.4, 1.6 step 1, 2.6 step 4, 3.5(iv) and 3.9 step 1 are therefore checked for consistency with their statements and with each other, not against the proofs.
- Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- ArithmeticTensorProductFormulaPartIX is not a pull request, so its §2.2 was read on the board only.

Automatic checks set aside as false positives: the UNRESOLVED line of the section check for ArithmeticTensorProductFormulaPartIX §2.2 (that roadmap is a package on the board with an accepted design, listed in the board's merge order, and its §2.2(c) states what 2.8 uses; the citation has the right form and cannot resolve before that roadmap is submitted); the three leads that CATZeroSpaces has no §5.3, §6.4, §6.5 (planned additions).

## Source issues

- none

## For the human reviewers

- Supplier not yet submitted: 2.8 (line 359) cites ArithmeticTensorProductFormulaPartIX §2.2, a board package with no pull request; the section check keeps one UNRESOLVED line until it is submitted, whatever the README says.
- Overlap: the planned CATZeroSpaces §6.5 and ContinuousRankLatticesAndFiltrationsPartII §6.1(a) (open) both state that finite ℓ² products of CAT(0) spaces are CAT(0); the design says so in its Scope (line 770).
- Licence: all three sources are in the repository openai/math (Apache-2.0 as the manifest records), machine-written and unrefereed; the manifest classes them `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dc7017df4a98f4054445fd2920f278889a17a755", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
