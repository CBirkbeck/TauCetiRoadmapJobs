# Design report: DESIGN-NoPatchRuleByDiagonalizationPartV

`design of NoPatchRuleByDiagonalizationPartV: 9 layers, 35 targets, 40 tests, 0 gaps` (the worker's `design_summary`; `validate_plan` returns no problems).

## What the design covers

The fifth of the ten parts of NoPatchRuleByDiagonalization. It proves the first input of the diagonal argument, the host diagonal HD_φ, in every reading at once, with one host V. The layers are ordered by dependency (triage C7):

- **Layer 0, size budgets at a scale** (filed §9): the 48 inequalities, in five sections by what they budget (presentations of pins and headers; letters and certificates; packets, plans and requests; states, sites and the host; the simulation). Every cost clause closes with them, so they come first.
- **Layer 1, the bitonic list and its trace** (filed §1): Λ_b as layers (j, a), its sorting through BooleanCircuitsAndBitArithmetic §8.4 (C2), the characterisation of traces, and partners in aligned blocks.
- **Layer 2, networks on the hypercube checked from the neighbours** (filed §2): networks over any set α (G1) and any L, h (G2), the check and its uniqueness theorem, the sorter, the cyclic shift, and the costs (T2).
- **Layer 3, totals per address** (filed §3): letters, cargo, the scan (through BooleanCircuitsAndBitArithmetic §10.2), certificates, the cargo check, and its cost (T2).
- **Layer 4, packets, plans and the universal count** (filed §4): requests are NoPatchRuleByDiagonalizationPartIV §7.3's Q_m (C3).
- **Layer 5, the host** (filed §5): signs, packing, V, C_i(x) = [i = 0] + score(x, i) through the hypercube connectivity of Tau Ceti (C5), and fastness (T2, 5.4).
- **Layer 6, tapes, faithful emissions and capsules** (filed §6), scale-free.
- **Layer 7, the simulation of a soup** (filed §7), with the soup's coordinate supplied by NoPatchRuleByDiagonalization §3.1's Comparison (C4). It closes with **7.5, the reading-free pin form** (G3, final target F12).
- **Layer 8, the host diagonal in every reading** (filed §8), from 7.5 and NoPatchRuleByDiagonalization §4.2(b) (C1).

**Numbering.** Section N.m holds what the other parts cite as Part V §N(x) (x the m-th letter). Part IV's design uses the same rule. The exceptions are stated in the README Conventions: §9 is Layer 0, §5(c)(i) is 5.4, and 7.5 has no letter. Parts IX (§9) and X (§§6, 8) can therefore read their filed citations.

**Final targets of the triage.** F1 = 1.1–1.3, F2 = 2.1–2.2, F3 = 2.3–2.4, F4 = 3.1–3.3, F5 = 2.5 and 3.4, F6 = 4.1–4.5, F7 = 5.1–5.4, F8 = 6.1–6.3, F9 = 7.1–7.4, F10 = 8.1, F11 = Layer 0, F12 = 7.5.

## What was read

- The filed text, the triage target and its report.
- **NoPatchRuleByDiagonalization (Part I).**
  - Its package README and Suggested.lean, accepted at REV-PKG~2 (board branch of PKG-NoPatchRuleByDiagonalization): Conventions, 1.1, 1.3, 1.4, 3.1 (with its Comparison), 4.2, 4.3, 5.1 and the supplier contracts.
  - Its design README on the board.
- **NoPatchRuleByDiagonalizationPartIV.**
  - Its target and filed text.
  - Its design README at the head 45e6cc4 of the board branch chris-x23/DESIGN-NoPatchRuleByDiagonalizationPartIV. I read all of Layers 1–4, Layers 7–8, the Downstream consumers (which name this part for Layers 1–3, 4.1, 7.3, 7.4 and 8.1), the Scope and the contracts.
- **NoPatchRuleByDiagonalizationPartII:** its design README at a9b0904, 5.1(a) (constancy across coordinates).
- **BooleanCircuitsAndBitArithmetic** at #7729, head 65baa15 (`roadmaps show`): Conventions, 3.4, 3.5, 4.1, 4.2, Layer 8, Layer 10, Downstream consumers and Scope.
- **ComparisonSortingAndSelection** (main): §§4.1, 4.2 and the Tau Ceti contract.
- **ArithmeticTensorPricesPartII** at #6991, head 571f6d5: §8.1, all of it.
- **PlanarPricesInPositiveCharacteristic** at #7654, head 36ed10d: §2.4 (a_m).
- **ArithmeticTensorProductFormulaPartIV:** its board target, for the mirror form only.
- **OAI26lib at 25d68c0:** all thirteen files, read from the sources cache. The triage had fetched them through the sources service.
  - Batcher.lean was read whole.
  - In Tensor/Diagonal: HostNetwork, HostCargo, HostPacket, HostVerify, HostCodec, Jobs (statements), Soup, HostSimulate and Host were read whole; DSLLift at lines 200–291, SoupFast at lines 30–110 and 225–250, and DiskCable at neighbor_induct.
- **The pins.**
  - Tau Ceti: `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean` (namespace `TauCeti.ComparatorNetwork`: `apply_append` :162, `exists_perm_apply` :167, `apply_comp_of_monotone` :187) and `TauCeti/Combinatorics/SimpleGraph/Hamming.lean` (`hammingGraph` :64, `hypercube` :70, `hammingGraph_adj` :76, `hammingGraph_connected` :133).
  - Mathlib: `Tuple.sort` and `Tuple.monotone_sort` (Data/Fin/Tuple/Sort.lean :82, :97), `List.Perm.eq_of_sortedLE` (Data/List/Sort.lean :642), `Fintype.sum_of_injective` (Algebra/BigOperators/Group/Finset/Basic.lean :1043, additive form), `Fintype.sum_bijective` and `Equiv.sum_comp` (…/Finset/Defs.lean :720, :743, additive forms), `finFunctionFinEquiv` (Algebra/BigOperators/Fin.lean :577), `finTwoEquiv` (Logic/Equiv/Defs.lean :909) and `finProdFinEquiv` (Logic/Equiv/Fin/Basic.lean :330).
  - Lean core v4.37.0-rc1: `Nat.testBit_xor` and `Nat.testBit_two_pow_mul_add` (Init/Data/Nat/Bitwise/Lemmas.lean :658, :721).

## Decisions

1. **NoPatchRuleByDiagonalizationPartIV is cited at the ids of its design.** Part IV is not in the merge order and is not on main or in an open pull request, but its design exists on the board.
   - Its Conventions fix the rule "§N(x) is N.m", so the filed citations map mechanically: §1(c) → 1.3, §1(d) → 1.4, §1(e) → 1.5, §1(h) → 1.8, §2(a)–(d) → 2.1–2.4, §3(c)–(e) → 3.3–3.5, §4(a) → 4.1, §7(c) → 7.3, §7(d) → 7.4, §8(a) → 8.1.
   - Every id cited exists at 45e6cc4.
   - Moving Part IV's calculus down into this roadmap would plan a second time Part IV's headline (permissions at short addresses) and its whole calculus, so it was not done. Part IV must come before this roadmap; see the merge-order note below.
2. **Part I is cited at the ids of its accepted package**, following the triage's table: §2 → 1.3, §3 → 1.4, §5 → 3.1, §5(d) → 3.1(a) through 4.2(b), §11 → 4.2, §12(a) → 5.1(a). Fast hosts, and smallness and fastness of type B, are cited from ArithmeticTensorPricesPartII §8.1, which Part I's map also points to.
3. **Hypercube connectivity comes from Tau Ceti** (C5): `SimpleGraph.hammingGraph_connected` for `SimpleGraph.hypercube` L, with adjacency through `SimpleGraph.hammingGraph_adj`. Part II is not a supplier. Its design's 5.1(a) rests on the same library fact.
4. **The pin form is a section of its own (7.5)** at the end of Layer 7 (G3). 8.1 then needs only 7.5 and Part I §4.2. No section cites a later one.
5. **Generality.** 2.1–2.2 hold for any set α of values, and 2.1–2.4, 3.1–3.3 and Layer 6 for every L, h, ch and span; the scale's values are instances. 3.2 is stated for every linear order on letters in which the letters of one address are consecutive; the order of 3.1 is one, and the scan uses nothing else.
6. **No Lean names of this roadmap in the README** (the design stage writes no Suggested.lean). Proposed names live only in plan.json, and the Conventions say which statements the Lean file will hold: 7.5, 8.1, 1.1, 2.2, 2.4, 3.2, 6.1 and 6.2(iii), as the triage asks.

## The adversarial pass

Values computed by scratch scripts: exact integer arithmetic for Layer 0, and exhaustive or random enumeration for the others. In the table, abs(z) stands for the absolute value.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: sites σ, σ(ν(p, j)) = σ(p) ⊕ 2^j | L = 2, p = (1, 0) | σ(p) = 1, ν(p,1) = (1,1), site 3 = 1 ⊕ 2 | holds | witness added |
| Conventions: numbers of presented sets (Part IV §3.5) | amounts ±1 on span + 2 digits, span = 0, 1, 3 | number(1) = 1; number(−1) = 3, 7, 31 = 2^(span+2) − 1 | numbers do not order values | witness added; 3.2 stated for any order with consecutive addresses |
| 0.1–0.5, the 48 budgets | all 48, symbolically: each side a polynomial in T and B(i), bounds substituted | 48 of 48 certified; T-degree at most 2; largest coefficient sum has 2002 digits; least room 30000 (4 ≤ B(30000)); site room gap/40 − gap/50 − 10^6 (as filed); 4 after log₂ (rooms 1 for 10^710·T + 1 < B(1), large for the other three) | holds at every scale | route written via Part IV §8.1(b) with the grade (0, i₀, 2, C) |
| 0.1 negative control | L·n ≤ B(peak) | L·n = B(peak + 10^6): not certified | the +10^8 margin is needed | Check added |
| 0.2 certificates (:396) | leading terms | sorter index peak − gap/20 + 10^613 + 2·10^6; shift index peak − gap/20 + 10^614 + 10^6; room gap/20 − gap/30 − 10^614 − 10^6 ≈ 1.666·10^898 | holds | Check added |
| 0.4 ladder | rooms of :152, :236, :396, :126, :131 | 3.333e898, 4.999e898, 1.666e898, 8.333e897, 4.999e897 | least at the site, as filed | Check |
| 0.2 reconstructed forms vs Lean steps | :373, :426, :446, :481 | :373 = sum of sums 3(B(10^611) + 3(15 + L) + 5) + 5; :426 = 5(ℓ_a+3) + 4ℓ_a + 5(ℓ_m+3) + 1 + 3 = 9ℓ_a + 5ℓ_m + 33; :446 = 3(L+ch) + 4ℓ_a + 2; :481 sorter quick 4·1 + B(10^615) + 3 | agree with fast_addr, test_letter_le, test_step, Cargo.test | none |
| 1.1 Λ_b sorts, permutation, monotone maps | b = 0..4 all Boolean arrays; b ≤ 3 all permutations; (3,1,2,0) at b = 2 | trace (1,3,2,0), (1,0,2,3), (0,1,2,3); lengths 0,1,3,6,10 = b(b+1)/2 ≤ b² | holds | none |
| 1.1 identification with BCBA §8.4 directed comparators | b ≤ 3, values {0,1,2}, all arrays | layer = composition of its 2^(b−1) directed comparators, every array | holds | written in 1.1 |
| 1.1 plausible wrong model (no direction bit) | strides of Λ_2 with min always at the smaller index, (3,1,2,0) | ends at (0,2,1,3) | not sorted | non-example Check |
| 1.2 traces by steps | b = 0 | only (x) | holds | none |
| 1.3 partner identity | h < 4, s < 9, r < 2^h, j < 6 | all agree; i = 5, h = 2: j = 0 → 4, j = 2 → 1, j = 3 → 13 | holds for all naturals s | cited to BCBA §8.4, route through Lean core digits |
| 1.3 wrong model i + 2^j | i = 5, j = 0 | 6 vs 4 | excluded | non-example |
| 2.2 check from neighbours, iff | (L,h,d) = (1,0,1), (1,0,2), (1,1,1), (2,0,1), (0,1,2) with α = {0,1}; (1,0,1) with α = {0,1,2}; random j_t and random update tables; all families of traces enumerated | for every input exactly one family passes, the true one | holds, any α, L = 0 included | G1/G2 generality |
| 2.2 wrong model (cross partner read in own trace) | L = 1, h = 0, exchange layer | true traces (x0, x1), (x1, x0); own-trace reading needs v(1) = v(0) | rejects truth when x0 ≠ x1 | non-example Check |
| 2.3 sorter: R_d = X iff ascending, multiset kept | b ≤ 3, values {0,1,2}, all arrays | equality exactly at ascending arrays; multisets equal | holds | none |
| 2.3 without v(d) = y | unsorted input, true traces | the check alone passes | sorted check needs the clause | Check |
| 2.4 shift output X(i⁻) | b = 0..5 | (10,11,12,13) ↦ (13,10,11,12); b = 0 gives X(0) = X(2^0 − 1) | holds | none |
| 2.4 wrong model (bits 0..t) | b = 2 | (13,11,13,13) | not a rearrangement | non-example |
| 2.5 cost formulas | h = 0, d = 0 | ck = ℓ(2k+2) + 2: one equality ℓ(2k+2), ∀ over one element +1, one ∧ +1 | consistent with Part IV §§1.4, 1.8 | none (T2 outline) |
| 3.1 consecutive addresses | lexicographic order by (number of address, number of amount) | l ≤ m ≤ n, equal addresses at l, n force m's | holds | API bullet |
| 3.2 scan iff | 1600 random ascending arrays of 1, 2, 4, 8 letters, 3 addresses, limits 0/1/0, amounts −2..2; 5 perturbations each | steps hold exactly for the running sums and exactly when the totals fit | holds | none |
| 3.2 last run at position 0 | ((d,0),(d′,2)), ℓ(d′) = 1 | the bound at i = 0 reads z_1 = 2 > 1; steps fail, no fit | holds | Check |
| 3.2 without "ascending" | ((d,1),(d′,1),(d,1)), limits 1, z = (1,1,1) | every step holds; total at d is 2 > 1 | the hypothesis is needed | non-example Check |
| 3.2 degenerate b = 0 | one letter | 0⁻ = 0; z_0 = amount ≤ ℓ | holds | Check |
| 3.3 cargo check | L = ch = 0 | certificate (y, (z_0), ((y_0, z_0))); check says z_0 = amount(y_0) ≤ ℓ | equals fitting | Check |
| 3.4 cost | constituents vs 0.2 | see 0.2 rows | consistent | none (T2) |
| 4.4(i) permitted iff charge ≤ 0 | credit −2^span vs requests at most N(2^qh + 1)κ ≤ 2^span (0.3) | x(q) = 1: total ≤ 0; x(q) = 0: total = number of requests at q | holds | none |
| 4.4(i) wrong credit −1 | two requests at a processor with bit 1 | total +1 | permitted family rejected | non-example Check |
| 4.3 finiteness of score | families of plans | Plan is a finite type (presented) | finite sum | none |
| 5.2 reversal and middle zero | (ℓ, n) = (2,5), (2,6), (3,7), all pairs of words | reversal law holds; slot ℓ is 0 | holds | Check |
| 5.2 2ℓ = n | ℓ = 2, n = 4 | pair(11, 11) = 1111, the hot contents | 2ℓ < n needed | non-example Check |
| 5.3 pin counts | the 2-cube, states {0,1} by one bit, n = 3, all 4096 wirings, 4 random integer sign tables | (C_0, 1 + Σ) = (12, 12), (4, 4), (−19, −19), (6, 6); (C_(i≠0), Σ) = (11, 11), (3, 3), (−20, −20), (5, 5) | holds | Check |
| 5.3 connectivity | L = 0 | one processor; trivially all hot or none | holds | none |
| 5.4 fastness | abs(V) ≤ 1 | weights in {−1, 0, 1}, table values [i = 0] or sign or 0 | holds | none (T2) |
| 6.1 tapes | #I = 4, #α = 2, none last; #I = 0 | 15 ascending tapes, 15 contents, 15 multisets of at most 4; 1, 1, 1 | holds | Check |
| 6.1 without ascending | (a, none), (none, a) | equal contents, different tapes | hypothesis needed | non-example |
| 6.2(i) recovery | jobs 0, 1, 2, keys 0, 1, 0, two states, emit as in the README | 15 = 1 + 3·2 + 2·4 aggregates, pairwise distinct | holds | Check |
| 6.2 nonempty emissions | an empty emission | ∅ and {j} give aggregate 0 | hypothesis needed | non-example |
| 6.2(iii) finiteness | J, St(j) finite | bijection from the finite set of (p, c) onto the valid multisets | holds (not in the library's statement, as filed) | none |
| 6.3 capsule count | (#K, e, #Q, t) = (2,2,2,2), (3,2,2,3), (2,2,2,0), (1,1,1,1) | 17 ≤ 81, 87 ≤ 2197, 1 ≤ 1, 2 ≤ 2 (attained) | holds, sharp at (1,1,1,1) | Check |
| 7.1 legal data | padding injectivity; specials | row special 0 is 1, blank 0; lengths at most ā ≤ span (0.5) | injective | none |
| 7.1 cap at one processor | cap at every processor | totals #contents − N·cap, exponent tied to −N·i | wrong model excluded | non-example Check |
| 7.3 session | parameters of Part IV §7.3 | k̄ ≥ 1; q̄ = B(30000) ≥ max(4, q̄) since 4 ≤ B(30000); L ≥ ⌈log₂ κ⌉ + 2q̄ (0.3, room 970000 in index) | hypotheses met | none |
| 7.4 specials | cap, i ≤ 3; multisets of at most 4 exponents in −3..0 | totals ≤ 0 iff #contents ≤ cap and e = −i: all cases agree | holds | Check |
| 7.4 tape room | tape length vs cap | 2^(L+qh) = N·B(peak − gap/10) = bound of type B | every valid multiset fits | Check |
| 7.4 C4: soups without coordinates | C empty | padding to ā slots impossible (Part IV 4.1 Check); Part I §3.1 Comparison adds one coordinate, threshold 0, no charge: same valid multisets, c_i | resolved | Layer 7 opening |
| 7.5 / 8.1 order of quantifiers | V before S | x depends on S only | as Part I §5.1(a) needs | Checks |
| 8.1 two readings | dyadic and modulo m | Σ 2^(−i)([i=0] + c_i) = 1 + S_φ; C_0 = 1 + c_0 = 1 + S_φ (Part I §3.1(b)) | same V, same x | Check |

**The other items of the pass.**

- *Context.* No Lean file is written at the design stage. The README fixes the standing hypotheses of each statement in its sentence: a scale in Layers 0, 4, 5, 7 and 8 and in 2.5 and 3.4; a linear order in Layer 1 and 2.3; "small and fast of type B" in Layer 7.
- *Vacuity.*
  - 2.2 quantifies over all families of traces, but its conclusion ties them to the network's run.
  - 6.2(iii) needs every valid multiset to satisfy (ii)'s hypothesis; without that the sum over valid multisets would not be covered.
  - 7.5 and 8.1 mention V, the roadmap's own host.
- *Interfaces.* The comparison of 4.4 with BooleanCircuitsAndBitArithmetic §§10.1, 10.3 and 10.4 is prose, not a need (C6).

## Duplication by object

- **Comparator networks.** Tau Ceti has `TauCeti.ComparatorNetwork` with the permutation and monotone-map facts; 1.1 cites them. Nothing bitonic is in Tau Ceti or Mathlib (`grep -i bitonic` at the pins: none). BooleanCircuitsAndBitArithmetic §8.4 owns the network; 1.1 writes only the identification of a layer (j, a) with its comparators, which the triage asks for (C2).
- **Hypercube.** Tau Ceti `SimpleGraph.hammingGraph_connected` is cited and not restated (C5).
- **Sorting tuples.** Mathlib `Tuple.sort`, `Tuple.monotone_sort` and `List.Perm.eq_of_sortedLE` are cited. 6.1, a statement about tapes with a padding symbol, is not in Mathlib as such. It is a two-line corollary of those lemmas, kept as filed because NoPatchRuleByDiagonalizationPartX cites it.
- **Totals per key.** BooleanCircuitsAndBitArithmetic §10.2 is cited. 3.2 is its cyclic specialisation, with the bound for the last run checked at position 0, which is not in §10.2.
- **Cell-by-cell checking.** BooleanCircuitsAndBitArithmetic §3.4 is stated for finite sets of values. 2.2 needs every set α (the hosts' states, packets and letters are finite, but the triage asks for any α, G1), so 2.2 reads §3.4's induction at that generality.
- **Ownership searches** (`roadmaps grep --readme-only`, main and 430 open heads, today):
  - `bitonic`: only BooleanCircuitsAndBitArithmetic #7729.
  - `[Hh]ost diagonal`: only ArithmeticTensorPricesPartII §8.1(a) and PlanarPricesInPositiveCharacteristic §2.4 (a_m), with locators only.
  - `checked from the neighbou`, `running sums? per`, `faithful(ly)? emi`: no match.
  - `universal (signed )?count` and `cyclic shift`: unrelated uses only (Hall algebras, surface maps, words).
  - The board's open designs and targets were compared by the triage (no merge). Part IV's and Part II's designs were re-read here: neither plans sorting on the cube, a cargo check or a host.
- **Ownership against open pull requests** was checked as above, with the tools of the brief.

## Notions moved down, proposed Part IIs, gaps

- Notions moved down from later roadmaps: none.
- Proposed Part IIs: none.
- Gaps: none (`gaps` is empty in plan.json). Every prerequisite is a pinned declaration, a section of NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIV, BooleanCircuitsAndBitArithmetic, ComparisonSortingAndSelection or ArithmeticTensorPricesPartII, or an earlier section here.

## Sources

- **OAI26lib** is the only source, under one key. `sources.toml` keeps the key, its URL, hash and licence class. Its `cited_for` now lists the 35 design sections; its locator and version note say that the thirteen files were read at 25d68c0 and that the README cites them by declaration.
- **Locators.** Every declaration named in a locator of the README or of plan.json (590 declarations of the 13 files) was checked to exist at that commit, namespace suffix included.
- **Budgets.** The 48 budget lines of the filed §9 were mapped to the declarations whose proofs contain them (fast_pinCodec … exists_session). All are `diag_bound` steps; six are statements or explicit `have`s.
- **Not cited, as filed:** the two write-ups the docstrings name ("the stabilizer-rank reference" in Host.lean; "VP and VNP differ over every field" in Batcher.lean). No statement needs them.
- **Unread sources:** none. No `needs-references.toml` was written.

## Dependency check

```
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 264 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

## Section check

`gate --sections` prints 55 lines, all of the form "UNRESOLVED: … NoPatchRuleByDiagonalization §… / NoPatchRuleByDiagonalizationPartIV §…: no roadmap has that name". Neither roadmap is on main or in an open roadmap pull request: Part I is an accepted board package at merge order 526, and Part IV is a board design. The check reads citations only against main and open heads, so no README edit can clear these lines. It reports no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no line for BooleanCircuitsAndBitArithmetic, ComparisonSortingAndSelection or ArithmeticTensorPricesPartII.

Proof that the citations resolve:

- I cloned content main (fede61a) into scratch and wrote in four READMEs: Part I's package README, Part IV's design README at 45e6cc4, BooleanCircuitsAndBitArithmetic at 65baa15 and ArithmeticTensorPricesPartII at 571f6d5. Then I added this README.
- `check_sections.py --roadmap NoPatchRuleByDiagonalizationPartV` printed `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
- Negative control: renaming Part IV's heading 7.3 brought back three UNRESOLVED lines, at the three sections citing it.
- The scratch tree was deleted afterwards.

## Other local checks

The worker's own checks were run with its Python:

- `gates.scan_process_residue`, `scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`: no hit each. `readme_targets` counts 35.
- `depgraph.sign_problems`: none. The known names were taken from ORDER.txt and the content folders, plus the four supplier READMEs.
- `lanes.design.validate_plan`: none.
- `gates.manifest_text_problems`: none. The version note has 829 characters.
- `roadmaps resolve`: only the Part I and Part IV citations (above); no Lean name found nowhere.
- `roadmaps overlaps`: no other open pull request changes the suppliers, and none drops an id this README cites (ComparisonSortingAndSelection, BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII). The tool refuses this roadmap's name at the design stage.

## Merge order and notes for the maintainer

- **Placement.** This roadmap needs, earlier in the order:
  - ArithmeticTensorPricesPartII (521);
  - NoPatchRuleByDiagonalization (526);
  - BooleanCircuitsAndBitArithmetic (547), where the gate places it;
  - ComparisonSortingAndSelection (main);
  - NoPatchRuleByDiagonalizationPartIV, which is not yet in the merge order (design on the board branch chris-x23/DESIGN-NoPatchRuleByDiagonalizationPartIV, head 45e6cc4).

  The gate places this roadmap after BooleanCircuitsAndBitArithmetic because Part IV is unknown to it. The intake should insert it after Part IV once Part IV's design is accepted, and the citations of 2.5, 3.1, 3.4, 4.1, 4.2, 4.5, 5.4, Layer 0 and Layer 7 should be re-checked against Part IV's accepted ids.
- **Section check.** The 55 UNRESOLVED lines will stay until Part I and Part IV reach main or an open roadmap pull request.
- **Part I's pointer (C9).** NoPatchRuleByDiagonalization §1.4 says the calculus "(…, sorting)" is written by Part IV. The sorting of the argument is written here (Layers 1–3), and Part IV's design says it has none. That pointer is for Part I's maintainers.
- **Part II.** The filing's citation of Part II §6(a) is replaced by the Tau Ceti lemma (C5). Part II's design states the same fact as its 5.1(a) from the same lemma.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope, statuses T1/T2, exceptions | Conventions (Routes, Reading the library, Numbering); 1.1 (count b(b + 1)/2 vs the library's b²); 6.2 (finiteness of (iii)) | reworded; statuses carried as "Route detail: in full" / "an outline" |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; Part I cited by its package ids; Part II §6(a) replaced by Tau Ceti (C5); "the addition to ComparisonSortingAndSelection carried in BCBA §8 (a new §4.6)" follows the text to BooleanCircuitsAndBitArithmetic §8.4, its home (C2) |
| Notation and conventions | Conventions | reworded |
| §1 (Λ_b, trace) and (a) | 1.1 | reworded (route through BooleanCircuitsAndBitArithmetic §8.4, C2) |
| §1(b) | 1.2 | same |
| §1(c) | 1.3 | cited: BooleanCircuitsAndBitArithmetic §8.4 (second clause; there for the network's indices, here for all naturals s, with a digit route) |
| §1 Check | 1.1 Checks | same |
| §2(a) | 2.1 | same |
| §2(b) | 2.2 | reworded; stated for every L, h (G2) and every set α (G1); the filed form at a scale is the instance |
| §2(c) | 2.3 | same |
| §2(d) and Check | 2.4 | same |
| §2(e) | 2.5 | same (T2) |
| §3(a) | 3.1 | reworded (every L, ch, span) |
| §3(b) and Check | 3.2 | reworded (every order with consecutive addresses; the filed order is one) |
| §3(c) | 3.3 | same |
| §3(d) | 3.4 | same (T2) |
| §4(a) | 4.1 | same |
| §4(b) | 4.2 | cited: NoPatchRuleByDiagonalizationPartIV §7.3 for the requests Q_m (C3); allowed, headers, tags, permitted the same |
| §4(c) | 4.3 | same |
| §4(d) | 4.4 | same; the comparison with BooleanCircuitsAndBitArithmetic §§10.1, 10.3, 10.4 kept in prose (C6) |
| §4(e) | 4.5 | same (T2) |
| §5(a) | 5.1 | same |
| §5(b) | 5.2 | same |
| §5(c), the host and (ii) | 5.3 | reworded: the filed citation of Part II §6(a), which the section check refuses (Part II is neither on main nor ordered), is replaced by Tau Ceti `SimpleGraph.hammingGraph_connected` (C5) |
| §5(c)(i) | 5.4 | moved (its own section; T2) |
| §6(a) | 6.1 | same |
| §6(b) | 6.2 | same (finiteness of (iii) carried as filed) |
| §6(c) | 6.3 | same |
| §7, opening | Layer 7 opening | reworded: "a soup has a coordinate" supplied by NoPatchRuleByDiagonalization §3.1's Comparison (C4) |
| §7(a) | 7.1 | same |
| §7(b) | 7.2 | same (T2) |
| §7(c) | 7.3 | reworded: the route cites NoPatchRuleByDiagonalizationPartIV §7.3 without restating it (C3) |
| §7(d) | 7.4 | same |
| §8 | 8.1 | reworded: route through NoPatchRuleByDiagonalization §4.2(b) (C1); "Part I §11" is §4.2, "Part I §5(d)" is §3.1(a) |
| §8 Check | 7.5 and 8.1 Checks | same; "Part I §12(a)" is §5.1(a) |
| §9 and its Check | Layer 0 (0.1–0.5) | moved first (dependency order, C7); the 48 inequalities as filed, cited by declaration rather than line (C8) |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded; "PlanarPricesInPositiveCharacteristic §1(b)(a_m)" is its §2.4 (a_m) at #7654 |
| Known sources | sources.toml (OAI26lib), References | same |

## Beyond the filed text

- The reading-free pin form as a section of its own (7.5, G3).
- The general forms: 2.1–2.2 over any set α; 2.1–2.4, 3.1–3.3 and Layer 6 for every L, h, ch and span; 3.2 for every order in which the letters of one address are consecutive.
- The identification of a layer of Λ_b with its directed comparators (1.1), and the digit route of 1.3 for all naturals s.
- Checks:
  - the direction bit;
  - layers as comparators;
  - partners and the i + 2^j non-example;
  - exhaustive checks from the neighbours, and the exchange layer;
  - the shift testing one bit too many;
  - the sorted check without its last clause;
  - the order of (d, 1) and (d, −1);
  - the last run at position 0, the unsorted array, one letter;
  - the credit of −1;
  - 2ℓ = n;
  - the toy host on the 2-cube;
  - tapes, jobs and capsule counts;
  - one processor carrying the cap;
  - the specials;
  - the order of quantifiers and the two readings;
  - the rooms of Layer 0.
- The Downstream consumers and supplier contracts, the Conventions witnesses (sites, numbers), and the Lean plan in Conventions.

## Doubts about the filed text

- **§7 says "a soup has a coordinate".** That is true of the formal library's soups (Soup.coord_ne) but not of the soups of ArithmeticTensorPricesPartII §8.1 that Part I cites, which may have none. Part IV §4.1's padding needs a coordinate. The route takes one from NoPatchRuleByDiagonalization §3.1's Comparison (C4); no filed statement changes.
- **The addition to ComparisonSortingAndSelection does not exist.** The filing cites "the addition to ComparisonSortingAndSelection carried in the Needs of BooleanCircuitsAndBitArithmetic §8 (a new §4.6)". BooleanCircuitsAndBitArithmetic states the bitonic networks in its own §§8.3–8.4 and records that they belong in ComparisonSortingAndSelection Layer 4. The citation follows the text to §8.4 (C2).
- **The filed Status lists two exceptions** to "every theorem has a closed term in the library": the count b(b + 1)/2, and the finiteness of §6(b)(iii). Both were confirmed:
  - length_layers proves the bound b², and the count Σ_(a ≤ b) a = b(b + 1)/2 is the depth that BooleanCircuitsAndBitArithmetic §8.4 states;
  - tally is stated with finsum.

  Every other named declaration exists at 25d68c0.
- No filed statement was found false.
