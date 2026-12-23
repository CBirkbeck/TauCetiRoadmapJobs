<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43537#issuecomment-7989506366 -->
Review (claude) of 3fd8c8d

Verdict: needs_changes

**Source independence:** 12 passages of prose compared with OAI26RHE at their locators and the 13 sections' statements with OAI26lib; three sentences too close to OAI26RHE (R04), none shared with OAI26lib beyond what the mathematics forces; largest share OAI26lib, 13 of 24 section locators; contents compared with OAI26lib's modules: sections 1.1–3.13 correspond one to one to its modules in import order, an order the `*Needs:*` chain forces for 10 of 13; put to the human reviewers.

**Research link:** The sections are the formal counterpart of the frequency projections and the one-slot selector of OpenAI (2026), The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers, 3.6.3 and 3.6.5, which that preprint uses in its token lemma; rests on the README's Summary and on OAI26RHE pp. 244–252, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, read at commit 25d68c0), which carries all four headlines; OAI26RHE is an unrefereed preprint. Field: mathematics (number theory), verified from the sources. The clauses added beyond the library are derived here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Every section rests on §§2.3, 2.4 and 4.8 of PressureLawsAndTaggedPacketsPartV, a roadmap that is not on main, not in an open pull request and not in the merge order, so the cited sections do not exist where they are cited

   An implementer who opens 1.1 is sent to "PressureLawsAndTaggedPacketsPartV §2.3" for the definition of every object the roadmap is about (actions, cuts, "below", ceilings, lines, tilts, stages, ports, Ge, Le, rates, points, Mark, Slope, hues), to §2.4 for games, Win, Get and live games, and to §4.8(b) for modes, Digits and DigitSupply, and finds no text. I searched main (no folder of that name under `TauCetiRoadmap/`), the list of open roadmap pull requests (the only member of the family there is PressureLawsAndTaggedPackets), the merge order (again only PressureLawsAndTaggedPackets) and the board: `packages/PressureLawsAndTaggedPacketsPartV/` holds a filed text and a triage brief, and no design. The ids 2.3, 2.4, 4.8 and the clause 2.3(f) are what that triage brief says a future design will use; no README carries them. The section check accordingly reports fifteen unresolved citations, one for each of the `*Needs:*` lines of 1.1–1.6, 2.7, 2.8, 3.9–3.13 (output under "Verified sound"). The rule for suppliers allows Mathlib, Tau Ceti, roadmaps on main, roadmaps earlier in the merge order and open pull requests that add a roadmap; Part V is none of these, so today all thirteen targets have an unowned prerequisite, and "cited" as the status of 1.1(a) and of the first sentence of 1.1(d) points at a statement nobody has yet written.

   The design's own report says this and I agree with its reasoning that restating Part V's definitions here would create a second owner. So the repair is not a rewrite. What I could check, I did: the supplier contracts "From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV" agree clause by clause with the filed text of Part V (board issue 40909, §§3, 4 and 8(b)) and with the library modules they restate (the stage structure, ports, rates, points, markers, slopes, hues, games, live games, Digits, DigitSupply), and I found no clause used here that the filed text of Part V lacks. The smallest change that makes the text true is one of order: this design is accepted after Part V's design is, with the fifteen citations then resolved against the ids that design actually carries (in particular 2.3(f)(i)–(iv), which 1.1(a) and 1.1(d) cite, and which exists so far only as an intention). If the project prefers to accept Part VI first, the alternative a design can make is to state in this roadmap, in a section of its own that says it belongs to Part V, the definitions of §§2.3, 2.4 and 4.8(b) that the layers use; that is a decision about ownership I leave to the maintainers (see the last section).

2. **F02** (P2) The Check "The threshold uses g_j" of 2.7 is false: with `g_(j+1)` in place of `g_j` the first inequality of 2.7(a) still holds, with a larger margin

   The Check tells a reader that the threshold `t·g_k − (1 − t)·g_j` cannot be replaced by `t·g_k − (1 − t)·g_(j+1)`, and gives a negative number as the witness; an implementer who trusts it will believe that the definition is pinned by 2.7(a) when it is not. Recompute, with `r = a + b`: for the variant threshold,

       g_k·a − g_(j+1)·b − (t·g_k − (1 − t)·g_(j+1))·r = g_k·(a − t·r) + g_(j+1)·((1 − t)·r − b) = (a − t·r)·(g_k + g_(j+1)),

   because `(1 − t)·r − b = a − t·r`. The README has `g_k − g_(j+1)` where the sum stands. At the README's own instance (knife (1/2, 1/4), r = 1, a = 3/4, b = 1/4, k = j = 0) the variant threshold is `0.5 − 0.5·1.031743 = −0.015872` and the right-hand side is `0.75 − 0.257936 = 0.492064`, so the inequality holds; the value `−0.0079` in the Check is not the value of anything in the statement. The second inequality also survives the variant (`g_j·b − (1 − t)(1 + η/4)·g_j·r ≥ g_j·η·r·(1 − (1 − t)/4) > 0` after the same first step). So no law of 2.7(a) separates the two thresholds, and the sentence in the design report that "the threshold's g_j is essential" is wrong too.

   The smallest change is to replace the Check by one that is true and can fail. One that I computed: the hypothesis `hi(r) ≤ a` cannot be weakened to `t·r ≤ a`. For the knife (1/2, 1/4), r = 1, a = b = 1/2 and k = j = 0, the threshold is 0 and `g_0·a − g_1·b = 0.5 − 0.515872 = −0.015872 < 0`, so the first inequality fails at the share `t` exactly; in general the difference there is `(1 − t)·r·(g_j − g_(j+1)) < 0` at `k = j`. That is the role of the tolerance η, which is what the Check should show.

3. **F03** (P2) Two Checks of Layer 3 assert a failure that does not occur when K has positive characteristic

   Layer 3 fixes "a field K", with no condition on the characteristic, and the two Checks are stated at that generality. The Check "The + 1 of a difference" of 3.9 says that the value 2 has size 1 "but not size 0, since 2 > e^0 = 1". A signal is integer of size w when each value is the image in K of some integer z with `abs(z) ≤ e^w`; in characteristic 3 the value 2 is the image of −1, and in characteristic 2 it is the image of 0, so there it has size 0 and the difference of two signals with values in {−1, 0, 1} has size 0. The Check "Sums" of 3.11 says that width 0 "would be wrong" for the constant 1 plus the constant 1 on a nonempty Ω; a width bounds `abs(σ(x(ω)))` at the active embeddings `σ ∈ Arch K` only, and a field of positive characteristic has no ring map to ℂ, so the constant 2 (an integer, hence admissible in both modes, with finite range) has every width, 0 included. The theorems themselves (size a + 1, width a + 1) are upper bounds and stay true; only the claims of sharpness fail.

   The repair is a hypothesis in each sentence: "for K of characteristic 0" in the Check of 3.9 (characteristic at least 5 would do as well), and "for a number field K" (or any K with an active embedding in the mode) in the Check of 3.11. With it both computations are right: `2 ≤ e` and `2 > 1`.

4. **F04** (P2) Three sentences that describe the manuscript follow its wording clause by clause

   The roadmap is published under the project's licence and its prose must be its own, also where it reports what a source does. Three locator sentences stay too close to OAI26RHE:

   - in the locators of 3.13, "signed sums of products and projections with one leaf per input slot" shares nine consecutive words with the paragraph "Uniform formulas and costs" (OAI26RHE line 12566; p. 246);
   - in the locators of 3.9, "its bins split one signal at each interior endpoint and take differences of the upper pieces" follows the sentence of "Binning and sign choices" (OAI26RHE lines 12546–12547; p. 245) clause by clause, with runs of seven and of five consecutive words shared;
   - in the locators of 2.8, "cuts y into pieces of negative slope on the matching lines, bins both and keeps the part of each product above the slope tX + (1 − t)Y" shares a run of eight consecutive words with "Selecting one fraction" (OAI26RHE lines 12857–12863; pp. 251–252) and keeps its order of clauses.

   The filed text had the first of these in its own words, and the design moved it toward the source. Rewritten in the roadmap's words, with the same locators: for 3.13, "In the manuscript an expression is a sum, with signs, of products and of projections, in which each input slot occurs at exactly one leaf"; for 3.9, "The manuscript obtains its bins from the high parts of one signal cut at the inner ends of the bins, each bin being the difference of two neighbouring high parts"; for 2.8, "The manuscript first separates x according to the sign of its slope, then divides y so that each part has negative slope on the line matched to a part of x, bins both by slope, and from every product of two bins retains what lies above the slope tX + (1 − t)Y". The formula `tX + (1 − t)Y` is the mathematics and stays.

**Summary.** The design needs changes: four findings, two small corrections and no format note. The mathematics of the thirteen sections is sound: every statement was read against the formal library it restates and recomputed, and nothing stated as a result is false. What blocks is that the roadmap's main supplier, PressureLawsAndTaggedPacketsPartV, is not yet a roadmap anyone can open (R01), that one Check of 2.7 rests on a sign error and asserts a failure that does not occur (R02), that two Checks of Layer 3 are false in positive characteristic (R03), and that three sentences describing the manuscript follow its wording too closely (R04).

## C01 — The Check "The empty board" of 2.8 forces y = 0 as well as x = 0

The Check concludes that 2.8(b) "then says Cuts_d(0, y, 0)". A recipe Prep(0, x, y) also contains Range(0, −line(u, v), Y_(u,v), G_(u,v,·)), which forces every Y_(u,v) to be the empty sum 0, and the scatter identity then gives y = Y_(u,false) + Y_(u,true) = 0. So the only recipe at n = 0 is the one for (0, 0), and the theorem says Cuts_d(0, 0, 0). The sentence as written is true but leaves the reader thinking y is free; say "forces x = 0 and y = 0".

## C02 — The `*Needs:*` line of 3.12 does not list 2.7, whose knives and relation Cuts_d its clause (c) is stated with

3.12(c) and 3.12(d) are statements about a knife d and Cuts_d, both defined in 2.7; the `*Needs:*` line lists 2.8, 3.9, 3.10 and 3.11, and the Dependencies paragraph of Layer 3 repeats it. 2.7 is reached through 2.8, so no order changes, but the line is read section by section. Add 2.7 to both.

## Questions for the author

- 3.11 names the condition Bound(z, b, c). The representation clause of Digits in the filed text of Part V (board issue 40909, §8(b)) uses the same condition without a name, and the library declares it beside Digits (OAI26lib, Sharp/Zoom.lean, Zoom.Bound). If Part V's design names it, 3.11 should cite it; I could not check, since that design does not exist (R01).

## Verified sound

**Method.** I read, line by line, the eighteen library modules the README cites (OAI26lib at commit 25d68c0: Sharp/Gate/Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game, Scatter, SmallSelector, Width, Selector, CutWord; Sharp/Zoom, Sharp/Half, Sharp/Test/Frozen, Spectrum/Action; about 3,400 lines), and set each clause of 1.1–3.13 beside the declaration it restates: hypotheses, quantifier order and constants. All 13 sampled targets were checked this way; all declaration names in the thirteen "Locators" lines exist in the named files. The manuscript locators (OAI26RHE) were read at their printed pages. This lane does not elaborate Lean, and a design has no `Suggested.lean`: nothing was elaborated.

**Adversarial table** (the 13 sampled targets, which include the four headline theorems, and every target a finding touches).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash, 1.1(c) clash | point action (e = id iff 0 ∈ U), x = 1 | below (n, c) iff c > 0; under (n, c) iff c ≥ 0; (b): c + d ≤ 0 forces one of c, d ≤ 0, so x = 0; (c) at c = d = 0: 1 under both, 1 ≠ 0 | (b) holds with ≤, (c) needs < | none |
| 1.1(c) mixing | t = 0; t = −1 with c = 0, d = 1; route's interval | t = 0: bound c; t = −1: conclusion asks −1 ≥ 0, false; `(d, (b − a + d)/(t + 1))` nonempty iff `t·d < b − a`; `(t + 1)s < b − a + s` gives `t·s < b − a` | holds for t ≥ 0 only | none |
| 1.1(e) tilting | d = c; d > c; d < c | b; `b + (d − c)t` from ceiling (h, t); `b + (c − d)(−t)`, the same number | holds | none |
| 1.1 point action is an action | cut, product, tandem laws | cut of a cell containing 0 has nonzero bound, so exactly one half contains 0; nonzero a, b force 0 ∈ U, V, so 0 ∈ U + V ⊆ W; tandem cells contain 0 iff all bounds > 0, the same bounds on both sides | is an action | none |
| 1.2(c) products of under | c + d = 0; c = 0 | under(n, 0) = A, so the product claim is trivial at c + d = 0; stated for c, d ≠ 0 as in the library | holds | none |
| 1.2 Check, ℤ ⊂ ℚ in the point stage | port laws; scalar | closed under sums, negatives, Tot (x = f(∗)), slice id, cuts id or 0; (1/2)·1 ∉ ℤ | a port, not scalar, not an ideal | none |
| 1.3(c) locating a rate (headline) | zero slice; point stage a = b = 0; a > b | zero slice: every c has s_i x ∈ Le(c), first hypothesis fails, vacuous; point stage: r = 0; a > b: hypotheses contradictory since the route yields a ≤ r ≤ b; `abs(b) + 1 ∈ S` else `abs(b) + 1 ≤ b` | holds | none |
| 1.3(e) markers, orientation witness | x of rate 2 in Mark(l, 3), t = 1 | `t·r = 2 < 3`: high(l, 1)x = x; for −l at −1: `−3 < −2`: high(−l, −1)x = 0; sum x, the split | holds; opposite orientation excluded | none |
| 1.3(e) untilt | c = t, d = 0 in 1.1(e) | bound `0 + (0 − t)·r = −t·r`, and Mark(l, a) = cap(tilt_l(0), −a) gives a = t·r | holds | none |
| 1.4(a) forks | l = (α; 0, 1), both u | other = (α; 1, 2); away = (α; 1, 2), (α; 2, 1); meet = (α; 0, 1), (α; 0, 2); −meet = (α; 1, 0), (α; 2, 0), first rays 1, 2 = those of away | holds | none |
| 1.4(c) box | a = b; flip | box(l, a, a) = 0; `(x − high(l, b)x) − (x − high(l, a)x) = high(l, a)x − high(l, b)x` | holds; a ≤ b needed for the marker clause | none |
| 1.4(d) separation | a = b = 1, t = 0; a + b ≤ 0 | keeps x, kills y; no t with −b < t < a | holds | none |
| 1.5(c) location with a ≤ r | bounds 0 and r in 1.3(c) | Le-side: nonzero s_i x ∈ Ge(0) ∩ Le(c) gives 0 ≤ c; Ge-side: z ∈ Ge(c) ∩ Le(r), z ≠ 0 gives c ≤ r; library keeps only 0 ≤ a and discards a ≤ r | holds; filed a ≥ 0 follows | none |
| 1.5(e) hue law | joined pair with a = 0 | b = r_p > 0, (j, b) a point, s_j y ∈ χ, ideal | holds | none |
| 1.6 tracks | hue track; T(k, r) = Ge(r); ε < 0 | T(0, r) = A, T(k ≥ 1, r) = χ: product with j + k ≥ 1 has a factor in the ideal; A·T(k, r) ⊆ T(k, r) so each port is an ideal; empty window holds for all x | holds | none |
| 2.7(a) grid and margins | knife (1/2, 1/4), r = 1; η ≤ 4 | `g_1 = 1.031743`; first: `0.75 − 0.257936 = 0.492064 > 0`, bound `ηr·g_k + (3/4)ηr·g_j = 0.4375`; second: `−0.492064 < 0`; (k, j) = (3, −2): `0.581406 > 0.079436`; `(1 + η/4)(1 − η/8) = 1 + η/8 − η²/32 ≥ 1` | holds | none |
| 2.7 Check on `g_(j+1)` | same knife, a = 3/4, k = j = 0 | variant threshold −0.015872 < 0.492064; difference `(a − tr)(g_k + g_(j+1))`, not `(a − tr)(g_k − g_(j+1))` | the Check is false | R02 |
| 2.7(c) three regimes (headline) | x in Gt(hi), Lt(lo), between; slice at rate exactly lo(r) | above-cuts: (x, x), (0, 0), (x, 0), giving s_p(xy), 0, s_p(scan_N(x, y)); at a = lo(r) ≠ 0 the slice decides, giving Lt or Gt | holds | none |
| 2.7(d) unit; lines | x = 1; four (u, v) | select(1, 1) = s_p(1) = 0 by both (c) and (d); line = (0,1), (0,2), (1,2), (1,0); south = (1,2), (2,1), (2,0), (0,2); all six lines of the axis occur | consistent | none |
| 2.8(b) recipes (headline) | n = 0; top case; middle case | n = 0: x = y = 0 and z = 0; top: product in Mark(line, `g_k·a − g_(m+1)·b`) with threshold·r below it, gate = id; middle: a ≥ lo(r) > 0 and b ≥ r − hi(r) > 0, two points | holds | C01 |
| 2.8(c) | one-point index sets, a = 2, b = 3 | Cuts_d(2x, 3y, 6z) | holds | none |
| 3.9(a) sizes | values in {−1, 0, 1}; characteristic 0, 2, 3 | char 0: 2 ≤ e, 2 > 1; char 3: 2 = −1 has size 0; char 2: 2 = 0 | theorem holds; Check false in char 2, 3 | R03 |
| 3.9(b)–(d) | g = 1; a = 0, b = 2 | split margins `−(−t + e^(−32g)) < t < t + e^(−32g)`; bins: budget 2g, `b − a ≤ e^(2g − g)`, size `64g + 1 ≤ 65g`; f_0 + f_1 = z_0 − z_2 = x | holds | none |
| 3.10 small selector | q = 32 | `2n ≤ 4e^128 ≤ e^160`; `e^96/8 = 6.15·10⁴⁰ > 102400`; budgets 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; sizes 6500q, 13000q ≤ 20000q, 640000q, 700000q, 800000q + 2 = 25600002 ≤ 32000000 | holds | none |
| 3.11 widths and digits | S = {0, 1, 2, 3}; Ω empty; Arch K empty | `Σ e^(−κ) = 1`; `3·2^H ≤ 3e^D` iff `D ≥ H log 2`; combination equals the direct bound `3e^(b + H log 2)`; on ∅ every signal has every width; with no embedding the constant 2 has width 0 | theorems hold; Check "Sums" false without an embedding | R03 |
| 3.12(b′), (c) (headline) | g = 1, g = 2 | (b′): `Cg ≥ (10⁶ + D)g ≥ 32g + D` for g ≥ 1; (c): `2D + 10⁶g ≤ Cg` needs `Dg ≥ 2D`, true from g = 2, false at g = 1 with C = 10⁶ + D; q = g + κ_i + κ′_j ≥ 32 | holds; (c) keeps g ≥ 32 | C02 |
| 3.13(b), (b′) | \|u\| = \|v\| = 1; g = 1 | high: `a + Cg ≤ a + C(g + 2)`; box: `C(g + 1) + 1 ≤ C(g + 2)` as C ≥ 1; composition `(g + 3) + (g + 3) = (g + 3)·2`; every budget in the induction is ≥ 1 | holds | none |

**Library declarations opened at the pin** (Mathlib 9a422c5): `Real.add_one_le_exp` and `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean), `Real.exp_one_gt_two` (Analysis/Complex/ExponentialBounds.lean), `csInf_le` and `exists_lt_of_csInf_lt` (Order/ConditionallyCompleteLattice/Basic.lean, dual forms), `exists_between` (Order/Basic.lean), `Int.card_Ico` (Data/Int/Interval.lean), `Finset.sum_insert` (Algebra/BigOperators/Group/Finset/Basic.lean, additive form), `Finset.abs_sum_le_sum_abs` (Algebra/Order/BigOperators/Group/Finset.lean), `Nat.le_ceil` (Algebra/Order/Floor/Semiring.lean), `Filter.eventually_all` (Order/Filter/Finite.lean), `Filter.eventually_ge_atTop` (Order/Filter/AtTopBot/Defs.lean), `NumberField.RingOfIntegers` (NumberTheory/NumberField/Basic.lean), `IsGalois` (FieldTheory/Galois/Basic.lean), `NumberField.IsTotallyComplex` (NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean), `norm_mul`, `norm_add_le`, `norm_sum_le` (Analysis/Normed/Ring/Basic.lean, Analysis/Normed/Group/Basic.lean). All exist; each states what the README uses. Tau Ceti at the pin has no stage calculus, knife or selector (its `Stage` structures are private and unrelated).

**Cross-roadmap citations resolved.** PressureLawsAndTaggedPackets at the head of roadmap pull request 7656 (4300cfd): Conventions, "Embeddings" (`Arch K`, the ring maps K → ℂ); §1.1 (cells: the cut of M_F by (x, c) with x ≠ 0, c ≠ 0; intersections of cells are cells); §2.10 (Gates) and §5.1 (Hue_K), named in "Words with other meanings". DispersiveHarmonicAnalysis §2.2 on main (bilinear Fourier multipliers; named for comparison only). TateShafarevichFiniteness on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing in open roadmap pull requests and in the merge order. PressureLawsAndTaggedPacketsPartV: not resolvable (R01).

**Duplication audit.** Searched main and the open roadmap pull requests at their heads for "high cut", "binary selector", "cut word", "Hardy port", "admissible sum": no roadmap states these objects (the only hits are unrelated uses of "admissible summand"). Mathlib and Tau Ceti have none of them. Nothing to cite instead of stating.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartVII, RankGapsOnThickCrosses; nothing shared (PressureLawsAndTaggedPackets is cited for scenes, cells and Arch K and owns them; the "stages" of ArithmeticTensorProductFormulaPartVII are terms with public and private data, another object under the same word).

**Supplier order.** The dependency check:

    candidate: PressureLawsAndTaggedPacketsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 90 roadmaps, 373 edges, 0 problem(s)

No UPWARD and no CYCLE line. The section check:

    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVI/README.md:74: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
    (the same line for README lines 101, 138, 169, 207, 229, 285, 323 and 476, §2.3; 365, 396, 449 and 476, §2.4; 418 and 449, §4.8)
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 15 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Fifteen UNRESOLVED lines, all of one cause (R01); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The plan declares no supplier addition (`gaps` is empty) and the README has no "must provide" line. Internal needs: every section has a `*Needs:*` line; the only omission I found is C02.

**Completeness.** Every theorem has its hypotheses and a locator; every layer ends with Examples and Dependencies; all 43 Checks were evaluated: 40 are true and test something, and 3 are false (one in R02, two in R03). The three layers are named by their mathematics and their order is forced: 1.1 → 1.2 → 1.3 → 1.4 → 1.5 → 2.7 → 2.8 → 3.10 → 3.12 → 3.13 is a chain of `*Needs:*` lines.

**Downstream use.** The statements the roadmap is for, from its Summary and its "Downstream consumers":

- Downstream use: the selector move 3.12(c), 8 clauses: live game over K → PressureLawsAndTaggedPacketsPartV §2.4(b) (R01); mode z → PressureLawsAndTaggedPacketsPartV §4.8(b) (R01); Fuel(z, C) → 3.12; knife d → 2.7; g ≥ 32, e^(−g) ≤ η → Mathlib `Real.exp`; Width(z, a, x) → 3.11; Get(g, ·) → PressureLawsAndTaggedPacketsPartV §2.4(a) (R01); Cuts_d at every watch → 2.7 and PressureLawsAndTaggedPacketsPartV §2.4(a) (R01).
- Downstream use: recipes realise the selector 2.8(b), 5 clauses: stage R → PressureLawsAndTaggedPacketsPartV §2.3(d) (R01); positive x, y → PressureLawsAndTaggedPacketsPartV §2.3(e) (R01); recipe Prep(n, x, y) → 2.8; Matches(high(line, threshold), ·, ·) → 1.4 and 2.7; Cuts_d → 2.7.
- Downstream use: reading a cut word 3.13(b), 5 clauses: Fuel → 3.12; Width → 3.11; cut word and |u| → 3.13; Get → PressureLawsAndTaggedPacketsPartV §2.4(a) (R01); Reads_w → 3.13.

Every clause without a provider is one R01 names; no other clause is open between two readings.

**Copyright, licences and scope.**

Source independence: 12 passages of prose compared with OAI26RHE at their locators and the 13 sections' statements with OAI26lib; three sentences too close to OAI26RHE (R04), none shared with OAI26lib beyond what the mathematics forces; largest share OAI26lib, 13 of 24 section locators; contents compared with OAI26lib's modules: sections 1.1–3.13 correspond one to one to its modules in import order, an order the `*Needs:*` chain forces for 10 of 13; put to the human reviewers.

Research link: The sections are the formal counterpart of the frequency projections and the one-slot selector of OpenAI (2026), The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers, 3.6.3 and 3.6.5, which that preprint uses in its token lemma; rests on the README's Summary and on OAI26RHE pp. 244–252, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, read at commit 25d68c0), which carries all four headlines; OAI26RHE is an unrefereed preprint. Field: mathematics (number theory), verified from the sources. The clauses added beyond the library are derived here.

Filed text: 13 sections and the preamble compared (board issue 40971); departures: none. §1(a) and the first sentence of §1(d) are carried as citations of PressureLawsAndTaggedPacketsPartV §2.3(f), as that part's triage assigns them (their owner is the subject of R01); §5(c) carries the filed a ≥ 0 beside the added a ≤ r; §§12(b) and 13(b) stand beside the added (b′); the spindle "axis 6" of §§5, 7, 8, 10, 12 stands as clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d) beside the general ι; the statuses T1 are carried. The additions (the point stage, Bound, the Checks) were reviewed like the rest; R02 and R03 are in additions.

## Not verifiable

- PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 4.8 as a roadmap: no README exists (R01). I compared the supplier contracts with that part's filed text instead.
- The clauses that PressureLawsAndTaggedPacketsPartVII, VIII, IX and X are said to take ("Downstream consumers"): those parts have no roadmap text that I could open from this lane; I did not check the lists.
- That the library's declarations are proved: their terms are closed in the text, but they use the library's own tactics, and nothing was built, here or by the author.
- Lean: this lane does not elaborate, and the design has no `Suggested.lean`.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Part V (board issue 40909) has a triage brief and no design. Part VI cites its §§2.3, 2.4, 4.8 in every section. Decide: hold Part VI until Part V's design is accepted, or let Part VI state those definitions itself.
- Sections 1.1–3.13 correspond one to one, in the same order, to thirteen modules of OAI26lib (Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game with Scatter, SmallSelector, Width, Selector, CutWord). The filed text fixed this sectioning; sibling parts cite it.
- Licence: OAI26lib and OAI26RHE are in openai/math under Apache-2.0, machine-written and unrefereed; the README restates the library's declarations in prose and keeps its names (Stage, Port, Knife, Fuel) in plain type.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3fd8c8dfcb3a71d70af5a9d570972cb2cd0b279b", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
