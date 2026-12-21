<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7915342272 -->
Review (codex) of d2d5c17

Verdict: needs_changes

**Source independence:** 10 passages compared this round with 3 sources (the source-related prose of §§1.1–1.3,1.5,3.5,4.2,7.2–7.3,8.3,9.1), with no copied passage identified. Largest share remains OAI26lib, 12 of 24 source citations counted once per source per numbered target. Its DSL/DSLLift/Reorder organization separates codecs, derivations and sorting differently from this roadmap; Savage's chapter overview puts arithmetic before counting, unlike these layers. The unchanged broader contents comparison is retained from the previous review. Dependencies force subtraction after addition and multiplication after addition.

**Research link:** Savage (1998) connects size and depth with mathematical complexity theory; Batcher (1968) supplies comparator-network results. OAI26lib's opened DSL, DSLLift and Reorder modules provide derivation, pairwise and stable-record interfaces used in the tensor/number-theoretic applications named by the README.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, pairwise and record-application forms. The field is mathematical theoretical computer science. The previous review's verified Savage publication (Addison-Wesley, 1998) and Batcher proceedings (Spring Joint Computer Conference, 1968) evidence is retained. Native words, finite types and comparator networks supply the base.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The memory-trace statements need a fixed linear order on the address type.

   The sorting permutation and the order test in §§10.3–10.4 are not specified by the data currently given. In `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §10.3 starts at line 1132 with only μ₀ : A → V and a trace, then uses `Tuple.sort` α; §10.4, starting at line 1155, similarly compares addresses lexicographically. Layer 10 has no standing address-order convention. The linear order on keys in §10.2 belongs to that section, and the Layer 9 convention concerns Y, not A. At the pin, `Mathlib/Data/Fin/Tuple/Sort.lean:39` introduces `[LinearOrder α]`, required by `Tuple.sort` at line 82 and `Tuple.eq_sort_iff` at line 180. The filed text of board issue 40689, §10(c), explicitly supplies a linear order on A.

   For A = {a,b} and the two-write trace write(a,0), write(b,0), sorting gives (0,1) under a < b and (1,0) under b < a. Both traces are consistent, but the asserted permutation is different: the existing data do not determine it. Add “Fix a linear order on A” to §10.3 and carry that same convention into §10.4 and both plan targets; for encoded addresses specify the numeral order where intended. Either fixed order makes the witness well-defined and leaves the consistency equivalence and counts intact. This is the omitted filed hypothesis, not a request to restrict the result to one particular order.

**Summary.** The repaired numerical bounds, constant-output cases and comparison citations are now carried. One missing hypothesis remains: the memory-trace statements use a sorting permutation without specifying a linear order on addresses. There is one P2 finding, no small corrections and no format notes; both dependency checks pass.

## Verified sound

The README's 45 numbered targets and the plan's 45 target statements were read, along with the previous review and repair. The unchanged numerical rows of the previous review were used only where they contain actual values; the sampled targets and repair passages were examined afresh. The design and sources manifest were not changed. The evidence below distinguishes computations, source comparisons and limitations; finite tests do not establish the universal theorems.

Previous findings, checked first:

| previous finding | disposition | repaired passage and verification |
|---|---|---|
| F01 | repaired | §2.1 now says “for n ≥ 1 ... at most 3·2^(n−1) − 2 gates and depth at most 2n − 1”. The same explicit-corollary repair appears in §§2.3, 2.5, 3.4, 5.5, 5.7, 7.2, 8.1–8.2, 8.5, 9.2–9.3, 10.2–10.4 and their plan statements. §8.2 states the exact construction count when no comparator is a self-comparator. Numerical comparisons are below. |
| F02 | repaired | §10.1 now has “Z₁ = S·(8(w_a + h + 1) + 4(w + 1) − 3)” and sorts by address alone with the flag in the data. The surjective-table specialization is explicit. The witness allowance is 185 + 205 + 12 = 402. |
| F03 | repaired | §3.3 says “for every output o of C” and explicitly treats constant 1 by adding nothing and constant 0 by adding the empty clause. For no variables, the model counts are respectively 1 and 0. |
| F04 | repaired in the local-section form supplied for this round | §8.3 says “This section and 8.4 belong in ComparisonSortingAndSelection Layer 4 ... after its §4.5”. The plan records `bitonic-merge-and-sort` with this roadmap as supplier and §§8.3–8.4 as its sections. These sections state the general linear-order networks. The requested edits to existing supplier scope lines remain a maintainer matter; no nonexistent §4.6 is cited as supplied. |
| F05 | repaired | Scope now names “the Cook–Levin theorem of SatisfiabilityComplexity §5.2” and “AlgebraicCircuitsAndValiantsClasses §1.1”. Main's sections at lines 612 and 97 respectively contain the tableau and polynomial-circuit comparisons. |

No new source was fetched. The sample contains several results deliberately proved from preceding targets rather than attributed to a published theorem. Those were checked as local derivations, not certified as quotations of the sources.

| sampled target | source or derivation examined | result |
|---|---|---|
| 1.2 Subfunctions | Savage, Definition 2.4.2 and Lemma 2.4.1; extraction lines 489–519 | Fixing and identifying inputs and selecting outputs preserve the bounds. Repeating outputs is the immediate free-output extension of the cited definition. Printed pagination was not independently recovered this round; see below. |
| 1.3 Composition | Savage, Definition 2.4.1 and following inequalities; lines 480–487 | Cascading supplies both inequalities. The exact concatenated gate count is the design's construction. |
| 1.4 Juxtaposition | §§1.1–1.2 | Disjoint gate lists give the upper bounds; selecting outputs gives both lower bounds. No external theorem is claimed. |
| 2.2 Decision trees | DecisionTreeComplexity §1.1; Tau Ceti Basic, lines 64,78,84,245 | False uses the first subtree. Replacing a node by a selector gives 3 inner-node gates and twice the tree depth as upper bounds. |
| 3.1 Unique solution | §1.1 | Earlier-gate indexing makes induction possible, including zero gates. |
| 3.2 Solutions and inputs | §3.1; `Equiv.sum_comp` | The projection is bijective, so additive-commutative-monoid sums and fibre cardinalities are preserved. |
| 3.5 Pairwise form | OAI26lib, Tensor/Diagonal/DSLLift.lean, JointPairs and lift, lines 139–140,205–208 | Repeated columns and nonempty column type match. The source uses q ≥ max(4,w); the arbitrary-basis version here uses q ≥ r and supplies its own binary-constraint argument. |
| 4.4 Signed digits | displayed transfer equations and Euclidean quotient/remainder | Exhaustive checks through length four preserve the value and the digit range; division is by positive 2^m. No external theorem is claimed. |
| 6.2 Division | core BitVec.divRec and its two correctness theorems | Both correctness theorems require a nonzero divisor. Core zero-divisor quotient is 0, unlike the unmasked restoring circuit. |
| 7.3 Products/options/sums | OAI26lib, Tensor/Diagonal/DSL.lean, Codec.prod, option, sum, lines 127–156 | The source option tag and two-option sum differ as the README explicitly says. The bounds allow both presentations. |
| 7.4 Fixed point/rationals | §§4.2,5.5,6.1; `Rat.div_int_inj`, line 249 | Positive denominators and coprimality match. Sign extension and W low product bits preserve signed products in the asserted interval. |
| 9.1 Key fact | OAI26lib, HeckeWeil/Flats/Sort/Reorder.lean, packet, key, route_data, lines 86–127; `Tuple.eq_sort_iff` | Flag, key and original position determine the real-record order. The source's duplicate padding is correctly distinguished. |
| 9.3 Numeral instance | §§8.1,9.1–9.2 and ComparisonSortingAndSelection §4.5 | Position is least significant, flag most significant. Odd–even counts and the 165-gate example agree. |
| 10.2 Totals per key | induction over contiguous equal-key runs | The recurrence computes prefix totals within a run. At its last position this is the full total, including negative integer entries. |
| 10.3 Memory traces | `Tuple.sort` and `Tuple.eq_sort_iff`; induction over each address's operations | With a fixed address order, stability gives chronological order within each address. Exhaustive finite trace tests agree. The missing order is R01. |

Adversarial values, including all sampled targets and headline families:

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 1.1 | constants, identity, XOR | Constant/identity: C=D=0; XOR: B₂ size/depth 1/1 versus standard-basis 4/3 | earlier numerical row retained | none |
| 1.2 | XOR with identified inputs; output repetition | XOR(x,x)=0, costs 0≤1; π=(1,1) gives (f₁,f₁), empty π gives () | holds | none |
| 1.3 | double negation | Outputs 0→0,1→1; constructed size 2=1+1, minimum 0≤2 | holds | none |
| 1.4 | duplicated AND output | Size 1 between max(1,1)=1 and 1+1=2; depth 1=max(1,1) | holds | none |
| 1.5 | XOR on diagonal situations | Values (0,0), cost 0; unrestricted XOR costs 1 | earlier numerical row retained | none |
| 2.1 | n=0,1,2,3,4 | (L,Δ)=(0,0),(1,1),(1,1),(4,3),(10,5); filed n=3 allowance (10,5) ≥ (4,3) | holds | F01 repaired |
| 2.2 | leaf; one query with leaves 0,1 | Leaf size/depth 0/0; query computes x with minimum 0/0 ≤ bounds 3/2 | holds | none |
| 2.3 | XOR; empty basis with c=e=0 | 4=4·1 and 3=3·1; removing representability would assert 1≤0·∞=0 | hypothesis necessary | F01 repaired |
| 2.4–2.5 | n=0,s=1; n=6,7 | Unary-inclusive circuit count 216>192; n=6 bound 844025807411085312<2^64; n=7 log₂ bound 113.744256<128 | holds | F01 repaired |
| 3.1–3.2 | one AND gate | Four inputs, four solutions; both sums of output values equal 1; both output-1 fibres have size 1 | holds | none |
| 3.3 | AND gate; no-variable constants | Accepted assignments 000,010,100,111; asserted constant 1 has 1 model, constant 0 has 0 | holds | F03 repaired |
| 3.4 | T=#I=d=q=1, initial 0, identity | Candidate 0 accepted, 1 rejected; improved bound 1≤filed 4 | holds | F01 repaired |
| 3.5 | XOR table; empty columns | Pairwise test accepts (0,1,(0,1)) and (1,0,(1,0)), exactly the table; with zero columns and output 0, pairwise=true while membership=false | n+s≥1 necessary | none |
| 4.1–4.3 | 110 little endian; signed 101; offset m=2 | num=3; signed value 5−8=−3, flipped numeral 1=−3+4; five offset values need 3 bits since 4<5≤8 | holds | none |
| 4.4 | all digit pairs, lengths 0–4 | 1,9,81,729,6561 pairs: zero value/range failures; (1,1)+(1,0)→(0,0,1), value 4=3+1 | holds | none |
| 5.1–5.4 | widths 1–3 | Adder counts/depths (2,1),(7,3); width-two 0−3 gives 1−4=−3; one-bit strict comparison values 0,1,0,0; equality width 3 gives size 5 and depth 3 | holds | none |
| 5.5–5.7 | width 3; m=1 | Negation 1→7 represents −1; 3+1 wraps to −4, outside the claimed exact-sum interval; carry-free allowances 12280≤24568, depths 21≤23 | holds | F01 repaired |
| 6.1 | n=1,2,3,4 | Bounds 1,11,33,67; 3·3=9 on four bits | holds | none |
| 6.2 | n=2,x=2,d=1,0 | Nonzero division (2,0); unmasked zero division (3,2), core (0,2); allowances 38 and 41 | holds | none |
| 6.3 | signed width two | (−1)² gives low value 1=1; (−2)² gives low value 0≠4, excluded by range | holds | none |
| 7.1–7.2 | zero address width; N=5,w=3 | Lookup returns its sole word with 0 gates; validity values 11111000 on numerals 0–7, size 2≤9 | holds | F01 repaired |
| 7.3 | full one-bit carriers | Product 4/4 valid; either option convention 3/4; compact sum 4/4; source sum 4/16; zero-width singleton option 2/2 | holds | none |
| 7.4 | a=b=1 fixed point; rational 1/2=2/4 | Eight words give −2,−1.5,…,1.5; reduced numerator/denominator is (1,2), not (2,4); rational-order allowance at a=0,b=1 is 9 | holds | none |
| 8.1–8.2 | u=1,v=0; three-comparator network; self-comparator | Exchange output (0,1), XOR/mask both 1; exact count 15=3·5; appended self-comparator still 15≤20 | holds | F01 repaired |
| 8.3–8.4 | directed sorter h=0–4; merge four wires | Counts 0,1,6,24,80; 2,4,16,256,65536 Boolean inputs respectively, zero failures; merge 1001→0011, 1010→0101 | holds; mirror form retains prior computed evidence | none |
| 8.4 coordinates | h=3,g=1,i=5 | Partners 4,7,1 at stages 0,1,2; low coordinate changes only at stage 0 | holds | none |
| 8.5 | h=2,10 | Comparator pairs (5,6),(24063,28160), depths 3,55 | holds | F01 repaired |
| 9.1 | keys (1,0,1) | Stable positions (1,0,2), data (b,a,c); (1,2,0) has sorted keys but reverses the tie | holds | none |
| 9.2–9.3 | N=4,w_k=w_d=1 | L=4; general per-comparator 1+2+8+2+20=33, numeral 32+4−3=33; odd–even 165, bitonic 198 | holds | F01 repaired |
| 10.1 | two table records and two queries | Address order positions (1,2,0,3); costs 185+205+12=402 versus old 422 | holds | F02 repaired |
| 10.2 | keys 001, values 2,3,7; keys 00, values 3,−1 | Prefix sums 2,5,7 and totals 5,7; second prefix sequence 3,2, terminal total 2≤2 although interior 3>2 | holds | F01 repaired |
| 10.3 | all traces on two addresses/two values, T≤4, initial zero | 4681 traces: zero discrepancies between sequential consistency and stable adjacent test | holds with order | R01 |
| 10.3–10.4 | two writes at a,b; either address order | π=(0,1) for a<b, π=(1,0) for b<a; both consistency values true | data must include order | R01 |
| 10.4 | write(a,1), read(a,v), initial value 0 or 1 | v=1: consistent from both; v=0: consistent from neither | holds | F01 repaired |

Pinned interfaces opened include:

- `Mathlib/Logic/Equiv/Defs.lean:909`, `Mathlib/Algebra/BigOperators/Fin.lean:577`,607 and `Mathlib/Data/BitVec.lean:106`: Boolean, numeral and word equivalences. The numeral formula is little endian.
- `Mathlib/Data/Fin/Tuple/Sort.lean:39`,82,180: the order hypothesis, sorting permutation and stable characterization. `Mathlib/Data/Rat/Lemmas.lean:249`: rational uniqueness requires positive denominators and reduced fractions.
- `Mathlib/Data/Nat/Log.lean:336`,388,444; `Mathlib/Data/Fintype/BigOperators.lean:202`; `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743`; `Mathlib/Data/ENat/Defs.lean:21`: logarithm, function cardinality, reindexing and extended-natural conventions.
- `TauCeti/Combinatorics/DecisionTree/Basic.lean:64`,78,84,245: trees, evaluation, depth and minimum-depth characterization.
- `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57`,64,145,162,187,193,207: the list carrier, comparator action, concatenation, monotone transport and zero–one principle. Self-comparators and reversed pairs are allowed.
- `TauCeti/Logic/Propositional/Clause.lean:91`,95,101,105,108: finite clauses/CNF, satisfaction, models and satisfiability. Empty clause satisfaction is an existential over the empty set and is false.
- At Lean 4.37.0-rc1, `Init/Data/BitVec/Bitblast.lean:187`,258,311,358,553,596,660,1055,1100,1108 and `Init/Data/BitVec/Lemmas.lean:4670`,4766: carry, arithmetic recurrences and the nonzero/zero division distinction. All 29 unresolved-name leads were found in core sources, including `Std/Sat/AIG/Basic.lean:358` and `Std/Sat/AIG/CNF.lean:905`.

Supplier citations were resolved against main, not against an open revision's proposed API. The following table includes every cross-roadmap Needs citation in changed sections, and the remaining supplier edges.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | README:363 | yes | oriented comparators |
| 2.2 | DecisionTreeComplexity §1.1 | README:67 | yes | tree semantics and minimum depth |
| 3.3 | PropositionalSatisfiability §1.1 | README:70 | yes | clauses and models |
| 3.3 comparison | PropositionalSatisfiability §2.3 | README:232 | yes | Tseitin subformula values |
| 8.2 | ComparisonSortingAndSelection §4.1 | README:363 | yes | action and depth |
| 8.2 | ComparisonSortingAndSelection §4.2 | README:400 | yes | zero–one principle |
| 8.3 | ComparisonSortingAndSelection §4.1 | README:363 | yes | networks |
| 8.3 | ComparisonSortingAndSelection §4.2 | README:400 | yes | monotone transport |
| 8.4 | ComparisonSortingAndSelection §4.1 | README:363 | yes | comparator direction |
| 8.4 | ComparisonSortingAndSelection §4.2 | README:400 | yes | Boolean reduction |
| 8.5 | ComparisonSortingAndSelection §4.5 | README:478 | yes | odd–even counts |
| 9.1 | ComparisonSortingAndSelection §4.1 | README:363 | yes | permutation action |
| 9.1 | ComparisonSortingAndSelection §4.2 | README:400 | yes | sortedness on linear orders |
| 9.2 | ComparisonSortingAndSelection §4.5 | README:478 | yes | counts 0,1,5,19,63 |
| 9.3 | ComparisonSortingAndSelection §4.5 | README:478 | yes | same network and counts |
| scope comparison | SatisfiabilityComplexity §5.2 | README:612 | yes | machine-specific tableau |
| scope comparison | AlgebraicCircuitsAndValiantsClasses §1.1 | README:97 | yes | polynomials; inputs count |

Dependency output:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

Section output:

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither output contains an upward dependency or cycle. The plan's local bitonic record is not an unsupplied `gap:` prerequisite.

Overlap check: read NEXPNotSubsetPPoly (pull request 5466), RankTestsAndBlockApproximation (7661), DecisionTreeComplexityPartII (3330), PlanarPricesInPositiveCharacteristic (7654), PropositionalSatisfiability, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. Comparator networks/zero–one/odd–even sort belong to ComparisonSortingAndSelection; clauses and formula Tseitin to PropositionalSatisfiability; decision trees to DecisionTreeComplexity; machine tableaux to SatisfiabilityComplexity; polynomial circuits to AlgebraicCircuitsAndValiantsClasses. Rank tests and planar prices add no competing circuit carrier. Generic Boolean circuits are assigned here, with the already-settled external adoption pending in NEXPNotSubsetPPoly. Fixed-width semantic derivability is the ArithmeticTensorPricesPartII §8.1 specialization, not a new independent owner of the arbitrary-basis theory. No second-copy or dropped-id conflict was identified.

The headline list is universal circuits, counting lower bounds, change of basis, unique gate solutions/CNF/pairwise form, addition/comparison/multiplication/division counts, network realization, bitonic merge/sort, stable sorting and memory consistency. This is a design: no `Suggested.lean` or package metadata is present. Elaboration: **not available (this lane does not elaborate)**. There are no Lean declarations to probe for padding, no sorry'd data, and no `set_option` in a target Lean file. The proposed names in the plan are not assertions of an existing API.

Downstream use: pairwise circuit checking, 5 clauses: finite derivation → §1.5; circuit evaluation → §1.1; helper columns → §3.5; width and nonempty-column hypotheses → §3.5; equivalence with acceptance → §§3.1,3.5.

Downstream use: stable record sorting, 5 clauses: padded records → Layer 9 and §9.1; key comparison on Y → Layer 9 and §8.1; sorting network → §8.4 or ComparisonSortingAndSelection §4.5; stable permutation → §9.1 and `Tuple.eq_sort_iff`; gate bounds → §§9.2–9.3.

Downstream use: memory consistency, 5 clauses: initial state and operation semantics → §10.3; address order → missing, R01; stable address permutation → `Tuple.sort`; adjacent-read condition → §10.3; zero-memory circuit bound → §10.3 using §5.4.

Filed text: 11 sections compared; departures: R01.

## Filed text

All rows concern the filed text of board issue 40689. Previously corrected false boundary conventions remain corrected.

| filed section | design place | disposition |
|---|---|---|
| §1 | §§1.1,1.5,2.1,2.2 | reworded/moved; original universal bound restored |
| §2 | §§1.2–1.4,2.3 | reworded/moved; original basis factors restored |
| §3 | §§3.1–3.4 | reworded; constant outputs and original cell bound restored |
| §4 | §§4.1–4.4,5.7 | moved/cited; original carry-free bound restored |
| §5 | §§5.1–5.6 | reworded; original negation bound restored; zero-width carry retains the earlier correction |
| §6 | §§6.1–6.3 | reworded; total core division is an addition |
| §7 | §§7.1–7.4 | reworded/cited; filed validity bounds and full signed range restored |
| §8 | §§8.1–8.5 | reworded; filed depth/count clauses restored; supplier material carried in the local sections designated for this round |
| §9 | §§9.1–9.3 | reworded; odd–even specialization restored |
| §10 | §§10.1–10.4 | lookup count and integer-limit/initial-memory clauses restored; address-order hypothesis omitted, R01 |
| §11 | §§2.4–2.5 | moved; n≥7 statement restored beside n≥6 |

## Beyond the filed text

The design adds arbitrary-signal pullback laws, least-depth juxtaposition, sharper numerical bounds, the pairwise helper-column characterization, minimal offset-code width, total core division, compact option/sum codes, cyclic rotations and a mirror sorter, arbitrary-network record bounds, query-coverage lookup and monoid/predicate totals. They are reviewed as additions; none is a reason to remove the original corollaries.

Source independence: 10 passages compared this round with 3 sources (the source-related prose of §§1.1–1.3,1.5,3.5,4.2,7.2–7.3,8.3,9.1), with no copied passage identified. Largest share remains OAI26lib, 12 of 24 source citations counted once per source per numbered target. Its DSL/DSLLift/Reorder organization separates codecs, derivations and sorting differently from this roadmap; Savage's chapter overview puts arithmetic before counting, unlike these layers. The unchanged broader contents comparison is retained from the previous review. Dependencies force subtraction after addition and multiplication after addition.

Research link: Savage (1998) connects size and depth with mathematical complexity theory; Batcher (1968) supplies comparator-network results. OAI26lib's opened DSL, DSLLift and Reorder modules provide derivation, pairwise and stable-record interfaces used in the tensor/number-theoretic applications named by the README.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, pairwise and record-application forms. The field is mathematical theoretical computer science. The previous review's verified Savage publication (Addison-Wesley, 1998) and Batcher proceedings (Spring Joint Computer Conference, 1968) evidence is retained. Native words, finite types and comparator networks supply the base.

## Not verifiable

- Lean elaboration, one-tactic proofs and expanded binder signatures: unavailable in this design lane, with no `Suggested.lean`.
- Savage's cached Chapter 2 extraction has corrupted printed-page digits. Definitions 2.4.1–2.4.2 and Lemma 2.4.1 are legible, but their printed pages 46–47 were not independently recertified from images this round; the previous review records doing so.
- OAI26lib was read as text, not rebuilt. No assertion here certifies its proofs against the project's pins.
- The planned downstream roadmaps are assessed as interface requests; their eventual complete developments are not available in this package.
- The design author's identity is insufficiently specified for an independent personal-authorship comparison. The source publication/venue evidence and broader source-contents comparison are retained from the previous review as stated above.

Automatic checks set aside as false positives: the 29 unresolved Lean-name leads refer to declarations in Lean core rather than the two library source trees. Their core declarations were located at the pinned toolchain; neither dependency check was set aside.

## Source issues

- none

## For the human reviewers

- Pull request 5466 still plans the common circuit carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md:15`. This design assigns ownership to §1.1; the earlier repair leaves the external adoption and merge ordering to the maintainer.
- The local bitonic sections carry the designated supplier statements. The filed edits to ComparisonSortingAndSelection's existing scope sentences require a revision of that roadmap, as the repair records.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d2d5c17a73bcfe7d8cb5802d1b81051c36ca8afb", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
