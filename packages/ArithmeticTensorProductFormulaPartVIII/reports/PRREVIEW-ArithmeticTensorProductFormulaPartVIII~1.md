# Review of ArithmeticTensorProductFormulaPartVIII (pull request #8092 at 10aee75)
**Verdict:** accepted

**Summary.** Accepted: no findings. Every sampled statement agrees with the library at the commit cited, every cross-roadmap citation resolves to a section that states what is used, and every Check and worked number I recomputed holds; the two supplier additions (ExpanderGraphsPartII §§2.1 and 3.3, ChernoffBoundsForBoundedSums §5.3) are general, correct and elaborate. There are two small corrections (the opening says the speed class is proved here without its hypotheses; the description misreports the Lean changes) and one format note, none blocking. Two facts are left for the human reviewers: a supplier whose layers are all done is reopened, and the ownership of frames is to be settled with the planned Part V.

## C01 — The opening says this part proves the speed class, but 14.2(c) proves it only given the orientation class and the stamp class

The Summary (README line 3) ends "this eighth part of ten proves one input of that induction step, the speed class", and the description's summary block repeats "it proves the speed class". A reader of the opening will take the statement (S) of 0.8 as proved here outright. 14.2(c) and (e) prove it given the stamp class and the orientation class. The stamp class has a proof elsewhere (ArithmeticTensorProductFormulaPartIV §10.4), but the orientation class has no route here (0.7, *Status*) and no text in any roadmap yet. The fourth headline and the Conventions bullet "Classes" already state this correctly. Suggested wording: "…this eighth part of ten proves, given the orientation class and the stamp class, one input of that induction step, the speed class". The summary block, which is regenerated from the README, then follows.

## C02 — The description misreports the Lean side of the change

Two sentences of the description do not match the head. First, "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti": `Suggested.lean` declares nothing, and its docstring explains why. Second, "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)": the additions also append two theorems to `ChernoffBoundsForBoundedSums/Suggested.lean` (`mgf_sum_sub_le_sampleWithoutReplacement`, `exists_perm_forall_mul_sum_sub_le`) and three definitions and four theorems to `ExpanderGraphsPartII/Suggested.lean`. Suggested text: "`Suggested.lean` states no theorem; its docstring names the carrier each headline lacks" and "(new sections at the end of a layer, with their declarations appended to each supplier's `Suggested.lean`; nothing else in those folders changes)".

## N01 — ChernoffBoundsForBoundedSums's Layer 5 Dependencies paragraph does not mention the new §5.3

Its line 459 still reads "5.1: Tau Ceti and Mathlib only. 5.2: 5.1, 1.1." You could append the sentence "5.3: 5.1, Tau Ceti and Mathlib." to that line.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.3 balance cut and (vii) | f = 1, lo = 5, hi = 0, L = 1 | m ≥ 5; at m = 5: b = 4, z = 0, 1 ≈₀ 0. H = 0: (vii) holds (32 ≤ 32), cut needs 5 ≤ 0 | holds; matches Balance.lean (low/high, cut, pair, unit, scalar, pi, sigma, sum, high_of_ent) |
| 0.3 (iii), (v) | product and sum of certificates | low: ≤ (Σ2^(Ll)\|F_l\|)(Σ2^(Ll)\|G_l\|) ≤ 2^(m+n); high exponents add to Hu − L(m+n); sums cost ⌈log₂\|J\|⌉ | holds |
| 0.4 calls | n = 2, w = 1; n = 3, dst = (1,2,0), src = (0,0,1) | 8 valid of 64; tgt = (1,0,0) against (0,1,0) under the reversed reading | holds; matches the Part IV §3.2 count n!·2^(nw) |
| 0.6 objects at a scale, return rail | k = 1, A = {0,1} | ret = 1 on 2 of 4 assignments; paid at 2·⌈log₂2⌉ = 2; pageCount = 2k(P/q/T), Taggable = Tagged(2^h, h·s^104, s, P·s^128, ·) | matches FeedbackSpec, SpeedSpec, TripSpec |
| 0.7 frames, orientation class | zero price; k = 0 | (edge): 0 ≤ 4k·h_F·M_F − kL + η since L ≤ M_F; no tip at k = 0, so (edge) fails | matches Euc/Frame.lean (Frame, Pair, Chain, Valid, FrameAPI) |
| 3.1(b′) cut margins | z + m ≤ r0^(5·10⁸)(b+1) | the four conditions follow; largest r-exponent 10⁹ + 10⁵ + 5·10⁸ = 1 500 100 000 < 3·10⁹ | holds |
| 3.2 tallies, aggregation, contracts | r0 = 2, hop = 10, ticks 3 and 5, rooms 1 and 2 | fees −4 and −10; aggregate 16 − 30 = −14 | holds; matches Common, Aggregate (2^80 gate count, sum_quote), Contract (pi, sum, sign, push) |
| 4.1 pairing class | I = [3], a = (1,1,0) or (0,0,1), b = (1,0,0) | populations 2 ≠ 1, so no π; else π(2) = 0, giving 2 permutations | matches RadixSpec PairAPI and pairCost exactly |
| 5.1 fans (a), (b) | n ≥ 2^256, m = ⌊n/2^100⌋, K = ⌊n/2^256⌋, r = 16, A = 13 | log₂(e^14·2197) = 31.30; left side ≤ 2^(−480.7)n³, below m³/3 ≥ 2^(−304.6)n³; \|S′\| ≤ (3/13)\|S\| | holds; matches Expand (Fan, fan_exists), Peel (drop) |
| 5.2 switchboard | R = ⌈log₂\|I\|⌉ + 1 | 2^R ≥ 2\|I\| > \|a\|, so a_R = ∅ | matches Peel.peel (toll 2^100·\|I\|, pick 2^100·\|I\|·(1+⌈log₂\|I\|⌉)) and Fabric |
| 6.1, 6.2 rich lists, matchings | \|a\|,\|b\| > \|I\|/2^256 | miss probability ≤ e^(−256\|I\|) against 4^\|I\| pairs (ln 4 = 1.386); \|a\| ≠ \|b\| allows no exact matching | matches greedy (2^600) and pair (2^1000) |
| 7.2(b), (b⁺) | I = {0,1}, x = z = {0}, t = 1, v = 0 | identity: gap 1/2 > 1/4; transposition: −1/2 ≤ 1/4; (b) bound 1; e^(−t) − 1 + t ≤ t²/2 | holds; matches Potential.potential (0 < t ≤ 1, t²\|I\|/2) |
| 7.3 mixing permutation | \|I\| = 1; I empty | y = u, 0 mismatches; vacuous for empty I (the library also assumes Nonempty) | matches Mixer (bound \|I×[b]\|/t⁸) |
| 7.5 radix class holds | D = 1, general D; d ≥ 10^15 | 2 000 009 ≤ 10^15, +2.56·10⁸ per unit of D; t = 2^(d/128) ≥ 256; N_D = 2^20·D·t^k ≥ (256(D−1)+1)·t^k | matches Proof (routes (2k+1)t^k, realise 256(1+cost), radixAPI) |
| 9.2 quotes | rates, margin, lot | v·margin = w; excess·rate₂ ≤ 12w/P^95; ∓kL cancel; (iv) 3w + 2w + 2w = 7w | matches Orders (order₁, order₂, color, Safe), Quote (rate₁, rate₂, quote₁, quote₂, charge_pair) |
| 10.1 flats exclude valid frames | k = 1, L = M_F = 1, diodes ±e₀ | ρ = √2; chain needs η ≥ 0.414, edge η ≥ 0.586; generally 1 + kL ≤ kρ + η ≤ kL + 2η, so η ≥ 1/2 | holds (written here) |
| 10.2 box theorem | placement M′ = M_F, factor 8(h + m·h_F)·D_M | 2M′k·capacity = 16k·M_F(h + m·h_F)·D_M·bw = credit·b·(2vh + 2mvh_F) | matches Market (Base, has_base, Data, data_large) and Box.boxAPI |
| 11.1 levels, representations | d = h, t = 1 | calls = G·P/(2^h·h·s^104) = G/s^108 ≥ s^32 | matches Level budgets and Representation (Rep, term, eval) |
| 12.1 advance lemma | sorted (1,1,2,5) dealt into 2 columns | column sums 3 and 6; 2·6 = 12 ≤ 9 + 10 = 19 | matches Assemble.advance (radixFee ≤ r0, Box) and Refine.mid (2^20 bounds) |
| 13.1 start and close | dst = (1,2,0); dst = (0,0,2) | sort = (2,0,1) = dst⁻¹, src sorts to (1,0,0) = tgt; (0,0,2) sorts to itself ≠ id | matches Start.start, Solve.valid_test, End.fast/exact_eval |
| H1 colour pairing (4.1, 6.3(d)) | as 4.1 | c_pair = 2^(10⁶)(1+\|C\|)⁸(1+\|I\|)(1 + width C + width α + ⌈log₂\|I\|⌉) | the statement equals PairAPI |
| H2 radix reduction (7.1, 7.5(e)) | hypotheses | 2^(10⁹)·g ≤ w forces w ≥ 2^(2·10⁹), so "w = 0" admits nothing extra; d ≥ 10^15 | the statement equals RadixAPI |
| H3 speed at a scale (14.1) | (b): R0 ≥ Φ(D_M) | r0 = 2^R0 > R0 ≥ Φ(D_M); (a) needs Φ(D_M) ≤ r0 and Boxed | matches Assemble.speed and Assemble.large |
| H4 speed class (14.2(c), (e)) | k = 1; k ≥ 2 | (F₂) holds by ArithmeticTensorPricesPartII §8.4(d), so (e) is vacuous at k = 1; the library's SpeedAPI has k ≥ 2 | holds given the stamp and orientation classes (see C01) |
| ExpanderGraphsPartII §2.1 (added) | r = 2, A = 1, S = {i}, both edges at y | 1 + 1 = 2 = r·\|S\|; A ≥ 2r/3 gives (r − A)/A ≤ 1/2; injectivity via S_j′ ⊆ S_j | holds; elaborates |
| ExpanderGraphsPartII §3.3 (added) | n = K = 1, m = 16, r = 4, A = 2 | 4e³ = 80.34 ≤ 85.33; union term 0.314; true failure rate 16/16⁴ = 2^(−12) | holds; union-bound algebra recomputed |
| ChernoffBoundsForBoundedSums §5.3 (added) | population (1,0), one draw | cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331; Hoeffding parameter (b−a)²/4 gives t²(b−a)²/8 | holds; elaborates |
| Summary sentence (C01) | 14.2(c) against PartIV §8.1(S) | proved here given the orientation class (unproved) and the stamp class (PartIV §10.4) | small correction |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes (#8033 head) | yes | the scale tower |
| 0.1 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | Large_k, (i), (ii) |
| 0.2 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | (i)–(vii) word for word in substance |
| 0.2 | ArithmeticTensorPrices §3.1 | yes (main) | yes | real case, g ∈ ℤ |
| 0.3 | ArithmeticTensorProductFormulaPartIV §2.2 | yes | yes | (i)–(vii) |
| 0.4 | ArithmeticTensorProductFormulaPartIV §3.1 | yes | yes | encodings, Gates |
| 0.4 | ArithmeticTensorProductFormulaPartIV §3.2 | yes | yes | Checks, calls, Tagged |
| 0.4 | BooleanCircuitsAndBitArithmetic §1.5 | yes (#7729 head) | yes | derivations, "Laws", first bullet |
| 0.4 | BooleanCircuitsAndBitArithmetic §4.3 | yes | yes | offset code |
| 0.4 | BooleanCircuitsAndBitArithmetic §7.2 | yes | yes | encodings, validity tests |
| 0.4 | BooleanCircuitsAndBitArithmetic §7.3 | yes | yes | options, products |
| 0.5 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | eight rules, (i) |
| 0.5 | ArithmeticTensorProductFormula §3.1 | yes (#7719 head) | yes | views, push-forward |
| 0.6 | ArithmeticTensorProductFormulaPartIV §6.1 | yes | yes | (a), (b) |
| 0.6 | ArithmeticTensorProductFormulaPartIV §7.1 | yes | yes | partitions are in the Layer 7 opening |
| 0.6 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | socket and rail views, return rail |
| 0.6 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 0.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes (#7833 head) | yes | flats, (F_d) |
| 0.7 | ArithmeticTensorPricesPartII §8.4 | yes (#6991 head) | yes | zero price assumed, as the contract says |
| 0.8 | ArithmeticTensorProductFormulaPartIV §7.1 | yes | yes | fast functions |
| 0.8 | ArithmeticTensorProductFormulaPartIV §7.3 | yes | yes | Speed |
| 0.8 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | (S) for k ≥ 2 |
| 0.8 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 0.9 | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes | markets, quotes |
| 0.9 | ArithmeticTensorProductFormulaPartIV §10.2 | yes | yes | keys, forms, tickets |
| 0.9 | ArithmeticTensorProductFormulaPartIV §10.3 | yes | yes | Sound, Offers, stamp class |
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
| 5.1 | ExpanderGraphsPartII §3.3 | yes (this pull request) | yes | hypotheses checked at r = 16, A = 13 |
| 5.2 | ExpanderGraphsPartII §2.1 | yes | yes | clause (2), injectivity |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes (main) | yes | the lower Poisson bound for t ≤ 0 |
| 7.2 | ChernoffBoundsForBoundedSums §5.3 | yes (this pull request) | yes | (2) at a = 0, b = 1 |
| 7.4 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (ii), stable sort |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes | |
| 8.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 9.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a): d_p(a, a) = 0 by colocation |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | |
| 10.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 10.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d) in the remark |
| 12.1 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (ii) |
| 13.1 | ArithmeticTensorProductFormulaPartIV §4.2 | yes | yes | (ii) |
| 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 14.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Check and remark only, as marked |

- Source locators checked against the text: 15 sampled targets in OAI26lib at commit 25d68c0 (33 module files read: Balance, FeedbackSpec, SpeedSpec, TripSpec, Goal, Euc/Frame, Speed/{Common, BoxSpec, Box, Compact, RadixSpec, Assemble}, Radix/{Expand, Peel, Coin, Fabric, Greedy, Pair, Potential, Mixer, Proof}, Box/{Orders, Quote, Market}, Assemble/{Aggregate, Contract, Finish, Level, Representation, Advance, Refine, Start, Solve, End, Iterate}); 14 ATG page locators (pp. 17, 34, 35, 37, 50, 55, 57, 64, 65, 66, read from the running heads); OAI26 Lemma 10.2 (p. 47) and Lemma 14.2 (p. 71). No README locator is flagged as unverified.
- Library declarations opened at the pins: Mathlib `Tuple.eq_sort_iff'` and `Tuple.sort` (Data/Fin/Tuple/Sort.lean), `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean), `Nat.choose_le_pow_div` (Data/Nat/Choose/Bounds.lean), `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `iIndepFun.mgf_sum`, `iIndepFun_pi`; Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (Probability/Exchangeability/PermutedPopulation.lean) and `sampleWithoutReplacement`, `sampleWithReplacement_eq_samplePopulation_uniformOn`, `pi_empiricalMeasureOfFintype_eq_map_uniformOn` (Probability/PopulationSampling/Finite.lean); all elaborate with `#check`. Tau Ceti's only circuits are arithmetic circuits (Computability/AlgebraicCircuit, formal polynomials), so the docstring's "no Boolean circuit with a gate count" holds.
- Cross-roadmap citations resolved: 56 (table above), on main or at the head of the pull request that adds each cited roadmap; all are earlier in the merge order.
- Automatic checks: all passed at this head. The dependency check gives "86 roadmaps, 348 edges, 0 problem(s)"; the section check gives 0 CYCLE/UNRESOLVED/HELD/NO-NEEDS/UNSECTIONED lines (citations of roadmaps not on main read at their pull-request heads). No fingerprint changes; no change outside the folder other than the two supplier additions.
- Elaboration: `Suggested.lean` (6 s, no declaration), `ChernoffBoundsForBoundedSums/Suggested.lean` (13 s) and `ExpanderGraphsPartII/Suggested.lean` (11 s) elaborate with `sorry` as the only warning. The new supplier declarations' types match their README clauses (the `Nat.log 2 |S| + 1` rounds, rpow exponents r − A and r − A − 1, `hv : |K| ≤ exp v`).
- Filed text: 14 sections compared (board issue 40870, with the additions in the Needs of its §§5 and 7); departures: none. Pairing and radix hypotheses are discharged by 6.3 and 7.5, as the filed §14 notes. Filed addition (2) of §7 is carried as a citation of `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`. The filed citations of Part V §§1(b), 7(b), 7(iii) are carried by 0.7, which states frames, validity for 𝒞_ℚ and the orientation class here, because ArithmeticTensorProductFormulaPartV has no text; 0.7 names Part V as the planned owner of the general form. Beyond the filed text: the Layer 0 recalls of Part IV, 7.2(b⁺), 14.2(e), and 10.1 without class hypotheses.
- Fidelity of the Layer 0 recalls: 0.1–0.6, 0.8 and 0.9 compared clause by clause with ArithmeticTensorProductFormulaPartIV §§1.1–10.3 at its head; no discrepancy.

Overlap check: read ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI, NoPatchRuleByDiagonalizationPartV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII (open) and ArithmeticTensorPrices (main). Shared: the induction's objects and the statement (S), owned by ArithmeticTensorProductFormulaPartIV, which this roadmap recalls and cites (its 8.1 assigns the proof of (S) to 14.2(c) here). Part VI's markets, quotes, port frames, fabrics and mixers are different objects, disambiguated in Conventions. Frames and the orientation class have no other owner; the planned Part V has only a filed target. Also read: ExpanderCodes, ExpanderConstructions, FiniteSamplingDiscrepancy, CombinatorialDiscrepancy (main) for the additions; no unique-neighbour, unbalanced-expander or sub-Gaussian sampling statement there.

Downstream use: the speed class 14.2(c), 6 clauses: k ≥ 2 → ℕ; failure of (F_(k+1)) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4 (via 0.7); Large_k → ArithmeticTensorProductFormulaPartIV §1.2 (0.1); Speed → ArithmeticTensorProductFormulaPartIV §7.3 with §§6.1, 7.1, 7.2, 2.1, 5.1 (0.2, 0.5, 0.6, 0.8); stamp class → ArithmeticTensorProductFormulaPartIV §10.3, proved in its §10.4; orientation class → 0.7 (proof planned in Part V).
Downstream use: colour pairing 6.3(d), 5 clauses: finite I → Mathlib `Fintype`; encoded C and α with finitely many pins → ArithmeticTensorProductFormulaPartIV §3.1 (0.4); permutation → Mathlib `Equiv.Perm`; equal populations → 4.1(i); Gates and c_pair → ArithmeticTensorProductFormulaPartIV §3.1 with BooleanCircuitsAndBitArithmetic §1.5.
Downstream use: radix reduction 7.5(e), 5 clauses: calls and eval → ArithmeticTensorProductFormulaPartIV §3.2 (0.4); guess space → Conventions (Bank); Gates → ArithmeticTensorProductFormulaPartIV §3.1; Φ and N_D → Conventions and 7.1; the identity → 7.1(a).

Source independence: 17 passages compared with 3 sources (ATG §9.1, §9.2, Lemmas 10.2 and 10.3, Theorem 9.1; OAI26 Lemmas 10.2 and 14.2; docstrings of 11 library declarations), none shared beyond what the statements force (at most 5 consecutive words, "bounded in terms of C", in the comparison of 4.2); largest share OAI26lib, 38 of about 55 locators; arrangement compared with the library's module tree: the layer order is the one the *Needs:* lines force (4.2 → 1.1; 6.3 → 6.2 → 5.2 → 5.1; 7.4 → 6.3, 7.3; 10.2 → 9.2, 8.2; 12.1 → 11.2, 7.5; 14.1 → 12.1, 13.2), and ATG's Sections 9–14 do not map one to one onto the layers: independent.
Research link: The speed class is one of the four inputs (feedback, speed, diagonal, barrier) of the induction on the dimension in OpenAI's formal development (OAI26lib Goal.lean; ATG Theorem 9.1, 2026) that gives flats over ℚ, which ArithmeticTensorProductFormulaPartIII turns into arithmetic input for order ≤ rank; rests on the README and ATG.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published, personal and importance tests: OAI26lib carries the four headlines (PairAPI, RadixAPI, BoxAPI, SpeedAPI instances) and the central notions. Field: mathematics (combinatorics, circuit bounds). No author match (OpenAI against CBirkbeck). The supplier additions are general statements on the suppliers' own subjects.

## Not verifiable

- The T2 outlines of 10.2(b) steps 2–6 and 12.1 steps 2–6 rest on library files outside the sample (Box/Coeff, Transfer, Price, Bill, Machine; Assemble/CellProof, GridProof, Cut, Waste, Compile); I checked their statements at the sampled declarations but did not open these files.

## Source issues

- none

## For the human reviewers

- ChernoffBoundsForBoundedSums's STATUS.md on main reports all six layers done. This pull request adds §5.3 to its Layer 5, and two theorems to its `Suggested.lean`, which reopens that roadmap.
- 0.7 states frames, their validity and the orientation class, which the filed text (board issue 40870, §9) places in ArithmeticTensorProductFormulaPartV §7(b), (iii). Part V has only a filed target on the board, so its later text must cite 0.7 or take over the ownership.
