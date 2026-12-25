<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45054#issuecomment-8073126919 -->
Review (claude) of ab03db2

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (8 of OAI26TSF, 4 docstrings of OAI26lib), none shared beyond formulas and one paragraph title used as a locator; largest share OAI26lib, 20 of 20 sections; contents compared with the file list of OAI26lib: sections 1.1–4.16 gather one to four files each in an order the `*Needs:*` chain 1.1 → 1.2 → 2.5 → 2.6 → 2.7 → 3.8 → 3.9 → 3.10 → 4.11 → … → 4.16 forces, and Layer 0 has no file: independent.

**Research link:** Layers 2–4 restate the flag geometry (CAT(0) cone, four-point estimate, grading) of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups, §§3 and 7.3.6 (README and OAI26TSF, read); Layer 0 and the CATZeroSpaces section extend Reshetnyak's inequality (Sturm, as CATZeroSpaces cites it) to ordered fields.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the openai/math library (27 files read) carries Layers 1–4, and Layer 0 is its arena geometry read over any ordered field with square roots. Field: metric geometry and nonstandard analysis, passes. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The `*Needs:*` and Dependencies lines cite the sections of Parts I–V without a sign, so no supplier edge to the five earlier parts is read

   An implementer and the scheduler take the order of work from these lines. Every citation of HyperfiniteLengthCategories and its Parts II–V on a `*Needs:*` line or in a Dependencies paragraph is written as a bare number after the roadmap's name, for example `HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 2.6` on the `*Needs:*` line of 1.1 (line 204) and the same in the Dependencies of Layer 1 (line 290); the prose of the same sections writes them with the sign (`HyperfiniteLengthCategories §4.9`, line 193). Several of the bare numbers are also section numbers of this roadmap (2.6, 2.7, 3.8, 3.9, 3.10, 4.11, 4.12, 4.13).

   How I know that the edges are lost: on the README as written, the section check reports `0 finding(s)` and the dependency check places the roadmap "after SimultaneousArithmeticRealizationPartIV", with no edge to any part of the family. On a copy in which only these citations were given their sign (`HyperfiniteLengthCategoriesPartII §2.6`, and so on, nothing else changed), the section check reports 95 lines of the form `UNRESOLVED: … HyperfiniteLengthCategoriesPartIV §3.10: no roadmap has that name`. So the bare form is read as no citation at all (it is not read as this roadmap's own 2.6 or 3.8 either: that would make 1.1 and 2.6, or 1.1 and 3.8, a cycle, and none is reported). The merge order built from these lines would put this roadmap before the five roadmaps whose flags, charts, residue fields and rich families every section from 1.1 on is stated with.

   The smallest change: write each of these citations with the roadmap's full name and a sign, lists with `§§` (`HyperfiniteLengthCategories §§3.8 and 4.9; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartV §§2.5, 3.11 and 3.12` for 1.1), on the 14 `*Needs:*` lines and in the four Dependencies paragraphs that cite them. Tested on the instance: with the signs, the 95 citations are read, each as a citation of the named roadmap. That they then do not resolve states a fact the present form hides: Parts I–V are not on main, not in an open pull request and not in the merge order (they are packages on the board; Parts II and IV have no design yet, so the ids `L.k` cited for them are the ones this design expects from their filed layer maps). I checked the expected ids against what exists: the layer maps of the Conventions agree with the filed texts of Parts I, II and IV and with the designs of Parts III and V, and the clauses cited (listed under Verified sound) are there. When this roadmap can enter the order relative to Parts I–V is for the maintainers (last section); the README should not be written so that the question cannot be seen.

**Summary.** The mathematics of the design is sound: every statement, route and Check I recomputed holds, the filed text is carried without departure, the two planned supplier additions are general, true and not stated anywhere yet, and every source locator and library name I opened is right. One finding blocks: the `*Needs:*` and Dependencies lines cite the five earlier parts of the family without a section sign, so the tools read none of those supplier edges, and the clean result of the section check is an artefact of that form. There are four small corrections and three format notes, none blocking.

## C01 — The Conventions promise a Lean statement of 3.9 "against the companion files" of Parts I–V, which a roadmap's Lean file cannot import

The bullet "Formal statements" (line 41) says the arena of views "is stated against the companion files of HyperfiniteLengthCategories through HyperfiniteLengthCategoriesPartV". A roadmap's `Suggested.lean` imports only the pinned Mathlib and Tau Ceti, never another roadmap's module, and neither pin has length categories, charts or legality (searched by object; the only CAT(0) declarations are the real-valued ones the README names). So 3.9 is not statable at the pins. Say so: "3.9 is not statable at the pins: its carriers (length categories, charts, legality, rich families) are defined by the earlier parts and by no pinned library; the module docstring names it." The Layer 0 statements (0.17 structures, 0.19(b)–(e)) are statable against Mathlib alone, as the bullet says.

## C02 — "Their routes are the collection's routes" is not true of 0.19, which says so itself

The Conventions (line 35) say of 0.17–0.20 that "their routes are the collection's routes". In 0.19 the triangle inequality is derived from the CAT(0) inequality and (b) from the planned CATZeroSpaces section, and the same section states that the library "proves (b) by the cone algebra and the triangle inequality from (b)". Both routes are correct (I checked each); the sentence of the Conventions should read "their routes are the collection's, except in 0.19, where the triangle inequality and (b) are routed as that section says".

## C03 — The three-lines Checks of 4.13 and 4.15 are the manuscript's Examples 3.8 and 7.23, and the Conventions present the Checks as written here

The Conventions say "the Checks are written here". The instance of the Checks of 4.13–4.15 (three lines in a plane, the sum of two indicators being the constant flag 1, and the grading along the third line sending both indicators to one flag) is Example 3.8 (p. 45) and Example 7.23 (p. 141) of OAI26TSF (OAI26TSF lines 2200–2205 and 7008–7012); the README recomputes it in other units (dim V = 2, so d² = 2 where the manuscript, with V of length one, has 1) and adds the values of fat, gain and the bound of 4.15(d), which are its own. Add the two locators to the Checks' opening sentence in 4.13 and to the first Check of 4.15.

## C04 — The Check "(f) in one arena" of 2.7 holds for every statement of that shape

With U = V, Z = X and W = Y the hypotheses and conclusions of 2.7(f) are the same expression on both sides, so the Check passes for any comparison whatever and tests nothing. One that could fail takes two different pairs: in one-point weighted cones with weights 1, x − y = 1 and z − w = 2 give owe(X, Y, t) = max(1 + t, 0) ≤ max(2 + t, 0) = owe(Z, W, t) for all t and owe(Y, X, t) = 0 = owe(W, Z, t) for t ≤ 0, and the conclusions read max(1 + b, 0) ≤ max(2 + b, 0) and d(X, Y) = 1 ≤ 2 = d(Z, W); with the roles of the pairs exchanged the hypothesis fails at t = 0.

## N01 — "Its filed text" in the Conventions is a word of the board's process

Lines 21 and 31 speak of "the short references §1–§16 of its filed text" and "the clause §3(b) of the filed text". A reader of the roadmap has no such text; "the family's short references §1–§16" says the same.

## N02 — "Arena" names a different object in PressureLawsAndTaggedPacketsPartIII

The Terminology bullet separates "flat", "rel" and "mesh" from their namesakes but not "arena", which PressureLawsAndTaggedPacketsPartIII §1.3 uses for an arena of costs over a scene (its "arena of a pool"). One clause there would do.

## N03 — The plan lists 2.7 as needing the stop-loss addition, and the README says no section uses it

In `design/plan.json` the entry `stop-loss-half-line-window` has `neededBy: ["2.7"]`, while the README (end of the StochasticOrders contract) says "No section of this roadmap uses this addition" and target 2.7 has no such prerequisite. The README is right (2.7(f) is routed through 2.7(d), (e)); the plan's field should be empty or say "comparison only".

## Verified sound

**Adversarial table** (sampled targets, headlines, and the target the finding touches; values computed by me).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.17 square-root map | x < 0; K = ℚ | (√x)² = max(x, 0) = 0 forces √x = 0; 2 has no root in ℚ | unique where it exists | none |
| 0.17 weighted model | A = {1, 2}, w = (1, 2), X = (1, 0), Y = (0, 3) | tr X = 1, tr Y = 6, m = 3, d² = 1 + 2·9 = 19; shift(X, 1) ⊔ Y = (2, 3), owe = 8 − 6 = 2; owe(X, Y, 0) = 1, owe(Y, X, 0) = 6, d₁ = 7; reversed convention 0 | axioms and Check hold | none |
| 0.17(b), (c) | f = 1, k = 0 with m = 0; b = 0 in a/b | (c) with integrals 0 ≤ 0 and AE(0 ≤ 1) gives AE(1 = 0); f/0 = 0 has integral 0 = a/0 | hold | none |
| 0.18(d) | same model, a = −1, 1 | owe(X, Y, −1) = 0 and (0, −1) ≤ (0, 3); owe(Y, X, −1) = 2·max(3 − 1, 0) = 4; 2 − 4 = −2 = 1 − 6 + 3 | holds | none |
| 0.18(e) | one atom, X = 1, Y = −1 | x − y + t = 0 at t = −2; ε at t = −2 + ε | sharp | none |
| 0.18(f) | m = 0 | AE of every predicate, so X = Y by (ii); c(0) exists | one element | none |
| 0.19(a), last bound | expansion | d(X+Z, Y+W)² ≤ Σ norms² + 2π(X,Z) + 2π(Y,W) − 2(π(X,Y) + π(X,W) + π(Z,Y) + π(Z,W)) by (S) twice | holds | none |
| 0.19(d) CAT(0) | X = 0, Y = 2, Z = 1, t = 1/2 | 0 = 1/2 + 1/2 − 1 | equality in the model | none |
| 0.19(c) triangle | t = a/(a + b), a = d(Z, X), b = d(Z, Y) | a²/t + b²/(1 − t) = a(a + b) + b(a + b) = (a + b)²; a = 0 gives Z = X | holds without (b) | none |
| 0.19(b) through the planned section (ii) | (x₁, x₂, x₃, x₄) = (X, Y, W, Z) | d(X,W)² + d(Y,Z)² ≤ d(Y,W)² + d(Z,X)² + 2d(X,Y)d(W,Z); difference of the squares = 2(π(X,Z) + π(Y,W) − π(X,W) − π(Y,Z)) | both forms follow | none |
| 0.19 cone-algebra remark | (βX, αW, βY, αZ) in (a) | 2α²β² + 2αβ(π(X,W) + π(Y,Z) − π(X,Z) − π(Y,W)) ≥ 0 | as stated | C02 |
| 0.19(e) | X = 0, Y = 1, Z = 1, W = 0 | 0 + 0 < 1 + 1 | strict | none |
| 0.19 clamp | X = 0, Y = 1, t = 2 | seg = Y, d(seg, X) = 1 ≠ 2 | Check right | none |
| 0.20(a) sorting of owe | route with P′, Q′ | tr(P′ ⊓ Q′) + tr(P′ ⊔ Q′) − tr(Z ⊓ W) − tr(Z ⊔ W) = tr P′ + tr Q′ − tr Z − tr W | holds | none |
| 0.20(c), a ≤ 0 | X = 0, Y = 1, Z = 2, a = 1 | owe(2, 2, 1) = 1 > 0 = owe(0, 1, 1); for a ≤ 0, x ≤ z gives max(a, 0) = 0 | hypothesis needed and present | none |
| 0.20(e) | x − y = 1/2, a = 0, b = 1; (z, w) = (1, −3), (−1, 2), (3, 1) | 5/4 ≤ 9/4 ≤ 9/4; 0 ≤ 9, 4 ≤ 9, 1 ≤ 1 for the upper bound | holds with no order on a, b | none |
| 0.20 last Check | same model | 5 ≤ 7 ≤ √57 ≈ 7.55 | holds | none |
| 1.1 | library structure read field by field | (J), (A), (S), (O), (B) over probes, seven clauses of (R) | as stated | R01 (its Needs line) |
| 1.2(a) | one point | one-element internal type is a probe | holds | none |
| 1.4(a) route | q fails at i | g(i) ≤ f(u) − n = f(c) − 1 < f(c), against res(mass)·f(c) ≤ ∫ᴿf ≤ ∫ᴿg | route closes | none |
| 1.4 Checks | μ = 0; Dirac at i₀ | first alternative and improper filter; p a.e. ⇔ p(i₀) | hold | none |
| 2.7(d) | δ = (f(b) − f(a))/(4(b − a)), v = f − 2δx | v(b) − v(a) = (f(b) − f(a))/2 > 0; v(x) ≤ v(y) − δ(x − y); second form: κ(x − y) ≤ \|κ\|δ/(\|κ\| + 1) ≤ δ | holds | none |
| 2.7(d) Check | indicator of unbounded elements, y = x/2 | hypothesis holds, f(b) = 1 > 0 = f(0) | legality needed | none |
| 2.7(f) | F(y) − F(x) | ≤ 2(y − x)(owe_XY(x) − owe_ZW(x)) + m(y − x)² ≤ m(y − x)² | holds; its Check is empty | C04 |
| 3.9 Check; 3.10 | dim carrier = 0; dim V = 0 | weight read(0) = 0, one point; unit res(1/v(G)) > 0 (1/v(G) is not < v(G)⁻¹), weight 0 | hold, no division by 0 | none |
| 4.12 | ZSeg(a, a), ZSeg(a, a − 1); const_a | cardinality 1 and 0; floor at distance (res a − res⌊a⌋)√dim V | hold | none |
| 4.13 Checks | three lines, dim V = 2 | X + Y = const_1; pair(X, Z) = 0, pair(X + Y, Z) = 1; d² = 2; CN bound 3/2, d(mid, Z)² = 1/2 + 1 − 1 = 1/2; quadGap(X, Z, Y, Z) = 8 − 2 = 6, 1/2 ≤ 6/4 | hold | C03 |
| 4.13(d) Rect | U = {u, v}, a = {u}, b = {v} | Rect(a, b, ā, b̄) by the second alternative at both; Rect(a, b, a, b) fails at u | holds | none |
| 4.14(d) gain bound | sector (ℓ₃, ⊤), c = 0, 1, −1 | gain = 3/4; bounds r + max(1 − r, 0)² (= 3/4 at r = 1/2), 1 + r, −1 + r + max(2 − r, 0)² (= 3/4 at r = 3/2) | holds, attained | none |
| 4.15(c), (d) | slicings ⊤ ⊇ ℓ₃ ⊇ ⊥ and ⊤ ⊇ ℓ₁ ⊇ ⊥ | loss = 2 = 4(3/4 − 1/4); bound 8r + 4max(1 − r, 0)² ≥ 4; second slicing 1 + 1 = 2, loss 0; term i of the route = 16r·fat(lo_i) + 8(c_i − c_(i+1))fat(lo_i) + charges | hold | C03 |
| 4.16(a), moments | n = 0; X = const_1 | single slice (⊥, ⊤), both terms 0; Riemann sum of t ↦ dim Z_t with error ≤ (h/k)·dim V | hold | none |
| Planned CATZeroSpaces section (i)–(iii) | algebra; circle of length 4 | (i) three CN inequalities sum to the bound; (ii) ((1 − η)/η)d₁₂² = (η/(1 − η))d₃₄² = d₁₂d₃₄, equality when d₁₂ = 0 or d₃₄ = 0; (iii) sum gives (1 − t)d(x,x′)² + t·d(y,y′)² − t(1 − t)(d(x,y) − d(x′,y′))²; circle: 8 ≰ 4, and a CN point of (0, 2) would be 1 or 3, where 4 ≤ 0 fails | true over any ordered field | none |
| Planned StochasticOrders section | φ(x) = ∫max(x − t, 0)dν_ρ(t) | ∫_(t₀)^x ν_ρ([t₀, s])ds = ∫_(t₀)^x ρ; square: ρ = 2(x − t₀) | true | N03 |

**Sources.** OAI26TSF, at the printed pages (running heads read): Proposition 3.7, p. 44; Lemma 3.9, p. 45; Definition 3.11, Lemmas 3.12 and 3.13, p. 46; §7.3.6 from p. 138; the paragraph on the triangle and four-point inequalities, p. 140 (it proves the triangle inequality by the optimisation in t that 0.19 uses); rescaling, standard parts and completion, and Definition 7.22, p. 141. Each supports what the README attributes to it. OAI26lib: all 527 declaration names of the Locators paragraphs found in the 27 files they name; statements read against the README in Arena.lean (the two structures, field by field), MeanValue.lean, AE.lean, Receipt.lean, VolView.lean, RawPts.lean, Whole.lean, Loss.lean, Bins.lean, Tick.lean, Moment.lean and Incidence.lean, with the hypotheses as the README has them (a ≤ b in the mean value statements, r ≥ 0 and c nondecreasing in the loss bound, the second arena in 2.7(f)).

**Library at the pins.** `Real.sqrt_nonneg` and `Real.sq_sqrt'` (`Mathlib/Analysis/Real/Sqrt.lean`, the latter `√x ^ 2 = max x 0`), `Finset.card_biUnion_le`, `IsStrictOrderedRing`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`, real-valued only), `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (`TauCeti/MeasureTheory/Integral/LayerCake.lean`). Neither pin has a pseudometric with values in an ordered field, arenas or joint laws. This lane does not elaborate, and a design has no Lean file.

**Supplier and order audit.** Dependency check:

```
candidate: HyperfiniteLengthCategoriesPartVI is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 667 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line; R01 says why the second result does not cover the sibling citations. Resolved by reading: CATZeroSpaces §§1.1, 1.3, 2.1 on main (real-valued; Layer 1 ends at 1.3, and the open revision of pull request 8409 adds a §1.4 on another subject, so the plan's expected id 1.5 is free); StochasticOrders §4.1 on main (probability laws, all thresholds; Layer 4 ends at 4.5); RealFunctionsDerivativesAndVariation §2.2 and ProbabilisticAndMetricNumberTheory §2.7 on main; ContinuousRankLatticesAndFiltrations §4.2, PartII §§1.1 and 7.2, PartIII Conventions and §§1.1, 2.1, 2.2, PartIV §§2.1–2.3 and NonstandardExtensionsAndTransfer §5.11(f) at their open heads. Sibling parts: layer maps of Parts I, II, IV against their filed texts and of Parts III, V against their designs; clauses opened: Part II §§2.6(a), (c), 2.7(b)–(d), 3.8(a), (e), (f), 3.9(b), (c), 4.11(a), (d), (e), 4.12(b), 4.13(e); Part III §§0.21, 3.14(b), 4.15(d), 4.16(d), 4.17(c), (d); Part V §§2.5(c), 3.11(a), 3.12(a), 3.14, 4.17(a)–(b). The two planned additions: both suppliers are on main, each statement is in the supplier's generality and belongs to the layer named, the README lists each as a section the package adds, and no roadmap, Mathlib or Tau Ceti states either (MetricPoincareInequalities only remarks, not as a target, that its routes work over an ordered field).

Overlap check: read ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartX, ArithmeticTensorProductFormulaPartII, NonstandardExtensionsAndTransfer, ActivationOfProjectedProductsPartIV, CATZeroSpaces; nothing shared (NonstandardExtensionsAndTransfer owns null sets at a convex subring of the hyperreals and names this roadmap for the counterpart in the collection's universe; CATZeroSpaces owns the real-valued inequalities and receives the ordered-field section; the others share the word "arena" only, N02).

**Headlines and downstream use.** Headlines of the Summary: the geometry of a pair-law cone (0.19), the arena of views (3.9), grading along a chain (4.15(b), (d)); each is stated in its layer with the same hypotheses.

- Downstream use: the arena of views (filed headline), 6 clauses: length category C at G → HyperfiniteLengthCategoriesPartIII §2.4; charts and their points, constants, pairing → PartIV §§4.12, 4.13; arena at g → 1.1 with 0.17; (J) → 3.8(d); legality, (A), (S), (O), (B) → PartIV §4.13(a)–(d); (R) → PartV §4.17.
- Downstream use: the metric on flags taken by SamplingFromExpandingNets (its filed text cites §§10, 10(b), 12–13 of this part), 4 clauses: fine points and d → 3.10; d² by pairings → 3.10(b); pseudometric and four-point estimate → 4.13(a) from 2.6; integral flags and floors → 4.12.
- Downstream use: the loss bound used by ExtractionOfGaussianFlagsPartIV (§15(a)–(d)), 5 clauses: slicing and see_i → 4.14, 4.15; loss → 4.15(c); fat → 4.14(c); excess → 4.13(d); r ≥ 0 → stated in 4.15(d).

The consumers listed under Downstream consumers agree with the sections their filed texts cite (eight consumers compared).

Filed text: 16 sections and two additions compared; departures: none. (The filed locator of §3(b) is corrected to the library's Covered.lean as a plain slip; the filed "Part III §8" for the relative-rank laws is cited as HyperfiniteLengthCategoriesPartIII §0.21, where that part's design places it and says so; NonstandardExtensionsAndTransfer §11(f) is cited at its present id §5.11(f).)

Source independence: 12 passages compared with 2 sources (8 of OAI26TSF, 4 docstrings of OAI26lib), none shared beyond formulas and one paragraph title used as a locator; largest share OAI26lib, 20 of 20 sections; contents compared with the file list of OAI26lib: sections 1.1–4.16 gather one to four files each in an order the `*Needs:*` chain 1.1 → 1.2 → 2.5 → 2.6 → 2.7 → 3.8 → 3.9 → 3.10 → 4.11 → … → 4.16 forces, and Layer 0 has no file: independent.

Research link: Layers 2–4 restate the flag geometry (CAT(0) cone, four-point estimate, grading) of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups, §§3 and 7.3.6 (README and OAI26TSF, read); Layer 0 and the CATZeroSpaces section extend Reshetnyak's inequality (Sturm, as CATZeroSpaces cites it) to ordered fields.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the openai/math library (27 files read) carries Layers 1–4, and Layer 0 is its arena geometry read over any ordered field with square roots. Field: metric geometry and nonstandard analysis, passes. No cited author matches the pull request's author.

## Not verifiable

- The file Flags/Flat.lean of OAI26lib (the tactic of 1.2) is not in the readable texts; no statement rests on it.
- The designs of HyperfiniteLengthCategories (Part I), Part II and Part IV: Part I's was not at hand and the other two do not exist yet, so the ids cited for them were checked against their filed texts (section number and clause letter), not against a README.
- Automatic checks set aside as false positives: the five "no roadmap … on main or in an open pull request" leads for Parts I–V are true as stated and are the subject of R01, not set aside.

## Source issues

- none

## For the human reviewers

- Order of the family: Parts I–V, which every section from 1.1 on cites, are packages on the board, not on main, in no open pull request and not in the merge order; Parts II and IV have no design. Whether Part VI's design proceeds before theirs is the maintainers' decision.
- Layer 0 (0.17–0.20) is this roadmap's own generalisation: the library states the same geometry only over the residue fields R_g (RankCircuits/Flags/Curvature.lean and Hinge.lean); no refereed source states pair-law cones. The `Scope:` line counts it as carried by the development.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ab03db2bbf9f5932d365c20145c958e114393fb7", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
