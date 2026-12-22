<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42655#issuecomment-7948014890 -->
Review (claude) of e989830

Verdict: needs_changes

**Source independence:** 14 passages compared with 1 source (the docstrings of D/DSL.lean, DSLLogic.lean, DSLRealize.lean, DSLGrid.lean, DSLLift.lean, SoupFast.lean, BoundCore.lean, Bound.lean against 1.6, 1.7, 1.8(b), 1.8(c), 2.4(a), 5.3, the opening of Layer 6, 6.3, 7.1, the opening of Layer 7, 7.2, Layer 4's load, 8.1, the Remark of 8.2), none shared: the longest common run is six words, in the Remark of 8.2 against the module docstring of D/Bound.lean (OAI26lib, Bound.lean line 17), a phrase the mathematics forces; largest share OAI26lib, all of the README's source locators; contents compared with the file list of its folder Tensor/Diagonal: independent.

**Research link:** the calculus, the slab theorem and pairwise lifting are steps of the diagonal argument of OpenAI's 2026 formal library, which refutes the patch rule and feeds its statements on divisor classes of surfaces over finite fields and on Ш and ranks over function fields; it rests on the README's Summary and on the library's files as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, commit 25d68c0, read from the repository, unrefereed), carries every headline; this meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (combinatorics of Boolean circuits, port maps and partition functions).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed comparison of pairwise lifting with the clause form of the gate equations, and its citation of BooleanCircuitsAndBitArithmetic, is not carried

   The filed text (board issue 40748) cites the clause form of the gate equations of BooleanCircuitsAndBitArithmetic in three places: in its list "Owned elsewhere" (§3(c)), at the head of the Comparison of its §7 ("conditions on at most r + 1 bits each", against which the pairwise form with at most two columns per condition is set), and in its "Known sources". That section is BooleanCircuitsAndBitArithmetic §3.3 at the head of its open pull request, which states a conjunctive normal form with at most 2^r·s clauses of at most r + 1 literals each, so the filed sentence is true of it. The README cites BooleanCircuitsAndBitArithmetic §§1.3, 1.4, 1.5, 3.1, 3.4, 3.5, 4.2, 5.1, 5.3, 5.4, 5.5, 6.1, 6.3, 7.1, 7.2 and 7.3 and never §3.3: the Comparison of 7.2 (line 680) opens directly with the pairwise form, and the Scope's list of sections that are "comparisons only" (line 811) runs §§3.4, 5.3–5.5, 6.1, 6.3, 7.1, 7.2 and 7.3. The accepted design lacks the citation too, while the design's and the package's reports both record the row "3(c) → §3.3" as carried; so the departure went unrecorded, and a reader of 7.2 loses the one sentence that says what pairwise lifting improves on (conditions on r + 1 bits against conditions on two columns).

   The smallest change: open the Comparison of 7.2 with one sentence in the README's own words, for example "BooleanCircuitsAndBitArithmetic §3.3 writes the gate equations of a circuit of fan-in at most r as clauses of at most r + 1 literals each", and add §3.3 (clauses) to the comparison-only list of the Scope, between §3.1/§3.5 and §3.4. It is a comparison, so no `*Needs:*` line changes. I checked the proposed sentence against BooleanCircuitsAndBitArithmetic §3.3, first bullet.

**Summary.** The package needs one change before it is accepted: the filed comparison with the clause form of the gate equations, and with it the filed citation of BooleanCircuitsAndBitArithmetic for that form, is carried nowhere in the README, although the package's report lists it as carried. Everything else I checked holds: all fifteen sampled sections agree with the formal library at the declarations they name, every cost and every computed Check I recomputed came out as stated, the six Lean statements elaborate with `sorry` as the only warning and none closes in one tactic, and the dependency and section checks are clean. There is one small correction and one format note, neither blocking.

## C01 — The filed sentence that nothing in this part depends on a reading is not in the README

The filed scope paragraph (board issue 40748, "Statement or topic", last sentence of the first paragraph) says that nothing in the part depends on the reading of Part I §1. The README says that every statement holds for every width and every Σ (line 5) but is silent on readings, so a reader coming from NoPatchRuleByDiagonalization, where every later layer is stated "in a reading φ", cannot tell whether the slab theorem or the lifting is meant in the dyadic reading or modulo m. The sentence is true of the text: no section, Check or Lean declaration mentions a reading, a weight ω_φ or nearness. One clause after "every statement holds for every width and every Σ" would do: "and none involves a reading of NoPatchRuleByDiagonalization §1.1".

## N01 — 2.4(b) does not repeat that c is fast at cost k

In 2.4 (line 253) the cost len c·l + k of bullet (b) uses the k of bullet (a), "c is fast at cost k"; read alone, (b) has a free k. Would "(b) If moreover u : Σ → …" or a common opening "Let c be fast at cost k" suit?

## Questions for the author

- NoPatchRuleByDiagonalization §1.4, at the head of its open pull request, says that the calculus of its formats, "sorting" included, is planned for Part IV; this README's Scope (line 812) says this part has no sorting and that sorting on the cube is planned for Part V. Nothing in this package is wrong on that account; which of the two sentences is intended is for the author of the base roadmap.

## Verified sound

**Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`, run from the content checkout: six warnings `declaration uses 'sorry'` (lines 146, 275, 303, 328, 370, 398) and no other message. No `set_option`, no sorry'd data, no `lemma`, no import of a roadmap or of another package; the eight imports are Mathlib modules. I compared the elaborated type of each of the 38 declarations with its README statement: no section binder is lost (`[Fintype V]` is on `PortMap.IsDisk` and `PortMap.IsPanel`; every hypothesis of the six theorems is in its own signature).

**Padding probe.** On a copy, each of the six `sorry`s replaced by `simp`: "simp made no progress" six times. Replaced by `first | rfl | infer_instance | decide | omega | trivial | exact?`: six failures. No declaration restates a definition, mirrors a Check or treats a boundary case; the 32 definitions are the carriers the six statements need (those of NoPatchRuleByDiagonalization restated because a roadmap file imports no other, and they agree line by line with that roadmap's own `Suggested.lean`: `Derivable`, `Presentation.Fast`, `PortMap.IsFlow`, `area`, `totalArea`, `Scale`).

**Headline theorems.** From the Summary: derivations are equations (5.2, `EquationSystem.exists_of_derivable`), the slab theorem (6.4, `exists_slab`), pairwise lifting (7.2, `Presentation.exists_helpers_agreesPairwise_iff`) with permissions (7.3, `Presentation.exists_permissions`), the order of monomials (8.1(a) `Grade.value_lt_value`, 8.1(b) `Grade.scaleValue_lt_scaleValue`). All statable at the pins and all stated; the module docstring names none as not statable, correctly.

**Names.** Every backticked name the README gives as this roadmap's own is declared in `Suggested.lean` (38 of 38). Library names opened at the pin: `Int.testBit` (Batteries, `Batteries/Data/Int.lean`, re-exported through `Mathlib/Data/Int/Bitwise.lean`), `Nat.ofBits` (`Batteries/Data/Nat/Basic.lean`), `Nat.clog` (`Mathlib/Data/Nat/Log.lean`); `Multiset`, `finsum`, `finprod`, `Relation.ReflTransGen`, `Function.extend`, `Function.Embedding`, `Nat.testBit`, `Equiv`, `Fintype.card` are used by the file, which elaborates. "From Tau Ceti: nothing" holds: the pinned Tau Ceti has `TauCeti/Combinatorics/ComparatorNetwork` and `TauCeti/Computability/AlgebraicCircuit` and no Boolean derivation, port map or slab; Mathlib has none either.

**Sources: the seeded sample (15 sections), each read at the declarations it names in OAI26lib at commit 25d68c0.**

- 1.1: `Makes` (DSL.lean, OAI26lib line 52), `Makes.weaken` (line 236: w ≤ w′, S ⊆ available S′, k ≤ k′, D′ ⊆ D ∪ available S′, exactly the hypotheses of (b)), `mono`, `widen`, `more`, `sub`, `keep`, `Bit.const`, `Bit.input`. (a) is the circuit bullet of BooleanCircuitsAndBitArithmetic §1.5 for Ω = B_r.
- 1.2: `Makes.trans` (k + k′), `Makes.union` (k + k′), `Makes.iUnion` (card I · k), `Makes.range`, `Codec.Easy.make` (len · k).
- 1.4: `Test.ball`, `Test.bex`, `Test.all`, `Test.ex`: card · (k + 1); the empty case is `const True`/`const False` at cost 0, as the Check says.
- 1.6: `Makes.extend` (hypothesis S ⊆ T.pull f, conclusion ∃ E, Makes w T k E ∧ D ⊆ E.pull f), `Bit.extend`, `Test.extend`, `Bit.extend_src`, `Test.extend_src`.
- 2.1: the thirteen codecs of DSL.lean (lines 101–191) and the length lemmas; option code flag `isSome` and payload `false` at ⊥; sum = restriction of the product of the two options; signed code on `Fin (n+2)`.
- 2.2: `fast_word` (card I), `fast_bool` (1), `fast_trivial` (0), `Fast.equiv` (k), `Fast.restrict` and `Fast.subtype` (k + l + 1), `Fast.prod` (k + l + 1), `Fast.pi` (card · (k + 1)), `Fast.option` (3k + 1), `Fast.sum` (3(k + l) + 5), `fast_short` (len + 1 under len ≤ max 4 w).
- 3.2: `Low.add_carry` (k + l + m + 2n), `add` (k + l + 2n), `lnot` (k + n), `sub` (k + l + 3n), `mul` (k + l + 3n·n), `sum` (card · (k + 2n)), `prod` (card · (k + 3n·n)).
- 3.3: all twenty-one declarations; every cost agrees, including `Digits.toNat` (k + k + 1), `Digits.natAbs` (k + (n+2)(k+3) + k + 1), `Digits.lt` ((n+3)(k+l+3)), `prod_sign` (card · 2(k + 6)), `NDigits.sub` (2((n+2)(k+l+3)) + 1).
- 3.4: `easy_fin_iff`, `fast_fin` ((clog 2 m + 3)·3), `fast_tiny`, `Easy.fin_lt`, `Easy.fin_le`, `easy_signed_iff`, `range_signed` (the two-comparison test of the route), `fast_signed` (7n + 37), `NDigits.ofBits_iff`.
- 4.4: `Emits.support_bound` (load ≤ k), `Emits.bound` (≤ k·2^k), `Emits.bound_two` (≤ 2^(k+k)).
- 4.6: `Soup.FastData.mono`, the eleven load lemmas, `load_charges` (card · k), `charges_bound` (card · (k·2^k)), `exponent_bound` (card · 2^k).
- 5.1: `WirePlan` (fields arg, op, out, trace, trace_iff), `Ref`, `read`, `eval`.
- 5.2: `Makes.realize_from` (x with S ⊆ range of its coordinates, y with coordinates in D, a plan with k unknowns), `Makes.realize`.
- 6.1: `RealizationLoom` with its eleven fields; `score_col` for every column, `bit_col` for the first b.
- 8.1: `BoundCore.G`, `dom` (the five alternatives with the horizon bounds as stated), `v`, `v_eq`, `lt_of_dom`; `horizon = 10^5000`, `Scale.horizon_lt_T`, `Scale.B_far_lt_N`.

Beyond the sample I read and matched 1.3, 1.5, 1.7, 1.8, 2.4, 3.1, 3.5, 4.1–4.3, 4.5, 5.3, 6.2–6.5, 7.1–7.4 and 8.2 the same way (D/DSLLogic.lean, DSLArithmetic.lean, SoupFast.lean, SoupCalculus.lean, DSLRealize.lean, DSLGrid.lean, DSLLift.lean, BoundCore.lean, Bound.lean, with Disk.lean, Map.lean, GrammarSpec.lean, GrammarSocket.lean and PatchLocal.lean for the restated carriers). No locator was flagged as unverified by the author, and none failed.

**Adversarial pass.**

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Checks | {0,1}², width 0; parity of 5 | cost-0 bits: x, y, 0, 1 (4 bits), x∧y not among them; one step reads ≤ 4 of 5 coordinates, two steps suffice (4, then 2 arguments) | cost 1 and exactly 2 | none |
| 1.2 | I = ∅; #I = 1 | ∅ at cost 0·k = 0; one family at 1·k | holds | none |
| 1.3(i) Check | 5 coordinates, width 0 | rule would give 5·0 + 1 = 1; true cost 2 | #I ≤ r needed, as stated | none |
| 1.4 | I = ∅ | ∀ = constant 1, ∃ = constant 0, cost 0·(k+1) = 0 | holds | none |
| 1.5 Check | parity of 8 at width 0 | (a): 2·1 + 1 = 3; two steps read ≤ 4 + 3 = 7 < 8 coordinates | cost 3, not 2 | none |
| 1.6 Check | Y = {0,1,2}, two digits | constant 1 lifts the bit 1; it takes value 1 at the non-code 11 | a lift is no test | none |
| 2.1 Checks | one-point sets; n = 0 | option codes (0), (1); sum codes (1,0), (0,1), length 2; −1 ↦ 11, 1 ↦ 10, 0 ↦ 00 | holds | none |
| 2.2 Checks | two points; option of one bit | 3(0+0)+5 = 5; accepted (0,0), (1,0), (1,1), rejected (0,1) | holds | none |
| 3.2 Checks | \|x\|, \|y\| < 20, c ∈ {0,1}, n ≤ 4 | (x+y+c) mod 2^n and xy mod 2^n depend only on x, y mod 2^n: 0 exceptions; Σ3j = 0, 3, 9, 18, 30 ≤ 3n² = 0, 3, 12, 27, 48 | holds | none |
| 3.3 route and Check | cost algebra; n = 0, x = 1, y = −1 | (n+2)k + (n+2)l + 2(n+2) = (n+2)(k+l+2); sel: k + k + 0 + 1 = 2k+1; x − y = 2, two digits 01 read −2, three digits 010 read 2 | holds | none |
| 3.4 | n ≤ 5 exhaustive; cost | passing words 3, 5, 9, 17, 33, 65 = the codes; n = 0: 00, 10, 11 pass, 01 fails; 3(n+5)+1 + 4(n+5) + 1 = 7n + 37 | holds | none |
| 4.4 Check | k = 2, two slots of amount 4 | entry 8 = 2·2², load 1; k·2^k = 0, 2, 8, 24 ≤ 2^(2k) = 1, 4, 16, 64 | attained | none |
| 4.5 Check | (1,1,0), (1,1,1) | E = 1·(4·(3+4)) = 28; E(1,1,1) = 4·8 = 32; zero test 4·34 + 1 = 137 | holds | none |
| 4.6 Check | entries 1 and −1 at one coordinate | load 0 < 1 + 1 | holds | none |
| 5.1 Check | t₀ = ¬t₀; t₀ = t₀; k = 0 | 0 and 2 solutions; for k = 0 the one empty assignment is the solution | uniqueness is a field | none |
| 5.2 (headline, Lean) | X empty; x not injective; I empty | blank system (all op = 0) serves X = ∅; derived bits factor through x, so y agrees where x does; I = ∅ forces A = ∅ | holds | none |
| 5.3 / 6.2 Checks | α = {0,1,2}, 12 rows | constant rows fixed, unknown rows forced by the inputs: 4 input words, 3 with ∗ = 1; without ∗ the word 11 adds γ = 1, λ = 0: value at 0 becomes 1 − 1 + 1 = 1 | three assignments; values 0 and 1 | none |
| 6.3 | stubs; weight placement | matching at a stub d needs msg = swap msg, met by (η, η); weight at every vertex gives γ^((n+1)(m+1)) | holds | none |
| 6.4 (headline) | b, k ≤ 60, len c ≤ k, m = (3+b)(k+1) | b ≤ m+1, k + (2+b)k ≤ m+1, 3 + len c + m ≤ (b+4)(k+2) ≤ (b+k+6)², m+1 ≤ (b+k+6)²: 0 failures; max(4,w) + 6 ≤ w + 10 | holds | none |
| 6.5(a) | 200 random pairs of rational lists, lengths 0–5 | area(a ++ b) − area a − area b − wedge(Σa, Σb) = 0; area(rev a) + area a = 0; area(−a) − area a = 0 | holds | none |
| 6.5(b) and Checks | G(n, m), n, m ≤ 2, every b ≤ m + 1, exact rational flows | identity holds on a basis of flows and all pairs in all 27 cases; reversed top list fails exactly for (n, 2, b = 3), n = 0, 1, 2; passes for b = 2 | as stated | none |
| 7.1 Check | parity on {0,1}³, row 000 | agrees in all 9 pairs; R(000) = 0 | holds | none |
| 7.2 (headline) | the three circuits of the Check, q = 4; one-point Ξ, k = 0 | 2048, 2048, 16384 pairs (x, y): 0 disagreements; K = ∅ agrees vacuously with R false | holds; K ≠ ∅ needed | R01 touches its Comparison only |
| 7.2 Check 3 | codes {0,1}³ ∖ {000}, word 000 | every pair of columns has a code with 0, 0 there | holds | none |
| 7.3 (headline, Lean) | any `pair`, any `pos` | i, i′ < (len c + k)² ≤ 2^clog, so equal address digits give i = i′; `pos` injective gives the two words; len c = 0, k = 1: clog 2 1 = 0, one pair | holds for every choice | none |
| 7.4 Check | f(a) = 2a | 1·0 + 1 + 2·2 + 2 = 7; true cost 1 (¬digit₀ is not a cost-0 bit) | holds | none |
| 8.1(a) (headline) | (h, T) = (1,2), (2,3), (3,4), B = T^h, N = B^h; h = 0, T = B = N = 1 | qualifying / all pairs 2511 / 11664, 12768 / 57600, 48000 / 202500, 300 / 1296; failures 0 | holds | none |
| 8.1(b) (headline) | toy scale h = f = 2, T = 5 | 12768 of 57600 qualify, 0 failures; 25 < 32; chain h ≤ f < T, T^h ≤ T^f < B(1), fT < T² < B(2) | holds | none |
| 8.1 negative controls | (0,0,0,2) vs (0,1,0,1) at (2,3,2,4); (0,0,1,3) vs (0,1,0,1) at (2,3,9,81) | values 2, 2 with T^h = 9 > B; values 9, 9 with e = 3 > h | both controls true | none |
| Conventions | −6, 5; clog | −6: 0,1,0,1,1,1; 5: 1,0,1,0,0,0; ⌈log₂ 5⌉ = 3, ⌈log₂ 1⌉ = 0, ⌈log₂ 25⌉ = 5 (7.3 Check: 5 + 8 = 13) | holds | none |

**Supplier citations**, resolved at the heads of the open pull requests that add the three suppliers.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, monotonicity, cost 0 of A and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | derivations over Ω, circuit bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | exact gate counts; laws from S ∪ T and union |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | \|z\| ≤ 2^n on n + 2 bits, top bit repeated |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation fast at k ≥ #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy functions |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | as 2.1 |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | 2n gates over B_r, r ≥ 3, with carry (stated for n ≥ 1; n = 0 has no gate) |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions, monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | zero charge at cost 0 |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots, amounts ≤ 2^k |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | monotonicity; e(μ) |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast soups, exponents ≤ 2^k, charges as ≤ k point charges |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalization §§3.2 and 3.4 | yes | yes | local rules, smallness; slabs, value, size and width |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | slab within size and width |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows along a list, disks, panels with b ≥ 0 terminals, (a) boundary sums |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | n + s ≥ 1, q ≥ r, one output, rows over all inputs |
| 8.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |
| 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | B(i) = 2^(iT), N = 2^(B(10⁶)) |

The comparisons in prose (BooleanCircuitsAndBitArithmetic §§3.4, 5.3, 5.4, 5.5, 6.1, 6.3, 7.1, 7.2, 7.3; NoPatchRuleByDiagonalization §§3.5 and 4.1) were read as well: 6n² − 8n + 3 over B₂ in §§6.1 and 6.3, only the strict signed comparison in §5.5, payloads of at least one bit in the option and union codes of §7.3, and the constant test of the full two's-complement range in §7.2 are as the README says.

**Dependency check.**

```
depcheck: 79 roadmaps, 285 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against e37d5f4f7e25 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every section has a `*Needs:*` line; 2.2 and 7.3 use the later 2.4 and 7.4, which do not use them, so there is no cycle. No gap token and no "must provide" line anywhere.

**The supplier addition.** `additions.json` has one record, grids-are-panels, with this roadmap as supplier and no unit file: the statement is 6.5 of this README, with the sentence saying that it belongs with the disc theory of NoPatchRuleByDiagonalizationPartII, which is later in the merge order. Its statement is the library's (`LoomGrid.grid`, `connected`, `disk`, `terminal_iff`, `panel`; the area lemmas of D/DiskBasic.lean), it rests only on NoPatchRuleByDiagonalization §2.1, it carries no record line, and I recomputed both of its Checks (table above).

**Duplication audit.** Searched by object on main and at the heads of the open roadmap pull requests: grids as panels, the concatenation and reversal identities of the area form, equation systems with a unique solution, pairwise agreement, grid realisations, the order of monomials, emission at a cost. The only hits are the definitions this roadmap cites (NoPatchRuleByDiagonalization §1.4 for emissions, BooleanCircuitsAndBitArithmetic §3.5 for the pairwise form on a circuit, of which 7.2 is the form over codes with repeated input bits, a statement special to this roadmap). The overlap report lists no pull request that changes this roadmap, no dropped id and no second copy. On the board, the package of NoPatchRuleByDiagonalizationPartII states grids as panels as its 5.2 and the area identities in its 1.1 (see the last section).

Overlap check: read NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, NEXPNotSubsetPPoly, AlgebraicCircuitsAndValiantsClasses; shared objects and owners: derivability, presentations, emissions, port maps, panels, local rules, slabs, scales — NoPatchRuleByDiagonalization (after ArithmeticTensorPricesPartII §8.1), cited; circuits, gate equations and their pairwise form, two's complement, the adder — BooleanCircuitsAndBitArithmetic, cited; fast soups — ArithmeticTensorPricesPartII, cited; nothing shared with the other three.

**Downstream use**, taken from the filed "Why it matters" and the README's Downstream consumers.

- Downstream use: the slab theorem (6.4), 6 clauses: a presentation c of α fast at (w, k) → NoPatchRuleByDiagonalization §1.4, `Presentation.Fast`; every bit of λ of cost k from the code bits → §1.4, `Derivable`, `Presentation.bitSet`; γ of cost k with |γ| ≤ 1 → §1.4, `IntDerivable`, hypothesis; a slab with b terminals → NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4, `Slab`; within size (b + k + 6)⁴ and width w + 10 → §3.4, `Slab.Within`, 6.2–6.4; value Σ_(λ(a) = x) γ(a) → §3.4, `Slab.value`, Mathlib `finsum`.
- Downstream use: permissions at short addresses (7.3), 5 clauses: R of cost k from the code bits → NoPatchRuleByDiagonalization §1.4; q ≥ r and k ≥ 1 → hypotheses; n ≥ ⌈log₂((len c + k)²)⌉ + 2q → `Nat.clog`, an embedding of the positions; the words Q_i → 7.3 `Presentation.request`, 7.4 padding; P and H with the equivalence → 7.2, 7.3 `Presentation.exists_permissions`.
- Downstream use: the order of monomials (8.1), 4 clauses: grades and values → 8.1 `Grade`, `Grade.value`; the tower h < T, T^h ≤ B, B^h ≤ N → 8.1(a); the five alternatives → `Grade.Precedes`; a scale with h = 10^5000 → NoPatchRuleByDiagonalization §1.3, `Scale`, 8.1(b).

All three are in `Suggested.lean` and elaborate there, so the file itself is the probe; it needed no hypothesis the README lacks.

**Summary and end goal.** The first two sentences of the Summary name the end goals and the chain as the filed text gives them (the planned DivisorClassesOnSurfacesOverFiniteFields; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness; through NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula). The four headline bullets agree with 5.2, 6.4, 7.2–7.3 and 8.1, hypotheses included.

**Organisation.** Layers 1–4 are forced in this order by their needs (1 → 2 → 3 → 4), 5 needs 1, 6 needs 5 and 6.5, 7 needs 1 and 2, 8 needs nothing; no layer is named after a file of the library, and the layers do not map one to one onto its files (Layers 1 and 2 share DSL.lean and DSLLogic.lean, Layers 5 and 6 split DSLRealize.lean, Layer 6 draws on three files).

**Process residue and policy.** No pull-request number, date, job id or machine path in the README, the Lean file, `metadata.toml`, `sources.toml` or `additions.json`. `metadata.toml` has `topic = "math.CO"` and `core = true`, as NoPatchRuleByDiagonalization and its Part II have.

Source independence: 14 passages compared with 1 source (the docstrings of D/DSL.lean, DSLLogic.lean, DSLRealize.lean, DSLGrid.lean, DSLLift.lean, SoupFast.lean, BoundCore.lean, Bound.lean against 1.6, 1.7, 1.8(b), 1.8(c), 2.4(a), 5.3, the opening of Layer 6, 6.3, 7.1, the opening of Layer 7, 7.2, Layer 4's load, 8.1, the Remark of 8.2), none shared: the longest common run is six words, in the Remark of 8.2 against the module docstring of D/Bound.lean (OAI26lib, Bound.lean line 17), a phrase the mathematics forces; largest share OAI26lib, all of the README's source locators; contents compared with the file list of its folder Tensor/Diagonal: independent.

Research link: the calculus, the slab theorem and pairwise lifting are steps of the diagonal argument of OpenAI's 2026 formal library, which refutes the patch rule and feeds its statements on divisor classes of surfaces over finite fields and on Ш and ranks over function fields; it rests on the README's Summary and on the library's files as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, commit 25d68c0, read from the repository, unrefereed), carries every headline; this meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (combinatorics of Boolean circuits, port maps and partition functions).

Filed text: 8 numbered sections and the scope, status, ownership, conventions, motivation and sources paragraphs compared; departures: R01. Carried otherwise: §§1–8 with every cost, hypothesis and Check as filed; the addition to BooleanCircuitsAndBitArithmetic §3 as a citation of its §3.5, which states it with n + s ≥ 1 and q ≥ r as filed; "a panel by Part II §7" as 6.5 of this roadmap, moved down because Part II is later in the merge order; Part I citations at their present numbers (§2 → §1.3, §3 → §1.4, §4(c) → §2.1, §5 → §3.1, §6(a) → §3.2, §7(e) → §3.4, §8 → §3.5, §10(b) → §4.1); statuses as "Proved in OAI26lib at …" with "Route detail: in full". Added beyond the filed text and checked true at the library: 1.1(a), the last clause of 1.5(b), the c∘f clause of 2.3, the last bullet of 3.1, natural-valued sums and products in 3.3, the extra load facts of 4.6, the variant of 5.3, 6.5(a), the converse in the padding of 7.4 (`Codec.Easy.of_patch`), 8.1(a) and 8.2.

## Not verifiable

- The exhaustive runs behind the Checks of 5.3 and 6.2 (2^12 row assignments) and the random numberings of 7.3 were not rerun as programs; I verified them by the argument recorded in the table (forced rows; injectivity of the address digits), which gives the same counts.
- The claim of the Remark of 8.2 that the library's budget inequalities of Parts V, IX and X are proved by the procedure of D/Bound.lean was checked against that file's own description only; the files of those parts were not opened.
- Ownership against the packages on the board was read for NoPatchRuleByDiagonalizationPartII only.

Automatic checks set aside as false positives: the seven Lean names reported as occurring nowhere in the pinned libraries (for example `Presentation.exists_permissions`, `Grade.scaleValue`) are declarations of this roadmap's own `Suggested.lean`, where each is declared; the same-name hit for `LocalRule.Small` is Mathlib's unrelated `Small`.

## Source issues

- none

## For the human reviewers

- Ownership: this README's 6.5 states grids as panels and says Part II "is to cite it"; the board package of NoPatchRuleByDiagonalizationPartII states the same as its 5.2 (and the area identities in its 1.1) and lists this roadmap as a consumer. The merge order has Part IV first.
- Licence: `Suggested.lean` declares `EquationSystem` (fields `arg`, `op`, `out`, with `Ref` and `read`), `AgreesPairwise`, `Presentation.row` and `wedge` with the bodies of `WirePlan`, `JointPairs`, `view` and `wedge` of openai/math (D/DSLRealize.lean, DSLLift.lean, Disk.lean); the filed text reports Apache-2.0.
- Licence: `sources.toml` records the repository's raw file under `licence_class = "author-page"`; the host is the publisher's GitHub repository, not a personal page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e9898309e5e3a5e1cbc9791d0eef51de77fa259d", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
