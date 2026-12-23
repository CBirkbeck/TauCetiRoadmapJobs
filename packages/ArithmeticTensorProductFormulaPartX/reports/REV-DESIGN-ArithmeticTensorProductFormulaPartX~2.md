<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43492#issuecomment-7995399551 -->
Review (claude) of aa41bd5

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (4.4(a), the Checks of 3.3 and 4.2, 1.2 against ATG Definition 5.1 and Lemma 5.2, the statements of 1.4, 2.1, 2.4, 3.1, 3.2, 3.4 and 3.11 against the library's declarations and docstrings, and the whole README mechanically), none shared beyond the eight-word heading of N01; largest share OAI26lib, 29 of the 31 Locators lines; contents compared with OAI26lib (its folders Modular, ModGeo, Scene, Star/Base, Hub, Grove, Growth, Capacity, Screen, Twist, Clone) and with Sections 3.3.1–3.3.8 of OAI26RHE: independent, each layer groups several folders and Layer 3 interleaves them as its dependency lines ask.

**Research link:** 4.2 is the scene hypothesis of the OpenAI Math Release (2026) formal assemblies for the zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Tate–Shafarevich groups; 1.2 is the placed form of ATG Definition 5.1. Rests on the README Summary, OAI26lib St/Main.lean and ATG p. 12.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed; `comparison_iff`, `Rich.step`, `prices` read at commit 25d68c0). Field: mathematics (tensor comparison, metric geometry). No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the first round is repaired, its three small corrections and three format notes are applied, and nothing I computed or read this round makes a stated result false, unsupported or unowned. The fifteen sampled sections agree with the library's declarations at their locators, every supplier section cited exists and states what is used, and the three planned additions to CATZeroSpaces remain general, correctly placed and stated nowhere else. There are two small corrections and three format notes, none blocking. This lane does not elaborate Lean, and a design has no Lean file.

## C01 — The supplier contract for ArithmeticTensorPrices §9.3 names clause (b) only, while 1.6 now uses clause (a)

Step 2 of the route of 1.6 (line 169) settles the case W(S) = 0 by the bound 0 ≤ P/ln 2 ≤ W(S)·log₂ of the tensor rank, cited as ArithmeticTensorPrices §9.3, clause (a). The entry under "From TauCetiRoadmap.ArithmeticTensorPrices" in the supplier contracts (line 828) still reads "§9.3, clause (b): the price system of a local price for the trivial absolute value and its shared-bit price", so a reader who checks what is assumed of that supplier does not find the bound. I opened §9.3 on main: clause (a) is the bound and clause (b) the price system, as cited. Add clause (a) to the entry ("§9.3, clauses (a) and (b): the bound 0 ≤ F ≤ W(S)·log₂ of the tensor rank, used in 1.6; the price system …").

## C02 — The last clause of 2.2(iii) is not the statement at the locator it carries

2.2(iii) (line 247) ends: if Q extends P along f, then for every b : S₀ → S it extends the pull-back P∘b along f∘b. This holds by unfolding: Q((f∘b)_*L, t) = Q(f_*(b_*L), t) = P(b_*L, t). The declaration named for it, Extends.pull in RC/ModGeo/Basic.lean, says something else: for a : U → T and b : S → U, if Q on T extends P along a∘b, then the pull-back Q∘a extends P along b. Both are true and both fit the filed phrase "extensions pull back" (§4(iii), board issue 40876), but the second is the one with content, since it produces an extension on the intermediate set U, and it is the one an implementer who follows the locator will find. Would you state the library's form (in place of, or beside, the present clause)? Its proof is the same identity (a∘b)_* = a_*∘b_*, so the route needs no change.

## N01 — One phrase of 4.4 is a heading of the manuscript word for word

Difference 8 of 4.4 (line 727) opens "A tensor on the vertices of a cube", which is the title of the manuscript's Section 3.3.5 (OAI26RHE line 8319, eight words). It names an object and is not a sentence, so I do not count it with the repaired passage; "a tensor placed at the corners of a cube" would remove the coincidence.

## N02 — The plan and the README differ on what 1.7 needs and where it is located

The plan lists ArithmeticTensorPricesPartII §5.2 among the prerequisites of 1.7 and gives it the locator RC/Modular/Criterion.lean (comparison_iff); the README's *Needs:* line of 1.7 (line 199) does not list §5.2 (it is compared in prose only) and its Locators line says "none in OAI26lib; written here". Make the two agree, in the README's sense.

## N03 — A suggested remark on 1.4(v)

The hypothesis of 1.4(v) that u is integral with an entry 1 serves the route but not the truth of the statement: for u ≠ 0, 1.4(vii) gives an integral u′ with an entry 1 and u ⪯ u′ ⪯ u, then (v) for u′ and 1.3(iv) give t + t′ ⪯ u′ ⊗ β ⪯ u ⊗ β; for u = 0, 1.4(vi) forces t = t′ = 0. A sentence saying so would spare a consumer the normalisation; the filed statement stays as it is.

## Verified sound

**The earlier round, remark by remark.**

- F01 (P2), the report of the manuscript's Definition 3.41 and Theorem 3.43 in 4.4(a): repaired. The passage now reads "works with the star of 3.1 on a finite set ρ of at least two directions and with the finite-support ℓ² product of such stars, the space of 3.2 with these stars in place of T", and reports the theorem as four numbered assertions in the roadmap's own objects. I put it beside OAI26RHE lines 8011–8015 and 8024–8029 again: the longest run shared with them is four words ("at most countably many"), the clause order differs, and each assertion is one the source makes (Theorem 3.27 at OAI26RHE lines 6342–6350 has one functional for the trivial valuation and, for each λ > 0 and each prime, a probability law on local functionals, as (1) says). The pattern in the rest of the text: I compared the whole README mechanically with the three source texts; the longest runs shared with the manuscript outside titles of works are the eight words of N01 and "the identity matrix with one leg at each" (a description the mathematics forces), and with ATG seven ordinary words ("is at most the sum of the"). The two Checks that shared a run with Example 3.42 now read "lie in no common apartment".
- C01, the pages of the proof: repaired in four places ("with the proof in its Sections 3.3.2–3.3.7, pp. 157–172"); Section 3.3.2 opens on the page headed 157 (OAI26RHE line 8041) and "proves Theorem 3.43" closes Section 3.3.7 on the page headed 172 (line 8846).
- C02, two routes using something their *Needs:* lines did not list: repaired. 1.6 step 2 now cites "the bound 0 ≤ P/ln 2 ≤ W(S)·log₂ of the tensor rank of ArithmeticTensorPrices §9.3, clause (a), read through ArithmeticTensorProductFormulaPartII §3.2(b)" and its *Needs:* line and Dependencies paragraph list both; 4.2 names 3.4 in its route and its *Needs:* line. The supplier contract entry did not follow (C01 above).
- C03, the two filed pointers to ArithmeticTensorProductFormulaPartIII: repaired. 2.6 step 1 has "as in the route of ArithmeticTensorProductFormulaPartIII §2.1(i), here along any map of sites", and 1.6 step 1 "the monoid used in step 2 of the route of ArithmeticTensorProductFormulaPartIII §10.1"; I opened both routes at that roadmap's open head and each is what the pointer says. Both stand in prose, outside the *Needs:* lines.
- N01, N02, N03: applied (the Conventions on clause labels, "The roadmap repository has", "a frame G : E → Y of Y …, that is an apartment", and the added clause 1.5(i′) with the filed 1.5(i) kept beside it).

**Source locators: the seeded sample, read in the library files at commit 25d68c0.**

- 1.4: RC/Modular/Additivity.lean, comparison_add (finite nonempty S, u integral with an entry 1, target M × the shared Boolean label); RC/Modular/Normalization.lean, Comparison.ne_zero and normalize (integral t′ with an entry 1, comparisons both ways); RC/Modular/Padding.lean, Comparison.of_blocks (t integral, u with an entry 1, approximation at (c·pn, k·pn, pn/c)) and Comparison.root_base. Agree with (v)–(viii).
- 1.5: RC/MNP.lean, Respects (finite index sets); Normalization.lean, exists_price (finite nonempty S). Agree with (a) and (i); (i′) has no declaration and is derived (table).
- 2.1: RC/Modular/Preserves.lean, Preserves (every finite I and f : I → S); RC/MNP.lean, Distances (finite S, d x y = W {x, y}); RC/ModGeo/Basic.lean, Preserves.respects, Respects.preserves (finite S, possibly empty), MPrice, distances_iff. Agree.
- 2.2: ModGeo/Basic.lean, MPrice.d, laws, cat (fraction t ∈ [0, 1] from a, the inequality of (ii)), real_pair, pull, scale, Extends, Extends.d, Extends.trans, Extends.pull. Agree, except the form of the last (C02).
- 2.3: Converges (values, distances, widths of nonempty sets), compact (for all a, b some C, eventually along the ultrafilter), closed_d, closed_distances, Distances.pull, Distances.smul. Agree.
- 2.4: RC/Scene.lean, Scene (the five fields), Site, core, shift, Apt.site, smul_core (t ≥ 0), smul_shift, mul_smul_site (s, t ≥ 0), Step, Step.nonneg, Step.refl, Step.symm, Step.horiz, Mix, Mix.refl, Mix.horiz. Agree.
- 2.5: RC/Scene/Prices.lean, ModularPrices. Agrees.
- 2.7: St/Base/Euclidean.lean, euclidean: the flat on ℝ^(dim E) is pulled back along the coordinates of `stdOrthonormalBasis` and then made a modular price, as the Locators line says.
- 3.1: St/Hub.lean, Hub, ray (clamped at 0), the scaling by ray(dir, t·radius), dist_eq, dist_zero, dist_ray, dist_ray_ne, line, line_neg, smul_line (a ≥ 0), isometry_line (r ≠ s), pair_line (nontrivial ρ), Tripod = Hub (Fin 3). Agree.
- 3.2: St/Grove.lean, Grove (finitely supported ℕ → Tripod), sqGap, chart, pair_chart (r_i ≠ s_i, both groves in the image), overlay, sqGap_overlay; St/Scene.lean, IsFlat (four fields), IsFlat.sub, IsFlat.reindex, IsFlat.prod (disjoint axis sets), flat_chart, flat_cover; St/Spec.lean, tip. Agree.
- 3.3: St/Scene.lean, scene; St/Main.lean, step (the implication only, as the README says).
- 3.4: St/Growth/Fire.lean, Rich, Flats (an inner product space of any dimension, g 0 = o), Rich.ahead, Rich.sub, flats_inner, Flats.mul; Growth/Step.lean, flats_tripod. Agree.
- 3.11: Growth/Step.lean, Rich.step with cut (left = direction 1, right = direction 2, root (o, 0)), fold (−radius on direction 0), unfold_dist, ready (tips 1, 2, 0), fill, grow. Agrees with the four steps.
- 3.12 and 4.1: St/Main.lean, growAxes (finite set of axes; P, o, e with Rich, Flats and the sum of squares), and prices, whose proof is the route of 4.2.
- Manuscript: Definition 3.41, Example 3.42 and Theorem 3.43 on p. 156, Definition 3.44 on p. 157, 3.45 on p. 158, 3.46–3.48 on p. 166 (OAI26RHE lines 8011–8029, 8045, 8136, 8533–8555); ATG Definition 5.1 and Lemma 5.2 on p. 12 (ATG lines 577, 587), which say what 1.2 reports. No locator was flagged as unverified by the author.

**Adversarial table (values computed for this review).** For 1.1, 1.2, 1.3, 3.5–3.9 and the three additions I rely on the rows of the first round, which carry computed values; I recomputed those marked "again".

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4(v) | t = e₀⊗e₀, t′ = e₁⊗e₁, u = ⟨1⟩ on two sites; u = 0; u not integral | sum = I₂, flattening rank 2 > 1, so I₂ ⋠ ⟨1⟩; u ⊗ β = Δ_{a,b}(2) = I₂; u = 0 forces t = t′ = 0; general u ≠ 0 through (vii) and 1.3(iv) | true; the label is needed, the hypothesis on u is not | N03 |
| 1.4(vi) | one site, t = 1, u = 0, c = 1 | \|1 − 2^n·z\| is 1 at z = 0 and at least 2^n − 1 otherwise, against 2^(−n) | holds | none |
| 1.4(vii) | t = (2, 4); t = (2/3, 0) at one site | t′ = (1, 2); divide by 2/3 to get (1, 0), integral with an entry 1 | holds | none |
| 1.4(viii) against 1.6 | one p ≥ 1 | prices add on products, so P(t^⊗p) = p·P(t) and P(t^⊗p) ≤ P(u^⊗p) iff P(t) ≤ P(u) | consistent with the duality | none |
| 1.5(i), (i′) | S = ∅; c = 0 in law (3); zero kernel in law (4); empty block family | only layouts of at most one element, law (5) has no nonempty s; ln 0 + 0 = −∞ = P(0); image 0 has −∞; empty maximum −∞ = P(0) | a price at width 0 on every S | none |
| 1.6 step 2 (changed) | W(S) = 0; W(S) = 1 | 0 ≤ P ≤ 0·log₂ R; P(β) = soft₁(0, 0) = ln 2, so P(u) = P(w) − ln 2 ≤ 0 < ln 2 | holds in both cases | C01 |
| 1.6(ii), headline | \|S\| = 1; t = 0 | both sides read "t = 0 or u ≠ 0"; −∞ ≤ anything | agree | none |
| 1.7(b) | converse direction | H(X) ≤ H(Y) for all modular prices gives P(X) ≤ P(Y) for all respecting P by (a), X, Y being nonzero | follows from 1.6(ii) | none |
| 2.1 Check (changed) | I = ∅, scalars 2 and 0 | after transport to a point, 1.4(vi): 2 ⋠ 0, so the pull-back respects ⪯ on ∅ | holds | none |
| 2.2(ii) | t = 0, t = 1; ℓ∞ with a = (0, 0), b = (2, 0), m = (1, 1), z = (1, −1) | m = a and m = b give equality; 4 ≤ 1/2 + 1/2 − 1 = 0 false | convention fixed (fraction from a); ℓ∞ excluded | none |
| 2.2(iii), last clause | Q extends P along f, b : S₀ → S | Q((f∘b)_*L) = Q(f_*(b_*L)) = P(b_*L) | true by unfolding; not the library's form | C02 |
| 2.3(iv), (v) | P_i = i·P on ℝ²; S a point | i·‖a − b‖·ln 2 → +∞, no limit in ℝ ∪ {−∞}; tables on one point are {0} | the bound is needed; closed | none |
| 2.4(i), (ii) | t·core(r); t·shift_r(x); midpoint | (tr, t·a(0)) = (tr, a(0)) = core(tr); (t(x₁ + r), t·x₂) on both sides; ‖p − (p + q)/2‖ = ‖p − q‖/2 | hold | none |
| 2.5 Check | Y = ℝ², apartments c·ι, c ∈ {1, 2} | scene axioms hold (cover by ι(1) = y/‖y‖); (0, e) is site_a((0, 1)) at c = 1 and site_a((0, 1/2)) at c = 2: steps 1 and 1/2 | no modular prices | none |
| 2.7, 2.8 Check | E = 0 | the zero dual-test price gives 0 at nonzero tensors, −∞ at 0: the price of 1.5(i) | agrees | none |
| 3.1 | (1, 1), (2, 2), (2, 1); origin against (r, 0) and (r, 1); t = 0, t = −1 | 3, 1; \|0 − r\| = r and 0 + r = r; t·x is the origin | metric and API consistent at the origin's direction 0 | none |
| 3.2 Checks | tips on axes 0, 1; one direction on an axis | chart((1, 0)) = tip_0(1), chart((0, 1)) = tip_1(2), gap 1 + 1 = 2; gap 0 against 4 | hold | none |
| 3.3(iii) | both second coordinates 0; I = ∅; three tips | the chart on no axes from the zero space gives the step \|x₁ − y₁\|; gap(a(1), a(0)) = 0 ≠ 1; ⟨v_r, v_s⟩ = (1 + 1 − 4)/2 = −1 for three unit vectors is impossible | true, with "nonempty I" needed for a scene | none |
| 3.4 Check, again | tripod, o = (1, 1), points (1, 2), (1, 0) | ‖v‖ = ‖w‖ = ‖v − w‖ = 2; both midpoints go to the origin, against ‖v/2 − w/2‖ = 1 | no chart through (1, 1) | none |
| 3.6, again | homogeneity; n = 0; n = 1, D = 1.9 | c^n·gain(c, a) = a^(n+1)·(c/a)^n·gain(c/a, 1); gain = a; 1.9 ≤ 2 and 3.61 > 2 | holds | none |
| 3.11 | H = 10, D = 0.9, w = (p, 0) with d(o, p) = 1; the fold; the cross pair | d(z, w) = √101 < 10.05 = A and D + A = 10.95 < 11 = d(t, z); tips 1, 2 fold to (o, 1), tip 0 to (o, −1), root (o, 0): distances 1, 1, 1 and d(a, b) = 0; (0, 1), (0, −1) go to the tips at distance 2 | the four steps fit 3.8, 3.9, 3.10 | none |
| 3.12 | A = ∅; A = {i} | P = ℝ, e = 0, both sides 0; P = ℝ × T, d² = 0 + d(x_i, y_i)² | holds | none |
| 4.1, headline | m = 0, A = ∅; the star on four rays | a point; Σ v_i² = 1 gives a factor with v_i > 0, where four pairwise opposite directions at one point are needed and ℝ has 2, T at most 3 | true; Check true | none |
| 4.2(a′), headline | I = ∅; three tips; core line | P = ℝ, pull-back along x ↦ (0, x₁), D = \|x₁ − y₁\|; table 2, 2, 2; \|x₁ − y₁\| | true for every I | none |
| 4.3(b′) | e(i) = e(j), r = 0, s = 1, r′ = 0, s′ = 2 | G(x) = G(y) forces x = y, then tip(1) = tip(2) | the injection is needed | none |
| 4.4(a) (changed) | two, three, four directions | ℝ and finitely supported sequences; tripods as in 4.2; not reached (4.1) | agrees with the source and with 4.1, 4.2 | none |
| Addition §5.3, again | m at fraction t; ℓ¹ fold | t(1 − t)·d²·(t + (1 − t) − 1) = 0, so m is at distance 0 from γ(t); pieces isometric (σ − τ across −1), d((2, 0), (2, 1)) = 1 against 5 | true; CN hypothesis needed | none |
| Addition §6.4, again | four points at radius 1 | pairing sums 2 + 2 = 4 three times | four-point condition with equality | none |

**Library declarations opened at the pins.** Mathlib: `isClosed_iff_ultrafilter` (Topology/Ultrafilter.lean), `WithLp.prod_dist_eq_add` (Analysis/Normed/Lp/ProdLp.lean), `PiLp.dist_eq_sum` (Analysis/Normed/Lp/PiLp.lean), `stdOrthonormalBasis` and `EuclideanSpace` (Analysis/InnerProductSpace/PiL2.lean), `ProbabilityTheory.stdGaussian` (Probability/Distributions/Gaussian/Multivariate.lean), `intermediate_value_Icc` (Topology/Order/IntermediateValue.lean), `Metric.gromovProduct` (Topology/MetricSpace/GromovProduct.lean), `finprod` (Algebra/BigOperators/Finprod.lean), `Ultrafilter`, `Isometry`, `LinearIsometry`, `WithLp`, `Finsupp`. Tau Ceti: `TauCeti.IsCATZeroSpace` (a class on pseudometric spaces, with no completeness) and `TauCeti.IsGeodesicSegment.dist_sq_le` (the inequality at time t, as §5.3 uses it) in Topology/MetricSpace/CATZero.lean; `TauCeti.IsGeodesicSpace` and `TauCeti.IsGeodesicSegment` in Topology/MetricSpace/Length.lean. The pinned Tau Ceti has no real tree, wedge or product of CAT(0) spaces and no tensor comparison.

**Cross-roadmap citations resolved (each section opened this round).** ArithmeticTensorPrices §§3.1, 4.1, 4.2, 9.2 and 9.3 on main (§9.3(a) and (b) read in full). At the open heads: ArithmeticTensorProductFormulaPartII §§3.1, 3.2 (the five laws, the entry-size Check on every S), 3.5 (clauses (v), (vi)), 4.1 (read in full), and the headings of 3.3, 3.4, 4.2, 4.3, 4.4, 4.6, 9.1, 9.2; ArithmeticTensorProductFormulaPartIII §§2.1 (with its route), 8.1 and 10.1 (route step 2); ArithmeticTensorProductFormulaPartIX §2.2, clause (c) (now readable at an open head: for every k ≥ 0 a dual-test price over ℚ on ℝ^k with Euclidean wire pseudometric, with no hypothesis); ArithmeticTensorPricesPartII §§1.1, 5.1, 5.2 (its "Not claimed" paragraph), 8.4 (clause (d), the plane); PressureLawsAndTaggedPackets §1.1 (a frame is an apartment a : E → Y, site_F(q) = (q₁, a(q₂))); PlanarPricesInPositiveCharacteristic §1.2 (API "Pull-backs and multiples", along any map of sites); SpectralPointsOfPlacedTensors §§7.1–7.3; ArithmeticTensorProductFormula §1.1. On main: CATZeroSpaces §§1.1, 6.1 and the remark on the four-point condition in the Examples of Layer 1 (Layers 5 and 6 end at 5.2 and 6.3, and the README names no 5.3, 6.4 or 6.5); ContinuumRandomTrees §§1.1 and 1.3. The consumers named (PressureLawsAndTaggedPacketsPartII and PartV, ActivationOfProjectedProducts, SimultaneousArithmeticRealization, InterpolationAtRetainedPlacesPartV) are packages on the board; TateShafarevichFiniteness is on main, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open.

**Planned additions.** The three entries of the plan are unchanged by the repair. Each is stated in the supplier's generality (pseudometric spaces with the CN inequality at every fraction; any nonempty index set; any pointed pseudometric spaces), names a layer that CATZeroSpaces on main has, is listed under that supplier in the supplier contracts as a section the package adds, expects a free id, and is stated by no roadmap on main or at an open head, by Mathlib or by Tau Ceti (searched by object: wedges of rays, finite-support ℓ² products, rigidity across half-spaces). The finite case of §6.5 meets ContinuousRankLatticesAndFiltrationsPartII §6.1(a), which the Scope section says; see the human reviewers' section.

**Duplication and ownership.** "Star scene", "tripods datum" and modular comparison of placed rational tensors occur in no roadmap on main or at an open head. ArithmeticTensorProductFormula, PartII and PartIX each say in their scope that modular comparison, modular prices and stars are outside them and planned for this part; ArithmeticTensorPricesPartII lists the duality against the modular prices of ArithmeticTensorPrices §4.2 as not claimed, which is 1.7(b) here.

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartIX, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormula (open) and ArithmeticTensorPrices (main), the third list being empty; ⪯₂, its modular prices and flattening ranks: ArithmeticTensorPrices §§4.1–4.2 (cited); dual-test prices: ArithmeticTensorPricesPartII §8.4 (cited); prices at a width function and their geometry: ArithmeticTensorProductFormulaPartII Layers 3–4 (cited); flats over ℚ: ArithmeticTensorProductFormulaPartIII §2.1 and PartIX §2.2 (cited); the duality on 0/1 tensors against modular prices: this roadmap, 1.7; nothing else shared.

**Dependency check.**

```
candidate: ArithmeticTensorProductFormulaPartX is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
note: supplier ArithmeticTensorProductFormulaPartIX of ArithmeticTensorProductFormulaPartX is not in the merge order; it must be inserted before ArithmeticTensorProductFormulaPartX
depcheck: 95 roadmaps, 418 edges, 0 problem(s)
```

No UPWARD or CYCLE line. ArithmeticTensorProductFormulaPartIX is an open pull request that adds a new roadmap folder, so it may be consumed; this roadmap belongs after it.

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartIX (#8262 at 8c735ef); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 9bf27c964625 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The UNRESOLVED line of the first round is gone, the cited roadmap being readable now.

**Completeness and organisation.** Every section has its statement with hypotheses, a Locators line (1.7 says it has none), a status and a *Needs:* line; every layer ends with Examples and Dependencies; every cross-roadmap citation on a *Needs:* line or in a Dependencies paragraph carries the roadmap's full name and a sign. The four layers are named by their mathematics and their order is forced (2.1 needs 1.3 and 1.5; 3.4 needs 2.8; 4.1 and 4.2 need 3.12). No Check I evaluated is false or passes for every candidate. The README has no pull-request number, date, machine path, gap token or "must provide" line.

**Headline theorems.** Duality (1.6(ii)), products of lines and tripods (4.1), the star scene (4.2(a′)); the Summary states each with the hypotheses of its section, and its first two sentences name the three end goals with the roadmaps that state them. A design has no Lean file, so the padding probe and the import rules do not apply at this stage.

Downstream use: "the star scene has modular prices" (4.2(a), the hypothesis the consumers take), 7 clauses: scene → PressureLawsAndTaggedPackets §1.1; the star scene → 3.3 (groves and apartments 3.2, tripod 3.1); sites and Step → 2.4; "for every finite set s of sites, some table" → 2.5; modular table → 2.1(b); price at a width function for the trivial absolute value → ArithmeticTensorProductFormulaPartII §3.2; respects ⪯ → 1.5(a) with 1.2 and 1.1.

Downstream use: the tripods datum on seven axes (4.3(b)), 4 clauses: frame and apartment → PressureLawsAndTaggedPackets §1.1; the points tip_i(r) → 3.2; the line through two tips → 3.2(ii) with 3.1; the two-axis apartment with x = (1, 0), y = (0, 1) → 3.2(ii).

Downstream use: the duality 1.6(ii), 4 clauses: tensors on layouts → ArithmeticTensorProductFormulaPartII §3.1; ⪯ → 1.2; price at W → ArithmeticTensorProductFormulaPartII §3.2; respecting → 1.5(a).

**Copyright, licences and scope.**

Source independence: 12 passages compared with 3 sources (4.4(a), the Checks of 3.3 and 4.2, 1.2 against ATG Definition 5.1 and Lemma 5.2, the statements of 1.4, 2.1, 2.4, 3.1, 3.2, 3.4 and 3.11 against the library's declarations and docstrings, and the whole README mechanically), none shared beyond the eight-word heading of N01; largest share OAI26lib, 29 of the 31 Locators lines; contents compared with OAI26lib (its folders Modular, ModGeo, Scene, Star/Base, Hub, Grove, Growth, Capacity, Screen, Twist, Clone) and with Sections 3.3.1–3.3.8 of OAI26RHE: independent, each layer groups several folders and Layer 3 interleaves them as its dependency lines ask.

Research link: 4.2 is the scene hypothesis of the OpenAI Math Release (2026) formal assemblies for the zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Tate–Shafarevich groups; 1.2 is the placed form of ATG Definition 5.1. Rests on the README Summary, OAI26lib St/Main.lean and ATG p. 12.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed; `comparison_iff`, `Rich.step`, `prices` read at commit 25d68c0). Field: mathematics (tensor comparison, metric geometry). No cited author is the pull request's author.

Filed text: 13 sections compared, with the scope, notation and "Why it matters" paragraphs (board issue 40876); departures: none. The rows the repair marks for §3, §6, §12 and §13 are borne out: 1.5(i′) stands beside the filed (i), the two pointers to ArithmeticTensorProductFormulaPartIII are carried in prose, and §13(a) is reworded with the same content; §13(c) is carried in the Scope section.

## Not verifiable

- The library files cited at their declarations that neither round opened: RC/Modular/Cost.lean, Approx.lean and Rates.lean, RC/Fan/Trim.lean, St/Power, St/Capacity/Cone.lean and Contract.lean, St/Screen/Chart.lean and Margin.lean, St/Twist other than Cut.lean, St/Clone/Pay.lean in detail, RC/ModGeo/Detector.lean. The outlines of 1.6 step 1, 2.6 step 4, 3.5(iv) and 3.9 step 1 are checked for consistency with their statements and with each other, not against the proofs.
- Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- The consumers on the board were confirmed to exist by name; their texts were not read.

Automatic checks set aside as false positives: the three leads that CATZeroSpaces has no §5.3, §6.4, §6.5 (planned additions, no defect at the design stage).

## Source issues

- none

## For the human reviewers

- Overlap: the planned CATZeroSpaces §6.5 and ContinuousRankLatticesAndFiltrationsPartII §6.1(a) (open) both state that finite ℓ² products of CAT(0) spaces are CAT(0); the design says so in its Scope section (design/README.md line 772).
- Licence: all three sources are in the repository openai/math (Apache-2.0 as the manifest records), machine-written and unrefereed; the manifest classes them `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "aa41bd5f0ca24ade03caebce94f795ba97d9c19f", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartX~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
