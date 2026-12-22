# Review of NoPatchRuleByDiagonalizationPartVI (pull request #8013 at a7eb065)
**Verdict:** accepted

**Summary.** Accepted: a second full reading found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text; every section agrees with the formal library at its locator, every Check was recomputed, and both supplier additions are true and correctly placed. The head is the one the previous review read, so its two small corrections and its format note are not repaired and are repeated here (C01, C02, N01); a third small correction (C03) concerns the Scope sentence about PlanarPricesInPositiveCharacteristic §2.3. None blocks. One licence question is left for a human.

## C01 — The description says nothing outside the roadmap folder changes, but the supplier additions change three files

The Validation paragraph of the description ends by saying that the diff outside the roadmap folder has 0 paths, so a reader concludes that the pull request touches no other roadmap. At this head the pull request also changes `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md` (new §5.6), `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` (new §6.6) and `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/Suggested.lean` (`exists_split_of_not_crosses`), as the paragraph on supplier additions two lines above says. The clause would be right as "outside the folder the diff is the two supplier additions (three files)".

## C02 — The triangle corollary of the new SymbolicMethodAndCombinatorialClasses §6.6 is already given, in a fuller form, by PlaneTreesAndDissections §4.3

The third bullet of §6.6 (every diagonal of a triangulation, and the side (0, N − 1), is a side of a triangle a < m < b of the triangulation) is what PlaneTreesAndDissections §§4.2–4.3 on main state through regions: a set of diagonals is a triangulation exactly when the region below the root side and below each diagonal has three sides. A reader of the supplier gets the fact twice with no pointer. The splitting statement, which is what 3.2(a) uses, is stated nowhere else and is unaffected. A clause in prose after the corollary would do ("the triangle below (a, b) of PlaneTreesAndDissections §4.3"), outside the *Needs:* line, since PlaneTreesAndDissections cites §6.1 of this supplier.

## C03 — The Scope lists the statements (a), (b), (c), (e), (f) of PlanarPricesInPositiveCharacteristic §2.3 as "not restated here", while Layer 4 and 5.4(a) state them

Under "Stated by other roadmaps and not restated here" (README line 570) stands "its statements (a), (b), (c), (e) and (f), whose routes are written here". But 4.1(e), 4.2(b), 4.3, 4.4(b)–(c) and 5.4(a)(i)–(iii) are "Prove" targets with the same content: 4.2(b), 4.3 and 4.4 in a wider form (mixing spaces, legs that are any darts), 4.1(e) and 5.4(a)(i)–(iii) with no change at all, and `Polygon.isThin_eval` is §2.3(c) in Lean. PlanarPricesInPositiveCharacteristic, at the head of its own open pull request, says of the same material that the polygon calculus is "owned here" and that its steps are "theorems of OAI26lib, not statements of another roadmap" (its Scope, README lines 613 and 631). A reader of the two texts cannot tell which roadmap an implementer proves these five results in. The Conventions and the Comparison of 4.2 already say how the two forms differ, and the filed text asks for the statements here, so nothing need move; the Scope bullet would be accurate as, for example, "PlanarPricesInPositiveCharacteristic §2.3 states (a), (b), (c), (e) and (f) for its polygons, with outlines; 4.1(e), 4.2(b), 4.3, 4.4 and 5.4(a) above state them over mixing spaces and for darts, with their routes, and the statements of §2.3 are their instances". The sentence of PlanarPricesInPositiveCharacteristic is then out of date and is corrected in its own pull request.

## N01 — Neither supplier's list of downstream consumers names this roadmap

`## Downstream consumers` of AlmostPeriodicityAndBohrSets and of SymbolicMethodAndCombinatorialClasses could each take one entry for NoPatchRuleByDiagonalizationPartVI with the section used (§5.6 by 3.1, §6.6 by 3.2).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 terms, CR | w = 1 at (0,0,0,0), (0,1,0,1), (0,1,1,0), (0,0,1,1), (0,1,0,0); A = 0 | indicator 1,1,0,0,0 = ε⊗ε + [x₁=x₄][x₂=x₃]: 0+1, 1+0, −1+1, 0+0, 0+0; A = 0: z = indicator, 0 ≤ 1 | holds | none |
| 1.1 Check, sides not diagonals | cuts 12\|34 and 14\|23 | term: indices a, b cross 12\|34, rank ≤ 4^v; i, j cross 14\|23, ≤ 4^u; indicator 4^w on both | true | none |
| 1.1(a), Lean iff | C < 0 in the integer-C rule; A = 0; real parts | C < 0, w ≥ 1 forces r = 0; then A ≥ 1 gives 1 = 2^(Aw)g + e impossible, A = 0 holds on both sides with r = 0 | iff holds, C ↦ max(C, 0) | none |
| 2.1 substitution | a=((1,0)), x=(1,1), b=((0,1)), c=((0,1),(1,0)); a=b=(), c=((1,0)), y=(0,1) | 3 + (−1) = 2 = area(a++c++b); second: −1 against 0, y+Σc = (1,1) | holds, closing condition needed | none |
| 2.2 grafting, pieces | two one-vertex networks grafted at A1–B0 with the Check's flow | total areas −1 + 1 = 0; along (A0,B1,B2,A2) 0; along (A0,A2,B1,B2) 2 | order l++t++r forced | none |
| 2.3 boxes, leaf, fork, finish | d=0, w=1; vertex counts | leaf 2^(2w+d) = 4 = 2^(3d+2w); fork 1 + (2\|l\|−1) + (2\|r\|−1) = 2\|l\|+2\|r\|−1; finish 1+#V ≤ 2s ≤ 3s | holds | none |
| 2.4 spanned, decodable, digits | fork identity by splices; x = −2^n; x = −1, n = 1; s = 0 | τ(splice_(l++r)(x,z)) = Σ_k M(x,k)τ(splice(ρ_k,z)) recomputed; digits (0,…,0,−1); (1,−1); no decoder as #V+1 ≤ 0 | holds | none |
| 3.1 dissociated sets, signed family, rectangles | ℤ/4; T = ∅; margin; equality table | {1,2}: sums 0,1,2,3, 2² = 4; {1,3}: 1+3 ≡ 0; 2^b + 2^(b+d) < 2^(b+d+2); rectangle 0 against 1 | holds | none |
| 3.2 splitting, interval trees | case analysis of the route; all a<b, i<j below 10 | m largest: (i, j) crossing (m, b) gives a crossing of (a, b), of (a, m), or χ(a, j) with j > m; intervals: 0 mismatches | holds | none |
| 4.1 mixing, webs, (d), (e) | constant mix; mix = first argument; N = 4 loads | mix(c,c) = c ≠ x; first-argument mix satisfies the axiom, local functions constant; loop load 2, p(0,2) = 4, p(0,3) = 3; cut: src = a or tgt = b or tgt = a | holds | none |
| 4.2 decoders, `Polygon.isThin_eval` | N = 4, k = ⌊w/17⌋; k = 0; w = 0 | tags ≤ 2^(64w+16⌊w/17⌋) ≤ 2^(65w); (2Cw+100w+2)2^(65w) ≤ 2^(100w) for C < 6, w < 12; k = 0 forces N ≤ 3; w = 0: 2 ≤ 1 false, vacuous | holds; matches `Small.thin` | none |
| 4.3 initial polygon | one vertex, legs (v,0), (v,1); K = 0 | 8w + 4w + 2w = 14w at site 0, 2w at site 1; family bounds 16w + 10w ≤ 32w; K = 0: one state, eval 1 | holds; library asks injective legs only | none |
| 4.4 quads, spots, children | all 3,003 quads with N ≤ 14, k ≤ 5; N = 4, 5; length potential | 0 failures of both closed forms and of u·horiz+v·vert+k ≤ k·cross; 8−6 = 2; 12−8 = 4, 12−10 = 2; 7−7 = 0 | holds | none |
| 5.1 closeness, approximations | x = 1/4, z = 2; 12; k < 0; m = 0 witness | 1/2 is 1-close, not 2-close to 0; 12 = 2²·3; z = 0 and empty set; 1.5 is 0-close to 1, so m ≥ 1 needed as written | holds | none |
| 5.2 growth, depth lemma, straightening | w = 2, 3; D = 3; N = 4 | 6 > 4, 8 ≤ 8; 2D⌊2/3⌋ = 0; h = 8192·34+1 = 278,529 > 139,264; inequalities of the step rechecked | holds; matches `depth_lemma`, `straighten` | none |
| 5.3 clipping, edge and exact expansion | x = 5, f = (4, 3/4); bounds of lo, hi; w = 0 | 5 = 2⁻¹·2 + 2·2; \|y\| ≤ 2^(w+b+1), \|z\| ≤ 2^(w+b+2) ≤ 2^m; 2 ≤ 0 false at w = 0 | holds, w ≥ 1 needed | none |
| 5.4(a)–(d), Lean (b), (c) | K = 1; K = 0; s = 0; library's assembly proof | 456,116 ≤ 524,288 at 19, 432,110 > 262,144 at 18; vacuous; −1 ≠ Σ 2^e; proof discards the stub and L, H > 2M hypotheses | (c) is the library's proof; s ≥ 1 needed | C03 touches (a) |
| §5.6 added to AlmostPeriodicityAndBohrSets | ℤ/4, ℤ/8, ∅ | 4 = 4; largest dissociated subset of ℤ/8 has 3 elements (all subsets tried), 8 = 8; 1 ≤ #F | true; not in Mathlib's Dissociation.lean | none |
| §6.6 added to SymbolicMethodAndCombinatorialClasses | every non-crossing set of pairs on 0…6 | 25,216 sets, 164,992 cases, 0 failures of the route's m; pentagon: m = 3 for (0, 4) | true | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness; real parts for real numbers |
| 1.1 | ArithmeticTensorPrices §5.1 | main | yes | square terms, height C with integer C, the rule, Check D = 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | open head | yes | (a) concatenation, (c) zero vectors |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | flows exposed on any list, disks, (a) |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | open head | yes | rules, smallness, partition function, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | open head | yes | (a) stubs off the list, (b) boundary sums |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open head | yes | renaming; joins (b), (c) |
| 2.2 (Comparison) | NoPatchRuleByDiagonalizationPartII §§2.3, 2.6 | open head | yes | §2.3(c) counts, §2.6(c) disc with boundary |
| 2.3 | NoPatchRuleByDiagonalization §§2.1, 3.2 | open head | yes | as above |
| 2.3 | NoPatchRuleByDiagonalizationPartII §§1.1, 1.2 | open head | yes | zero deletion; vanishing at stubs |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i) digits, top digit ⌊z/2^m⌋ |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | thinness at depth d, word for word |
| 3.1 | AlmostPeriodicityAndBohrSets §5.6 | this pull request | yes | 2^#Δ ≤ #F |
| 3.1 (Comparison) | AlmostPeriodicityAndBohrSets §5.3 | main | yes | route step 2 cites the Mathlib span lemma |
| 3.2 | SymbolicMethodAndCombinatorialClasses §6.6 | this pull request | yes | splitting for a + 2 ≤ b |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | polygons, (b), (c); see C03 |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | partition function |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (a) |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (e), tables bounded by 2^(Bk) |
| 5.1 | ArithmeticTensorPrices §3.1 | main | yes | symmetry, monotonicity, sum rule |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | open head | yes | pieces |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | bounds of pieces |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | open head | yes | exponent window and the two widths |
| 5.4 | NoPatchRuleByDiagonalization §1.1 | open head | yes | dyadic expansion in ℝ |
| 5.4 | NoPatchRuleByDiagonalization §3.2 | open head | yes | PR_φ: M > 0, L, H > 2M, s > 0, 2^(2w) |
| 5.4 | ArithmeticTensorPrices §5.1 | main | yes | for (d) |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | open head | yes | (b) and route step 1 |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (f) masks |
| 5.4 (Uses) | NoPatchRuleByDiagonalization §5.2; PlanarPricesInPositiveCharacteristic §§3.1, 3.2 | open heads | yes | §5.2 names Part VI for the route of (b) |
| §6.6 (addition) | SymbolicMethodAndCombinatorialClasses §6.1 | main | yes | `Polygon.Crosses`, triangulations |

- Downstream use: ArithmeticTensorPricesPartII §8.1(b) (the dyadic patch rule of NoPatchRuleByDiagonalization §3.2 from CR), 8 clauses: CR → 1.1 `CrossingRule`; M > 0 → 5.4(b), M = 12000K + 3; L, H > 2M → hypotheses of `crossingRule_imp_patchRule`; large w → Mathlib `Filter.atTop`; patch, K, smallness → restated `PortMap`, `LocalRule.Small`; distinct stub legs, s > 0 → same theorem; ≤ 2^(2w) pieces with bounds → `ExpandsByPieces`, `Piece.MeetsBounds`; expansion in ℝ → NoPatchRuleByDiagonalization §1.1. A test statement ∀ K, ∃ M > 0, … follows from `crossingRule_imp_patchRule` by one term and elaborates; (b) follows from (c) by `Filter.Eventually.mono`.
- Downstream use: PlanarPricesInPositiveCharacteristic §2.3(c), 6 clauses: polygon → 4.2 `Polygon`; small → `Polygon.Small`; 0 < s ≤ N, N²k ≤ w, budget → hypotheses of `Polygon.isThin_eval`; no fat crossing → 3.2 `Noncrossing` of 4.1 `Polygon.Fat`; thin at depth 100w → 2.4(e) `IsThin`.
- Downstream use: failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), 3 clauses: rule ⇔ CR → 1.1(a); CR ⇒ patch rule → 5.4(b); patch rule fails → NoPatchRuleByDiagonalization §5.2.
- Source locators: all 15 sections checked against the library at commit 25d68c0; the 172 declarations checked from the Locator lines exist in their 16 files; statements read in full for PatchCrossing, PatchSpec, PatchCut, PatchFinish (clip, edge_expansion, exact_expansion, masks, assemblyStep), PatchStraighten (of_thin, Spot.approx, depth_lemma, straighten), PatchPolygon (Space, Fat, inc, potential, thin_cut_bound, energy_le, Small, interval_span, Small.thin), PatchInitial (initial), Final and TensorHeight.
- Library declarations opened at the pins: Mathlib `MulDissociated`, `Finset.mulSpan`, `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated` with their additive forms (Mathlib/Combinatorics/Additive/Dissociation.lean; `[CommGroup] [DecidableEq] [Fintype]`; no cardinality bound there); Tau Ceti `TauCeti.NestedOrDisjoint` (TauCeti/Order/NestedOrDisjoint.lean). `IsPClose` agrees character for character with ArithmeticTensorPrices' own declaration.
- Cross-roadmap citations resolved: the 30 rows above, at main and at the heads of the open pull requests that add the suppliers.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s)`, with the five open suppliers read at their heads.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; the signatures of the five theorems and of the definitions they use were read against the README statements and agree, and no declaration lost a section binder; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) closes none of the five theorems.
- Filed text: 14 sections compared; departures: none. Renamings carried (square term → term, thin → decodable, almost → close), supplier sections followed to their present numbers (Part I §§4, 6, 12 → §§2.1, 3.2, 5.2; the residue form → PlanarPricesInPositiveCharacteristic §2.3; the two additions → §5.6 and §6.6, the ends of their layers). Beyond the filed text: 1.1(a) converse, 2.4(e), 5.4(c) and (d), the Comparisons of 3.2 and 4.2, further Checks; each verified above.
- Overlap check: read PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, PlaneTreesAndDissections. Shared: the statements (a), (b), (c), (e), (f) of PlanarPricesInPositiveCharacteristic §2.3, owner of the statements for its polygons PlanarPricesInPositiveCharacteristic, with this roadmap stating the forms over mixing spaces and for darts and the routes (C03); port maps, rules, pieces and the patch rule, owner NoPatchRuleByDiagonalization, restated in Lean only; the implication 5.4(b), stated as an input by ArithmeticTensorPricesPartII §8.1(b) and proved here, as NoPatchRuleByDiagonalization §5.2 says; the triangle corollary of §6.6, PlaneTreesAndDissections §4.3 (C02). Nothing else shared; Part IV shares no object.

Source independence: 23 passages compared with 1 source (the 15 locators, and 8 docstrings or module texts of PatchCrossing, PatchSpec, PatchCut and PatchPolygon against README 1.1, 3.2, 4.1, 4.2, 5.4 and the docstrings of `Suggested.lean`), none shared beyond formulas, names and a three-word phrase on loops; largest share OAI26lib, 15 of 15 locators; contents compared with the file list of its folder Diagonal: 15 sections over 9 files in import order, which the needs 2.1 → 2.2 → 2.3 → 2.4 → 3.1, 3.2 → 4.1 → 4.2 → 4.3, 4.4 → 5.1 → 5.2, 5.3 → 5.4 force; the five layers group the files by their mathematics: independent.

Research link: 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026), whose PatchSpec.lean calls the patch rule a modular variant of the patch theorem of OpenAI's write-up "Exponential approximate stabilizer rank and Pauli tests for product states". Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal at commit 25d68c0 carries every headline and notion (5.4(c) is its assembly proof, which discards the stub and L, H hypotheses; 1.1(a) compares two of its formulations). Field: combinatorics. No cited source is the pull request author's.

## Not verifiable

- The counts of the last Check of 4.1 (37,427 compatible pairs, 2,000 random webs) come from a random sample with no seed given; 4.1(d) and (e) were checked by their proofs and against the library's `thin_cut_bound` and `energy_le` instead.

## Source issues

- none

## For the human reviewers

- Licence: `Label`, `Term`, `Term.contract`, `Term.HasHeight`, `CrossingRule`, `Noncrossing`, `Mixing`, `Piece` and `Piece.MeetsBounds` in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/Suggested.lean` agree in statement, some in name, with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (PatchCrossing, PatchCut, PatchPolygon, PatchSpec), Apache-2.0.
