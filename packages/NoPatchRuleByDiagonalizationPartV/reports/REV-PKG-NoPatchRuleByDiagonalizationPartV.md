<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42907#issuecomment-7955587707 -->
Review (claude) of 1797895

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources (the 15 sampled sections and five further passages, among them three docstrings of the Lean file, against the declarations and docstrings of OAI26lib; 1.1 against Batcher), none shared; largest share OAI26lib, 35 of 36 locator blocks; contents compared with the file list of OAI26lib (Shared/Batcher.lean and the folder Tensor/Diagonal): independent, the order of Layers 1–5, 7 and 8 being forced by the needs named above.

**Research link:** the README and ArithmeticTensorPricesPartII §8.1 place the host diagonal as input (a) of the diagonal argument of OpenAI's formal collection (openai/math, 2026) by which the patch rule fails; 1.1 is the bitonic sorter of Batcher (1968). Rests on the README and the suppliers read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the headlines are closed declarations of openai/math (Net.check_iff, checkSorted_iff, Cargo.steps_iff, verifier_count, Host.stepFlavor), unrefereed, which the decision covers. Field: finite combinatorics and circuit complexity, mathematics. Batcher: AFIPS Conf. Proc. 32, 1968, read on the author's page. No cited author is the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Degree and size" of 0.4 says the largest coefficient comes from (peak − gap/20)² in ch²; the largest coefficient is 15·(peak − gap/10)², from qh² in the site check

   The clause is in the second Check of 0.4 (`packages/NoPatchRuleByDiagonalizationPartV/README.md`, line 122): "the largest coefficient comes from (peak − gap/20)² in ch² (computed for all 48)". A reader who wants to reproduce the bound "at most 2002 digits" starts from the term the Check names and finds a smaller number than the true maximum, so the Check as written cannot be confirmed.

   I expanded every left side of Layer 0 with exact integers, substituting the bounds the sections name (d_S ≤ (L + ch)², d_Q ≤ (L + qh)², ℓ_p ≤ B(10^710), and so on). The largest coefficient of all is 15·(peak − gap/10)² ≈ 1.5·10^2001. It stands at the monomial T²·B(peak − gap/10 + 10^710) of the site check of 0.4: in ck(ℓ_p, 0, 3ℓ_p + 13; qh, d_Q) the factor d_Q·2^qh·ℓ_p·(k + k′ + 2) with k = 0 and k′ = 3ℓ_p + 13 contributes qh²·2^qh·(3ℓ_p² + 15ℓ_p). The largest coefficient in which (peak − gap/20)² enters is 10·(peak − gap/20)² ≈ 1.0·10^2001, at T²·B(peak − gap/20 + 10^613) in the cargo check of 0.2; the next is 5·(peak − gap/20)², in the step of the scan. Since 15·(peak − gap/10)² > 10·(peak − gap/20)², the clause is false. The rest of the Check is true: the degree in T is at most 2 everywhere, and the largest sum of coefficients has 2002 digits.

   The smallest change: replace the clause by "the largest coefficient is 15·(peak − gap/10)², from qh² in the site check of 0.4; (peak − gap/20)² in ch² enters with coefficient at most 10, in the cargo check of 0.2". Both values are the ones the recomputation gives.

**Summary.** The package needs one change before it is accepted: one clause of a Check in 0.4 says which of the 48 budget polynomials carries the largest coefficient, and an exact recomputation gives another one. Everything else I checked holds: the five Lean statements elaborate with `sorry` as the only warning and none closes under a one-tactic probe, the 35 source locator blocks name declarations that exist and state what the README states, every supplier section cited exists and states what is used, and the filed text is carried without departure. There are three small corrections and one format note, none blocking.

## C01 — The route of 3.2(a) applies totals per key to addresses that carry no order, while the cited section takes keys in a linear order

In the route of 3.2 (line 348), "(a) is the totals per key of BooleanCircuitsAndBitArithmetic §10.2, with the addresses as keys". That section (read at its open head) begins "Let κ_0 ≤ … ≤ κ_(N−1) be keys in a linear order". In 3.2(a) the set A of addresses has no order: only the letters have one, with the letters of one address consecutive. An implementer who follows the route has to supply the order.

The step is short and true: in an ascending array the positions of one address form an interval (if a_i and a_k have the same address and i ≤ j ≤ k, then so has a_j), so the addresses that occur are linearly ordered by the positions of their runs, and the array of keys is sorted for that order. Adding this sentence to the route makes it complete. For (b) nothing is missing: the addresses of 3.1 are ordered by their numbers. I checked (a) itself on 243,702 small cases (arrays of 1, 2 and 4 letters over two addresses, limits in {0, 1, 2}, every z within 1 of the running sums): no mismatch.

## C02 — For 2.2, 2.3(b) and 3.1–3.3 the lines "Proved in OAI26lib at …" name declarations that the library has only at a scale, while the sections state them for all L, ch and span

The Conventions say that "Proved in OAI26lib at …" means the statement of the section has a declaration with a closed term there (line 28), and that 2.1–2.4 and 3.1–3.3 hold for all natural numbers L, h, ch and span (line 24). In the library the check from the neighbours, the sorted check and the whole cargo file are stated at a scale: in D/HostNetwork.lean the network of `Net.check_iff` and `checkSorted_iff` is on 2^(s.L + h) positions for a scale s, and D/HostCargo.lean defines span and ch from the scale (OAI26lib, D/HostNetwork.lean, declarations Net.trace, Net.Check, Net.check_iff, checkSorted_iff; D/HostCargo.lean, span, ch, Cargo.steps_iff). So for these sections the library proves the instance at a scale, and the general statement rests on the route written in the README, which does not use the scale.

One sentence in "Reading the library" or in "Generality" would say it: for 2.2, 2.3(b) and 3.1–3.3 the library's declarations are the instances at a scale, and the statements for all L, ch and span are proved by the routes written here. Nothing in the statements changes. (Layer 1, 2.1, 2.4 and Layer 6 are general in the library as well.)

## C03 — The 21 lines that cite NoPatchRuleByDiagonalizationPartIV on *Needs:* lines and in Dependencies paragraphs write its sections without the section sign

On the *Needs:* lines of 0.1–0.5, 2.5, 3.1, 3.4, 4.1, 4.2, 4.5, 5.4, 7.1, 7.2 and 7.3 and in the Dependencies paragraphs of Layers 0, 2, 3, 4, 5 and 7, the citations read "NoPatchRuleByDiagonalizationPartIV 8.1", "NoPatchRuleByDiagonalizationPartIV 1.3, NoPatchRuleByDiagonalizationPartIV 1.4, …". The house form on these lines is the roadmap's name with a sign (§ or §§). Part IV is at present a package on the board only, neither on the roadmap repository's main branch nor in an open pull request there, so the section check has no text to read its ids against.

I tested how the form is read. With Part IV's README placed in a throwaway copy of the roadmap tree, the section check reports no problem for the README as it stands, and a control copy in which two of these ids are replaced by ids Part IV lacks (8.9 on the *Needs:* line of 0.1, 3.9 on that of 4.5) is reported as "NoPatchRuleByDiagonalizationPartIV §8.9: not in the README" and "§3.9: not in the README". So each id is read as Part IV's, and no edge is lost once Part IV is in the tree; the roadmap's name stands before every id, so none can be taken for a section of this roadmap. All 14 sections of Part IV cited (1.3, 1.4, 1.5, 1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 3.5, 4.1, 7.3, 7.4, 8.1) exist in its package README and state what is used (table below).

The correction is for the port: port this roadmap after Part IV, and restore the signs on these 21 lines then (`NoPatchRuleByDiagonalizationPartIV §8.1`, `NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5 and 1.8`). Until Part IV is in the roadmap repository the edges to it are not visible to the section check in either form.

## N01 — One line of `Suggested.lean` is longer than 100 characters

Line 42 of the module docstring has 101 characters; break it.

## Supplier citations

Every section of the README is new, so every cross-roadmap item of a *Needs:* line is listed. The roadmaps were read as they are now: ComparisonSortingAndSelection on main; NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII at the heads of their open pull requests; NoPatchRuleByDiagonalizationPartIV in its package on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.2, 0.3, 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.1, 0.2, 0.3, 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): precedence below h = 10^5000 at every scale; the case n = n′, b < b′ needs t < h and e ≤ h, here t ≤ 2 and e < 10^2003 |
| 0.4 | NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | as above |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form, phases m = 1..h, minimum on the smaller index when bit m is 0; sorts every linear order; depth h(h + 1)/2 |
| 1.1 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes | yes | output a permutation of the input; monotone maps commute |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | partner clause on 2^g·σ + ρ |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | stated for finite sets; the README says so and its own route is complete |
| 2.5 | NoPatchRuleByDiagonalization §§1.3 and 1.4 | yes | yes | derivability, presentations, easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5, 1.8 | yes | yes | connectives k + l + 1, selector k + l + m + 1, ∀ over I at #I·(k + 1), composition, equality len c·(k + l + 2); ck recomputed from them |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §§2.1, 3.5 | yes | yes | constructions; numbers ν injective |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes, for (b); for (a) after ordering the addresses by their runs | C01 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4, 3.5 | yes | yes | product k + l + 1, family #I·(k + 1), signed integers fast at 7n + 37, code order |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | n + 2 digits for |z| ≤ 2^n |
| 4.1 | NoPatchRuleByDiagonalization §1.3; NoPatchRuleByDiagonalizationPartIV §§2.1, 3.5 | yes | yes | |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | words Q_i(x, y) with k ≥ 1 and n ≥ ⌈log₂((len c + k)²)⌉ + 2q |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §§1.3, 2.2, 2.3, 3.3, 7.3 | yes | yes | option 3k + 1; product of #t factors in {−1, 0, 1} at #t·2(k + 6), which gives 12(2^qh + 1) at k = 0; requests easy at the cost of x and y |
| 5.3 | NoPatchRuleByDiagonalization §§1.3 and 3.1 | yes | yes | wirings, pin counts |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a), for every L |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast host: |F| ≤ 1, width B(50), cost B(10^1200) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 3.3, 7.4 | yes | yes | extension by 0 off the image of an easy injection with an easy inverse |
| 7.1 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | emissions; soups; the Comparison names values, and the signed counts follow from the same valid multisets |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §§4.1, 7.4 | yes | yes | exactly k slots when the set of coordinates is not empty; padding injective |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | small of type B: cap ≤ N·B(10^1000 − 10^899); fast of type B: width B(30000), cost B(10^600) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.3, 3.3, 7.4 | yes | yes | image test, equality with a constant, negation |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | q ≥ r = max(4, w) from its §7.2, k ≥ 1 |
| 7.4, 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity: at most cap rows, −D ≤ e ≤ 0, thresholds; signed counts |
| 8.1 | NoPatchRuleByDiagonalization §§3.1 and 4.2 | yes | yes | 3.1(a) regrouping; 4.2(b) the pin form gives HD_φ in every reading with the same host |

No statement or *Needs:* line relies on something named only in prose: the comparison of 4.4 with BooleanCircuitsAndBitArithmetic §§10.1, 10.3 and 10.4 is a comparison, not a need.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.3 budgets (9 bullets, 10 inequalities) | bounds substituted, exact integers | largest index on the left against the index on the right: payloads 10^612 + 10^600 < 10^615; packets 10^700 + 30000 < 10^710; κ: 2·10^700 < 10^710; width: 30000 < 10^6 (room 970000); plans: room gap/10 − gap/15 − 10^710 ≈ 3.3·10^898; block: room ≈ 5.0·10^898; weight: peak − gap/10 < 10^1020; logs: 10^710·T + 1 < 2^T and B(10^6) + 10^1001·T < B(10^610) | hold | none |
| 0.4 Check "Degree and size" | all polynomial left sides of Layer 0 | maximal degree in T: 2; largest sum of coefficients: 2002 digits; largest coefficient 15·(peak − gap/10)² (site check), then 10·(peak − gap/20)² (cargo check) | the clause on the largest coefficient is false | R01 |
| 0.4 Check "The ladder", 0.5 Check | rooms | 3.33·10^898, 5.00·10^898, 1.67·10^898, 8.33·10^897, gap/200 − 10^6; least polynomial room 30000 at 4 ≤ B(30000) | as stated | none |
| Layer 0, count | bullets of 0.1–0.5 | 4 + 11 + 10 + 6 + 17 = 48; 4 with a power of two of a large number on the right | as stated | none |
| 1.1 bitonic list | Λ_2 on (3, 1, 2, 0); all Boolean arrays for b ≤ 4; layer (0, 0) | trace (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3); 0, 1, 3, 6, 10 layers, all sorted; (0, 1) ↦ (0, 0); a layer keeps the multiset exactly when a ≠ j (b ≤ 3, values 0..2); minima always on the smaller index: (0, 2, 1, 3) | as stated | none |
| 1.2 traces by their steps | b = 0 (no layer); b = 2 | the only sequence with w_0 = x and the step law is the trace (induction on t) | holds | none |
| 1.3 partners | h < 4, s < 9, r < 2^h, j < 6 | identity holds in all cases; 5 ⊕ 1 = 4, 5 ⊕ 4 = 1, 5 ⊕ 8 = 13 | as stated | none |
| 2.1 networks and runs | depth 0; `flipBit` for j ≥ b | output X; the junk value i is never reached, the bit index being below b | definition determines the run | none |
| 2.2 check from the neighbours (`Network.check_iff`) | (L, h, d) = (1,0,1), (1,0,2), (1,1,1), (2,0,1), (0,1,2) on {0, 1}; (1,0,1) on {0, 1, 2}; random bit indices and updates; all families of traces | exactly one family passes for every input, the true one; `slot` sends (p, r) to r + 2^h·σ(p) with σ(p) = Σ p_j·2^j, so bit j ≥ h of a position is the coordinate j − h of p | holds; both directions | none |
| 2.3 sorter, `checkSorted_iff` | b ≤ 3, values 0..2 | output = input exactly for the ascending arrays; multiset kept | holds | none |
| 2.4 shift | b ≤ 5; (10, 11, 12, 13); test of bits 0..t | cyclic shift by one; (13, 10, 11, 12); wrong variant (13, 11, 13, 13) | as stated | none |
| 2.5 costs | formulas rebuilt from NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8 | ck = 2^h(ℓ(2k + 2) + 1) + d(2^h(ℓ(k + k′ + 2) + 1) + 1) + 1; sorter 4k + c + 3; shift (L + h)(k + 2) + 2k + 1 | agree | none |
| 3.2 the scan (`scan_iff`) | 243,702 cases (1, 2, 4 letters, two addresses, limits 0..2, z within 1 of the running sums); unsorted ((d,1),(d′,1),(d,1),(d′,0)); a negative limit at an absent address; b = 0; `i - 1` at i = 0 in `Fin (2 ^ b)` | no mismatch; unsorted: steps pass with z = (1, 1, 1, 0), total 2 > 1; negative limit: step holds, right side fails; b = 0: z_0 = amount ≤ ℓ; 0 − 1 = 2^b − 1 | holds; each hypothesis is needed | C01 (route only) |
| 4.1 weights | factors in {−1, 0, 1} | |product| ≤ 1 | holds | none |
| 4.3 admissibility, score | finiteness | finitely many families of plans, the sets being finite | definition | none |
| 4.4 cargo of plans | credit −2^span against at most N(2^qh + 1)κ ≤ 2^span requests; credit −1 with two requests | total ≤ 0 at a bit 1; at a bit 0, ≤ 0 exactly when no request lands; with credit −1 the total is +1 | holds; the Check excludes the wrong credit | none |
| 4.5 costs of presentations | costs rebuilt from NoPatchRuleByDiagonalizationPartIV §§2.2, 3.3, 3.4 | payload span + 37 + 3(B(10^612) + 1) + ā(B(10^611) + B(10^612) + 2) + 3; data 3B(10^9) + B(10^615) + 2; plans (2^qh + 1)(B(10^710) + 1); weight 12(2^qh + 1) | equal to the left sides of 0.3 | none |
| 5.1 sum of signs | a family with a zero weight; the toy of 5.3 | contributes 0 on both sides; nonzero product forces the site check everywhere | holds | none |
| 5.2 packing | (ℓ, n) = (2, 5), (2, 6), (3, 7); (2, 4) | reversal law and slot ℓ = 0 in all cases; at n = 2ℓ the pair of all-ones states is hot | as stated | none |
| 5.3 pin counts | hypercube {0, 1}², one-bit states, n = 3, 2^12 wirings; all signs 1; a random table in {−2, …, 2} | 17 at pin 0, 16 elsewhere; [i = 0] + Σ over the 16 families | as stated | none |
| 5.4 fastness | index of the left side of the host budget | peak + 10^9 and 10^1100 against 10^1200 | holds | none |
| 6.3 capsules | (2,2,2,2), (3,2,2,3), t = 0, (1,1,1,1) | 17 ≤ 81; 87 ≤ 2197; 1 ≤ 1; 2 ≤ 2 (counted by hand: 1 + 12 + 4; 1 + 18 + 60 + 8) | as stated; bound attained | none |
| 7.1 legal data | row against blank; specials | special 0 is 1 for a row and 0 for the blank; cap ≤ N·B(peak − gap/10) ≤ 2^span, D + 1 ≤ 2^span | injective; amounts | none |
| 7.4 the count | cap, i ≤ 3, at most 4 exponents in {−3, …, 0} | the three special totals are ≤ 0 exactly when #contents ≤ cap and e = −i, in all cases; tape length 2^(L+qh) = N·B(peak − gap/10) ≥ cap | holds | none |
| 7.5, 8.1 (`exists_fast_host_pinCount`, `hostDiagonal`) | dyadic and modulo m; a soup with no coordinate; quantifier order | Σ_i ω_φ(−i)([i = 0] + c_i) = 1 + S_φ in both readings; an empty set of coordinates forces zero charges and is covered by the Comparison of NoPatchRuleByDiagonalization §3.1; host before soup, input after | holds | none |

## Verified sound

- **Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartV/Suggested.lean` from the content checkout: five warnings "declaration uses `sorry`" (lines 143, 171, 188, 446, 457), nothing else. No `set_option`, no sorried definition, no `lemma`, every import exists at the pins.
- **Padding probe.** On a copy, each of the five `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | (exact?; done)`: none of the five closes. No declaration restates a definition, mirrors a Check or treats a boundary case.
- **Headline theorems.** The Summary names four: the checks from the neighbours (2.2 and 2.3(b): `Network.check_iff`, `checkSorted_iff`), totals per address (3.2(a): `scan_iff`), the pin form (7.5: `exists_fast_host_pinCount`) and the host diagonal (8.1: `hostDiagonal`). All are stated. The statements that name the host V (5.3, 5.4, the identification in 7.5 and 8.1) are named in the module docstring as not statable, with the reason: V reads states through presentations of products, families, options and sums, which no pinned library has.
- **Names.** All 49 declarations of the Lean file appear in the README, and every backticked name the README gives this roadmap is declared. The restated objects (readings, scales, the bit language, soups, hosts) have the same bodies as in the Lean file of NoPatchRuleByDiagonalization at its open head; `Soup.signedCount` is added, as the README says; the namespace differs, so no fully qualified name is shared. The elaborated signatures were compared with the README statements: every hypothesis is a binder of its own declaration.
- **Library declarations opened at the pins.** Tau Ceti `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`: `apply_append`, `exists_perm_apply`, `apply_comp_of_monotone`; `TauCeti/Combinatorics/SimpleGraph/Hamming.lean`: `hammingGraph`, `hypercube`, `hammingGraph_adj`, `hammingGraph_connected`. Mathlib: `Tuple.sort`, `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`), `List.Perm.eq_of_sortedLE` (`Mathlib/Data/List/Sort.lean`), `Fintype.sum_of_injective` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`), `Fintype.sum_bijective`, `Equiv.sum_comp` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`), `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`. Lean core at the pinned toolchain: `Nat.testBit_xor`, `Nat.xor_lt_two_pow`, `Nat.testBit_two_pow_mul_add`. `finFunctionFinEquiv` sends f to Σ f(i)·m^i and `finProdFinEquiv` sends (x, y) to y + n·x, which is what makes `slot` the flattening of 2.2.
- **Sources.** All 35 locator blocks of OAI26lib were checked by declaration name against the twelve files they name: no name is missing. For the 15 sampled sections I read the declarations themselves (OAI26lib, D/HostNetwork.lean: Net, Net.Check, Net.check_iff, sorter, CheckSorted, checkSorted_iff, shift, shift_output, Net.testCost, Net.Quick; D/HostCargo.lean: Addr, limit, charge, Fits, Letter.rank, Cut, Step, running, steps_iff, Cert, Check, check_iff; D/HostPacket.lean: Payload, Data, Packet, Plan, Allowed, Permitted, Admissible, score, post, give, allot, letters, permitted_iff, admissible_iff, fast_payload, fast_packet, fast_data, fast_plan, easy_letters, digits_weight; D/HostVerify.lean: State, Site, Check, sign, passed_iff, state_count, pair, pack, hot, table, verifier, verifier_fast, verifier_count; D/Jobs.lean: Capsule, profile_bound; D/HostSimulate.lean: blank, row, exterior, Legal, Session, exists_session, score_pinCounts, diagonal, stepFlavor). Each agrees with the README's statement in hypotheses and constants. Batcher: the bitonic sorter of 2^p numbers in p levels is on the page headed 309 and the sorting in p(p + 1)/2 levels on the page headed 310 (batcher1968 lines 427 and 554, running heads at lines 252 and 444). Both cited works are in the manifest.
- **Dependency check.** Output: `depcheck: 80 roadmaps, 296 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against 6bfa62fb5ecf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The citations of NoPatchRuleByDiagonalizationPartIV are outside what this run can read (C03); I resolved them by hand and by the simulation described there.
- **Supplier additions and gaps.** `additions.json` holds no addition, and the README has no gap and no "must provide" line. None is needed: every cited section states what is used.
- **Duplication.** Nothing the README states as its own is in Mathlib or Tau Ceti at the pins (a search of both libraries for the bitonic network, networks given by bit indices, the scan, soups, hosts and pin counts finds only `TauCeti.ComparatorNetwork` and the hypercube graph, which are cited, not restated). The bitonic network, cell-by-cell checking, two's complement and totals per key are cited from BooleanCircuitsAndBitArithmetic; 1.3 and 3.2 are the filed forms used here and say which section they specialise. The statement HD_φ is NoPatchRuleByDiagonalization §4.2's; this roadmap owns its route, as that roadmap's §4.3 says. No open pull request changes this roadmap or drops an id it cites, and main has no copy of it.
- Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII and ComparisonSortingAndSelection; shared objects and owners: the bitonic sorting network, cell-by-cell checking and totals per key (BooleanCircuitsAndBitArithmetic §§8.4, 3.4, 10.2, cited here); comparator networks (ComparisonSortingAndSelection §§4.1–4.2, cited); scales, soups, hosts and the statement HD_φ (NoPatchRuleByDiagonalization §§1.3, 3.1, 4.2, after ArithmeticTensorPricesPartII §8.1; cited, with the route owned here); constancy on the hypercube (NoPatchRuleByDiagonalizationPartII §5.1(a), cited).
- **Organisation.** The order of Layers 1, 2, 3, 4, 5, 7, 8 is forced by the needs (2.2 needs 1.3; 3.3 needs 2.2–2.4; 4.4 needs 3.1; 5.1 needs 2.3, 3.3 and 4.4; 7.4 needs 4.3 and 6.1; 7.5 needs 5.3 and 5.4; 8.1 needs 7.5). Layer 0, the separate cost sections, the place of Layer 6 and 7.5 are the roadmap's own. No sentence says that the roadmap follows a source.
- **Process residue.** No pull-request number, date, machine path, LaTeX delimiter or HTML anchor in the README or the Lean file.
- Downstream use: the host diagonal HD_φ in every reading (taken from the filed scope and from NoPatchRuleByDiagonalization §4.3, input (I1_φ)), 7 clauses: a scale → NoPatchRuleByDiagonalization §1.3, `Scale`; a fast host → ArithmeticTensorPricesPartII §8.1, `Host.Fast`; one host for every reading → 8.1 with 5.3; a soup small of type B → `Soup.SmallB`; fast of type B → `Soup.FastB`; an input x depending on the soup → 7.3; F_φ(x) = 1 + S_φ(x) → NoPatchRuleByDiagonalization §3.1(a) with 7.5, `Host.value`, `Soup.value`. In Lean: `hostDiagonal s` gives, for each φ, the body of `HostDiagonal φ` of the Lean file of NoPatchRuleByDiagonalization word for word (∃ F, F.Fast ∧ ∀ S, S.SmallB → S.FastB → ∃ x, F.value φ x = 1 + S.value φ x); no hidden hypothesis.
- Downstream use: the pin form (7.5), 4 clauses: fast host → 5.4; soup small and fast of type B → as above; pin counts C_i(x) → `Host.pinCount`; signed counts c_i(x) → NoPatchRuleByDiagonalization §3.1, `Soup.signedCount`.
- Filed text: 10 sections compared (the scope and conventions, and §§1–9, board issue 40750); departures: none. The statuses are carried (complete routes as "in full"; outlines for exactly 2.5, 3.4, 4.5, 5.4 and 7.2, the filed cost clauses; the two filed exceptions, the exact count b(b + 1)/2 and the finiteness clause of 6.2(iii), are kept). The filed citations follow their texts to the names they have now (the bitonic addition is BooleanCircuitsAndBitArithmetic §8.4; Part I §§2, 3, 5, 11 are NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1, 4.2; Part II §6(a) is NoPatchRuleByDiagonalizationPartII §5.1(a); Part IV §§1–3, 4(a), 7(c), 7(d), 8(a) are its Layers 1–3 and §§4.1, 7.3, 7.4, 8.1). The filed §3(b) is 3.2(b), with the more general 3.2(a) beside it. The end goal of the filed "Why it matters" opens the Summary. The clause of R01 is not in the filed text.

Source independence: 21 passages compared with 2 sources (the 15 sampled sections and five further passages, among them three docstrings of the Lean file, against the declarations and docstrings of OAI26lib; 1.1 against Batcher), none shared; largest share OAI26lib, 35 of 36 locator blocks; contents compared with the file list of OAI26lib (Shared/Batcher.lean and the folder Tensor/Diagonal): independent, the order of Layers 1–5, 7 and 8 being forced by the needs named above.

Research link: the README and ArithmeticTensorPricesPartII §8.1 place the host diagonal as input (a) of the diagonal argument of OpenAI's formal collection (openai/math, 2026) by which the patch rule fails; 1.1 is the bitonic sorter of Batcher (1968). Rests on the README and the suppliers read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the headlines are closed declarations of openai/math (Net.check_iff, checkSorted_iff, Cargo.steps_iff, verifier_count, Host.stepFlavor), unrefereed, which the decision covers. Field: finite combinatorics and circuit complexity, mathematics. Batcher: AFIPS Conf. Proc. 32, 1968, read on the author's page. No cited author is the pull request's.

## Not verifiable

- The library's proofs were read as text, not built. The six inequalities of Layer 0 that the library writes and the 42 reconstructed ones were checked here as inequalities (exact integers), not against goals printed by Lean, which the library does not print.
- The cost clauses 2.5, 3.4, 4.5, 5.4 and 7.2 are outlines by their filed status. I rebuilt the formulas of 2.5 and the presentation costs of 4.5 from the rules of NoPatchRuleByDiagonalizationPartIV; for 3.4, 5.4 and 7.2 I checked that the named budgets of Layer 0 dominate the terms the outlines name, not every step of the library.
- The Checks marked "computed" on random data (3.2 on 1600 arrays, 5.3 on six tables) were recomputed on my own samples and exhaustive small cases, not on the author's.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` names `Network.check_iff`, `checkSorted_iff`, `CheckSorted`, `sorter`, `slot`, `flatten` as openai/math does (lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean, Apache-2.0); statements agree in shape, binder and field names differ.
- Licence: the manifest classes raw files of the repository openai/math as an author's page (`packages/NoPatchRuleByDiagonalizationPartV/sources.toml`); the only other source is Batcher's paper on his own page at Kent State University.
- Port order: NoPatchRuleByDiagonalizationPartIV is a board package only; this roadmap cites 14 of its sections, so its port has to follow Part IV's (C03).
- Core key: `metadata.toml` has `core = true` under math.CO, as Parts I, II and IV have; BooleanCircuitsAndBitArithmetic and ComparisonSortingAndSelection, the closest roadmaps in subject, leave the key out.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1797895ae3050b5f78ea6ccc5b0a8f39294c9a4d", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
