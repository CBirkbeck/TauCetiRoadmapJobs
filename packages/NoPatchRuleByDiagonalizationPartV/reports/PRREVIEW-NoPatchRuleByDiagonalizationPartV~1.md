# Review of NoPatchRuleByDiagonalizationPartV (pull request #8014 at d995b12)
**Verdict:** accepted

**Summary.** Accepted: no finding. The sampled locators match the formal library and Batcher's paper. Every computed Check and all 48 budget inequalities of Layer 0 reproduce. The five Lean statements elaborate and say what the README says, and NoPatchRuleByDiagonalization's `HostDiagonal φ` follows from `hostDiagonal` in two lines. Two small corrections, neither blocking: a sentence of the pull request's description that breaks off, and a pair count in a Check of 3.2. No format notes. The human reviewers have one licence question to decide, about declaration names shared with the formal library.

## C01 — The pull request's description breaks off at "The route has four steps:" and lists no steps

A reader of the description is promised the outline of the route and gets nothing. The prose paragraph after the summary block ends with that colon, and the next paragraph begins "Roadmap folder `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV` …". Either delete the sentence or complete it, for example: "The route has four steps: sorting and checking traces on the hypercube from the neighbours (Layers 1–3, with the budgets of Layer 0); the universal signed count of plans and the host V that computes it (Layers 4–5); the simulation of a soup by an input of permissions (Layers 6–7); and the host diagonal from the pin form (Layer 8)."

## C02 — The pair count in the Check "Near the running sums" of 3.2 is impossible for 300 arrays in all

The Check reads "For 300 random ascending arrays of 1, 2 and 4 letters … (55,800 pairs over two runs, computed)" (README line 358). An array of at most 4 letters has at most 3^4 = 81 tuples within 1 of its running sums. So 300 arrays give at most 24,300 pairs per run and two runs at most 48,600, which is below 55,800. The figure is exactly 2·300·(3 + 9 + 81), that is, 300 arrays of each length. Write "For 300 random ascending arrays of each length 1, 2 and 4 …". The property itself reproduces: a run of 300 arrays of mixed lengths gave 9,246 pairs, all agreeing with (a).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 0.1 presentations | pins, headers, cables, arguments | L·n = B(peak+10⁶) vs B(peak+10⁸): room 9.9·10⁷; 6L+12 ≤ B(10⁸); ⌈log₂(2^(2L)+1)⌉ = 2L+1 = Nat.clog | holds; matches HostCodec fast_* steps | none |
| 0.2 cargo budgets | all 11, symbolic in T and B(i) | certificates: leading index peak−gap/20+10⁶¹⁴+10⁶ vs peak−gap/30, room 1.66·10⁸⁹⁸; cargo check leading peak−gap/20+10⁶²⁰ vs 10¹⁰²⁰ | holds; forms = fast_box…Cargo.test costs | none |
| 0.3 packets | all 10; log₂ forms for κ ≤ 2^B(1), credit | plans room 3.33·10⁸⁹⁸, letters per block 4.99·10⁸⁹⁸; credit: L+(peak−gap/10)T+1+10⁷¹⁰T < B(10⁶¹⁰) | holds; allot, reqs_card_le, digits_weight forms match | none |
| 0.4, 0.5 and the common route | all non-log₂ forms | T-degree ≤ 2; coefficient sums ≤ 2002 digits; least room 30000 (4 ≤ B(30000)); states 8.33·10⁸⁹⁷, sites gap/200−10⁶; top T² coefficient 15(peak−gap/10)² | holds | none |
| 1.1 bitonic list | b = 0…4, all Boolean arrays | Λ₂ = (0,1),(1,2),(0,2); (3,1,2,0)→(1,3,2,0)→(1,0,2,3)→(0,1,2,3); layer counts 0,1,3,6,10; direction-ignoring variant ends (0,2,1,3) | holds; Batcher sort_* and layers_fold match | none |
| 1.1 layers as comparators | b ≤ 3, a ≤ b+1, values {0,1,2} | layer = comparator composition for every a ≠ j; multiset kept exactly when a ≠ j; (0,0) sends (0,1) to (0,0) | holds | none |
| 1.2 traces | b = 0; Batcher eq_logbook_iff | b = 0: trace (x); statement same form as eq_logbook_iff | holds | none |
| 1.3 partners | h < 4, s < 9, r < 2^h, j < 6 | i = 5, h = 2: j=0→4, j=2→1, j=3→13; all instances agree; partner_local/partner_cross match | holds | none |
| 2.2 / `Network.check_iff` | (L,h,d) = (1,0,1),(1,0,2),(1,1,1),(2,0,1),(0,1,2), α = {0,1}; (1,0,1), α = {0,1,2}; 3 random networks each | exactly one passing family, the true one, for every input; L = 0: no neighbour; d = 0: trace = x | holds | none |
| 2.3(b) / `checkSorted_iff` | b ≤ 3, values {0,1,2} | output = input exactly for ascending input; multiset kept; Lean `bitonicList` = Batcher `layers` (strides a−1…0, phases 1…b) | holds | none |
| 2.4 shift | b ≤ 5; all arrays over {0,1,2}, b ≤ 3 | (10,11,12,13)→(13,10,11,12); testing bits 0…t gives (13,11,13,13); b = 0 gives X(0) | holds; shift_output matches | none |
| 2.5 costs | Net.testCost, sorter_quick, shift_quick, test_sorted | ck = 2^h(ℓ(2k+2)+1)+d(2^h(ℓ(k+k′+2)+1)+1)+1; sorter (2k+1)+c+1 then +2k+1 = 4k+c+3; shift (L+h)(k+2)+2k+1 | holds | none |
| 3.1 letters | order on (d,1), (d,−1) | numbers 1 and 2^(span+2)−1; Letter.addr_middle gives consecutive addresses | holds | none |
| 3.2(a) / `scan_iff` | 1600 random arrays; near-sum tuples; b = 0; unsorted; limit −1 | steps ⇔ (running sums ∧ fit) on all; ((d,0),(d′,2)), ℓ(d′)=1: z₁=2>1 fails; unsorted (1,1,1,0) passes with total 2 > 1; limit −1 breaks ⇐ | holds; hypotheses needed | C02 |
| 3.3 cargo check | L = ch = 0 | certificate (y,(z₀),((y₀,z₀))); check ⇔ z₀ = amount(y₀) ≤ ℓ(addr y₀) ⇔ fits | holds; Cargo.check_iff matches | none |
| 3.4 cargo costs | cut, comparison of letters | cut 3(L+ch)+4ℓ_a+2 from test_slot_zero at k = 1; comparison 5(ℓ_a+3)+4ℓ_a+5(ℓ_m+3)+1+2 = 9ℓ_a+5ℓ_m+33 | holds | none |
| 5.3 toy host | {0,1}², n = 3, 2^12 wirings; 3 sign tables | all signs 1: 17 at pin 0, 16 at pin 1; random signs: (8,7) and (−36,−37) = [i=0] + family sums | holds | none |
| 6.2 jobs | jobs 0,1,2, keys 0,1,0 | 1+3·2+2·4 = 15 aggregates, 15 distinct; tally/tally_prod hypotheses as stated | holds | none |
| 6.3 capsules | (#K,e,#Q,t) = (2,2,2,2),(3,2,2,3),(·,·,·,0),(1,1,1,1) | 17 ≤ 81; 87 ≤ 2197; 1 ≤ 1; 2 = 2 | holds | none |
| 7.3 session | Session.ok, exists_session | q̄ = B(30000) ≥ max(4, q̄); k̄ ≥ 1; width_le gives ⌈log₂κ⌉+2q̄ ≤ L | holds | none |
| 7.4 count | cap, i ≤ 3; ≤ 4 exponents in {−3…0} | specials ≤ 0 ⇔ #contents ≤ cap ∧ e = −i on all; admissible_plans, score_pinCounts match | holds | none |
| 7.5 / `exists_fast_host_pinCount` | one-tactic probe; NoPatchRuleByDiagonalization §4.2(b) hypothesis | probe closes nothing; the §4.2(b) hypothesis is the statement verbatim (elaborated in a probe file) | holds | none |
| 8.1 / `hostDiagonal` | both readings; quantifier order | dyadic Σ2^(−i)([i=0]+c_i) = 1+S_φ; mod m C₀ = 1+c₀; `HostDiagonal φ` derived by swapping ∀φ inside ∃F | holds; stepFlavor uses flavour-free verifier | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grades preceding below 10^5000 at a scale |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grades preceding below 10^5000 at a scale |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grades preceding below 10^5000 at a scale |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grades preceding below 10^5000 at a scale |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grades preceding below 10^5000 at a scale |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form sorts every linear order, depth h(h+1)/2; partner clause |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes | yes | output = x∘π (on main) |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes | yes | monotone maps commute with networks (on main) |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form sorts every linear order, depth h(h+1)/2; partner clause |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | run ⇔ local equations (finite Q); 2.2 writes its route for any α |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate, ∧/⟺ at k+l+1, selector |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀/∃ over I at #I·(k+1) |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | composition with easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2) |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products, options, sums, signed codes |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν, code order (len c+3)(k+l+3) |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | running totals per key, test at run ends (keys ordered; 3.2 adapts) |
| 3.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate, ∧/⟺ at k+l+1, selector |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀/∃ over I at #I·(k+1) |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2) |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fastness: product k+l+1, family #I(k+1), option, sum |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, products, negation, comparisons |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν, code order (len c+3)(k+l+3) |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | two's complement on n+2 digits |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products, options, sums, signed codes |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν, code order (len c+3)(k+l+3) |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | permission table P, scripts H, words Q_i; k≥1, q≥max(4,w) |
| 4.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate, ∧/⟺ at k+l+1, selector |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fastness: product k+l+1, family #I(k+1), option, sum |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into constructions |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, products, negation, comparisons |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | permission table P, scripts H, words Q_i; k≥1, q≥max(4,w) |
| 5.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products, options, sums, signed codes |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, validity, c_i, hosts, wirings, C_i, values, (a), Comparison |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a): f(ν(p,i)) = f(p) ⇒ f constant, every L |
| 5.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts (B(50), B(10^1200)), soups, type B |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate, ∧/⟺ at k+l+1, selector |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fastness: product k+l+1, family #I(k+1), option, sum |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, products, negation, comparisons |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test, extension by 0, padding injective |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, validity, c_i, hosts, wirings, C_i, values, (a), Comparison |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots when C nonempty |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test, extension by 0, padding injective |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts (B(50), B(10^1200)), soups, type B |
| 7.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate, ∧/⟺ at k+l+1, selector |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fastness: product k+l+1, family #I(k+1), option, sum |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into constructions |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, products, negation, comparisons |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test, extension by 0, padding injective |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | permission table P, scripts H, words Q_i; k≥1, q≥max(4,w) |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, validity, c_i, hosts, wirings, C_i, values, (a), Comparison |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, validity, c_i, hosts, wirings, C_i, values, (a), Comparison |
| 7.5 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and its pin form (b) |
| 8.1 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings and ω_φ |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, validity, c_i, hosts, wirings, C_i, values, (a), Comparison |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and its pin form (b) |

- Source locators checked: the 15 sampled sections against OAI26lib at 25d68c0. That is 13 files read: Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostCodec, Jobs, Soup, Host, DSLLift, SoupFast, DiskCable and HostSimulate, with every declaration the sampled locators name. Batcher, p. 309 (bitonic sorter, p levels) and p. 310 (p(p+1)/2 levels) were checked too, read from the running heads. All hold; the README flags no locator as unverified.
- Library declarations opened at the pins: Tau Ceti `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply` and `apply_comp_of_monotone` (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`), and `SimpleGraph.hypercube`, `hammingGraph_adj` and `hammingGraph_connected` (`TauCeti/Combinatorics/SimpleGraph/Hamming.lean`). Mathlib `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`, `Equiv.sum_comp`, `Fintype.sum_of_injective`, `Fintype.sum_bijective`, `List.Perm.eq_of_sortedLE`, `Tuple.sort` and `Tuple.monotone_sort`, each in the file the contracts name. Lean core `Nat.testBit_two_pow_mul_add`, `Nat.testBit_xor` and `Nat.xor_lt_two_pow`, checked by `#check`. No Mathlib or Tau Ceti declaration is a bitonic network.
- Cross-roadmap citations resolved: the 76 Needs citations in the table, at the heads NoPatchRuleByDiagonalization 665c444, NoPatchRuleByDiagonalizationPartIV ebd31d1, NoPatchRuleByDiagonalizationPartII 43e69c7, BooleanCircuitsAndBitArithmetic 9cb6560 and ArithmeticTensorPricesPartII 571f6d5, with ComparisonSortingAndSelection on main; also PlanarPricesInPositiveCharacteristic §2.4 (a_m) at 031ad26 from Downstream consumers. The restated Lean definitions (`Scale`, `Derivable`, `IntDerivable`, `Presentation`, `Soup`, `Host` and their fields) match NoPatchRuleByDiagonalization's Suggested.lean clause for clause.
- Automatic checks: all passed at this head. Rerun here: the dependency check shows 82 roadmaps, 324 edges, 0 problems; the section check shows 0 findings against d6212b7.
- Elaboration: `lake env lean` of Suggested.lean gives the 5 `sorry` warnings only. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `omega`) closes none of the 5 theorems. The elaborated signatures keep every binder the README states: α any type in 2.2, a linear order in 2.3(b), and nonnegative limits, consecutive addresses and a monotone array in `scan_iff`.
- Recomputed: every computed Check of Layers 1–7 (tables above) and all non-log₂ inequalities of Layer 0, with exact integers in T and B(i); the four log₂ forms by hand.
- Filed text: 9 sections compared (§§1–9 → 1.1–1.3, 2.1–2.5, 3.1–3.4, 4.1–4.5, 5.1–5.4, 6.1–6.3, 7.1–7.4, 8.1 and Layer 0); departures: none. Citations followed renumbered texts: Part I §§2, 3, 5, 11 became NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1, 4.2; the bitonic "addition" carried by BooleanCircuitsAndBitArithmetic §8 is now its §8.4; PlanarPricesInPositiveCharacteristic §1(b) became §2.4.
- Downstream use: HD_φ in every reading with one host (8.1, `hostDiagonal`; consumer NoPatchRuleByDiagonalization §4.3 (I1_φ), §5.1(a)), 8 clauses: scale → NoPatchRuleByDiagonalization §1.3 (`Scale`); host → §3.1 (`Host`); fast → §4.2 / ArithmeticTensorPricesPartII §8.1 (`Host.Fast`); reading φ → §1.1 (`Reading`); soup → §3.1 (`Soup`); type B → §4.2 (`Soup.SmallB`, `Soup.FastB`); input → `Scale.Input`; values → §3.1 (`Host.value`, `Soup.value`); route 7.5 + §4.2(b).
- Downstream use: the pin form (7.5, `exists_fast_host_pinCount`; consumer NoPatchRuleByDiagonalization §4.2(b)), 6 clauses: scale, fast host, soup of type B → as above; input → `Scale.Input`; pin counts C_i → §3.1 (`Host.pinCount`); signed counts c_i → §3.1 (`Soup.signedCount`). The §4.2(b) hypothesis typechecks as this theorem (probe file against Suggested.lean).

Overlap check: read NoPatchRuleByDiagonalizationPartIV, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and ComparisonSortingAndSelection. The shared objects and their owners:
- the bitonic sorting network: BooleanCircuitsAndBitArithmetic §8.4, cited by 1.1, which keeps only the layer form;
- cell-by-cell checking and totals per key: BooleanCircuitsAndBitArithmetic §§3.4 and 10.2; the variants 2.2 and 3.2 state how they differ;
- the bit-language calculus and permissions: NoPatchRuleByDiagonalizationPartIV;
- readings, scales, soups, hosts and HD_φ: NoPatchRuleByDiagonalization;
- hypercube constancy: NoPatchRuleByDiagonalizationPartII §5.1(a);
- comparator networks: ComparisonSortingAndSelection §§4.1–4.2.

Sorting on the cube and the budgets are owned here, as NoPatchRuleByDiagonalizationPartIV's scope says. No open pull request changes this roadmap, and no fully qualified Lean name is shared.

Source independence: 23 passages compared with 2 sources: the 15 sampled locators plus 8 prose passages (Layer 2, 3 and 7 openings, 6.2(ii), 7.3 route and Check, Summary, 4.4 credit) against OAI26lib docstrings and Batcher pp. 309–310. None is shared beyond technical terms. The largest share is OAI26lib, cited in all 35 sections with locators; Batcher is cited in 1 (1.1). Contents compared with OAI26lib's modules: Layers 1–7 track the modules Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate in an order the Needs lines force (2.2 needs 1.3; 3.3 needs 2.2–2.4; 4.4 needs 3.1; 5.1 needs 2.3, 3.3 and 4.4; 7.4 needs 6.1; 7.5 needs 5.3; 8.1 needs 7.5). Layer 0, 5.3, 6.3, 7.3, 7.5 and 8.1 each draw on several modules: independent.

Research link: the host diagonal 8.1 is the input (I1_φ) of the diagonal argument by which the patch rule fails (NoPatchRuleByDiagonalization §§4.3 and 5.1), proved for both readings in OpenAI's formal development (OAI26lib, D/HostSimulate.lean, Host.stepFlavor) and stated with a locator by ArithmeticTensorPricesPartII §8.1(a); Layers 1–2 rest on Batcher (1968). Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (openai/math, 25d68c0, unrefereed) carries every headline (Net.check_iff, checkSorted_iff, Cargo.steps_iff, Session.score_pinCounts, Host.stepFlavor), which meets published mathematics and importance and fit; field: combinatorics of sorting networks and signed counts; personal: no source author is CBirkbeck; lowest rung: Tau Ceti's ComparatorNetwork.

## Not verifiable

- The 42 budget inequalities that OAI26lib's `diag_bound` closes without printing: checked by recomputation, not against printed goals.

## Source issues

- none

## For the human reviewers

- Licence: Suggested.lean's `sorter`, `CheckSorted`, `checkSorted_iff`, `Network.check_iff`, `slot` and `flatten` carry the names and statement shapes of OAI26lib D/HostNetwork.lean (openai/math at 25d68c0, Apache-2.0, copyright line unfilled); the README credits the library.
