<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42399#issuecomment-7964600398 -->
Review (claude) of 739bb55

Verdict: accepted

**Source independence:** 22 passages compared with 3 sources (the definitions and statements of the fifteen sampled targets and of 0.7 against the library's declarations and docstrings; the comparison paragraphs of 4.2, 7.5 and 14.2 and the remark of 0.9 against ATG, and those of 4.2 and 7.5 against the second manuscript), none copied; the longest common run is 7 words, inside the restatement of a lemma's hypotheses in 7.5 (ATG line 2533), where the wording is forced by the statement; largest share OAI26lib, 37 of the 50 locators I counted (11 are ATG's, 2 the second manuscript's); contents compared with the file list of the library's Flats folder: independent (Layer 0 draws on twelve files at the top of the folder, Layers 1, 3 and 4 take files from three subfolders each, RadixSpec.lean and Common.lean are split across layers, and the order of Layers 4–7, 8–10 and 11–14 is forced by the *Needs:* lines of 6.2, 7.4, 10.2, 12.1 and 14.1).

**Research link:** the speed class is the counterpart of the acceleration theorem (Theorem 9.1) in the induction on the dimension of a flat of OpenAI, "Arithmetic tensor geometry" (2026), Section 9, which the collection's formal proofs use towards statements on L-functions of elliptic curves; rests on the README's Summary and on ATG Section 9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection's library (openai/math at 25d68c0, files opened), which no refereed source backs. Field: mathematics (circuits, prices of tensors). Authors: OpenAI, no match with the pull request's author. Fit: one input of Part IX's induction, built on three open roadmaps.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. Both findings of the first round are repaired: (F_d) is now the statement of ArithmeticTensorProductFormulaPartIII §2.1 and closeness is the P-closeness of ArithmeticTensorPrices §3.1, each on the *Needs:* lines of every section that uses it, and both citations resolve at the suppliers as they are now. I found no new finding: the fifteen sampled targets agree with the library text at their locators, constants included, every statement and Check I recomputed holds, and the dependency and section checks pass. There are three small corrections and two format notes, none blocking.

## Repairs of the first round

- **F01 (P2), (F_d) written out in 0.7: repaired.** 0.7 now opens "(F_d) is the statement of ArithmeticTensorProductFormulaPartIII §2.1 that there is a flat over ℚ on ℝ^d: some dual-test price over ℚ on ℝ^d (ArithmeticTensorPricesPartII §8.4) has the Euclidean distance as its wire pseudometric." The *Needs:* lines of 0.7, 0.8, 8.2, 10.1, 10.2 and 14.2 and their Dependencies sentences cite it, the contracts have `### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII`, and the Scope lists flats under "Left to other roadmaps". The plan no longer has an entry for the flat statement and names the supplier. At its open head, §2.1 of that roadmap defines a flat over a field on a metric space of sites as a dual-test price whose wire pseudometric is the distance, (F_E), and (F_d) as (F_E) for E = ℝ^d; its consumers list names this roadmap.
- **F02 (P2), closeness defined again in 0.2: repaired.** 0.2 now reads "x is *z-close* to y … if x and y are P-close at P = z in the sense of ArithmeticTensorPrices §3.1; by the real case there, this holds if and only if some integer d has |x − y − 2^z·d| ≤ 2^(−z)", rule (i) cites symmetry and monotonicity "(both ArithmeticTensorPrices §3.1)", and the *Needs:* line, the Dependencies sentence, the contracts and the Scope cite that section. On main, §3.1 states the definition, symmetry, P′ ≤ P, the sum of two pairs at P − 1 and the real case g ∈ ℤ, which is all that 0.2 takes from it.
- **C01–C05, N01–N03: applied.** The second manuscript is cited under its manifest key OAI26 throughout; 7.4 no longer says a file was not read and lists Frame in its locator; Parts IV, V, VI, VII and IX are described as planned (the bullet "The planned parts" and "planned home" in every section of Layer 0); the three supplier units carry no status line, use their suppliers' own ids, and the Chernoff unit numbers its clauses (1), (2) with the Tau Ceti declaration in the route of (2); 9.2 lists §§3.1 and 3.2; the clause-label bullet and the Check on the direction of dst read as proposed; the narrating phrases are gone.

The repaired pattern, a notion that a citable roadmap states written out again without a supply edge, was looked for in the rest of the design by object (permutation calls, balance certificates, certificates of an upper price, scales and largeness, stamps and markets, frames, workers, unique neighbours, radix reduction, sampling without replacement) over main and the open pull requests: no other instance (see the overlap check).

## C01 — The fourth headline of the Summary is called "the speed class" but states the form in every positive dimension

A reader who takes the name from the Summary and then reads 0.8 finds two statements under one name. The Summary's fourth headline (line 11) is headed "The speed class" and states "for k ≥ 1 …", which is 14.2(e). The speed class is defined in 0.8 (line 236) and proved in 14.2(c) for k ≥ 2, as the library's class has it (Goal.lean, SpeedAPI: `2 ≤ k`), and the filed text names the k ≥ 2 statement. Both statements are true and both are targets, so nothing is wrong in the layers; the heading alone misnames. Either head the item "The speed class, in every positive dimension" and add that the class itself is the case k ≥ 2, or state k ≥ 2 there and mention 14.2(e) in a clause.

## C02 — Three Checks use a section that the *Needs:* line of their target does not list

The Check of 0.6 (line 201) prices the return rail "by 0.5", and 0.6 lists §§0.1 and 0.4; the first Check of 8.2 (line 709) pays each axis by 2.1(e), and 8.2 does not list 2.1; the Check and the closing remark of 14.2 (lines 982 and 996) use the plane, ArithmeticTensorPricesPartII §8.4(d), which the *Needs:* line of 14.2 reaches only through 0.7 and 10.2. None creates a cycle (each cited section is earlier). Add the three items to those lines and to the Dependencies sentences, marked as used by the Check only where that is the case. This is the pattern of the first round's C05, which was repaired for 9.2 alone.

## C03 — The first headline of the Summary drops the hypothesis on the payload set

The Summary's colour-pairing item (line 8) prices the transport of payloads x : I → α by a formula in width α without saying what α is. In 4.1(ii) the bound is asserted "for every encoded payload set α with finitely many pins" (library: `[Bus α] [Finite (Pin α)]` in PairAPI); for a set with infinitely many pins the width is 0 by the convention of 0.4 and the class asserts nothing. Add "encoded, with finitely many pins" after α in the Summary.

## N01 — Three citations of ArithmeticTensorProductFormula outside the *Needs:* lines lack the section sign

"ArithmeticTensorProductFormula 3.1", "2.2" and "3.2" in the Conventions (lines 30 and 33) and in 0.5 (line 155) would read as the other citations do with "§" before the number.

## N02 — "filed with this one" is a process word

In the bullet "The planned parts" (line 36), "parts of the family filed with this one" could read "the other parts planned for the family".

## Supplier citations

Resolved now: on main, or at the open head the section check names.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main | yes | definition with a Gaussian integer g; symmetric; P′ ≤ P; sum of two pairs at P − 1 for P ≥ 1; real case g ∈ ℤ |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head | yes | flat over K₀ on a metric space of sites; (F_E); (F_d) = (F_E) at E = ℝ^d; (i) pull-back along distance-preserving maps; its remark gives (F_2) from the plane |
| 0.5, 0.6, 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, open head (moved since round 1; read again) | yes | a view of a set, finite or not, on a set of points: one equivalence relation per point, nontrivial at finitely many; join, product, push-forward, pull-back, atoms; its consumers list names this roadmap |
| 0.7, 0.9, 9.2, 10.1, 10.2 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | dual-test prices on any set S over a field K (p ≥ 0, p(0) = 0, additive on ⊗, monotone under restriction, transaction law); d_p(a, b) = p(E_ab(2)); (a) laws; (d) the plane in characteristic 0 |
| 0.4 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes, open head | yes | derivations from signals on any set Σ, with the remark that the library's Gates is the case B₂; offset code z ↦ z + m on ⌈log₂(2m + 1)⌉ bits; encodings and tests; option code (flag, payload), ⊥ ↦ (0, 0^w) |
| 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 | yes, open head | yes | s_f + s_g gates under composition, s + s′ under juxtaposition |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes, open head | yes | every f on n bits has a circuit over B₂ |
| 7.4, 12.1, 13.1 | BooleanCircuitsAndBitArithmetic §§9.1, 9.2 | yes, open head | yes | σ = `Tuple.sort` of the keys, records carried; the circuit bound |
| 5.1, 5.2 | ExpanderGraphsPartII Layer 2, with the planned unit | layer on main; unit planned | yes, as written in the contracts | Layer 2 has no numbered unit and its README names no §2.1: the id is free |
| 5.1 | ExpanderGraphsPartII Layer 3, with the planned unit | layer on main; unit planned | yes, as written | Layer 3 ends with 3.2; 3.3 is free and unnamed; §3.1 has K = n/(e³r⁴), A = r − 2, probability 2/3, as the unit's Check says |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, main | yes | upper and lower Poisson moment bounds of the sample sum without replacement, populations in [0, 1], parameter the mean |
| 7.2 | ChernoffBoundsForBoundedSums Layer 5, with the planned unit | layer on main; unit planned | yes, as written | Layer 5 ends with 5.2; 5.3 is free and unnamed; §5.1 is the comparison for convex f on a real vector space, with an embedding ι ↪ κ |

Library names opened at the pins: `Nat.le_pow_clog`, `Nat.clog` (Mathlib/Data/Nat/Log.lean); `Real.one_sub_le_exp_neg` (Mathlib/Analysis/Complex/Exponential.lean); `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Mathlib/Probability/Moments/SubGaussian.lean); `ProbabilityTheory.iIndepFun.mgf_sum` (Mathlib/Probability/Moments/Basic.lean); `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort` (Mathlib/Data/Fin/Tuple/Sort.lean); `Nat.choose_le_pow_div` (Mathlib/Data/Nat/Choose/Bounds.lean); `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (TauCeti/Probability/Exchangeability/PermutedPopulation.lean); `TauCeti.Probability.sampleWithoutReplacement` (TauCeti/Probability/PopulationSampling/Finite.lean). The pinned Tau Ceti has no declaration on unique neighbours of a vertex set, on permutation calls or on P-closeness.

Dependency check, on the README as submitted:

```text
candidate: ArithmeticTensorProductFormulaPartVIII is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 81 roadmaps, 303 edges, 0 problem(s)
```

Section check, on the README as submitted:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartIV (open), ArithmeticTensorPrices, ComparisonSortingAndSelection, ApproximationGuarantees (main); the third list is empty. ArithmeticTensorProductFormulaPartII (measures, crude prices, devices, widths on a flat), ComparisonSortingAndSelection (comparison trees and comparator networks) and ApproximationGuarantees (covers, cuts, tours, schedules) own nothing this roadmap states. Shared objects: flats and (F_d), owner ArithmeticTensorProductFormulaPartIII, cited; P-closeness, owner ArithmeticTensorPrices, cited; views, owner ArithmeticTensorProductFormula, cited; dual-test prices, owner ArithmeticTensorPricesPartII, cited; derivations, encodings and stable sorting, owner BooleanCircuitsAndBitArithmetic, cited by this roadmap and by NoPatchRuleByDiagonalizationPartIV alike. The scales of NoPatchRuleByDiagonalization (T, f, B(i), N) are another object than the scales of 0.1. A search of main and of the open heads finds no statement of permutation calls, balance certificates, certificates of an upper price, catalyst boxes, a unique-neighbour inequality for vertex sets, or a sub-Gaussian bound for sampling without replacement; the one mention of unique-neighbour codes in an open roadmap on expander walks is a remark on what spectral bounds cannot certify, not a statement. No open pull request changes this roadmap or drops an id it cites.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.2 definition through ArithmeticTensorPrices §3.1 (changed) | rationals x, y, so x − y real; z = 0, x − y = 1/2; z = 1, x − y = 1 | real parts: g = a + bi gives \|x − y − 2^z·a\| ≤ \|e\| ≤ 2^(−z), so an integer d = a; z = 0: d = 0, error 1/2 ≤ 1; z = 1: errors 1 (d = 0) and 1 (d = 1) against 1/2 | the two forms agree; 0 and 1 are 0-close and not 1-close | none |
| 0.2 (i)–(vii) against Near.lean | (iii) i = −3, z = 5, z′ = 2; (v) m = n = 2, r = 1; (vi) m = 2, n = 1, i = ±3, a = 3 | 2^(−3)·2^5·d = 4d ∈ 2^2·ℤ, error 2^(3−5) = 1/4 ≤ 1/4; 2^(−2) + 2^(−2) = 2^(−1); 24 ∈ 2ℤ and 3/8 ≤ 1/2 | holds; rules small, divisible, refl, symm, add_right, cert, mono, mul_coeff, shift, sum, trans, far match | none |
| 0.2 Checks | z = 0, x − y = 0.7; z = 2: 0, 1/4, 1/2 | \|0.7 − 1\| = 0.3 ≤ 1; errors 1/4, 1/4; 0 against 1/2: 1/2 > 1/4 (d = 0), 7/2 (d = ±1) | holds | none |
| 0.3 (i), (vii), Check | f = 1, lo = 5, hi = 0, L = 1 | low clause at t(l) = 2^(c+l): 2^(c+5) ≤ 2^(c+m), so m ≥ 5; cut at m = 5 forces z = 0, b = 4: 1 ≈_0 0 (d = 1), and \|1 − 2d\| ≥ 1 > 1/2 at z = 1; (vii): sup of the low test is 2^c·Σ_l 2^(L·l)·\|F_l\| | holds | none |
| 0.7 with (F_d) cited (changed); 10.1 | zero price; k = 0; k = 1, L = M_F = 1, diodes at ±e_0 | zero price: (edge) 0 ≤ 4k·h_F·M_F − k·L + η; k = 0: no tip, (edge) fails on a one-point S; flat: catalyst = 2k·M_F = credit, probe = (‖μ(δ_a)‖² + 1)^(1/2) = √2, (chain) k·ρ ≤ k·L + η gives η ≥ 0.414, (edge) 1 + k·L ≤ k·ρ + η gives η ≥ 0.586; in general 1 ≤ 2η | holds | none |
| 0.9 against StampSpec.lean; Check | D empty, μ = 0 | Market: \|S\| ≥ 2, cost ≥ 0, connected on positive costs, ε > 0; Quote: z ≥ 0 and Σ ω·d ≤ z + μ·y; hardware B·(1 + w + b)·(1 + ⌈log₂(w + b)⌉)^100; price: charge ≤ z + ε·mass + N·(lo + hi) + B; class ∃N > 0 ∀D, L, H > 0 ∃B > 0. Empty request: mass 0, ticket 2^0·1 = 1 = ask, charge 0 ≤ z + B, mass-0 balance by 0.3(iv) | agrees | none |
| 1.1 (b), (c) against Run.lean and Finish.lean | list over [2], sign −1, slot 0 disabled, slot 1 invalid | weight −1·1·0 = 0, visits 1; resize_1 keeps slot 0: product 1 ≠ 0; combine_gates 2^32·(1 + \|I\|); prod_resize assumes the slots of index ≥ l disabled | holds; hypothesis of (c) needed | none |
| 2.1 against Hide.lean | \|Y\| = 1, 3; direction of (c) | fees 0 and 2·‖p − q‖; in via, the hypothesis reads "U-equivalent implies equivalent under W pulled back", that is U sees at least what the pull-back sees, as (c) says; atom hides at 0; paidEq at dist p q·⌈log₂\|Y\|⌉ | agrees | none |
| 3.1 (b′) | z + m = 0 and ≥ 1 | four conditions: L1 ≥ 2·r0^(5·10^8); r0^(1.5·10^9) < r0^(3·10^9); r^(10^5)·r0^(5·10^8) < r^(10^9); exponent 10^9 + 10^5 + 5·10^8 = 1 500 100 000 < 3·10^9 | holds | none |
| 4.1 against RadixSpec.lean | a = (0, 0, 1), b = (1, 0, 0); a = (1, 1, 0) | pairCost = 2^(10^6)·(1 + \|C\|)^8·(1 + \|I\|)·(1 + width C + width α + ⌈log₂\|I\|⌉); π(2) = 0 forced, π(0), π(1) ∈ {1, 2}: two permutations; populations 2 ≠ 1: none | agrees | C03 (Summary only) |
| 4.2 against Compact.lean and Finish.lean | I = [3], p = {2}; sign 1 with two enabled valid calls, k = 1 | pop_gates 4096·\|I\|·(1 + ⌈log₂\|I\|⌉); compactCost 2^1000100·(1 + \|I\|)·(1 + width α + ⌈log₂\|I\|⌉); compact is matchColor of p against "position < \|p\|", then the enumeration: compact_p(2) = 0; squeeze_1: visits 2 > 1, sign 0, weight 0 ≠ 1 | agrees | none |
| 5.1 (a), (b) against Expand.lean, Peel.lean | r = 16, A = 13; \|I\| < 2^100; 2^100 ≤ \|I\| < 2^256 | e^14·2197 = 2.64·10^9 = 2^31.30; left ≤ 2^(−480.7)·n³, right ≥ 2^(−304.6)·n³; (r − A)/A = 3/13, so 2·\|next\| ≤ (6/13)·\|a\|; A = 13 ≥ 32/3; children = 0: no nonempty J; sparse = 0: only a = ∅ | holds | none |
| ExpanderGraphsPartII planned §2.1 | r = 2, A = 1, one vertex with both edges at y; two vertices on the same two right vertices | \|N(S)\| + \|N(S′)\| = 1 + 1 = 2 = r·\|S\|; expansion 1 up to size 2 (2 ≥ 1, 2 ≥ 2), every right vertex has two edges, S′ = S | (1) attained; A ≥ 2r/3 needed in (2) | none |
| ExpanderGraphsPartII planned §3.3 | n = K = 1, m = 16, r = 4, A = 2; the general term | e³·4 = 80.34 ≤ 256/3 = 85.33; [e·n/s·e^A·(m/(As))^A·(As/m)^r]^s = [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s ≤ 3^(−s), sum 1/2; true failure 16/16^4 = 2^(−12); at A = r − 2 the hypothesis is K ≤ n/(3e^(r−1)·(r − 2)²) | holds | none |
| 5.2 against Peel.lean (peel), Fabric.lean | \|a\| = 1 with sparse ≥ 1 | toll ≤ 2^100·\|I\|, gates 2^100·\|I\|·(1 + ⌈log₂\|I\|⌉), Matches a ran; 16 edges on ≥ 13 images: u + 2(13 − u) ≤ 16 gives u ≥ 10 private edges; 2^R ≥ 2\|I\| | agrees | none |
| 6.1, 6.2 against Greedy.lean, Pair.lean | counting; \|a\| ≠ \|b\| | (1 − 2^(−512))^(2^520·\|I\|) ≤ e^(−256·\|I\|) against 4^\|I\| = e^(1.386·\|I\|); greedy 2^600·\|I\| twice; pair 2^1000·\|I\| and 2^1000·\|I\|·(1 + ⌈log₂\|I\|⌉); Almost: equal unmatched counts, at most sparse | agrees | none |
| 7.1, 7.5 against RadixSpec.lean, Proof.lean | D = 1 and general | w ≥ 2^(10^9), d ≥ 10^6·10^9 = 10^15; N_D = 2^20·D·t^k ≥ (256(D − 1) + 1)·t^k; realise 256·(1 + cost_k); 2·10^6·(1 + 128(D − 1)) + 9 = 2 000 009 at D = 1, slope 2.56·10^8 < 10^15 | agrees | none |
| 7.2 (b), (b⁺); ChernoffBoundsForBoundedSums planned §5.3 | I = {0, 1}, x = z = {0}, t = 1, v = 0; population (1, 0), one draw; K empty | identity 1/2 > 1/4, transposition −1/2; with the bound of (b), 1: both; e^(−1) − 1 + 1 = 0.368 ≤ 0.5; cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331; K empty: every σ | holds | none |
| 7.4 | k = 0, 1 | one call; 2t + t·1 = 3t = (2·1 + 1)·t; in general 2t^k + (2k − 1)·t^k | holds | none |
| 9.2 (i)–(iv) | algebra | payload + h·bill ≤ 2h_F·credit − k·L + k·y + margin + (h − h_F)·2·credit = rate₁ + k·y; Σ_a C(a)·lot ≤ (k/m)·(v + excess) and v ≤ v + excess give (v + excess)·rate₂; v·margin = w twice; excess·rate₂ ≤ 2P·(w/P^100)·6P⁴ = 12·w/P^95; 3w + 2w + 2w = 7w | holds | none |
| 10.2 placement | factor = 8(h + m·h_F)·D_M | 16·k·M_F·(h + m·h_F)·D_M·b·w on both sides | holds | none |
| 11.1, 11.2 against Level.lean, Representation.lean, Advance.lean | three savings | mass volume·r0^(10^7), cost volume·s^32, cap r0^(10^8)·U, bits T^100·G, knob t·bits, admin T^1000·G; Q = factor·2^20·src.G; savingBits E·s^320, savingGap E/r^80; src.w = D_M·dst.w so v = 4·D_M·w; ⌈log₂ 3⌉ = 2 bits and 16k of gap | agrees | none |
| 13.1 against Start.lean, Solve.lean, End.lean | dst a 3-cycle, src = (0, 0, 1); dst = (0, 0, 2) | sort gives dst⁻¹ = (2, 0, 1), dst sorted is (0, 1, 2), src sorted is (1, 0, 0), the valid target of 0.4; (0, 0, 2) sorts to itself; calls ≈ G/s^108 ≥ s^32 | agrees | none |
| 13.2 | i = 0, i = S | S + S·(10000M − 1) = 10000·dp, so d = h; d = 2^S = s; G from s^140 to s^240 | holds | none |
| 14.1, 14.2 against Assemble.lean, Goal.lean | k = 1; k ≥ 2 | large: R0 ≥ Φ(D_M) gives r0 = 2^R0 > R0; speedAPI combines large and the box class; SpeedAPI has 2 ≤ k; (e) at k = 1 has a false hypothesis by the plane | agrees | C01, C02 |

## Verified sound

- Sources, the seeded sample: 0.2 (Near.lean), 0.9 (StampSpec.lean), 1.1 (Speed/Run.lean, Speed/Assemble/Finish.lean), 2.1 (Speed/Hide.lean), 4.1 (Speed/RadixSpec.lean), 4.2 (Speed/Compact.lean, Speed/Assemble/Finish.lean), 5.1 (Speed/Radix/Expand.lean, Peel.lean), 5.2 (Speed/Radix/Peel.lean, Fabric.lean), 6.2 (Speed/Radix/Greedy.lean, Pair.lean), 7.1 (Speed/RadixSpec.lean), 7.5 (Speed/Radix/Proof.lean), 11.1 (Speed/Assemble/Level.lean, Representation.lean), 11.2 (Speed/Assemble/Level.lean, Advance.lean), 13.1 (Speed/Assemble/Start.lean, Solve.lean, End.lean), 14.2 (Speed/Assemble.lean, Goal.lean): 15 of 15 agree with the README, hypotheses and constants included. Beyond the sample I read Euc/Frame.lean (0.7, the passage the repair changed) and Speed/Common.lean (8.1): both agree.
- Manuscript locators of the sampled targets, by printed page: ATG Lemma 5.10 and Corollary 5.11 (p. 17), Section 9 (p. 34), Theorem 9.1 (p. 35), Lemmas 10.2 and 10.3 (p. 50), the sorting step in the proof of Lemma 13.1 (p. 64); OAI26 Lemma 10.2 (p. 47), Lemma 14.2 (p. 71). All where the README puts them, and each supports the sentence that cites it.
- No locator is flagged as unverified by the author in this round.
- Elaboration: not available: this lane does not elaborate, and a design has no `Suggested.lean`. The README backticks no name of its own; the three leads on citations found nowhere are the three planned supplier units (below).
- Headline theorems (Summary): colour pairing (4.1 with 6.3(d)), exact radix reduction (7.1 with 7.5(e)), speed at a scale (14.1(a)), speed in every positive dimension (14.2(e); the speed class is 14.2(c)). Each is stated in its layer; C01 and C03 concern the Summary's wording of two of them.
- Downstream use: the speed class 14.2(c) and its form 14.2(e), taken from the consumers (the induction step planned for Part IX) and the filed text, 9 clauses: k ≥ 2 or k ≥ 1 → parameter; the stamp class → 0.9; the orientation class → 0.7; failure of (F_(k+1)) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → 0.1; partitions and taggable workers → 0.6 with 0.4; fast forms → 0.8; closeness at r^5·E → 0.2 over ArithmeticTensorPrices §3.1; the paid remainder on the socket view → 0.5, 0.6 and ArithmeticTensorProductFormula §3.1.
- Downstream use: colour pairing 6.3(d), 4 clauses: finite I and encoded C with finitely many pins → 0.4; equal populations → 4.1(i); the two transports with c_pair gates → 4.1(ii), Gates of 0.4 over BooleanCircuitsAndBitArithmetic §1.5; the proof → 6.2.
- Downstream use: exact radix reduction 7.5(e), 4 clauses: calls and eval → 0.4; guess spaces → Conventions; the size hypotheses → 7.1; the identity → 7.4.
- Completeness: 38 sections, each with a *Needs:* line, a locator line and a status; every layer ends with Examples and Dependencies; the Checks of Layers 0–14 and of the three planned units were recomputed and are true, and each tells its object from a named wrong variant.
- Principles: no copied passage, no procedure stated as an algorithm, no sorry'd data or option (there is no Lean file), supply downward only; the layers are organised by the mathematics (calculus of calls; pairing and radix; boxes; the advance), not by a source's sections.
- The plan agrees with the README: 15 layers, 38 targets, the seven suppliers of the contracts, and one record for each planned supplier unit and each section of Layer 0.

Source independence: 22 passages compared with 3 sources (the definitions and statements of the fifteen sampled targets and of 0.7 against the library's declarations and docstrings; the comparison paragraphs of 4.2, 7.5 and 14.2 and the remark of 0.9 against ATG, and those of 4.2 and 7.5 against the second manuscript), none copied; the longest common run is 7 words, inside the restatement of a lemma's hypotheses in 7.5 (ATG line 2533), where the wording is forced by the statement; largest share OAI26lib, 37 of the 50 locators I counted (11 are ATG's, 2 the second manuscript's); contents compared with the file list of the library's Flats folder: independent (Layer 0 draws on twelve files at the top of the folder, Layers 1, 3 and 4 take files from three subfolders each, RadixSpec.lean and Common.lean are split across layers, and the order of Layers 4–7, 8–10 and 11–14 is forced by the *Needs:* lines of 6.2, 7.4, 10.2, 12.1 and 14.1).

Research link: the speed class is the counterpart of the acceleration theorem (Theorem 9.1) in the induction on the dimension of a flat of OpenAI, "Arithmetic tensor geometry" (2026), Section 9, which the collection's formal proofs use towards statements on L-functions of elliptic curves; rests on the README's Summary and on ATG Section 9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection's library (openai/math at 25d68c0, files opened), which no refereed source backs. Field: mathematics (circuits, prices of tensors). Authors: OpenAI, no match with the pull request's author. Fit: one input of Part IX's induction, built on three open roadmaps.

Filed text: 14 sections and the preamble compared; departures: none. The citation "Part III §2" of the preamble and of filed §§8 and 10 (board issue 40870) is carried as ArithmeticTensorProductFormulaPartIII §2.1. The notions the preamble cites from Parts IV and V, which are not roadmaps yet and stand after this one, are stated in Layer 0 as the rule on later suppliers requires, each with its planned home; the closeness among them is carried as the citation of ArithmeticTensorPrices §3.1, the same relation on rationals. Beyond the filed text and true: 7.2(b⁺), 14.2(e), the Checks, and the clause numbering of the Chernoff unit.

## Not verifiable

- What Parts IV, V, VI, VII and IX will state as roadmaps: they have no roadmap text on main or in an open pull request, so the sentences of the README on what each is planned to state were compared with the filed text's list of subjects only.
- Library files cited outside the sample and not opened in either round: Speed/Bank.lean, Speed/Twin.lean, Speed/Radix/{Coin, Mixer, Local, Repair}.lean, Speed/Assemble/{Aggregate, Contract, Tickets, Paths, Lengths, GridView}.lean and the files of Speed/Box other than Market, Orders and Quote. For the sections that rest on them I rely on the first round's rows, which carry computed values. Nothing in the library was built, as the Conventions say.
- Automatic checks set aside as false positives: the three citations reported as found nowhere (ExpanderGraphsPartII §2.1 and §3.3, ChernoffBoundsForBoundedSums §5.3) are the units this roadmap plans to add; the ids are free in the suppliers on main and no sentence there names them.

## Source issues

- none

## For the human reviewers

- Layer 0 states scales, closeness rules, balance certificates, calls, paid functions, workers, Speed, frames and stamps, with "planned home" in Parts IV and V (Scope, line 1015). Which part owns them once Part IV is designed is a decision for the family; the README states that later parts cite Layer 0.
- By the Conventions (line 35), the box theorem and the speed class have no instance once the planned Part IX is complete: they are steps of an argument by contradiction, and vacuous at k = 1 by the plane.
- Statements of status T2 rest on a library cited as text at one commit; the Conventions (line 23) say a citation does not vouch for the absence of `sorry` or of extra axioms beneath a declaration.
- 10.1, 7.2(b⁺), 14.2(e) and the three units planned for ExpanderGraphsPartII and ChernoffBoundsForBoundedSums are in neither Lean development and cite no refereed source; their proofs are written out in the README and were recomputed here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "739bb55738a097f4586e4b072d95e8c62c64e96a", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartVIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
