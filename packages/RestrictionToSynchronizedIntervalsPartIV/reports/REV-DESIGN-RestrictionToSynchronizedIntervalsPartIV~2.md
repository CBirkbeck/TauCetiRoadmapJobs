<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47398#issuecomment-8110937056 -->
Review (codex) of f25ae0a

Verdict: needs_changes

**Source independence:** 28 passages compared with 3 sources (the 16 section-locator groups, seven manuscript comparisons and five additional convention/route passages); no remaining copied prose found. Largest share OAI26lib, 16 of 23 section/comparison locator groups. Contents compared with its ten cited modules and their dependency arrangement: independent. Layer 3 combines masks, peers and the mesh; Layer 4 joins the guard and probe interfaces; Layer 5 joins budgets with scale comparisons. The order from hearing to branch stability and from mesh transport to guards is forced by Needs lines 251, 378, 418 and 437, not by manuscript chapter order.

**Research link:** OpenAI (2026), OAI26lib, proves Hear.ev, stable_br, play, Attuned.radix and probe_eq. The README connects them through RestrictionToSynchronizedIntervalsPartVIII to the stated elliptic rank, zero-location and Tate–Shafarevich finiteness programme. This connection rests on the README, the opened formal-library text and Part VIII's filed use; it is not a claim of refereed publication.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers OAI26lib's unpublished status and its publication, personal-mathematics and fit tests. The four headlines and central notions occur in openai/math. The field is mathematics: internal length categories serving number theory. The elementary added variants connect directly to pinned ring and real-logarithm APIs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The plan omits the four width hypotheses from the comparison of graph masks.

   The package worker would receive a stronger target than the cited theorem supplies. In `packages/RestrictionToSynchronizedIntervalsPartIV/design/plan.json`, target 3.7, line 440, clause (d) asserts monotonicity and equality under the two approximate comparisons without requiring x, x′, y and y′ to be widths. The target's separate hypotheses list does not supply those requirements; the widths in clause (c) belong to that clause. In OAI26lib, ER/Rebase/MM.lean, `MM_width_le` and `MM_width` explicitly take four Width arguments (lines 75–87 of the extraction). The route uses both width-restricted monotonicity of v and width-restricted compatibility of evaluation. RestrictionSpacesOfStationsPartIII §1.3(c), in `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md`, line 187 at pull request 9112's head, likewise requires widths.

   Prefix clause (d) with “For widths x, x′, y and y′”, exactly as the README's 3.7(d), line 285, already does. Approximate comparison alone does not supply these hypotheses: setting all four parameters to the nonmoderate horizon makes each comparison difference zero while none is a width. This is a domain test, not a counterexample to equality of an object with itself; it shows why the missing assumptions cannot be inferred. The repaired statement agrees with the source and with the filed text, board issue 42330 §7(d).

2. **F02** (P2) The plan calls every guard-index factor nonempty without assuming that the bit count is positive.

   The plan's target 4.11, line 685 of `packages/RestrictionToSynchronizedIntervalsPartIV/design/plan.json`, appends “(nonempty factors)” to the product defining Guards(k, N). Here k is arbitrary; k > 0 occurs only in the subsequently defined rig. At k = 0, the factor [k] is empty, so both Sel(0, N) and Guards(0, N) have cardinality zero. The later rig condition cannot establish a property of this unrestricted definition. OAI26lib, ER/Dense/Rig.lean, defines the products at lines 22–26 and gives nonemptiness only for Ports, paddles and mesh nodes at lines 28–31; its proof of `play` obtains an inhabitant of [k] from `rig.pos` at lines 93–94.

   Replace the parenthesis with “Ports, paddles and Nodes(N) are nonempty; [k] is nonempty when k > 0.” This retains the unrestricted index construction and its zero value, while supplying every factor needed under a rig. The README's 4.11(a), line 404, already distinguishes the three unconditional factors, as does the filed text, board issue 42330 §11(a). At k = 0 the repaired claim leaves Guards empty; at k = 1 every listed factor has an inhabitant.

**Summary.** Two local changes are needed in the machine-readable plan: restore the width hypotheses of the mask comparison and restrict the assertion that the guard factors are nonempty. The README already states both points correctly, and all the earlier findings, small corrections and format notes are repaired. There are two P2 findings, no small corrections and no format notes.

## Earlier remarks checked individually

All locations below are in `packages/RestrictionToSynchronizedIntervalsPartIV/design/README.md`. Earlier remark identifiers are kept here solely to identify the repairs; neither new finding re-raises an earlier one.

| Earlier remark | Repaired passage and evidence | Outcome |
| --- | --- | --- |
| F01, copied description of manuscript slots | Item 3, line 581, now says “each slot s with s.b, 1/s.a and s.t moderate and ℓ_s ≤ .58.” Compared with OAI26TSF Theorem 17.17(i), printed p. 472: the four conditions are preserved without the former nineteen-word run. The neighbouring seven manuscript comparisons were read again. | Repaired |
| C01, natural subtraction in allowances | 2.5(c), line 222: “the difference k−j taken in ℝˢ (negative for j > k)”. At k = j = 0 the next allowance is x − 1, not x; the step inequality has slack 1 − 2/n. The plan's allowance description also specifies real subtraction. | Repaired |
| C02, padding planned for Lean | Conventions, line 83: “The roadmap's Lean file therefore states no theorem”; it names all four headlines and their missing carriers. The two general ring clauses remain README targets. | Repaired |
| C03, wrong carrier for synchronization | Summary, line 3: “is attuned, and the zone of its spread is a radix-synchronized cut.” Compared with 4.13(c) and RestrictionSpacesOfStationsPartIII §2.10: RadixSync is applied to the zone, not to U in Sub V(1). Layer 4 examples and the plan use the same distinction. | Repaired |
| N01, default mesh slot | 3.9 Check, line 361, specifies the standard default band (1, 2). Its length 1 exceeds the test interval's 1/(2N), so the default cannot fit either. | Repaired |
| N02, Check-only prerequisites | Needs lines 229, 437 and 532 include the missing branch-action, section-page and dial citations. Line 497 expressly calls 3.7(b) a comparison only, outside the route of 4.14. No cycle results. | Repaired |
| N03, branch laws and nonlive slots | 3.10 Check, line 384, cites ColdPage (3)–(6), (9) and (13), all for live slots, and says that a nonlive plus slot is tuned once heard. Read against RestrictionSpacesOfStationsPartII §3.9 and the definition in 3.10(b). | Repaired |

The earlier two questions are resolved too. OAI26TSF's proof of Theorem 18.10, printed p. 490, expressly uses the infinitude of B0; line 585 now gives that locator. The filed text of RestrictionToSynchronizedIntervalsPartVIII §12(b), and its accompanying route, carry synchronization to exact zero height and exact invariance in the middle system, then apply this part's guard theorem. Neither comparison is a new prerequisite of this design.

## Verified sound

The review covered all sixteen numbered sections, their definitions, theorem clauses, routes and Checks, the seven manuscript comparisons, the plan and the seventeen numbered sections of the filed text. All fifteen seeded targets were read at their source locators; 2.4 was also reviewed. No author-flagged unverified locator was found. The two findings concern the plan; the README's corresponding mathematics is supported.

The computations below use finite algebra or vector-space models where indicated. Numerical examples for formulas involving hyperfinite parameters test the displayed arithmetic; they do not purport to satisfy the station's infinite-scale assumptions. Source-signature checks, separate from these examples, verify those assumptions.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), plus slots and port margin | Bands (1, 2) and (1/bar, 2/bar), thickness 1; loft 3 and 1/2 | First band has 1/a = 1; second has 1/a = bar > slotCap but ≤ bar². The margin loft² + 2 − (loft + 1) is 7 and 3/4. | Live implies plus, not conversely; positive port margin. | None |
| 1.1(b)–(c), jingle and listening | i = 0; zero subobject | base⁰ = 1, so jingle(0) = vx(1, ports, 1); every image of 0 is 0, and the join of these images is 0. With base^(i+1), the first coefficient would be base. | Correct low-digit convention; listening uses Pages and plus, not fullness. | None |
| 1.2, leakage and its step | Distinct lines S and P in a plane; zero reach | D(S, P) = 1 − 0 = 1 and D(S ∨ P, P) = 2 − 1 = 1. Reversing D gives D(P, S ∨ P) = 0 while D(P, S) = 1. Zero reach gives spill = 0. | Correct direction; reversed leakage breaks the join identity. | None |
| 1.3(a), all widths | x = 0 and 5/2; trial spill sequence (0, 1, 0, 1) | Natural floor plus one gives 1 and 3. For F = −spill at N = 3, the upward-spill steps give 3(0 − 1) = −3 ≤ −1; the step law instead forces each such left side ≥ 0. Hence final spill ≤ 0, combined with spill ≥ 0 gives 0. | The discrete mean-value argument needs the step law and produces zero leakage. | None |
| 1.3(b), vertical stability | Height(A) = 1/2 | At equal widths the Pass inequality would require μ + 1/2 ≲ μ; at target width μ + 1/2 it reads μ + 1/2 ≤ μ + 1/2. | Enlarged width is essential and is present. | None |
| 2.4, binary labels and centrality | Label 5; label 6 at j = 1; matrix ring; zero ring | Bits of 5 are (1, 0, 1, 0). For a 4-periodic reel, 6 mod 4 = 2 and a(0) + (a(2) − a(0)) = a(2) = a(6); for a(i) = i, 2 ≠ 6. In M₂, E₁₂E₂₁ = E₁₁ ≠ E₂₂ = E₂₁E₁₂, but either bit 0 or 1 commutes with both. In the zero ring both sides are 0. | Beat hypothesis and central bit values are exactly what is needed; no commutative-ring restriction. | None |
| 2.4(c′), unpacking | Constant label on two points with A-values 0 and 1; empty type | Equal labels would force a(f(σ)) = a(f(τ)), whereas requested values are 0 and 1. For the empty type the image is empty, so the stated requirement to choose each reel value in that image fails. | Injectivity and nonemptiness are substantive. | None |
| 2.5, scalar action and allowances | Scalars 0, 1; k = 3; k = 0, j = 5 | Both scalar and branch maps are respectively 0 and id. Allowances at j = 0, 1, 2, 3 are x + 3/4, x + 1/2, x + 1/4, x. At k = 0, j = 5, consecutive allowances are x − 5 and x − 6: gap 1, versus gap 0 with truncated subtraction. | Repaired subtraction is correct beyond j = k; 2/n ≤ 1 fits the real gap. | None |
| 2.6, branch stability | k = 2; noninjective labels; denominator 2 | Descent allowances are h, h + 1/3, h + 2/3. Constant labels give all bits 0 and cannot distinguish branch values 0 and 1. Clearing a scalar 1/2 by 2 gives 1, with height 0. | Fit and nonzero denominator clearing are used; the injective action preserves leakage. | None |
| 3.7(a)–(b), masks | A = 0; y = μ_s | Equation becomes 0 = ev(s, y)(a₂), giving v(x) × ker(ev). At y = μ_s, ev = id, kernel = 0 and mask height = 0 + 0 = 0. | Correct coordinate order and height formula. | None |
| 3.7(d)–(e), changes of widths and slots | Equal admissible widths; all parameters H; identity slot restriction | At x = x′ = y = y′ = 1, both differences are 0 and masks coincide. At all four parameters H, differences are still 0 but Width is false. For t = s, dimension difference and restriction kernel dimension are 0. | README has the four width assumptions; the plan does not. Horizon test distinguishes admissibility from approximate comparison. | R01 |
| 3.8, logarithms and peers | x = ε, y = 2ε; separated narrow bands | Log difference is log 2, reciprocal difference is 1/(2ε), although x − y is tiny. Bands (1, 1 + ε) and (1 + 2ε, 1 + 3ε) have max left endpoint 1 + 2ε > min right endpoint 1 + ε. | Reciprocal moderation and lower size of μ exclude the two false variants. | None |
| 3.9, rounding and default | N = 10, x = .37 and 10; inward rounding; N = 0 | Brackets are [.3, .4] and endpoint index 100 = N². Rounding (1.05, 2.1) inward gives (1.1, 2.1), with 2.1 ≤ 2.2; taking left endpoint 1 would give 2.1 ≤ 2, false. N = 0 has one axis point, tick = 0/0 = 0; the rounding theorem excludes it. | Bounds and N > 0 correct. | None |
| 3.9(c), repaired default exclusion | Interval [1, 1 + 1/(2N)] for infinite N | Its length is 1/(2N) < 1/N, so there is at most one tick. Default band length is 1 > 1/(2N), so it also cannot fit. | Both valid and default nodes covered. | None |
| 3.10, transport of stability | Surjective map dimensions 2 → 1 versus 2 → 2; residue μ = 0 | Kernel dimensions are respectively 1 and 0. For residue μ = 0, ambient dimension is 0 and its only subobject is 0 = top. | Equal residues are necessary for injectivity; zero-residue case is handled directly. | None |
| 4.11, selectors and guards | depth 2, k = 3, N = 1, ports 11; k = 0 | 4·24·3·8·121 = 278784. At k = 0 the same product is 0, and [0] has no element; at k = 1 its cardinality is 1. | Four tags, two port factors; unconditional nonemptiness in the plan is false. | R02 |
| 4.12, guard theorem | U = 0 and U = V(1); k = 0 | Every endomorphism has image(0) = 0 and image(top) ≤ top; both cut heights are 0. A rig requires k > 0; the dial also has logUnit(n)·W ≥ 2 > 2⁰ = 1. | Boundary cuts are attuned; empty menu cannot invoke the theorem. | None |
| 4.13, spread and radix | Bottom and top full cuts | Bottom mass = dim 0 = 0. Top mass = unit, and dim(spread top) = res(W)·unit. Width-x restrictions have dimensions 0 and res(x)·unit, respectively. | Source and supplier RadixSync fields use the zone of spread, not U itself. | None |
| 4.14, probe | loft 3, μ_s = log 2; zero cart, bottom and top cuts | ports = 11, cuff = 11 − log 2 ≈ 10.30685, and μ_s + cuff = 11 exactly. At f = 0 the first map is (u, v) ↦ ev(s, c.y)v; both sides of the bottom-cut formula are height(ker ev). At top both heights are 0. | Exact padding gives the link isomorphism; probe has the claimed height. | None |
| 5.15, depth, winding and notch | lanes 3, degree 2; degree 4; n = 10, E = 3; k = 0 | depth = 2; 2 log 2 ≈ 1.386 ≤ log 6 ≈ 1.792. Four labels fit below 2² = 4, not below 2¹ = 2. logUnit(10) = 14; 14·3 = 42 ≤ 64 = 2⁶, and log 60 ≈ 4.094 ≤ 6 log 2 ≈ 4.159. At k = 0, log k = 0 and guard count = 0. | Bounds, junk logarithm and empty-menu budget are consistent. | None |
| 5.16, horizon and named scales | y = 10, x = 5 exp 10; j = 0 versus j ≥ 1 | log x ≈ 11.609 lies between 5 and 20. In the actual infinite-scale argument the ratio is bounded below by idx/(C log 2·log log l), which exceeds every fixed real bound. At j = 0, log Slack₀ is comparable to l, exceeding l/log log l. | Positive j is required. Slack₁ ≺ precision gives log Cloud₁ = Slack₁ ≺ precision = log ceiling, the stated thinness comparison. | None |

### Source verification

The library locators below are relative to OAI26lib's `lean/OAI/NumberTheory/EllipticRank` at commit 25d68c0. They are declaration locators, not printed-page citations. I read their signatures, surrounding variables and proof bodies as text; no source code was executed. Source offsets in the filed text precede the extraction's offsets by four lines in several files; the design correctly uses declaration names instead.

| Targets | Source opened | Hypotheses and conclusions checked |
| --- | --- | --- |
| 1.1–1.3 | Dense/Echo.lean: Live.offstage, Extra.ports, matinee, session, jingle, voice, listen, Hear, listen_br, Hear.low, Hear.shift, noise, Hear.step, Hear.ev, Hear.ver | Live versus plus; Pages versus PlusPage; fullness; target and source of voices; every Width x; integral moderate-height vertical action. In particular Hear.shift does not require PlusPage, and Hear.low does. |
| 2.4 | Dense/Ribbon.lean: gate_comm, Fit, Beat, split, flat, calm_iff, gate_calm, gate_cheap, unpack, CalmReel.cheap/fst/diff/wind | Finite nonempty Galois index, injective bounded label, beat at j + 1, central 0/1 matrices, the two 1/n losses. Added general ring clauses were checked directly. |
| 2.5–2.6 | Dense/Harp.lean: scansion, phrase, toll, toll_mod, toll_step, stable_ok, stable_br | Moderate scalar, fork children and order of the three maps, real subtraction, j ≤ k for moderation only, fork-readiness and both page classes for stability. |
| 3.7 | Rebase/MM.lean: mem_MM, mem_ev_ker, MM_zero, ht_MM_zero, ev_view, MM_width_le, MM_width, MM_slot | Plain or nonplain plates; Pages/live where required; four Width binders; t ≤ s, equal μ at G and CheapB for changing slots. R01 is the sole discrepancy in the plan. |
| 3.8 | Rebase/Peer.lean: log_close, inv_close, Peer, ell, mu, nu, self, meet, MM_peer | Positive arguments, moderate reciprocal; lower bound on μ; meet stays a slot; widths and CheapB for peer masks. Added general logarithm clause has the explicit argument in 3.8. |
| 3.9–3.10 | Dense/Bench.lean: Axis, Row, step, round, shape, chair, shaped, log, inside, Extra.inner, inner_res, Tuned, tune | N > 0 for rounding; arbitrary N for the index; fallback slot; nonzero residue in inside; full U and PlusPage for transport; live-only branch action. |
| 4.11–4.13 | Dense/Rig.lean: Selector, Guards, Nonempty instances, Rig, branchChoice, pick, select, alarm, Attuned, play, spread_mass, Full.strut, Attuned.radix | Only three unconditional Nonempty instances; rig.pos; exact height zero and all guards; mass/strut do not gain unnecessary page assumptions; eight RadixSync fields. R02 is the plan's extra assertion. |
| 4.14 | Dense/Sleeve.lean: cuff, Load, closeUp, issueCols, tube, cuff_width, close_bij, tube_surj, packed, reach_ht, pocket, probe_eq, spread_bot, probe_zero | Small Quota, Pages, client/cart, full U and height zero; no PlusPage assumption; exact cuff sum and tube source/target. |
| 5.15 | Dense/Trim.lean: log_nmod, polar, runner, depth_bound, windup, notch_span, guardTrim | Pocket g ≤ G; E > 0; all four moderate count parameters; natural k = 0 allowed in budgets. |
| 5.16 | ScaleOracle.lean: step, slow, log_horizon, log2_horizon, log3_horizon, slack_precision, low_slack, cloud_thin | Fixed index, positive infinite logarithms, standard j > 0, precision versus ceiling. |

The manuscript comparisons were verified at OAI26TSF Theorem 17.15, printed p. 467; Definition 17.16 and Theorem 17.17, p. 472; Definition 18.1, p. 476; Definition 18.9, p. 489; the proof of Theorem 18.10, p. 490; and OAI26BSD Definition 3.62, p. 85. The printed running heads and theorem/definition labels agree with the citations. These comparisons do not supply any theorem in the dependency graph. The retained distinction between negligible tests in the manuscript and exact invariance in this part is substantive and correct.

### Suppliers, ownership and pinned declarations

The six open suppliers were read at the supplied heads: RestrictionSpacesOfStations, pull request 9131, cbeab32; RestrictionSpacesOfStationsPartII, 9230, c369113; RestrictionSpacesOfStationsPartIII, 9112, cd41dea; InterpolationAtRetainedPlacesPartII, 9347, a2333eb; InterpolationAtRetainedPlacesPartIII, 9349, b7018da; ExtractionOfGaussianFlags, 9330, 33b19a5. The remaining suppliers were read as board designs; the accepted designs for RestrictionToSynchronizedIntervals and its Part III were read on the board's main branch. Existence was checked against the package index and branch content, not inferred from a failed resolver lookup.

| Supplier and sections consumed | Evidence opened | What it supplies |
| --- | --- | --- |
| HyperfiniteLengthCategories §§2.5, 3.6, 4.9, 4.11 | `packages/HyperfiniteLengthCategories/design/README.md`, lines 204, 248, 382, 442 | Transfer, internally finite [n], internal maps and composition of legal operations. |
| HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 5.14 | Its design README, lines 647, 697, 883, 955, 1470 | The four growth relations, scales, moderate/tiny calculus, residues, smallness and the named sequences. |
| HyperfiniteLengthCategoriesPartIII §§2.5, 2.8, 3.9, 3.12–3.14, 4.16 | Its design README, lines 222, 316, 391, 463, 498, 522, 615 | Pins, leakage, dimensions, maps, injectivity, preservation of leakage and copairings. |
| HyperfiniteLengthCategoriesPartV §1.1 | Its design README, line 35 | Precision, ceiling, low and thin. |
| VerticalFluxReduction §1.1 | Its design README, line 110 | Z_G and its natural scalar action. |
| RestrictionSpacesOfStations §§1.5–1.7, 3.13, 5.19 | Its README at the named head, lines 159, 181, 212, 460, 631 | Galois station field, slots, station hypotheses, whole objects, height products and height-zero closure. |
| RestrictionSpacesOfStationsPartII §§1.1–1.4, 2.7, 3.8, 3.9, 3.13, 3.16, 5.19 | Its README, lines 52, 83, 112, 138, 230, 270, 293, 424, 501, 625 | Widths and matrix tests, coordinates, plates, the pages, MM and plus slots. These definitions are imported, not newly owned here. |
| RestrictionSpacesOfStationsPartIII §§1.1, 1.3–1.5, 2.7–2.10 | Its README, lines 121, 177, 214, 236, 332, 355, 372, 399 | Clearing denominators, section/branch/evaluation consequences, grids, bills, quotes/carts, Sync and RadixSync. |
| RestrictionToSynchronizedIntervals §4.12 | `packages/RestrictionToSynchronizedIntervals/design/README.md`, line 467, on the board's main branch | Pocket scale, with 1 ≺ log H at its scale. |
| RestrictionToSynchronizedIntervalsPartIII §§1.3, 1.7, 2.11, 3.12, 3.13, 4.15, 5.16–5.18 | Its design README on the board's main branch, lines 181, 286, 391, 426, 450, 516, 556, 581, 608 | Scalar naturality, discrete mean value, readiness, fork descent, module action, paddles, marquees, cursors/links, reaches/fullness/parcel/cue/dial. |
| InterpolationAtRetainedPlacesPartII §1.9 | Its README, line 223 | logUnit, base and canopy. |
| InterpolationAtRetainedPlacesPartIII §1.1 | Its README, line 63 | Integer tables and their compatibility with track; the marquee's table clause supplies the bridge. |
| ExtractionOfGaussianFlags §1.1 | Its README, line 59 | Internal powers of objects, subobjects and maps. |

All route inputs and Needs citations resolve to these sections or to earlier targets. The manuscript-only comparison to Part VIII was checked separately against its filed §12(b); it is not an upward supply edge. There is no planned supplier addition, undeclared gap or “must provide” contract. The short-number concordance maps to the suppliers' actual heading ids.

At the pinned Mathlib revision 9a422c5, I opened the following declarations, including their surrounding binders:

| Declaration | File and line at the pin | Check relevant here |
| --- | --- | --- |
| Function.invFun; Function.leftInverse_invFun | `Mathlib/Logic/Function/Basic.lean`, 521, 546 | Nonempty domain and injectivity; no surjectivity assumption. |
| Nat.floor_le; Nat.lt_floor_add_one; Nat.le_ceil; Nat.ceil_lt_add_one | `Mathlib/Algebra/Order/Floor/Semiring.lean`, 47, 63, 179, 357 | Natural floors/ceilings and the sign assumptions used in rounding. |
| Real.log_nonneg; Real.log_le_sub_one_of_pos; Real.log_le_self | `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`, 215, 309, 318 | Respectively x ≥ 1, x > 0, x ≥ 0. The natural-zero case uses log 0 = 0 separately. |
| NumberField.Embeddings.card | `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`, 61 | Number field and algebraically closed characteristic-zero target. |
| IsGalois.card_aut_eq_finrank | `Mathlib/FieldTheory/Galois/Basic.lean`, 106 | Finite-dimensional Galois extension. |
| Nat.pow_log_le_self | `Mathlib/Data/Nat/Log.lean`, 170 | Nonzero argument; the coordinate type here is nonempty. |
| Fintype.equivFin | `Mathlib/Data/Fintype/EquivFin.lean`, 79 | Finite enumeration. |
| Nat.mod_mod; Nat.mod_mod_of_dvd | Lean 4.37.0-rc1 `Init/Data/Nat/Lemmas.lean`, 834; `Init/Data/Nat/Dvd.lean`, 113 | Idempotence of remainder and divisibility-based reduction. |
| Nat.testBit; Nat.testBit_eq_decide_div_mod_eq | Lean 4.37.0-rc1 `Init/Data/Nat/Bitwise/Basic.lean`, 147; `Init/Data/Nat/Bitwise/Lemmas.lean`, 133 | Zero-based bit index agrees with division by 2^i followed by remainder modulo 2. |

Searches by the objects, as well as their names, in both pinned libraries did not find the internal scales/plates/marquees/cuts required to state these headlines. Tau Ceti's classical length-category material is not this internal length-category construction. Searches across main, the board packages and the open roadmaps found no second owner for the hearing, guard, mesh-transport or probe theorems. Generic rings, inverse functions, floors and logarithm inequalities are cited rather than separately planned as library work. This roadmap is not a second copy of a roadmap on main; no conflicting open revision or dropped cited id was found.

Overlap check: read RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartV. MM and plus slots belong to RestrictionSpacesOfStationsPartII; section/branch/evaluation laws, quotes/carts and Sync/RadixSync belong to RestrictionSpacesOfStationsPartIII; integer tables belong to InterpolationAtRetainedPlacesPartIII. InterpolationAtRetainedPlacesPartIV builds concrete sections and slots and proves their pages, while this roadmap assumes those pages; Part V proves the performance. Their scopes supply no duplicate hearing, guard or probe target. The closest lists for main vocabulary and for result headings were empty.

### Dependency checks

The dependency check returned:

```text
candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
depcheck: 162 roadmaps, 931 edges, 0 problem(s)
```

No UPWARD or CYCLE was reported. Being absent from the order at design stage is expected. The section check reported 73 UNRESOLVED references to seven suppliers whose board designs were opened above, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED. Its output is recorded below. These are resolver-coverage failures, not absent mathematical suppliers: each cited id exists and gives the stated input in the board design. No tooling or merge-order file was changed.

| Section-check output (verbatim) |
| --- |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:102: HyperfiniteLengthCategories §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:102: HyperfiniteLengthCategories §4.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:102: HyperfiniteLengthCategoriesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:102: HyperfiniteLengthCategoriesPartIII §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:102: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:102: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:132: HyperfiniteLengthCategoriesPartIII §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:132: HyperfiniteLengthCategoriesPartIII §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:132: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:132: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:132: RestrictionToSynchronizedIntervalsPartIII §5.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:132: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:154: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:154: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:154: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:154: RestrictionToSynchronizedIntervalsPartIII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:154: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:200: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: RestrictionToSynchronizedIntervalsPartIII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: RestrictionToSynchronizedIntervalsPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: RestrictionToSynchronizedIntervalsPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: RestrictionToSynchronizedIntervalsPartIII §5.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:229: VerticalFluxReduction §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:251: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:251: HyperfiniteLengthCategoriesPartIII §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:251: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:251: RestrictionToSynchronizedIntervalsPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:251: RestrictionToSynchronizedIntervalsPartIII §5.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:296: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:296: HyperfiniteLengthCategoriesPartIII §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:296: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:296: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:322: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:322: HyperfiniteLengthCategoriesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:322: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:353: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:353: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:353: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:378: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:378: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:378: HyperfiniteLengthCategoriesPartIII §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:378: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:378: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:418: HyperfiniteLengthCategories §3.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:418: HyperfiniteLengthCategories §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:418: HyperfiniteLengthCategories §4.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:418: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:418: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:437: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:460: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:460: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:492: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:492: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:492: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:492: RestrictionToSynchronizedIntervalsPartIII §5.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:492: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: HyperfiniteLengthCategoriesPartII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: RestrictionToSynchronizedIntervals §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: RestrictionToSynchronizedIntervalsPartIII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: RestrictionToSynchronizedIntervalsPartIII §2.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: RestrictionToSynchronizedIntervalsPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:532: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:557: HyperfiniteLengthCategoriesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:557: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:557: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartIV/README.md:557: HyperfiniteLengthCategoriesPartV §1.1: no roadmap has that name |
| sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da) |
| sections: 73 finding(s) against b5fa11bdffc5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |

### Headline acceptance and downstream use

The four headline groups are hearing at every width and vertical stability (1.3), branch stability (2.6), the guard theorem with radix synchronization (4.12–4.13), and the probe law (4.14). There is no Suggested.lean in this design. Line 83 plans an empty acceptance file with all four groups and their missing carriers named in its module docstring. This is consistent with the pins: the carriers are planned by supplier roadmaps and cannot be imported from roadmap acceptance files. No stand-in theorem, sorried data or option override is proposed. The one-tactic probe has zero sorried declarations to test; the former plan to pad the file with the elementary ring clauses has been removed. No backticked identifier is presented as a locally declared headline. Elaboration: not available (this lane does not elaborate; no Lean command was run).

For direct downstream use I took the three clauses used by Part VIII's filed §12 and the README's Downstream consumers: the guard implication, the radix-synchronized spread with its mass, and the probe equality. Their providers fit as follows.

Downstream use: guard implication, 7 clauses: plain plates/Pages/PlusPage → RestrictionSpacesOfStationsPartII §§2.7, 3.16, 5.19; marquee and reaches → RestrictionToSynchronizedIntervalsPartIII §§5.16–5.18; fit and bit labels → 2.4; positive k/dial/large mesh rig → 4.11(b); endomorphism menu → 4.11(c); zero height and every-guard invariance → explicit hypotheses of 4.12; full/heard/stable conclusion → 4.12 via 1.2, 2.6, 3.10 and the dial theorem.

Downstream use: radix-synchronized spread and mass, 5 clauses: the zone of spread U → RestrictionToSynchronizedIntervalsPartIII §5.16; attuned U → 4.11(d), provided by 4.12; cut/grid/rolls carrier and eight fields → RestrictionSpacesOfStationsPartIII §§2.7 and 2.10; the eight laws → 4.13(c), using 1.3 and 3.10 for evaluations and branches; mass = dim U → 4.13(a). The table action in the second law comes from InterpolationAtRetainedPlacesPartIII §1.1 and the marquee table clause, not from a free arbitrary action.

Downstream use: probe equality, 6 clauses: small Quota and client/cart → RestrictionSpacesOfStationsPartIII §2.9 and the explicit smallness hypothesis of 4.14; tube source and surjectivity → 4.14(a); U full of zero height → explicit hypotheses of 4.14(d); preimage of U^Ports → ExtractionOfGaussianFlags §1.1 and 4.14(c); height and spread → RestrictionSpacesOfStations §5.19 and RestrictionToSynchronizedIntervalsPartIII §5.16; costCart at the spread zone and equality → 4.14(d), with bill/maskCols supplied by RestrictionSpacesOfStationsPartIII §§2.8–2.9. PlusPage is not needed here.

### Fidelity to the filed text

The comparison is with board issue 42330, sections §1–§17. The section numbering concordance preserves the old short ids and subjects. Status T1, the formal-development status and the exact named source declarations remain; the extra clauses are distinguished from that status. The README carries all filed sections. R01 and R02 record the two strengthenings introduced by the plan's condensed statements.

| Filed section, board issue 42330 | Design location | Result |
| --- | --- | --- |
| §1 | 1.1 | Reworded; all three clauses, status and citations carried. |
| §2 | 1.2 | Reworded; noise renamed spill, without changing its formula or hypotheses. |
| §3 | 1.3 | Reworded; both all-width and vertical claims carried. |
| §4 | 2.4 | Reworded; filed station-specific assertions retained alongside general ring additions. |
| §5 | 2.5 | Reworded; real subtraction makes the filed allowance precise, as the earlier C01 requested. |
| §6 | 2.6 | Reworded; both stability clauses and denominator clearing retained. |
| §7 | 3.7 | Reworded correctly in README; plan clause (d) omits the filed width hypotheses: R01. |
| §8 | 3.8 | Reworded; peer and mask assertions retained, general logarithm clause added separately. |
| §9 | 3.9 | Reworded; row/step renamed Nodes/tick; same mesh and fallback. |
| §10 | 3.10 | Reworded; injective restriction and tuned transport carried. |
| §11 | 4.11 | Reworded correctly in README; plan broadens the filed nonemptiness claim: R02. |
| §12 | 4.12 | Reworded; same rig, exact height/invariance and attuned conclusion. |
| §13 | 4.13 | Reworded; mass, strut and radix synchronization carried on the same objects. |
| §14 | 4.14 | Reworded; source/tube renamed, with client, quota, fullness and height hypotheses intact. |
| §15 | 5.15 | Reworded; pocket, winding, notch and guard-count bounds retained. |
| §16 | 5.16 | Reworded; same index, positive j and precision/ceiling claims. |
| §17 | What the manuscripts state | Reworded; seven comparisons, statuses and source distinctions retained; earlier F01 wording repair changes no mathematics. |

Filed text: 17 sections compared; departures: R01, R02 (plan only; none in the README).

## Beyond the filed text

The three expressly added clauses are general binary-label identities over any ring, unpacking of a bounded injective label over a nonempty type (2.4(a′), (c′)), and the general logarithm comparison (3.8(a′)). They leave the filed versions beside them. Other additions are explanatory routes, convention witnesses, negative controls, the supplier concordance and the acceptance-file plan. The added ring statements need no commutativity; bits are central 0 or 1, and the subtraction is ring subtraction. The added logarithm route uses positivity and moderate reciprocal bounds explicitly.

Source independence: 28 passages compared with 3 sources (the 16 section-locator groups, seven manuscript comparisons and five additional convention/route passages); no remaining copied prose found. Largest share OAI26lib, 16 of 23 section/comparison locator groups. Contents compared with its ten cited modules and their dependency arrangement: independent. Layer 3 combines masks, peers and the mesh; Layer 4 joins the guard and probe interfaces; Layer 5 joins budgets with scale comparisons. The order from hearing to branch stability and from mesh transport to guards is forced by Needs lines 251, 378, 418 and 437, not by manuscript chapter order.

Research link: OpenAI (2026), OAI26lib, proves Hear.ev, stable_br, play, Attuned.radix and probe_eq. The README connects them through RestrictionToSynchronizedIntervalsPartVIII to the stated elliptic rank, zero-location and Tate–Shafarevich finiteness programme. This connection rests on the README, the opened formal-library text and Part VIII's filed use; it is not a claim of refereed publication.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers OAI26lib's unpublished status and its publication, personal-mathematics and fit tests. The four headlines and central notions occur in openai/math. The field is mathematics: internal length categories serving number theory. The elementary added variants connect directly to pinned ring and real-logarithm APIs.

## Not verifiable

- Elaboration and mechanical binder/one-tactic probes: not available in this design lane. There is no acceptance file yet; its planned treatment of missing carriers was checked by reading the pins and suppliers.
- OAI26lib was inspected as source text at the recorded commit, not built. Closed proof bodies were located; this review makes no independent claim that the entire external development builds or is axiom-free.
- The repository's licence text was not independently inspected; the manifest records Apache-2.0. No external Lean declaration was copied into a local acceptance file.

Automatic checks set aside as false positives: the 73 section-check UNRESOLVED lines for the board designs HyperfiniteLengthCategories (10), HyperfiniteLengthCategoriesPartII (15), HyperfiniteLengthCategoriesPartIII (16), HyperfiniteLengthCategoriesPartV (1), VerticalFluxReduction (1), RestrictionToSynchronizedIntervals (1) and RestrictionToSynchronizedIntervalsPartIII (29). The supplier table identifies the texts, exact sections and inputs read. No missing-source request is outstanding.

## Source issues

- none

## For the human reviewers

- Licence: `sources.toml` records Apache-2.0 for OAI26lib and the two manuscripts. The licence text itself was not inspected. This design has no copied Lean declarations; any later reuse of external signatures should be checked against that licence.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f25ae0a617a75dfe908cffdbc8596dd13e54ef9a", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartIV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
