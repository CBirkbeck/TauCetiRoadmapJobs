Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartVI
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part VI: from the crossing rule to the patch rule in the dyadic reading

Filed as board issue #40782. It is the sixth entry of a family of ten that writes out the diagonal argument by which the patch rule fails:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | triaged `design`; design submitted (job #41591), in review; read here at head 3d77636 (round-2 repair, whose review raised one P2 finding outside this part's subject) |
| II | NoPatchRuleByDiagonalizationPartII | triaged `part-ii`; design #41909 available, no README yet |
| III | NoPatchRuleByDiagonalizationPartIII | target #40844, available |
| IV | NoPatchRuleByDiagonalizationPartIV | triaged `part-ii`; design #41907 available |
| V | NoPatchRuleByDiagonalizationPartV | target #40750, claimed |
| VI | this roadmap | target #40782 |
| VII–X | NoPatchRuleByDiagonalizationPartVII, …, PartX | targets #40785, #40846, #40917, #40922, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and it starts where Part I stops.
- Part I's design leaves one step to this part by name. Its 5.2 says that the route of ArithmeticTensorPricesPartII (AP2) §8.1(b) is written by Part VI. AP2 §8.1(b) is the step from the crossing rule with integer errors to the patch rule. Part I's Downstream consumers list Part VI for "the step from the crossing rule to the patch rule, 3.2 and 5.2".
- This target uses Part I's vocabulary and plans nothing that Part I plans. That vocabulary is: the dyadic reading and expansion (1.1); local rules, smallness, partition functions, pieces and the patch rule PR_φ (3.2).
- On top of it, this target adds the whole route:
  - networks and grafting;
  - decoder trees and thin tables;
  - signed representatives from dissociated sets;
  - interval trees from non-crossing chords;
  - mixing spaces and webs;
  - uncrossing by two potentials;
  - the precision calculus, straightening, clipping and masks;
  - the theorem with the explicit constant M = 12000K + 3.
- The base is Part I, as for Parts II and IV (the board's convention: the base of a later part is the family's first part).

**No merge.** I compared the target by object (structures, statements, and the suppliers their files name) with every open target and design on the board.
- *Part I (DESIGN-NoPatchRuleByDiagonalization).* It owns the readings, the patch rule in a reading and the assembly. It assigns this step to Part VI and plans none of its objects.
- *Part II (DESIGN-NoPatchRuleByDiagonalizationPartII).* It is a supplier.
  - This target uses its filed §1(a)–(c): the area calculus, boundary sums, renaming and joins.
  - It also uses its filed §2(e) with the Comparison of §2 (discs).
  - Grafting (filed §2(b)) is one join along one pair of stubs. The filed route says so, and the design proves it here as a corollary, not as a second theory of joins.
- *Part IV (DESIGN-NoPatchRuleByDiagonalizationPartIV).* It owns the bit language and slabs and shares no object with this target. The signed digits of filed §4(c) are BooleanCircuitsAndBitArithmetic's (below), not Part IV's.
- *Parts III, V, VII–IX.* None of them cites this target, and none states networks, decoders, polygons or the crossing rule.
- *Part X.* It is a consumer (Consumers).
- *BooleanCircuitsAndBitArithmetic.* Its package is accepted and it is at merge order 541. It is a supplier through its 4.4(i).
- *Other designs and targets.* ControlledPermutationNetworks, LocalCertificationOfGraphProperties, EdgeSeparatorsOfMinorSparseGraphs, the PressureLawsAndTaggedPackets parts (whose "decoders at the prime 2" are a different object), and the ArithmeticTensorProductFormula parts share no object with this target.

**Not a duplicate.** Details and search patterns are in the report.
- *AP2 §8.1 (open pull request #6991, merge order 517).*
  - It states the patch rule with the bounds on its pieces.
  - It states input (b) with locators only.
  - Its route step 1 passes from the crossing rule with Gaussian-integer errors to integer errors.

  It writes no route of (b). This target writes that route.
- *PlanarPricesInPositiveCharacteristic (PP, open pull request #7654, merge order 520) §2.3, "Polygons and their straightening".*
  - It defines polygons, smallness, load, energy, fat strands, spots, pieces and thinness.
  - It states, with an outline of the library's steps ("Route detail: an outline"):
    - (a) the initial polygon;
    - (b) the energy bound;
    - (c) thinness without fat crossings;
    - (e) spots and children;
    - (f) masks.
  - It says that the dyadic straightening derives from (a)–(c), (e) and (f), with a binary expansion in place of its residue clause (d), and that this is AP2 §8.1(b).

  So PP owns those statements and their definitions. This target owns their complete routes, the general calculus beneath them (filed §§2–7), and the dyadic straightening, clipping and assembly (filed §§11–14), which PP leaves to AP2 §8.1(b). This is the same split as Part II's routes for the classes of PP §2.2 (decision C2 below).
- *PP §3.2.* It is the residue counterpart (an exact resolution modulo m gives the patch rule at m), with its route in full given §2.3. The filing keeps it there.
- *Other roadmaps.* `roadmaps grep` on main and at every open head finds no other roadmap with networks along lists of darts, grafting, decoder trees, spanned or thin tables along a list, mixing spaces, webs, the square-term crossing rule with integer errors, or interval trees from non-crossing chords. Search patterns are in the report.
- *The libraries.*
  - The pinned Mathlib has `AddDissociated`, `Finset.addSpan` and `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`. It has no bound 2^#Δ ≤ #G for a dissociated set (that bound is private in the collection's PatchCut.lean).
  - Tau Ceti has laminar families (`TauCeti.NestedOrDisjoint`, `Finset.Crosses`) and noncrossing partitions. It has no splitting lemma for compatible pairs and no tensor networks.

## Numbering used in this brief

**This target.** §§1–14 and their clauses are the filed numbering (packages/NoPatchRuleByDiagonalizationPartVI/filed.md). Part X's filing cites §1(b), the Comparison of §1 and §14(b). If the design renumbers into Layer.section ids, as Part I's design did, the README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by its filed numbers. At Part I's design (head 3d77636) they map as follows:

| Filed citation | Part I design |
| --- | --- |
| Part I §1 (the readings; φ dyadic) | 1.1 (readings, ω_φ, expansion) |
| Part I §4 (port maps, darts, partners, stubs, connectedness, flows along a list, Disk(G, l)) | Layer 2 opening text and 2.1, over ArithmeticTensorPricesPartII §8.1 (maps, the area identity) and PlanarPricesInPositiveCharacteristic §2.2 (flows exposed on a list) |
| Part I §6(a) (local rules, small at w, partition functions Z with legs) | 3.2 (local rules with integer weights; smallness includes weights in {−1, 0, 1}) |
| Part I §6(b) (pieces for s legs, exponent) | 3.2 (pieces; those of PlanarPricesInPositiveCharacteristic §2.3 are its instances) |
| Part I §6(c) (PR_φ, the bounds of pieces) | 3.2 (PR_φ; bounds from ArithmeticTensorPricesPartII §8.1) |
| Part I §12(b) (the failure of the crossing rule) | 5.2, which states the failure of PR_φ and points to AP2 §8.1 for the crossing form; the statement "CR fails" is AP2 §8.1's, and Part X §11 (per its filing) |

**Part II.** No design README exists yet. The filing cites Part II's filed numbers: §1(a) (area calculus), §1(b) (flows sum to zero, renaming), §1(c) (joins), §2(e) and the Comparison of §2. Part II's triage asks its design for a table from filed ids to its own. Part VI's design reads that table when it is written.

**PlanarPricesInPositiveCharacteristic.** The filing uses a stale numbering of PP (as the family's other filings do). At #7654:

| Filed | PP at #7654 |
| --- | --- |
| PP §2(a), the residue form of the step | §3.2 (an exact resolution modulo m gives the patch rule at m) |
| PP §2(a) "outline" in §14(c) (FF/Exact.lean) | §3.2 with §2.3 (statements (a)–(f)); §3.1 (exact resolutions) |
| (not cited by the filing) polygons, initial polygon, energy, thinness, spots and children, masks | §2.3 (definitions; (a), (b), (c), (e), (f)) |

**BooleanCircuitsAndBitArithmetic.** The filed "§4(d)(i)" (signed digits) is 4.4(i) of its accepted package: |z| ≤ 2^m gives digits in {0, 1} below m and top digit ⌊z/2^m⌋ ∈ {−1, 0, 1}.

## Generality decisions (binding on the design)

- **G1. The theorem in the form its proof gives.** The filed theorem (§14(b)) is the library's implication: CR implies the dyadic patch rule PR_φ of Part I 3.2, which asks for some M > 0 and L, H > 2M, with legs that are stubs. The route uses neither L, H > 2M nor that the legs are stubs (the initial polygon, filed §9, needs only distinct darts). State beside it, as a final target, the general form:
  - for every K, with M = 12000K + 3, for all L, H ∈ ℕ and all large w;
  - every port map with at most K vertices, rules small at w and s ≥ 1 distinct darts as legs;
  - has at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces meeting the bounds (K, M, L, H, w);
  - whose dyadic expansion equals Z at every x ∈ (ℕ²)^s.

  The partition function at legs that are darts is the evaluation of filed §2(a). The filed form stays a final target as filed. (I confirmed at the Lean term that the hypotheses L, H > 2M and the stub condition are bound and unused; see the report.)
- **G2. CR is ArithmeticTensorPrices §5.1's rule, in label form.**
  - Filed §1 writes the crossing rule CR with integer errors on labels below 2^w. ArithmeticTensorPrices §5.1 defines square terms, terms of height C and the two-error crossing rule over {0, 1}^w with Gaussian-integer errors (§3.1).
  - The two rules are equivalent:
    - ATP's rule gives CR, by real parts (the third bullet of ATP §3.1, which is AP2 §8.1, route step 1).
    - CR gives ATP's rule, since ℤ ⊆ ℤ[i] and the crossing tensor and square terms are carried by one bijection of labels at all four parties.
  - Therefore:
    - The design does not introduce a second crossing rule. It reads CR as ATP §5.1's rule with errors in ℤ (one change, the way PP §2.1 reads AP2 §8.1), and states the label/table form of filed §1(a)–(b) as a lemma.
    - It states the equivalence as a final target.
    - It states, beside filed §14(b), the corollary "the two-error crossing rule of ATP §5.1 implies PR_φ in the dyadic reading". That corollary is the form AP2 §8.1 consumes.
- **G3. Carriers are Part I's.** Local rules have integer weights, and |weight| ≤ 1 belongs to smallness (Part I 3.2). Networks (filed §2(a)) are port maps with such rules, and ev(A; l; ξ) is defined for every list l of darts. Part I 3.2's partition function is its instance at distinct stubs, which the filing says.
- **G4. Polygons on mixing spaces.**
  - The library's polygon is a separable kernel on a mixing space with a web of strands on the edges src ≤ tgt < N, loops included. A mixing space is a finite set with an operation mix_S subject to one axiom, mix_S(mix_S(x, y), mix_S(y, x)) = x.
  - PP §2.3 describes the states as having local parts at the sites that can be spliced along any set of sites. That is the product instance of a mixing space.
  - Following Part I's precedent of wide carriers with the supplier's notion as an instance (Part I Conventions, 3.2–3.4), the design:
    - states the general calculus of filed §7 on mixing spaces;
    - states that PP §2.3's polygons, smallness, load, energy, fat strands and spots are the instances;
    - writes the comparison clause by clause.
  - It writes no second definition of "polygon" with a different meaning.
- **G5. The general lemmas stay general**, as filed:
  - the signed family (filed §5(b)), for any finite X, T and any b, d;
  - the rectangle criterion (§5(c));
  - the splitting of compatible pairs for any relation χ on ℕ (§6(b));
  - the web calculus (§7(c)) for any N;
  - the precision calculus (§11(a));
  - the growth lemmas (§12(a)).
- **G6. No reading-generic step.** The dyadic step takes an approximate resolution (CR) and the residue step (PP §3.2) an exact one modulo m. The library proves them separately (PatchStraighten and PatchFinish against FF/Exact.lean), so no statement covers both, and none is introduced (as Part I D7 decided for readings). Filed §14(c) stays a comparison listing what PP §3.2's file uses of this part.
- **G7. Comparison, not supply: laminar intervals.**
  - For a < b and i < j, the pairs cross in the sense of filed §6(a) exactly when the half-open integer intervals [a, b) and [i, j) are neither nested nor disjoint. I checked this by enumeration for all pairs below 9 (report).
  - So χ is non-crossing iff the intervals [i, j) of its pairs with i < j form a laminar family in the sense of Tau Ceti's `TauCeti.NestedOrDisjoint`. A pair (a, b) is compatible iff [a, b) is nested-or-disjoint with each of them.
  - The design may state this as a Comparison of filed §6 (it explains why the positions in [a, b) appear in §6(c)). The splitting lemma itself is not in Tau Ceti.

## Corrections the design must make

- **C1. Part I locators.** Cite Part I's design numbering by the table above (1.1, 3.2, 5.2), and re-check it at the design's head when writing.
- **C2. What PP §2.3 already states: cite it, and write the complete routes.**
  - Filed §9 is PP §2.3(a). Filed §7(c)(v), read for polygons, is PP §2.3(b). The second clause of filed §8(b) is PP §2.3(c). Filed §10(b)–(c) are PP §2.3(e). Filed §14(a)(i)–(iii) are PP §2.3(f).
  - Write each as "PP §2.3(x) holds", with the complete route here, as Part II's triage did for (OL) and (SR) (its C3).
  - The pieces are Part I 3.2's (PP §2.3's are their instances).
  - The parts of these sections that PP does not state are this part's own:
    - the general web calculus (§7(c)(i)–(iv), and (v) for webs);
    - the first clause of §8(b) (spanning across compatible intervals);
    - the quad identities of §10(a);
    - legs that are darts in §9 (G1);
    - masks keeping the bounds of pieces (§14(a)(iv)).
- **C3. Thinness has two notions; keep them apart.**
  - PP §2.3 defines "thin at depth d" for a function of boundary values: representatives r_i and integers M(x, i) such that every choice of signs and exponent is realised by a piece with rules small at 3d + 2w.
  - Filed §4(a) defines "thin at depth d along l": representatives and a decoder on a sublist l, with splices. This is the notion the induction of §§4–6 needs.
  - At l = (0, …, s − 1), the filed notion gives PP's by the Finish of filed §3(c). The binary expansion of filed §4(d) needs no more than PP's notion.
  - The design gives the filed notion its own name (or states the implication as a lemma), so that "thin" does not carry two meanings across PP and this part.
  - The conclusion of filed §8(b) is then stated as PP §2.3(c) (PP's notion), through that lemma.
- **C4. P-closeness is ArithmeticTensorPrices §3.1's.**
  - Filed §11(a)'s "x is m-almost y" is, for reals, m-closeness of ATP §3.1 with the Gaussian integer taken in ℤ (ATP §3.1's third bullet). "Above" and "below" are its two halves.
  - ATP §3.1 already proves symmetry, monotonicity in m, and that sums of two pairs lose one unit. Filed §11(a)(ii) follows from these.
  - The design cites them and owns only:
    - (i), the strip lemma;
    - (iii), scaling by a factor above −k and below k;
    - (iv), sums over at most 2^k terms;
    - the approximations of §11(b)–(e).
  - It names the relation by ATP's word, or says that m-almost is ATP's m-closeness.
- **C5. The crossing rule (G2).** Filed §1's square terms, height C and contraction are ATP §5.1's ("a term of height C at width w"; load u + v). Cite them. The label form, with labels the numbers below 2^w rather than {0, 1}^w, is a restatement under one bijection, written as a lemma.
- **C6. PP's numbering.** "PP §2(a)" in the filing is PP §3.2 at #7654 (table above). Run `roadmaps overlaps PlanarPricesInPositiveCharacteristic` before submitting. At this triage no open pull request drops an id this target cites, and ATP §§3.1 and 5.1 are unchanged at the three open revisions of ArithmeticTensorPrices (#5447, #7134, #7654).
- **C7. The two additions stay additions.**
  - The filing writes two general statements as additions to roadmaps on main:
    - to AlmostPeriodicityAndBohrSets §5.2: a finite dissociated set Δ in a commutative group whose subset products lie in a finite F has 2^#Δ ≤ #F;
    - to SymbolicMethodAndCombinatorialClasses §6.1: a pair crossing no member of a non-crossing set splits at some m into two such pairs; hence every diagonal of a triangulation, and the side (0, N − 1), bounds a triangle of it.
  - Keep them as planned additions, each a new section at the end of its supplier's layer (AlmostPeriodicityAndBohrSets Layer 5; SymbolicMethodAndCombinatorialClasses Layer 6), with a sentence saying what it extends. Do not withdraw them into this roadmap's own sections. The board refuses withdrawing a filed addition (Part II's G4 precedent).
  - Both statements are correct as filed. I checked the splitting lemma, and the choice of m in its route, by enumeration over every non-crossing set drawn in 4000 random trials with N = 8 (report).
  - On *Needs* lines cite the layer form (the precedent of the board's package lanes); keep the exact new ids in prose.
- **C8. Lean locators.** Cite the collection's library by file and declaration at commit 25d68c0 (for example "PatchStraighten.lean (depth_lemma, straighten)"), not by line. Every filed line locator was checked at that commit and agrees (report), but lines move.
- **C9. Signed digits.** Filed §4(c) is BooleanCircuitsAndBitArithmetic 4.4(i), which fixes the digits (binary below m, top digit ⌊z/2^m⌋). Cite it. The filed route (the same digits by induction) may stay as a remark. BooleanCircuitsAndBitArithmetic must precede this roadmap in the merge order; it is at 541.

## Scope

This roadmap owns:

- **The crossing rule in label form** (filed §1): CR as ATP §5.1's rule with integer errors, its label/table form, its equivalence with ATP §5.1's rule (G2), and the Check that the clause D = 1 holds.
- **Networks** (filed §2):
  - evaluation along any list of darts;
  - "good along a list";
  - grafting two good networks along a pair of stubs, with goodness and smallness of the graft and the evaluation formula through an injective family of signals;
  - pieces from good networks with at most 3s vertices.
- **Boxes and decoders** (filed §3): one-vertex boxes and their evaluation; decoders for a function on a sublist of positions; leaf, fork and finish.
- **Spanned and thin tables along a list** (filed §4): splices; the leaf and fork of thinness; the binary expansion of a thin table into pieces with exponents e + k; wide thinness at depth 2ws for s ≥ 1.
- **Signed representatives** (filed §5): the signed family from a maximal dissociated set of rows modulo 2^(b+d+2), and the rectangle criterion for spanning. The size bound of dissociated sets is the addition to AlmostPeriodicityAndBohrSets Layer 5 (C7).
- **Interval trees** (filed §6): non-crossing relations, compatible pairs, splitting (the addition to SymbolicMethodAndCombinatorialClasses Layer 6, C7), and thinness from spanning across every compatible interval. Also the laminar comparison (G7).
- **Mixing spaces, strands and webs** (filed §7):
  - locality and separability, with their closure properties;
  - adding and splitting strands;
  - tags across a set of sites and the rectangle property;
  - the cut bound for pairs compatible with Fat_k;
  - the energy bound for webs.
- **The complete routes of PP §2.3**:
  - (a), the initial polygon (filed §9; legs any distinct darts, G1);
  - (b), the energy bound (filed §7(c)(v));
  - (c), thinness without fat crossings, with the spanning clause of filed §8(b) (filed §8);
  - (e), spots and children, with the quad identities of filed §10(a) (filed §10);
  - (f), masks, with (iv) (filed §14(a)).
- **Precision and approximation** (filed §11): the calculus beyond ATP §3.1 (C4); approximations (n, d) of a polygon by pieces; approximation from thinness; combination of approximations; the approximation at a spot from a resolution of the crossing.
- **Straightening** (filed §12): the growth lemmas; the depth lemma by induction on the energy in units of ⌊w/J⌋; straightening of every small polygon to an approximation (Aw, w), given CR.
- **Clipping and the exact expansion** (filed §13): clipping of exponents to [−Lw, Hw] with integer remainders; edge expansions at e = −Lw and e = Hw; the exact expansion into at most 2^w + 2(Mw + 1) pieces meeting the bounds.
- **The theorem** (filed §14(b)): CR implies the dyadic patch rule, with M = 12000K + 3. This is the complete route of AP2 §8.1(b). Also its general form (G1) and the ATP-form corollary (G2).
- **Written here** (as filed): the comparisons of §§1 and 2, the Checks, and §14(c) as a comparison.

Boundaries:

- *Stated elsewhere and cited.*
  - AP2 §8.1: the patch rule with its bounds, input (b) as a statement, route step 1, and the failure of the two-error crossing rule.
  - ATP §§3.1, 5.1: P-closeness and its calculus; square terms, terms of height C, the two-error crossing rule.
  - PP §2.3: the definitions of polygons, smallness, load, energy, fat strands, spots, pieces and thinness, and the statements (a), (b), (c), (e), (f).
  - PP §3.2: the residue step.
  - Part I 1.1 and 3.2: the dyadic reading and expansion; local rules, partition functions, pieces, PR_φ.
  - Part I 5.2: the failure of PR_φ, with the pointer to this part.
  - Part II filed §§1, 2(e): area calculus, boundary sums, renaming, joins, discs.
  - BooleanCircuitsAndBitArithmetic 4.4(i): signed digits.
  - Mathlib: dissociation and spans.
- *Not in this part* (as filed):
  - the residue form (PP §3.2);
  - the assembly of the inputs (Part I 5.1);
  - the failure of the crossing rule, which is AP2 §8.1's statement and Part X §11's final assembly;
  - AP2 §8.1's statement itself.
- *Not proved and not used:* drawing a disc; any surface. The "disc" of filed §2 is the area identity throughout, as in AP2 §8.1.

## Final targets

Notation as filed (packages/NoPatchRuleByDiagonalizationPartVI/filed.md, Conventions). Every locator is OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal; statuses are the filing's (T1: route complete from Mathlib, the cited roadmaps and earlier sections).

1. **The crossing rule in label form** (filed §1; G2, C5).
   - CR: for all A and D ≥ 1 there is C such that, for all large w, there are r ≤ 2^⌊w/D⌋ square terms of height C at width w such that, for all labels x_1, …, x_4 < 2^w, the indicator [x_1 = x_3 and x_2 = x_4] minus Σ_i 2^(e_i)·c_i(x) is within 2^(−Aw) of an integer multiple of 2^(Aw).
   - CR holds iff the two-error crossing rule of ATP §5.1 holds.
   - Lean: D/PatchCrossing.lean (Label, Table, Term, Term.contract, Term.Small, CrossingRule, NoCrossing). Status T1; the equivalence is written here.
2. **Grafting** (filed §2(b)–(c)).
   - Hypotheses: A good along l ++ (p) ++ r and B good along (q) ++ t.
   - The graft is good along l ++ t ++ r, and small at w when A and B are.
   - If every state of B sends at q a signal in the image of an injective Λ : I → signals, then ev(A ⋈ B) = Σ_(i∈I) ev(A; …, swap Λ(i), …)·ev(B; Λ(i), …).
   - A good network with #V ≤ 3s gives a piece for s legs with any exponent.
   - Lean: D/PatchNetwork.lean (Network, Legal, eval, Good, Joint.graft, Joint.good, Joint.small, eval_graft, rename, eval_rename, eval_ofFn, to_piece). Status T1.
3. **Decoders** (filed §3).
   - Boxes are good and small, with evaluation g(a) at f(a).
   - Leaf, fork and finish:
     - a leaf for g(x_k, i);
     - a fork giving M(x, k) = Σ_i (Σ_j g(i, j, k)·R(x, j))·L(x, i) on l ++ r;
     - a finish giving a piece for s legs with rules small at 3d + 2w and partition function Σ_i g(i)·L(x, i).
   - Lean: D/PatchDecoder.lean (box, good, small, eval, Decoder, leaf, fork, finish). Status T1.
4. **Thin tables** (filed §4(b), (d), (e); C3).
   - Spanned across (k) implies thin along (k).
   - Thin along l and r, with l and r disjoint, plus spanned across l ++ r, implies thin along l ++ r.
   - If τ is thin along (0, …, s − 1) and |τ| ≤ 2^n, then for every e ∈ ℤ there are pieces P_0, …, P_n with rules small at 3d + 2w and exponents e + k such that 2^e·τ = Σ_(k≤n) 2^(e+k)·Z_(P_k).
   - For s ≥ 1 every table is thin at depth 2ws.
   - Lean: D/PatchDecoder.lean (splice, Spanned, Thin, Thin.leaf, Thin.fork, exists_digits, Thin.expand, spanned_of_small_family, thin_wide). Status T1; signed digits are BooleanCircuitsAndBitArithmetic 4.4(i) (C9).
5. **Signed representatives** (filed §5(b)–(c)).
   - (b) For finite X, T and φ : X × T → ℤ with |φ| ≤ 2^b and (b + d + 2)·#T ≤ 2^d, at most 2^d rows span every row with coefficients in {−1, 0, 1}.
   - (c) A sum of #T separable tables, each bounded by 2^b, under the same inequality, is spanned at depth d across every list.
   - Lean: D/PatchCut.lean (dissociated_size, signed_family, spanned_of_decomp), with Mathlib `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`. Status T1, given the addition of C7.
6. **Interval trees** (filed §6(b)–(c)).
   - (b) The splitting of a compatible pair (a, b) with a + 1 < b, through the addition to SymbolicMethodAndCombinatorialClasses Layer 6.
   - (c) Suppose 1 ≤ s ≤ N, every chord of χ ends below N, χ is non-crossing, and τ is spanned at depth d across every compatible interval. Then τ is thin along (0, …, s − 1).
   - Lean: D/PatchCut.lean (Noncrossing, Allowed, Allowed.split, interval, thin_noncrossing). Status T1, given C7.
7. **The web calculus** (filed §7(c)).
   - (i) Separability under products, pull-backs, partial sums and indicator factors.
   - (ii) Adding and splitting strands.
   - (iii) The tag count and the rectangle property.
   - (iv) Σ d_e over the edges cutting [a, b) is at most load(a) + load(b) + N²k for every pair compatible with Fat_k.
   - (v) Energy ≤ N²·λ·N² when every load is at most λ. Read for polygons, this is PP §2.3(b).
   - Lean: D/PatchPolygon.lean (Space, Local, Separable, Strand, Web, add, split, tag, rect, Fat, inc, potential, thin_cut_bound, energy_le). Status T1.
8. **Thinness of small polygons without fat crossings** (filed §8(b); PP §2.3(c)).
   - Hypotheses: P small at C, N²k ≤ w and 2Cw + 100w + 2 ≤ 2^(35w).
   - eval is spanned at depth 100w across every interval compatible with Fat_k.
   - If moreover 1 ≤ s ≤ N and Fat_k is non-crossing, eval is thin at depth 100w along (0, …, s − 1). That gives PP §2.3(c), with complete route.
   - Lean: D/PatchPolygon.lean (Polygon, eval, Small, energy, eval_bound, interval_span, Small.thin). Status T1.
9. **The initial polygon** (filed §9; PP §2.3(a); G1).
   - Hypotheses: #V ≤ K, rules small at w, s distinct darts as legs.
   - Then s ≤ 4K, and some polygon with 4K sites, width w and s terminals, small at K, has eval = Z on boundary values.
   - Lean: D/PatchInitial.lean (Web.link, few_hits, Web.links, leg_bound, initial). Status T1.
10. **Uncrossing** (filed §10; PP §2.3(e)).
    - (a) For a < b < c < d < N, cross(p) − horiz(p) = 2(c − b)(N − (d − a)) and cross(p) − vert(p) = 2(b − a)(d − c). Hence u·horiz(p) + v·vert(p) + k ≤ k·cross(p) for u + v ≤ k.
    - (b) If Fat_k is not non-crossing there is a spot at width k, and k ≤ energy.
    - (c) A square term at width k ≤ w of height B gives a child, small at C + 4B + 4, with energy(Q) + k ≤ energy(P) and eval_Q = Σ_y κ·c_τ(α, β, γ, δ).
    - Lean: D/PatchUncross.lean (Quad, horiz_potential, vert_potential, drop, Spot, spot, floor, eval_test, contract, child). Status T1; the closed forms of (a) are written here (I checked both identities by algebra and on all 792 quads with N ≤ 11, report).
11. **Precision and approximation** (filed §11; C4).
    - (a)(i), (iii), (iv) beyond ATP §3.1.
    - (c) Approximation from thinness.
    - (d) Combination.
    - (e) Approximation at a spot.
    - Lean: D/PatchStraighten.lean (Below, Above, strip, Almost, scale, sum, Approx, Approx.of_thin, Approx.combine, Spot.approx). Status T1.
12. **Straightening** (filed §12).
    - (a) a·w + b ≤ 2^⌊w/D⌋ for all large w, and w ≤ 2D⌊w/D⌋ for D ≤ w.
    - (b) The depth lemma.
    - (c) Given CR, for all N, C, A and all large w, every polygon with N sites, width w and 1 ≤ s ≤ N terminals, small at C, has an approximation (Aw, w).
    - Lean: D/PatchStraighten.lean (eventually_exp, div_lower, depth_lemma, straighten). Status T1.
13. **Clipping and the exact expansion** (filed §13).
    - (a) Clipping.
    - (b) Edge expansion.
    - (c) Hypotheses: a polygon small at K with an approximation ((L + H)w, w), 1 ≤ s ≤ 4K, and 12000Kw + w + 2 ≤ Mw. Then it has an exact expansion into at most 2^w + 2(Mw + 1) pieces meeting the bounds (K, M, L, H, w).
    - Lean: D/PatchFinish.lean (clip, edge_expansion, Polygon.Approx.exact_expansion); D/PatchSpec.lean (Piece.Bounds); D/PatchLocal.lean (abs_partition_le). Status T1.
14. **Masks** (filed §14(a); PP §2.3(f) and (iv)). Masking keeps smallness. It is the identity on rules small at w. It turns Z into Z on fitting boundary values and 0 elsewhere. It keeps pieces and their bounds. Lean: D/PatchFinish.lean (Keeps, mask, mask_small, mask_id, Legal, to_bdy, partition_mask, Piece.masked, Piece.Bounds.masked). Status T1.
15. **Headline: CR implies the dyadic patch rule** (filed §14(b); the route of AP2 §8.1(b)).
    - CR implies PR_φ in the dyadic reading (Part I 3.2; AP2 §8.1), with M = 12000K + 3 > 0.
    - For all L, H > 2M and all large w, every patch with at most K vertices, rules small at w and s ≥ 1 distinct stubs as legs has at most 2^w + 2(Mw + 1) ≤ 2^(2w) pieces meeting the bounds, with Z(x) = Σ_j 2^(e_j)·Z_(P_j)(x) at every x ∈ (ℕ²)^s.
    - The threshold: w ≥ 1, 2Mw + 2 ≤ 2^w, and w beyond the threshold of target 12(c) at (4K, K, L + H).
    - Lean: D/PatchSpec.lean (CrossingImpliesPatch, PatchRule at the default dyadic flavour of D/Flavor.lean); D/PatchFinish.lean (CrossingImpliesPatch.assemblyStep). Status T1.
16. **The general form** (G1). For all K and L, H ∈ ℕ, the conclusion of target 15 for legs that are any s ≥ 1 distinct darts, with M = 12000K + 3 and the count 2^w + 2(Mw + 1). Here Z is the evaluation along the list of legs (filed §2(a)). Written here; T1 by the route of target 15, which uses neither L, H > 2M nor the stub condition.
17. **The ATP form** (G2). The two-error crossing rule of ArithmeticTensorPrices §5.1 implies PR_φ in the dyadic reading. By targets 1 and 15. Written here; T1. This is the implication AP2 §8.1's route needs. With Part I 5.2 it gives AP2 §8.1's statement, which is cited and not restated.

`Suggested.lean` states targets 15, 16 and 17, with target 1 (the equivalence), 12(c) (straightening) and 8. It may add the general lemmas 5(b), 6(b) and 10(a) if the carriers stay small. It uses simple definitions only. Port maps, local rules, partition functions, pieces and their bounds, PR in the dyadic reading, square terms, CR, mixing spaces, webs and polygons are restated under their suppliers' names, because a roadmap file cannot import another. It has no sorry'd data, and M = 12000K + 3 stays an unevaluated literal.

## Suppliers

- **The base (a board design, not yet in the merge order):** NoPatchRuleByDiagonalization:
  - 1.1 (the dyadic reading, ω_φ, expansion);
  - 3.2 (local rules with integer weights, smallness, partition functions, patches, pieces, PR_φ and the bounds);
  - 5.2 (the pointer to this part).

  This roadmap goes after it.
- **A sibling (target triaged, design not started):** NoPatchRuleByDiagonalizationPartII, filed §1(a)–(c) and §2(e) with the Comparison of §2. This roadmap goes after it.
- **Earlier in the merge order (open roadmap pull requests):**
  - ArithmeticTensorPricesPartII (#6991, position 517) §8.1: the patch rule and its bounds, input (b), route step 1.
  - PlanarPricesInPositiveCharacteristic (#7654, position 520): §2.3 (the definitions and statements (a), (b), (c), (e), (f)); §3.2 and §3.1 (comparison in filed §14(c)).
  - BooleanCircuitsAndBitArithmetic (accepted package, position 541): 4.4(i), signed digits.
- **On main:**
  - ArithmeticTensorPrices §3.1 (P-closeness and its calculus) and §5.1 (square terms, terms of height C, the two-error crossing rule).
  - AlmostPeriodicityAndBohrSets §5.3 (the same Mathlib lemma, comparison) and §5.2 (with the addition, C7).
  - SymbolicMethodAndCombinatorialClasses §6.1 (crossing diagonals, triangulations; with the addition, C7).
  - PlanarMaps §1.2, through Part II's addition (comparison of filed §2).
  - SpectralPointsOfPlacedTensors §9.1 (the crossing tensor and square terms), only through ATP §5.1.
- **Mathlib (confirmed at the pin):**
  - `AddDissociated` and `Finset.addSpan` (`Mathlib/Combinatorics/Additive/Dissociation.lean`);
  - `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`;
  - `ZMod`, `Filter.atTop`, `finsum`, `finprod`, `Int.floor` and integer division.
- **Tau Ceti (confirmed at the pin; comparison only):** `TauCeti.NestedOrDisjoint` (`TauCeti/Order/NestedOrDisjoint.lean`) and `Finset.Crosses` (`TauCeti/Data/Finset/Laminar.lean`), for G7. Tau Ceti has no tensor networks, decoders or crossing rule.

## Consumers

- **Part X (#40922).** Its filing cites this target's §1(b), the Comparison of §1 and §14(b) eight times, for the failure of the crossing rule in the dyadic reading (its §11). The design's id table must cover these three.
- **Part I 5.2.** It names Part VI as the route of AP2 §8.1(b).
- **ArithmeticTensorPricesPartII §8.1.** Its input (b) is target 15. Under the alternative of Part I's Risk 2 (moving ownership of the diagonal argument ahead of AP2), it would cite target 15 or 17 instead of a locator.
- **PlanarPricesInPositiveCharacteristic.**
  - §2.3(a), (b), (c), (e) and (f) have their complete routes here.
  - Its §3.2, the residue step, uses exactly the statements filed §14(c) lists: square terms and height, bounds of pieces, masks, the initial polygon, the thin decoder, the spot and child, the energy bound, and the growth lemmas.
- **Downstream.**
  - AP2 §8.1's statement (the failure of the two-error crossing rule) rests on input (b), and through it so do AP2 §§8.2–9.3 and their consumers. Among those consumers are ArithmeticTensorProductFormula and the collection's ExtendedRiemannHypothesis/Price/TensorHeight.lean (`noCrossing`), as the filing describes.
  - PP §3.3's second route also passes through AP2 §8.1, as round 2 of Part I's design review noted (its F01). So the end goals reached modulo a prime through that route rest on this part too.

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI, commit 25d68c0. Recorded in packages/NoPatchRuleByDiagonalizationPartVI/sources.toml.
  - Licence class `author-page`, certified, Apache-2.0. The library is machine-written and unrefereed; it is consulted as text, not built.
  - The key, commit and licence are the same as for Part I, Part II and PlanarPricesInPositiveCharacteristic.
  - Files restated, all in D: PatchCrossing, PatchNetwork, PatchDecoder, PatchCut, PatchPolygon, PatchInitial, PatchUncross, PatchStraighten, PatchFinish, PatchSpec, PatchLocal, Flavor and Final.
  - Cited for the uses in filed §14(c): ExtendedRiemannHypothesis/Price/TensorHeight.lean and AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/Exact.lean.
  - All were read through the sources service at that commit, and every file:line locator of the filed Source lines agrees there (report).
  - The filing names the repository's update of December 19, 2026. The family and its suppliers record commit 25d68c0, at which the locators agree.
- **No book or paper is cited**, as filed. The docstrings of PatchSpec.lean and PatchCrossing.lean name two write-ups of the collection ("Exponential approximate stabilizer rank and Pauli tests for product states"; "Robust Euclidean Tensor Costs and Coefficient Lower Bounds for Arithmetic Circuits"). Neither is in the repository's catalogue, and no statement needs them; as in Part I, neither is cited.
- **Roadmaps cited:** as under Suppliers.
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **A second home for PP §2.3 and AP2 §8.1(b).**
   - About a third of the filed text states, in its own words, what PP §2.3 already states: the definitions of polygons and the statements (a), (b), (c), (e), (f).
   - Filed §1 states, in a new form, what ATP §5.1 defines.
   - A review will flag every restated definition. The design must cite them and own only what Scope lists (C2–C5, G2, G4).
   - If PP or AP2 renumbers §2.3, §3.2 or §8.1 while this design is in progress, the citations must follow; run `roadmaps overlaps` on both before submitting.
2. **Two notions of thinness and two names for closeness (C3, C4).** Without a distinct name, the design would give PP's "thin" a second meaning, and ATP's P-closeness a second name ("almost"). Both are easy to fix and easy to miss.
3. **The base and a sibling are not settled.**
   - Part I's design is in review. Part II's design has not started, so its ids are the filed ones.
   - The design must read both at their heads when writing, and check that both enter the merge order after position 541 and before this roadmap.
   - It must follow the board's citation forms for a supplier that is only a board design: the bare form `Name id` on *Needs* lines and in *Dependencies* paragraphs at the package stage, if the section check reports an unknown name.
4. **The additions (C7).**
   - A design lane cannot write `additions/` files, and at the package stage the section check applies no addition. So citations of the new ids stay unresolved until the units are on main.
   - Cite the layer form on *Needs* lines, keep the exact ids in prose, and flag the staging to the maintainer rather than withdraw the additions.
   - The addition to AlmostPeriodicityAndBohrSets is in multiplicative form (its Layer 5 uses `MulDissociated`), while this part uses the additive form. The design states both readings.
5. **Direction of supply (as in Part I's Risk 2).**
   - AP2 §8.1 states (b) with a locator only, and PP §2.3 states its items with an outline. Their complete routes come later, in this family.
   - The citation graph has no cycle, but AP2's headline and PP §3.2–§3.3 can be formalised only after this part.
   - Moving ownership ahead of AP2 is a decision for the maintainers, not for this design.
6. **`Suggested.lean` size.** Target 15 needs port maps, local rules, partition functions, pieces with bounds, the patch rule, square terms and CR, all restated. Targets 8 and 12 need mixing spaces, webs and polygons as well. Elaboration cost and fidelity to the suppliers' wording are the formalisation risks. No carrier needs sorry'd data.
7. **Source quality.**
   - The library is machine-written, unrefereed and not pinned; only the commit fixes it. Every route of the filed text is written out (Status T1 throughout).
   - The triage checked these constants and identities:
     - the constants of §§8, 13 and 14 (M = 12000K + 3; 2Mw + 2 ≤ 2^w from w = 19 at K = 1);
     - the potential identities of §10(a);
     - the margin of §5(b);
     - the splitting lemma of §6(b).

     So nothing here rests on an unwritten step.
