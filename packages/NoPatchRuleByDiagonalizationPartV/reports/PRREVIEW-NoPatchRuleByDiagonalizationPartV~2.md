# Review of NoPatchRuleByDiagonalizationPartV (pull request #8014 at d995b12)
**Verdict:** accepted

**Summary.** Accepted: no finding. This head is the one the previous review read, so its two small corrections stand unrepaired; the whole roadmap was reviewed again and independently. Every computed Check of Layers 0–7 reproduces, the 15 sampled locators match the formal library and Batcher's paper, all 76 supplier citations resolve to sections that state what is used, and the five Lean statements elaborate and say what the README says. Three small corrections, none blocking, and no format note; the human reviewers have two points to decide (shared declaration names, and the layer-to-file correspondence with the formal library).

## C01 — The pull request's description breaks off at "The route has four steps:" and lists no steps

Not repaired since the previous review (same head, same description). The prose paragraph after the summary block ends with that colon and the next paragraph begins "Roadmap folder …", so a reader is promised an outline and gets none. Delete the sentence, or complete it, for example: "The route has four steps: sorting and checking traces on the hypercube from the neighbours (Layers 1–3, with the budgets of Layer 0); the universal signed count of plans and the host V that computes it (Layers 4–5); the simulation of a soup by an input of permissions (Layers 6–7); the host diagonal from the pin form (Layer 8)."

## C02 — The Check "Near the running sums" of 3.2 counts 55,800 pairs, which 300 arrays in all cannot give

Not repaired since the previous review. The Check reads "For 300 random ascending arrays of 1, 2 and 4 letters … (55,800 pairs over two runs, computed)" (README line 358). An array of n letters has 3^n tuples within 1 of its running sums, so 300 arrays of length at most 4 give at most 300·81 = 24,300 pairs a run and 48,600 over two. The figure is 2·300·(3 + 9 + 81): 300 arrays of each length. A rerun with 300 arrays of each of the lengths 1, 2 and 4, twice, gave exactly 55,800 pairs, all agreeing with (a). Write "For 300 random ascending arrays of each of the lengths 1, 2 and 4 …".

## C03 — The Summary's gloss of a soup leaves out the exponent weight, so it describes the sum of all signed counts and not the value S_φ

In the second paragraph of the Summary (README line 5) the host is said to exceed by 1 "every soup small and fast of type B, a soup being a signed sum, over the multisets of rows that respect a cap, a window for the exponent sum and a threshold at each coordinate, of the products of their weights". The value that the host diagonal compares is S_φ(x) = Σ_μ ω_φ(e(μ))·Π weight (NoPatchRuleByDiagonalization §3.1), with ω_φ(e) = 2^e in the dyadic reading and [e = 0] modulo m; the sum as glossed is Σ_i c_i(x), which is neither. No stated result is touched: the headline bullets, 7.5 and 8.1 use c_i and S_φ correctly, and the Check "Two readings at once" of 8.1 computes both values. Adding "each weighted by ω_φ of its exponent sum (2^e in the dyadic reading, [e = 0] modulo m)" after "the products of their weights" makes the sentence exact.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 0.1 presentations (sampled) | 4 inequalities; cost forms against HostCodec | rooms 9.9·10⁷, 9·10⁸, 9.9·10⁷, 9·10⁸; L·n = B(peak+10⁶); pin cost 3(clog+3), header L+B(10⁸)+3, family L(n+1) | holds; forms match fast_pinCodec … fast_invocCodec | none |
| 0.2 cargo budgets (sampled) | 11, as polynomials in T and B(i) | certificates: lead peak−gap/20+10⁶¹⁴+10⁶, room 1.666·10⁸⁹⁸; cargo check lead peak−gap/20+10⁶²⁰; ch² coefficient 10; 9ℓ_a+5ℓ_m+33 = 5(ℓ_a+3)+4ℓ_a+5(ℓ_m+3)+3 | holds; fast_cert and Cargo.test compose as written | none |
| 0.3, 0.4, 0.5 and the common route | all remaining inequalities; 4 log₂ forms | max T-degree 2; coefficient sums ≤ 2002 digits; rooms 3.33·10⁸⁹⁸ (plans), 5.0·10⁸⁹⁸ (letters), 8.33·10⁸⁹⁷ (states), 5.0·10⁸⁹⁷ (sites); least polynomial room 30000; site-check top coefficient 15(peak−gap/10)² | holds; grade (0,i₀,2,C) precedes (0,j,0,1) | none |
| 1.1 bitonic list (sampled) | b = 0…4 Boolean; b ≤ 3 over {0,1,2} | Λ₂ = (0,1),(1,2),(0,2); (3,1,2,0)→(1,3,2,0)→(1,0,2,3)→(0,1,2,3); counts 0,1,3,6,10; undirected variant ends (0,2,1,3); Lean `bitonicList 2` = same list (decide) | holds; Batcher layers, minSel, layers_fold match | none |
| 1.1 layers as comparators | b ≤ 3, j < b, a ≤ b+1, values {0,1,2} | layer = product of 2^(b−1) directed comparators whenever a ≠ j; multiset kept exactly when a ≠ j; (0,0): (0,1)→(0,0), (0,1): (0,1)→(0,1) | holds | none |
| 1.3 partners | h < 4, s < 9, r < 2^h, j < 6 | 5⊕1 = 4, 5⊕4 = 1, 5⊕8 = 13; identity on all instances | holds | none |
| 2.1 networks (sampled) | source structure Net | depth, dir, upd, run with laws zero and succ; README run by recursion; depth 0 gives X | holds | none |
| 2.2 / `Network.check_iff` | (L,h,d) = (1,0,1),(1,0,2),(1,1,1),(2,0,1),(0,1,2),(2,0,2),(1,1,2) over {0,1}; (1,0,1) over {0,1,2}; 3 random networks each, all inputs, all families | passing families: exactly 1 each time, the true one; `slot 1 1 (true, 0)` = 2 = σ·2^h + r | holds | none |
| 2.3(b) / `checkSorted_iff` | b ≤ 3, values {0,1,2}, all arrays | output = sorted input always; output = input ⇔ input ascending | holds; source sorter_eq_iff, checkSorted_iff same shape | none |
| 2.4 shift (sampled) | b ≤ 5 on distinct values; b ≤ 3 all arrays over {0,1,2} | (10,11,12,13)→(13,10,11,12); bits 0…t tested: (13,11,13,13); output X(i−1 mod 2^b) on all | holds; shift, shift_output match | none |
| 2.5 costs (sampled) | testCost, test_sorted, sorter_quick, shift_quick, test_slot_zero | ck as README; sorted +2^h(ℓ(2k+2)+1)+1; (2k+1)+c+1 then +2k+1 = 4k+c+3; (L+h)(k+2)+2k+1 | holds | none |
| 3.2(a) / `scan_iff` | 55,800 near-sum pairs; 40,000 random (z, array) pairs incl. an order not by value; 3 controls | steps ⇔ right side on all; ((d,0),(d′,2)), ℓ(d′)=1: both false; unsorted (1,1,1,0): steps true, totals 2 > 1; limit −1: steps true, right side false | holds; each hypothesis needed | C02 |
| 3.3 cargo check (sampled) | source Cargo.Check, check_iff; L = ch = 0 | three clauses as README; iff "v = cert x ∧ Fits x"; one letter: z₀ = amount ≤ limit | holds | none |
| 3.4 costs (sampled) | fast_cert, test_letter_le, test_step, Cargo.test | B(peak−gap/30); B(10⁶¹⁵), B(10⁶²⁰), B(10¹⁰²⁰) at cost-1 inputs | holds | none |
| 4.3 admissibility (sampled) | source Admissible, score | four clauses (permitted, queue monotone, boxes ≤ θ, specials ≤ 0); finsum of weights | holds | none |
| 4.4 credit | two requests at a bit-1 processor | −2^span + #requests ≤ 0 since #requests ≤ N(2^qh+1)κ ≤ 2^span; with credit −1 total +1 | holds | none |
| 4.5 costs (sampled) | fast_payload … fast_plan, digits_weight, easy_letters | payload span+37+3(B+1)+ā(…)+3; weight 12(2^qh+1); letters at k+1 | holds | none |
| 5.2 packing | (ℓ,n) = (2,5),(2,6),(3,7),(2,4) | reversal law on all pairs; slot ℓ zero for the first three; (2,4): pair = 1111 | holds | none |
| 5.3 host (sampled) | toy {0,1}², n = 3, 2¹² wirings; 4 sign tables | all signs 1: 17 at pin 0, 16 at pin 1; random: (7,6), (10,9), (2,1) = [i=0] + 6, 9, 1 | holds; table, verifier_count match | none |
| 6.1 tapes | #I = 4, #α = 2, all 6 orders of α ∪ {none} | 15 ascending tapes, 15 distinct contents, each order | holds | none |
| 6.2 jobs | jobs 0,1,2, keys 0,1,0 | 1 + 3·2 + 2·4 = 15 aggregates, 15 distinct | holds | none |
| 6.3 capsules | (2,2,2,2), (3,2,2,3), t = 0, (1,1,1,1) | 17 ≤ 81; 87 ≤ 2197; 1 ≤ 1; 2 = 2 | holds | none |
| 7.1 legal data (sampled) | source box, blank, row, exterior, Legal | specials (1, e, −e); (−cap, i, −i) at the all-zero processor only; blank weight 1 | holds | none |
| 7.2 legality cost (sampled) | test_legal | width B(30000), cost B(10⁷⁰⁰); 2ℓ_D + ℓ_D(B(10⁶²⁰)+2) + ℓ_D(B(10⁶³⁰)+2) + ā + B(10⁹) + 6 from three image tests and two ∨ | holds | none |
| 7.4 specials | cap, i ≤ 3; ≤ 4 exponents in {−3…0} | (n−cap, e+i, −e−i) all ≤ 0 ⇔ n ≤ cap ∧ e = −i on all instances | holds | none |
| 7.5 / `exists_fast_host_pinCount` (sampled) | one-tactic probe; source score_pinCounts, diagonal | probe closes nothing; C_i = [i=0] + score = [i=0] + c_i | holds | none |
| 8.1 / `hostDiagonal` (sampled) | both readings; probe deriving Part I's `HostDiagonal φ` shape | dyadic Σ2^(−i)([i=0]+c_i) = 1+S_φ; modulo m: C₀ = 1+c₀; derivation elaborates in 2 lines; stepFlavor uses verifier s for every flavour | holds | C03 (Summary gloss only) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grade (0,i₀,2,C) precedes (0,j,0,1) below 10^5000 when i₀ < j |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grade (0,i₀,2,C) precedes (0,j,0,1) below 10^5000 when i₀ < j |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grade (0,i₀,2,C) precedes (0,j,0,1) below 10^5000 when i₀ < j |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grade (0,i₀,2,C) precedes (0,j,0,1) below 10^5000 when i₀ < j |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b): grade (0,i₀,2,C) precedes (0,j,0,1) below 10^5000 when i₀ < j |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form sorts every linear order, depth h(h+1)/2; partner clause |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes | yes | on main: output = x∘π, concatenation |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes | yes | on main: monotone maps commute with networks |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form sorts every linear order, depth h(h+1)/2; partner clause |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | run ⇔ local equations, finite Q; 2.2 writes its own induction for any α |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions; fast cost k bounds the length |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate, connectives at k+l+1, selector at k+l+m+1 |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀/∃ over I at #I·(k+1) |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | composition with easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2), with a constant at len c·(k+2) |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | lengths: product sum, option 1+len, sum 2+len+len, signed n+2 |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν injective, order at (len c+3)(k+l+3), ⪯ one more |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | running totals per key and the test at run ends, keys ordered; 3.2 orders addresses by runs |
| 3.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions; fast cost k bounds the length |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate, connectives at k+l+1, selector at k+l+m+1 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀/∃ over I at #I·(k+1) |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2), with a constant at len c·(k+2) |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fast: product k+l+1, family #I(k+1), option 3k+1, sum 3(k+l)+5 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, negation, comparisons; product of signs at #t·2(k+6) |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} fast at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν injective, order at (len c+3)(k+l+3), ⪯ one more |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | |z| ≤ 2^n on n+2 two's-complement digits |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | lengths: product sum, option 1+len, sum 2+len+len, signed n+2 |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν injective, order at (len c+3)(k+l+3), ⪯ one more |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | P, H with k ≥ 1, n ≥ ⌈log₂((len c+k)²)⌉+2q; Q_i easy at the cost of x, y |
| 4.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions; fast cost k bounds the length |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate, connectives at k+l+1, selector at k+l+m+1 |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fast: product k+l+1, family #I(k+1), option 3k+1, sum 3(k+l)+5 |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products, families, options, sums |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, negation, comparisons; product of signs at #t·2(k+6) |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} fast at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | P, H with k ≥ 1, n ≥ ⌈log₂((len c+k)²)⌉+2q; Q_i easy at the cost of x, y |
| 5.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | lengths: product sum, option 1+len, sum 2+len+len, signed n+2 |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D, processors, neighbours |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, c_i, C_i, values, regrouping (a), Comparison on soups without coordinates |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a): f(ν(p,i)) = f(p) for all p, i gives f constant, every L |
| 5.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions; fast cost k bounds the length |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts B(50), B(10^1200); type B: cap N·B(10^1000−10^899), width B(30000), cost B(10^600) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate, connectives at k+l+1, selector at k+l+m+1 |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2), with a constant at len c·(k+2) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fast: product k+l+1, family #I(k+1), option 3k+1, sum 3(k+l)+5 |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, negation, comparisons; product of signs at #t·2(k+6) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} fast at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test len c·q′+k+len d·(p+2)+2, extension by 0, padding |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions; fast cost k bounds the length |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, c_i, C_i, values, regrouping (a), Comparison on soups without coordinates |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots when C is nonempty |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test len c·q′+k+len d·(p+2)+2, extension by 0, padding |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts B(50), B(10^1200); type B: cap N·B(10^1000−10^899), width B(30000), cost B(10^600) |
| 7.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions; fast cost k bounds the length |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | gate, connectives at k+l+1, selector at k+l+m+1 |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | equality at len c·(k+l+2), with a constant at len c·(k+2) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | fast: product k+l+1, family #I(k+1), option 3k+1, sum 3(k+l)+5 |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products, families, options, sums |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, negation, comparisons; product of signs at #t·2(k+6) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0..m−1} fast at 3(⌈log₂m⌉+3), signed at 7n+37 |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image test len c·q′+k+len d·(p+2)+2, extension by 0, padding |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | P, H with k ≥ 1, n ≥ ⌈log₂((len c+k)²)⌉+2q; Q_i easy at the cost of x, y |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, c_i, C_i, values, regrouping (a), Comparison on soups without coordinates |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, c_i, C_i, values, regrouping (a), Comparison on soups without coordinates |
| 7.5 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and the pin form (b), same host in every reading |
| 8.1 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings, ω_φ with ω_φ(0) = 1 |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, c_i, C_i, values, regrouping (a), Comparison on soups without coordinates |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and the pin form (b), same host in every reading |

- Source locators checked: all 344 declaration names in the README's locator lines found as declarations in the 13 files of OAI26lib at 25d68c0 (Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostCodec, Jobs, Soup, Host, DSLLift, SoupFast, DiskCable, HostSimulate); the statements of the 15 sampled sections read there (OAI26lib line 444–458 of HostSimulate for 7.5 and 8.1). Batcher: the p levels and ½p(p+1) levels statements read on the third and fourth pages of the copy.
- Library declarations opened at the pins: Tau Ceti `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, `apply_comp_of_monotone` (`TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`); `SimpleGraph.hypercube`, `hammingGraph_adj`, `hammingGraph_connected` (`TauCeti/Combinatorics/SimpleGraph/Hamming.lean`); Mathlib `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`, `Tuple.sort`, `Tuple.monotone_sort`, in the files the contracts name; `Fintype.sum_of_injective`, `Fintype.sum_bijective`, `Equiv.sum_comp`, `List.Perm.eq_of_sortedLE`, `Nat.testBit_two_pow_mul_add`, `Nat.testBit_xor`, `Nat.xor_lt_two_pow` by `#check`. No bitonic network in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: the 76 of the table, at NoPatchRuleByDiagonalization 665c444, NoPatchRuleByDiagonalizationPartIV ebd31d1, NoPatchRuleByDiagonalizationPartII 43e69c7, BooleanCircuitsAndBitArithmetic 9cb6560, ArithmeticTensorPricesPartII 571f6d5, ComparisonSortingAndSelection on main; also NoPatchRuleByDiagonalization §§4.3, 5.1 and PlanarPricesInPositiveCharacteristic §2.4 (031ad26) from the prose. The restated Lean definitions equal those of NoPatchRuleByDiagonalization's Lean file declaration by declaration (two differ only in taking `neighbour` outside the `Scale` namespace).
- Automatic checks: all passed at this head. Rerun: dependency check `depcheck: 82 roadmaps, 324 edges, 0 problem(s)`; section check `sections: 0 finding(s) against d6212b789d01`. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` gives 5 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) closes none of the 5 theorems. `#check @scan_iff` shows the nonnegative limits, the consecutive-address hypothesis and `Monotone a` as explicit binders; no declaration depends on a section variable its type omits.
- Filed text: 9 sections compared (board issue 40750, §§1–9 → 1.1–1.3, 2.1–2.5, 3.1–3.4, 4.1–4.5, 5.1–5.4, 6.1–6.3, 7.1–7.4 with 7.5 added, 8.1, Layer 0 with all 48 inequalities); departures: none. Citations follow the texts to their present numbers (Part I §§2, 3, 5, 11 → §§1.3, 1.4, 3.1, 4.2; Part II §6(a) → §5.1(a); the bitonic addition → BooleanCircuitsAndBitArithmetic §8.4; PlanarPricesInPositiveCharacteristic §1(b) → §2.4).
- Downstream use: HD_φ for every φ with one host (8.1, `hostDiagonal`; consumer NoPatchRuleByDiagonalization §4.3 (I1_φ), §5.1(a)), 8 clauses: scale → NoPatchRuleByDiagonalization §1.3 (`Scale`); host → §3.1 (`Host`); fast → ArithmeticTensorPricesPartII §8.1 (`Host.Fast`); reading → §1.1 (`Reading`); soup → §3.1 (`Soup`); type B → `Soup.SmallB`, `Soup.FastB`; input → `Scale.Input`; values → §3.1 (`Host.value`, `Soup.value`).
- Downstream use: the pin form (7.5, `exists_fast_host_pinCount`; consumer NoPatchRuleByDiagonalization §4.2(b)), 6 clauses: scale, fast host, soup of type B → as above; input → `Scale.Input`; C_i → §3.1 (`Host.pinCount`); c_i → §3.1 (`Soup.signedCount`, restated here since Part I's Lean file does not state it).

Overlap check: read NoPatchRuleByDiagonalizationPartIV, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and ComparisonSortingAndSelection; the bitonic sorting network: BooleanCircuitsAndBitArithmetic §8.4 (1.1 keeps the layer form and cites it); cell-by-cell checking and totals per key: BooleanCircuitsAndBitArithmetic §§3.4, 10.2 (2.2 and 3.2 are stated variants); the bit-language calculus, permissions, order of monomials: NoPatchRuleByDiagonalizationPartIV; readings, scales, soups, hosts, HD_φ: NoPatchRuleByDiagonalization; hypercube constancy: NoPatchRuleByDiagonalizationPartII §5.1(a); comparator networks: ComparisonSortingAndSelection §§4.1–4.2; sorting on the cube and the budgets: this roadmap, as NoPatchRuleByDiagonalizationPartIV's scope says. No other open roadmap states a bitonic network or the host diagonal's route, and no fully qualified Lean name is shared.

Source independence: 12 passages compared with 2 sources (the module docstrings of HostSimulate, HostCargo, HostNetwork, HostPacket, HostVerify and Host against the openings of Layers 2–5 and 7, the Summary, the Route and Check of 7.3; four docstrings of `Suggested.lean`; 1.1 against Batcher), none shared beyond technical terms (longest common run 4 words); largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib's files: Layer 1 ↔ Batcher, 2 ↔ HostNetwork, 3 ↔ HostCargo, 4 ↔ HostPacket, 5 ↔ HostVerify, 6 ↔ Jobs, 7 ↔ HostSimulate, in the order the needs 1.3 → 2.2 → 3.3 → 4.4 → 5.1 → 5.3 → 7.5 and 6.1 → 7.4 force; Layer 0 gathers steps of five files, 1.1 takes the sorting theorem from BooleanCircuitsAndBitArithmetic §8.4, 7.5 and Layer 8 are regrouped: independent.

Research link: 8.1 is the input (I1_φ) of the diagonal argument by which the patch rule fails (NoPatchRuleByDiagonalization §§4.3, 5.1), proved for both readings in OpenAI's formal development (OAI26lib, HostSimulate.lean, stepFlavor, 2026) and stated by ArithmeticTensorPricesPartII §8.1(a); Layer 1 rests on Batcher (1968). Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (openai/math at 25d68c0, unrefereed) carries every headline (Net.check_iff, checkSorted_iff, Cargo.steps_iff, verifier_count, score_pinCounts, stepFlavor), meeting published mathematics and importance and fit; field: combinatorics (sorting networks, hypercube, signed counts); no source author is the pull request's author; lowest rung: Tau Ceti's comparator networks and Hamming graphs.

## Not verifiable

- Batcher's printed page numbers 309 and 310: the copy's running heads are not legible in the text read; the pages were matched as the third and fourth of the eight pages 307–314.
- The 42 budget inequalities that the formal library's proofs close without printing: checked by recomputation from the cost formulas, not against printed goals, as the README itself says.
- Search of the pinned libraries by docstring for near-matches of the Lean declarations: the search service returned errors; the search by constants and by object (bitonic, comparator network, hypercube) found none.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `sorter`, `CheckSorted`, `checkSorted_iff`, `Network.check_iff`, `slot` and `flatten` carry the names, the binder names x and v and the statement shapes of lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean (openai/math at 25d68c0, Apache-2.0); the README credits the library.
- Arrangement: Layers 1–7 correspond one to one to seven files of the formal library, in an order the dependencies force; Layer 0 and Layer 8 do not. Whether that correspondence is acceptable for a roadmap of one formal development is yours to judge.
