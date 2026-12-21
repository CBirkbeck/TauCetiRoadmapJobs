<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7916723692 -->
Review (codex) of 364a3c3

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources: §§1.2,1.3,1.5,2.5,3.5,4.2,7.2,7.3,8.4,9.1. No copied prose identified. Largest share is OAI26lib, 12 of 24 citations counted once per source per numbered target, excluding the terminal references. Its opened DSL/DSLLift/Reorder section structure does not reproduce this layer sequence; the broader contents comparison is retained from round 4. Arithmetic depends on word interpretation and addition, and network realization precedes stable record applications.

**Research link:** Savage (1998) supplies the circuit-complexity background and Batcher (1968) the sorting-network results. The opened OAI26lib derivation, pairwise and stable-record modules supply forms used in the tensor/number-theoretic applications named by the README; this is a mathematical library of finite functions and circuit bounds.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, pairwise and record-application forms. The field is mathematical theoretical computer science. The previous review's verified Savage publication (Addison-Wesley, 1998) and Batcher proceedings (Spring Joint Computer Conference, 1968) evidence is retained. Native words, finite types and comparator networks supply the base.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The design drops the filed formal-development citations for several retained statements.

   The reader loses the filed identification of these results with statements in the formal development. The filed text of board issue 40689 cites HeckeWeil/Flats/Wire/Deck.lean in §§1–2; Tensor/Diagonal/DSLRealize.lean and HeckeWeil/Flats/Diag/Program.lean in §3; HeckeWeil/Flats/Stamp/Series.lean and Wire/Int.lean in §4; Tensor/Diagonal/DSLArithmetic.lean and HeckeWeil/Flats/Wire/Nat.lean in §5; DSLArithmetic.lean and Wire/Arith.lean in §6; Wire/Bus.lean in §7; Sort/Pass.lean in §8; and Tensor/Diagonal/HostCargo.lean in §10. None of those file citations occurs in the design README or its references, although their mathematical subjects remain. For example, §§3.1–3.2, lines 363–384, retain unique solutions and reindexing sums but omit both of the formal-development attributions filed with them. The design report explicitly records the decision not to cite the unread files in `packages/BooleanCircuitsAndBitArithmetic/reports/DESIGN-BooleanCircuitsAndBitArithmetic.md`, lines 276–285; the repair reports contain no finding-based correction authorizing their removal.

   Restore the filed attributions beside the corresponding targets, preserving the distinctions between their forms and the roadmap's forms. Use file/declaration locators when available; record inability to inspect a development as a verification limitation, rather than silently dropping the filed citation. This finding concerns the observable departure from the filed text, not an assertion that any unread source proves a different theorem. No mathematical statement or proof route needs replacing.

2. **F02** (P2) The filed counterexamples to uniqueness without gate ordering are absent.

   The filed text of board issue 40689, §3 Check, explicitly distinguishes the two failures caused by allowing a gate to read itself. In `packages/BooleanCircuitsAndBitArithmetic/design/README.md`, §3.1, lines 363–369, the unique-solution theorem and its induction route remain, but these counterexamples occur nowhere in the design. Neither is recorded as corrected in a repair.

   Restore a Check after §3.1: if self-reference were allowed, the equation v = ¬v would have zero Boolean solutions, whereas v = v would have two, 0 and 1. Direct evaluation gives 0 ≠ 1 and 1 ≠ 0 for the first equation, and 0 = 0 and 1 = 1 for the second. Both therefore distinguish the earlier-gate condition from the cyclic alternative. This is restoration of filed material, not a proposed quota of Checks.

**Summary.** The previous missing-order finding is repaired, and the sampled mathematics and both dependency checks pass. Two fidelity findings remain: omitted formal-development citations and omitted cyclic-equation counterexamples from the filed text. There are no small corrections or format notes.

## Verified sound

The 45 README targets and the 45 plan statements were read. This incremental review retains the previous round's computed adversarial rows for unchanged material; it does not treat an earlier prose assurance as a new calculation. The repaired sections and this round's 15 sampled targets were examined afresh. No design or source-manifest entry was changed.

Previous finding, checked first:

| previous finding | disposition | repaired passage and evidence |
|---|---|---|
| F01, called R01 in the previous tables | repaired | §10.3 now says “Fix a linear order ≤ on the set A of addresses”; §10.4 says “Let A carry the linear order ≤ fixed in 10.3”. The plan has the same hypothesis in targets 10.3 and 10.4, and target 9.1 specifies the order ≺. `Mathlib/Data/Fin/Tuple/Sort.lean:39` supplies `[LinearOrder α]`, with `eq_sort_iff` at line 180. The computed two-order trace tests below agree. |

No maintainer notes were supplied. The prior settled allocation of the local bitonic sections and the external NEXP circuit adoption is not reopened here.

### Sample and source verification

A locally derived result is checked against its stated derivation, not represented as a theorem from a textbook. There are no author-marked unverified locators in the design.

| sampled target | source or derivation opened | outcome |
|---|---|---|
| 2.1 Truth tables | §§1.1,1.4 and the XOR expansion in §2.1 | Two smaller functions plus two gates give L(n)=2L(n−1)+2; depth adds two. The n=0,1,2 clauses are separate. |
| 2.2 Decision trees | DecisionTreeComplexity §1.1; `TauCeti/Combinatorics/DecisionTree/Basic.lean:64,78,84,245` | Leaf constants and selectors agree with the first-subtree-on-false convention. |
| 2.3 Change of basis | §§1.2,1.3,2.1 | Gate substitution applies separately to size and depth minimizers. Representability excludes the false 0·∞ case. |
| 2.4 Counting circuits | §1.1 and binary-gate normalization | Counts functions using padded binary circuits, not all unary/binary presentations. |
| 2.5 Functions of large size | §2.4; Savage Theorem 2.12.1, extraction lines 1992–2021 | The explicit n≥6 statement is locally derived. Savage states the asymptotic standard-basis comparison with 0<ε<1 and a threshold on n. Printed page 77 was not independently recovered from the corrupted digits this round. |
| 3.1 Unique solution | §1.1, earlier-gate induction | Includes zero gates. The omitted negative controls are R02. |
| 3.5 Pairwise form | OAI26lib, Tensor/Diagonal/DSLLift.lean, JointPairs and lift, lines 139–140,205–208 | Repeated columns and nonempty column type agree. The source uses q≥max(4,w); the design's arbitrary-basis extension has its own binary-constraint argument with q≥r. |
| 4.2 Two's complement | Lean core `Init/Data/BitVec/Lemmas.lean:575,656,766,790,2807`; OAI26lib DSL.lean, Codec.signed, lines 191–205 | Conditional signed interpretation, range and extension agree; the source code uses n+2 low bits. |
| 4.4 Signed digits | displayed transfer identity and Euclidean division | s_i=2t_(i+1)+u_i telescopes; the look-back excludes digit ±2. Earlier exhaustive length-four values retained below. |
| 5.3 Comparison | §5.2 borrow chain | Removing the difference outputs gives the stated allowance; non-strict comparison reverses the arguments and absorbs the final complement in the output gate. |
| 6.3 Low bits of a product | §6.1; Lean core `Init/Data/BitVec/Lemmas.lean:4325` | `toInt_mul` gives balanced remainder modulo 2^w; the stated range is precisely what removes that remainder. |
| 8.2 Networks as circuits | ComparisonSortingAndSelection §§4.1–4.2 and §8.1 | Each non-self comparator costs k+4w; self-comparators may be omitted. Wire depths bound composed depth. |
| 8.4 Bitonic sorting | Batcher pp. 309–310, extraction lines 363–435,519–565; §8.3 | The cyclic bitonic splitting and the comparator/depth formulas agree. Directed and mirror routes are distinguished. OAI26lib's auxiliary partner declarations were not reopened this round. |
| 8.5 Counts on words | Batcher p. 310, lines 526–565; ComparisonSortingAndSelection §4.5 | Odd–even and bitonic comparator counts multiply the same compare–exchange cost. |
| 9.1 Key fact | OAI26lib HeckeWeil/Flats/Sort/Reorder.lean, packet, key, route_data, lines 86–127; `Tuple.eq_sort_iff` | Flag first and position last force the stable real prefix. The source's repeated dummy record is correctly distinguished from the design's padding. |

### Adversarial values

“Retained” explicitly means a computed row from round 4, not a newly executed exhaustive test. All other rows are calculations made during this review. These finite computations accompany the stated induction and substitution arguments; they are not proofs of universal bounds.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 2.1 | n=0,1,2,3,4; n=12 | (L,Δ)=(0,0),(1,1),(1,1),(4,3),(10,5); at 12, (3070,21). Recurrence gives 2·4+2=10 and 3+2=5 | agrees | none |
| 2.2 | leaf; query with leaves 0,1 | Minimum size/depth 0/0; allowances respectively 0/0 and 3/2 | agrees | none |
| 2.3 | XOR; empty basis, c=e=0 | 4=4·1 and 3=3·1; without representability one obtains the false 1≤0·∞=0 | hypothesis necessary | none |
| 2.4 | (n,s)=(0,0),(1,0),(0,1) | Functions 2≤2, 3≤3, 2≤192; unary-inclusive presentations 216>192 | binary reduction necessary | none |
| 2.5 | n=5,6,7,8, s=floor(2^n/(2n)) | log₂ bound=34.341478,59.550065,113.744256,217.303838 versus 32,64,128,256 | required n=6,7,8 tests pass | none |
| 3.1–3.3 | one AND gate; empty gate list | Four inputs/four solutions; output-one fibres 1=1. Zero gates give one empty solution for each input | agrees | none |
| 3.1 filed Check | self-referential negation and identity | Solution sets ∅ and {0,1}, cardinalities 0 and 2 versus acyclic uniqueness 1 | missing filed examples are true | R02 |
| 3.5 | XOR helpers; no columns and constant-zero output | Accepted rows (1,0,(1,0)),(0,1,(0,1)); rejected (1,1,(1,0)). Empty-column pair test=true while table membership=false | hypotheses necessary | none |
| 4.2 | word 101 little endian; n=0 | num=5, signed=−3, flipped num=1=−3+4; one-bit signed range {−1,0} excludes +1 | agrees | none |
| 4.4 | (1,1)+(1,0); all pairs through length 4 | z=(0,0,1), value 4=3+1; retained pair counts 1,9,81,729,6561, zero value/range failures | agrees | none |
| 5.1,5.3 | widths 1,2; strict one-bit comparison | Addition size/depth (2,1),(7,3); comparison values on 00,01,10,11 are 0,1,0,0, with allowance 1 | agrees | none |
| 6.1–6.2 | n=1,2,3,4; n=2,x=2 | Multiplication allowances 1,11,33,67; d=1 gives (2,0), d=0 restoring (3,2), core (0,2) | agrees | none |
| 6.3 | two-bit signed −1 and −2 | (−1)² low signed value 1=1; (−2)² low signed value 0≠4, outside range | agrees | none |
| 8.2 | 3 comparators, w=k=e=1 | Constructed size 15=3·5, depth allowance 9; appended self-comparator leaves 15≤20 | agrees | none |
| 8.3 | four-wire merge | 1001→0011; nonbitonic 1010→0101 | correct negative control | none |
| 8.4 | h=0,1,2,3,4, directed form | Counts 0,1,6,24,80; 2,4,16,256,65536 Boolean inputs; zero unsorted outputs | agrees; mirror-form row retained from round 4 | none |
| 8.4 partners | h=3,g=1,i=5 | Partners 4,7,1 at stages 0,1,2 | agrees | none |
| 8.5 | h=2 and h=10 | Counts (5,6),(24063,28160); depths 3 and 55 | agrees | none |
| 9.1–9.3 | keys (1,0,1); N=4,w_k=w_d=1 | Stable permutation (1,0,2), data (b,a,c); per-comparator costs 33=33; odd–even 165, bitonic 198 | agrees | none |
| 10.1 | M=Q=2, widths 1 | Retained calculation: 185+205+12=402 | agrees | none |
| 10.2 | keys 00, values 3,−1, limit 2 | Prefix totals 3,2; terminal total 2≤2, while interior 3>2 | agrees | none |
| 10.3 repaired | all T≤4 traces, two addresses, two values, four initial states, both orders | 37448 (trace,initial-state,order) tests; sequential consistency versus stable adjacent condition: zero discrepancies | repaired hypothesis works | none |
| 10.3 order witness | writes (a,0),(b,0), zero initial state | π=(0,1) for a<b, π=(1,0) for b<a; both tests true in both orders | agrees | none |
| 10.4 | write(a,1), read(a,v); initial value 0 or 1 | v=1 gives consistency=true twice; v=0 gives false twice; stable order (0,1) in either address order | agrees | none |

The other unchanged numerical rows retained from round 4 cover §§1.1–1.5, 3.4, 4.1, 4.3, 5.2, 5.4–5.7 and 7.1–7.4. No repair changed those statements. In particular, they include the zero-width codes, signed overflow, invalid-code rejection and option-tag distinctions.

### Suppliers and ownership

Main's ComparisonSortingAndSelection §§4.1,4.2,4.5 were opened at README lines 363,400,478; DecisionTreeComplexity §1.1 at line 67; PropositionalSatisfiability §§1.1,2.3 at lines 70,232; SatisfiabilityComplexity §5.2 at line 612; AlgebraicCircuitsAndValiantsClasses §1.1 at line 97. The library definitions opened include `TauCeti.ComparatorNetwork.apply`, `apply_append`, `apply_comp_of_monotone`, `Sorts`, `sorts_of_sorts_bool` in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:145,162,187,193,207`, and the tree declarations cited in the sample table. Mathematical word arithmetic is imported; circuit-count results are the new targets.

The repair adds no cross-roadmap Needs citation. For clarity the existing direct supplier edges were resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | oriented and self comparators |
| 2.2 | DecisionTreeComplexity §1.1 | yes, line 67 | yes | trees, evaluation, depth |
| 3.3 | PropositionalSatisfiability §1.1 | yes, line 70 | yes | clauses and models |
| 3.3 comparison | PropositionalSatisfiability §2.3 | yes, line 232 | yes | formula-specific Tseitin comparison |
| 8.2 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | networks and depth |
| 8.2 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | zero–one principle |
| 8.3 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | network carrier |
| 8.3 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | monotone transport |
| 8.4 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | comparator direction |
| 8.4 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | Boolean reduction |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | odd–even counts |
| 9.1 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | permutation action |
| 9.1 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | sorting linear orders |
| 9.2 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | sorting network and counts |
| 9.3 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | sorting network and counts |

Dependency output:

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 66 roadmaps, 232 edges, 0 problem(s)

Section output:

    sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The bitonic plan record designates local §§8.3–8.4, rather than leaving an unowned prerequisite. There is no upward or cyclic edge in these outputs. The overlap data list no competing head or dropped cited identifier; the board package index contains no package entry to inspect.

Overlap check: read NEXPNotSubsetPPoly (pull request 5466), RankTestsAndBlockApproximation (7661), DecisionTreeComplexityPartII (3330), PlanarPricesInPositiveCharacteristic (7654), PropositionalSatisfiability, ComparisonSortingAndSelection, SatisfiabilityComplexity and AlgebraicCircuitsAndValiantsClasses. Networks/zero–one/odd–even sorting belong to ComparisonSortingAndSelection; clauses/formula Tseitin to PropositionalSatisfiability; trees to DecisionTreeComplexity; machine tableaux to SatisfiabilityComplexity; polynomial circuits to AlgebraicCircuitsAndValiantsClasses. Rank tests and planar prices do not claim the generic circuit carrier. NEXPNotSubsetPPoly still plans circuits at README line 15; its adoption of this owner remains the previously settled external coordination item.

### Headline and downstream checks

The headline list is universal circuits, counting lower bounds, basis change, unique gate solutions/CNF/pairwise form, arithmetic counts, network realization, bitonic sorting, stable sorting and memory consistency. This is the design stage: no Suggested.lean is supplied. Elaboration: **not available (this lane does not elaborate)**. There are no target Lean declarations on which to perform padding or expanded-binder probes. No sorry'd data or set_option occurs in a target Lean file.

Downstream use: pairwise circuit checking, 5 clauses: finite derivation → §1.5; evaluation → §1.1; helper columns → §3.5; width/nonempty hypotheses → §3.5; acceptance equivalence → §§3.1,3.5.

Downstream use: stable record sorting, 5 clauses: padded records → §9.1; order/test → Layer 9 and §8.1; sorting network → §8.4 or ComparisonSortingAndSelection §4.5; stable permutation → §9.1 and Tuple.eq_sort_iff; counts → §§9.2–9.3.

Downstream use: memory consistency, 5 clauses: initial state/operations → §10.3; address order → repaired opening of §10.3; stable permutation → Tuple.sort; adjacent-read equivalence → §10.3; zero-memory circuit bound → §10.3 and §5.4.

Filed text: 11 sections compared; departures: R01, R02.

| filed section of board issue 40689 | design location | disposition |
|---|---|---|
| §1 | §§1.1,1.5,2.1,2.2 | statements reworded/moved; source attribution missing, R01 |
| §2 | §§1.2–1.4,2.3 | statements carried, including filed constants; source attribution missing, R01 |
| §3 | §§3.1–3.4 | statements carried with corrected constant-output convention; attributions and cyclic examples missing, R01–R02 |
| §4 | §§4.1–4.4,5.7 | statements moved/cited; source attributions missing, R01 |
| §5 | §§5.1–5.6 | statements carried, retaining earlier zero-width correction; source attributions missing, R01 |
| §6 | §§6.1–6.3 | statements carried; source attributions missing, R01 |
| §7 | §§7.1–7.4 | statements reworded/cited; source attribution missing, R01 |
| §8 | §§8.1–8.5 | statements carried in the settled local-section form; source attribution missing, R01 |
| §9 | §§9.1–9.3 | carried, including odd–even specialization |
| §10 | §§10.1–10.4 | fixed order restored; HostCargo attribution missing, R01 |
| §11 | §§2.4–2.5 | carried, including n≥7 corollary |

## Beyond the filed text

The design adds pullback of derivations, least-depth juxtaposition, sharper numerical bounds, pairwise helper columns, minimal offset-code width, total core division, alternative option/sum codes, cyclic rotations and mirror sorting, arbitrary-network record bounds and monoid/predicate totals. The new repair adds the two-address-order Check and explains that the adjacent circuit tests address equality only.

Source independence: 10 passages compared with 3 sources: §§1.2,1.3,1.5,2.5,3.5,4.2,7.2,7.3,8.4,9.1. No copied prose identified. Largest share is OAI26lib, 12 of 24 citations counted once per source per numbered target, excluding the terminal references. Its opened DSL/DSLLift/Reorder section structure does not reproduce this layer sequence; the broader contents comparison is retained from round 4. Arithmetic depends on word interpretation and addition, and network realization precedes stable record applications.

Research link: Savage (1998) supplies the circuit-complexity background and Batcher (1968) the sorting-network results. The opened OAI26lib derivation, pairwise and stable-record modules supply forms used in the tensor/number-theoretic applications named by the README; this is a mathematical library of finite functions and circuit bounds.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by…”, covers OAI26lib's derivation, pairwise and record-application forms. The field is mathematical theoretical computer science. The previous review's verified Savage publication (Addison-Wesley, 1998) and Batcher proceedings (Spring Joint Computer Conference, 1968) evidence is retained. Native words, finite types and comparator networks supply the base.

## Not verifiable

- Lean elaboration, one-tactic proofs and expanded binder signatures are unavailable in this design lane.
- Savage's printed-page digits are corrupted in the cached extraction. Theorem 2.12.1 and its hypotheses were read, but its printed page was not independently recertified from images.
- The omitted formal-development locators in R01 were compared as filed attributions, not certified against those unread files. Their removal is not justified by inability to open them. This review does not certify their proofs.
- OAI26lib's auxiliary Shared/Batcher partner declarations and the earlier whole-source contents comparison were not independently reopened; numerical network checks and Batcher's cited mathematical text were checked as described above.
- The complete pinned declaration inventory and broader object search from round 4 were not repeated declaration by declaration; the interfaces reopened this round are explicitly listed above. Accordingly this report makes no fresh claim that every possible library overlap has been excluded.
- The author's identity is insufficiently specified for an independent personal-authorship comparison. Source publication evidence is retained from round 4.

## Source issues

- none

## For the human reviewers

- NEXPNotSubsetPPoly still plans the common circuit carrier in `TauCetiRoadmap/NEXPNotSubsetPPoly/README.md:15`, pull request 5466. The earlier repair leaves its adoption of this roadmap and merge coordination to the maintainer.
- The local bitonic sections retain the designated supplier statements. The filed edits to ComparisonSortingAndSelection's existing scope sentences remain the previously recorded maintainer matter.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "364a3c3bfb7408918f0dc1bbfc2a1f8418bf7008", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
