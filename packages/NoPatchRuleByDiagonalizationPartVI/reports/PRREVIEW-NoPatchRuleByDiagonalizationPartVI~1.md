# Review of NoPatchRuleByDiagonalizationPartVI (pull request #8013 at a7eb065)
**Verdict:** accepted

**Summary.** Accepted: the review found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. All fifteen sections match the formal library at their locators. Every supplier citation resolves to a section that states what is used, and both supplier additions are true and correctly placed. There are two small corrections, none blocking: a sentence of the pull-request description that the diff contradicts, and a corollary in the SymbolicMethodAndCombinatorialClasses addition that PlaneTreesAndDissections already gives. There is also one format note. One licence question is left for a human.

## C01 — The description says the diff outside the roadmap folder is empty, but the supplier additions change three files there

The last clause of the Validation paragraph says that the pull request changes no file outside the roadmap's own folder. At this head the pull request also changes `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md` (new §5.6), `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` (new §6.6) and `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/Suggested.lean` (the declaration `exists_split_of_not_crosses`). The paragraph above it names these additions, so a reader gets two contradictory accounts. The sentence would be right as: "outside the folder, the diff is the two supplier additions (three files)".

## C02 — The triangle corollary added to SymbolicMethodAndCombinatorialClasses §6.6 follows at once from PlaneTreesAndDissections §4.3

The third bullet of the new §6.6 says that in a triangulation of the convex N-gon every diagonal (a, b), and the side (0, N − 1), is a side of a triangle a < m < b whose other two sides are sides of the polygon or diagonals of the triangulation. PlaneTreesAndDissections, on main, already says this in a fuller form. Its §4.3 (`isTriangulation_iff_isSDissection`) says a set of diagonals is a triangulation exactly when the region below the root side and the region below each diagonal have three sides. By its §4.2 the region below (a, b) has its vertices in [a, b], and consecutive non-adjacent vertices of a region are joined by a diagonal of the dissection. A reader of SymbolicMethodAndCombinatorialClasses therefore gets a second statement of the same fact without a pointer to the fuller one.

The splitting statement of §6.6, which this roadmap uses, is stated nowhere else. A clause after the corollary would suffice, for example "it is the triangle below (a, b) of PlaneTreesAndDissections §4.3". This would be a comparison in prose, not on the *Needs:* line, since PlaneTreesAndDissections cites §6.1 of this supplier.

## N01 — Neither supplier's list of downstream consumers names this roadmap

`## Downstream consumers` in AlmostPeriodicityAndBohrSets and in SymbolicMethodAndCombinatorialClasses could each take one entry naming NoPatchRuleByDiagonalizationPartVI and the section it uses (§5.6 for 3.1, §6.6 for 3.2).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 CR, terms, height | w = 1, all 16 bit quadruples; A = 0 | indicator = ε⊗ε + [x₁=x₄][x₂=x₃] at 16/16; at A = 0, z = indicator gives 0 ≤ 1 | holds; content at A, D ≥ 2 | none |
| 1.1 Check "sides, not diagonals" | cuts 12\|34, 14\|23 | term rank ≤ 4^v, 4^u; indicator rank 4^w across both: needs u, v ≥ w | Check true | none |
| 1.1(a) comparison (Lean iff) | C < 0 in the rule of ArithmeticTensorPrices §5.1; Gaussian error | C < 0, w, A ≥ 1 forces r = 0, impossible; real parts give integer error, |Re e| ≤ |e| | iff holds with max(C, 0) | none |
| 2.1 substitution | a=((1,0)), b=((0,1)), c=((0,1),(1,0)), x=(1,1) | 3 + (−1) = 2 = area(a++c++b); y+Σc≠0 case: −1 vs 0 | holds, hypothesis needed | none |
| 2.2 grafting (a)(i)–(ii), pieces | two one-vertex networks, graft at A1–B0 | total area −1 + 1 = 0; along (A0,B1,B2,A2) 0; along (A0,A2,B1,B2) 2 | order l++t++r forced | none |
| 2.3 boxes, leaf, fork, finish | d=0, w=1; repeated f | leaf states 2^(2w+d)=4=2^(3d+2w); fork 3+1=2·2; repeated f evaluates 2, not 1 | bounds attained; injectivity needed | none |
| 2.4 spanned, decodable, digits, expansion | s = 0; x = −2^n; library `exists_digits` | no decoder (#V+1 ≤ 0); top digit −1; x%2, x/2 recursion gives BooleanCircuits §4.4(i) digits | holds | none |
| 3.1 dissociated sets, signed families | ℤ/4 {1,2}, {1,3}; equality table | 2²=4=#ℤ/4; 1+3≡0; rectangle 0 vs π(x)π(y)=1; 2^b(1+2^d) < 2^(b+d+2) | holds | none |
| 3.2 splitting, interval trees | χ={(0,3)}, (0,5); all pairs < 10 | m=3 splits, m=1 leaves (1,5) crossing; crossing ⇔ half-open intervals overlap unnested: 0 mismatches | holds | none |
| 4.1 mixing, webs, cut and energy bounds | constant mix; strand at S={0}; N=4 potentials | mix(c,c)=c≠x; 0 vs 1·1; p(0,2)=4, p(0,3)=3; cut case analysis src=a or tgt=b | holds | none |
| 4.2 polygons, decoders (Lean `isThin_eval`) | N=4, k=⌊w/17⌋; k = 0 with N ≤ 3 | tags ≤ 2^(64w+16⌊w/17⌋) ≤ 2^(65w); (2Cw+100w+2)2^(65w) ≤ 2^(100w); width 302w; k=0 route unchanged | holds | none |
| 4.3 initial polygon | one vertex, legs (v,0),(v,1); K = 0 | loads 14w and 2w ≤ 32w; one state, weight 1, eval 1; library `initial` assumes only injective legs | holds for darts | none |
| 4.4 quads, spots, children | all 3,003 quads N ≤ 14; N=4, N=5; length potential | 0 failures; 8−6=2; 12−8=4, 12−10=2; 0<1<3<5 vertical difference 0 | closed forms true | none |
| 5.1 closeness calculus, approximations | x=1/4, z=2; x=12; k<0 | 1/2 is 1-close, not 2-close; 12=2²·3; k<0 forces z=0, empty set | holds | none |
| 5.2 growth, depth lemma, straightening (Lean) | w=2,3; D=3; K=1 | 2w+2 ≤ 2^w from w=3 (6>4 at 2); ⌊2/3⌋=0; h=278,529 > 139,264 | holds; matches library `depth_lemma` | none |
| 5.3 clipping, edge and exact expansion | x=5, f=(4, 3/4); L=H=0; w=0 | 5 = 2⁻¹·2 + 2¹·2; window (Mw, 0) empty; 12000Kw+w+2 ≤ Mw fails at w=0 | holds; w ≥ 1 needed | none |
| 5.4(a)–(d) masks, theorem (Lean (b), (c)) | K=1 threshold; K=0; s=0; library assembly | 456,116 ≤ 524,288 at w=19, 432,110 > 262,144 at 18; vacuous; −1 ≠ Σ2^e; stub, L,H > 2M unused | (c) carried; s ≥ 1 needed | none |
| §5.6 added to AlmostPeriodicityAndBohrSets | ℤ/4, ℤ/8, empty set | 2²=4; max dissociated size in ℤ/8 is 3 (computed), 2³=8; 1 ≤ #F | true | none |
| §6.6 added to SymbolicMethodAndCombinatorialClasses | all non-crossing sets on 0…6 | 25,216 sets, 164,992 cases, route's m splits in all (recomputed); (a,a+1) has no m | true; corollary overlaps (C02) | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | main | yes | P-closeness, real parts |
| 1.1 | ArithmeticTensorPrices §5.1 | main | yes | terms of height C, rule with integer C |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | open head | yes | (a) concatenation, (c) zero vectors |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | open head | yes | flows along any list, boundary sums (a) |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | open head | yes | rules, partition function, pieces |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | open head | yes | (a) stubs off list vanish, (b) boundary sums |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | open head | yes | renaming, joins (b), (c) |
| 2.2 (Comparison only) | NoPatchRuleByDiagonalizationPartII §§2.3, 2.6 | open head | yes | §2.3(c) counts, §2.6(c) disc with boundary |
| 2.3 | NoPatchRuleByDiagonalization §§2.1, 3.2 | open head | yes | as above |
| 2.3 | NoPatchRuleByDiagonalizationPartII §§1.1, 1.2 | open head | yes | zero deletion; vanishing at stubs |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | open head | yes | (i) gives the digits |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | thinness at depth d |
| 3.1 | AlmostPeriodicityAndBohrSets §5.6 | this pull request | yes | counting bound |
| 3.1 (Comparison only) | AlmostPeriodicityAndBohrSets §5.3 | main | yes | maximal dissociated subset spans |
| 3.2 | SymbolicMethodAndCombinatorialClasses §6.6 | this pull request | yes | splitting, hypotheses cover D = pairs i<j |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | polygons, (b), (c) |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | partition function |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (a), distinct stubs |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (e), spots, square term bounded 2^(Bk) |
| 5.1 | ArithmeticTensorPrices §3.1 | main | yes | symmetry, monotonicity, sum rule |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | open head | yes | pieces |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | open head | yes | bounds of pieces |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | open head | yes | bounds of the patch rule |
| 5.4 | NoPatchRuleByDiagonalization §1.1 | open head | yes | dyadic expansion in ℝ |
| 5.4 | NoPatchRuleByDiagonalization §3.2 | open head | yes | PR_φ with M > 0, L, H > 2M |
| 5.4 | ArithmeticTensorPrices §5.1 | main | yes | for (d) |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | open head | yes | input (b), route step 1 |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | open head | yes | (f) masks |
| 5.4 (Uses only) | NoPatchRuleByDiagonalization §5.2; PlanarPricesInPositiveCharacteristic §§3.1, 3.2 | open heads | yes | §5.2 names Part VI; §3.2 derives from §2.3 |
| §6.6 (addition) | SymbolicMethodAndCombinatorialClasses §6.1 | main | yes | `Polygon.Crosses`, triangulations |

- Downstream use: ArithmeticTensorPricesPartII §8.1(b), the patch rule of NoPatchRuleByDiagonalization §3.2 in the dyadic reading from CR, 8 clauses: CR → 1.1 `CrossingRule`; M > 0 → 5.4(b), M = 12000K+3; L, H > 2M and large w → 5.4(b), Mathlib `Filter.atTop`; patch → NoPatchRuleByDiagonalization §2.1 `PortMap`, §3.2 `LocalRule.Small`; distinct stub legs → 5.4(b) hypotheses; ≤ 2^(2w) pieces → `ExpandsByPieces`; bounds → 5.3 `Piece.MeetsBounds`; expansion in ℝ → NoPatchRuleByDiagonalization §1.1. A copy of Part I's patch rule (dyadic case unfolded) follows from `crossingRule_imp_patchRule` by `filter_upwards` and elaborates.
- Downstream use: PlanarPricesInPositiveCharacteristic §2.3(c), thinness of a small polygon without fat crossings, 6 clauses: polygon → 4.2 `Polygon` (Comparison of 4.2); small → `Polygon.Small`; N²k ≤ w and budget → hypotheses of `isThin_eval`; 0 < s ≤ N → same; no fat crossing → 3.2 `Noncrossing` with 4.1 `Polygon.Fat`; thin → 2.4(e) `IsThin`.
- Downstream use: the failure of CR (NoPatchRuleByDiagonalizationPartX, board package, its §11), 3 clauses: CR ↔ rule of ArithmeticTensorPrices §5.1 → 1.1(a); CR ⇒ dyadic patch rule → 5.4(b); patch rule fails → NoPatchRuleByDiagonalization §5.2.
- Source locators: all 15 section locators checked against the library at commit 25d68c0 (PatchCrossing, PatchNetwork, DiskBasic, PatchDecoder, PatchCut, PatchPolygon, PatchInitial, PatchUncross, PatchStraighten, PatchFinish, PatchSpec, PatchLocal, Flavor, Final), and the Uses of 5.4 against FF/Exact.lean.
- Library declarations opened at the pins: Mathlib `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, `Finset.mulSpan`, `MulDissociated` (additive forms by `to_additive`; Combinatorics/Additive/Dissociation.lean); Tau Ceti `TauCeti.NestedOrDisjoint` (Order/NestedOrDisjoint.lean).
- Cross-roadmap citations resolved: 30 rows above, read at main and at the heads of the open pull requests that add the suppliers; the restated objects of NoPatchRuleByDiagonalization §§2.1, 3.2 match its `Suggested.lean` line for line.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against d6212b789d01`.
- Elaboration: `Suggested.lean` elaborates with 5 `sorry` warnings only; `#check @name` on the 9 headline-related declarations matches the README; the one-tactic probe closes none of the 5 theorems. `crossingRule_imp_patchRule` follows from the darts form by one term, and its docstring already marks it as the filed special case. The supplier `Suggested.lean` with `exists_split_of_not_crosses` elaborates (exit 0).
- Filed text: 14 sections compared; departures: none. Renamings (square term → term, thin → decodable, almost → close) and renumbered supplier sections (Part I §12 → §5.2, PP §2(a) → §2.3, additions §5.2/§6.1 → §5.6/§6.6) are carried. The roadmap adds 1.1(a), 2.4(e), 5.4(c) and 5.4(d), each verified above.
- Overlap check: read PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, PlaneTreesAndDissections. Shared objects and their owners:
  - The polygons, thinness and statements (a)–(c), (e), (f) of PlanarPricesInPositiveCharacteristic §2.3 are owned there and cited; this roadmap owns polygons over mixing spaces and the complete routes.
  - Port maps, rules and pieces are owned by NoPatchRuleByDiagonalization and restated in Lean only.
  - The triangle corollary of §6.6 overlaps PlaneTreesAndDissections §4.3 (C02).
  - Nothing else is shared.

Source independence: 27 passages compared with 1 source (the 15 locators and 12 docstrings or module texts of the library: PatchCrossing, PatchSpec, PatchCut, PatchDecoder, PatchPolygon, PatchUncross, PatchStraighten), none shared beyond formulas and names; largest share OAI26lib, 15 of 15 section locators; contents compared with the files of the folder Diagonal: the sections follow the import order, which the Needs chain 2.1→2.2→2.3→2.4→3.1, 3.2→4.1→4.2→4.3, 4.4→5.1→5.2, 5.3→5.4 forces; layers group files and are named by their mathematics: independent.

Research link: 5.4(b) is input (b) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1), proved in OpenAI's formal library (2026), whose PatchSpec.lean names OpenAI's write-up "Exponential approximate stabilizer rank and Pauli tests for product states" as the model of the patch rule; it serves the conditional statements of the Summary. Rests on README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published, personal and importance tests: the OpenAI collection (openai/math, lean/OAI/…/Tensor/Diagonal) carries every headline and notion, read at commit 25d68c0 (5.4(c) is its assembly proof, which ignores the stub and L, H > 2M hypotheses). Field: combinatorics, mathematics. No cited source is the author's.

## Not verifiable

- The random-web counts of the Check of 4.1 (37,427 pairs, 2,000 webs) come from an unseeded random sample and cannot be reproduced; (d) and (e) themselves were checked by their proofs and against the library's `thin_cut_bound` and `energy_le`.

## Source issues

- none

## For the human reviewers

- Licence: `Label`, `Term`, `Term.contract`, `CrossingRule`, `Noncrossing`, `LocalRule` and `Piece` in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/Suggested.lean` match in name and statement the declarations of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (PatchCrossing, PatchCut, PatchLocal, PatchSpec), which are Apache-2.0.
