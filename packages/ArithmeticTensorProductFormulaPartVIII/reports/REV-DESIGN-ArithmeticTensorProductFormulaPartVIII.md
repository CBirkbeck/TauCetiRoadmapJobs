<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42399#issuecomment-7949111128 -->
Review (claude) of b64d8aa

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources (the comparisons of 0.1, 4.2, 7.5, 10.2, 12.1 and 14.2 with ATG and the second manuscript; the definitions of 0.7, 0.8, 0.9, 4.1, 7.1, 8.2, 11.1 against the library's docstrings), none shared, longest common run 6 words inside a restated lemma; largest share OAI26lib, 38 of 50 locators (10 are ATG's and 2 the second manuscript's); contents compared with the module list of the library's Flats folder: independent (layers draw on several files each and files are split across layers; the order of Layers 4–7, 8–10 and 11–14 is forced by their dependency lines).

**Research link:** the speed class is the counterpart of the acceleration theorem (Theorem 9.1) in the induction on the dimension of a flat of OpenAI, "Arithmetic tensor geometry" (2026), Section 9, which the collection's formal proofs use towards statements on L-functions of elliptic curves; rests on the README's Summary and on ATG Section 9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection's library (openai/math at 25d68c0, files opened), which no refereed source backs. Field: mathematics (circuits, prices of tensors). Authors: OpenAI, no match with the pull request's author. Fit: one input of Part IX's induction, built on three open roadmaps.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 0.7 writes out (F_d) and uses it throughout, while ArithmeticTensorProductFormulaPartIII §2.1 states it and is citable; the dependency is named only in prose

   An implementer who schedules from the *Needs:* lines sees no edge from this roadmap to the roadmap that owns flats, and the library would get the predicate twice. Section 0.7 (line 204) says that (F_d) has its home in "ArithmeticTensorProductFormulaPartIII, Layer 2" and is "written out here from that definition"; its *Needs:* line (line 220) lists only ArithmeticTensorPricesPartII §8.4 and Mathlib, and the Scope paragraph (line 1014) repeats that 0.7 writes the statement out. ArithmeticTensorProductFormulaPartIII is now an open pull request that adds a new roadmap folder, and it stands before this roadmap in the merge order. At its head, §2.1 "Flats and their pull-backs" defines a flat over a field on a metric space of sites and (F_d) as the case E = ℝ^d over ℚ, exactly the statement of 0.7, and its list of consumers names this roadmap as a user of its Layer 2. The filed text (board issue 40870, "Owned elsewhere and not restated") cites "Part III §2: flats and (F_d)" as a citation, so this is also a departure from it. The statements that depend on it are the orientation class (0.7), the speed class (0.8), the box class (8.2), 10.1, 10.2 and 14.2.

   The smallest change: in 0.7 say that (F_d) is the statement of ArithmeticTensorProductFormulaPartIII §2.1 (a one-clause reminder of its content may stay), add `ArithmeticTensorProductFormulaPartIII §2.1` to the *Needs:* line of 0.7 and to the Dependencies sentence for 0.7 (line 277), add a subsection `### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII` to the supplier contracts, adjust the Scope sentence, and remove from the plan the entry that makes 0.7 the supplier of the flat statement. I tested the citation on a copy of the README with exactly that *Needs:* line: the section check reads Part III at its open head and reports 0 findings, and the dependency check reports 0 problems (no UPWARD or CYCLE line).

2. **F02** (P2) The closeness of 0.2 is the P-closeness of ArithmeticTensorPrices §3.1 restricted to rationals; 0.2 defines it again and re-proves two of its rules without citing that section

   Two definitions of one relation, with no supply edge between them, invite a second carrier in the library beside the one a roadmap on main already owns. ArithmeticTensorPrices §3.1 (on main) defines: x and y are P-close if x − y = 2^P·g + e with g a Gaussian integer and |e| ≤ 2^(−P), and proves that for real x, y one may take g ∈ ℤ and e real, that the relation is symmetric and that P-close implies P′-close for P′ ≤ P. For rationals x, y that is word for word the relation Near_z of 0.2 (line 77: some integer d with |x − y − 2^z·d| ≤ 2^(−z)); I checked it on the instance of 0.2's own Check (0 and 2^(1−z) at z ≥ 1: both definitions reject it, d = 0 leaving 2^(1−z) > 2^(−z) and d ≠ 0 at least 2^z − 2^(1−z) ≥ 1) and on ArithmeticTensorPrices' own Check (2^P + 2^(−P) is P-close to 0 under both, with d = 1). The README knows this: 0.2 says "this is the P-closeness of ArithmeticTensorPrices §3.1 at P = z", and the Scope paragraph (line 1030) lists it under "Already in the library, and cited". But the *Needs:* line of 0.2 (line 92) names only Mathlib, 0.2 states the definition as its own, and rule (i) proves symmetry and monotonicity again.

   The smallest change: define Near_z(x, y), for rationals, as P-closeness of ArithmeticTensorPrices §3.1 at P = z (with the integral multiple its real case gives), cite symmetry and monotonicity from there in (i), add `ArithmeticTensorPrices §3.1` to the *Needs:* line and the Dependencies sentence of 0.2, and add it to the supplier contracts. Reflexivity, the shift, coefficient, sum over a finite set, transitivity and far-exponent rules, which that section does not state, stay as this roadmap's. I tested this citation on the same copy as R01: both checks pass.

**Summary.** The design is mathematically sound as far as I could compute and read: every statement, Check and constant I recomputed holds, and the fifteen sampled targets agree with the library text at their locators. Changes are needed for two findings of the same kind, both in Layer 0: the statement (F_d) of 0.7 and the closeness relation of 0.2 are written out again although a citable roadmap already states each (ArithmeticTensorProductFormulaPartIII §2.1, now an open pull request; ArithmeticTensorPrices §3.1, on main), and neither is on a *Needs:* line. There are also five small corrections and three format notes, none blocking.

## C01 — The README cites the second manuscript under the key EU, while the manifest records it as OAI26

A reader who looks up "EU" in `packages/ArithmeticTensorProductFormulaPartVIII/sources.toml` finds no such entry: the work "Euclidean geometry in the asymptotic spectrum of tensors" is recorded there under `OAI26`, and its version note says the same key is used in other roadmaps of the family. The README uses EU in the Conventions (line 20), in 4.2 (line 441), in 7.5 (line 651) and in the References (line 1105). Use the manifest's key in the README; a work has one key.

## C02 — Section 7.4 says the file Speed/Radix/Step.lean was not read; it can be read, and its locators hold

The locator line and the status line of 7.4 (lines 637 and 639) say "not read" of Step.lean. The raw file is refused by the sources service, but the repository's page for the same file at the cited commit is read. In it the structure Frame, the lemma frame (hypotheses 256 ≤ t, b = t^128, n = t·m), the definition run (a truth value, B + B calls in Call(b, 4w) and t child calls in Call(m, w)) and the lemma run_verify are present, and run_verify, under ⌈log₂ n⌉ ≤ w, states that the truth value holds and all calls are valid if and only if the witness is the canonical one and the call is valid: what the route of 7.4 says of one step. The two "not read" remarks can go; the status T2 stands.

## C03 — Several sentences describe Parts IV, V, VI, VII and IX in the present tense, as texts a reader can open; they are planned

ArithmeticTensorProductFormulaPartIV, PartV, PartVI, PartVII and PartIX are packages on the board with a filing and no roadmap text; none is on main or in a pull request. The Conventions (line 35: "ArithmeticTensorProductFormulaPartIX states (F_d) for every d and refutes …"), 0.7 (line 218: "there validity is defined for a class of pseudometrics … The orientation class is that part's theorem"), 10.2, 14.2 and the consumers (line 1007) speak as if these texts existed. Say that they are planned parts of the family and what each is planned to state; the ownership of Layer 0 by this roadmap, which the Scope section states, is then unambiguous.

## C04 — The three planned supplier sections are written in this roadmap's vocabulary, not the suppliers'

The units for ExpanderGraphsPartII (lines 1071–1083) and ChernoffBoundsForBoundedSums (lines 1091–1099) carry "Status: T1, the route written here", a status word that neither supplier defines, and name their own roadmap in their needs ("It needs ExpanderGraphsPartII Layers 1 and 2"). The second numbers its clauses (1) and (3) and describes "clause (2) of this statement" as a Tau Ceti declaration, which inside ChernoffBoundsForBoundedSums reads as a missing clause. When the units are written for the suppliers: drop the status lines, write the needs as the suppliers' units do (ChernoffBoundsForBoundedSums uses `*Needs:*` with bare ids 5.1, 1.1), number the clauses (1), (2) and cite `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` in the route. The mathematics of all three units is correct (table below).

## C05 — Statement 9.2(iv) uses meters and ticks, which its *Needs:* line reaches only through 8.1

9.2(iv) bounds the charges by a term r0·ticks(K, H), "the meter of (K, H) carrying the counters of K in phase 1 and those of H in phase 2" (line 754). Meters are defined in 3.1 and ticks in 3.2; the *Needs:* line of 9.2 (line 758) lists 0.7, 0.9, 8.1, 9.1 and ArithmeticTensorPricesPartII §8.4. Add §§3.1 and 3.2 there and in the Dependencies sentence.

## N01 — The "Clause labels" convention refers to a text the reader cannot open

The bullet (line 36) explains the lettering ((a′), a section opening with "(b)", "Prove (d)") by "the family's specification of this part". Say only that clause letters run through a layer, so that 14.2(c) is clause (c) of Layer 14, and that the other parts cite clauses by layer and letter.

## N02 — A few phrases narrate how the text was prepared

"nothing was built … is not checked" (line 23), "not read" and "by statement" in the status and locator lines (for example lines 478, 639, 820). A timeless form: "the library's declarations are cited as text at the commit named".

## N03 — The Check on the direction of dst would read more exactly with "for every src"

Line 149 says the two readings agree only when dst is an involution; for a particular src (a constant one) they agree for every bijection. "The two readings give the same valid targets for every src only when dst is an involution."

## Questions for the author

- When Part IV and Part V are designed, are they meant to cite 0.1–0.9 here, as the Scope section says, or is Layer 0 meant to move to Part IV? The README states the first; the filings of those parts (which I could read only as filings) state these notions as their own.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.4 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes, open head | yes | §1.5 derivations on any set of situations, with the remark that the library's Gates is the case B₂; §4.3 offset code z ↦ z + m on ⌈log₂(2m + 1)⌉ bits; §7.3 option code, flag first, empty option all zero |
| 0.5, 0.6, 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | views on any set of points, finite support, join, product, push-forward, pull-back, atoms |
| 0.7, 0.9, 9.2, 10.1, 10.2 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | prices on any set of sites over any field, d_p(a, b) = p(E_ab(2)), laws (a), the plane (d) in characteristic 0; the zero function satisfies the four defining laws |
| 0.7 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head | yes | not cited on the *Needs:* line: R01 |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main | yes | not cited on the *Needs:* line: R02 |
| 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 | yes | yes | gate counts add under composition and juxtaposition |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes | yes | every function of n bits has a circuit over B₂ |
| 5.1, 5.2 | ExpanderGraphsPartII Layer 2, new section | layer on main; the section is planned | yes, as written in the contracts | Layer 2 has no numbered unit, so 2.1 is free; no sentence of that README names 2.1 |
| 5.1 | ExpanderGraphsPartII Layer 3, new section | layer on main; the section is planned | yes, as written | Layer 3 ends with 3.2; 3.3 is free and unnamed |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, main | yes | lower Poisson moment bound for t ≤ 0 with parameter the mean, for populations in [0, 1] |
| 7.2 | ChernoffBoundsForBoundedSums Layer 5, new section | layer on main; the section is planned | yes, as written | Layer 5 ends with 5.2; 5.3 is free and unnamed |
| 7.4, 12.1, 13.1 | BooleanCircuitsAndBitArithmetic §§9.1, 9.2 | yes | yes | `Tuple.sort` of keys carried by records, and its circuit |

Library names opened at the pins: `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `Nat.choose_le_pow_div` (Mathlib/Data/Nat/Choose/Bounds.lean), `Real.one_sub_le_exp_neg` (Mathlib/Analysis/Complex/Exponential.lean), `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Mathlib/Probability/Moments/SubGaussian.lean; variance proxy (‖b − a‖/2)², as the contract says), `ProbabilityTheory.iIndepFun.mgf_sum` (Mathlib/Probability/Moments/Basic.lean), `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort` (Mathlib/Data/Fin/Tuple/Sort.lean), `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding` (TauCeti/Probability/Exchangeability/PermutedPopulation.lean; it equates the block law of a uniformly permuted population along an embedding with `sampleWithoutReplacement` at the Dirac population, as the contract says), `TauCeti.Probability.sampleWithoutReplacement` (TauCeti/Probability/PopulationSampling/Finite.lean).

Dependency check, on the README as submitted:

```text
candidate: ArithmeticTensorProductFormulaPartVIII is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 294 edges, 0 problem(s)
```

Section check, on the README as submitted:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against ffe36c94fb4c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic (open), ArithmeticTensorPrices, ComparisonSortingAndSelection, ApproximationGuarantees (main); the third list is empty. Shared objects: flats and (F_d), owner ArithmeticTensorProductFormulaPartIII (R01); closeness, owner ArithmeticTensorPrices (R02); views, owner ArithmeticTensorProductFormula, cited; dual-test prices, owner ArithmeticTensorPricesPartII, cited; circuits, encodings and stable sorting, owner BooleanCircuitsAndBitArithmetic, cited. A search of the roadmaps on main and at the open heads finds no other statement of permutation calls, colour pairing, radix reduction of calls, unique-neighbour peeling or a moment bound for sampling without replacement in sub-Gaussian form.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 scale, Large_k, (ii) | k = 0; route of (ii) at M ≥ 2g | no scale has k = 0 (k ≥ 1 is a field), so Large_0 holds for every Q; S = 2^dS ≥ dS² ≥ g·dS; dJ = S² ≥ g·M·S needs S ≥ g·M, and dS ≥ g³·M; h ≥ p ≥ 2^S ≥ S⁵ ≥ g·S⁴ | holds; (ii) needs k ≥ 1, as stated | none |
| 0.2 (iii), (v), (vi) | i = −3, z = 5, z′ = 2; z = 1 chain 0, 1/2, 1; a = 3 (m = 2), n = 1, i = ±3 | 2^(−3)·2^5·d ∈ 2^2·ℤ and error 2^(3−5) = 2^(−2); 0 not 1-close to 1 (errors 1 and 1 against 1/2), 0-close; 3/8 ≤ 1/2 and 24 ∈ 2ℤ | holds | R02 (ownership only) |
| 0.3 (i), (iii) | cut tests t = [l > b] at c = −(z + m), [l ≤ b < u] at c = z + L·m; product of masses m, n | first admissible as L·(b + 1) ≥ z + m, bound 2^(−z); second in 2^z·ℤ; product test bounded by 2^(c + n + L·l), high in 2^(c − L·n − L·m)·ℤ | holds | none |
| 0.5 negative costs | each of the eight rules | (wires) and (mix) add a nonnegative amount, (place) multiplies by r > 0, (mul) needs one negative summand, (here) gives 0 | only f = 0 | none |
| 0.7 zero price; 10.1 | zero function against the four laws of a dual-test price; flat on ℝ^(k+1) with rows μ and μ + e | zero: (edge) 0 ≤ 4k·h_F·M_F − k·L + η; flat: catalyst = credit, probe = (‖μ(δ_a)‖² + 1)^(1/2), (chain) gives k·ρ ≤ k·L + η, (edge) gives 1 + k·L ≤ k·ρ + η, so η ≥ 1/2; k = 1, L = M_F = 1: 0.414 and 0.586 | holds | R01 (citation only) |
| 0.8 Speed, speed class | library text | C_f = T^100000, e_f = E·s^300, C_loc = e_f/H, precision r^5·E, bound 2^(E·s^400), cost 2kE − E/r^100, class for 2 ≤ k | agrees | none |
| 1.1 (b), (c) | weights (1, 0) and (−1, 1); list over [2] with slot 1 an invalid call | Σ_u = −1 + 1 + 0 + 0 = 0 = (1 + 0)·(−1 + 1); resize_1 gives product 1 against 0 | holds; hypothesis of (c) needed | none |
| 2.1 (b), (e) | |Y| = 1, 3 | fees 0 and 2·‖p − q‖ | holds | none |
| 3.1 (b′) | z + m = 0 and ≥ 1 | z + 1 + m ≤ L1·(b + 1) as L1 ≥ 2·r0^(5·10^8) or 1 ≤ L1; exponents 10^9 + 10^5 + 5·10^8 = 1 500 100 000 < 3·10^9 | holds | none |
| 4.1 pairing class | a = (0, 0, 1), b = (1, 0, 0); a = (1, 1, 0) | π(2) = 0 forced, two permutations; populations 2 ≠ 1, none | holds | none |
| 5.1 (a), (b) | r = 16, A = 13 | log₂(e^14·2197) = 20.20 + 11.10 = 31.30; left ≤ 2^(−480.7)·n³, right ≥ 2^(−304.6)·n³; (r − A)/A = 3/13 < 1/2 | holds | none |
| ExpanderGraphsPartII new §2.1 | r = 2, A = 1, one vertex with two parallel edges; two vertices on the same two right vertices | 1 + 1 = 2 = r·|S|; S′ = S, no round removes a vertex | (1) attained; A ≥ 2r/3 needed in (2) | none |
| ExpanderGraphsPartII new §3.3 | n = K = 1, m = 16, r = 4, A = 2; the general union bound | e³·4 = 80.34 ≤ 85.33; term (en/s)^s·(em/(As))^(As)·(As/m)^(rs) = [e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A)]^s ≤ 3^(−s); true failure 2^(−12) | holds | none |
| 6.1, 6.2, 6.3 | counting; |a| ≠ |b|; library text | (1 − 2^(−512))^(2^520·|I|) ≤ e^(−256·|I|) against 4^|I| = e^(1.386·|I|); costs 2^600·|I| and 2^1000·|I|·(1 + ⌈log₂|I|⌉); children(I) < |I| so the induction descends | holds; the library's bound e^(−8·|I|) is weaker and suffices too | none |
| 7.1, 7.5 radix class | D = 1 and general | w ≥ 2^(10^9), d ≥ 10^15; N_D = 2^20·D·t^k ≥ (256(D − 1) + 1)·t^k; 2·10^6·(1 + 128(D − 1)) + 9 = 2 000 009 at D = 1, slope 2.56·10^8 < 10^15 | holds | none |
| 7.2 (b), (b⁺); ChernoffBoundsForBoundedSums new §5.3 | I = {0, 1}, x = z = {0}, t = 1, v = 0; population (1, 0), one draw | identity 1/2 > 1/4, swap −1/2; e^(−t) − 1 + t ≤ t²/2 at t = 1: 0.368 ≤ 0.5; cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331 | holds | none |
| 8.1, 8.2 | rail price; library text | 2M′ per bit and axis, k axes: 2M′·k·capacity; slots r0^(10^5), g_box = hop·r0^(10^6), c_box = hop·s^8, overhead 128·hop | agrees | none |
| 9.2 (i)–(iv) | algebra | (h − h_F)·bill ≤ (h − h_F)·2·credit; Σ_a C(a)·lot·Σ_j d ≤ (k/m)·(v + excess)·max; v·margin = w; excess·rate₂ ≤ 12·w/P^95; 3w + 2w + 2w = 7w | holds | C05 |
| 10.2 placement | factor = 8(h + m·h_F)·D_M | 16·k·M_F·(h + m·h_F)·D_M·b·w on both sides; the factor is a power of two as h + m·h_F = 2^(d₀) | holds | none |
| 11.1, 11.2 | library text; three savings | budgets r0^(10^7), s^32, r0^(10^8), T^100, T^1000; Q = factor·2^20·src.G; ⌈log₂ 3⌉ = 2 bits and 16k of gap | agrees | none |
| 12.1 | library text; deal of (1, 1, 2, 5) | 2^20·src.mass, 2^40·src.mass, 2^60·cells·src.mass, cut line src.U/r0, 1024·src.cap, 2^50·src.U, 32·src.cap, E/r^40, 512·2^20; column sums 3 and 6, 12 ≤ 19 | agrees | none |
| 13.1, 13.2 | dst a 3-cycle, src = (0, 0, 1); i = 0 and i = S | sort gives dst⁻¹, sorted source (1, 0, 0); d = 2^(10000·dp) = h and d = 2^S = s; G from s^140 to s^240 | holds | none |
| 14.1, 14.2 | k = 1; library text | R0 ≥ Φ(D_M) gives r0 = 2^R0 > R0; (e) at k = 1 has a false hypothesis by the plane; the library's term combines the size condition and the box class by the conjunction of largeness | holds | R01 (citation only) |

## Verified sound

- Sources, the seeded sample: 0.1 (Scale.lean), 0.8 (SpeedSpec.lean, TripSpec.lean, Goal.lean), 1.1 (Speed/Run.lean, Speed/Assemble/Finish.lean), 2.1 (Speed/Hide.lean), 4.1 and 7.1 (Speed/RadixSpec.lean), 6.2 and 6.3 (Speed/Radix/Greedy.lean, Pair.lean, Expand.lean), 8.1 (Speed/Common.lean), 9.2 (Speed/Box/Orders.lean, Quote.lean, Market.lean), 10.2 (Speed/Box/Market.lean has_base and data_large, Speed/Box.lean), 11.1 (Speed/Assemble/Level.lean, Representation.lean), 12.1 (Refine, Cell, Grid, GridCalc, Report, Cut, Waste, Deal, Compile, CellProof, GridProof), 14.1 and 14.2 (Speed/Assemble.lean, Goal.lean): 15 of 15 agree with the README, constants included. Beyond the sample I read Paid.lean, CheckSpec.lean, StampSpec.lean, Euc/Frame.lean, Speed/BoxSpec.lean, FeedbackSpec.lean, Speed/Radix/Proof.lean and Step.lean, Speed/Assemble/Advance.lean and Iterate.lean: 0.4, 0.5, 0.6, 0.7, 0.9, 7.4, 8.2, 11.2 and 13.2 agree.
- The locator the author flagged as unverified, Step.lean in 7.4: verified (C02).
- Manuscript locators, by printed page: ATG Lemma 5.10 and Corollary 5.11 (p. 17), Section 9 (p. 34), Theorem 9.1 (p. 35), Section 9.2 (p. 37), Lemmas 10.2 and 10.3 and Section 11 (p. 50), Theorem 12.1 (p. 55), Lemma 13.1 (p. 57) and the two proof steps (p. 64), Lemma 14.1 and "Distributing the calls" (p. 65), "Using the original rails" (p. 66); the second manuscript's Lemma 10.2 (p. 47) and Lemma 14.2 (p. 71). All 15 are where the README puts them; the running heads carry the printed numbers.
- Elaboration: not available: this lane does not elaborate, and the design has no `Suggested.lean`; the README backticks no name of its own.
- Headline theorems (Summary): colour pairing (4.1 with 6.3), exact radix reduction (7.1 with 7.5), speed at a scale (14.1(a)), the speed class for k ≥ 1 (14.2(e)). Each is stated in its layer with the same hypotheses.
- Downstream use: the speed class 14.2(e), taken from the consumers (Part IX's induction step), 9 clauses: k ≥ 1 → parameter; the stamp class → 0.9; the orientation class → 0.7; failure of (F_(k+1)) → 0.7, which should be ArithmeticTensorProductFormulaPartIII §2.1 (R01); Large_k → 0.1; partitions and taggable workers → 0.6 with 0.4; fast forms → 0.8; closeness at r^5·E → 0.2, which should rest on ArithmeticTensorPrices §3.1 (R02); the paid remainder on the socket view → 0.5, 0.6 and ArithmeticTensorProductFormula §3.1.
- Downstream use: colour pairing 6.3(d), 4 clauses: finite I and encoded C, α with finitely many pins → 0.4; equal populations → 4.1(i); the two transports with c_pair gates → 4.1(ii), Gates of 0.4 over BooleanCircuitsAndBitArithmetic §1.5; the proof → 6.2.
- Downstream use: exact radix reduction 7.5(e), 4 clauses: calls and eval → 0.4; guess spaces → Conventions; the size hypotheses → 7.1; the identity → 7.4.
- Completeness: 38 sections, each with a *Needs:* line, a locator line and a status; every layer has Examples and Dependencies; 47 Checks read and recomputed, all true.
- Principles: no copied passage, no algorithm stated as a procedure, no source-ordered layers; supply runs downward only.

Source independence: 13 passages compared with 3 sources (the comparisons of 0.1, 4.2, 7.5, 10.2, 12.1 and 14.2 with ATG and the second manuscript; the definitions of 0.7, 0.8, 0.9, 4.1, 7.1, 8.2, 11.1 against the library's docstrings), none shared, longest common run 6 words inside a restated lemma; largest share OAI26lib, 38 of 50 locators (10 are ATG's and 2 the second manuscript's); contents compared with the module list of the library's Flats folder: independent (layers draw on several files each and files are split across layers; the order of Layers 4–7, 8–10 and 11–14 is forced by their dependency lines).

Research link: the speed class is the counterpart of the acceleration theorem (Theorem 9.1) in the induction on the dimension of a flat of OpenAI, "Arithmetic tensor geometry" (2026), Section 9, which the collection's formal proofs use towards statements on L-functions of elliptic curves; rests on the README's Summary and on ATG Section 9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection's library (openai/math at 25d68c0, files opened), which no refereed source backs. Field: mathematics (circuits, prices of tensors). Authors: OpenAI, no match with the pull request's author. Fit: one input of Part IX's induction, built on three open roadmaps.

Filed text: 14 sections and the preamble compared; departures: R01.

## Not verifiable

- What the filings of Parts IV, V and IX will state as roadmaps: they are board packages without a roadmap text, so the sentences of the README about them (C03) were compared with nothing.
- Library files outside the sample that the README cites "by statement" and I did not open: Speed/Bank.lean, Speed/Twin.lean, Speed/Compact.lean, Speed/Radix/{Coin, Fabric, Peel, Potential, Mixer, Local, Repair}.lean, Speed/Assemble/{Aggregate, Contract, Start, Solve, End, Tickets, Paths, Lengths, GridView}.lean and the files of Speed/Box other than Market, Orders and Quote. Nothing in the library was built.
- Automatic checks set aside as false positives: the three citations reported as found nowhere (ExpanderGraphsPartII §2.1 and §3.3, ChernoffBoundsForBoundedSums §5.3) are the sections this package plans to add; the ids are free in the suppliers on main.

## Source issues

- none

## For the human reviewers

- Headline 4 (Summary; 14.2(e)) is stated for k ≥ 1. The library's class (Goal.lean, SpeedAPI) states k ≥ 2; its lemmas data_large and speed give k ≥ 1, where the hypothesis is false by the plane.
- By the README's Conventions (line 35), the box theorem and the speed class have no instance once the planned Part IX is complete: they are steps of an argument by contradiction.
- Statements of status T2 rest on a library read as text; the README says nothing was built and that `sorry` or axioms beneath its declarations were not checked (Conventions, line 23).
- 10.1, 7.2(b⁺) and the three sections planned for ExpanderGraphsPartII and ChernoffBoundsForBoundedSums are in neither Lean development and cite no refereed source; their proofs are written out in the README.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b64d8aa426583f875cd4c1c4963e21b2e37b5ee9", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartVIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
