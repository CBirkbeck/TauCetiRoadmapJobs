<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7920118650 -->
Review (codex) of 04164d0

Verdict: accepted

**Source independence:** the round-6 comparison of 21 passages with 3 sources is retained for unchanged prose; this round reopened the sampled source passages in DSL, Deck, DSLLift, DSLArithmetic, Arith, Batch and Shared/Batcher, and the two Savage theorem passages and Batcher's merge and switching passages. No copied prose was identified in the repair. Largest share remains OAI26lib, 24 of 36 source/numbered-target occurrences under the previous counting convention. The module arrangement differs from the roadmap's dependency order; the full repository contents inventory was not recertified.

**Research link:** Savage (1998) supplies circuit-complexity mathematics; Batcher (1968) supplies sorting networks. The OAI26lib modules carry derivations, local gate equations and stable-record applications for the tensor and number-theoretic programme described in the filed motivation. This rests on the opened declarations and README application descriptions, not an independent certification of that programme.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the OAI26lib derivation, local-equation and record-application forms. The field is mathematical theoretical computer science. The previous publication evidence for Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) is retained; finite types, BitVec and comparator networks supply the formal base.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The previous finding is repaired: the filed numerical Checks are restored and their values agree with the circuit bounds. The opening also carries the filed conditional end goal. The design is accepted with no findings, no small corrections and no format notes; Lean elaboration is unavailable in this design lane.

## Verified sound

This is an incremental review of the ten-layer, 45-target design, its plan and its three-entry source manifest. The repaired passages and the fifteen seeded targets were read afresh. For unchanged targets, the computed rows from round 6 are retained below explicitly as earlier evidence, rather than represented as fresh exhaustive runs. No maintainer notes were supplied. No design file or source entry was changed.

### Previous remarks and the repair

| previous remark | disposition | repaired passage and verification |
|---|---|---|
| F01, omitted filed numerical Checks | repaired | In §5.1, README lines 658–659, “exactly 2 + 3·5 = 17” and “depth 7”; §5.2 lines 670–671, “exactly 17” and “depth 7”; §5.3 lines 685–686, “exactly 1 + 4·3 = 13” and “depth 7”; §5.4 line 698, “7 = 2·4 − 1 gates and depth 3”. These give the filed four-bit counts and depths. |
| F01, remaining instances | repaired | §6.2 lines 804–806 gives “38, 81 and 140”; §7.1 lines 846–847 gives “9 and 21 gates”; §7.4 lines 929–931 gives “15, 63, 21 and 81 gates”; §8.1 lines 965–966 gives “5, 13, 21, 29 and 37”. Substitution gives these values. |
| C01, missing end goal | repaired | The Summary begins “each stated conditionally on named inputs” and names the zeros, rank, Ш and function-field goals, with the three intermediate programmes and the special NoPatchRuleByDiagonalization route. The corresponding plan summary agrees. |

The same-pattern pass also checked §8.5's newly restored odd–even counts, 5, 19, 63, and depths 3, 6, 10. The repair preserves existing Checks. Its additional rational-code cardinalities are correct: counting reduced pairs gives 3, 7, 7, 15, respectively. The exact counts concern the stated constructions; no minimality or freshly executed historical test is asserted.

The new opening's longer roadmap names exist as board packages: `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/README.md`, `packages/RankAndOrderOfVanishingForRationalEllipticCurves/README.md` and `packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/README.md`. Their openings carry the corresponding subjects. The open texts under the shorter filed names were also opened. These names are motivation, not new supplier edges, and their occurrence in the opening does not make the conditional number-theoretic goals unconditional results of this roadmap.

### Seeded source sample

All fifteen sampled targets were inspected. No author-marked unverified locator was found. “Local” means that the README supplies a derivation from its earlier sections, not that an external source establishes its exact constant. Source line numbers below are working references to the cached extractions; the roadmap itself uses published numbering or module/declaration locators.

| target | source or pinned interface read | assessment |
|---|---|---|
| 1.5 Derivations | OAI26lib, Tensor/Diagonal/DSL.lean, Makes, lines 44–56; HeckeWeil/Flats/Wire/Deck.lean, Op/Makes, lines 35–45, input/output at 62–84 | Free constants and the maximum-arity restriction agree. The additional move operation of Deck is explicitly excluded. Finite output sets are required for the circuit equivalence. |
| 2.3 Change of basis | local substitution, §§1.2,1.3,2.1 | Substitution applies separately to least-size and least-depth circuits. Representability excludes the false zero-times-infinity conclusion. |
| 2.5 Functions of large size | local §2.4 count; Savage Theorem 2.12.1, lines 1992–2020 | The exact n≥6 result is local; Savage supplies a distinct asymptotic standard-basis comparison. Corrupted numerical typography prevents independent certification of all printed digits. |
| 3.5 Pairwise form | OAI26lib, Tensor/Diagonal/DSLLift.lean, JointPairs at 139–140, view at 201–203, lift at 205–208 | Equal columns are allowed, and the source requires nonempty columns and sufficient helper width. Both restrictions are present in the local form. |
| 4.1 Words and numerals | Mathlib/Algebra/BigOperators/Fin.lean:577,607, finFunctionFinEquiv and finFunctionFinEquiv_apply; Mathlib/Logic/Equiv/Defs.lean:909, finTwoEquiv | The forward value is the little-endian sum. The word equivalence uses the appropriate inverse directions of the named equivalences. |
| 5.1 Addition | Savage Theorem 2.7.1, lines 1082–1094; OAI26lib, DSLArithmetic.lean, Low.add_carry at 120–135 | The source's weaker depth is distinguished from the local bound. The formal source gives low bits in 2n larger-basis steps, not the B₂ gate count. |
| 5.4 Equality | local bit equalities and balanced conjunction tree | n+(n−1)=2n−1, depth 1+ceil(log₂ n); n≥1 avoids an empty conjunction count. |
| 5.7 Carry-free addition | local §§4.4,2.1,1.4 | At most twelve input bits determine each output bit; the canonical two-bit output code and both the sharper and filed allowances are retained. |
| 6.2 Division | local restoring circuit; OAI26lib, Wire/Arith.lean, qrNat at 98–106 and div_rec at 63–93 | The source returns natural division at zero. The README distinguishes that total function from the cheaper restoring circuit. Its 8n²+3n bound is local. |
| 6.3 Low bits of a product | local §6.1 and signed range condition; OAI26lib, DSLArithmetic.lean, Low.mul at 158–159 | The formal source has 3n² steps over the larger basis. Overflow is excluded from the signed-integer equality. |
| 7.1 Lookup | local selector tree | There are 2^n−1 selectors per output bit; n=0 and w=0 require no gates. |
| 8.1 Compare–exchange | local four-gate shared-XOR expression | The depth is max(e,1)+2, covering depth-zero comparisons; the numeral specialization has e≥1. |
| 8.3 Bitonic merge | Batcher p.309, lines 363–435; OAI26lib Shared/Batcher.lean, merge at 89–93 | Cyclic rotations, min/max separation and the two bitonic halves support the statement. Counts are h·2^(h−1) and h. |
| 10.1 Batched lookup | OAI26lib Sort/Batch.lean, deliver_batch at 121–139, Gates.batch_wire at 147–149; Batcher p.311, Figure 9, lines 732–756 | Source coverage, injective address keys and data consistency match the claimed specialization. The broader local form needs only coverage of queries. Batcher is correctly cited as a related switching construction, not for 402 gates. |
| 10.3 Memory traces | local per-address induction; Mathlib/Data/Fin/Tuple/Sort.lean:180,257, eq_sort_iff and isStable_sort | Stability preserves time order at each address. The circuit bound tests an already sorted trace; it does not omit sorting from the cost of the full application. |

### Adversarial values

The following compact table preserves round 6's computed witnesses for unchanged statements. Rows concerning the restored numerical Checks were also recomputed in this round. Retention does not claim that earlier exhaustive searches were rerun. The fresh calculations after the table give the new enumeration ranges explicitly.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1–1.4 circuit algebra | shared AND; double negation; empty output | shared pair size 1<1+1=2, depths 1=max(1,1); double negation minimum 0<2; empty output depth 0≤size | agrees | none |
| 1.5 derivations | XOR on diagonal versus full two-bit cube | restricted values (0,0), cost 0; full truth table (0,1,1,0), cost 1 | agrees | none |
| 2.1 | n=0,1,2,3,4,12 | (L,Δ)=(0,0),(1,1),(1,1),(4,3),(10,5),(3070,21); 2·4+2=10 | agrees | none |
| 2.2 | one query with leaves 0,1 | output=x, minimum gates 0, allowance 3; depth allowance 2 | agrees | none |
| 2.3 | XOR; empty basis and c=e=0 | 4=4·1, 3=3·1; dropping representability gives false 1≤0·∞=0 | agrees | none |
| 2.4–2.5 | (n,s)=(0,0),(1,0),(0,1); n=6 | function counts 2≤2,3≤3,2≤192; at n=6 bound 844025807411085312<18446744073709551616 | agrees | none |
| repaired 2.5 Check | n=1,2 | 2/2=1=4/4=L(1)=L(2) | agrees | none |
| 3.1–3.3 | AND gate; cyclic negation/identity; constant output | acyclic solutions 4 for 4 inputs, accepted fibre 1=1; cyclic solution counts 0,2; constant outputs 0/1 give model counts 0/1 | agrees | none |
| 3.4 | one cell, three symbols on two bits; no transitions | code 11 rejected (0); unused final cell still checked; T=0 gives constant acceptance 1 | agrees | none |
| 3.5 | XOR helpers; empty-column negative control | accepted rows 10/(10),01/(01); 11/(10) fails pair (x₁,helper); empty-column test=true versus membership=false | retained computed row | none |
| 4.1–4.2 | little-endian 110 and 101; n=0 | num(110)=3≠6; num(101)=5, signed −3, flipped num 1=−3+4; one-bit range {−1,0} excludes +1 | agrees | none |
| 4.3 | m=0,2 | widths 0,3; image cardinalities 1,5; 2²=4<5≤8=2³ | agrees | none |
| repaired 4.4(i) | m=0,2; z=±2^m and z=−1 | digits ±1; (0,0,−1)→−4, (0,0,1)→4; (1,1,−1)→−1 | agrees | none |
| 4.4(ii–iii) | lengths 0–4; all pairs | pair counts 1,9,81,729,6561; zero digit-range or value-identity failures; (1,1)+(1,0)→(0,0,1), 3+1=4 | agrees | none |
| 5.1–5.4 | width four; one-bit strict comparison | counts 17,17,13,7; depths 7,7,7,3; strict comparison on 00,01,10,11 is 0,1,0,0 | agrees | restored; recomputed this round |
| 5.5 | width three, 1 and 3+1 | −1 has bits 111; negation allowance 3; signed sum −4≠4 outside [−4,4) | agrees | none |
| 5.6 | m=2,p=1,q=2 | low difference 3, borrow 1; signed value 3−4=−1=1−2 | agrees | none |
| 5.7 | m=1,2 | bounds 12280,18420 and depth 21; filed allowances 24568,36852 and depth 23 | stronger bounds imply filed bounds | none |
| 6.1 | n=1,2,3,4; a=2,b=1 | allowances 1,11,33,67; rectangular allowance 2, product 3·1=3 on three bits 110 | agrees | none |
| 6.2 | n=2,3,4; x=2,d=0 at n=2 | counts 38,81,140; restoring (3,2) versus core (0,2) | conventions correctly separated | restored; recomputed this round |
| 6.3 | w=2, signed −1 and −2 squared | low signed products 1=1 and 0≠4, latter outside range | agrees | none |
| 7.1 | n=0,1,2,3,w=1; w=0 | selector counts 0,3,9,21 and depths 0,2,4,6; zero payload count 0 | agrees | restored; recomputed this round |
| 7.2 | N=5,w=3; N=3,w=2; signed n=0 | validity vectors 11111000 and 1110; gate allowances 2 and 1; signed range rejects only little-endian 01 (value −2) | agrees | none |
| 7.3 | w=1, full Boolean code; two one-bit options | primary option valid codes 00,01,10; source valid codes 00,10,11; union allowance 0+0+1+1+7=9 | different flags explicitly distinguished | none |
| 7.4 | (a,b)=(1,1),(1,2),(2,1),(2,2) | order allowances 15,63,21,81; 1/2=2/4 but only first pair reduced; fixed-point a=b=1 gives 8 values in [−2,2) | agrees | restored; recomputed this round |
| 8.1–8.2 | w=k=e=1; three comparators then a self-comparator | per comparator 5, circuit 15, depth allowance 9; self-comparator leaves 15≤20 | agrees | none |
| 8.3 | h=2, bitonic 1001 and nonbitonic 1010 | 1001→0011; 1010→0101, unsorted | agrees | none |
| 8.4 | directed form, h=0–4 | comparators 0,1,6,24,80; Boolean input counts 2,4,16,256,65536; zero unsorted outputs | agrees | none |
| 8.4 coordinates | h=3,g=1,i=5 | partners 4,7,1 at j=0,1,2; low coordinate changes only at j=0 | agrees | none |
| 8.5 | h=2,10 | odd–even/bitonic counts 5/6 and 24063/28160; depths 3 and 55 | agrees | none |
| 9.1–9.3 | keys (1,0,1); four one-bit-key/data records | stable permutation (1,0,2), not (1,2,0); record comparator cost 33; odd–even 165, bitonic 198 | agrees | none |
| 10.1 | M=Q=2, widths one | stable positions (1,2,0,3); delivered (d(0),d(1)); 185+205+12=402 | agrees | none |
| 10.2 | sorted keys 001, values 2,3,7; values 3,−1 at equal keys | running sums 2,5,7 and 3,2; terminal tests 5≤5,7≤7 and 2≤2; interior 3>2 | agrees | none |
| 10.3 | every T≤4 trace on two addresses/two values, four initial states, both address orders | 37448 tests; sequential consistency versus stable adjacent condition: zero disagreements | agrees | none |
| 10.4 | write(a,1),read(a,v), initial value 0 or 1 | v=1 gives true,true; v=0 gives false,false; sorted permutation (0,1) | agrees | none |


Fresh calculations in this round:

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 2.5 count | n=5,6,7; s=3,5,9 | log₂(count)=34.341478,59.550065,113.744256 versus 32,64,128 | fails to certify n=5; certifies n=6,7 | none |
| 5.1–5.4 restored Checks | n=4 | adder/subtractor 2+3·5=17=5·4−3; comparison 1+3·4=13=4·4−3; equality 4+3=7=2·4−1; depths 7,7,7,3 | agree | repaired |
| 6.2 restored counts | n=2,3,4 | n(5(n+1)−3+1+3n)=38,81,140=8n²+3n | agree | repaired |
| 7.1 restored counts | n=2,3,w=1 | selector numbers 3,7; gate numbers 9,21=3(2^n−1); depths 4,6 | agree | repaired |
| 7.4 added cardinalities | (a,b)=(1,1),(1,2),(2,1),(2,2) | reduced-pair enumeration 3,7,7,15; formula allowances 15,63,21,81 | agree with new Check | none |
| 8.1 restored counts | w=1,…,5 | (4w−3)+4w=5,13,21,29,37; (2w−1)+2=3,5,7,9,11 | agree | repaired |
| 8.5 extended Check | h=2,3,4,10 | odd–even 5,19,63,24063; bitonic 6,24,80,28160; depths 3,6,10,55 | agree with both formulas | none |
| 10.3 equivalence | two addresses, two values, all T≤4 traces and four initial memories, one fixed address order | 18724 comparisons; sequential acceptance and stable-adjacent acceptance disagree 0 times | agrees in both directions | none |

For the universal claims, finite examples supplement the stated arguments. Gate substitution preserves evaluation by induction; the pairwise theorem follows because each wiring equation mentions at most two columns; the counting inequality compares the number of circuit descriptions with all truth tables; stable sorting and memory consistency follow from the order of positions within an address class. None of these proofs uses the conclusion as an input hypothesis.

### Suppliers and ownership

The dependency and section checks were rerun and returned:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The repair changes no Needs line or supplier contract. Main's supplier sections were reopened; their contracts are recorded below. Line numbers refer to the supplier README, without the display header added by the roadmap service.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | oriented and self comparators |
| 2.2 | DecisionTreeComplexity §1.1 | yes, line 67 | yes | trees, evaluation, least depth |
| 3.3 | PropositionalSatisfiability §1.1 | yes, line 70 | yes | clause models |
| 3.3 comparison | PropositionalSatisfiability §2.3 | yes, line 232 | yes | formula-specific Tseitin |
| 8.2 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | network application and depth |
| 8.2 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | zero–one principle |
| 8.3 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | network carrier |
| 8.3 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | monotone transport |
| 8.4 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | oriented networks |
| 8.4 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | reduction to Bool |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | odd–even counts |
| 9.1 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | permutation of inputs |
| 9.1 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | sorting linear orders |
| 9.2 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | odd–even specialization |
| 9.3 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | counts and standard padding |


The pinned comparator carrier was reopened in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57`: it is a list of oriented pairs, with no standard-network restriction built into the type. The comparator at line 64 handles a self-pair as the identity. The declarations `apply_comp_of_monotone`, `Sorts` and `sorts_of_sorts_bool`, at lines 187,193,207, carry the monotonicity and linear-order hypotheses used here. Tuple stability was reopened in `Mathlib/Data/Fin/Tuple/Sort.lean:180`. The wider pin inventory and arithmetic identities retain the round-6 evidence; limits on reopening it are listed below.

Object searches across the roadmap service distinguish polynomial circuits, query trees, clauses and abstract networks from the arbitrary-basis Boolean carrier. No second copy on main, conflicting head or dropped cited identifier was reported. The board index was read before checking the local packages. The plan's bitonic record is discharged by §§8.3–8.4, with the prescribed ownership sentence; it is not an outstanding request to a supplier.

Overlap check: read NEXPNotSubsetPPoly (pull request 5466), RankTestsAndBlockApproximation (7661), PlanarPricesInPositiveCharacteristic (7654), DecisionTreeComplexityPartII (3330), ArithmeticTensorPricesPartII (6991), ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. Abstract networks, zero–one and odd–even sorting belong to ComparisonSortingAndSelection; machine tableaux to SatisfiabilityComplexity; polynomial circuits to AlgebraicCircuitsAndValiantsClasses; query measures to DecisionTreeComplexity and its Part II. This roadmap supplies the general Boolean carrier and derivations; ArithmeticTensorPricesPartII §8.1 retains its application-specific derivability form. The rank-test and planar-price scopes do not claim that carrier. NEXP's adoption remains the previously settled coordination item below.

### Headlines and downstream use

The headline list is: universal circuit bounds and counting lower bounds; basis change; unique gate solutions, clauses and pairwise form; arithmetic size bounds; comparator realization, bitonic sorting and stable record sorting; memory consistency. No Suggested.lean is supplied at the design stage. Padding, expanded-binder, import and headline-signature probes therefore have no acceptance file to inspect; they are not reported as passing Lean tests. Elaboration: **not available (this lane does not elaborate)**.

Downstream use: pairwise circuit checking, 5 clauses: finite derivation → §1.5; evaluation → §1.1; helper columns → §3.5; sufficient width and nonempty columns → §3.5; acceptance equivalence → §§3.1,3.5.

Downstream use: stable record sorting, 5 clauses: padding → §9.1; order test → §8.1 and Layer 9; sorting network → §8.4 or ComparisonSortingAndSelection §4.5; stable permutation → §9.1 and Tuple.eq_sort_iff; counts → §§9.2–9.3.

Downstream use: memory consistency, 5 clauses: initial state and operations → §10.3; fixed address order → §10.3; stable permutation → Tuple.sort; adjacent-read equivalence → §10.3; zero-memory circuit bound → §10.3 and §5.4.

The targets concern finite mathematical circuits and relations, not executable software. The basis and linear-order statements retain their full generality. Source declarations are locators, not imports or instructions.

Filed text: 11 sections compared; departures: none.

| filed section of board issue 40689 | design location | disposition |
|---|---|---|
| §1 | §§1.1,1.5,2.1,2.2 | reworded/moved; source forms retained |
| §2 | §§1.2–1.4,2.3 | reworded; original bounds retained beside sharper ones |
| §3 | §§3.1–3.4 | reworded; previously corrected constant-output case and cyclic Checks retained |
| §4 | §§4.1–4.4,5.7 | moved/cited; both signed-digit endpoints retained |
| §5 | §§5.1–5.6 | carried; numerical Checks restored |
| §6 | §§6.1–6.3 | carried; division counts restored |
| §7 | §§7.1–7.4 | carried; source option/sum conventions retained beside local conventions; numerical Checks restored |
| §8 | §§8.1–8.5 | carried under settled local bitonic ownership; compare–exchange and odd–even counts restored |
| §9 | §§9.1–9.3 | carried, including odd–even specialization and N=1 |
| §10 | §§10.1–10.4 | carried, including fixed address order and HostCargo attribution |
| §11 | §§2.4–2.5 | carried, including the filed n≥7 corollary and n=1,2 negative controls |

The historical assertions about exhaustive and random runs are not treated as new runs. The mathematical examples and the source forms remain distinct from empirical claims. The Summary carries the filed motivation with the board package names corresponding to the shorter names used in the filed text.

Source independence: the round-6 comparison of 21 passages with 3 sources is retained for unchanged prose; this round reopened the sampled source passages in DSL, Deck, DSLLift, DSLArithmetic, Arith, Batch and Shared/Batcher, and the two Savage theorem passages and Batcher's merge and switching passages. No copied prose was identified in the repair. Largest share remains OAI26lib, 24 of 36 source/numbered-target occurrences under the previous counting convention. The module arrangement differs from the roadmap's dependency order; the full repository contents inventory was not recertified.

Research link: Savage (1998) supplies circuit-complexity mathematics; Batcher (1968) supplies sorting networks. The OAI26lib modules carry derivations, local gate equations and stable-record applications for the tensor and number-theoretic programme described in the filed motivation. This rests on the opened declarations and README application descriptions, not an independent certification of that programme.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the OAI26lib derivation, local-equation and record-application forms. The field is mathematical theoretical computer science. The previous publication evidence for Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) is retained; finite types, BitVec and comparator networks supply the formal base.

## Beyond the filed text

The existing additions are pullback of derivations, least-depth juxtaposition, sharper circuit allowances, the pairwise helper-column form, minimum offset-code width, total division at zero, smaller validity tests, the mirror sorting form, and monoid-valued running totals. This repair adds the rational-code cardinalities, lookup and compare–exchange depths, and the per-step division count; these were checked above.

## Not verifiable

- Lean elaboration, expanded types and one-tactic proofs are unavailable in this design lane.
- Savage's cached Chapter 2 has corrupted numerical typography. Theorems 2.7.1 and 2.12.1 were opened, but printed page numbers and all numeral glyphs were not independently recertified from images. Their local circuit statements were checked separately.
- The complete pinned declaration inventory was not reopened declaration by declaration. The interfaces newly opened are identified above; unchanged arithmetic interfaces retain the previous review's evidence.
- OAI26lib was read as text, not built. Its full contents inventory and licence were not independently re-audited. In particular, shield was not unfolded; the report makes no new assertion that its values are the literal numerals displayed as arguments.
- Earlier exhaustive-run claims at larger bounds were not independently executed. The new enumeration has 18724 cases, not the prior review's two-order count of 37448.
- The roadmap author's identity was not sufficiently specified for a complete personal-authorship comparison. Source authors are Savage, Batcher and OpenAI; no identity inference was used.

## Source issues

- none

## For the human reviewers

- NEXPNotSubsetPPoly still plans the common circuit carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md:15`, pull request 5466. Its adoption of this owner and merge coordination remain the previously settled maintainer matter.
- The local bitonic sections retain the designated supplier statements. The filed edits to ComparisonSortingAndSelection's existing scope sentences remain the previously recorded maintainer matter.
- The full contents inventory of OAI26lib, the source with the largest locator share, was not reopened. The cited module passages were compared; the broader independence claim retains the earlier review's qualification.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "04164d0cb4bfe8aba2a9f036715a97757f52ffbb", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic~7", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
