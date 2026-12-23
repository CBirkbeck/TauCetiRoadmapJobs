<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42363#issuecomment-7979472477 -->
Review (claude) of 28244ce

Verdict: accepted

**Source independence:** 26 passages compared with 1 source (12 files), none shared; largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's folder of modules: independent.

**Research link:** the classes (NS), (PC) and (CS) are inputs of the diagonal argument against the patch rule in OpenAI's formal library of 2026, which the README says serves statements on divisor classes of surfaces over finite fields and on rank and Ш; rests on the README's Summary and on the module docstrings of OAI26lib (SeparatorSpec).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), carries the schemes, the panel certificate, the rule at 1024 trials and the separator, which meets the tests of published and personal mathematics and of importance; the field is mathematics (combinatorics of local certification and graph separators); the forms for every C and section 4.1 are written here with routes.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: both findings of the previous round are repaired, and so are its two small corrections and its format note. I found no statement, Check or sentence that is false or unsupported in the passages the repair changed, in the fifteen sampled sections read against the library, or in the rest of the text recomputed below. There is one small correction (the description of Part VIII as a planned roadmap is out of date) and one format note, neither blocking.

## C01 — Part VIII is described as planned, but it now has a text, and it cites §7.4 where this README says it uses 7.3

A reader of *Downstream consumers* (line 721 of `packages/NoPatchRuleByDiagonalizationPartIII/design/README.md`) and of the last paragraph of *Scope and ownership* (line 744) is told that NoPatchRuleByDiagonalizationPartVIII is one of "the later parts of this roadmap, planned as roadmaps of their own", and that it uses "2.4, 3.4, and 7.3 at shrink 12a". NoPatchRuleByDiagonalizationPartVIII is now an open roadmap with a README. Its *Scope and ownership* cites this roadmap's §§2.4, 3.4 and 7.4 for (NS), (PC) and (CS), and it takes the separator constant "at s = ρ = 12a, K = 1025^(393216a)·(96a + 1)" from §7.4. The two readings give the same constants: 7.4 at shrink 12a is 7.3 with Q = 24a and b = 96a, since 4096·96a = 393216a and 4·24a + 1 = 96a + 1. So nothing stated is wrong, but the sentence describes an earlier state.

The smallest change: say of Part VIII that it is a roadmap (not planned) which uses 2.4, 3.4 and 7.4 at shrink 12a (that is, 7.3 with Q = 24a and b = 96a), and keep "planned" for Parts IX and X, which have no text anywhere. The `consumers` entry for Part VIII in `design/plan.json` carries the same wording and would follow.

## N01 — Section 5.3(a) names the merging rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1, which its needs line reaches only through 4.2

The second sentence of 5.3(a) (line 518) and the Comparison of 5.3 use EdgeSeparatorsOfMinorSparseGraphs §8.1, while the needs line (line 523) lists 1.1, 4.2, 5.1, 5.2 and a Mathlib lemma. The edge exists through 4.2, whose needs line has §8.1, so nothing is scheduled wrongly; the needs line of 5.3 would be exact with `EdgeSeparatorsOfMinorSparseGraphs §8.1` added.

## Verified sound

**The round-2 remarks, one by one.**

| Remark | State | Repaired passage |
| --- | --- | --- |
| F01, the Summary's merging rule without its heaviness clause | repaired | "the rule sending each block i to the first of its C quantiles of wt(i, ·) that is a centre j coming before i (by decreasing load, ties broken by name) with load(i) < C·Q·wt(i, j), and keeping i where there is none, has exactly one solution. It is a merging step with constant C, and for Q ≥ 1 a merging round with constants (C, Q)" (line 10). On the witness of round 2 (the path a – b – c, Q = 1, C = 2) the clause 2 < 2 fails at a and c and the solution is the identity |
| F02, the opening of Layer 5 following the library's module docstring | repaired | "The rule of this layer fixes, for each block, the centre it joins … Section 5.1 assigns to a weight vector w on [M] with total d > 0 and a trial k ∈ [C] the name x whose interval [C·below(x), C·(below(x) + w(x))) contains k·d …" (line 468). Set beside OAI26lib SeparatorDecision lines 12–19: the histogram sentence and the sentence on two additive quantities are gone, and the order is that of 5.1, 5.2, 5.3 |
| The same pattern in the opening of Layer 6 (found by the repair) | repaired | "Section 6.1 restricts tests to the blocks of a partition led by injective names … Section 6.2 uses these block sums for systems of equations in block totals" (line 548), beside OAI26lib SeparatorBlock lines 12–22: the order is now 6.1 then 6.2, not the docstring's |
| C01, the equations of the Check *Receiving ports, not peers* | repaired | "s(r) = 1 + s(u) + 3·s(r) and s(u) = 1 + s(r) + 3·s(u), which have no solution in ℕ, since the first says 2·s(r) + s(u) + 1 = 0" (line 103) |
| C02, the setting of 6.2 | repaired | "In the setting of 6.1 (injective names n : V → [M] on a finite set V, and p : V → [M] led by n), let S be a sum scheme for (M, B)" (line 572) |
| N01, samples that cannot be reproduced | applied in 1.2, 1.4, 2.2, 2.3 | the four Checks are exhaustive now; I recomputed 2.2 and 2.3 (table below). The Checks of 4.2, 4.3, 5.3, 7.1 and 7.3 still report random samples |

The repaired patterns in the rest of the text. *A Summary bullet that drops a hypothesis:* I read the four bullets again against 2.2–2.4, 3.2, 3.4, 5.3 and 7.3; each carries the hypotheses of its section. *A passage that follows a docstring:* I set the openings of Layers 1, 3, 4 and 7, the masking sentence of 6.1, the Check on absent blocks of 6.2, the header of 7.1 and the order of precedence of 5.3 beside the library's docstrings; none follows its source beyond a list of field names.

**Principles.** No route-specific shortcut (every C ≥ 1, every admissible (a, Q, b, K), any sum scheme in Layer 6); nothing re-planned; supply in one direction; statements of existence and uniqueness, no procedure; no Lean file at this stage, and the plan declares no gap. The layers are the roadmap's own and their order is forced by the needs lines (2.1 needs 1.2–1.4; 3.4 needs 2.4; 5.3 and 6.1 need 4.2; 7.1 needs 5.1–5.3 and 6.2), the place of Layer 3 among Layers 4–7 being free.

**Sources, the seeded sample.** The 213 declaration names of the 25 locator lines all occur as declarations in the twelve files of OAI26lib at commit 25d68c0 (SeparatorTree, DiskPanel, DiskEuler, SeparatorProgress, SeparatorDecision, SeparatorBlock, SeparatorRound, SeparatorConstruction, SeparatorSpec, DiskSpec, Map, Disk), and none of the files contains `sorry`. No locator was flagged as unverified by the author. For the fifteen sampled sections I read the declarations against the statements:

- 1.2: `Parent.Test` (the three clauses, in the README's form; OAI26lib SeparatorTree lines 52–56), `Valid.root_iff`, `Valid.path`, `Valid.preconn` (exactly one root), `Valid.unique`, `exists_valid` (V finite, #V ≤ M, connected, exactly one root; lines 67–123).
- 1.3: `sends`, `child`, `Valid.child_lt`, `Totals`, `totals` (existence and uniqueness with no finiteness), `Totals.root_val` and `Totals.bound` (V finite, exactly one root) (lines 174–268).
- 2.2: `sumScheme` with alphabet the rows for (M, MB, MB + 1), test `CountCheck`, total the last entry (lines 392–395, 426–451), against `SumScheme` (SeparatorSpec lines 121–135: bound (M + B + 2)^10, validity, soundness).
- 2.4: `HasNames.assemblyStep` (SeparatorTree line 499) against `HasNames` (SeparatorSpec lines 139–141).
- 3.2: `CountEq` and `criterion` (exactly one vertex of terminal 0, connectedness; the stub clause, the count, orderedness; DiskPanel lines 65–97).
- 3.4: `alphabet`, `card` (bound (M + b + 2)^1000), `root`, `project`, `Fill`, `Accept`, `fill_unique`, `fill_sound`, `cert`, `HasPanelCert.assemblyStep` with S a sum scheme for (M, 5) (DiskPanel lines 184–306).
- 4.1: written here, as its locator says; the library's dart counts are `vol`, `wt`, `wt_symm`, `degree` (SeparatorProgress lines 67–92) and `Map.arcs`, `Map.Sparse` (200·(#s + k) ordered pairs, every finite label type), `Map.cross` (SeparatorSpec lines 38–51).
- 4.2: `Led` (line 42: every vertex has a vertex of its block named by the block), `Step` (the three clauses with 1024·Q, lines 97–100), `Step.led`, `load_singleton` (≤ 4Q + 1), `load_coarsen_le`, `Step.load_le` (1025·load).
- 4.3: `Step.progress` (a partition into connected blocks, loads at most m, a k-sparse map; x + 4096·y ≤ 4096·x + N + m·k; lines 324–329).
- 5.1: `Hit`, `below`, `hit` (exactly one x), `quantile`, `hit_iff`, `heavy_quantile` (total < 1024·w(x)) (SeparatorDecision lines 33–115), at 1024 trials as the locator says.
- 5.2: `Pick`, `pick` (lines 119–132).
- 5.3: `Before`, `before_wf`, `targets`, `Ok` (precedence, f(j) = j, load(i) < 1024·Q·wt(i, j)), `Rule`, `rule` (exactly one f), `Rule.step` (lines 135–227).
- 6.2: `System` (weights at most B), `Solution` (every label, present or not), `Label`, `Test` (the three clauses in the README's order), `Valid.solution`, `compile` (n injective, p led by n, exactly one solution) (SeparatorBlock lines 114–204).
- 7.1: `Header` ([M] × [M + 1] × [4M + 1] × targets), `counts` (the four cases), `weight`, `Check`, `system` (B = 4), `solution_iff`, `solved` (injective names) (SeparatorRound lines 26–146).
- 7.4: `HasSeparator.assemblyStep` with Q = 2a, b = 4Q, K = 1025^(4096b)·(4Q + 1) (SeparatorConstruction lines 97–104), against `HasSeparator` (SeparatorSpec lines 95–97).

Nothing in the sample could not be read.

**Adversarial table** (values computed this round, by hand or by a C program over all maps; rows of the round-2 table whose text is unchanged and which carry computed values are relied on and not repeated).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, *A deterministic merging rule* (repaired) | path a – b – c in singleton blocks 0, 1, 2, Q = 1; C = 2 and C = 4; Q = 0; C = 1 | loads 2, 3, 2; at C = 2 quantiles a ↦ (1, 1), b ↦ (0, 2), c ↦ (1, 1), clause 2 < 2·1·1 fails, solution the identity, a merging step (2·1 ≤ 2, 2·1 ≤ 3); at C = 4 quantiles of b are (0, 0, 2, 2), of a and c all 1, 2 < 4, solution (1, 1, 1); Q = 0: load < 0 impossible, identity; C = 1: load < Q·wt ≤ Q·degree ≤ load impossible, identity, and rounds are defined for C, Q ≥ 1 only | holds | none |
| Layer 5 opening (new) | w = (1, 3), d = 4, C = 4; d = 0 | intervals [0, 4) and [4, 16); k·d = 0, 4, 8, 12 ↦ 0, 1, 1, 1; x = 1 heavy (4 < 12), x = 0 not (4 < 4 fails); d = 0 ↦ the fallback | holds | none |
| Layer 6 opening (new) and 6.2 with its setting | two singleton blocks joined at port 0, weights 1 and 2, the scheme of 2.2 for (2, 2); M = 2 with block 1 absent and χ(1, ·, ·) false | masked: totals 1 and 2; unmasked: both vertices are roots, τ = σ gives 1 at one and 2 at the other, and τ must agree across the edge: no labelling; absent block: no solution, yet a labelling passes | holds | none |
| 1.3, Check *Receiving ports, not peers* (repaired) | edge r – u, ports 0 paired, six stubs, weights 1 | receiving ports: s(u) = 1, s(r) = 1 + 1 = 2; all four peers: s(r) = 1 + s(u) + 3s(r), so 2s(r) + s(u) + 1 = 0 | holds | none |
| 1.2, Check *Exhaustive runs* (counts) | maps on 0, 1, 2, 3 vertices | involutions of 0, 4, 8, 12 darts: 1, 10, 764, 140,152; 1 + 10 + 764 = 775; cases 1 + 20 + 3,056 = 3,077 and 140,152·8 = 1,121,216; connected: 10, 764 − 10² = 664, 140,152 − 10³ − 3·10·664 = 119,232; one-root connected cases 10 + 1,328 = 1,338 and 3·119,232 = 357,696 | counts agree | none |
| 1.4, Check *Exhaustive runs* (counts); the star | connected maps on 1–3 vertices, every root | 10 + 2·664 + 3·119,232 = 359,034; star: start(r, 1) = 1, start(r, 3) = 1 + 1 = 2, numbers 0, 1, 2 | holds | none |
| 2.2, Check *Exhaustive runs* | M = B = 1 on the 11 maps with at most one vertex; M = 2, B = 1 on all 764 two-vertex maps; every root set; weights 0, …, B + 1; all labellings | 27,565 cases; (a) applies in 5,332 and exactly one labelling passes in each; 7,988 passing labellings with exactly one root, all 7,988 with τ the total | holds | none |
| 2.3, Check *Exhaustive runs* | all 764 two-vertex maps, M = 2 and M = 1, every root set, all labellings | M = 2: 1,328 connected one-root cases, exactly one passing labelling in each; 0 passing labellings on disconnected one-root cases; 0 passing labellings with equal names; 0 passing in the 764 cases without a root; M = 1: 0 passing in 1,528 one-root cases | holds | none |
| 2.1(d), 2.2, 2.3 counts | X = M + B + 2; M = B = 1 | 4 ≤ X², so 4M(t + 1)u ≤ X·X²·X²·X² = X^7; 4·1·2² = 16 ≤ 4^7; 4M²(M + 1) ≤ (M + 2)^5, 8 ≤ 243 | holds | none |
| 2.2, Checks *Weights above B* and *M = 0* | M = 1, weight B + 1; M = 0 | σ = B + 1 ∉ [B + 1]; no letters, and a map with one root is nonempty | holds | none |
| 3.1 | M = b = 1; names 0 and 1 without the shift | keys 0, 5, 6, 7 ≤ 8M − 1 = 7; without the shift the marked key 4 exceeds the unmarked key 0 | holds | none |
| 3.3, 3.4 | one vertex, four stubs, terminal 0; u = M + b + 2 ≥ 3 | left = 1 + 1 = 2, right = 1, 2 = 1 + 1; 8M ≤ u^4, b + 1 ≤ u, M + 7 ≤ u^4: exponents 10 + 36 + 40 + 40 = 126 ≤ 1000 | holds | none |
| Conventions, the face permutation | one vertex, ports 0, 1 paired, 2, 3 stubs | rot ∘ flip: (v, 0) ↦ (v, 2) ↦ (v, 3) ↦ (v, 0), (v, 1) fixed; flip ∘ rot fixes (v, 0) | holds | none |
| 4.1 | a loop at one vertex; two parallel edges; a k-sparse map and a connected labelled partition, for (d) | no non-loop incidence; e(P_u, P_w) = 2 and cross = 4 = 2·2; unordered pairs within T⁺ are half of at most 200·(#T⁺ + k) ordered pairs | holds | none |
| 4.2 | path, Q = 1, constants 4 and 2; the non-idempotent map 0 ↦ 1 ↦ 2 ↦ 2 | loads 2, 3, 2; all ↦ 1: 2 < 4, merged load 0 + 3 = 3 ≤ 5·3; constant 2: 2 < 2 fails; block named 1 becomes {a}, whose name is 0 | holds | none |
| 4.3 | the route's constants | (2^20 − 824)/256 = 4092.78125 = 130969/32 ≤ 4095; 100/128 = 25/32 ≤ 1 | holds | none |
| 4.4 | b = 0; general | b = 0 forces Q = 0 and a = 0; otherwise 4a·16^(−b) ≤ 2^(b−1)·16^(−b) ≤ 1/2 and 1/2 + 25/206 < 1 | holds | none |
| 5.1(b) | t = below(x) + w(x), k = ⌊(Ct − 1)/d⌋ | k < C as Ct − 1 < Cd; k·d ≤ Ct − 1; (k + 1)·d ≥ Ct, so k·d ≥ C·below(x) + (C·w(x) − d) > C·below(x); closed intervals at w = (1, 3), k = 1: 4 lies in [0, 4] and [4, 16] | holds | none |
| 5.3, the light clause for every C | a centre i, a preceding centre j with load(i) < C·Q·wt(i, j) | Q ≥ 1 and Q·degree(i) ≤ load(i) give degree(i) < C·wt(i, j), so j is a target (5.1(b)) and the pick would be i preceding itself | holds | none |
| 7.1, 7.2(b) | an absent block; the header count | header (i, 0, 0, (i, …, i)); 1 + 1 + 1 + 1024 = 1027 numbers; 1 + 1 + 3·1024 = 3074; (M + 2)^(1 + 1 + 2 + 1024) and (M + 6)^10 ≤ (M + 2)^30; 1028 + 30·3074 = 93,248 | holds | none |
| 7.3, 7.4, and the Summary's exponent | t = 4096b; Q = 2a, b = 8a; shrink 12a | t + 1 + 93248t = 1 + 93249·4096b; 93249·32768 = 3,055,583,232; 4·24a = 96a, 4096·96a = 393216a, 4Q + 1 = 96a + 1; six blocks give at most 30 ≤ 200·#s ordered pairs | holds | none |

**Duplication audit.** At the pins the cited declarations are where the README says: `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`: the edges with one end in S and one outside), `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`), `Finset.min'` (`Mathlib/Data/Finset/Max.lean`), `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`; the empty graph is not connected there, which is why 4.1(c) takes U nonempty), and `WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self` in Lean core. Neither library has port maps, labelling schemes or merging rounds. A search of main and of the open roadmaps for parent labels, subtree totals, preorder numbers, name and sum schemes, masked environments, panel certificates and separator schemes finds only the suppliers and NoPatchRuleByDiagonalizationPartVIII, which cites this roadmap for them and states that it discharges no class. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision. LocalCertificationOfGraphProperties, which the filed text cites for the general theory, still has no text (a filed target on the board only), so the four-port forms stay here with that roadmap named as the planned owner of the general forms.

Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, NoPatchRuleByDiagonalizationPartVIII and PlanarPricesInPositiveCharacteristic (open), GraphConnectivityAndFlows, PlanarMaps and CondensationInRandomTrees (main), and none in the third list; the statements (NS), (PC), (CS) are owned by PlanarPricesInPositiveCharacteristic §2.2(c)–(e) and named by NoPatchRuleByDiagonalization §4.1, which assigns their routes to this part; run structures and the criterion by labels by NoPatchRuleByDiagonalizationPartII §§2.4–2.5; merging rounds, progress and iteration by EdgeSeparatorsOfMinorSparseGraphs §§8.1–9.1; NoPatchRuleByDiagonalizationPartVIII takes the three classes as hypotheses and owns none of these objects; this roadmap owns the explicit schemes, the port-map dictionary, leaders, the rule and the routes; nothing else shared.

**Supplier-order audit.** The dependency check:

```
candidate: NoPatchRuleByDiagonalizationPartIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 85 roadmaps, 350 edges, 0 problem(s)
```

The section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 121fd4899b63 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The round changed no needs line. The head of PlanarPricesInPositiveCharacteristic has moved since round 2, so I read its §2.2 again: (c) has the bounds (M + 2)^10 and (M + B + 2)^10 with validity, soundness and rootedness; (d) the bound (M + b + 2)^1000 for b ≥ 1 with its three clauses; (e) K ≥ 1 and e with the bound (M + 2)^e and "one may take K = 1025^(32768a)·(8a + 1)"; sparseness is at most 200(#s + k) arcs on every finite set of parts of a connected partition. The other three suppliers are at the heads round 2 resolved; I read again EdgeSeparatorsOfMinorSparseGraphs §1.1 (labelled partitions with T⁺, the labelled form and its converse), §8.1 (rounds for C, Q ≥ 1 on any labelled partition, (L) for distinct centres), §8.2(b)–(c) ((c) with no connectivity), §8.3 (C²·y ≤ (C² − C + 2c)·x + c(n + M·k)) and §9.1 (K = (C + 1)^R·(QΔ + 1) and the bound on e(P_R)); NoPatchRuleByDiagonalization §2.3 (cuts, four clauses, names not asked to be injective) and §4.1 ((NS), (PC) given (NS), (CS) with K > 0, each assigned to Part III); and NoPatchRuleByDiagonalizationPartII Conventions (φ = rot ∘ flip, with the same witness) and §2.5 (the criterion for a boundary net). Each states what the citing section uses. The plan declares no supplier addition, and none is needed.

**Completeness.** Every section has its hypotheses, a locator (or "written here" for 4.1), a needs line and a route marked in full. Every Check that is not a random sample was evaluated against its section and is true, and each tests something. The Lean form: not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** From the Summary: the schemes and (NS) (2.2–2.4); the panel criterion, the panel certificate and (PC) (3.2, 3.4); the certified separator and (CS) (7.3, 7.4); the C-rule (5.3). *Formal statements* plans 2.4, 3.4, 4.4, 5.3, 7.3 and 7.4 for the companion file, with the definitions they need and no datum left open.

Downstream use: (NS), PlanarPricesInPositiveCharacteristic §2.2(c), 9 clauses: port maps, environments, tests → that §2.2; alphabet of at most (M + 2)^10 → 2.3 count; test with a root bit → the name check of 2.1; names in [M] → τ; validity → 2.3(a); soundness → 2.3(b); rootedness → 2.3(c); the sum scheme with its bound → 2.2 and 2.1(d); its validity and soundness → 2.2(a), (b).
Downstream use: (PC), PlanarPricesInPositiveCharacteristic §2.2(d), 7 clauses: panels with b ≥ 1 terminals → NoPatchRuleByDiagonalization §2.1; alphabet of at most (M + b + 2)^1000 → 3.4 count (126); test on pairs (terminal, letter) → Fill and Accept; names → the N-name; validity, soundness, rootedness → the route of 3.4 on 3.3(a)–(c) and 2.4.
Downstream use: (CS), PlanarPricesInPositiveCharacteristic §2.2(e), 7 clauses: for every a some K ≥ 1 and e → 7.4; alphabet of at most (M + 2)^e → 7.3 count; test on pairs (name, letter) and keys → 7.3; exactly one passing labelling → 7.3(a) on 7.2(a); the keys form a cut → 7.3(b) on 4.4; cuts → NoPatchRuleByDiagonalization §2.3; k-sparse and the crossing number → PlanarPricesInPositiveCharacteristic §2.2 through 4.1(d).

**Copyright.** The fifteen sampled sections were set beside their declarations, and eleven further passages of prose beside the library's docstrings: the openings of the seven layers beside the module docstrings of SeparatorTree, DiskPanel, SeparatorProgress, SeparatorDecision, SeparatorBlock and SeparatorRound; the masking sentence of 6.1 beside the docstring of `mask`; the Check on absent blocks of 6.2 beside the last paragraph of the docstring of SeparatorBlock; the header of 7.1 beside the docstring of `Header`; the order of precedence of 5.3 beside that of `Before`. None shares more than a list of field names. The source is a folder of modules with no table of contents; against its files, Layers 1–2 share SeparatorTree, Layer 3 is DiskPanel, Layer 4 SeparatorProgress with 4.1 new, Layer 5 SeparatorDecision, Layer 6 SeparatorBlock, Layer 7 SeparatorRound with SeparatorConstruction: not one to one, in an order the needs lines force. No table, figure or list is taken over.

Source independence: 26 passages compared with 1 source (12 files), none shared; largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's folder of modules: independent.

Research link: the classes (NS), (PC) and (CS) are inputs of the diagonal argument against the patch rule in OpenAI's formal library of 2026, which the README says serves statements on divisor classes of surfaces over finite fields and on rank and Ш; rests on the README's Summary and on the module docstrings of OAI26lib (SeparatorSpec).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), carries the schemes, the panel certificate, the rule at 1024 trials and the separator, which meets the tests of published and personal mathematics and of importance; the field is mathematics (combinatorics of local certification and graph separators); the forms for every C and section 4.1 are written here with routes.

Filed text: 10 sections compared (with the scope, statuses, notions, conventions, "Not in this part", "Why it matters" and "Known sources" of board issue 40844); departures: none. Every statement of filed §§1–10 is carried with its hypotheses and constants (filed §6 at constant 1024 beside the form for every C; filed §7 as 5.3(b) and the sentences on C = 1024 of 5.1 beside the general forms; filed §2(b), injective with values below #V, as the equivalent bijection onto [#V]). The status T1 is carried as "Route detail: in full" and the proved status as the sentence of Conventions on the library's declarations. The filed Checks of §§1, 2 and 7 on random samples are carried as exhaustive runs, which state more. The filed citations of LocalCertificationOfGraphProperties are not on needs lines, that roadmap having no text and no place in the merge order; the statements are written here in full, and *Scope and ownership* names it as the planned owner of the general forms. The filed numbers of Part I, Part II and EdgeSeparatorsOfMinorSparseGraphs follow those texts to the ids they have now. The end goal of "Why it matters" opens the Summary.

## Not verifiable

- The counts of the Checks on random samples (4.2, 4.3, 5.3, 7.1, 7.3): the samples are not given. The statements they illustrate are proved in the sections and in the library, and the hand-computed Checks beside them were evaluated.
- The exhaustive Checks of 1.2 on three vertices and of 1.4: I verified their counts of maps and cases by counting, and the statements by the routes; I did not re-run the enumeration of labellings on three vertices.
- The Lean form: this lane does not elaborate, and a design has no Lean file.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K of the separator is polynomial in the shrink parameter; it should be exponential, since the proved term has K = 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- Licence: the only source is an unrefereed public repository (openai/math, Apache-2.0 per the manifest's version note); the README restates its definitions in prose, and the package's Lean file will restate port maps and schemes that the library also declares.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "28244ce49aa9c68adbd8c0b51688145350683db0", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
