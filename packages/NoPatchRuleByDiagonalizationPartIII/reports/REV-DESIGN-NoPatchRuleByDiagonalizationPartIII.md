<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42363#issuecomment-7947469280 -->
Review (claude) of c1f131f

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source (12 files), none shared; largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's folder of modules: independent (7 layers against 7 main files, two layers sharing one file and one layer taking two; the order forced by the needs lines).

**Research link:** the classes (NS), (PC) and (CS) are inputs of the diagonal argument against the patch rule in OpenAI's formal library of 2026, which the README says serves statements on divisor classes of surfaces over finite fields and on rank and Ш; rests on the README's Summary and on the module docstrings of OAI26lib (SeparatorSpec).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), carries the schemes, the panel certificate, the rule at 1024 trials and the separator, which meets the tests of published and personal mathematics and of importance; the field is mathematics (combinatorics of local certification and graph separators); the forms for every C and section 4.1 are written here with routes.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Summary's panel criterion omits the stub clause, and without it the stated equivalence is false

   A reader who takes the headline from the Summary (the bullet *Panels*, line 8 of `packages/NoPatchRuleByDiagonalizationPartIII/design/README.md`) gets a criterion with two conditions, "one count and a local order condition", where section 3.2 (line 261) proves the equivalence with three: the stub clause, the count and orderedness. The two-condition form is not a theorem, so the opening states a result the layers do not make.

   Witness, computed by hand and by exhaustive search. Take two vertices 0 and 1 with names 0 and 1, M = 2, b = 2, terminal 0 at vertex 0 and terminal 1 at vertex 1, and the pairing (0,0)–(0,1), (0,2)–(1,0), (0,3)–(1,2), (1,1)–(1,3); there is no stub. The map is connected, exactly one vertex has terminal 0, and the names are distinct. The face permutation has the 7-cycle (0,0) → (0,2) → (1,1) → (1,0) → (0,3) → (1,3) → (1,2) → (0,0) and the fixed dart (0,1). The roots are (0,0), (1,0) and (0,1), so the left side of the count is 3 + 2 = 5. With keys 0 and 4 at the marked darts and 9, 10, 11, 13, 14, 15 at the unmarked ones, the darts counted on the right are the two marked ones and (0,3), (1,1), so the right side is 4 + 1 = 5. The label of φ(0,0) = (0,2) carries the mark 1 and that of φ(1,0) = (0,3) carries the mark 0, so the structure is ordered. Yet the map is no panel: the dart (0,0) is not a stub. Over all connected two-vertex maps with b = 2 and exactly one terminal 0 (2,656 cases) the three conditions of 3.2 agree with panelhood in every case, while the count and the order hold without the stub clause in 138 non-panels; with b = 1, and on one vertex, there is none.

   Smallest change: in the Summary write "is a panel exactly when port 0 of every vertex with a terminal is a stub and one count and a local order condition hold for the runs of its face permutation". On the witness the added clause fails at (0,0), as it must.

**Summary.** The design is sound in its layers: every statement I recomputed holds, every sampled locator resolves, and every supplier citation exists and states what is used. One finding blocks: the Summary states the panel criterion without the clause that port 0 of every vertex with a terminal is a stub, and without that clause the equivalence is false (a two-vertex witness is below); section 3.2 itself has the clause. There are five small corrections and two format notes, none blocking.

## C01 — The class (NS) does not enter the input (I2_φ) directly

*Downstream consumers* (line 718) says that the classes (NS), (PC) and (CS) of NoPatchRuleByDiagonalization §4.1 "enter its input (I2_φ) (its §4.3)". At its open head, §4.3 of that roadmap states (I2_φ) "given (PC), (OL), (SR) and (CS)", and its Check says that (NS) enters no input directly, only through the route of (PC). The sentence would read correctly as: (PC) and (CS) enter (I2_φ), and (NS) enters through the route of (PC), which is 3.4(b) here.

## C02 — The area in the Check of 3.2 is written in the convention of another roadmap

The Check *Connectedness is needed* of 3.2 (line 278) gives the total area of the flows x, y, −x, −y at w as x₁y₂ − x₂y₁. The README takes panels and disks from NoPatchRuleByDiagonalization §2.1, whose area is Σ_(i<j) wedge(p_i, p_j); for that list it is wedge(x, y) − wedge(x, y) + wedge(x, y) + wedge(x, y) = 2(x₁y₂ − x₂y₁). The value written is the signed area of PlanarPricesInPositiveCharacteristic §2.2, half of it. The conclusion (the area is not 0, the boundary value is 0) is the same either way. Write 2(x₁y₂ − x₂y₁), or say which convention is meant.

## C03 — Parts IX and X are named as if they existed

*Downstream consumers* (line 720) and *Scope and ownership* (line 743) say that NoPatchRuleByDiagonalizationPartIX "writes the costs of these tests" and that NoPatchRuleByDiagonalizationPartX "takes the three classes as closed". Neither is on main, in an open pull request, in the merge order or a package on the board; only Part VIII has a package (its filed target). NoPatchRuleByDiagonalization calls its later parts "planned as roadmaps of their own". Say here too that Parts IX and X are planned, as the README already does for LocalCertificationOfGraphProperties.

## C04 — Conventions fix V finite, and Layer 1 states results for every V

*Conventions* (line 20) defines a port map "on a finite set V". Sections 1.2 and 1.3 then say "on a set V", add "If V is finite" in 1.2(iv) and 1.3(b), and the route of 1.3(b) says "with no finiteness needed". Both readings are true (1.2(i)–(iii), existence and uniqueness in 1.3(b) and in 1.4 hold for every V, the depths being below M), but the package will have to choose one signature. Either say in Conventions that V is finite from Layer 2 on and arbitrary in Layer 1 unless stated, or drop the remarks on finiteness in Layer 1.

## C05 — e(P) is defined in §8.1 of the supplier, not in its Conventions

Section 4.1 (line 353) takes e(A, B), deg(A) and e(P) "as in EdgeSeparatorsOfMinorSparseGraphs Conventions". Its Conventions define e(G), deg(v), deg(A) and e(A, B); e(P) is defined in its §8.1. Point e(P) at §8.1 (4.2 already needs that section; 4.1 uses e(P) only in the identity cross(p) = 2·e(P), which could move to 4.2(o), or §8.1 be added to the needs of 4.1).

## N01 — The Checks on random maps give counts nobody can reproduce

The Checks marked "computed" on random maps (1.2, 1.4, 2.2, 3.2, 4.2, 4.3, 5.1, 5.3, 7.1, 7.3) give counts that depend on an unstated distribution and seed: my run of the criterion of 3.2 on 1,500 random connected maps agreed in all 1,500 cases with 147 panels, not 364. The exhaustive ones (775 maps and 3,077 cases in 1.2; 764 maps and 1,328 cases in 2.3) reproduce exactly. Where an exhaustive range exists, prefer it; for 3.2, "all connected two-vertex maps, b ≤ 2, exactly one terminal 0: 3,984 cases, all agree" is reproducible.

## N02 — The criterion of 3.2 is a headline of the Summary and is absent from the list of formal statements

*Formal statements* (line 33) lists 2.4, 3.4, 4.4, 5.3, 7.3 and 7.4 for the companion Lean file; the Summary's second headline is the criterion of 3.2. At the package stage either state 3.2 there or let the Summary's bullet lead with the certificate of 3.4.

## Verified sound

**Principles.** No route-specific shortcut (merging steps, quantiles and the rule are stated for every constant C, the separator at every admissible (a, Q, b, K), block systems for any sum scheme); no re-planned roadmap; supply in one direction; no copied passage; no algorithm (every "test" and "rule" is a statement of existence and uniqueness); no Lean file at this stage. The layers are the roadmap's own: the filed text has three layers and ten sections, the README seven layers and twenty-five sections, and the order is forced by the needs lines (2.1 needs 1.2–1.4; 3.4 needs 2.4; 5.3 needs 4.2; 6.1 needs 4.2; 7.1 needs 5.1–5.3 and 6.2), except the place of Layer 3 among Layers 4–7, which is free.

**Sources, the seeded sample.** All 213 declaration names in the 25 locator lines exist in the twelve files of OAI26lib at commit 25d68c0, and none of the twelve files contains `sorry`, `admit` or an axiom. For the fifteen sampled targets I read the declarations against the statements:

- 2.1–2.4: `Row`, `row_card` (the chain X·X²·X²·X² = X^7 ≤ X^10), `read`, `Check`, `CountCheck`, `NameCheck`, `checked`, `checkedPrefix`, `count`, `sumScheme` (rows for (M, MB, MB + 1)), `nameScheme` (rows for (M, M, M)), `HasNames.assemblyStep` (OAI26lib SeparatorTree lines 371–500), against `NameScheme`, `SumScheme`, `HasNames` (SeparatorSpec lines 102–140). Clauses, hypotheses and alphabets agree.
- 3.1, 3.2, 3.4: `mark`, `key` (4n + p + 4M when unmarked, in `Fin (8M)`), `runs`, `mark_eq`, `each_iff`, `CountEq`, `criterion` (hypotheses: exactly one terminal 0 and connectedness; three conditions, the stub clause first), `alphabet`, `card`, `root`, `project`, `Fill`, `Accept`, `HasPanelCert.assemblyStep` (DiskPanel lines 26–306), against `PanelCert`, `HasPanelCert` (DiskSpec lines 37–57). The library's count is the README's: 10 + 4·(4 + 4 + 1) + 40 + 40 = 126.
- 4.1: marked "written here"; the named declarations `vol`, `wt`, `wt_symm`, `degree`, `degree_le`, `sum_degree` and `Map.arcs`, `Map.Sparse`, `Map.cross` exist and count on darts as the README says (SeparatorProgress lines 67–177, SeparatorSpec lines 38–51).
- 4.2, 4.3: `Led`, `Led.base`, `Step` (idempotent, heavy, light, with 1024·Q), `Step.led`, `load_singleton`, `Step.load_le`, `Step.progress` (x + 4096·y ≤ 4096·x + N + m·k with x, y in darts) (SeparatorProgress lines 42–329).
- 5.2, 5.3: `Pick`, `pick`, `Before`, `before_wf`, `targets`, `Ok`, `Rule`, `rule`, `Rule.light`, `Rule.step` (SeparatorDecision lines 119–214).
- 6.2: `System`, `pay`, `tot`, `Solution` (every i, present or not), `Label`, `Test`, `Valid`, `compile` (SeparatorBlock lines 114–202).
- 7.1: `Header`, `counts`, `weight`, `Check`, `system` (B = 4), `solution_iff`, `solved`, `stat_card` (3074), `expn` (1028 + 30·3074), `card` (SeparatorRound lines 26–205).
- 7.3: `Label`, `Test`, `key`, `certificate`, `scheme`, `card`, and `HasSeparator.assemblyStep` with Q = 2a, b = 4Q (SeparatorConstruction lines 15–104), against `Cut`, `SepScheme`, `HasSeparator` (SeparatorSpec lines 74–97).

**Adversarial table** (values computed by me, by hand or with exact integer and rational arithmetic).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, φ = rot ∘ flip | one vertex, ports 0, 1 paired, 2, 3 stubs | φ: (v,0) → (v,2) → (v,3) → (v,0), (v,1) fixed; flip ∘ rot fixes (v,0) | witness holds | none |
| 1.1 | I = ℕ, r(j, i) iff j = i + 1, A = {0, 1} | f(i) = f(i + 1): exactly the two constants | hypothesis needed | none |
| 1.2 (i)–(iv) | all maps on ≤ 2 vertices, M = #V, all root sets | 775 maps, 3,077 cases; two valid labellings: 0; one root and connected: 1,338 cases, exactly one valid in each; one root and not connected: none valid | holds | none |
| 1.3(b), 1.4 | path r – u – w, weights 1; star with leaves at ports 1 and 3 | totals 3, 2, 1; numbers 0, 1, 2 (start(r, 3) = 1 + s(leaf at 1) = 2) | holds | none |
| 2.1(d) | X ≥ 2, M ≤ X, t + 1, u ≤ X² | 4M(t + 1)u ≤ X²·X·X²·X² = X^7 | holds | none |
| 2.2 | M = 0; one root, M = 1, weight B + 1; M = B = 1 | empty alphabet, vacuous; σ = B + 1 ∉ [B + 1]; 4·1·2² = 16 ≤ 4^7 | holds | none |
| 2.3 | all 764 two-vertex maps, M = 2, rows [2] × [4] × [3] × [2], all root sets | one root, connected: 1,328 cases, exactly one passing each; not connected: none; names equal in a passing labelling: 0; rootless: 764 cases, 0 passing | holds | none |
| 2.3 count | all M | 4 ≤ (M + 2)², M² ≤ (M + 2)², M + 1 < M + 2: 4M²(M + 1) ≤ (M + 2)^5 | holds | none |
| 3.1 | M = b = 1, name 0, terminal 0 | keys 0, 5, 6, 7 at ports 0–3; marked key 0 < 4M = 4 ≤ unmarked | holds | none |
| 3.2 | all connected maps on ≤ 2 vertices, b ≤ 2, one terminal 0; 1,500 random connected maps on ≤ 4 vertices, b ≤ 3; disks by exact linear algebra on the flows | 10 + 10 + 1,328 + 2,656 = 4,004 cases, three conditions ⇔ panel in all; random: 1,500 of 1,500 agree, 147 panels | holds | none |
| Summary, *Panels* | the two-vertex map of R01 | count 5 = 5, ordered, connected, one terminal 0; (0,0) not a stub: not a panel | false as written | R01 |
| 3.2 Check | v with four stubs, w with 0–2 and 1–3 paired, b = 1 | roots 2, #V 2: 4; marked 1, smaller-key darts 2, plus 1: 4; ordered; not connected; area at w is 2·wedge(x, y) | Check holds; area convention | C02 |
| 3.3 Check | the vertex of 3.1 | left = 1 + 1 = 2, right = 1, 2 = 1 + 1 | holds | none |
| 3.4 count | u = M + b + 2 ≥ 3; M = 0 | 8M ≤ u^4, b + 1 ≤ u: tags ≤ u^36; M + 7 ≤ u^4 (7 ≤ 81 at M = 0): S ≤ u^40; 10 + 36 + 80 = 126 | holds | none |
| 4.1(b), Checks | loop at one vertex; two parallel edges | loop: no dart to another block; e = 2, cross = 4 = 2·2 | holds | C05 (pointer) |
| 4.1(d) | T with empty labels | unordered pairs = arcs on T⁺ / 2 ≤ 200(#T⁺ + k)/2 | (100, k)-sparse | none |
| 4.2(o), (b) | Q = 0, C = 0, C = 1; 778 merging steps on 150 random maps, C ∈ {1, 2, 5, 1024} | load < 0 impossible; load < Q·wt ≤ load impossible; load of f ∘ p > (C + 1)·load: 0 of 778 | holds | none |
| 4.2 Checks | path a – b – c, Q = 1 | loads 2, 3, 2; C = 4: 2 < 4, merged load 3 ≤ 15; C = 2: 2 < 2 fails; 0 ↦ 1 ↦ 2: block 1 is {a}, named 0 | holds | none |
| 4.3 | constants; 159 steps on partitions into connected blocks, k = 0 | 2^19·y ≤ (2^20 − 824)·x/2 + 100(…); /128: 130969/32 = 4092.78 ≤ 4095, 25/32 ≤ 1; failures 0 of 159 | holds | none |
| 4.4 | λ = 1 − 824/2^20; Q = 0; a = 1, Q = 2, b = 3 | λ^4096 = 0.0399544, 16λ^4096 = 0.63927 < 1; a = 0, K ≥ 1; 4a·16^(−b) ≤ 1/2, 25/206 < 1/2 | holds | none |
| 5.1 | 1,500 random vectors on ≤ 6 names, C ∈ {1, 2, 3, 1024}; w = (1, 3), C = 4 | 6,000 cases: unique quantile always, every heavy name found; trials 0, 1, 2, 3 ↦ 0, 1, 1, 1; heavy: 4 < 12 only | holds | none |
| 5.3 | 150 random maps on ≤ 6 vertices, M ≤ 4, Q ≤ 2, C ∈ {1, 2, 5, 1024}; the path | 600 cases: exactly one follower among M^M, a merging step, in all; 155 with a merge; identity when Q = 0 or C = 1; path, C = 4: targets of b are 0, 0, 2, 2, f = (1, 1, 1) | holds | none |
| 6.1 Check | two joined singleton blocks, weights 1, 2 | masked totals 1 and 2; unmasked two roots: τ = 1 at u, 2 at v, peers must agree: none passes | holds | none |
| 6.2 | M = 2, block 1 absent, χ(1, ·, ·) false | no solution; the test never reads block 1 | hypothesis needed | none |
| 7.1 | absent block i | header (i, 0, 0, (i, …, i)): d = 0 gives Hit at i; predicate 0 < 0 false, pick i | holds | none |
| 7.2(b) | M = 0 and general M | 4M + 1 ≤ (M + 2)², M + 6 ≤ (M + 2)³ (6 ≤ 8); 1 + 1 + 3·1024 = 3074; 1028 + 30·3074 = 93248 | holds | none |
| 7.3 | count; shrink 12a | M^(t+1)·(M + 2)^(93248t) ≤ (M + 2)^(1 + 93249t); 4·24a = 96a ≤ 2^(96a), 4096·96 = 393216 | holds | none |
| 7.4 | a = 0; a = 1 | K = 1, e = 1; log₂ K = 327729.31; 93249·32768 = 3,055,583,232 | holds | none |

**Duplication audit.** Mathlib and Tau Ceti at the pins have no port maps, labelling schemes or merging rounds; the README cites only generic tools, each opened at the pin: `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean`), `Graph.induce` (`Mathlib/Combinatorics/Graph/Delete.lean`), `Graph.edgeCut` (`Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean`, the edges with one end in S and one outside), `Finite.wellFounded_of_trans_of_irrefl` (`Mathlib/Data/Fintype/Card.lean`), `Finset.min'` (`Mathlib/Data/Finset/Max.lean`), `Graph.nonloopIncidenceCount` (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean`), `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` (`TauCeti/Combinatorics/Graph/Connectivity/Component.lean`; the empty graph is not connected there, which is why 4.1(c) takes U nonempty), and in Lean core `WellFounded.fix`, `WellFounded.fix_eq`, `WellFounded.induction`, `Nat.div_lt_iff_lt_mul`, `Nat.lt_two_pow_self`. A search of every open roadmap and of main for name schemes, sum schemes, panel certificates, separator schemes, parent labels, subtree totals, preorder numbers, masked environments and merging rounds or steps finds only the three suppliers. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision.

Overlap check: read NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, PlanarPricesInPositiveCharacteristic (open), GraphConnectivityAndFlows, CondensationInRandomTrees, PlanarMaps (main), and no roadmap in the third list; shared objects: the statements (NS), (PC), (CS) are owned by PlanarPricesInPositiveCharacteristic §2.2(c)–(e) and named by NoPatchRuleByDiagonalization §4.1, which assigns their routes to this part, and this roadmap cites both and owns the explicit schemes and the routes; merging rounds, progress and iteration are owned by EdgeSeparatorsOfMinorSparseGraphs §§8.1–9.1, whose scope leaves leaders and the port-map carrier out, and this roadmap owns those; nothing else shared.

**Supplier-order audit.** The dependency check:

```
candidate: NoPatchRuleByDiagonalizationPartIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 286 edges, 0 problem(s)
```

The section check:

```
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:247: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:269: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:269: NoPatchRuleByDiagonalizationPartII §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIII/README.md:299: NoPatchRuleByDiagonalizationPartII §2.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); NoPatchRuleByDiagonalization (#7807 at 665c444); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 4 finding(s) against 05dae73d7925 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The four UNRESOLVED lines are set aside below. Every supplier citation of a needs line, resolved at the supplier's present head (the three open roadmaps) or in the accepted design on the board (Part II):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | port maps, environments (a stub's peer is the vertex itself), tests |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c): sum scheme, bound (M + B + 2)^10, validity and soundness |
| 2.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (c): name scheme, bound (M + 2)^10, three clauses |
| 2.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (NS), assigned there to Part III |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | statement (c) |
| 3.1 | NoPatchRuleByDiagonalizationPartII §2.4 | yes (accepted design on the board) | yes | run structures: injective keys, marked keys least |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | (c): each mark once from orderedness and one mark 0 |
| 3.2 | NoPatchRuleByDiagonalizationPartII §2.5 | yes | yes | the criterion by labels for a boundary net, b ≥ 1 |
| 3.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals; area is twice the signed area (C02) |
| 3.3 | NoPatchRuleByDiagonalizationPartII §2.4 | yes | yes | (a) roots, (b) unique local checks, the run check |
| 3.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (PC), given (NS), b ≥ 1 |
| 3.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (d): bound (M + b + 2)^1000, three clauses |
| 4.1 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | yes | yes | labelled partitions, T⁺, the converse of the labelled form; e(P) is in §8.1 (C05) |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparse up to k with 200(#s + k) arcs, crossing number |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes | yes | rounds with (H), (L) for C, Q ≥ 1, empty parts allowed |
| 4.2 | EdgeSeparatorsOfMinorSparseGraphs §8.2 | yes | yes | (b) connectivity; (c) loads ≤ (C + 1)ℓ(i), no connectivity assumed |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | partitions into connected blocks |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §8.3 | yes | yes | C²y ≤ (C² − C + 2c)x + c(n + M·k), in edges |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | k-sparse, crossing number |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §9.1 | yes | yes | K = (C + 1)^R(QΔ + 1), the bound on e(P_R); starts from the labelling by vertices, and 4.4 writes the transport along n |
| 4.4 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts for any names and block size, four clauses |
| 6.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | induced maps, sum schemes |
| 7.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts |
| 7.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e): separator schemes |
| 7.4 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (CS), K > 0, with the remark that K is exponential in a |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e) with K = 1025^(32768a)·(8a + 1) |

EdgeSeparatorsOfMinorSparseGraphs names this roadmap among its consumers for §§8.1–8.3 and 9.1 with C = 1024, c = 100 and Δ = 4. No gap is declared and none is needed: the four-port forms that the filed text cites from LocalCertificationOfGraphProperties are stated here (Layers 1, 2 and 6) with routes in full, because that roadmap has only a filed target on the board, and *Scope and ownership* says where the general forms belong.

**Completeness.** Every section has its hypotheses, a locator (or "written here" for 4.1), a needs line, a route with "Route detail: in full"; every layer ends with Examples and Dependencies. Every needs line lists what its statement and route use. I evaluated every Check that is not a random run against its section; all are true and each tests something (the least-port clause, the key shift, half-open intervals, masking, idempotence, absent blocks). The Lean form is not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** From the Summary: the schemes of names and sums and (NS) (2.2–2.4); the panel criterion and certificate and (PC) (3.2, 3.4); the certified separator and (CS) (7.3, 7.4); the C-rule (5.3). *Formal statements* plans 2.4, 3.4, 4.4, 5.3, 7.3 and 7.4 for the Lean file (N02 for 3.2).

Downstream use: (NS), PlanarPricesInPositiveCharacteristic §2.2(c), 9 clauses: port maps, environments, tests → that §2.2; alphabet of at most (M + 2)^10 → 2.3 count; test with root bit → name check of 2.1; names in [M] → τ; validity → 2.3(a); soundness → 2.3(b); rootedness → 2.3(c) from 1.2(i); sum scheme with bound, validity, soundness → 2.2(a), (b) and 2.1(d).
Downstream use: (PC), PlanarPricesInPositiveCharacteristic §2.2(d), 7 clauses: panels with b ≥ 1 terminals → NoPatchRuleByDiagonalization §2.1; alphabet of at most (M + b + 2)^1000 → 3.4 count (126); test on pairs (terminal, letter) → Fill and Accept; names → the N-name; validity, soundness, rootedness → the three paragraphs of the route of 3.4, on 3.3(a)–(c) and 2.4.
Downstream use: (CS), PlanarPricesInPositiveCharacteristic §2.2(e), 7 clauses: for every a some K ≥ 1 and e → 7.4 (K = 1025^(32768a)(8a + 1), e = 3,055,583,232a + 1); alphabet of at most (M + 2)^e → 7.3 count; test on pairs (name, letter) and keys → 7.3; exactly one passing labelling → 7.3(a) on 7.2(a); keys form a cut → 7.3(b) on 4.4; cuts → NoPatchRuleByDiagonalization §2.3; k-sparse and the crossing number → PlanarPricesInPositiveCharacteristic §2.2, through 4.1(d).

**Copyright.** Twenty passages of the README (the fifteen sampled sections and the parent test of 1.2, the masking of 6.1, the count of 7.2, the Check of 7.4 on the library's header, and the Reading-the-library paragraph) were set beside the Lean source at their declarations. The source is Lean code with a few lines of docstring; the README is prose in its own words, and what agrees is what the mathematics forces (the clauses of a definition, a chain of inequalities). The source is a folder of modules with no table of contents; set beside its files, Layers 1–2 share SeparatorTree, Layer 3 is DiskPanel, Layer 4 is SeparatorProgress with 4.1 new, Layer 5 SeparatorDecision, Layer 6 SeparatorBlock, and Layer 7 SeparatorRound with SeparatorConstruction: not one to one, and in an order the needs lines force as said under Principles. No table, figure or list is taken over.

Source independence: 20 passages compared with 1 source (12 files), none shared; largest share OAI26lib, 25 of 25 locators; contents compared with OAI26lib's folder of modules: independent (7 layers against 7 main files, two layers sharing one file and one layer taking two; the order forced by the needs lines).

Research link: the classes (NS), (PC) and (CS) are inputs of the diagonal argument against the patch rule in OpenAI's formal library of 2026, which the README says serves statements on divisor classes of surfaces over finite fields and on rank and Ш; rests on the README's Summary and on the module docstrings of OAI26lib (SeparatorSpec).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the only source, OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), carries the schemes, the panel certificate, the rule at 1024 trials and the separator, which meets the tests of published and personal mathematics and of importance; the field is mathematics (combinatorics of local certification and graph separators); the forms for every C and section 4.1 are written here with routes.

Filed text: 10 sections compared (with the scope, statuses, notions, conventions, "Not in this part", "Why it matters" and "Known sources" of board issue 40844); departures: none. Every filed statement of §§1–10 is carried with its hypotheses and constants (§6 at constant 1024 beside the form for every C; §7 as 5.3(b) beside 5.3(a)); the status T1 is carried as "Route detail: in full" and the proved status as the sentence of Conventions on the library's declarations. The filed citations of LocalCertificationOfGraphProperties are not on needs lines: that roadmap has only a filed target, so the statements are stated here with their routes and *Scope and ownership* names it as the planned owner of the general forms, as the rule on suppliers that are not yet roadmaps asks. The filed numbers of Part I, Part II and EdgeSeparatorsOfMinorSparseGraphs follow those texts to the ids they have now. The end goal of "Why it matters" opens the Summary.

## Not verifiable

- The counts of the Checks on random maps (N01): the distribution and seeds are not given. I re-ran each family with my own samples (values in the table) and found no failure.
- The Lean form: this lane does not elaborate, and a design has no Lean file.
- NoPatchRuleByDiagonalizationPartII was read as its accepted design on the board; it has no package text yet, so its ids §2.4 and §2.5 are those of the design.

Automatic checks set aside as false positives: the four lines `UNRESOLVED: … NoPatchRuleByDiagonalizationPartII §2.4` (three) and `§2.5` (one) of the section check. That roadmap is earlier in the merge order and exists as an accepted design on the board, where §2.4 (run structures and labels with unique local checks) and §2.5 (the criterion by labels) are headings and state what 3.1–3.3 use; the check reads only main and the open pull requests.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the block size K of the separator is polynomial in the shrink parameter; it should be exponential, since the proved term has K = 1025^(32768a)·(8a + 1); affects nothing.

## For the human reviewers

- Licence: the only source is an unrefereed public repository (openai/math, Apache-2.0 per the manifest's version note); the README restates its definitions in prose, and the package's Lean file will restate port maps and schemes that the library also declares.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c1f131f7fbcdfdbfa4e8db7c15ac53fcfd99c264", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
