<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42907#issuecomment-7960217246 -->
Red team round 1 pass a (claude) of 60a0e49

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources (a seven-word overlap search of the whole README and `Suggested.lean` against the thirteen cited files of OAI26lib and against Batcher's paper, and ten statements read side by side), none shared beyond file paths, one quoted title and code tokens that the statement forces; largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib (its cited modules in import order): Layers 1–5 and 7 fall in the order of the modules Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostSimulate, an order the needs lines force (2.3 needs 1.1; 3.3 needs 2.2–2.4; 4.4 needs 3.1; 5.1 needs 2.3, 3.3, 4.4; 7.4 needs 4.3 and 6.1; 7.5 needs 5.3), while Layer 0 (inequalities gathered from five modules), Layer 6 (Jobs with part of Soup) and Layers 7–8 (one module split in two) are the roadmap's own grouping: independent.

**Research link:** the host diagonal (8.1) is the first of the four inputs of the diagonal argument of NoPatchRuleByDiagonalization §§4.3 and 5.1, which gives the failure of the two-error crossing rule of ArithmeticTensorPricesPartII §8.1 and its residue form in PlanarPricesInPositiveCharacteristic §2.4; the sorting network is Batcher's (1968). Rests on the README's Summary and on those sections, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, folder Transcendence/Tensor/Diagonal, unrefereed), which carries all four headlines. Field: mathematics (sorting networks, circuit size, counting), passes. No cited author or owner matches the pull request's author. Batcher: AFIPS Conference Proceedings 32 (1968), read on the author's page.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Requests (4.2), the placing of letters in a block (4.4) and the packing of states (5.2) rest on length bounds whose only stated proof is in 4.5 and 5.4, sections that need them

   An implementer who follows the needs lines cannot build 4.2, 4.4 or 5.2: each uses a bound that the README proves only later, in a section that depends on it, so the sections as written form two cycles that the needs lines hide.

   In 4.2 (line 419) the request of a datum is read as a processor because "κ ≤ B(10^710) and ⌈log₂ κ⌉ + 2q̄ ≤ L by 0.3", and in 4.4 (line 443) the letters fit a block by the same section. But 0.3 (line 84) proves these inequalities "with ℓ_D ≤ B(10^620) the length of the presentation of data": that bound is a hypothesis there. The only place the README proves it is 4.5 (line 462: the presentation of data is fast with cost B(10^620), which includes its length), and 4.5 needs 4.4 (line 466), which needs 4.2 (line 450). So 4.2 → 4.5 → 4.4 → 4.2. In the same way 5.2 (line 502) takes "2ℓ < n (0.4)", where 0.4 (line 104) assumes ℓ ≤ B(peak − gap/40) for the presentation of states; the README proves that bound only in the route of 5.4 (line 541, "states and sites are fast with costs B(peak − gap/40) …"), and 5.4 needs 5.3 (line 539), which needs 5.2 (line 525). So 5.2 → 5.4 → 5.3 → 5.2. The section check passes only because none of these edges is on a needs line. The formal library has no such cycle: in D/HostPacket.lean, fast_data stands before requests, and requests_le uses only its length bound; in D/HostVerify.lean, fast_state and length_ok stand before pair (OAI26lib, HostPacket.lean lines 119–128 and HostVerify.lean lines 126–173 of the extractions).

   No statement changes. The smallest repair keeps every section and every id: say where each length bound is proved before it is used. Either (i) in 4.2 and in 5.2 add one sentence each: the length of the presentation of data (of states) is the sum of the lengths of its components (NoPatchRuleByDiagonalizationPartIV §2.1, with the definitions of 4.1, resp. of 4.1, 2.2, 3.3 and 5.1), and it is at most the left side of the inequality for data in 0.3 (for states in 0.4), since each rule of NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4 gives a cost at least the length; and add that section to the two needs lines and Dependencies sentences. Or (ii) say in 4.5 and in 5.4 that the fastness of the presentations (payloads, packets and data; states and sites) uses only 4.1 (resp. 5.1) and Layer 0, state those clauses before 4.2 and 5.2 use them, and cite them there. Tested on the two cycles above: with (i), 4.2 and 5.2 no longer need 4.5 or 5.4; with (ii), the fastness clauses no longer need 4.4 or 5.3.

**Summary.** One finding (P2), on the order of building: three sections use length bounds whose only stated proof lies in later sections that need them. One small correction and one format note, neither blocking. Every stated theorem, Check and cost formula that I recomputed holds; every supplier section cited exists at its current head and states what is used; the filed text is carried without departure.

Source independence: 15 passages compared with 2 sources (a seven-word overlap search of the whole README and `Suggested.lean` against the thirteen cited files of OAI26lib and against Batcher's paper, and ten statements read side by side), none shared beyond file paths, one quoted title and code tokens that the statement forces; largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib (its cited modules in import order): Layers 1–5 and 7 fall in the order of the modules Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostSimulate, an order the needs lines force (2.3 needs 1.1; 3.3 needs 2.2–2.4; 4.4 needs 3.1; 5.1 needs 2.3, 3.3, 4.4; 7.4 needs 4.3 and 6.1; 7.5 needs 5.3), while Layer 0 (inequalities gathered from five modules), Layer 6 (Jobs with part of Soup) and Layers 7–8 (one module split in two) are the roadmap's own grouping: independent.

Research link: the host diagonal (8.1) is the first of the four inputs of the diagonal argument of NoPatchRuleByDiagonalization §§4.3 and 5.1, which gives the failure of the two-error crossing rule of ArithmeticTensorPricesPartII §8.1 and its residue form in PlanarPricesInPositiveCharacteristic §2.4; the sorting network is Batcher's (1968). Rests on the README's Summary and on those sections, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, folder Transcendence/Tensor/Diagonal, unrefereed), which carries all four headlines. Field: mathematics (sorting networks, circuit size, counting), passes. No cited author or owner matches the pull request's author. Batcher: AFIPS Conference Proceedings 32 (1968), read on the author's page.

## C01 — The needs lines of 4.5 and 7.2 omit sections their routes use

A reader who builds from the needs lines misses three inputs, none of which creates a cycle. In 4.5 the first inequalities of 0.3 take the boxes and the amounts fast with costs B(10^611) and B(10^612) and the headers fast with cost B(10^9) (the terms ā(B(10^611) + B(10^612) + 2) and 3B(10^9), lines 86 and 88): these are proved in 3.4 with 0.2, and stated in 0.1, but the needs line of 4.5 (line 466) lists neither 0.1 nor 3.4. In 7.2 the route (line 653) tests the image of the presentation "of the headers, cost B(10^9)" and its closing inequality in 0.5 takes ℓ_D ≤ B(10^620): these are 0.1 and 4.5, and the needs line (line 651) lists neither. Add 0.1 and 3.4 to 4.5, and 0.1 and 4.5 to 7.2, with the matching words in the two Dependencies paragraphs.

## N01 — Seven declarations of `Suggested.lean` bear the names of the library's declarations for the same objects

`slot`, `flatten`, `sorter`, `Check`, `check_iff`, `CheckSorted` and `checkSorted_iff` are also the names in D/HostNetwork.lean; the bodies differ (the run is a definition here and a field there, the star is two arguments here). The filed text (its paragraph on notation and conventions, board issue 40750) says that identifiers of the library appear only in source lines. Nothing needs to change for the mathematics; a sentence in the Conventions ("Formal statements") saying that these names are the library's would tell the reader. Listed for the human reviewers as well.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Λ_b, trace | Λ_2 on (3, 1, 2, 0); always-min variant; layer (0, 0) at b = 1 | (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3); variant ends (0, 2, 1, 3); (0, 1) ↦ (0, 0) | agrees | none |
| 1.1 layer as comparators | i with bit j = 0, bit a = 0 and 1 | min on i iff bit a of i is 0; exactly one of i, i + 2^j has bits j, a equal when a ≠ j | agrees | none |
| `bitonicList` | b = 0, 1, 2 | [], [(0, 1)], [(0, 1), (1, 2), (0, 2)]; lengths 0, 1, 3 | equals Λ_b | none |
| 1.3 partners | h = 2, s = 1, r = 1, j = 0, 2, 3 | 4 = 4·1 + 0; 1 = 4·0 + 1; 13 = 4·3 + 1 | agrees | none |
| 2.2 / `Network.check_iff` | L = 0; L = 1, h = 0, exchange layer; `slot` unfolded | (p, r) ↦ r + 2^h·σ(p) with σ(p) = Σ p_j 2^j; partner of slot(p, r) across j_t ≥ h is slot(ν(p, j_t − h), r) | true as typed, at README generality | none |
| 2.3(b) / `checkSorted_iff` | L + h = 0; X ascending and not | depth 0, check reads own 0 = y twice; R_d = X iff X ascending | true | none |
| 2.4 shift | b = 2 on (10, 11, 12, 13); bits 0..t variant; b = 0 | (11, 10, 13, 12) then (13, 10, 11, 12); variant (13, 11, 13, 13); depth 0 | agrees | none |
| 2.5 costs | ck from the rules; sorter and shift updates | 2^h(ℓ(2k+2)+1) + d(2^h(ℓ(k+k′+2)+1)+1) + 1; (2k+1) + c + 1 + 2k + 1 = 4k + c + 3; t(k+2) + 2k + 1 | equal the stated formulas and `Net.testCost` | none |
| 3.2(a) / `scan_iff` | b = 0; one run; ((d, 0), (d′, 2)) with ℓ(d′) = 1; unsorted ((d,1),(d′,1),(d,1),(d′,0)); ℓ(d′) = −1 unused | z_0 = amount ≤ ℓ; cut only at 0 tests the total; z_1 = 2 > 1 fails; z = (1, 1, 1, 0) passes with total 2 > 1; total 0 > −1 | both directions hold under `ha`, `hrun`, `hlimit`; each hypothesis needed | none |
| 3.1 order | (d, 1) against (d, −1) | numbers 1 and 2^(span+2) − 1 | agrees | none |
| 3.3 | L = 0, ch = 0 | certificate (y, (z_0), ((y_0, z_0))); check is z_0 = amount ≤ ℓ | agrees | none |
| 4.4(i) | x(q) = 1 and 0; credit −1 with two requests | −2^span + #requests ≤ 0 by N(2^qh + 1)κ ≤ 2^span; #requests ≤ 0 iff none; −1 + 2 = +1 | agrees | none |
| 5.2 packing | (ℓ, n) = (2, 5), (2, 4) | slots 0, 1 and 3, 4 disjoint, slot 2 is 0; at n = 4 slot 2 holds a bit of a′, all-ones pair is hot | agrees | none |
| 5.3 pin counts | hot p beside a packing; family of states; toy host | 1 at slot n − 1 − ℓ against 0 at slot ℓ; z^p_j = z^(ν(p,j))_∘; 2^12 wirings, 1 + 16 = 17 at pin 0, 16 elsewhere | agrees | none |
| 6.1 | #I = 4, #α = 2; (a, none), (none, a) | 15 monotone tapes, 15 multisets; same contents, different tapes | agrees | none |
| 6.2 | jobs 0, 1, 2 with keys 0, 1, 0; empty emission | 1 + 3·2 + 2·4 = 15; empty profile and {j} collide | agrees | none |
| 6.3 | (2, 2, 2, 2), (3, 2, 2, 3), (1, 1, 1, 1) | 1 + 12 + 4 = 17 ≤ 81; 1 + 18 + 60 + 8 = 87 ≤ 2197; 2 = 2 | agrees | none |
| 7.1, 7.4 specials | exterior at the zero processor, rows, blanks | totals #m − cap, e + i, −e − i; all ≤ 0 iff #m ≤ cap and e = −i; then −D ≤ e ≤ 0 | agrees with `Soup.Valid` | none |
| 7.3 | hypotheses of NoPatchRuleByDiagonalizationPartIV §7.3 | k̄ ≥ 1; q̄ ≥ max(4, q̄) from 4 ≤ B(30000); L ≥ B(1) + 2B(30000) ≥ ⌈log₂ κ⌉ + 2q̄ | met | none |
| 7.5 / `exists_fast_host_pinCount` | soup without coordinates; finiteness of the sums | added coordinate keeps valid multisets; valid multisets have ≤ cap rows, wirings finite, so both `finsum`s are finite sums | true as typed | none |
| 8.1 / `hostDiagonal` | dyadic and modulo m at one x | Σ_i 2^(−i)([i = 0] + c_i) = 1 + S; C_0 = 1 + c_0 | agrees with NoPatchRuleByDiagonalization §3.1(a), (b) | none |
| Layer 0 route | grade (0, i₀, 2, C) against (0, j, 0, 1), h = 10^5000 | n = n′, b < b′, t = 2 < h, e = C ≤ h: third alternative of §8.1 | applies | none |
| 0.1–0.5, sample of 30 of 48 | leading indices | pins 10^6 < 10^8; cables peak + 10^6 < peak + 10^8; certificates peak − gap/20 + 10^614 + 10^6, room ≈ 1.7·10^898; cargo check peak − gap/20 + 10^620 < 10^1020; plans room gap/30; letters room gap/20; states room gap/120; sites room gap/200 − 10^6; legality 10^630 + 10^620 < 10^700; 4 ≤ B(30000) room 30000 | hold; rooms as the Checks say | none |
| 0.2, 0.4 cost inputs | comparison of letters; packets; shift on pairs | (ℓ_a+3)·5 + 4ℓ_a + (ℓ_m+3)·5 + 1 + 2 = 9ℓ_a + 5ℓ_m + 33; 3ℓ_p + 10 + 3 = 3ℓ_p + 13; 3(L + ch) + 3 | equal the stated terms | none |
| log₂ forms | κ, N(…)κ, D + 1 | 10^710·T + 1 < T² < 2^T; B(10^6) + 10^1001·T; 2^(2L) + 1 ≤ 2^(2L+1), so ⌈log₂(D + 1)⌉ = 2L + 1 | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.2, 0.3, 0.5 | NoPatchRuleByDiagonalization §1.3 | yes, open head | yes | scales, B(i), L, N, n, D |
| 0.1, 0.2, 0.3, 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes, open head | yes | (b) at h = 10^5000 |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes, open head | yes | directed form, phases m, depth h(h + 1)/2 |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes, main | yes | output a permutation of the input; directed comparators allowed |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes, main | yes | monotone maps commute |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | partner clause on 2^g·σ + ρ |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | finite values there; the README says so and gives the induction |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | connectives k + l + 1, selector |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | #I·(k + 1) |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a): len c·(k + l + 2) |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | constructions and the signed code |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | numbers ν, injective |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | recurrence and the condition at run ends |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product, family |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, equality |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | 7n + 37 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | (len c + 3)(k + l + 3) |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | n + 2 digits for \|z\| ≤ 2^n |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | order of packets |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | Q_i(x, y), (len c + k)² pairs |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | product of factors in {−1, 0, 1}: #t·2(k + 6) |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | second bullet, Q_i easy |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | pin counts over wirings |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes, open head | yes | (a), for every L |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes | fast host: \|F\| ≤ 1, width B(50), cost B(10^1200) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | extension by 0 off the image |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups; Comparison on soups without coordinates |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots, C nonempty |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | padding injective |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | small and fast of type B |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | negation |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image tests |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | hypotheses k ≥ 1, q ≥ max(4, w), n ≥ ⌈log₂((len c + k)²)⌉ + 2q all met |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, signed counts |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | (a), regrouping by pins |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and the pin form (b) |

Dependency check, output: `depcheck: 80 roadmaps, 297 edges, 0 problem(s)`.

Section check, output: `sections: 0 finding(s) against 30a09c9fe6f2`, the citations of the five roadmaps not on main (NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIV, BooleanCircuitsAndBitArithmetic, ArithmeticTensorPricesPartII) being read against the heads of the open pull requests that add them (665c444, 43e69c7, c6307c4, 9cb6560, 571f6d5). It does not see the two cycles of R01, whose edges are on no needs line.

## Headline theorems and padding

Headlines of the Summary: the check from the neighbours (2.2) with the sorted check (2.3(b)); the scan (3.2(a)); the pin form (7.5); the host diagonal (8.1). All four are stated (`Network.check_iff`, `checkSorted_iff`, `scan_iff`, `exists_fast_host_pinCount`, `hostDiagonal`). The statements that name the host V are named in the module docstring as not statable, with the missing carrier (the presentations of NoPatchRuleByDiagonalizationPartIV §2.1); nothing stands in for V. No padding: each of the 13 new definitions is used by a headline, and no theorem restates a definition, mirrors a Check or follows from the library in one step (`hostDiagonal` needs the regrouping of a finite sum by pins after the pin form, with a reindexing of `finsum`).

## Verified sound

- Declarations read: 49 of `Suggested.lean` (5 theorems; 44 definitions, structures, abbreviations and one inductive type), each elaborated type compared with its README statement. No definition has `sorry` in its body; no `set_option`; `theorem` throughout; imports are Mathlib modules that exist at the pin.
- The 32 restated declarations were compared body by body with `TauCetiRoadmap/NoPatchRuleByDiagonalization/Suggested.lean` at its open head: 30 identical, 2 differing only in how `neighbour` and the constructors are named; `Soup.signedCount` is new, as the README says.
- Targets read: all 35 sections, with their Checks, Examples and Dependencies paragraphs; 25 rows of computed instances above.
- Checks tested: 31 recomputed by hand (table above); the Checks marked "computed" on random or exhaustive families (2.2, 3.2, 5.3 random tables, Layer 0 "degree and size") were not rerun and are consistent with what I computed.
- Locators verified: all 344 citations of a declaration of OAI26lib in the README (13 files), each name found in the file named; the statements of check_iff, checkSorted_iff, testCost, Quick, sorter_quick, shift_quick, sorter_sum, sorter_eq_iff, shift_output, steps_iff, Cargo.check_iff, Cargo.test, fast_cert, Faithful, realizes, tally, profile_bound, contents_inj, exists_contents_eq, requests_le, width_le, reqs_card_le, permitted_iff, admissible_iff, length_ok, state_count, verifier_fast, verifier_count, the definitions of legal data, exists_session, score_pinCounts, diagonal and stepFlavor read and matched. Batcher pp. 309–310 read: p levels for the bitonic sorter (batcher1968 line 427), p(p + 1)/2 levels for sorting (batcher1968 lines 548–554).
- Pinned library names: 19 checked at the pins (`TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, `apply_comp_of_monotone`; `SimpleGraph.hammingGraph`, `hypercube`, `hammingGraph_adj`, `hammingGraph_connected`; `Tuple.sort`, `Tuple.monotone_sort`, `List.Perm.eq_of_sortedLE`, `Fintype.sum_of_injective`, `Fintype.sum_bijective`, `Equiv.sum_comp`, `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`; Lean core `Nat.testBit_xor`, `Nat.testBit_two_pow_mul_add`, `Nat.xor_lt_two_pow`), each in the file the README names.
- Sibling citations checked: 59 rows above, at main and at the open heads; the lettered numbering "Part V §N(x)" agrees with the sections; what NoPatchRuleByDiagonalization §4.3, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIV and BooleanCircuitsAndBitArithmetic say of this part agrees with it.
- Ownership: searched the open roadmaps and main by object (capsules, tapes and contents, faithful emissions, totals per address, networks checked from neighbours, the host diagonal). No second owner; BooleanCircuitsAndBitArithmetic §§8.4 and 10.2 are cited, not restated. No declaration has the fully qualified name of a declaration of a roadmap I could read.
- Policy: the pull request changes only the package folder; `additions.json` is empty and the README has no gap; no pull-request number, process word or machine path in the README or the Lean file.
- Filed text: 9 sections compared; departures: none
- The scope, statuses, conventions, "why it matters" and sources paragraphs of the filed text (board issue 40750) were compared as well. Citations follow the filed ones to their present ids, as the package report's table says; the route of Layer 0 through NoPatchRuleByDiagonalizationPartIV §8.1(b) proves the same 48 inequalities as filed.

## Not verifiable

- The Checks said to be computed on random or exhaustive families (2.2 enumeration of families, 3.2 with 1600 and 300 arrays, 1.1 for all 2^16 arrays, 5.3 with six sign tables, the coefficient sum of Layer 0 below 10^2003): no computation was rerun here; small instances of each were done by hand.
- 18 of the 48 inequalities of Layer 0 were not recomputed term by term; the 30 recomputed hold with the stated leading indices.
- The one-tactic probe was made by reading, not by elaboration: no Lean was run in this pass.
- The cost outlines 2.5, 3.4, 4.5, 5.4 and 7.2 were checked against the cost formulas of the rules and against the library's statements, not against the library's proofs step by step.

## Source issues

- none

## For the human reviewers

- **Licence.** Seven declaration names of `Suggested.lean` (`slot`, `flatten`, `sorter`, `Check`, `check_iff`, `CheckSorted`, `checkSorted_iff`) agree with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean (Apache-2.0); the statements agree in content, the bodies differ.
- **Licence.** `hostDiagonal` has the shape of `HostDiagonal` of Tensor/Diagonal/Host.lean of the same repository (one host for both readings); the restated carriers are those of NoPatchRuleByDiagonalization's own Lean file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "60a0e4901158ef3cfff1173be63266ee28308ffb", "job": "RT-NoPatchRuleByDiagonalizationPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
