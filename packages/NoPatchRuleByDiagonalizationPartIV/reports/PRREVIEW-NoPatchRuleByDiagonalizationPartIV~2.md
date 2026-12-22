# Review of NoPatchRuleByDiagonalizationPartIV (pull request #7992 at c6307c4)
**Verdict:** accepted

**Summary.** Accepted: no findings. The fifteen sampled sections and the six headline statements (5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b)) agree with OAI26lib declaration by declaration, with the suppliers at their open heads and with the Lean file, and every numeric Check was recomputed and holds. The head is the one the previous review read, so its small correction and its format note stand unrepaired; with one further correction to the README's Summary and one to the description there are three small corrections and one format note, none blocking. The human reviewers have one licence question.

## C01 — The description says the failure of the patch rule is proved by NoPatchRuleByDiagonalization "with Parts V, IX and X", but that roadmap gives routes to Parts II, III, VI, VII and VIII as well

A reader of the summary block takes Parts V, IX and X to be the only later parts the failure rests on. The Downstream consumers of NoPatchRuleByDiagonalization, at its open head, list Part II (open lifts and sparse minors), Part III (names, sums, panel certificates, separators), Part VI (from the crossing rule to the patch rule), Part VII (grammars) and Part VIII (the input (I2_φ)) beside V, IX and X; this README's Summary says only "proved by the diagonal argument of NoPatchRuleByDiagonalization". In the second paragraph of the summary block I would write: "…which rest on the failure of the patch rule, proved by the diagonal argument of NoPatchRuleByDiagonalization and its later parts, modulo a prime via PlanarPricesInPositiveCharacteristic and dyadically via ArithmeticTensorProductFormula. Of those parts, V uses pairwise lifting for host permissions, and IX and X use the slab theorem."

## C02 — The Summary calls ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness "planned roadmaps", but one is on main and two are open pull requests with full text

In the first sentence of the Summary (line 3), "those on zeros, rank and Ш of the planned roadmaps ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness" tells a reader that these three have no text yet. TateShafarevichFiniteness is on main ("Roadmap: finiteness of Tate–Shafarevich groups"), and the other two are open pull requests with a README each; only DivisorClassesOnSurfacesOverFiniteFields is without a folder. The Summaries of NoPatchRuleByDiagonalization and of NoPatchRuleByDiagonalizationPartII name the same three without "planned". Dropping the word in that clause ("those on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness") makes the sentence agree with them.

## C03 — A sentence of the description ends in a colon with nothing after it

After the summary block the description reads "This roadmap serves the statements that the planned roadmaps make given named inputs:" and then goes on to the folder's files. Either the list it announces is missing or the sentence is left over; the summary block already names those statements, so I would delete the sentence.

## N01 — Three places point to "the lettered numbering of the plan of the ten parts", which no text in the repository carries

The Conventions bullet "Numbering" (line 25) and the Dependencies of Layers 2 and 7 (lines 271 and 707) refer to a numbering a reader cannot look up. Would drop those clauses, or name the text that uses the lettered numbering.

## Questions for the author

- NoPatchRuleByDiagonalization §1.4, at its open head, says the calculus of its formats, "sorting" included, is planned for Part IV; this roadmap's Scope places sorting on the cube in NoPatchRuleByDiagonalizationPartV, as the filed list of the ten parts does. Is the sentence of NoPatchRuleByDiagonalization to be corrected in its own pull request? It is not raised here because the sentence belongs to that roadmap.

## Verified sound

| statement | instances tried | this roadmap | source / Lean / computation | result |
| --- | --- | --- | --- | --- |
| 1.5 pullback, easy maps | parity of 8 at width 0; l = 0 | (a) len c·l + k = 2·1 + 1 = 3; (b) #I·l + k, k when coordinates in A | `Bit.comp` c.len·l + k; `comp_word` card I·l + k; `Test.rewire` needs cost 0; two steps read ≤ 7 bits | agrees |
| 1.7 case analysis | I empty; two branches | (a) k + l + m + 1; (b) #I·(k + l + 2), 0 for I empty | `Bit.by_cases`, `Bit.cover` same costs, four forms each; route ∃i(P_i ∧ ã_i): #I·((k+l+1)+1) | agrees |
| 2.1 constructions | one-point option and sum; n = 0 signed | lengths 1 + len c, 2 + len c + len d, clog, n + 2; codes 00, 10, 11 | `Codec.option` idx Unit ⊕ idx, ⊥ ↦ zeros; `len_sum` (1+len c)+(1+len d); `signed` idx Fin (n+2) | agrees |
| 3.3 bounded results | n = 0, x = 1, y = −1; factors in {−1,0,1} | (n+2)(k+l+2), (n+2)(k+l+3), (n+3)(k+l+3), #t·2(k+6); 2 reads 010 on 3 digits | `Digits.add/sub/mul/neg/lt/le/eq/sum/prod/prod_sign`, `toNat` k+k+1, `natAbs`, `NDigits.sub` 2((n+2)(k+l+3))+1 | agrees |
| 3.4 recognition | n ≤ 5 all words; m = 5 | 3(clog m + 3); 7n + 37 = (3(n+5)+1) + 4(n+5) + 1; accepted 3, 5, 9, 17, 33, 65 | `fast_fin` (clog+3)·3; `fast_signed` 7n+37; recomputed: accepted set = codes for n ≤ 5 | agrees |
| 3.5 orders of codes | {0,1}², two numberings | (len c + 3)(k+l+3); 3(clog m + 3) + k + 1; ν(10) = 1, ν(01) = 2 | `Easy.order_lt`, `order_le`, `easy_embedFin_iff` (2^len ≤ m), `Fast.range_embedFin` same cost | agrees |
| 4.2 formation, transport | k = 0 single entry; C ⊔ D; D × C | single needs k ≥ 1; dense #C ≤ k; add k + k′; transport cost k | `Emits.single` (hk : 1 ≤ k), `dense`, `add`, `finset_sum`, `sum`, `embed` (send injective per σ), `inl`, `sumElim`, `tag`, `equiv` | agrees |
| 4.4 bounds | k = 0…3; two slots of 4 at k = 2 | load ≤ k; k·2^k = 0, 2, 8, 24 ≤ 4^k = 1, 4, 16, 64; entry 8 | `support_bound` ≤ k, `bound` ≤ k·2^k, `bound_two` ≤ 2^(k+k) | agrees; attained |
| 4.5 reading | (len c, k, l) = (1,1,0), (1,1,1) | E = 28, 32; zero test 137; E(·, 0, ·) = 0 | `evalCost n k l = k((k+k+2)(n(l+k+2)+k+3))`, `zeroCost`; recomputed 28, 32, 137 | agrees |
| 4.6 fast soups, loads | v = e_c, v′ = −e_c; μ empty | load ≤ #μ·k, entries ≤ #μ·k·2^k, abs e(μ) ≤ #μ·2^k; load(v+v′) = 0 < 2 | `FastData.mono`, `load_charges`, `charges_bound`, `exponent_bound`; loads for finite C, D | agrees |
| 5.1 equation systems | t₀ = ¬t₀; t₀ = t₀ | 0 and 2 solutions: no system | `WirePlan` fields arg, op, out, trace, trace_iff; Lean `EquationSystem` same shape | agrees |
| 5.2 derivations give systems; Lean `exists_of_derivable` | X empty; k = 0 with E ⊆ A | constant system; outputs read inputs or constants | `Makes.realize_from` same hypotheses (x, hx, y, hy) and conclusion; `Makes.realize` first bullet | true |
| 6.1 grid realisations | abs γ = 2; α infinite | excluded by s(κ_a(0)) = γ(a), abs s ≤ 1, a ↦ ρ_a injective | `RealizationLoom`: le, Word finite, ok, bit, score, small, row, col, inj, valid, onto, score_col, bit_col | agrees |
| 6.2 realisations of fast enumerations | α = {0,1,2}, γ = (1,−1,1), word 11 | 3 + len c + m = 12 rows; words ≤ 2^(r+5); 3 consistent rows, values 0, 1; without ∗: 1 at x = 0 | `Codec.Fast.loom`: `RealizationLoom lab wt (2+c.len+m) m`, card ≤ 2^(max 4 w + 5), hm : k+(2+b)k ≤ m+1 | agrees |
| 6.4 slab theorem; Lean `exists_slab` | b, k ≤ 60; b = 0, k = 0, γ = M | (3+len c+m)(m+1) ≤ (b+k+6)⁴ all cases; r + 6 ≤ w + 10; M > 2^((w+10)·1296) | `Codec.Fast.slab`: Small ((b+k+6)^4) (w+10), value = finsum, hs abs wt ≤ 1, m = (3+b)(k+1) | true |
| 7.2 Lean `exists_helpers_agreesPairwise_iff` | 2048, 2048, 16384 pairs; k = 0 with R a code bit; R false | 0 failures; i = j = that column forces R x; false ↔ false | `JointPairs.lift` (hq : max 4 w ≤ q, hne); reduction to BooleanCircuitsAndBitArithmetic §3.5 checked | true |
| 7.3 Lean `exists_permissions` | len c = 3, k = 2, q = 4 | 25 pairs, clog 25 = 5, n ≥ 13; digits of i < (ℓ+k)² ≤ 2^clog recover i | `JointPairs.realize` (hk : 0 < k, width ≤ n); P = image of accepted requests, then 7.2 | true |
| 8.1(a) Lean `value_lt_value` | towers (1,2), (2,3), (3,4); 200,000 random with h ≤ 3; two controls | 2,511, 12,768, 48,000 pairs, 0 failures; 39,590 random, 0 failures; controls give 2 = 2 and 9 = 9 | cases checked by hand: e·T^t < T^h ≤ B, e·T^t·B^b < B^h ≤ N | true |
| 8.1(b) Lean `scaleValue_lt_scaleValue` | toy scale f = 2, T = 5 | 12,768 of 57,600 pairs, 0 failures | `BoundCore.dom` = `Precedes`; `lt_of_dom`; h ≤ f < T, T^f < 2^T, B(f) < N | true |
| Summary, first sentence (C02) | the three named roadmaps | "planned roadmaps" | one on main, two open with READMEs | small correction |
| Conventions, Numbering (N01) | search of the repository | "lettered numbering of the plan" | carried by no text there | format note |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes, open head | yes | derivability, cost 0 of A and constants, monotonicity |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes, open head | yes | derivations over a basis, circuit bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5 | yes | yes | exact gate counts, laws |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | abs z ≤ 2^n on n + 2 bits, top bit repeated |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word set fast at #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy functions |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | repeating the top bit |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | 2n gates over B_r, r ≥ 3, with carry |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions, monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | zero emission at cost 0 |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots, amounts ≤ 2^k |
| 4.6 | NoPatchRuleByDiagonalization §§1.4, 3.1 | yes | yes | emissions; soups, e(μ) |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes | soups fast with width w and cost k |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique solution of gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalizationPartII §5.2 | yes, open head | yes | G(n, m) a panel for b ≤ m + 1, ports 0 up, 1 right |
| 6.3 | NoPatchRuleByDiagonalization §§2.1, 3.2, 3.4 | yes | yes | panels with b ≥ 0 terminals, local rules, slabs |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | size, width, value |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | pairwise form, n + s ≥ 1, q ≥ r |
| 8.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |
| 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | B(i) = 2^(iT), N = 2^(B(10⁶)) |

- Source locators: all 322 declaration names of the 36 section locators exist in the files named (OAI26lib at 25d68c0); the statements of the 15 sampled sections and of every other section of Layers 1–8 were read against them, cost by cost.
- Library at the pins: `Int.testBit` (Batteries/Data/Int.lean), `Nat.ofBits` (Batteries/Data/Nat/Basic.lean), `Nat.clog` and `Nat.clog_of_right_le_one` (Mathlib/Data/Nat/Log.lean) opened; Tau Ceti has algebraic circuits and comparator networks, no Boolean derivations, port maps or slabs.
- Restated definitions: `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Presentation.Fast`, `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LocalRule`, `LocalRule.Small` and `Scale` have the bodies of NoPatchRuleByDiagonalization's Lean file, and `IsPanel` that of NoPatchRuleByDiagonalizationPartII's, in another namespace: no fully qualified name is shared.
- Cross-roadmap citations: the 25 rows above, and the comparison citations of BooleanCircuitsAndBitArithmetic §§3.3, 3.4, 5.3–5.5, 6.1, 6.3, 7.1–7.3 and Layer 9 say what is attributed to them (6n² − 8n + 3 over B₂; payloads of at least one bit; test constant 1 on [−2^(n+1), 2^(n+1))).
- Automatic checks, rerun: dependency check "depcheck: 79 roadmaps, 292 edges, 0 problem(s)"; section check "sections: 0 finding(s) against 0511a2316acb"; no path changed outside the folder; `metadata.toml` has `core = true` like the roadmap it is a part of.
- Lean: the file elaborates with six `sorry` warnings and nothing else; the six headline types match the README; a one-tactic probe (`rfl`, `simp`, `omega`, `decide`, `trivial`, `simp_all`) closes none.
- Previous review: no finding to repair; its small correction (C01 here) and format note (N01) are unrepaired, the head being the same.
- Filed text: 15 sections compared (scope, statuses, owned elsewhere, conventions, §§1–8, the addition to BooleanCircuitsAndBitArithmetic §3, cited as its §3.5, the remark of §8(b), what is not in the entry, the end goal; board issue 40748); departures: none. Added and true: 1.1(a), the unfolding clauses of 2.3, the extra clauses of 3.1, 3.3 and 4.6, the variant of 5.3, the converse in the padding of 7.4, 8.1(a) beside the filed 8.1(b), 8.2.

Downstream use: slab theorem 6.4, 8 clauses: presentation of α → NoPatchRuleByDiagonalization §1.4 (`Presentation`); fast at (w, k) → §1.4 (`Presentation.Fast`); bits of λ at cost k → §1.4 (`Derivable`, `bitSet`); γ at cost k, abs γ ≤ 1 → §1.4 (`IntDerivable`); slab with b terminals → its §3.4 (`Slab`), panel §2.1 (`PortMap.IsPanel`), grid NoPatchRuleByDiagonalizationPartII §5.2; size and width → its §§3.2, 3.4 (`LocalRule.Small`, `Slab.Within`); value → §3.4 (`Slab.value`); fibre sum → Mathlib `finsum`.

Downstream use: permissions 7.3, 7 clauses: R at cost k → NoPatchRuleByDiagonalization §1.4; q ≥ r → 7.2; k ≥ 1 → 7.3; rows V(x, y) → 7.2 (`Presentation.row`); numbering of pairs → Mathlib `Equiv`; positions → Mathlib `Function.Embedding`, `Nat.clog`, `Nat.testBit`; table P → a function {0,1}^n → {0,1}.

Downstream use: order at a scale 8.1(b), 4 clauses: grade → 8.1 (`Grade`); scale → NoPatchRuleByDiagonalization §1.3 (`Scale`, `Scale.B`, `Scale.N`); value → `Grade.scaleValue`; precedence below 10^5000 → `Grade.Precedes`.

Overlap check: read NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII; nothing shared. Derivability, presentations, emissions, panels and slabs are NoPatchRuleByDiagonalization's (§§1.4, 2.1, 3.4), gate equations and the pairwise form BooleanCircuitsAndBitArithmetic's (§§3.1, 3.5), grids NoPatchRuleByDiagonalizationPartII's (§5.2), fast soups ArithmeticTensorPricesPartII's (§8.1), graded arithmetic (GA) PlanarPricesInPositiveCharacteristic's (§2.2(f)); all are cited. No other roadmap, on main or open, states the costed calculus, equation systems, grid realisations, the slab theorem, pairwise lifting or the order of monomials.

Source independence: 10 passages compared with 1 source, none shared. Set beside OAI26lib's module header of DSL.lean and the docstrings of `Makes`, `Makes.extend`, `Bit.by_cases`, `Emissions`, `test_zero`, the grid-constraints comment, `RealizationLoom`, `LoomGrid.label`, `Codec.Fast.slab` and `JointPairs` with its helper comment: the Conventions, 1.6, 1.7, the opening of Layer 4, 4.5, the opening of Layer 6, 6.1, 6.3, 6.4, 7.1 and the opening of Layer 7. Largest share OAI26lib, 36 of 36 section locators. Contents compared with the list of its files: independent; Layers 1 and 2 each draw on DSL.lean and DSLLogic.lean, DSLRealize.lean is split over Layers 5 and 6, SoupFast.lean and SoupCalculus.lean are one layer, the image tests that open DSLLift.lean are 7.4, and the order is the one the Needs lines force (1.x before 2.x before 3.x before 4.x; 5 before 6; 7.4 before 7.3).

Research link: the costed calculus, the slab theorem and pairwise lifting are steps of the diagonal argument against the patch rule in OpenAI's formal library (OAI26lib, 2026), whose planned consumers state, given named inputs, divisor-class results for surfaces over finite fields and results on Ш and rank. Rests on the README's Summary and OAI26lib's files; no refereed article.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (github.com/openai/math at 25d68c0, unrefereed, read from its files) carries 5.2, 6.4, 7.2, 7.3 and 8.1(b), and 8.1(a) is `lt_of_dom` with its three inequalities as hypotheses; this meets published, personal and fit. Field: mathematics (Boolean circuits, combinatorics). Author CBirkbeck is not OpenAI. Lowest rung: Mathlib.

## Not verifiable

- The LICENSE file of openai/math was not opened; the filed text reports Apache-2.0.
- OAI26lib was read as text; none of its files was built.
- NoPatchRuleByDiagonalizationPartV, PartIX and PartX have no README yet (board packages at the target or design stage), so the uses that Downstream consumers attributes to them were not checked against their text.

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`, `EquationSystem` (with `Ref`, `read`, `value`), `AgreesPairwise`, `Presentation.row`, `Grade.Precedes` and `exists_slab` follow the bodies or statements of `WirePlan`, `JointPairs`, `JointPairs.view`, `BoundCore.dom` and `Codec.Fast.slab` of openai/math (lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal: DSLRealize.lean, DSLLift.lean, BoundCore.lean, DSLGrid.lean).
