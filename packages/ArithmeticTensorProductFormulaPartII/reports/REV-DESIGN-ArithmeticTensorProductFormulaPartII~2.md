<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41673#issuecomment-7923813883 -->
Review (claude) of 4f8b17d

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources, none shared; largest share OAI26lib, 38 of 45 locator assignments (OAI26RHE 7); contents compared with OAI26RHE, whose order of the cited places is §3.2.1.2 (Layers 3 and 9), §3.3.3 (Layer 4), §§3.4.3–3.4.4 (Layers 5, 6, 1, 7), (4.83) (Layer 8), and with the folders of OAI26lib (one folder for Layers 6–9, three for Layer 3, none for Layer 2): independent. The needs lines force 3 before 4 and 5, these before 6, then 7, 8, 9; the place of Layers 1–2 and the order of 4 and 5 are the filed order of sections.

**Research link:** The README places these targets as tensor-geometry inputs of OpenAI's 2026 formal programme on elliptic L-functions (zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups). OAI26RHE Definitions 3.54–3.59 (pp. 176–180) and OAI26lib RankCircuits/Bose/Assembly.lean carry the one-row formula, doubling and the flat-width theorem. Rests on the README and both sources.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI tensor-geometry development's publication, personal-mathematics and fit tests. The opened source statements concern probability, tensor inequalities and metric geometry. They have native Gaussian, measure and CAT(0) library interfaces. The sources identify an OpenAI 2026 preprint and formal repository, not a refereed venue.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: the six findings and the small correction of the first round are all repaired, and the passages the repairs changed or added (6.8, 7.5, the two additions to StandardDistributions, the Checks of 4.1 and 6.8, the routes of 1.5 and 2.1) hold on every instance computed below. The fifteen sampled targets agree with the library text at their locators, and every cross-roadmap citation resolves, those of the base roadmap at the head of its board package. There are no findings; four small corrections and three format notes remain for the package stage, none blocking.

## C01 — The Check of 4.1 says that tensors other than labels "keep their prices" under the collapse of all sites, which is true of its example and false in general.

A reader takes the sentence "Other tensors keep their prices" (4.1, Check "Merging all sites", line 517) to say that pulling back along a constant map changes only the prices of labels. It changes every price that sees the geometry. For f constant with value a, the layout f_*L is the atom at a, where every matrix is a local matrix; so law (4) gives, for every price P and every T ≠ 0, (P∘f)(L, T) = ln max_x v(T(x)), the entry size. Take S = {a, b}, the cut price with g = 1 at the trivial absolute value, and the matrix T with rows (1, 1) and (0, 1), first index at a and second at b: P(L, T) = ln 2 (its flattening rank is 2), while (P∘f)(L, T) = ln 1 = 0. The example the sentence goes on to give is correct, because the entry size does not depend on the layout: the one-entry tensor 3 has price −ln 3 ≈ −1.098612 before and after.

Would the sentence read: "The pull-back is the entry size: (P∘f)(L, T) = ln max_x v(T(x)) for every T ≠ 0, since every matrix is local at one site. So it is not zero on all tensors: at the 3-adic absolute value the one-entry tensor 3 has price ln|3|₃ = −ln 3 ≈ −1.098612." This keeps the negative control and states the value on the instance above (0, not ln 2).

## C02 — The list of planned Lean statements leaves out the density of Λ, a clause of the first headline theorem.

The first headline of the Summary ends "and Λ has density 1/(π‖x‖⁴)" on ℝ³ (line 11); this is 1.4(g) at n = 3, or 2.1(c). The paragraph "Lean statements (planned)" (line 1366) lists 1.3(b), 1.5(f), 2.1(a), 3.4(iii) and (iv), 4.6(c), 7.4(d), 8.2 and 9.2(b), and not this clause. It is statable with the definitions the paragraph already plans (Λ as an image measure, Lebesgue measure with a density), so a package written from the list would omit a statable headline. Add 1.4(g) to the list (the general n costs nothing more), or 2.1(c).

## C03 — Two cross-references point at a section that does not hold the fact they use.

In the route of 7.4 (step "Identification", line 1111) the integrability in a of the hinge integrals of ν_T is cited as "(2.1, Checks)". That Check computes ∫_0^∞ −ln(1 − e^(−y)) dy = π²/6 at ‖x‖ = 1 and T = 1 only, and 2.1 is not among the needs of 7.4 (rightly: 7.4 uses nothing of the Bose measure). State the one line in 7.4 itself: ∫_0^∞ hc(‖x‖, a/T) da = T·‖x‖²·π²/6 (substitute a = T‖x‖·y), at T = ‖x‖ = 1 the value 1.644934.

In the Check of 5.2 ("One letter", line 732) the price 0 of a label at one site is cited as "(4.1(a))". 4.1(a) gives the price of a wire, d(a, b)·ln|X|; the label at one site is 3.3(ii) through 3.5(v), or ArithmeticTensorPrices §9.2(b). Point there.

## C04 — The Scope gives the remaining subjects to "the later parts of the family" and "the parts of PressureLawsAndTaggedPackets" without saying that these roadmaps are planned.

The sentence at line 1362 reads as if Parts III–X and the later parts of PressureLawsAndTaggedPackets existed. Of the roadmaps named under Downstream consumers, ArithmeticTensorProductFormulaPartIII is on the board as a filed target only; Parts V, VI and X and PressureLawsAndTaggedPacketsPartII and PartIV are neither on main, nor open, nor in the merge order, nor board packages. The Downstream section already says "the planned parts"; say the same here ("are outside this roadmap and belong to the planned later parts"), so that a reader does not look for an owner that is not there.

## N01 — Process words. "The filing" stands in nine places (the route of 2.1 and the "Route detail" lines of 3.3, 3.4, 4.2, 4.4, 5.2, 6.3, 7.4 and 9.1), "filed" in six (Conventions, 7.2, 7.3, the status of 7.5), and "(planned)" heads the Lean paragraph. A reader of the roadmap has no filing: say "the hinge-free route" or "the form on finite-dimensional E" instead, and where a Route detail line says a file is "cited at the declarations named in the filing" while its Locators line gives the file alone (QPrice/Width.lean, Bounds.lean, Block.lean, the PriceGeometry files of 4.2, Insert.lean, the ScoreSector files, Echo.lean), name the declarations.

## N02 — In the Dependencies of Layer 1 (line 249) the clause "§3.11 there is the section on the Laplace law …" repeats a section of StandardDistributions with a bare sign. The citation before it ("StandardDistributions §§3.1, 3.11 and 11.6") is read correctly; write the clause as "StandardDistributions §3.11 is the section …", as the sentence on 1.1 does for §11.6.

## N03 — Wording. In 2.1, "derived here from four library statements" is followed by three bullets (the second holds two). In 4.5, "This is the CN inequality of CATZeroSpaces §1.1": that section states the midpoint form; the inequality at a general fraction t is the Tau Ceti declaration the contracts name (`TauCeti.IsGeodesicSegment.dist_sq_le`). Say "at t = 1/2 this is the CN inequality of CATZeroSpaces §1.1".

## Questions for the author

- 7.5, route, step "The gap removed by a limit": which two families are combined with weight e, and is the bound for U_r of the whole family {m_j} or of one pair? I read the statements of mix_strict, mix_eq and U_mix in OAI26lib RankCircuits/Bose/FlatMix.lean, which agree with (e), but not the proof of mix_eq, so I could not match the sentence "at the lowered pairs and at the raised ones (e = 1)" to its steps.
- 9.2, Comparisons: "At a nontrivial absolute value, those two laws are not established for prices." Is this a statement about the tree? I found intersecting submodularity and the triangle bound stated for price systems only (SpectralPointsOfPlacedTensors §§7.3 and 8.3) and no roadmap stating them for prices at a nontrivial absolute value; a negative I cannot check further. "No roadmap states them" would say what was checked.

## Previous findings

| id | repaired passage | status |
| --- | --- | --- |
| F01 (P2), additions not registered | 1.1: "Its laws are those of StandardDistributions §11.6, the section … that this roadmap adds at the end of that roadmap's Layer 11"; contracts: "§11.6, which this roadmap adds at the end of Layer 11, after §11.5" and "§3.11, which this roadmap adds at the end of Layer 3, after §3.10", each with its unit; Scope: "The CN inequality for classes of pseudometrics is this roadmap's own section 4.5, not an addition." | repaired. On main StandardDistributions ends Layer 3 at §3.10 and Layer 11 at §11.5, and its README mentions neither 3.11 nor 11.6. The plan keeps two entries for the package to write as additions; the README states no gap. The needs lines keep the title form, which the section check requires until the units exist. |
| F02 (P1), Laplace clause false at b = 0 | §3.11(b): "G with law γ_E independent of V, b ≠ 0, and x ∈ E with x ≠ 0"; (c): "its law is the point mass at 0. It is not a Laplace law" | repaired; instance recomputed below |
| F03 (P2), cycle 6.4 ↔ 6.5 | 6.4: "The rest of clause (f) … rests on the increment 6.5(g) and is stated in 6.8"; 6.5: "*Needs:* §§5.2, 6.2 and 6.3"; 6.8: "*Needs:* §§6.4 and 6.5" | repaired; the library order is the same (model_increment before model_subadd, model_via, model_attach_many, model_bound in Bose/Basic.lean) |
| F04 (P2), convexity hidden in 7.4 | 7.5(e), with "*Needs:* §§6.6, 6.7, 7.1 and 7.2"; 7.3: "*Needs:* §§6.8, 7.1, 7.2 and 7.5" | repaired; (e) is U_mix of Bose/FlatMix.lean, hypothesis by hypothesis |
| F05 (P2), false Check in 4.1 | "the width s ↦ W(f(s)) of P∘f vanishes on every nonempty finite s, since f(s) = {a}" | repaired; the sentence added after it is C01 |
| F06 (P2), restriction away from 0 dropped | 2.1: "Let A be a Borel set with A ⊆ {‖x‖ ≥ ε} for some ε > 0 … by increasing exhaustion along the sets {‖x‖ ≥ 1/m}" | repaired |
| C01, book profile | 6.1: "the maximum of the profiles of the row and of these pairs" | repaired |

The repaired patterns were looked for in the rest of the text: a scale that may vanish (1.5(e), (f) at x = 0: stated separately, value 0), a needs line that omits a section its route uses (all 38 sections read against their routes; the two residual pointers are C03), a Check that asserts a value for all tensors (C01 only).

## Verified sound

### Adversarial computations

All values recomputed for this review. hc(D, c) = D·(−ln(1 − e^(−c/D))) for D > 0, hc(0, c) = 0.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 functional equation | x = 1/2, 1, 2 | D = 0.9999860506, 0.9135651888, 0.4999930253; 1 − (2/x)·Θ(1/x) gives the same three | true, decreasing | none |
| 1.3(b) tails | (t, x) = (1, 1), (2, 0.3), (0.5, 3) | ρ_t tail + defect tail = 2.5066282746, 8.3554275821, 0.8355427582; √(2π)/x = the same | true | none |
| 1.3 small ball | t = 1, x = √(2π)/2 | 1 − D(1/2) = 1.3949·10⁻⁵ ≤ e⁻² = 0.1353352832 | true | none |
| 1.3, dimension 0 | E = {0} | all measures 0; mass of ∂_t is 0 ≤ 1/t | bound, not equality, as stated | none |
| 1.4(c) | a = 2, t = 1, half-space at 1 | ν₁{z > 1/2} = 1.5414940825 = 2·ν₂{z > 1} | true | none |
| 1.4(g) against (d) | n = 1, 2, 3, 4, s = 1 | densities at radius 1: 1, 0.5, 0.3183098862, 0.2387324146; tails from the density 2, π, 4, 4.7123889804; (√(2π)/s)·∫‖g‖ dγ = 2, 3.1415926536, 4, 4.7123889804 | the two clauses agree in each dimension | none |
| 1.5(e), (f) | t = a = ‖x‖ = 1; t = 2, a = 0.7, ‖x‖ = 1.5 | 1/(e − 1) = 0.5819767069, hinge 0.4586751454; layer-cake integral 2.35452958 against the formula 2.35452961 | true | none |
| 1.5, x = 0 | a > 0 | the half-space is empty; hinge 0 | as stated | none |
| 2.1(b) | half-space mass of the density t⁻⁴·β(‖x‖/t) on ℝ³, (t, a) = (1, 1), (2, 1) | 0.5819767198, 0.7707470939 by integration; q/(t(1 − q)) = 0.5819767069, 0.7707470413 | the density and 1.5(e) agree | none |
| 2.1 Check | t = 2, ‖x‖ = 1 | 2⁻⁴·β(1/2) = 0.3182286163 < 1/π = 0.3183098862 | true | none |
| 2.1 alternative route | ε = 1/2, 1, 2; all of Site ∖ {0} | ∫_(‖x‖≥ε) β* = 8, 4, 2; ∫_0^∞ 4r⁻² dr = ∞ | restriction needed and enough | none |
| 3.1 transport | dense layout {0,1}² at a, b; f(a) = f(b) = c | x ~_c y iff x = y: the atom at c | true | none |
| 3.3 ℓ¹ crude price | Δ_s(2), singleton s | P = ln 2, so w_P({a}) = 1 ≠ 0 with the flag off | the flag-on hypothesis of (ii) is needed | none |
| 3.3(i) | m = 1, 2, 3 with c_s = ln 2 | j·ln 2 ≤ 2·ln m: 0, 0.693 ≤ 1.386, 1.386 ≤ 2.197 | c = 2·max(c_s, 0)/ln 2 works | none |
| 3.4(iii), (iv) | ℓ¹: e₀, e₁ disjoint; T = 1, U = −1 | ln 2 = soft₁(0, 0); −∞ < ln 2 | equality on blocks, strict otherwise | none |
| 4.1 Check | f constant; cut price g = 1, T = [[1,1],[0,1]]; entry size, T = 3 | P = ln 2 = 0.6931, P∘f = 0; −ln 3 = −1.0986 both | first sentence true; "keep their prices" false in general | C01 |
| 4.5(f) | ℝ²: x = (0,0), y = (2,0), o = (1,0), z = (1,1); tripod; ℓ∞ with z = (1,−1) | 1 = 1; 1 ≤ 3; 4 ≤ 0 fails | equality, strict, excluded | none |
| 5.3(e) | n = 0 with T = 0 | empty product is the scalar 1, sector price 0 = 0·(−∞) in EReal | consistent with the Conventions | none |
| 5.3(f) Check, 5.4(g) | D = 1, w = (0, 3) | ln(1 + e³) = 3.0485873516 both | bound attained | none |
| 6.3(c) | tap(s, a, x) ≤ tap(s, ka, x^k)·tap(s, b, x) + abs(a − b)·k | library tap_pow_recover has 0 < k and the bonus abs(a − b)·k | same statement | none |
| 6.5(g) | F = G = H = ∅ | 0 + 0 ≤ model(r, {q}) + 0 | true (models are ≥ 0) | none |
| 6.6(i) | t = 0, m_i = p_i, model(r, {q_i}) = ∞ | right side 1·model(r, {p_i}) + 0·∞ = model(r, {p_i}) | equality, with 0·∞ = 0 | none |
| 6.8 | 6.5(g) at q = r, F = ∅; at q ∈ H | model(r, H ∪ G) + 0 ≤ model(r, H) + model(r, G); model(r, H ∪ G) ≤ model(r, H) + model(q, G) | follow from 6.4 and 6.5 alone | none |
| 6.8 Checks | D = 2, c = 1; p of the score of r, D > 0 | 2·hc(2, 1) = 3.7310085183; restriction to N letters costs D·ln N for every N | finite when good; ∞ otherwise | none |
| 7.2(a) | one tap, D = c = T = 1; D = 0 | hc(1, 1) = 0.4586751454; hc(0, c) = 0 | true | none |
| 7.3(b) | F = {r}, ‖y₀‖ = 1, b₀ = −1, T = 1 | U_r({r, r + u₀}) = 0 + 0.4586751454 | the one-wire value | none |
| 7.5(e) | ray: F = {(1, −1)}, G = {(3, −3)}, H = {(2, −2)}, t = 1/2; H = {(2, −1)}; H = {m} at the site of r | 0.9173502908 = 0.2293375727 + 0.6880127181; 1.8655042591 > 0.9173502908 and no admissible p, q exist; 0 ≤ right side | equality; hypothesis needed; trivial case true | none |
| 7.5 route, error term | m = (1 − t)p + tq in a normed space | (1 − t)·t² + t·(1 − t)² − t(1 − t) = 0 times ‖p − q‖² | δ → 0 | none |
| 7.4(c) against 7.5(e) | E = ℝ, Euclidean | gain_H ≤ (1 − t)·gain_F + t·gain_G pointwise under the hypothesis of (e) | the two agree | none |
| 8.1 | f(t) = hc(2, 3/t), c = 3/2; n = 1, 5, 12; t = 0.05, 0.3, 4 | defects 1.386, 5.938, 6.795 ≤ 60; 1.229, 3.078, 3.231 ≤ 10; 0.179, 0.352, 0.363 ≤ 0.75 | iterate bound 2c/t holds | none |
| 8.2 | one tap, D = c₀ = t = 1; F = ∅; F = {r} | −0.2190701964, within c/t = 1/2; 0 with c = 0; 0 with c = (score r − b)/2 ≥ 0 | true | none |
| 8.2 Hermite step | nodes 0, −1, multiplicities m, n | ∏(a_j − a_i)^(m_i·m_j) = (−1)^(mn), a unit of ℤ | integral inverse, every characteristic | none |
| 9.1 | probes at −2, b = −2 | sums 0 and 2·card(s), c = card(s); ∫_0^1 dy/(1 + y) = 0.6931471806 | constant uniform in the price | none |
| 9.2(b) | s = {0, 1, 2} ⊂ ℝ; s a point | √(2π)·2·E g⁺ = 2; 0 | true | none |
| §11.6(d) | ρ = δ_c on ℝ; ρ_∞ | γ{abs(g) > a/c} = P(c·abs(Z) > a); ∫ √(2π)·⟨x, g⟩⁺/a dγ = 1/a | true | none |
| §3.11 | b = 1, a = 1; b = 0, x = 1 | mixture tail 0.1839397206 = e⁻¹/2; law δ₀ of mass 1 against the zero measure | (a), (b) true for b ≠ 0; (c) covers b = 0 | none |

### Source sample

Paths are under lean/OAI/NumberTheory of OAI26lib at commit 25d68c0, fetched from the authors' repository through the sources service (the manifest was not changed); OAI26RHE at its printed pages.

| target | opened | outcome |
| --- | --- | --- |
| 1.3 | RankCircuits/Momentum/Defect.lean: defectCDF, defectLaw, defectLaw_tail, defectLaw_small, radialLaw_tail, defect, Λ_eq, defect_univ_le, ν_of_nonpos, ν_le_Λ | t > 0, x > 0 and 2 ≤ t√(2π)/x as stated; the defect is t⁻¹ times the mixture of a probability measure; OAI26RHE Definition 3.57 (p. 178, OAI26RHE line 9169) has the Riemann-sum limit the comparison describes |
| 1.4 | Defect.lean: map_radialLaw, map_ν; Homogeneous.lean: map_Λ, Λ_tail; Absolute.lean: ac_Λ, ac_ν | a, t > 0 and s > 0 as stated; no density in the library, as the section says |
| 2.1 | Momentum/Tails.lean: ν_halfspace, Λ_halfspace, integral_hinge_ν (x arbitrary, a, t > 0); the base roadmap's §§9.1, 9.3, 9.5, 11.5 at its package head | derived here, as stated; inputs agree |
| 3.1 | Transcendence/Tensor/Layout.lean: Layout (gluing asks for an element of X, so X = ∅ is allowed), map, Local, Pure, Res, shared; ExtendedRiemannHypothesis/Price/Defs.lean: IsBlock | same objects; no finiteness of X or of the support |
| 3.3 | RankCircuits/QPrice/Defs.lean: ColumnBound, QPrice, width, dist; Crude.lean: crude; OAI26RHE p. 127 (line 6478) | five laws, both flags, charge through scaleBot (−∞ stays −∞), c ≥ 0 depending on P and s only; the manuscript assumes the m-term bound |
| 4.1 | RankCircuits/PriceGeometry/Basic.lean: d, isPseudo, real_pair, pull, Extends, Extends.width (nonempty s), Extends.d, scalePow (r > 0) | as stated |
| 4.5 | Transcendence/Tensor/WireGeometry/Comparison.lean: Family.cat | t ∈ [0, 1], Between d x y o t, the inequality with weights (1 − t) on x and t on y |
| 5.3 | RankCircuits/ScoreSector/Product.lean: sector_tmul, sector_tpi, sector_tpow; Sum.lean: sector_sum_le_soft, sector_le_soft_entry | scores required on both factors; bounds c_i in ℝ ∪ {−∞}; finite X for the entry bound |
| 6.3 | RankCircuits/Bose/Tap.lean (tap_weaken, tap_mul, tap_neg, tap_add, tap_sub, tap_pow_recover, tap_map), Bundle.lean (bundle_union, bundle_empty, bundle_singleton, bundle_fit, bundle_add, bundle_neg), Row.lean (Le.row, row_tap, row_slide, le_deg), Stock.lean, Unit.lean (scalar_map) | every rule of (a)–(e) found with the stated hypotheses |
| 6.5 | Bose/Mask.lean: universal, mask_bill_ge, mask_bill_free, mask_bill_le; Bose/Basic.lean: model_increment; OAI26RHE p. 178 (line 9135) | same inequalities; model_increment uses only the reader identity and the universal inequality |
| 6.6 | Bose/Motion.lean: model_extend, model_convex, model_approx | t ∈ [0, 1]; ≤ for (i) with the fraction condition, < for (j); the bound on δ_i² as stated |
| 7.1 | Bose/Flat.lean: Air, Heat (T > 0), U (limUnder); Bose/Profile.lean: linear, excess, gain | same definitions, on a pseudometric space |
| 7.2 | Bose/Flat.lean: tendsto_thermal, U_empty, U_wire, U_mono, U_insert, U_increment, U_attach | hypotheses of the increment clause are those of U_increment |
| 8.1 | Bose/Doubling.lean: Doubles, Doubles.sub, Doubles.nonneg, Doubles.iter | constants c + d and 2c/t as stated |
| 9.1 | Bose/Width.lean: ridge_tail, integral_cap, Air.width_of_doubling; Bose/Assembly.lean: doubling (the constant is the displayed maximum over 2), Air.width_limit, width_formula; RankCircuits/GWidth.lean: gwidth | nonempty s, finite-dimensional E; the route is the library's |

Further statements opened for the changed sections: Bose/Basic.lean (model_wire, model_subadd, model_via, model_attach_many, model_bound, model_real, hingeCost), Bose/FlatMix.lean (mix_strict, mix_eq, U_mix).

Pinned declarations opened (file and line at the pins): `Real.tsum_exp_neg_mul_int_sq` (Mathlib/Analysis/SpecialFunctions/Gaussian/PoissonSummation.lean:123, a > 0); `ProbabilityTheory.stdGaussian`, `stdGaussian_map`, `stdGaussian_eq_map_pi_orthonormalBasis` (Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64, 125, 143); `MeasureTheory.Measure.map_map` (MeasureTheory/Measure/Map.lean:209); `MeasureTheory.Measure.map_prod_map`, `prod_sum_right`, `MeasureTheory.lintegral_prod` (MeasureTheory/Measure/Prod.lean:875, 556, 1040); `MeasureTheory.Measure.sum` (MeasureTheory/Measure/Sum.lean:35); `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion` (MeasureTheory/Measure/Restrict.lean:491); `MeasureTheory.Measure.integral_comp_smul` (MeasureTheory/Measure/Haar/NormedSpace.lean:94); `MeasureTheory.Measure.addHaar_smul` (MeasureTheory/Measure/Lebesgue/EqHaar.lean:362); `integral_rpow_mul_exp_neg_mul_rpow` (MeasureTheory/Integral/Gamma.lean:46, with 0 < p, −1 < q, 0 < b); `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` (MeasureTheory/Integral/Layercake.lean); `MeasureTheory.Measure.ext_of_charFun` (MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259); `IsNonarchimedean` (Algebra/Order/Ring/Basic.lean:108); `InnerProductSpace.ofNorm` (Analysis/InnerProductSpace/OfNorm.lean:206); `riesz_extension` (Analysis/Convex/Cone/Extension.lean:144); `RealRMK.rieszMeasure` (MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66); `geometric_hahn_banach_compact_closed` (Analysis/LocallyConvex/Separation.lean:198); `TauCeti.Probability.laplaceMeasure`, `laplaceMeasure_of_nonpos`, `charFun_laplaceMeasure` (TauCeti/Probability/Distributions/Laplace/Basic.lean:222, 232, 702, the last with 0 < b); `TauCeti.IsGeodesicSegment.dist_sq_le` (TauCeti/Topology/MetricSpace/CATZero.lean:101); `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51). `StieltjesFunction.measure`, `Polynomial.taylor`, `Filter.limUnder`, `Ultrafilter`, `AbsoluteValue`, `EReal`, `WithBot` and `ProbabilityTheory.gaussianReal_of_var_ne_zero` were found by name in their files.

### Duplication and ownership

Searched by object, at the pins and across main and the open roadmaps: Gaussian scale mixtures and variance mixtures as measures (found only the probability mixture of StandardDistributions §11.1 and the Tau Ceti multivariate t; KernelsAndSpectralMethods §8.2 is about kernels), the Laplace law as b·√(2V)·Z (not in the Tau Ceti Laplace files nor in StandardDistributions, which has the difference of exponentials), crude prices, sector prices, devices, thermal values, hinge integrals (none outside the base roadmap and its addition). Λ is PressureLawsAndTaggedPackets §1.2 and is cited; that roadmap states neither ν_t, nor the defect, nor a density. The base roadmap, at its package head, lists the same division of ownership: it gives ν_t, Λ and their relation to B_0, crude prices, the geometry of the pair distance, sector prices, devices, the one-row formula, doubling and widths to this roadmap, and keeps §2.3 and §11.5, which are cited here. Ownership against open pull requests was checked through the roadmap search over their heads.

Overlap check: read ArithmeticTensorPricesPartII (open), PlanarPricesInPositiveCharacteristic (open), RankTestsAndBlockApproximation (open) and ArithmeticTensorPrices (main); wire laws and the tensor-free metric theorem for prices at the trivial absolute value: ArithmeticTensorPricesPartII §§6.1, 6.2 (cited; 4.2 is the case of nonarchimedean local prices, which that roadmap does not state, and 4.5 is its route step 2 stated here because an open roadmap cannot receive an addition); dual-test prices as local prices: PlanarPricesInPositiveCharacteristic §1.4 (cited); local prices and their laws: ArithmeticTensorPrices §§8.1–8.4, 9.2 (cited); the layouts of RankTestsAndBlockApproximation are layouts of matrices under a price system, another object; nothing else shared.

### Supplier citations

Roadmaps on main were read on main; the open ones at their heads; ArithmeticTensorProductFormula at the head 00af8b4 of its board package, with its additions.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.2 | yes | yes | same image measure, with √(2π)/r |
| 1.1, 1.3, 1.4, 1.5, 9.1 | StandardDistributions Layer 11, the addition §11.6 | the unit is in the contracts and in the plan; id free on main | yes | (a) in 1.3 and 1.5, (b) and (c) in 1.4, (d) in 1.4 and 9.1 |
| 1.4 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(t·U) = Λ(U)/t |
| 1.5 | PressureLawsAndTaggedPackets §1.2 | yes | yes | unit half-space mass 1/c |
| 1.5 | StandardDistributions §3.1 | yes | yes | law at scale b > 0, zero measure for b ≤ 0 |
| 1.5 | StandardDistributions Layer 3, the addition §3.11 | the unit is in the contracts and in the plan; id free on main | yes | clause (b) at b = t/n ≠ 0, x ≠ 0 |
| 2.1 | ArithmeticTensorProductFormula §9.1 | yes | yes | β, B_q, β*, σ_q, F_(q,s), Z_q |
| 2.1 | ArithmeticTensorProductFormula §9.3 | yes | yes | (a) limit of σ_0, (b) image of F_(q,s) under x ↦ s·x, (c) splitting |
| 2.1 | ArithmeticTensorProductFormula §9.5 | yes | yes | (f), (g) |
| 2.1 | ArithmeticTensorProductFormula §11.5 | yes | yes | (6) is the case μ′ = B_0, with integrability in a as step 2 of its route |
| 3.1 | ArithmeticTensorProductFormula §§2.2, 3.1 | yes | yes | layouts of finite sets; views and the push-forward |
| 3.2 | ArithmeticTensorProductFormula §§2.1, 2.3, 2.4 | yes | yes | six laws; (d) gives the dictionary and law (6) |
| 3.2 | ArithmeticTensorPrices §§8.1, 8.2, 8.3, 8.4 | yes | yes | in bits |
| 3.4, 5.2, 5.4 | LargeDeviations §6.1 | yes | yes | the two-sided bound gives the size of a type class at the uniform law |
| 3.5 | ArithmeticTensorPrices §9.2 | yes | yes | (a), (b) |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes | yes | definition, and (d) for the Checks |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | local price for the trivial absolute value at w_p |
| 4.1, 5.3, 5.4 | ArithmeticTensorPrices §9.2 | yes | yes | (a)–(d) |
| 4.2 | ArithmeticTensorPricesPartII §6.1 | yes | yes | the two laws, as definitions; its proof is not quoted |
| 4.5 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes | yes | the class, and route steps 1 and 2, restated in the route here |
| 4.5 | CATZeroSpaces §§1.1, 6.2 | yes | yes | midpoint form (N03); parallelogram law |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes | yes | (m), second clause, in nats |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes | yes | local prices for nonarchimedean v at a width on any set |
| 7.4 | InfinitelyDivisibleLawsAndTriangularArrays Layer 3, the addition §3.8 of ArithmeticTensorProductFormula | yes, in that package's additions; Layer 3 on main ends at §3.7 | yes | separable real Hilbert space, s-finite, no mass at 0, integrable in a |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1, 1.3 | yes | yes | the determinant over every commutative ring |
| 9.1 | ArithmeticTensorProductFormula §§1.1, 1.3 | yes | yes | w, and w = W |
| 9.2 | ArithmeticTensorProductFormula §§1.2, 1.3 | yes | yes | (c), first clause |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | W of a finite point set |
| §11.6 (addition) | StandardDistributions §11.1 | yes | background | the probability mixture beside which the unit stands |
| §3.11 (addition) | StandardDistributions §3.1 | yes | yes | the law whose characteristic function (a) matches |

The dependency check gave:

```text
candidate: ArithmeticTensorProductFormulaPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 245 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. Every supplier is on main or earlier in the merge order. The section check gave:

```text
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §11.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §9.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §9.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:290: ArithmeticTensorProductFormula §9.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:332: ArithmeticTensorProductFormula §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:332: ArithmeticTensorProductFormula §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:364: ArithmeticTensorProductFormula §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:364: ArithmeticTensorProductFormula §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:364: ArithmeticTensorProductFormula §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:774: ArithmeticTensorProductFormula §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1234: ArithmeticTensorProductFormula §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1234: ArithmeticTensorProductFormula §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1257: ArithmeticTensorProductFormula §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1257: ArithmeticTensorProductFormula §1.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 14 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All fourteen lines cite ArithmeticTensorProductFormula, which stands earlier in the merge order and is a board package the check cannot read; each cited section was opened at that package's head and is in the table above. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The plan's own prerequisites agree with the needs lines of all 38 sections.

### Headline theorems, completeness and downstream use

Headline theorems of the Summary: the decomposition Λ = ν_t + ∂_t with mass at most 1/t (1.3(b)); the hinge formula (1.5(f)); ν_1 = B_0 and the density of Λ on ℝ³ (2.1(a), 1.4(g)); folding and direct sums for crude prices (3.4); the one-row formula for one price (7.4(d)); the width on a flat (9.2(b)); doubling (8.2). Each is a statement of a layer with the same hypotheses. A design has no Lean file: elaboration is not available (this lane does not elaborate), so no probe for padding and no check of binders was made; C02 is the one remark on the planned list. Every section has a needs line, a locator and a status; the layers are named by their mathematics; no layer is named after a source. The design has no metadata file yet; the core key is for the package.

Downstream use: one-row formula for one price (7.4(d)), 7 clauses: price at a width for nonarchimedean v → 3.2; σ with Euclidean pair distances → 4.1 (pair distance) and the hypothesis; pairs, goodness → 6.1, 6.2; thermal value at T > 0 → 6.7 with 6.8 for finiteness; gain → 7.1; ν_T and integrability → 1.1, 1.5(f), 7.4(c); equality → 7.2, 7.5, 7.3, 7.4(c), with InfinitelyDivisibleLawsAndTriangularArrays §3.8 (the base roadmap's addition) for the determination.

Downstream use: width of a price on a flat (9.2(b)), 5 clauses: nonempty finite s ⊂ E finite-dimensional → Conventions of Layer 9; Gaussian width w(s) → ArithmeticTensorProductFormula §1.1, with w = W by its §1.3(a); price and σ → 3.2 and the hypothesis on all of E; W(σ(s)) as the image set → Conventions; equality → 9.1 from 7.4(d), 8.2, 1.3(b) and StandardDistributions §11.6(d).

Downstream use: doubling (8.2), 5 clauses: finite set of pairs good for r → 6.2; lower bound b and the constant c → 8.2 (the library's proof gives this c); every price and σ → 3.2; thermal function → 6.7; estimate with width W(σ(sites)) → 8.1, 3.3(ii) and ArithmeticInterpolationDeterminants §§1.1, 1.3.

### Filed text

Filed text: 9 sections compared; departures: none

| filed section (board issue 40700) | where | result |
| --- | --- | --- |
| §1 | 1.1–1.5 | same; the two additions cited as StandardDistributions §§11.6 and 3.11, the vector Laplace clause with the filed b ≠ 0; ThetaSeries Layer 1 is named in 1.2 as the general form of the functional equation and not on the needs line, the route using the Mathlib statement the filed route also names; 1.4(g) added |
| §2 | 2.1 | same, with status T1; the determination cited: ArithmeticTensorProductFormula §11.5(6) for B_0 and InfinitelyDivisibleLawsAndTriangularArrays §3.8, where the base roadmap's package places the filed addition to its §3.2 |
| §3 | 3.1–3.5 | same; the filed citation of PlanarPricesInPositiveCharacteristic §4(a) follows that text to its §1.4 |
| §4 | 4.1–4.6 | same; the filed addition to ArithmeticTensorPricesPartII §6.2 is stated as 4.5(f), that roadmap being an open pull request |
| §5 | 5.1–5.4 | same |
| §6 | 6.1–6.8 | same; clause (f) in 6.4 and 6.8, wording unchanged |
| §7 | 7.1–7.5 | same; (a) and (b) stated at the library's generality with the filed finite-dimensional form said to be a case; the convexity of the filed route stated as 7.5(e) |
| §8 | 8.1, 8.2 | same; "nonarchimedean" written where the filed text has "absolute value" of a price |
| §9 | 9.1, 9.2 | same; 9.2(c) added; the filed citation of PlanarPricesInPositiveCharacteristic §4(b) follows that text to its §5.2 |

Statuses are as filed (T1 for §§1, 2, 9, 3(i), 3(vi) and the relation in 3(b); T2 elsewhere); none is made conditional. The end goal of the filed "Why it matters" opens the Summary in the README's own words.

Source independence: 21 passages compared with 2 sources, none shared; largest share OAI26lib, 38 of 45 locator assignments (OAI26RHE 7); contents compared with OAI26RHE, whose order of the cited places is §3.2.1.2 (Layers 3 and 9), §3.3.3 (Layer 4), §§3.4.3–3.4.4 (Layers 5, 6, 1, 7), (4.83) (Layer 8), and with the folders of OAI26lib (one folder for Layers 6–9, three for Layer 3, none for Layer 2): independent. The needs lines force 3 before 4 and 5, these before 6, then 7, 8, 9; the place of Layers 1–2 and the order of 4 and 5 are the filed order of sections.

Research link: The README places these targets as tensor-geometry inputs of OpenAI's 2026 formal programme on elliptic L-functions (zeros on the central line, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups). OAI26RHE Definitions 3.54–3.59 (pp. 176–180) and OAI26lib RankCircuits/Bose/Assembly.lean carry the one-row formula, doubling and the flat-width theorem. Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI tensor-geometry development's publication, personal-mathematics and fit tests. The opened source statements concern probability, tensor inequalities and metric geometry. They have native Gaussian, measure and CAT(0) library interfaces. The sources identify an OpenAI 2026 preprint and formal repository, not a refereed venue.

## Not verifiable

- The proofs behind the T2 statements. OAI26lib was read as text, at the statements listed above; nothing was built and no proof body was audited beyond the short ones of Bose/Basic.lean. In particular the routes of 3.4, 4.2, 4.4, 5.2, 7.4 and 8.2 were compared with the README's outlines only through the statements they end in.
- The base roadmap is a board package still under review; its sections were read at the head named above and may move before it reaches main. The citations then follow it.
- The placement of the two units in StandardDistributions was checked by reading its headings on main (Layer 3 ends at §3.10, Layer 11 at §11.5 before its Examples and Dependencies; neither new id is mentioned in its README), not by applying them.
- No Lean file exists at this stage; nothing was elaborated.
- The comparison sentence of 9.2 on what is "not established" (second question above).
- Automatic checks set aside as false positives: the fourteen unresolved-citation lines of the section check, all citing ArithmeticTensorProductFormula (in the merge order and readable only as a board package), and the three leads of the citation search (ArithmeticTensorProductFormula §2.3, and StandardDistributions §§11.6 and 3.11, the two sections this roadmap adds).

## Source issues

- none

## For the human reviewers

- Licence: the names planned for the Lean statements in `packages/ArithmeticTensorProductFormulaPartII/design/plan.json` (`Heat.formula`, `Air.width_limit`, `width_formula`, `model_increment`, `Heat.U_mix`, `Doubles`) are declaration names of OAI26lib (openai/math, Apache-2.0 by its LICENSE; files without copyright headers).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4f8b17daf8498d0742cf599bf5b04eea3a4f4e11", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
