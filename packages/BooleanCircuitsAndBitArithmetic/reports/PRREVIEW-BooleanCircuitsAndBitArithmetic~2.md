# Review of BooleanCircuitsAndBitArithmetic (pull request #7729 at 65baa15)
**Verdict:** needs changes

**Summary.** Changes are needed in the circuit-size argument for memory traces: its component bounds require positive widths, but it applies them to zero-width words and obtains negative counts. The Lean signatures elaborate and the dependency and section checks pass. There are two small corrections to the description and no format notes. The previously identified ownership questions remain for maintainers; source-verification limitations are recorded below.

## R01 (P2) — The memory-trace gate-count argument applies positive-width formulas at width zero

The argument does not cover the full domain of its circuit statement. In §10.3, `TauCetiRoadmap/BooleanCircuitsAndBitArithmetic/README.md`, lines 1341–1351, neither w nor w_a is required to be positive, but the route says “That takes 2w_a − 1 gates for the equality of addresses” and uses w − 1 gates for the disjunction of mismatches. With A a singleton coded by the empty word, w_a = 0, w = 1 and T = 2, address equality is constant true and costs zero gates, whereas the stated component count is −1. With w = 0 the mismatch disjunction likewise has no inputs, not −1 gates. The cited §5.4 explicitly requires positive width; §7.2, line 877, likewise treats w − 1 at w = 0 as −1, not as truncated subtraction.

Keep the general bound and split the route at zero widths: for w = 0 every value is the empty word and the consistency test is constant true; for w_a = 0 the address equality is constant true, so compare adjacent values directly. The positive-width route can then use §5.4 as written. These cases need no change to the semantic equivalence or its Lean signature.

## C01 — The description's dependency paragraph misclassifies comparison roadmaps

The description says “everything else named in the README is a consumer, not a prerequisite”, but the Scope and ownership section also names comparison roadmaps. Replace the paragraph with: “Dependencies: ComparisonSortingAndSelection §§4.1, 4.2 and 4.5, PropositionalSatisfiability §1.1 and DecisionTreeComplexity §1.1, all on main. Other named roadmaps are planned consumers or comparisons.” This is unchanged from the earlier review.

## C02 — The description omits the nonzero-divisor restriction on the smaller division bound

The prose sentence “Addition, comparison, multiplication and division have circuits of 5n − 3, 4n − 3, 6n² − 8n + 3 and 8n² + 3n gates” should say “division with remainder by a nonzero divisor”. Section 6.2, line 781, and `exists_divider` impose that restriction. At n = 2, x = 2, d = 0, the restoring circuit gives (3,2), whereas the total division convention gives (0,2). The total-map bound is 8n² + 5n − 1. This is unchanged from the earlier review.

## Verified sound

The preceding same-head review had no blocking findings. Its C01 passage (“everything else named…”) and C02 passage (“…division have circuits…”) are unchanged and not repaired. Its N01 suggestion to cite a published memory-consistency source is not adopted: §10.3 still says “Proved here”. That proposed source locator was not independently certified in this round, so it is not repeated as a new required correction.

The headline targets compared with Lean are universal circuit bounds, change of basis, counting lower bounds, unique gate solutions and CNF, pairwise acceptance, addition, comparison, multiplication, division, realization of comparator networks, bitonic merge and sort, stable padded sorting, and memory consistency. Their signatures retain the stated hypotheses; in particular the network circuit is chosen before the coded linear order, and the divider assumes a nonzero divisor.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 1.1 Circuits and least costs | constant; identity; negation over empty basis | constant/identity: C=D=0; negation: C=D=∞ | agrees | none |
| 1.2 Subfunctions | identify inputs of XOR | x XOR x=0; costs 0≤1 | agrees | none |
| 1.3 Composition | two negations | identity cost 0≤1+1=2 | agrees | none |
| 1.4 Juxtaposition | duplicate AND output | shared cost 1≤2; depth 1=max(1,1) | agrees | none |
| 1.5 Derivations | diagonal subset of two bits | XOR=0 on both points; 0 steps versus 1 on full cube | agrees | none |
| 2.1 Truth tables | n=0,…,6; n=12 | L=0,1,1,4,10,22,46; L(12)=3070; Δ(12)=21 | recurrence agrees | none |
| 2.2 Decision trees | one query returning its bit | actual cost 0≤3; depth 0≤2 | agrees | none |
| 2.3 Change of basis | empty basis, c=e=0 | negation cost 1; proposed unrestricted RHS 0·∞=0 | finiteness hypothesis excludes failure | none |
| 2.4 Counting circuits | n=s=0; n=0,s=1 | functions 2≤2 and 2≤192; unary-inclusive circuit count 216 | agrees with binary reduction | none |
| 2.5 Large functions | n=5,6,7 | log₂ bounds 34.34148,59.55006,113.74426 versus 32,64,128 | threshold cases agree | none |
| 3.1 Gate equations | self-negation; self-copy; no gates | forbidden equations have 0 and 2 solutions; empty gate tuple has 1 | acyclicity excludes failures | none |
| 3.2 Solutions and inputs | one AND gate, constant weight 1 | four solutions; both sums 4 | agrees | none |
| 3.3 CNF | AND; no variables, constant outputs | models (000),(010),(100),(111); constant 1:1 model, constant 0:0 | agrees | none |
| 3.4 Cell checking | three states in two bits; empty time range | unused code 11 rejected; T=0 test=1 with 0 gates | agrees | none |
| 3.5 Pairwise table | XOR; empty-column false output | (1,1,(1,0)) fails pair (x₁,y₁); empty row passes despite empty table | nonempty-column hypothesis needed | none |
| 4.1 Numerals | little-endian (1,1,0); empty word | numeral 3=1+2; empty numeral 0 | agrees | none |
| 4.2 Two's complement | width 3, numeral 5; n=0 | signed −3; flipped numeral 1=−3+4; one bit cannot code +1 | agrees | none |
| 4.3 Offset | m=0,2 | widths 0,3; ranges {0}, {0,…,4}; 2²=4<5 | agrees | none |
| 4.4 Signed digits | all pairs of lengths 1–4 | 9,81,729,6561 pairs; digit range and weighted sums agree throughout | agrees | none |
| 5.1 Addition | n=1,2,4 | 2,7,17 gates; depths 1,3,7; 1+1=2 | agrees | none |
| 5.2 Borrow | width 2, x=0,y=1 | difference 3, borrow 1; 3−4=−1 | agrees | none |
| 5.3 Comparison | one-bit inputs 00,01,10,11 | strict outputs 0,1,0,0; weak outputs 1,1,0,1; bound 1 gate | agrees | none |
| 5.4 Equality | n=3,4 | counts 5,7; depths 3,3 | agrees | none |
| 5.5 Signed arithmetic | width 3 | −1 mod 8=7; 3+1 mod 8=4, signed −4; negation count 3 | agrees; overflow excluded | none |
| 5.6 Signed digits conversion | m=2,p=0,q=3 | difference bits 1, borrow 1; signed three-bit numeral 5 is −3 | agrees | none |
| 5.7 Carry-free circuit | m=1; twelve input bits | 2·2·3070=12280 gates; depth 21≤23 | local dependence agrees | none |
| 6.1 Multiplication | a=b=1,2,3,4 | bounds 1,11,33,67; 3·3=9 on four bits | agrees | none |
| 6.2 Division | n=2,x=2,d=0; d=1 | restoring (3,2) versus total (0,2); nonzero (2,0); count 38 | agrees | C02 |
| 6.3 Low product | width 2, numerals 3 and 2 | 3² mod4=1=(−1)²; 2² mod4=0≠4 | range hypothesis needed | none |
| 7.1 Lookup | n=0,1,2,3; w=1 | 0,3,9,21 gates; depths 0,2,4,6 | agrees | none |
| 7.2 Validity | N=3,w=2; signed n=0 | numeral test rejects 3 only; signed test rejects numeral 2 only | agrees | none |
| 7.3 Codes | one-bit Y,Y′ | option accepts 3/4; paired union accepts 4/16; tag code accepts 4/4 | agrees | none |
| 7.4 Rationals | (a,b)=(1,1),(1,2),(2,1),(2,2) | comparison bounds 15,63,21,81; reduced value counts 3,7,7,15 | agrees | none |
| 8.1 Compare–exchange | one-bit 1,0 | outputs 0,1; general count 5 versus direct count 2 | agrees | none |
| 8.2 Network realization | three comparators; add self-comparator | bound 15, then 20; constructed count remains 15 | agrees | none |
| 8.3 Bitonic merge | h=0,2; inputs 1001,1010 | empty count 0; four-wire outputs 0011,0101 | bitonic restriction needed | none |
| 8.4 Bitonic sort | h=0,…,4, all Boolean inputs | counts 0,1,6,24,80; depths 0,1,3,6,10; every output equals sorted input | agrees | none |
| 8.4 Partners | h=3,g=1,i=5 | partners at j=0,1,2: 4,7,1 | agrees | none |
| 8.5 Sorting counts | h=2,3,4,10 | odd–even 5,19,63,24063; bitonic 6,24,80,28160 | agrees | none |
| 9.1 Stable records | keys 1,0,1 | stable indices 1,0,2; data b,a,c | agrees | none |
| 9.2 General bound | N=4,w_k=w_d=k=1 | L=4; per comparator 1+2+8+2+20=33 | agrees | none |
| 9.3 Numeral bound | same input widths | 8·4+4−3=33; odd–even 165, bitonic 198 | agrees | none |
| 10.1 Batched lookup | M=Q=2,w_a=w=1 | Z₁=185,Z₂=205,fill=12,total=402 | agrees | none |
| 10.2 Totals per key | keys 0,0; amounts 3,−1; limit 2 | running sums 3,2; final sum 2≤2, initial 3>2 | end-of-run condition needed | none |
| 10.3 Memory semantics | T≤4, two addresses and values | 4681 traces; consistency and sorted adjacent test agree on all | agrees | none |
| 10.3 Count route | w_a=0,w=1,T=2; w=0 | equality: actual 0 versus claimed −1; empty disjunction: actual 0 versus claimed −1 | false component counts | R01 |
| 10.4 Lookup verification | write 1, then read 1 or 0 | correct read: both tests true; wrong read: value test false | agrees for initial 0 and 1 | none |

- Source sample: inspected all 15 requested targets; checked available locators in Savage, Batcher and seven OAI modules; unreadable locators are listed below, not certified by inference.
- Pinned declarations opened: comparator/action in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:64`, wire depth/depth in `Depth.lean:34`, CNF/models in `TauCeti/Logic/Propositional/Clause.lean:95`, stable-sort characterization in `Mathlib/Data/Fin/Tuple/Sort.lean:180` and stability at line 257.
- Supplier citations: 14 prerequisite rows below, all resolved; comparison citations to the Tseitin transformation, machine tableaux and algebraic circuits also read.
- Automatic checks: the supplied head check reports every check passed, including targeted build and supplier-gap check; independent dependency and section reruns both pass, with output below.
- Lean: original file and the 44-declaration signature probe elaborate; only 17 admitted-theorem warnings; compared elaborated signatures with prose, no dropped binder found. Simple-tactic probe closes none of the 17 targets.
- Computations: exhaustive directed bitonic sorting through h=4, carry-free addition through length 4, and 4681 memory traces; other table rows are explicit small calculations.
- Filed text: 11 sections compared (board issue 40689); departures: none beyond the already recorded local placement of the §8 supplier addition; the mathematical statements are retained. The filed zero-width carry slip is carried as previously corrected.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | main, line 363 | yes | orientation and self-comparators |
| 2.2 | DecisionTreeComplexity §1.1 | main, line 67 | yes | false branch first, depth |
| 3.3 | PropositionalSatisfiability §1.1 | main, line 70 | yes | clauses, models |
| 8.2 | ComparisonSortingAndSelection §4.1 | main, line 363 | yes | networks, depth |
| 8.2 | ComparisonSortingAndSelection §4.2 | main, line 400 | yes | zero–one principle |
| 8.3 | ComparisonSortingAndSelection §4.1 | main, line 363 | yes | network carrier |
| 8.3 | ComparisonSortingAndSelection §4.2 | main, line 400 | yes | monotone maps |
| 8.4 | ComparisonSortingAndSelection §4.1 | main, line 363 | yes | comparator orientation |
| 8.4 | ComparisonSortingAndSelection §4.2 | main, line 400 | yes | Boolean reduction |
| 8.5 | ComparisonSortingAndSelection §4.5 | main, line 478 | yes | odd–even counts |
| 9.1 | ComparisonSortingAndSelection §§4.1 and 4.2 | main, lines 363,400 | yes | permutation and sortedness |
| 9.2 | ComparisonSortingAndSelection §4.5 | main, line 478 | yes | odd–even network |
| 9.3 | ComparisonSortingAndSelection §4.5 | main, line 478 | yes | odd–even counts |
| Supplier contracts | ComparisonSortingAndSelection §§4.1,4.2,4.5 | main | yes | same inputs as above |

Downstream use: unique circuit run (LocalCertificationOfGraphProperties), 3 clauses: circuit → §1.1 `BoolCircuit`; equations → §3.1 `GateEqs`; unique solution → §3.1 `gateEqs_iff`. An explicit ∃! statement elaborates using that equivalence.

Downstream use: bounded word addition (planned arithmetic consumers), 4 clauses: words → `Fin n → Bool`; numeral → §4.1 `num`; circuit over B₂ → §1.1; exact sum and cost/depth → §5.1 `exists_adder`. The statement elaborates for n≥1.

Downstream use: stable memory checking (NoPatchRuleByDiagonalizationPartV), 5 clauses: operations → `MemOp`; initial state and updates → `memoryBefore`; read correctness → `IsConsistent`; stable sort → `Tuple.sort`; equivalence → §10.3 `isConsistent_iff_sortedReadsAgree`. The semantic statement elaborates without width assumptions; its count route has R01.

Overlap check: read NEXPNotSubsetPPoly, RankTestsAndBlockApproximation, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. Networks and zero–one belong to ComparisonSortingAndSelection; formula clauses to PropositionalSatisfiability; machine tableaux to SatisfiabilityComplexity; polynomial circuits to AlgebraicCircuitsAndValiantsClasses. This roadmap owns arbitrary-basis Boolean circuits and compares §1.5 with the specialized derivability in ArithmeticTensorPricesPartII §8.1. NEXPNotSubsetPPoly still defines its one-output circuit independently; the earlier repair already referred adoption and ordering to maintainers, so that settled external action is not re-raised. The other closest scopes supply no competing owner for these objects.

```text
depcheck: 73 roadmaps, 261 edges, 0 problem(s)
sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Beyond the filed text: sharper truth-table/arithmetic bounds and the n=6 counting case; pairwise gate tables; generalized circuits independent of a chosen coded order; generalized stable sorting, totals and lookup. Filed special cases remain stated beside them.

Source independence: 20 passages compared across three sources, including the subfunction definition, clauses, addition, signed words, codecs, network realization, stable sorting and totals. No copied passage identified. OAI26lib has the largest share: 25 of 39 literal source mentions within the layers (Savage 10, Batcher 4). The layers do not follow the OAI module arrangement; Savage's Chapter 2 introduction orders normal forms, selection, prefix circuits, arithmetic, symmetric functions and counting, unlike this roadmap. Verification is incomplete for the source portions listed below.

Research link: circuit complexity and finite arithmetic circuits are treated by Savage (1998, Chapters 2–3); Batcher (1968, pp. 309–310) supplies bitonic networks. The opening names conditional arithmetic-geometric downstream goals. These are distinct from a claim that this roadmap proves those goals.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”) covers the unrefereed openai/math forms. The same-head scope assessment is carried forward: theoretical computer science; Savage, Addison-Wesley 1998; Batcher, AFIPS volume 32, 1968; memory consistency in Ben-Sasson et al., ACM ITCS 2013. No cited author matches CBirkbeck. Native words, clauses and comparator networks supply the lowest rung.

## Not verifiable

- OAI26lib, Tensor/Diagonal/DSLRealize.lean, WirePlan and Makes.realize: the sources service returned an unrecognized document from the cited raw file; the source comparison for §3.1 remains uncertified in this round.
- Savage's printed page numbers and some signs/digits are corrupted in the supplied extraction; the mathematical passages were inspected, but page-number certification remains incomplete. The OCR request produced no result before it was stopped; a local PDF renderer was unavailable.
- The earlier review's Ben-Sasson et al. memory-consistency locator and its reported source misprint were not independently rechecked; no new source-error claim is made about them.
- The source comparison for §4.4 against the definition of Coeff, and the extra Savage §6.8 comparison, were not independently rechecked in this round.
- Exhaustive minimum-circuit-size searches were not performed; small computations and proof-route inspection do not constitute such searches.

## Source issues

- none

## For the human reviewers

- NEXPNotSubsetPPoly #5466 still defines circuits in its README Layer 1 and `Suggested.lean:53`. The earlier repair assigns ownership here and leaves that pull request's adoption and merge order to maintainers.
- The filed §8 addition (board issue 40689) is carried locally in §§8.3–8.4. ComparisonSortingAndSelection still excludes bitonic sorters in its Scope and ownership paragraph. The earlier repair referred changes to that existing scope to maintainers.

- OAI26lib supplies the largest share of locators. Its cited DSLRealize file was unreadable through the sources service, so the wording comparison for that portion is incomplete.
