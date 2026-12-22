<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42882#issuecomment-7957104897 -->
Red team round 1 pass b (claude) of 359741a

Verdict: needs_changes

**Source independence:** 9 passages compared with 1 source (the docstrings and statements of PatchCrossing, PatchDecoder, PatchCut, PatchPolygon, PatchUncross and PatchFinish beside 1.1, 2.3, 2.4, 3.2, 4.1, 4.4, 5.3 and two docstrings of the Lean file), none shared beyond formulas; largest share OAI26lib, 15 of 15 locators; contents compared with OAI26lib: independent. The sections follow the import order of the library's files, which the needs lines force (2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3, 4.4 → 5.1 → 5.2, 5.3 → 5.4); the five layers group ten files by subject and split four of them.

**Research link:** The roadmap proves input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), which the OpenAI formal library (2026) uses toward its statements on zeros, rank and Ш of elliptic curves; this rests on the README's Summary and on OAI26lib, PatchSpec and PatchFinish.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and notion is carried by the OpenAI collection (github.com/openai/math, a code repository, unrefereed; files opened at commit 25d68c0), which meets the tests of published and personal mathematics and of importance. Field: mathematics (combinatorics of tensors and planar maps). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The section this package adds to SymbolicMethodAndCombinatorialClasses is numbered 6.5, but that roadmap on main already has a §6.5 on another subject, so the splitting of 3.2(a) is cited at a section that does not state it

   A reader who follows "SymbolicMethodAndCombinatorialClasses §6.5" from 3.2(a) lands on a statement about tableaux and Dyck words, and the supplier would hold two sections with one id once the unit is applied. On main, `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` has Layer 6 with the sections 6.1 to 6.5, the last being "6.5 Two-row tableaux and Dyck words" (the word of rows of a two-row standard tableau and its bijection with Dyck words; declarations `twoRowSteps`, `exists_equiv_twoRowSteps`, `numPeaks_eq_card_top_to_bottom` in that roadmap's `Suggested.lean`); the same README cites it as "6.5" under its downstream consumers and in its Tau Ceti contracts. The package's unit `additions/noncrossing-split.md` opens "### 6.5 A triangle on every pair that crosses no member of a non-crossing set", `additions.json` records the id 6.5, the docstring of `additions/noncrossing-split.lean` begins "6.5 Splitting", and this roadmap's README cites "SymbolicMethodAndCombinatorialClasses §6.5" for the splitting in 3.2(a) (line 262), in the route of 3.2 (line 273), in its Route detail (line 276), in the Dependencies of Layer 3 (line 289), under "Stated by other roadmaps" (line 573) and in the supplier contract (line 633). The next free id of Layer 6 is 6.6: the supplier's README on main mentions no 6.6 anywhere. The smallest repair is to renumber the unit to 6.6 in its heading, in `additions.json` and in the docstring of its declaration, and to write "SymbolicMethodAndCombinatorialClasses §6.6" at the six places above; the unit then stands after the present §6.5 and before the layer's "### Dependencies". The unit's content needs no change (see Verified sound). The other addition is unaffected: Layer 5 of AlmostPeriodicityAndBohrSets ends at 5.5 on main and its README mentions no 5.6.

**Summary.** One finding: the unit added to SymbolicMethodAndCombinatorialClasses carries the id 6.5, which that roadmap already uses on main for another section, so every citation of it points at the wrong statement. Three small corrections and one format note, none blocking. The mathematics of all fifteen sections, the six Lean theorems, both supplier additions and every Check that can be recomputed were recomputed and hold.

## C01 — The needs lines of 3.1 and 3.2 cite a whole layer of the supplier by a title, where one section is used

The needs line of 3.1 (line 241) reads "AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set)" and that of 3.2 (line 269) "SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …)", while the statements, the routes and the Dependencies paragraph of Layer 3 (line 289) cite the sections by number. A reader of the needs line alone is sent to a layer of five sections and must find the one meant by its title. Write the sections there as everywhere else: "AlmostPeriodicityAndBohrSets §5.6" and, after R01, "SymbolicMethodAndCombinatorialClasses §6.6".

## C02 — Four sections use, in a Comparison or a Uses paragraph, a section their needs line does not list

The Comparison of 1.1 (line 55) rests on ArithmeticTensorPricesPartII §8.1 (its input (b) and the first step of its route), the Comparison of 3.1 (line 237) on AlmostPeriodicityAndBohrSets §5.3, the Comparison of 3.2 (line 265) on Tau Ceti `TauCeti.NestedOrDisjoint`, and the Uses paragraph of 5.4 (line 517) on NoPatchRuleByDiagonalization §5.2 and PlanarPricesInPositiveCharacteristic §3.2; none of these is on the needs line of its section or in the layer's Dependencies paragraph, though all are in the supplier contracts with the words "for the comparison only". The filed text has the first two and NoPatchRuleByDiagonalization's failure of the patch rule on the needs lines of its §§1, 5 and 14 (board issue 40782), marked as comparison. All five were opened and state what is used; none creates a cycle (each supplier is earlier in the merge order and none of the cited sections needs this roadmap). List them on the needs lines, marked as used by the Comparison or the Uses paragraph only, as 2.2 already does in its Dependencies sentence for NoPatchRuleByDiagonalizationPartII §§2.3 and 2.6.

## C03 — Two of the six theorems of the Lean file follow from the others in one term

`twoErrorCrossingRule_imp_patchRule` (5.4(d)) is `crossingRule_imp_patchRule` applied to `crossingRule_iff_twoErrorCrossingRule.mpr hCR`: the two statements have the same binders and the same conclusion, and differ only in the hypothesis. `crossingRule_imp_patchRule` (5.4(b)) is `crossingRule_imp_patchRule_darts` with the hypotheses `hL`, `hH` and the stub hypothesis discarded: its conclusion `ExpandsByPieces K (12000 * K + 3) L H w G ρ leg` is literally that of the general form, under more hypotheses. So as acceptance tests they ask an implementer for nothing beyond 1.1(a) and 5.4(c). The repair is to delete 5.4(d) from `Suggested.lean`; the README keeps it as a target, as its route "By 1.1(a) and (b)" already says. For 5.4(b), the statement as filed, the author may prefer to keep it beside the general form and say in its docstring that it is the case of stubs and L, H > 2M; either choice is sound.

## N01 — `CrossingRule` names two different rules in two neighbouring Lean files

In this file `CrossingRule` is the rule with integer errors on labels and `TwoErrorCrossingRule` restates the rule of ArithmeticTensorPrices §5.1 on words; in the Lean file of ArithmeticTensorPricesPartII, `CrossingRule` is the rule of ArithmeticTensorPrices §5.1, encoded on coordinate tensors. The fully qualified names differ, so nothing clashes; a sentence in the docstring of `TwoErrorCrossingRule` saying that ArithmeticTensorPricesPartII states the same rule under the name `CrossingRule` in another encoding would spare a reader the comparison.

## Citations of other roadmaps in the needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | yes, main | yes | P-closeness, real parts for real numbers, sum rule |
| 1.1 | ArithmeticTensorPrices §5.1 | yes, main | yes | square terms, height C, the rule with an integer C, Check D = 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | yes, open head | yes | (a) concatenation, (c) zero vectors |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | yes, open head | yes | port maps, flows on any list of darts, Disk, (a) boundary sums |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | yes, open head | yes | rules, smallness, partition function at distinct stubs, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | yes, open head | yes | (a), (b) |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes, open head | yes | renaming; joins (b), (c) |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.3 | yes, open head | yes | (c), for a connected map with b ≥ 1 distinct stubs; Comparison only |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.6 | yes, open head | yes | (c); Comparison only |
| 2.3 | NoPatchRuleByDiagonalization §§2.1 and 3.2 | yes, open head | yes | as for 2.2 |
| 2.3 | NoPatchRuleByDiagonalizationPartII §§1.1 and 1.2 | yes, open head | yes | 1.1(c), 1.2(a) |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | yes, open head | yes | (i), with d_m = ⌊z/2^m⌋ |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | yes, open head | yes | thinness at depth d, with 2^d representatives and width 3d + 2w |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 (the size of a dissociated set) | the package's addition; id 5.6 free on main | yes | C01 on the form of the citation |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 (a triangle on every pair …) | the package's addition; id 6.5 taken on main | the unit does; main's §6.5 does not | R01 |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | yes, open head | yes | (b), (c), with the same hypothesis (2C + 100)w + 2 ≤ 2^(35w) |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | yes, open head | yes | |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | yes, open head | yes | (a), and its Check of the empty patch |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | yes, open head | yes | (e), constant C + 4B + 4 |
| 5.1 | ArithmeticTensorPrices §3.1 | yes, main | yes | symmetry, monotonicity, sums of two pairs |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | yes, open head | yes | |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | yes, open head | yes | the bounds of the pieces |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes | the bounds in the patch rule |
| 5.4 | NoPatchRuleByDiagonalization §§1.1 and 3.2 | yes, open head | yes | dyadic expansion; PR_φ with M > 0, L, H > 2M, s > 0, 2^(2w) |
| 5.4 | ArithmeticTensorPrices §5.1 | yes, main | yes | |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes, open head | yes | input (b) and route step 1 |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | yes, open head | yes | (a), (b), (c), (e), (f) |

All suppliers are on main or earlier in the merge order (ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartII, in this order, all before this roadmap).

Output of the dependency check: `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`.

Output of the section check: `sections: 0 finding(s) against 693f400a329f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations of the five roadmaps not on main being read at the heads of the pull requests that add them.

## The adversarial pass

README targets. Each row gives the instances and the values on each side.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 CR and (a) | A = 0; C < 0 in the rule of ArithmeticTensorPrices; w = 1, D = 1 | A = 0: both rules hold with no term (label side: z = indicator, error 0 ≤ 1; word side: g = 1, e = 0). C < 0, w ≥ 1: no term has \|e\| ≤ Cw < 0, and for A ≥ 1 the diagonal coordinate would need \|1 − 2^(Aw)g\| ≤ 2^(−Aw), impossible, so C ≥ 0 and the two rules agree. w = 1: the identity [x₁ = x₃ ∧ x₂ = x₄] = ε(x₁, x₂)ε(x₃, x₄) + [x₁ = x₄][x₂ = x₃] holds at all 16 quadruples (recomputed) | sound | none |
| 1.1 Check "sides, not diagonals" | cut 12\|34, cut 14\|23 | term: rank ≤ 4^v and ≤ 4^u; indicator: a permutation matrix of size 4^w across both | sound | none |
| 2.1 substitution | the Check's lists; closing condition dropped | 3 + (−1) = 2 (recomputed); without y + Σc = 0: −1 against 0 | sound | none |
| 2.2 (a)(i) | l, t, r empty; the two leg orders of the Check | vertex areas −1 and 1, total 0; along (A0, B1, B2, A2): 0; along (A0, A2, B1, B2): 2 | sound | none |
| 2.2 (a)(ii), (b), (c), API | Λ not injective; V empty; s = 0 | double count as the Check says; empty network evaluates to 1; the empty map is connected, so a piece for 0 legs | sound | none |
| 2.3 boxes, leaf, fork, finish | d = 0, w = 1; fork of two leaves; f not injective | 2^(2w+d) = 4 = 2^(3d+2w); 1 + 1 + 1 = 3 vertices and 3 + 1 = 2·2; evaluation 2 against g(a) = 1; fork: 1 + (2\|l\| − 1) + (2\|r\| − 1) = 2\|l\| + 2\|r\| − 1; leg order after the two grafts is l then r | sound | none |
| 2.4 (a)–(e) | n = 0; x = −2^n; s = 0; empty index set; s = 3 splices | g₀ = x; top digit −1; no decoder since #V + 1 ≤ 0 fails; a representative exists as Msg_w^s is nonempty; splice_(0,2)(x, z) = (x₀, z₁, x₂) | sound | none |
| 3.1 (a)–(c) | ℤ/4; T empty; the equality table | {1, 2}: sums 0, 1, 2, 3; {1, 3}: 1 + 3 = 0; margin 2^b(1 + 2^d) < 2^(b+d+2); rectangle identity at (splice(y, z), p_t) gives π(splice(y, z))π(p_t) = φ(y, t)π(splice(p_t, z)); equality table: 0 against 1 | sound | none |
| 3.2 (a), (b), Comparison | no chords; χ = {(0, 3)}, (a, b) = (0, 5); m ≥ s; all pairs below 10 | m = 3 splits, m = 1 leaves (1, 5) crossing (0, 3); (0, N) compatible as chords end below N; crossing ⇔ half-open intervals neither nested nor disjoint at all pairs below 10 (recomputed); [0, 2], [2, 4] meet | sound | none |
| 4.1 (a)–(e) | bits at two sites; constant mix; loop edges; k = 0; N = 4 | 0 against 1 for the strand; with a fixed tag both sides vanish unless x = y = (t, t); a loop never cuts; a fat cutting edge has a or b as an end in both cases (src in [a, b) or tgt in [a, b)); edges number N(N + 1)/2 ≤ N²; potentials 0, 4, 3 | sound | none |
| 4.2 (a), (b) | N = 4, k = ⌊w/17⌋; w = 1 | tags ≤ 2^(64w + 16⌊w/17⌋) ≤ 2^(65w); (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w); 302w ≤ 1000w | sound | none |
| 4.3 | one vertex with two legs; K = 0; a leg that is not a stub | loads 14w and 2w; per site at most 8 link ends of each family, 16w + 16w; empty patch evaluates to 1; the matching at the partner of a leg is still imposed once | sound | none |
| 4.4 (a)–(c) | N = 4, N = 5, length potential; all quads N ≤ 14 | 8, 6, 6; 12, 8, 10; 7 − 3 = 4 and 7 − 7 = 0; both closed forms, positivity and the inequality for k ≤ 5 at all 3,003 quads (recomputed, C(15, 5) = 3003); child: states 2^((C+4)w), kernel 2^((C+4B)w) | sound | none |
| 5.1 (a)–(d) | k < 0; x = 1/4, z = 2; 12 | z = 0 and the index set empty; 1/2 is 1-close and not 2-close to 0; 12 = 2²·3; (c): losses c, d₁ and 1 against m; (d): prec − 2Cw ≥ n + 1 | sound | none |
| 5.2 (a)–(c) | D > w; w = 2, 3; K = 1 | 0 on the right at w = 2, D = 3; 6 > 4 and 8 ≤ 8; h = 32·256·34 + 1 = 278,529 and 139,264 below it; step inequalities d₁ + d₂ ≤ ⌊w/D⌋, (2C + A + 1)w ≤ Rk, Bk + d₁ + Aw + 1 ≤ (B + A + 2)w | sound | none |
| 5.3 (a)–(c) | the Check's clipping; both edges | 5 = 2^(−1)·2 + 2^1·2; \|y\| ≤ 2^(w+b+1), \|z\| ≤ 2^(w+b+2); windows [−Lw, (−L + M)w] and [Hw, (H + M)w]; 6ws + 2w ≤ 24Kw + 2w | sound | none |
| 5.4 (a)–(d) | K = 0; K = 1; s = 0; a value that does not fit | vacuous; threshold w = 19 (456,116 ≤ 524,288; 432,110 > 262,144; recomputed for all w up to 80); −1 is no sum of powers of 2; both sides 0 after masking | sound | none |
| addition 5.6 | Δ empty; ℤ/4; ℤ/8 | 1 ≤ #F; 4 = 4; {1, 2, 4} has the sums 0, …, 7 and 2³ = 8 | sound | none |
| addition 6.5 | m = a + 1; (a, m) ∈ D; the three cases of i against a; all D on 0, …, 6 | 25,216 sets and 164,992 cases, the route's m splits in all (recomputed); `Polygon.Crosses` of the supplier is the same two patterns | sound | id only (R01) |

Lean declarations (49). Context: `open Classical Filter`; one `variable {N w s : ℕ}` in `namespace Polygon`, and every declaration under it takes `P : Polygon N w s`, so no binder is lost; `[Fintype V]` is written in each signature that sums over V. The elaborated signatures supplied with this job were compared with the README one by one.

| declarations | README | compared | result |
|---|---|---|---|
| `Label`, `Term` (fields `u`, `v`, `load_le`, `t₁`–`t₄`, `exponent`), `Term.contract`, `Term.HasHeight` | 1.1 | index pattern (x₁, i, b), (x₂, i, a), (x₃, j, a), (x₄, j, b); bound 2^(C w), \|e\| ≤ C w | agree |
| `CrossingRule` | 1.1 | ∀ A D, 1 ≤ D, ∃ C : ℕ, eventually in w, r ≤ 2^(w / D), z after the labels, error 2^(−A w) | agrees |
| `IsPClose`, `Word`, `SquareTerm`, `SquareTerm.contract`, `TwoErrorCrossingRule` | ArithmeticTensorPrices §§3.1, 5.1 | C : ℤ as in the supplier; real powers 2^(C w) with an integer exponent; closeness at every coordinate | agree with the supplier's text |
| `crossingRule_iff_twoErrorCrossingRule` | 1.1(a) | A = 0 and C < 0 as in the table above | true as typed |
| `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule` (with its instance), `LocalRule.Small`, `PortMap.partitionFunction`, `Piece`, `Piece.value` | NoPatchRuleByDiagonalization §§2.1, 3.2 | set beside that roadmap's Lean file at its open head | the same definitions, token for token |
| `BoundaryValue`, `BoundaryValue.toSignals`, `IsThin` | Conventions, 2.4(e) | representatives indexed by `Label d`, width `3 * d + 2 * w`, every integer exponent | agree |
| `Noncrossing` | 3.2 | one pattern a < i < b < j | agrees |
| `Mixing`, `Mixing.IsLocal`, `Mixing.IsSeparable`, `Mixing.joint`, `Edge`, `Edge.src`, `Edge.tgt` | 4.1, 4.2 | joint mixing places position i at site i; the proof of `mix_mix` is a real proof | agree |
| `Polygon` (with its instance), `Polygon.Holds`, `Polygon.eval`, `Polygon.load`, `Polygon.Small`, `Polygon.Fat` | 4.1, 4.2 | loops count twice in the load; smallness 2^(C w), 2^(C w), 32 w | agree |
| `Polygon.isThin_eval` | 4.2(b) with 2.4(e) | w = 0: hypothesis 2 ≤ 1 false, vacuous; k = 0: `Fat 0` holds on every edge, non-crossing forces N ≤ 3 | true as typed |
| `IsClose`, `Polygon.HasApprox`, `Polygon.straighten` | Conventions, 5.1, 5.2(c) | threshold uniform in s and P | agree |
| `Piece.MeetsBounds`, `ExpandsByPieces` | 5.3, 5.4 | window (−L + M) w < e < H w; both counts | agree |
| `crossingRule_imp_patchRule`, `crossingRule_imp_patchRule_darts`, `twoErrorCrossingRule_imp_patchRule` | 5.4(b), (c), (d) | V : Type as in the supplier's `PatchRule`; s > 0 present | true as typed; C03 |

No `lemma`, no `set_option`, no sorry'd data, no `True` placeholder; the three imports exist at the pin.

## Verified sound

- Declarations read: 49 of 49. Targets read: 15 sections, with every lettered statement, API bullet and Comparison. Checks tested: 44 of the README and 11 of the two additions; all hold except that the sample of one cannot be reproduced (Not verifiable), 6 of them recomputed by a script (the one-bit identity, the substitution, the interval comparison below 10, the 3,003 quads, the threshold 19, and the counts 25,216 and 164,992 of the addition) and the others by hand.
- Locators verified: all 15 Locator lines. Every declaration name they give was found in the named file of OAI26lib at the cited commit, in the worker's cached texts of PatchCrossing, PatchNetwork, DiskBasic, PatchLocal, PatchDecoder, PatchCut, PatchPolygon, PatchInitial, PatchUncross, PatchStraighten, PatchFinish, PatchSpec, Flavor, Final, TensorHeight and SpectralPrices/Exact. The statements opened there agree with the README: the decoder bounds, the hypotheses of the thin evaluation, the splitting and the interval tree, the signed family, clipping with b + w + 2 ≤ m, the edge expansion with M w + 1 pieces, the exact expansion with 2^w + 2(M w + 1), straightening, the child with C + 4B + 4, the initial polygon with 4K sites and constant K, and the assembly with M = 12000 K + 3, in whose proof the hypotheses L, H > 2M and the stub hypothesis are discarded, as 5.4(b) says.
- Sibling citations checked: 27 rows above, and the comparison-only ones (ArithmeticTensorPricesPartII §8.1(b) and route step 1; AlmostPeriodicityAndBohrSets §5.3; NoPatchRuleByDiagonalization §5.2; PlanarPricesInPositiveCharacteristic §§3.1, 3.2, 3.3). The roadmaps the Summary and the consumers name exist as open pull requests, on main, or as packages on the board.
- Pinned declarations: `MulDissociated`, `AddDissociated`, `Finset.mulSpan` and `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` with their additive forms are in `Mathlib/Combinatorics/Additive/Dissociation.lean`, the last for a finite commutative group with decidable equality; that file has no bound on the size of a dissociated set, so the addition 5.6 duplicates nothing. `TauCeti.NestedOrDisjoint` is in `TauCeti/Order/NestedOrDisjoint.lean`, as a ≤ b ∨ b ≤ a ∨ Disjoint a b. The four same-name leads (`LocalRule.Small`, `IsSeparable`, `Polygon`, `Small`) are unrelated declarations in other namespaces.
- The two additions: each belongs to its layer, is stated in the supplier's generality (any commutative group; any set of pairs of integers), follows from what its needs line cites by the proof written in it, carries no record line, no gap and no hidden text; the declaration of the second is one theorem with a fully qualified name, for the end of the supplier's file. Nothing else outside the folder is changed.
- Ownership: no roadmap on main or open states networks, decoders, mixing spaces or the crossing rule on labels; PlanarPricesInPositiveCharacteristic §2.3 states polygons and thinness as an outline and is cited as their owner, with this roadmap owning the routes.
- Filed text: 14 sections compared; departures: none. The two filed additions (to AlmostPeriodicityAndBohrSets §5.2 and to SymbolicMethodAndCombinatorialClasses §6.1, in the filed §§5 and 6, board issue 40782) are carried as new sections at the ends of those layers; "square term at width w", "thin along l" and "m-almost" are carried as "term at width w", "decodable along l" and "m-close", with the library's words named; 2.1, 1.1(a), 2.4(e), 5.4(c) and 5.4(d) are additions and hold.

## Not verifiable

- The Check of 4.1 that (d) held at 37,427 compatible pairs and (e) on 2,000 random webs: the sample is not given. Both statements were checked by proof instead.
- The files DiskBasic, PatchLocal, Flavor, Final and TensorHeight were opened only for the names of their declarations, not for their proofs.
- Whether `Suggested.lean` and the added declaration elaborate: no Lean was run in this pass; the elaborated signatures supplied with the job were read.

## Source issues

- none

Source independence: 9 passages compared with 1 source (the docstrings and statements of PatchCrossing, PatchDecoder, PatchCut, PatchPolygon, PatchUncross and PatchFinish beside 1.1, 2.3, 2.4, 3.2, 4.1, 4.4, 5.3 and two docstrings of the Lean file), none shared beyond formulas; largest share OAI26lib, 15 of 15 locators; contents compared with OAI26lib: independent. The sections follow the import order of the library's files, which the needs lines force (2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3, 4.4 → 5.1 → 5.2, 5.3 → 5.4); the five layers group ten files by subject and split four of them.

Research link: The roadmap proves input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), which the OpenAI formal library (2026) uses toward its statements on zeros, rank and Ш of elliptic curves; this rests on the README's Summary and on OAI26lib, PatchSpec and PatchFinish.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline and notion is carried by the OpenAI collection (github.com/openai/math, a code repository, unrefereed; files opened at commit 25d68c0), which meets the tests of published and personal mathematics and of importance. Field: mathematics (combinatorics of tensors and planar maps). No cited author matches the pull request's author.

## For the human reviewers

- Licence: `Label`, `Term`, `Term.contract`, `CrossingRule`, `Polygon.Fat`, `Polygon.straighten` and `Piece.MeetsBounds` of `Suggested.lean` agree in names, binders and statements with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (PatchCrossing, PatchPolygon, PatchStraighten, PatchSpec); Apache-2.0, copyright line not filled in.
- Licence: `sources.toml` records the library's file on raw.githubusercontent.com under the licence class "author-page"; the host is the publisher's own repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "359741a0df7425a2b9c8e412932c9d44aac96479", "job": "RT-NoPatchRuleByDiagonalizationPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
