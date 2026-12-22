<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42199#issuecomment-7934877145 -->
Review (claude) of 45e6cc4

Verdict: needs_changes

**Source independence:** 9 passages compared with 1 source (OAI26lib docstrings and statements against 1.6, 1.8, 2.3, 3.3, 4.3, 6.4, 7.1, 8.1, 8.2), none shared. Largest share OAI26lib, all locators. Contents compared with the file layout of OAI26lib D/: independent. Layers 1–2 split DSL.lean and DSLLogic.lean by subject, Layer 6 draws on DSLRealize, DSLGrid and DiskBasic, and Layers 1→2→3 and 5→6 are forced by the Needs lines.

**Research link:** none found in refereed literature. The headline targets are the calculus that the formal library openai/math (2026) uses for its diagonal argument against the patch rule, which serves the function-field Tate and BSD statements named in the Summary (README Summary and OAI26lib).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments …"): every headline and central notion here is carried by the OpenAI mathematics collection (openai/math, Diagonal folder), which meets published and personal mathematics and fit. Field: mathematics (Boolean circuits, combinatorics of port maps, integer inequalities). Author CBirkbeck matches no source author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of NoPatchRuleByDiagonalization on the Needs lines and in the Dependencies paragraphs carry no section sign, and each cited id is also an id of this roadmap

   Once NoPatchRuleByDiagonalization reaches the tree, the content repository's tools read an id without a sign after a bare roadmap name as possibly this roadmap's own. They drop it when this roadmap has a section of that number. Here every cited id has a namesake in this roadmap: 1.3, 1.4, 2.1, 3.1, 3.2 and 3.4. The supplier edges would disappear, and false internal edges would replace them. For example, 1.1 would "need" 1.4, which needs 1.3, which needs 1.1: a cycle among the sections of Layer 1. Likewise 6.5 would need this roadmap's 2.1, and 8.1 its 1.3. The section check passes today only because the base is not yet on main or in an open pull request, so nothing shows the defect now.

   The form occurs on the *Needs:* lines of 1.1 (line 41), 1.5 (106), 2.1 (196), 2.2 (221), 2.3 (241), 2.4 (254), 4.1 (399), 4.2 (420), 4.4 (452), 4.6 (484), 5.3 (537), 6.3 (595), 6.4 (610), 6.5 (632), 8.1 (745) and 8.2 (767). It also occurs in the Dependencies paragraphs of Layers 1, 2, 4, 5, 6 and 8 (lines 172, 268, 498, 551, 647 and 783). The prose elsewhere already writes the sign (Conventions; 2.1; Scope and ownership).

   The smallest repair is to add the sign on those lines:
   - `NoPatchRuleByDiagonalization §1.4`, `§1.3`, `§2.1` and `§3.4`;
   - on 4.6, `NoPatchRuleByDiagonalization §§1.4 and 3.1`;
   - on 6.3 and in the Layer 6 Dependencies, `NoPatchRuleByDiagonalization §§3.2 and 3.4`.

   The BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII citations already have the right form.

2. **F02** (P2) The comparison in 3.4 says the signed test is the validity test of BooleanCircuitsAndBitArithmetic's two's-complement encoding on n + 2 bits, but that test accepts every word

   A reader who follows the comparison to BooleanCircuitsAndBitArithmetic expects the two tests to agree, and they do not. BooleanCircuitsAndBitArithmetic §7.2 (third bullet, at its head) encodes [−2^(w−1), 2^(w−1)) on w bits. It says that this encoding uses every word, so its validity test is the constant 1. On w = n + 2 bits, the test of 3.4 accepts only the 2^(n+1) + 1 codes of |z| ≤ 2^n. I recomputed the counts 3, 5, 9, 17, 33, 65 for n ≤ 5. At n = 0 it rejects the word 01 (z = −2), as the Check of 3.4 itself says, while BooleanCircuitsAndBitArithmetic's test accepts it.

   The comparison in 2.1 (line 200) has the same imprecision in a milder form. "The last presentation is the two's-complement encoding of BooleanCircuitsAndBitArithmetic §7.2 with §4.2": it is that encoding restricted to {z : |z| ≤ 2^n}, a proper subset of its domain.

   The filed text makes the same comparison. It is commentary, not a filed statement, and the sentence is false whichever text carries it. The smallest repair to the sentence at line 352 is: "The test for {0, …, m − 1} is the validity test of the numeral encoding of BooleanCircuitsAndBitArithmetic §7.2. The signed test is the indicator of the two's-complement words of n + 2 bits (BooleanCircuitsAndBitArithmetic §4.2) whose value has absolute value at most 2^n. BooleanCircuitsAndBitArithmetic states no test for this subset: its two's-complement encoding uses every word." In 2.1, "is the two's-complement encoding … restricted to {|z| ≤ 2^n}".

**Summary.** The mathematics of the design holds up. Every cost I recomputed matches the formal library at its declaration, the computed Checks I re-ran come out as stated, and the filed text is carried section by section with no departure. Two findings block acceptance, both P2. First, every citation of NoPatchRuleByDiagonalization on the `*Needs:*` lines and in the Dependencies paragraphs is written without a section sign (`NoPatchRuleByDiagonalization 1.4`). Every id cited this way is also a section number of this roadmap, so once the base reaches main the tools would read these supplier edges as internal ones, and one of them closes a cycle. Second, the comparison in 3.4, and less sharply the one in 2.1, says that the signed test is the validity test of the two's-complement encoding of BooleanCircuitsAndBitArithmetic §7.2. That test is the constant 1. There is one small correction, no format notes, and three questions for the author.

## C01 — The first three bullets of 2.3 hold by unfolding the definitions

For the identity, the presentation c∘f, and products and families, the library proves these by definition: `Codec.easy_restrict_iff`, `easy_equiv_iff` and `easy_subtype_iff` are each `Iff.rfl` (OAI26lib, D/DSLLogic.lean, lines 490–497 of the worker's extraction). As targets they ask an implementer for almost nothing. Please keep them, but say in one clause that they are the unfolded definitions and that the content of 2.3 lies in the option and sum bullets. When the package writes `Suggested.lean`, they are not headline statements.

## Questions for the author

- 6.5 says that "this part comes before" NoPatchRuleByDiagonalizationPartII and that "that part cites it". PartII is a board package with a filed target but no design. Neither part is in the merge order. PartII's filed seventh section states the grid theorem, and its first section states the identities of the area form that 6.5(a) restates. Can you confirm that PartII's design will cite 6.5 rather than state both? As long as both filings stand, the grid theorem and the area identities have two prospective owners. Ownership was recorded on the board as this roadmap's, and I do not reopen that decision.
- NoPatchRuleByDiagonalization §1.4 says that Part IV writes "composition of derivations, arithmetic and comparison of amounts, sorting". This design, rightly, has no sorting (Scope: Part V). Would you propose the one-word correction to the base, so the two texts agree?
- The library file D/DSLRealize.lean could not be read (below). Would you confirm that `Makes.realize` and `Codec.Fast.loom` carry exactly the hypotheses of 5.2 and 6.2: k + l ≤ m in 5.3, and b ≤ m + 1 and k + (2 + b)·k ≤ m + 1 in 6.2?

## Adversarial pass

Each row gives the instance tried and the values computed on each side. The table covers the sampled sections, the headline theorems and the sections the remarks touch.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 width, Check | w = 0, r = 4; parity of 4 and of 5 coordinates | parity₄ costs 1; parity₅: 1 step reads ≤ 4 inputs, so ≥ 2, and 2 suffice | holds | none |
| 1.2 finite union | I = ∅; #I = 3, k = 2 | cost 0 (library `Makes.iUnion`: `Nat.card I * k`); 6 | holds | none |
| 1.3(i) needs #I ≤ r | 5 coordinates at w = 0 | rule would give 5·0 + 1 = 1; true cost 2 | Check is a true negative control | none |
| 1.5(a) factor len c | {0,1}⁸, w = 0, g = (parity of 4, parity of 4), b = parity | rule 2·1 + 1 = 3; 2 steps see ≤ 4 + 3 = 7 inputs, so not 2 | holds | none |
| 1.6 promises | `Makes.extend` hypothesis S ⊆ T.pull f, conclusion D ⊆ E.pull f | matches "every bit of A is a′∘f", "every bit of E is e′∘f" | holds | none |
| 1.6 Check | {0,1,2} by 2 digits, constant 1 | lift accepts 11 (value 3, no code) | holds | none |
| 1.7(a)/(b) | `Bit.by_cases` k + l + m + 1; `Bit.cover` `Nat.card I * (k + l + 2)`; I = ∅ ⇒ Σ = ∅ | equal to README | holds | none |
| 1.8(a)–(c) | `Easy.eq` len·(k + l + 2); `eq_const` len·(k + 2); `Easy.gate` needs len ≤ max 4 w, cost len·k + 1; `Bit.lookup` #I·(len·(k + 2) + l + 2) | equal to README; len c = 5 > r: parity costs 2 ≠ 1 | holds | none |
| 2.1 signed codes | n = 0: 0, 1, −1 | 00, 10, 11, injective | holds | none |
| 2.2 option, sum | option 0 + k + 2·len c + 1 ≤ 3k + 1; sum (3k + 1) + (3l + 1) + 1 + 1 + 1 = 3(k + l) + 5 (`Fast.sum`, D/DSLLogic) | k = l = 0 gives 5 | holds | none |
| 2.3 easy maps | `easy_restrict_iff`, `easy_equiv_iff`, `easy_subtype_iff` are `Iff.rfl`; `Easy.some`, `of_some`, `inl`, `getLeft` cost-preserving | true by unfolding | holds | C01 |
| 3.1 n + 2 digits | n = 0, z = ±1 | z₀ = 1 both; z₁ = 0, 1 | holds | none |
| 3.2 3n² | Σ_(j≤n) 3j vs 3n², n = 0…4 | 0, 3, 9, 18, 30 vs 0, 3, 12, 27, 48 | holds | none |
| 3.3 bounded costs | library D/DSLArithmetic `Digits.add/sub/mul/neg/lt/le/eq/sum/prod/prod_sign`, `Digits.toNat` (2k + 1), `natAbs` (2k + 1 + (n + 2)(k + 3)), `NDigits.sub` (2(n + 2)(k + l + 3) + 1) | each equal to README | holds | none |
| 3.3 Check | n = 0, x = 1, y = −1 | x − y = 2; 2 digits 01 read −2; 3 digits 010, sign 0 | holds | none |
| 3.4 signed test | n ≤ 5, words of n + 2 bits | passing: 3, 5, 9, 17, 33, 65 = 2^(n+1) + 1; cost 3(n + 5) + 1 + 4(n + 5) + 1 = 7n + 37 = `fast_signed` | holds | none |
| 3.4 comparison | BCBA §7.2 two's-complement test on n + 2 = 2 bits | BCBA: constant 1, accepts 01; 3.4: rejects 01 | false sentence | R02 |
| 3.5 orders | `Easy.order_lt` (len + 3)(k + l + 3); `Fast.range_embedFin` (⌈log₂ m⌉ + 3)·3 + k + 1; {0,1}², ν(10) = 1, ν(01) = 2 | equal | holds | none |
| 4.3 case analysis, negation | `Emits.by_cases`/`ite` k + l + m + 1; `neg` (k + 2)(k + 3), at k = 0: 6; option and sum rules k + 1, k + l + 1 | equal | holds | none |
| 4.4 bound | k = 0…3: k·2^k vs 2^(2k) | 0, 2, 8, 24 vs 1, 4, 16, 64; k = 2 attains 8 | holds | none |
| 4.5 reading costs | E(1,1,0), E(1,1,1), zero test | 4·(3 + 4) = 28; 4·(4 + 4) = 32; 4·34 + 1 = 137 | holds | none |
| 6.4 slab theorem (headline) | `Codec.Fast.slab`: Small((b + k + 6)^4)(w + 10), value Σᶠ_(lab a = x) wt a, `|wt| ≤ 1`; m = (3 + b)(k + 1): 3 + k + m = bk + b + 4k + 6 ≤ (b + 4)(k + 2) = bk + 2b + 4k + 8; r + 6 ≤ w + 10 | equal | holds | none |
| 6.4 Check, weight 2 | α × {0,1} by one bit, fast at 1, b = 0, γ ≡ 1 | value 2 | holds | none |
| 6.3 weight at one vertex | γ(a) = −1, (n + 1)(m + 1) even | product would be (−1)^even = 1 | holds | none |
| 6.5 grids are panels | exact rational linear algebra, all n, m ≤ 2, b ≤ m + 1, in order and reversed | identity holds in order for all 27 cases; reversed fails exactly at m = 2, b = 3 | holds, matches Check | none |
| 6.5 cell gluing | closed cell (u, r, d, l), ΣX = r | area(u,r,d,l) + area(X) = area(u,X,d) = area X + w(u,r) + w(u,d) + w(r,d) (expanded) | holds | none |
| 7.1 pairwise agreement | `JointPairs`: ∀ i j ∃ t, R t ∧ agree at i, j; parity on {0,1}³ and row 000 | witnesses 001, 010, 100 | holds | none |
| 7.2 headline counts | {0,1}³ with k = 2, q = 4; {0,1}² with k = 3 | 8·2⁸ = 2048; 4·2¹² = 16384 | counts hold | none |
| 7.2 K ≠ ∅, rows over codes | one point, k = 0; {0,1}³∖{000}, word 000 | vacuous agreement; every pair has a code with 1 elsewhere | holds | none |
| 7.3 length | len c = 3, k = 2, q = 4 | 25 pairs, ⌈log₂ 25⌉ = 5, n ≥ 13 | holds | none |
| 7.4 Check | f(a) = 2a, p = q′ = 0, k = 1 | 0 + 1 + 4 + 2 = 7 ≥ true cost 1 | holds | none |
| 8.1(a) (headline) | toy scale h = 2, T = 5, B = 32, N = 2^1024; towers (h,T) = (1,2), (2,3), (3,4) | 57,600 pairs, 12,768 satisfy the hypothesis, 0 violations; towers 2511, 12768, 48000 pairs, 0 violations | holds | none |
| 8.1 negative controls | h = 2, T = 3, B = 2, N = 4; h = 2, T = 3, B = 9, N = 81 | both sides 2; both sides 9 | true negatives | none |
| 8.1(b) at a scale | `BoundCore.dom`/`lt_of_dom` with `horizon`; T^h ≤ T^f < 2^T; B(h) ≤ B(f) < N | as README | holds | none |
| 8.2 grade arithmetic | `G.mul`, `G.pow`, `v_add`, `L_B` (B(i) = 2^(v(0,0,1,i))), `L_N`; g^0 = (0,0,0,1) | v = 1 = v(g)^0 | holds | none |
| 5.2 derivations are equations (headline) | route against BCBA §3.1 (unique solution of gate equations) | an earlier-only reference gives a unique run | holds by the route; library file not read | see Not verifiable |
| Conventions, digits | −6, 5 | 0,1,0,1,1,1… and 1,0,1,0,0,0… | holds | none |

## Verified sound

- Gates. The dependency check printed: `candidate: NoPatchRuleByDiagonalizationPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)` and `depcheck: 73 roadmaps, 264 edges, 0 problem(s)`. The section check printed: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 65baa15); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against 230c8bd5cada`. Neither check can see R01 while the base is absent from the tree.
- Source sample (OAI26lib at commit 25d68c0). I opened the following and found each locator correct, with each stated cost equal to the declaration's:
  - D/DSL.lean (`Makes.trans`, `Makes.union`, `Codec.Easy.id`);
  - D/DSLLogic.lean (`Makes.iUnion`, `Codec.Easy.make`, `Makes.extend`, `Bit/Test/Digits/Codec.Easy.by_cases` and `cover`, `Easy.eq`, `eq_const`, `gate`, `Bit/Test/Digits/Codec.Easy.lookup`, the easy-map lemmas of 2.3);
  - D/DSLArithmetic.lean (3.3, 3.4 `fast_signed`, 3.5);
  - D/SoupCalculus.lean (4.3);
  - D/DSLGrid.lean (`Codec.Fast.slab`, 6.4);
  - D/DSLLift.lean (`JointPairs`, `JointPairs.of_mem`, 7.1);
  - D/BoundCore.lean (8.2, 8.1(b)).

  Sampled sections verified: 1.2, 1.6, 1.7, 1.8, 2.3, 3.3, 3.5, 4.3, 6.4, 7.1 and 8.2 (11 of 15). The author flagged no locator as unverified.
- Supplier citations resolved, 14 of 14. The base is read in its board package; the two open pull requests at their heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes: derivability, cost 0 of A and constants, monotonicity | sign missing (R01) |
| 1.1, 1.2, 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes: circuit bullet, laws, pullback | |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 | yes | yes: exact gate counts | |
| 2.1, 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes: \|z\| ≤ 2^n on n + 2 bits, sign extension | |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes: 2n gates over B_r, r ≥ 3 | |
| 4.6 | NoPatchRuleByDiagonalization §3.1 | yes | yes: soups, e(μ) | sign missing |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes: fast soups, ≤ k point charges, \|e\| ≤ 2^k | |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | |
| 6.3, 6.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes: ≤ 2^w states, messages < 2^w, weights in {−1,0,1} | sign missing |
| 6.3, 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes: slab = panel with rules and state bits, closed partition value | sign missing |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes: flows, area, disk along a list, panels for every b, b = 0 included | sign missing |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes: pairwise form, n + s ≥ 1 | |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes: 10^5000 ≤ f < T, T^f < 2^T, B(i), N | sign missing |
| comparisons | BooleanCircuitsAndBitArithmetic §§3.4, 5.3–5.5, 6.1, 7.1–7.3, Layer 9 | yes | yes, except §7.2 in 3.4 | R02 |

- Library declarations at the pins:
  - `Int.testBit` (Batteries/Data/Int.lean): two's complement;
  - `Nat.ofBits` (Batteries/Data/Nat/Basic.lean): least significant bit first, checked from its body;
  - `Nat.clog` (Mathlib/Data/Nat/Log.lean).

  Tau Ceti has comparator networks and algebraic circuits (`TauCeti/Combinatorics/ComparatorNetwork`, `TauCeti/Computability/AlgebraicCircuit`) and no Boolean derivations, presentations, emissions or slabs, as the README says.
- Duplication audit. Circuits, their composition and gate equations, the pairwise form and the encodings are BooleanCircuitsAndBitArithmetic's and are cited, not restated. Derivability, presentations, emissions and slabs are NoPatchRuleByDiagonalization's. Fast soups are ArithmeticTensorPricesPartII's. The class (GA) of PlanarPricesInPositiveCharacteristic §2.2(f) is a statement this roadmap does not restate. No open pull request drops a cited id, and no other pull request changes this roadmap.
- Overlap check: read BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, NEXPNotSubsetPPoly, RankTestsAndBlockApproximation (scope line) and AlgebraicCircuitsAndValiantsClasses. Owners of the shared objects:
  - circuits and derivations over a basis: BooleanCircuitsAndBitArithmetic, cited;
  - Boolean circuits and P/poly (NEXPNotSubsetPPoly): a separate generic model, not used here;
  - graded arithmetic: PlanarPricesInPositiveCharacteristic §2.2(f) as a class, not restated;
  - fast soups: ArithmeticTensorPricesPartII, cited;
  - grids as panels and the area-append identities: this roadmap (6.5), also filed for the not-yet-designed NoPatchRuleByDiagonalizationPartII (Questions).
- Headline theorems:
  - derivations are equations (5.2);
  - the slab theorem (6.4);
  - pairwise lifting with permissions (7.2, 7.3);
  - the order of monomials (8.1).

  The design has no `Suggested.lean`, which the package stage writes. Elaboration: not available (this lane does not elaborate).
- Downstream use: slab theorem (6.4), 7 clauses: fast presentation → NoPatchRuleByDiagonalization §1.4 and Conventions; bits of λ of cost k → §1.4; γ of cost k → §1.4 digits; |γ| ≤ 1 → hypothesis; slab with b terminals → NoPatchRuleByDiagonalization §§2.1 and 3.4; size and width → §§3.2 and 3.4; value Σ_(λ(a) = x) γ(a) → §3.4 value with 6.3.
- Downstream use: permissions (7.3), 6 clauses: presentation and R of cost k → §1.4; q ≥ r, k ≥ 1 → hypotheses; numbering of pairs and address length → `Nat.clog`, defined in 7.3; Q_i → 7.3 and 7.4 padding; P and H → 7.3; easiness of Q_i → 2.1 and 2.3.
- Downstream use: order of monomials (8.1), 5 clauses: grades and values → 8.1; scale → NoPatchRuleByDiagonalization §1.3; h = 10^5000 → 8.1; the five cases → 8.1(a); at a scale → 8.1(b).
- Filed text: 31 sections compared (§§1(a)–8(b), with each Route, Check and Needs, the scope, statuses, owned-elsewhere and conventions paragraphs); departures: none. Part II §7 is moved down to 6.5 by the supplier-gap rule, with no other owner it could be re-pointed to.
- Source independence: 9 passages compared with 1 source (OAI26lib docstrings and statements against 1.6, 1.8, 2.3, 3.3, 4.3, 6.4, 7.1, 8.1, 8.2), none shared. Largest share OAI26lib, all locators. Contents compared with the file layout of OAI26lib D/: independent. Layers 1–2 split DSL.lean and DSLLogic.lean by subject, Layer 6 draws on DSLRealize, DSLGrid and DiskBasic, and Layers 1→2→3 and 5→6 are forced by the Needs lines.
- Research link: none found in refereed literature. The headline targets are the calculus that the formal library openai/math (2026) uses for its diagonal argument against the patch rule, which serves the function-field Tate and BSD statements named in the Summary (README Summary and OAI26lib).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments …"): every headline and central notion here is carried by the OpenAI mathematics collection (openai/math, Diagonal folder), which meets published and personal mathematics and fit. Field: mathematics (Boolean circuits, combinatorics of port maps, integer inequalities). Author CBirkbeck matches no source author.

## Not verifiable

- OAI26lib D/DSLRealize.lean (locators of 5.1, 5.2, 5.3, 6.1, 6.2). The sources service fetched the publisher's raw file at commit 25d68c0 but rejected it as "an unrecognised file, not a document", so the sampled sections 5.1, 5.2, 6.1 and 6.2 were checked against their routes and the downstream declarations (`Codec.Fast.slab` uses them) only, not at their own declarations.
- The computed Checks of 5.3 and 6.2 (the three consistent row assignments of the {0, 1, 2} realisation) and the full exhaustive run of 7.2 were not recomputed. I checked their counts and a hand case.

Automatic checks set aside as false positives: the citation lead "NoPatchRuleByDiagonalization §1.4: no roadmap … on main or in an open pull request". The roadmap is a board package earlier in the merge order, and its §1.4 exists.

## Source issues

- none

## For the human reviewers

- Scope: the sole source is the machine-written, unrefereed formal library openai/math (Apache-2.0, commit 25d68c0), so the roadmap is in scope by maintainers' decision 1 only (sources.toml, entry OAI26lib).
- Ownership: the grid theorem and area identities (6.5) are also filed for NoPatchRuleByDiagonalizationPartII (its filed §§1(a), 7), which has no design yet. The board recorded this roadmap as owner (plan.json, gap `grids-are-panels`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "45e6cc407b24181b95b69573e487491226f3a8b1", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIV", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
