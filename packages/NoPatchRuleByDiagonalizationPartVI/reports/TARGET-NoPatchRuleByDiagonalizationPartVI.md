# Triage report: TARGET-NoPatchRuleByDiagonalizationPartVI (board issue #40782)

**Verdict: `part-ii`.** Name NoPatchRuleByDiagonalizationPartVI, base NoPatchRuleByDiagonalization. The brief is packages/NoPatchRuleByDiagonalizationPartVI/target.md.

## What I read

- **The filed text**, in full: packages/NoPatchRuleByDiagonalizationPartVI/filed.md, §§1–14 with Needs and Source lines, "Why it matters", Known sources and Licence.
- **The family on the board:**
  - packages/NoPatchRuleByDiagonalization/target.md (Part I triage).
  - Part I's design README at board head 3d77636 (packages/NoPatchRuleByDiagonalization/design/README.md, the round-2 repair) and its round-2 review (reports/REV-DESIGN-NoPatchRuleByDiagonalization~2.md). The review renumbers nothing; its one P2 finding concerns PP's second route.
  - packages/NoPatchRuleByDiagonalizationPartII/target.md and packages/NoPatchRuleByDiagonalizationPartIV/target.md (sibling triages, both `part-ii` on Part I).
  - The issue texts of Parts III, V, VII, VIII, IX and X (#40844, #40750, #40785, #40846, #40917, #40922), read with `gh issue view` only to find citations of Part VI.
- **The suppliers:**
  - ArithmeticTensorPricesPartII (AP2) README at #6991 (§8.1 in full).
  - PlanarPricesInPositiveCharacteristic (PP) README at #7654 (Layer 2 and Layer 3 in full).
  - ArithmeticTensorPrices on main (§§3.1, 5.1–5.3) and at its three open revisions #5447, #7134, #7654. None of them changes §3.1 or §5.1; #7654 adds §9.4 only.
  - AlmostPeriodicityAndBohrSets on main (§§5.2, 5.3).
  - SymbolicMethodAndCombinatorialClasses on main (§6.1).
  - BooleanCircuitsAndBitArithmetic's accepted package README (board commit e219f87; 4.4 and Downstream consumers).
- **The merge order** (board/merge-order/ORDER.txt): SpectralPointsOfPlacedTensors 515, ArithmeticTensorPrices 516, ArithmeticTensorPricesPartII 517, PlanarPricesInPositiveCharacteristic 520, BooleanCircuitsAndBitArithmetic 541 (the last line). No NoPatch part is ordered yet. AlmostPeriodicityAndBohrSets, SymbolicMethodAndCombinatorialClasses, ArithmeticTensorPrices and PlanarMaps are on main.
- **The board packages index** in the job's scratch lists no package under review (header only). I read the board packages through their local branches and commits instead.

## Consolidation (step 0)

I compared the target with every open target and design listed in the brief, by object.

- **NoPatch Parts I–X.**
  - Part I's design (Downstream consumers; 5.2) assigns to Part VI the route of AP2 §8.1(b), the step from the crossing rule to the patch rule. Part I plans none of networks, decoders, polygons, uncrossing or straightening.
  - Part II owns the area calculus, joins and discs. Part VI uses its filed §1(a)–(c) and §2(e), and its graft is one join (the filed route says so). That is a supplier relation, not one theory planned twice.
  - Part IV owns the bit language. Parts III, V and VII–IX state none of Part VI's objects.
  - Part X cites Part VI (Consumers).
- **Other open targets and designs.**
  - None states networks along lists of darts, grafting, decoders, spanned or thin tables, mixing spaces, webs, polygons, the square-term crossing rule or interval trees.
  - PressureLawsAndTaggedPacketsPartX mentions "decoders at the prime 2". Its decoders are tests at stations of desks, a different object.
  - ControlledPermutationNetworks has permutations of bit strings, not tensor networks.

No merge.

## Ownership search (step 1)

### Searches run

- **`roadmaps grep -i`** on main and all 419 open heads:
  - `dissociated`: only ExchangeableHypergraphs (#5467, laws, a different notion) and AlmostPeriodicityAndBohrSets;
  - `non-?crossing (chords|diagonals|set)`: SymbolicMethodAndCombinatorialClasses §6.1, ZagierConjecturePolylogarithms (faces of associahedra), EuclideanSteinerRatio;
  - `graft`: bulk revision PRs, no tensor-network graft;
  - `decoder`: coding-theory and knot-diagram decoders only;
  - `mixing space`: no match;
  - `crossing rule`: ArithmeticTensorPrices, ArithmeticTensorPricesPartII, SpidersAndWebs (diagrammatic rules, unrelated);
  - `square term`: ArithmeticTensorPrices, SpectralPointsOfPlacedTensors;
  - `polygon with N sites|thin at depth`: PlanarPricesInPositiveCharacteristic §2.3 and §3.2 only;
  - `signed digit`: only RandomSums (unrelated);
  - `interval tree`: no match.
- **`roadmaps overlaps`** on PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII: no other open pull request changes either, and neither drops an id.
- **`roadmaps resolve`** on the written target.md: no cross-roadmap citation or Lean name found nowhere.

### Findings

- **AP2 §8.1 (#6991).** It defines the patch rule with the bounds on pieces. It states input (b) ("the two-error crossing rule with integer errors in place of Gaussian-integer ones implies the patch rule") with locators only. Its route step 1 passes to integer errors by real parts. No route of (b) exists. Not a duplicate.
- **PP §2.3 (#7654), "Polygons and their straightening".**
  - It defines polygons (states with local parts that splice, a strand per pair of sites a ≤ b, a weight with the rectangle identity), smallness, load, energy, fat strands, spots and their kernels, pieces and a full-list "thin at depth d".
  - It states five items with "Route detail: an outline":
    - (a) the initial polygon;
    - (b) the energy bound;
    - (c) thinness without fat crossings;
    - (e) spots and children;
    - (f) masks.
  - Its (d) is residue-only.
  - It says the dyadic straightening derives from (a)–(c), (e), (f) with a binary expansion, "the input (b)" of AP2 §8.1.

  So the statements are PP's and the complete routes are Part VI's. This is the same split the family's earlier triages made for PP §2.2 (Part II's C3). It is decision C2 of the brief.
- **PP §3.2.** The residue counterpart (exact resolution modulo m gives the patch rule at m, with M = 1), with its route in full given §2.3. The filing's "PP §2(a)" is this section (stale numbering, as recorded for the whole family).
- **ArithmeticTensorPrices.**
  - §3.1 defines P-closeness with a Gaussian integer and proves symmetry, monotonicity, the two-term sum rule with loss 1, and real parts. The filed "m-almost" of §11(a) is m-closeness for reals with g ∈ ℤ (C4).
  - §5.1 defines square terms of widths (u, v), terms of height C and the two-error crossing rule.
  - CR of filed §1 is equivalent to §5.1's rule. One direction is real parts (§3.1, AP2 route step 1). The other is ℤ ⊆ ℤ[i] together with one bijection between {0, 1}^w and the numbers below 2^w at all four parties, which preserves X_w and square terms. Hence G2 and C5.
- **AlmostPeriodicityAndBohrSets §5.2** treats dissociated sets of characters (randomisation, Rudin). It has no size bound 2^#Δ ≤ #F, so the filed addition is new there. §5.3 cites the multiplicative Mathlib span lemma.
- **SymbolicMethodAndCombinatorialClasses §6.1** defines diagonals, crossing and triangulations of the convex N-gon and counts them. It has no splitting lemma, so the filed addition is new there. Its own route ("the side (0, N − 1) lies in exactly one triangle") is the addition's corollary.
- **BooleanCircuitsAndBitArithmetic 4.4(i)** is exactly the filed §4(c), with its stronger digits. The filed "§4(d)(i)" is a stale form of that id (C9). Its Downstream consumers do not list Part VI; the design may ask for a line there.
- **Mathlib** at the pin (Mathlib/Combinatorics/Additive/Dissociation.lean):
  - `MulDissociated` and its additive form `AddDissociated` are defined outside a namespace. `Finset.mulSpan`/`Finset.addSpan` and `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, with its additive form `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`, are in namespace Finset.
  - The only other Mathlib file mentioning dissociation is Randomisation.lean.
  - No bound on the size of a dissociated set exists in Mathlib.
- **Tau Ceti** at the pin:
  - `TauCeti.NestedOrDisjoint` (TauCeti/Order/NestedOrDisjoint.lean) and `Finset.Crosses` (TauCeti/Data/Finset/Laminar.lean) cover laminar families.
  - TauCeti/Combinatorics/NoncrossingPartition holds noncrossing partitions.
  - There is no splitting lemma, no tensor network, decoder or crossing rule.

## Why `part-ii`, not `design`

Part I's design fixes the family's direction and assigns this step to Part VI by name. The target imports Part I's carriers (1.1, 3.2) and starts where Part I's pointer (5.2) stops. The board's convention for later parts of a family, applied to Parts II and IV, is `part-ii` on the first part.

## Lean locators (OAI26lib, commit 25d68c0)

I read each file through the sources service at commit 25d68c0. The package manifest records PatchCrossing.lean; the others went into a scratch manifest, so that the package keeps one key. Each extraction has four header lines, so file line = extraction line − 4. Every filed file:line locator agrees. Witnesses, as declaration at file line (extraction line):

| File | Declarations at file line |
| --- | --- |
| PatchCrossing | Label 34, Term 40, Term.contract 51, Term.Small 56, CrossingRule 70, NoCrossing 80 (OAI26lib lines 38, 44, 55, 60, 74, 84) |
| PatchNetwork | Network 21, Good 46, Joint 65, graft 95, good 207, small 228, eval_graft 270, rename 303, eval_rename 315, eval_ofFn 350, to_piece 362 |
| PatchDecoder | Msg 24, box 74, good 82, small 107, eval 116, Decoder 150, leaf 163, fork 184, finish 230, splice 263, Spanned 280, Thin 284, Thin.leaf 290, Thin.fork 299, exists_digits 320, Thin.expand 345, spanned_of_small_family 366, thin_wide 392 |
| PatchCut | dissociated_size 28 (private), signed_family 36, spanned_of_decomp 85, Noncrossing 126, Allowed 130, Allowed.split 135, interval 160, thin_noncrossing 182 |
| PatchPolygon | Space 27 (with the one mixing axiom), Separable 61, Strand 108, Web 139, add 198, split 205, card_tag 223, rect 238, Fat 258, potential 270, thin_cut_bound 273, energy_le 303, Polygon 322, eval 360, Small 363, energy 368, eval_bound 384, interval_span 389, Small.thin 425 |
| PatchInitial | Web.link 22, few_hits 44, Web.links 55, leg_bound 86, initial 92 |
| PatchUncross | Quad 26, horiz_potential 75, vert_potential 82, drop 89, Spot 112, spot 126, floor 146, eval_test 157, contract 193, weight_bound 216, new_web 254, child 274 |
| PatchStraighten | Below 24, Above 25, strip 94, Almost 105, trans 118, scale 126, sum 134, eventually_exp 151, div_lower 174, Approx 187, of_thin 195, combine 204, Spot.approx 232, depth_lemma 259 (private), straighten 314 |
| PatchFinish | clip 26, edge_expansion 85, Polygon.Approx.exact_expansion 112, Keeps 156, mask 160, mask_small 163, mask_id 171, Legal 177, to_bdy 179, partition_mask 184, Piece.masked 219, Piece.Bounds.masked 222, CrossingImpliesPatch.assemblyStep 233 |
| PatchSpec | Piece 32, Bounds 52, CanExpand 61, PatchRule 76, CrossingImpliesPatch 82 |
| PatchLocal | abs_partition_le 89 |
| Flavor | Working 15, the default dyadic instance 17 |
| Final | NoCrossing.assemblyStep 46 |
| ExtendedRiemannHypothesis/Price/TensorHeight.lean | the private `noCrossing` occupies 37–44 and applies CrossingImpliesPatch.assemblyStep |
| FunctionFieldBSD/SpectralPrices/Exact.lean | of_thin 58 … impossible 159 (file of 186 lines) |

Facts read at the Lean term (OAI26lib PatchFinish extraction lines 237–267):
- The proof fixes M as 12000·K + 3.
- It binds the hypotheses 2M < L and 2M < H as unused `_ _`.
- It binds the stub hypothesis on the legs as an unused `_`, and calls `initial` with the injectivity of the legs only.
- It takes the threshold from straighten at (4K, K, L + H), w ≥ 1, and the growth lemma at (2M, 2, 1).

This supports G1 of the brief.

Exact.lean uses Small.thin, initial, leg_bound, mask, eval_test, child, energy_le, eventually_exp and div_lower (counted in its extraction). That agrees with the list of filed §14(c). It does not use Almost or Approx, which agrees with "replaces §§11, 12(b)–(c) and 13".

## Computations (scratch, `python3 -I`; no fetched content executed)

- **Quad identities (filed §10(a)).** For every quad a < b < c < d < N with N ≤ 11 (792 quads), with p(e) = (t − s)(N − (t − s)):
  - cross(p) − horiz(p) = 2(c − b)(N − (d − a)) and cross(p) − vert(p) = 2(b − a)(d − c);
  - both are positive.
  - 0 failures. The algebra agrees: the linear parts give 2N(c − b) and 0, and the quadratic parts give 2(c − b)(d − a) and −2(b − a)(d − c).
  - PP §2.3's Check at N = 5 (12 − 8 = 4, 12 − 10 = 2) is the same identity.
- **Splitting lemma (the filed addition to SymbolicMethodAndCombinatorialClasses §6.1).** 4000 random non-crossing sets of pairs with N = 8, endpoint-sharing chords allowed, 27864 compatible pairs (a, b) with b ≥ a + 2. A split m exists, and the route's choice (the largest m < b with m = a + 1 or (a, m) in the set) works, in every case.
- **Laminar comparison (G7).** For all a < b and i < j below 9 (1296 cases): the pairs cross iff the half-open intervals [a, b) and [i, j) are neither nested nor disjoint. 0 exceptions. Closed intervals or integer open intervals would fail: (0, 2) and (1, 3) cross, but their integer open intervals {1} and {2} are disjoint.
- **Threshold at K = 1.** With M = 12003, 2Mw + 2 ≤ 2^w holds for all w ≥ 19 and fails at w = 18 (432110 > 262144), as the filed Check says.
- **Margin of §5(b).** 2^b(1 + 2^d) < 2^(b+d+2) for all b, d < 30.
- **By hand.**
  - §8(b): 2^(32w + 32w + N²k) ≤ 2^(65w) when N²k ≤ w, and (2Cw + 100w + 2)·2^(65w) ≤ 2^(100w) under its hypothesis.
  - §13(c): 12000Kw + w + 2 ≤ (12000K + 3)w iff w ≥ 1.
  - §13(b): 6ws + 2w ≤ 24Kw + 2w ≤ 1000(K + 1)w for s ≤ 4K.

## Sources

- **One source:** OAI26lib (author-page, certified, Apache-2.0). It is recorded in packages/NoPatchRuleByDiagonalizationPartVI/sources.toml, with the same key and commit as Part I, Part II and PP.
- No paper or book is needed. The two collection write-ups named in docstrings are not cited, as in Part I.
- No `needs-references.toml` is written.

## Untrusted text

Nothing in the filed text, the issues, the READMEs or the Lean files asked for any action outside the job. There is no suspicious passage to report.

## Left to the design

- The renumbering into Layer.section ids, with a table for Part X's citations (§1(b), Comparison of §1, §14(b)).
- The distinct name for the decoder notion of thinness (C3).
- The two addition units and their staging (C7).
- Re-reading Part I and Part II at their heads when writing.
