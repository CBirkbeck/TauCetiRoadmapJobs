<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7911995577 -->
Review (codex) of 810fe93

Verdict: needs_changes

**Source independence:** 18 passages compared with 3 sources; no copied expression or reused source material found. Largest share OAI26lib, 12 of 24 target citations. Its cited module organization and Savage's contents were compared with the layers: independent, with the arithmetic dependencies stated above.

**Research link:** Savage (1998) places circuit size, depth and counting bounds in computational complexity; Batcher (1968) proves the network bounds used here. OAI26lib uses semantic derivations, pairwise helper columns, stable sorting and batched lookup in its tensor and number-theory developments. This rests on the source texts and the resolved ArithmeticTensorPricesPartII §8.1 comparison.

**Scope:** in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) covers the OAI26lib pairwise and record-application forms. The field is theoretical computer science with explicit theorems. Savage's author page confirms Addison-Wesley, 1998; Batcher's running heads confirm Spring Joint Computer Conference, 1968. Native words, finite types and comparator networks supply the lowest layers.

1. **F01** (P2) This design and NEXPNotSubsetPPoly both plan the Boolean-circuit carrier, evaluation and size.

   The comparison currently leaves two workers instructed to construct the same basic objects. In `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §1.1, lines 90–103, defines finite acyclic Boolean circuits, evaluation and gate-count size; Scope and ownership, lines 1115–1116, claims these objects. The open pull request #5466 states in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md`, Layer 1, line 15: “Define and check finite Boolean circuits, their evaluation, size”. Its Conventions, line 8, specify a designated output and size equal to the number of gates. The repaired comparison at lines 1137–1141 correctly observes that no basis is fixed there, but “Comparisons, stated in prose and not imported” at line 1135 settles neither ownership nor supply. The one-input identity, negation, and a shared conjunction have the same intended values and gate counts in both descriptions: 0, 1, and 1 gates respectively.

   Keep the general construction in §1.1, designate this roadmap as its supplier to NEXPNotSubsetPPoly, and reconcile that roadmap's Layer 1 with a citation instead of a second construction, with the supplier merging first. NEXPNotSubsetPPoly retains its language slices and circuit families. Alternatively, place the common carrier in that roadmap and cite it here, retaining only the genuinely additional generality. This is the ownership overlap noted, but not resolved, in the previous review; it is not a second copy of an existing roadmap on main.

2. **F02** (P2) At width zero, the carry-input adder is neither constant nor empty.

   The boundary convention would give an implementer the wrong semantic specification. The introduction to Layer 5, `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, line 557, says: “For n = 0 every map below is constant or empty and needs no gate.” In the carry-input map of §5.1, line 563, the two zero-width words have value 0, but the output is the one-bit word of value c. Thus c = 0 gives 0 and c = 1 gives 1; the output has length 1 and is nonconstant. This also agrees with `BitVec.carry_zero` in `Init/Data/BitVec/Bitblast.lean`, line 187, at the pinned toolchain.

   Replace the sentence by “At width zero, every output is a constant or an input source, so no gate is needed; the carry-input adder returns c.” The same two inputs then verify the repaired statement. The positive-width theorem and its gate bounds require no change.

**Summary.** The previous two findings are repaired, and the sampled arithmetic, encoding and sorting statements withstand the checks below. Two findings remain: the Boolean-circuit carrier has two roadmap owners, and the introduction to Layer 5 incorrectly calls the zero-width carry-input adder constant or empty. There are no small corrections and one format note.

## N01 — Use the stated zero-based indexing in the subfunction display.

In §1.2, line 133, write the output tuple as `(f(ρ(y))_(π(j)))_(j : Fin p′)`, or start at π(0) and end at π(p′ − 1). The current π(1), …, π(p′) uses one-based notation beside `Fin p′`. Make the same notational adjustment in target 1.2 of `design/plan.json`.

## Verified sound

The review read all 45 numbered units, their routes, Checks and dependencies, all target statements, APIs and tests in `design/plan.json`, and the three source-manifest entries. The baseline hashes in the plan match `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The design is new to main; there is no existing BooleanCircuitsAndBitArithmetic folder to preserve or duplicate. No supplier additions are declared. The reviewed design files and the author's manifest entries remain unchanged.

**Previous review, checked before the fresh pass.** Line references in this table are to the current design README.

| previous remark | status | repaired passage and verification |
|---|---|---|
| F01, summary hypotheses | repaired | Lines 24–25 now say “one output and at least one input or gate”; line 26 says “For n ≥ 1”. These agree with §§3.5, 5.1 and 5.3. The excluded instances still give an accepted empty pairwise condition with an empty table, and negative arithmetic bounds. |
| F02, rational denominator width | repaired | Line 789 begins “For a ≥ 0 and b ≥ 1”. Lines 793–796 specify sign extension, multiplication at lengths W and b, and keeping W low bits. At (a,b) = (1,1) the bound is 15; b = 0 is excluded and would give −9. |
| C01, basis attributed to NEXPNotSubsetPPoly | repaired | Line 1138 says “that roadmap fixes no basis”. Its Conventions and Layer 1 indeed name none. The distinct ownership issue is R01. |
| C02, unreadable consumers | repaired | Lines 1095–1096 say “The roadmaps of the first six entries are planned”. The entries now describe intended consumption, not purported existing statements. |
| C03, meaning of “Proved here” and missing formal-source locators | repaired | Lines 79–81 distinguish published sources from OAI26lib forms. Sections 9.1, 9.2, 10.1 and 10.4 now name the Reorder, Batch and LoadTag files and declarations. Those declarations were opened, with the differences checked below. |
| C04, option and sum codes | repaired | Lines 777–779 explicitly state the opposite option flag and the product-of-options sum encoding on 2 + w + w′ bits. DSL.lean, Codec.option and Codec.sum, give exactly those encodings. The added assertion about their bounds was recounted. |
| C05, unnecessary prerequisites | repaired | The Needs lines at 877 and 969 cite ComparisonSortingAndSelection §§4.1 and 4.2, without §8.2; line 317 makes §2.5 depend on §2.4. The routes use neither the removed arithmetic dependency nor the truth-table upper bound. The upper bound remains explicitly cited in the Check at line 324. |
| N01, bitonic wording | repaired | Lines 867–868 now say “remains so under every cyclic rotation”. The previous shared wording is gone. |
| N02, dated wording | repaired | Line 1108 begins “Roadmaps that meet these objects”; line 1167 says “at the toolchain of the pin”. |
| N03, indices and depth convention | repaired | Line 375 uses x_0 through x_(n−1); lines 107–109 distinguish longest-path depth from output depth and explain pruning unused gates. An output x with two unused successive negations has depths 0 and 2, becoming 0 and 0 after pruning. N01 records the remaining indexing slip elsewhere. |

The additional repairs to §§6.3, 7.2 and 8.1 also hold: they now require w ≥ 1, N ≥ 1 and w ≥ 1 respectively. The scan for the same missing-boundary pattern found R02. The changes to source comparisons, encodings and Needs lines were reviewed afresh rather than inherited from the earlier verdict.

**Seeded source sample.** None of the author's locators is marked unverified. All fifteen sampled targets were checked. “Derived” below means that the target claims a derivation here, not that an external source contains its exact constant. Savage's damaged extracted digits were checked against rendered pages: the printed pages are 46, 47, 60 and 77, not numbers inferred from extraction page markers.

| target | source or derivation checked | result |
|---|---|---|
| 1.2 Subfunctions | Savage, Definition 2.4.2, p. 46, and Lemma 2.4.1, p. 47; savage1998 lines 489–519 | Input fixing/identification and output deletion/permutation preserve the upper bounds. Repeated outputs are the design's immediate extension by selecting a wire more than once. |
| 1.4 Juxtaposition and parallel composition | Derived from §§1.1–1.2 by disjoint gate lists and output restriction | Exact constructed size s + s′, maximum output depth, and both lower bounds hold, including empty outputs and infinite least complexities. No external theorem is attributed. |
| 2.4 Counting circuits | Derived by the finite choices at lines 292–296; `Fintype.card_fun` | Two free constants give n + s + 1 possible gate sources and n + s + 2 output sources. The zero-gate count includes projections. |
| 2.5 Functions of large size | Derived from §2.4; Savage, Theorem 2.12.1, p. 77, lines 1992–1996, is only the stated asymptotic comparison | The source uses the standard basis, 0 < ε < 1 and its displayed threshold; its lower-order term is 2n². The design does not attribute its B₂ constant or threshold n ≥ 6 to that theorem. The source-proof issue below does not enter the design's independent count. |
| 4.4 Signed digits | Derived; `Int.mul_ediv_add_emod`, `Int.emod_nonneg`, `Int.emod_lt_of_pos` | Quotient/remainder at positive 2^m proves (i); the representation interval and the explicitly stated transfer rule give (ii)–(iii). No borrowed theorem number is claimed. |
| 5.1 Addition | Savage, Theorem 2.7.1, p. 60, lines 1082–1094; pinned `BitVec.adc` and `carry` | The source has size 5n − 3 and depth 3n − 2 over {∧,∨,⊕}. The design explicitly identifies this weaker source depth and gives its own 2n − 1 bound over B₂. Carry-input and arity-three versions are valid separate constructions. |
| 5.2 Subtraction with borrow | §5.1 and pinned `BitVec.getLsbD_sub`, `ult_eq_not_carry`, `ult_iff_lt` | Borrow has the stated polarity. The complemented-input identities do not make negation free: B₂ absorbs each required argument polarity in a binary gate. |
| 5.4 Equality | Derived from bit equalities and a balanced conjunction tree | The n ≥ 1 condition makes the n − 1 count meaningful; depth is 1 + ceil(log₂ n). |
| 5.7 Carry-free addition | §§4.4(iii), 2.1 and 1.4 | Six signed digits use twelve input bits. Two outputs for each of m + 1 positions give 2(m + 1)L(12), with depth Δ(12) = 21. |
| 6.3 Low bits of a product | §6.1 and `BitVec.toInt_mul` | The pinned lemma uses balanced remainder modulo 2^w. The interval hypothesis and w ≥ 1 yield the asserted ordinary integer product; overflowing products are not asserted equal. |
| 7.2 Encodings and validity tests | OAI26lib, Tensor/Diagonal/DSL.lean, Codec and Fast, lines 67–97; local constructions for the counts | Codec is injective with a finite bit-index type. Fast also bounds code length; the README only describes its cheap validity test, not an equivalence omitting that condition. The three numerical bounds are derived here. |
| 7.4 Fixed-point numbers and rationals | Local construction, §§4.2, 5.5, 6.1; `Rat.div_int_inj` | The library requires positive denominators and coprimality of numerator and denominator absolute values. Lowest terms with r ≥ 1 supplies them. The W-bit cross-products fit strictly inside the signed range. |
| 8.3 The bitonic merge | Batcher, p. 309, lines 363–431; OAI26lib, Shared/Batcher.lean, merge, pulse and sort_bits | Batcher includes cyclic rotation in the bitonic condition and gives h levels of 2^(h−1) elements. OAI's merge recurses on the minima and maxima of paired halves. The design's threshold-map argument proves the same statement for every linear order. |
| 8.5 Counts on words | Batcher, pp. 308–310, especially lines 530–565 and 677–679; ComparisonSortingAndSelection §4.5 | Both comparator counts and the depth h(h + 1)/2 agree. Multiplying by the compare–exchange bounds is the design's §8.2, not a claim that Batcher counts B₂ gates. |
| 9.2 The general bound | OAI26lib, HeckeWeil/Flats/Sort/Reorder.lean, Gates.reorder_wire, lines 154–171; local record comparison | The source bounds sorted data using sortCost, with different constants and no claim to the README's exact formula. The README says this. Its own bound follows from carrying L + w_d bits and testing the record order; zero-width keys and N = 1 cause no negative bound. |

Further source checks covered the revised citations. Reorder.lean, packet/key/route_data, lines 86–127, pads with copies of a record and proves the real outputs agree with `Tuple.sort`; §9.1 instead distinguishes padding positions and says so. Batch.lean, fill/deliver/deliver_batch and Gates.batch_wire, lines 16–72 and 119–166, gives forward filling and delivery from an earlier equal key; its global surjective table hypothesis implies coverage of the requested queries, while §10.1 proves the query-coverage variant directly. LoadTag.lean, ordered_iff and verify_iff, lines 43–74 and 193–196, tests stable order and equal values on equal addresses, without the README's tag; §10.4 explicitly records that distinction. DSL.lean, lines 141–156, confirms the two repaired code conventions. DSLLift.lean, JointPairs/lift, lines 139–140 and 205–208, requires a nonempty column type and q ≥ max(4,w), consistently with §3.5.

**Adversarial values.** These are small-instance checks and calculations, not a substitute for the general proofs. The earlier computed XOR minimality result is retained for unchanged §1.1; the other rows below were recomputed or recounted in this round. Exhaustive checks included 7,381 signed-digit pairs of lengths 0–4, 340 input pairs each for addition and subtraction at widths 1–4, and 131,628 Boolean inputs across the two sorting-network forms at h = 0–4. All reported bound subtractions below are ordinary integer subtractions, with the stated parameter ranges.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1 circuit conventions and least values | constants, identity, negation, XOR; unused gates | Constant and identity: C = D = 0; negation over B₂: 1 = 1, over {∧,∨}: ∞; XOR over the standard basis: C = 4, D = 3, versus 1 and 1 over B₂. Two unused negations with output x: output depth 0, whole-circuit depth 2, both 0 after pruning. | holds | R01 concerns ownership only |
| 1.2 subfunctions | identify the inputs of XOR; repeat an AND output | XOR(x,x) = 0, C = 0 ≤ 1; repeated AND outputs cost 1 ≤ 1 | holds | N01, notation |
| 1.3 composition | two negations | Output x; constructed size 2 = 1 + 1, least size 0 ≤ 2; constructed depth 2 | holds | none |
| 1.4 juxtaposition and parallel composition | duplicate AND; two independent ANDs; empty outputs | Shared outputs have C = 1 between max(1,1) = 1 and 1 + 1 = 2; duplicated construction has size 2 and depth 1 = max(1,1). Empty tuple has depth 0. | holds | none |
| 1.5 derivations | XOR on the diagonal subset; empty set of situations | On {(0,0),(1,1)} values are (0,0), a free constant: 0 steps versus 1 on the full square. On the empty set all signals coincide, so 0 steps suffice on both descriptions. | holds | none |
| 2.1 universal bound | n = 0,1,2,3,4,12 | L = 0,1,1,4,10,3070; Δ = 0,1,1,3,5,21. Recurrences give 2·1+2 = 4 and 2·4+2 = 10. Selector expansion gives 5 and 13 instead of 4 and 10. | holds | none |
| 2.2 decision-tree conversion | one query with leaves 0,1; constant leaf | One query computes x, C = 0 ≤ 3·1, D = 0 ≤ 2·1; leaf has 0 = 3·0 gates and depth 0 | holds | none |
| 2.3 change of basis | XOR; empty source basis and c = e = 0 | XOR: 4 ≤ 4·1 and 3 ≤ 3·1, both equalities. Without representability, negation would require 1 ≤ 0·∞ = 0. | holds with stated hypothesis | none |
| 2.4 circuit count | (n,s) = (0,0),(1,0),(0,1) | Actual function counts 2,3,2; upper bounds 2,3,192 | holds | none |
| 2.5 lower bound | n = 5,6,7,8,12,39; s = floor(2^n/(2n)) | log₂(count bound) = 34.341478,59.550065,113.744256,217.303838,3242.861507,489347486216.71185; compare 32,64,128,256,4096,549755813888. The n = 5 comparison fails as the Check says; all stated instances pass. | holds | none |
| 3.1 unique gate solution | one AND gate; no gates | For inputs 00,01,10,11, unique outputs 0,0,0,1; with no gates exactly one empty gate assignment for each input | holds | none |
| 3.2 solutions and inputs | one AND and output weight w(b) = b | Four solutions = four inputs; both output sums are 1; output-1 fibre has cardinality 1 on both sides | holds | none |
| 3.3 clauses | all eight assignments to x,y,v for v = x ∧ y | Both the four clauses and the gate equation accept exactly 000,010,100,111; the three merged clauses accept those same four assignments | holds | none |
| 3.4 cell checks | Q = {0,1,2}, q = 2, one cell, one time step, identity update, start 0; T = 0 | Code 00 is accepted and 11 rejected by both the run condition and local test. Bound is L(4) = 10, depth Δ(4) = 5. At T = 0 the only array passes and the test is constant 1. | holds | none |
| 3.5 pairwise form and repaired summary | XOR table, all sixteen proposed rows; n+s = 0 with output 0 | Pairwise test accepts 2 = table cardinality. Row (1,1,(1,0)) has singleton agreement but no (x₁,y₁) agreement. Empty-column case has pairwise condition true and membership false. | holds when n+s ≥ 1 | prior F01 repaired |
| 4.1 word equivalence | (1,1,0); empty word | Numeral and toNat both 3, not 6; empty word has 0 = 0 | holds | none |
| 4.2 signed words | w = 3, x = (1,0,1); n = 0 | toInt = 5−8 = −3; flipped numeral 1 = −3+4. One-bit signed range {−1,0} excludes 1; two bits include it. | holds | none |
| 4.3 offset code | m = 0 and m = 2 | Cardinalities 1 and 5; minimum widths 0 and 3; 5 > 2² = 4, and codes have numerals 0,…,4 | holds | none |
| 4.4 signed digits | lengths 1–4; carry-free lengths 0–4 | Representation intervals [−1,1], [−3,3], [−7,7], [−15,15]; multiplicities of value 1 are 1,2,3,4. Sums (1,1)+(1,0) give (0,0,1), value 4 = 3+1; (1,0)+(0,1) gives (1,−1,1), value 3 = 1+2. No digit-range or value failures in 7,381 pairs. | holds | none |
| Layer 5 zero-width sentence | n = 0, c = 0 and c = 1 | Outputs 0 and 1, both of length 1; gate count 0 in both cases | sentence false | R02 |
| 5.1 addition and repaired summary | widths 1–4, all input pairs; one-bit carry input | Gate counts 2,7,12,17 = 5n−3; depths 1,3,5,7 = 2n−1; output numeral always x+y. At x=y=c=1, output value 3 = 1+1+1; the stated carry bound is 5 gates, depth 3. | holds for n ≥ 1 | prior F01 repaired |
| 5.2 subtraction | widths 1–4, all input pairs; n = 2, x = 0,y = 3 | Low difference 1 and borrow 1 give 1−4 = −3 = 0−3; borrow equals [x<y] in all 340 pairs | holds | none |
| 5.3 comparison | one-bit pairs 00,01,10,11 | Strict comparison values 0,1,0,0 agree with ¬x ∧ y; weak comparison values 1,1,0,1. Both are one binary gate = 4·1−3. | holds | none |
| 5.4 equality | n = 1,2,3; equal and unequal inputs | Gate/depth pairs (1,1),(3,2),(5,3); equality tests 1 on x=x and 0 after changing one bit | holds | none |
| 5.5 signed arithmetic | widths 1,2,3; 3+1 at width 3 | Negation bounds 0,1,3 gates; −1 modulo 8 is 7, toInt −1. Sum numeral 4 has toInt −4, whereas integer sum is 4 outside [−4,4). | holds with range condition | none |
| 5.6 signed-digit conversion | m = 2,p = 0,q = 3 | Subtractor yields low numeral 1 and borrow 1; combined signed value 1−4 = −3 = num p−num q | holds | none |
| 5.7 carry-free circuit bound | m = 1 and 2 | 2(m+1)·3070 = 12280 and 18420 gates; depth 21 in both cases; digit values agree with the §4.4 row | holds | none |
| 6.1 multiplication | n = 1,2,3,4; one-bit product | Bounds 1,11,33,67 = 6n²−8n+3; one-bit outputs 0,0,0,1 equal the four integer products | holds | none |
| 6.2 division | n = 2,x = 2,d = 1 and 0 | At d=1, (q,r) = (2,0); at d=0 restoring gives (3,2), core gives (0,2). Bounds 38 and 41; masking adds 3 = 2n−1 gates. | holds | none |
| 6.3 low product and added width hypothesis | w = 1–4, all input pairs; w = 2 signed −1,−2 | At w=2, (−1)² = 1 and low result has toInt 1; (−2)² = 4 and low result has toInt 0, outside the promised range. All 340 pairs satisfying the range condition agree. At w=1, (−1)² is excluded. | holds | none |
| 7.1 lookup | n = 0; n = 1,w = 1,z = (0,1) | n=0 outputs z₀ with 0 = 3w(1−1) gates; n=1 gives output a and the selector construction uses 3 gates, depth 2 | holds | none |
| 7.2 validity and added N hypothesis | N = 1,3,4,5; n = 0 signed code | Minimal-width tests use 0,1,0,2 gates. At N=5, the truth set is numerals {0,1,2,3,4}. Signed two-bit test accepts 00,10,11 in least-significant-first notation and rejects 01, of value −2. N=0 would make the second bound −1. | holds for N ≥ 1 | none |
| 7.3 repaired source encodings | full w-bit code, w = 0,1,2; sum of two one-bit codes | Source option has 2,3,5 valid words among 2,4,8. Flipping its flag gives the README option. Sum test: two option tests plus XOR of flags and two conjunctions; bound (c+w+2)+(c′+w′+2)+3 = c+c′+w+w′+7. For c=c′=0,w=w′=1 it is 9; a direct test uses 5. | holds | prior C04 repaired |
| 7.4 rational and fixed-point repairs | (a,b) = (0,1),(1,1),(1,2),(2,2), and b=0 | W = 2,3,4,5, rational bounds 9,15,63,81. At b=0 they become −3 for a=0 and −9 for a=1. Cross-multiplication agrees with rational order on these finite ranges. Fixed a=b=1 gives 8 codes for −2,−3/2,…,3/2. | holds for b ≥ 1 | prior F02 repaired |
| 8.1 compare–exchange and added width hypothesis | w = 1,u = 1,v = 0; w = 0 | Formula gives (0,1) = (min,max); general bound 5 gates versus direct 2, depth bound 3. Numeral formula at w=0 would be −3 and is now excluded. | holds | none |
| 8.2 network realization | self-comparator on one wire; one nontrivial comparator | Self-comparator has network depth 1 but needs 0 Boolean gates; upper bounds remain nonnegative. At w=1 the nontrivial comparator uses at most 5 gates and depth 3, matching one factor of the formula. | holds | none |
| 8.3 merge and revised Needs | h = 0–4 rotation checks; specified four-wire inputs | Merge counts 0,1,4,12,32, depth h; all 372 tested rotations sort. (1,0,0,1) goes to (0,0,1,1); (1,0,1,0) goes to (0,1,0,1). h=0 is the induction base, not an extra claimed formula with negative exponent. | holds | none |
| 8.4 bitonic forms | h = 0–4, all Boolean inputs; i=5,g=1 | Both forms: comparator counts 0,1,6,24,80; depths 0,1,3,6,10. Every output equals its sorted input multiset. Partners at stages 0,1,2 are 4,7,1. | holds | none |
| 8.5 word sorting counts | h = 2 and 10 | Comparator counts (5,6) and (24063,28160), depths 3 and 55. For w=1,k=e=1 at h=2, circuit bounds are 25 and 30, depth 9. | holds | none |
| 9.1 stable order and revised source comparison | keys (1,0,1); one padding record | Sorted positions (1,0,2); sorted data (b,a,c). The alternative (1,2,0) gives the same keys but reverses the equal-key input indices. A flag-1 padding record is after all three real records. | holds | none |
| 9.2 general bound | N=4,h=2,w_d=1; w_k=0,1,2 and k=0,1,5; N=1 | General gate bounds 156,198,258. At w_k=1 the record test bound is 1+2+8+2 = 13 and 6·(13+4·5)=198. At N=1 with the empty network S=0, bound and required gates are 0. | holds | none |
| 9.3 numeral specialization | same three widths | Numeral bounds 150,198,246; at w_k=1 they agree, and at w_k=2 the difference is 12 = 6·(2·2−2). | holds | none |
| 10.1 batched lookup and added citations | table addresses (1,0), values (1,0), query 1; M=2,Q=1,w_a=w=1 | After sorting/filling/restoring, query value is 1 = d(1). h=2,S=6 gives Z₁=246,Z₂=246 and scan allowance 9, total 501. Source's coverage condition implies this instance. | holds | none |
| 10.2 totals | sorted keys (0,0,1), values (2,3,7); unsorted (0,1,0) with all values 1 | Sorted recurrence (2,5,7), final run values (5,7) equal totals. Unsorted recurrence (1,1,1) disagrees with key-0 total 2, as the Check says. | holds | none |
| 10.3 trace consistency | write(a,1),write(b,2),read(a,1), a<b, μ₀=0 | Stable address order (0,2,1) makes read value 1 equal its predecessor. Putting the read first gives expected value 0 ≠ 1. With w_a=1,w=2,T=3, adjacent-test bound is 18. | holds | none |
| 10.4 lookup order and value tests | two writes at addresses 1,0 then a read of address 1; all six permutations | Exactly one permutation passes both tests: (1,0,2), equal to stable sort of (address,tag); read value is 1=d(1). Replacing it by 0 fails the value test. Empty record list has one permutation and both conditions true. | holds | none |

The general proofs behind the tests were also checked: finite circuits can be pruned and composed without changing the model; the pairwise argument enforces each local wiring equation; signed-digit transfers satisfy s_i = 2t_(i+1) + u_i and exclude u_i+t_i = ±2; the circuit counts add only previously supplied components. For the counting estimate at n ≥ 8, the remaining logarithm is at most n, while the slack is at least 2^n/n, and n² < 2^n. The two small exceptions n=6,7 were computed separately. No bound claims an efficient circuit for an explicitly specified hard function.

**Library declarations opened at the pins.** Paths below are relative to the named library or to Lean's source tree. All occurrences of these names in the README and supplier contracts refer to the same declarations, not newer APIs.

| library file and line | declarations and content checked |
|---|---|
| `Mathlib/Logic/Equiv/Defs.lean:909` | `finTwoEquiv`: 0 maps to false, 1 to true. |
| `Mathlib/Logic/Equiv/Fin/Basic.lean:330` | `finProdFinEquiv`: (j,i) maps to i+w·j when the second factor has size w. |
| `Mathlib/Algebra/BigOperators/Fin.lean:577`, line 607 | `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`: numeral is the sum of f(i)m^i, least significant index first. |
| `Mathlib/Data/BitVec.lean:106` | `BitVec.equivFin`: ring equivalence to `Fin (2^m)`, using toFin/ofFin. Its inverse is used to turn a numeral into a word. |
| `Mathlib/Data/Fin/Tuple/Sort.lean:82`, lines 97, 180, 257 | `Tuple.sort`, `Tuple.monotone_sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`: the selected permutation orders by value and breaks ties by input index. |
| `Mathlib/Order/Monotone/Defs.lean:116` | `IsStable`: i ≤ j and equal values imply σ(i) ≤ σ(j); it is not mere sortedness. |
| `Mathlib/Data/Nat/Log.lean:336`, lines 388, 444 | `Nat.clog`, `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog`; the latter two require base >1, satisfied by 2. |
| `Mathlib/Data/Rat/Lemmas.lean:249` | `Rat.div_int_inj`: positive denominators and two coprimality hypotheses. |
| `Mathlib/Data/Fintype/BigOperators.lean:202` | `Fintype.card_fun`: cardinality of a function type is the power of the codomain cardinality. |
| `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743` | `Equiv.sum_comp`, generated by `to_additive` from `Equiv.prod_comp`: reindexing over a finite equivalence. |
| `Mathlib/Data/ENat/Defs.lean:21` | `ENat` is `WithTop ℕ`, allowing nonrepresentable functions to have complexity ∞. |
| `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57`, lines 64, 145, 162, 187, 193, 207 | `ComparatorNetwork`, `comparator`, `apply`, `apply_append`, `apply_comp_of_monotone`, `Sorts`, `sorts_of_sorts_bool`. Lists can contain reversed and self-comparators; no standardness or stability is built into the carrier. |
| `TauCeti/Combinatorics/ComparatorNetwork/Depth.lean:34`, line 52 | `wireDepth`, `depth`; self-comparators increment network depth even though their action is the identity. |
| `TauCeti/Combinatorics/DecisionTree/Basic.lean:64`, lines 78, 84, 241, 245 | `DecisionTree`, `eval`, `depth`, `decisionTreeDepth`, `decisionTreeDepth_le_iff`; false chooses the first subtree. Repeated queries are allowed. |
| `TauCeti/Logic/Propositional/Clause.lean:91`, lines 95, 105, 108 | `Clause`, `CNF`, `Models`, `Satisfiable`: finite clause/formula carriers, with Models and Satisfiable on clause sets via coercion. Literal truth is τ(l.1)=l.2. |
| `Init/Data/BitVec/Bootstrap.lean:20`, lines 22, 70, 149 | `testBit_toNat`, `getLsbD_ofFin`, `toNat_ofFin`, `toNat_neg`. |
| `Init/Data/BitVec/Lemmas.lean:575`, lines 656, 684, 766, 790, 2850 | `toInt_eq_toNat_cond`, `toInt_inj`, `toInt_ofInt_eq_self`, `toInt_lt`, `le_toInt`, `toInt_signExtend`. Sign extension to a smaller width is modular; the README's repetition of the top bit only widens. |
| `Init/Data/BitVec/Bitblast.lean:184`, lines 258, 311, 358, 553 | `carry`, `adc`, `add_eq_adc`, `getLsbD_sub`, `ult_eq_not_carry`; carry and borrow conventions agree with §§5.1–5.3. |
| `Init/Data/BitVec/Lemmas.lean:855`, lines 861, 3857, 4095 | `ult_iff_lt`, `slt_iff_toInt_lt`, `toInt_add`, `neg_eq_not_add`; signed addition uses balanced remainder. |
| `Init/Data/BitVec/Bitblast.lean:596`, line 660; `Init/Data/BitVec/Lemmas.lean:4266`, line 4325 | `mulRec`, `getLsbD_mul`, `toNat_mul`, `toInt_mul`; unsigned and signed readings are modular before the stated range arguments. |
| `Init/Data/BitVec/Bitblast.lean:1055`, lines 1100, 1108; `Init/Data/BitVec/Lemmas.lean:4670`, line 4766 | `divRec`, `udiv_eq_divRec`, `umod_eq_divRec`, `udiv_zero`, `umod_zero`; recursion comparisons require a nonzero divisor, and the total operations give quotient 0 and remainder x at zero. |
| `Init/Data/Int/DivMod/Bootstrap.lean:117`, lines 199, 203 | `mul_ediv_add_emod`, `emod_nonneg`, `emod_lt_of_pos`; every denominator here is the positive integer 2^m. |
| `Std/Sat/AIG/Basic.lean:358`; `Std/Sat/AIG/CNF.lean:905` | `Std.Sat.AIG`, `Std.Sat.AIG.toCNF_equisat`; the latter states equivalence of unsatisfiability, hence equisatisfiability. No claim to arbitrary-basis size bounds follows from it. |

**Supplier citations and direction.** Each changed section with a cross-roadmap need has its own row. The additional unchanged citations were resolved again on main; the source comparisons were also opened at their readable heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | yes, main, README line 363 | yes | Comparator orientation, self-comparators and standardness. |
| 2.2 | DecisionTreeComplexity §1.1 | yes, main, README line 67 | yes | Trees, evaluation, depth and least depth; realized by the pinned declarations above. |
| 3.3 | PropositionalSatisfiability §1.1 | yes, main, README line 70 | yes | Clause and model notions, with the same literal polarity. |
| 3.3, comparison | PropositionalSatisfiability §2.3 | yes, main, README line 232 | yes | Definitional Tseitin clauses and unique values on subformulas; this is a comparison, not a required new construction. |
| 8.2 | ComparisonSortingAndSelection §4.1 | yes, main, README line 363 | yes | Network action and wire depth. |
| 8.2 | ComparisonSortingAndSelection §4.2 | yes, main, README line 400 | yes | Sorting Bool implies sorting any linear order. |
| 8.3 | ComparisonSortingAndSelection §4.1 | yes, main, README line 363 | yes | Network carrier and depth. |
| 8.3 | ComparisonSortingAndSelection §4.2 | yes, main, README line 400 | yes | Monotone maps commute; its threshold-map argument applies to the rotation-closed input class. |
| 8.4 | ComparisonSortingAndSelection §4.1 | yes, main, README line 363 | yes | Networks and comparator direction. |
| 8.4 | ComparisonSortingAndSelection §4.2 | yes, main, README line 400 | yes | The zero–one principle. |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, main, README line 478 | yes | Odd–even sorter, size formula for h ≥ 2 and depth h(h+1)/2. |
| 9.1 | ComparisonSortingAndSelection §4.1 | yes, main, README line 363 | yes | A network output is a permutation of its input; action on ordered records. |
| 9.1 | ComparisonSortingAndSelection §4.2 | yes, main, README line 400 | yes | Sorting records follows from sorting Bool, as the repaired route now states. |
| Scope, comparison only | ArithmeticTensorPricesPartII §8.1 | yes, #6991, README line 683; derivability at line 690 | yes | Its width-w semantic derivations specialize §1.5 to B_max(4,w); no theorem of that roadmap is used as a prerequisite. |
| Scope, comparison only | NEXPNotSubsetPPoly Layer 1 | yes, #5466, README lines 13–28 | only the comparison | No basis is specified; the shared ownership is R01. |

The supplier-contract entries repeat these resolved sections, not additional interfaces. No upward citation, cycle or introduced supplier gap was found. The dependency check returned:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 64 roadmaps, 227 edges, 0 problem(s)

The section check returned:

    sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Duplication by object.** Searches covered the pinned libraries, the board packages, and the roadmap service's current main/open heads, using Boolean circuits, bitonic networks, signed digits, ripple circuits and size/evaluation objects, not just proposed names. The supplied board-package index contained no additional package heads. No dropped supplier id, conflicting revision of this roadmap, or second copy on main was found. Mathlib's native word arithmetic and stable sorting, Tau Ceti's comparator networks, decision trees and clause carriers, and Lean's AIG semantics are cited rather than rebuilt. The new statements concern arbitrary bases, circuit counts, signed-digit locality, bitonic networks and record applications. Arithmetic circuits over semirings have different operations and count input vertices; they are not this Boolean gate model. ArithmeticTensorPricesPartII's fixed-width derivability is an explicitly identified specialization of the arbitrary-basis semantic relation, not a second requested proof of its tensor theorems.

Overlap check: read NEXPNotSubsetPPoly, DecisionTreeComplexityPartII, PlanarPricesInPositiveCharacteristic, PropositionalSatisfiability, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. Shared objects: Boolean-circuit carrier/evaluation/size—two owners, unresolved in R01, proposed common owner this roadmap §1.1; comparator networks, zero–one principle and odd–even sorting—ComparisonSortingAndSelection §§4.1, 4.2, 4.5; clause carriers and formula Tseitin transformation—PropositionalSatisfiability §§1.1, 2.3; decision trees—DecisionTreeComplexity §1.1, used by its Part II; fixed-width derivability—ArithmeticTensorPricesPartII §8.1, with the arbitrary-basis extension here §1.5. PlanarPricesInPositiveCharacteristic and SatisfiabilityComplexity own no further shared circuit construction; AlgebraicCircuitsAndValiantsClasses owns its separate semiring circuit model. The third closest-roadmap list contained no entries.

**Completeness, headlines and formal-file checks.** All ten layers have dependency paragraphs and all 45 units have Needs lines. The repaired plan and README agree on their mathematical target statements and parameter ranges. No machine paths, admitted data, option overrides, executable implementation deliverable, or route-specific restriction was found in the reviewed design. Finite network constructions and small arithmetic recurrences here specify mathematical objects and bounds. Apart from R02, the Checks and surrounding explanatory claims inspected above have consistent values. No minimum number of Checks or particular heading layout was imposed.

The Summary's headline targets are universal circuits (§2.1), existence of large functions (§2.5), change of basis (§2.3), unique gate solutions (§3.1), the clause characterization (§3.3), the pairwise form (§3.5), addition and comparison (§§5.1, 5.3), multiplication and division (§§6.1, 6.2), network realization (§8.2), bitonic merge and sorting (§§8.3, 8.4), stable sorting with a gate bound (§9.2), and memory-trace consistency (§10.3).

This is a design, with no `Suggested.lean` or `metadata.toml`. Elaboration: **not available (this lane does not elaborate)**. Consequently there is no theorem to one-tactic-probe, no declaration to inspect with `#check @name`, and no import, padding, sorry-data or missing-headline defect in a Lean file to report. Proposed names in the plan are not presented as existing Lean declarations in the README. At package stage, the circuit headlines need an actual finite circuit definition; network statements already have native comparator-network carriers, and trace consistency can be stated on finite records with an ordered address type. No stand-in theorem is justified by this design review.

Downstream use: semantic derivability, taken from the consumer comparison with ArithmeticTensorPricesPartII §8.1, 4 clauses: signals on arbitrary Σ → §1.5; at most k steps with arity at most max(4,w) → §1.5 at Ω = B_max(4,w); free constant signals → §§1.1, 1.5; monotonicity/composition/union → §1.5 Laws. The source comparison uses the same quantifiers and costs.

Downstream use: pairwise checking of an encoded predicate, taken from the planned NoPatchRule consumers and OAI26lib DSLLift.lift, 5 clauses: finite derivation gives a circuit on coordinate bits → §1.5 Circuits; candidate is the encoding of an actual situation → §7.2 injective encoding and §1.5 restriction; helper columns hold gate arguments → §3.5; q dominates fan-in and the column type is nonempty → §3.5 hypotheses; pairwise agreement is equivalent to acceptance and the correct helpers → §3.5 and its induction. For a restricted input domain, the candidate must already be a valid encoded situation: subset inclusion alone would not prove the converse for arbitrary raw words.

Downstream use: stable sorting of finite records, taken from the Summary and planned ArithmeticTensorProductFormulaPartIV consumer, 5 clauses: N ≥ 1 and padding to 2^ceil(log₂ N) → Layer 9 and §9.1; a strict key-order circuit valid on Y×Y → Layer 9 and §8.1; sorting network on the padded size → §8.4 or ComparisonSortingAndSelection §4.5; tie-breaking by original position and data transport → §9.1 with `Tuple.eq_sort_iff`; explicit gate bound and numeral specialization → §§9.2–9.3. At N=3, keys (1,0,1) produce positions (1,0,2), distinguishing stability from sortedness alone.

**Wording, arrangement and scope.** Eighteen target passages were compared with source wording: §§1.1, 1.2, 1.3, 1.5, 2.5, 3.5, 4.2, 5.1, 5.5, 7.2, 7.3, 8.3, 8.4, 8.5, 9.1, 9.2, 10.1 and 10.4. No copied prose, source figure, exercise list or table was found. The repaired bitonic definition no longer repeats the earlier phrase. Formulae, standard names and Lean declaration locators account for the necessary common material.

Counting one citation to each work per numbered target gives 24 external source citations: OAI26lib 12, Savage 8, Batcher 4. OAI26lib's cited modules and declaration organization were opened: DSL puts codecs before their derivation-law proofs; DSLLift treats helper columns separately; the sorting modules have their own construction and cost APIs. The design does not reproduce those runs. It separates circuit algebra, counting, gate equations, integer representations, arithmetic and record applications. Savage's author-hosted contents and Chapter 2 organization were also compared: his counting and upper bounds follow arithmetic, whereas they precede it here and support local tests; gate clauses come from a different chapter. The arithmetic order that does coincide is supported by the explicit edges §5.2 → §5.1, §6.1 → §5.1 and §6.2 → §5.2. The independent layer structure is preserved after removing the unnecessary sorting-to-arithmetic dependencies.

Source independence: 18 passages compared with 3 sources; no copied expression or reused source material found. Largest share OAI26lib, 12 of 24 target citations. Its cited module organization and Savage's contents were compared with the layers: independent, with the arithmetic dependencies stated above.

Research link: Savage (1998) places circuit size, depth and counting bounds in computational complexity; Batcher (1968) proves the network bounds used here. OAI26lib uses semantic derivations, pairwise helper columns, stable sorting and batched lookup in its tensor and number-theory developments. This rests on the source texts and the resolved ArithmeticTensorPricesPartII §8.1 comparison.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) covers the OAI26lib pairwise and record-application forms. The field is theoretical computer science with explicit theorems. Savage's author page confirms Addison-Wesley, 1998; Batcher's running heads confirm Spring Joint Computer Conference, 1968. Native words, finite types and comparator networks supply the lowest layers.

## Not verifiable

- No Lean elaboration, one-tactic probe or elaborated-binder comparison was performed: this design has no Lean file and this lane does not elaborate.
- The six planned consumer roadmaps have no readable specifications here. Their proposed uses were checked as interfaces of this design, not as claims about completed consumer statements.
- OAI26lib was read as mathematical source text, including the cited definitions and theorem hypotheses; its development was not built or kernel-checked at these pins.
- Batcher's proceedings year and printed pagination were read from the paper; volume 32 was not independently confirmed beyond the supplied manifest. Savage's publisher and electronic-copy licence were verified on his own book page.
- The design author's personal identity is not specified in the review request, so a name-by-name comparison with source authors cannot be certified. No source was inferred to be the design author's own on that basis.

Automatic checks set aside as false positives: no current dependency or section finding was set aside. The earlier unresolved-library-name list does not establish missing declarations: the Lean-core declarations were opened at the pinned toolchain as recorded above. The current citation resolver reports no unresolved roadmap citations and explicitly skips external-library names; that skip was not treated as a successful library check.

## Source issues

- **Error** in savage1998 at the proof of Theorem 2.12.1, printed p. 77: the source says zero gates yield only the two constants; it should be n + 2 functions, including each input projection; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "810fe934b797e7c659f6af72a30c3792ec2e6704", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
