<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42387#issuecomment-7948252336 -->
Review (claude) of 8454ed2

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 36 section locator lines; contents compared with ATG (table of contents) and with the module list of OAI26lib: independent.

**Research link:** the README and ATG Section 9 place the objects here in the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), whose flats ArithmeticTensorProductFormulaPartIII uses for arithmetic statements on elliptic curves; rests on the README's Summary and on ATG, an unrefereed preprint.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, Lean files read at commit 25d68c0; manuscript unrefereed). The field is mathematics (combinatorics of circuits and tensor prices). No cited author matches the pull request's author.

1. **F01** (P2) The test of 9.3 omits the condition that src is the list of the records, so the stated equivalence and the Check "A wrong claim" are false as written.

   An implementer who builds the test from the sentence in 9.3 gets a test that accepts wrong claims, and the lookups of 9.4 (steps 2 and 3, which apply 9.3 twice) are no longer checked. The first bullet of 9.3 describes the test as two conditions on the records read off tgt (they increase in (address, position), and equal addresses carry equal values) and then asserts: the call passes the test and is valid if and only if `v = d ∘ a` and the call is the one of the stable sorting permutation, "src the records". Nothing on the left-hand side ties src to the records.

   Take the instance of the section's own Check: `ι = {0, 1}`, `d = (5, 7)`, `K = {0}`, `a = (1)`, the wrong claim `v = (5)`, and `n = 3`. Let c have dst the identity and `src(i) = tgt(i)` the codes of `((0, 5), 0)`, `((1, 7), 1)`, `((1, 7), 2)`. Then c is valid (`tgt(dst(i)) = src(i)`), the records read off tgt increase in (address, position), and the two records at address 1 carry the same value 7. So c passes the test as described and is valid, although `v ≠ d ∘ a`: the equivalence fails from left to right, and the Check's sentence "the claim v = (5) fails for every call" is false. With the true claim `v = (7)`, the call with dst the identity and all three source and target words the code of `((0, 5), i)` also passes and is valid, so "exactly one call passes" fails as well.

   The library's test has the missing clause: in OAI26lib, HeckeWeil/Flats/Deploy/LoadTag.lean, `test` is the conjunction of "src is the list of the codes of the records, each with its position" and "the decoded target records increase", and `test_iff` uses the first conjunct to identify the call. The smallest change is in the parenthesis that defines the test in 9.3: add "src(i) is the code of the i-th record with its position i, and" before the two conditions on tgt. On the instance above src is then forced, a valid call has tgt a rearrangement of the true records `(0, 5)`, `(1, 7)`, `(1, 5)`, and the two records at address 1 disagree, so no call passes: the equivalence and the Check hold.

2. **F02** (P2) The needs line of 8.1 and the Dependencies paragraph of Layer 8 cite `ArithmeticTensorProductFormulaPartIII 2.1` without a section sign, and the tools that read those lines then record no dependency on that roadmap.

   The merge order and the scheduling of sections are built from these lines, so 8.1, whose four classes are stated in terms of (F_d), would be scheduled with no supplier for flats. This roadmap has a section 2.1 of its own, which is the case in which an unsigned id after another roadmap's name is read as this roadmap's.

   I ran the section check on the README as it stands and on a copy in which only this citation is changed to `ArithmeticTensorProductFormulaPartIII §2.1`. On the README as it stands the check reports that it read the citations of three roadmaps at their open heads (BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII); ArithmeticTensorProductFormulaPartIII is not among them. On the copy it reads four, ArithmeticTensorProductFormulaPartIII included, and still reports 0 findings. The cited section exists: ArithmeticTensorProductFormulaPartIII is an open pull request that adds the roadmap, and its README has the heading "2.1 Flats and their pull-backs", which defines flats, (F_E) and (F_d) as 8.1 uses them. (The design report says that roadmap has no content pull request; it has one now, which is why the signed form resolves.)

   The repair is the sign: write `ArithmeticTensorProductFormulaPartIII §2.1` on the needs line of 8.1 and in the Dependencies paragraph of Layer 8, and for uniformity in the first sentence of 8.1, in "Scope and ownership" and in the heading text of the contract.

**Summary.** The design needs changes, on two points that are each one sentence to repair. The test of 9.3 is described without its clause on the source words, so the equivalence stated there and its Check fail as written; and the citation of ArithmeticTensorProductFormulaPartIII on the needs line of 8.1 carries no section sign, so the tools that read the needs lines do not see that supplier. Everything else I checked holds: the sampled statements agree with the library files and the manuscript at their locators, the supplier sections exist and state what is used, and the computed checks all come out as the text says. There are four small corrections and four format notes, none blocking.

## C01 — The needs lines of 2.1 and 9.2 cite a whole layer of the supplier with a remark in parentheses.

"ArithmeticTensorPrices Layer 3 (the calculus of P-closeness, the section this roadmap adds at the end of that layer)" and the like for RegretMinimizationAndEquilibria Layer 2 are read as needs of the whole layer, and the parenthesis is a remark inside a paragraph that holds prerequisites only. Once the two sections are written into the suppliers, cite them as `ArithmeticTensorPrices §3.6` and `RegretMinimizationAndEquilibria §2.3`, as the routes and the Dependencies paragraphs already do, and drop the parentheses.

## C02 — 9.2 lists the new section of RegretMinimizationAndEquilibria as a need, but its route as written uses nothing from it.

The route of 9.2 is complete on its own (I checked each step: the two choices add 4 per σ, the cap is never reached, the two logarithm bounds, the final inequality), and it cannot be an instance of §2.3(b), whose weights are not rounded up by one or capped. A reader of the needs line would expect 9.2 to follow from §2.3(b). Since the filed text carries the addition with this section, the citation stays; it would be clearer to say in the route which part is taken from §2.3(b) (the potential and its two logarithm bounds) and which is proved here (rounding and the cap), or to move the sentence "This is the potential argument of …" out of the route as a comparison.

## C03 — 3.1 defines "encoding" without saying how it relates to the encodings of BooleanCircuitsAndBitArithmetic §7.2.

BooleanCircuitsAndBitArithmetic §7.2 already defines an encoding of a set on w bits as an injective map into `{0,1}^w`, with its validity test, and 3.3 rule (11) uses that test. A reader meets two definitions of the same word. One clause in 3.1 would settle it: for finitely many pins an encoding here is an encoding of BooleanCircuitsAndBitArithmetic §7.2 after numbering the pins, and the notion here differs in allowing infinitely many pins (for ℕ and ℤ).

## C04 — "The family's specification" in the Conventions (Clause labels) names a text the reader cannot find.

The sentence "Layer k holds the k-th group of statements of the family's specification" refers to a document that the README does not cite and that is not a source. Say instead what the labels are for: the later parts of the family cite a statement by its layer, letter and number, as 2.2(iii).

## N01 — Narrative about what was read stands in locator and status lines ("read in full", "read by statement", "which were not read", in 3.3, 9.2, 9.4 and 10.4), and "planned" and "the section this roadmap adds" in the Conventions and Scope. The T2 status already says how far a route was read; the rest can go.

## N02 — The Check "h = 2" of 4.1 reports an experiment ("Run on all inputs of 0s and 1s for h ≤ 4 and on random inputs for h = 5 and 6"). State the fact: N_h sorts every input of 0s and 1s for h ≤ 4, with 0, 1, 3, 6, 10 layers (I recomputed this; it holds).

## N03 — The two sections written for the suppliers are in this roadmap's prose style. RegretMinimizationAndEquilibria writes its statements as "Define … Prove …" with formulas in code spans and puts the needs line after the Checks; ArithmeticTensorPrices writes "Proved here:" bullets. When the units are written into the suppliers they take the form of the last unit of their layer.

## N04 — The route of rules (1)–(4) in 3.3 names transitivity, union and monotonicity of derivations; composition (rule 1) also uses the pullback law of BooleanCircuitsAndBitArithmetic §1.5, which is in the cited section.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm stated as a procedure (9.2 is a statement about a recursively defined sequence, with its bound), no Lean file at this stage. The later parts of the family (Parts V to IX) are cited only in status lines, in the remark of 8.1, in Downstream consumers and in Scope; each is a package on the board, and their filed texts have the sections named (Part V §8 soundness of paid certificates and §10 the barrier, Part VI §1, Part VII §11, Part VIII §14, Part IX §§1 and 2). No needs line cites a later roadmap.

**Dependency check** (output, paths shortened):

    candidate: ArithmeticTensorProductFormulaPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
    depcheck: 79 roadmaps, 287 edges, 0 problem(s)

**Section check** (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic; ArithmeticTensorProductFormula; ArithmeticTensorPricesPartII
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. The list of roadmaps in the first line is the witness of R02.

**Sources: the seeded sample.** The manifest's entry for OAI26lib holds one file; I fetched the other library files through the sources service (commit 25d68c0, without touching the manifest) and read them. All fifteen sampled targets agree with their locators:

- 1.1: Scale.lean, `Scale`: the constant is 10^18, the 21 values and every equation and inequality as in (a), `h = p^10000`, `P = 2^h·h/s^4`, `q = H/p^20`.
- 1.2: `Scale.Large` is four nested eventualities along `atTop` in the order M, R0, R, dS; `mono`, `and`, `exists_scale` (with `1 ≤ k`). ATG Section 9.1, printed p. 35 (ATG line 1754): V, T, H, P as the README says.
- 2.2: Balance.lean, `Balance`: the low and high clauses with exponents `c + L·l`, `c + m`, `c − H·u`, `c − L·m`. ATG Definition 5.1, p. 12 (line 577); Section 9.2 and Lemma 9.2, p. 37 (lines 1831, 1837); Corollary 5.11, p. 17 (line 846).
- 3.1: Wire/Deck.lean (`Bus` with pins, an injective `send`; `width` by `Nat.card`; `Gates`), Wire/Bus.lean (the option code: flag pin true at present values, all pins false at none), Sign.lean (`signEquiv`: zero to none, −1 to the bit true, +1 to the bit false; width 2).
- 3.3: the constants 64·(1 + |α|)·(width β + width α) (`Gates.truth`), 65536·|ι| (`Gates.prod_sign`), 16·n (`addN`, `ltN`, `subN`), 2048 and 65536 with spans (`mulNat`, `qrNat`), 65536·(1 + ⌈log₂ m⌉) (`Signed.val`), 1024·width (`Ready`, with both accumulator bits), one gate for a binary and for a unary function.
- 4.1: Sort/Pass.lean: `Pass` (bit, mask, the bit of the mask set), `step` (the record at the position whose bit is 0 is kept when it is ≤ the other), `merge`, `network` with the recursion of (a), `length_network` (at most h²), `perm`, `sorted` (through a key into a linear order).
- 6.1, 6.2: FeedbackSpec.lean: page count, the two fills, settings, sockets, `Taggable` as `Tagged w (2^h) (h·s^104) s (P·s^128) (P·s^128)`, `Cmd`, `Plan`, `fetch`, the two evaluations.
- 7.1, 7.2, 7.3: SpeedSpec.lean (`Partition`, `fastPublic = T^100000`, `fastExp = E·s^300`, `fastCost`, `Fast`, `Fast.eval`), TripSpec.lean (`pole`, `railView`, `returnRail`, `socketView`, `Speed` with exponents `r^5·E`, `E·s^400` and cost `2kE − E/r^100`). ATG Theorem 9.1, p. 35 (line 1775).
- 8.1: Goal.lean and Press/FeedbackAPI.lean: (F) with `1 ≤ k` and no flat in dimension k + 1; (S) with `2 ≤ k`; (D) scale-wise with `2 ≤ k`; (B) with `2 ≤ k` and a flat in dimension k. Diag/Close.lean: the instance holds at every scale, as the remark says.
- 9.3: Deploy/LoadTag.lean: `ordered`, `ordered_iff`, `call`, `test`, `test_iff`, `test_gates` (2^50·(1 + n)·(1 + w), ready encodings), `records`, `verify_iff`. The test there has the clause of R01.
- 10.1, 10.3: StampSpec.lean: `Market` (connectedness over the wires of positive cost), `Request`, `Quote`, `Key`, `Form`, `hardware`, `Sound` with its eight fields, `Offers`, `API` (N before D, L, H; B after).

Further locators opened: Paid.lean (the eight rules and `const`, `mul_left`, `weaker`, `prod`), ExtendedRiemannHypothesis/Price/View/Defs.lean (the order of views: V ≤ W when the relations of W imply those of V, as the Conventions say), TaskSpec.lean (9.1 and `Deploy`), Deploy/Result.lean (`deploy` at every scale), Barrier.lean, Proof.lean; ATG Lemma 5.10, p. 17; Lemma 10.1, p. 39; Section 10.6, p. 47; Section 11, p. 50; Sections 6 to 8, pp. 18 to 33; the paragraph on verification, p. 36. Printed pages were read from the running heads.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 free values | least free values; `dS ≥ 4`; `S ≥ 23` | `2^dS ≥ dS² ≥ g·dS`; `dS ≥ g³·M` so `S² ≥ g·M·S`; `2^23 = 8388608 ≥ 23^5 = 6436343` | the five last inequalities follow | none |
| 1.1 powers of two | exponents of P, q, P/q/T | `h + 10000·dp − 4S`; `10S² − 20MS ≥ 0` as `S ≥ 2M`; `h + 10020·dp − 4S − 10S² − S⁴ > 0` | holds | none |
| 1.2 (i), (ii) | k = 0; Q = [R0 ≥ M²] | no scale of dimension 0, so Large_0(false) holds; for M > max(B, g), R0 = g·M ≥ B and g·M < M² | (ii) needs k ≥ 1; nested is weaker than uniform | none |
| 2.1 (i)–(vii) | 3 × 1/4 at z = 2; 0, 1/2, 1 at z = 1; `2^z + 2^(−z)` | `|3/4| > 1/4`, `|3/4 − 4d| ≥ 13/4`; `|3/4| ≤ 1` so 0-close; `|−1 − 2d| ≥ 1 > 1/2` | holds; loss in (ii) and strictness in (v) needed | none |
| ArithmeticTensorPrices §3.6 (1)–(5) | i < 0 and i ≥ 0 in (2), (5); P = Q = R + 1 in (4); empty I | `|I|·2^(−P) ≤ 2^(−P′)`; `2^(i−P) ≤ 2^(−P′)`; `2^(−P) + 2^(−Q) ≤ 2^(−R)`; `|2^i·a| ≤ 2^(m−|i|) ≤ 2^(−P′)`; `|1 − 2g| ≥ 1` for Gaussian g | holds | none |
| 2.2 (i) cut | f = 1, lo = 5, hi = 0, L = 1; f = (1, −1), lo = (0, 1) | tests `[l > b]` at `c = −(z + m)` and `[l ≤ b < u]` at `c = z + L·m` are admissible; first instance: m ≥ 5, z = 0, H ≥ 1 needed, `1 ≈_0 0`; second: `Σ 2^l·|F_l| = 3`, least mass 2; at mass 0 the cut would give `0 ≈_1 1`, false | holds | none |
| 2.2 (vii), remark on tables | both directions; rows R | `|F_l| ≤ 2^(m − L·l)`; `Σ_l 2^(L·l)·|F_l| ≤ |R|·2^m` | holds against ArithmeticTensorPrices §§6.1, 6.2 | none |
| 3.1 | α = {0, 3} on 2 bits; signs; ℤ(2) | low bit; one gate on all four codes; codes (1,1), (0,0), (1,0); ⌈log₂ 5⌉ = 3 | holds | none |
| 3.2 | n = w = 1; t = 0; constants 2 and 1/2 | 4 triples, 2 valid = 1!·2¹; one empty tuple; 2 = Σ over one guess of +1 | holds | none |
| 3.3 (5), (6), (7), (10), (11) | width 0; signs (0, −1), (−1, −1); x = 3, y = 5; m = 1, 2; nested options | `|α|·w_α + w_β·(|α| − 1)`; flags 0 mask the parity 1; 6 mod 8 against 0; `12w − 6`, `w ≤ ⌈log₂ m⌉ + 2`; option `4w − 2 + 3 ≤ 4(w + 1) − 2`, product `4(w₁ + w₂) − 2` | within the stated constants | none |
| 4.1 (i) | h = 0, …, 4 on all 0–1 inputs; h = 5, 6 on 2000 random inputs each; 1, 0, 1, 0; the empty relation | 0, 1, 3, 6, 10 layers; 1010 → 0101 → 0011 → 0011; a permutation under the empty relation | holds | N02 |
| 4.2 (ii)–(iv) | n = 0, 1; widths 0; keys (1, 0, 1) | `k + 7 + 6w_α + 8h + 4w_β`; `S ≤ n(1 + h)²/2`; `16h + 5`; `8w_ι + 24h + 8w_α + 14`; σ = (1, 0, 2) | below the stated bounds, against BooleanCircuitsAndBitArithmetic §§9.2, 9.3, 10.1 | none |
| 5.1 | negative costs through each rule; the wire | (here) costs 0, (wires) and (mix) add costs ≥ 0, (place) multiplies by r > 0, and a negative `a + b` in (mul) has a negative term, so only 0 is paid below 0; wire paid at `‖p − q‖·⌈log₂|Y|⌉` | holds | none |
| 5.2 Checks | f = 0; |Y| = 3, 4 | −∞; `2·ln 2 = 1.386 ≥ ln 3 = 1.099`; `2·ln 2 = ln 4` | consistent with ArithmeticTensorProductFormula §2.3, law (1) and its Check on wires | none |
| 6.1, 6.2 | constant workers; fetch at n_ex; exponents e, e + 1 | 1 taggable, 1/2 not; `u(π, 0)`; factor 2 | holds | none |
| 6.4 Check | flags `[j ≥ 10·r·E]` | a network has at least one row (pin is injective and there are exterior pairs); comparison of a code of at most 2h + 1 bits: at most 8h + 1 ≤ h² gates; a network exists, as `n_pg·n_ex ≤ 2k·E/q ≤ n_net·H/q` | holds | none |
| 7.1–7.3 | w ≡ 1; k = 1 | `f(y) = 1` with a = b = 0; return rail 2n, in general 2k·n | holds | none |
| 7.4 Check | d = ret | `2k·E/r^900 < E/r^500` as `2k < r^400` (k ≤ M ≤ R); the divisions are exact | holds | none |
| 8.1 meeting | k = 0, 1, 2 | Large_0(false) true; for k ≥ 2 the four conclusions give Large_k(false), and 1.2(ii) a scale | (F_k) ⇒ (F_(k+1)) for k ≥ 2 given the classes | R02 |
| 9.2 | h = 2, one σ, one column, three jobs; 400 random instances with h ≤ 5 | x = (0, 0, 1), totals 4 and 4, 6 and 6, 7 and 9; the bound held in every instance; `h²·ln(1 + 1/h) ≥ h − 1/2`, `h²·ln(1 − 1/h) ≥ −h − 1` | holds | C02 |
| 9.3 | ι = {0, 1}, d = (5, 7), a = (1), v = (5) and v = (7), n = 3 | a call with false source words passes the described test and is valid | fails as written; holds with the clause on src | R01 |
| 9.4 step 4 | sizes, columns, jobs | each of `2·m_in`, `T·n_pg + 1`, `C_t` at most `2^(2h)`; product at most `2^(4h+1) < 2^(10h)` | holds | none |
| RegretMinimizationAndEquilibria §2.3 (a), (b) | |J| = 1; 𝒮 = {{1, 2}}, ε = 1/2 | `e^y ≤ 1 + (1 + ε)·y` on [0, ε]; Φ_1 = 2, Φ_2 = 1.5 against 2.5; derivative `ln((1 + ε)/(1 − ε)) + ε/(1 − ε²)` recomputed | holds | none |
| 10.1 | two sites and a marked wire; marked and paid demands | no market; quotes 0 and γ | holds | none |
| 10.3 empty request | D = ∅, μ = 0, all w, b | ticket 1; one-term certificate of mass 0; code of at most `(|A| + 3)(1 + w + b)` bits | sound when B ≥ 2|A| + 6 | none |
| 10.4 Check | a–b cost 1, b–c cost 2 | `d_p(a, c) ≤ 3` | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices §3.1 | yes, on main | yes: P-closeness for integers P ≥ 0, the real case in its third bullet | |
| 2.1 | ArithmeticTensorPrices §3.6 (to be added) | not yet; the layer ends at §3.5 and no open head has a §3.6 | the planned statement covers (ii)–(vi) | C01 |
| 2.2 (remark) | ArithmeticTensorPrices §§6.1, 6.2 | yes | yes: tables with two exponents, trimming with `|R| ≤ 2^b` | |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.3 | yes, at its open head | yes: derivations on any set of situations with free constants and the bridge to circuits; the offset code; the option code | |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1, 5.2, 5.3, 6.1, 6.2, 7.2, 7.3 | yes | yes: the counts 5n − 3, 5n − 3, 4n − 3, `ab + (b − 1)(5a − 3)`, `8n² + 5n − 1` with the convention at 0, the numeral test with at most w gates | N04 |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4 | yes | yes: the merge sorts every cyclic rotation of a nondecreasing-then-nonincreasing input; the mirror form sorts every linear order with `h(h + 1)·2^h/4` comparators | |
| 4.1 | ComparisonSortingAndSelection §§4.1, 4.2 | yes, on main | yes: networks, the permutation of the output, monotone maps commute, the zero–one principle | |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3, 10.1 | yes | yes: the bounds `S·(k + 2w_k + 4h + 2 + 4(L + w_d))`, `S·(8L + 4w_d − 3)`, `Z₁ + Z₂ + 3w(M + Q)` | |
| 5.1 | ArithmeticTensorProductFormula §3.1 | yes, at its open head | yes: views, joins, products, push-forward, pull-back, atoms | |
| 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3 | yes | yes: layouts; exact prices on E over K, law (1), the wire value | |
| 8.1 | ArithmeticTensorProductFormulaPartIII 2.1 | yes, at its open head, as §2.1 | yes: flats, (F_E), (F_d) | R02 |
| 9.2 | RegretMinimizationAndEquilibria §2.3 (to be added) | not yet; the layer ends at §2.2 | the planned statement is sound; 9.2 does not follow from it | C01, C02 |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | yes | yes: the form without the tag | |
| 10.1, 10.4 | ArithmeticTensorPricesPartII §8.4 | yes, at its open head | yes: dual-test prices with value 0 at the zero object, (a) with `d_p(g_i, g_j) ≤ w_p(g) ≤ Σ_i d_p(a, g_i)`, (b), (d) | |
| 10.4 | ArithmeticTensorPrices §1.3 | yes | yes: (a) sup-norm transference | |
| 10.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes | yes: (i) signed binary digits | |

RegretMinimizationAndEquilibria §1.2 (Hedge, with the bound `log n/η + η·Δ²·T/8`) is cited by the planned §2.3 and is on main as described.

**The two planned sections.** ArithmeticTensorPrices §3.6: the layer "Integral determinants under two errors" defines P-closeness in its §3.1 and proves only symmetry, monotonicity and the sum of two; the calculus is on that layer's subject, in its generality (complex numbers, Gaussian integers), and `§3.6` is the next free id. RegretMinimizationAndEquilibria §2.3: the layer on matrix games ends at §2.2; (a) is a statement on its subject and is not a corollary of §1.2 (the additive term `ε·R·N/8` against `ε·v·N`, recomputed). CombinatorialDiscrepancy §1.2 gives the existence of balanced colourings by a random colouring and its scope excludes algorithms that find colourings, so (b), a statement about one sequential colouring, is not stated there. Neither section is stated in Mathlib, Tau Ceti or a roadmap I could search ("multiplicative weights" occurs only in the references of RegretMinimizationAndEquilibria and in PolicyGradientMethods).

**Duplication audit.** Searched the roadmaps on main and at the open heads for balance certificates, permutation calls, wire templates and paid functions: no match. The pinned Tau Ceti has no P-closeness and no bitonic network; `TauCeti.ComparatorNetwork` is in TauCeti/Combinatorics/ComparatorNetwork/Basic.lean. Every Mathlib name the README backticks exists at the pin: `Filter.Eventually.and` and `Filter.Eventually.mono` (Mathlib/Order/Filter/Basic.lean), `Nat.clog` and `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `SignType` (Mathlib/Basic/Sign/Defs.lean), `Tuple.sort` and `Tuple.eq_sort_iff` (Mathlib/Data/Fin/Tuple/Sort.lean), `IsStable` (Mathlib/Order/Monotone/Defs.lean). Sections 2.1, 4.1 and 4.2 are variants of supplier statements and each says how it differs (rationals; records under a relation with a key; encoded types with the library's constants); C03 asks the same of 3.1. No open pull request changes this roadmap, drops an id it cites or adds a second copy of it.

Overlap check: read BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, ArithmeticTensorPrices, ApproximationGuarantees; derivations, circuits, the bitonic merge and both forms of the sorting network, stable sorting and batched lookup: BooleanCircuitsAndBitArithmetic (cited here); comparator networks: ComparisonSortingAndSelection; P-closeness and tables: ArithmeticTensorPrices; dual-test prices: ArithmeticTensorPricesPartII; views, layouts, exact prices: ArithmeticTensorProductFormula; flats: ArithmeticTensorProductFormulaPartIII; nothing owned twice.

**Completeness.** Every section has a needs line, a status and locators; every layer its Dependencies paragraph. Every Check was evaluated and is true except the one of 9.3 (R01). The order of the layers is forced in part by the needs lines (6 after 1 to 3, 7 after 5 and 6, 8 after 1, 6 and 7, 9 after 3, 4 and 6, 10 after 2 and 3) and otherwise the roadmap's own; no layer is named after a source's chapter.

**Headline theorems** (from the Summary): the cut 2.2(i); the mirror network 4.1(i); exact deployment 9.4; the stamp class 10.3 and 10.4. Each is a section with the same hypotheses as in the Summary. There is no Lean file at the design stage.

Downstream use: the four classes of 8.1 (taken from the filed text and from Downstream consumers), 6 clauses: dimension bound → 8.1; (F_d) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → 1.2; Feedback → 6.4 (workers 6.1 with 3.2, plans 6.2, networks 6.3, closeness 2.1); Speed → 7.3 (fast functions 7.1, socket view 7.2, Paid 5.1); Trip → 7.4.
Downstream use: Deploy and the deployment class (9.4), 4 clauses: taggable worker → 6.1; tasks → 9.1; plans → 6.2; Large_k → 1.2.
Downstream use: the stamp class (10.3), 6 clauses: markets, requests, quotes → 10.1 with ArithmeticTensorPricesPartII §8.4; keys, forms, tickets → 10.2; balance → 2.2; gate bounds → 3.1; Offers and the order of N, D, L, H, B → 10.3; that it holds → 10.4.

**Copyright.** Compared 20 passages: ten of the manuscript at the locators above and ten docstrings of the library (Scale, Balance, CheckSpec, FeedbackSpec, SpeedSpec, TripSpec, TaskSpec, StampSpec, Paid, LoadTag). No sentence is reproduced; the longest shared runs are mathematical phrases of four or five words ("products of binary wires", "at every modular point"). The manuscript's sections 5, 6 to 8, 9, 10, 11 appear in Layers 2 and 10, 7, 1 and 7 and 9, 6 and 9, 3: no run in its order. The library is a set of modules, not chapters; Layers 1 to 10 draw on Scale; Near and Balance; Wire, Sign and CheckSpec; Sort; Paid; FeedbackSpec; SpeedSpec and TripSpec; Goal; TaskSpec and Deploy; StampSpec and Stamp, an order their imports force except for the places of Paid, Sort and the stamp files. No table, figure or data is taken over.

Source independence: 20 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 36 section locator lines; contents compared with ATG (table of contents) and with the module list of OAI26lib: independent.

Research link: the README and ATG Section 9 place the objects here in the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), whose flats ArithmeticTensorProductFormulaPartIII uses for arithmetic statements on elliptic curves; rests on the README's Summary and on ATG, an unrefereed preprint.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, Lean files read at commit 25d68c0; manuscript unrefereed). The field is mathematics (combinatorics of circuits and tensor prices). No cited author matches the pull request's author.

Filed text: 10 sections compared, with the preamble, the three additions and the end goal (board issue 40862); departures: none. The four filed layers are ten here, one for each filed section, with the statements unchanged. The filed addition to ComparisonSortingAndSelection is carried as a citation of BooleanCircuitsAndBitArithmetic §8.3, where that text now stands and whose second bullet is the filed clause. The filed addition "to §3.1" of ArithmeticTensorPrices is carried as its new §3.6 and the one "after §2.2" of RegretMinimizationAndEquilibria as its new §2.3, with the filed statements and routes. RegretMinimizationAndEquilibria §2.2 is in the filed needs only as the place of that addition. Statuses are as filed (T1, T2, and "stated; proved in a later part" for 5.2 and 8.1). The end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- The proofs under the T2 sections (3.3 rule (9) in general, the gate count of 9.3, 9.4, 10.4): I read the statements and the instances `deploy`, `deployAPI` and the stamp `API` class, not the files beneath them, and nothing was built. The design's account of which fields of the library's class of laws the stamp files use was not rechecked: I did not open the stamp folder beyond StampSpec.lean and Stamp.lean.
- The sections of Parts V to IX named in the status lines exist in those parts' filed texts on the board; the parts have no design yet, so the ids may change.
- The end-goal roadmaps named in the Summary are open pull requests; I checked that they exist under those names, not their statements.

Automatic checks set aside as false positives: the seven citations listed as found nowhere are the two planned sections and the five status-line citations of Parts V to IX, each accounted for above.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8454ed25ce390b837cbbeeb580be2524dd688d53", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
