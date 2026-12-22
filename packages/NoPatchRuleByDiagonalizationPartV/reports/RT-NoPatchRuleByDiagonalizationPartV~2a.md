<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42907#issuecomment-7962744764 -->
Red team round 2 pass a (claude) of 963223a

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (the openings of Layers 2–6, the route and the Check of 7.3 and the route of 7.4 against the module docstrings of HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate of OAI26lib; 1.1 against Batcher p. 310), none shared beyond a statement of a dozen words and the two words "no circularity"; largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib (its cited modules): Layers 1–5 and 7 follow the modules Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostSimulate in an order the needs lines force (2.3 needs 1.1; 3.3 needs 2.2–2.4; 4.4 needs 3.1; 5.1 needs 2.3, 3.3, 4.4; 7.4 needs 4.3, 6.1; 7.5 needs 5.3), while Layer 0 gathers inequalities of five modules, the cost clauses are sections of their own and Layer 8 is split from the module of Layer 7: independent.

**Research link:** the host diagonal (8.1) is the first of the four inputs of the diagonal argument of NoPatchRuleByDiagonalization §§4.3 and 5.1, which gives the failure of the crossing rule of ArithmeticTensorPricesPartII §8.1 and, modulo m, PlanarPricesInPositiveCharacteristic §2.5; Layer 1 is Batcher's bitonic sorting (Batcher, 1968). Rests on the README and on those sections, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, folder Tensor/Diagonal, unrefereed), which carries every headline. Field: mathematics (sorting networks, circuit size, counting), passes. No cited author or owner matches the pull request's author. Batcher: AFIPS Conference Proceedings 32 (1968), read on the author's page.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. The one finding of the first round (raised by both passes) and its two small corrections are repaired at this head, and the repair introduced no error: I recomputed every length count it added. The full pass, run again, found no finding: no false statement, no unowned prerequisite, no supplier section that is missing or does not state what is used, no departure from the filed text. One small correction and one format note, neither blocking.

Source independence: 9 passages compared with 2 sources (the openings of Layers 2–6, the route and the Check of 7.3 and the route of 7.4 against the module docstrings of HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate of OAI26lib; 1.1 against Batcher p. 310), none shared beyond a statement of a dozen words and the two words "no circularity"; largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib (its cited modules): Layers 1–5 and 7 follow the modules Batcher, HostNetwork, HostCargo, HostPacket, HostVerify, HostSimulate in an order the needs lines force (2.3 needs 1.1; 3.3 needs 2.2–2.4; 4.4 needs 3.1; 5.1 needs 2.3, 3.3, 4.4; 7.4 needs 4.3, 6.1; 7.5 needs 5.3), while Layer 0 gathers inequalities of five modules, the cost clauses are sections of their own and Layer 8 is split from the module of Layer 7: independent.

Research link: the host diagonal (8.1) is the first of the four inputs of the diagonal argument of NoPatchRuleByDiagonalization §§4.3 and 5.1, which gives the failure of the crossing rule of ArithmeticTensorPricesPartII §8.1 and, modulo m, PlanarPricesInPositiveCharacteristic §2.5; Layer 1 is Batcher's bitonic sorting (Batcher, 1968). Rests on the README and on those sections, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, folder Tensor/Diagonal, unrefereed), which carries every headline. Field: mathematics (sorting networks, circuit size, counting), passes. No cited author or owner matches the pull request's author. Batcher: AFIPS Conference Proceedings 32 (1968), read on the author's page.

## The repairs of round 1

| earlier remark | state at this head | witness |
| --- | --- | --- |
| F01 of both passes (P2): 4.2, 4.4 and 5.2 used length bounds proved only in 4.5 and 5.4, which need them; 7.2 used 0.1 and the bound on ℓ_D unlisted | repaired | 4.1 (line 410) now states "The presentations of payloads, packets, data and plans have lengths at most B(10^615), B(10^710), B(10^620) and B(peak − gap/15)", with a counting route (line 416) and 0.1, 0.2, 0.3 on its needs line (line 414). 5.1 (line 495) now states "the presentation of states has length ℓ ≤ B(peak − gap/40), the bound that 0.4 assumes", with its count in the route (line 501) and 0.2, 0.4, 2.4, 4.1 on its needs line. 4.2 (line 420), 4.4 (lines 444, 453), 5.2 (line 505) and 7.3 (line 666) take the bound from 4.1, resp. 5.1; 7.2 lists 0.1 and 4.1 (line 654). From 4.2 the needs now reach 0.3, 4.1 and below, never 4.4 or 4.5; from 5.2 they reach 0.4, 5.1 and below, never 5.3 or 5.4. |
| C01 of pass a: needs of 4.5 and 7.2 incomplete | repaired (applied differently, soundly) | 4.5 (line 467) lists 0.1, 0.2 and NoPatchRuleByDiagonalizationPartIV §3.4; its route takes boxes, amounts and weights fast with costs B(10^611), B(10^612) and 37 from that section with 0.2, not from this roadmap's 3.4, which does not state them. 7.2 (line 654) lists 0.1, 4.1 and NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4. |
| C01 of pass b: the ladder Check of 0.4 | repaired | line 121: "The rooms of the five inequalities, the index on the right less the largest index on the left, are about 3.3·10^898 (plans), 5.0·10^898 (letters), 1.7·10^898 (certificates), 8.3·10^897 (states) and 5.0·10^897 (sites)"; all five recomputed below. |
| N01 of pass a: seven Lean names shared with the library | not applied; a format note, and the reason given (the filed convention keeps library identifiers in locator lines) holds | stays with the human reviewers, below |

No repair introduced an error. The new counts were recomputed from the lengths of NoPatchRuleByDiagonalizationPartIV §2.1 (rows "4.1 lengths" and "5.1 length" of the adversarial table); the library has the same order (in D/HostPacket.lean, requests_le uses the length bound of fast_data, OAI26lib HostPacket line 126 of the extraction; in D/HostVerify.lean, length_ok uses that of fast_state, HostVerify line 138).

## C01 — The needs line of 8.1 omits the section that defines the readings its statement quantifies over

The statement of 8.1 (line 715) is "for every reading φ (NoPatchRuleByDiagonalization §1.1)", and the supplier contracts list "§1.1: readings (8.1)" (line 785); but the needs line of 8.1 (line 719) and the Dependencies sentence of Layer 8 (line 734) give only "7.5; NoPatchRuleByDiagonalization §§3.1 and 4.2". A reader who builds from the needs lines reaches the readings only through the needs of the supplier's own §3.1. Nothing is unowned and no cycle arises. Write the needs line as "7.5; NoPatchRuleByDiagonalization §§1.1, 3.1 and 4.2", and the Dependencies sentence to match.

## N01 — Sections of other roadmaps written after a bare sign where this roadmap has a section of the same number

In the Conventions ("Routes", line 26: "NoPatchRuleByDiagonalizationPartIV Layers 1–3 and §7.4") and in the list "Stated by other roadmaps and not restated here" (line 759: "§3.1: soups …; §4.2: the host diagonal …"; line 761: "§3.4: cell-by-cell checking …; §4.2: two's complement") an id of another roadmap stands after a bare sign, and this roadmap has sections 3.1, 3.4, 4.2 and 7.4. The needs lines and Dependencies paragraphs are written in full and are not affected. Would read unambiguously with the roadmap's name before each sign, as the needs lines have it.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Λ_b and its trace; `bitonicList`, `sorter` | Λ_2 on (3, 1, 2, 0); the variant with the minimum always on the smaller index; b = 0, 1 | layers (0, 1), (1, 2), (0, 2); arrays (1, 3, 2, 0), (1, 0, 2, 3), (0, 1, 2, 3); variant ends (0, 2, 1, 3); `bitonicList` 0, 1, 2 = [], [(0, 1)], [(0, 1), (1, 2), (0, 2)]; bit b of i < 2^b is 0, so the last phase is ascending | agrees | none |
| 1.1 layer as comparators | bit a of i equal to 0 and to 1; layer (0, 0) at b = 1 on (0, 1); layer (0, 1) | minimum on i iff bit a of i is 0; (0, 0) gives (0, 0), not a rearrangement; (0, 1) gives (0, 1) | agrees | none |
| 1.3 partners | h = 2, s = 1, r = 1; j = 0, 2, 3 | 5 ⊕ 1 = 4 = 4·1 + 0; 5 ⊕ 4 = 1 = 4·0 + 1; 5 ⊕ 8 = 13 = 4·3 + 1 | agrees | none |
| 2.2 / `Network.check_iff` | `slot` unfolded at the pin; L = 0; L = 1, h = 0 with the exchange layer | `finProdFinEquiv` is (x, y) ↦ y + n·x, `finFunctionFinEquiv` is Σ f(i)·m^i, `finTwoEquiv` sends 1 to true, so `slot` (p, r) = σ(p)·2^h + r; the partner across j_t ≥ h is `slot` (ν(p, j_t − h), r); true traces (x_0, x_1) at 0 and (x_1, x_0) at 1 | true as typed, at the README's generality (α any type) | none |
| 2.3(b) / `checkSorted_iff` | depth 0; X ascending and not | check is own 0 = y twice; R_d = X iff X ascending (two ascending rearrangements are equal) | true | none |
| 2.4 shift | b = 2 on (10, 11, 12, 13); bits 0, …, t variant | (11, 10, 13, 12), then (13, 10, 11, 12) = X(i⁻); variant (11, 11, 13, 13), then (13, 11, 13, 13) | agrees | none |
| 2.5 costs | ck from the rules of NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8 | 2^h(ℓ(2k + 2) + 1) + d(2^h(ℓ(k + k′ + 2) + 1) + 1) + 1; sorter (2k + 1) + c + 1 + 2k + 1 = 4k + c + 3; all four cases of "own if (agree ⟺ own ≤ partner), else partner" give min or max as stated; shift t(k + 2) + 2k + 1 | agrees | none |
| 3.2(a) / `scan_iff` | b = 0; one run over the whole array; ((d, 0), (d′, 2)), ℓ(d′) = 1; unsorted ((d, 1), (d′, 1), (d, 1), (d′, 0)); an absent address with limit −1 | z_0 = amount ≤ ℓ; cut at 0 only, bound on z at 2^b − 1 is the total; z_1 = 2 > 1 fails; z = (1, 1, 1, 0) passes all four bounds (0, 1, 1, 1 ≤ 1) with total 2 > 1; 0 > −1. `Fin` subtraction gives 0 − 1 = 2^b − 1 | both directions hold under `ha`, `hrun`, `hlimit`; each is needed | none |
| 3.3 | L = 0, ch = 0 | certificate (y, (z_0), ((y_0, z_0))); check is z_0 = amount(y_0) ≤ ℓ | agrees | none |
| 3.4, 0.2 costs of presentations | rules of NoPatchRuleByDiagonalizationPartIV §§2.2, 3.4 | box 1 + span + 1 = span + 2; address 3((span + 2 bound B(10^611)) + 3(15 + L) + 5) + 5; letter 2B(10^612) + 1; pair 2B(10^613) + 1; certificate tr + 2^ch(B(10^613) + 1) + tr + 2 | equal the left sides of 0.2 term by term | none |
| 4.1 lengths (new) | lengths of NoPatchRuleByDiagonalizationPartIV §2.1 | payload span + 2 + 3(span + 2) + ā(2·span + 3) ≤ left side of "payloads"; header L + 1 + (2L + 1) = 3L + 2 ≤ L + 1 + B(10^8) ≤ B(10^9); ℓ_D ≤ 1 + B(10^9) + B(10^615) ≤ 3B(10^9) + B(10^615) + 2; packet + k̄·q̄; plan (2^qh + 1)·ℓ_p | holds | none |
| 4.5 costs of presentations | same rules | payload span + 37 + 1 + 3(B(10^612) + 1) + 1 + ā(B(10^611) + B(10^612) + 2) + 1, the left side of "payloads" exactly (40 = 37 + 3); data 3B(10^9) + 1 + B(10^615) + 1; weight 12(2^qh + 1) | equal 0.3 | none |
| 4.4(i), (ii) | x(q) = 1, x(q) = 0; credit −1 with two requests | −2^span + #requests ≤ 0 by N(2^qh + 1)κ ≤ 2^span; #requests ≤ 0 iff none; −1 + 2 = +1; filler (special 0, 0) adds 0 | agrees | none |
| 5.1 length (new) | sum presentation of addresses; trace and certificate as families | address 2 + (span + 1) + (2 + 2 + L) = span + L + 7; trace (d_Q + 1)·2^qh·ℓ_p ≤ tr(B(10^710); qh, d_Q); certificate ≤ left side of "certificates"; state ≤ left side of "states" | holds | none |
| 5.2 packing | (ℓ, n) = (2, 5); (2, 4) | slots 0, 1 and 3, 4 disjoint, slot 2 is 0; at n = 4, n − 1 − 2 = 1 < 2, slot 2 holds a bit of a′ and two all-ones states give the hot word | agrees | none |
| 5.3 pin counts | a hot p beside a packing; pairing of two packings; the toy host | 1 at slot n − 1 − ℓ against 0 at slot ℓ; pair(z^p_∘, z^p_j)(k) = pair(z^p′_j, z^p′_∘)(k), so z^p_j = z^p′_∘; 4 cables of 3 bits, 2^12 wirings, 1 + 16 at pin 0 | agrees | none |
| 5.4, 0.4 last inequality | rule of NoPatchRuleByDiagonalizationPartIV §7.4 (extension by 0) with q′ = 0, p = 0 | B(peak − gap/50) + B(10^1100) + 2B(peak + 10^9) + 2, plus 2Ln (hot test), 4L + 2 (pin 0) and the selectors | the left side of "the host" | none |
| 6.1 | #I = 4, #α = 2; (a, none), (none, a) | 15 ascending tapes, 1 + 2 + 3 + 4 + 5 = 15 multisets; same contents, different tapes | agrees | none |
| 6.2 | jobs 0, 1, 2 with keys 0, 1, 0; an empty emission | 1 + 3·2 + 2·4 = 15; ∅ and {j} collide | agrees | none |
| 6.3 | (2, 2, 2, 2); (3, 2, 2, 3); (1, 1, 1, 1) | 1 + 12 + 4 = 17 ≤ 81; 1 + 18 + 60 + 8 = 87 ≤ 2197; 2 = 2 | agrees | none |
| 7.1, 7.4 | specials of the exterior at the zero processor, rows, blanks; the cap carried by every processor | #m − cap, e + i, −e − i; all ≤ 0 iff #m ≤ cap and e = −i, then −D ≤ e ≤ 0; variant gives #m − N·cap, e + N·i | agrees with `Soup.Valid` | none |
| 7.2, 0.5 legality | rule of NoPatchRuleByDiagonalizationPartIV §§1.8, 7.4 | 2ℓ_D + (ā + ℓ_D(B(10^620) + 2) + 2) + (B(10^9) + ℓ_D(B(10^630) + 2) + 2) + 2 | the left side of "the test of legality" exactly | none |
| 7.3 | hypotheses of NoPatchRuleByDiagonalizationPartIV §7.3; dependence of x on the pin | k̄ ≥ 1; q̄ ≥ max(4, q̄) from 4 ≤ B(30000); L ≥ B(1) + 2B(30000); legality covers every header, every pin, so x does not depend on i | met | none |
| 7.5 / `exists_fast_host_pinCount` | a soup with no coordinate; finiteness of both sums | added coordinate presented by the empty word, charges with no slots, constraint 0 ≤ 0: same valid multisets, hence the same signed counts; valid multisets have ≤ cap rows, wirings are finitely many | true as typed | none |
| 8.1 / `hostDiagonal` | dyadic and modulo m at one x | Σ_i 2^(−i)([i = 0] + c_i) = 1 + S_φ; C_0 = 1 + c_0 | agrees with NoPatchRuleByDiagonalization §3.1(a) | none |
| Layer 0 route | grade (0, i₀, 2, C) against (0, j, 0, 1) below h = 10^5000 | third alternative of NoPatchRuleByDiagonalizationPartIV §8.1: n = n′, b < b′, t = 2 < h, e = C < 10^2003 ≤ h | applies | none |
| Layer 0 rooms | the five of the ladder; certificates; cargo check; legality; 4 ≤ B(30000); ⌈log₂ κ⌉ + 2B(30000) ≤ L | gap/10 − gap/15 − 10^710 ≈ 3.3·10^898; gap/10 − gap/20 − 2·10^700 = 5.0·10^898; gap/20 − gap/30 − 10^614 − 10^6 ≈ 1.7·10^898; gap/30 − gap/40 ≈ 8.3·10^897; gap/200 − 10^6 ≈ 5.0·10^897; leading index peak − gap/20 + 10^620 (above 10^615 + 10^613 + 2·10^6); 10^630 + 10^620; 30000; 970000 | as the Checks say | none |
| Layer 0 log₂ forms | κ ≤ 2^(B(1)); N(2^qh + 1)κ ≤ 2^span; D + 1 ≤ 2^span | 10^710·T + 1 < B(1); L + (peak − gap/10 + 10^710)T + 1 ≤ B(10^6) + 10^1001·T; 2^(2L) + 1 ≤ 2^(2L+1), ⌈log₂(D + 1)⌉ = 2L + 1 | hold | none |
| Layer 0 count | uses per subsection | 4 + 11 + 10 + 6 + 17 = 48 (0.5 counts "ā ≤ span" six times and "ā ≤ B(10^620)" twice) | 48 | none |

## The declarations of Suggested.lean

| declarations | context | compared with | result |
| --- | --- | --- | --- |
| `bitonicList`, `flipBit`, `Network` (3 fields), `neighbour`, `slot`, `flatten` | no section variable | README 1.1, 2.1, 2.2; values in the table above | agree |
| `Network.run`, `Network.trueTrace`, `Network.Check`, `Network.check_iff` | `variable {α : Type*}`, used in every type | README 2.1, 2.2 | agree; theorem true as typed |
| `sorter`, `CheckSorted`, `checkSorted_iff` | `[LinearOrder α]` in each signature | README 2.3 | agree |
| `scan_iff` | all binders explicit | README 3.2(a) | agrees |
| `Reading`, `Reading.weight`, `Scale` with `B`, `L`, `N`, `n`, `D`, `Processor`, `Input`, `Cables`, `IsWiring`, `inputBits`, `argumentBits` | `variable (s : Scale)` | the supplier's own Lean file at its head (bodies identical; only docstrings and the placing of `neighbour` differ) and OAI26lib D/Scale.lean, D/Soup.lean, D/Host.lean (same definitions; the pin by `Nat.clog 2 (D + 1)` digits as `Codec.fin`) | agree |
| `Derivable`, `IntDerivable`, `Presentation` with `bitSet`, `Fast`, `Easy`, `Emits` | `variable {X : Type*}` | the supplier's file (identical) and OAI26lib D/DSL.lean (`Makes`, `Digits`, `Codec`, `Codec.Fast`, `Codec.Easy`), D/SoupFast.lean (`Emissions`, `Emits`): the list form of `Derivable` is the inductive `Makes` | agree |
| `Soup` (fields), `Soup.exponentSum`, `Valid`, `value`, `signedCount`, `SmallB`, `Fast`, `FastB` | `variable {s : Scale} (S : Soup s)` | the supplier's file (identical; `signedCount` new, as the README says) and OAI26lib (`Soup`, `Valid`, `SmallB`, `FastData`: the same ten clauses; the library asks for a nonempty set of coordinates, which the Comparison of the supplier's §3.1 removes) | agree |
| `Host`, `Host.pinCount`, `Host.value`, `Host.Fast` | `variable {s : Scale} (F : Host s)` | the supplier's file (identical) and OAI26lib D/Host.lean (`Host.Fast`: bound 1, digits at width B(50), cost B(10^1200) from the bits of the argument) | agree |
| `exists_fast_host_pinCount`, `hostDiagonal` | `(s : Scale)` explicit | README 7.5, 8.1; OAI26lib `HostDiagonal`, `stepFlavor`, `Sim.Session.diagonal` | true as typed; one host before φ and S |

The elaborated types of all 49 declarations were read beside the README statements; none has lost a section binder, and the file is unchanged since round 1, so no new `#check @name` run was made.

## Supplier citations of the sections

Every section is new. Each cited roadmap was opened at main (ComparisonSortingAndSelection) or at the head of the open pull request that adds it; those heads are the ones round 1 read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b), third alternative, h = 10^5000 |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form, phase m directed by bit m of i, depth h(h + 1)/2 |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes | yes | |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes | yes | monotone maps commute |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | its second clause, i = 2^g·σ + ρ |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | finite I and Q there; the README says so and gives the induction |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | (iii) k + l + 1, (iv) k + l + m + 1 |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | #I·(k + 1) |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) len c·(k + l + 2) |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | sums 2 + len c + len d, signed n + 2 |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | ν injective |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | keys in a linear order; the README supplies the order on the addresses that occur |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1, family #I·(k + 1), sum 3(k + l) + 5 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, equality |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | 3(⌈log₂ m⌉ + 3), 7n + 37 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | (len c + 3)(k + l + 3) |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | n + 2 digits for abs z ≤ 2^n |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | lengths add; option 1 + len c |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | order of packets |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | the words Q_i, (len c + k)² pairs |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | factors of absolute value ≤ 1: #t·2(k + 6) |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | 7·0 + 37 for weights |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | second bullet |
| 5.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | wirings, pin counts |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a), for every L |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts: width B(50), cost B(10^1200) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | third bullet |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | its Comparison names valid multisets, values, smallness and fastness; the signed counts, which the README adds, follow from the valid multisets |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots when C is not empty |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | padding injective |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | type B: cap N·B(10^1000 − 10^899), width B(30000), cost B(10^600) |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | negation |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | membership in f(α) |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | k ≥ 1, n ≥ ⌈log₂((len c + k)²)⌉ + 2q |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, signed counts |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | (a) |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and (b) |

Outside the needs lines: NoPatchRuleByDiagonalization §§1.1, 4.3, 5.1(a) and 5.2, PlanarPricesInPositiveCharacteristic §2.4 (a_m), BooleanCircuitsAndBitArithmetic §§10.1, 10.3 and 10.4 and the scope paragraph of NoPatchRuleByDiagonalizationPartIV exist and say what the README says of them.

Dependency check, output: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)`.

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at c6307c4); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Headline theorems and padding

Headlines of the Summary: the check from the neighbours (2.2) with the sorted check (2.3(b)); the totals per address (3.2(a)); the pin form (7.5); the host diagonal (8.1). All are stated (`Network.check_iff`, `checkSorted_iff`, `scan_iff`, `exists_fast_host_pinCount`, `hostDiagonal`). The statements that name the host V are named in the module docstring as not statable, with the missing carrier, and nothing stands in for V. No padding: every definition is used by a headline, and none of the five theorems restates a definition, mirrors a Check or follows from the library in one step.

## Verified sound

- Declarations read: 49 (5 theorems, 44 definitions, structures, abbreviations and one inductive type); no `sorry` in a body of a definition, no `set_option`, `theorem` throughout, six imports, each a module of the pinned Mathlib.
- Targets read: all 35 sections with their Checks, Examples and Dependencies paragraphs, the Conventions, the scope and the contracts; 29 rows of computed instances above.
- Checks tested: 30 recomputed by hand, none false, none vacuous.
- Locators verified: Batcher pp. 309–310 against the running heads of the copy read (batcher1968 lines 252, 444; p levels at line 427, p(p + 1)/2 levels at lines 548–554); in OAI26lib the declarations bearing on the repaired sections (fast_payload, fast_packet, fast_data, fast_plan, requests_le, width_le, allot, reqs_card_le, fast_state, fast_site, length_ok, pair, state_count, verifier_fast, verifier_count, neighbor_induct), the definitions behind the restated objects (Makes, Digits, Codec, Codec.Fast, Codec.Easy, Codec.fin, Emissions, Emits, Soup, Soup.Valid, SmallB, FastData, FastB, Scale, Paired, Host, Host.Fast, HostDiagonal) and diagonal, stepFlavor, assemblyStep. The other declaration names were verified in round 1 at the same commit and were not reopened.
- Pinned library names: 20 found at the pins (`TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, `apply_comp_of_monotone`; `SimpleGraph.hypercube`, `hammingGraph_adj`, `hammingGraph_connected`; `Tuple.sort`, `Tuple.monotone_sort`, `List.Perm.eq_of_sortedLE`, `Fintype.sum_of_injective`, `Fintype.sum_bijective`, `Equiv.sum_comp`, `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`, `finCongr`, `Nat.clog`; Lean core `Nat.testBit_xor`, `Nat.testBit_two_pow_mul_add`, `Nat.xor_lt_two_pow`).
- Sibling citations checked: 70 rows above, and the citations outside the needs lines.
- Ownership: the open roadmaps and main were searched by object (networks checked from neighbours, totals per address, tapes and capsules, the host diagonal); BooleanCircuitsAndBitArithmetic §§8.4 and 10.2 are cited and not restated, and no declaration has the fully qualified name of a declaration of a roadmap I could read (the restated objects stand in this roadmap's namespace).
- Policy: the pull request changes only the package folder; no supplier addition and no gap; no pull-request number, process word or machine path in the README or the Lean file.
- Filed text: 9 sections compared; departures: none
- The scope, statuses, conventions, "why it matters" and sources paragraphs of the filed text (board issue 40750) were compared as well: T1 is carried as "Route detail: in full" and T2 as "an outline" for exactly 2.5, 3.4, 4.5, 5.4 and 7.2; the filed §3(b) is 3.2(b), with the general 3.2(a) beside it; the filed §5(c)(i) and (ii) are 5.4 and 5.3; the citations follow the filed ones to their present ids.

## Not verifiable

- The Checks said to be computed on random or exhaustive families (2.2 by enumeration, 3.2 on 1600 and 300 arrays, 1.1 on all 2^16 arrays, 5.3 on six sign tables, the coefficient sum below 10^2003 of Layer 0): not rerun; small instances of each were done by hand.
- About a third of the 48 inequalities of Layer 0 were not recomputed term by term; those recomputed hold with the stated leading indices.
- No Lean was run in this pass: truth as typed and the absence of padding were judged by reading the definitions and the pinned library.
- The cost outlines 2.5, 3.4, 4.5, 5.4 and 7.2 were checked against the cost formulas of the supplier's rules and the library's statements, not against the library's proofs step by step.

## Source issues

- none

## For the human reviewers

- **Licence.** Seven declaration names of `Suggested.lean` (`slot`, `flatten`, `sorter`, `Check`, `check_iff`, `CheckSorted`, `checkSorted_iff`) agree with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean (Apache-2.0); the statements agree in content, the bodies differ.
- **Licence.** `hostDiagonal` has the shape of `HostDiagonal` of Tensor/Diagonal/Host.lean of the same repository; the restated carriers are those of NoPatchRuleByDiagonalization's own Lean file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "963223a9ec751c4d6f9d18d66473628e60875bbc", "job": "RT-NoPatchRuleByDiagonalizationPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
