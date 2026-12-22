<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42238#issuecomment-7936868459 -->
Review (codex) of dd320a1

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source collection, including all 15 sampled targets and five further definition/proof passages (2.2, 3.2, 4.4, 5.2 and 8.1); no copied prose passage identified. OAI26lib has all 35 target source blocks. Its module organization was compared with the layers: budgets are collected before their users; the trace-to-cargo-to-host-to-simulation order is forced by 2.2, 3.3, 4.4, 5.1, 5.3 and 7.4. Jobs is an independent input to 7.4, not a reason to force unrelated chapters into the plan. The source is a code collection with module/section headings, not a book with a separate table of contents.

**Research link:** The README connects the host diagonal to failure of the patch rule and then to tensor-price constructions and its stated arithmetic end goals. OpenAI (2026), Host.lean and HostSimulate.lean, carry the universal host and simulation; ArithmeticTensorPricesPartII §8.1 identifies the diagonal as an input to the two-error crossing obstruction.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers this OpenAI (2026) formal development's unrefereed publication, personal-mathematics and fit tests. The objects and headlines read in HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate are finite combinatorics and theoretical computer science. The bottom interfaces meet pinned sorting, finite sums and hypercube connectivity.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The comparator interpretation requires the direction bit to differ from the partner bit.

   The interpretation in §1.1 would let an implementer apply permutation preservation to a map that discards a value. In packages/NoPatchRuleByDiagonalizationPartV/design/README.md, line 164 permits any natural a, while line 166 says that a layer (j, a) is a composition of disjoint comparators. With b = 1, j = a = 0 and x = (0, 1), both positions take their minimum, giving (0, 0); the asserted comparator gives (0, 1). In OAI26lib, Shared/Batcher.lean, comparatorLayer_eq (extraction lines 604–610) supplies the pointwise formula, not the additional permutation assertion for arbitrary j and a.

   Change the opening of the interpretation to “Every layer (j, a) occurring in Λ_b, hence with j < a, acts as …”. Keep the general layer definition. For the same input the permitted layer (0, 1) gives (0, 1), and all layers used by the sorting theorem satisfy j < a. Add the (0, 0) example as a negative control on this interpretation, not as a counterexample to sorting. Restrict the “Layers as comparators” Check in the same section to these layers as well.

2. **F02** (P2) The host proof drops the filed citation of Part II's constancy theorem.

   The filed specification requires a supplier citation that the design deliberately removes. The filed text, board issue 40750, §5, derives the all-hot-or-no-hot dichotomy from NoPatchRuleByDiagonalizationPartII §6(a), and includes that section in its needs. In packages/NoPatchRuleByDiagonalizationPartV/design/README.md, §5.3, lines 517–519, the dependency and proof instead use Tau Ceti's hypercube connectivity; Scope and ownership explicitly says that constancy is taken directly from the library. This is a citation departure, even though the replacement argument is mathematically sound: SimpleGraph.hammingGraph_connected in TauCeti/Combinatorics/SimpleGraph/Hamming.lean, line 133, does give connectivity for Bool.

   Carry the filed Part II citation, following its constancy statement to its present numbered section, and retain the direct library declaration as supplementary evidence. Resolve that supplier's current section before adding its needs edge; do not silently substitute another owner. The test case is unchanged: on the two-dimensional cube, closure under each coordinate flip reaches all four processors from any one processor.

**Summary.** Changes are needed: the comparator interpretation of an arbitrary layer omits a hypothesis, and the host proof replaces a supplier citation required by the filed text. The sampled source statements support the principal counting argument; the 48 budget inequalities pass independent symbolic checks. There is one small correction and no format notes. The current head of the Part IV supplier could not be established, although its cited design version was recovered and its contracts read.

## C01 — The negative control for the scan has three entries, outside its stated domain.

In packages/NoPatchRuleByDiagonalizationPartV/design/README.md, §3.2, line 348, the unsorted example has length 3, whereas that section's arrays have length 2^b. Its arithmetic is correct, but it is not an instance of the defined scan. Use ((d,1),(d′,1),(d,1),(d′,0)), with both limits 1 and accumulators (1,1,1,0). At b = 2 every position is a cut, all four recurrence and predecessor tests pass, and the totals are 2 and 1; the first exceeds its limit. This preserves the intended negative control.

## Questions for the author

- Which current supplier version should carry the Part IV dependency? The design at commit 45e6cc4 is readable and has the cited sections, including 7.3 and 8.1. The recorded branch name returns 404, Part IV is absent from the supplied merge order and open-roadmap index, and its local package has only filed and target text. This review does not infer that the roadmap never existed or that its mathematics is missing.
- The planned Lean file lists substantial supplier carriers for restatement. Please settle its concrete signatures at package stage under the “few simple definitions” rule; this design review has no Lean file on which to test that promise.

## Verified sound

The entire 35-target README and its plan were read. There was no previous review and no maintainer note to reconcile. The report distinguishes proofs checked as mathematical arguments from the unavailable Lean elaboration. No assertion below certifies compilation of the external source.

The principal headlines are: unique neighbour-checked traces and the sorted check; totals per address; the pin-form diagonal; and the host diagonal for every reading with the same host. The proposed Lean coverage explicitly includes 2.2, 3.2, 7.5 and 8.1, together with sorting, shifting, tapes and aggregate reindexing. The sorted-check clause of the first headline should also be considered when the package chooses its final signatures. No Suggested.lean exists in the design deliverables; padding, declaration binders and imports cannot yet be probed. Elaboration: not available (this lane does not elaborate; no Lean command run).

Adversarial computations used exact integers and direct finite enumeration. The budget calculation represents a monomial by its B-index, T-degree and integer coefficient, preserving floor division in peak − gap/d. There are 42 distinct formula checks, accounting for all 48 uses after the repeated ā bounds. Maximum T-degree is 2; the largest coefficient sum has 2002 decimal digits, hence is below 10^2003 < 10^5000. The least B-index gap among the polynomial budgets is 30000; the logarithmic request bound has gap 1. The inequalities therefore follow from the precise scale monomial comparison read in Part IV §8.1(b). This checks numerical inequalities, not every reconstruction of an unprinted source proof step.

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: site and neighbour | L=2, p=(1,0), j=1 | σ(p)=1; σ(ν(p,1))=3=1 XOR 2 | agrees | none |
| 0.1 pin budget and cables | D=2^(2L); symbolic scale | ceil log₂(D+1)=2L+1; pin cost=6L+12; cable product B(10^6)B(peak)=B(peak+10^6), below B(peak+10^8) | agrees | none |
| 0.2 certificates and cargo costs | substituted maximal depths and lengths | certificate leading index peak−gap/20+10^614+10^6 < peak−gap/30; all polynomial degree ≤2 | agrees | none |
| 0.3 requests and plans | κ=(B(10^620)+B(10^700))² | largest index 2·10^700 < 10^710; log request upper bound 10^710 T+1 < B(1) | agrees | none |
| 0.4 state and cable room | substituted bounds | 2B(peak−gap/40) < B(peak); site gap gap/40−gap/50−10^6 >0 | agrees | none |
| 0.5 legality | ℓ_D=B(10^620) | largest B-index 10^620+10^630 < 10^700; 4 < B(30000) | agrees | none |
| 1.1 layer interpretation | b=1, j=a=0, x=(0,1) | layer=(0,0); comparator=(0,1) | false | R01 |
| 1.1 sorter | b=0,1,2,3,4, every Boolean input | 2,4,16,256,65536 arrays; 0 unequal-to-sorted outputs; depths 0,1,3,6,10 | agrees | none |
| 1.2 trace uniqueness | b=1, x=(1,0) | initial (1,0), forced successor (0,1); proposed successor (1,0) fails since 1≠0 at position 0 | both directions distinguish the trace | none |
| 1.3 aligned partners | 810 cases, h<4,s<9,r<2^h,j<6 | 0 mismatches; i=5 gives 4=4·1+0, 1=4·0+1, 13=4·3+1 for j=0,2,3 | agrees | none |
| 2.1 runs | b=0,d=0,X=(7) | output (7)=X; positive depth impossible since j_t<0 | nonvacuous boundary handled | none |
| 2.2 neighbour check | L=1,h=0, one exchange, x=(0,1) | true traces (0,1),(1,0); own-only update demands 1=0 at processor 0 | unique true trace, wrong neighbour fails | none |
| 2.3 sorted check | b=1, x=(1,0) and (0,1) | output (0,1) in both cases; output=input false, true respectively; sums 1=1 | both directions agree | none |
| 2.4 cyclic shift | b=0,…,5, array of indices | outputs (0); (1,0); (3,0,1,2); …; (31,0,…,30), equal to predecessor arrays | agrees | none |
| 2.5 cost formula | ℓ=1,k=k′=0,h=0,d=1 | initial equality/conjunction=3; layer contribution=4; final conjunction=1; ck=8 | agrees with composition bound | none |
| 3.1 addresses and order | span=0, amounts ±1 | numeral(1)=1, numeral(−1)=3; own charges 1,−1, other charges 0 | numeral order differs from integer order as stated | none |
| 3.2 scan | b=0, amount 1, limit 0; four-entry control in C01 | z₀=1, predecessor bound 1≤0 false; four-entry totals (2,1), local accumulators (1,1,1,0) | singleton correct; sortedness essential | C01 |
| 3.3 cargo certificate | L=ch=0, amount 0, limit 0 | both network depths 0; z₀=0; all equations 0=0 and bound 0≤0 | canonical certificate passes | none |
| 3.4 cost of cargo | k=1 | sorter quick bound 4+B(10^615)+3=B(10^615)+7; shift quick 3(L+ch)+3 | agrees with 0.2 substitution | none |
| 4.1 weights | packet weights (−1,0,1), then (−1,−1) | products 0 and 1; absolute values 0,1 ≤1 | agrees | none |
| 4.2 requests | illustrative ℓ_D=1,k=1,q=4 | κ=4; address width=2+8=10; permission conjunction of four bits is 1 for 1111 and 0 for 1110 | equality of address encoding and permission semantics | none |
| 4.3 admissibility and score | no admissible families; one admissible family of weight −1 | sums 0 and −1 respectively; a special total 1 fails 1≤0 | finite signed sum, not cardinality | none |
| 4.4 credit | two requests at a processor; credit magnitude 2 | bit 1: −2+2=0; bit 0: 0+2=2; wrong credit −1 gives 1 | permitted iff nonpositive, with required bound | none |
| 4.5 weight cost | m seats, easy cost 0 | m·2(0+6)=12m, matching 12(2^qh+1) in 0.3 | agrees | none |
| 5.1 state count | one admissible plan, weight 0 | unique certified state contributes 0; both weighted sums 0 | zero-weight plans cause no counting error | none |
| 5.2 reversal and hotness | ℓ=1,n=3,a=1,a′=0 | pair=100; reverse pair(0,1)=reverse(001)=100; middle 0≠1 | injective packing differs from hot | none |
| 5.3 host count | L=2,n=3, one-bit states, every sign 1; all 4096 wirings | pin 0 total 17=1+16; other pin total 16=0+16 | independently enumerated | R02 concerns citation only |
| 5.4 fast host | three branches | absolute values 0 or 1 for hot, packing and outside; sign product in {−1,0,1}; cost polynomial strictly below B(10^1200) | bounds agree | none |
| 6.1 tapes | 4 positions, 2 letters; empty index set | 15 sorted tapes=15 multisets of size ≤4; empty case 1=1 | agrees | none |
| 6.2 faithful aggregates | one job, two states emitting singleton rows a and b; optional job | aggregates 0,{a},{b}, all distinct; constant-weight sum 3=1+2; empty emission would identify 0 with 0 | hypotheses exclude ambiguity | none |
| 6.3 capsules | (K,e,Q,t)=(2,2,2,2),(3,2,2,3),(1,1,1,1),(2,0,2,0) | 17≤81; 87≤2197; 2=2; 1=1 | independently enumerated | none |
| 7.1 legal payloads | blank versus exponent-0 row | special 0 is 0 versus 1; labels distinguish two rows; total exterior cap is −cap, not −N cap | injectivity and unique cap placement | none |
| 7.2 legality costs | maximal lengths | leading index 10^620+10^630 <10^700 | numerical bound agrees | none |
| 7.3 session | one legal datum, canonical script; changed script | right side true∧true=1 versus true∧false=0; JointPairs.realize supplies the same conjunction of permission bits | source equivalence, not an explicit huge-scale construction | none |
| 7.4 special totals | cap=2,i=1; exponents (−1,0), then (0,0) | first totals (0,0,0); second (0,1,−1); first passes, second fails | pin sign and both inequalities agree | none |
| 7.5 pin form | signed counts (2,−1) | C=(3,−1)=(1,0)+(2,−1) | pinwise algebra agrees; existential input comes from 7.3 | none |
| 8.1 reading | same two pins, dyadic and residue readings | dyadic V=3−1/2=5/2=1+(2−1/2); residue value 3=1+2 | same counts serve both | none |

The small parameter rows are checks of the displayed identities and constructions, not alleged examples of a scale. In particular the toy host checks the wiring identity, not its scale-dependent fastness.

### Source sample

All 15 seeded targets were checked against declarations at OAI26lib commit 25d68c0. These are Lean files with declaration locators, not paginated papers; no printed theorem or page number is asserted. The cache's page 1 marker was not treated as a printed page. No additional unverified source locator was flagged in the design. Layer 0 explicitly distinguishes its unprinted reconstructed inequalities from the six explicit source steps.

| Target | Source file and declaration | Evidence and qualification |
| --- | --- | --- |
| 0.1 | HostCodec.lean, pin_len, fast_pinCodec, fast_headerCodec, fast_cablesCodec, fast_invocCodec | extraction 31–58; source pin_len gives ≤2L+1; exact equality follows from D=2^(2L); four costs match |
| 1.2 | Shared/Batcher.lean, eq_logbook_iff | 704–714: initial value and every successor, both directions |
| 1.3 | Shared/Batcher.lean, partner_local, partner_cross | 438–449: arbitrary natural site, offset bound, j<h or h≤j |
| 2.3 | HostNetwork.lean, sorter_eq_iff, checkSorted_iff | 271–276,302–315: linear order, exact trace and monotonicity; sum invariance at sorter_sum |
| 2.4 | HostNetwork.lean, shift_output | 429–431: output is x(prev i), with depth b at 427 |
| 3.1 | HostCargo.lean, limit, Fits, Letter.rank, Letter.addr_middle | 83–119: nonnegative limits; lexical encoded order and convex address fibers |
| 4.2 | HostPacket.lean, requests, width_le, request, Allowed; DSLLift.lean, JointPairs.request | Packet 122–164; Lift 236–277: count (len+k)² and width clog₂(count)+2q |
| 4.3 | HostPacket.lean, Admissible, score | 191–199: permissions, monotone queue, box and special bounds; finite-support sum over admissible families |
| 4.5 | HostPacket.lean, fast_payload, fast_packet, fast_data, fast_plan, easy_letters, digits_weight | 110–156,400–419; same budgets and width parameter |
| 5.3 | HostVerify.lean, verifier_count | 359–372: pinCounts = indicator at zero + score; injective transport and all-hot contribution |
| 5.4 | HostVerify.lean, verifier_fast; Host.lean, Host.Fast | Verify 279–289; Host 64–66: absolute bound and digits at width B(50), cost B(10^1200) |
| 6.2 | Jobs.lean, Faithful, read, realizes, tally, tally_prod | 113–129,167–234: four faithfulness conditions, finite jobs and states; added finiteness follows from finite domain of the exhibited bijection |
| 7.3 | HostSimulate.lean, exists_session; DSLLift.lean, JointPairs.realize | Simulate 227–231; Lift 274–277: k>0, max(4,w)≤q and width bound; exact helper script |
| 7.4 | HostSimulate.lean, score_eq, score_pinCounts | 419–446: permitted plans, then sorted tapes reindexed by contents with cap bound |
| 7.5 | HostVerify.lean, verifier_fast, verifier_count; HostSimulate.lean, score_pinCounts, diagonal, stepFlavor | Verify 279,359; Simulate 429–461: V selected before soup; pin equality before reading |

The 48 numerical inequalities were verified independently of the source's budget tactic. The source supports the costs and constructions above; this report does not claim to have replayed that tactic or its proof terms.

### Library and overlap audit

Opened at the pins: TauCeti/Combinatorics/ComparatorNetwork/Basic.lean, apply_append at 162, exists_perm_apply at 167, apply_comp_of_monotone at 187; TauCeti/Combinatorics/SimpleGraph/Hamming.lean, hammingGraph_adj at 76 and hammingGraph_connected at 133. The latter requires a nonempty decidable alphabet, supplied by Bool, and includes dimension zero. Mathlib/Algebra/BigOperators/Fin.lean, finFunctionFinEquiv at 577, explicitly uses Σ f(i)m^i, agreeing with the little-endian sites. Mathlib/Logic/Equiv/Fin/Basic.lean, finProdFinEquiv at 330, and Mathlib/Logic/Equiv/Defs.lean, finTwoEquiv at 909, supply the remaining carrier equivalences.

Mathlib/Data/Fin/Tuple/Sort.lean supplies Tuple.sort and monotone_sort at 82 and 97; Mathlib/Data/List/Sort.lean supplies Perm.eq_of_sortedLE at 642. The additive declarations Fintype.sum_of_injective, Fintype.sum_bijective and Equiv.sum_comp are generated from prod_of_injective in Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean, 1043, and prod_bijective and Equiv.prod_comp in Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean, 720 and 743. Their injectivity/bijectivity and zero-off-image hypotheses match the stated uses.

ComparisonSortingAndSelection owns generic comparator networks and the zero–one principle; BooleanCircuitsAndBitArithmetic, pull request 7729, owns the bitonic sorter in §8.4 (README lines 1074–1116) and totals per key in §10.2 (1302–1326). This design identifies its particular layer and scan representations with those contracts rather than proposing a second general sorter. Its genuinely additional objects are the neighbour traces, cargo certificates, permission simulation and host count. ArithmeticTensorPricesPartII, pull request 6991, §8.1 (README 683–704), states the host diagonal as an input and supplies the formats; the detailed proof here is explicitly its supplied route. No second copy of this roadmap on main was found. The object search found no other owner of faithful job aggregates or capsules. This is an ownership check against the supplied open work, not a claim that no equivalent lemma exists anywhere.

Overlap check: read BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation, ArithmeticTensorProductFormula, ComparisonSortingAndSelection; comparator networks belong to ComparisonSortingAndSelection/Tau Ceti, bitonic sorting and totals per key to BooleanCircuitsAndBitArithmetic, soup/host formats to ArithmeticTensorPricesPartII, and this part supplies the detailed host-diagonal proof used in ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic. RankTestsAndBlockApproximation and ArithmeticTensorProductFormula share motivation but none of the constructed objects reviewed here. The third closest-roadmap list contained no entries.

### Supplier resolution

“Found” below distinguishes an accessible board design from a main/open-head supplier. For Part I the local design sections were read. For Part IV the recovered design at 45e6cc4 was read; its present head remains unverified. BooleanCircuitsAndBitArithmetic was read at pull request 7729, 9cb6560; ArithmeticTensorPricesPartII at pull request 6991, 571f6d5; ComparisonSortingAndSelection on main. Rows cover each cross-roadmap item of every numbered section's needs line. All Part IV contracts listed below state the required bounds or constructions at the recovered version; that is not a claim about a later version.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | open head, line 1074 | yes | contract matches |
| 1.1 | ComparisonSortingAndSelection §4.1 | main, line 363 | yes | contract matches |
| 1.1 | ComparisonSortingAndSelection §4.2 | main, line 400 | yes | contract matches |
| 1.3 | BooleanCircuitsAndBitArithmetic §8.4 | open head, line 1074 | yes | contract matches |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | open head, line 459 | yes | contract matches |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | local board design, line 106 | yes | index does not include this board design |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | board design 45e6cc4, line 81 | yes at recovered version | current head not established |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | board design 45e6cc4, line 95 | yes at recovered version | current head not established |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | board design 45e6cc4, line 178 | yes at recovered version | current head not established |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | board design 45e6cc4, line 358 | yes at recovered version | current head not established |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | open head, line 1302 | yes | contract matches |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.4 | board design 45e6cc4, line 81 | yes at recovered version | current head not established |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | board design 45e6cc4, line 207 | yes at recovered version | current head not established |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | board design 45e6cc4, line 316 | yes at recovered version | current head not established |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.4 | board design 45e6cc4, line 338 | yes at recovered version | current head not established |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §3.5 | board design 45e6cc4, line 358 | yes at recovered version | current head not established |
| 3.4 | BooleanCircuitsAndBitArithmetic §4.2 | open head, line 542 | yes | contract matches |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | board design 45e6cc4, line 178 | yes at recovered version | current head not established |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | board design 45e6cc4, line 358 | yes at recovered version | current head not established |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §7.3 | board design 45e6cc4, line 685 | yes at recovered version | current head not established |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.2 | board design 45e6cc4, line 207 | yes at recovered version | current head not established |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §2.3 | board design 45e6cc4, line 230 | yes at recovered version | current head not established |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §3.3 | board design 45e6cc4, line 316 | yes at recovered version | current head not established |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §7.3 | board design 45e6cc4, line 685 | yes at recovered version | current head not established |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | open head, line 683 | yes | contract matches |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | board design 45e6cc4, line 207 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | board design 45e6cc4, line 316 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | board design 45e6cc4, line 702 | yes at recovered version | current head not established |
| 7.1 | NoPatchRuleByDiagonalization §1.4 | local board design, line 106 | yes | index does not include this board design |
| 7.1 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | board design 45e6cc4, line 388 | yes at recovered version | current head not established |
| 7.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | board design 45e6cc4, line 702 | yes at recovered version | current head not established |
| 7.1 | ArithmeticTensorPricesPartII §8.1 | open head, line 683 | yes | contract matches |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | board design 45e6cc4, line 230 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | board design 45e6cc4, line 316 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | board design 45e6cc4, line 702 | yes at recovered version | current head not established |
| 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | board design 45e6cc4, line 685 | yes at recovered version | current head not established |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | local board design, line 374 | yes | index does not include this board design |

Downstream use: unique checked traces, 5 clauses: arbitrary value set → 2.1; processor/block bijection → 2.2; partner location → 1.3; transition equations → 2.2; sorted fixed-point clause → 2.3. The induction requires no finiteness of the value set.

Downstream use: totals per address, 5 clauses: bounded amounts and nonnegative limits → 3.1; ascending array with consecutive address fibers → 3.2; accumulator bound → 3.2; local recurrence and cyclic predecessor → 3.2 and 2.4; equivalence with all address totals → 3.2, using zero total at unused addresses.

Downstream use: pin-form and reading-independent host diagonal, 8 clauses: scale/host/soup → NoPatchRuleByDiagonalization §§1.3,3.1 and ArithmeticTensorPricesPartII §8.1; fixed host → 5.3; fastness → 5.4; type B hypotheses → Layer 7 and ArithmeticTensorPricesPartII §8.1; one input after each soup → 7.3; simultaneous all-pin identity → 7.4–7.5; regrouping → NoPatchRuleByDiagonalization §3.1(a); both readings with the same V → 8.1. The Part IV permissions contract at the recovered design supports 7.3; current-head availability is recorded below.

Filed text: 9 sections compared; departures: R02.

### Filed comparison

The references in this table are sections of the filed text, board issue 40750.

| Filed section | Design location | Result |
| --- | --- | --- |
| §1 | 1.1–1.3 | reworded; sorting imported by its present BooleanCircuitsAndBitArithmetic §8.4; R01 concerns an added interpretation |
| §2 | 2.1–2.5 | reworded; generality in α and L,h explicit; cost route remains an outline |
| §3 | 3.1–3.4 | reworded; scan admits any order with consecutive address fibers, including the filed order |
| §4 | 4.1–4.5 | reworded; requests tied to the named Part IV construction |
| §5 | 5.1–5.4 | statements carried; citation departure R02 |
| §6 | 6.1–6.3 | reworded; faithfulness, finite states, localization and distinct-key hypotheses carried |
| §7 | 7.1–7.4 | reworded; empty-coordinate reduction cited from Part I; original nonempty case is included |
| §8 | 7.5 and 8.1 | carried; simultaneous pin form separated as an additional target; T2 inputs remain explicit |
| §9 | 0.1–0.5 | moved before its consumers; constants, floor conventions and budgets carried |

## Beyond the filed text

The added content comprises the explicit pin-form target 7.5, general L,h,ch,span parameters, the scan's convex-fiber order formulation, detailed supplier identifications, and additional finite and negative-control Checks. The original end goals remain in the Summary. The numbered Layer 0 reconstruction was independently checked above. None of these additions changes the order of the host/soup/input quantifiers.

## Not verifiable

- No Suggested.lean was supplied at this design stage. Elaboration, the one-tactic padding probe, #check of declaration binders, imports and the actual size of the proposed carrier restatement were not tested. They are not reported as passing.
- The current Part IV supplier head could not be established. The accessible 45e6cc4 design has all cited sections and contracts; the recorded branch is unavailable, and neither the supplied open-work index nor the local package exposes its present design. No claim that those sections are absent everywhere is made.
- Nat.testBit_two_pow_mul_add was not independently opened in the pinned Lean core. It is not in the two pinned library source trees searched by the citation tool. Its absence from those trees is not evidence that a core declaration is missing; no required change is based on it.
- The design's exact randomized test histories and its particular toy-host value 12=1+11 cannot be reproduced without their random tables. The report supplies independently computed deterministic examples instead.
- Closed proof terms of OAI26lib were read as text, not compiled. The full downstream arithmetic end-goal chain was not independently proved by this review.

Dependency-check output:

```text
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 264 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:48: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:48: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:74: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:74: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:98: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:98: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:115: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:115: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:142: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:142: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:299: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:299: NoPatchRuleByDiagonalization §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:299: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:299: NoPatchRuleByDiagonalizationPartIV §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:299: NoPatchRuleByDiagonalizationPartIV §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:299: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:324: NoPatchRuleByDiagonalizationPartIV §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:324: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:373: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:405: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:405: NoPatchRuleByDiagonalizationPartIV §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:405: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:415: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
```

Section-check output (continued):

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:458: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:458: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:458: NoPatchRuleByDiagonalizationPartIV §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:458: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:458: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:517: NoPatchRuleByDiagonalization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:517: NoPatchRuleByDiagonalization §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:531: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:531: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:531: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:531: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:531: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:629: NoPatchRuleByDiagonalization §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:629: NoPatchRuleByDiagonalization §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:629: NoPatchRuleByDiagonalizationPartIV §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:629: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:643: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:643: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:643: NoPatchRuleByDiagonalizationPartIV §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:643: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:643: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:653: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:669: NoPatchRuleByDiagonalization §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:684: NoPatchRuleByDiagonalization §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:708: NoPatchRuleByDiagonalization §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:708: NoPatchRuleByDiagonalization §4.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 55 finding(s) against 5fd9f5566def (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Automatic checks set aside as false positives: the UNRESOLVED lines for NoPatchRuleByDiagonalization are contradicted by its readable board design at the named sections. For Part IV the “no roadmap has that name” diagnosis is too strong, since 45e6cc4 contains the design, but resolution at a current supplier head remains open. No UPWARD or CYCLE line was reported. The passing roadmap-level check does not certify the order of a supplier it did not load; intake must establish Part IV before this consumer.

Source independence: 20 passages compared with 1 source collection, including all 15 sampled targets and five further definition/proof passages (2.2, 3.2, 4.4, 5.2 and 8.1); no copied prose passage identified. OAI26lib has all 35 target source blocks. Its module organization was compared with the layers: budgets are collected before their users; the trace-to-cargo-to-host-to-simulation order is forced by 2.2, 3.3, 4.4, 5.1, 5.3 and 7.4. Jobs is an independent input to 7.4, not a reason to force unrelated chapters into the plan. The source is a code collection with module/section headings, not a book with a separate table of contents.

Research link: The README connects the host diagonal to failure of the patch rule and then to tensor-price constructions and its stated arithmetic end goals. OpenAI (2026), Host.lean and HostSimulate.lean, carry the universal host and simulation; ArithmeticTensorPricesPartII §8.1 identifies the diagonal as an input to the two-error crossing obstruction.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers this OpenAI (2026) formal development's unrefereed publication, personal-mathematics and fit tests. The objects and headlines read in HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate are finite combinatorics and theoretical computer science. The bottom interfaces meet pinned sorting, finite sums and hypercube connectivity.

## Source issues

- none

## For the human reviewers

- The recovered Part IV design at 45e6cc4 supplies the contracts, but its current branch/head was not available. The dependency tools omit it; its availability and placement before Part V remain to be established.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "dd320a1979bdea0e02c05d14ec379d5485c8739c", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
