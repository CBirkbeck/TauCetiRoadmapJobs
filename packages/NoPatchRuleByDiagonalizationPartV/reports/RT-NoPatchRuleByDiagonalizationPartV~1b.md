<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42907#issuecomment-7960543174 -->
Red team round 1 pass b (claude) of 60a0e49

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources (the module docstrings of HostSimulate, HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and Batcher.lean and two declaration docstrings against the layer openings, the routes of 1.1 and 7.3 and the Checks of 7.3; Batcher p. 310 against 1.1), none shared beyond a statement of a dozen words; largest share OAI26lib, 35 of 36 locators; contents compared with OAI26lib: Layers 1–5 and 7 correspond to the files Batcher, HostNetwork, HostCargo, HostPacket, HostVerify and HostSimulate in their import order, an order the needs force (2.3 on 1.1, 3.3 on 2.2–2.4, 4.4 on 3.1, 5.1 on 4.4, 7.4 on 4.3, 7.5 on 5.3, 8.1 on 7.5), while Layer 0 gathers the budgets of five files, the cost clauses are sections of their own, and Layers 5, 6, 7 and 8 each draw on several files: independent.

**Research link:** the host diagonal is the first input of the failure of the patch rule (NoPatchRuleByDiagonalization §5.2), which the README's Summary places before the planned statements on divisor classes on surfaces over finite fields and on zeros, rank and Ш; Layer 1 is Batcher's bitonic sorting (Batcher, 1968). Rests on the README and on batcher1968.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, every headline being carried by OAI26lib alone (openai/math, Tensor/Diagonal, unrefereed, read at commit 25d68c0); field: mathematics (combinatorics, circuit complexity); Batcher, AFIPS Conf. Proc. 32 (1968), read on the author's page, carries 1.1 only.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 4.2, 5.2 and 7.2 use length bounds of presentations that are established only in later sections, and for 4.2 and 5.2 those later sections depend on the section that uses the bound

   An implementer who follows the `*Needs:*` lines cannot build 4.2 or 5.2: each needs a fact whose only proof in the README lies downstream of it, so the needs of the sections, read with what the sections really use, contain two cycles that the lines hide.

   - In 4.2 (line 419) the requests are words of {0, 1}^L, which needs ⌈log₂ κ⌉ + 2q̄ ≤ L with κ = (ℓ_D + k̄)²; 4.2 takes this "by 0.3", and 0.3 (line 84) assumes ℓ_D ≤ B(10^620) as a named bound. The README proves that bound only as the fastness of the presentation of data in 4.5 (line 462), and 4.5 needs 4.4, which needs 4.2. So 4.2 → 4.5 → 4.4 → 4.2. (The formal library has the other order: fast_data stands before requests_le in D/HostPacket.lean.)
   - In 5.2 (line 502) the pairing needs 2ℓ < n, taken from 0.4, which assumes ℓ ≤ B(peak − gap/40) for the length of the presentation of states (line 104). That bound is no stated target at all: it occurs once, inside the outline of 5.4 (line 541, "states and sites are fast with costs B(peak − gap/40) and B(peak − gap/50)"), and 5.4 needs 5.3, which needs 5.2. So 5.2 → 5.4 → 5.3 → 5.2. (In D/HostVerify.lean, fast_state and length_ok stand before pair.)
   - In 7.2 (lines 651–653) the route uses the fastness of the headers at cost B(10^9), which is 0.1, and closes with the inequality of 0.5 that assumes ℓ_D ≤ B(10^620), which is 4.5; the `*Needs:*` line lists neither 0.1 nor a section giving the bound on ℓ_D. No cycle here, only two missing edges.

   There is no cycle in the mathematics: a length is a sum of lengths (NoPatchRuleByDiagonalizationPartIV §2.1) and needs none of the cost clauses. The smallest repair states the two length bounds where the presentations are defined and cites them from there:

   - in 4.1, add the statement "the presentation of data has length ℓ_D ≤ B(10^620)" (the lengths of NoPatchRuleByDiagonalizationPartIV §2.1 add, and their sum is at most the left sides of the inequalities "payloads" and "data" of 0.3), add 0.3 to the `*Needs:*` of 4.1, and let 4.2 take the bound from 4.1;
   - in 5.1, add "the presentation of states has length ℓ ≤ B(peak − gap/40)" (the lengths of a plan, a trace and a certificate, bounded by the left sides of "plans" of 0.3, "certificates" of 0.2 and "states" of 0.4), add 0.2, 0.3, 0.4 and NoPatchRuleByDiagonalizationPartIV §2.1 to the `*Needs:*` of 5.1; 5.2 already needs 5.1;
   - in 7.2, add 0.1 and 4.1 to the `*Needs:*` line and to the Dependencies paragraph of Layer 7.

   Tested on the instances: 4.1 then needs 0.3, 2.2, 3.1 and suppliers only, and 5.1 needs 0.2–0.4, 2.3, 3.3, 4.3, 4.4, none of which needs 4.2, respectively 5.2, through 4.5 or 5.4; I checked that the length of data, 1 + (3L + 2) + (4·span + 8 + ā(2·span + 3)), is below the left side 3B(10^9) + B(10^615) + 2 of the "data" inequality with the bounds of 0.3 substituted. The statuses do not change: both bounds are counts, with routes in full, and the cost clauses 4.5 and 5.4 stay outlines.

**Summary.** One finding (P2), on the order of building: three sections use a bound on the length of a presentation that is proved only further down, twice in a section that itself depends on the section using it. One small correction. Every statement, Check, Lean signature, supplier citation and source locator that I could compute or open was found correct; the values are in the tables below.

## C01 — The Check "The ladder" of 0.4 gives, for the letters, the room of the inequality, not the distance between two rungs

In the Check of 0.4 (line 121) the five figures are announced as "the rooms between the indices" along the ladder. Four of them are both the difference of consecutive rungs and the room of the corresponding inequality: gap/10 − gap/15 ≈ 3.3·10^898, gap/20 − gap/30 ≈ 1.7·10^898, gap/30 − gap/40 ≈ 8.3·10^897, gap/40 − gap/50 = 5.0·10^897. The second, 5.0·10^898 for the letters, is gap/10 − gap/20, the room of the inequality (B(peak − gap/10) + 1)(ā + 3 + κ) + 1 ≤ B(peak − gap/20), whose left side starts from the seats; the distance from the rung of the plans to that of the letters is gap/15 − gap/20 ≈ 1.7·10^898. Saying "the rooms of the five inequalities" makes all five figures true as written; the conclusion that the least is at the site is unaffected.

## Supplier citations of the sections

Every section is new; each roadmap cited on a `*Needs:*` line was opened on main (ComparisonSortingAndSelection) or at the head of the open pull request that adds it (the others).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): case n = n′, b < b′, t < h, e ≤ h with h = 10^5000; applied to (0, i₀, 2, C), C < 10^2003 |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): case n = n′, b < b′, t < h, e ≤ h with h = 10^5000; applied to (0, i₀, 2, C), C < 10^2003 |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): case n = n′, b < b′, t < h, e ≤ h with h = 10^5000; applied to (0, i₀, 2, C), C < 10^2003 |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): case n = n′, b < b′, t < h, e ≤ h with h = 10^5000; applied to (0, i₀, 2, C), C < 10^2003 |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): case n = n′, b < b′, t < h, e ≤ h with h = 10^5000; applied to (0, i₀, 2, C), C < 10^2003 |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form, minimum on the smaller index when bit m of i is 0; depth h(h + 1)/2; stages are those of its §8.3, which §8.4 imports |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes | yes | output is x∘π |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes | yes | monotone maps commute |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | its second clause, i = 2^g·σ + ρ |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | first clause; stated for finite I and Q, as the README says |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | (iii) k + l + 1, (iv) k + l + m + 1 |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | #I·(k + 1) |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) len c·(k + l + 2) |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | options, sums, signed integers on n + 2 digits |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | the injection ν and its order |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | keys in a linear order; the README supplies the order on the addresses that occur |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1, family #I·(k + 1), sum 3(k + l) + 5 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, equality, comparison |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | 3(⌈log₂ m⌉ + 3) and 7n + 37 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | (len c + 3)(k + l + 3), one more for ⪯ |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | |z| ≤ 2^n on n + 2 digits |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | the words Q_i; k ≥ 1, n ≥ ⌈log₂((len c + k)²)⌉ + 2q |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | product of factors in {−1, 0, 1}: #t·2(k + 6), which gives 12(2^qh + 1) at k = 0 |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | second bullet: Q_i easy at the cost of x and y |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | wirings and pin counts |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a), for every L |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts: width B(50), cost B(10^1200) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | third bullet, extension by 0 |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | its Comparison, the added coordinate |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots when C is not empty |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | padding is injective |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | cap ≤ N·B(10^1000 − 10^899); width B(30000), cost B(10^600) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | negation (n + 2)(k + 3) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | first two bullets |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | first bullet, with q ≥ r from its §7.2 |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, signed counts |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | (a) |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and (b), the pin form |

Outside the `*Needs:*` lines: NoPatchRuleByDiagonalization §§1.1, 4.3, 5.1(a), 5.2, PlanarPricesInPositiveCharacteristic §2.4 (a_m), BooleanCircuitsAndBitArithmetic §§10.1, 10.3, 10.4 and the consumer paragraphs of NoPatchRuleByDiagonalizationPartII and PartIV were opened and say what the README says of them.

## The declarations of Suggested.lean and the README targets

| declaration | context | compared with | result |
| --- | --- | --- | --- |
| `bitonicList` | none | README 1.1; b = 2 gives (0, 1), (1, 2), (0, 2); lengths 0, 1, 3, 6, 10 | agrees |
| `flipBit` | implicit b | i ⊕ 2^j for j < b; the junk value for j ≥ b is never read (`run` passes a `Fin b`, `Check` guards by j < h) | agrees |
| `Network`, `Network.run` | α : Type* | README 2.1; `Fin.induction` gives R_0 = X, R_(t+1) from R_t | agrees |
| `neighbour` | implicit L | ν(p, j) | agrees |
| `slot`, `flatten` | none | `finFunctionFinEquiv` is Σ f(i)·m^i and `finProdFinEquiv` is (x, y) ↦ y + n·x at the pin, `finTwoEquiv` sends 1 to true: (p, r) ↦ σ(p)·2^h + r | agrees |
| `Network.trueTrace`, `Network.Check`, `Network.check_iff` | α : Type* (any set), L, h implicit | README 2.2; enumerated for (L, h, d) = (1, 0, 1), (1, 0, 2), (1, 1, 1), (2, 0, 1), (0, 1, 2) over {0, 1} and (1, 0, 1) over {0, 1, 2}: exactly one family passes, the true one | true |
| `sorter`, `CheckSorted`, `checkSorted_iff` | [LinearOrder α] in each signature | README 2.3; for b ≤ 3 over {0, 1, 2} the output is sorted and equals the input exactly for ascending inputs | true |
| `scan_iff` | [LinearOrder Λ], hlimit, hrun, ha in the signature | README 3.2(a); `i - 1` in `Fin (2 ^ b)` is the cyclic predecessor; b = 0 gives z_0 = amount ≤ limit; the four Checks of 3.2 recomputed by hand | true |
| `Reading`, `Reading.weight`, `Scale` and its 11 definitions, `Derivable`, `IntDerivable`, `Presentation` with `bitSet`, `Fast`, `Easy`, `Emits`, `Soup` with `exponentSum`, `Valid`, `value`, `SmallB`, `Fast`, `FastB`, `Host` with `pinCount`, `value`, `Fast` | as in the file | the Lean file of NoPatchRuleByDiagonalization at its head, by diff: the bodies are identical (the neighbour is top-level here) | agree |
| `Soup.signedCount` | s implicit, S explicit | NoPatchRuleByDiagonalization §3.1, signed counts; finite support since a valid multiset has at most cap rows | agrees |
| `exists_fast_host_pinCount` | s explicit | README 7.5; host before soup, input after | agrees |
| `hostDiagonal` | s explicit | README 8.1; one host for all readings; follows from the pin form by the regrouping, −D ≤ e(μ) ≤ 0 being part of validity | agrees |

Headline theorems of the README (Summary): the check from the neighbours with the sorted check, the totals per address, the pin form, the host diagonal. All four are stated; the host V is named in the module docstring as not stated, with the reason. No declaration is padding: none follows by one tactic or restates a definition, and there is no example.

## The adversarial pass

| statement | instances tried | values | result |
| --- | --- | --- | --- |
| 1.1 trace | (3, 1, 2, 0), b = 2 | (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3) | as stated |
| 1.1 sorting | all Boolean arrays, b ≤ 4 | sorted in every case; 0, 1, 3, 6, 10 layers | as stated |
| 1.1 direction bit | minimum always on the smaller index | (0, 2, 1, 3) | as stated |
| 1.1 layer (j, j) | (0, 1) under (0, 0); all (j, a), b ≤ 3, values {0, 1, 2} | (0, 0); multiset kept exactly when a ≠ j | as stated |
| 1.3 | h < 4, s < 9, r < 2^h, j < 6; i = 5 | identity holds; 4, 1, 13 | as stated |
| 2.4 shift | b ≤ 5; (10, 11, 12, 13); one bit too many | cyclic by one; (13, 10, 11, 12); (13, 11, 13, 13) | as stated |
| 2.5 costs | ck from PartIV §§1.3, 1.4, 1.8; sorter 4k + c + 3; shift (L + h)(k + 2) + 2k + 1 | recomputed; equal to testCost, sorter_quick, shift_quick of D/HostNetwork.lean | as stated |
| 3.2 Checks | ((d, 0), (d′, 2)); unsorted b = 2; b = 0; negative limit | fail at position 0; steps pass with totals 2 > 1; z_0 = amount ≤ ℓ; step holds with total 0 > −1 | as stated |
| 4.4 (i) | credit −1 with two requests | total +1 | as stated |
| 0.1–0.5 | every inequality, by its leading index | left index below right index in each; certificates peak − gap/20 + 10^614 + 10^6 < peak − gap/30; site check peak − gap/10 + 2·10^710 + 2·10^6 < 10^1030; the four logarithmic forms hold since T^f < 2^T | hold |
| 0.2–0.4 cost forms | letters, addresses, pairs, certificates, comparison of letters 9ℓ_a + 5ℓ_m + 33, cut 3(L + ch) + 4ℓ_a + 2, packets' order 3ℓ_p + 10, sign, weight 12(2^qh + 1) | each recomputed from the rules of PartIV; equal to the README's | agree |
| 0.4 ladder | five rooms | see C01 | one mislabel |
| 5.2 | (ℓ, n) = (2, 4) | slots 2, 3 carry a′; all ones possible | as stated |
| 5.3 toy host | L = 2, n = 3, one-bit states; all 2^12 wirings | 17 at pin 0, 16 elsewhere; random table: 7 = 1 + 6 and 6 | as stated |
| 6.1 | #I = 4, #α = 2 | 15 ascending tapes, 15 multisets | as stated |
| 6.2 | jobs 0, 1, 2 with keys 0, 1, 0 | 1 + 6 + 8 = 15 | as stated |
| 6.3 | (2, 2, 2, 2), (3, 2, 2, 3), (1, 1, 1, 1) | 17 ≤ 81, 87 ≤ 2197, 2 ≤ 2 | as stated |
| 7.4 specials | totals #contents − cap, e + i, −e − i | all ≤ 0 exactly when #contents ≤ cap and e = −i | as stated |
| 8.1 | dyadic and modulo m at the same pin counts | 1 + S_φ(x) in both | as stated |

## Checks by the tools

Dependency check: `depcheck: 80 roadmaps, 297 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line for this roadmap).

Section check: `sections: 0 finding(s) against 30a09c9fe6f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; the citations of roadmaps not on main were read against the heads of the open pull requests that add them. The cycles of R01 are invisible to this check, since they pass through edges the `*Needs:*` lines do not list.

## Verified sound

- Declarations read: 49 of 49 (the whole file); elaborated types compared with the README for the five theorems and the eleven definitions of Layers 1–3; the 32 restated declarations compared by diff with the Lean file of NoPatchRuleByDiagonalization.
- Targets read: all 35 sections and every Check (the whole README).
- Locators verified: 344 declaration names of OAI26lib, each found as a declaration in the file the README names (Batcher.lean and the twelve files of Tensor/Diagonal at commit 25d68c0); the statements of Net, Net.Check, Net.check_iff, testCost, Quick, sorter_quick, checkSorted_iff, shift, shift_quick, layers, length_layers, Faithful, realizes, tally, tally_prod, Capsule, profile_bound, Sim, Session, exists_session, admissible_plans, score_pinCounts, diagonal, stepFlavor, Host.Fast and HostDiagonal read and compared; Batcher pp. 309–310 (batcher1968 lines 427 and 548–554, running head 310 at line 444).
- Checks tested: every Check of Layers 0–8 read against its section, and those of the table above recomputed; none false, none vacuous; one mislabelled figure (C01).
- Sibling citations checked: 65 rows above, all found and stating what is used.
- Pinned declarations: `Tuple.sort`, `Tuple.monotone_sort`, `List.Perm.eq_of_sortedLE`, `Fintype.sum_of_injective`, `Fintype.sum_bijective`, `Equiv.sum_comp`, `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`, `Nat.testBit_xor`, `Nat.testBit_two_pow_mul_add`, `Nat.xor_lt_two_pow`, `Int.testBit` (Batteries), `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, `apply_comp_of_monotone`, `SimpleGraph.hammingGraph`, `hypercube`, `hammingGraph_adj`, `hammingGraph_connected`: each found at the pin in the file the README names.
- Ownership: the bitonic network is owned by BooleanCircuitsAndBitArithmetic §8.4 and cited; capsules, tapes with contents and the route of the host diagonal occur in no other roadmap on main or open; no fully qualified name of the Lean file is declared elsewhere. No supplier addition, no gap, nothing outside the folder but the reports.
- Policy: no pull-request number, process word, `lemma`, `set_option` or machine path in the README or the Lean file.
- Filed text: 9 sections and the preamble compared; departures: none. The citations follow the filed ones to their present ids (the addition on bitonic sorting to BooleanCircuitsAndBitArithmetic §8.4, PlanarPricesInPositiveCharacteristic §1(b) to its §2.4), the statuses T1 and T2 are carried as "in full" and "an outline" on the same clauses, and the two filed exceptions (the count b(b + 1)/2, the finiteness clause of 6.2(iii)) are carried. The repair of R01 adds two statements and departs from nothing filed.

Source independence: 9 passages compared with 2 sources (the module docstrings of HostSimulate, HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and Batcher.lean and two declaration docstrings against the layer openings, the routes of 1.1 and 7.3 and the Checks of 7.3; Batcher p. 310 against 1.1), none shared beyond a statement of a dozen words; largest share OAI26lib, 35 of 36 locators; contents compared with OAI26lib: Layers 1–5 and 7 correspond to the files Batcher, HostNetwork, HostCargo, HostPacket, HostVerify and HostSimulate in their import order, an order the needs force (2.3 on 1.1, 3.3 on 2.2–2.4, 4.4 on 3.1, 5.1 on 4.4, 7.4 on 4.3, 7.5 on 5.3, 8.1 on 7.5), while Layer 0 gathers the budgets of five files, the cost clauses are sections of their own, and Layers 5, 6, 7 and 8 each draw on several files: independent.

Research link: the host diagonal is the first input of the failure of the patch rule (NoPatchRuleByDiagonalization §5.2), which the README's Summary places before the planned statements on divisor classes on surfaces over finite fields and on zeros, rank and Ш; Layer 1 is Batcher's bitonic sorting (Batcher, 1968). Rests on the README and on batcher1968.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, every headline being carried by OAI26lib alone (openai/math, Tensor/Diagonal, unrefereed, read at commit 25d68c0); field: mathematics (combinatorics, circuit complexity); Batcher, AFIPS Conf. Proc. 32 (1968), read on the author's page, carries 1.1 only.

## Not verifiable

- That the 42 reconstructed inequalities of Layer 0 are the goals the library's proofs close: the library does not print them and no Lean was run. I checked that each holds and that its left side is the cost the cited rules give.
- That the library's proofs are complete: the files were read as text, nothing was built.
- The original pagination of Batcher's article beyond the running heads of the re-typeset copy on the author's page.
- Elaboration of `Suggested.lean`: no Lean was run in this pass; the signatures were read against the pinned sources.

## Source issues

- none

## For the human reviewers

- **Licence.** In `Suggested.lean` the names `slot`, `flatten`, `Check`, `check_iff`, `sorter`, `CheckSorted`, `checkSorted_iff`, the binders x and v, and the body of `slot` agree with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean (Apache-2.0, no copyright line).
- **Licence.** The README's vocabulary (letters, cargo, packets, plans, capsules, tapes, session, hot) and its division into layers follow the files of the same folder; the prose compared is the roadmap's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "60a0e4901158ef3cfff1173be63266ee28308ffb", "job": "RT-NoPatchRuleByDiagonalizationPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
