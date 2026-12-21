<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41747#issuecomment-7924317663 -->
Review (codex) of e219f87

Verdict: accepted

**Source independence:** 17 passages compared with 3 sources, no copied expression found; largest share OAI26lib, 24 of 36 source/target occurrences; contents and module organization compared with OAI26lib and Savage: independent, with the circuit-to-arithmetic-to-network dependencies stated explicitly.

**Research link:** Savage (1998) supplies circuit-complexity background and Batcher (1968) sorting-network theory. OAI26lib supplies derivation, local-equation and sorted-record forms used by the tensor/arithmetic programme named in the README. This connection rests on the opened source forms and the README's consumer chain; it does not certify that programme's eventual arithmetic conclusions.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, local-equation and record-application forms. The subject is mathematical theoretical computer science. Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) provide published background and network targets; native finite types, BitVec and comparator networks supply the formal base.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Both remarks from the previous package review are repaired, including the filed depth-zero observation and the padding needed for the exact network count. The revised passages, the fifteen sampled targets, supplier contracts and headline signatures pass this review. There are no findings, small corrections or format notes; the two previously settled external coordination matters remain for maintainers.

## Earlier remarks

The earlier finding F01 (also called R01 in that review) is **repaired**. The Layer 8 opening of `packages/BooleanCircuitsAndBitArithmetic/README.md`, lines 967–971, now says: “A test of depth 0 is a constant or one bit of u or of v” and “it exists only when Y has at most one element”. It supplies the diagonal argument and the converse using constant zero. The Check of §8.1, lines 990–994, gives the one-bit strict-test values 0,1,0,0 and the one-gate realization. This carries the missing observation from the filed text, §8 of board issue 40689, without weakening it.

The earlier small correction C01 is **repaired**. Section 8.2, lines 1003–1005, now specifies “the test padded to exactly k gates”; lines 1010–1014 explain unused gates reading constants. Because §1.1 measures depth at the outputs, this changes size but not output depth. The comparison with a one-gate test admitted under k=2 gives 15 gates before padding and 18 afterwards for three comparators on one-bit words, exactly as the repaired formula requires.

I checked the same patterns in §§8.1, 8.2, 8.5 and the Summary, and the other exact-count passages in §§1.3, 1.4, 2.4, 5.1–5.3 and 6.2. The max(e,1) bounds continue to cover empty and singleton code sets; the other exact counts refer to specified constructions, and §2.4 already pads. No further occurrence needs correction. The earlier reason for leaving adoption of the common carrier by NEXPNotSubsetPPoly to external coordination still holds; that settled item is not re-raised.

## Verified sound

The review covers all 45 numbered targets, their definitions, routes, Checks and dependencies. For unchanged material I retained the earlier review's adversarial rows only where they contain computed values, and read the statements again for consistency with the repairs. The sampled targets, repaired passages, supplier references, library declarations, signatures, source comparisons and computations identified below were checked again. Finite tests supplement the mathematical review; they are not proofs of the quantified targets.

The package develops arbitrary-basis circuits, not an application-specific carrier. Its dependencies have a single direction. The formal file uses native finite types, actual ordered gate data, real recursive evaluation, and concrete network and trace definitions. There is no sorry'd data, free proposition standing for a missing object, `set_option`, unauthorized roadmap import, machine path in authored content, or copied source passage found. Circuit descriptions give mathematical existence and size statements and their proof routes, rather than a software implementation deliverable. The two local bitonic sections satisfy the completed-supplier placement rule. Omitting `core` from `metadata.toml` is appropriate for this theoretical-computer-science roadmap.

### Source sample

All three manifest works were available in the legal source cache. No new source or manifest entry was required. Printed pages were distinguished from PDF page indices; I inspected page images where extraction obscured formulas. OAI26lib was read at the recorded version and by declaration, not by an assumed match of informal names. Its forms are distinguished in the README from this roadmap's sharper counts and arbitrary-basis generality.

| sampled target | locator opened | result of comparing the statement and hypotheses |
|---|---|---|
| 1.5 Derivations | OAI26lib, Tensor/Diagonal/DSL.lean, Makes; HeckeWeil/Flats/Wire/Deck.lean, Op and Makes | Free constants, bounded-arity operations and closure under adjoining signals agree with the stated specialization. The arbitrary Ω formulation and the empty-move qualification are stated locally. |
| 2.2 Decision trees | DecisionTreeComplexity §1.1; `TauCeti.DecisionTree.eval` and depth in Basic.lean | False selects the zero branch. The three-gate selector per internal node and two additional levels are a local bound, not attributed to a source claiming this exact count. |
| 2.3 Change of basis | Local substitution route through §§1.2, 1.3 and 2.1; actual definitions of circuitSize and circuitDepth | The hypothesis that f has an Ω-circuit is present. It prevents the invalid zero-times-infinity conclusion when the replacement factor is zero. Size and depth minima need not be realized by the same circuit. |
| 3.1 The unique solution | OAI26lib, Tensor/Diagonal/DSLRealize.lean, WirePlan and Makes.realize | The external form has local equations and a trace characterization. Here the ordering of gate references supplies existence and uniqueness; no arbitrary cyclic equation system is claimed to have a unique solution. |
| 3.3 Clauses | savage1998, Theorem 3.9.7 and its proof, printed p. 133; native CNF models | The displayed gate-clause cases and output constraint support the encoding. The arbitrary truth-table clauses and exact projection to gate solutions are supplied by the local route, beyond the source's equisatisfiability formulation. |
| 4.3 The offset code | OAI26lib, HeckeWeil/Flats/Wire/Int.lean, Signed and width_eq; `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog` | Translation by m has image 0 through 2m. The width is the least w with 2m+1≤2^w, including m=0. |
| 5.3 Comparison | OAI26lib, HeckeWeil/Flats/Wire/Nat.lean, Cost.ltN | The source assumes x,y<2^n and gives its larger linear allowance. The README does not attribute 4n−3 to it; this count is derived from the borrow chain in §5.2. |
| 5.7 Carry-free addition | Local §§4.4(iii), 2.1 and 1.4 | Four Boolean output functions per position depend on at most twelve bits, giving 4L(12)(m+1)=12280(m+1), depth Δ(12)=21. The filed larger bound remains stated. |
| 6.2 Division | OAI26lib, HeckeWeil/Flats/Wire/Arith.lean, Cost.qrNat; core BitVec division identities | The source has a different size allowance and natural-number division convention. The README independently specifies the restoring circuit, its 8n²+3n count, positive-divisor correctness, and all-ones quotient at zero. |
| 6.3 Low bits of a product | OAI26lib, Tensor/Diagonal/DSLArithmetic.lean, Low.mul; `BitVec.toInt_mul` | The external low-bit product uses the wider bounded-arity basis. Signed equality in the README is qualified by representability; otherwise only congruence modulo 2^w is asserted. |
| 7.4 Fixed-point numbers and rationals | Local §§4.2, 5.5, 6.1; Mathlib `Rat.div_int_inj` | Positivity and reducedness of denominators are retained. The bound on cross-products gives a signed W-bit comparison; no inexpensive coprimality-validity test is asserted. |
| 8.3 The bitonic merge | batcher1968, printed p. 309; OAI26lib Shared/Batcher.lean, merge, pulse and sort_bits | Batcher's bitonic class permits cyclic rotation. Merge length h·2^(h−1) and depth h agree, with h=0 handled separately by the definitions. Thresholding preserves the input class. |
| 8.4 The bitonic sorting network | batcher1968, printed pp. 309–310; OAI26lib Shared/Batcher.lean, sort, sort_map, sort_monotone, partner and its coordinate results; Pass.lean, network and sorted | The h(h+1)2^h/4 count and h(h+1)/2 depth agree. Directed and mirror/standard variants are distinguished; the result is for every linear order. |
| 10.1 Batched lookup | OAI26lib, HeckeWeil/Flats/Sort/Batch.lean, fill, deliver, deliver_rule, deliver_batch; Gates.batch_wire; batcher1968, printed p. 311, Figure 9 | Source delivery needs coverage and consistent table data. The README retains these conditions, keeps the filed surjective case, and marks its smaller explicit bound as local. Batcher's related switching application is not claimed to prove that count. |
| 10.3 Memory traces | Local §§9.1–9.3; Mathlib tuple sort, its uniqueness and stability | The definition keeps original time order within an address and the initial state at the first access. The previous operation may be a read because each accepted read preserves that address's value. This is a local theorem, not an unsupported attribution to the source. |

No additional locator marked as awaiting verification remained unresolved. The source's sign error in the bitonic depth formula is recorded under Source issues; the package uses the correct Batcher formula.

### Adversarial values

“Fresh” means recomputed in this round; “retained” identifies numerical evidence from the earlier review on unchanged text, checked against the current statements. Each row gives actual values, including controls that violate a necessary hypothesis. Rows group related unchanged targets to keep this report within the comment limit.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1–1.4 circuit conventions | Constants, identity, double negation, shared AND, diagonal XOR | Constant/identity size=depth=0; double negation has 2 gates; one shared AND has size 1 versus two independent copies' size 2; x⊕x=0 | Retained; counts include unused gates, depth only output ancestors | none |
| 1.5 derivations | Constant output; one AND of two inputs; reused output | Constant costs 0 and needs no appended signal; AND costs 1 gate/step and evaluates 00,01,10,11 to 0,0,0,1; reusing it costs 0 extra | Fresh small values; specialization preserves free constants and reuse | none |
| 2.1 truth-table bound | n=0,1,2,3,4,12 | (L,Δ)=(0,0),(1,1),(1,1),(4,3),(10,5),(3070,21); for n=2 an arbitrary binary Boolean function uses 1 gate, matching both bounds | Retained values, with L(12),Δ(12) used afresh below | none |
| 2.2 decision-tree realization | Leaf; one query with leaves 0 and 1 | Leaf size/depth 0/0 equals allowance 0/0; query computes x, optimal 0/0, while the selector construction allowance is 3/2 | Fresh; bound is an upper bound, not minimal size | none |
| 2.3 zero replacement factors | Empty original basis; negation over the full binary basis | Negation has new complexity 1 while the inadmissible old expression is 0·⊤=0; a representable constant gives 0≤0 instead | Fresh; representability excludes the false 1≤0 case | none |
| 2.4–2.5 counting | (n,s)=(0,0),(1,0),(0,1); n=5,6,7,8 | Function counts 2,3,2 versus bounds 2,3,192. Log₂ counting bounds for s=3,5,9,16: 34.341478>32, 59.550065<64, 113.744256<128, 217.3038<256 | Retained; threshold n≥6 passes, n=5 does not pass this estimate | none |
| 3.1–3.2 gate solutions | g₀=x⊕y, g₁=g₀∧x | Inputs 00,01,10,11 give unique gate pairs 00,10,11,00 respectively, identical to recursive evaluation | Fresh; arbitrary alternative gate pairs fail an equation | none |
| 3.3 clauses | z=x∧y, variable order (x,y,z) | Models are exactly 000,010,100,111; the gate equality has exactly the same four models | Fresh; wrong output at each input is rejected | none |
| 3.4–3.5 local and pairwise forms | XOR-then-AND trace; zero-column negative control | Accepted row for x=1,y=0 is (1,0,(1,0),(1,1)); if n+s=0 and output is false, accepted-row set is empty but the pairwise condition is true | Retained; n+s>0 in the headline excludes the empty-column failure | none |
| 4.1–4.2 numeral/sign conventions | Little-endian 110; signed 101 on three bits | num(1,1,0)=3, not 6; signed(1,0,1)=−3; top-bit flip has numeral 1=−3+4 | Retained; endianness and sign shift agree | none |
| 4.3 offset width | m=0,1,2,3,7 | Widths 0,2,3,3,4; code intervals respectively [0,0],[0,2],[0,4],[0,6],[0,14], with 1,3,5,7,15 elements≤1,4,8,8,16 | Fresh; preceding positive widths are too small | none |
| 4.4 signed digits | Lengths m+1, m=0,…,4 | 3,9,27,81,243 strings yield 3,7,15,31,63 values, precisely intervals of radius 1,3,7,15,31 | Retained; representation is not falsely claimed unique | none |
| 5.1 addition | Widths 1,…,5; 1+1 at width 1 | Counts 2,7,12,17,22; depths 1,3,5,7,9; sum output (low bit,carry)=(0,1), value 2=1+1 | Retained count sequence and fresh base value | none |
| 5.2–5.3 borrow and comparison | Width 1 all input pairs; widths 1,…,5 | Strict outputs 0,1,0,0 for 00,01,10,11 equal [x<y]; weak outputs 1,1,0,1 equal [x≤y]. Comparator counts 1,5,9,13,17 and depths 1,3,5,7,9 | Fresh truth values; retained count sequence | none |
| 5.4–5.6 equality/signed arithmetic | Equality width 4; width-3 overflow; p=1,q=2 at width 2 | Equality count/depth 7/3; signed 3+1 has low code 100, value −4 rather than 4; difference low=3, borrow=1 gives 3−4=−1 | Retained; signed exact equality requires the stated range | none |
| 5.7 carry-free addition | Every digit-word pair of widths m=0,…,4; two examples | 1,9,81,729,6561 pairs, 0 value discrepancies; [1,1]+[1,0] gives [0,0,1], value 4=3+1; [1,0]+[0,1] gives [1,−1,1], value 3=1+2; allowance 12280(m+1), depth 21 | Fresh; signed carries and both extreme digits covered | none |
| 6.1 multiplication | Square widths 1,…,5; a=2,b=1 | Counts 1,11,33,67,113 equal 6n²−8n+3; rectangular count 2; 3·1=3 with constant zero top bit | Retained, rectangular form also checked in Lean | none |
| 6.2 division | Every pair of width n=1,…,5, including divisor zero | 4,16,64,256,1024 pairs; counts 11,38,81,140,215; 0 discrepancies from (⌊x/d⌋,x mod d) for d>0 and (2^n−1,x) for d=0 | Fresh; zero convention distinct from natural-number division | none |
| 6.3 low product bits | w=2, x=y=−1 and x=y=−2 | Low product values 1 and 0; mathematical products 1 and 4; 1 lies in signed range [−2,1], 4 does not | Fresh; range hypothesis separates equality from congruence | none |
| 7.1–7.3 encoding boundaries | n=0,…,3 lookup, w=1; N=5; one-bit option | Lookup counts 0,3,9,21 and depths 0,2,4,6; N=5 validity 11111000; option cardinality 3=2+1, primary codes 00,01,10 versus source's alternative 00,10,11 | Retained; alternative encodings are explicitly distinguished | none |
| 7.4 rational and fixed-point codes | (a,b)=(0,1),(1,1),(1,2),(2,1),(2,2); fixed a=b=1 | Rational set sizes 1,3,7,7,15 and allowances 9,15,63,21,81; every cross-product order agrees. Fixed-point values are −2,−1.5,…,1.5, eight values for eight three-bit codes | Fresh; positive reduced denominators and interval endpoints covered | none |
| Layer 8 depth-zero observation | All subsets and orders of words of width 0,1,2 | Empty/singleton cases admit constant 0; width 1, size 2: 0 of 2 orders admit a depth-zero test; width 2, sizes 2,3,4: 0 of 12,24,24 orders. Strict one-bit truth table 0100 differs from constants 0000/1111 and projections 0011/0101 | Fresh; both directions of repaired observation hold | repaired passage verified |
| 8.1–8.2 realization and padding | Three comparators, w=1, actual test size 1, allowed k=2 | Unpadded 3(1+4)=15; padded 3(2+4)=18; output-depth allowance 3(1+2)=9 in either case. A self-comparator adds 0 actual gates; its inclusion only enlarges the upper bound | Fresh; exact count uses padding and excludes self-comparators | repaired passage verified |
| 8.3 bitonic merge | h=0,…,4; all Boolean bitonic inputs; nonbitonic control | 2,4,14,58,242 inputs; lengths 0,1,4,12,32 and depths 0,1,2,3,4; 0 unsorted results. 1001→0011; nonbitonic 1010→0101, which remains unsorted | Fresh; cyclic rotation is included, arbitrary input is not | none |
| 8.4 bitonic sorting | h=0,…,4, all Boolean inputs for directed and mirror variants | 2,4,16,256,65536 inputs; lengths 0,1,6,24,80; depths 0,1,3,6,10; 0 unsorted outputs in each variant | Fresh; equals both displayed count formulas including h=0 | none |
| 8.5 counts | h=2,3,4,10 | Odd–even counts 5,19,63,24063; bitonic counts 6,24,80,28160; depths 3,6,10,55 | Retained; imported and locally built networks not conflated | none |
| 9.1–9.3 stable records | Keys 1,0,1 with data a,b,c; N=4, key/data widths 1 | Stable permutation (1,0,2), data (b,a,c), versus unstable (1,2,0); padded-record bound 165 with odd–even and 198 with bitonic | Retained; position tie-breaker excludes the wrong order | none |
| 10.1 batched lookup | Table addresses 1,0 followed by queries 0,1 | Sorted positions (1,2,0,3); each query follows its address's table row; stated allowance 402=185+205+12 | Fresh; coverage and original query order retained | none |
| 10.2 totals | Keys 0,0,1 with values 2,3,7; unsorted control 0,1,0 | Running values 2,5,7; unsorted unit values produce 1,1,1 although total for key 0 is 2. Signed values 3,−1 yield running 3,2 | Retained; sortedness is necessary, cancellation is not assumed away | none |
| 10.3 memory traces | All traces of length≤5 over two addresses and two values, all four initial states | 149796 cases; sequential consistency and sorted-adjacent condition each accept the same 37324; 0 disagreements | Fresh; reads before any write, repeated reads and equal addresses included | none |
| 10.4 permutation formulation | Writes (1,7),(0,3), then matching reads (0,3),(1,7) | Address/time order is (1,2,0,3); matching values pass. A read before a write with wrong initial value fails for either initial bit 0 or 1 | Retained; existential permutation cannot evade initial-state condition | none |

### Libraries and ownership

The inspected pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, with Lean `v4.37.0-rc1`. The following are the principal declaration groups opened at those pins; line numbers here identify the review evidence, not proposed permanent locators for the README.

| pinned file and line | declarations inspected and what they provide |
|---|---|
| Mathlib/Logic/Equiv/Defs.lean:909 | `finTwoEquiv`: 1 corresponds to true. |
| Mathlib/Algebra/BigOperators/Fin.lean:577,607; Mathlib/Data/BitVec.lean:106 | `finFunctionFinEquiv` and its application formula; `BitVec.equivFin`: the numeral equivalences already exist. |
| Mathlib/Logic/Equiv/Fin/Basic.lean:330; Mathlib/Data/Fin/Tuple/Basic.lean:314 | `finProdFinEquiv` uses i+w·j; `Fin.append` and its two block identities match flattening. |
| Mathlib/Data/Fin/Tuple/Sort.lean:82,97,180,257 | `sort`, `monotone_sort`, `eq_sort_iff`, `isStable_sort`: equal keys retain index order. |
| Mathlib/Data/Nat/Log.lean:388,444 | `clog_le_iff_le_pow`, `le_pow_clog`, used with 1<2. |
| Mathlib/Data/Rat/Lemmas.lean:249 | `Rat.div_int_inj`: positive denominators and coprimality are genuine hypotheses, retained in §7.4. |
| Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743; Mathlib/Data/Fintype/BigOperators.lean:202 | `Equiv.prod_comp` and its generated additive version `Equiv.sum_comp`; `Fintype.card_fun`. |
| Mathlib/Data/ENat/Defs.lean:21; Mathlib/Logic/Equiv/Fin/Rotate.lean:27,36 | ENat is WithTop ℕ; the finite rotation advances by one. |
| Mathlib/Order/Monotone/Defs.lean:74,80; Mathlib/Order/Lex.lean:52; Mathlib/Logic/Function/Basic.lean:634,640 | Restricted monotonicity, lexicographic wrapper and functional update require no extra hidden separation or nonemptiness condition. |
| TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57,64,145,162,187,193,207 | Network is a list of ordered pairs; minimum goes on the first wire; application, append, monotone-map compatibility, Sorts and the zero–one principle. |
| TauCeti/Combinatorics/ComparatorNetwork/Depth.lean:34,52 | `wireDepth`, `depth`; self-comparators are counted by the bound even though the word realization omits them. |
| TauCeti/Combinatorics/DecisionTree/Basic.lean:64,78,84,241,245 | Native tree, evaluation, depth, decisionTreeDepth and its existence characterization. |
| TauCeti/Logic/Propositional/Clause.lean:91,95,105,108 | Clause and CNF are finite collections of native literals; Models and Satisfiable give the required semantics. Positive sign is true. |
| Init/Data/BitVec/Bootstrap.lean:20,22,70,149 | Bit access, ofFin and modular negation identities. |
| Init/Data/BitVec/Bitblast.lean:184,187,258,311,358,553 | Carry, adc, addition, subtraction-bit and unsigned-comparison identities. These are native operations, not the roadmap's arbitrary-basis size theorems. |
| Init/Data/BitVec/Bitblast.lean:596,660,1055,1100,1108 | mulRec and product bits; divRec with the positive-divisor hypotheses in its division/remainder identities. |
| Init/Data/BitVec/Lemmas.lean:575,656,684,766,790,855,861,2850 | toInt formula and injectivity, representable integer round-trip, signed bounds, unsigned/signed comparison and sign extension. |
| Init/Data/BitVec/Lemmas.lean:3857,4095,4266,4325,4670,4766 | Modular signed addition, complement-plus-one, unsigned/signed multiplication, and explicit division/remainder at zero. |
| Init/Data/Int/DivMod/Bootstrap.lean:117,199,203 | Division identity and remainder inequalities with their nonzero/positive conditions. |
| Std/Sat/AIG/Basic.lean:358; Std/Sat/AIG/CNF.lean:905 | AIG and `toCNF_equisat` already supply their own representation and equisatisfiability result; they do not supply this arbitrary-basis circuit's exact gate-value model theorem. |

Object searches included basis operations, ordered gate references, circuit evaluation, local equations, bitonic comparators, sorted trace conditions and signed-digit arithmetic, rather than only proposed theorem names. The near-match leads were inspected against their actual statements. Existing numeral, bit arithmetic, tuple sorting, propositional and network results are cited, not offered as new owned targets. No pinned result found supplies one of the new headline size or representation theorems verbatim. Every backticked own identifier resolves to an explicit declaration or a generated member of the concrete circuit structure; core BitVec and AIG names also resolve.

I read the three closest-roadmap lists and the current scopes of NEXPNotSubsetPPoly (pull request 5466), RankTestsAndBlockApproximation (7661), PlanarPricesInPositiveCharacteristic (7654), DecisionTreeComplexityPartII (3330), ArithmeticTensorPricesPartII (6991), and main's ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. PropositionalSatisfiability, DecisionTreeComplexity and BooleanFunctionAnalysis were also opened. The board-package index and supplied open-head index were consulted before resolving ownership. There is no second copy on main, dropped cited id, conflicting addition id or competing same-name Lean declaration found. The results/headings closest list is empty.

NEXPNotSubsetPPoly Layer 1 still asks for the common circuit carrier, evaluation and size (`TauCetiRoadmap/NEXPNotSubsetPPoly/README.md`, line 15 at pull request 5466). The earlier repair explicitly left its adoption of this package's §1.1 to coordination outside this package; its one-output description is not an available supplier of the arbitrary-basis, multi-output and depth interface. That reason remains valid. ArithmeticTensorPricesPartII §8.1 owns a width-specific semantic derivability relation; this roadmap's general theory recognizes its specialization to B_max(4,w), leaving the bridge to a joint consumer. These are the previously settled boundaries, not newly inferred permission to duplicate a supplier.

Overlap check: read NEXPNotSubsetPPoly, RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, DecisionTreeComplexityPartII, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses; the common Boolean carrier belongs here, with settled NEXP adoption pending; width-specific derivability belongs to ArithmeticTensorPricesPartII and arbitrary-basis laws here; comparator carriers, zero–one and odd–even networks belong to ComparisonSortingAndSelection, word realization and locally placed bitonic additions here; machine tableaux belong to SatisfiabilityComplexity, general local equations here; semiring-polynomial circuits belong to AlgebraicCircuitsAndValiantsClasses. The other three scopes introduce no competing owned object.

### Supplier and section contracts

All actual roadmap suppliers are on main. The unchanged and changed citations were resolved again. In `TauCetiRoadmap/ComparisonSortingAndSelection/README.md`, §§4.1, 4.2 and 4.5 begin at lines 363, 400 and 478. DecisionTreeComplexity §1.1 begins at line 67; PropositionalSatisfiability §1.1 at line 70. The latter's §2.3 at line 232 is the formula Tseitin transformation, not a second owner of arbitrary-basis circuit equations. SatisfiabilityComplexity §5.2 at line 612 owns machine tableaux; AlgebraicCircuitsAndValiantsClasses §1.1 at line 97 owns polynomial circuits with a different size convention.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | DecisionTreeComplexity §1.1 | yes, main | yes | Native trees, branch evaluation and depth |
| 3.3 | PropositionalSatisfiability §1.1 | yes, main | yes | Literals, finite clauses, conjunction and models |
| 8.2 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Ordered comparators, list application and depth |
| 8.2 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Zero–one principle |
| 8.3 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Native comparator network representation |
| 8.3 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Threshold argument; bitonic inputs remain bitonic under thresholding |
| 8.4 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Directed and standard networks |
| 8.4 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Boolean sorting implies sorting over every linear order |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, main | yes | Odd–even count/depth, including h=0,1 |
| 9.1 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Applying networks to lexicographically ordered records |
| 9.1 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Zero–one principle for the record order |
| 9.2 | ComparisonSortingAndSelection §4.5 | yes, main | yes | The chosen odd–even sorter |
| 9.3 | ComparisonSortingAndSelection §4.5 | yes, main | yes | S(0)=0, S(1)=1 and the count for h≥2 |

The two records in `additions.json` place the bitonic merge and sorter in local §§8.3–8.4. Their mathematical home is identified as ComparisonSortingAndSelection Layer 4; that supplier is completed, so the rules require local statements rather than new external unit files. There is no residual “must provide” contract or gap token. Every Needs line and layer dependency paragraph was read; the examples' uses do not create an unlisted prerequisite cycle.

The required dependency check returned:

```text
depcheck: 68 roadmaps, 246 edges, 0 problem(s)
```

The required section check returned:

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline acceptance test

Running `lake env lean` on `packages/BooleanCircuitsAndBitArithmetic/Suggested.lean` from the pinned content checkout exited 0, with precisely 17 declaration-uses-sorry warnings and no other warnings or errors. No imported Tau Ceti object required building. A separate copy with `#check @name` for every one of the 44 explicit declarations also elaborated. I compared all elaborated signatures with their README statements: required basis, positivity, nonempty-column, order, code-test and initial-state arguments are present; none lost a standing section binder.

The file contains 27 supporting declarations with real bodies and the following 17 headline theorems. All headline families listed in the Summary are represented; none is declared unstatable or replaced by a weaker stand-in.

| README target | theorem in Suggested.lean |
|---|---|
| 2.1 every Boolean function has a small circuit | `exists_circuit_fullBasis_two` |
| 2.3 basis replacement bounds | `circuitSize_le_mul_and_circuitDepth_le_mul` |
| 2.5 existence of a function of large size | `exists_two_pow_lt_mul_circuitSize` |
| 3.1 unique gate assignment | `BoolCircuit.gateEqs_iff` |
| 3.3 exact CNF models | `BoolCircuit.exists_cnf_models_iff` |
| 3.5 pairwise accepted-row criterion | `BoolCircuit.mem_acceptedRows_iff` |
| 5.1 addition size/depth | `exists_adder` |
| 5.3 strict and weak comparisons | `exists_comparators` |
| 6.1 rectangular multiplication | `exists_multiplier` |
| 6.2 division and remainder | `exists_divider` |
| 8.2 realization of a network | `exists_circuit_network_apply` |
| 8.3 merge counts/depth and correctness | `bitonicMerge_length_depth`, `monotone_bitonicMerge_apply` |
| 8.4 sorter counts/depth and correctness | `bitonicSort_length_depth`, `bitonicSort_sorts` |
| 9.1 stable padded records | `apply_paddedRecords` |
| 10.3 memory consistency | `isConsistent_iff_sortedReadsAgree` |

I ran three whole-file probes, replacing each of the 17 admitted theorem proofs separately by the single tactic `simp`, `rfl`, or `infer_instance`. Each run produced 17 failures: none closed. Inspection of the pinned candidates found no one-library-lemma `exact` proof of these arbitrary-basis circuit, new network or trace predicates with their bounds. No theorem merely computes a Check, states a boundary case, or unfolds a definition. The 27 other declarations make these headlines statable; they are not an API-lemma catalogue.

Three downstream signature probes also elaborated: expressing unique existence from `gateEqs_iff`, specializing the rectangular multiplier to square widths, and using the forward implication of the memory theorem. They required no hypothesis absent from the README. The multiplier's square size is the rectangular expression n·n+(n−1)(5n−3), which is the claimed polynomial for n≥1; the source theorem retains the stronger rectangular form.

Downstream use: exact circuit constraints, 5 clauses: ordered arbitrary-basis gates → §1.1 and BoolCircuit; prescribed input → readSource and gateVal; unique extension → §3.1/gateEqs_iff; native CNF with exactly those models → §3.3/exists_cnf_models_iff and PropositionalSatisfiability §1.1; pairwise reconstruction with at least one column → §3.5/mem_acceptedRows_iff and its n+s>0 binder.

Downstream use: sorting encoded records for lookup, 6 clauses: linear order and a correct code comparison circuit → Layer 8 hypotheses and exists_circuit_network_apply; sorting Boolean inputs → ComparisonSortingAndSelection §4.2; bitonic existence/counts → §§8.3–8.4; valid records before padding → §9.1/paddedRecords; stable key order → position as final key in §9.1/apply_paddedRecords and Mathlib tuple stability; covered queries with consistent table data, restored to query order → §10.1 and the two sorting stages of §§9.2–9.3.

Downstream use: memory consistency from sorted adjacent records, 6 clauses: finite trace and arbitrary initial state → §10.3 trace/initial-state definitions; reads versus writes → the concrete operation flag; state before each operation → memoryBefore; time order within each address → stable tuple sort from §9.1; first read sees the initial value and later reads the previous same-address operation → SortedReadsAgree; equivalence with sequential consistency → isConsistent_iff_sortedReadsAgree, in both directions. The 149796-case test above covers both implications.

### Filed specification

The following comparison is with the filed text in board issue 40689. Its numbered sections, statuses, quantifiers and original counts were compared to the present package. Sharper bounds are added beside, not substituted for, the filed forms. References to existing mathematical owners remain citations of those owners. The restored depth-zero observation is carried as filed, so it is not a departure needing a new correction exception.

| filed section | package location | disposition |
|---|---|---|
| §1, circuits and derivations | §§1.1, 1.5, 2.1–2.2 | reworded; original n≥1 truth-table allowance remains beside the sharper bound |
| §2, circuit operations and basis change | §§1.2–1.4, 2.3 | reworded; representability condition and original comparison factors retained |
| §3, gate equations and local checking | §§3.1–3.4 | reworded; native clauses cited; ordered gates provide uniqueness |
| §4, integer codes | §§4.1–4.4, 5.7 | reworded; existing BitVec identities cited; signed-digit claim and original carry-free allowance retained |
| §5, linear arithmetic | §§5.1–5.6 | reworded; original counts and width restrictions retained |
| §6, multiplication and division | §§6.1–6.3 | reworded; rectangular count, nonzero-divisor condition, specified zero case and signed range condition retained |
| §7, lookup and encodings | §§7.1–7.4 | reworded; filed option/sum encoding forms and allowances remain alongside alternatives; rational hypotheses retained |
| §8, comparator and bitonic networks | §§8.1–8.5 and Layer 8 opening | reworded; depth-zero parenthetical restored; exact count uses a test padded to the filed exact size; bitonic material locally placed under the completed-supplier rule |
| §9, stable sorting | §§9.1–9.3 | reworded; original bounds retained beside the general record statement |
| §10, batching, totals and memory | §§10.1–10.4 | reworded; surjective table case remains beside coverage generalization, integer case beside commutative-monoid totals, original memory allowance beside sharper bound, permutation formulation retained |
| §11, counting | §§2.4–2.5 | moved and reworded; filed n≥7 consequence retained beside n≥6 |

The filed T1 statuses are carried as local complete routes, not weakened into assumptions that OAI26lib proves them. The introductory end goals retain their filed conditional status and the named chain of consumers. The previously settled request to alter existing scope prose in the completed sorting supplier remains external coordination, not a newly omitted mathematical statement.

Filed text: 11 sections compared; departures: none

### Source independence and scope

I compared 17 passages afresh against three sources: the ten externally sourced sample passages and seven further passages from §§1.1–1.3, 4.2, 5.1, 7.2 and 7.3. The other five sampled targets are locally derived statements with explicit dependencies. The comparisons covered definition wording, theorem qualifications, proof routes, conventions and the corresponding formal forms. No expressive passage, copied table, example collection or figure was found. Standard names and forced mathematical formulas are shared. The formal declarations are not copies with the source's names, binders and statement left intact.

Counting a source once per numbered target in which it is cited gives OAI26lib 24 of 36 source/target occurrences, Savage 8, Batcher 4. OAI26lib's module/declaration organization does not match the roadmap's ten layers: its DSL combines codecs and derivations, whereas this roadmap splits circuit algebra, counting, equations and encodings according to their uses. Savage's contents proceed through normal forms, reductions, special circuits and prefix arithmetic in a different arrangement. Batcher supplies the network subsection, not the roadmap's overall organization. Dependencies force circuit operations before equations and arithmetic, arithmetic before comparisons on codes, and networks before stable records and lookup. No run of freely ordered layers reproduces one source's contents.

Source independence: 17 passages compared with 3 sources, no copied expression found; largest share OAI26lib, 24 of 36 source/target occurrences; contents and module organization compared with OAI26lib and Savage: independent, with the circuit-to-arithmetic-to-network dependencies stated explicitly.

Research link: Savage (1998) supplies circuit-complexity background and Batcher (1968) sorting-network theory. OAI26lib supplies derivation, local-equation and sorted-record forms used by the tensor/arithmetic programme named in the README. This connection rests on the opened source forms and the README's consumer chain; it does not certify that programme's eventual arithmetic conclusions.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, local-equation and record-application forms. The subject is mathematical theoretical computer science. Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) provide published background and network targets; native finite types, BitVec and comparator networks supply the formal base.

## Beyond the filed text

The package adds the headline Lean acceptance test, the pairwise-column formulation, sharper bounds beside original bounds, minimal offset width, smaller validity tests, the mirror sorter, general padded-record and commutative-monoid forms, and explicit boundary Checks. The latest repair adds the converse of the depth-zero observation, its one-bit Check, and the exact-size padding explanation. These additions were reviewed with the rest of the package; none replaces a filed result.

## Not verifiable

- The package's source locators were readable; no missing text remains and no new reference request is needed. Elaboration checks types, not proofs of the 17 admitted headline theorems. The finite computations above do not establish their universal quantifiers.
- The ultimate arithmetic conclusions named as conditional motivation were not independently reviewed here. Acceptance concerns this circuit package and its interfaces.
- The pull-request author's identity is not supplied, so authorship matching against source owners cannot be independently established. The applicable maintainers' decision covers the OAI formal-development basis; no copied formal statement was found requiring a new reuse decision.
- External adoption of the common Boolean carrier and revision of the completed supplier's bitonic scope sentence remain the earlier coordination matters, not actions performed by this review.

Automatic checks set aside as false positives: the 36 unresolved-name leads consist of 29 Lean-core BitVec/AIG names and 7 generated BoolCircuit members. Opening the pinned core files and elaborating the concrete structure and all signatures resolves them. No dependency or section-check result was set aside.

## Source issues

- **Misprint** in savage1998 at Theorem 6.8.3, printed p. 274: the source gives bitonic-sort depth log₂(n)(log₂(n)−1)/2; it should be log₂(n)(log₂(n)+1)/2; affects a stated result.

## For the human reviewers

- Pull request 5466 still plans the common Boolean carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md`, line 15. The package assigns it to §1.1; the earlier repair left adoption and merge ordering to coordination outside this package.
- `TauCetiRoadmap/ComparisonSortingAndSelection/README.md`, line 656, still excludes bitonic sorters. The filed request to change that existing scope sentence exceeds permitted supplier-addition edits; this package retains the two mathematical sections locally.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e219f8742a33330a69c643b86f526acf6f3b3328", "job": "REV-PKG-BooleanCircuitsAndBitArithmetic~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
