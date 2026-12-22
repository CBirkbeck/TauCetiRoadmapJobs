<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42363#issuecomment-7957365924 -->
Review (claude) of 401b81e

Verdict: needs_changes

**Source independence:** 23 passages compared with 1 source (12 files), one following its source clause by clause (R02); largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's folder of modules: independent.

**Research link:** the classes (NS), (PC) and (CS) are inputs of the diagonal argument against the patch rule in OpenAI's formal library of 2026, which the README says serves statements on divisor classes of surfaces over finite fields and on rank and Ш; rests on the README's Summary and on the module docstrings of OAI26lib (SeparatorSpec).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), carries the schemes, the panel certificate, the rule at 1024 trials and the separator, which meets the tests of published and personal mathematics and of importance; the field is mathematics (combinatorics of local certification and graph separators); the forms for every C and section 4.1 are written here with routes.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Summary's merging rule omits the heaviness clause, and without it the unique solution is not a merging round

   A reader who takes the fourth headline from the Summary (the bullet *A deterministic merging rule*, line 10 of `packages/NoPatchRuleByDiagonalizationPartIII/design/README.md`) reads that "the rule sending each block to the first earlier centre found among C quantiles of its edge weights has exactly one solution, a merging round with constant C". Section 5.3 (line 516) defines the rule with three conditions on the target j: j precedes i, f(j) = j, and load(i) < C·Q·wt(i, j). The Summary keeps the first two and drops the third, and the statement it then makes is false. This is the pattern of the round-1 finding on the *Panels* bullet, on a bullet that the repair did not touch.

   Witness, computed by hand and by enumeration of all 27 maps f. Take the path a – b – c of the Checks of 4.2 and 5.3, in singleton blocks named 0, 1, 2, with Q = 1 and C = 2. The loads are 2, 3, 2, so b precedes a and a precedes c. The quantiles of a and of c are (1, 1), and those of b are (0, 2). Under the rule as the Summary states it, b is a centre and a and c go to b: the unique solution is f = (1, 1, 1). It is not a merging step with constant 2, since the heavy clause would need load(a) = 2 < 2·1·1 = 2. Under the rule of 5.3 the unique solution is the identity, which is a merging step, as the Check of 5.3 says. At C = 4 the two rules agree, f = (1, 1, 1), which is why the omission does not show on the larger constant.

   Smallest change: in the Summary write "the rule sending each block i to the first earlier centre j, among C quantiles of its edge weights, with load(i) < C·Q·wt(i, j), has exactly one solution, a merging step with constant C (for Q ≥ 1 a merging round with constants (C, Q))". On the witness the added clause fails at a and at c, and the solution is the identity, as it must be. The last parenthesis also removes a smaller slip of the same sentence: 5.3(a) proves a merging step, and a merging round only for Q ≥ 1, since the rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1 are defined for C, Q ≥ 1.

2. **F02** (P2) The opening of Layer 5 follows the library's module docstring sentence by sentence

   The roadmap is published under the project's licence and may state the library's mathematics but not its expression. The first two sentences of Layer 5 (line 468) are the three statements of the module docstring of D/SeparatorDecision.lean, in the same order, with the words exchanged (OAI26lib SeparatorDecision lines 12–16): first that a block chooses where to attach without recording the whole histogram, then that anything above a 1/1024 share appears among the 1024 quantiles (here 1/C and C), then that a quantile needs two additive quantities. No run of more than two consecutive words is shared ("histogram of", "more than"); it is the sequence of clauses that is taken over. I compared the other layer openings (Layers 1, 3, 4, 6 and 7) with their module docstrings in the same way and found them independent.

   The repair is the passage in the roadmap's own terms, tied to its own sections. For instance: "This layer makes the choice of a centre a function of C candidates. The candidates of a block i are the quantiles of its weights wt(i, ·) (5.1): they include every block j with degree(i) < C·wt(i, j) (5.1(b)), and each is determined by the two numbers below(x) and w(x) (5.1(a)). The rule takes the first candidate that qualifies (5.2, 5.3); its unique solution is a merging step. The number C of trials is any C ≥ 1; the library's rule has C = 1024."

**Summary.** The round-1 finding and all five small corrections are repaired, the two mechanical checks are now clean, and every statement of the layers that I recomputed or read against the library holds. Two points still block, both in prose outside the numbered statements: the Summary states the merging rule without its heaviness clause, and so states something false (the same pattern as the round-1 finding, on another bullet), and the opening of Layer 5 follows a docstring of the library sentence by sentence. Each is repaired by rewriting two sentences. There are two small corrections and one format note, none blocking.

## C01 — The Check *Receiving ports, not peers* of 1.3 writes equations that are not those of "all peers"

In the Check of 1.3 (line 103), summing over all peers on one edge r – u is said to give s(r) = 1 + s(u) and s(u) = 1 + s(r). By the Conventions a stub makes a vertex its own peer, so with three stubs at each vertex the equations are s(r) = 1 + s(u) + 3·s(r) and s(u) = 1 + s(r) + 3·s(u). The conclusion (no solution in ℕ) is the same, and the Check of 2.1 (*Reading every peer is wrong*) already counts the stubs correctly. Write the equations with the stub terms, or say "summing over the peers at paired ports".

## C02 — Section 6.2 does not say that it keeps the setting of 6.1

The statement of 6.2 (line 583) uses p, the names, the blocks and the scheme S without introducing them; they are fixed in 6.1 ("injective names n on a finite set V, p led by n", and "S a sum scheme for (M, B)" inside 6.1(b)). The hypotheses matter: the route uses that blocks are connected and have exactly one leader, and the library's statements carry both (OAI26lib SeparatorBlock, Valid.solution and compile). Sections 3.2 and 3.3 open with "in the setting of 3.1"; 6.2 would open with "in the setting of 6.1, with S a sum scheme for (M, B)".

## N01 — Some Checks still report samples that cannot be reproduced

The Checks of 1.2 (three vertices), 1.4, 2.2 and 2.3 ("60 two-vertex maps"), 4.2, 4.3, 5.3, 7.1 and 7.3 give counts for unstated samples. The two that the repair made exhaustive (3.2 and 5.1) reproduce exactly (values below); where a full range is as cheap, as for the 764 two-vertex maps of 2.2 and 2.3, it would be preferable.

## Verified sound

**The round-1 remarks, one by one.**

| Remark | State | Repaired passage |
| --- | --- | --- |
| F01, the Summary's panel criterion | repaired | "is a panel exactly when port 0 of every vertex with a terminal is a stub, one count holds for the runs of its face permutation, and these runs satisfy a local order condition" (line 8); the witness is now the Check *The stub clause is needed* of 3.2 |
| C01, (NS) and (I2_φ) | repaired | "The classes (PC) and (CS) of its §4.1 enter its input (I2_φ) (its §4.3), and (NS) enters through the route of (PC) (3.4(b))" (line 719); the supplier's §4.3 reads "(I2_φ) Given (PC), (OL), (SR) and (CS)" |
| C02, the area in the Check of 3.2 | repaired | "total area 2(x₁y₂ − x₂y₁) ≠ 0 in general, the area being that of NoPatchRuleByDiagonalization §2.1" (line 279) |
| C03, Parts IX and X | repaired | "*The later parts of this roadmap*, planned as roadmaps of their own" (line 721); "planned for later parts that are roadmaps of their own" (line 744). Parts V to VIII and LocalCertificationOfGraphProperties have filed targets on the board and no text; Parts IX and X have nothing |
| C04, finite V | repaired | "V is finite … everywhere except in Layer 1 and 2.1, whose statements hold for every set V and name the finiteness they use" (line 20). I checked 1.1, 1.2(i)–(iii), 1.3(a), existence and uniqueness in 1.3(b) and 1.4, and 2.1(a), (b), (d) for an arbitrary V: the depths lie below M, so each recursion is well-founded; the library states them without finiteness (OAI26lib SeparatorTree, totals, prefix_exists, Prefix.unique) |
| C05, e(P) | repaired | "e(P) for the number of non-loop edges whose ends lie in different blocks, as in EdgeSeparatorsOfMinorSparseGraphs §8.1" (line 354); the needs line and the Dependencies now read "§§1.1 and 8.1" |
| N01, samples | partly applied | 3.2 and 5.1 are exhaustive now; the rest stay (N01 above) |
| N02, 3.2 and the formal statements | applied | the *Panels* bullet leads with the certificate of 3.4 |

The repaired pattern in the rest of the text: I read each Summary bullet against its section. *Names and sums*, *Panels* and *Separators* carry every hypothesis of 2.2–2.4, 3.2, 3.4, 7.3; the fourth bullet does not (R01).

**Principles.** No route-specific shortcut (every constant C, every admissible (a, Q, b, K), any sum scheme in Layer 6); nothing re-planned; supply in one direction; no algorithm (each test and rule is a statement of existence and uniqueness); no Lean file at this stage. The layers are the roadmap's own, in an order the needs lines force (2.1 needs 1.2–1.4; 3.4 needs 2.4; 5.3 and 6.1 need 4.2; 7.1 needs 5.1–5.3 and 6.2); the place of Layer 3 among Layers 4–7 is free. Copied expression: R02.

**Sources, the seeded sample.** All 213 declaration names of the 25 locator lines exist in the twelve files of OAI26lib at commit 25d68c0, and none of the files contains `sorry`, `admit`, an axiom or `native_decide`. For the fifteen sampled targets I read the declarations against the statements:

- 1.1: `triangular` (well-founded r, nonempty A, the dependence hypothesis, existence and uniqueness; SeparatorTree lines 27–41). The route is the library's, on `WellFounded.fix`.
- 1.3: `sends`, `child`, `child_flip`, `Valid.send_lt`, `Valid.child_lt`, `Valid.topDown`, `subpay`, `Totals`, `totals` (uniqueness with no finiteness, by the measure M − depth), `Totals.root_val`, `Totals.child_le`, `Totals.bound` (both with V finite and exactly one root) (lines 174–270).
- 1.4: `start`, `Prefix`, `prefix_exists`, `Prefix.unique`, `Prefix.window`, `Prefix.numbering` (injective with values below #V, which for finite V is the bijection onto [#V] of the README) (lines 274–367).
- 2.3, 2.4: `Row`, `row_card`, the three checks, `nameScheme` (rows for (M, M, M), the three clauses), `sumScheme` (rows for (M, MB, MB + 1)), `HasNames.assemblyStep` (lines 371–500), against `NameScheme`, `SumScheme`, `HasNames` (SeparatorSpec lines 102–141).
- 3.1, 3.2, 3.3: `mark`, `key`, `runs`, `mark_eq`, `each_iff`, `CountEq`, `criterion` (hypotheses: exactly one vertex of terminal 0 and connectedness; the stub clause, the count, orderedness), `Tags`, `Data`, `code`, `nextLabel`, `Generate`, `left`, `right`, `Verify`, `generate_iff`, `gen_unique`, `verify` (DiskPanel lines 26–180); `Runs`, `Runs.Check`, `Ordered`, `Ordered.each`, `criterion_runs` (DiskEuler lines 453–472, 652–678, 746–753); `Panel` (Disk lines 79–84).
- 4.3, 4.4: `Step` (with 1024·Q), `Step.cross_le`, `Step.progress` (x + 4096·y ≤ 4096·x + N + m·k in darts, for a partition into connected blocks, loads at most m and a k-sparse map), `decay`, `iterates` (hypotheses 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)·(4Q + 1) ≤ K; conclusion `Cut`) (SeparatorProgress lines 97–100, 304–329, 363–398), against `Cut`, `Map.Sparse`, `Map.cross` (SeparatorSpec lines 46–78).
- 5.2, 5.3: `Pick`, `pick`, `Before`, `before_wf`, `targets`, `Ok`, `Rule`, `rule`, `targeted`, `Rule.ok`, `Rule.no`, `Rule.light`, `Rule.step` (SeparatorDecision lines 119–227), all at 1024 trials as the locator says.
- 6.2: `System`, `pay`, `tot`, `Solution` (every label, present or not), `Label`, `Test` (the three clauses in the README's order), `Valid.agree`, `Valid.solution`, `compile` (SeparatorBlock lines 114–194).
- 7.1, 7.2: `Header`, `counts`, `weight`, `Check`, `system` (B = 4), `census`, `totalDeg`, `totalLess`, `totalMass`, `totalElig`, `solution_iff`, `solved`, `sums` (the sum scheme for (M, 4)), `merge`, `valid`, `step`, `stat_card` (3074), `expn`, `card` (SeparatorRound lines 26–190).

Nothing in the sample could not be read. No locator was flagged as unverified by the author.

**Adversarial table** (values computed this round, by hand or with exact integer and rational arithmetic; rows of the round-1 table that carry computed values and whose text is unchanged are relied on and not repeated).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, *A deterministic merging rule* | path a – b – c, Q = 1, C = 2 and C = 4, all 27 maps f | without the heavy clause: unique f = (1, 1, 1) at C = 2, heavy clause 2 < 2 fails; with it: the identity. At C = 4 both give (1, 1, 1) | false as written | R01 |
| Summary, *Panels* (repaired) | every connected map on 1 and 2 vertices, M = #V, b ∈ {1, 2}, exactly one terminal 0 | 10 and 664 maps; 20 and 3,984 cases; criterion ⇔ panel in all; 4 and 406 panels | holds | none |
| 3.2, Check *Exhaustive runs* | the same, and two vertices with M = 3, every injective naming, b ≤ 3 | 47,808 cases, all agree (disks decided by the rank of the area form on the flows, exact rationals) | holds | none |
| 3.2, Check *The stub clause is needed* | the two-vertex map of the Check | φ: (0,0) → (0,2) → (1,1) → (1,0) → (0,3) → (1,3) → (1,2) → (0,0), (0,1) fixed; keys 0, 9, 10, 11, 4, 13, 14, 15; left 3 + 2 = 5, right 4 + 1 = 5; ordered; (0,0) not a stub; 138 non-panels pass the count and the order without the stub clause | holds | none |
| 3.2, Check *Connectedness is needed* | v with four stubs, w with 0–2 and 1–3 paired | count 4 = 4, ordered, not connected, not a disk; area of (x, y, −x, −y) = 2·wedge(x, y) | holds | none |
| 1.3 | path r – u – w, weights 1; the Check on all peers | totals 3, 2, 1; with stubs as own peers the equation at r is s(r) = 1 + s(u) + 3s(r) | Check's conclusion holds, its equations do not | C01 |
| 1.4 | star, leaves at ports 1 and 3 | start(r, 1) = 1, start(r, 3) = 1 + 1 = 2: numbers 0, 1, 2 | holds | none |
| 2.3, 2.4 counts | all M; M = B = 1 | 4M²(M + 1) ≤ (M + 2)^5; 16 ≤ 4^7 and 8 ≤ 3^5 | holds | none |
| 3.1 | M = b = 1 | keys 0, 5, 6, 7; marked key 0 < 4 | holds | none |
| 3.3, 3.4 count | u = M + b + 2 ≥ 3 | left ≤ 5, right ≤ 4; 8M ≤ u^4, b + 1 ≤ u, M + 7 ≤ u^4: 10 + 36 + 40 + 40 = 126 | holds | none |
| 4.2(o) | Q = 0; C = 0; C = 1 | load < 0 impossible; load < Q·wt ≤ Q·degree ≤ load impossible: only the identity | holds | none |
| 4.3 | constants of the route | (2^20 − 824)/256 = 4092.78125 ≤ 4095; 100/128 = 0.78125 ≤ 1; identity: x ≤ #V + m·k | holds | none |
| 4.4 | λ = 1 − 824/2^20; Q = 0; Q ≥ 1 | λ^4096 = 0.0399544, 16λ^4096 = 0.63927 < 1; a = 0 and K ≥ 1; 4a·16^(−b) ≤ 1/2 and 1/2 + 25/206 = 0.6214 < 1 | holds | none |
| 4.4, transport along n | a label outside n(V); f_t(i) ≠ i | empty block, load 0, fixed; wt(i, f_t(i)) > 0, so f_t(i) is a value of p_t | holds | none |
| 5.1 | every vector on at most four names with entries ≤ 3, C ∈ {1, 2, 3, 4, 1024} | 340 vectors, 1,294,568 cases, 0 with other than one quantile, 0 heavy names missed; w = (1, 3), C = 4: trials ↦ 0, 1, 1, 1 | holds | none |
| 5.2 | q(0) = 2, q(1) = 3 | P true at both: 2; P false: the fallback | holds | none |
| 5.3 | the path, C = 4 and C = 2 | loads 2, 3, 2; targets of b: 0, 0, 2, 2; f = (1, 1, 1) at C = 4, the identity at C = 2; light clause for general C from 5.1(b): degree(i)·Q ≤ load(i) < C·Q·wt(i, j) gives degree(i) < C·wt(i, j) | holds | none |
| 6.2 | M = 2, block 1 absent, χ(1, ·, ·) false | no solution, the test never reads block 1; without the hypotheses of 6.1 the headers need not agree on a block | hypothesis needed | C02 (setting) |
| 7.1 | an absent block i | d = 0: every Hit falls back to i; predicate 0 < 0 false: pick i; header (i, 0, 0, (i, …, i)) | holds | none |
| 7.2(b) | M = 0 and general M | 4M + 1 ≤ (M + 2)²; M + 6 ≤ (M + 2)³ (6 ≤ 8); 1 + 1 + 3·1024 = 3074; 1028 + 30·3074 = 93248 | holds | none |
| 7.3, 7.4 | count; a = 0, a = 1; shrink 12a | t + 1 + 93248t = 1 + 93249t; 93249·32768 = 3,055,583,232; log₂(9·1025^32768) = 327729.31; 4096·96 = 393216 | holds | none |

**Duplication audit.** Mathlib and Tau Ceti at the pins have no port maps, labelling schemes or merging rounds. The cited declarations exist where cited: `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`: the edges with one end in S and one outside), `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`), `Finset.min'` (`Mathlib/Data/Finset/Max.lean`), `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`), and `WellFounded.fix_eq`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self` in Lean core. A search of the open roadmaps and of main for parent labels, subtree totals, preorder numbers, name and sum schemes, masked environments, panel certificates and separator schemes finds only the suppliers. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision. The general theory that the filed text cites from LocalCertificationOfGraphProperties has no text yet (a filed target on the board only), so Layers 1, 2 and 6 state the four-port forms here and *Scope and ownership* names that roadmap as the planned owner of the general forms.

Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, PlanarPricesInPositiveCharacteristic and NoPatchRuleByDiagonalizationPartIV (open), GraphConnectivityAndFlows, PlanarMaps and CondensationInRandomTrees (main), and none in the third list; the statements (NS), (PC), (CS) are owned by PlanarPricesInPositiveCharacteristic §2.2(c)–(e) and named by NoPatchRuleByDiagonalization §4.1, which assigns their routes to this part; run structures and the criterion by labels by NoPatchRuleByDiagonalizationPartII §§2.4–2.5; merging rounds, progress and iteration by EdgeSeparatorsOfMinorSparseGraphs §§8.1–9.1; this roadmap owns the explicit schemes, the port-map dictionary, leaders, the rule and the routes; nothing else shared.

**Supplier-order audit.** The dependency check:

```
candidate: NoPatchRuleByDiagonalizationPartIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 296 edges, 0 problem(s)
```

The section check (the four lines of round 1 are gone, Part II being an open roadmap now):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 4edebb969323 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. Every supplier citation of a needs line, resolved at the supplier's open head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | port maps, environments (a stub is its own partner), tests |
| 2.2, 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c): bounds (M + B + 2)^10 and (M + 2)^10, validity, soundness, rootedness |
| 2.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), assigned there to Part III |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | statement (c) |
| 3.1 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | run structures: injective keys, marked keys least |
| 3.2 | NoPatchRuleByDiagonalizationPartII §§2.4 and 2.5 | yes | yes | §2.4(c) each mark once; §2.5 the criterion for a boundary net, b ≥ 1 |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals; area Σ_(i<j) wedge, twice the signed area |
| 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | the run check (four clauses), (a) roots, (b) unique local checks |
| 3.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (PC), given (NS), b ≥ 1 |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (d): bound (M + b + 2)^1000, three clauses |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §§1.1 and 8.1 | yes | yes | labelled partitions, T⁺, the labelled form and its converse; e(P) in §8.1 |
| 4.1, 4.2, 4.3, 6.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | connected partitions, sparse up to k with 200(#s + k) arcs, crossing number, induced maps |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §§8.1 and 8.2 | yes | yes | rounds for C, Q ≥ 1 with empty parts; (b) connectivity; (c) loads ≤ (C + 1)·ℓ(i) with no connectivity assumed |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²·y ≤ (C² − C + 2c)·x + c(n + M·k), in edges, for a (c, k)-sparse labelled partition |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | K = (C + 1)^R·(QΔ + 1), the bound on e(P_R); from the labelling by vertices, and 4.4 writes the transport along n |
| 4.4, 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for any names and block size, four clauses |
| 7.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e): separator schemes |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (CS), K > 0, with the remark that K is exponential in a |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e) with K = 1025^(32768a)·(8a + 1) |

No gap is declared and none is needed. Section 4.1, which the README says belongs beside NoPatchRuleByDiagonalization §2.2, is stated here because that roadmap is still an open pull request.

**Completeness.** Every section has its hypotheses (6.2 through the setting of 6.1: C02), a locator (or "written here" for 4.1), a needs line and a route marked in full; every needs line lists what its statement and route use. Every Check that is not a sampled run was evaluated against its section; all are true (C01 for the equations of one) and each tests something. The Lean form: not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** From the Summary: the schemes and (NS) (2.2–2.4); the panel certificate, its criterion and (PC) (3.2, 3.4); the certified separator and (CS) (7.3, 7.4); the C-rule (5.3). *Formal statements* plans 2.4, 3.4, 4.4, 5.3, 7.3 and 7.4 for the companion file, with the definitions they need and no datum left open.

Downstream use: (NS), PlanarPricesInPositiveCharacteristic §2.2(c), 9 clauses: port maps, environments, tests → that §2.2; alphabet of at most (M + 2)^10 → 2.3 count; test with a root bit → the name check of 2.1; names in [M] → τ; validity → 2.3(a); soundness → 2.3(b); rootedness → 2.3(c); the sum scheme with its bound, validity and soundness → 2.2 and 2.1(d).
Downstream use: (PC), PlanarPricesInPositiveCharacteristic §2.2(d), 7 clauses: panels with b ≥ 1 terminals → NoPatchRuleByDiagonalization §2.1; alphabet of at most (M + b + 2)^1000 → 3.4 count (126); test on pairs (terminal, letter) → Fill and Accept; names → the N-name; validity, soundness, rootedness → the route of 3.4 on 3.3(a)–(c) and 2.4.
Downstream use: (CS), PlanarPricesInPositiveCharacteristic §2.2(e), 7 clauses: for every a some K ≥ 1 and e → 7.4; alphabet of at most (M + 2)^e → 7.3 count; test on pairs (name, letter) and keys → 7.3; exactly one passing labelling → 7.3(a) on 7.2(a); the keys form a cut → 7.3(b) on 4.4; cuts → NoPatchRuleByDiagonalization §2.3; k-sparse and the crossing number → PlanarPricesInPositiveCharacteristic §2.2 through 4.1(d).

**Copyright.** The fifteen sampled sections were set beside their declarations, and eight further passages of prose beside the library's docstrings: the openings of Layers 1, 3, 4, 5, 6 and 7 beside the module docstrings of SeparatorTree, DiskPanel, SeparatorProgress, SeparatorDecision, SeparatorBlock and SeparatorRound; the masking sentence of 6.1 beside the docstring of `mask`; the Check on absent blocks of 6.2 beside the last paragraph of the docstring of SeparatorBlock. One follows its source (R02). The source is a folder of modules with no table of contents; against its files, Layers 1–2 share SeparatorTree, Layer 3 is DiskPanel, Layer 4 SeparatorProgress with 4.1 new, Layer 5 SeparatorDecision, Layer 6 SeparatorBlock, Layer 7 SeparatorRound with SeparatorConstruction: not one to one, in an order the needs lines force. No table, figure or list is taken over.

Source independence: 23 passages compared with 1 source (12 files), one following its source clause by clause (R02); largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's folder of modules: independent.

Research link: the classes (NS), (PC) and (CS) are inputs of the diagonal argument against the patch rule in OpenAI's formal library of 2026, which the README says serves statements on divisor classes of surfaces over finite fields and on rank and Ш; rests on the README's Summary and on the module docstrings of OAI26lib (SeparatorSpec).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), carries the schemes, the panel certificate, the rule at 1024 trials and the separator, which meets the tests of published and personal mathematics and of importance; the field is mathematics (combinatorics of local certification and graph separators); the forms for every C and section 4.1 are written here with routes.

Filed text: 10 sections compared (with the scope, statuses, notions, conventions, "Not in this part", "Why it matters" and "Known sources" of board issue 40844); departures: none. Every statement of filed §§1–10 is carried with its hypotheses and constants (filed §6 at constant 1024 beside the form for every C; filed §7 as 5.3(b) and the sentences on C = 1024 of 5.1 beside the general forms; filed §2(b), injective with values below #V, as the equivalent bijection onto [#V]). The status T1 is carried as "Route detail: in full" and the proved status as the sentence of Conventions on the library's declarations. The filed citations of LocalCertificationOfGraphProperties are not on needs lines, that roadmap having no text, and the statements are written here with *Scope and ownership* naming it as the planned owner of the general forms; the filed numbers of Part I, Part II and EdgeSeparatorsOfMinorSparseGraphs follow those texts to the ids they have now. The end goal of "Why it matters" opens the Summary.

## Not verifiable

- The counts of the sampled Checks (N01): the samples are not given. I did not re-run them this round; round 1 re-ran each family on its own samples and found no failure.
- The Lean form: this lane does not elaborate, and a design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K of the separator is polynomial in the shrink parameter; it should be exponential, since the proved term has K = 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- Licence: the only source is an unrefereed public repository (openai/math, Apache-2.0 per the manifest's version note); the README restates its definitions in prose, and the package's Lean file will restate port maps and schemes that the library also declares.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "401b81e53051d4b6920380401b60a03c530a07fc", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
