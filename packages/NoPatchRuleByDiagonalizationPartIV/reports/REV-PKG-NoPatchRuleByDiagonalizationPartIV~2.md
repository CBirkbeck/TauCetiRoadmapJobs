<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42655#issuecomment-7950428895 -->
Review (claude) of 0c389ab

Verdict: accepted

**Source independence:** 9 passages compared with 1 source in this round (the docstrings of `Makes`, `JointPairs`, the helper-column argument, `view`, `request`, `LoomGrid.label`, `evalCost` and `test_zero`, `Easy.gate` and `Codec.Fast.slab` against the Conventions, 7.1, the opening of Layer 7 and the route of 7.2, 7.3, 6.3, 4.5, 1.8(b) and 6.4), after 14 in round 1, none shared: no common run beyond five words, each a phrase the mathematics forces; largest share OAI26lib, all of the README's source locators; contents compared with the file list of its folder Tensor/Diagonal: independent.

**Research link:** the calculus, the slab theorem and pairwise lifting are steps of the diagonal argument of OpenAI's 2026 formal library, which refutes the patch rule and feeds its statements on divisor classes of surfaces over finite fields and on Ш and ranks over function fields; it rests on the README's Summary and on the library's files as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, commit 25d68c0, read from the repository, unrefereed), carries every headline; this meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (combinatorics of Boolean circuits, port maps and partition functions).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of round 1 (the filed comparison with the clause form of the gate equations) is repaired, as are its small correction and its format note, and the repaired sentences are true of the texts they cite. All fifteen sampled sections agree with the formal library at the declarations they name, every cost and computed Check I recomputed came out as stated, the six Lean statements elaborate with `sorry` as the only warning and none closes in one tactic, and the dependency and section checks are clean. There are no findings, no small corrections and no format notes; two questions for the author stand at the end.

## Questions for the author

- NoPatchRuleByDiagonalization §1.4, at the head of its open pull request, still says that the calculus of its formats, "sorting" included, is planned for Part IV. This README's Scope says this part has no sorting and that sorting on the cube is planned for NoPatchRuleByDiagonalizationPartV, which is what the filed text (board issue 40748, the list of the ten parts) says. Nothing in this package is wrong on that account; the sentence that disagrees with the filed plan is the base roadmap's.
- `metadata.toml` has `core = true`, as NoPatchRuleByDiagonalization has. BooleanCircuitsAndBitArithmetic, whose derivations Layers 1–5 and 7 specialise, has `topic = "math.CO"` and leaves the key out. Is the key meant here because the part belongs to the combinatorial argument on port maps (Layer 6), or should it follow the circuit roadmap? I could not settle it from the files, so it is a question and not a correction.

## Verified sound

**Round 1, remark by remark.**

- The finding of round 1 (the filed comparison of pairwise lifting with the clause form, and its citation, not carried): **repaired.** The Comparison of 7.2 now opens "BooleanCircuitsAndBitArithmetic §3.3 writes the gate equations of a circuit of fan-in at most r as clauses of at most r + 1 literals each, so that every condition involves at most r + 1 bits", and the Scope's comparison list reads "Its §§3.3, 3.4, 5.3–5.5, 6.1, 6.3, 7.1, 7.2 and 7.3 (the clauses of the gate equations, cell-by-cell checking, …)". I read BooleanCircuitsAndBitArithmetic §3.3 at the head of its open pull request: its first bullet gives at most 2^r·s clauses, each with at most r + 1 literals, for fan-in at most r. The sentence is true of it.
- The small correction of round 1 (the filed sentence on readings): **repaired.** The Summary's second paragraph ends "and none depends on the reading, dyadic or modulo an integer m ≥ 2, in which NoPatchRuleByDiagonalization measures values". NoPatchRuleByDiagonalization, Conventions ("A reading φ is either dyadic or, for an integer m ≥ 2, modulo m") and §1.1 bear the description out, and no section, Check or Lean declaration of this package takes a reading.
- The format note of round 1 (a free k in 2.4(b)): **repaired.** 2.4 now opens "Prove, for a presentation c of Y fast at cost k:", which governs (a) and (b); it agrees with `Codec.Fast.check` (D/DSLLogic.lean), whose hypothesis is fastness at k and whose cost is len·l + k.
- The pattern of each repair elsewhere: every other filed citation of BooleanCircuitsAndBitArithmetic is present at its current number (§§1.3, 1.4, 1.5, 3.1, 3.4, 4.2, 5.1, 5.3, 5.4, 5.5, 6.1, 6.3, 7.1, 7.2, 7.3, and the filed addition as §3.5); no other multi-bullet statement has a parameter bound only in an earlier bullet (I read 1.1, 1.5, 1.7, 1.8, 2.2, 3.1–3.5, 4.1–4.3, 5.2, 7.3, 7.4, 8.1 for it); "the gate counts there are over B₂" is true of the sections listed, since that roadmap's Conventions put every count over B₂ unless stated and §3.3 counts clauses, not gates.

**Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`, run from the content checkout: exit 0, six warnings `declaration uses 'sorry'` (lines 146, 275, 303, 328, 370, 398), no other message. No `set_option`, no sorry'd data, no `lemma`; the eight imports are Mathlib modules that exist at the pin. Every hypothesis of the six theorems is in its own signature; `[Fintype V]` is on `PortMap.IsDisk` and `PortMap.IsPanel`.

**Padding probe, all six theorems.** On a copy, each `sorry` replaced by `first | rfl | simp | infer_instance | decide | omega | trivial | exact?`: six errors, one per theorem, so none closes in one tactic. No declaration restates a definition, mirrors a Check or treats a boundary case. The 32 definitions are the carriers the six statements need; `Derivable`, `IntDerivable`, `Presentation`, `Presentation.bitSet`, `Presentation.Fast`, `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule`, `LocalRule.Small` and `Scale` agree, bodies compared line by line, with those of `Suggested.lean` of NoPatchRuleByDiagonalization at its open head (the namespaces differ, so no fully qualified name is shared); `PortMap.IsPanel`, `Slab`, `Slab.value` and `Slab.Within` state the prose of its §§2.1 and 3.4, which I read.

**Headline theorems.** From the Summary: derivations are equations (5.2, `EquationSystem.exists_of_derivable`); the slab theorem (6.4, `exists_slab`); pairwise lifting (7.2, `Presentation.exists_helpers_agreesPairwise_iff`) with its permissions (7.3, `Presentation.exists_permissions`); the order of monomials (8.1(a) `Grade.value_lt_value`, 8.1(b) `Grade.scaleValue_lt_scaleValue`). All are statable at the pins and stated; the module docstring names none as not statable, correctly.

**Names.** Every backticked name the README gives as this roadmap's own is declared in `Suggested.lean`. Library names opened at the pin: `Int.testBit` (`Batteries/Data/Int.lean`, imported by `Mathlib/Data/Int/Bitwise.lean`), `Nat.ofBits` (`Batteries/Data/Nat/Basic.lean`), `Nat.clog` (`Mathlib/Data/Nat/Log.lean`). The pinned Tau Ceti has `TauCeti/Combinatorics/ComparatorNetwork` and `TauCeti/Computability/AlgebraicCircuit` and no Boolean derivation, port map or slab, as "From Tau Ceti" says.

**Sources: the seeded sample (15 sections), each read in OAI26lib at commit 25d68c0, at the declarations it names.** No locator was flagged as unverified by the author.

- 1.1: D/DSL.lean, `Makes` (steps of n ≤ max 4 w arguments taken among the available bits), `Makes.weaken` (hypotheses w ≤ w′, S ⊆ available S′, k ≤ k′, D′ ⊆ D ∪ available S′: those of (b)), `mono`, `widen`, `more`, `sub`. (a) is the circuit bullet of BooleanCircuitsAndBitArithmetic §1.5 for Ω = B_r.
- 1.2: `Makes.trans` (k + k′), `Makes.union` (k + k′), `Makes.iUnion` (card I·k), `Makes.range`, `Codec.Easy.make` (len·k).
- 1.4: D/DSLLogic.lean, `Test.ball` and `Test.bex` (card t·(k + 1) over a finite subset t), `Test.all` and `Test.ex` (card I·(k + 1)); the empty case is a constant.
- 1.7: `Bit.by_cases`, `Test.by_cases`, `Digits.by_cases`, `Codec.Easy.by_cases` (k + l + m + 1, branches from the pulled-back inputs); `Bit.cover`, `Test.cover`, `Digits.cover`, `Codec.Easy.cover` (card I·(k + l + 2), with the covering hypothesis).
- 2.3: `Codec.Easy.id` (cost 0); `easy_restrict_iff`, `easy_equiv_iff`, `easy_subtype_iff` (each `Iff.rfl`, as the README's "by unfolding the definitions" says), `easy_prod_iff`, `easy_pi_iff`; `Easy.some`, `isSome`, `of_some`, `get`, `inl`, `inr`, `getLeft?`, `getRight?`, `isLeft`, `isRight`, `getLeft`, `getRight`, all at the same cost k.
- 3.2: `Low.add_carry` (k + l + m + 2n), `add` (k + l + 2n), `lnot` (k + n), `sub` (k + l + 3n), `mul` (k + l + 3n·n), `sum` (card·(k + 2n)), `prod` (card·(k + 3n·n)).
- 3.4: `easy_fin_iff`, `fast_fin` ((clog 2 m + 3)·3), `fast_tiny`, `Easy.fin_lt` ((clog 2 m + 3)(k + l + 3)), `Easy.fin_le` (one more), `easy_signed_iff`, `fast_signed` (7n + 37, by the two comparisons of the route), `NDigits.ofBits_iff`.
- 3.5: `Codec.pos`, `encNat`, `embedFin` (under 2^len ≤ m), `order`, `easy_encNat_iff`, `easy_embedFin_iff`, `Easy.order_lt` ((len + 3)(k + l + 3)), `Easy.order_le` (one more), `range_embedFin`, `Fast.range_embedFin` ((clog 2 m + 3)·3 + k + 1).
- 4.5: D/SoupCalculus.lean, `evalCost n k l = k·((k + k + 2)·(n·(l + k + 2) + k + 3))`, `eval`, `zeroCost n k = k·((k + k + 2)·(evalCost n k k + 2) + 1)`, `test_zero`.
- 6.3: D/DSLGrid.lean, `LoomGrid.State` (pairs satisfying `ok`), `label` (the word's name at ports 0 and 2, the bit's elsewhere), `rule` (message (label, label), weight the score at (0, 0) and 1 elsewhere), `slab`, `run`, `run_inj`, `valid_run`, `range_of_valid`, `term_run`, `weight_run`, `value`, `small` (card Word ≤ 2^w gives size (n + 1)(m + 1) and width w + 1).
- 6.4: `Codec.Fast.slab`: fastness at (w, k), the label easy at k, the weight's digits at k, |wt| ≤ 1; conclusion size (b + k + 6)^4, width w + 10, value Σ over a of (wt a if lab a = x); m = (2 + b + 1)(k + 1), as the route says.
- 7.1: D/DSLLift.lean, `JointPairs` (∀ i j, ∃ t, R t ∧ table t i = x i ∧ table t j = x j) and `JointPairs.of_mem`.
- 7.2: `Script`, `view`, `lift` (hypotheses: a test of cost k from the code bits, max 4 w ≤ q, the column set nonempty; conclusion the stated equivalence); the invariant of its private `helpers` is the route's family of pairwise-meeting sets.
- 7.3: `count`, `count_eq` ((len + k)²), `width` (clog 2 count + (q + q)), `request`, `easy_request` (cost r of x and of y by its bits), `realize` (width ≤ n, 0 < k).
- 8.1: D/BoundCore.lean, `G`, `dom` (the five alternatives with the horizon bounds as stated), `v`, `v_eq`, `lt_of_dom`; D/Scale.lean, `horizon = 10^5000`, `Scale`, `horizon_lt_T`, `B_far_lt_N`.

Beyond the sample, read and matched the same way, with the costs compared: 1.8 (`Easy.eq` len·(k + l + 2), `eq_const` len·(k + 2), `gate` len·k + 1 under len ≤ max 4 w, `lookup` card I·(len·(k + 2) + l + 2)); 3.1 (`Low.cons` l + k, `mask` k + l + n, `Digits.low` n·k, `of_small`, `of_low`); 3.3 (`Digits.add`, `sub`, `mul`, `sum`, `prod` and the natural-valued forms); 4.1–4.3 (`after` t + k, `pad` under a nonempty coordinate set, `comp` len·l + k, `single` with 1 ≤ k, `dense`, `embed`, `tag`, `sumElim` k + k′, `by_cases` and `ite` k + l + m + 1, `neg` (k + 2)(k + 3), `Digits.optionElim` and `Easy.optionMap` k + 1, `Bit.sumElim` k + l + 1); 5.3 (`Fast.realize` under k + l ≤ m, `realize_easy` under k + len·l ≤ m); 6.2 (`Codec.Fast.loom` under b ≤ m + 1 and k + (2 + b)k ≤ m + 1, `card_word` ≤ 2^(max 4 w + 5)); 6.5 (`area_cons`, `area_append`, `area_append_closed`, `area_reverse`, `area_map_neg`; `turn`, `grid`, `connected`, `cell_glue`, `row_sweep`, `area_prefix`, `start`, `disk`, `terminal`, `terminal_iff`, `panel`); 7.4 (`test_image_exists` len·q + (k + r + len_d·(p + 2) + 2), `test_image`, `digits_extend`, `Easy.of_patch`); 8.2 (`G.mul`, `v_mul`, `G.pow`, `v_pow`, `G.coef`, `v_add`, `v_lit`, `v_T`, `v_B`, `v_N`, `L_B`, `L_N`).

**Adversarial pass.** Values recomputed in this round; sections that round 1 summarised without values are included.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 7.2 Comparison (repaired) | gate of arity 2; arity 4 at r = 4; a constant argument | 4 clauses of 3 literals; 16 clauses of 5 literals; a constant argument leaves at most arity literals; all ≤ r + 1 | true of BooleanCircuitsAndBitArithmetic §3.3 | none |
| Scope, "gate counts over B₂" (repaired) | §3.3, §5.3, §6.1, §7.1 of that roadmap | §3.3: 2^r·s clauses, no gate count; 4n − 3 gates; 6n² − 8n + 3 gates; 3w(2^n − 1) gates, all under its convention "over B₂ unless stated" | true | none |
| 2.4(a), (b) (repaired) | {0, 1, 2} by two digits, test ¬(u₀ ∧ u₁), k = 2, l = 0 | (a) k + l + 1 = 3 rejects 11; (b) 2·0 + 2 = 2 | k bound in both bullets | none |
| Summary, readings (repaired) | dyadic and modulo 2 | slab values in ℤ, costs in ℕ, 8.1 on ℕ; no ω_φ or μ_φ anywhere in the package | true | none |
| 1.1 Checks | {0,1}², {0,1}⁵ at width 0 | cost-0 bits x, y, 0, 1; x ∧ y needs 1 step; one step reads ≤ 4 of 5 coordinates, 2 steps suffice | as stated | none |
| 1.2 | I = ∅, #I = 1 | cost 0·k = 0 for ∅; 1·k | holds | none |
| 1.4 | I = ∅; costs | constants at cost 0 = 0·(k + 1); per element (k) + 1 for the connective | holds | none |
| 1.7 | cost algebra; I = ∅ | (a) selector k + l + m + 1; (b) per i: (k + l + 1) for P_i ∧ ã_i, + 1 for ∃, total #I·(k + l + 2); Σ = ∅ gives 0 | holds | none |
| 1.8 | cost algebra; len c = 0; parity of 5 | (a) len·((k + l + 1) + 1); y₀ constant: len·(k + 2); (c) #I·(len·(k + 2) + l + 2) from 1.7(b); (b) fails without len ≤ r: cost 2, not 1 | holds | none |
| 2.2 | option, sum, short | option: 0 + k + 2·len + 1 ≤ 3k + 1; sum: (3k + 1) + (3l + 1) + 1, then + 1 + 1 = 3(k + l) + 5; lengths 1 + len c ≤ 3k + 1 and 2 + len c + len d ≤ 3(k + l) + 5 | holds | none |
| 2.3 | product, c∘f, option | code bits of a pair are those of its components; of a map into c∘f those of the composite; flag and ⊥ bits constant, cost unchanged | holds | none |
| 3.2 and Checks | \|x\|, \|y\| < 20, c ∈ {0, 1}, n ≤ 4 | (x + y + c) mod 2^n and xy mod 2^n from the residues: 0 exceptions; Σ_(j≤n) 3j = 0, 3, 9, 18, 30 ≤ 3n² = 0, 3, 12, 27, 48 | holds | none |
| 3.3 | cost algebra | (n + 2)k + (n + 2)l + 2(n + 2) = (n + 2)(k + l + 2); −x = 0 − x: (n + 2)(k + 3); \|x\|: k + (n + 2)(k + 3) + k + 1; factors ±1: 2(k + 6) at n = 0 | holds | none |
| 3.4 | n ≤ 5, every word of n + 2 bits | passing words 3, 5, 9, 17, 33, 65 = 2^(n+1) + 1, exactly those with \|z\| ≤ 2^n; cost 3(n + 5) + 1 + 4(n + 5) + 1 = 7n + 37; numerals 3(clog + 3) with k = l = 0 | holds | none |
| 3.5 | cost algebra; {0,1}² two numberings | (len + 3)(k + l + 3) at n = len c; image: 3(clog m + 3) + k + 1; ν(10) = 1 < ν(01) = 2, reversed 2 > 1 | holds | none |
| 4.1–4.3 | cost algebra; k = 0; C = ∅ | after: slots ≤ k ≤ t + k, amounts ≤ 2^k ≤ 2^(t+k); negation (n + 2)(k + 3) at n = k; k = 0 emits only 0; C = ∅, Σ a point: 0 destinations | holds | none |
| 4.5 and Check | (len c, k, l) = (1, 1, 0), (1, 1, 1), (3, 0, 7) | per slot len·(l + k + 2) + k + 1, sum at n = 2k adds 2: E = 28, 32, 0; zero test 1·(4·34 + 1) = 137 | holds | none |
| 5.2 (headline, Lean) | k = 0; X empty | k = 0: every bit of E is a coordinate of x or a constant, outputs are input or constant references; X empty: any system serves | holds | none |
| 6.3 | stubs; weight placement; smallness | at a stub the message must equal its swap: (η, η) does; weight everywhere gives γ^((n+1)(m+1)); states ≤ 2·#W ≤ 2^(w′+1), messages < max(#W, 2) ≤ 2^(w′+1) | holds | none |
| 6.4 (headline) | b, k ≤ 60, len c ≤ k, m = (3 + b)(k + 1) | b ≤ m + 1, k + (2 + b)k ≤ m + 1, 3 + len c + m ≤ (b + 4)(k + 2) ≤ (b + k + 6)², m + 1 ≤ (b + k + 6)²: 0 failures; max(4, w) + 6 ≤ w + 10; k = 0 and α empty leave a slab to exist for every b | holds | none |
| 6.5(a) | bilinearity | area(a ++ b) − area a − area b = Σ_(i,j) wedge(a_i, b_j) = wedge(Σa, Σb); G(0, 0) with b = 1: the only flow is 0, both sides 0 | holds | none |
| 7.1 Check | parity on {0,1}³, row 000 | all 9 pairs of columns witnessed by 001, 010 or 100; R(000) = 0 | holds | none |
| 7.2 (headline) | (x₀ ⊕ x₁) ∧ x₂ and the three-step circuit on {0,1}², q = 4; k = 0 with I nonempty | 2048 and 16384 pairs (x, y): 0 disagreements; k = 0: R is a code bit or a constant, and the pair (i, i) or any column decides | holds | none |
| 7.3 (headline, Lean) | len c = 3, k = 2, q = 4; any `pair`, any `pos` | 25 pairs, clog 2 25 = 5, n ≥ 13; i < (len c + k)² ≤ 2^clog fixes i from its digits; `pos` injective fixes the two words | holds for every choice | none |
| 7.4 | cost algebra; f(a) = 2a | len c·q′ + (k + s + 1) + len d·(p + 2) + 1; 1·0 + 1 + 2·2 + 2 = 7 ≥ true cost 1 | holds | none |
| 8.1(a) (headline) | (h, T) = (1, 2), (2, 3), (3, 4), B = T^h, N = B^h; h = 0 | qualifying of all ordered pairs: 2511 of 11664, 12768 of 57600, 48000 of 202500; failures 0; h = 0 leaves only e = 0 or equal exponents with e < e′ | holds | none |
| 8.1(b) (headline) | toy scale f = 2, T = 5, B = 32, N = 2^1024 | 12768 of 57600 qualify, 0 failures; 25 < 32; fT < T² < B(2) | holds | none |
| 8.1 negative controls | (0,0,0,2), (0,1,0,1) at (h, T, B, N) = (2, 3, 2, 4); (0,0,1,3), (0,1,0,1) at (2, 3, 9, 81) | values 2 and 2 with T^h = 9 > B; values 9 and 9 with e = 3 > h | both controls true | none |
| 8.2 | g = g′ = (0, 0, 0, 3); scale identities | 9 = 3·3; v(0, 0, 1, i) = iT, v(0, 10⁶, 0, 1) = B(1)^(10⁶) = B(10⁶) | holds | none |
| Conventions | −6, 5 | digits 0,1,0,1,1,1 and 1,0,1,0,0,0; 5 = −(−6) − 1 | holds | none |

**Supplier citations**, resolved at the heads of the open pull requests that add the three suppliers.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, monotonicity, cost 0 of A and the constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | derivations over Ω, the circuit bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | exact gate counts; the laws from S ∪ T and the union |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | the pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | \|z\| ≤ 2^n on n + 2 bits; the top bit repeated |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation fast at every k ≥ #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy functions |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness (after ArithmeticTensorPricesPartII §8.1) |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | as 2.1 |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | 2n gates over B_r, r ≥ 3, with a carry bit |
| 4.1, 4.2, 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions: at most k slots, amounts ≤ 2^k; monotonicity; the zero charge |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | monotonicity; e(μ) for a soup of ArithmeticTensorPricesPartII §8.1 |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast soups: exponents ≤ 2^k, charges as at most k point charges of amount ≤ 2^k |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | the unique solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalization §§3.2 and 3.4 | yes | yes | local rules and smallness (weights in {−1, 0, 1}); slabs, value, size and width |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | a slab within a size and a width |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows exposed on a list, disks, panels with b ≥ 0 terminals, (a) boundary sums |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | one output, fan-in ≤ r ≤ q, n + s ≥ 1, the pairwise criterion |
| 7.2 (Comparison) | BooleanCircuitsAndBitArithmetic §3.3 | yes | yes | clauses of at most r + 1 literals; a comparison, on no needs line |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i) = 2^(iT), N = 2^(B(10⁶)) |

The comparisons in prose were read as well (BooleanCircuitsAndBitArithmetic §§3.4, 5.3, 5.4, 5.5, 6.1, 6.3, 7.1, 7.2, 7.3): the tree of selectors of §7.1, payloads of at least one bit in the option and union codes of §7.3, only the strict signed comparison in §5.5, 6n² − 8n + 3 in §§6.1 and 6.3, and the constant test of the full two's-complement range in §7.2 are as the README says.

**Dependency check.**

```
depcheck: 79 roadmaps, 290 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 1f5d38373aaa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every section has a needs line; 2.2 and 7.3 use the later 2.4 and 7.4, which do not use them, so there is no cycle. No gap token and no "must provide" line anywhere. The merge order has this roadmap after its three suppliers and before NoPatchRuleByDiagonalizationPartII.

**The planned supplier statement.** The record grids-are-panels of `additions.json` names this roadmap as supplier, with no unit file: the statement is 6.5 of this README, with the sentence saying that it belongs with the disc theory of NoPatchRuleByDiagonalizationPartII, which is later in the merge order. It rests only on NoPatchRuleByDiagonalization §2.1, carries no record line, and its statement is the library's (`LoomGrid.connected`, `disk`, `terminal_iff`, `panel`; the area lemmas of D/DiskBasic.lean).

**Duplication audit.** Searched by object on main and at the heads of the open roadmap pull requests: pairwise agreement and lifting, the slab theorem and grid realisations, equation systems with a unique solution, the order of monomials, grids as panels and the concatenation identity of the area form, emission, easy and fast at a cost. The hits on main are other subjects (a lifting of coprime factorisations in ComputationalNumberTheory, grid diagrams in CombinatorialHeegaardFloer, a smooth slab theorem in DifferentialGeometry); among the open roadmaps the only hits are the definitions this roadmap cites. Nothing of Mathlib or Tau Ceti at the pins states a target. The overlap report lists no pull request that changes this roadmap, no dropped id and no second copy. On the board, the package of NoPatchRuleByDiagonalizationPartII states grids as panels as its 5.2 (see the last section).

Overlap check: read NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, NEXPNotSubsetPPoly, AlgebraicCircuitsAndValiantsClasses; shared objects and owners: scales, derivability, presentations, fastness, soups — ArithmeticTensorPricesPartII §8.1, cited through NoPatchRuleByDiagonalization; easy functions, emissions, port maps with flows on lists, panels with b ≥ 0 terminals, local rules, slabs — NoPatchRuleByDiagonalization, cited; circuits, gate equations with their clauses and pairwise form, two's complement, the adder — BooleanCircuitsAndBitArithmetic, cited; nothing shared with the other three.

**Downstream use**, the statements taken from the filed "Why it matters" and the README's Downstream consumers.

- Downstream use: the slab theorem (6.4), 6 clauses: a presentation c of α fast at (w, k) → NoPatchRuleByDiagonalization §1.4, `Presentation.Fast`; every bit of λ of cost k from the code bits → §1.4, `Derivable`, `Presentation.bitSet`; γ of cost k with |γ| ≤ 1 → §1.4, `IntDerivable`, a hypothesis; a slab with b terminals → NoPatchRuleByDiagonalization §§2.1, 3.2, 3.4, `Slab`; within size (b + k + 6)⁴ and width w + 10 → §3.4, `Slab.Within`, with 6.2, 6.3, 6.5; value Σ_(λ(a) = x) γ(a) → §3.4, `Slab.value`, Mathlib `finsum`.
- Downstream use: permissions at short addresses (7.3), 5 clauses: R of cost k from the code bits → NoPatchRuleByDiagonalization §1.4; q ≥ r and k ≥ 1 → hypotheses; n ≥ ⌈log₂((len c + k)²)⌉ + 2q → `Nat.clog`, an embedding of the positions; the words Q_i → 7.3 `Presentation.request`, 7.4 padding; P and H with the equivalence → 7.2, `Presentation.exists_permissions`.
- Downstream use: the order of monomials (8.1), 4 clauses: grades and values → 8.1 `Grade`, `Grade.value`; the tower h < T, T^h ≤ B, B^h ≤ N → 8.1(a); the five alternatives → `Grade.Precedes`; a scale with h = 10^5000 → NoPatchRuleByDiagonalization §1.3, `Scale`, 8.1(b).

All three are in `Suggested.lean` and elaborate there, so the file is the probe; it needed no hypothesis the README lacks.

**Summary and end goal.** The first two sentences of the Summary name the end goals and the chain as the filed text gives them (the planned DivisorClassesOnSurfacesOverFiniteFields; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness; through NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula), each called planned where it is. The four headline bullets agree with 5.2, 6.4, 7.2–7.3 and 8.1, hypotheses included.

**Organisation.** The needs force the order 1 → 2 → 3 → 4; Layer 5 needs Layer 1, Layer 6 needs Layer 5, Layer 7 needs Layers 1 and 2, Layer 8 none. No layer is named after a file of the library, and the layers do not map one to one onto its files: Layers 1 and 2 share DSL.lean and DSLLogic.lean, Layers 5 and 6 split DSLRealize.lean, and Layer 6 draws on three files.

**Process residue and policy.** No pull-request number, date, job id or machine path in the README, the Lean file, `metadata.toml`, `sources.toml` or `additions.json`; no file that does not belong in the folder. The one cited work is recorded in the manifest.

Source independence: 9 passages compared with 1 source in this round (the docstrings of `Makes`, `JointPairs`, the helper-column argument, `view`, `request`, `LoomGrid.label`, `evalCost` and `test_zero`, `Easy.gate` and `Codec.Fast.slab` against the Conventions, 7.1, the opening of Layer 7 and the route of 7.2, 7.3, 6.3, 4.5, 1.8(b) and 6.4), after 14 in round 1, none shared: no common run beyond five words, each a phrase the mathematics forces; largest share OAI26lib, all of the README's source locators; contents compared with the file list of its folder Tensor/Diagonal: independent.

Research link: the calculus, the slab theorem and pairwise lifting are steps of the diagonal argument of OpenAI's 2026 formal library, which refutes the patch rule and feeds its statements on divisor classes of surfaces over finite fields and on Ш and ranks over function fields; it rests on the README's Summary and on the library's files as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, commit 25d68c0, read from the repository, unrefereed), carries every headline; this meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (combinatorics of Boolean circuits, port maps and partition functions).

Filed text: 8 sections compared, with the scope, status, ownership, conventions, motivation and sources paragraphs (board issue 40748); departures: none. §§1–8 are carried as 1.1–8.2 with every cost, hypothesis and Check as filed; the Comparison of §7 and the filed scope sentence on readings are now carried (the repairs above); the filed addition to BooleanCircuitsAndBitArithmetic §3 is carried as the citation of its §3.5, which states it with n + s ≥ 1 and q ≥ r as filed; "a panel by Part II §7" is 6.5 of this roadmap, the planned supplier statement; the Part I citations stand at their present numbers; the statuses are "Proved in OAI26lib at …" with "Route detail: in full". Beyond the filed text and true at the library: 1.1(a), the last clause of 1.5(b), the c∘f clause of 2.3, the last bullet of 3.1, natural-valued sums and products in 3.3, the extra load facts of 4.6, the variant of 5.3, 6.5(a), the converse in the padding of 7.4, 8.1(a) and 8.2.

## Not verifiable

- The exhaustive runs behind the Checks of 5.3 and 6.2 (2^12 row assignments) and of 6.5 (grids with n, m ≤ 2) were not rerun as programs in this round; round 1 records 6.5's values, and I checked 5.3 and 6.2 by the argument (constant and unknown rows are forced by the two input rows, so 4 input words, of which 3 pass the test; the fourth has γ = 1 and λ = 0).
- The Remark of 8.2, that the library's budget inequalities of Parts V, IX and X are proved by the procedure of D/Bound.lean, was checked against the description in D/BoundCore.lean and D/Bound.lean only; the files of those parts were not opened.
- Ownership against the packages on the board was read for NoPatchRuleByDiagonalizationPartII only.

Automatic checks set aside as false positives: the seven Lean names reported as occurring nowhere in the pinned libraries (for example `Presentation.exists_permissions`, `Grade.scaleValue`) are declarations of this roadmap's own `Suggested.lean`; the same-name hit for `LocalRule.Small` is Mathlib's unrelated `Small`.

## Source issues

- none

## For the human reviewers

- Ownership: 6.5 states grids as panels and says Part II "is to cite it"; the board package of NoPatchRuleByDiagonalizationPartII states the same as its 5.2 (Lean `grid_isPanel`) and lists this roadmap as a consumer. The merge order has Part IV first.
- Licence: `Suggested.lean` declares `EquationSystem` (fields `arg`, `op`, `out`, with `Ref` and `read`), `AgreesPairwise`, `Presentation.row` and `wedge` with the bodies of `WirePlan`, `JointPairs`, `view` and `wedge` of openai/math (D/DSLRealize.lean, DSLLift.lean, Disk.lean); the filed text reports Apache-2.0.
- Licence: `sources.toml` records the repository's raw file under `licence_class = "author-page"`; the host is the publisher's GitHub repository, not a personal page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0c389ab218512e52c35e0f8bb5846ca46e92c10b", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
