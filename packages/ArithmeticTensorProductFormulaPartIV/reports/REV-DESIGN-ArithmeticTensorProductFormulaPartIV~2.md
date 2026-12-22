<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42387#issuecomment-7958764419 -->
Review (claude) of 7e5d240

Verdict: accepted

**Source independence:** 18 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 36 section locator lines; contents compared with ATG (table of contents) and with the module list of OAI26lib: independent.

**Research link:** the README and ATG Section 9 place the objects here in the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), whose flats ArithmeticTensorProductFormulaPartIII uses for arithmetic statements on elliptic curves; rests on the README's Summary and on ATG, an unrefereed preprint.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, Lean files read at commit 25d68c0; manuscript unrefereed). The field is mathematics (combinatorics of circuits and tensor prices). No cited author matches the pull request's author.

**Summary.** The design is accepted. Both findings of the first round are repaired: the test of 9.3 now carries its clause on the source words, and the equivalence and its Checks hold on the instance that refuted the earlier text; the citation of ArithmeticTensorProductFormulaPartIII carries its section sign and the section check now reads that supplier. The fifteen sampled sections agree with the library files and the manuscript at their locators, every Check I evaluated is true, and the two sections written for the suppliers follow from what they cite. There are three small corrections and two format notes, none blocking; the package stage applies them.

## Repairs of the first round

- **F01 (the test of 9.3 omitted the clause on src): repaired.** The first bullet of 9.3 now reads "src(i) is the code on w bits of the i-th record with its position i, for every i; and the records read off tgt, each with its original position, increase in (address, position), addresses compared by their codes read as numerals, and records with equal addresses carry equal values". This is the library's test: in OAI26lib, HeckeWeil/Flats/Deploy/LoadTag.lean, `test` is the conjunction of `p.src = fun i => enc hw (u i, i)` and `increasing` of the decoded target records (OAI26lib LoadTag.lean lines 88–91), and `ordered` compares `serial` of the addresses and asks equal values and increasing positions at equal addresses (lines 44–46). On the instance of the first round (ι = {0, 1}, d = (5, 7), a = (1), n = 3) the clause forces src to be the codes of ((0, 5), 0), ((1, 7), 1), ((1, v), 2); with v = 5 a valid call has tgt a rearrangement in which the two records at address 1 carry 7 and 5, so none passes; with v = 7 the records are already in stable order and the one passing call has dst the identity and tgt = src. The Check "A wrong claim" and the new Check "The clause on src is needed" both hold. The plan's entry for 9.3 carries the same clause.
- **F02 (the citation of ArithmeticTensorProductFormulaPartIII had no section sign): repaired.** `ArithmeticTensorProductFormulaPartIII §2.1` now stands in the first sentence of 8.1, on its needs line, in the Dependencies paragraph of Layer 8, in "Scope and ownership" and in the contract. The section check (output below) reads ArithmeticTensorProductFormulaPartIII at the head of the pull request that adds it, and that README has "2.1 Flats and their pull-backs" with flats, (F_E) and (F_d) as 8.1 uses them.
- **Small corrections and format notes of the first round.** C02 (the comparison sentence of 9.2 moved out of the route), C03 (the sentence relating encodings to BooleanCircuitsAndBitArithmetic §7.2), C04 (the clause-label convention), N01, N02, N03 and N04 are applied as the repair reports; each changed passage is in the adversarial table below. C01 is applied in part: the parentheses are gone, the needs lines of 2.1 and 9.2 keep the layer form because the two supplier sections are not on main yet. It is carried forward as C01 below.

The pattern of F01 (a test described without one of its clauses) occurs nowhere else: 9.4 uses 9.3 by reference, and no other section describes a test on a call. The pattern of F02 (an id of another roadmap with no sign on a needs line or in a Dependencies paragraph) occurs nowhere else: I read every needs line and every Dependencies paragraph, and each foreign id carries `§`, `§§` or `Layer` after the roadmap's full name.

## C01 — The needs lines of 2.1 and 9.2 cite a whole layer of each supplier where one or two sections are used.

2.1 uses ArithmeticTensorPrices §3.1 and the new §3.6, and 9.2 cites only the new RegretMinimizationAndEquilibria §2.3; their needs lines read `ArithmeticTensorPrices Layer 3` and `RegretMinimizationAndEquilibria Layer 2`, so 2.1 would be scheduled behind §§3.2–3.5 of the supplier, which it does not use. The layer form is right while the two sections are not on main (the section check refuses an id the supplier does not have yet). When the package writes the two units, the lines become `ArithmeticTensorPrices §§3.1 and 3.6` and `RegretMinimizationAndEquilibria §2.3`, as the Dependencies paragraphs of Layers 2 and 9 already say.

## C02 — The Conventions say the routes need both added sections, but by 9.2's own account its route uses nothing from RegretMinimizationAndEquilibria §2.3.

The bullet "Additions" opens "Two general statements the routes need are sections". For ArithmeticTensorPrices §3.6 this is so: 2.1(ii)–(vi) are its rational case. For RegretMinimizationAndEquilibria §2.3 the README says the opposite two places later: 9.2 states that its bound "is not an instance of §2.3(b)" and carries the potential argument through itself (I rechecked that route: it uses only the two logarithm bounds and the count of the total), and Downstream consumers says part (a) is applied in ArithmeticTensorProductFormulaPartVI. A reader of the Conventions expects a route of this roadmap that rests on §2.3 and finds none. It would be accurate to say "Two general statements that the routes of the family use or compare with", or to say in the bullet that §2.3(b) is the unrounded form of 9.2 and §2.3(a) is used in a later part.

## C03 — "The weights rounded up by one" in the comparison after the route of 9.2 does not describe the update when the colours disagree.

The update of 9.2 replaces w by w + ⌊w/h⌋ + 1 or by w − ⌊w/h⌋ + 1, against w·(1 + 1/h) and w·(1 − 1/h) in RegretMinimizationAndEquilibria §2.3(b) at ε = 1/h. The first exceeds the exact value by an amount in (0, 1], the second by an amount in [1, 2): at h = 2 and w = 3 the disagreeing cell goes to 3 against the exact 1.5. So the weights are not the exact ones rounded up by one. The sentence could say "with the increment ⌊w/h⌋ rounded down and 1 added at every visit, and capped"; nothing in the statement or the route depends on it.

## N01 — The first bullet of 9.3 defines the test inside a parenthesis of some seventy words in the middle of the equivalence; a sentence "The *test* on c asks: …" before the bullet would let the equivalence be read in one line.

## N02 — The clause-label convention says each lettered definition heads the section that states it; 6.1, 9.1 and 10.1 hold two or three lettered definitions each, and 4.2 and Layer 5 none. "Lettered (a), (b), … through the layer, in the sections that state them" would fit.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no procedure stated as an algorithm (9.2 is a statement about a recursively defined sequence, with its bound), no machine path in the README, the plan or the manifest. There is no Lean file at the design stage, and this lane does not elaborate: nothing was elaborated. No note of a maintainer was left for this review.

**Dependency check** (output):

    candidate: ArithmeticTensorProductFormulaPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
    depcheck: 80 roadmaps, 297 edges, 0 problem(s)

**Section check** (output; pull requests written out in words):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (pull request 7729 at 9cb6560); ArithmeticTensorProductFormula (7719 at d367250); ArithmeticTensorProductFormulaPartIII (7833 at c84b58a); ArithmeticTensorPricesPartII (6991 at 571f6d5)
    sections: 0 finding(s) against f2816f450a66 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED or HELD line.

**Sources: the seeded sample.** The library files were read in the worker's cache at commit 25d68c0; the manifest was not changed. No locator is flagged by the author as unverified. All fifteen sampled sections agree with their locators:

- 1.2: Scale.lean, `Large` is four nested `∀ᶠ … in atTop` in the order M, R0, R, dS over every scale with these values (OAI26lib Scale.lean lines 104–106); `mono`, `and`, `exists_scale` with `1 ≤ k` (line 129). ATG Section 9.1, printed p. 35 (ATG line 1754): V, T, H, P as the README gives them.
- 2.1: Near.lean: `Near` (line 15), `Coeff` (line 19), `small`, `divisible`, `cert` with `n ≤ e`, `mono`, `mul_coeff` with `n + k ≤ m`, `shift` with `n + |i| ≤ m`, `sum` with `n + clog ≤ m`, `trans` with `r < min m n`, `far` with `n + m ≤ |i|`.
- 2.2: Balance.lean: `Balance` with the low clause at `2^(c + L·l)` and `2^(c + m)` and the high clause at `c − H·h` and `c − L·m` (lines 19–25); `cut` with `z + m ≤ L·(b + 1)` and `z + L·m ≤ H·(b + 1)` (lines 82–84). ATG Definition 5.1, p. 12 (line 577); Lemma 9.2, p. 37 (line 1837); Corollary 5.11, p. 17 (line 846).
- 3.1: Wire/Deck.lean: `Bus` (pins, an injective `send`), `width` by `Nat.card`, `Gates` as the cost of the map on the deck of its own pins (lines 168–210); Wire/Bus.lean: the option code (flag pin true at a present value, all pins false at none; lines 172–177); Sign.lean: `signEquiv` (zero to none, −1 to the bit true, +1 to the bit false), `width_sign = 2`.
- 3.2: CheckSpec.lean: `Checks`, `Call`, `Call.Valid`, `eval`, `idle`, `Tagged` (lines 22–60), as the README states them. ATG Section 11, p. 50 (line 2546): the tagged permutation of its reference [32, Definition 8.1], with an address at each output.
- 3.3: Sign.lean: `Gates.truth` with 64·(1 + |α|)·(width β + width α), `Gates.prod_sign` with 65536·|ι|; Wire/Bus.lean: `Ready` with both accumulator bits and 1024·width, `Ready.test`, the instance for options.
- 6.2: FeedbackSpec.lean: `Cmd` (setting, addr, exponent in `Signed shellExp`), `Plan` (bits ≤ planCost, a map to optional commands with `Gates … planCost`), `fetch`, `Cmd.eval`, `Plan.eval` (lines 43–80).
- 6.3: FeedbackSpec.lean: `Lane`, `Slice`, `Unlane`, `card_lane`, `Prepared` with its seven fields, `input`, `incoming` (`step⁻¹`, then the shifted lane), `atCell`, `coeff`, `eval` (lines 86–142).
- 7.3: TripSpec.lean: `Speed` with the exponent `r^5·E`, the bound `2^(E·s^400)` and the cost `2kE − E/r^100` under the socket view (lines 45–52). ATG Theorem 9.1, p. 35 (line 1775).
- 7.4: TripSpec.lean: `Trip` with `n ≤ E`, `E ≤ n + E/r^900`, `|A| = 2^n`, closeness at `r·E`, the bound `2^(E·s^500)` and the cost `2kE − E/r^500` (lines 55–61). ATG Sections 6–8 begin on p. 18 and Section 9 on p. 34 (its contents, lines 218–222).
- 8.1: Goal.lean: `SpeedAPI` (`2 ≤ k`, no flat in dimension k + 1), `DiagonalAPI` (`2 ≤ k`, scale-wise), `BarrierAPI` (`2 ≤ k`, a flat in dimension k); Press/FeedbackAPI.lean: `1 ≤ k`; Euc/Frame.lean: `Flat k` is a price over ℚ on `EuclideanSpace ℝ (Fin k)` with `p.d = dist`.
- 9.3: Deploy/LoadTag.lean: `ordered`, `ordered_iff`, `call` (`σ⁻¹`, the coded records, the coded records along σ), `test`, `test_iff`, `test_gates` with `2^50·(1 + n)·(1 + w)` under `Ready ι` and `Ready α`, `records` (table, claims, padding by one table record), `agrees_records`, `verify_iff`.
- 9.4: TaskSpec.lean: `Deploy` (one taggable worker, a plan for every task, equality at every exterior), `DeployAPI` for every k; Deploy/Result.lean: `deploy` at every scale and the instance, which takes no class. ATG verification by sorting, p. 36 (lines 1806–1825); Section 10.6, p. 47 (line 2403).
- 10.1: StampSpec.lean: `Market` (two sites at least, costs ≥ 0, connectedness over the wires of positive cost, ε > 0), `Request`, `mass`, `Pins`, `ask`, `Quote` (lines 19–62).
- 10.3: StampSpec.lean: `Sound` with its eight fields, `Offers`, `API` with N before D, L, H and B after (lines 119–148). ATG Lemma 5.10, p. 17 (line 806).

Printed pages were read from the running heads ("Arithmetic tensor geometry 35", "36 Arithmetic tensor geometry").

**Adversarial pass.** Rows of the first round that carry computed values and whose text no repair touched are relied on (1.1, 2.2(vii) and the remark on tables, 4.2(ii)–(iv), 5.2, the counts of 3.3(5)–(11)); the rows below were computed in this round.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 9.3 equivalence (repaired) | ι = {0, 1}, d = (5, 7), a = (1), n = 3; v = (5), v = (7) | v = 5: src forced, tgt a rearrangement with (1, 7) and (1, 5) at one address, no call passes; v = 7: records already in stable order, one call, dst the identity | holds in both directions | F01 repaired |
| 9.3 Check "the clause on src is needed" | v = (5), dst the identity, src = tgt = codes of ((0,5),0), ((1,7),1), ((1,7),2) | valid; addresses 0, 1, 1 increase with positions; values at address 1 agree | a test of tgt alone accepts; Check true | none |
| 1.2 (i), (ii) | k = 0; Q = [R0 ≥ M²] | no scale of dimension 0, so Large_0(false); R0 = g·M < M² for M > max(B, g) | (ii) needs k ≥ 1; nested weaker than uniform | none |
| 2.1 (ii)–(vi) | three copies of 1/4 at z = 2; 0, 1/2, 1 at z = 1; i < 0 and i ≥ 0 in (iii), (vi); empty I | 3/4 > 1/4 and 4 − 3/4 > 1/4; `|−1 − 2d| ≥ 1 > 1/2`; `2^(i−z) ≤ 2^(−z′)` and `i + z ≥ z′`; `2^(m−|i|) ≤ 2^(−n)`; ⌈log₂ 0⌉ = 0 | hold; loss and strictness needed | none |
| ArithmeticTensorPrices §3.6 (a)–(e) | Gaussian g = a + bi in (d), (e); P′ + ⌈log₂|I|⌉ ≤ P | Re(−1 − 2g) is odd, so `|−1 − 2g| ≥ 1`; `|I|·2^(−P) ≤ 2^(−P′)`; `2^(−P) + 2^(−Q) ≤ 2·2^(−(R+1))`; 1/2 is 1-close to 0, 1 is not | hold against the definition of §3.1 (x − y = 2^P·g + e, `|e| ≤ 2^(−P)`) | none |
| 2.2 (i) cut, headline | f = 1, lo = 5, hi = 0, L = 1; f = (1, −1), lo = (0, 1) | m ≥ 5 forced; b = 4, z = 0, `1 ≈_0 0`, not 1-close; Σ 2^l·`|F_l|` = 3 so least mass 2; mass 0 would give `0 ≈_1 1` | holds; Checks true | none |
| 2.2 (iv), (vii) | 1/2 with counters 0 | mass m exactly when L·m ≥ 1 | holds | none |
| 3.1 | α = {0, 3} on 2 bits; ℤ(2); signs | [a = 3] is the low bit; ⌈log₂ 5⌉ = 3; codes (1,1), (0,0), (1,0) | holds; agrees with BooleanCircuitsAndBitArithmetic §7.2 for finitely many pins | C03 of round 1 applied |
| 3.2 | n = w = 1; n = 0; t = 0; constants 2 and 1/2 | 4 triples, 2 valid = 1!·2¹; one empty call, valid; one empty tuple; 2 = sum over one guess of +1 | holds | none |
| 3.3 (5), (11) | width α = 0; option of a width-0 type | at most `|α|·w_α + w_β·(|α| − 1)` gates; validity and all-zero bits 1 gate ≤ 4·1 − 2 | within 64·(1 + `|α|`)·(w_β + w_α) and 1024·width | none |
| 3.3 route of (1) | f the identity | pullback of the derivation of g, then transitivity: k + l | BooleanCircuitsAndBitArithmetic §1.5 has "Pullback" and the two laws | N04 of round 1 applied |
| 4.1 (i), headline | h = 2 by hand; first phase of the directed form at i = 2 | layers {0,1},{2,3}; {0,3},{1,2}; {0,1},{2,3}; 1010 → 0101 → 0011 → 0011; L = 0, 1, 3, 6, 10; bit 1 of 2 is 1, so the minimum goes to position 3 | holds; Checks true | none |
| 5.1 Checks | each rule with a negative total; the wire | (mul) with a + b < 0 has a negative term; (wires), (mix) add ≥ 0; (place) scales by r > 0; [y = z]·[z = y′] at cost 0, summed over z at `‖p − q‖·⌈log₂|Y|⌉` | holds | none |
| 6.2 | plan with b = 0 and none; exponents e, e + 1 | value 0; factor 2 | holds | none |
| 6.3 | counts; a zero sign table | H/q = 2^(20·dp) slices of q lanes; coeff = 0 at every j | holds | none |
| 6.4 Check | flags [j ≥ 10·r·E] | 10·2^R ≤ 2^(400·S); code of j on at most 2h + 1 bits, comparison ≤ 8h + 1 ≤ h²; g a multiple of 2^(10·r·E) | holds | none |
| 7.3 | w ≡ 1 | f with a = b = 0, ℓ ≡ 1: f(y) = 1; d = 0 paid by (zero) | the three clauses hold | none |
| 7.4 Check | d = ret | 2k·n ≥ 2k·E − 2k·E/r^900; 2k ≤ 2M < 2^(400·R) | direct payment exceeds 2kE − E/r^500 | none |
| 8.1 meeting | k = 0, 1, 2 | Large_0(false) true; for k ≥ 2 the four conclusions give Large_k(false), and 1.2(ii) a scale | (F_k) ⇒ (F_(k+1)) for k ≥ 2 given the classes | F02 repaired |
| 9.2 | h = 2, one σ, one column, three jobs; the two logarithm bounds | totals 4 and 4, 6 and 6, then 9 and 7: x = (0, 0, 1); h²·ln(1 + 1/h) ≥ h − 1/2; h²·ln(1 − 1/h) ≥ −h − 1; two choices add 4 per σ | holds; route complete without §2.3 | C02, C03 |
| 9.4 step 4, headline | sizes, columns, jobs | each of 2·m_in, T·n_pg + 1, C_t below 2^(2h); product below 2^(4h+1) < 2^(10h) | hypothesis of 9.2 met | none |
| RegretMinimizationAndEquilibria §2.3 (a), (b) | `|J| = 1`; 𝒮 = {{1, 2}}, ε = 1/2 | `e^y ≤ 1 + y + y² ≤ 1 + (1 + ε)·y` on [0, ε]; N ≥ R·log`|J|`/(ε²·v) gives mean ≤ (1 + 2ε)·v; Φ_1 = 2, Φ_2 = 1.5 against 2.5; derivative log((1+ε)/(1−ε)) + ε/(1−ε²) recomputed | hold | none |
| 10.1 Checks | marked wire only; a marked demand; a paid demand | no market; quote 0 (ω·d_p ≤ μ·y); quote γ | hold | none |
| 10.3 empty request, headline | D = ∅, μ = 0, any w, b | ask = 1; ticket 1; one-term certificate of mass 0; charge 0; key code of at most (`|A|` + 3)·(1 + w + b) bits, two gates per bit | sound when B ≥ 2`|A|` + 6 | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices Layer 3 (§3.1) | yes, on main | yes: P-closeness for integers P ≥ 0; its third bullet is the real case | C01 |
| 2.1 | ArithmeticTensorPrices §3.6 (written out under the contracts) | not on main yet; Layer 3 ends at §3.5 and the README names no 3.6 | the section as written covers (ii)–(vi) | added at the package stage |
| 2.2 (remark) | ArithmeticTensorPrices §§6.1 and 6.2 | yes | yes: tables and trimming | |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2 and 7.3 | yes, at its open head | yes: derivations on any set of situations with constants free and the bridge to circuits; the offset code; encodings on w bits with validity tests; the option code | |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2 and 7.3 | yes | yes (laws and pullback of §1.5; the counts of the first round) | |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3 and 8.4 | yes | yes: the merge sorts every bitonic input, bitonic meaning a cyclic rotation of a nondecreasing-then-nonincreasing sequence; the directed and the mirror form | |
| 4.1 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main | yes | |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3 and 10.1 | yes | yes | |
| 5.1 | ArithmeticTensorProductFormula §3.1 | yes, at its open head | yes | |
| 5.2 | ArithmeticTensorProductFormula §§2.2 and 2.3 | yes | yes | |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, at its open head | yes: flats, (F_E), (F_d) | F02 repaired |
| 9.2 | RegretMinimizationAndEquilibria Layer 2 (§2.3, written out under the contracts) | not on main yet; Layer 2 ends at §2.2 and the README names no 2.3 | the section as written is sound; 9.2 compares with it | C01, C02 |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | yes | yes: its bullet "Without the tag" is the form used | |
| 10.1, 10.4 | ArithmeticTensorPricesPartII §8.4 | yes, at its open head | yes | |
| 10.4 | ArithmeticTensorPrices §1.3 | yes | yes: (a) sup-norm transference | |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes | |

RegretMinimizationAndEquilibria §1.2 (Hedge, with the bound `log n / η + η Δ² T / 8`) is cited by the section written for that roadmap and is on main as described.

**The two sections written for suppliers.** ArithmeticTensorPrices §3.6 belongs to the layer that defines P-closeness and proves only symmetry, monotonicity and the sum of two; it is stated for complex numbers and Gaussian integers, cites no source beyond a locator the README already gives, and each clause follows from §3.1 by the route written (recomputed above). `3.6` is the next free id of that layer. RegretMinimizationAndEquilibria §2.3 follows from §1.2's strategy and elementary inequalities (recomputed above); `2.3` is the next free id of its layer. Neither carries a record line or a gap. Neither statement is in Mathlib, in the pinned Tau Ceti or in a roadmap I could search ("P-close" outside ArithmeticTensorPrices and its Part II occurs only with another meaning; "multiplicative weights" only in references).

**Duplication audit.** Balance certificates, permutation calls and largeness occur in no roadmap on main or at an open head. `TauCeti.ComparatorNetwork` is in TauCeti/Combinatorics/ComparatorNetwork/Basic.lean; the pinned Tau Ceti has no P-closeness of complex numbers. Mathlib names opened at the pin: `Tuple.sort`, `Tuple.eq_sort_iff` (Mathlib/Data/Fin/Tuple/Sort.lean), `IsStable` (Mathlib/Order/Monotone/Defs.lean), `Nat.clog`, `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `SignType` (Mathlib/Basic/Sign/Defs.lean). No open pull request changes this roadmap, drops an id it cites, or adds a second copy of it.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, ComparisonSortingAndSelection, ArithmeticTensorPrices, ApproximationGuarantees; derivations, codes, the bitonic networks, stable sorting and lookup: BooleanCircuitsAndBitArithmetic (cited here); comparator networks: ComparisonSortingAndSelection; P-closeness and tables: ArithmeticTensorPrices; flats: ArithmeticTensorProductFormulaPartIII; views, layouts and exact prices: ArithmeticTensorProductFormula; the bit language of NoPatchRuleByDiagonalizationPartIV is another development, which this roadmap says it does not use; nothing owned twice.

**Completeness.** Every section has a needs line, a status and locators, and every layer a Dependencies paragraph. Every Check I evaluated is true and tests something. The order of the layers is the roadmap's own: no layer is named after a chapter, and the needs lines force 6 after 1 and 3, 7 after 5 and 6, 8 after 1, 6 and 7, 9 after 3, 4 and 6, 10 after 2 and 3.

**Headline theorems** (from the Summary): the cut 2.2(i); the mirror network 4.1(i); exact deployment 9.4; the stamp class 10.3 with 10.4. Each is a section with the hypotheses of the Summary. There is no Lean file at this stage, so there is nothing to probe for padding.

Downstream use: the four classes of 8.1 (from the filed text and Downstream consumers), 6 clauses: the bounds on k → 8.1; (F_d) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → 1.2; Feedback → 6.4 (with 6.1–6.3, 3.2, 2.1); Speed → 7.3 (with 7.1, 7.2, 5.1); Trip → 7.4.
Downstream use: Deploy and the deployment class (9.4), 4 clauses: taggable worker → 6.1; tasks → 9.1; plans → 6.2; Large_k → 1.2.
Downstream use: the stamp class (10.3), 6 clauses: markets, requests and quotes → 10.1 with ArithmeticTensorPricesPartII §8.4; keys, forms and tickets → 10.2; balance → 2.2; gate bounds → 3.1; Offers and the order of N, D, L, H, B → 10.3; that it holds → 10.4.

**Copyright.** Compared 18 passages: six of the manuscript (Definition 5.1, Lemma 5.10, the parameters of Section 9.1, the paragraph on verification, the tagged permutation of Section 11, Theorem 9.1) and twelve docstrings of the library (Near, Balance, CheckSpec, the plan and the prepared network of FeedbackSpec, SpeedSpec, the two of TripSpec, TaskSpec, three of StampSpec, LoadTag). No sentence is reproduced; the longest shared runs are mathematical phrases of four or five words ("products of binary wires", "at every modular point", "the input at its address"). The manuscript's Sections 5, 6–8, 9, 10 and 11 are compared in Layers 2 and 10, 7, 1 and 7 and 9, 6 and 9, and 3: no run in its order. No table, figure or data is taken over.

Source independence: 18 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 36 section locator lines; contents compared with ATG (table of contents) and with the module list of OAI26lib: independent.

Research link: the README and ATG Section 9 place the objects here in the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), whose flats ArithmeticTensorProductFormulaPartIII uses for arithmetic statements on elliptic curves; rests on the README's Summary and on ATG, an unrefereed preprint.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, Lean files read at commit 25d68c0; manuscript unrefereed). The field is mathematics (combinatorics of circuits and tensor prices). No cited author matches the pull request's author.

Filed text: 10 sections compared, with the preamble, the three additions and the end goal (board issue 40862); departures: none. The four filed layers are ten here, one for each filed section. The filed addition to ComparisonSortingAndSelection is carried as a citation of BooleanCircuitsAndBitArithmetic §8.3, where that text now stands; the filed additions to ArithmeticTensorPrices and RegretMinimizationAndEquilibria are the sections §3.6 and §2.3 written out under the contracts, with the filed statements and routes. The test of 9.3, which the filed text names without its clauses, is stated with the library's clauses (the repair of F01). Statuses are as filed.

## Not verifiable

- The proofs beneath the T2 sections (3.3 rule (9) in general, the gate count of 9.3, the steps of 9.4 and 10.4): I read the statements and the instances `deploy`, `deployAPI` and the stamp `API` class, not the files beneath them, and nothing was built.
- The sections of Parts V to IX named in the status lines and in Downstream consumers exist in those parts' filed texts on the board (Part V §§8 and 10, Part IX §§1 and 2 opened); those parts have no design yet, so the ids may change.
- No Lean file exists at the design stage and this lane does not elaborate: nothing was elaborated.

Automatic checks set aside as false positives: the seven citations listed as found nowhere are the two sections written for the suppliers and the five status-line citations of Parts V to IX, each accounted for above.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7e5d2404225b4cafb2e03eb36311ec334c7d2cf3", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
