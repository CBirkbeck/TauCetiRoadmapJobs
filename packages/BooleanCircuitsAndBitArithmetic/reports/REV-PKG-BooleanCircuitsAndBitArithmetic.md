<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41747#issuecomment-7922997346 -->
Review (codex) of 9712bba

Verdict: needs_changes

**Source independence:** 29 source-related passages compared with 3 sources; no copied expression or reused source material found; largest share OAI26lib, 24 of 36 source/numbered-target occurrences, counting each source once per target; contents of the cited module collection compared with the ten layers: independent.

**Research link:** Savage (1998) supplies the circuit-complexity background and Batcher (1968) the sorting-network theory. OAI26lib's derivation, local-equation and sorted-record modules supply forms used by the tensor/number-theoretic programme named in the README. This rests on the opened source declarations and README motivation, not certification of that programme.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, local-equation and record-application forms. The subject is mathematical theoretical computer science. Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) provide published background and network targets; native finite types, BitVec and comparator networks supply the formal base.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed characterization of depth-zero strict-order tests is missing.

   The package does not carry all the mathematics filed in §8, board issue 40689. Its opening parenthesis states that a strict-order test of depth zero is possible only when the coded set has at most one element. In `packages/BooleanCircuitsAndBitArithmetic/README.md`, the Layer 8 assumptions, lines 963–967, and the depth bounds in §8.1, lines 971–974, retain the order test and introduce `max(e, 1)`, but omit that observation. The package's discussion of doubts about the filed text explicitly acknowledges the omission; no earlier repair identifies this statement as a corrected error. The more general depth bound does not carry the omitted statement.

   Add after the Layer 8 assumptions: “If the strict-order test has depth zero, Y has at most one element.” This follows from §1.1: its output is a constant or one input coordinate; irreflexivity forces that output to be zero on every pair of valid codes, and totality then excludes two distinct elements. On Y = {0,1}, the values of [v < u] on 00, 01, 10, 11 are 0, 0, 1, 0, whereas the two input coordinates give 0, 0, 1, 1 and 0, 1, 0, 1; neither constant works either. On a singleton the constant-zero test has depth zero. This is a fidelity finding, not a counterexample to the retained network bounds.

**Summary.** The package needs one small restoration to meet the filed specification: the observation about depth-zero strict-order tests has been omitted. The Lean file elaborates, its headline signatures retain their hypotheses, and the sampled source comparisons and finite-instance computations found no further blocking defect. There is one small correction about padding a comparison circuit to obtain an exact gate count, and no format notes.

## C01 — Specify padding when choosing the test used in the exact-count construction.

The exact-size route in §8.2, `packages/BooleanCircuitsAndBitArithmetic/README.md`, lines 999–1003, refers to “the test,” while the standing assumption at line 965 supplies a test of **at most** k gates. State that the selected test is first padded to k gates by adding unused gates. For example, the one-bit numeral test uses one gate and also satisfies the assumption with k = 2: using it unchanged gives 1 + 4 = 5 gates, while the advertised exact construction has 2 + 4 = 6. One unused gate gives six and preserves output depth under §1.1's convention. The existential bound and exact construction are achievable; this correction makes the choice in the route explicit.

## Verified sound

Read the five package inputs, the filed specification, all ten layers and 45 numbered targets, and the relevant earlier design repairs. There is no earlier package review and no maintainer note in this brief. No mathematical package file was edited. The three existing source records were preserved; all requested source texts were obtained. The comparison below distinguishes locally derived counts from statements merely located in the external formal development.

The package has 44 explicit declarations: 17 admitted headline theorems and 27 supporting definitions, structures or abbreviations with real bodies. There is no admitted data, `set_option`, extra axiom, placeholder condition, or import of another roadmap. The ordered-gate structure actually restricts arguments of gate k to earlier gates; the memory predicates use the given initial memory and fixed address order. Circuit size counts unused gates, whereas depth concerns outputs. The substantive content is mathematical existence, correctness, equivalence and size/depth bounds, rather than a delivered computational implementation. The metadata correctly leaves `core` absent for theoretical computer science.

The latest design repair remains effective: §5.1 says “exactly 2 + 3·5 = 17” and “depth 7”; §§5.2–5.4 retain 17, 13 and 7 gates; §6.2 retains “38, 81 and 140”; §7.1 retains “9 and 21”; §7.4 retains “15, 63, 21 and 81”; §8.1 retains “5, 13, 21, 29 and 37”. These passages repair the previous omitted numerical Checks, and were recomputed below. The Summary retains “each stated conditionally on named inputs” and the filed end-goal chain. Earlier repairs also retain the original numerical bounds beside sharper ones, both option/sum encodings, the representability hypothesis in §2.3, the nonempty-column hypothesis in §3.5, and the width-zero carry input in Layer 5. R01 is a separate omission in the filed §8 assumptions.

### Source sample and further locator checks

All fifteen seeded targets were read. No author-marked unverified locator occurs in the README or manifest. The sources are three works; OAI26lib is a collection of modules, not a pinned dependency. Its statements were inspected as text, as the package claims, without treating their proofs as imported facts.

| sampled target | locator or pinned statement inspected | comparison |
|---|---|---|
| 1.2 Subfunctions | Savage, Definition 2.4.2 and Lemma 2.4.1, pp. 46–47; OAI26lib, HeckeWeil/Flats/Wire/Deck.lean, Makes.input/output, lines 62–84 | Fixing and identifying inputs and selecting outputs preserve the available gates. Output repetition is free routing in this package; the source's narrower output wording does not supply an extra operation. The Deck comparison includes constants and distinguishes its move operations. |
| 1.3 Composition | Savage, Definition 2.4.1 and following inequalities, p. 46 | The direction is g after f. Concatenation adds sizes and bounds depth by the sum; the minimum-size and minimum-depth witnesses need not coincide. |
| 2.2 Decision trees | DecisionTreeComplexity §1.1; TauCeti/Combinatorics/DecisionTree/Basic.lean:64,78,84,240,245 | False chooses the first subtree. The local selector construction gives 3 gates per inner node and at most twice the tree depth. The external source is not credited with these exact circuit constants. |
| 2.3 Change of basis | Local substitution using §§1.2,1.3,2.1; Suggested.lean:147 | The simulation bounds are uniform over basis operations; representability excludes 0·∞. Separate minimizers give the two inequalities. |
| 3.1 The unique solution | OAI26lib, Tensor/Diagonal/DSLRealize.lean, WirePlan.trace_iff and Makes.realize; extracted lines 1046–1048 and 1236–1240 | The source packages unique solutions without an order on its references; the README explicitly distinguishes that from its own acyclic construction and proves uniqueness by gate order. |
| 3.2 Solutions and inputs | OAI26lib, HeckeWeil/Flats/Diag/Program.lean, Eqn, Sat, program, lines 21–54 | The source assumes sufficient finite variable space and an output decoder, and gives rational weights. The broader commutative-monoid identity here follows from the local bijection, not by dropping the source's hypotheses. |
| 4.1 Words and numerals | Mathlib/Logic/Equiv/Defs.lean:909; Algebra/BigOperators/Fin.lean:577,607; Data/BitVec.lean:106; core BitVec/Bootstrap.lean:20,22,70 | The equivalences give the little-endian sum and the correct inverse directions. The new comparison is distinguished from existing native word arithmetic. |
| 4.4 Signed digits | OAI26lib, HeckeWeil/Flats/Stamp/Series.lean, exists_digits, lines 26–40; core Int division identities | The source's Coeff hypothesis yields an integer bounded by 2^m. It does not prescribe the top digit. That stronger local form, the full represented interval and the carry-free construction are identified as local results. |
| 5.5 Two's complement | Savage §2.8, pp. 61–62; core BitVec.neg_eq_not_add, toNat_neg, slt_iff_toInt_lt, toInt_add | The source supplies representation/subtraction background, not the package's sharper gate counts. Signed addition has the essential no-overflow range condition. |
| 6.1 Multiplication | OAI26lib, HeckeWeil/Flats/Wire/Arith.lean, Cost.mulNat, lines 53–55; core BitVec.toNat_mul and mulRec | The source has a span-dependent bound with `shield 2048`; it is not cited for ab+(b−1)(5a−3). The package's rectangular count is obtained from its own partial products and adders. |
| 7.2 Encodings and validity tests | OAI26lib, Tensor/Diagonal/DSL.lean, Codec and Fast; HeckeWeil/Flats/Wire/Bus.lean, Valid, Ready, Ready.test, lines 25–43 | An encoding is injective and validity means membership in its image. Ready actually maintains two flags; Ready.test gives the advertised validity consequence. The sharper numerical tests are local. |
| 7.3 Products, options and disjoint unions | OAI26lib, DSL.lean, Codec.prod/option/sum, lines 127–156; Bus.lean, product and Option Ready instances, lines 100 and 217 | The source uses flag 1 for some, and a sum of width 2+w+w′. Both source conventions and the newer compact conventions are explicitly carried, with the bounds applying to both. |
| 8.1 Compare–exchange | Local shared-XOR expression, with §5.3's strict test | Four gates per bit, with the middle term shared by the two outputs; depth max(e,1)+2. Correct on both ordered and reversed inputs, including ties. |
| 10.2 Totals per key | OAI26lib, Tensor/Diagonal/HostCargo.lean, Step and steps_iff, lines 149–151 and 244–246 | The source uses sorted bounded integer arrays and cyclic predecessor positions. The local monoid recurrence has an explicit initial boundary and tests only occurring keys at run ends. These differences are stated. |
| 10.4 Checking lookups by a permutation | OAI26lib, HeckeWeil/Flats/Deploy/LoadTag.lean, ordered_iff and verify_iff, lines 57–59 and 193–195 | The source includes validity of the permutation call and returns both correct values and a unique call. The local statement quantifies over actual permutations, assumes query coverage and consistent writes, and explains its tag-free specialization. |

Additional source passages were checked for §§1.1,1.5,2.5,3.3,3.5,4.2,4.3,5.1–5.3,6.2–6.3,8.3–8.5,9.1–9.2 and 10.1. In particular: Savage Theorem 2.7.1, p. 60, has depth 3n−2, expressly distinguished from the local 2n−1; Theorem 2.12.1, p. 77, is an asymptotic standard-basis comparison, not the local n≥6 assertion. The proof of Theorem 3.9.7, p. 133, provides connective clauses and equisatisfiability. Batcher pp. 309–310 supports the bitonic split and counts; p. 311, Figure 9, is correctly described as a related switching application, not the source of the 402-gate bound. The printed minus sign in Savage Theorem 6.8.3 is recorded below. The corrupted PDF text was supplemented by OCR and the author's PDF rendering/text, rather than interpreting extraction page markers as printed pages.

### Adversarial computations

Gate-list tests used free constants, one gate per Boolean operation of arity at most two, and output depth. Arithmetic and compare–exchange were evaluated on every input for widths 1–5. Both bitonic forms were checked on every Boolean input through h=4. The table gives numerical witnesses and controls; finite tests do not replace the general proofs required of the finished roadmap.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1–1.4 circuit algebra; sampled 1.2,1.3 | constant, identity, double negation, duplicate AND; XOR with identified inputs | Constants/identity need 0 gates; two negations construct identity with 2; duplicate AND uses 1 versus additive allowance 2; XOR(x,x)=0 on both inputs versus original XOR values 0,1,1,0 | agrees; upper bounds can be strict | none |
| 1.5 derivations | XOR on the two-point diagonal and on the full square | Restricted values 0,0 and cost 0; full values 0,1,1,0 and a one-gate realization | restriction changes the function being derived | none |
| 2.1 universal allowance | n=0,1,2,3,4,12 | (L,Δ)=(0,0),(1,1),(1,1),(4,3),(10,5),(3070,21); recurrence 2·4+2=10 | boundary and recurrence agree | none |
| 2.2 tree conversion | constant leaf; query with leaves 0,1 | Leaf output constant, 0 gates versus bound 0; query output x, 0 gates versus 3 and depth 0 versus 2 | agrees | none |
| 2.3 basis substitution | empty source basis, c=e=0; negation over B₂ | Representability is false; omitting it would demand 1≤0·∞=0 | negative control confirms hypothesis | none |
| 2.4 counting | (n,s)=(0,0),(1,0),(0,1) | Function counts 2,3,2 versus bounds 2,3,192; allowing unary gate descriptions gives 216 versus 192 | agrees with binary-description reduction | none |
| 2.5 large functions | (n,s)=(5,3),(6,5),(7,9),(8,16) | Base-2 logarithms 34.341478>32, 59.550065<64, 113.744256<128, 217.3038<256 | first case does not prove a bound; next three do | none |
| 3.1 unique solution | gates v=x XOR y, w=v AND x | At inputs 00,01,10,11 the only gate pairs are 00,10,11,00: one solution per input; cyclic v=NOT v and v=v instead have 0 and 2 solutions | order restriction matters | none |
| 3.2 solution sum | same circuit, weight equal to Boolean output as integer | Sum over four solutions is 0+0+1+0=1; sum over inputs is 1; accepting fibres have cardinality 1 on each side | agrees | none |
| 3.3 CNF models | AND equation and all eight triples | Both equation and four-clause formula accept exactly 000,010,100,111; empty-variable constant outputs give 1 model for true and 0 for false | equality of models, not only satisfiability | none |
| 3.4 local array test | one cell, three symbols on two bits; no transitions | Invalid code 11 has acceptance 0; the empty transition family has acceptance 1 | unused terminal cells are still checked | none |
| 3.5 pairwise form | XOR then AND, all 64 candidate helper rows; zero columns with false output | Only accepted row is (1,0,(1,0),(1,1)) on both sides; zero-column pair condition=true but membership=false | nonempty-column guard is necessary | none |
| 4.1–4.2 numeral and signed conventions | all words through width 5; words (1,1,0),(1,0,1) | Numeral images are 0,…,2^w−1; num(1,1,0)=3, not 6; signed(1,0,1)=−3 and flipped numeral=1=−3+4; one-bit signed values {−1,0} exclude +1 | agrees | none |
| 4.3 offset code | m=0,2 | Widths 0,3; cardinalities 1,5; 2²=4<5≤8=2³ | minimal width and offset agree | none |
| 4.4 signed digits | m=0,…,4; all strings and all pairs through length 4 | Length m+1 has 3,9,27,81,243 strings and 3,7,15,31,63 values, ranging through ±1,±3,±7,±15,±31; top-digit formula gives z exactly. Pair counts 9,81,729,6561 have zero range/sum failures | agrees, with nonuniqueness beyond one digit | none |
| 4.4 carry convention | x=(1,1),y=(1,0); x=(1,0),y=(0,1) | Outputs (0,0,1), value 4=3+1, and (1,−1,1), value 3=1+2; dropping look-back makes an interim output digit 2 | look-back excludes wrong rule | none |
| 5.1 addition | all pairs, n=1,…,5 | Sizes 2,7,12,17,22 =5n−3; depths 1,3,5,7,9 =2n−1; output numeral=x+y on every pair | agrees | none |
| 5.2–5.4 subtraction, comparisons, equality | all pairs through width 5; equality width 4 | Subtractor sizes/depths as adder; differences=(x−y) mod 2^n and borrow=[x<y]. Comparator sizes 1,5,9,13,17 =4n−3, same depths; equality width 4 has 7 gates, depth 3 | agrees | none |
| 5.5 two's complement | every word through width 6; all signed comparisons there; width-3 overflow | Negation sizes 0,1,3,5,7,9; output numeral=(−x) mod 2^w. Signed comparison equals comparison of flipped numerals; 3+1 gives signed −4, not 4 | range and width guards matter | none |
| 5.6–5.7 signed-digit circuits | m=2,p=1,q=2; m=1,2 allowances | Low subtraction=3, borrow=1, signed output 3−4=−1=1−2; carry-free allowances 12280,18420 and depth 21, versus filed 24568,36852 and 23 | agrees | none |
| 6.1 rectangular and square multiplication | all pairs through square width 5; a=2,b=1 | Sizes 1,11,33,67,113 =6n²−8n+3; all output numerals=x·y. Rectangular allowance 2, and 3·1=3 on three output bits | agrees | none |
| 6.2 division | all inputs through width 5, including divisor zero | Sizes 11,38,81,140,215 =8n²+3n; nonzero divisor gives (floor(x/d),x mod d); zero gives (2^n−1,x). At n=2,x=2, restoring (3,2) differs from core (0,2) | conventions correctly separated | none |
| 6.3 low product | two-bit signed −1 and −2 squared | Low signed results 1=1 and 0≠4; 4 is outside [−2,2) | no-overflow hypothesis matters | none |
| 7.1 lookup | n=0,1,2,3; w=1 and w=0 | Selector counts 0,3,9,21=3(2^n−1), depths 0,2,4,6; zero payload has 0 outputs and 0 gates | agrees | none |
| 7.2 validity | all numeral ranges through w=4; signed n=0,1,2 | N=5 gives truth vector 11111000 and 2 gates; signed valid numerals are {0,1,3}, {0,1,2,6,7}, {0,1,2,3,4,12,13,14,15}; rejected minimum at n=0 is numeral 2, signed −2 | agrees | none |
| 7.3 product/option/sum codes | widths 0,1,2, all valid codes | Option cardinality 2^w+1 in both flag conventions; compact and source sum cardinality 2^w+2^w′. At w=1, primary (tag,payload) codes are 00,01,10; source codes 00,10,11 | conventions distinguish the intended objects | none |
| 7.4 rational and fixed-point codes | (a,b)=(1,1),(1,2),(2,1),(2,2) | Reduced-code counts 3,7,7,15 and order allowances 15,63,21,81; 1/2=2/4 but only the first pair is reduced. Fixed-point a=b=1 gives 8 values −2,−3/2,…,3/2 | agrees | none |
| 8.1 compare–exchange | all pairs, w=1,…,5 | Sizes 5,13,21,29,37=8w−3; depths 3,5,7,9,11=2w+1; output equals (min,max) on each pair; one-bit specialized AND/OR uses only 2 | general bound need not be optimal | none |
| 8.2 network realization | three one-bit comparators; append self-comparator; choose loose k=2 | Sizes 15=3·5 and still 15≤4·5=20; depth allowance 9. A size-one test without padding gives 5 rather than k+4=6 | exact count needs specified padding | C01 |
| filed §8 depth-zero observation | empty/singleton sets; two one-bit codes | Constant-zero test works on the first two; [v<u] has vector 0010, distinct from coordinate vectors 0011,0101 and constant vectors 0000,1111 | filed assertion true but omitted | R01 |
| 8.3 bitonic merge | all Boolean bitonic inputs, h=0,…,4; four-wire controls | Input counts 2,4,14,58,242; merge sizes 0,1,4,12,32 and depths 0,1,2,3,4. 1001→0011; nonbitonic 1010→0101 | correct on stated domain | none |
| 8.4 bitonic sorts and partners | both forms, every Boolean input, h=0,…,4; h=3,g=1,i=5 | Sizes 0,1,6,24,80; depths 0,1,3,6,10; zero unsorted outputs among 2,4,16,256,65536 inputs. Partners at j=0,1,2 are 4,7,1 | agrees | none |
| 8.5 word-network counts | h=2,3,4,10 | Odd–even counts 5,19,63,24063; bitonic 6,24,80,28160; depths 3,6,10,55 | source and supplier formulas agree | none |
| 9.1–9.3 stable records | every Boolean key tuple through N=4; keys 101; N=4,w_k=w_d=1 | Exactly one increasing (key,position) permutation per tuple; 101 gives (1,0,2), data (b,a,c), not unstable (1,2,0). Circuit allowances 5·33=165 and 6·33=198 | agrees | none |
| 10.1 batched lookup | table addresses 1,0 and queries 0,1 | Sorted positions (1,2,0,3); delivered values (d(0),d(1)); gate allowance 185+205+12=402 | address-only stable sort suffices | none |
| 10.2 per-key totals | keys 001, amounts 2,3,7; keys 00, amounts 3,−1; unsorted 010 | Running values 2,5,7 and 3,2; final values 5,7 and 2 equal totals. Unsorted recurrence gives 1,1,1 but key-0 total is 2 | sortedness and run-end test matter | none |
| 10.3 memory equivalence | all T≤5 traces on two addresses/two values, four initial states | 149796 trace/state pairs: sequential consistency and stable adjacent test have 0 disagreements. write(a,1),write(b,2),read(a,1) passes; reversing same-address time order makes the read expect 0 | both implications and stability checked | none |
| 10.4 permutation lookup | writes (1,7),(0,3), then reads (0,3),(1,7); all 24 permutations | Only (1,2,0,3) passes; replacing the matching single read 1 by 0 gives false under both initial values 0 and 1 | uniqueness and value condition agree | none |

### Pinned declarations and duplication

The library audit compared objects and hypotheses, not just proposed names. The native numeral, arithmetic, sorting, clause and tree facts below are cited rather than restated as new standalone APIs. Gate counts, arbitrary-basis ordered circuits, their argument-row relation, the concrete bitonic networks and the memory-trace equivalence are different objects from the native arithmetic identities or generic list/tuple lemmas. No duplicate fully qualified declaration was found in the accessible roadmap signatures.

| pinned file and line | declarations opened and relevant content |
|---|---|
| Mathlib/Logic/Equiv/Defs.lean:909; Mathlib/Algebra/BigOperators/Fin.lean:577,607; Mathlib/Data/BitVec.lean:106 | finTwoEquiv, finFunctionFinEquiv, finFunctionFinEquiv_apply, BitVec.equivFin: Boolean/numeral/vector identifications, with the little-endian sum |
| Mathlib/Logic/Equiv/Fin/Basic.lean:330; Mathlib/Data/Fin/Tuple/Basic.lean:314,318,329 | finProdFinEquiv sends (j,i) to i+w·j; Fin.append and its left/right identities put the first word in the low block |
| Mathlib/Data/Fin/Tuple/Sort.lean:82,180,257 | Tuple.sort, Tuple.eq_sort_iff, Tuple.isStable_sort: the permutation maps sorted positions to original positions; ties preserve original order |
| Mathlib/Data/Nat/Log.lean:336,388,444 | Nat.clog, clog_le_iff_le_pow, le_pow_clog; base greater than one is required for the power equivalences |
| Mathlib/Data/Rat/Lemmas.lean:249 | Rat.div_int_inj requires positive denominators and coprimality; both are present in §7.4 |
| Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743; Mathlib/Data/Fintype/BigOperators.lean:202; Mathlib/Data/ENat/Defs.lean:21 | Equiv.sum_comp is generated additively from Equiv.prod_comp; Fintype.card_fun counts all functions; ENat is WithTop ℕ |
| Mathlib/Logic/Equiv/Fin/Rotate.lean:27,36; Mathlib/Order/Monotone/Defs.lean:74,80; Mathlib/Order/Lex.lean:52; Mathlib/Logic/Function/Basic.lean:640 | Rotation is +1 modulo N; monotonicity on subsets carries no extra separation assumption; toLex is a type equivalence; Function.update requires decidable equality supplied by LinearOrder |
| TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:64,145,162,178,187,193,207 | comparator, apply, apply_append, monotone-map compatibility, Sorts, sorts_of_sorts_bool; first wire receives the minimum, self-comparison is the identity |
| TauCeti/Combinatorics/ComparatorNetwork/Depth.lean:34,52,95 | wireDepth and depth count a self-comparator as a stage; skipping its circuit is consistent with the upper bound |
| TauCeti/Combinatorics/DecisionTree/Basic.lean:64,78,84,240,245 | DecisionTree, eval, depth, decisionTreeDepth, decisionTreeDepth_le_iff; first subtree on false |
| TauCeti/Logic/Propositional/Clause.lean:91,95,101,105,108 | Clause and CNF are finite sets; Models coerces the finite formula to a set of clauses; a positive literal has Boolean component true |
| Lean core Init/Data/BitVec/Bootstrap.lean:20,22,70,149 | testBit_toNat, getLsbD_ofFin, toNat_ofFin, toNat_neg |
| Lean core Init/Data/BitVec/Bitblast.lean:184,187,258,311,358,553,596,660,1055,1100,1108 | carry/carry_zero, adc/add_eq_adc, subtraction and comparison identities, mulRec/getLsbD_mul, divRec and the nonzero-divisor correctness identities |
| Lean core Init/Data/BitVec/Lemmas.lean:575,656,684,766,790,855,861,2850,3857,4095,4266,4325,4670,4766 | Signed conversion/range/injectivity/sign extension; comparisons; addition and multiplication modulo the width; negation; division/remainder at zero. Sign extension preserves the value when extending, and signed arithmetic needs the stated interval condition |
| Lean core Init/Data/Int/DivMod/Bootstrap.lean:117,199,203 | mul_ediv_add_emod, emod_nonneg, emod_lt_of_pos support the signed-digit decomposition with positive divisor 2^m |
| Lean core Std/Sat/AIG/Basic.lean:358; Std/Sat/AIG/CNF.lean:905 | AIG and toCNF_equisat concern a specialized and-inverter representation and equisatisfiability, not this arbitrary-basis circuit carrier and gate-count theorem |

The closest scopes read were NEXPNotSubsetPPoly (pull request 5466), RankTestsAndBlockApproximation (7661), PlanarPricesInPositiveCharacteristic (7654), DecisionTreeComplexityPartII (3330), ArithmeticTensorPricesPartII (6991), and the main-branch ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. PropositionalSatisfiability, DecisionTreeComplexity and BooleanFunctionAnalysis were also opened to resolve explicit comparisons. There is no second copy of this roadmap on main, no dropped supplier id or conflicting addition id in the supplied overlap facts, and no newly discovered competing carrier.

One existing coordination item remains visible: NEXPNotSubsetPPoly's Layer 1, `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md`, line 15 at pull request 5466, still asks for circuits, evaluation and size. This package assigns those to its §1.1 at README lines 1405–1413. The earlier design repair explicitly placed adoption in the other open roadmap outside this package's authorized edits. That reason still holds, so this is not re-raised as a fresh package finding. ArithmeticTensorPricesPartII §8.1 retains its width-parametrized semantic derivability for its own application; the package's arbitrary-basis theory identifies that specialization and leaves the bridge to a joint consumer.

Overlap check: read NEXPNotSubsetPPoly, RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, DecisionTreeComplexityPartII, ArithmeticTensorPricesPartII, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses; common Boolean carrier owned here with the settled NEXP adoption pending; width-specific derivability retained in ArithmeticTensorPricesPartII, arbitrary-basis laws here; comparator carrier/zero–one/odd–even networks owned by ComparisonSortingAndSelection, word realization and locally placed bitonic additions here; machine tableaux owned by SatisfiabilityComplexity, general local equations here; semiring-polynomial circuits owned by AlgebraicCircuitsAndValiantsClasses. The other three scopes introduce no competing object; the results/headings closest list is empty.

### Supplier direction and section contracts

The three actual roadmap suppliers are on main. The two records in additions.json place the single planned bitonic addition in this roadmap as §§8.3 and 8.4, with no external unit file: ComparisonSortingAndSelection is completed and its existing scope excludes bitonic sorting. The local sections explicitly identify its Layer 4 as their mathematical home. This is the permitted local-placement case, not an unresolved supplier request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | DecisionTreeComplexity §1.1 | yes, main README:67 | yes | Trees, false/true branch convention, evaluation and least depth; native declarations listed above |
| 3.3 | PropositionalSatisfiability §1.1 | yes, main README:70 | yes | Clauses and model semantics over arbitrary variables; package uses the pinned native literal representation |
| 8.2 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Ordered comparators, list application and wire depth |
| 8.2 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Zero–one principle and monotone-map compatibility |
| 8.3 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Network representation for the new bitonic merge |
| 8.3 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Threshold argument applies to the rotation-stable class of bitonic inputs |
| 8.4 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Directed and standard comparator lists |
| 8.4 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Sorting every linear order follows from Boolean sorting |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, main README:478 | yes | Odd–even sorter, count, depth and h=0,1 cases |
| 9.1 | ComparisonSortingAndSelection §4.1 | yes, main | yes | Networks on the lexicographically ordered records |
| 9.1 | ComparisonSortingAndSelection §4.2 | yes, main | yes | Zero–one principle for the record order |
| 9.2 | ComparisonSortingAndSelection §4.5 | yes, main README:478 | yes | Choice of the odd–even sorter and its comparator count |
| 9.3 | ComparisonSortingAndSelection §4.5 | yes, main README:478 | yes | S(0)=0, S(1)=1 and the displayed formula for h≥2 |

The Conventions and terminal supplier contracts repeat these same interfaces. The comparison-only citations also resolve: PropositionalSatisfiability §2.3 at README:232 supplies the formula Tseitin transformation; SatisfiabilityComplexity §5.2 at README:612 supplies the machine-tableau comparison; AlgebraicCircuitsAndValiantsClasses §1.1 at README:97 counts inputs and denotes polynomials. These are not upward dependencies.

The prescribed dependency and section commands completed successfully. Their output was:

```text
depcheck: 67 roadmaps, 239 edges, 0 problem(s)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs paragraph was read. There is no introduced supplier gap, upward edge, section cycle, missing numbered prerequisite or shorthand supplier-id list.

### Headline acceptance test and downstream use

`lake env lean` on the unmodified package file completed with exit status 0 and exactly the 17 expected `sorry` warnings. No Tau Ceti object needed rebuilding. A separate copy with `#check @name` for every one of the 44 explicit declarations also elaborated; comparison with the README found no silently lost binder. In particular, both LinearOrder instances on padded records, the fixed initial memory, positive arithmetic widths, the nonzero divisor and the nonempty column family remain in the signatures.

| README headline | declaration(s) in Suggested.lean |
|---|---|
| 2.1 every function | exists_circuit_fullBasis_two |
| 2.3 change of basis | circuitSize_le_mul_and_circuitDepth_le_mul |
| 2.5 large functions | exists_two_pow_lt_mul_circuitSize |
| 3.1 unique gate assignment | BoolCircuit.gateEqs_iff |
| 3.3 gate equations as CNF | BoolCircuit.exists_cnf_models_iff |
| 3.5 pairwise accepted rows | BoolCircuit.mem_acceptedRows_iff |
| 5.1 addition | exists_adder |
| 5.3 strict and non-strict comparison | exists_comparators |
| 6.1 multiplication | exists_multiplier, rectangular form includes square widths |
| 6.2 division | exists_divider, quotient in the first block |
| 8.2 realization of a network | exists_circuit_network_apply |
| 8.3 merge correctness and counts | monotone_bitonicMerge_apply, bitonicMerge_length_depth |
| 8.4 sorting and counts | bitonicSort_sorts, bitonicSort_length_depth |
| 9.1 stable padded records | apply_paddedRecords |
| 10.3 memory equivalence | isConsistent_iff_sortedReadsAgree |

All statable headlines are present. The one-tactic probe tried `simp`, `rfl` and `infer_instance` on each of the 17 admitted theorems: none closed. The relevant pinned declarations were also compared for a single-lemma `exact`; none states the theorem on these newly defined carriers and with these counts. No target is merely a boundary case, a numerical Check or an unfolded definition. Every own backticked name resolves to a declaration or structure field in Suggested.lean.

Three downstream signatures were additionally elaborated on a copy: unique existence of a gate assignment from gateEqs_iff; square-width multiplication from the rectangular theorem; and the forward memory-consistency implication. They used the displayed native carriers and needed no new hypothesis. These check interface usability, not the proofs behind the admitted headline theorems.

Downstream use: local equations with exactly one solution, 4 clauses: arbitrary basis and ordered positive-arity gates → §1.1/BoolCircuit; input and unknown assignments → §3.1/GateEqs; unique solution → §3.1/gateEqs_iff; bounded CNF with identical models → §3.3/exists_cnf_models_iff and PropositionalSatisfiability §1.1.

Downstream use: arithmetic on fixed-width words, 4 clauses: little-endian numeral → §4.1/num and finFunctionFinEquiv; positive operand widths → hypotheses in §§5.1,6.1,6.2; full sum/product and gate counts → exists_adder/exists_multiplier; nonzero-divisor quotient and remainder with specified block order → exists_divider and core division identities.

Downstream use: correct reads through stable ordering, 5 clauses: operations and initial memory → §10.3/MemOp,memoryBefore; consistency → IsConsistent; stable time order within addresses → Tuple.sort, Tuple.eq_sort_iff and Tuple.isStable_sort; adjacent condition equivalence → isConsistent_iff_sortedReadsAgree; covered batched queries and unique permutation → §10.4 with writes defined by one function d. Sorting and word-realization costs are supplied separately by §§8.2,9.2–9.3,10.1, not hidden in the already-sorted trace test.

### Filed specification and source independence

| filed section, board issue 40689 | carried in the package | disposition |
|---|---|---|
| §1 circuits, derivations and trees | §§1.1,1.5,2.1,2.2 | reworded/moved; original n≥1 bounds remain alongside sharper ones |
| §2 operations and basis change | §§1.2–1.4,2.3 | reworded; representability and original numerical factors retained |
| §3 local equations and cell checks | §§3.1–3.4 | reworded; native CNF semantics cited, general local statements retained |
| §4 numeral and integer codes | §§4.1–4.4,5.7 | native BitVec identities cited; signed-digit targets and original bounds retained |
| §5 linear arithmetic | §§5.1–5.6 | reworded; original bounds and numerical Checks retained |
| §6 multiplication/division | §§6.1–6.3 | reworded; division conventions and original count retained |
| §7 lookup and encodings | §§7.1–7.4 | reworded; original flag/sum conventions remain in §7.3 with their bounds |
| §8 networks and bitonic addition | §§8.1–8.5 | bounds, networks and coordinate assertions retained; depth-zero observation NOT CARRIED, R01; local placement of the bitonic addition follows the supplier rule |
| §9 stable sorting | §§9.1–9.3 | filed specializations retained beside the general padded-record form |
| §10 lookup, totals, traces | §§10.1–10.4 | original coverage case, integer limits, memory bound and tag-free statement retained beside generalizations |
| §11 counting | §§2.4–2.5 | moved; n≥7 statement retained beside n≥6 |

The filed T1 status is retained as local complete routes, rather than replaced by a conditional appeal to OAI26lib. The request to alter existing scope prose in ComparisonSortingAndSelection was already recorded as outside the permitted supplier-addition edits; the local sections preserve the mathematics and say where it belongs. This settled external edit is listed for humans below, not counted again. The package preserves the conditional end-goal wording; this review does not certify the number-theoretic end goals themselves.

Filed text: 11 sections compared; departures: R01.

The wording comparison covered the source-related prose of all 29 distinct numbered sections with external citations, including at least five beyond the seeded sample. No copied source passage, clause-by-clause paraphrase, table, figure, exercise list or matching name/binder/statement reuse in Suggested.lean was identified. Mathematical formulas and standard terminology account for the short common phrases. OAI26lib's cited module headings and repository directory listing were compared: DSL mixes codecs with derivations, DSLArithmetic collects several word operations, and Shared/Batcher is separate from the record modules. This is not a one-to-one run of its source sections. Savage's chapter arrangement also differs; here words supply arithmetic, addition supplies multiplication, network realization supplies stable sorting, and stable sorting supplies lookup.

Source independence: 29 source-related passages compared with 3 sources; no copied expression or reused source material found; largest share OAI26lib, 24 of 36 source/numbered-target occurrences, counting each source once per target; contents of the cited module collection compared with the ten layers: independent.

Research link: Savage (1998) supplies the circuit-complexity background and Batcher (1968) the sorting-network theory. OAI26lib's derivation, local-equation and sorted-record modules supply forms used by the tensor/number-theoretic programme named in the README. This rests on the opened source declarations and README motivation, not certification of that programme.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, local-equation and record-application forms. The subject is mathematical theoretical computer science. Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) provide published background and network targets; native finite types, BitVec and comparator networks supply the formal base.

The publication and access facts were checked on [Savage's author page](https://cs.brown.edu/people/jsavage/book/) and [Batcher's conference bibliography](https://www.cs.kent.edu/~batcher/conf.html), as well as the supplied texts. The former confirms the publisher, year and CC BY-NC-ND release; the latter confirms the proceedings volume and pages. The supplied author identity does not establish any personal authorship match with Savage, Batcher or OpenAI; no such match is asserted.

## Beyond the filed text

The package adds its concrete Lean carriers and 17 headline signatures, the pairwise helper-column theorem, pullback and parallel-depth laws, sharper allowances beside the filed bounds, minimum offset-code width, total division at zero, smaller validity tests, the mirror sorting form, the cyclic-rotation/general-order merge, general padded records, monoid-valued totals and rational-code cardinalities. These were reviewed with the rest of the text; none replaces a filed result except the omission identified in R01.

## Not verifiable

- OAI26lib was read as source text and was not built against its own toolchain. This matches the package's stated use as a locator of statement forms; no imported proof or independent certification of that development is claimed.
- The ultimate number-theoretic consumer programme was not mathematically certified by this package review. Some consumer texts are not present in the supplied board-package index; the review does not infer nonexistence from the current checkout.
- The cited source directory and module arrangements were inspected, not every file in the external repository. No claim is made about the expression or correctness of uncited modules.
- The external adoption of the common circuit carrier by NEXPNotSubsetPPoly and the supplier's existing bitonic-scope prose remain the previously recorded coordination matters.

Automatic checks set aside as false positives: the 36 unresolved-name leads consist of 29 Lean-core BitVec/AIG names and seven explicitly declared BoolCircuit members. The native files and elaborated package signatures resolve them; there is no corresponding missing-declaration finding. The unrelated list/array candidates returned by conclusion-constant searches are not circuit theorems.

## Source issues

- **Misprint** in savage1998 at Theorem 6.8.3, printed p. 274: the source gives bitonic-sort depth as log₂(n)(log₂(n)−1)/2; it should be log₂(n)(log₂(n)+1)/2; affects a stated result. At n=2 the printed value is 0, while one comparator has depth 1. The package uses Batcher's correct counts. [Author's Chapter 6](https://cs.brown.edu/people/jsavage/book/pdfs/ModelsOfComputation_Chapter6.pdf).

## For the human reviewers

- Pull request 5466 still plans the common Boolean carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md`, line 15. The package assigns it to §1.1; the earlier repair left adoption and merge ordering to coordination outside this package.
- `TauCetiRoadmap/ComparisonSortingAndSelection/README.md`, line 656, still excludes bitonic sorters. The filed request to change that existing scope sentence exceeds the permitted supplier-addition edits; this package retains the two mathematical sections locally.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9712bba408a1ff5e12dbdea5ba6bc9f62bd3545b", "job": "REV-PKG-BooleanCircuitsAndBitArithmetic", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
