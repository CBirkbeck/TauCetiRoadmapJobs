# Design report: DESIGN-NoPatchRuleByDiagonalizationPartVI

Design of NoPatchRuleByDiagonalizationPartVI (base: NoPatchRuleByDiagonalization), from the filed text of board issue #40782 (packages/NoPatchRuleByDiagonalizationPartVI/filed.md) and its triage (packages/NoPatchRuleByDiagonalizationPartVI/target.md). Deliverables: packages/NoPatchRuleByDiagonalizationPartVI/design/README.md, packages/NoPatchRuleByDiagonalizationPartVI/design/plan.json (40 targets, 41 tests, 2 supplier gaps), packages/NoPatchRuleByDiagonalizationPartVI/sources.toml (one key, OAI26lib, `cited_for` updated to the README's sections).

## What the design covers

Five layers, fourteen sections that carry the filed §§1–14 one to one, plus one section (2.1) moved down from a roadmap that is not earlier in the merge order:

| Layer | Sections | Content |
| --- | --- | --- |
| 1 The crossing rule on labels | 1.1 | terms at width w on labels, height, CR; CR ⟺ the rule of ArithmeticTensorPrices §5.1 |
| 2 Networks, decoders and decodable tables | 2.1–2.4 | concatenation and substitution of signed areas (moved down); networks, evaluation along a list, grafting, renaming, pieces; boxes, decoders (leaf, fork, finish); spanned and decodable tables, signed digits (cited), expansion, wide decodability, passage to the thinness of PlanarPricesInPositiveCharacteristic §2.3 |
| 3 Signed representatives and interval trees | 3.1–3.2 | dissociated sets (Mathlib + addition), signed family, rectangles; non-crossing relations, splitting (addition), interval trees |
| 4 Webs, polygons and uncrossing | 4.1–4.4 | mixing spaces, strands, webs, tags, cut and energy bounds; polygons, decoders without fat crossings (PP §2.3(b), (c)); initial polygon for legs that are darts (PP §2.3(a)); quads, potential identities, spots, children (PP §2.3(e)) |
| 5 Approximation, straightening and the patch rule | 5.1–5.4 | closeness calculus, approximations, combination, approximation at a spot; growth lemmas, depth lemma, straightening; clipping, edge and exact expansions; masks (PP §2.3(f)), the theorem with M = 12000K + 3, its form for darts and all L, H, its form for the rule of ArithmeticTensorPrices |

Headlines (Summary): crossing implies patch (5.4(b)–(c)), straightening (5.2(c)), decoders without fat crossings (4.2(b)).

Decisions taken from the triage and checked here:

- **G1 (general form).** 5.4(c) states the theorem for legs that are any distinct darts and all L, H ∈ ℕ; 5.4(b), as filed, follows. Checked at the Lean term: PatchFinish.lean extraction lines 241–251 (assemblyStep) bind the hypotheses 2M < L, 2M < H and the stub condition as unused `_`, and call `initial` with injectivity of the legs only.
- **G2/C5 (crossing rule).** 1.1 defines CR in label form with ArithmeticTensorPrices's vocabulary: the filed "square term at width w" (with exponent) is called a *term at width w*, since ArithmeticTensorPrices §5.1 reserves "square term" for the contraction without exponent; 1.1(a) proves CR ⟺ the rule of ArithmeticTensorPrices §5.1, and 5.4(d) gives the implication in that form.
- **C3 (two notions of thinness).** The filed "thin at depth d along l" (decoder notion) is named *decodable at depth d along l*; 2.4(e) proves that decodable along the full list implies *thin* in the sense of PlanarPricesInPositiveCharacteristic §2.3, and 4.2(b) states PP §2.3(c) through it.
- **C4 (closeness).** The filed "m-almost" is named *m-close*, ArithmeticTensorPrices §3.1's P-closeness at P = m read on reals (Gaussian integer taken in ℤ, its third bullet). 5.1(a)(ii) is derived from ArithmeticTensorPrices §3.1's symmetry, monotonicity and sum rule; (i), (iii), (iv) are owned.
- **G4 (polygons).** Polygons are defined over mixing spaces (the filed definition); PP §2.3's polygons are the instances over spliced families of local parts, compared clause by clause in 4.2 (Comparison). The proof that "read from the local data at a site" and "local at a site" agree on a splice-closed family: if f is local at a and x, x′ share their local part at a, then mix_{{a}}(x, x′) = x′, so f(x′) = f(x).
- **C9.** Signed digits are cited as BooleanCircuitsAndBitArithmetic §4.4(i), whose digits are stronger; the filed induction stays as the route remark.
- **C7.** The two filed additions are kept as additions at the end of AlmostPeriodicityAndBohrSets Layer 5 and SymbolicMethodAndCombinatorialClasses Layer 6, written in full under Exact supplier contracts; *Needs* lines cite the layer form ("… Layer 5, with its addition"), following PlanarPricesInPositiveCharacteristic's precedent for its addition to ArithmeticTensorPrices Layer 9.

## Inputs read

- Base, NoPatchRuleByDiagonalization: accepted package, README at board commit 4ca850b7 (packages/NoPatchRuleByDiagonalization/README.md, REV-PKG~2 accepted); merge order 526. Ids used: §§1.1, 2.1, 3.2, 5.2 (headings "### 1.1 Readings and expansions", "### 2.1 Flows and the area identity", "### 3.2 The patch rule in a reading", "### 5.2 The patch rule fails in every reading"). Its §2.1 defines flows and the area identity along every list of darts and proves boundary sums (a) along distinct stubs; its §3.2 defines local rules with integer weights, smallness with |weight| ≤ 1, partition functions at distinct stubs, pieces and PR_φ with the bounds of ArithmeticTensorPricesPartII §8.1.
- ArithmeticTensorPrices on main (§§3.1, 5.1–5.3); four open revisions (#5447, #7134, #7654, #7719) change it, and `roadmaps overlaps` reports no id this design cites dropped by any of them.
- ArithmeticTensorPricesPartII at #6991 (§8.1 in full; §5.3 checked for overlap: it derives the crossing rule from tree-like functionals, a different direction), merge order 521.
- PlanarPricesInPositiveCharacteristic at #7654 (§§2.1–2.5, 3.1–3.3), merge order 524.
- BooleanCircuitsAndBitArithmetic at #7729 (§4.4), merge order 547.
- AlmostPeriodicityAndBohrSets (main, Layer 5: §§5.1–5.5) and SymbolicMethodAndCombinatorialClasses (main, Layer 6: §§6.1–6.4; #6060 adds §6.5).
- NoPatchRuleByDiagonalizationPartII: a design submitted on the board (its design commit a9b0904), not yet reviewed, not in the merge order (see "Notions moved down").
- The board issue of Part X (#40922), read with `gh issue view` (read-only) to confirm its citations of this part: §11 cites "Part VI §1(b)", "Part VI §1, Comparison" and "Part VI §14(b)" (README: 1.1, 1.1(a), 5.4(b)).
- OAI26lib at commit 25d68c0, read through the sources service (the package manifest keeps the single key OAI26lib; the other files went into a scratch manifest only): PatchCrossing, PatchNetwork, DiskBasic, Disk, PatchDecoder, PatchCut, PatchPolygon, PatchInitial, PatchUncross, PatchStraighten, PatchFinish, PatchSpec, PatchLocal, Flavor, Final, ExtendedRiemannHypothesis/Price/TensorHeight.lean and FunctionFieldBSD/SpectralPrices/Exact.lean. Every declaration named in a README locator was read in its file. Witnesses (extraction lines; file line = extraction line − 4): PatchNetwork Joint.good 211, Joint.small 232, eval_graft 274, to_piece 366, area_subst 188; PatchDecoder Decoder 154, leaf 167, fork 188, finish 234, Spanned 284, Thin 288, Thin.fork 303, exists_digits 324, Thin.expand 349, thin_wide 396; PatchCut dissociated_size 32, signed_family 40, spanned_of_decomp 89, Allowed.split 139, thin_noncrossing 186; PatchPolygon Space 31, Separable 65, Web.split 209, Web.rect 242, thin_cut_bound 277, energy_le 307, Polygon 326, Small 367, Small.interval_span 393, Small.thin 429; PatchInitial initial 96; PatchUncross Quad.drop 93, Polygon.spot 130, Spot.child 278; PatchStraighten strip 98, Almost 109, Almost.scale 130, Approx 191, Approx.combine 208, Spot.approx 236, depth_lemma 263, straighten 318; PatchFinish clip 30, edge_expansion 89, exact_expansion 116, partition_mask 188, assemblyStep 237; PatchSpec Piece 36, Bounds 56, CanExpand 65, PatchRule 80, CrossingImpliesPatch 86; DiskBasic area_append 40, area_append_zero 82, area_concat_zero 85.
- Exact.lean uses, of this part (by occurrence count in its extraction): Thin and Decoder.finish (in its of_thin), Small.thin, Spot, spot, child, eval_test, initial, leg_bound, partition_mask, mask_id, Piece.masked, Piece.Bounds, energy_le, eventually_exp, div_lower, Term and Term.Small; it defines its own of_thin, of_spot, depth_lemma and straighten modulo m and uses neither Almost, Approx, clip nor edge_expansion. This bears out the filed §14(c) list.

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 CR, D = 1 | w = 1, all 16 quadruples of bits | ε(x1,x2)ε(x3,x4) + [x1=x4][x2=x3] = indicator at 16/16 | holds; two terms of widths (1,0), (0,1), height 0 | Check added |
| 1.1 sides vs diagonals | term of widths (u,v); X_w | ranks ≤ 4^v (12\|34), ≤ 4^u (14\|23); X_w: 4^w and 4^w (permutation matrix) | no single term of load ≤ w equals X_w for w ≥ 1; diagonal sharing would | non-example Check |
| 1.1 A = 0 | r = 0 | \|ind − z\| = 0 ≤ 1 with z = ind | holds trivially | Check |
| 1.1 C ∈ ℤ vs ℕ | C < 0, w ≥ 1 | \|e\| ≤ Cw < 0 impossible | no term of negative height; equivalent | API bullet |
| 1.1(a) CR ⟺ ATP rule | real parts; label bijection at four parties | ψ injective ⇒ X_w(ψx) = [x1=x3][x2=x4] | equivalence holds | stated as target |
| 2.1(a) concatenation | a=((1,0)), b=((0,1)) | 1 = 0+0+1; without cross term 0 | holds | Check |
| 2.1(c) substitution | a=b=(), c=((1,0)), y=(0,1), x=−y | left −1, right 0 (y+Σc = (1,1) ≠ 0) | hypothesis y+Σc=0 needed | Check |
| 2.2(a)(i) graft good | two 1-vertex nets, flow u(A0)=(1,0), u(A2)=(0,1), u(B1)=(−1,0), u(B2)=(0,−1) | total area 0; along l++t++r: 0; along l++r++t: 2 | order l++t++r right, other order fails | Check |
| 2.2(a)(ii) Λ injective | Λ(1)=Λ(2) | RHS = 2·LHS | injectivity needed | Check |
| 2.2 degenerate | two one-stub discs grafted | flows vanish; both sides 0 | good along () | Check |
| 2.2(c) s = 0 | l = (), #V ≤ 0 | empty network, ev = 1 | piece for 0 legs | API |
| 2.3(a) box | f non-injective; nonzero unused signal | g(a)+g(b); no legal state, ev 0 | injectivity and (0,0) needed | Checks |
| 2.3(b) leaf counts | d=0, w=1 | 2^(2w+d)=4=2^(3d+2w) | bound attained | Check |
| 2.3(c) fork counts | two leaves, \|l\| = \|r\| = 1 | 1 + 1 + 1 = 3 vertices; 3 + 1 = 4 = 2·(1 + 1) | bound #V + 1 ≤ 2\|l ++ r\| attained | Check corrected (see below) |
| 2.4(a) splices | s=3, l=(0), r=(2) | splice_(0,2)(x,z) = (x0,z1,x2) = splice_(0)(x, splice_(2)(x,z)) | holds | Check |
| 2.4(b) digits | \|x\| ≤ 2^n, n ≤ 6 (all \|x\| ≤ 64) | 0 failures; −64 → (0,…,0,−1) | holds | Check |
| 2.4(d) s = 0 | empty list | decoder needs #V+1 ≤ 0 | impossible; s ≥ 1 needed | Check |
| 3.1(a) addition | ℤ/4, ℤ/8 | {1,2} dissociated, 4 = 4; {1,3} not; max in ℤ/8 is 3 | bound attained | Checks (addition) |
| 3.1(b) margin | b, d < 40 | 2^b(1+2^d) < 2^(b+d+2): 0 failures | holds | Check |
| 3.1(b) degenerate T = ∅, X = ∅ | — | (b+d+2)·0 ≤ 2^d; empty I | holds | none |
| 3.1(c) rectangle | π = [x0 = x1], l=(0) | lhs 0, rhs 1 | equality not a rectangle | Check |
| 3.2(a) splitting | 6,000 random non-crossing relations on sites < 10 (pairs i ≥ j included); exhaustive ≤ 5 pairs below 6 | 81,630 and 13,210 admissible pairs, 0 failures; route's m fails 0 times | holds | Checks |
| 3.2(a) route choice | χ={(0,3)}, (0,5) | m=3 works; m=1 gives (1,5) crossing (0,3) | largest m needed | Check |
| 3.2 laminar comparison | a<b, i<j below 10 | 2,025 cases, 0 exceptions; closed intervals fail at (0,2),(2,4) | holds | Comparison |
| 3.2(b) no chords | χ = ∅ | split at a+1, comb | holds | Check |
| 4.1(a) separability | [x0=x1] on bits at S={0}; with tag fixed | 0 vs 1; tagged kernel 0 failures over all S | strands need tags | Check |
| 4.1 axiom | constant mixing, #Ω = 2 | mix(c,c) = c ≠ x | not a mixing | Check |
| 4.1(d) cut bound | 37,427 compatible pairs, N ≤ 8 random webs | 0 failures | holds | Check |
| 4.1(e) energy | 2,000 random webs, N ≤ 7 | 0 failures | holds | Check |
| 4.2(a) | — | ≤ 2^(Cw) states × 2^(Cw) | holds | none |
| 4.2(b) budget | C < 6, w < 12 | (2Cw+100w+2)·2^(65w) ≤ 2^(100w) under hypothesis: 0 failures | holds | Check |
| 4.2 PP comparison | splice-closed families | locality ⟺ read from local data (mix_{{a}}(x,x′) = x′) | instance relation holds | Comparison |
| 4.3 loads | one vertex, legs (v,0),(v,1), w=1 | site 0: 14, site 1: 2 ≤ 32 | holds | Check |
| 4.3 K = 0 | empty patch | one state, weight 1, eval 1 | holds | Check |
| 4.4(a) potentials | all 3,003 quads N ≤ 14; u+v ≤ k ≤ 5 | 0 failures; N=4: 8,6,6; N=5: 12,8,10 | holds | Checks |
| 4.4(a) wrong potential | length t − s, quad 0<1<3<5 | cross−horiz 4, cross−vert 0 | second factor needed | non-example Check |
| 4.4(b) spot ⇒ k ≤ energy | cross(p) ≥ 1 | energy = core + k·cross(p) ≥ k | holds | none |
| 4.4(c) child bounds | k ≤ w | states ≤ 2^((C+4)w), kernel ≤ 2^((C+4B)w) | small with C+4B+4 | none |
| 5.1(a)(iii) | x=1/4, z=2, k=1, m=2 | zx = 1/2: 1-close (k+n=2) yes, 2-close no | k+n ≤ m needed | Check |
| 5.1(a)(iii),(iv) k < 0 | k = −1 | z ∈ 2ℤ with \|z\| ≤ 1/2 ⇒ z = 0; set of ≤ 1/2 elements empty | hold trivially | hypothesis k ≥ 0 I had added removed; sentence added |
| 5.1(a)(i) | x = 12, k = 2, n = 2 | 12 = 4·3, \|3\| ≤ 4 | holds | Check |
| 5.2(a) growth | (a,b,D) = (2,2,1), (204,2,1), (1,0,3); D ≤ w < 400 | thresholds 3, 12, 12; w ≤ 2D⌊w/D⌋: 0 failures; w=2, D=3: 0 | D ≤ w needed | Check |
| 5.2(b) route inequalities | symbolic | d₁+d₂ ≤ ⌊w/D⌋; 2Cw+Aw+1 ≤ Rk; Bk+d₁+Aw+1 ≤ (B+A+2)w | match Lean (lines 304–316) | none |
| 5.2(c) depth K = 1 | N=4, J=17 | h = 278,529; 139,264 < 278,529 | holds; agrees with PP §3.2 Check | Check |
| 5.3(a) clipping | 786 random tests; worked x=5 | 0 failures; y = z = 2 | holds | Check |
| 5.3(b) width | 1 ≤ s ≤ 4K, K < 10 | 6ws+2w ≤ 1000(K+1)w: 0 failures | holds | none |
| 5.3(b) windows | e = −Lw, Hw | exponents [−Lw,(−L+M)w], [Hw,(H+M)w] | miss the narrow window | Check |
| 5.3(c) constant | K < 20, w < 30 | 12000Kw+w+2 ≤ (12000K+3)w ⟺ w ≥ 1: 0 exceptions | holds | Check |
| 5.4(a)(iii) masks | any rules (no smallness) | legal states send x_i at leg i | holds for all rules | none |
| 5.4(b) threshold | K = 1, M = 12003 | w=18: 432,110 > 262,144; w=19: 456,116 ≤ 524,288 | threshold 19 | Check |
| 5.4(b) K = 0 | M = 3 | no darts, no legs | vacuous | Check |
| 5.4(c) s ≥ 1 | 1 vertex, weight −1, s = 0 | −1 vs Σ 2^(e_j) ≥ 0 | s ≥ 1 needed | Check |
| 5.4(d) | 1.1(a) + 5.4(b) | — | holds | target |

Context (pass item 2): every statement carries its standing hypotheses in its own sentence (finite vertex sets, smallness, 1 ≤ s ≤ N, D ≥ 1, CR as an explicit assumption of 5.2(b)–(c) and 5.4(b)–(c)). Generality (item 3): the README's generality equals the library's except where widened on purpose (legs that are darts, all L, H in 5.4(c); k ∈ ℤ in 5.1(a)). Duplication (item 9): grepped the pinned Mathlib (Dissociation.lean is the only home of dissociation and spans; no counting bound for dissociated sets) and Tau Ceti (`TauCeti.NestedOrDisjoint`, `Finset.Crosses` for cuts, chord diagrams in KnotTheory/Foam with no splitting lemma; no tensor networks, mixing spaces, webs or crossing rule).

## Notions moved down

- **Signed areas of concatenated lists (README 2.1).** The filed text cites "Part II §1" (NoPatchRuleByDiagonalizationPartII) for the area calculus (area(a ++ b) = area(a) + area(b) + wedge(Σa, Σb), zero vectors), boundary sums, joins and renaming, and "Part II §2" for discs (comparison). NoPatchRuleByDiagonalizationPartII is neither on main nor in the merge order (its design is submitted on the board, not accepted), so it is not an allowed supplier. The dependency check does not refuse the name (it reported 0 problems on a probe that cited it, the name being unknown to it), but the brief's list of admissible suppliers does. So: the concatenation, zero and substitution identities are stated in 2.1 (they belong with the area of NoPatchRuleByDiagonalization §2.1); boundary sums are cited from NoPatchRuleByDiagonalization §2.1(a); renaming of networks is 2.2(b) (an item about this roadmap's own networks); the join and the disc criterion are kept as a prose comparison in Scope and ownership, naming NoPatchRuleByDiagonalizationPartII without a section id and resting nothing on it. If NoPatchRuleByDiagonalizationPartII enters the merge order before this roadmap, 2.1 overlaps its §1.1(a)–(c) (design numbering) and the maintainers may move ownership; Part II's design lists this part as a consumer of its Layer 1.

No other notion was moved down: every other supplier is on main or earlier in the merge order.

## Proposed Part IIs

None needed. The residue form of the step stays with PlanarPricesInPositiveCharacteristic §3.2.

## Gaps (planned supplier additions)

| slug | supplier | section | needed by |
| --- | --- | --- | --- |
| dissociated-size | AlmostPeriodicityAndBohrSets | Layer 5 (new section at its end, after §5.5; extends §5.2) | 3.1(a), 3.1(b) |
| noncrossing-split | SymbolicMethodAndCombinatorialClasses | Layer 6 (new section at its end; extends §6.1) | 3.2(a) |

Both are the filed additions, general as filed, written in full (statement, route, Checks) under Exact supplier contracts. Numbering note for the package: no open pull request changes AlmostPeriodicityAndBohrSets, so its new section would be §5.6. Open pull request #6060 adds §6.5 ("Two-row tableaux and Dyck words") at the end of SymbolicMethodAndCombinatorialClasses Layer 6, so the addition there should take §6.6 (or the package rebases on whichever lands first); the README therefore names the layer, not the id.

## Ownership against open work

- `roadmaps grep -i --readme-only` on main and the 430 open heads: "mixing space", "decoder tree", "interval tree", "non-?crossing (chords|relation)": no match; "graft": only bulk revisions; "dissociated": ExchangeableHypergraphs (#5467, laws, a different notion); "signed digit": BooleanCircuitsAndBitArithmetic §§4.4, 5.6 and RandomSums (unrelated); "thin at depth": PlanarPricesInPositiveCharacteristic §2.3 only; "square term"/"crossing rule": ArithmeticTensorPrices, ArithmeticTensorPricesPartII (§§5.3, 8.1), SpectralPointsOfPlacedTensors, SpidersAndWebs (diagrammatic, unrelated).
- Owned elsewhere and cited, not restated: ArithmeticTensorPrices §§3.1, 5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.3 statements (a), (b), (c), (e), (f) and their definitions (this roadmap owns the general calculus beneath them and their complete routes, the same split as NoPatchRuleByDiagonalizationPartII's routes for the classes of PP §2.2); BooleanCircuitsAndBitArithmetic §4.4; Mathlib's dissociation.
- Owned here, with the reason: networks, decoders, mixing spaces, webs, the decoder notion of thinness, approximations, straightening, clipping and the explicit theorem have no owner on main, at the open heads, or on the board (the triage compared every NoPatch part and other open targets by object; re-checked here by the greps above).
- `roadmaps overlaps` on the suppliers: no open pull request drops an id this design cites (ArithmeticTensorPrices §§3.1, 5.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.3, 3.1, 3.2; BooleanCircuitsAndBitArithmetic §4.4; AlmostPeriodicityAndBohrSets §§5.2, 5.3; SymbolicMethodAndCombinatorialClasses §6.1). No id is cited that only an open revision defines.
- No declaration name is proposed in backticks for this roadmap (no `Suggested.lean` at the design stage; the plan's `name` fields are proposals).

## Sources

- OAI26lib only (author-page, certified, Apache-2.0), same key and commit as the base and PlanarPricesInPositiveCharacteristic. `sources check`: 0 problems. No text was unreadable; no `needs-references.toml` request is made.
- No book or paper is cited, as filed. The docstrings of PatchSpec.lean and PatchCrossing.lean name two write-ups of the collection; neither is cited (as in the base).

## Dependency check

```
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 266 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section check

```
sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 7549cc5a1d2cf617cc535ddf13c351525cb3951e for 'TauCetiRoadmap/LFunctions/README.md'
error: invalid object 100644 7549cc5a1d2cf617cc535ddf13c351525cb3951e for 'TauCetiRoadma); nothing was checked, and this is not a finding against the roadmap
```

The check could not run in this checkout (a corrupt object in the content clone); nothing in the README was changed for it.

## Citation resolution

`roadmaps resolve` on the README: one lead, "NoPatchRuleByDiagonalization §2.1: no roadmap NoPatchRuleByDiagonalization on main or in an open pull request". Expected: the base is an accepted board package at merge order 526, read at board commit 4ca850b7; its §§1.1, 2.1, 3.2 and 5.2 exist there with the content cited. No Lean name found nowhere.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary; Downstream consumers; Scope and ownership | reworded (end goal carried in the Summary's first two sentences) |
| What the statuses mean (T1) | Conventions, "Reading the library"; every section's "Locator … where it is proved" and "Route detail: in full" | reworded |
| Notions of earlier parts | Conventions, "Inherited objects" | reworded; Part I §§1, 4, 6 → NoPatchRuleByDiagonalization §§1.1, 2.1, 3.2; Part II §1 → moved (2.1; see Notions moved down) |
| Conventions | Conventions | reworded ("m-almost" → m-close; signals, labels, splice) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; "PP §2(a)" → PlanarPricesInPositiveCharacteristic §3.2; "BooleanCircuitsAndBitArithmetic §4(d)(i)" → §4.4(i) |
| Layers line | Layers 1–5 (same grouping, titles by their mathematics) | same |
| §1 (a), (b) | 1.1 | reworded ("square term at width w" → term at width w; ArithmeticTensorPrices's vocabulary) |
| §1 Comparison | 1.1(a) (stated and proved) and 1.1 Comparison paragraph | moved, as a target beside the definition |
| §1 Check | 1.1 Checks | same, with the computed w = 1 witness added |
| §2 (a)–(c) | 2.2 (definitions, (a), (c)); renaming from the route of (c) as 2.2(b) | reworded |
| §2 Route | 2.2 Route | reworded; the Part II area calculus replaced by 2.1 |
| §2 Comparison (discs, PlanarMaps addition of Part II) | Scope and ownership, paragraph on NoPatchRuleByDiagonalizationPartII | moved: Part II is not an admissible supplier (recorded like a supplier gap) |
| §2 Check | 2.2 Checks | same |
| §3 (a)–(c) | 2.3 (a)–(d) | reworded (Leaf, Fork, Finish as (b), (c), (d)) |
| §4 (a) | 2.4 definitions | reworded ("thin … along l" → decodable … along l) |
| §4 (b) | 2.4(a) | reworded |
| §4 (c) | 2.4(b) | cited: BooleanCircuitsAndBitArithmetic §4.4(i), which gives digits in {0, 1} below n and ⌊x/2^n⌋ at n (stronger) |
| §4 (d), (e) | 2.4(c), (d) | reworded |
| §4 Check | 2.4 Checks | same |
| §5 (a) | 3.1(a) | cited: Mathlib `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`; the size bound is the addition to AlmostPeriodicityAndBohrSets Layer 5 |
| §5 (b), (c) | 3.1(b), (c) | same |
| §5 Needs, addition | Exact supplier contracts, AlmostPeriodicityAndBohrSets, addition | same statement; placed at the end of Layer 5 (it extends §5.2) |
| §5 Needs, AlmostPeriodicityAndBohrSets §5.3 | 3.1 Comparison | moved out of *Needs* (a comparison) |
| §6 (a)–(c) | 3.2 definitions, (a), (b) | reworded |
| §6 Needs, addition | Exact supplier contracts, SymbolicMethodAndCombinatorialClasses, addition | same; placed at the end of Layer 6 (it extends §6.1) |
| §7 (a), (b) | 4.1 definitions | same |
| §7 (c)(i)–(v) | 4.1(a)–(e) | same |
| §8 (a) | 4.2 definitions and (a) | same |
| §8 (b) | 4.2(b) | reworded (decodable, hence thin in PP's sense = PP §2.3(c)) |
| §9 | 4.3 | same (also "in particular PP §2.3(a)") |
| §10 (a)–(c) | 4.4(a)–(c) | same (also "in particular PP §2.3(e)") |
| §10 Check | 4.4 Checks | same |
| §11 (a) | 5.1(a) | reworded ("almost" → close); (ii) derived from ArithmeticTensorPrices §3.1 |
| §11 (b)–(e) | 5.1 definition, (b), (c), (d) | reworded |
| §12 (a)–(c) | 5.2(a)–(c) | same |
| §12 Check | 5.2 Checks | same |
| §13 bounds, (a)–(c) | 5.3 definition, (a)–(c) | same |
| §14 (a) | 5.4(a) | same (PP §2.3(f) with (iv)) |
| §14 (b) | 5.4(b) | same; 5.4(c) added (general form) and 5.4(d) (ATP form), each said to give or follow from (b) |
| §14 (c) Uses | 5.4, paragraph "Uses" | reworded; "PP §2(a)" → PlanarPricesInPositiveCharacteristic §3.2 |
| §14 Check | 5.4 Checks | same |
| Not in this part | Scope and ownership, last paragraph | same |
| Why it matters | Summary; Downstream consumers | reworded |
| Known sources | References; sources.toml | same key OAI26lib |

## Beyond the filed text

- 1.1: the API (monotonicity in C, C ∈ ℤ), the one-bit witness, the flattening-rank non-example and the A = 0 Check; 1.1(a) proved as a target (the filed text has it as a comparison).
- 2.1: the substitution identity (c), stated because the graft's route uses it (it is the library's private area_subst), with its non-example.
- 2.2: the size bound |ev| ≤ 2^(wn) as API (used by 5.3(c)); the leg-order and Λ-injectivity Checks.
- 2.3: Checks on injectivity of f, unused ports and the leaf count.
- 2.4(e): decodable ⟹ thin in the sense of PlanarPricesInPositiveCharacteristic §2.3 (C3).
- 3.1, 3.2: the Checks (ℤ/4, equality table, route choice of m), the laminar comparison with `TauCeti.NestedOrDisjoint` (G7).
- 4.1: the strand/tag separability Check, the mixing-axiom non-example, potential values.
- 4.2: the clause-by-clause comparison with PP §2.3's polygons, and the derivations of PP §2.3(b), (c); 4.3, 4.4: "in particular PP §2.3(a), (e)".
- 4.4: the length-potential non-example and the computation on all quads with N ≤ 14.
- 5.1: Checks; the remark that (iii)–(iv) hold trivially for k < 0.
- 5.4(c) (general form, G1) and 5.4(d) (ATP form, G2).

## Doubts about the filed text

- No filed statement was found false. Plain slips corrected: "BooleanCircuitsAndBitArithmetic §4(d)(i)" is §4.4(i); "PP §2(a)" is PlanarPricesInPositiveCharacteristic §3.2 (stale numbering). The filed §14(c) calls PP's residue step "an outline"; at #7654 its §3.2 has "Route detail: in full, given 2.3", the outline being §2.3's; the Uses paragraph says that §3.2 derives it from §2.3, whose routes this roadmap writes.
- Statuses: the filed "proved in the collection's Lean development" is borne out at commit 25d68c0 for every section with a Lean locator (the declarations are complete terms in the files read; nothing was built).
- The filed text cites "Part II" (NoPatchRuleByDiagonalizationPartII), which this roadmap may not consume (see Notions moved down); the status of the filed statements is unaffected, since their routes go through 2.1.

## Correction made after drafting

A first draft of the 2.3 Check counted each leaf as two vertices ("1 + 2 + 2 = 5"); a leaf is one box, and the Check now reads 1 + 1 + 1 = 3 vertices with 3 + 1 = 2·(1 + 1), the bound attained.

## Untrusted text

Nothing read (filed text, issues, READMEs, Lean files) asked for any action outside the job. No suspicious passage.
