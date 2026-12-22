<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42238#issuecomment-7939300427 -->
Review (codex) of 815997a

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source collection, the 15 sampled targets and §§2.2, 3.2, 4.4, 5.1 and 7.3; no copied prose passage or reused table identified. OAI26lib supplies all 35 target locator blocks. Its module headings, rather than a book table of contents, were compared: the budgets are gathered before their users, and the trace → cargo → host → simulation sequence is forced by the needs of §§2.2, 3.3, 4.4, 5.1, 5.3 and 7.4. The independent Jobs material supplies the final counting step; it is not placed by a source's expository order.

**Research link:** OpenAI (2026), Host.lean and HostSimulate.lean, carry the universal host and simulation for the tensor diagonal argument. The README and ArithmeticTensorPricesPartII §8.1 connect that argument to the two-error crossing obstruction and the named arithmetic end goals. This review checks the local host statements, not those eventual arithmetic theorems.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed publication and fit here. The checked headlines and central notions occur in HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate. They are finite combinatorics and theoretical computer science, meeting pinned sorting, finite sums and hypercube connectivity.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Part IV must become an eligible earlier supplier before this design can be accepted.

   The simulation and all five cost outlines depend on a supplier that the present order cannot schedule. In `packages/NoPatchRuleByDiagonalizationPartV/design/README.md`, the contracts at lines 784–792 and the needs of 7.3 at line 654 consume NoPatchRuleByDiagonalizationPartIV, particularly its permissions theorem §7.3. `merge-order/ORDER.txt` contains no Part IV; the board-main order also lacks it, although that order now includes Part II. Content main and the open content heads contain no Part IV roadmap. The board's Part IV folder on main has its filing, target and reports, but no design. Its readable local design at a71aa130f does contain §7.3, lines 687–702, with exactly the short-address permissions used here. Thus the issue is eligibility and supply order, not a false claim that the mathematics or a historical design never existed.

   Keep the filed ownership and the Part IV citations. Establish Part IV as an admitted supplier before Part V, and rerun the dependency and section checks against that order and supplier head. If ownership is deliberately moved instead, carry the actual prerequisites in a permitted earlier owner and record the move; a promise that Part IV will eventually supply them does not close this dependency. The concrete acceptance witness is 7.3: its existential input and unique scripts must resolve to the permissions theorem of an eligible earlier supplier. The current dependency gate omits this unresolved supplier, so its zero-problem result does not establish that witness. This was an open question in the preceding review, not a finding previously marked not actionable.

**Summary.** The two previous findings and the small correction are repaired. The remaining blocker is the supplier order: Part IV's contracts can now be read in its local design, but Part IV is neither on content main, an open content roadmap, nor in the permitted merge order. The sampled mathematical statements support the host diagonal; there are no new small corrections or format notes.

## Previous findings and repairs

- **F01 — repaired.** Section 1.1, line 166, now says “A layer (j, a) with a ≠ j, in particular every layer of Λ_b, where j < a”. The adjoining explanation correctly uses the fact that flipping bit j preserves bit a. Fresh exhaustive enumeration for b = 1, 2, 3, j < b, a ≤ b + 1 and every array over {0,1,2} gives 26 parameter cases: exactly the 20 with a ≠ j preserve every multiset and agree with the directed comparators. At b = 1, (j,a) = (0,0), input (0,1), the outputs are (0,0) versus (0,1). The negative control and the plan's comparator claim both carry the restriction. The other comparator uses concern Λ_b, whose layers have j < a.
- **F02 — repaired.** Section 5.3, line 518, now cites “NoPatchRuleByDiagonalizationPartII §5.1”; its route identifies clause (a). The board-main `packages/NoPatchRuleByDiagonalizationPartII/design/README.md`, lines 433–449, states “A function f on P with f(ν(p, i)) = f(p) for all p and i is constant.” This is the filed Part II §6(a), now numbered §5.1(a), and applies for every natural L. The Summary, supplier contract, layer dependencies and plan agree. Fresh coordinate-flip closures have sizes 1, 2, 4 for L = 0, 1, 2, respectively, equal to the whole cube. No reverse dependency on Part V occurs in that section's needs.
- **C01 — repaired.** The Check of 3.2, line 349, now uses “b = 2” and the four letters “((d, 1), (d′, 1), (d, 1), (d′, 0))”. With both limits 1, all four positions are cuts. Enumeration of accumulators in {−3,…,3}⁴ gives the unique passing tuple (1,1,1,0), whereas the address totals are (2,1). The same example appears in the plan. The other scan examples have lengths 1, 2, 4 or 8.

No maintainer notes were supplied.

## Questions for the author

- The Formal statements convention, line 36, proposes restating extensive supplier carriers in Suggested.lean. At package stage, which headlines can be stated using only a few simple native definitions? The file must not turn into a second implementation of the supplier roadmaps. No missing-headline or padding verdict is made on a Lean file that does not yet exist.

## Verified sound

The design has 35 numbered targets in nine layers. The statements, routes, Checks, plan and filed numbered sections were compared. For unchanged material, the preceding review's numerical rows are retained as earlier evidence, not represented as fresh computations. The changed comparator and scan claims and the restored constancy dependency were checked afresh above. Nothing here certifies a build of the external OpenAI development.

The headline statements are unique neighbour-checked traces and the sorted check, totals per address, the pin form, and the host diagonal with one host for every reading. The design proposes signatures for 2.2, 3.2, 7.5 and 8.1, as well as sorting, shifts, tapes and aggregate reindexing. No Suggested.lean exists in the design. Elaboration: not available (this lane does not elaborate; no Lean command run). Consequently binder inspection, import checking and one-tactic padding probes are not applicable yet.

The following table records the sampled statements, headlines and repaired claims. Except for the explicitly fresh repair rows, numerical rows retain the preceding review's computed values; their unchanged statements were reread. Small examples test identities and conventions, not the existence of a scale with small parameters.

| statement | instances tried | values computed on the two sides | result | change |
| --- | --- | --- | --- | --- |
| 1.1 comparator repair, fresh | b≤3, j<b, a≤b+1, all ternary arrays | 20 of 26 parameter cases preserve every multiset and equal comparators; exactly a≠j | repaired | none |
| 1.1 excluded case, fresh | b=1, j=a=0, x=(0,1) | layer (0,0); comparator (0,1) | excluded correctly | none |
| 3.2 repaired control, fresh | four alternating addresses, limits 1 | local sums (1,1,1,0); address totals (2,1), 2>1 | sortedness essential | none |
| 5.3 constancy, fresh | L=0,1,2 | flip closures 1,2,4; cube sizes 1,2,4 | restored supplier applies | none |
| 0.2 certificates and cargo costs | substituted maximal depths and lengths | certificate leading index peak−gap/20+10^614+10^6 < peak−gap/30; all polynomial degree ≤2 | agrees | none |
| 0.5 legality | ℓ_D=B(10^620) | largest B-index 10^620+10^630 < 10^700; 4 < B(30000) | agrees | none |
| 1.2 trace uniqueness | b=1, x=(1,0) | initial (1,0), forced successor (0,1); proposed successor (1,0) fails since 1≠0 at position 0 | both directions distinguish the trace | none |
| 2.2 neighbour check | L=1,h=0, one exchange, x=(0,1) | true traces (0,1),(1,0); own-only update demands 1=0 at processor 0 | unique true trace, wrong neighbour fails | none |
| 2.3 sorted check | b=1, x=(1,0) and (0,1) | output (0,1) in both cases; output=input false, true respectively; sums 1=1 | both directions agree | none |
| 2.5 cost formula | ℓ=1,k=k′=0,h=0,d=1 | initial equality/conjunction=3; layer contribution=4; final conjunction=1; ck=8 | agrees with composition bound | none |
| 3.1 addresses and order | span=0, amounts ±1 | numeral(1)=1, numeral(−1)=3; own charges 1,−1, other charges 0 | numeral order differs from integer order as stated | none |
| 3.3 cargo certificate | L=ch=0, amount 0, limit 0 | both network depths 0; z₀=0; all equations 0=0 and bound 0≤0 | canonical certificate passes | none |
| 3.4 cost of cargo | k=1 | sorter quick bound 4+B(10^615)+3=B(10^615)+7; shift quick 3(L+ch)+3 | agrees with 0.2 substitution | none |
| 4.1 weights | packet weights (−1,0,1), then (−1,−1) | products 0 and 1; absolute values 0,1 ≤1 | agrees | none |
| 4.3 admissibility and score | no admissible families; one admissible family of weight −1 | sums 0 and −1 respectively; a special total 1 fails 1≤0 | finite signed sum, not cardinality | none |
| 5.3 host count | L=2,n=3, one-bit states, every sign 1; all 4096 wirings | pin 0 total 17=1+16; other pin total 16=0+16 | independently enumerated | citation repaired |
| 5.4 fast host | three branches | absolute values 0 or 1 for hot, packing and outside; sign product in {−1,0,1}; cost polynomial strictly below B(10^1200) | bounds agree | none |
| 6.1 tapes | 4 positions, 2 letters; empty index set | 15 sorted tapes=15 multisets of size ≤4; empty case 1=1 | agrees | none |
| 6.3 capsules | (K,e,Q,t)=(2,2,2,2),(3,2,2,3),(1,1,1,1),(2,0,2,0) | 17≤81; 87≤2197; 2=2; 1=1 | independently enumerated | none |
| 7.2 legality costs | maximal lengths | leading index 10^620+10^630 <10^700 | numerical bound agrees | none |
| 7.4 special totals | cap=2,i=1; exponents (−1,0), then (0,0) | first totals (0,0,0); second (0,1,−1); first passes, second fails | pin sign and both inequalities agree | none |
| 7.5 pin form | signed counts (2,−1) | C=(3,−1)=(1,0)+(2,−1) | pinwise algebra agrees; existential input comes from 7.3 | none |
| 8.1 reading | same two pins, dyadic and residue readings | dyadic V=3−1/2=5/2=1+(2−1/2); residue value 3=1+2 | same counts serve both | none |
| 1.2 | Shared/Batcher.lean, eq_logbook_iff | 704–714: initial value and every successor, both directions |
| 2.3 | HostNetwork.lean, sorter_eq_iff, checkSorted_iff | 271–276,302–315: linear order, exact trace and monotonicity; sum invariance at sorter_sum |
| 3.1 | HostCargo.lean, limit, Fits, Letter.rank, Letter.addr_middle | 83–119: nonnegative limits; lexical encoded order and convex address fibers |
| 4.3 | HostPacket.lean, Admissible, score | 191–199: permissions, monotone queue, box and special bounds; finite-support sum over admissible families |
| 5.3 | HostVerify.lean, verifier_count | 359–372: pinCounts = indicator at zero + score; injective transport and all-hot contribution |
| 5.4 | HostVerify.lean, verifier_fast; Host.lean, Host.Fast | Verify 279–289; Host 64–66: absolute bound and digits at width B(50), cost B(10^1200) |
| 7.4 | HostSimulate.lean, score_eq, score_pinCounts | 419–446: permitted plans, then sorted tapes reindexed by contents with cap bound |
| 7.5 | HostVerify.lean, verifier_fast, verifier_count; HostSimulate.lean, score_pinCounts, diagonal, stepFlavor | Verify 279,359; Simulate 429–461: V selected before soup; pin equality before reading |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | board design 45e6cc4, line 734 | yes at recovered version | current head not established |
| 2.2 | BooleanCircuitsAndBitArithmetic §3.4 | open head, line 459 | yes | contract matches |
| 2.5 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 2.5 | NoPatchRuleByDiagonalization §1.4 | local board design, line 106 | yes | index does not include this board design |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.4 | board design 45e6cc4, line 81 | yes at recovered version | current head not established |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.5 | board design 45e6cc4, line 95 | yes at recovered version | current head not established |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | board design 45e6cc4, line 178 | yes at recovered version | current head not established |
| 3.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | board design 45e6cc4, line 358 | yes at recovered version | current head not established |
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
| 5.3 | NoPatchRuleByDiagonalization §1.3 | local board design, line 87 | yes | index does not include this board design |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | open head, line 683 | yes | contract matches |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §2.2 | board design 45e6cc4, line 207 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §3.3 | board design 45e6cc4, line 316 | yes at recovered version | current head not established |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §7.4 | board design 45e6cc4, line 702 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | board design 45e6cc4, line 62 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | board design 45e6cc4, line 145 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | board design 45e6cc4, line 230 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §3.3 | board design 45e6cc4, line 316 | yes at recovered version | current head not established |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | board design 45e6cc4, line 702 | yes at recovered version | current head not established |
| 7.4 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 7.5 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 8.1 | NoPatchRuleByDiagonalization §3.1 | local board design, line 208 | yes | index does not include this board design |
| 8.1 | NoPatchRuleByDiagonalization §4.2 | local board design, line 374 | yes | index does not include this board design |

Source sample: all 15 selected targets were matched to the named files and declarations of OAI26lib at 25d68c0. These are source-code locators, not numbered printed theorems or pages. The source is read as text, not compiled. In particular:

| targets | source declarations opened | comparison |
| --- | --- | --- |
| 0.2, 3.1, 3.4 | HostCargo.lean: span, ch, Addr, Amt, limit, Fits, Letter.rank, fast_cert, Cargo.test; extraction lines 43–110, 396–400, 468–485 | Same carriers, nonnegative limits, certificate budget and cost B(10^1020); 0.2's intermediate inequalities are reconstructions, as explicitly disclosed. |
| 0.5, 7.2 | HostSimulate.lean: Sim.box through Sim.exterior; test_legal and exists_session, lines 190–231 | Same legality test and width; final source weakening leaves the intermediate arithmetic implicit, matching the design's stated status. |
| 1.2 | Batcher.lean: logbook, logbook_succ, eq_logbook_iff, lines 690–714 | Same initial-value and successor equivalence. |
| 2.5 | HostNetwork.lean: testCost, Quick, test, sorter_quick, shift_quick, lines 216–237, 278–290, 441–445 | ck is identical; 4k+c+3 and (L+h)(k+2)+2k+1 agree. |
| 4.1, 4.3 | HostPacket.lean: Weight, Payload, Script, Packet, Plan, Admissible, score, weight_abs, lines 51–208 | Signed weights, finite plan family and all four admissibility conditions agree. |
| 5.3, 5.4 | HostVerify.lean: table, verifier, table_abs, verifier_fast, verifier_count, lines 244–289, 359–373 | Hot/packed/zero cases, absolute bound and pin-count identity agree. |
| 6.1, 6.3 | Jobs.lean: Capsule.profile_bound, contents_inj, exists_contents_eq, lines 331–356, 436–461 | Finite key/packet assumptions, distinct keys, volume bound, and arbitrary order on Option α agree. |
| 7.4, 8.1 | HostSimulate.lean: score_eq, score_pinCounts, diagonal, stepFlavor, assemblyStep, lines 419–469; Host.lean: Fast, HostDiagonal, lines 64–73 | Same exponent sign, host-before-soup quantifiers, and reading-parametric conclusion. |

The scale-free statements are supported by their written routes; the source's scale-specific formulations alone would not establish the wider generality. The previous numerical budget audit found maximal T-degree 2, coefficient sums below 10^2003 and the least polynomial index gap 30000. The recovered Part IV §8.1(b) states the comparison with h=10^5000, so it covers precisely these inequalities mathematically. R01 concerns whether this can be used as an earlier scheduled supplier.

Pinned declarations opened include `TauCeti.ComparatorNetwork.apply_append`, `exists_perm_apply`, and `apply_comp_of_monotone` in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`, lines 162, 167, 187; `SimpleGraph.hypercube`, `hammingGraph_adj`, `hammingGraph_connected` in `TauCeti/Combinatorics/SimpleGraph/Hamming.lean`, lines 70, 76, 133. The last requires a nonempty alphabet and decidable equality, both supplied by Bool, including dimension zero. These declarations concern arbitrary comparator networks or graph connectivity, not the new host construction.

Mathlib's `Tuple.sort` and `Tuple.monotone_sort` occur in `Mathlib/Data/Fin/Tuple/Sort.lean`, lines 82 and 97; `List.Perm.eq_of_sortedLE` in `Mathlib/Data/List/Sort.lean`, line 642. The finite-sum reindexings are the additive declarations generated beside `prod_bijective` and `Equiv.prod_comp` in `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`, lines 716–744, and `prod_of_injective` in `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`, line 1043. The bit and product equivalences are `finFunctionFinEquiv`, `finTwoEquiv`, `finProdFinEquiv` in `Mathlib/Algebra/BigOperators/Fin.lean`, line 577, `Mathlib/Logic/Equiv/Defs.lean`, line 909, and `Mathlib/Logic/Equiv/Fin/Basic.lean`, line 330. The first explicitly encodes Σ f(i)m^i, consistent with the low-bit site convention.

The current open supplier heads were read through the roadmap service. BooleanCircuitsAndBitArithmetic (pull request 7729) supplies the directed sorter at §8.4, cell checking at §3.4, signed digits at §4.2 and totals at §10.2. Its totals theorem only addresses keys that occur; §3.2 here correctly deals with absent addresses by the extra fact 0≤ℓ(d). ComparisonSortingAndSelection on main supplies the permutation and monotone-map facts at §§4.1–4.2. NoPatchRuleByDiagonalization (pull request 7807) supplies scales and bit language at §§1.3–1.4, pin regrouping at §3.1, and the pin implication at §4.2(b); §4.3 explicitly points to Part V for the proof route. ArithmeticTensorPricesPartII (pull request 6991), §8.1, uses the same cap N·B(peak−gap/10), width B(30000) and cost B(10^600).

Changed-section supplier citations:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BooleanCircuitsAndBitArithmetic §8.4 | yes, README lines 1074–1088 | yes | directed layers, exact depth, every linear order |
| 1.1 | ComparisonSortingAndSelection §4.1 | yes, README comparator-network section | yes | output permutation |
| 1.1 | ComparisonSortingAndSelection §4.2 | yes, README lines 401–410 | yes | monotone maps commute |
| 5.3 | NoPatchRuleByDiagonalization §1.3 | yes, current open head | yes | scales, nonempty processors |
| 5.3 | NoPatchRuleByDiagonalization §3.1 | yes, current open head | yes | wiring and pin counts |
| 5.3 | NoPatchRuleByDiagonalizationPartII §5.1 | yes, board-main design lines 433–449 | yes | constancy (a); order now recorded on board main |

The Part IV citations resolve mathematically at a71aa130f: §§1.3–1.5 and 1.8 give gate, quantifier, composition and equality costs; §§2.1–2.4 give presentations and their tests; §§3.3–3.5 bounded arithmetic, signed-code recognition and numeral orders; §4.1 emission padding; §§7.3–7.4 permissions, image tests and padding; §8.1 monomial comparison. None of these sections needs Part V. They do not yet resolve to an eligible earlier supplier, as R01 explains.

Overlap check: read BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation and ComparisonSortingAndSelection; generic comparator theory belongs to ComparisonSortingAndSelection, directed bitonic sorting and totals per key to BooleanCircuitsAndBitArithmetic, readings and pin regrouping to NoPatchRuleByDiagonalization, host/soup specifications to ArithmeticTensorPricesPartII and their modular instances to PlanarPricesInPositiveCharacteristic. Part V supplies their stated host-diagonal route and the specialised certified host, not another owner of the generic theories. RankTestsAndBlockApproximation shares tensor-price motivation, not these objects. No second copy, dropped cited id, or conflicting open head was found in the supplied overlap facts. Object searches found the existing host-diagonal specifications, not a second detailed plan of this construction.

Downstream use: unique checks, 4 clauses: arbitrary α and networks → 2.1; block/star interface → 2.2; unique true traces → 2.2; sorted fixed points → 2.3.

Downstream use: pin and reading diagonal, 6 clauses: scales/hosts/soups → NoPatchRuleByDiagonalization §§1.3 and 3.1; one host before all soups → 5.3; fastness → 5.4; legal-permission input → 7.3 and Part IV §7.3 (R01); simultaneous pin identities → 7.4–7.5; every reading with that same host → NoPatchRuleByDiagonalization §4.2(b) and 8.1.

Downstream use: phase-B counting tools, 3 clauses: canonical sorted tapes → 6.1; faithful aggregate reindexing → 6.2(iii)–(iv); capsule count with distinct keys and bounded volume → 6.3. These interfaces do not depend on a scale or on Part V's host.

Filed text: 9 sections compared; departures: none.

The filed text of board issue 40750 maps §§1–8 to Layers 1–8, with the fastness clause of §5(c) at 5.4 and the assembled pin identity added at 7.5; its §9 is Layer 0. The T1/T2 distinction remains the distinction between full routes and the five cost outlines. The restored Part II citation follows the filed statement to its new id. BooleanCircuitsAndBitArithmetic's planned addition is now carried in its §8.4, so citing that section follows the filed content rather than substituting a different theorem.

## Beyond the filed text

The design adds the comparator interpretation with a≠j and its negative control, the four-letter unsorted scan control, explicit generality and representation conventions, the pin-form assembly at 7.5, supplier comparisons and additional small Checks. These additions preserve the filed statements. The revised comparator interpretation is supported by the paired-bit argument and the fresh exhaustive test above.

## Not verifiable

No Lean elaboration was available. No claim is made that the external collection compiles at the project's pins. The planned Lean acceptance file does not yet exist, so the package's eventual headline signatures, retained hypotheses and padding cannot be certified.

The order check reports:

```text
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 261 edges, 0 problem(s)
```

The section check reports the following unresolved citations. The outputs name content paths for the candidate, although the input was the board design.

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:48: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:74: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:98: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:115: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:142: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:325: NoPatchRuleByDiagonalizationPartIV §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:325: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:406: NoPatchRuleByDiagonalizationPartIV §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:406: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:416: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:518: NoPatchRuleByDiagonalizationPartII §5.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:630: NoPatchRuleByDiagonalizationPartIV §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:630: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:654: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at bc4377d); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 40 finding(s) against dafb15fc54d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Automatic checks set aside as false positives: the single “NoPatchRuleByDiagonalizationPartII §5.1: no roadmap has that name” line is contradicted by its readable accepted board-main design. The 39 Part IV lines likewise do not show that those numbered sections never existed: they are readable at a71aa130f. Their failure to resolve an eligible supplier is not set aside; it is R01. Neither check reported an UPWARD or CYCLE line. A missing unresolved supplier does not contribute a checked edge.

Source independence: 20 passages compared with 1 source collection, the 15 sampled targets and §§2.2, 3.2, 4.4, 5.1 and 7.3; no copied prose passage or reused table identified. OAI26lib supplies all 35 target locator blocks. Its module headings, rather than a book table of contents, were compared: the budgets are gathered before their users, and the trace → cargo → host → simulation sequence is forced by the needs of §§2.2, 3.3, 4.4, 5.1, 5.3 and 7.4. The independent Jobs material supplies the final counting step; it is not placed by a source's expository order.

Research link: OpenAI (2026), Host.lean and HostSimulate.lean, carry the universal host and simulation for the tensor diagonal argument. The README and ArithmeticTensorPricesPartII §8.1 connect that argument to the two-error crossing obstruction and the named arithmetic end goals. This review checks the local host statements, not those eventual arithmetic theorems.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection's unrefereed publication and fit here. The checked headlines and central notions occur in HostNetwork, HostCargo, HostPacket, HostVerify, Jobs and HostSimulate. They are finite combinatorics and theoretical computer science, meeting pinned sorting, finite sums and hypercube connectivity.

## Source issues

- none

## For the human reviewers

- Part IV's readable design at a71aa130f supplies the required contracts, but it is absent from both available merge orders and content heads. Its admission before Part V needs to be settled without duplicating its mathematics.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "815997a74fb8fc0dcd7a297bebd73e207cf40d12", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
