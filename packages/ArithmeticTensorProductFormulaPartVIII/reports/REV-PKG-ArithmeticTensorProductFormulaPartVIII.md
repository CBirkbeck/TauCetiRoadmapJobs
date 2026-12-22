<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43298#issuecomment-7971874221 -->
Review (claude) of a44ecbb

Verdict: accepted

**Source independence:** 26 passages compared with 3 sources (the definitions and statements of the fifteen sampled targets and of 0.1, 0.7 and 0.8 against the declarations and docstrings of OAI26lib; the comparison paragraphs of 0.3, 0.4, 0.9, 4.2 and 7.5 against ATG; those of 4.2 and 7.5 against OAI26; the docstring of `Suggested.lean`), none copied; the longest common run is 7 words, inside the restatement of the hypotheses of ATG Lemma 10.3; largest share OAI26lib, 38 of 51 locators; contents compared with the file list of OAI26lib HeckeWeil/Flats (Speed, Speed/Radix, Speed/Box, Speed/Assemble) and with ATG Sections 9–14: independent (Layers 3 and 4 each draw on files of two folders, and the speed theorem, ATG's Section 9, is the last layer here; the order of Layers 4–7, 8–10 and 11–14 is forced by the needs of 6.3, 7.4, 10.2, 12.1 and 14.1).

**Research link:** The speed class is one of the four inputs of the induction on the dimension of a flat in OpenAI, *Arithmetic tensor geometry* (2026, Theorem 9.1 and Sections 10–14), whose flats enter that collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich groups; README Summary and ATG Section 9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and of personal mathematics and of importance for the four headlines, which openai/math carries at commit 25d68c0 (pairAPI, radixAPI, speed, speedAPI; unrefereed, read as text). Field: mathematics (circuits, expanders, sampling, a number-theoretic induction). Authors OpenAI; no name matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false or unsupported statement, no missing hypothesis in a stated result, no upward or cyclic supply and no departure from the filed text. The fifteen sampled targets, the four headline theorems and the three supplier units were checked against the collection's Lean files, the two manuscripts and the suppliers as they stand, every Check I recomputed is true, and `Suggested.lean` and the supplier units elaborate with `sorry` as the only warning. There are four small corrections and one format note, none blocking.

Source independence: 26 passages compared with 3 sources (the definitions and statements of the fifteen sampled targets and of 0.1, 0.7 and 0.8 against the declarations and docstrings of OAI26lib; the comparison paragraphs of 0.3, 0.4, 0.9, 4.2 and 7.5 against ATG; those of 4.2 and 7.5 against OAI26; the docstring of `Suggested.lean`), none copied; the longest common run is 7 words, inside the restatement of the hypotheses of ATG Lemma 10.3; largest share OAI26lib, 38 of 51 locators; contents compared with the file list of OAI26lib HeckeWeil/Flats (Speed, Speed/Radix, Speed/Box, Speed/Assemble) and with ATG Sections 9–14: independent (Layers 3 and 4 each draw on files of two folders, and the speed theorem, ATG's Section 9, is the last layer here; the order of Layers 4–7, 8–10 and 11–14 is forced by the needs of 6.3, 7.4, 10.2, 12.1 and 14.1).

Research link: The speed class is one of the four inputs of the induction on the dimension of a flat in OpenAI, *Arithmetic tensor geometry* (2026, Theorem 9.1 and Sections 10–14), whose flats enter that collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich groups; README Summary and ATG Section 9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and of personal mathematics and of importance for the four headlines, which openai/math carries at commit 25d68c0 (pairAPI, radixAPI, speed, speedAPI; unrefereed, read as text). Field: mathematics (circuits, expanders, sampling, a number-theoretic induction). Authors OpenAI; no name matches the pull request's author.

## Small corrections

## C01 — Three needs lines cite a whole layer of a supplier, with a remark, where one section is used

In the needs lines of 5.1 (line 478), 5.2 (line 498) and 7.2 (line 604) the three sections this package adds to its suppliers are cited as "ExpanderGraphsPartII Layer 2 (its section on unique neighbours and peeling, which this roadmap adds)", "ExpanderGraphsPartII Layer 3 (its section on unbalanced random bipartite expanders, which this roadmap adds)" and "ChernoffBoundsForBoundedSums Layer 5 (its section on sampling without replacement in sub-Gaussian and permutation form, which this roadmap adds)". An implementer scheduling 5.1 from its needs line is sent to the whole of Layers 2 and 3 of the supplier, and the clause "which this roadmap adds" is a remark inside a paragraph that holds prerequisites only. The same sections are cited by their ids everywhere else: the routes and status lines of 5.1, 5.2 and 7.2, the Dependencies paragraphs of Layers 5 and 7 (lines 514 and 671) and the supplier contracts.

Smallest change: write `ExpanderGraphsPartII §§2.1 and 3.3` in 5.1, `ExpanderGraphsPartII §2.1` in 5.2 and `ChernoffBoundsForBoundedSums §§5.2 and 5.3` in 7.2, without the parentheses.

## C02 — "Each label occurs once in its layer" does not hold in Layer 0

The bullet "Clause labels" of the Conventions (line 37) says that clause letters run through a layer and that each label occurs once in its layer, so that another part can cite a clause by layer and letter. In Layers 1–14 this is so (I listed the labels of every layer). In Layer 0 it is not: (a) labels a clause of 0.1 (line 47), of 0.4 (line 136) and of 0.9 (line 254), and (i) labels a rule of 0.1, 0.2, 0.3 and 0.5. A citation "§0(a)" would name three clauses.

Smallest change: restrict the sentence to Layers 1–14 and say that a clause of Layer 0 is cited with its section (0.4(a), 0.9(e)), as the README itself already does (0.2(vii), 0.3(i), 0.9(f)).

## C03 — In 4.2(c) the payload set α is not introduced

4.2(c) (line 436) states the gate count c_pack(I, α) of pack and unpack without saying what α is; the letter last appears in 4.1(ii), "every encoded payload set α with finitely many pins". The restriction matters: with infinitely many pins the statement fails (for I = [2] and α = ℕ in its binary code, each of the infinitely many output bits of pack depends on p and on both entries of x, so no finite derivation yields them), and the library's pack_gates and unpack_gates (OAI26lib Speed/Compact.lean) are proved for α with finitely many pins. 4.2(d) uses (c) only for the set of queries, which has finitely many pins, so no later statement is affected.

Smallest change: in (c), "for every encoded payload set α with finitely many pins, pack_p(x) = … have Gates with c_pack(I, α) … gates".

## C04 — "market", "quote" and "frame" also name other objects of the family, and the bullet on words does not say so

The bullet "Words" of the Conventions (line 33) lists the words that the family uses for other objects and how this roadmap avoids each clash. Three clashes with ArithmeticTensorProductFormulaPartVI, an open roadmap earlier in the merge order, are not listed. Its §3.1 defines a *market* whose supplies all have positive cost and whose connectedness passes a property from the first end of a supply to the second; the market of 0.9(a) here has costs ≥ 0 with marked wires and a two-sided condition on the wires of positive cost (two sites joined by one wire of positive cost are a market here and not there, by the Check of that §3.1). Its §3.5 defines a *quote* against a family of pseudometrics for the demand of a box, and its §1.2 a *frame* of ports, which is not the frame of 0.7. A reader of both parts meets the same three words with different meanings.

Smallest change: add to the bullet that the market and the quote of 0.9 are those of the stamp specification, distinct from the markets and quotes of ArithmeticTensorProductFormulaPartVI §§3.1 and 3.5, and that the frame of 0.7 is distinct from the frames of its §1.2. Renaming is not needed.

## Format notes

## N01 — In the Check of 0.3 (line 132), "the cut with b ≤ 4 asks z + 5 ≤ b + 1, so z = 0" holds at b = 4; for b < 4 no z qualifies. "the cut with b = 4" would say what is computed.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVIII/Suggested.lean`, run from the content checkout: no output, so no error and no warning (the file states no theorem). The three supplier units' declarations, appended to copies of the suppliers' `Suggested.lean` at main: ExpanderGraphsPartII 12 `sorry` warnings and nothing else (8 on main and the 4 new theorems); ChernoffBoundsForBoundedSums 14 and nothing else (12 and 2). One-tactic probe on all six new theorems, with `simp` and with `first | rfl | infer_instance | decide | positivity | linarith | simp_all`: none closes (4 and 2 errors each time). No padding: `Suggested.lean` has no declaration.

**Dependency check.** Output: `depcheck: 84 roadmaps, 335 edges, 0 problem(s)`. **Section check.** Output: `sections: 0 finding(s)` (citations of roadmaps not on main read at the heads of the open pull requests that add BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormulaPartIII). 38 sections, 38 needs lines; every layer has Examples and Dependencies.

**Library declarations opened at the pins** (all exist): `Filter.atTop`, `Filter.Eventually` (Mathlib/Order/Filter); `Nat.clog`, `Nat.le_pow_clog`, `Nat.card`, `Nat.choose_le_pow_div`; `SignType`; `EuclideanSpace`; `Equiv.Perm`; `Real.exp`, `Real.one_sub_le_exp_neg`; `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`; `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (variance proxy (‖b − a‖/2)², which gives the constant 1/8), `ProbabilityTheory.iIndepFun.mgf_sum`, `ProbabilityTheory.iIndepFun_pi`; `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, `TauCeti.Probability.sampleWithoutReplacement`, `TauCeti.Probability.sampleWithReplacement_eq_samplePopulation_uniformOn`, `TauCeti.Probability.pi_empiricalMeasureOfFintype_eq_map_uniformOn` (TauCeti/Probability/PopulationSampling and TauCeti/Probability/Exchangeability). Every backticked name of the README is one of these or `Suggested.lean`; none is presented as this roadmap's own.

**Headline theorems** (README Summary): colour pairing (4.1, 6.3(d)); exact radix reduction (7.1, 7.5(e)); speed at a scale (14.1(a)); the speed class in every positive dimension (14.2(c), (e)). None is stated in `Suggested.lean`, and the module docstring names each with the carrier it lacks. I checked the reasons: neither pinned library has a Boolean circuit with a gate count, a view of a set on points, a placed tensor or a dual-test price (searched by object). For the first two, the content of the statement is the gate count (without it the radix identity holds trivially with one guess and the sign [x valid]), so they need derivations over B₂ on encoded products and function sets: BooleanCircuitsAndBitArithmetic §§1.5, 7.2 and 7.3, an open roadmap whose module cannot be imported, and whose restatement would be a long encoding. I agree that nothing is statable.

**Downstream use.**

- Downstream use: the speed class (14.2(c), (e); the filed text's "one input of the induction step"), 9 clauses: k ≥ 1 or k ≥ 2 → ℕ; failure of (F_(k+1)) → ArithmeticTensorProductFormulaPartIII §2.1 with ArithmeticTensorPricesPartII §8.4; Large_k → 0.1(b); partition and socket view → 0.6; taggable worker → 0.6 with 0.4(b); fast form → 0.8; closeness at r^5·E → 0.2 (ArithmeticTensorPrices §3.1); Paid at 2kE − E/r^100 → 0.5 (views: ArithmeticTensorProductFormula §3.1); the stamp and orientation classes → 0.9(f), 0.7.
- Downstream use: colour pairing (6.3(d)), 5 clauses: finite I → Mathlib; encoded C and α with finitely many pins → 0.4(a); equal populations and b∘π = a → 4.1(i); Gates → 0.4(a) with BooleanCircuitsAndBitArithmetic §1.5; c_pair → 4.1(ii).
- Downstream use: exact radix reduction (7.5(e)), 5 clauses: the size conditions → 7.1; Call(n, w), eval → 0.4(b); guess space → Conventions; Gates → 0.4(a); the identity Σ_u sign·Π eval = eval → 7.1.

In Lean: no trial statement was written, since each carrier above other than ℕ and `Equiv.Perm` is absent at the pins (previous paragraph).

**Sources: the seeded sample.** All fifteen targets were read against the library's files at the declarations named, and the manuscript locators against the printed pages (running heads read: printed page = position in both manuscripts).

- 0.3: Balance.lean, Ent, Balance (low, high), mono, transfer, zero, cut, pair, unit, scalar, pi, sigma, sum, high_of_ent: all present; the two clauses and the two conditions of the cut agree. ATG Section 9.2 is on p. 37 and has the two cutoffs.
- 0.4: Wire/Deck.lean (Bus with Pin, send, inj; width = `Nat.card` of the pins; Makes, Cost, Gates, constants free); CheckSpec.lean (Checks, Call, Valid with tgt(dst i) = src i, eval, idle, Tagged with t ≤ count). Wire/Nat.lean and Wire/Int.lean: [n] on ⌈log₂ n⌉ pins, ℕ on the pins ℕ, ℤ by positive and negative parts, Signed_m through z ↦ z + m; Sign.lean: signs as an option of a bit, width 2. ATG Section 11 begins on p. 50 and its tagged permutation has an address at each output.
- 0.5: Paid.lean, the eight constructors in the README's order, with the cost of wires Σ dist·clog and of mix 8·k·r·clog; const, congr, mul_left, weaker, prod.
- 0.9: StampSpec.lean, Market, Request, mass, ask, Quote, Key, pad, Form, ticket, marked, charges, hardware, Sound (eight clauses), Offers, API (N before D, L, H; B after): agree field by field. ATG Lemma 5.10 and Corollary 5.11 are on p. 17.
- 1.1: Speed/Run.lean and Speed/Assemble/Finish.lean: resize, prod_resize (with the hypothesis of (c)), combine, combine_gates (2^32·(1 + |I|)), weight_combine, visits_combine_le, sum_weight_combine.
- 3.2: Speed/Common.lean (Score, meter, ticks), Assemble/Aggregate.lean (aggregate into Score(|I|·m, |I|·p), the gate count 2^80·(1 + |I|)·(1 + clog|I| + clog m + clog p), aggregate_fee, sum_quote), Assemble/Contract.lean (Contract, pi at mass |J|·m, sum, sign, push).
- 4.2: Speed/Compact.lean (pop_gates 4096·|I|·(1 + clog|I|), compact, compact_lt, pack, unpack, compactCost) and Finish.lean (squeeze, weight_squeeze, squeeze_gates). ATG Lemma 10.2 is on p. 50, OAI26 Lemma 10.2 on p. 47; neither states a colour-respecting permutation.
- 5.2: Speed/Radix/Peel.lean (rounds = clog|I| + 1, pick, matching, dom, peel with 2^100·|I| and 2^100·|I|·(1 + clog|I|)); Radix/Fabric.lean (Fabric).
- 6.1: Speed/Radix/Expand.lean (sparse, richSize = 2^520·|I|, Rich, rich_exists, the empty case separate).
- 6.3: Speed/Radix/Pair.lean: pair, balanced, glue (the identity when unbalanced), transport, and `instance pairAPI : PairAPI` with no class argument.
- 7.3: Speed/Radix/Mixer.lean: Mixer (five hypotheses, bound card(I × [b])/t^8) and mixer (256 ≤ t, b = t^128).
- 7.4: Speed/Radix/Proof.lean: cost, Reduced (the "if and only if" with the witness), base, step (B + B + t·count calls), routes ((2k + 1)·t^k).
- 7.5: Proof.lean: realise (256·(1 + cost)), `instance radixAPI : RadixAPI`, with d ≥ 1024, t = 2^(d/128), k = 128·(D − 1). ATG Lemma 10.3 on p. 50, OAI26 Lemma 14.2 on p. 71, the unique witnesses in the proof of ATG Lemma 13.1 on p. 64.
- 8.2: Speed/BoxSpec.lean (contact, portView, boxView, Box with total, balance, price, small, gates, spec, visited; Boxed; BoxAPI for 2 ≤ k); TripSpec.lean (pole, returnRail).
- 13.2: Speed/Assemble/Iterate.lean: Track (d, t, G as stated), first, nextStage (fanout bits 400000·R0), iterate.

Also read, outside the sample: Scale.lean (g = 10^18, the 21 fields and Large), Near.lean (Near, Coeff, small, divisible, refl, symm, add_right, cert, mono, mul_coeff, shift, sum, trans with r < min(m, n), far), SpeedSpec.lean (Fast, eval), TripSpec.lean (Speed), FeedbackSpec.lean (pages, settings, Taggable), Euc/Frame.lean (Frame, Pair, Chain, Valid, FrameAPI), Goal.lean (SpeedAPI for 2 ≤ k), Speed/Assemble.lean (advance, speed, large, speedAPI), Speed/Box/Market.lean (margin, Base, has_base), Speed/Box.lean (boxed, boxAPI), Speed/Assemble/Level.lean (Level and budgets), Speed/RadixSpec.lean.

**Adversarial table** (sampled targets, headlines, the supplier units and the statements written here).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (ii) and Checks | the five further inequalities; k = 0; dS ≥ 2^(R0) | S = 2^dS ≥ dS² ≥ g·dS; dJ = S² ≥ g·M·S as S ≥ g³·M; h ≥ 2^S ≥ S⁵ ≥ g·S⁴; no scale has k = 0; g²·R0 < 2^(R0) for R0 ≥ 10^36 | true | none |
| 0.2 (ii)–(vi), Checks | I = ∅; z = 0; z ≥ 1 with 0, 2^(−z), 2^(1−z) | errors \|I\|·2^(−z) ≤ 2^(−z′); 2^(−m) + 2^(−n) ≤ 2^(−r) for r < min; d ≠ 0 leaves ≥ 2^z − 2^(1−z) ≥ 1 > 2^(−z) | true | none |
| 0.3 (i), (iv)–(vii), Check | one term f = 1, lo = 5, L = 1; empty product; t = ±2^(L·l), t = 2^(−H·u) at one pair | m ≥ 5; at m = 5, b = 4: z = 0 and 1 ≈_0 0, \|1 − 2d\| ≥ 1 > 1/2; (vii) both directions hold (sup of the low clause is 2^c·Σ 2^(L·l)\|F_l\|) | true | N01 |
| 0.4 Checks | n = 2, w = 1; n = 3 cycle with src = (0, 0, 1) | 2!·2² = 8 of 2²·2⁴ = 64; tgt = (1, 0, 0), other reading (0, 1, 0); readings agree for all src iff dst² = id | true | none |
| 0.5 (i), Checks | negative cost through each of the eight rules; a wire with \|Y\| = 2^E, q = −p | every rule with negative total has a negative premise or cost 0; fee ‖2p‖·E = 2E | true | none |
| 0.6, 0.8 Checks | k = 1, A = {0, 1}; k axes of E bits | 2·⌈log₂ 2⌉ = 2; Σ_i 2·E = 2kE | true | none |
| 0.7 Check | zero price (a dual-test price: the transaction law compares with a live, so nonempty, set); k = 0 | (edge) 0 ≤ 4k·h_F·M_F − k·L + η as L ≤ M_F; no tip at k = 0 | true | none |
| 0.9 Check | D = ∅, μ = 0 | mass 0, ask 1, ticket 2⁰·1 = 1, charge 0, Balance at mass 0 by 0.3(iv) | true | none |
| 1.1 (a)–(c), Checks | two valid calls padded to 3; sign −1, slot 0 disabled, slot 1 invalid, l = 1 | product 1 = 1; weight 0 but resized product 1, so the hypothesis of (c) is needed | true | none |
| 2.1 (b), (e), Check | \|Y\| = 1, 3; p = q | fee 0; 2·‖p − q‖; joint(p, p, Y) at distance 0 | true | none |
| 3.1 (b′) | the four conditions | exponents 10^9 > 5·10^8; 1.5·10^9 < 3·10^9; 10^5 + 5·10^8 < 10^9; 1 500 100 000 < 3·10^9 | true | none |
| 3.2 Check | r0 = 2, hop = 10 | −4, −10, aggregate 16 − 30 = −14 | true | none |
| 4.1, 4.2 Checks | I = [3]; p = {2}; squeeze_1 of two enabled valid calls | populations (2, 1) against (1, 2): none; π(2) = 0 and 2 permutations; weight 1 against 0 | true | C03 |
| 5.1 (a), (b), Checks | r = 16, A = 13; K = 0; \|I\| < 2^100 | log₂(e^14·2197) = 31.30; 2^(−480.7)·n³ ≤ 2^(−304.6)·n³; \|next\| ≤ (3/13)\|a\|; 13 ≥ 32/3 for peeling; ≥ 2·13 − 16 = 10 private edges at one vertex | true | none |
| 5.2 Check | R = ⌈log₂\|I\|⌉ + 1 | 2^R ≥ 2\|I\| > \|a\| | true | none |
| 6.1 | I = ∅; \|I\| ≥ 1 | (1 − 2^(−512))^(2^520\|I\|) ≤ e^(−256\|I\|); 4^\|I\|·e^(−256\|I\|) < 1 | true | none |
| 7.1 Check | w = 0; g ≥ 1 | w = 0 contradicts 2^(10^9)·g ≤ w; d ≥ 10^6·10^9 = 10^15 | true | none |
| 7.2 (b), (b⁺), Check | I = {0, 1}, x = z = {0}, t = 1, v = 0; K = ∅ | identity 1/2 > 1/4, transposition −1/2; bound 1 for (b); m′ − S′ identity; e^(−t) − 1 + t ≤ t²/2 | true | none |
| 7.3 Check | \|I\| = 1 | y = u, no mismatch | true | none |
| 7.4, 7.5 Checks | k = 0; D = 1 | 2t^k + (2k − 1)t^k = (2k + 1)t^k; 2^20·D ≥ 256(D − 1) + 1; 2 000 009 ≤ 10^15; 2^8·(1 + c) ≤ 2^9·c | true | none |
| 8.2 Checks | idle call | rail price k·2M′·capacity; total 1 or 0 | true | none |
| 9.2 (i)–(iv) | the algebra | payload + h·bill ≤ rate₁ + k·y; Σ_a m·C_K(a)·lot ≤ k·v + k·excess; 2v·margin = 2w; 12·w/P^95 ≤ w; 3w + 2w + 2w = 7w | true | none |
| 10.1 (written here) | the alternating chain; k = 1 frame with ρ = √2; k = 0 | catalyst = credit; probe = ρ_a; k·ρ_a ≤ k·L + η and 1 + k·L ≤ k·ρ_a + η give 1 ≤ 2η; η ≥ 0.414 and η ≥ 0.586 | true | none |
| 10.2 Check | factor = 8·(h + m·h_F)·D_M | both sides 16·k·M_F·(h + m·h_F)·D_M·b·w | true | none |
| 11.2, 12.1, 13.1 Checks | three savings; deal of (1, 1, 2, 5); n = 3 cycle | 2 bits and 16k; column sums 3 and 6, 12 ≤ 19; sort of dst is dst⁻¹, src sorted is (1, 0, 0) | true | none |
| 12.1 step 1 | the radix class at (src.d, dst.d, D_M, …) | D_M ≥ 2^(10^9) as M ≥ 10^18; s^104 ≥ 2^(10^9); 10^6·(10000M + 104)·S ≤ 2^S | hypotheses of 7.1 hold | none |
| 13.2 | i = 0, i = S; the last sum | 10000·M·S = 10000·dp; d = 2^S = s; ⌈log₂ S⌉ + E·s^320 ≤ E·s^400 | true | none |
| 14.1 (b), 14.2 | R0 ≥ Φ(D_M); k = 1 | 2^R0 > R0; (F_2) makes (d), (e) empty at k = 1; margin(M) ≤ 1/4 < 1/2 | true | none |
| ExpanderGraphsPartII §2.1 (unit) | r = 0; S = ∅; r = 2 with both edges at one vertex; two vertices on the same two right vertices | 0 ≤ 0; ∅ after one round; 1 + 1 = 2 = r·\|S\|; S′ = S at A = r/2 | true | none |
| ExpanderGraphsPartII §3.3 (unit) | n = K = 1, m = 16, r = 4, A = 2; m = n, A = r − 2 | 4e³ = 80.3 ≤ 85.3; bound 0.314, true failure 2^(−12); the product of the three counts is [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s; Σ 3^(−s) = 1/2 | true | none |
| ChernoffBoundsForBoundedSums §5.3 (unit) | population (1, 0), one draw, t = 1; ι = ∅; K = ∅; z_k = ∅ | cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331; mgf 1; v ≥ 0 when K ≠ ∅ | true | none |

**Supplier citations** (every section is new; each citation was opened on main or at the head of the open pull request that adds the roadmap).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main | yes | P-closeness, symmetry, monotonicity, the real case |
| 0.4 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes | yes | derivations on any set of situations; offset code; encodings; option code |
| 0.5 | ArithmeticTensorProductFormula §3.1 | yes | yes | views, join, products, pull-back, push-forward, atoms |
| 0.6 | ArithmeticTensorProductFormula §3.1 | yes | yes | atoms and products |
| 0.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats and (F_d) |
| 0.7 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual-test prices, d_p; the zero function satisfies the four laws |
| 0.8 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | (F_(k+1)) |
| 0.9 | ArithmeticTensorPricesPartII §8.4 | yes | yes | prices on a finite set of sites |
| 1.1 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 | yes | yes | composition, juxtaposition |
| 2.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | products and pull-backs of views |
| 3.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 | yes | yes | as 1.1 |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 2.1 | yes | yes | 2.1: every function of n bits has a circuit over B₂ |
| 5.1 | ExpanderGraphsPartII §§2.1, 3.3 | units of this package | yes | hypotheses cover r = 16, A = 13, K = sparse(I); C01 on the form of the citation |
| 5.2 | ExpanderGraphsPartII §2.1 | unit of this package | yes | clause (2), A = 13 ≥ 2·16/3 |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, main | yes | lower Poisson bound for a population in [0, 1] |
| 7.2 | ChernoffBoundsForBoundedSums §5.3 | unit of this package | yes | clause (2) at a = 0, b = 1; C01 |
| 7.4 | BooleanCircuitsAndBitArithmetic §§9.1, 9.2 | yes | yes | `Tuple.sort` of keys carried by records, and its circuits |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes | the box view |
| 8.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | (F_(k+1)) |
| 9.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | d_p a pseudometric of a price |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | a flat over ℚ on ℝ^(k+1) |
| 10.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | d_p |
| 10.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | (F_(k+1)) |
| 10.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d), the plane over ℚ, in the remark |
| 12.1 | BooleanCircuitsAndBitArithmetic §9.2 | yes | yes | stable sort by room |
| 13.1 | BooleanCircuitsAndBitArithmetic §9.2 | yes | yes | validity by sorting |
| 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | (F_(k+1)) |
| 14.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d) at ℚ, for the Check and the remark |
| ExpanderGraphsPartII §2.1 (unit) | its Layers 1 and 2 | yes, main | yes | multidigraphs; bipartite vertex expansion, with equal sides there |
| ExpanderGraphsPartII §3.3 (unit) | its §§2.1, 3.1 | yes | yes | the sample space of tuples |
| ChernoffBoundsForBoundedSums §5.3 (unit) | its §5.1 | yes, main | yes | the comparison for convex f |

**The supplier units.** Each belongs to its roadmap and layer; ExpanderGraphsPartII Layer 2 has no numbered unit, so `2.1` is its first id, and `3.3` and `5.3` are the next free ids of their layers; headings and labels follow the last unit of each layer. Each is stated at the supplier's generality (any r, m, K, real A; any interval [a, b] and real t), derives its statement from the sections and declarations its needs line names, cites no source, carries no record line and states no gap. The supplier's own notion of bipartite expansion requires equal sides (`isBipartite_n_r_vleft` asks for 2n vertices), so the new definitions on E : [n] × [r] → [m] do not restate it. Neither pinned library nor a roadmap on main or open states the unique-neighbour inequality, the unbalanced existence bound, or the sub-Gaussian bound without replacement (searched by object; Tau Ceti's PopulationSampling has total-variation and collision bounds only).

**Duplication.** No roadmap on main or open states permutation calls, colour pairing, radix reduction of calls, balance certificates or catalyst boxes (searched). What Mathlib and Tau Ceti have is cited, not restated (`Tuple.sort`, the block law of a permuted population).

Overlap check: read ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, NoPatchRuleByDiagonalizationPartV, ArithmeticTensorProductFormula (open), ArithmeticTensorPrices, ComparisonSortingAndSelection (main); the third list is empty; nothing shared. ArithmeticTensorProductFormulaPartVI owns its own markets, quotes and port frames, different objects under the same words (C04), and leaves scales and the wire-template markets to a later part; this roadmap states them in Layer 0 and is their first user in the merge order, so it is their owner here. The package of ArithmeticTensorProductFormulaPartIV on the board, later in the merge order, states the same objects: see the section for the human reviewers.

**Principles.** No route-specific shortcut (the hypothesis on flats enters only in Layers 8–10 and 14.2, and is said to have no instance); no re-planned roadmap; supply in one direction; no algorithm stated as a procedure (peeling, the greedy matching and the cyclic deal are stated as the maps they compute); no `sorry`'d data; no `set_option`; no machine path, pull-request number or process narrative in the files; `metadata.toml` is `math.CO` with `core = true`; `sources.toml` records the three works cited, with printed pages that I confirmed.

Filed text: 14 sections and the preamble compared; departures: none. The statements, constants, quantifier orders and statuses of the filed §§1–14 (board issue 40870) are carried in 1.1–14.2; filed §10(c) is 10.1. The notions the preamble cites from Parts IV and V, which stand after this roadmap in the merge order, are stated in Layer 0 with their planned homes; "Part III §2" is ArithmeticTensorProductFormulaPartIII §2.1 and "Part I §3(a)" is ArithmeticTensorProductFormula §3.1; the filed "G2 §§1–2" is BooleanCircuitsAndBitArithmetic §§1.3–1.5 and 2.1, and the stable sorting that the filing takes from Part IV §4 is cited from its owner, BooleanCircuitsAndBitArithmetic §§9.1–9.2, with Mathlib `Tuple.sort`; the three filed additions are the units ExpanderGraphsPartII §§2.1 and 3.3 and ChernoffBoundsForBoundedSums §5.3 (the filed clause (2) of the last is in its route and in the route of 7.2). Beyond the filed text: 7.2(b⁺), 14.2(e), 0.3(vii) and the Checks; each was verified above.

## Not verifiable

- That the library's declarations are free of `sorry` and of extra axioms: the library was read as text, not built. The statuses "proved in the collection's Lean development" (6.3, 7.5, 10.2, 14.2) rest on the terms pairAPI, radixAPI, speedAPI and boxAPI (Speed/Box.lean, from the pairing, stamp and frame classes), which I read as text.
- The outlines of 10.2(b) and 12.1 (status T2, outside the sample): I read Box/Market.lean, Assemble/Level.lean and Assemble.lean; the files of the steps (Box/Coeff, Transfer, Price, Bill, Machine; Assemble/CellProof, GridProof, Cut, Waste, Compile, Deal) were not compared line by line.
- ATG Theorem 12.1, Lemma 13.1 and Lemma 14.1: pages confirmed (55, 57, 65, 66); the comparison paragraphs of 10.2 and 12.1 were not checked beyond the statements' headings.

Automatic checks set aside as false positives: the three cross-roadmap citations reported as found nowhere, ExpanderGraphsPartII §§2.1 and 3.3 and ChernoffBoundsForBoundedSums §5.3, are the units this package adds.

## Source issues

- none

## For the human reviewers

- Ownership. The package of ArithmeticTensorProductFormulaPartIV on the board (accepted; later in the merge order) states scales, closeness, balance, calls, paid functions, workers and Speed in its Layers 1–8 and lists this roadmap as a consumer; this README states them in Layer 0. One of the two must cite the other.
- Licence. `sources.toml` records the three sources as Apache-2.0 in the authors' repository (openai/math, commit 25d68c0); I did not open the licence file. Layer 0 restates the library's definitions field by field in prose, keeping eight predicate names (Near, Balance, Paid, Side, Twin, Contract, Boxed, Speed).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a44ecbb4dc3a063def707bfd655d1ac2eadbbfe3", "job": "REV-PKG-ArithmeticTensorProductFormulaPartVIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
