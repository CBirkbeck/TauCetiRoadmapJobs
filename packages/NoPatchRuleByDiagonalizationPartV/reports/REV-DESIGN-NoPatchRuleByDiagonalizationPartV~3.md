<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42238#issuecomment-7952141372 -->
Review (claude) of fba3cc2

Verdict: accepted

**Source independence:** 20 passages compared with 1 source (the 15 sampled sections and five further passages against the docstrings and declarations of OAI26lib), one phrase of six consecutive words shared (C02), no sentence; largest share OAI26lib, 35 of 35 locator blocks; contents compared with the file list of OAI26lib: the order of Layers 1–5, 7 and 8 is forced by the needs named above, and Layer 0, the separate cost clauses and 7.5 are the roadmap's own arrangement: independent.

**Research link:** the README and ArithmeticTensorPricesPartII §8.1 place the host diagonal as input (a) of the diagonal argument of OpenAI (2026), formal library openai/math, by which the patch rule and the two-error crossing rule fail; through NoPatchRuleByDiagonalization §5.2 it serves the named statements on divisor classes, zeros, rank and Ш. Rests on the README and the supplier texts read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed publication and fit here. The checked headlines and central notions occur in HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate. They are finite combinatorics and theoretical computer science, meeting pinned sorting, finite sums and hypercube connectivity.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. The one finding of round 2 (Part IV was not yet an admitted earlier supplier) was marked not actionable in this package, the reason given is right, and the event it waited for has happened: the design of NoPatchRuleByDiagonalizationPartIV is accepted and the board's merge order lists it before this roadmap. The 15 sampled sections agree with the formal library at their declarations, the 33 budget inequalities recomputed and every worked example recomputed agree with the text, and every supplier citation resolves at the suppliers' present heads. Two small corrections and one format note, none blocking.

## Previous finding

- **F01 of round 2 (P2), "Part IV must become an eligible earlier supplier" — settled; not re-raised.** The repair report marked it not actionable in this package: admitting Part IV is the work of Part IV's own review and of the intake, and moving ownership here would copy 15 sections that Part IV owns and that the filed text cites from Part IV. That reason is right, and nothing in `packages/NoPatchRuleByDiagonalizationPartV/design/README.md` changed. Since then the condition the finding asked for has been met. On the board's main branch, `packages/NoPatchRuleByDiagonalizationPartIV/design/review.json` reads `"status": "accepted"` (round 3 of its design review), and `merge-order/ORDER.txt` there lists NoPatchRuleByDiagonalization at line 527, NoPatchRuleByDiagonalizationPartIV at line 549 and NoPatchRuleByDiagonalizationPartII at line 551, all before the place this roadmap takes. Part II is now also an open pull request of the roadmap repository (pull request 7944), and its §5.1 resolves there. The acceptance witness the finding named, 7.3, resolves: Part IV §7.3 ("Permissions at short addresses") asks for k ≥ 1 and n ≥ ⌈log₂((len c + k)²)⌉ + 2q with q ≥ max(4, w), and here k = k̄ = B(10^700) ≥ 1, q = w = q̄ = B(30000) ≥ 4 (0.5), n = L ≥ ⌈log₂ κ⌉ + 2q̄ (0.3, recomputed below: index 30000 against 10^6).

The round-2 review had no small corrections or format notes. No passage of the README was changed by the repair, so there is no changed passage to re-examine; the adversarial pass below was nevertheless run afresh on the sampled sections, the headlines and Layer 0, not carried over.

No maintainer notes were supplied.

## C01 — The convention on formal statements promises a companion file that restates a dozen supplier carriers, which the rules for that file may not allow

In the Conventions, under "Formal statements" (line 29), the README says the companion Lean file "will state" 7.5 and 8.1 and that scales, derivability, presentations and their fastness, easy maps, emissions, soups with validity, smallness and fastness of type B, hosts, wirings, pin counts, signed counts and values in a reading "are restated there". An implementer reads this as a commitment. The acceptance file admits only the few simple definitions a headline needs, with real bodies, and a headline that needs a long encoding of other roadmaps' objects is named in its module docstring as not statable instead. The scale-free headlines (1.1, 2.2, 2.4, 3.2, 6.1, 6.2(iii)) need only arrays on `Fin (2 ^ b)`, Boolean words and `Multiset`, and are unaffected.

The smallest change, at the package stage: let the sentence say what the file then does. Either 7.5 and 8.1 are stated with the restatement kept as short as NoPatchRuleByDiagonalization keeps its own (its §§1.3, 3.1 and 4.2 already name `Scale`, `Soup`, `Host`, `HostDiagonal`), or the sentence names 7.5 and 8.1 as not statable at the pins and says which carriers are missing. The present tense replaces "will state" in either case.

## C02 — The Summary's gloss of a soup tracks a docstring of the formal library almost word for word

The parenthesis in the second paragraph of the Summary (line 5) describes a soup in a phrase that shares six consecutive words with the module docstring of the library's file on soups and then continues with the same clause in other words (OAI26lib Soup.lean line 19). It is a gloss of ten words and no statement rests on it, so it is not treated as a copied passage, but the README is published under the project's licence and should describe the object itself. In the README's own terms: "(a signed sum, over the multisets of rows that respect a cap, a window for the exponent sum and a threshold at each coordinate, of the products of their weights)", which is the definition of ArithmeticTensorPricesPartII §8.1 that the layers use.

## N01 — The toy host of 5.3 quotes values of a table the reader does not have

The Check of 5.3 (line 524) gives "12 = 1 + 11 at the pin 0 and 11 at the other pins" for "random integer sign tables", so the figures cannot be reproduced. A reader can check the instance with every sign equal to 1: the 16 families of states each contribute 1, so the 4096 wirings sum to 17 = 1 + 16 at the pin 0 and to 16 at every other pin. Would the author give that instance beside, or in place of, the random one?

## Questions for the author

- none

## Verified sound

**Scope of the check.** 35 numbered targets in nine layers, the plan (35 targets, 6 suppliers, 3 consumers, 0 gaps, baseline pins equal to those of the roadmap repository's manifest), the manifest (one source, OAI26lib), and the filed text. Elaboration: not available (this lane does not elaborate; no Lean command was run). The design has no `Suggested.lean`, so the one-tactic probe, the binder check and the import check do not apply yet.

**Principles.** No route-specific shortcut (the scale-free statements are stated for all L, h, ch, span and every set α; the scale enters only in cost clauses). Nothing re-planned: comparator networks, the bitonic network, cell-by-cell checking, totals per key, the bit language, permissions, soups, hosts and the pin form are cited, not restated. Supply runs one way (below). No source passage, no executable procedure, no `set_option`, no sorry'd data, no machine path, no process word, no LaTeX delimiter (searched).

**Source sample (step 2).** The author flagged no locator as unverified. All 15 sampled sections were read against OAI26lib at commit 25d68c0, at the declarations their locators name. The source is Lean code read as text; nothing was built.

| sections | file and declarations opened | what was compared | result |
| --- | --- | --- | --- |
| 3.1 | HostCargo.lean: span, ch, Label, Box, Addr, Amt, Letter, threshold, limit, limit_nonneg, charge, charge_self, charge_eq_zero, Fits, Letter.rank, Letter.addr_middle (OAI26lib HostCargo lines 43–119) | Addr = Box ⊕ (3 specials ⊕ processors); limit = threshold bit, 0 off boxes; lexicographic order by the numbers of address then amount; middle letter of equal-address ends has that address | agrees |
| 3.2 | Cargo.Acc, Cut, Step, running, steps_iff (lines 134–273) | cut = "position 0 or addresses differ"; step = recurrence and bound at the predecessor; equivalence with z = running sums and totals ≤ limits, for a monotone array | agrees; the absent-address case uses limit ≥ 0 as the README's route says |
| 3.3 | Cargo.Cert, bundle, Check, sorted, totals, message, cert, fits_sorted, pass_iff, check_iff (lines 279–354) | triple (sorter trace, accumulator block, shift trace); three conjuncts of the check; canonical certificates and Fits | agrees |
| 3.4 | fast_box … Cargo.fast_cert, Cargo.test_letter_le, test_step, test (lines 368–485) | certificates fast at B(peak − gap/30); hypotheses "easy with cost 1" for processor, block, star; check at B(10^1020); intermediate budgets B(10^611) … B(10^620) | agrees with 3.4 and with the forms of 0.2 |
| 4.1 | HostPacket.lean: Weight, arity, Notes, Payload, Data, testBudget, arityGate, Script, Packet, Seat, Plan, notesAmt, ordinary, queue, weight, weights, weight_abs (lines 51–208) | Weight = integers with |z| ≤ 1; ā = B(10^600) notes; three specials; script B(10^700) × B(30000); 2^qh + 1 seats; |weight| ≤ 1 | agrees |
| 4.3 | Admissible, score (lines 191–199) | four clauses: permitted, monotone queue, box totals ≤ θ, special totals ≤ 0; finitely supported sum of weights | agrees |
| 5.2 | HostVerify.lean: pair, pair_rev, index, pair_index, pair_rev_index, middle, pair_middle, pack, hot, pack_ne_hot (lines 173–241) | reversal law; slot ℓ is 0; packing ≠ hot through cable 0 | agrees |
| 5.3 | table, verifier, table_pack, table_hot, in_support, hotWire, wire, wire_ne, wire_injective, wire_cases, verifier_count (lines 244–376) | three cases of V; pinCounts = [i = 0] + score; the hot/packed dichotomy through the middle slot read from both ends | agrees |
| 5.4 | table_abs, verifier_fast (lines 272–289) | |V| ≤ 1; width B(50); the three selectors; closing budget | agrees |
| 6.1 | Jobs.lean: contents_inj, exists_contents_eq (lines 436–461) | any linear order on the tape's values; monotone tapes with equal contents are equal; #m ≤ #I gives a monotone tape | agrees |
| 6.3 | Capsule, length, volume, serialize, serialize_card, serialize_inj, profile_bound (lines 276–360) | key, index below the bound, index + 1 entries; bound (#K·(e·#Q) + 1)^t under distinct keys and volume ≤ t | agrees |
| 7.1 | HostSimulate.lean: Sim, box, box_injective, notes, notes_box, notes_outside, blank, three, exponent, row, padded, row_ne, padded_injective, base, cap, pin, exterior, Legal (lines 45–159) | specials (1, e, −e) of a row and (−cap, i, −i) at the all-zero processor; blank; legality by tag | agrees |
| 7.2 | easy_row, easy_exterior, test_legal (lines 173–217) | width B(30000), cost B(10^700); row at B(10^620), exterior at B(10^630); three tests joined by ∨ | agrees |
| 7.3 | Sim.Session, exists_session (lines 221–231) | input and scripts with Allowed ⟺ Legal ∧ script = H; uses 4 ≤ B(30000) and k ≥ 1 | agrees |
| 7.4 | plans, permitted_plans, plans_surj, admissible_plans, score_eq, score_pinCounts (lines 271–446) | tallies #contents − cap, e + i, −e − i; Pinned = valid ∧ exponent = −i; reindexing by monotone tapes, cap ≤ 2^(L+qh) | agrees |

**Adversarial pass (step 3).** Values computed in this round.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 bitonic list | Λ_2 on (3, 1, 2, 0); all Boolean arrays, b ≤ 4 | layers (0,1), (1,2), (0,2); trace (1,3,2,0), (1,0,2,3), (0,1,2,3); layer counts 0, 1, 3, 6, 10; all 2 + 4 + 16 + 256 + 65536 arrays sorted | agrees | none |
| 1.1 direction bit (Check) | same strides, minimum always on the smaller index | ends at (0, 2, 1, 3), not sorted | control separates | none |
| 1.1 layer as comparators (round-1 repair) | b ≤ 3, j < b, a ≤ b + 1, arrays over {0, 1, 2} | multiset kept in 20 of 26 parameter cases, exactly those with a ≠ j; layer (0,0) sends (0,1) to (0,0), layer (0,1) to (0,1) | agrees | none |
| 1.3 partners | h < 4, s < 9, r < 2^h, j < 6; i = 5, h = 2 | identity holds in all cases; 5 ⊕ 1 = 4, 5 ⊕ 4 = 1, 5 ⊕ 8 = 13 | agrees | none |
| 2.2 check from neighbours (headline) | L = 1, h = 0, one layer exchanging the positions | forced v_0 = (x_0, x_1), v_1 = (x_1, x_0); own-trace reading would demand x_1 = x_0 at processor 0 | unique true trace; control separates | none |
| 2.3 sorted check (headline) | b ≤ 3, arrays over {0, 1, 2} | output = input exactly on the ascending arrays (all 3 + 9 + 81 + 6561 arrays) | agrees | none |
| 2.4 shift | b ≤ 5; (10, 11, 12, 13); b = 0 | cyclic shift by one for every b; (13, 10, 11, 12); testing one bit too many gives (13, 11, 13, 13) | agrees; control separates | none |
| 2.5 cost formula | sorter and shift updates | 2k + 1 + c + 1 + 2k + 1 = 4k + c + 3; t(k + 2) + 2k + 1 with t ≤ L + h; these give k′ = B(10^615) + 7 and 3(L + ch) + 3 at k = 1, and 3ℓ_p + 13 at k = 0, the arguments of ck in 0.2 and 0.4 | consistent across 2.5, 0.2, 0.4 | none |
| 3.1 order | amounts 1 and −1 on span + 2 digits | numbers 1 and 2^(span+2) − 1 | (d, 1) before (d, −1), as stated | none |
| 3.2 scan (headline) | 1600 random ascending arrays of 1, 2, 4, 8 letters, limits (0, 1, 0), amounts in {−2, …, 2} | running sums pass exactly when totals fit; a perturbed accumulator never passes: 0 mismatches | agrees | none |
| 3.2 controls | ((d,0), (d′,2)), ℓ(d′) = 1; unsorted ((d,1), (d′,1), (d,1), (d′,0)), limits 1 | first fails at position 0 (z_1 = 2 > 1); second: the only passing tuple in {−3, …, 3}⁴ is (1, 1, 1, 0) while the total at d is 2 > 1 | both controls as stated | none |
| 3.3 cargo check | L = ch = 0 | depths 0; the check reads z_0 = amount(y_0) ≤ ℓ(address) | agrees | none |
| 4.1, 4.3 | weights (−1, 0, 1); no admissible family | product 0, |·| ≤ 1; empty sum 0 | agrees | none |
| 4.4 credit | bit 1 at q with two requests, credit −1 against −2^span | total +1 > 0 against −2^span + 2 ≤ 0 | control separates; bound N(2^qh + 1)κ ≤ 2^span is the one used | none |
| 5.2 packing | (ℓ, n) = (2,5), (2,6), (3,7), all pairs of words; (2, 4) | reversal law and slot ℓ = 0 in every case; at n = 4 the pair of all-ones states is (1,1,1,1) | agrees; 2ℓ < n needed | none |
| 5.3 pin counts | hypercube {0,1}², one-bit states, n = 3, four random sign tables with values in {−2, …, 2}, all 4096 wirings | pins (0, 1): (5, 4), (−19, −20), (27, 26), (7, 6), each equal to [i = 0] + the sum over the 16 families | agrees | N01 |
| 5.4 | three branches of V | values in {0, 1}, a weight, 0 | |V| ≤ 1 | none |
| 6.1 tapes | #I = 4, two letters; #I = 0 | 15 ascending tapes, 15 distinct contents, 15 multisets of size ≤ 4; one empty tape | agrees | none |
| 6.2 instance | jobs 0, 1, 2 with keys 0, 1, 0, two states | 1 + 6 + 8 = 15 aggregates, 15 distinct | agrees | none |
| 6.3 capsules | (2,2,2,2), (3,2,2,3), (1,1,1,1), (2,2,2,0) | 17 ≤ 81; 87 ≤ 2197; 2 = 2; 1 = 1 | agrees, bound attained | none |
| 7.1 specials | cap and pin carried by every processor instead of one | totals #contents − N·cap and e + N·i | control as stated | none |
| 7.2, 0.5 legality | maximal lengths | leading index 10^630 + 10^620 against 10^700 | holds | none |
| 7.3 session | hypotheses of Part IV §7.3 | k̄ ≥ 1; max(4, q̄) = q̄; ⌈log₂ κ⌉ + 2q̄ has index 30000 against L = B(10^6) | hold | none |
| 7.4 specials | cap, i ≤ 3, every multiset of ≤ 4 exponents in {−3, …, 0} | the three totals are ≤ 0 exactly when #contents ≤ cap and the exponent sum is −i (all cases) | agrees | none |
| 7.5 pin form (headline) | quantifier order | V fixed at the scale (5.3, 5.4); x from 7.3 depends on S only; C_i = [i = 0] + score = [i = 0] + c_i by 5.3 and 7.4 | hypothesis of NoPatchRuleByDiagonalization §4.2(b) met | none |
| 8.1 host diagonal (headline) | signed counts (c_0, c_1) = (2, −1) | dyadic 3 − 1/2 = 1 + (2 − 1/2); modulo m, C_0 = 3 = 1 + 2 | same pin counts serve both readings | none |
| Layer 0, 33 inequalities | named bounds substituted, exact integers: all of 0.1, 0.4; 11 of 0.2; payloads, packets, data, κ, ⌈log₂ κ⌉ + 2q̄, plans, block, weight and the logarithm of the credit bound of 0.3; five of 0.5 | every left side has degree ≤ 2 in T; coefficient sums have at most 2002 digits; largest index below the right index in each; least room 30000 (4 ≤ B(30000)); next 970000 (⌈log₂ κ⌉ + 2q̄ ≤ L); rooms on the ladder 3.3·10^898, 5.0·10^898, 1.7·10^898, 8.3·10^897, 5.0·10^897; gap/40 − gap/50 = gap/200 exactly | agrees with the route and with the three Checks | none |
| Layer 0 count | bullets with their stated multiplicities | 4 + 11 + 10 + 6 + 17 = 48; 6 written in the library, 35 + 7 reconstructed | agrees | none |

Definitions against their plausible wrong variants: the layer with a = j (1.1), the own-trace reading (2.2), the check without the last clause (2.3), one bit too many (2.4), the unsorted scan (3.2), a credit of −1 (4.4), n = 2ℓ (5.2), specials at every processor (7.1), a non-ascending tape (6.1), an empty emission (6.2): each is excluded by a Check of the README whose value was recomputed above or follows in one line.

**Library declarations opened at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c). `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, `apply_comp_of_monotone` in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`: the network is a list of ordered pairs, the comparator puts the minimum on the first wire, so a directed comparator is a pair in either order, as 1.1 uses. `SimpleGraph.hammingGraph`, `hypercube`, `hammingGraph_adj`, `hammingGraph_connected` in `TauCeti/Combinatorics/SimpleGraph/Hamming.lean`; the last needs a nonempty alphabet, which `Bool` is. Mathlib: `Tuple.sort`, `Tuple.monotone_sort` (`Mathlib/Data/Fin/Tuple/Sort.lean`), `List.Perm.eq_of_sortedLE` (`Mathlib/Data/List/Sort.lean`), `Fintype.sum_of_injective` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`, the additive form of `Fintype.prod_of_injective`), `Fintype.sum_bijective` and `Equiv.sum_comp` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`, additive forms), `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`. Lean core at the pinned toolchain: `Nat.testBit_xor` and `Nat.testBit_two_pow_mul_add` (`Init/Data/Nat/Bitwise/Lemmas.lean`); the second takes b < 2^i, which is r < 2^h in 1.3. No bitonic sorter exists in the pinned Mathlib or Tau Ceti (searched by object).

**Supplier citations, resolved at the present heads.** No section changed this round; the table is given because the suppliers' heads moved.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 0.1–0.5, 2.5, 4.1, 5.3 | NoPatchRuleByDiagonalization §1.3 | yes, open pull request 7807 | yes | scales, processors, neighbours |
| Conventions, 2.5, 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the bit language |
| 5.3, 7.1, 7.4, 7.5, 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | pin counts, signed counts, (a) regrouping, and its Comparison on soups without coordinates |
| 8.1 | NoPatchRuleByDiagonalization §§1.1 and 4.2 | yes | yes | readings; HD_φ and its pin form (b), "with the same host" |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes, open pull request 7944 | yes | (a) constancy, for all natural L; its route is the hypercube's connectivity, as the Scope here says |
| 0.1–0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes, accepted board design and package | yes | (b), case n = n′, b < b′, t < h, e ≤ h = 10^5000 |
| 2.5, 3.4, 4.5, 5.4, 7.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5, 1.8 | yes | yes | connectives k + l + 1, selector k + l + m + 1, quantifiers #I·(k + 1), equality len c·(k + l + 2) |
| Conventions, 3.1, 3.4, 4.1, 4.5, 5.4, 7.2 | NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2, 2.3, 3.3, 3.4, 3.5 | yes | yes | constructions and their fastness; signed integers fast at 7n + 37; order of codes at (len c + 3)(k + l + 3), one more for ⪯ |
| Layer 7, 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots when the set of coordinates is not empty |
| 4.2, 4.5, 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | hypotheses checked above |
| 5.4, 7.1, 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test, extension by 0, padding |
| 1.1, 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes, open pull request 7729 | yes | directed form, depth h(h + 1)/2, partner clause; direction convention matches the layer (j, a) |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes, for finite sets | the README says why its induction serves every α |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | two's complement |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | totals per key for keys that occur; the README adds the absent address |
| 1.1 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main | yes | permutation of the output; monotone maps commute |
| 5.4, 7.1 | ArithmeticTensorPricesPartII §8.1 | yes, open pull request 6991 | yes | fast hosts at B(50), B(10^1200); type B at cap N·B(10^1000 − 10^899), width B(30000), cost B(10^600) |

No `*Needs:*` line cites a later roadmap, a whole layer or a shorthand; every list of another roadmap's sections carries `§§`. Neither Part II nor Part IV cites this roadmap on a `*Needs:*` line (each names it only among its downstream consumers), so the new edges close no cycle.

**Supplier-order audit, the dependency check:**

```text
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
note: supplier NoPatchRuleByDiagonalizationPartII of NoPatchRuleByDiagonalizationPartV is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartV
depcheck: 80 roadmaps, 295 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The note concerns the copy of the merge order on this branch; the board's main branch lists Part II at line 551.

**The section check** prints 39 lines, all of one form, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line:

```text
UNRESOLVED: … NoPatchRuleByDiagonalizationPartIV §N: no roadmap has that name
  (§1.3 five times, §1.4 twice, §1.5 once, §1.8 four times, §2.1 twice, §2.2 three times, §2.3 twice,
   §3.3 four times, §3.4 once, §3.5 three times, §4.1 once, §7.3 three times, §7.4 three times, §8.1 five times)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (7807 at 665c444); BooleanCircuitsAndBitArithmetic (7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (7944 at 43e69c7); ArithmeticTensorPricesPartII (6991 at 571f6d5)
```

The Part II line of the earlier rounds is gone. The 39 lines are treated under `## Not verifiable`.

**Duplication audit.** By object: comparator networks (Tau Ceti and ComparisonSortingAndSelection, cited), the bitonic network and its partner clause (BooleanCircuitsAndBitArithmetic §8.4, cited; 1.1 identifies Λ_b with it and proves nothing twice), cell-by-cell checking and totals per key (cited, specialised in 2.2 and 3.2), constancy on the hypercube (Part II §5.1(a), cited), soups, hosts, pin counts, the statement HD_φ and its pin form (NoPatchRuleByDiagonalization, cited). A search of the open roadmaps and of main for the cargo check, the universal count, faithful emissions and capsules finds no other owner. NoPatchRuleByDiagonalization §4.3 and ArithmeticTensorPricesPartII §8.1(a) state the host diagonal with locators only and name this part as its route. No id this README cites is dropped by an open pull request, no other open pull request changes this roadmap, and it is no second copy of a roadmap on main.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII and ComparisonSortingAndSelection; generic comparator theory is owned by ComparisonSortingAndSelection, the bitonic network, cell-by-cell checking and totals per key by BooleanCircuitsAndBitArithmetic, scales, soups, hosts, readings and the statement of the host diagonal by NoPatchRuleByDiagonalization and ArithmeticTensorPricesPartII, constancy on the hypercube by NoPatchRuleByDiagonalizationPartII, the modular instances by PlanarPricesInPositiveCharacteristic; this roadmap owns the networks checked from the neighbours, the cargo check, the universal count, the host V, the simulation and the proof of the host diagonal; nothing has two owners.

**Completeness.** Every section has a `*Needs:*` line or says it needs nothing beyond the libraries, a locator by file and declaration, and its hypotheses in the sentence; every layer ends with Examples and Dependencies, and each Dependencies paragraph agrees with the `*Needs:*` lines of its sections (read for all nine layers). Every Check recomputed is true and has a wrong variant it excludes. All four roadmaps named as consumers or for comparison (NoPatchRuleByDiagonalizationPartIX, NoPatchRuleByDiagonalizationPartX, ArithmeticTensorProductFormulaPartIV, DivisorClassesOnSurfacesOverFiniteFields) are packages on the board; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness are open pull requests of the roadmap repository.

**Headline theorems.** From the Summary: the check from the neighbours with the sorted check (2.2, 2.3), totals per address (3.2), the pin form (7.5), the host diagonal in every reading (8.1). Each is a section with the same hypotheses as the Summary gives. Whether each is stated in the Lean file is a matter for the package (C01).

Downstream use: the host diagonal in every reading (8.1; the statement NoPatchRuleByDiagonalization §4.3 names this part for, and the plan's first consumer), 6 clauses: scale, fast host, soup small and fast of type B → NoPatchRuleByDiagonalization §§1.3, 3.1 and ArithmeticTensorPricesPartII §8.1; reading φ and the values F_φ, S_φ → NoPatchRuleByDiagonalization §§1.1, 3.1; one host before every soup → 5.3; its fastness → 5.4; an input with C_i = [i = 0] + c_i at every pin → 7.3, 7.4, 7.5; passage from pins to every reading with the same host → NoPatchRuleByDiagonalization §4.2(b).

Downstream use: the budgets of presentations for the host of a loom (0.1; consumer NoPatchRuleByDiagonalizationPartIX), 2 clauses: the four inequalities at every scale → 0.1; the order of monomials → NoPatchRuleByDiagonalizationPartIV §8.1(b).

Downstream use: tapes, aggregates and capsules for phase B (6.1, 6.2(i), (iii), (iv), 6.3; consumer NoPatchRuleByDiagonalizationPartX), 3 clauses: ascending tapes ↔ multisets of bounded size → 6.1; re-indexing of sums over valid multisets, with finiteness → 6.2(iii), (iv); the count under distinct keys and bounded volume → 6.3. None depends on a scale.

**Arrangement.** All 35 locator blocks are OAI26lib. Its units are files, in import order: Layer 1 ↔ Batcher, Layer 2 ↔ HostNetwork, Layer 3 ↔ HostCargo, Layer 4 ↔ HostPacket, Layer 5 ↔ HostVerify, Layer 6 ↔ Jobs, Layers 7–8 ↔ HostSimulate. The order of Layers 1–5 and 7–8 is forced by the needs: 2.2 needs 1.3; 3.3 needs 2.2–2.4; 4.1 and 4.4 need 3.1; 5.1 needs 2.3, 3.3, 4.3, 4.4; 7.1 needs 3.1 and 4.1, 7.4 needs 4.3 and 6.1; 7.5 needs 5.3, 5.4 and 7.4; 8.1 needs 7.5. What the dependencies leave free is the roadmap's own: Layer 0 gathers 48 inequalities that the library leaves inside the proofs of five files; the cost clauses are separate sections (2.5, 3.4, 4.5, 5.4, 7.2) with their own status; 7.5 has no counterpart declaration; 4.2 and 7.3 draw on DSLLift, 6.3 on Soup, 0.1 and 5.4 on HostCodec. Each layer is named by its mathematics. No finding.

**Wording.** The 15 sampled sections and five further passages (the routes of 1.1, 2.2, 2.4, 5.3 and the Summary) were set beside the library's docstrings at the same declarations (for example the docstrings of Fits, Cut, Step, running and of the section on cable packing in HostVerify). The longest runs of words shared between the README and the comments of the ten library files read were then computed: seven words for the title of a write-up that both name, six words for the gloss of a soup in the Summary (C02), five or fewer elsewhere, all connective phrases. No table or list is taken over.

Filed text: 9 sections compared; departures: none.

The filed text of board issue 40750: its §§1–8 are Layers 1–8 (§N(x) is section N.m, as the Numbering convention says), with §5(c)(i) at 5.4; its §9 is Layer 0, with the same 48 inequalities, the same six written in the library and the same split 35 + 7. Statuses are carried: "T1" as "Route detail: in full", "T2" as "an outline" for exactly 2.5, 3.4, 4.5, 5.4 and 7.2, and "proved in the formal library" with the two filed exceptions (the exact count b(b + 1)/2 in 1.1, the finiteness clause in 6.2(iii)). Citations follow the filed ones to the names they have now: Part I §§2, 3, 5, 11, 12(a) are NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1, 4.2, 5.1(a); Part II §6(a) is NoPatchRuleByDiagonalizationPartII §5.1(a); Part IV §§1–3, 4(a), 7(c), 7(d), 8(a) are its Layers 1–3 and §§4.1, 7.3, 7.4, 8.1; the filed addition on bitonic sorting "carried in the Needs of BooleanCircuitsAndBitArithmetic §8" is that roadmap's §8.4; its §§3(d), 4(b), 10(b) are §§3.4, 4.2, 10.2; PlanarPricesInPositiveCharacteristic §1(b)(a_m) is its §2.4 (a_m). The end goal of the filed "Why it matters" opens the Summary in the README's own words.

## Beyond the filed text

The design adds: 7.5, the pin form assembled as a section; the reading of a layer as comparators with the condition a ≠ j and its control; the treatment of a soup without coordinates through the Comparison of NoPatchRuleByDiagonalization §3.1; the route of Layer 0 through the order of monomials of Part IV §8.1(b) in place of the filed estimate by T³·B(i₀); the conventions on generality, costs and formal statements; and further Checks. Each was checked above and is true; none replaces a filed statement.

## Not verifiable

- No Lean elaboration in this lane, and no `Suggested.lean` at the design stage.
- OAI26lib is read as text; that it compiles is not claimed. Declarations outside the 15 sampled sections (Layers 1 and 2, 4.2, 4.4, 4.5, 5.1, 6.2, 7.5, 8.1 apart from the lines quoted for 7.4) were read in rounds 1 and 2 and only partly re-read now (Batcher's file and HostNetwork were not reopened).
- The 42 reconstructed inequalities of Layer 0 are, as the README says, forms the library does not print; that they are the goals its proofs close cannot be checked without building it. That they hold was recomputed for 33 of the 48.
- The exact figures "12 = 1 + 11" of the Check of 5.3 (N01).

Automatic checks set aside as false positives: the 39 lines "NoPatchRuleByDiagonalizationPartIV §N: no roadmap has that name" of the section check. That check reads the roadmap repository's main branch and its open pull requests; Part IV is an accepted design and an accepted package on the board, in the board's merge order before this roadmap, and its README has a heading for each of the 15 ids cited (read: §§1.3, 1.4, 1.5, 1.8, 2.1–2.4, 3.3–3.5, 4.1, 7.3, 7.4, 8.1), each stating what is used. The lines will stand until Part IV is ported; they say nothing false about this README. Also set aside: the lead that `Nat.testBit_two_pow_mul_add` occurs nowhere; it is in Lean core at the pinned toolchain, not in Mathlib or Tau Ceti.

Source independence: 20 passages compared with 1 source (the 15 sampled sections and five further passages against the docstrings and declarations of OAI26lib), one phrase of six consecutive words shared (C02), no sentence; largest share OAI26lib, 35 of 35 locator blocks; contents compared with the file list of OAI26lib: the order of Layers 1–5, 7 and 8 is forced by the needs named above, and Layer 0, the separate cost clauses and 7.5 are the roadmap's own arrangement: independent.

Research link: the README and ArithmeticTensorPricesPartII §8.1 place the host diagonal as input (a) of the diagonal argument of OpenAI (2026), formal library openai/math, by which the patch rule and the two-error crossing rule fail; through NoPatchRuleByDiagonalization §5.2 it serves the named statements on divisor classes, zeros, rank and Ш. Rests on the README and the supplier texts read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed publication and fit here. The checked headlines and central notions occur in HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate. They are finite combinatorics and theoretical computer science, meeting pinned sorting, finite sums and hypercube connectivity.

## Source issues

- none

## For the human reviewers

- The port of this roadmap must follow that of NoPatchRuleByDiagonalizationPartIV (accepted on the board, not yet in the roadmap repository): until then 39 citations of it resolve only on the board (`packages/NoPatchRuleByDiagonalizationPartIV`).
- Licence: the only source is OpenAI's repository openai/math at commit 25d68c0, Apache-2.0 by its LICENSE files, machine-written and unrefereed; the manifest classes the raw file host as an author's page (`packages/NoPatchRuleByDiagonalizationPartV/sources.toml`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fba3cc2a59446010b3c8d3b837ea5e85a4767770", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
