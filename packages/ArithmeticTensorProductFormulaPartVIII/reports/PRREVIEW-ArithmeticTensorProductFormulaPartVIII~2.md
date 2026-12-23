# Review of ArithmeticTensorProductFormulaPartVIII (pull request #8092 at 10aee75)
**Verdict:** accepted

**Summary.** Accepted: no findings. The head is the one the previous review read; I checked the whole roadmap again: every Check and worked number recomputes, the fifteen sampled targets agree with the library at the commit cited, and every supplier section cited exists at its present head and states what is used. Two small corrections remain from the previous review, neither blocking (the opening says the speed class is proved here without naming its two hypotheses; the description misreports the Lean side of the change). Two facts are left for the human reviewers.

## C01 — The opening says this part proves the speed class, but 14.2 proves it given the stamp class and the orientation class

The Summary (README line 3) ends "this eighth part of ten proves one input of that induction step, the speed class", and the description's summary block says "it proves the speed class". A reader of the opening takes the statement (S) of 0.8 as proved here outright. 14.2(c) and (e) prove it given the stamp class and the orientation class; the first has a proof in ArithmeticTensorProductFormulaPartIV §10.4, the second has no route in any roadmap yet (0.7, *Status*). The fourth headline and the Conventions bullet "Classes" say this correctly. Suggested wording: "…this eighth part of ten proves, given the stamp class and the orientation class, one input of that induction step, the speed class". The summary block is written from the README and then follows.

## C02 — The description misreports the Lean side of the change and the files changed outside the folder

Three sentences of the description do not match the head. "The Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti": `Suggested.lean` declares nothing, and its docstring says why. "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)": the additions also append two theorems to `TauCetiRoadmap/ChernoffBoundsForBoundedSums/Suggested.lean` and three definitions and four theorems to `TauCetiRoadmap/ExpanderGraphsPartII/Suggested.lean`. Its "Checks run" line says that the diff outside the roadmap's folder has no path: four files in those two folders change. Suggested text: "`Suggested.lean` states no theorem; its docstring names the carrier each headline lacks", "(new sections at the end of a layer, with their declarations appended to each supplier's `Suggested.lean`; nothing else in those folders changes)", and "outside the folder only the two supplier additions change (four files)".

## Verified sound

Earlier review: it had no finding. Its C01 and C02 are not repaired (the head and the description are unchanged) and are carried above. Its format note on the Dependencies paragraph of ChernoffBoundsForBoundedSums Layer 5 concerns that folder, which has a review of its own, and is not repeated.

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.3 balance certificates | f = 1, lo = 5, hi = 0, L = 1; H = 0 | low at t(l) = 2^(c+l) forces m ≥ 5; cut needs b = 4, z = 0, gives 1 ≈₀ 0; H = 0: 32 ≤ 32 holds, cut needs 5 ≤ 0 | holds; equals Balance.lean (low, high, cut, pair, unit, sum) |
| 0.8 fast forms, Speed, speed class | full price | k axes × ‖2e_i‖ × E = 2kE; C_f = T^100000, e_f = E·s^300, C_loc = e_f/H | equals SpeedSpec (Fast, Fast.eval) and TripSpec (Speed, fullPrice, speedSave) |
| 0.9 markets, forms, stamp class | D = ∅, μ = 0 | mass 0, ask 1, ticket 1, charge 0 ≤ z + B, mass-0 certificate by 0.3(iv) | equals StampSpec (Market, Quote, Key, Sound, Offers, API) clause by clause |
| 1.1 queries, weights | sign −1, slot 0 disabled, slot 1 invalid | weight 0, visits 1; resize₁ product 1 ≠ 0, so (c) needs its hypothesis | equals Run.lean and Finish.lean (2^32·(1 + \|I\|)) |
| 3.2 tallies, contracts | r0 = 2, hop = 10, ticks 3, 5, rooms 1, 2 | fees −4, −10; aggregate 16 − 30 = −14 | equals Aggregate.lean (2^80 count, sum_quote), Common.lean |
| 3.1(b′) cut margins (used by 3.2) | exponents of r | 5·10⁸ + 10⁹ + 10⁵ = 1 500 100 000 < 3·10⁹; the +1 absorbed since r0^(5·10⁸)(b+1) + 1 ≤ r0^(10⁹)(b+1) | holds |
| 4.2 compaction, squeezing | I = [3], p = {2}; sign 1 with two valid calls, k = 1 | a = (0,0,1), b = (1,0,0), compact(2) = 0; squeeze₁ weight 0 against 1 | equals Compact.lean (4096·\|I\|·(1 + clog), 2^1000100), Finish.lean squeeze |
| 5.1 fans (feeds 5.2) | r = 16, A = 13, n ≥ 2^256 | log₂(e^14·2197) = 31.30; 2^(−480.7)n³ ≤ 2^(−304.6)n³; A\|S′\| ≤ (r − A)\|S\| gives 3/13, 6/13 < 1 | holds; equals Expand.lean (Fan, fan_exists), Peel.drop |
| 5.2 packing switchboard | R = ⌈log₂\|I\|⌉ + 1; \|a\| = 1 | 2^R ≥ 2\|I\| > \|a\|; 16 edges on ≥ 13 images leave an image with one edge | equals Peel.peel (2^100·\|I\|, ·(1 + clog)) |
| 6.1 rich lists | \|a\|, \|b\| > \|I\|/2^256 | (1 − 2^(−512))^(2^520\|I\|) ≤ e^(−256\|I\|) < 4^(−\|I\|) (ln 4 = 1.386) | equals Expand.lean (richSize 2^520, Rich, rich_exists) |
| 6.3 pairing class holds | I = [3], a = (0,0,1), b = (1,0,0); a = (1,1,0) | π(2) = 0, two permutations; populations 2 ≠ 1, none | equals Pair.lean (pair at 2^1000, instance pairAPI with no class argument) |
| 8.1 foci, placements, box tallies | stage focus | v = 4·src.w = 4·D_M·dst.w; slots r0^(10⁵), g_box hop·r0^(10⁶), c_box hop·s⁸, tally bound hop·s | equals Common.lean |
| 10.1 a flat excludes valid frames | general; k = 1, L = M_F = 1, diodes ±e₀ | probe ρ_a = (‖μ(δ_a)‖² + 1)^½; kρ ≤ kL + η and 1 + kL ≤ kρ + η give η ≥ ½; example √2: 0.414, 0.586 | holds (written here; frames equal Euc/Frame.lean) |
| 10.2 box theorem | placement | 2M′k·capacity = 16k·M_F(h + m·h_F)D_M·b·w = credit·b(2vh + 2mvh_F); factor = 2^(3 + d₀ + 10000M − 1) | equals Market.lean (Base, has_base, Data, data_large, layout), Box.lean (boxed, boxAPI) |
| 9.2 quotes (feed 10.2) | (i)–(iv) | payload + h·bill ≤ rate₁ + ky; 2v·margin = 2w; excess·rate₂ ≤ 12w/P^95; 3w + 2w + 2w = 7w | holds |
| 11.2 advance stages, savings | three savings; focus | ⌈log₂3⌉ = 2 bits, 16k of gap; src.w = D_M·dst.w | equals Level.lean (Stage, focus), Advance.lean (Saving.sum with radius 1) |
| 13.2 iteration | i = 0, i = S | exponent 10000·M·S = 10000·dp, so d = h; d = 2^S = s; G from s^140 to s^240; t ≤ 2^(S³) ≤ T/H | equals Iterate.lean (Track, first, nextStage, last, iterate) |
| 14.1 speed at a scale | (b) | r0 = 2^R0 > R0 ≥ Φ(D_M) | equals Assemble.lean (speed, large) |
| H1 colour pairing (4.1, 6.3(d)) | as 6.3 | c_pair = 2^(10⁶)(1 + \|C\|)⁸(1 + \|I\|)(1 + width C + width α + ⌈log₂\|I\|⌉) | equals PairAPI and pairCost |
| H2 radix reduction (7.1, 7.5(e)) | D = 1 and general | k = 128(D − 1), t^k·b = b^D; 2^20·D ≥ 256(D − 1) + 1; 2 000 009 ≤ 10^15, slope 2.56·10⁸; w ≥ 2^(10⁹) forces d ≥ 10^15 | equals RadixAPI (radixFee, radixSlots) |
| H3 speed at a scale (14.1(a)) | hypotheses | Φ(D_M) ≤ r0 and Boxed, conclusion is Speed of 0.8 word for word | equals Assemble.speed |
| H4 speed class (14.2(c), (e)) | k = 1; k ≥ 2 | (F₂) holds, so (e) is empty at k = 1; the library's term takes the box class and (large k).and | holds given the stamp and orientation classes (C01) |
| 7.2(b), (b⁺) | I = {0,1}, x = z = {0}, t = 1, v = 0 | identity ½ > ¼, transposition −½ ≤ ¼; (b) bound 1; e^(−t) − 1 + t ≤ t²/2 for t ≥ 0 | holds |
| 0.7 Check, zero price | all values 0 | the transaction law asks a finite set with a nonzero member, so some y exists and 0 ≤ 0; (edge) reads 0 ≤ 4k·h_F·M_F − kL + η | holds (TensorPrice/Basic.lean, IsPrice and Live) |
| ExpanderGraphsPartII §§2.1, 3.3 (cited by 5.1, 5.2) | union bound; A = 1, s = 1 | [e·n/s·(em/(As))^A·(As/m)^r]^s = [e^(1+A)A^(r−A)n·s^(r−A−1)/m^(r−A)]^s ≤ 3^(−s); t = 0 only at A = s = 1, impossible | holds |
| ChernoffBoundsForBoundedSums §5.3 (cited by 7.2) | population (1,0), one draw | cosh(½) = 1.1276 ≤ e^(1/8) = 1.1331; \|K\|·e^(t²\|I\|/8) ≤ e^(v + t²\|I\|/8) | holds |
| Summary sentence (C01) | 14.2(c) | proved given the stamp class (PartIV §10.4) and the orientation class (no route) | small correction |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (open head) | yes | tower, free values |
| 0.1 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | Large_k, (i), (ii) |
| 0.2 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (i)–(vii) |
| 0.2 | ArithmeticTensorPrices §3.1 | yes (main) | yes | P-closeness, real case |
| 0.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | (i)–(vii) |
| 0.4 | ArithmeticTensorProductFormulaPartIV §3.1 | yes | yes | encodings, Gates |
| 0.4 | ArithmeticTensorProductFormulaPartIV §3.2 | yes | yes | Checks, calls, Tagged |
| 0.4 | BooleanCircuitsAndBitArithmetic §1.5 | yes (open head) | yes | derivations, "Laws" |
| 0.4 | BooleanCircuitsAndBitArithmetic §4.3 | yes | yes | offset code |
| 0.4 | BooleanCircuitsAndBitArithmetic §7.2 | yes | yes | encodings, validity tests |
| 0.4 | BooleanCircuitsAndBitArithmetic §7.3 | yes | yes | options, products |
| 0.5 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | eight rules, (i) |
| 0.5 | ArithmeticTensorProductFormula §3.1 | yes (open head) | yes | views, push-forward |
| 0.6 | ArithmeticTensorProductFormulaPartIV §6.1 | yes | yes | (a), (b) |
| 0.6 | ArithmeticTensorProductFormulaPartIV §7.1 | yes | yes | |
| 0.6 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | views, return rail |
| 0.6 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 0.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes (open head) | yes | flats, (F_d) |
| 0.7 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | prices, d_p |
| 0.8 | ArithmeticTensorProductFormulaPartIV §7.1 | yes | yes | fast functions |
| 0.8 | ArithmeticTensorProductFormulaPartIV §7.3 | yes | yes | Speed |
| 0.8 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (S), k ≥ 2 |
| 0.8 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 0.9 | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes | (a)–(c) |
| 0.9 | ArithmeticTensorProductFormulaPartIV §10.2 | yes | yes | (d) |
| 0.9 | ArithmeticTensorProductFormulaPartIV §10.3 | yes | yes | (e), (f) |
| 0.9 | ArithmeticTensorPricesPartII §8.4 | yes | yes | |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.3 | yes | yes | composition |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.4 | yes | yes | juxtaposition |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | |
| 2.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 3.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes | yes | |
| 3.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes | yes | |
| 3.2 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes | yes | truth tables |
| 5.1 | ExpanderGraphsPartII §2.1 | yes (this pull request) | yes | clause (1) at r = 16, A = 13 |
| 5.1 | ExpanderGraphsPartII §3.3 | yes (this pull request) | yes | hypotheses hold at r = 16, A = 13 |
| 5.2 | ExpanderGraphsPartII §2.1 | yes | yes | clause (2), injectivity |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes (main) | yes | lower Poisson bound |
| 7.2 | ChernoffBoundsForBoundedSums §5.3 | yes (this pull request) | yes | (2) at a = 0, b = 1 |
| 7.4 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (ii), stable sort |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 9.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | |
| 10.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 10.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d) in the remark |
| 12.1 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (ii) |
| 13.1 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (ii) |
| 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 14.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Check and remark only |

- Source locators checked against the text: the 15 sampled targets in OAI26lib at commit 25d68c0 (modules Balance, SpeedSpec, TripSpec, StampSpec, Euc/Frame, Speed/{Run, Common, Compact, RadixSpec, Box, Assemble}, Speed/Radix/{Expand, Peel, Pair}, Speed/Box/Market, Speed/Assemble/{Finish, Aggregate, Level, Advance, Iterate}); ATG Theorem 9.1 (p. 35) and Lemma 14.1 (p. 65), printed numbers read from the running heads. No README locator is flagged as unverified.
- Library declarations opened at the pins: Mathlib `Tuple.eq_sort_iff'` and `Tuple.sort` (Data/Fin/Tuple/Sort.lean), `Real.one_sub_le_exp_neg`, `Nat.choose_le_pow_div` (Data/Nat/Choose/Bounds.lean), `Nat.clog`; Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (Probability/Exchangeability/PermutedPopulation.lean) and `sampleWithoutReplacement` (Probability/PopulationSampling/Finite.lean). Neither library has a Boolean circuit with a gate count, so the docstring's reason holds.
- Cross-roadmap citations resolved: 55 (table above), on main or at the present head of the pull request that adds each cited roadmap; the recalls 0.1–0.6, 0.8, 0.9 were compared clause by clause with ArithmeticTensorProductFormulaPartIV §§1.1–10.3 and agree.
- Automatic checks: all passed at this head. The dependency check: `depcheck: 84 roadmaps, 334 edges, 0 problem(s)`. The section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), citations of roadmaps not on main read at their pull-request heads. No fingerprint change.
- Elaboration: `Suggested.lean` elaborates with no message; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Headline theorems: colour pairing, exact radix reduction, speed at a scale, the speed class. None is statable at the pins (no circuits over a basis, no views, no dual-test prices in Mathlib or Tau Ceti); the module docstring names each with the carrier it lacks.
- Filed text: 14 sections compared (board issue 40870, with the additions in the Needs of its §§5 and 7); departures: none. The filed citations of Part V §§1(b), 7(b), 7(iii) are carried by 0.7, which states frames, validity for the prices over ℚ and the orientation class here, Part V having no text; the pairing and radix hypotheses of the filed §§10, 12, 14 are discharged by 6.3 and 7.5. Beyond the filed text: the Layer 0 recalls, 7.2(b⁺), 14.2(e), and the Checks.
- Supplier additions: ExpanderGraphsPartII §§2.1, 3.3 and ChernoffBoundsForBoundedSums §5.3 are stated in their suppliers' generality and follow from their Needs (rows above); each folder has a review of its own.

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVI, NoPatchRuleByDiagonalizationPartV, ArithmeticTensorProductFormulaPartIII (open) and ArithmeticTensorPrices (main). Shared: the induction's objects and the statement (S), owned by ArithmeticTensorProductFormulaPartIV, which this roadmap recalls and cites (its 8.1 assigns the proof of (S) to 14.2(c) here). Part VI's markets, quotes, frames, fabrics and mixers are other objects, told apart in Conventions; Part VII owns the press, not calls or boxes. Frames and the orientation class have no other owner. A search of every open head and main for unique-neighbour peeling, unbalanced bipartite expanders, the radix class and catalyst boxes finds this pull request only.

Downstream use: the speed class 14.2(c), 6 clauses: k ≥ 2 → ℕ; failure of (F_(k+1)) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4 (0.7); Large_k → ArithmeticTensorProductFormulaPartIV §1.2 (0.1); Speed → ArithmeticTensorProductFormulaPartIV §7.3 with its §§6.1, 7.1, 7.2, 2.1, 5.1 (0.2, 0.5, 0.6, 0.8); stamp class → ArithmeticTensorProductFormulaPartIV §10.3, proved in its §10.4; orientation class → 0.7 (no proof in any roadmap yet).
Downstream use: colour pairing 6.3(d), 5 clauses: finite I → Mathlib `Fintype`; encoded C, α with finitely many pins → ArithmeticTensorProductFormulaPartIV §3.1 (0.4); permutation → Mathlib `Equiv.Perm`; equal populations → 4.1(i); Gates and c_pair → ArithmeticTensorProductFormulaPartIV §3.1 with BooleanCircuitsAndBitArithmetic §1.5.
Downstream use: radix reduction 7.5(e), 5 clauses: calls and eval → ArithmeticTensorProductFormulaPartIV §3.2 (0.4); guess space → Conventions; Gates → ArithmeticTensorProductFormulaPartIV §3.1; Φ and N_D → Conventions and 7.1; the identity → 7.1(a).

Source independence: 14 passages compared with 2 sources (docstrings of 12 library declarations in OAI26lib; ATG Theorem 9.1 and Lemma 14.1), none shared beyond what the statements force (at most 6 consecutive words, "trivalent stage of size at most"); largest share OAI26lib, about 38 of 55 locators; arrangement compared with the library's module tree and ATG's Sections 9–14: the layer order is the one the *Needs:* lines force (4.2 → 1.1; 6.3 → 6.2 → 5.2 → 5.1; 7.4 → 6.3, 7.3; 10.2 → 9.2, 8.2; 12.1 → 11.2, 7.5; 14.1 → 12.1, 13.2) and no run of sections maps one to one: independent.
Research link: The speed class is one of the four inputs of the induction on the dimension in OpenAI's formal development (OAI26lib Goal.lean; ATG Theorem 9.1, 2026) that gives flats over ℚ, which ArithmeticTensorProductFormulaPartIII turns into arithmetic input for order ≤ rank; rests on the README and the library text.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests: OAI26lib carries the four headlines (PairAPI, RadixAPI, speed, SpeedAPI, read at commit 25d68c0) and the central notions. Field: mathematics (combinatorics, circuit bounds, serving number theory). No author match (OpenAI against CBirkbeck).

## Not verifiable

- The T2 outlines of 10.2(b) steps 2–6, 12.1 steps 2–6, 7.3 and 7.4 rest on library files I did not open this round (Box/Coeff, Transfer, Price, Bill, Machine; Assemble/CellProof, GridProof, Cut, Waste, Compile; Radix/Mixer, Step, Proof); their statements were checked at the sampled declarations only.
- OAI26 Lemmas 10.2 and 14.2 and the ATG pages other than 35 and 65 were not opened again this round; the previous review read them at this head.

## Source issues

- none

## For the human reviewers

- ChernoffBoundsForBoundedSums's STATUS.md on main reports all its layers done. This pull request adds §5.3 to its Layer 5 and two theorems to its `Suggested.lean`, which reopens that roadmap.
- 0.7 states frames, their validity and the orientation class, which the filed text (board issue 40870, §9) places in ArithmeticTensorProductFormulaPartV §7(b), (iii). Part V has only a filed target on the board, so its later text must cite 0.7 or take over the ownership.
