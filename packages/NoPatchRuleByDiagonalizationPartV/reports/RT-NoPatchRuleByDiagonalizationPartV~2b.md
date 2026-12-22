<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42907#issuecomment-7963020282 -->
Red team round 2 pass b (claude) of 963223a

Verdict: accepted

**Source independence:** 7 passages compared with 2 sources (the module docstrings of HostNetwork, HostPacket, HostVerify, Jobs and HostSimulate of OAI26lib against the openings of Layers 2, 4, 5, 6 and 7 and against the route and the Check of 7.3; Batcher pp. 309–310 against 1.1), none shared beyond a statement of a dozen words; largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib (its files in import order): Layers 1–5 and 7 correspond to the files Batcher, HostNetwork, HostCargo, HostPacket, HostVerify and HostSimulate, in an order the needs force (2.3 on 1.1; 3.3 on 2.2–2.4; 4.4 on 3.1; 5.1 on 2.3, 3.3 and 4.4; 7.4 on 4.3 and 6.1; 7.5 on 5.3), while Layer 0 gathers the budgets of five files, Layer 6 draws on two, Layers 7 and 8 divide one, and the cost clauses are sections of their own: independent.

**Research link:** the host diagonal (8.1) is the first of the four inputs of the diagonal argument of NoPatchRuleByDiagonalization §§4.3 and 5.1, which gives the failure of the patch rule (its §5.2) that the README's Summary places before the statements on divisor classes, zeros, rank and Ш; Layer 1 is Batcher's bitonic sorting (Batcher, 1968). Rests on the README and on those sections and batcher1968, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, every headline being carried by OAI26lib alone (openai/math, Tensor/Diagonal, unrefereed, read at commit 25d68c0); field: mathematics (combinatorics, circuit complexity); Batcher, AFIPS Conf. Proc. 32 (1968), read on the author's page, carries 1.1 only.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The one finding of round 1 (the same in both passes) is repaired, and the repair introduces no error: the new length clauses of 4.1 and 5.1 were recounted against the constructions of NoPatchRuleByDiagonalizationPartIV §2.1 and against the formal library's codecs, and the section graph has no cycle through them. The full pass was run again on every section and every declaration. No finding. Three small corrections and one format note, none blocking.

Source independence: 7 passages compared with 2 sources (the module docstrings of HostNetwork, HostPacket, HostVerify, Jobs and HostSimulate of OAI26lib against the openings of Layers 2, 4, 5, 6 and 7 and against the route and the Check of 7.3; Batcher pp. 309–310 against 1.1), none shared beyond a statement of a dozen words; largest share OAI26lib, 35 of 36 section locators; contents compared with OAI26lib (its files in import order): Layers 1–5 and 7 correspond to the files Batcher, HostNetwork, HostCargo, HostPacket, HostVerify and HostSimulate, in an order the needs force (2.3 on 1.1; 3.3 on 2.2–2.4; 4.4 on 3.1; 5.1 on 2.3, 3.3 and 4.4; 7.4 on 4.3 and 6.1; 7.5 on 5.3), while Layer 0 gathers the budgets of five files, Layer 6 draws on two, Layers 7 and 8 divide one, and the cost clauses are sections of their own: independent.

Research link: the host diagonal (8.1) is the first of the four inputs of the diagonal argument of NoPatchRuleByDiagonalization §§4.3 and 5.1, which gives the failure of the patch rule (its §5.2) that the README's Summary places before the statements on divisor classes, zeros, rank and Ш; Layer 1 is Batcher's bitonic sorting (Batcher, 1968). Rests on the README and on those sections and batcher1968, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit, every headline being carried by OAI26lib alone (openai/math, Tensor/Diagonal, unrefereed, read at commit 25d68c0); field: mathematics (combinatorics, circuit complexity); Batcher, AFIPS Conf. Proc. 32 (1968), read on the author's page, carries 1.1 only.

## Earlier findings

- **Round 1, pass a, F01 and pass b, F01 (P2): 4.2, 4.4, 5.2 and 7.2 used length bounds proved only downstream.** Repaired. 4.1 now states (line 410) "The presentations of payloads, packets, data and plans have lengths at most B(10^615), B(10^710), B(10^620) and B(peak − gap/15)", with a count in its route (line 416) and 0.1, 0.2, 0.3 on its needs line (line 414); 5.1 now states (line 495) "the presentation of states has length ℓ ≤ B(peak − gap/40), the bound that 0.4 assumes", with a count (line 501) and 0.2, 0.4, 2.4, 4.1 and NoPatchRuleByDiagonalizationPartIV §2.1 on its needs line (line 499). 4.2 (line 420), 4.4 (lines 444 and 453), 5.2 (line 505), 7.2 (line 656) and 7.3 (line 666) cite 4.1 or 5.1 for the bound. Witness that the two cycles are gone: 4.2 needs 0.3 and 4.1; 4.1 needs 0.1–0.3, 2.2, 3.1; none of these needs 4.4 or 4.5. 5.2 needs 0.4 and 5.1; 5.1 needs 0.2, 0.4, 2.3, 2.4, 3.3, 4.1, 4.3, 4.4; none needs 5.3 or 5.4. The counts are recomputed in the adversarial table below (rows "4.1 lengths" and "5.1 length") and hold; they agree with the library's codecs (dataCodec is the option of the header codec times the payload codec; stateCodec is plan × sorter trace × certificate; addrCodec is the sum of the box codec with the sum of {0, 1, 2} and the processors).
- **Round 1, pass a, C01 (needs of 4.5 and 7.2).** Repaired, in another form than proposed: 4.5 gained 0.1, 0.2 and NoPatchRuleByDiagonalizationPartIV §3.4 (line 467), 7.2 gained 0.1, 4.1 and NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4 (line 654), and 5.4 gained NoPatchRuleByDiagonalizationPartIV §3.4 (line 542). The reason given for citing the supplier's §3.4 and not this roadmap's 3.4 is right: the costs B(10^611), B(10^612) and 37 of boxes, amounts and weights come from the supplier's rules with the inequalities "boxes" and "amounts" of 0.2, and the payload cost so obtained is the left side of "payloads" of 0.3 exactly (span + 37 + 1 + 3(B(10^612) + 1) + 1 + ā(B(10^611) + B(10^612) + 2) + 1). The Dependencies paragraphs of Layers 4, 5 and 7 match the needs lines.
- **Round 1, pass b, C01 (the ladder Check of 0.4).** Repaired: line 121 now reads "The rooms of the five inequalities, the index on the right less the largest index on the left", and the five figures are true under that wording (recomputed below).
- **Round 1, pass a, N01 (library names in the Lean file).** Not applied, with a reason (the filed convention keeps library identifiers to locator lines). A format note; it stays with the human reviewers, below.

No repair introduced an error: the changed passages are the rows marked "changed" in the tables below.

## C01 — Three needs lines omit a supplier section that the statement of the section names

A reader who builds from the needs lines does not see these edges, although the roadmap-level edges exist and the merge order is unaffected. The statement of 8.1 (line 715) quantifies over "every reading φ (NoPatchRuleByDiagonalization §1.1)", and the supplier contracts list "§1.1: readings (8.1)" (line 785), but the needs line of 8.1 (line 719) and the Dependencies sentence (line 734) list only §§3.1 and 4.2. The statement of 7.5 (line 691) names NoPatchRuleByDiagonalization §4.2(b), and its needs line (line 695) lists only §3.1. The statements of 3.4 (line 377) and 4.5 (line 463) are about fastness, easiness and derivability, which are NoPatchRuleByDiagonalization §1.4, and their needs lines (lines 381 and 467) reach that section only through 2.5 and 7.1. Add `NoPatchRuleByDiagonalization §1.1` to 8.1, `§4.2` to 7.5 and `§1.4` to 3.4 and 4.5, with the matching words in the four Dependencies paragraphs.

## C02 — In 7.1 the claim that the note amounts are amounts is proved only for the single notes

In 7.1 (line 636) the statement says that "all the specials and note amounts above are amounts", and 4.1 (line 401) defines the note amount of a payload at a box as a sum over its notes. The route (line 642) bounds the slot amounts, each at most 2^ā ≤ 2^span, which is what a payload needs (each note carries an amount). The sum at a box can reach ā·2^ā; that is still below 2^span, since ā + 10^600·T < B(10^610), but the route does not say so and nothing uses it. Writing "the amounts of all the notes" in the statement makes it the sentence the route proves.

## C03 — The contract with NoPatchRuleByDiagonalization §3.1 attributes "signed counts" to its Comparison, which speaks of values

The opening of Layer 7 (line 623), the route of 7.5 (line 697) and the contract (line 788) say that the Comparison of NoPatchRuleByDiagonalization §3.1 gives a soup without coordinates "the same valid multisets, signed counts, smallness and fastness" as the soup with one added coordinate. That Comparison, at the head of its pull request, lists "the same valid multisets, values, group sparsity, smallness and fastness". The signed counts follow at once, the rows, weights and exponents being unchanged and the valid multisets the same, so nothing is unsupported; but the phrase "which keeps the signed counts" in 7.5 reads as a quotation. Say "the same valid multisets, hence the same signed counts".

## N01 — The Numbering convention names three exceptions, and 8.1 is a fourth

Line 27 says that section N.m is the plan's §N(x); the filed §8 has no letter, so 8.1 is cited as Part V §8, like 7.5 an item outside the rule. One clause ("and §8 is 8.1") would say it.

## The declarations of Suggested.lean and the README targets

| declaration | section, variables, instances | computed on the Lean side | computed on the README side | result |
| --- | --- | --- | --- | --- |
| `bitonicList` | top level, b explicit | b = 2: [(0, 1), (1, 2), (0, 2)]; b = 0: []; lengths 0, 1, 3, 6 | Λ_2 = (0, 1), (1, 2), (0, 2); b(b + 1)/2 layers | equal |
| `flipBit` | b implicit | j < b: i xor 2^j; j ≥ b: i, never read by `run` (bit is in `Fin b`) nor by `Check` (guarded by j_t < h) | i ⊕ 2^j, 2.1 | equal |
| `Network`, `Network.run` | α : Type*, b | b = 0 forces depth 0 (`Fin depth → Fin 0`); R_0 = X, R_(t+1)(i) = u_t(i, R_t(i), R_t(flip)) by `Fin.induction` | 2.1; j_t < b forces d = 0 at b = 0 | equal |
| `neighbour` | L implicit | p with coordinate j negated | ν(p, j) | equal |
| `slot`, `flatten` | L, h | `finTwoEquiv` sends 1 to true, `finFunctionFinEquiv` is Σ f(i)·2^i, `finProdFinEquiv` is (x, y) ↦ y + n·x: (p, r) ↦ r + 2^h·σ(p); L = 2, p = (1, 0), h = 1, r = 1 gives 3 | σ(p)·2^h + r = 1·2 + 1 = 3 | equal |
| `Network.trueTrace`, `Network.Check`, `Network.check_iff` | α any type; L, h implicit | L = 0: the `across` family is empty and the check is the recursion of the run; L = 1, h = 0, exchange layer: own (x_0, x_1), across (x_1, x_0) | 2.2 and its Checks "No neighbour", "The star is needed" | true as typed, at the README's generality |
| `sorter` | [LinearOrder α] in the signature | bit a = b of i < 2^b is `false`, so the last phase takes the minimum where bit j is 0 | 2.3; README line 302, "l ≥ L + h is a constant" | equal |
| `CheckSorted`, `checkSorted_iff` | [LinearOrder α], L, h | L + h = 0: depth 0, both clauses read own 0 = y; conclusion `Monotone (flatten x)` on one point | 2.3(b) | true |
| `scan_iff` | [LinearOrder Λ]; `hlimit`, `hrun`, `ha` in the signature | b = 0: `i - 1 = 0` in `Fin 1`, the step is z_0 = amount ∧ z_0 ≤ limit; b = 1, same address twice: cut only at 0, z_1 = a_0 + a_1 ≤ limit; `i - 1` at 0 is 2^b − 1 | 3.2(a), Checks "One letter", "The last run is checked at position 0" | true; each hypothesis is used |
| `Reading`, `Reading.weight` | — | weight at 0 is 1 in both readings | ω_φ(0) = 1 | equal to NoPatchRuleByDiagonalization §1.1 |
| `Scale`, `Scale.B`, `L`, `N`, `n`, `D`, `Processor`, `Input`, `Cables`, `IsWiring`, `inputBits`, `argumentBits` | s explicit | `Nat.clog 2 (D + 1)` = 2L + 1 digits of a pin; wiring c p j k = c (ν p j) j k.rev | 0.1: ⌈log₂(D + 1)⌉ = 2L + 1; 5.3: c_p(j, k) = c_p′(j, n − 1 − k) | equal; bodies identical to the Lean file of NoPatchRuleByDiagonalization at its head |
| `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Fast`, `Easy`, `Emits` | X : Type*; Y | `Emits`: at most k slots, amounts of absolute value at most 2^k | Layer 7 opening; library Emits, FastData | identical to the supplier's file; agree with the library |
| `Soup`, `exponentSum`, `Valid`, `value`, `signedCount`, `SmallB`, `Fast`, `FastB` | s implicit, S explicit | `Valid`: card ≤ cap, −D ≤ e ≤ 0, charges ≤ threshold; finite support since card ≤ cap and rows finite; `SmallB`: N·B(10^1000 − 10^899) | 7.4: #contents ≤ cap, e = −i; peak − gap/10 = 10^1000 − 10^899 | equal; `signedCount` is the only one the supplier's file lacks, as the README says |
| `Host`, `pinCount`, `value`, `Fast` | s implicit, F explicit | sum over the finite type of wirings; B(50), B(10^1200) | 5.3, 5.4 | identical to the supplier's file |
| `exists_fast_host_pinCount` | s explicit | host before soup; `[i = 0]` as `if (i : ℕ) = 0` | 7.5 | agrees; V itself is not stated, as the docstring says |
| `hostDiagonal` | s explicit | from the pin form: Σ_i ω(−i)([i = 0] + c_i) = ω(0) + S_φ = 1 + S_φ, dyadic and modulo m | 8.1, Check "Two readings at once" | agrees; one host for all readings |

All 49 declarations were read; the elaborated types of the 49 were compared with the README statements, and none has lost a section binder. The file is unchanged since round 1.

Headline theorems of the Summary: the check from the neighbours (2.2) with the sorted check (2.3(b)); the totals per address (3.2(a)); the pin form (7.5); the host diagonal (8.1). All are stated. The statements naming the host V are named in the module docstring as not stated, with the missing carriers. No declaration is padding: none follows by one tactic or one library lemma, restates a definition or mirrors a Check; there is no `example`.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, sites | L = 2, p = (1, 0), j = 1 | σ(p) = 1; ν(p, 1) = (1, 1), site 3 = 1 ⊕ 2 | as stated | none |
| 1.1 trace | (3, 1, 2, 0) under (0, 1), (1, 2), (0, 2) | (1, 3, 2, 0); (1, 0, 2, 3); (0, 1, 2, 3) | as stated | none |
| 1.1 layer (j, j) | b = 1, (0, 1) under (0, 0) and (0, 1) | (0, 0); (0, 1) | as stated | none |
| 1.1 as comparators | bit j of i = 0, bit a = 0, 1 | minimum on i iff bit a of i is 0; agrees with the direction of BooleanCircuitsAndBitArithmetic §8.4 (smaller index when bit m is 0) and with pairs (i, j) of Tau Ceti's networks, which need not have i < j | consistent | none |
| 2.4 shift | (10, 11, 12, 13), b = 2 | after t = 0: (11, 10, 13, 12); after t = 1: (13, 10, 11, 12) | as stated | none |
| 2.5 costs | sorter update, shift update, the check | (2k + 1) + c + 1, then + 2k + 1: 4k + c + 3; t(k + 2) + 2k + 1; 2^h(ℓ(2k + 2) + 1) + d(2^h(ℓ(k + k′ + 2) + 1) + 1) + 1; the selector "own if (agree ⟺ own ≤ partner), else partner" checked on the four cases | equal to the stated formulas and to testCost, sorter_quick, shift_quick of the library | none |
| 0.2 cost inputs | comparison of letters at k = 1; cut | 5(ℓ_a + 3) + 4ℓ_a + 5(ℓ_m + 3) + 1 + 2 = 9ℓ_a + 5ℓ_m + 33; 3(L + ch) + (4ℓ_a + 1) + 1 | equal | none |
| 0.2 Check, certificates | the two leading terms | indices peak − gap/20 + 10^613 + 2·10^6 and peak − gap/20 + 10^614 + 10^6; room gap/60 − 10^614 − 10^6 ≈ 1.7·10^898 | as stated | none |
| 0.4 Check, ladder (changed) | five rooms | gap/30 − 10^710 ≈ 3.3·10^898; gap/20 − 10^710 ≈ 5.0·10^898; gap/60 − 10^614 − 10^6 ≈ 1.7·10^898; gap/120 ≈ 8.3·10^897; gap/200 − 10^6 ≈ 5.0·10^897 | true as reworded | none |
| 0.4 Check, degree and size | site check, d_Q·2^qh·(ℓ_p(3ℓ_p + 15) + 1) | 15·(peak − gap/10)² at T²·B(peak − gap/10 + 10^710); 15·10^2000 has 2002 digits | as stated | none |
| Layer 0 route | grade (0, i₀, 2, C) against (0, j, 0, 1), h = 10^5000 | n = n′, b < b′, t = 2 < h, e = C < 10^2003 ≤ h: the third alternative of NoPatchRuleByDiagonalizationPartIV §8.1 | applies | none |
| Layer 0 count | bullets of 0.1–0.5 | 4 + 11 + 10 + 6 + 11 = 42 bullets, two of them used 6 and 2 times: 48 | as stated | none |
| 0.3, log forms | κ ≤ 2^(B(1)); N(2^qh + 1)κ ≤ 2^span | 2·10^700·T + 2 ≤ 2^T; B(10^6) + (10^1000 + 2·10^700)·T + 3 < B(10^610) | hold | none |
| 3.3 Check | L = 0, ch = 0 | depths 0 and 0; certificate (y, (z_0), ((y_0, z_0))); the step is z_0 = amount(y_0) ≤ ℓ | as stated | none |
| 4.1 lengths (changed) | payload, header, datum, packet, plan | 4·span + 8 + ā(2·span + 3) ≤ left side of "payloads"; 3L + 2 ≤ L + 1 + B(10^8) ≤ B(10^9); ℓ_D ≤ 1 + B(10^9) + B(10^615); + B(10^700)·B(30000); (2^qh + 1)·ℓ_p | hold; agree with payloadCodec, dataCodec, packetCodec, planCodec of the library | none |
| 5.1 length (changed) | address, letter, pair, certificate, state | 2 + (span + 1) + (2 + 2 + L) = span + L + 7 (sum code: 2 + len c + len d, ⌈log₂ 3⌉ = 2); ℓ_l ≤ 2B(10^612) + 1; ℓ_b ≤ 2B(10^613) + 1; certificate and state termwise within "certificates" of 0.2 and "states" of 0.4 | hold; agree with addrCodec, certCodec, stateCodec | none |
| 4.4(i) | x(q) = 1 and 0 | −2^span + #requests ≤ 0 by 0.3; #requests ≤ 0 iff none | as stated | none |
| 5.2 | (ℓ, n) = (2, 4); L = 0 | slot 2 holds a bit of a′, the all-ones pair is hot; with no cable the packing would be the hot contents, excluded at a scale (L = B(10^6) ≥ 1) | as stated, at a scale | none |
| 5.3 | a hot processor beside a packing; the toy host | 1 at slot n − 1 − ℓ against 0 at slot ℓ; pair(z^p_∘, z^p_j) = pair(z^p′_j, z^p′_∘); 4 cables of 3 bits, 2^12 wirings, 1 + 16 = 17 | as stated | none |
| 6.1 | #I = 4, #α = 2 | 1 + 2 + 3 + 4 + 5 = 15 multisets | as stated | none |
| 6.2 | jobs 0, 1, 2 with keys 0, 1, 0 | 1 + 3·2 + 2·4 = 15 | as stated | none |
| 6.3 | (2, 2, 2, 2), (3, 2, 2, 3), (1, 1, 1, 1), #K = 0, t = 0 | 1 + 4 + 8 + 4 = 17 ≤ 81; 1 + 18 + 60 + 8 = 87 ≤ 2197; 2 ≤ 2; 1 ≤ 1; 1 ≤ 1 | as stated | none |
| 7.1 | amounts of exterior and row; note amounts | cap ≤ N·B(peak − gap/10) ≤ 2^span, i ≤ D < 2^span, slot amounts and e(r) at most 2^ā; a sum at a box at most ā·2^ā ≤ 2^span | holds; see C02 | wording |
| 7.3 | hypotheses of NoPatchRuleByDiagonalizationPartIV §§7.2 and 7.3 | k̄ ≥ 1; q̄ ≥ max(4, q̄) from 4 ≤ B(30000); L ≥ B(1) + 2B(30000) ≥ ⌈log₂ κ⌉ + 2q̄; κ = (len c + k)² | met | none |
| 7.4 | special totals | #contents − cap, e + i, −e − i; all ≤ 0 iff #contents ≤ cap and e = −i | as stated; equal to `Soup.Valid` with e = −i | none |
| 8.1 | dyadic and modulo m | Σ_i 2^(−i)([i = 0] + c_i) = 1 + S_φ; C_0 = 1 + c_0 | as stated | none |

## Supplier citations of the sections

Every section is new. Each roadmap was opened on main (ComparisonSortingAndSelection) or at the head of the pull request that adds it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.2, 0.3, 0.4, 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, n, D |
| 0.1, 0.2, 0.3, 0.4, 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b), below h = 10^5000 |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | directed form, sorts every linear order, depth h(h + 1)/2 |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes | yes | output is x∘π; pairs need not be standard |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes | yes | monotone maps commute |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | yes | yes | partner clause on 2^g·σ + ρ |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | yes | yes | first clause; finite I and Q there, as the README says |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, easy maps |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | (iii) k + l + 1, (iv) k + l + m + 1 |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | #I·(k + 1) |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) len c·(k + l + 2) |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | sums, numbers, signed integers |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | the injection ν |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes | yes | keys in a linear order; the README supplies the order of the runs |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1, sum 3(k + l) + 5 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | 3(⌈log₂ m⌉ + 3), 7n + 37 |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | (len c + 3)(k + l + 3) |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | n + 2 digits for \|z\| ≤ 2^n |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | lengths: product and family add, option 1 + len c |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | order by numbers |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | the words Q_i, (len c + k)² pairs |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | factors in {−1, 0, 1}: #t·2(k + 6) = 12(2^qh + 1) at k = 0 |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | second bullet |
| 5.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | sum code 2 + len c + len d |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | wirings, pin counts |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a), for all natural L |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | third bullet, extension by 0 |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups; the Comparison (C03) |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | exactly k slots, C not empty |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | padding injective |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | small and fast of type B |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | negation |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | image tests |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes | yes | first bullet; hypotheses met (table above) |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | validity, signed counts |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | (a) |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | HD_φ and (b) |

Outside the needs lines, NoPatchRuleByDiagonalization §§1.1, 4.3, 5.1 and 5.2, PlanarPricesInPositiveCharacteristic §2.4 (a_m) and ArithmeticTensorPricesPartII §8.1(a) were opened and say what the README says of them. No needs line or Dependencies paragraph lists sections of another roadmap without the roadmap's name and a section sign.

## Checks by the tools

Dependency check: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at c6307c4); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- Declarations read: 49 of 49 (5 theorems, 44 definitions, structures, abbreviations and one inductive type); every elaborated type compared with its README statement; the restated carriers compared again with the Lean file of NoPatchRuleByDiagonalization at its head (bodies identical; `Soup.signedCount` is the one addition). No `sorry` in a definition, no `set_option`, no `lemma`, no `example`; the six imported Mathlib modules exist at the pin.
- Targets read: all 35 sections with their Checks, Examples and Dependencies paragraphs, and the Conventions, consumers, scope and contracts.
- Locators verified: Batcher pp. 309–310 (batcher1968 line 427 for the p levels of the bitonic sorter, lines 548–554 for the p(p + 1)/2 levels, running head 310 at line 444); about 90 declarations of OAI26lib opened in HostNetwork, HostPacket, HostVerify, HostCargo, SoupFast and Soup, among them Net, Net.Check, Net.check_iff, testCost, Quick, sorter_quick, sorter_eq_iff, checkSorted_iff, shift_output, shift_quick, payloadCodec, dataCodec, fast_data, requests_le, width_le, Admissible, score, stateCodec, fast_state, length_ok, addrCodec, certCodec, Emits and FastData, each found and saying what the README says. The 344 names verified in round 1 are unchanged.
- Checks tested: 19 recomputed (table above); none false, none vacuous.
- Pinned declarations: `Tuple.sort`, `Tuple.monotone_sort`, `List.Perm.eq_of_sortedLE`, `Fintype.sum_of_injective`, `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv`, `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, `apply_comp_of_monotone`, `SimpleGraph.hammingGraph`, `hypercube`, `hammingGraph_adj`, `hammingGraph_connected`, found at the pins in the files the README names.
- Sibling citations checked: 62 rows above, all found and stating what is used.
- Ownership: searched main and the open pull requests by object (capsules, faithful emissions, the cyclic shift as a network, the host diagonal's route); no second owner. The bitonic network, cell-by-cell checking and totals per key are cited from BooleanCircuitsAndBitArithmetic, not restated. No declaration has the fully qualified name of a declaration of another roadmap's file.
- Policy: the pull request changes only the package folder; no supplier addition (`additions.json` is empty), no gap, no pull-request number, process word or machine path in the README or the Lean file.
- Filed text: 9 sections compared; departures: none

The scope, statuses, conventions and sources paragraphs of the filed text (board issue 40750) were compared as well. The two exceptions the filed text makes (the count b(b + 1)/2 of §1, the finiteness clause of §6(b)(iii)) are carried at 1.1 and 6.2; the statuses "complete route" and "outline" stand on the same clauses; the two length clauses added by the repair are additions beside filed statements, none of which changed.

## Not verifiable

- The Checks said to be computed on random or exhaustive families (2.2, 3.2, 1.1 at b = 4, 5.3 with random sign tables, the coefficient sum of Layer 0): nothing was rerun; small instances were done by hand.
- That the 42 reconstructed inequalities of Layer 0 are the goals the library's proofs close: the library does not print them. I checked the leading indices of all and the cost forms of those in the table.
- The planned consumers NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX have no roadmap text yet, so what the README says they are to take could not be compared.
- No Lean was run in this pass; the one-tactic probe was made by reading.

## Source issues

- none

## For the human reviewers

- **Licence.** Seven names of `packages/NoPatchRuleByDiagonalizationPartV/Suggested.lean` (`slot`, `flatten`, `sorter`, `Check`, `check_iff`, `CheckSorted`, `checkSorted_iff`) and the body of `slot` agree with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean (Apache-2.0).
- **Licence.** Layers 1–5 and 7 of the README correspond one to one, in order, to six files of the same folder of OAI26lib, as the filed sections do; the needs force the order, and the prose compared is the roadmap's own.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "963223a9ec751c4d6f9d18d66473628e60875bbc", "job": "RT-NoPatchRuleByDiagonalizationPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
