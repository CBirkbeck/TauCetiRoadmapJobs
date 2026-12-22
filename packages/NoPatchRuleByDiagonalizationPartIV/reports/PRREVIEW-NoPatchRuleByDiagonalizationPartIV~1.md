# Review of NoPatchRuleByDiagonalizationPartIV (pull request #7992 at c6307c4)
**Verdict:** accepted

**Summary.** Accepted: no findings. The seeded sample, all six headline statements (5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b)) and their Lean forms check out against OAI26lib and against the suppliers at their open heads; the costs, hypotheses and degenerate cases were recomputed and hold. There is one small correction, to a sentence of the pull request's description, and one format note. The human reviewers have one licence question: several `Suggested.lean` definitions copy the bodies of OpenAI declarations.

## C01 — The description says the failure of the patch rule is proved by NoPatchRuleByDiagonalization "with Parts V, IX and X", but that roadmap also assigns routes to Parts II, III and VIII

A reader of the summary block would take Parts V, IX and X to be the only later parts the failure rests on. NoPatchRuleByDiagonalization, at its open head, plans the routes of (OL) and (SR) for Part II and of (NS), (PC) and (CS) for Part III (its §4.1), and one input for Part VIII (its §4.3). This README's Summary says only that the failure is "proved by the diagonal argument of NoPatchRuleByDiagonalization". In the second paragraph of the summary block, I would write: "…which rest on the failure of the patch rule, proved by the diagonal argument of NoPatchRuleByDiagonalization and its later parts, modulo a prime via PlanarPricesInPositiveCharacteristic and dyadically via ArithmeticTensorProductFormula. Of those parts, V uses pairwise lifting for host permissions, and IX and X use the slab theorem."

## N01 — Three places point to "the lettered numbering of the plan of the ten parts", which no text in the repository carries

These are the Conventions bullet "Numbering" (line 25) and the Dependencies of Layers 2 and 7 (lines 271 and 707). A reader has nothing to look the numbering up in. Would drop those clauses, or name the text that uses the lettered numbering.

## Questions for the author

- NoPatchRuleByDiagonalization §1.4, at its open head, says the calculus of its formats, "sorting" included, is planned for Part IV. This roadmap's Scope places sorting on the cube in NoPatchRuleByDiagonalizationPartV, as the filed list of the ten parts does. Is the sentence in NoPatchRuleByDiagonalization to be corrected in that roadmap's own pull request? It is not raised here, because the sentence belongs to that roadmap.

## Verified sound

| statement | instances tried | this roadmap | source / Lean / computation | result |
| --- | --- | --- | --- | --- |
| 1.1 circuit reading, weakening | width 0 on {0,1}⁵; step with no argument | parity of 4 costs 1, of 5 costs 2; (b) hypotheses w≤w′, k≤k′, A ⊆ A′∪const, E′ ⊆ E∪A′∪const | `Makes.weaken` (DSL.lean) has exactly these four; one step reads ≤ 4 bits | agrees |
| 1.2 finite union | I empty; #I = 3, cost k | #I·k; 0 for I empty | `Makes.iUnion`: Nat.card I · k, empty case `Makes.stop` | agrees |
| 1.4 quantifiers | I empty; #I = 3, k = 1 | #I·(k+1): 0 and 6 | `Test.ball`/`bex`: t.card·(k+1); empty gives const True/False | agrees |
| 1.8 presented values, lookup | len c = 0; {0,1}⁵ at width 0 | eq costs len c·(k+l+2) = 0; parity 2 ≠ 5·0+1 | `Easy.eq`, `Easy.gate` (needs len ≤ max 4 w), `Bit.lookup` #I·(len c(k+2)+l+2) | agrees; hypothesis needed |
| 2.1 constructions | one-point option and sum; signed n = 0 | codes (0),(1); (1,0),(0,1), length 2; 0,1,−1 ↦ 00,10,11 | `len_sum` = (1+len c)+(1+len d); `Codec.signed` uses Fin (n+2) | agrees |
| 3.1 low digits | n = 0, z = ±1; z = −6 | z₀ = 1 for both, z₁ = 0/1; −6 ↦ 0,1,0,1,1,… and 5 ↦ 1,0,1,0,… | `Digits.of_low` needs n+2 digits; `Low.cons` l+k; `Low.mask` k+l+n | agrees |
| 3.2 n-digit arithmetic | n = 0…4 | Σ_(j≤n) 3j = 0,3,9,18,30 ≤ 3n² = 0,3,12,27,48 | `Low.mul` k+l+3n²; `Low.sub` k+l+3n | agrees |
| 3.4 signed test | n = 0…5, all words | accepted words 3,5,9,17,33,65 = 2^(n+1)+1 | computed: accepted set = codes for every n ≤ 5; `fast_signed` 7n+37 | agrees |
| 3.5 orders of codes | {0,1}², numberings (0,1) and (1,0) | ν(10)=1 < ν(01)=2, reversed swaps; (len c+3)(k+l+3) | `Easy.order_lt` same cost; `Fast.range_embedFin` 3(clog m+3)+k+1 | agrees |
| 4.4 bounds | k = 0…3; k = 2 two slots of 4 | k·2^k = 0,2,8,24 vs 4^k = 1,4,16,64; entry 8, load 1 | `support_bound` load ≤ k; `bound` ≤ k·2^k; `bound_two` | agrees; bound attained |
| 5.1 equation systems | t₀ = ¬t₀; t₀ = t₀ | 0 and 2 solutions, so neither is a system | `WirePlan` fields arg, op, out, trace, trace_iff = Lean structure | agrees |
| 6.1 grid realisations | abs γ = 2; α infinite | excluded: s(κ_a(0)) = γ(a), abs s ≤ 1; a ↦ ρ_a injective | `RealizationLoom` fields le, Word, ok, bit, score, row, col, inj, valid, onto | agrees |
| 6.3 installation | m = 2, b = 3, flow u₀,u₁,−u₀−u₁; γ = −1 | total area wedge(u₀,u₁) = 1 at (1,0),(0,1); reversed list −1 | `LoomGrid.rule`: weight score at (0,0), else 1; product γ^((n+1)(m+1)) = 1 if even | agrees; order matters |
| 6.4 slab theorem | b, k ≤ 60, len c ≤ k; constant γ = M | (3+len c+m)(m+1) ≤ (b+k+6)⁴; M = 2^((w+10)·1296)+1 unreachable | computed: all inequalities hold; `Codec.Fast.slab` same size and width | agrees |
| 7.1 pairwise agreement | parity on {0,1}³, row 000 | pairs met by 001, 010, 100; R(000) false | `JointPairs` body identical; `of_mem` | agrees |
| 7.3 permissions | len c = 3, k = 2, q = 4 | 25 pairs, ⌈log₂ 25⌉ = 5, n ≥ 13 | computed clog = 5; `JointPairs.width` = clog(count)+2q; `realize` needs 0 < k | agrees |
| 7.4 images, padding | f(a) = 2a on {0,1} into {0..3} | rule: 1·0+1+2·2+2 = 7; true cost 1 (¬ first digit) | `test_image` c.len·q+(k+d.len(p+2)+2) | agrees; bound loose |
| 5.2 Lean `exists_of_derivable` | X empty; derivation of 0 steps | constant-0 system; outputs read inputs/constants | same statement as `Makes.realize_from` (DSLRealize.lean) | true |
| 6.4 Lean `exists_slab` | b = 0, α empty; one-point α, γ = 1 | value 0; value 1 | grid with b = 0 is a panel (PartII §5.2); OAI `Codec.Fast.slab` | true |
| 7.2 Lean `exists_helpers_agreesPairwise_iff` | R ≡ false; R ≡ true, k = 0; K empty | false ↔ false; true ↔ true; vacuous (Check) | induction on E_i invariant verified; `JointPairs.lift` same | true |
| 7.3 Lean `exists_permissions` | any pair, pos | i < (ℓ+k)² ≤ 2^clog so digits at pos recover i | P from 7.2's H; `Function.extend` along an embedding | true |
| 8.1(a) Lean `value_lt_value` | h = 0; h=2,T=3,B=2,N=4; h=2,T=3,B=9,N=81 | h=0 forces e=0 or equal exponents; values 2=2 and 9=9 without T^h≤B, e≤h | case 2: eT^t < B, eT^tB^b < N; computed toy 12,768/57,600 pairs, 0 failures | true; controls fire |
| 8.1(b) Lean `scaleValue_lt_scaleValue` | scale with B = 2^T | h ≤ f < T; T^h ≤ T^f < 2^T | 2^(hT) ≤ 2^(fT) < 2^(T²) ≤ N; `lt_of_dom` | true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes, open head | yes | derivability, cost 0 of A and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes, open head | yes | derivations over a basis, circuit bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5 | yes | yes | composition, juxtaposition, laws |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | abs z ≤ 2^n on n+2 bits |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word set fast at #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy maps |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | repeating the top bit |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | 2n gates over B_r, r ≥ 3 |
| 4.1, 4.2, 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions, monotonicity, zero emission |
| 4.6 | NoPatchRuleByDiagonalization §§1.4, 3.1 | yes | yes | soups, exponent sums e(μ) |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes | soups fast with width w and cost k |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique solution of gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalizationPartII §5.2 | yes, open head | yes | G(n, m) a panel for b ≤ m+1, ports 0 up, 1 right |
| 6.3 | NoPatchRuleByDiagonalization §§2.1, 3.2, 3.4 | yes | yes | panels (b = 0 allowed), local rules, slabs |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | size, width, value |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | pairwise form, n + s ≥ 1, q ≥ r |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |

- Source locators: 15 seeded sections and the 6 headlines checked against OAI26lib at 25d68c0 (DSL, DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLRealize, DSLGrid, DSLLift, BoundCore, Scale). Every declaration these sections name exists, with the cost, hypotheses and conclusion stated, and all 36 section locators name existing declarations.
- Library at the pins: `Int.testBit` (Batteries/Data/Int.lean), `Nat.ofBits` (Batteries/Data/Nat/Basic.lean) and `Nat.clog` (Mathlib/Data/Nat/Log.lean) were opened. Tau Ceti has only comparator networks (TauCeti/Combinatorics/ComparatorNetwork), with no Boolean circuits, presentations, port maps or slabs.
- Restated definitions: `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Fast`, `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LocalRule` and `Small` are character for character those of NoPatchRuleByDiagonalization's `Suggested.lean`, in another namespace. `IsPanel`, `Slab`, `value` and `Within` match its §§2.1 and 3.4.
- Cross-roadmap citations: 22 rows above. All resolve, and BooleanCircuitsAndBitArithmetic §§3.3, 3.4, 5.3–5.5, 6.1, 6.3, 7.1–7.3 and Layer 9 (comparisons) say what is attributed to them.
- Automatic checks, rerun: the gate is OK (every key 0, no outside-folder path). Dependency check: "depcheck: 79 roadmaps, 292 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 0511a2316acb".
- Lean: the file elaborates with six `sorry` warnings and nothing else. `#check @` of the six headlines matches the README with no lost binder. The one-tactic probe (`rfl`, `simp`, `omega`, `decide`, `infer_instance`, `aesop`) closes none of them.
- Computed: toy scale 12,768 of 57,600 ordered pairs, 0 failures. Towers (1,2), (2,3), (3,4) have 2,511, 12,768 and 48,000 pairs, 0 failures. The 6.2 example has 3 consistent row assignments with values 0 and 1, and the word 11 adds +1 at x = 0 without the ∗ condition. The 1.5 parity of eight bits needs 3 steps.
- Filed text: 15 sections compared (scope, statuses, owned elsewhere, conventions, §§1–8 with the addition to BooleanCircuitsAndBitArithmetic §3 carried as its §3.5, the remark of §8(b), not in this entry, end goal); departures: none. The corrected routes of 3.2 and 6.2 agree with the findings that corrected them. The additions (1.1(a), 8.1(a), 8.2, the 5.3 variant, the extra Checks) are true.

Downstream use: slab theorem 6.4, 8 clauses: presentation of α → NoPatchRuleByDiagonalization §1.4 (`Presentation`); fast w k → §1.4 (`Presentation.Fast`); bits of λ cost k → §1.4 (`Derivable`, `bitSet`); γ of cost k, |γ| ≤ 1 → §1.4 (`IntDerivable`); slab with b terminals → its §3.4 (`Slab`), panel §2.1 (`PortMap.IsPanel`), grid NoPatchRuleByDiagonalizationPartII §5.2; size and width → its §§3.2, 3.4 (`LocalRule.Small`, `Slab.Within`); value → §3.4 (`Slab.value`); fibre sum → Mathlib `finsum`; route 5.3, 6.2, 6.3.

Downstream use: permissions 7.3, 7 clauses: R of cost k → NoPatchRuleByDiagonalization §1.4; q ≥ r and K ≠ ∅ → 7.2; rows V(x, y) → 7.2 (`Presentation.row`); numbering of pairs → Mathlib `Equiv`; positions → Mathlib `Function.Embedding`, `Nat.clog`, `Nat.testBit`; table P → a function; requests easy → 2.3, 7.4.

Downstream use: order at a scale 8.1(b), 4 clauses: grade → 8.1 (`Grade`); scale → NoPatchRuleByDiagonalization §1.3 (`Scale`, `Scale.B`, `Scale.N`); value → `Grade.scaleValue`; precedence → `Grade.Precedes`; route 8.1(a).

Overlap check: read NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII; nothing shared. Derivability, presentations, emissions and slabs are NoPatchRuleByDiagonalization's (§§1.4, 3.4), and they are cited here. Gate equations and the pairwise form are BooleanCircuitsAndBitArithmetic's (§§3.1, 3.5). Grids are NoPatchRuleByDiagonalizationPartII's (§5.2). Graded arithmetic (GA) is PlanarPricesInPositiveCharacteristic's (§2.2(f)). This roadmap owns the costed calculus, Layers 5–8 and the slab theorem.

Source independence: 9 passages compared with 1 source, none shared beyond the name "fast weighted enumeration". The OAI26lib passages were the DSL header, `Makes`, `JointPairs` and its helper comment, the grid-constraints and `RealizationLoom` docstrings, the DSLRealize header, `LoomGrid.label`, `Codec.Fast.slab`, and the test_zero docstring. They were set against the Conventions, the openings of Layers 5 and 6, 6.1, 6.3, 7.1, the route of 7.2, and 4.5. Largest share: OAI26lib, 36 of 36 section locators. Contents compared with the folder's files: independent. Layers 1–2 draw on two files, DSLRealize splits over Layers 5–6, and DSLLift's opening image tests are 7.4. The order is the one the Needs lines force.

Research link: the cost calculus, the slab theorem and pairwise lifting are steps of the diagonal argument against the patch rule in OpenAI's formal library (OAI26lib, 2026). Its planned consumers state, given named inputs, divisor-class results for surfaces over finite fields and Ш and rank results. This rests on the README's Summary and OAI26lib's files; no refereed article.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (github.com/openai/math at 25d68c0, unrefereed) carries 5.2, 6.4, 7.2, 7.3 and 8.1(b), and 8.1(a) is the argument of its lt_of_dom with the three inequalities named; this meets published, personal and fit. Field: mathematics (Boolean circuits, combinatorics). Author CBirkbeck is not openai. Lowest rung: Mathlib.

## Not verifiable

- The LICENSE file of openai/math was not opened; the filed text reports Apache-2.0.
- OAI26lib was read as text; none of its files was built.
- NoPatchRuleByDiagonalizationPartV, PartIX and PartX exist only as board packages without a README, so the uses that Downstream consumers attributes to them were not checked against their text.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `EquationSystem` (with `Ref`, `read`), `AgreesPairwise`, `Presentation.row`, `Grade.Precedes` and `exists_slab` reproduce the bodies or statements of `WirePlan`, `JointPairs`, `JointPairs.view`, `BoundCore.dom` and `Codec.Fast.slab`. These are in openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (DSLRealize.lean, DSLLift.lean, BoundCore.lean, DSLGrid.lean).
