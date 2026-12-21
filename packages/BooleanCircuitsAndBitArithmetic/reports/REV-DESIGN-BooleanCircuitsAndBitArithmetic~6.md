<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7918781136 -->
Review (codex) of c72e232

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources, with no copied prose identified; largest share OAI26lib, 24 of 36 source/numbered-target occurrences, counting each source once per target and excluding the terminal references. The opened module headings do not reproduce the roadmap's layer sequence: representation precedes arithmetic, §8.2 precedes stable record realization, and §10.1 uses §9.3. OAI26lib is a module collection rather than a book with one table of contents; its full repository contents were not independently inventoried this round.

**Research link:** Savage (1998) supplies circuit-complexity mathematics; Batcher (1968) supplies sorting networks. The OAI26lib modules opened here carry derivations, local gate equations and stable-record applications used by the tensor and number-theoretic programme described in the filed motivation. This rests on the opened declarations and README application descriptions, not an independent certification of that programme.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the OAI26lib derivation, local-equation and record-application forms. The field is mathematical theoretical computer science. The previous publication evidence for Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) is retained; finite types, BitVec and comparator networks supply the formal base.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Several filed numerical Checks are still omitted.

   The design loses explicit examples that the filed specification requires it to carry. In the filed text of board issue 40689, §5's Check specifies, at width four, addition, subtraction, comparison and equality counts 17, 17, 13, 7 and depths 7, 7, 7, 3. The corresponding Checks in `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, lines 637–674, instead stop at widths one, two and three. The filed §6 Check gives division counts 38, 81, 140 at widths two, three and four; §6.2's Check, lines 775–778, gives only the division-by-zero example. The filed §7 Check gives lookup counts 3, 9, 21 at address widths one, two and three, and rational-comparison counts 15, 63, 21, 81 at parameter pairs (1,1), (1,2), (2,1), (2,2). Only the first lookup count appears at line 818; none of those rational counts appears in §7.4's Checks, lines 893–899. The filed §8(a) Check also gives compare–exchange counts 5, 13, 21, 29, 37 at widths one through five; §8.1's Check, lines 928–931, keeps only the first. Substituting w=1,…,5 into 8w−3 recovers that list.

   Restore these numerical Checks beside their corresponding targets, retaining the existing examples. Substitution in the displayed formulas gives precisely the filed values: 5·4−3=17, 4·4−3=13, 2·4−1=7; 8n²+3n gives 38,81,140; 3(2^n−1) gives 3,9,21; and §7.4's formula gives 15,63,21,81. Their being special cases is no reason to remove filed statements. The mathematical Checks can be restored without claiming that a new exhaustive implementation run has occurred. This finding concerns these explicit numerical assertions, not a quota of tests or a demand to reproduce an unverifiable historical testing claim.

**Summary.** The previous two findings are repaired, and the sampled mathematical statements and dependency checks pass. Several numerical Checks explicitly present in the filed text are still absent; their removal is a fidelity defect even though the retained general bounds imply their values. There is one small correction and no format notes.

## C01 — The opening omits the filed end goal and the chain of applications.

The opening at `packages/BooleanCircuitsAndBitArithmetic/design/README.md:3` describes the library built here but omits why this supplier was filed. The filed text of board issue 40689, “Why it matters for the library”, names NoPatchRuleByDiagonalization, ArithmeticTensorProductFormula and ActivationOfProjectedProducts and the eventual statements about zeros, elliptic-curve rank and Ш, divisor classes over finite fields and function-field BSD. Add a short opening sentence carrying that motivation, preserving its qualification “given named inputs”; do not assert those downstream results unconditionally. This is a motivation correction, not a mathematical departure finding.

## Verified sound

The 45 numbered README targets, the plan's target structure and formulas, the source manifest, the eleven filed sections and both previous findings were inspected. No design or source-manifest entry was changed. No maintainer notes were supplied. This is a design review: no Suggested.lean is supplied, so the Lean acceptance-file, padding and expanded-binder probes are not applicable yet. Elaboration: **not available (this lane does not elaborate)**.

### Previous findings

| previous finding | disposition | repaired passage and verification |
|---|---|---|
| F01 (also called R01 in the prior tables), missing formal-development attributions | repaired | §1.2 now names “Makes.input and Makes.output”; §3.1 names “WirePlan” and “Makes.realize”; §3.2 names “Eqn, Sat and program”. The restored locators also occur in §§4.3–4.4, 5.1–5.3, 6.1–6.3, 7.2–7.3, 8.4, 9.2 and 10.2. The source table below records the actual declarations opened, including differences of conventions and bounds. |
| F02 (also called R02), missing cyclic-equation counterexamples | repaired | §3.1, lines 391–394, now says “The equation v = ¬v has no solution” and “the equation v = v has the two solutions 0 and 1.” Evaluation gives solution cardinalities 0 and 2, respectively. Neither is an allowed earlier-gate equation. |

The same-pattern pass found R01 above. The added endpoint signed-digit Check and the n=1,2 counting negative controls are true. The source attributions distinguish statement forms from proof routes: in particular WirePlan imposes uniqueness as a field, ALU.sub truncates natural subtraction, and the source Option flag is the complement of the primary code used here.

### Sources and sampled targets

The supplied cached texts were used; no additional source was needed. “Local” below means that the target explicitly supplies its own derivation, not that a cited book proves its particular constant. No author-marked unverified locator was found. Working source line numbers below refer to the extraction of the named module, not to the repository file's lines.

| sampled target | source or derivation opened | result |
|---|---|---|
| 1.4 Juxtaposition and parallel composition | §1.1 gate lists, §1.2 output deletion | Concatenation adds sizes and takes the maximum of output depths; deleting either output block gives the lower bounds, also with infinity. |
| 2.1 Truth tables | local XOR expansion and §§1.1,1.4 | Two functions of n−1 bits and two further gates give L(n)=2L(n−1)+2; depth increases by two. Base cases 0,1,2 are separate. |
| 4.2 Two's complement | Lean core Init/Data/BitVec/Lemmas.lean:575,656,684,766,790,2807,2850; OAI26lib DSL.lean, Codec.signed, extraction 191–213 | Range, injection and the n+2-bit source code agree. The direct extension lemma is toInt_signExtend_of_le; the cited toInt_signExtend states the more general balanced-remainder identity. |
| 4.3 Offset code | OAI26lib Wire/Int.lean, Signed/equiv, extraction 168–180 | z↦z+m maps the bounded integers bijectively to Fin(2m+1). The minimum-width assertion is locally derived, not attributed to this source. |
| 4.4 Signed digits | local transfer equations; OAI26lib Stamp/Series.lean, exists_digits, extraction 26–43 | The source proof explicitly extracts integrality and the absolute-value bound from Coeff. It proves existence without prescribing the top digit. The stronger digit pattern and addition rule are local. |
| 5.1 Addition | Savage Theorem 2.7.1, extraction 1082–1094; OAI26lib DSLArithmetic.lean 120–135 and Wire/Nat.lean 151–171 | Savage's size and weaker depth are distinguished from the local bound. The formal-source allowances are 2n larger-basis steps for low bits and 16n binary steps, respectively. Printed digits in Savage's extraction remain a limitation below. |
| 5.3 Comparison | §5.2 borrow recurrence; OAI26lib Wire/Nat.lean, Cost.ltN, extraction 213–219 | The source states the looser 16n increment. Removing difference outputs gives 1+4(n−1); non-strict comparison can use the initial borrow of x−y−1. |
| 5.5 Two's complement | Savage §2.8, extraction 1150–1200; core neg_eq_not_add:4095, slt_iff_toInt_lt:861, toInt_add:3857 | The book provides signed interpretation/complement-and-add, not these improved counts. Modular addition uses balanced remainder; the stated range removes overflow. |
| 6.1 Multiplication | local shifted-row additions; OAI26lib Wire/Arith.lean, Cost.mulNat, extraction 53–61; core toNat_mul:4266 | ab partial products and b−1 a-bit additions give the stated bound. The source has span x·(shield 2048·(1+span x+span y)); equality of shield 2048 with a literal numeral was not assumed. |
| 7.1 Lookup | local selector tree and §§1.3,1.4 | 2^n−1 selectors per output bit, depth 2n; zero width and zero address width need no gates. |
| 7.2 Encodings and validity tests | local fixed-threshold tests; OAI26lib DSL.lean, Codec at 67–71 and Codec.signed at 191–213; Wire/Bus.lean, Valid/Ready at 25–35 | Codes are injective; validity is membership in the image. Ready actually bundles a stronger two-flag update, from which the stated validity allowance follows. |
| 8.2 Networks realised as circuits | ComparisonSortingAndSelection §§4.1–4.2; pinned network apply/zero–one declarations | Oriented comparators and self-comparators agree. Four gates per payload bit plus the given comparison give the exact route count; max(e,1)+2 accommodates depth-zero tests. |
| 8.3 Bitonic merge | Batcher p.309, extraction 363–435; OAI26lib Shared/Batcher.lean, merge at 89–98 | The source explicitly permits cyclic rotation and gives the min/max split, two bitonic halves and separation. Its size/depth match h·2^(h−1), h. |
| 10.1 Batched lookup | Batcher p.311/Figure 9, extraction 732–752; OAI26lib Sort/Batch.lean, deliver_batch at 121–139 and Gates.batch_wire at 147–149 | Batcher is correctly only a comparison. The formal source has surjective memory coverage, injective address keys and data consistency. The local formulation requires each query to occur and allows repeated table addresses with the same d-value. |
| 10.3 Memory traces | local per-address induction; Tuple.sort and eq_sort_iff at the pin | Stability preserves chronological order within each address. The sorted-input circuit is a separate test, not a claim that sorting costs no gates. |

Restored passages beyond the sample were checked against OAI26lib: Wire/Deck.lean, Op/Makes at extraction 35–45, input/output at 62–84 and Cost/Gates at 206–210; DSLRealize.lean, WirePlan/trace_iff at extraction 1036–1048 and Makes.realize at 1236–1244; Diag/Program.lean, program at 47–54; DSLArithmetic.lean, Low.sub and Low.mul at 148–159; Wire/Nat.lean, ALU.sub_cost at 173–176; Wire/Arith.lean, qrNat at 98–106; Wire/Bus.lean, product and Option instances at 100–108,172–177,217–228; Sort/Pass.lean, network/length_network/sorted at 344–373; Sort/Reorder.lean, reorder at 19–20; HostCargo.lean, Step and steps_iff at 149–151,244–246. Shared/Batcher.lean's sort_map at 122–127 and partner_local/partner_cross at 438–449 were also opened. These support the restored descriptions without treating the formal files as pinned imports.

### Adversarial values

Fresh finite enumerations supplement the mathematical arguments; they do not prove universal circuit bounds. Rows explicitly marked retained are computed evidence from round 5. The remaining rows are direct calculations or fresh enumerations in this round.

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
| 5.1–5.4 | width four; one-bit strict comparison | counts 17,17,13,7; depths 7,7,7,3; strict comparison on 00,01,10,11 is 0,1,0,0 | agrees | R01 restores filed values |
| 5.5 | width three, 1 and 3+1 | −1 has bits 111; negation allowance 3; signed sum −4≠4 outside [−4,4) | agrees | none |
| 5.6 | m=2,p=1,q=2 | low difference 3, borrow 1; signed value 3−4=−1=1−2 | agrees | none |
| 5.7 | m=1,2 | bounds 12280,18420 and depth 21; filed allowances 24568,36852 and depth 23 | stronger bounds imply filed bounds | none |
| 6.1 | n=1,2,3,4; a=2,b=1 | allowances 1,11,33,67; rectangular allowance 2, product 3·1=3 on three bits 110 | agrees | none |
| 6.2 | n=2,3,4; x=2,d=0 at n=2 | counts 38,81,140; restoring (3,2) versus core (0,2) | conventions correctly separated | R01 restores filed counts |
| 6.3 | w=2, signed −1 and −2 squared | low signed products 1=1 and 0≠4, latter outside range | agrees | none |
| 7.1 | n=0,1,2,3,w=1; w=0 | selector counts 0,3,9,21 and depths 0,2,4,6; zero payload count 0 | agrees | R01 restores 9,21 |
| 7.2 | N=5,w=3; N=3,w=2; signed n=0 | validity vectors 11111000 and 1110; gate allowances 2 and 1; signed range rejects only little-endian 01 (value −2) | agrees | none |
| 7.3 | w=1, full Boolean code; two one-bit options | primary option valid codes 00,01,10; source valid codes 00,10,11; union allowance 0+0+1+1+7=9 | different flags explicitly distinguished | none |
| 7.4 | (a,b)=(1,1),(1,2),(2,1),(2,2) | order allowances 15,63,21,81; 1/2=2/4 but only first pair reduced; fixed-point a=b=1 gives 8 values in [−2,2) | agrees | R01 restores counts |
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

### Suppliers and duplication

The library searches were by circuit, derivation and network objects as well as by proposed names. The opened pinned declarations include `Tuple.sort`, `Tuple.monotone_sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort` in Mathlib/Data/Fin/Tuple/Sort.lean:82,97,180,257; `TauCeti.ComparatorNetwork`, `comparator`, `apply`, `apply_comp_of_monotone`, `Sorts`, `sorts_of_sorts_bool` in TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57,64,145,187,193,207; and `DecisionTree`, `DecisionTree.eval`, `DecisionTree.depth`, `decisionTreeDepth_le_iff` in TauCeti/Combinatorics/DecisionTree/Basic.lean:64,78,84,245. The comparator carrier is a list of oriented pairs, with no built-in restriction to standard comparators. The arbitrary-basis, free-constant, multi-output circuit carrier is not supplied by these definitions.

All supplier sections below were opened on main. The repair adds no new supplier edge.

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

Comparison citations also resolve: SatisfiabilityComplexity §5.2 at README line 612 supplies the machine-specific tableau; AlgebraicCircuitsAndValiantsClasses §1.1 at line 97 treats polynomial circuits and counts inputs. ArithmeticTensorPricesPartII §8.1, pull request 6991, explicitly states the B_max(4,w) derivability specialization at README line 690. It remains a comparison, not an upward supplier. The existing external adoption issue concerning NEXPNotSubsetPPoly is retained for humans below rather than reopened as a previously settled finding.

Dependency output:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

Section output:

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

There is no upward or cyclic edge. The bitonic plan record is discharged by local §§8.3–8.4 under the stated ownership allocation, not left as a missing prerequisite. The supplied board package index has no package entries, and the overlap inventory reports no competing head or dropped cited identifier. No second copy on main was identified.

Overlap check: read NEXPNotSubsetPPoly (pull request 5466), RankTestsAndBlockApproximation (7661), PlanarPricesInPositiveCharacteristic (7654), DecisionTreeComplexityPartII (3330), ArithmeticTensorPricesPartII (6991), ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. Abstract networks/zero–one/odd–even sorting belong to ComparisonSortingAndSelection; machine tableaux to SatisfiabilityComplexity; polynomial circuits to AlgebraicCircuitsAndValiantsClasses; query measures to DecisionTreeComplexity and its Part II. This roadmap owns general Boolean circuits and derivations; ArithmeticTensorPricesPartII retains its application-specific derivability form. The rank-test and planar-price roadmaps do not claim the generic circuit carrier. NEXP's carrier adoption remains the settled coordination item.

### Headline and downstream use

The headline list is universal circuit bounds, counting lower bounds, basis change, unique gate solutions/CNF/pairwise form, arithmetic counts, network realization, bitonic sorting, stable sorting and memory consistency. There is no Lean target file to contain padding, sorry'd data, set_option, missing binders or stand-in headlines at this design stage. The recursive constructions here specify mathematical circuits and their bounds; they do not introduce executable software or a computational experiment as a target.

Downstream use: pairwise circuit checking, 5 clauses: finite derivation → §1.5; evaluation → §1.1; helper columns → §3.5; width and nonempty-column hypotheses → §3.5; acceptance equivalence → §§3.1,3.5.

Downstream use: stable record sorting, 5 clauses: padding → §9.1; order/test → Layer 9 and §8.1; network → §8.4 or ComparisonSortingAndSelection §4.5; stable permutation → §9.1 and Tuple.eq_sort_iff; counts → §§9.2–9.3.

Downstream use: memory consistency, 5 clauses: initial state and operations → §10.3; address order → §10.3 opening; stable permutation → Tuple.sort; adjacent-read equivalence → §10.3; zero-memory circuit bound → §10.3 and §5.4.

Filed text: 11 sections compared; departures: R01.

| filed section of board issue 40689 | location in design | disposition |
|---|---|---|
| §1 | §§1.1,1.5,2.1,2.2 | reworded/moved; source attribution restored |
| §2 | §§1.2–1.4,2.3 | reworded; original bounds retained beside sharper ones |
| §3 | §§3.1–3.4 | reworded; constant-output correction retained; cyclic Checks restored |
| §4 | §§4.1–4.4,5.7 | moved/cited; endpoint Check restored |
| §5 | §§5.1–5.6 | statements carried; explicit four-bit Check NOT CARRIED, R01 |
| §6 | §§6.1–6.3 | statements carried; division-count Check NOT CARRIED, R01 |
| §7 | §§7.1–7.4 | original option/sum forms identified and their bounds retained in §7.3's source paragraph; numerical Checks partly NOT CARRIED, R01 |
| §8 | §§8.1–8.5 | statements carried under settled local bitonic ownership; small-width comparator count list is another instance of R01's omitted numerical Checks |
| §9 | §§9.1–9.3 | carried, including odd–even specialization and N=1 |
| §10 | §§10.1–10.4 | carried with the fixed address order and HostCargo attribution |
| §11 | §§2.4–2.5 | carried, including n≥7 corollary and restored n=1,2 negative controls |

The exhaustive-run reports in the filed Checks were not independently certified at their full original ranges. They should not be converted into claims of freshly executed tests. The mathematical cases actually checked here are explicitly bounded in the adversarial table.

Source independence: 21 passages compared with 3 sources, with no copied prose identified; largest share OAI26lib, 24 of 36 source/numbered-target occurrences, counting each source once per target and excluding the terminal references. The opened module headings do not reproduce the roadmap's layer sequence: representation precedes arithmetic, §8.2 precedes stable record realization, and §10.1 uses §9.3. OAI26lib is a module collection rather than a book with one table of contents; its full repository contents were not independently inventoried this round.

Research link: Savage (1998) supplies circuit-complexity mathematics; Batcher (1968) supplies sorting networks. The OAI26lib modules opened here carry derivations, local gate equations and stable-record applications used by the tensor and number-theoretic programme described in the filed motivation. This rests on the opened declarations and README application descriptions, not an independent certification of that programme.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers the OAI26lib derivation, local-equation and record-application forms. The field is mathematical theoretical computer science. The previous publication evidence for Savage (Addison-Wesley, 1998) and Batcher (AFIPS Proceedings 32, 1968) is retained; finite types, BitVec and comparator networks supply the formal base.

## Beyond the filed text

The design adds pullback of derivations, least-depth juxtaposition, sharper circuit allowances, the pairwise helper-column form, minimum offset-code width, total division at zero, smaller validity tests, the mirror sorting form, and broader monoid-valued running totals. The restored positive signed-digit endpoint is the new Check in this repair. These additions were reviewed as statements, not substituted for the filed forms.

## Not verifiable

- Lean elaboration, expanded types and one-tactic proofs are unavailable in this design lane.
- Savage's cached text has corrupted printed digits. The numbered theorem and the signed-arithmetic discussion were opened, but printed page numbers 60–62 and numerical typography were not independently recertified from page images in this round.
- The complete pinned declaration inventory was not reopened declaration by declaration; the interfaces actually opened are enumerated above. No claim is made here that a failed name search proves the absence of all equivalent library mathematics.
- The complete OAI26lib repository contents and its licence were not independently re-audited. The named source modules were read as text; their proofs were not built. In particular, shield was not unfolded, and no new claim about its numerical value is made.
- Earlier filed claims of exhaustive or random runs at larger bounds are not evidence of runs made by this reviewer. Fresh enumeration sizes are given in the table.
- The roadmap author's identity is insufficiently specified for a complete personal-authorship comparison. Source authors are Savage, Batcher and OpenAI; no identity inference was used.

## Source issues

- none

## For the human reviewers

- NEXPNotSubsetPPoly still plans the common circuit carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md:15`, pull request 5466. Its adoption of this owner and merge coordination remain the previously settled maintainer matter.
- The local bitonic sections retain the designated supplier statements. The filed edits to ComparisonSortingAndSelection's existing scope sentences remain the previously recorded maintainer matter.
- The full contents inventory of OAI26lib, the source with the largest locator share, was not reopened. The cited module headings and passages were compared; the broader independence claim retains the earlier review's qualification.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "c72e23213411f6459847c4e82b443d2028b4a99c", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic~6", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
