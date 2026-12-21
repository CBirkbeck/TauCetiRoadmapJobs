<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7913537160 -->
Review (codex) of 9fdf4d4

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources; no copied expression or reused source material found. Largest share OAI26lib, 12 of 24 source citations counted once per source per numbered target. Its module and declaration organization, and Savage's contents, were compared with the layers: independent. DSL places codecs before derivation laws, while this design separates circuit algebra from encodings; sorting is spread across a separate network module and record applications. Savage's arithmetic precedes his counting, unlike this design. The shared arithmetic order is forced by §5.2 needing §5.1 and §6.1 needing §5.1.

**Research link:** Savage (1998) connects circuit counts and depths with complexity theory; Batcher (1968) supplies the network theorems. OAI26lib uses the derivation, pairwise-column and sorting interfaces in tensor and number-theoretic developments, corroborated by ArithmeticTensorPricesPartII §8.1. This rests on the opened sources and the resolved roadmap comparison.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's unrefereed derivation, pairwise and record-application forms. The field is mathematical theoretical computer science. Savage's author page verifies Addison-Wesley, 1998; Batcher's running heads verify Spring Joint Computer Conference, 1968. Native finite types, words and comparator networks supply the base.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Several filed targets survive only as unstated specializations of stronger statements.

   A worker implementing just the design would not state all the results requested in the filed text of board issue 40689. In particular, its universal-circuit headline has been replaced: filed §1(b) requests, for n ≥ 1, the bounds 3·2^(n−1) − 2 and 2n − 1; `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §2.1, lines 224–226, states L(n) and Δ(n) instead. At n = 3 these are respectively (10,5) and (4,3). Both bounds are true, but the original theorem is absent. The design report's “Statements sharpened” explicitly records this substitution; neither repair report ties it to a finding that the filed statement was false.

   Keep the improvements and add the filed statements as explicit corollary targets, with their original hypotheses and constants, in the README and plan. This also applies to the following occurrences of the same pattern. Exact construction counts can be recorded as mathematical existence statements; the weaker bounds should not be relegated to Checks. At the numerical instances below the improved inequalities imply the filed ones, so this repair requires no abandonment of the author's improved results.

   | filed section, board issue 40689 | current place | filed statement to retain; current replacement |
   |---|---|---|
   | §1(b) | §2.1, lines 224–226 | Bounds 3·2^(n−1)−2 and 2n−1 for n≥1; now L(n), Δ(n). At n=3: 10,5 versus 4,3. |
   | §2(d) | §2.3, line 274 | B_r-to-B₂ factors 3·2^(r−1)−2 and 2r−1; now L(r), Δ(r). At r=3: 10,5 versus 4,3. |
   | §3(d) | §3.4, lines 407–410 | Cell bound T·#I·(3·2^((d+1)q−1)−2)+T·#I−1; now the L((d+1)q) bound. With T=#I=d=q=1: 4 versus 1. |
   | §4(d)(iii) | §5.7, lines 642–645 | Carry-free bound 2(m+1)(3·2^11−2), depth 23; now 2(m+1)(3·2^10−2), depth 21. At m=1: 24568 versus 12280. |
   | §5(e) | §5.5, lines 611–612 | Negation construction with 2w−2 gates for w≥2; now 2w−3. At w=3: 4 versus 3. |
   | §7(b)(i)–(ii) | §7.2, lines 746–750 | The minimum-width numeral test bound 4w−3 for N≥2 and signed-range bound 8n+11; now w−1 and n+3 in the applicable ranges. At N=5,w=3: 9 versus 2; at n=1: 19 versus 4. |
   | §8(a)–(c) | §§8.1–8.2, 8.5, lines 829, 846–848, 929 | The w≥1,e≥1 statements with depth e+2 and its network multiples, including the exact construction size for networks without self-comparators; now unrestricted-width/depth upper bounds using max(e,1)+2. State the filed specialization and construction count alongside these extensions. |
   | §9(b)–(c) | §§9.2–9.3, lines 979–995 | The odd–even-network bound with S(h)=0,1,((h²−h+4)2^(h−2)−1), outputting data and σ; now arbitrary-network bounds and an explicit bitonic instance. At N=4,w_k=w_d=1: the filed instance gives 5·33=165; the displayed bitonic instance gives 6·33=198. |
   | §10(b)(ii) | §10.2, lines 1037–1042 | Integer values and limits ℓ, with the run-end inequalities equivalent to the per-key inequalities; now arbitrary monoid values and an arbitrary predicate. Retain the ℤ/≤ corollary explicitly. For keys (0,0,1), values (2,3,7), limits (5,7), both filed conditions are true, with totals (5,7). |
   | §10(c) | §10.3, lines 1058–1060 | Bound (T−1)(2w_a+3w+2)+w for positive widths; now (T−1)(2w_a+3w)+w. At T=2,w_a=w=1: 8 versus 6. |
   | §10(d) | §10.4, lines 1074–1079 | The write-then-read trace is consistent for every initial memory iff every read is d(q_i). The design states the permutation tests, but omits this initial-memory corollary. One write of 1 followed by a read of 1 is consistent from either initial value 0 or 1. |
   | §11(b) | §2.5, line 308 | The large-function theorem for n≥7; now only the stronger n≥6 theorem. The n=7 Check does not retain the filed theorem as a target. |

2. **F02** (P2) The batched-lookup bound is larger than the filed bound.

   The quantitative guarantee of filed §10(a), board issue 40689, cannot be recovered merely by specializing the new hypotheses. In `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §10.1, lines 1024–1030, the first sort uses the address and an additional tag as its key, giving Z₁=S·(8(w_a+h+2)+4w−3). The filed first sort uses the address alone as key and carries the flag with the data, so its call to filed §9(b) gives Z₁=S·(8(w_a+h+1)+4(w+1)−3). The new allowance is larger by 4S. With M=Q=2, w_a=w=1, h=2 and the odd–even sorter S=5, the filed total is 185+205+12=402, whereas the new total is 205+205+12=422.

   Retain the filed theorem with its surjective table, positive widths and original Z₁,Z₂, alongside the query-coverage variant. For that theorem, stable sorting by address already puts table entries before queries, because all table positions precede all query positions; the flag can remain payload. On table addresses (1,0) and queries (0,1), the sorted positions are (1,2,0,3), and filling gives the requested values in their original query order. This restores the 402 allowance on the witness without changing the new variant's truth. Make the same distinction in target 10.1 of `design/plan.json`.

3. **F03** (P2) The output-satisfiability characterization omits constant outputs.

   The filed characterization covers every designated output, but the design no longer does. Filed §3(c), board issue 40689, gives the satisfiability characterization after asserting an output; §1 explicitly permits constant outputs. In `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §3.3, lines 380–381, and target 3.3 of `design/plan.json`, the characterization is restricted to outputs that are inputs or gates. No earlier finding authorizes dropping the other cases.

   Keep the present variable-output statement and add the two constant cases, applying the constant-literal simplification already described at lines 372–374: asserting output 1 adds no clause, and asserting output 0 adds the empty clause. For a circuit with no inputs and no gates, the gate CNF is empty and has one model; the two asserted-output CNFs then have respectively one and zero models. Their satisfiability agrees exactly with whether the output can be 1. This preserves the filed mathematics without asking for a literal on a nonexistent variable.

4. **F04** (P2) The filed bitonic supplier addition has been replaced by local ownership.

   This changes which roadmap supplies a filed construction. Filed §8, its Needs paragraph and its “Relation to the tree” paragraph, board issue 40689, assign the bitonic merge, sorter and partner-coordinate statements to an addition in ComparisonSortingAndSelection §4.6. In `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, lines 1123–1131, they are instead owned locally by §§8.3–8.4; `design/plan.json` has no corresponding supplier addition. The main `TauCetiRoadmap/ComparisonSortingAndSelection/README.md` has §4.5 at line 478 and no §4.6; line 656 excludes bitonic sorters. That exclusion is precisely what the filed addition proposed to extend, not evidence that the filed ownership instruction never existed.

   Carry the filed supplier addition and cite it, preserving the existing supplier's ids and using the authorized supplier-addition mechanism rather than replanning its existing layers. The design's wider rotation statement, mirror variant and other genuine additions may remain explicit extensions, with one owner each. The four-wire test gives six comparators and depth three in either location: this finding concerns fidelity and supply, not the validity of the network. The triage's different ownership choice is not a recorded correction of a false filed theorem or a maintainer decision supplied to this review.

5. **F05** (P2) Two filed comparison citations have lost their exact destinations.

   Readers cannot recover both filed comparisons with existing owners from the design's references. The “Relation to the tree” paragraph of the filed text, board issue 40689, names SatisfiabilityComplexity §5.2 and explains that filed §3(d) supplies the general cell-by-cell principle. `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §3.4, lines 399–422, contains no such comparison; its downstream paragraph at line 1114 refers only to unnamed treatments of circuit satisfiability. On main, `TauCetiRoadmap/SatisfiabilityComplexity/README.md`, §5.2, lines 612–631, does state the machine tableau, initial and final conditions, and bounded-cell transition clauses. The filed AlgebraicCircuitsAndValiantsClasses §1.1 comparison also loses its section locator at lines 1161–1162; that section, lines 97–116 on main, explicitly counts inputs and computes polynomials.

   Restore a sentence naming SatisfiabilityComplexity §5.2 as that comparison, outside the Needs paragraph: its Cook–Levin tableau is a machine-specific application, while §3.4 here checks a prescribed finite layered run. This carries the filed citation without creating a prerequisite or duplicating the Cook–Levin theorem. Restore AlgebraicCircuitsAndValiantsClasses §1.1 in the existing semiring-circuit comparison as well.

**Summary.** Changes are needed to carry the filed specification: several original targets have been replaced by generalizations or sharper bounds, the lookup bound is larger, and filed cases and roadmap references are missing or reassigned. The sampled mathematics, repaired zero-width convention, and dependency checks pass; the remaining action on the earlier circuit-ownership finding lies in another roadmap's pull request. There are five findings, no small corrections and no format notes.

## Verified sound

The review read the 45 numbered units, their routes and Checks, all 45 plan targets and 53 plan tests, the three manifest entries, the earlier review and both available repair reports. The plan pins agree with `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The design is absent from main and Completed; there is no second copy of an existing roadmap. No supplier addition is currently declared. The README, plan and author's manifest entries remain unchanged.

The unchanged mathematics was reviewed incrementally: the earlier round has actual numerical rows for all 45 units. Those rows were used for unchanged, unsampled material, with the new source sample, all repair passages, and the filed comparison examined afresh. A statement supported only by an earlier general assurance was not treated as computed evidence.

Previous findings, checked first:

| previous remark | status | current passage and verification |
|---|---|---|
| F01, circuit ownership | partly repaired; remaining external action settled for this package | README lines 1138–1140 now say “The Boolean circuit, its evaluation and its size are owned here (1.1), and NEXPNotSubsetPPoly is to take them from 1.1”. The added consumer appears at lines 1109–1111 and in the plan. Pull request 5466 still says “Define and check finite Boolean circuits, their evaluation, size” in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md`, Layer 1, line 15. The repair correctly identifies changing that other pull request and its merge order as outside this package's authorized files. I do not re-raise that settled portion; it is recorded for the human reviewers. |
| F02, width-zero carry | repaired | Lines 557–558 now say “At width zero every output is a constant or an input” and “the adder with a carry bit c returns c”. At c=0,1 the output is respectively 0,1, using zero gates. `BitVec.carry_zero`, `Init/Data/BitVec/Bitblast.lean:187`, states exactly that identity. |
| N01, output indices | repaired | §1.2, line 133, now uses π(0),…,π(p′−1), also in plan target 1.2. For p′=2 and π=(1,1), the two outputs are both the second output of f; p′=0 means the empty tuple. |

The added finite-basis paragraph at lines 1144–1146 is valid with its stated finiteness and completeness hypotheses: the maximum of the finitely many replacement sizes exists, and §2.3 applies. The same zero-width pattern was checked in Layers 5–7 and the new paragraph; no further false boundary assertion was found. The earlier indexing slip was not found elsewhere in a tuple indexed by Fin.

Seeded source sample: all fifteen requested targets were checked. No current locator is labelled unverified. A derived result below is not attributed to an external source that states its exact constants.

| target | locator or supplied derivation opened | outcome |
|---|---|---|
| 1.3 Composition | savage1998, Definition 2.4.1 and following inequalities, printed p.46; lines 480–487 | Cascading and both inequalities agree. Printed page and theorem number were read on the rendered page. |
| 1.5 Derivations | OAI26lib, Transcendence/Tensor/Diagonal/DSL.lean, Makes, weaken, trans, union | Constants are free; steps have arity at most max(4,w). The README correctly identifies a specialization of its arbitrary-basis relation. |
| 2.5 Functions of large size | §2.4's finite count; savage1998, Theorem 2.12.1, p.77, lines 1992–1996 | The cited theorem is the standard-basis asymptotic comparison, not the design's B₂ threshold. Its ε range and lower-order term 2n² agree; rendered p.77 was checked. |
| 3.2 Solutions and inputs | §3.1; `Equiv.sum_comp` at the pin | The bijection reindexes finite sums into any additive commutative monoid; no cancellation or injectivity of C is needed. |
| 3.3 Clauses | savage1998, proof of Theorem 3.9.7, p.133, lines 1964–1988; PropositionalSatisfiability §§1.1,2.3 | The printed gate clauses and equisatisfiability are as described. The arbitrary-basis equality of models is the local derivation. R03 is the omitted filed constant-output extension. |
| 3.5 The pairwise form | OAI26lib, Transcendence/Tensor/Diagonal/DSLLift.lean, JointPairs and lift, lines 139–140,205–208 | The source requires nonempty columns and q≥max(4,w), with repeated-bit input columns. These match the stated comparison; the README's q≥r version follows from its binary-column constraints. |
| 4.1 Words and numerals | `finTwoEquiv`, `finFunctionFinEquiv_apply`, `BitVec.equivFin`, core bit identities | The Fin equivalence uses the little-endian sum and its inverse recovers quotient/remainder digits. |
| 6.1 Multiplication | §5.1; `BitVec.mulRec`, `BitVec.toNat_mul` | ab partial products and b−1 a-bit additions give the stated bound. Widening prevents overflow in the full a+b-bit result. |
| 6.3 Low bits of a product | §6.1 and `BitVec.toInt_mul` | The library states balanced remainder modulo 2^w; the explicit signed-range hypothesis removes that remainder. |
| 7.3 Products, options and disjoint unions | OAI26lib, DSL.lean, Codec.prod, Codec.option, Codec.sum, lines 127–156 | The source option flag is 1 for an element; its sum uses two option blocks. The README now distinguishes these from its compact variant and explicitly carries the same bounds for the source codes. |
| 8.1 Compare–exchange | §5.3 and the displayed XOR exchange | Four gates per payload bit, sharing the XOR and mask, give the claimed size and depth. |
| 8.4 The bitonic sorting network | batcher1968, pp.309–310; OAI26lib, Shared/Batcher.lean, sort, sort_bits, sort_monotone, partner_local, partner_cross, phaseDirection, Layer.minSel | Sorting and counts agree. Source declarations at lines 89–98,352–376,414–446 and 559–628 have the stated directions and coordinate split. |
| 8.5 Counts on words | batcher1968, pp.308–310, especially lines 530–565,677–679; ComparisonSortingAndSelection §4.5 | Both comparator counts and the common depth agree. Boolean gate counts are obtained by §8.2, rather than attributed to Batcher. |
| 9.1 The key fact | OAI26lib, HeckeWeil/Flats/Sort/Reorder.lean, packet, key, route_data, lines 86–127; `Tuple.eq_sort_iff` | The source duplicates padding records; the README instead gives distinct padding positions and identifies this difference. Both put the real records in stable order. |
| 9.3 The numeral instance | §§8.1,9.1–9.2; little-endian representation | Position occupies the low bits and flag the high bit; L≥1 ensures the comparator bound is applicable, even for zero-width keys. |

Adversarial values follow. “Inherited” identifies an unchanged calculation already recorded numerically in round 2; all sample and repair rows were recomputed or recounted here. Network testing evaluated 131628 inputs across both forms at h=0,…,4, with no failure. Finite tests supplement the inspected derivations; they do not prove the universal assertions.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 conventions | constants, identity, negation, XOR; unused negations | Constant/identity C=D=0; negation over B₂ C=D=1, over {∧,∨} infinite; standard-basis XOR C=4,D=3 versus B₂ C=D=1. Output x with two unused negations: output depth 0 versus whole-circuit depth 2. | inherited values consistent | none |
| 1.2 repaired indices | π=(1,1), p′=2; p′=0 | Outputs (f₁,f₁), indexed 0,1; empty tuple has length 0. XOR(x,x)=0, so 0≤1 for its least size. | holds | N01 repaired |
| 1.3 | two negations | Composite output x; constructed size 2=1+1, least size 0≤2, depth 2≤1+1. | holds | none |
| 1.5 | XOR on the diagonal; empty situation set | On {(0,0),(1,1)}, output values (0,0), cost 0; on the square, XOR cost 1. On the empty set all signals coincide, and both costs are 0. | holds | none |
| 2.1 | n=0,…,7 | (L,Δ)=(0,0),(1,1),(1,1),(4,3),(10,5),(22,7),(46,9),(94,11); recurrence at n=3: 2·1+2=4. Filed n=3 bounds are 10,5. | improved theorem holds | R01 |
| 2.3 and added basis comparison | standard basis ↔ B₂; empty basis, c=e=0 | Replacement factors standard→B₂ are 1,1; XOR in reverse has 4=4·1 and 3=3·1. Without representability, negation would demand 1≤0·∞=0. | holds under stated assumptions | R01 retains filed r-dependent corollary |
| 2.4–2.5 | n=5,6,7,8,12; s=floor(2^n/(2n)) | log₂ count=34.341478,59.550065,113.744256,217.303838,3242.861507 versus 32,64,128,256,4096. At n=6 the integer count is 844025807411085312<2^64. | stated threshold works; n=5 estimate fails | R01 |
| 3.1–3.2 | one AND gate, output weight w(b)=b | Four inputs and four solutions; both sums are 1; both output-1 fibres have size 1. Zero gates give one empty gate assignment for each input. | holds | none |
| 3.3 | eight assignments for v=x∧y; constant outputs | The four-pattern and merged clauses accept exactly 000,010,100,111. Zero-input constant-output cases give 1 model when asserting 1 and 0 models when asserting 0. | present theorem holds; missing cases verified | R03 |
| 3.4 | T=#I=d=q=1, identity transition from 0 | New bound L(2)=1, filed bound 4; candidate next bit 0 is accepted and 1 rejected. | holds | R01 |
| 3.5 | all 16 XOR-table rows; no columns | Pairwise test accepts precisely (0,1,(0,1)) and (1,0,(1,0)), exactly the two table rows. With no columns and constant output 0, pairwise test=true, membership=false. | holds with n+s≥1 | none |
| 4.1 | word (1,1,0); empty word | num=1+2=3=toNat, not 6; empty word gives 0=0. | holds | none |
| 4.4 and 5.7 | inherited digit sums; m=1 bound | (1,1)+(1,0) produces (0,0,1), value 4=3+1; (1,0)+(0,1) gives (1,−1,1), value 3=1+2. New m=1 gate bound 12280, filed 24568; depths 21,23. | values agree | R01 |
| Layer 5 repair | n=0, carry c=0,1 | Output c=0,1 respectively, gate count 0 in both cases; outputs have width 1. | holds | F02 repaired |
| 5.1,5.3 | n=1,2; one-bit comparisons | Addition counts/depths (2,1),(7,3); at x=y=c=1, output value 3=1+1+1. Strict comparison on 00,01,10,11 is 0,1,0,0, with one gate. | inherited numerical construction checks retained | none |
| 5.5 | w=3, input 1 | Negation output numeral 7, signed value −1; new size 3 versus filed size 4. Signed 3+1 gives −4 rather than 4, which is outside the promised interval. | holds | R01 |
| 6.1 | n=1,2,3,4; a=2,b=1; x=y=3 at n=2 | Bounds 1,11,33,67; rectangular bound 2; full product 9=3·3 on four bits. At b=1 the top product bit is 0. | holds | none |
| 6.2 | n=2,x=2,d=1,0 | d=1 gives (2,0); restoring d=0 gives (3,2), core gives (0,2); bounds 38 and 41. | inherited and recounted | none |
| 6.3 | w=2, numerals 3 and 2 | 3·3 mod4=1, signed (−1)²=1; 2·2 mod4=0 whereas (−2)²=4, excluded by range. At w=1, (−1)²=1 is also excluded. | holds | none |
| 7.2 | N=5,w=3; signed n=1 | Validity accepts numerals 0,…,4, with 2≤9 gates; signed-range allowances are 4≤19. | current bounds consistent | R01 |
| 7.3 | full one-bit Y and Y′; zero-width singleton | Product accepts 4/4 words. Either option convention accepts 3/4 words; zero-width option accepts 2/2. Compact sum accepts 4/4 words; source two-option sum accepts 4/16. Source sum test uses 5≤9 gates. | holds; distinct encodings explicitly acknowledged | none |
| 8.1 | u=1,v=0,w=1 | a=1, XOR=1, mask=1, outputs (0,1)=(min,max); generic bound 5, direct circuit 2; depth bound 3. | holds | R01 retains filed specialization |
| 8.2 | one comparator; self-comparator | One comparator, w=k=e=1: bounds 5 gates, depth 3. Self-comparator action is identity, requiring 0 gates, while its network depth is 1. | holds as upper bounds | R01 construction-count clause |
| 8.3–8.4 | h=0,…,4, both sorter forms; i=5,g=1 | Comparator counts 0,1,6,24,80; depths 0,1,3,6,10; 0 failures in 131628 inputs. Partners are 4,7,1 for j=0,1,2. Four-wire merge sends 1001→0011 and 1010→0101. | holds | R04 is ownership only |
| 8.5 | h=2,10 | Odd–even/bitonic counts (5,6),(24063,28160), depths 3,55; w=k=e=1,h=2 gives gate bounds 25,30 and depth 9. | holds | R01 depth specialization |
| 9.1 | keys (1,0,1), (0), (0,0,0,0) | Output positions (1,0,2), (0), (0,1,2,3), equal to stable sorting; alternative (1,2,0) reverses the equal-key indices. | holds | none |
| 9.2–9.3 | N=4,w_k=w_d=1; N=1 | Record length L=4; general comparison 1+2+8+2=13, total 6(13+4·5)=198; numeral total 6(32+4−3)=198. Odd–even instance 5·33=165. Empty network at N=1 gives 0 gates. | holds | R01 |
| 10.1 | M=Q=2,w_a=w=1,h=2,S=5 | Filed Z₁=185, new Z₁=205, both Z₂=205 and scan=12; totals 402 versus 422. Addresses (1,0), queries (0,1) sort to positions (1,2,0,3). | new theorem true but weaker cost | R02 |
| 10.2 | keys (0,0,1), z=(2,3,7); unsorted 010, z=(1,1,1) | Sorted recurrence (2,5,7), run totals (5,7); unsorted recurrence (1,1,1) versus key-0 total 2. | holds | R01 retains integer-limit corollary |
| 10.3–10.4 | write(a,1),write(b,2),read(a,1); all six orders for writes at 1,0 and read at 1 | Stable order (0,2,1) gives read 1=1; an unstable order gives expected 0≠1. In the lookup example exactly (1,0,2) passes both tests. T=2,w_a=w=1 allowances are 6 versus filed 8. | holds | R01 |

The remaining unchanged computed rows of round 2 cover §1.4 (shared AND, least size 1 between 1 and 2), §2.2 (one-query tree: 0≤3 gates, 0≤2 depth), §4.2 (signed 5−8=−3 and flipped value 1), §4.3 (five values require three rather than two bits), §5.2 (0−3=1−4 at width two), §5.4 (n=3 gives five gates and depth three), §5.6 (borrow is the signed top bit), §7.1 (zero-bit address returns its only word with zero gates) and §7.4 (rational comparison bounds 9,15,63,81 at the stated small widths). Their hypotheses and formulas are unchanged.

Pinned declarations opened in this round are recorded below. File paths are relative to the named library or Lean source tree; no newer APIs were substituted.

| file and line | declarations and content checked |
|---|---|
| `Mathlib/Logic/Equiv/Defs.lean:909`; `Mathlib/Algebra/BigOperators/Fin.lean:577`,607; `Mathlib/Data/BitVec.lean:106` | `finTwoEquiv`, `finFunctionFinEquiv`, its application formula, `BitVec.equivFin`: 0↔false, 1↔true, little-endian sum, inverse quotient/remainder digits. |
| `Mathlib/Data/Fin/Tuple/Sort.lean:82`,97,180,257; `Mathlib/Order/Monotone/Defs.lean:116` | `Tuple.sort`, `monotone_sort`, `eq_sort_iff`, `isStable_sort`, `IsStable`; sortedness alone does not determine the permutation when values tie. |
| `Mathlib/Data/Nat/Log.lean:336`,388,444 | `Nat.clog`, `clog_le_iff_le_pow`, `le_pow_clog`; base>1 is supplied by base 2. |
| `Mathlib/Data/Rat/Lemmas.lean:249` | `Rat.div_int_inj`: positive denominators and coprimality are required and present. |
| `Mathlib/Data/Fintype/BigOperators.lean:202`; `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743`; `Mathlib/Data/ENat/Defs.lean:21` | `Fintype.card_fun`; `Equiv.sum_comp` generated by `to_additive`; `ENat = WithTop ℕ`. |
| `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57`,64,145,162,187,193,207; `Depth.lean:34`,52 | Network carrier, comparator, application/concatenation, monotone transport, Sorts, zero–one principle, wire depth and depth. Reversed and self-comparators are allowed; stability is not a field. |
| `TauCeti/Combinatorics/DecisionTree/Basic.lean:64`,78,84,241,245 | Trees, evaluation, depth, least depth and its characterization; false selects the first subtree. |
| `TauCeti/Logic/Propositional/Clause.lean:91`,95,105,108 | Clause, CNF, Models, Satisfiable; a literal is true when the assignment equals its Boolean polarity. |
| `Init/Data/BitVec/Bootstrap.lean:20`,22,70,149 | `testBit_toNat`, `getLsbD_ofFin`, `toNat_ofFin`, `toNat_neg`. |
| `Init/Data/BitVec/Lemmas.lean:575`,656,684,766,790,2850 | Signed numeral formula, injectivity, range, `toInt_ofInt_eq_self`, `toInt_signExtend`. Repeating the sign bit widens; arbitrary narrowing would give a remainder. |
| `Init/Data/BitVec/Bitblast.lean:184`,187,258,311,358,553 | Carry, `carry_zero`, adc, addition and subtraction identities, unsigned comparison through complemented carry. |
| `Init/Data/BitVec/Lemmas.lean:855`,861,3857,4095 | Unsigned/signed comparison, signed addition modulo the width, negation by complement and addition. |
| `Init/Data/BitVec/Bitblast.lean:596`,660,1055,1100,1108; `Init/Data/BitVec/Lemmas.lean:4266`,4325,4670,4766 | Multiplication recursion and bit identity, division recursion with nonzero divisor, unsigned and signed multiplication remainders, and the quotient/remainder convention at divisor zero. |
| `Init/Data/Int/DivMod/Bootstrap.lean:117`,199,203 | Euclidean quotient/remainder identities; 2^m is positive. |
| `Std/Sat/AIG/Basic.lean:358`; `Std/Sat/AIG/CNF.lean:905` | AIG and its CNF unsatisfiability equivalence, used only for the comparison. |

Supplier citations were resolved again. All supplier targets below exist on main; the open PropositionalSatisfiability revision was also read for overlap. The repair adds no new cross-roadmap Needs edge.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | main, README:363 | yes | Comparator orientation and standardness. |
| 2.2 | DecisionTreeComplexity §1.1 | main, README:67 | yes | Trees, output, depth and least depth. |
| 3.3 | PropositionalSatisfiability §1.1 | main, README:70 | yes | Clauses, models and satisfiability. |
| 3.3 comparison | PropositionalSatisfiability §2.3 | main, README:232 | yes | Formula Tseitin transformation, unique subformula values. |
| 8.2 | ComparisonSortingAndSelection §4.1 | main, README:363 | yes | Network action and depth. |
| 8.2 | ComparisonSortingAndSelection §4.2 | main, README:400 | yes | Zero–one principle. |
| 8.3 | ComparisonSortingAndSelection §4.1 | main, README:363 | yes | Network carrier. |
| 8.3 | ComparisonSortingAndSelection §4.2 | main, README:400 | yes | Monotone transport and threshold argument. |
| 8.4 | ComparisonSortingAndSelection §4.1 | main, README:363 | yes | Networks and comparator direction. |
| 8.4 | ComparisonSortingAndSelection §4.2 | main, README:400 | yes | Reduction to Boolean inputs. |
| 8.5 | ComparisonSortingAndSelection §4.5 | main, README:478 | yes | Odd–even construction and counts. |
| 9.1 | ComparisonSortingAndSelection §4.1 | main, README:363 | yes | Permutation of inputs, sorted rearrangement. |
| 9.1 | ComparisonSortingAndSelection §4.2 | main, README:400 | yes | Sorting for arbitrary linear orders. |
| Scope comparison | ArithmeticTensorPricesPartII §8.1 | pull request 6991, README:683,690 | yes | Fixed-width semantic derivability is the stated specialization; no theorem imported. |
| repaired Scope/consumer | NEXPNotSubsetPPoly Layer 1 | pull request 5466, README:13–28 | description yes; adoption pending | One-output carrier and Checks agree. The other head still plans construction, as recorded above. |

The supplier-contract entries repeat these interfaces. No upward edge, section cycle or introduced gap was found. The dependency check returned:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 65 roadmaps, 230 edges, 0 problem(s)

The section check returned:

    sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Duplication was searched by Boolean circuits, bitonic networks, signed digits, carry-free arithmetic and memory traces in the pinned libraries, main, open heads and the board-package index. Native words, sorting permutations, comparator networks, decision trees and CNF are imported. The semiring circuits in `TauCeti/Computability/AlgebraicCircuit/Basic.lean` evaluate to polynomials and count inputs, so they do not duplicate this carrier. There was no conflicting revision of this roadmap, dropped cited supplier id or revision-only cited id. The board-package index listed no additional package heads to inspect.

Overlap check: read NEXPNotSubsetPPoly, DecisionTreeComplexityPartII, PlanarPricesInPositiveCharacteristic, PropositionalSatisfiability, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses, covering all three closest-roadmap lists. Boolean circuit/evaluation/size: this design names §1.1 as owner, with adoption still pending in NEXPNotSubsetPPoly; comparator carrier, zero–one principle and odd–even sorting: ComparisonSortingAndSelection §§4.1,4.2,4.5; clause and formula-Tseitin objects: PropositionalSatisfiability §§1.1,2.3; decision trees: DecisionTreeComplexity §1.1, consumed by its Part II; fixed-width derivability: ArithmeticTensorPricesPartII §8.1, with the arbitrary-basis extension here §1.5. PlanarPricesInPositiveCharacteristic consumes that derivability and owns no additional circuit construction; SatisfiabilityComplexity owns the machine tableau; AlgebraicCircuitsAndValiantsClasses owns the different semiring model. Filed bitonic ownership is R04.

The Summary's headline list is: universal circuits (§2.1), large functions (§2.5), change of basis (§2.3), gate solutions/CNF/pairwise form (§§3.1,3.3,3.5), addition/comparison (§§5.1,5.3), multiplication/division (§§6.1,6.2), network realization (§8.2), bitonic merge/sort (§§8.3–8.4), stable sorting (§9.2), and memory consistency (§10.3). This is a design with no `Suggested.lean` or `metadata.toml`. Elaboration: **not available (this lane does not elaborate)**. No one-tactic or `#check @name` probe applies to an absent Lean file. At package stage the native comparator-network statements are statable; circuit statements need their simple finite carrier, and trace consistency needs finite record definitions. There is no license here to replace a headline by a stand-in. Proposed plan API names were not mistaken for already declared Lean names.

Downstream use: semantic derivability, from the ArithmeticTensorPricesPartII comparison, 4 clauses: arbitrary situation set → §1.5; arity≤max(4,w) and at most k steps → §1.5 with that basis; free constants → §§1.1,1.5; weakening, composition and union → §1.5 Laws. This agrees with the resolved §8.1 specialization.

Downstream use: pairwise checking, from the planned NoPatchRule consumers, 5 clauses: finite circuit from derivation → §1.5; encoded legitimate situations → §7.2 and restriction in §1.5; helper columns → §3.5; sufficient column width and nonempty columns → §3.5 hypotheses; acceptance and correct helpers iff pairwise agreement → §3.5 with §3.1. Arbitrary invalid raw input codes are not silently identified with legitimate situations.

Downstream use: stable sorting of records, from the Summary and planned ArithmeticTensorProductFormulaPartIV consumer, 5 clauses: N≥1 and padded size → Layer 9; strict key comparison valid on Y×Y → Layer 9 and §8.1; sorting network → §8.4 or ComparisonSortingAndSelection §4.5; tie-breaking and payload transport → §9.1 and `Tuple.eq_sort_iff`; gate bound → §§9.2–9.3. The filed odd–even specialization must additionally be retained as R01 requests.

Filed text: 11 sections compared; departures: R01, R02, R03, R04, R05.

## Filed text

All rows refer to the filed text of board issue 40689. “Corrected” below identifies the mathematical repair already verified, rather than demanding restoration of a false boundary sentence. The earlier repair reports do not contain the requested per-section fidelity tables; their explicitly identified changes were nevertheless checked against their findings.

| filed section | design place | disposition |
|---|---|---|
| §1 | §§1.1,1.5,2.1,2.2 | Circuit conventions, derivations and trees reworded/moved; source depth difference explained. Universal numerical theorem NOT CARRIED in its filed form: R01. |
| §2 | §§1.2–1.4,2.3 | Circuit operations carried; arbitrary-basis substitution carried with representability hypothesis. Original B_r numerical factors NOT CARRIED: R01. |
| §3 | §§3.1–3.4 | Unique solutions, sums and the CNF model equation carried. Cell bound replaced: R01. Constant-output assertion cases missing: R03. Machine-tableau comparison missing: R05. |
| §4 | §§4.1–4.4,5.7 | Word/signed facts carried through the named pinned APIs and the local word equivalence; signed digits carried. Original carry-free gate/depth bound missing: R01. |
| §5 | §§5.1–5.6 | Arithmetic maps and the other bounds carried. Negation count replaced: R01. Zero-width carry convention corrected: previous F02, now c rather than a constant. |
| §6 | §§6.1–6.3 | Carried, with the correct w≥1 range; total core division is an addition. The top zero bit for a one-bit multiplier follows directly from the stated full product on a+1 bits. |
| §7 | §§7.1–7.4 | Lookup, encodings, fixed point and rationals carried; source option/sum encodings explicitly retained by the final paragraph of §7.3, beside the new codes. Original validity-test bounds missing: R01. Positive denominator width retained. |
| §8 | §§8.1–8.5 | Network mathematics carried in wider forms; filed specializations/construction counts require R01. Supplier assignment NOT CARRIED: R04. |
| §9 | §§9.1–9.3 | Stable record theorem carried in a general form; the explicit filed odd–even bounds require R01. The extra sorted-key output is an addition. |
| §10 | §§10.1–10.4 | Lookup bound changed: R02. Integer limits, original trace count and the initial-memory corollary require R01. For writes before reads, sorting by (address,tag,position) and by (address,position) gives the same order, since tag is nondecreasing in original position; that aspect is a rewording, not a different result. |
| §11 | §§2.4–2.5 | Function count carried. Promotion of the n=6 Check replaces the n≥7 theorem: R01. |

No theorem has been made conditional on a conjecture. The filed T1 meaning—routes from preceding results and libraries—is preserved in the design's intended theorem status. Rearrangement into ten layers is not itself a finding: this is a new roadmap, and the circuit algebra before bounds is mathematically motivated.

## Beyond the filed text

The additions are the arbitrary-signal laws and pullback, exact least-depth juxtaposition equality, stronger numerical bounds, minimality of offset-code length, total core division, more general validity-test widths, compact option/sum encodings, the rotation-closed merge and mirror sorter, arbitrary-network record bounds and sorted keys, query-coverage lookup, and monoid/predicate totals. The pairwise helper-column theorem is also added. These were checked as additions; their truth does not remove the need to retain the filed targets.

Source independence: 16 passages compared with 3 sources; no copied expression or reused source material found. Largest share OAI26lib, 12 of 24 source citations counted once per source per numbered target. Its module and declaration organization, and Savage's contents, were compared with the layers: independent. DSL places codecs before derivation laws, while this design separates circuit algebra from encodings; sorting is spread across a separate network module and record applications. Savage's arithmetic precedes his counting, unlike this design. The shared arithmetic order is forced by §5.2 needing §5.1 and §6.1 needing §5.1.

Research link: Savage (1998) connects circuit counts and depths with complexity theory; Batcher (1968) supplies the network theorems. OAI26lib uses the derivation, pairwise-column and sorting interfaces in tensor and number-theoretic developments, corroborated by ArithmeticTensorPricesPartII §8.1. This rests on the opened sources and the resolved roadmap comparison.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's unrefereed derivation, pairwise and record-application forms. The field is mathematical theoretical computer science. Savage's author page verifies Addison-Wesley, 1998; Batcher's running heads verify Spring Joint Computer Conference, 1968. Native finite types, words and comparator networks supply the base.

## Not verifiable

- Lean elaboration, one-tactic probes and elaborated-binder checks were unavailable in this design lane; there is no `Suggested.lean`.
- The six planned consumer roadmaps have no specifications in the supplied package index or named readable heads. Their uses were checked as proposed interfaces, not as claims about completed consumers.
- OAI26lib was read as source text, not rebuilt or kernel-checked at these pins.
- Batcher's proceedings year and page numbers are visible in the paper. Volume 32 was not independently verified beyond the manifest.
- The design author's identity is not specified sufficiently for a name-by-name personal-authorship comparison. No source was assumed to be the author's own.

Automatic checks set aside as false positives: none of the dependency or section results. Unresolved-name leads were not treated as evidence of absent library declarations; the actual pinned definitions were opened as recorded above.

## Source issues

- **Error** in savage1998 at the proof of Theorem 2.12.1, printed p.77: the source says zero gates give only the two constants; it should be n+2 functions, including the input projections; affects the proof.
- **Misprint** in savage1998 at Theorem 6.8.3, printed p.274: the source says sorting depth is log₂(n)(log₂(n)−1)/2; it should be log₂(n)(log₂(n)+1)/2; affects a stated result.

## For the human reviewers

- Pull request 5466 still plans the common circuit carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md:15`. This design assigns ownership to §1.1; the repair correctly leaves changing the other pull request and ordering its merge to the maintainer.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9fdf4d49de875f63ce9528f9d8cf05667835b26f", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
