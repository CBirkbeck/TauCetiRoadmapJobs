<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45054#issuecomment-8075466990 -->
Review (claude) of 31a8338

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (10 of OAI26TSF, 4 docstrings of OAI26lib's View.lean), none reproduced; closest, the comparison sentence of 3.9, 8 consecutive words (C01); largest share OAI26lib, 20 of 20 sections; contents compared with the file list of OAI26lib and with §§3 and 7.3.6 of OAI26TSF: sections 1.1–4.16 follow the `*Needs:*` chain 1.1 → 1.2 → 2.5 → 2.6 → 2.7 → 3.8 → 3.9 → 3.10 → 4.11 → … → 4.16, and Layer 0 has no counterpart: independent.

**Research link:** Layers 2–4 restate the flag geometry (CAT(0) cone, four-point estimate, grading) of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups, §§3 and 7.3.6 (README and OAI26TSF, read); Layer 0 and the CATZeroSpaces section extend Reshetnyak's inequality (Sturm, as CATZeroSpaces cites it) to ordered fields.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the openai/math library (27 files read) carries Layers 1–4, and Layer 0 is its arena geometry read over any ordered field with square roots. Field: metric geometry and nonstandard analysis, passes. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the first round (unsigned citations of Parts I–V) is repaired, its four small corrections and three format notes are applied, and nothing I recomputed, read in the sources or opened in the libraries is false or unsupported. The filed text is carried without departure, and the two planned supplier sections are general, true and stated nowhere else. There are two small corrections and two format notes, none blocking; the order of this part relative to Parts I–V, which are still designs on the board, is for the maintainers (last section).

## C01 — The comparison sentence on OAI26TSF §7.3.6 in 3.9 follows the manuscript's own sentence closely

In the Locators paragraph of 3.9 (line 408), the description of what the manuscript does ("rescales distances, takes standard parts on a component of finite distances, identifies points at distance zero and completes") keeps the order and most of the words of the manuscript's sentence on p. 141 (OAI26TSF lines 6982–6983): eight consecutive words are shared in one run and four in another. The steps of a limit cone can only come in this order and the terms are standard, so I do not count this as a copied passage, but a roadmap's prose should be its own where it can be.

A wording that says the same: "OAI26TSF §7.3.6 (p. 141) passes to a limit cone: after a change of scale it keeps the flags at finite distance from one another, takes the standard parts of their distances, quotients by the relation d = 0 and completes". The rest of that sentence (what the library does instead) is the README's own and stays.

## C02 — The plan expects the id 1.5 for the CATZeroSpaces section, but on main the next free id of that layer is 1.4

The `detail` of the first `gaps` entry of `design/plan.json` ends "an open revision of CATZeroSpaces adds a section 1.4 (the averaged quadrilateral inequality), so this section is 1.5". A unit is numbered against the supplier as it is on main: there Layer 1 of CATZeroSpaces ends at 1.3 (`TauCetiRoadmap/CATZeroSpaces/README.md`, heading "1.3 Reshetnyak's quadruple inequality and the quadrilateral characterization") and the README writes the number 1.4 nowhere, so the unit the package writes takes 1.4. The section that pull request 8409 (ArithmeticTensorProductFormulaPartV) adds at its head, "1.4 The averaged quadrilateral inequality" (line 204 of the CATZeroSpaces README there), is on another subject (a real function on a finite abelian group); the two additions want the same id, and the second to merge renumbers its addition and its citations.

The smallest change is in the plan's sentence: "expected id 1.4 on main; 1.5 if the averaged quadrilateral inequality reaches main first". The README needs no change: it cites the section by its layer and a description throughout (0.19, 2.6, 4.13, the Dependencies and the supplier contract), which follows whichever id it takes.

## N01 — One "filed" remains in the Conventions

The bullet "The other parts" (line 32) still says "the layer that holds their filed section k"; the two neighbouring bullets were changed to "the family's short references". "their section k of the family's short references" matches them.

## N02 — Two Checks use a later section without saying that only the Check does

The third Check of 2.7 takes objects of weight 1 from 3.9(d), and the Checks of 4.13 (and through them those of 4.14 and 4.15) take pair(1_A, X) = moment(X, A) and moment(1_B, A) = dim(A ⊓ B) from 4.16(d). Neither is on the `*Needs:*` line, rightly (4.16 needs 4.13 through 4.14 and 4.15). A clause "(used by this Check only)" at each, as HyperfiniteLengthCategoriesPartIII writes it for its own Checks, tells an implementer that nothing of the statement waits on the later section. The two facts of 4.16(d) rest on HyperfiniteLengthCategoriesPartIV §§1.3(c) and 2.6 alone, so the computations are not circular.

## Verified sound

**Repairs of the first round, finding by finding.**

- F01 (P2), repaired. All 14 `*Needs:*` lines and the four Dependencies paragraphs now cite the earlier parts with the full name and a sign, for example on 1.1 (line 204): "HyperfiniteLengthCategories §§3.8 and 4.9; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartV §§2.5, 3.11 and 3.12". I searched the README for a roadmap name followed by a bare number and for a list after a singular sign on those lines: none remains. The section check now reads 95 citations (output below). I read the five sibling designs at their present heads and found a heading for each of the 41 distinct ids cited (Part I 8, Part II 11, Part III 5, Part IV 12, Part V 5; none missing), and no `*Needs:*` line of a sibling cites this roadmap.
- C01, repaired: "The arena of views (3.9) is not statable at the pins: its carriers (length categories, charts and their points, legality, the residue fields, rich families) are defined by HyperfiniteLengthCategories through HyperfiniteLengthCategoriesPartV and by neither pinned library, and the module docstring names it; the same holds for the statements of Layers 1–4" (line 41).
- C02, repaired: "their routes are the collection's, except in 0.19, where the triangle inequality and (b) are routed as that section says" (line 35). In Curvature.lean the order of the declarations is pair_diff_cs, d_quad, d_triangle, as the README's remark on the collection's route says.
- C03, repaired: the Checks of 4.13 open with "the instance of OAI26TSF Example 3.8 (p. 45) and Example 7.23 (p. 141), where the plane has length one (so the squared distances there are half of those here)", and the first Check of 4.15 with "As in OAI26TSF Example 7.23 (p. 141), where the plane has length one and d(X, Y)² = 1". Both read at the source (OAI26TSF lines 2200–2205 and 7008–7013): the plane is normalised to length one there and d(X, Y)² = 1; here dim V = 2 and d² = 1 + 1 − 0 = 2.
- C04, repaired: the Check "(f) on two pairs of constants" (line 353). Recomputed in the table below; it fails for the exchanged pairs, so it tests the direction.
- N01, repaired at lines 21 and 31 ("the family's short references"); one more occurrence is N01 above.
- N02, repaired: "an arena here (1.1) is not the arena for costs over a scene of PressureLawsAndTaggedPacketsPartIII §1.2" (line 40). At that roadmap's open head, §1.2 is "Tests and arenas" and its Definition (b) defines "an arena for C at v" for costs C over (S, K): the clause and the section number are right.
- N03, repaired: the plan's entry `stop-loss-half-line-window` has `neededBy: []`, and target 2.7 has no `gap:` prerequisite.
- The repair's own change to the layer map of Part II ("Layer 1 holds §§1, 2 and 4") agrees with the Conventions of that design ("§§1, 2 and 4 are 1.1, 1.2 and 1.4").

**Adversarial table** (the passages the repair changed, the sampled targets and the headlines; values computed in this round).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.7 Check (f), two pairs (new) | weight 1; (x, y) = (1, 0), (z, w) = (2, 0); window [−1, 0]; pairs exchanged | owe = tail = max(x − y + t, 0); max(1 + t, 0) ≤ max(2 + t, 0); owe(Y, X, t) = max(t − 1, 0) = 0 = max(t − 2, 0) for t ≤ 0; window 1 − 0 ≤ 4 − 1; d: 1 ≤ 2; exchanged: 2 ≤ 1 fails at t = 0 | true, and it can fail | none |
| 2.7(f) route | F = tail_XY² − tail_ZW² | F(y) ≤ F(x) + 2(y − x)(owe_XY(x) − owe_ZW(x)) + m(y − x)² ≤ F(x) + m(y − x)²; a = min(b, −r − s) gives tail_XY(a) = 0 | closes with 2.7(d), (e) | none |
| 2.7(d) | δ = (f(b) − f(a))/(4(b − a)), v = f − 2δx; f = −x; f = x | v(b) − v(a) = (f(b) − f(a))/2 > 0; v(x) ≤ v(y) − δ(x − y); −(x − y) ≤ δ(x − y) holds; (x − y)(1 − δ) ≤ 0 fails for δ < 1 | holds; Checks right | none |
| 2.7(d) Check, legality | indicator of the elements above every natural number, y = x/2 | hypothesis holds at every x > 0, f(b) = 1 > 0 = f(0) | legality needed | none |
| 0.17 weighted model | A = {1, 2}, w = (1, 2), X = (1, 0), Y = (0, 3); A = ∅ | tr X = 1, tr Y = 6, m = 3, d² = 1 + 2·9 = 19; owe(X, Y, 1) = 1·2 + 2·0 = 2; owe(X, Y, 0) = 1, owe(Y, X, 0) = 6; A = ∅: one element, m = 0 | axioms and Checks hold | none |
| 0.17(b) | d² radicand; m = 1; b = 0 | integral of (f − k)² ≥ 0 so (√s)² = s; t = t·m; a/0 = 0 integral of f/0 = 0 | holds | none |
| 0.18(d), Check | same model, a = 1 and −1 | owe(X, Y, −1) = 0 with (0, −1) ≤ (0, 3); owe(Y, X, −1) = 2·max(3 − 1, 0) = 4; 2 − 4 = −2 = 1 − 6 + 3 | holds | none |
| 0.19(a), last bound | expansion with (S) twice | norms + 2π(X, Z) + 2π(Y, W) − 2(π(X, Y) + π(X, W) + π(Z, Y) + π(Z, W)) | holds | none |
| 0.19(c), triangle | a = d(Z, X), b = d(Z, Y), t = a/(a + b) | a²/t + b²/(1 − t) = a(a + b) + b(a + b) = (a + b)² | holds, uses no (b) | none |
| 0.19(b) by clause (ii) | (x₁, x₂, x₃, x₄) = (X, Y, W, Z) | d(X, W)² + d(Y, Z)² ≤ d(Y, W)² + d(Z, X)² + 2d(X, Y)d(W, Z): the second form | follows | none |
| 0.19(e) | (O) renamed; X = 0, Y = 1, Z = 1, W = 0 | cross terms π(X, Z) + π(Y, W) ≤ π(X ⊓ Y, Z ⊓ W) + π(X ⊔ Y, Z ⊔ W); 0 + 0 < 1 + 1 | holds, strict | none |
| 0.20(a) sorting; (c); (e) | P′ = shift(X, a) ⊔ Z, Q′ = shift(Y, a) ⊔ W; X = 0, Y = 1, Z = 2, a = 1; x − y = 1/2, a = 0, b = 1 | tr(P′ ⊓ Q′) + tr(P′ ⊔ Q′) = tr P′ + tr Q′; owe(2, 2, 1) = 1 > 0 = owe(0, 1, 1); 5/4 ≤ 9/4 ≤ 9/4 | hold; a ≤ 0 needed and present | none |
| CATZeroSpaces section (i) | sum of three CN inequalities | (d(w,x)² + d(x,y)² + d(y,z)² + d(z,w)²)/4 − d(w,y)²/4 − d(x,z)²/4 | true | C02 (its id only) |
| (ii) | η = d₁₂/(d₁₂ + d₃₄); d₁₂ = 0 | d₁₃² ≤ d₁₄² + d₂₃² − d₂₄² + ((1 − η)/η)d₁₂² + (η/(1 − η))d₃₄², both last terms d₁₂d₃₄; d₁₂ = 0: d₁₃ = d₂₃, d₁₄ = d₂₄, equality | true over any ordered field | none |
| (iii) | p at q; q at x, y; t(1 − t)·(ii) at (x, y, y′, x′) | (1 − t)²d(x,x′)² + t²d(y,y′)² + t(1 − t)(d(x,x′)² + d(y,y′)²) − t(1 − t)(d(x,y) − d(x′,y′))² | the gap form | none |
| its Check | circle of length 4, points 0, 1, 2, 3 | 4 + 4 ≤ 1 + 1 + 1 + 1 fails | right | none |
| StochasticOrders section | x ≤ t₀; t₀ < x ≤ t₁; x > t₁ | 0; (x − t₀)² = 2∫(x − t)dt on [t₀, x]; (x − t₀)² − (x − t₁)² on [t₀, t₁]; ∫(x − t)dν_ρ = ∫ρ on [t₀, x] | true | none |
| 1.2, 1.3, 1.4 | library signatures read; μ = 0; Dirac at i₀; g ≤ G | bounded over a testable type by a retract; min, max, zeros, lift with the README's hypotheses; first alternative of (a); ∫ᴿ1_(¬p) = 1_(¬p)(i₀); tiny at G gives tiny at g ≤ G | as stated | none |
| 1.4 and 3.8 against Part II §4.11 | its (d), (e) ask for a slim measure | slim means testable support; I is testable in 1.4, and the atoms of a frame are G-small, hence testable | hypothesis covered | none |
| 3.9 | View.lean read whole | projects (testable index), rich_project (petit charts, wealth), petit_of_not, project_seg and project_clip with g-moderate parameters, b ≥ 0; fine: unit 1, read a = a; prob: dim/dim = 1 | as stated | C01 (wording of the comparison) |
| 3.10 | dim V = 0; dim V ≥ res(1/v(G)) | unit res(1/v(G)) > 0 since 1/v(G) < v(G)⁻² fails for v(G) ≥ 2; weight 0; unit dim V, weight 1 | no division by 0 | none |
| 4.12 | ZSeg(a, a), ZSeg(a, a − 1); const_a | 1 and 0; floor cut ⊤ iff ⌈t⌉ ≤ a iff t ≤ ⌊a⌋ | hold | none |
| 4.13 Checks | three lines, dim V = 2 | (X + Y)_t = ⊤ for t ≤ 1, ⊥ above: const_1; pair(X, Z) = 0, pair(X + Y, Z) = 1; CN bound 2 − 1/2 = 3/2, d(mid, Z)² = 1/2 + 1 − 1 = 1/2; (Z + Z) scaled by 1/2 is Z; quadGap = 8 − 2 = 6; Rect at u: T,F,F,T second alternative | hold | N02 |
| 4.14(d) and Checks | sectors (⊥, ℓ₃), (ℓ₃, ⊤); c = 0; r < 0 in the first inequality | fat(ℓ₃) = 1/2, fat(ℓ₁) = 0; gains −1/4 and 3/4; bound r + max(1 − r, 0)² = 3/4 at r = 1/2; u ≤ p + r and −u ≤ q + r for every r | hold, bound attained | none |
| 4.15(c), (d) (headline) | slicings ⊤ ⊇ ℓ₃ ⊇ ⊥ and ⊤ ⊇ ℓ₁ ⊇ ⊥ | loss = 2 = 4(3/4 − 1/4); bound 8r + 4max(1 − r, 0)², least value 4 at r = 0; second slicing 1 + 1 = 2, loss 0; term i: 8(c_i − c_(i+1))fat(lo_i) + 16r·fat(lo_i) + 2 charges | hold | none |

**Sources.** OAI26TSF: Proposition 3.7 on p. 44, Example 3.8 and Lemma 3.9 on p. 45, Definition 3.11 and Lemmas 3.12, 3.13 on p. 46, §7.3.6 from p. 138, the paragraph on the triangle and four-point inequalities on p. 140, the passage on rescaling and completion, Definition 7.22 and Example 7.23 on p. 141 (running heads read; each supports what the README attributes to it, including that the manuscript proves the triangle inequality by the choice of t used in 0.19). OAI26lib: the 27 files of the manifest's locator are readable; every one of the 535 declaration names in the README's Locators paragraphs occurs in the file it is cited from; none of the 27 files has a sorry, an axiom or native_decide. For the sampled sections I read the statements: Arena.lean (both structures, field by field, the rich fields included), Joint.lean, Planes.lean, Curvature.lean, Hinge.lean, MeanValue.lean, Covered.lean, AE.lean, Receipt.lean, View.lean, VolView.lean, Metric.lean, Cube.lean, Square.lean, Slices.lean and Loss.lean, with the hypotheses the README has (0 ≤ t ≤ 1 on the segment statements, a ≤ 0 in the last clause of 2.7(c), a ≤ b in the mean value statements, r ≥ 0 and c nondecreasing in the loss bound, no sign condition on r in the first inequality of 4.14(d)). The library proves 1.3(b) in Covered.lean (exists_tiny_pos), as the README says; MeanValue.lean holds the intervals of 1.3(a).

**Library at the pins.** `Real.sqrt_nonneg` and `Real.sq_sqrt'` (`Mathlib/Analysis/Real/Sqrt.lean`), `Finset.card_biUnion_le` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`), `IsStrictOrderedRing` (`Mathlib/Algebra/Order/Ring/Defs.lean`); `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`, real pseudometric spaces only) and `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (`TauCeti/MeasureTheory/Integral/LayerCake.lean`). A design has no Lean file, and this lane does not elaborate.

**Duplication and suppliers.** Searched on main and at the open heads, by object: pair-law cones, the arena of views, Reshetnyak's or the quadrilateral inequality over an ordered field, a stop-loss comparison on a half-line or a window: no roadmap states any of them. MetricPoincareInequalities remarks in its Conventions, "not a target", that its routes about variances use only an ordered field; it states nothing of clauses (i)–(iii). The two planned additions: CATZeroSpaces and StochasticOrders are on main; the layers named ("Layer 1: three definitions of CAT(0)", "Layer 4: Convex-type orders and martingale couplings") exist under those headings; each statement is in the supplier's generality; the README lists each under its supplier as a section the package adds, and no sentence says the supplier states it today. Comparisons resolved where they are cited: CATZeroSpaces §§1.1, 1.3, 2.1, StochasticOrders §4.1, RealFunctionsDerivativesAndVariation §2.2 (monotonicity from a Dini derivative, continuous f) and ProbabilisticAndMetricNumberTheory §2.7 (Koksma) on main; NonstandardExtensionsAndTransfer §5.11(f) with its clauses (1)–(4), ContinuousRankLatticesAndFiltrations §4.2, its PartII §§1.1, 4.4, 7.2, PartIII Conventions and §§1.1, 2.1, 2.2, PartIV §§2.1–2.3 and PressureLawsAndTaggedPacketsPartIII §1.2 at their open heads. Clauses of the earlier parts opened in their designs: Part I §§3.6(e), 3.8(b), (d), 4.9(b); Part II §§1.2(b), (d), 2.6(a), (c), 2.7(b)–(d), 3.8(a), (e), (f), 3.9(b), (c), 4.11(a), (d), (e), 4.12(b), 4.13(e), 5.14(f); Part III §§0.21, 2.4, 3.9(d), 3.14(b), 4.15(d), 4.16(d), 4.17(c), (d); Part IV §§1.2(b), 1.3(c), 1.4(c), (d), 2.5(d), 2.7(a), 3.8(a), (c), (d), 3.9(a), (b), 3.10(d), 4.12(a)–(c), 4.13 with its status line ("the opening, (a), (b) and (d) T1; (c) T2"); Part V §§2.5(c), 3.11(a), 3.12(a), 3.14, 4.17(a)–(b). Each states what the citing section uses.

Dependency check:

```
candidate: HyperfiniteLengthCategoriesPartVI is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 677 edges, 0 problem(s)
```

Section check (95 lines of one form, by roadmap: HyperfiniteLengthCategories 16, PartII 30, PartIII 6, PartIV 38, PartV 5; first and last shown):

```
UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartVI/README.md:204: HyperfiniteLengthCategories §3.8: no roadmap has that name
…
UNRESOLVED: TauCetiRoadmap/HyperfiniteLengthCategoriesPartVI/README.md:596: HyperfiniteLengthCategoriesPartIV §3.9: no roadmap has that name
sections: 95 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no line for a planned section. Every unresolved line names one of Parts I–V and says that no roadmap has that name; the earlier repair recorded that no edit of this package clears them, and that reason holds: the ids exist in those parts' designs (above).

Overlap check: read ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartX, ArithmeticTensorProductFormulaPartII, ActivationOfProjectedProductsPartIV, NonstandardExtensionsAndTransfer, CATZeroSpaces; nothing shared. (The arenas of ActivationOfProjectedProductsPartIV are those for costs of PressureLawsAndTaggedPacketsPartIII; the flags of ArithmeticTensorProductFormulaPartII are tariff flags; NonstandardExtensionsAndTransfer owns null sets at a convex subring of the hyperreals and names this roadmap for the counterpart in the collection's universe; CATZeroSpaces owns the real-valued inequalities and receives the ordered-field section. Pull requests 8409 and 8408 add other sections to CATZeroSpaces: see C02.)

**Headlines and downstream use.** Headlines of the Summary: the geometry of a pair-law cone (0.19; statable against Mathlib, as the Conventions say), the arena of views (3.9; not statable at the pins, named as such), grading along a chain (4.15(b), (d); not statable, covered by the same sentence). Each is stated in its layer with the hypotheses of the Summary.

- Downstream use: the arena of views (the filed headline), 6 clauses: length category C at G → HyperfiniteLengthCategoriesPartIII §2.4; charts, their points, constants and pairing → HyperfiniteLengthCategoriesPartIV §§4.12, 4.13; arena at g → 1.1 with 0.17; (J) → 3.8(d); legality, (A), (S), (O), (B) → HyperfiniteLengthCategoriesPartIV §4.13(a)–(d); (R) → HyperfiniteLengthCategoriesPartV §4.17.
- Downstream use: the metric on flags that SamplingFromExpandingNets takes (its filed text cites §10(b) of this part for d²), 4 clauses: fine points and d → 3.10; d² by pairings → 3.10(b); pseudometric and four-point estimate → 4.13(a) from 2.6; integral flags and floors → 4.12.
- Downstream use: the loss bound that ExtractionOfGaussianFlagsPartIV uses (its filed text cites §§13(b), 14(c), (d), 15(b), (d), 16(a), (c) of this part), 5 clauses: slicing and see_i → 4.14, 4.15; loss → 4.15(c); fat → 4.14(c); excess → 4.13(d); r ≥ 0 and c nondecreasing → stated in 4.15(d).

Filed text: 16 sections compared; departures: none. Notes on the comparison (board issue 41557): the filed locator of §3(b) (MeanValue.lean) is a plain slip for Covered.lean, corrected; the filed "Part III §8" for the relative-rank laws is cited as HyperfiniteLengthCategoriesPartIII §0.21, where that part's Conventions place it by name; NonstandardExtensionsAndTransfer §11(f) is cited at its present id §5.11(f); the two filed additions are carried as planned sections at the end of the layers that hold CATZeroSpaces §1.3 and StochasticOrders §4.1; the statuses of §9 are carried as filed (line 410). Beyond the filed text: Layer 0 (0.17–0.20), the route of 0.19 through the CAT(0) inequality, and the Checks.

Source independence: 14 passages compared with 2 sources (10 of OAI26TSF, 4 docstrings of OAI26lib's View.lean), none reproduced; closest, the comparison sentence of 3.9, 8 consecutive words (C01); largest share OAI26lib, 20 of 20 sections; contents compared with the file list of OAI26lib and with §§3 and 7.3.6 of OAI26TSF: sections 1.1–4.16 follow the `*Needs:*` chain 1.1 → 1.2 → 2.5 → 2.6 → 2.7 → 3.8 → 3.9 → 3.10 → 4.11 → … → 4.16, and Layer 0 has no counterpart: independent.

Research link: Layers 2–4 restate the flag geometry (CAT(0) cone, four-point estimate, grading) of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups, §§3 and 7.3.6 (README and OAI26TSF, read); Layer 0 and the CATZeroSpaces section extend Reshetnyak's inequality (Sturm, as CATZeroSpaces cites it) to ordered fields.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the openai/math library (27 files read) carries Layers 1–4, and Layer 0 is its arena geometry read over any ordered field with square roots. Field: metric geometry and nonstandard analysis, passes. No cited author matches the pull request's author.

## Not verifiable

- RankCircuits/Flags/Flat.lean of OAI26lib (the tactic of 1.2) is not among the readable texts; the README describes it in words and no statement rests on it.
- Elaboration: a design has no Lean file, and this lane does not elaborate.
- Automatic checks set aside as false positives: none. The 95 unresolved lines of the section check and the five "found nowhere" leads for Parts I–V are true as stated (those parts are designs on the board, not roadmaps on main or in an open pull request); they are not defects this README can repair and are reported to the human reviewers.

## Source issues

- none

## For the human reviewers

- Order of the family: Parts I–V, cited from 1.1 on, are designs on the board (Part I's submission is closed, Parts II–V are open), not on main, in no open roadmap pull request and not in the merge order. This part has to enter the order after all five.
- Layer 0 (0.17–0.20) is this roadmap's own generalisation: OAI26lib states the same geometry only over the residue fields R_g (Flags/Curvature.lean, Flags/Hinge.lean), and no refereed source states pair-law cones. The `Scope:` line counts it as carried by the development.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "31a8338b893e0df6d695bc7ee71d4523e39de289", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartVI~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
