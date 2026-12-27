<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47424#issuecomment-8110487985 -->
Review (claude) of f59a6b0

Verdict: accepted

**Source independence:** 22 passages compared with 2 sources (OAI26lib, OAI26BSD), none shared; largest share OAI26lib, cited in the Locators of 23 of 23 sections (OAI26BSD in 7); contents compared with the folder tree of OAI26lib: independent (each layer draws on several folders; the order 5.13 → 5.14 → 5.15 → 5.16 → 6.17 is forced by the *Needs:* lines).

**Research link:** Layers 4–6 state stations, renders and the rendering contract, a hypothesis of the arrangement theorem of the OpenAI formal development (OpenAI, 2026) toward statements on elliptic L-functions; Layer 0 is the ordered-field form of proximal maps and barycentres in CAT(0) spaces (Sturm, as CATZeroSpaces cites it). Rests on the README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math at commit 25d68c0, unrefereed), which carries Layers 1–6 and, over R_g, Layer 0. Field: mathematics, from the files read. No source is the pull-request author's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no departure from the filed text, the Lean file elaborates with `sorry` as its only warning, and none of its nine theorems closes in one tactic. The two supplier units (CATZeroSpaces §3.5 and GraphConnectivityAndFlows §4.5) are true as stated; I rederived both, including the Reshetnyak step, from their own hypotheses. There are four small corrections and two format notes, none blocking; the most useful is that the route of CATZeroSpaces §3.5 can be made independent of a section that another roadmap has only planned.

Source independence: 22 passages compared with 2 sources (OAI26lib, OAI26BSD), none shared; largest share OAI26lib, cited in the Locators of 23 of 23 sections (OAI26BSD in 7); contents compared with the folder tree of OAI26lib: independent (each layer draws on several folders; the order 5.13 → 5.14 → 5.15 → 5.16 → 6.17 is forced by the *Needs:* lines).

Research link: Layers 4–6 state stations, renders and the rendering contract, a hypothesis of the arrangement theorem of the OpenAI formal development (OpenAI, 2026) toward statements on elliptic L-functions; Layer 0 is the ordered-field form of proximal maps and barycentres in CAT(0) spaces (Sturm, as CATZeroSpaces cites it). Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math at commit 25d68c0, unrefereed), which carries Layers 1–6 and, over R_g, Layer 0. Field: mathematics, from the files read. No source is the pull-request author's.

## Small corrections

## C01 — The route of CATZeroSpaces §3.5(ii) cites a Layer 1 section that CATZeroSpaces does not have yet, although the inequality it takes from there follows from the unit's own hypotheses in a few lines

The unit `additions/penalised-barycentres-ordered-field.md` closes its second statement with "Reshetnyak's inequality … (the section on metrics with values in an ordered field at the end of Layer 1, its clause (ii))", and its *Needs:* line names that section. CATZeroSpaces on main has Layers 1.1–1.3 only, all for real distances; the section is planned by the accepted design of HyperfiniteLengthCategoriesPartVI (its plan lists it as a section its package adds), and no package or open roadmap has written it. The citation is the filed one (board issue 42327, §5, addition A1), and HyperfiniteLengthCategoriesPartVI is earlier in the merge order, so this is no departure and no upward edge; but a reader of CATZeroSpaces §3.5 finds the section only once the other addition has landed, under whatever title and clause letter it then has.

The unit's own remark that the inequality needs "the triangle inequality alone" is right, and the derivation fits in the route. For `m = p_t(x₁, x₃)`, the hypothesis at `z = x₂` and `z = x₄` and `d(x₂, x₄)² ≤ d(x₂, m)²/(1 − t) + d(x₄, m)²/t` (triangle inequality and `(u + v)² ≤ u²/(1 − t) + v²/t`) give, for `0 < t < 1`,

    d₁₃² + d₂₄² ≤ d₁₂² + d₃₄² + (t/(1 − t)) d₂₃² + ((1 − t)/t) d₄₁².

At `t = d₄₁/(d₂₃ + d₄₁)` (both positive) the last two terms are `2 d₂₃ d₄₁`; if one of them is 0, the unit's own `le_of_forall_pos_le_add` step removes the other term. No square root is used. I checked the result on `K = ℝ`, points (0, 1, 3, 2): 9 + 1 ≤ 1 + 1 + 2·2·2. The smallest change: write these lines in the route of §3.5 and drop the Layer 1 item from its *Needs:* line; or keep the citation and say in the package's hand-off that §3.5 is applied after the Layer 1 section exists and follows its final clause letter. Statement (i) and both Lean signatures are unaffected either way.

## C02 — In 2.6(a) the clause for petit families does not repeat `a_i ≥ 0`, and without it the clause is false

"With box stock: for testable I, legal v and legal a with a_i ≥ 0, the points of v_i with box a_i form a minted … family; for petit v and a over any internal type of the probes' level, a minted family" (2.6(a), line 321). Read with the sign condition carried over, this is `minted_box_petit` of RC/Rich/Box.lean, whose hypotheses are `Petit v`, `Petit a` and `∀ i, 0 ≤ a i`. Read without it, it fails: in an object of weight m > 0 no point has box −1 (c(1) ≤ X ≤ c(−1) is impossible), and an empty family has no token mint, whose token type is nonempty with maps onto each α_i (3.9(a)). The filed sentence has the same shape, so the intended reading is clear; add "with a_i ≥ 0" to the second clause.

## C03 — Three Lean statements about stable updates carry `hw : IsWeights w`, which their truth does not use

`PairLawCone.IsStableUpdate.shift_eq`, `owe_le` and `norm_le` assume `IsWeights w`, but the route of 0.22(a) uses only the four fields of `IsStableUpdate` for them: the trace field gives `tr U(X″) = tr U(X) + (Σ wᵢaᵢ)·m` for any w, and the distance field gives `d(U X, U X″) ≤ (Σ wᵢaᵢ)√m`. Instance: on the one-point model K with ι a point and w = (2), U(x) = 2x satisfies all four fields (`|2x − 2x′| ≤ 2|x − x′|`, `tr U(x) = 2x`) and the three conclusions (`U(x + a) = 2x + 2a = shift(U x, 2a)`), though w is not a weight. The README defines stable updates only for weights, so the generality of prose and Lean agree; the hypothesis may stay as documentation or go. `PairLawCone.isStableUpdate_of_isBest` does need it (trace and contraction of best points use Σ wᵢ = 1: the Check "The weights must sum to 1" of 0.21).

## C04 — A second planned addition expects the id GraphConnectivityAndFlows §4.5

The accepted design of VerticalFluxReductionPartII plans a section "Tilted maximisers of a supermodular function; invariant minimisers" at the end of GraphConnectivityAndFlows Layer 4 and also expects the id 4.5. That roadmap is later in the merge order, so this package's unit keeps 4.5: the second to merge renumbers its addition and its citations.

## Format notes

## N01 — The *Needs:* lines send the reader to the layer's Dependencies for the HyperfiniteLengthCategories sections
Each *Needs:* line ends "the sections of HyperfiniteLengthCategories… that the Dependencies of this layer list for this section". The Dependencies do list them, signed and section by section, and I resolved every one; when the family has roadmap folders, the ids can move onto the lines, as the Conventions already explain.

## N02 — "keeps traces" in the Summary
The second headline says prox_L(w, ·) "keeps traces"; 2.5(c) says the trace of the output is the weighted mean of the traces of the inputs. Would read better with that wording.

## Questions for the author

- The Summary says ZerosOfEllipticLFunctions and RankAndOrderOfVanishing apply this family's arrangement theorem, and the merge order lists both before this roadmap. The README names them "for the end goal only" and no *Needs:* line is involved; is it intended that they keep the theorem as a named input and never cite this family as a supplier? I could not tell from the files I may read.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RestrictionToSynchronizedIntervals/Suggested.lean`, run from the content checkout: nine warnings, each `declaration uses 'sorry'` (lines 230–282), nothing else. No `set_option`, no sorry'd data, three `Mathlib.*` imports, no roadmap import. 23 declarations (14 definitions with real bodies, 9 theorems); every backticked name the README gives as its own is declared, and every declaration is named in the README (Conventions, 0.21, 0.22).

**One-tactic probe.** On a copy of the file, each of the nine theorems and the two theorems of `additions/penalised-barycentres-ordered-field.lean` was tried with `rfl`, `simp`, `infer_instance`, `intros; simp_all` and `trivial`: none closes (11 of 11 fail). No padding. The two supplier signatures elaborate in that copy too.

**Headline theorems.** (1) Best points of a tariff, 0.21(c): stated (`IsBest.gap`, `unique`, `tr_eq`, `dist_le`, `le_of_forall_le`). (2) Stable updates, 0.22(a): stated (`isStableUpdate_of_isBest`, `IsStableUpdate.shift_eq`, `owe_le`, `norm_le`). (3) The proximal point 2.6(c), (4) box stock of views 3.10(c), (5) the rendering contract 6.17: named in the module docstring as not statable, with the carriers missing. The reason holds today: the six HyperfiniteLengthCategories roadmaps exist as accepted designs with no Lean file, and neither pinned library has arenas, legality or length categories.

**Structures against their owner.** `JointLaw` and `PairLawCone` were compared field by field with HyperfiniteLengthCategoriesPartVI §0.17 (joint law (i)–(iii), axioms (J), (A), (S), (O), derived operations): they agree, including the truncated action `max t 0 * f z` and `seg` with the clamped parameter. The README, the docstring and Scope and ownership say that roadmap owns them.

**Adversarial table** (sampled targets, headlines, supplier units; values computed by me).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.19(a) segment characterisation | one-point model, X = 0, Y = 2, t = 1/2, Z = −1 | d(X, Z) = 1 ≤ 1; d(Y, Z) = 3 > 1; Z ≠ seg = 1 | both bounds needed, as the Check says | none |
| 0.19(a) Pythagorean identities | {1, 2}, weights (1, 2), X = (1, 0), Y = (0, 3) | join (1, 3): 18 + 1 = 19; meet (0, 0): 1 + 18 = 19; d(X, Y)² = 19 | holds | none |
| 0.19(a) chain | 0 ≤ 1 ≤ 2; unordered (0, 2, 1) | 1 + 1 ≤ 4; 4 + 1 = 5 > 1 | order needed | none |
| 0.19(b) embeddings, monotone needed | reflection in n = (1, 1, −2) on K³ | R(0, 0, 1) = (2/3, 2/3, −1/3); R(x ⊔ 0) = (2/3, 2/3, −1/3) ≠ (2/3, 2/3, 0) | isometry fixing constants, not a lattice map | none |
| 0.19(b) join step of the route | general | d(fX, b)² + d(fY, b)² + 2d(b, f(X ⊔ Y))² ≤ d(X, Y)² = d(fX, b)² + d(fY, b)² | forces d(b, f(X ⊔ Y)) = 0 | none |
| 0.20 cone loss | L = \|x₁ − x₂\| on {1, 2}; x = (1, 0), y = (0, 1) | L(meet) + L(join) = 0 ≤ 2 | submodular | none |
| 0.20(a) clip clause | φ(u) = 1 on 0 < \|u\| ≤ 1 | f(clip((3, 0), 1)) = 1 > 0 = f((3, 0)) | fails without submodularity | none |
| 0.20(a) clip, a < 0 | clip(X, a) = c(a) | f = 0 ≤ f(X) | holds | none |
| 0.21 lemma | a > b, t = (a − b)/(a − b + \|k\| + 1) | \|k\|t < a − b | contradiction as written | none |
| 0.21(c) trace, contraction | one-point, w = (1/2, 1/4, 1/4), X = (0, 4, 8), X′ = (0, 4, 12) | Y = 3, Y′ = 4; d = 1 = (1/4)·4 | equality | none |
| 0.21(c) trace needs Σ w = 1 | w = (1, 1), X = (0, 2) | minimiser 1; Σ w tr X = 2 | fails for unnormalised w | none |
| 0.21(c) gap, soft thresholding | L = \|x₁ − x₂\|/4, w = δ₁, X = (1, −1), weights (1/2, 1/2) | objective \|u\|/2 + (s² + (u − 1)²)/2, least 3/8 at (s, u) = (0, 1/2); gap at Z = 0: 3/8 + 1/8 = 1/2 | Y = (1/2, −1/2), price 1/4; equality | none |
| 0.21(c) order | same L; X′ = (1, 0) | objective \|u\|/2 + (s² − s + u² − u + 1/2)/2, least at s = 1/2, u = 0; d(Y, Y′)² = 1/2 = d(X, X′)² | Y′ = (1/2, 1/2) ≥ Y | none |
| 0.21(c) trace route | gap at shift(Y, a) | a²m/2 ≤ a(tr Y − E tr X) + a²m/2 at a = ±1 | equality of traces | none |
| 0.22(a) shifts | weighted mean, a = (0, 2), w = (1/2, 1/2) | E a = 1; max a = 2 | mean shift, not max | none |
| 0.22(a) shift route | d(shift(UX, Ea), UX″)² | d(UX, UX″)² − (Ea)²m ≤ 0 | holds; general a by a + \|a\| | none |
| 0.22(a) without weights | U(x) = 2x, w = (2) | all four fields and three laws hold | hw unused in three theorems | C03 |
| 0.22(b) two points | τ = 1/2, X = (0, 2) | best point 1; fid = 1/2 = τ(1 − τ)D²/2 | holds | none |
| 0.23(b), (c) | soft-thresholding pair | (1/2, −1/2) ⊓ (1/2, 1/2) = (1/2, −1/2) minimises G_X; join minimises G_X′ | as stated | none |
| CATZeroSpaces §3.5(i) | ℝ, L = 0, w = (1/2, 1/2), x = (0, 2) | 1/2 + (y − 1)²/2 = (y² + (y − 2)²)/4 | equality for every y | none |
| CATZeroSpaces §3.5(ii) | w = (1, 1), x = (0, 2), x′ = (0, 4); W = 0 | 2·1 ≤ 0 + 2; 0 ≤ 0 | holds, unnormalised | none |
| §3.5(ii), Reshetnyak step | derivation from the unit's hypotheses; ℝ, (0, 1, 3, 2) | 9 + 1 ≤ 1 + 1 + 8 | follows from triangle inequality and the point hypothesis | C01 |
| §3.5 against 3.2 and 3.4 on main | c = W/2 in 3.2; L = 0 in 3.4 | G m ≤ G q/2 + G q′/2 − (W/8)d²; (Σ wᵢ)d(b, b′) ≤ Σ wᵢ d(xᵢ, x′ᵢ) | the stated special cases | none |
| GraphConnectivityAndFlows §4.5 | direct proof; f = (x − θ)², −(x − θ)², 0 on {0 < 1} | 0 ≤ 2; 0 > −2 with minimisers reversed; 1 ≰ 0 when f = 0 | statement true; hypothesis and uniqueness needed | none |
| §4.5 route | F on L × {0 < 1} | the three cases of submodularity are the hypothesis at (θ, θ), (θ′, θ′), (θ, θ′) and its exchange | matches `isMinOn_sup_inf` (needs only order-reflecting addition) | none |
| §4.5 tilt example | f = θμ(a) − w(a) | LHS − RHS = (θ′ − θ)(μ(a ⊔ b) − μ(b)) − defect ≤ 0 for θ′ ≤ θ | holds | none |
| 1.1 clubs | "I is empty"; "x constant" on {1, 2} | empty/pull/split hold; x = (0, 1) constant on pieces, not on I | least club; constants are no club | none |
| 2.3 weights | w = (ε, 1 − ε, 0), ε g-tiny; two(1) | E_w f = f(2) exactly; E_two(1) f = f(2) | =ₐ not equality for avg; weight t on point 2 | none |
| 2.4 owe(i, a) | i = id | max(min(a, 0), 0)·m = 0; variant at a > 0 gives a·m at X = 0 | min(a, 0) needed | none |
| 2.6(a) petit clause | a_i = −1, m > 0 | no point with box −1; no mint of an empty family | sign condition needed | C02 |
| 2.6(b) clip and fid | weight 1, inputs c(0), Y = c(3); inputs c(3) | 1/2 ≤ 9/2; 0 → 2 | box hypothesis needed | none |
| 3.7 repair | s = {0, 1}, span of HyperfiniteLengthCategoriesPartIV §1.4(a) | ⊤ for t ≤ 0, u(1) on (0, 1], ⊥ after | u(0) not read | none |
| 3.7(a) detection | D(⊥, ⊤) | 0 with ⊥ ≠ ⊤ | symmetrised sum needed | none |
| 3.8 mass floor | one cell of mass 1; a = 1/2, b = 1; a = 0 | D = δ·D; (1/2)D ≤ D; D(X₁, ⊤) = 0 | sharp; (c) empty at a = lo | none |
| Layer 3 example mesh | mesh(−b, b, 1/v(G)) | mesh (−b, b, min(2b, 1/(2v(G))), 1/v(G)) by ExtractionOfGaussianFlags §3.10(d) | mass floor as stated | none |
| 4.11 free bars | (ℤ/p³)²; ℤ/p ⊕ ℤ/p² | dim ρ_t = 2(3 − t); dims 3, 1, 0, natural (B, m) give 2 or 0 at t = 1; (3/2, 2) gives 3, 1, 0 | as the Check says, B natural | none |
| 4.12(a) pocket scale | v(G)³ > log H; log H = exp(v(G)) | fails at n = 3; v(G) = log log H is infinite, so exp(v) > vⁿ | as stated | none |
| 5.13 Span, Fix | unit 2, x = 4, y = 2 | val(x/2) = 2; 4 − 2 not tiny | Span holds, Fix fails | none |
| Layer 5 example, identity portal | L = G, total 1, one-point idx | obs(σ) = (G, 1) = ⊤ (HyperfiniteLengthCategoriesPartIII §1.1) | a portal exists | none |
| 5.16(d) transitivity | (3, 1, 2); (1, 3, 2) | 1 ≤ 2 + 0; one-sided 0 against \|a − c\| = 1 | one-sided relation | none |
| 6.17 | source `Luxury` | ∀ z, scope, ask: Pocket → ∃ o, ∀ proof of PricePage, Anchorage(o.factory) | README statement is this, conditional clause included | none |
| 6.18 Check | good-cut clause (5) of RestrictionSpacesOfStationsPartIII §2.11(a) | dim restrict(U, x) = mass(U)·res x | as stated | none |

**Sources: the seeded sample.** All fifteen sampled sections read against OAI26lib at commit 25d68c0 (the texts held for the manifest's two entries), and the OAI26BSD comparisons of the sampled sections against the manuscript:

- 0.20, 0.21, 0.22, 0.23: RC/Flags/Loss.lean (Convex, Loss with its eight fields, clip, sort_shifted, nil, plus, scale, pull, owe with `min a 0`), RC/Flags/Tariff.lean (fid, le_by_small over any field, Tariff with five fields, Loss.tariff, Best, gap, unique, tr, d, mono, shift, best_zero, Stable, of_best, shift_var … norm), RC/Flags/Prox.lean (zero_two). The README's statements are these with K for R_g and a finite ι for Pin; 0.23 is the roadmap's own, as its Locators say.
- 1.1: RC/Rich/Club.lean (Club: member, empty, pull, split; map, space, viaKernel, Preserves, guard, penaltyClub), RC/Rich/Plots.lean (bounded_large, whose proof is the route written; rich_shift … twoway_tail_sq, ptClub), RC/Rich/Gates.lean (gates).
- 1.2: RC/Flags/Iso.lean (eq_seg, d_sq_join, d_sq_meet, d_sq_chain, Embeds with its three fields and its lemmas, Iso with nine fields, space, Group and MulAction instances).
- 3.7: RC/HX/Compact.lean (Compact extends FullStock with no field; detectable_sub by leak + leak), RC/Flags/GridCompact.lean (Arrays, repair, On.repair), RC/Rich/Stock.lean (slotRepair).
- 3.8: RC/Flags/Extract.lean (MassFloor, HasMesh.massFloor, On.mass_le_cross with h ⊤ ⊤ = h ⊥ ⊥ = 0 and no sign on d, mass_le_over, mass_le_leak, mass_le_lift, cut_le_over, cut_le_leak).
- 3.9: RC/Rich/TupleMint.lean (Minted.maker, Minted.tuples with the hypothesis that petit families are rich), RC/Rich/Stock.lean (rich_repair, minted_on, minted_on_petit, stocked_on, min_on_stock), RC/Rich/Round.lean.
- 4.11: RC/HX/RollPi.lean (nine statements), RC/HX/BarProduct.lean (roll_prod, Free.prod, rollIm_prod, Sub.free_pi with 0 ≤ B, free_pi).
- 5.13, 5.14: ER/Low/Tune.lean, Portal.lean, Frames.lean, Twin.lean (every clause of (a)–(d) and of 5.14(a)–(c) has its declaration; exists_left and exists_right assume both maps injective, respectively surjective, as the README does).
- 5.15: ER/Low/Render.lean (Scope, drop, KitParts, Gentle, Render: three scalar fields, six portals, five gentle, two matches, cost, permit, 22 mapped operations, double, red_pair). The README's list has the same 22 operations, with resX and proj for the library's res and slice, as RestrictionSpacesOfStationsPartII names them.
- 5.16: ER/Low/Result.lean (Ask: 18 fields; Outcome: 15 fields; trial, factory, meshSale with L = SlackS 600000000).
- 6.18: ER/Desk/Album.lean (book, side, legal_side, good, cut).
- Also read: ER/Desk/Luxury.lean and Premium.lean (6.17), RC/NSA/Pocket.lean, RC/Rectangle/Solvent.lean and Port.lean (4.12), RC/Rich/Box.lean and RC/Flags/ViewCompact.lean (2.6, 3.10).
- OAI26BSD: Definitions 3.58 and 3.59 (pp. 74–75), 3.63 and 3.64 (p. 87), 3.74 (p. 95), Theorem 3.75 (p. 96), Definitions 3.76 (p. 97), 3.77 and 3.78 (p. 98), 3.79 (p. 100), §3.6.2.5 (p. 81), §3.7.3.2 (p. 94), Definitions 3.69 (p. 91) and 3.71 (p. 92): number, title and printed page agree with the README; the comparisons of 5.15, 6.17 and 6.18 describe what the manuscript says.

No locator was flagged as unverified by the author. Both sources are in the manifest; no other work is cited.

**Library declarations opened at the pins.** `le_of_forall_pos_le_add` (additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean); `Convexity.StdSimplex` (Mathlib/Geometry/Convex/ConvexSpace/Defs.lean); `IsometryEquiv.toRealLinearIsometryEquivOfMapZero` (Mathlib/Analysis/Normed/Affine/MazurUlam.lean); `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` (hypotheses: a preorder with addition preserving and reflecting ≤ on both sides; neither a ∈ s nor b ∈ t assumed) and `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean); `TauCeti.moreauYosidaResolvent` (TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean: extended distances, `EReal` values, as the README says); `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` and `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent` (…/MoreauYosida/Convex.lean; at τ = 1, m = 0 the first is the gap inequality). All nine exist and say what the README says of them.

**Duplication audit.** Searched the open roadmaps and main for penalised barycentres, monotone minimisers, Topkis-type statements, proximal maps over an ordered field and metrics with values in an ordered field: no owner of the two supplier statements (the one hit, MetricPoincareInequalities, has a remark that its routes use only ordered-field operations, which is no target). The pinned libraries have the real Moreau–Yosida resolvent and the uncrossing lemma, which the README compares with and uses; nothing over an ordered field. The pair-law cone is HyperfiniteLengthCategoriesPartVI's and is cited, with the Lean restatement explained. Homonyms resolved at their heads: club(p) in InterpolationAtRetainedPlacesPartIV §5.23(b), albums of InterpolationAtRetainedPlacesPartIII §4.17, tariff(x) of ExtractionOfGaussianFlagsPartII §5.19. Overlap facts: no other open change to this roadmap, no dropped id, no second copy.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII; nothing shared (mass floors are this roadmap's: ExtractionOfGaussianFlags §3.10 states cells, masses and meshes and no floor; tariff and album are homonyms, listed in the Conventions).

**Supplier order.** Dependency check: `depcheck: 160 roadmaps, 934 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: citations of the five roadmaps not on main read against their open heads (ExtractionOfGaussianFlags, RestrictionSpacesOfStations and its Parts II and III, GlobalAndLocalRegisters); `sections: 0 finding(s)`. VerticalFluxReductionPartII, later in the order, is named in one comparison of 2.5 with no id, no *Needs:* line and no contract row.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.19–0.23 | HyperfiniteLengthCategoriesPartVI §§0.17–0.20 | accepted design | yes: joint calculus 0.17(b), identities 0.18(a)–(d), 0.19(a), (b), (d), (e), hinge rules 0.20(a) | read in full |
| 0.23 | CATZeroSpaces Layer 3 (§3.5, added here) | this package's unit | yes: (i), (ii) for any linearly ordered field | see C01 |
| 0.23 | GraphConnectivityAndFlows Layer 4 (§4.5, added here) | this package's unit | yes: both clauses | see C04 |
| 1.1 | HyperfiniteLengthCategories §§3.8, 4.9, 4.13 | accepted design | yes: spaces and plots, extension of sequences, 4.13(b) the hypernaturals below the horizon | |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | accepted design | yes: moderate elements, the horizon | |
| 1.1, 1.2, 2.4, 2.6 | HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11, 3.12, 3.13 | accepted design | yes: penalties 2.5(c), 2.7(a), 2.8(b), kernels 3.11(a), rich spaces 3.12(a), mints and minima 3.13(a)–(c) | |
| 1.1, 1.2, 2.4–2.6 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 1.3, 2.5, 2.6 | accepted design | yes: 1.2(a) box over testable types, 1.3(a), (c), (d), 2.5(a), (d), (e), (f), 2.6(e) | |
| 2.3 | HyperfiniteLengthCategories §§2.4, 2.5; HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | accepted designs | yes | |
| 2.4 | HyperfiniteLengthCategories §4.11 | accepted design | yes: closure rules of legality | |
| 3.7 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; PartIV §§1.1, 1.2, 1.4; PartV §3.14; PartVI §1.3 | accepted designs | yes: 3.9(c) D = 0 iff ≤, span 1.4(a), full stock 3.14(c), detectable 1.3(d) | |
| 3.8 | ExtractionOfGaussianFlags §3.10 | open head | yes: (a) cells and masses, (b) cross over cells, (d) meshes | |
| 3.8 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12, 3.14; PartIV §§1.2, 2.5, 2.6, 2.7 | accepted designs | yes: 2.8(a), 3.14(b), 1.2(a), pulse 2.5(e), 2.6(a) | |
| 3.9 | ExtractionOfGaussianFlags §3.10; HyperfiniteLengthCategoriesPartV §§3.11–3.14, 4.16 | open head; accepted design | yes: Extend 3.11(c), 3.12(b), 3.13(a), (c), 3.14(c) | |
| 3.10 | ExtractionOfGaussianFlags §3.10; HyperfiniteLengthCategoriesPartII §1.2; PartIV §4.12; PartV §3.13; PartVI §3.9 | open head; accepted designs | yes: rounding bounds (c), mesh(a, b, d); fitting 4.12(a); projection 3.9(a)–(c) | |
| 4.11 | RestrictionSpacesOfStations §§2.8, 2.9 | open head | yes: 2.8(b), (c), (e); Free(U, B, m) | |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.10, 4.15–4.17 | accepted design | yes | |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4, 3.16; PartIII §2.7 | open heads | yes: chassis, height, red₂ 1.4(a); factories 3.16(a); grid actions 2.7(c) | |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; PartV §§2.5, 3.11–3.14 | accepted designs | yes | |
| 5.13, 5.14 | HyperfiniteLengthCategoriesPartII §1.1; PartIII §§1.1, 3.9–3.14, 4.15, 4.16 | accepted designs | yes: ⊤ = (G, 1), elements at a precision, 3.10(b), 3.11(b), 3.14(a) | |
| 5.15 | RestrictionSpacesOfStations §§1.7, 2.8; PartII §§1.4, 2.7, 5.19 | open heads | yes: 1.7(d) fitting; V, V₂, film, Vy, proj 1.4(b); the printed operations 2.7(a); onDouble 5.19(b) | |
| 5.16 | GlobalAndLocalRegisters §4.12 | open head | yes: (d) cold compiler with A, (f) compiler pairing | |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 3.13, 3.16; PartIII §§2.7, 2.9, 2.10, 2.11 | open heads | yes: wide 1.1; MM, PricePage 3.13(c); Pages 3.16(a); 2.7(a), (c); 2.9(b), (d); restrict 2.10; GoodCut, Total, Bounded, limit, MeshSale 2.11(a)–(d) | |
| 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; PartIII §3.10; PartV §1.1 | accepted designs | yes: SlackS_i the scale of Slack_i (5.14), descending maps 3.10(a), thin and low 1.1(c) | |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | open head | yes: PricePage, for plain plates | |
| 6.18 | ExtractionOfGaussianFlags §§2.6, 2.9; RestrictionSpacesOfStationsPartIII §§2.10, 2.11 | open heads | yes: temperatures, lanes, lanes = Slack_690000000; concerts and books 2.9(b); restrict, mass; good cuts | |

**Supplier additions.** CATZeroSpaces Layer 3 on main ends with 3.4, GraphConnectivityAndFlows Layer 4 with 4.4: the ids 3.5 and 4.5 are the next free ones. Each unit is in its supplier's form (CATZeroSpaces' "Prove `name`" items with a signature for each; GraphConnectivityAndFlows' `§`-signed needs line and Checks), is general (no arena, no R_g), carries no record line and no gap wording, and belongs to its layer (3.2 and 3.4 are its real special cases; 4.1 is its one-parameter case). The two signatures state the README's hypotheses exactly (pseudometric axioms, the point inequality, convexity of L, wᵢ ≥ 0, no normalisation).

**Completeness.** Every section has hypotheses, a status, a *Needs:* line and Locators; every Check I evaluated is true and separates the stated object from a named wrong variant (38 Checks in the README and 6 in the units, each recomputed or read against the clause it cites). No process residue, no machine path, no pull-request number in the README, the Lean file, the manifest or the units. `metadata.toml`: `topic = "math.NT"`, `core = true`, consistent with what the roadmap builds for.

**Downstream use.**

- Downstream use: the rendering contract (6.17), 8 clauses: plates not plain → RestrictionSpacesOfStationsPartII §§1.4(b), 2.7; scope → 5.15(a); ask → 5.16(a); pocket scale → 4.12(a); outcome → 5.16(b); PricePage → RestrictionSpacesOfStationsPartII §3.13(c); factory of an outcome → 5.16(c) with RestrictionSpacesOfStationsPartII §3.16(a); anchorage → 4.12(b), (c). Not statable in Lean today (docstring), for the reason checked above.
- Downstream use: a station (4.12(c)), 3 clauses: factory → RestrictionSpacesOfStationsPartII §3.16(a); anchorage → 4.12(a), (b); grid action → RestrictionSpacesOfStationsPartIII §2.7(c).
- Downstream use: the proximal point (2.6(c)), 6 clauses: arena at g → HyperfiniteLengthCategoriesPartVI §1.1; box stock → 2.6(a); loss → 2.4; weights → 2.3; best point and stable update → 2.5(b), (c), from 0.21 and 0.22; legality → HyperfiniteLengthCategories §4.9. Its ordered-field core is in Lean: `PairLawCone.IsBest.gap` elaborates as `∀ {K} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {P} [Lattice P] [Add P] [SMul K P] {C : PairLawCone K P} {rate}, C.IsTariff rate → ∀ {ι} [Fintype ι] {w}, IsWeights w → …`, with no hidden instance.

Filed text: 18 sections compared, with the two additions A1 and A2 of §5; departures: none. The filed statements are carried in 1.1–6.18 under the numbering table of the Conventions, with the renamings listed there (Pin = {1, 2, 3}; δ, ε, σ, α; resX and proj). Statuses as filed (T1; 3.9(b) T2; definitions; 6.17 a hypothesis proved outside the roadmap, its term luxury). A1 is carried as CATZeroSpaces §3.5 (filed against §3.4; the unit stands at the end of that layer) and A2 as GraphConnectivityAndFlows §4.5. The filed citation of VerticalFluxReductionPartII §12 is carried in 2.5 without its id, that roadmap being later in the merge order. Layer 0 (0.19–0.23) is beyond the filed text: the general forms over an ordered field, with the filed arena statements kept as targets that follow from them.

## Not verifiable

- That the collection's Lean development compiles: nothing was built; the statuses "proved there" rest on reading declarations with closed terms at commit 25d68c0, as the filed text says.
- The six HyperfiniteLengthCategories roadmaps exist as accepted designs only; their sections were resolved against those designs, not against a roadmap on main or an open head.
- RC/Dynamo/Weights.lean (2.3) and ER/Rebase/Raw.lean (onDouble) were not opened: 2.3 is outside the sample, and onDouble was checked against RestrictionSpacesOfStationsPartII §5.19(b) instead.
- The author's non-vacuity model for `PairLawCone` (ℝ with the truncated action) was checked by hand against the axioms, not re-elaborated.
- Ownership against the open pull requests was checked through a search of their READMEs at their current heads, not by reading each roadmap.

Automatic checks set aside as false positives: the citation leads "no roadmap HyperfiniteLengthCategories… on main or in an open pull request" (the family has accepted designs, earlier in the merge order) and "GraphConnectivityAndFlows has no 4.5" (the section this package adds); the eight "Lean names found nowhere" are this roadmap's own declarations, present in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's Summary names three end goals (zeros of elliptic L-functions on the central line, rank equals order of vanishing, finite Tate–Shafarevich groups), attributed to the source collection "from named inputs"; this package neither states nor checks them.
- **Licence.** The nine theorems of `Suggested.lean` generalise declarations of openai/math, RankCircuits/Flags/Tariff.lean (Best.gap … Stable.norm), from R_g to an ordered field under other names; that repository is Apache-2.0 and its Lean files carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f59a6b011efa8ab8cd199766bc3561178ac926f6", "job": "REV-PKG-RestrictionToSynchronizedIntervals", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
