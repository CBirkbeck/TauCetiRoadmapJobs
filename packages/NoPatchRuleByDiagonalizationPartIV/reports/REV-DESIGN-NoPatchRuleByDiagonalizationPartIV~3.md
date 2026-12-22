<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42199#issuecomment-7945173815 -->
Review (claude) of 80f3dbc

Verdict: accepted

**Source independence:** 22 passages compared with 1 source (the 15 sampled sections and 7 docstrings of OAI26lib set beside 1.6, 1.8(c), 4.2, Layer 4's opening, 6.1, 6.3 and 7.1), none shared; largest share OAI26lib, 39 of 39 locators; contents compared with the file list of OAI26lib's folder D: independent (Layers 1 and 2 split DSL.lean and DSLLogic.lean between them, Layers 5 and 6 split DSLRealize.lean, 6.5 joins DSLGrid.lean and DiskBasic.lean, and the order 1 → 2 → 3 → 4, 1 → 5 → 6, 1 → 7 is forced by the dependency lines of 2.2, 3.1, 4.1, 5.2, 6.2 and 7.2).

**Research link:** The headline targets are the calculus and the three local constructions that OpenAI's formal library (2026, OAI26lib) uses in its diagonal argument against the patch rule; the README's Summary and the filed motivation give the chain through NoPatchRuleByDiagonalization to the divisor-class and Ш statements. Rests on the README and on OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": OAI26lib (openai/math, unrefereed, read at commit 25d68c0) carries all four headlines, which meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics (Boolean circuits, finite constraint systems). No cited author matches the pull request's author.

**Summary.** The design is accepted: the one finding of the previous round (the padding Check of 4.1) is repaired, and a fresh pass over all 37 sections found no false statement, no missing hypothesis and no unowned prerequisite. All 15 sampled sections agree with the formal library at the declarations they name, and the numerical Checks were recomputed (the toy scale, the small towers, the grid area identity, the slab inequalities, the signed test, the three exhaustive liftings). There are two small corrections and three format notes, none blocking.

Source independence: 22 passages compared with 1 source (the 15 sampled sections and 7 docstrings of OAI26lib set beside 1.6, 1.8(c), 4.2, Layer 4's opening, 6.1, 6.3 and 7.1), none shared; largest share OAI26lib, 39 of 39 locators; contents compared with the file list of OAI26lib's folder D: independent (Layers 1 and 2 split DSL.lean and DSLLogic.lean between them, Layers 5 and 6 split DSLRealize.lean, 6.5 joins DSLGrid.lean and DiskBasic.lean, and the order 1 → 2 → 3 → 4, 1 → 5 → 6, 1 → 7 is forced by the dependency lines of 2.2, 3.1, 4.1, 5.2, 6.2 and 7.2).

Research link: The headline targets are the calculus and the three local constructions that OpenAI's formal library (2026, OAI26lib) uses in its diagonal argument against the patch rule; the README's Summary and the filed motivation give the chain through NoPatchRuleByDiagonalization to the divisor-class and Ш statements. Rests on the README and on OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": OAI26lib (openai/math, unrefereed, read at commit 25d68c0) carries all four headlines, which meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics (Boolean circuits, finite constraint systems). No cited author matches the pull request's author.

## Previous finding

- **The padding Check of 4.1 (the previous round's only finding): repaired.** The Check now reads "For C empty and Σ a single situation, ℤ^C has one element, emitted at cost 1 with no slot but not with exactly one slot: a destination is a map Σ → C, and there are 0 such maps. For Σ empty as well there is exactly 1 map Σ → C, and one slot with it as destination emits the vector; the hypothesis that C is not empty is needed only when Σ is not empty." Recomputed: maps from a one-point set to ∅: 0; maps ∅ → ∅: 1; with 0 slots the empty sum is 0, and 0 ≤ 1. The structure in OAI26lib has `dst : I → σ → C` (OAI26lib, D/SoupFast.lean, `Codec.Emissions`, extraction line 63) and the padding theorem carries `[Nonempty C]` (`Codec.Emits.pad`, line 241). The test of target 4.1 in `packages/NoPatchRuleByDiagonalizationPartIV/design/plan.json` says the same. The same pattern (an empty set treated as having no maps into or out of it) was looked for in 1.4, 1.7, 4.2, 4.3, 5.1 (k = 0), 6.3 (α empty) and 7.2 (K empty): each is stated correctly.

## C01 — Parts IX and X, and the citation by Part II, are written as existing texts, and none of them exists yet

A reader who looks for the roadmaps named under "Downstream consumers" finds NoPatchRuleByDiagonalizationPartV among the board's packages, but no text of NoPatchRuleByDiagonalizationPartIX or NoPatchRuleByDiagonalizationPartX anywhere: they are not on main, not among the open roadmap pull requests, not in the merge order and not among the board's packages. The consumer paragraph says that Part IX "applies 2.2, 3.3, 3.5, Layer 4, the slab theorem 6.4 and Layer 8" and Part X "applies 1.8, 2.1, …", in the present tense; the Scope list says that the route of the class (GA) is one "the later part IX writes"; and 6.5 and the Scope say of NoPatchRuleByDiagonalizationPartII, which has a filed text but no design, that "that part cites it".

The smallest change: say that Parts IX and X are planned parts of the ten (the Summary already lists them) and that they are to apply these sections, and in 6.5 and the Scope that Part II "is to cite" 6.5. No statement of the roadmap depends on any of the three.

## C02 — The Check "T^h ≤ B is needed in (a)" of 8.1 names the wrong alternative

The Check (line 754) says that the grades (0, 0, 0, 2) and (0, 1, 0, 1) "satisfy the hypothesis of the second case". In the list of 8.1(a) the second alternative is "n < n′ with b < h, t < h and e ≤ h", which these grades do not satisfy (n = n′ = 0); they satisfy the third, "n = n′ and b < b′ with t < h and e ≤ h" (b = 0 < 1, t = 0 < 2, e = 2 ≤ 2). The values are as stated: 2·3⁰·2⁰·4⁰ = 2 and 1·3⁰·2¹·4⁰ = 2, with T^h = 9 > B = 2. Write "the third alternative (n = n′, b < b′)".

## N01 — Supplier citations on the Needs lines lack the section sign

Seventeen Needs lines and the Dependencies paragraphs write "NoPatchRuleByDiagonalization 1.4" (also 1.3, 2.1, 3.1, 3.2, 3.4) where the prose and the BooleanCircuitsAndBitArithmetic citations write "§1.4". Each id follows the roadmap's full name, and both checks resolve them; "NoPatchRuleByDiagonalization §1.4" would make the two forms one.

## N02 — "every digit from the third on" in the Conventions can be read as starting at z_2

The witness for −6 (line 21) lists the digits 0, 1, 0, 1, 1, 1, …, which is right, and then says "every digit from the third on being 1"; the third digit in the list is z_2 = 0. "every digit z_i with i ≥ 3" says what is meant.

## N03 — The route of 3.5 takes a conjunction that its Needs line reaches only through 3.3

"Below 2^(len c), and the digits form a code" is an ∧ of 1.3(iii) (it is the "+ 1" of the stated cost); the Needs line of 3.5 lists 2.4, 3.3 and 3.4. Adding 1.3 would list what the route uses.

## Verified sound

**Sources: the seeded sample.** All 15 sampled sections were read against OAI26lib at commit 25d68c0 (the extractions of DSL.lean, DSLLogic.lean, DSLArithmetic.lean, SoupFast.lean, SoupCalculus.lean, DSLRealize.lean, DSLGrid.lean, DSLLift.lean, BoundCore.lean and Scale.lean in the worker's cache). The source has no theorem numbers or pages: locators are file and declaration. No locator was flagged as unverified by the author.

| section | declarations opened (OAI26lib, extraction line) | what was compared |
| --- | --- | --- |
| 1.3 | DSLLogic `Makes.gateFin` 52, `Bit.gate` 60, `Bit.map₂` 73, `Bit.ite` 298, `Codec.Easy.ite` 313 | n ≤ max 4 w; costs k + 1, #I·k + 1, k + l + 1, k + l + m + 1 |
| 1.6 | DSLLogic `Makes.extend` 255, `Bit.extend_src` 288, `Test.extend_src` 292 | S ⊆ T.pull f gives E with the same cost k and D ⊆ E.pull f |
| 2.3 | DSL `Codec.option` 141, `Codec.sum` 153; DSLLogic `easy_restrict_iff` 490 (`Iff.rfl`), `easy_prod_iff` 530, `Easy.some` 614, `Easy.get` 625, `Easy.getLeft` 695 | all at the same cost k; the first three by unfolding, as the README says |
| 3.1 | DSLArithmetic `Low.of_bit` 74, `Low.cons` 78, `Low.mask` 97, `Low.empty` 58, `Low.const` 64, `Digits.of_low` 210 | n·k; l + k on n + 1 digits; k + l + n; `natAbs ≤ 2^n` with n + 2 digits |
| 3.2 | DSLArithmetic `Low.add_carry` 120, `add` 137, `lnot` 141, `sub` 148, `mul` 158, `sum` 172, `prod` 181 | k + l + m + 2n; k + l + 2n; k + n; k + l + 3n; k + l + 3n·n; #t·(k + 2n); #t·(k + 3n·n) |
| 3.4 | DSLArithmetic `easy_fin_iff` 456, `fast_fin` 497, `fast_tiny` 506, `Easy.fin_lt` 510, `fin_le` 517, `easy_signed_iff` 286, `range_signed` 526, `fast_signed` 548, `NDigits.ofBits_iff` 475 | (clog + 3)·3; (clog + 3)(k + l + 3) (+ 1); 7n + 37; the two-comparison form of the signed range |
| 3.5 | DSLArithmetic `Codec.encNat` 568, `embedFin` 579, `range_embedFin` 587, `Easy.order_lt` 622, `order_le` 627, `Fast.range_embedFin` 632 | 2^len ≤ m; (len + 3)(k + l + 3) (+ 1); (clog m + 3)·3 + k + 1 |
| 4.1 | SoupFast `Emissions` 61, `Emits` 71, `Emits.mono` 206, `widen` 211, `more` 219, `after` 227, `pad` 241; SoupCalculus `pull` 37, `comp` 49 | t + k; d.len·l + k; `[Nonempty C]` and index `Fin k` for padding |
| 4.6 | SoupFast `Soup.FastData` 87, `FastData.mono` 502, `load_charges` 515, `charges_bound` 524, `exponent_bound` 533, `load_add_le` 454, `load_neg` 451, `load_sum_elim` 484, `load_prod` 491 | #μ·k; #μ·(k·2^k); #μ·2^k; finiteness of C (and D) for the load laws |
| 5.1 | DSLRealize `WirePlan.Ref` 1022, `WirePlan` 1036 (`trace_iff` 1046), `eval` 1052 | references Bool ⊕ I ⊕ Fin k; arity max 4 w; t = trace u ↔ all equations |
| 6.1 | DSLRealize `RealizationLoom` 1334–1364 | b ≤ m + 1; finite words; `small`, `inj`, `valid`, `onto`, `score_col` (every column), `bit_col` (j < b) |
| 6.3 | DSLGrid `LoomGrid.rule` 222, `slab` 227, `value` 309, `small` 319 | messages (label, label); weight at (0, 0) only; value Σ over lab a = x; size (n + 1)(m + 1), width w + 1 from card Word ≤ 2^w |
| 6.4 | DSLGrid `Codec.Fast.slab` 351 | Small ((b + k + 6)^4) (w + 10); \|wt\| ≤ 1; the fibre sum |
| 7.1 | DSLLift `JointPairs` 139, `JointPairs.of_mem` 142 | ∀ i j ∃ t accepted agreeing at i and j, i = j allowed |
| 7.2 | DSLLift `Script` 159, `view` 202, `lift` 205 | max 4 w ≤ q; Nonempty (c.idx ⊕ Fin k); ∃ H ∀ x y, JointPairs ↔ R x ∧ H x = y |

Also opened for the headlines: DSLRealize `Makes.realize` 1236 and `Codec.Fast.realize` 1250 (5.2, 5.3), `Codec.Fast.loom` 1520 (6.2: 2 + len + m as the row parameter, card Word ≤ 2^(max 4 w + 5)), DSLLift `realize` 274 (7.3: 0 < k, width = clog 2 ((len + k)²) + (q + q)), BoundCore `dom` 25 and `lt_of_dom` 74 (8.1(b)), `L_N` 176 and `L_B` 180 (8.2), Scale `horizon` 37, `B_far_lt_N` 106.

**Adversarial pass.** Values computed in this round.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, width | w = 0, parities on {0,1}⁵ | one step reads ≤ 4 coordinates; 4-parity then ⊕ x₅: 2 steps | holds | none |
| 1.3 (i), Check | five coordinates at width 0 | rule without #I ≤ r would give 5·0 + 1 = 1 < 2 | negative control true | none |
| 1.5 Check | parity of 8 at width 0 | two steps read ≤ 4 + 3 = 7 coordinates; bound 2·1 + 1 = 3, attained | holds | none |
| 1.6 Check | codes 00, 10, 01 of {0, 1, 2} | constant 1 restricts to 1, 1, 1 and is 1 at 11 | holds | none |
| 2.2 option, sum | route arithmetic | option: k + 2·len c + 1 ≤ 3k + 1; sum: (3k + 1) + (3l + 1) + 1, + 1 (flags) + 1 = 3(k + l) + 5 | holds | none |
| 2.3 | product of two bits | code bits of the pair = the two components | holds (definitional, said so) | none |
| 3.1 Check | n = 0, z = ±1 | z₀ = 1 for both; z₁ = 0 and 1 | holds | none |
| 3.2 Check | n = 0, …, 4 | Σ 3j = 0, 3, 9, 18, 30 ≤ 3n² = 0, 3, 12, 27, 48 | holds | none |
| 3.4 signed test | n = 0, …, 5, all words of n + 2 bits | passing words 3, 5, 9, 17, 33, 65 = 2^(n+1) + 1, each exactly the codes; cost 3(n + 5) + 1 + 4(n + 5) + 1 = 7n + 37 | holds | none |
| 3.5 Check | {0,1}², two numberings | ν(10) = 1 < ν(01) = 2; reversed 2 > 1 | holds | none |
| 4.1 Check (repaired) | C = ∅; Σ one point, Σ = ∅ | maps Σ → C: 0 and 1 | holds | none |
| 4.4 Check | k = 0, …, 3 | k·2^k = 0, 2, 8, 24 ≤ 1, 4, 16, 64; two slots of 4 give 8 | holds | none |
| 4.5 Check | E and the zero cost | E(1, 0, 5) = 0; E(1, 1, 0) = 28; E(1, 1, 1) = 32; 4·34 + 1 = 137 | holds | none |
| 4.6 Check | 1 and −1 at one coordinate | load 0 < 2 | holds | none |
| 5.1 Check | t = ¬t; t = t | 0 and 2 solutions | holds | none |
| 6.3 Check, weight | γ(a) = −1, even number of vertices | (−1)^even = 1 ≠ −1 | negative control true | none |
| 6.4 route | all b, k ≤ 60, len c ≤ k, m = (3 + b)(k + 1) | 0 failures of b ≤ m + 1, (3 + b)k ≤ m + 1, 3 + len c + m ≤ (b + 4)(k + 2) ≤ (b + k + 6)², m + 1 ≤ (b + k + 6)²; max(4, w) + 6 ≤ w + 10 for w < 1000 | holds | none |
| 6.5 (a) and route | cell identity with l = −u − r − d | area(u, r, d, l) = w(u,r) + w(u,d) + w(r,d) = area(u, X, d) − area(X) for ΣX = r | holds | none |
| 6.5 (b), Check | n, m ≤ 2, every b ≤ m + 1; exact rational flows, basis and pairwise sums | 0 failures in all 30 cases (flow spaces of dimension 0 to 6); reversed list with m = 2, b = 3: 2, 8, 18 failures for n = 0, 1, 2; reversed with b = 2: 0 failures | holds, both controls as stated | none |
| 7.1 Check | parity on {0,1}³, row 000 | every pair (i, j) has an accepted t with zeros there; R(000) = 0 | holds | none |
| 7.2 headline | the three circuits of the Check, q = 4 | 2048, 2048, 16384 rows; agreeing rows 2, 4, 1; 0 disagreements with "R(x) and H(x) = y" | holds | none |
| 7.2 Checks | one-point Ξ, k = 0; Ξ = {0,1}³ ∖ {000} | 0 pairs of columns: vacuous; 000 agrees in every pair through a code with 1 in the third column | holds | none |
| 7.3 Check | len c = 3, k = 2, q = 4 | 25 pairs, ⌈log₂ 25⌉ = 5, 5 + 8 = 13 | holds | none |
| 8.1 (a) | proof by cases | e·T^t < T^(t+1) ≤ T^h ≤ B; e·T^t·B^b < B^(b+1) ≤ B^h ≤ N; h = 0 leaves only e = 0 or e < e′ | holds | none |
| 8.1 Checks | toy scale (h = 2, T = 5, B = 2⁵, N = 2^1024); towers (1, 2), (2, 3), (3, 4) | 12,768 of 57,600 pairs qualify, 0 failures; 2,511 of 11,664, 12,768 of 57,600, 48,000 of 202,500 qualify, 0 failures; controls 2 = 2 and 9 = 9 | holds; the label of the first control is C02 | C02 |
| 8.2 | constant grades; j = 0 | 3·3 = 9; v(g⁰) = 1; L_N: v(0, 10⁶, 0, 1) = B(10⁶) | holds | none |
| Summary, monomial headline | e = 0 against a lexicographically larger g | the Summary's form is a consequence of 8.1(a) (it does not claim the case e = 0 with n > n′) | holds | none |

**Library declarations opened at the pins.** `Int.testBit` (`Batteries/Data/Int.lean`), `Nat.ofBits` (`Batteries/Data/Nat/Basic.lean`), `Nat.clog` with `Nat.clog_of_right_le_one` (`Mathlib/Data/Nat/Log.lean`): present, as cited. A search of the pinned Mathlib and Tau Ceti for the objects (emission slots, equation systems with a trace, grid realisations, pairwise agreement of rows) found nothing; the README's "Nothing at the pin" for Tau Ceti stands. The README attributes no backticked name to this roadmap.

**Supplier citations.** NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII were read at the heads of the open pull requests that add them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, monotonicity, cost 0 of inputs and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | derivations over a basis; the circuit bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5 | yes | yes | exact gate counts s + s′; laws from S ∪ T |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | pullback along any φ |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy maps, word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | \|z\| ≤ 2^n on n + 2 bits; sign extension |
| 2.2, 2.3, 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness; word presentation fast at #I |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | repeating the top bit |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | over B_r, r ≥ 3, at most 2n gates with a carry bit (stated for n ≥ 1; n = 0 has no gate) |
| 4.1, 4.2, 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions: at most k slots, amounts ≤ 2^k; zero emission |
| 4.6 | NoPatchRuleByDiagonalization §1.4 | yes | yes | monotonicity |
| 4.6 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, rows, e(μ) |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes | "fast with width w and cost k", clause by clause as in the contract |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | exactly one solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fast presentations |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules; small: ≤ 2^w states, messages below 2^w, weights in {−1, 0, 1} |
| 6.3, 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | slabs, size and width, value over terminal bits |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows, area, disks along a list, panels with b ≥ 0 terminals |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | pairwise form with n + s ≥ 1, q ≥ r |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | 10^5000 ≤ f < T, T^f < 2^T, B(i), N |
| comparisons of 1.8, 2.1, 3.2, 3.3, 3.4, 6.1 | BooleanCircuitsAndBitArithmetic §§3.4, 5.3–5.5, 6.1, 7.1–7.3 | yes | yes | 6n² − 8n + 3; only the strict signed comparison in §5.5; option and union codes for w ≥ 1; both signed encodings in §7.2 |

**Dependency check and section check** (output, with the pull requests written out):

```
candidate: NoPatchRuleByDiagonalizationPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 77 roadmaps, 272 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (pull request 7729 at 9cb6560); ArithmeticTensorPricesPartII (pull request 6991 at 571f6d5)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The three forward uses inside the roadmap (2.2 → 2.4, 6.3 → 6.5, 7.3 → 7.4) close no cycle. The statement planned for a supplier, grids as panels, is stated here as 6.5 with the sentence saying where it belongs; NoPatchRuleByDiagonalizationPartII has a filed text and no design, and is not earlier than this roadmap, so no addition to another roadmap is made and none is under review. The README has no `gap:` token and no "must provide" line.

**Duplication and overlap.** No second copy on main; no open pull request changes this roadmap; no cited id is dropped by an open revision. Circuits, derivations over a basis, gate equations, the pairwise form, two's complement and the adder are cited from BooleanCircuitsAndBitArithmetic and not restated; what is written here is their specialisation to the costs of the language.

Overlap check: read NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, NEXPNotSubsetPPoly and AlgebraicCircuitsAndValiantsClasses; derivability, presentations, emissions, panels, local rules and slabs are owned by NoPatchRuleByDiagonalization (cited); circuits, gate equations and the pairwise form by BooleanCircuitsAndBitArithmetic (cited); fast soups by ArithmeticTensorPricesPartII (cited); local certificates on port maps by PlanarPricesInPositiveCharacteristic (not used here); nothing shared with the other two.

**Headline theorems.** Derivations are equations (5.2), the slab theorem (6.4), pairwise lifting with permissions (7.2, 7.3), the order of monomials (8.1). The design has no `Suggested.lean`; elaboration: not available (this lane does not elaborate), so there is nothing to probe for padding, no sorry'd data and no `set_option`.

Downstream use: the slab theorem (6.4), 6 clauses: presentation c of α fast at (w, k) → NoPatchRuleByDiagonalization §1.4; bits of λ and γ of cost k from the code bits, \|γ\| ≤ 1 → §1.4 and the hypothesis of 6.4; a slab with b terminals → NoPatchRuleByDiagonalization §3.4, with the panel from 6.5; within size (b + k + 6)⁴ → 6.2, 6.3 and the inequalities of 6.4; width w + 10 → NoPatchRuleByDiagonalization §3.2 and 6.3; value Σ_(λ(a) = x) γ(a) → 6.1 and 6.3.

Downstream use: permissions at short addresses (7.3), 5 clauses: R of cost k from the code bits of c → NoPatchRuleByDiagonalization §1.4; q ≥ r, k ≥ 1, n ≥ ⌈log₂((len c + k)²)⌉ + 2q → hypotheses of 7.3, `Nat.clog`; helper words H and the equivalence → 7.2 through BooleanCircuitsAndBitArithmetic §3.5; the addresses Q_i and their injective padding → 7.4; easiness of Q_i → 2.1, 2.3.

Downstream use: the order of monomials (8.1), 4 clauses: grades and values → 8.1; the tower h < T, T^h ≤ B, B^h ≤ N → 8.1(a); the five alternatives → 8.1(a); a scale and h = 10^5000 → NoPatchRuleByDiagonalization §1.3 and 8.1(b).

**Completeness.** Every section has its hypotheses, a locator by file and declaration, a Needs line and a route; every layer has Examples and Dependencies; the layers are named by their mathematics and none after a file of the source. No machine path, pull-request number or LaTeX delimiter in the README; `sources.toml` records the one cited work.

Filed text: 8 sections compared (§§1–8 of the filed text of board issue 40748, with its conventions, statuses, Checks and citations); departures: none. The filed citation of Part II §7 (grids are panels) is carried as 6.5 of this roadmap with the sentence saying where it belongs, as the rule on a supplier that has no text yet prescribes; the filed addition to BooleanCircuitsAndBitArithmetic §3 is carried as the citation of its §3.5, which states it; the citations of Part I follow that text to its present numbering (§§1.3, 1.4, 2.1, 3.1, 3.2, 3.4, 3.5, 4.1). Beyond the filed text: the circuit reading 1.1(a), the bullet on c∘f in 2.3, z\|0 and constants in 3.1, the natural-valued sums and products in 3.3, the further load laws in 4.6, the "if and only if" of padding in 7.4, the tower form 8.1(a) with its Checks, and 8.2; each was checked above or against the source.

## Not verifiable

- Elaboration and the one-tactic probe: there is no Lean file at the design stage, and this lane does not elaborate.
- OAI26lib was read as text; nothing was built. "Proved in OAI26lib" was checked as: the named declaration exists with the stated hypotheses and conclusion and has a proof body.
- The computed realisation of 6.2 (three consistent row assignments among 2¹²) and the Check of 5.3 that depends on it were not recomputed in this round; the previous round's table carries their values (3 consistent rows; 4 without the test bit; value 0 → 1).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "80f3dbc691c05aec6d88575e56fda4b9e3125699", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
