<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42655#issuecomment-7954105528 -->
Red team round 2 pass a (claude) of ee9eeb7

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (OAI26lib: the module and declaration docstrings of DSL, DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLRealize, DSLGrid, DSLLift, BoundCore, Bound and Scale against the openings of Layers 1, 3, 4, 5, 6, 7, and 1.6, 4.5, 6.3, 7.2, 8.1, 8.2), 1 following the source with words exchanged and 1 weaker instance (S01), the others not shared; largest share OAI26lib, 36 of 36 locator lines; contents compared with OAI26lib (a set of files, no table of contents): independent, the layers cut across the files (DSL.lean feeds Layers 1–3, DSLRealize.lean Layers 5 and 6, DSLLift.lean Layer 7 beginning with what is 7.4 here), and the order within layers is the one the needs lines force.

**Research link:** It supplies the cost calculus, the slab theorem and pairwise lifting to the diagonal argument of NoPatchRuleByDiagonalization (OpenAI formal library, 2026), whose planned consumers state, given named inputs, the Tate conjecture for divisors on surfaces over finite fields and finiteness of Ш over function fields; rests on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed; read from the file headers), which carries 5.2, 6.4, 7.2, 7.3, 8.1(b). Field: mathematics (Boolean circuits). Source author differs from the pull request's. Lowest rung: Mathlib alone.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The opening sentence of Layer 5 is the header comment of D/DSLRealize.lean with three words exchanged

   The roadmap is published under the project's licence, and this sentence is the source's expression. It is the one library file the earlier comparison did not reach: the repair report lists the headers it compared (DSL, DSLLogic, DSLArithmetic, DSLGrid, DSLLift, BoundCore, Scale) and DSLRealize is not among them, and one round-1 pass could not open the file.

   How I know. Layer 5 opens (README line 505): "A derivation becomes a finite family of local equations with exactly one solution at each input." The module docstring of D/DSLRealize.lean (OAI26lib DSLRealize.lean lines 996–1000 of its extraction) has the same clause in the same order: a derivation, as a finite family of local constraints, with unique solution, at each input. The README exchanges "expose … as" for "becomes", "constraints" for "equations" and "unique" for "exactly one", and drops a parenthesis and one adjective. The longest runs of consecutive words shared are 4 ("a finite family of") and 3 ("solution at each"); the sentence has 17 words, so it is not a statement the mathematics writes in one way. The filed text has the thought in other words ("a derivation is a system of equations with exactly one solution", board issue 40748, Scope).

   A weaker instance of the same kind, in the same file: the second header comment there (OAI26lib DSLRealize.lean lines 1306–1312) runs "each row carries one bit … each column, a word … tests at every intersection", and the opening of Layer 6 (line 554) and the Comparison of 6.1 (line 566) run "rows carry bits, columns carry words, and each condition involves one row and one column". Most of this is the definition 6.1 said aloud, so I would not have raised it alone; it is worth changing in the same edit.

   Smallest repair: write the Layer 5 sentence from 5.1 and 5.2 instead of from the header. For instance: "The k steps of a derivation are read as k equations in k unknowns, one for each step, and at every input the run of the derivation is their only solution. The unknowns may refer to one another in any way; uniqueness is part of the definition." For Layer 6, for instance: "A fast weighted enumeration is laid on a grid: a row assignment gives each row a bit, a column assignment gives each column a word of W, and the sets C_ij constrain one row and one column at a time." No statement changes.

**Summary.** One finding (S01, P2), one small correction and two format notes. All eight remarks of round 1 are repaired at this head, and no repair introduced an error. No stated result, cost, Check or Lean statement was found false: every instance recomputed in this pass agrees (table below). The finding is about wording: the opening sentence of Layer 5 follows a header comment of the one library file that neither round-1 pass nor the repair's pattern check compared.

## Round 1: each remark against this head

| round-1 remark | state | witness at this head |
|---|---|---|
| 1a/F01 and 1b/F01 (P2): 6.5 restated grids as panels, owned by NoPatchRuleByDiagonalizationPartII | repaired | 6.5 is gone (no heading, no mention of the id). 6.3 reads "take the grid G(n, m) of NoPatchRuleByDiagonalizationPartII §5.2 … a panel with b terminals by that section", with `*Needs:* 6.1; NoPatchRuleByDiagonalizationPartII §5.2; NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4; Mathlib …`. Scope and the new contract `### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII` cite §5.2; `additions.json` is `{"additions": []}`; DiskBasic.lean is out of References and `sources.toml`. Read against that roadmap's §5.2 at 43e69c7: same grid, ports, terminals, and the three conclusions the contract quotes. |
| 1a/F02 (P2): two passages followed header comments of the library | repaired | Layer 3 now opens "Sums, differences and products are exact modulo 2^n, so the rules of 3.2 compute on z\|n and ask nothing about the size of the integers involved; a bound enters only where all the digits of a result are recovered from its lowest n + 2 (3.1), as in 3.3." The Remark of 8.2 states two sufficient conditions from 8.1. Both set beside the headers of D/DSLArithmetic.lean and D/Bound.lean again: neither follows them. Both are true (rows below). |
| 1a/C01: reason given for \|γ\| ≤ 1 in 6.4 | repaired | "The construction reads γ(a) as the weight s(κ_a(0)) of one state … without a bound on γ the statement fails: … M = 2^((w+10)·1296) + 1". Recomputed: the instance satisfies every other hypothesis and no slab of that size has value M. |
| 1a/C02: gates not fixed in the computed realisation | repaired | 6.2, first Check: "the test ¬(d₀ ∧ d₁), the digit γ_1 = d₀ ∧ ¬d₁ and λ = d₁ ∧ ¬d₀". Values on 00, 10, 01, 11 recomputed. |
| 1a/N01: Check of 5.3 used the example of 6.2 | repaired | The Check stands under 6.2 as "The condition on ∗"; 5.3 has none. |
| 1a/N02: lettered shorthand | repaired | Conventions, Numbering: "A section is cited by the id of its heading (1.3, 6.4, 8.2), and no heading carries a letter." |
| 1b/N01: form of `PortMap.IsPanel` | repaired | `G.Connected ∧ (∀ i, ∃! v, terminal v = some i) ∧ (∀ v, terminal v ≠ none → G.partner (v, 0) = (v, 0)) ∧ ∀ r …`, token for token the form of NoPatchRuleByDiagonalizationPartII's `Suggested.lean` at 43e69c7. |

New text of the repair, checked for errors of its own: the Check "The order of the terminals" of 6.3 (recomputed by hand, below), the two rewritten passages, the contract for §5.2, the sentence of the Summary on NoPatchRuleByDiagonalizationPartII. None found.

## C01 — The route of 3.2 cites "the two's-complement subtraction" of BooleanCircuitsAndBitArithmetic §5.5, which states no subtraction

A reader who opens that section for x − y = x + (−y − 1) + 1 finds three bullets: negation modulo 2^w, the signed comparison, and addition modulo 2^w. Subtraction by complement and addition is named there only inside the parenthesis that describes its textbook source (`TauCetiRoadmap/BooleanCircuitsAndBitArithmetic/README.md` at 9cb6560, §5.5); the subtraction that roadmap states is §5.2, with a borrow. The citation is a comparison, not a need, and the cost 3n is derived in 3.2 itself, so nothing rests on it. Would read correctly as "the complement-and-add route behind the negation and the addition of BooleanCircuitsAndBitArithmetic §5.5".

## N01 — Line 40 of `Suggested.lean` (the last line of the module docstring) has 149 characters; break it after "the Checks."

## N02 — 5.1 and 6.1 carry "Proved in OAI26lib at …" although each is a definition and the Conventions say that the phrase means "the statement of the section is proved there"; "Defined in OAI26lib at …" would say what is meant (7.1 has one property and can keep the phrase).

## The pass: statements, instances and values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Fast`, `PortMap`, `Connected`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `LocalRule`, `LocalRule.Small`, `Scale`, `Scale.B` | bodies set beside NoPatchRuleByDiagonalization's `Suggested.lean` at 665c444; `IsPanel` beside NoPatchRuleByDiagonalizationPartII's at 43e69c7 | identical bodies; `Scale.N` is `2 ^ B(10⁶)` here and `2 ^ L` with `L = B(10⁶)` there, the same number | same objects | none |
| 1.1 Checks | {0,1}², width 0 on {0,1}⁵ | cost 0: x, y, 0, 1; parity of 5 needs 2 steps (one reads ≤ 4 coordinates) | hold | none |
| 1.3–1.8 costs | each recursion redone | ∀ over I: #I·(k + 1); cover: #I·((k + l + 1) + 1); g = g′: len c·((k + l + 1) + 1); lookup: #I·(len c·(k + 2) + l + 2) | hold | none |
| 1.5 Check | 8 coordinates, width 0 | 2·1 + 1 = 3; two steps read ≤ 4 + 3 = 7 coordinates | holds | none |
| 2.2 | option, sum, family, short | option: k + 2·len c + 1 ≤ 3k + 1; sum: (3k + 1) + (3l + 1) + 1, then + 1 + 1 = 3(k + l) + 5; lengths 1 + len c ≤ 3k + 1 and 2 + len c + len d ≤ 3(k + l) + 5 | hold | none |
| 3.2, 3.3 | n = 0; x = 1, y = −1 | Σ_(j≤n) 3j = 0, 3, 9, 18, 30 ≤ 3n²; 2 reads −2 on two digits, +2 on three; \|x\| at 2k + 1 + (n + 2)(k + 3); max(x − y, 0) at 2(n + 2)(k + l + 3) + 1 | hold | none |
| 3.4 signed test | n = 0, …, 5, all words | accepted: 3, 5, 9, 17, 33, 65, each equal to the set of codes; cost (3(n + 5) + 1) + 4(n + 5) + 1 = 7n + 37 | holds | none |
| 4.3 option rule | ⊥ with C nonempty | lifted destination bits need a selector on the flag: k + 0 + 0 + 1 = k + 1 | holds | none |
| 4.5 | E(1,1,0), E(1,1,1), zero test | 28, 32, 137; formulas equal `evalCost`, `zeroCost` of D/SoupCalculus.lean | hold | none |
| 5.2 `EquationSystem.exists_of_derivable` | X empty; J infinite; derivation shorter than k; step with no argument; E in A, constant, or a step | padding unknowns t_j = 0; outputs read an input, a constant or an unknown; acyclic, so one solution at every u, also off the image of x | true as typed; binder for binder the library's `Makes.realize_from` | none |
| 5.3, 6.1, 6.2 against D/DSLRealize.lean (not read in round 1 by one pass) | statements of `Codec.Fast.realize`, `realize_easy`, `RealizationLoom`, `Codec.Fast.loom`, `card_word`, `score` | k + l ≤ m; k + len d·l ≤ m; rows 2 + len c + m + 1; words ≤ 2^(max(4, w) + 5); k + (2 + b)k ≤ m + 1; score −1 if γ_1, else γ_0 | agree | none |
| 6.2 Checks | codes 00, 10, 01 and the word 11 | a row assignment fixes every column word, so the consistent ones are the runs at the words with ∗ = 1: three. At 11 without ∗: γ_1 = λ = 0, γ_0 = 1, value at 0 is 1 − 1 + 1 = 1; with gates d₀, d₁: −1 at x = 1 | hold | none |
| 6.3 Check, order of terminals | G(n, 2), b = 3, flows vanishing below row 0 | cells (u₀, −u₀, 0, 0), (u₁, −u₀ − u₁, 0, u₀), (u₂, 0, 0, −u₂): areas 0, wedge(u₀, u₁), 0; area(u₀, u₁, u₂) = wedge(u₀, u₁); reversed list −wedge(u₀, u₁); 1 against −1 at u₀ = (1, 0), u₁ = (0, 1) | holds | none |
| 6.3 smallness | #W ≤ 2^(w′) | states ≤ 2·#W ≤ 2^(w′+1); messages < #W or < 2; agrees with `LoomGrid.small` | holds | none |
| 6.4 `exists_slab` | all b, k ≤ 60, len c ≤ k; k = 0; α empty | m = (3 + b)(k + 1): 0 failures of b ≤ m + 1, (3 + b)k ≤ m + 1, 3 + len c + m ≤ (b + 4)(k + 2) ≤ (b + k + 6)², m + 1 ≤ (b + k + 6)²; max(4, w) + 6 ≤ w + 10; statement equals `Codec.Fast.slab` | true as typed | none |
| 6.4 Check, weights beyond 1 | one point, no bit, b = k = 0 | fast at 0, digits constant; ≤ 2^((w+10)·1296) choices of states, each of weight in {−1, 0, 1}; value ≠ 2^((w+10)·1296) + 1 | holds | none |
| 7.2 `exists_helpers_agreesPairwise_iff` | 4000 random derivations (0–3 code bits, 0–3 steps, fan-in ≤ 2, q = 2), code sets that are proper subsets, absent steps, steps with no argument, constant arguments, output a code bit, a constant or a step | every (x, y): pairwise agreement ⇔ R(x) and H(x) = y; 0 disagreements. Induction redone by hand for each kind of argument and output | true as typed | none |
| 7.3 `exists_permissions` | len c = 3, k = 2, q = 4 | 25 pairs, ⌈log₂ 25⌉ = 5, 13 bits; i < (len c + k)² ≤ 2^⌈log₂⌉, so the digits fix i; statement equals `JointPairs.realize` with `width ≤ n` read as the embedding | true as typed | none |
| 7.4 | f(a) = 2a | (len c·q′ + k + s + 1) + len d·(p + 2) + 1; 1·0 + 1 + 2·2 + 2 = 7 | holds | none |
| 8.1(a) `Grade.value_lt_value` | five cases by hand; (h, T) = (1, 2), (2, 3), (3, 4) with B = T^h, N = B^h; h = 0 with T ≤ 3, B ≤ 2, N ≤ 3; two negative controls | 2511, 12768, 48000 pairs satisfy the hypothesis, 0 fail; h = 0: 0 fail; controls 2 = 2 and 9 = 9 | true as typed | none |
| 8.1(b) `Grade.scaleValue_lt_scaleValue` | toy scale h = f = 2, T = 5, N = 2^(B(2)) | 57,600 ordered pairs, 12,768 satisfy the hypothesis, 0 fail | true as typed | none |
| 8.2 and its Remark | (0,0,0,3)²; B(2) < N | 9; (0, 0, 1, 2) precedes (0, 10⁶, 0, 1) below 10^5000 | hold | none |

Elaborated types: I ran no Lean. The worker's record of the 38 elaborated types was compared with the README for the six theorems and for `IsDisk`, `IsPanel`, `totalArea`, `Slab.value`, `request`: `[Fintype V]` is present where needed and no binder is missing.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes (665c444) | yes | derivability, monotonicity, cost 0 of inputs and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes (9cb6560) | yes | derivations over a basis; the Circuits bullet; arities ≥ 1 |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | exact gate counts s_f + s_g and s + s′; the Laws bullet |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | the Pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | \|z\| ≤ 2^n on n + 2 bits; repeating the top bit |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation fast at every k ≥ #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy functions |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | as for 2.1 |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | at most 2n gates over B_r, r ≥ 3, with a carry bit |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions and their monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | zero charge at cost 0 |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots, amounts at most 2^k |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | e(μ), rows of a soup |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes (571f6d5) | yes | fast soups, exponents ≤ 2^k, at most k point charges |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalizationPartII §5.2 | yes (43e69c7) | yes | G(n, m), b ≤ m + 1, terminal j at (0, j): connected, a disk along the first b top stubs, a panel |
| 6.3 | NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4 | yes | yes | panels with b ≥ 0 terminals; local rules, smallness; slabs, value, "within size and width" |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | "within size and width" |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | pairwise form, n + s ≥ 1, q ≥ r; one-bit input columns there, q repeated bits here |
| 8.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |
| 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | the same |

Dependency check, on the package as it stands:

    moved: NoPatchRuleByDiagonalizationPartIV moved in the merge order from #548 to #550, right after its last supplier NoPatchRuleByDiagonalizationPartII; checked as moved (the worker moves it there when it submits)
    depcheck: 80 roadmaps, 295 edges, 0 problem(s)

Sections check, on the package as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against 655598261dc1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED or HELD line. The `moved:` line is the supplier edge to NoPatchRuleByDiagonalizationPartII that the repair of round 1 added.

## Verified sound

- Declarations read: 38 of 38 in `Suggested.lean` (6 theorems; the rest definitions and structures with real bodies). No `sorry` in a definition, no `set_option`, no `lemma`, Mathlib module imports only, a docstring on every declaration. Headline theorems of the README: 5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b); all six are stated, none through a stand-in, and the module docstring says so. No padding: none of the six follows by one tactic or one library lemma, and every definition is used by a statement.
- Targets read: 36 of 36 sections, every line of the README (835 lines).
- Locators verified: 322 of 322 declaration names that the README gives in OAI26lib are declared in the file named, at commit 25d68c0 (11 files; `WirePlan.trace_iff` is a field of the structure, and nine of the names cited for 6.2 are private declarations). The statements behind 4.3 (negation), 4.5, 5.2, 5.3, 6.1, 6.2, 6.3, 6.4, 7.2 and 7.3 were set beside the README: all agree.
- Checks tested: 48 of 48 read; 46 recomputed by machine or by hand in this pass (the table above shows the values for the ones that carry a statement), and 2 verified otherwise (listed under "Not verifiable"). None false, none vacuous.
- Sibling citations checked: 25 needs citations (table above) at the heads named, and the comparison citations of 2.1, 3.3, 3.4 and 7.2 (BooleanCircuitsAndBitArithmetic §§3.3, 5.5, 6.1, 7.2, 7.3); one pointer is loose (C01).
- Library claims at the pins: `Int.testBit` in `Batteries/Data/Int.lean`, `Nat.ofBits` in `Batteries/Data/Nat/Basic.lean`, `Nat.clog` in `Mathlib/Data/Nat/Log.lean`; Tau Ceti has `Combinatorics/ComparatorNetwork` and no Boolean derivation, presentation, port map or slab.
- Ownership: searched the roadmaps on main and the open heads for the slab theorem, grid realisations, pairwise agreement and lifting, helper words, equation systems, the order of monomials, emissions and the declaration names of `Suggested.lean`. No second owner; the hits are other subjects (a smooth slab theorem, grid diagrams of knots, Hensel lifting, equations over free groups). No declaration here has the fully qualified name of a declaration of a roadmap I could read.
- Policy: the pull request changes only this package's folder; no pull-request number, process narrative or machine path in the README or the Lean file; no gap, no "must provide"; `additions.json` is empty.
- Filed text: 8 sections compared; departures: none. The citation of the filed "Part II §7" follows its text to NoPatchRuleByDiagonalizationPartII §5.2, and the addition filed for BooleanCircuitsAndBitArithmetic §3 is cited as its §3.5, which states it with the filed hypotheses. Beyond the filed text: 8.1(a), 8.2, the "if and only if" of padding in 7.4, further Checks, the Lean statements.

Source independence: 12 passages compared with 1 source (OAI26lib: the module and declaration docstrings of DSL, DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLRealize, DSLGrid, DSLLift, BoundCore, Bound and Scale against the openings of Layers 1, 3, 4, 5, 6, 7, and 1.6, 4.5, 6.3, 7.2, 8.1, 8.2), 1 following the source with words exchanged and 1 weaker instance (S01), the others not shared; largest share OAI26lib, 36 of 36 locator lines; contents compared with OAI26lib (a set of files, no table of contents): independent, the layers cut across the files (DSL.lean feeds Layers 1–3, DSLRealize.lean Layers 5 and 6, DSLLift.lean Layer 7 beginning with what is 7.4 here), and the order within layers is the one the needs lines force.

Research link: It supplies the cost calculus, the slab theorem and pairwise lifting to the diagonal argument of NoPatchRuleByDiagonalization (OpenAI formal library, 2026), whose planned consumers state, given named inputs, the Tate conjecture for divisors on surfaces over finite fields and finiteness of Ш over function fields; rests on the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed; read from the file headers), which carries 5.2, 6.4, 7.2, 7.3, 8.1(b). Field: mathematics (Boolean circuits). Source author differs from the pull request's. Lowest rung: Mathlib alone.

## Not verifiable

- `Suggested.lean` was not elaborated in this pass; its types were read from the worker's elaboration record.
- The exhaustive Check of 6.2 (three consistent row assignments among 2^12) was not rerun by machine; it was verified by argument (a row assignment determines every column word, so the consistent ones are the runs at the words whose bit ∗ is 1).
- The three exhaustive cases of the first Check of 7.2 at q = 4 were not rerun as stated; the statement was tested on 4000 random derivations at q = 2 instead.
- What Parts V, IX and X are to apply (Downstream consumers): those parts have no text.
- The proofs of the formal library were not built; only its statements and comments were read.

## Source issues

- none

## For the human reviewers

- **Licence.** In `Suggested.lean`, `EquationSystem` with its fields `arg`, `op`, `out`, and `EquationSystem.Ref`, `read`, `exists_of_derivable` agree in names, binders and statement with `WirePlan`, `Ref`, `read`, `Makes.realize_from` of openai/math, D/DSLRealize.lean (Apache-2.0).
- **Licence.** As reported in round 1: `AgreesPairwise`, `Presentation.row`, `exists_slab` and `Grade.Precedes` agree likewise with `JointPairs`, `view`, `Codec.Fast.slab` and `BoundCore.dom` of the same repository.
- **Licence.** `sources.toml` records the publisher's repository file under the class `author-page`; the source is unrefereed and machine-written, as the README says, and is the roadmap's only source.
- **A statement wider than its source.** 8.1(a), the order of monomials in a tower, generalises the library's `BoundCore.lt_of_dom`, stated there at a scale only; its proof is the route written in 8.1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ee9eeb7c30aa044e6ffef3e0d244e629afc90464", "job": "RT-NoPatchRuleByDiagonalizationPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
