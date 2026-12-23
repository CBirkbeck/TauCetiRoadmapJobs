<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43537#issuecomment-7999093814 -->
Review (claude) of 375e97e

Verdict: accepted

**Source independence:** 11 passages of prose compared with OAI26RHE at their locators and the statements of 7 modules with OAI26lib; none shared beyond short forced phrases (longest run three words in the three rewritten sentences); largest share OAI26lib, 13 of 24 section locators; contents compared with OAI26lib's modules: sections 1.1–3.13 correspond one to one to its modules in import order, the sectioning the filed text fixes; put to the human reviewers.

**Research link:** The sections are the formal counterpart of the frequency projections and the one-slot selector of OpenAI (2026), The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers, 3.6.3 and 3.6.5, which that preprint uses in its token lemma; rests on the README's Summary and on OAI26RHE pp. 244–252, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, read at commit 25d68c0), which carries all four headlines; OAI26RHE is an unrefereed preprint. Field: mathematics (number theory), verified from the sources. The clauses added beyond the library are derived here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding, two small corrections and one format note, none blocking. The three findings of the first round that an edit of this package could settle (the false Check of 2.7, the two Checks of Layer 3 that failed in positive characteristic, the three sentences too close to the manuscript) are repaired, and the repaired passages were recomputed. The first finding, that PressureLawsAndTaggedPacketsPartV is not yet a roadmap the rules let this one consume, was answered as not actionable in this package; I checked the reason and it holds (Part V's design now exists on the board and carries every cited id), so it is settled here and the order of the two designs is put to the human reviewers. The small corrections are a pointer that gives the still functions to the wrong part, and a `*Needs:*` line that omits a section of Part V.

## The findings of round 1

- **F01 (P1), the citations of PressureLawsAndTaggedPacketsPartV: settled, not re-raised.** The repair answered "not actionable in this package", because the cited sections are those of Part V's design, and whether that design is accepted first is not an edit of this package. I checked the reason against the text: Part V's design is on the board (I read it at its head 8eb8fb7, which is later than the head the repair read), and it has 2.3 with clauses (a)–(f) and (f)(i)–(iv), 2.4 with (a)–(c) and 4.8 with (b). Its "Downstream consumers" names this roadmap for 2.3, 2.4 and 4.8(b), and its Scope leaves the calculus on one stage to it. Restating those definitions here would plan a second time what Part V plans. The reason is right, so the finding is settled. What remains is a fact for the intake: Part V is still not on main, not in an open roadmap pull request and not in the merge order, and the section check still prints fifteen unresolved citations (below).
- **F02 (P2), the Check of 2.7 on the threshold: repaired.** The Check now reads "The hypothesis hi(r) ≤ a of the first inequality cannot be weakened to t·r ≤ a. At a = t·r and b = (1 − t)·r the terms in g_k cancel: … = (1 − t)·r·(g_j − g_(j+1)), which is negative for every k and j". Recomputed: `g_k·t·r − g_(j+1)·(1 − t)·r − (t·g_k − (1 − t)·g_j)·r = (1 − t)·r·(g_j − g_(j+1))`, and at the knife (1/2, 1/4), r = 1, k = j = 0, `0.5 − 0.5·1.0317434 = −0.0158717`.
- **F03 (P2), the two Checks of Layer 3: repaired.** 3.9 now says "When K has characteristic 0 or at least 5, 2 does not have size 0 … In characteristic 3 the value 2 is the image of −1, and in characteristic 2 of 0". Recomputed: in characteristic p ≥ 5 the integers with image 2 are `2 + pm`, of least absolute value `min(2, p − 2) = 2 > 1`. 3.11 now says "When some embedding is active in z … width a would be wrong" and gives the field with no ring map to ℂ as the case where 2 has every width; both hold.
- **F04 (P2), three sentences close to the manuscript: repaired.** The locator sentences of 2.8, 3.9 and 3.13 are rewritten. Set beside OAI26RHE lines 12855–12863, 12546–12548 and 12566, the longest shared runs are three words ("products and projections", "interval of slopes"), apart from the formula `tX + (1 − t)Y`.
- **C01 and C02 of round 1: applied.** The Check of 2.8 on the empty board now forces x = 0 and y = 0 and reads Cuts_d(0, 0, 0); 2.7 stands on the `*Needs:*` line of 3.12, in the Dependencies of Layer 3 and in the plan.

The repaired patterns were looked for in the rest of the text. No other Check claims sharpness that needs characteristic 0 or an active embedding (the Checks "Modes differ" and "A digit expansion" of 3.11 are stated for a number field). No other sentence says a variant of a definition fails. The other sentences describing the manuscript (1.3, 1.4, 1.5, 2.7, 3.10, 3.11, 3.12, the Boundaries) share at most a short forced phrase with it.

## C01 — The still functions of a hue are defined in PressureLawsAndTaggedPacketsPartV, and only their closure under products belongs to Part X

The last sentence of the first Boundary in "Scope and ownership" (line 531) says "The still functions of a hue, whose closure under products is 1.5(e), are PressureLawsAndTaggedPacketsPartX's". A reader who looks for the definition in Part X will not find it there. Part V's design defines still functions in its 3.6 and owns them "as definitions" in its Scope, and it leaves to Part X the claim that the still functions of a hue form a K-subalgebra. The filed text (board issue 40971, §5, Consumers) also names Part V for the still functions.

Say that the still functions of a hue are those of PressureLawsAndTaggedPacketsPartV §3.6, and that their closure under products, which is 1.5(e), is stated by PressureLawsAndTaggedPacketsPartX.

## C02 — The `*Needs:*` line of 3.11 does not list PressureLawsAndTaggedPacketsPartV §2.4, where signals and integer signals of size w are defined

3.11 is about signals `x : Ω → K`, and its clauses (a) and (b) are stated with integer signals of size a ("An integer signal of size a has width a in every mode", "Every bit signal is integer of size 0"). Both notions are those of PressureLawsAndTaggedPacketsPartV §2.4(a). The `*Needs:*` line (line 418) lists 3.9, PressureLawsAndTaggedPacketsPartV §4.8 and Mathlib. The section is reached through 3.9, so no order changes, but the line is read section by section. Add PressureLawsAndTaggedPacketsPartV §2.4 to the line, to the sentence for 3.11 in the Dependencies of Layer 3 and to the plan's prerequisites of 3.11.

## N01 — "safe only for the lines compatible with l" in the Check "Why Hardy ports" of 1.5

1.3(e) proves that Mark(l, a) is safe for the lines compatible with l; it does not prove that it is unsafe for the others. "1.3(e) gives safety only for the lines compatible with l" says what is meant.

## Questions for the author

- 3.11 and the §4.8(b) contract take modes, admissible values and Digits for any field K. Part V's design at the head I read still writes "A mode of a number field K" in its 4.8(b). The filed text of this roadmap (board issue 40971, §11) says "Let K be a field", and OAI26lib Sharp/Zoom.lean declares these notions for any field (OAI26lib file Sharp/Zoom.lean, lines 18–83), so the text here is true and says what it assumes. Will Part V's 4.8(b) be stated for any field? If it is not, the definitions for a general field have no owner but the sentence in 3.11.

## Verified sound

**Method.** This round I read the repaired passages against the first review, recomputed them, and reread every section of the README. For the text no repair touched I relied on the first round's table where its rows carry values, and recomputed the rows below myself. I opened seven library modules at commit 25d68c0 (Sharp/Gate/Knife, Selector, SmallSelector, CutWord, Rates, Game; Sharp/Zoom) and the manuscript at pages 244–252. This lane does not elaborate Lean, and a design has no `Suggested.lean`: nothing was elaborated.

**Sampled targets and locators.** All 13 sampled targets (1.1–1.6, 2.7, 2.8, 3.9–3.13) were read. Library locators opened this round: Knife (Knife, g, g_upper, threshold, lo, hi, threshold_lt, threshold_gt, north, south, line, board, partX, partY, gate, geo, select), Selector (Fuel, fuel_supply, take with `32 ≤ g`, selector with `32 ≤ g` and `exp (-g) ≤ d.eta`, width `a+b+C*g`), SmallSelector (small: `32 ≤ p`, size `1000000*p`), CutWord (read: width `a + C*(g+u.length+1)*u.length`), Rates (locate, bounded_slice, slab_lt with `a ≠ 0`), Game (Live: compact with `−exp (32*g)`, split with `t + exp (-32*g)` and `−t + exp (-32*g)`), Zoom (Zoom, Bound, Digits, Digitizes, DigitSupply, all under `[Field K]`). Each states what the README states, with the same hypotheses and constants. Manuscript locators: Definition 3.114 (p. 244), "Frequency and slope on a fine grid" and Definition 3.115 (p. 245), "Binning and sign choices" (pp. 245–246), "Uniform formulas and costs", Definition 3.116 and Lemma 3.118 (p. 246), Definition 3.120 and Lemma 3.121 (p. 250), Lemma 3.122 and "Reduction to bits" (p. 251), "Selecting one fraction" (pp. 251–252), Definition 3.123 and "Two slots" (p. 252): all at the pages given.

**Adversarial table** (the changed passages, the four headline theorems and the sampled targets recomputed this round).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.7 Check "The tolerance is needed" (new) | a = t·r, b = (1 − t)·r, all k, j; knife (1/2, 1/4), r = 1, k = j = 0 | difference `(1 − t)·r·(g_j − g_(j+1))`; `g_1 = e^(1/32) = 1.0317434`; `0.5 − 0.5158717 = −0.0158717` | negative for every k, j | none |
| 3.9 Check "The + 1 of a difference" (repaired) | characteristic 0, 5, 7, 3, 2 | char 0: only 2 ↦ 2; char 5: 2, −3, 7, least abs 2; char 7: 2, −5, least abs 2; char 3: −1 ↦ 2, abs 1 ≤ e^0; char 2: 0 ↦ 2 | true as now stated | none |
| 3.11 Check "Sums" (repaired) | focus(σ); wide on ℚ; wide on 𝔽_p(T) | `abs(σ(1 + 1)) = 2 > e^0`; no ring map 𝔽_p(T) → ℂ, bound clause empty, 2 ∈ O_K, finite range: every width | true as now stated | none |
| 2.8 Check "The empty board" (repaired) | n = 0 | board(0) = ∅; X_u = 0, Y_(u,v) = 0; x = 0 + 0, y = 0 + 0; select_(N,p)(0, 0) = 0 | Cuts_d(0, 0, 0) | none |
| 1.2(c), cap cited from Part V §2.3(e) (changed) | Part V 2.3(e); point stage | Part V: "The elements under the ceiling (n, c) form a port cap(n, c)"; point stage: cap(n, c) = K for c ≥ 0, {0} for c < 0, products c, d ≥ 0 ⇒ c + d ≥ 0 | cited claim exists; laws hold | none |
| 1.1(c) mixing and its Check | t = −1, c = 0, d = 1 in the point action | 1 under ((G, v), 0) and ((G, w), 1); formula gives −1; 1 is under (n, c) iff c ≥ 0 | fails at t = −1, as the Check says | none |
| 1.1(e) tilting | d ≥ c; d < c | `(d, 1) = (c, 1) + (d − c)(1, 0)`: bound `b + (d − c)t`; `(d, 1) = (c, 1) + (c − d)(−1, 0)`: `b + (c − d)(−t)`, the same | holds | none |
| 1.3(c) locating a rate (headline) | zero slice; point stage; the element `abs(b) + 1` | zero slice: every c lies in S, first hypothesis fails, vacuous; point stage: r = 0 with a = b = 0; `abs(b) + 1 ∉ S` would give `abs(b) + 1 ≤ b` | holds | none |
| 1.3(d) slab criterion | a > b | no rate in [a, b]; every nonzero slice of slab(a, b)x would be at a rate in [a, b], so slab(a, b)x = 0 ∈ P | consistent | none |
| 1.3(e) markers, orientation | x of rate 2 in Mark(l, 3), t = 1 | `1·2 < 3`: high(l, 1)x = x; `−3 < (−1)·2`: high(−l, −1)x = 0; sum x | agrees with the split | none |
| 1.4(c) box markers | a ≤ b, rate r ≥ 0 | box = high(−l, −b) − high(−l, −a); Mark(−l, −a·r) ⊆ Mark(−l, −b·r) as `−b·r ≤ −a·r` | holds | none |
| 1.5(c) location with a ≤ r | bounds 0 and r in 1.3(c) | Le side: nonzero s_i x ∈ Ge(0) ∩ Le(c) ⇒ 0 ≤ c; Ge side: z ∈ Ge(c) ∩ Le(r), z ≠ 0 ⇒ c ≤ r | holds | none |
| 1.6 Check "Every port of a track is an ideal" | T(k, r) = Ge(r) | `A·T(k, r) = T(0, 0)·T(k, r) ⊆ T(k, r)`; needs Ge(0) = A | holds | none |
| 2.7(a) margins | knife (1/2, 1/4), r = 1; (k, j) = (0, 0), (3, −2) | `0.75 − 0.257936 = 0.492064 > 0.4375`; `g_3 = 1.098285`, `g_(−2) = 0.939413`, threshold `0.079436`; `0.823714 − 0.242308 = 0.581406`; `(1 + η/4)(1 − η/8) = 1 + η/8 − η²/32` | holds | none |
| 2.7 lines | four (u, v) | line: (0,1), (0,2), (1,2), (1,0); south: (1,2), (2,1), (2,0), (0,2); union = all six lines of the axis | as the Check says | none |
| 2.7(c) three regimes (headline) | x ∈ Gt(hi), Lt(lo), between; rate a > hi(r) | above-cuts (x, x), (0, 0), (x, 0) ⇒ s_p(xy), 0, s_p(scan_N(x, y)); Ge(a) ⊆ Gt(hi(r)) for hi(r) < a | holds | none |
| 2.8(b) recipes (headline) | top, bottom, middle; N > n | top: `Σ_k F = X_u`, `Σ_m G = Y_(u,v)`, `Σ_v Y = y`, `Σ_u X = x`; middle: `b ≥ r − hi(r) > 0`; for k ∈ board(N) outside board(n), piece₁(s_i x) = s_i F_k = 0 since Range asks the match for every k | holds | none |
| 3.9(d) bins | budget, size, a = 0, b = 2 | `b − a ≤ e^(2g − g)`; `64g + 1 ≤ 65g`; `f_0 + f_1 = z_0 − z_2 = x` | holds | none |
| 3.10 small selector | q = 32 | `2n ≤ 4e^128 ≤ e^160`; `e^96/8 ≈ 6.15·10⁴⁰ > 102400`; budgets 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; `800000·32 + 2 = 25600002 ≤ 32000000` | holds | none |
| 3.11 digit expansion | S = {0, 1, 2, 3}, w = log 3 | `Σ e^(−κ) = 1/2 + 1/2`; `3·2^H ≤ 3e^D` iff `D ≥ H log 2`; combination `H log 2 + log 3 + b` = direct bound `3e^(b + H log 2)` | holds | none |
| 3.12(b′) and (c) (headline) | g = 1, g = 2, C = 10⁶ + D | (b′): `Cg ≥ 32g + D` at g = 1; (c): `10⁶ + D < 10⁶ + 2D` at g = 1, `2·10⁶ + 2D ≥ 2·10⁶ + 2D` at g = 2; `q = g + κ_i + κ′_j ≥ 32` | holds; (c) keeps g ≥ 32 | none |
| 3.13(b), (b′) | length 1, length 2 | high: `Cg ≤ C(g + 2)`; box: `C(g + 1) + 1 ≤ C(g + 2)`; `(g + 3) + (g + 3) = (g + 3)·2` | holds | none |
| Point stage (Examples of Layer 1) | the laws of a stage | exactly one of high(l, t), high(−l, −t) is id; c > 0: cut_h(c) = id, c < 0: cut_(−h)(−c) = id; Mark(l, a) = K for a ≤ 0; no slice at a rate r > 0 | is a stage with no points | none |

**Supplier citations resolved.** PressureLawsAndTaggedPacketsPartV, at the head of its design on the board: 2.3(a)–(f), 2.4(a)–(c) and 4.8(b) exist and state what 1.1–3.13 use (actions over a commutative ring with the one-sided tandem law; the stage laws clause by clause; ports, cap as a port, Ge, Le, rates, points, Mark, Slope, rooted, hues; (f)(i)–(iv) as 1.1(a) and 1.1(d) recall them; watches with positive and rooted values, Get, integer signals, Slope_e, the compact and split moves, the bind, pair, batch and summable-cost rules; modes, Digits, "digitizes", DigitSupply). The one difference is the field of 4.8(b) (Questions). PressureLawsAndTaggedPackets at the head of its open roadmap pull request (4300cfd): Conventions (Arch K), §1.1 (scenes, frames, cells), §2.10 and §5.1 (named under "Words with other meanings") exist. DispersiveHarmonicAnalysis §2.2 on main is "Bilinear Fourier multipliers and the Coifman–Meyer theorem", named for comparison only. TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests.

**Library declarations at the pin** (Mathlib 9a422c5): `Real.add_one_le_exp` and `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean), `Real.exp_one_gt_two` (Analysis/Complex/ExponentialBounds.lean), `csInf_le` and `exists_lt_of_csInf_lt` (Order/ConditionallyCompleteLattice/Basic.lean, the second as the dual of `exists_lt_of_lt_csSup`), `exists_between` (Order/Basic.lean), `Int.card_Ico` (Data/Int/Interval.lean), `Finset.abs_sum_le_sum_abs` (Algebra/Order/BigOperators/Group/Finset.lean), `Nat.le_ceil` (Algebra/Order/Floor/Semiring.lean), `Filter.eventually_all` (Order/Filter/Finite.lean), `Filter.eventually_ge_atTop` (Order/Filter/AtTopBot/Defs.lean), `NumberField.RingOfIntegers` (NumberTheory/NumberField/Basic.lean), `NumberField.IsTotallyComplex` (NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean), `norm_sum_le` (Analysis/Normed/Group/Basic.lean). All exist.

**Duplication audit.** Nothing changed in what the roadmap owns, and the first round's search (high cuts, the binary selector, cut words, Hardy ports, admissible sums) found no other owner on main or at the open heads. The overlap list for this round names no pull request that changes this roadmap, no dropped id and no second copy. The repair removed the one overlap with Part V's design: "cap(n, c) is a port" is now cited from Part V §2.3(e), which owns it.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartVII; nothing shared (PressureLawsAndTaggedPackets owns scenes, cells and Arch K, which are cited).

**Supplier order.** The dependency check:

    candidate: PressureLawsAndTaggedPacketsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 96 roadmaps, 413 edges, 0 problem(s)

No UPWARD and no CYCLE line. The section check:

    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVI/README.md:74: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
    (the same line for README lines 101, 138, 169, 207, 229, 285, 323 and 476, §2.3; 365, 396, 449 and 476, §2.4; 418 and 449, §4.8)
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 15 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Fifteen UNRESOLVED lines, all of the one cause of F01, settled above; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The plan declares no supplier addition (`gaps` is empty), and the README has no "must provide" line and no `gap:` token. Every cross-roadmap citation on a `*Needs:*` line carries the roadmap's full name and a sign.

**Completeness.** Every section has its hypotheses, a locator, a status and a `*Needs:*` line; every layer ends with Examples and Dependencies. All 43 Checks were evaluated and are true. The README has no pull-request number, date, machine path or process word.

**Downstream use.** The statements the roadmap is for, from its Summary and its "Downstream consumers":

- Downstream use: the selector move 3.12(c), 8 clauses: live game over K → PressureLawsAndTaggedPacketsPartV §2.4(b); mode z → PressureLawsAndTaggedPacketsPartV §4.8(b), taken for any field as 3.11 says; Fuel(z, C) → 3.12; knife d → 2.7; g ≥ 32 and e^(−g) ≤ η → Mathlib `Real.exp`; Width(z, a, x) → 3.11; Get(g, ·) → PressureLawsAndTaggedPacketsPartV §2.4(a); Cuts_d at every watch → 2.7 and PressureLawsAndTaggedPacketsPartV §2.4(a).
- Downstream use: recipes realise the selector 2.8(b), 5 clauses: stage R → PressureLawsAndTaggedPacketsPartV §2.3(d); positive x, y → PressureLawsAndTaggedPacketsPartV §2.3(e); recipe Prep(n, x, y) → 2.8; Matches(high(line(u, v), threshold(k, m)), ·, ·) → 1.4 and 2.7; Cuts_d → 2.7.
- Downstream use: reading a cut word 3.13(b), 5 clauses: Fuel → 3.12; Width → 3.11; cut word and its length → 3.13; Get → PressureLawsAndTaggedPacketsPartV §2.4(a); Reads_w → 3.13.

Every clause has a provider; those of Part V are its design's sections, read at its board head.

**Copyright, licences and scope.**

Source independence: 11 passages of prose compared with OAI26RHE at their locators and the statements of 7 modules with OAI26lib; none shared beyond short forced phrases (longest run three words in the three rewritten sentences); largest share OAI26lib, 13 of 24 section locators; contents compared with OAI26lib's modules: sections 1.1–3.13 correspond one to one to its modules in import order, the sectioning the filed text fixes; put to the human reviewers.

Research link: The sections are the formal counterpart of the frequency projections and the one-slot selector of OpenAI (2026), The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers, 3.6.3 and 3.6.5, which that preprint uses in its token lemma; rests on the README's Summary and on OAI26RHE pp. 244–252, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, read at commit 25d68c0), which carries all four headlines; OAI26RHE is an unrefereed preprint. Field: mathematics (number theory), verified from the sources. The clauses added beyond the library are derived here.

Filed text: 13 sections and the preamble compared (board issue 40971); departures: none. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f), and the port claim of §2(c) as a citation of its §2.3(e); §5(c) keeps the filed a ≥ 0 beside the added a ≤ r; §§12(b) and 13(b) stand beside the added (b′); the spindle "axis 6" of §§5, 7, 8, 10 and 12 stands as the clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b) and 3.12(d) beside the general ι; the statuses T1 are carried. The consumer note of §5 on the still functions is the subject of C01.

## Not verifiable

- The clauses that PressureLawsAndTaggedPacketsPartVII, VIII, IX and X are said to take ("Downstream consumers"): those parts have a filed text and no design that I could open; the lists were not checked.
- Eleven of the eighteen library modules were not reopened this round (Planes, Stage, Boxes, Form, Track, Recipe, Scatter, Width, Half, Test/Frozen, Spectrum/Action); for them I rely on the first round, which read them line by line.
- That the library's declarations are proved: their terms are closed in the text, but nothing was built.
- Lean: this lane does not elaborate, and the design has no `Suggested.lean`.

Automatic checks set aside as false positives: none. The fifteen UNRESOLVED lines are true of the tree as it is; their cause is the order of the two designs.

## Source issues

- none

## For the human reviewers

- Order: every section cites PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 or 4.8. Part V's design is on the board, under repair, and not in the merge order. Part VI should be placed after it, not after PressureLawsAndTaggedPackets.
- Sections 1.1–3.13 correspond one to one, in the same order, to thirteen modules of OAI26lib. The filed text (board issue 40971) fixed this sectioning, and sibling parts cite it by number.
- Licence: OAI26lib and OAI26RHE are in openai/math under Apache-2.0, machine-written and unrefereed; the README restates the library's declarations in prose and keeps its names (Stage, Port, Knife, Fuel) in plain type.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "375e97e99e78eb1e161b44785f098f92f6a10436", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVI~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
