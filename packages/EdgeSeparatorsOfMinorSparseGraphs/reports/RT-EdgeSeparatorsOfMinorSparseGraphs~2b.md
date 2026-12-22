<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41973#issuecomment-7932930822 -->
Red team round 2 pass b (claude) of 130c510

Verdict: accepted

**Source independence:** README and Lean file compared with 4 sources ([JLS], [AST], [AKS], SeparatorProgress.lean) at the 27 locators and by a search for every shared run of 7 or more words; longest run outside titles 11 words, a forced phrase ("is isomorphic to a subgraph of H ⊠ K_⌊p⌋ for some"); largest share [JLS], 22 of 55 citations; contents compared with [JLS] (its §§1–3 against Layers 4, 6 and 7): independent.

**Research link:** Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990); Layer 7 the edge separator and line-graph theorems of Joret, Lochet and Seweryn (2023); 2.2 the Kostochka–Thomason bound in the proof of Alon, Krivelevich and Sudakov (2022). Layers 8–9 generalise the merging rounds of the OpenAI library. Rests on the texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics for minor-sparsity, merging rounds and the partition theorem (OpenAI collection). Field: graph theory. [JLS]: Electron. J. Combin. 30(4) (2023), read on the article; [AST]: J. Amer. Math. Soc. 3(4) (1990), from [JLS]'s references; [AKS]: preprint of a refereed bound. No author matches the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The one finding of round 1 and all its small corrections are repaired, and no repair introduced an error. The full pass found no false, unsupported or missing statement. One small correction and one format note, neither blocking.

## Round 1 findings, checked at this head

| earlier remark | repaired passage at this head | state |
|---|---|---|
| pass a F01, pass b F01 (P2): Lemma 2 of [AKS] false for the graph with no vertex | 2.2, line 230: "Let H be a graph with at least one vertex and at most N vertices, in which every vertex has degree at least N/6". On the refuting instance (no vertex, s = 1, A₁ = ∅) the first hypothesis now fails. The use is covered at line 249: "stays connected, so it has a vertex, and its degrees exceed d/3 = N/6 for N = 2d" (AKS lines 111–115). Check added at line 263, true, including its remark on s = 0 | repaired |
| pass a C01: four steps announced, three treated | 3.3, line 364: "it suffices to treat three steps"; LaplacianSpectraAndSpanningTrees §11.3 lists the same three | repaired |
| pass a C02, pass b C01: 5.2 missing from the needs of 7.3 | line 774: "1.2, 5.2, 6.1, 6.3, 7.2"; Dependencies, line 837: "the coveys of 5.2"; 5.2 needs 1.2 and 5.1, so no cycle | repaired |
| pass a C03: file of `Function.Involutive.toPerm` | line 1151 names `Mathlib/Logic/Equiv/Basic.lean`, where the pin has it | repaired |
| pass a N02: "the collection" and "port maps" unexplained | Conventions, line 62 | repaired |
| pass b C02: argument for d ≤ t⁴; two filed Checks | line 250: 20t√(ln t) + 1 ≤ 21·t^(3/2) ≤ t⁴ for t ≥ 4 (21 ≤ 4^(5/2) = 32) and 63 ≤ 81 at t = 3; Checks at lines 222 and 804, both recomputed below | repaired |
| pass b C03: finiteness of edge sets | `division_weighted_edge` and `division_size_edge` carry `hE : E(G).Finite`, and `hsep` asks `E(G').Finite`. The route applies `hsep` only to induced subgraphs of G, whose edge sets lie in E(G), so both statements stay true | repaired |
| pass b C04: vertex half of 10.2(c) not in the Lean file | Conventions, line 65, and the module docstring: "the edge form of 10.2(c)" | repaired |
| pass b N02: strong product at the pin not named | line 1168 and the needs of 6.3 | repaired |
| pass a N01, pass b N01: PlanarMaps §1.8 cited as "Layer 1 (…)" in the needs of 3.1 and 3.3 | unchanged; the repair report's reason holds, since the supplier on main has no 1.8 until the port. The parenthesis identifies the unit. Not raised again | settled |

## C01 — The Scope gives the comparison with drawings to two different places

After the list "Not in this roadmap", line 1134 says that "the last two are natural Part IIs". The last two items are the drawings item (line 1131: drawings in surfaces, the comparison of rotation genus with the genus of drawings, the Kuratowski–Wagner theorem) and the further treewidth theory. The next sentence says that the comparison of rotation genus with the genus of drawings belongs to a roadmap of surface topology. A reader who wants to plan that comparison is told both that it continues this roadmap and that it does not.

Saying "Further treewidth theory is a natural Part II. Drawings, and the comparison of rotation genus with the genus of drawings, belong to a roadmap of surface topology" would settle it; the Kuratowski–Wagner theorem can go with either sentence. No stated result is touched.

## N01 — Some Checks use sections that the needs lines do not list

The Checks of 1.2 and 1.3 quote 1.4, those of 7.4 quote 2.1 and 4.3, and that of 9.3 quotes 10.3. Listing 1.4 under 1.2 would create a cycle, so the needs lines are right as they stand. One sentence in "How to read the build", saying that a Check may quote other sections, later ones included, and that this is no dependency, would do.

## Declarations of Suggested.lean

No `variable` block exists, so every binder is in the declaration's own signature. Each of the 22 elaborated types was compared with its README statement.

| declaration | README | context and instances | values | result |
|---|---|---|---|---|
| `HasMinor` | 1.2 | empty W; empty branch set | the empty model works; an empty set is not connected | the three fields of `MinorModel` |
| `IsConnectedFamily` | 1.1 | A not inside V(G) | excluded by `A ⊆ V(G)`; `Graph.Connected` refuses the empty graph at the pin | agrees |
| `quotientGraph` | 1.1 | five parallel edges and a loop | 1 edge | agrees |
| `IsMinorSparse` | 1.1 | S = ∅; K₅ with 100 isolated vertices | 0 ≤ c·k; 10 > 5 | agrees |
| `hasMinor_completeGraph_of_two_pow_mul_card_le` | 2.1 | t = 3, tree and cycle; K_(t−1) at t = 4 | n − 1 < n; n ≥ n; 3 < 6 | true, `[Nonempty W]` present |
| `isMinorSparse_of_not_hasMinor` | 2.1 | S = ∅; infinite G | 0 ≤ 0; families are finite | true |
| `exists_hasMinor_completeGraph_of_density` | 2.2 | s = 0; d₀ chosen before the graph | K₀ is always a minor | agrees with [AKS] Theorem 1 |
| `dartReversal`, `IsRotationSystem` | 3.1 | K_(1,3), σ = 1 | three darts at the centre in three cycles: refused | agree |
| `twiceRotationGenus` | 3.1 | K₂; two isolated vertices; K₄ | 2−2+1−1 = 0; 4−2+0−2 = 0; least value 0 | agrees |
| `HasRotationGenusLE` | 3.1 | K₅, g = 0 and 1 | least 2Γ is 2: false, true | agrees |
| `isMinorSparse_of_hasRotationGenusLE` | 3.4 | h = 3, 4 (ℕ subtraction); g = 1, h = 7, 8 | product 0, no claim; 12 is not > 12; 20 > 12 | true, `hV` present |
| `totalWeight`, `FlapsWeighAtMost`, `ComponentsWeighAtMost` | 4.1 | edge uv, w = (1, 0) | X = {u}: 0 ≤ 1/2; X = {v}: 1 > 1/2; every F: 1 > 1/2 | agree |
| `exists_balanced_vertex_separator` | 5.3(a) | h = 1; Kₙ with h = n + 1 | n = 0, X = ∅; ⌈n/2⌉ ≤ (n+1)^(3/2)√n | agrees with [AST] Proposition 1.3 |
| `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` | 7.1 | five parallel edges, h = 3 | 5 ≤ 36.74 | true; `hE` keeps the counts honest |
| `exists_balanced_edge_separator` | 7.4 | m = 0; K_(1,100), t = 3 | F = ∅; 51 ≤ 200 | agrees with [JLS] Theorem 1 |
| `exists_connected_partition` | 9.2 | Δ = 0; aΔ = 1; c = 3, Δ = 4, a = 10 | K = 1; `Nat.clog 2 1` = 0, K = 2; b = 6, R = 144, K = 13^144·41 | true; p is chosen before k |
| `division_weighted_vertex` | 10.2(a) | W = 0; ε ≥ 1 | X = ∅ in both | true |
| `division_weighted_edge` | 10.2(b) | one heavy vertex, ε < 1; E(G) infinite | `hwε` fails; excluded by `hE` | true |
| `division_size_edge` | 10.2(c) | r ≥ n; r < 1 with a one-vertex member | F = ∅; `hsep` asks 1 ≤ 1/2, so it fails | true |

## The adversarial pass

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 1.1 labelled form | K₄ on 4 of 6 labels | T⁺: 6 > 4; all labels: 6 ≤ 6 on T, 6 > 4 on T⁺ | both directions hold | none |
| 1.2 minor form | W = ∅; spanning subgraph of the quotient | 0 ≤ c·k on both sides; e(H) ≤ e(G/S) | iff holds | none |
| 1.3 deletion of a vertex | general; wheel on 6 vertices | (c+1)(s+k) − [c(s−1+k) + s−1] = c + k + 1 ≥ 0; 10 ≤ 12, 10 > 6 | holds | none |
| 1.3 union | two K₄ | 12 ≤ 8 + 4, 12 > 8 + 2 | k adds | none |
| 1.4 complete graphs | K₁, K₅, K₆ | 0 ≤ 2c; 4 ≤ 4; 15 > 12 | iff holds | none |
| 2.1 step | D = 2^(t−2) | e − 1 − τ < D(n−1) ≤ e − D gives τ ≥ D | closes | none |
| 2.1 Check K_(t−1) | t = 3, 4, 5 | edges 1, 3, 6 against 2, 6, 16 | holds | none |
| 2.2 Lemma 2 | no vertex, s = 1; s = 0 | excluded; B = ∅ works | repaired | none |
| 2.2 consequence | t = 3, 4, 5, 10, 100, 10⁵ | d = 63, 95, 127, 304, 4292, 6786141, all ≤ t⁴; ratios 3.095, 4.452, 5.770, 12.71, 148.4, 171101, all ≥ t | holds | none |
| 3.1 enumeration, all rotation systems recomputed | K₄; K₃,₃; K₅; triple edge; K_(1,3) | 2/14; 0/40/24; 0/462/4974/2340; 2/2; 2 with Γ = 0 | as tabulated | none |
| 3.1 adding a parallel edge | d′ after d, d″ before αd | φ(d′) = αd, φ(αd) = d′; e and F rise by 1 | Γ fixed | none |
| 3.2 | general; K₄; K₅; K₃,₃; K₂ | e ≤ 3n − 6c + 6Γ + c₂ + 3c₁; 6 = 6; 10 > 9; 9 > 8; 1 > 0 | holds; n ≥ 3 needed | none |
| 3.3 Check | K₃,₃ with an edge contracted | 96 systems: 2, 58, 36 with Γ = 0, 1, 2 | as stated | none |
| 3.4 | h(h−1)/2 ≤ 3h − 6 + 6g | equivalent to (h−3)(h−4) ≤ 12g; h = 5, 8, 9 for g = 0, 1, 2 | holds | none |
| 4.1 centroid | step from x to y in the heavy flap C | the part of T − y containing x weighs W − w(C) < W/2 | the walk stops | none |
| 4.2(c) | all flaps < W/3; one flap ≥ W/3; W = 0 | sides < 2W/3 and ≤ 2W/3; ≤ 2W/3; 0 | holds | none |
| 4.3 | K_(1,3); K₄ | 1 ≤ 3/2; 2 ≤ 3 | holds | none |
| 5.1 | r not an integer; two isolated vertices | ⌈r⌉ layers, least ≤ (k−1)n/⌈r⌉; d = ∞, Z = ∅ | holds | none |
| 5.2 small Z | neighbours of β(Y) in Z outside the enlarged member | a path leaving β(Y) and avoiding the new X first meets the covey at a vertex of Y in the enlarged member, hence at A_i: impossible. The sum drops by at least 2, or X misses the i-th member | route sound | none |
| 5.3 | h = 1, 2 | n = 0; at most 1 ≤ 2.83√n | holds | none |
| 6.1, 6.2 | K₁, K₂, K₃, K₄; empty graph | treewidth 0, 1, 2, 3; 0 | holds | none |
| 6.3 strong products | p < 0; 0 ≤ p < 1 | ⌊p⌋ = 0 and no vertex on both sides | iff holds | none |
| 7.2 | an isolated vertex in every A_i | U = {v} | holds without the source's hypothesis | none |
| 7.3 new part; adding E_i back | h ≤ t − 2 | Δ(√((h−1)m/Δ) + 1) ≤ p; clique of h ≤ t − 2 parts | holds | none |
| 7.4 Check, growth | t = 4 | 3⌊√(mΔ) + Δ⌋; m < 2n for n ≥ 1 | holds | none |
| 7.5 | K₄ uniform; weights 1, 1, 1, 0; (e) | 4⌊11.48⌋ = 44; 6 − 1 = 5 edges; 27 and 27 against 2 | holds | none |
| 8.1–8.2 | path a–b–c, C = 2, 4; 4,000 random multigraphs, new run | loads 2, 3, 2; 2 < 2 fails, 2 < 4 merges; (H), (L), (b)–(e): 0 failures | holds | none |
| 8.3 | 2,371 random connected cases, exact rationals | both inequalities: 0 failures | holds | none |
| 8.3, 9.1 against the collection | C = 1024, c = 100; a = 1, Q = 2, b = 3 | 8192·824/2^20 = 6.44 ≥ 2, 8192·100/2^20 = 0.78 ≤ 1; λ^4096 = 0.03995; 0.12234 and 0.12136 | gives `Step.progress` and the bound of `Cut` | none |
| 9.2 | C = 4c, Q = a | λ = 1 − 1/(8c), c/(Q(C−2c)) = 1/(2a); n/2 + (n + Kk)/2; (1 − 1/1600)^1600 = 0.367764 | holds | none |
| 9.3 | k = 2g | n + K·2g/2 = n + gK | holds | none |
| 10.1 | dyadic blocks | 2^J − 1 ≤ 2^(J+1); less than (1 + √2)2^J | holds | none |
| 10.2(b) | w(v) > w(D)/2 | w′(v) = w(D) − w(v) = half of the new total; other pieces < w(D)/2 | admissible | none |
| 10.3 | Δ = 4, h = 5 | 152.69 and 215.93 | as stated | none |
| PlanarMaps §1.8 | 25,450 non-loop edges of 6,000 random maps, deleted and contracted, new run | cells, components and total genus: 0 failures | all clauses hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | main | yes | components, `Graph.Iso` |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | `MinorModel`, `IsMinor.of_injective`, `IsMinor.trans` |
| 1.3 | GraphConnectivityAndFlows §1.1 | main | yes | `Graph.Compatible.union` |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | K₃ is a minor iff there is a cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | as 1.2 and 1.4 |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | transitivity |
| 3.1 | PlanarMaps §§1.1 and 1.2 | main | yes | φ = σα, `multigraph`, χ ≤ 2c, evenness |
| 3.1 | PlanarMaps Layer 1 (the added §1.8) | this package's addition | yes | total genus, deletion |
| 3.1 | GraphConnectivityAndFlows §1.1 | main | yes | `Graph.componentCount` |
| 3.2 | PlanarMaps §1.1 | main | yes | the face degrees sum to the number of darts |
| 3.3 | PlanarMaps Layer 1 (the added §1.8) | this package's addition | yes | deletion and contraction |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | minors in steps, for finite vertex types |
| 4.1 | GraphConnectivityAndFlows §§1.1 and 1.2 | main | yes | components, deletion of edges |
| 4.3 | ExpanderGraphs §1.1 | main | yes | infimum over nonempty S with 2\|S\| ≤ n |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | subgraphs are minors |
| 6.3 | LovaszThetaFunction §3.1 | main | yes | K₂ ⊠ K₂ = K₄ is a Check there |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | as 5.3 |
| PlanarMaps §1.8 | its own 1.1 and 1.2 | main | yes | cells, monodromy orbits, `eulerChar`, `genus` |

The addition takes the next free id after 1.7, the last unit of PlanarMaps Layer 1, in the form of that unit. Its derivation is visible in its route, and it has no record line and no gap. Its remark on PlanarMaps §3.5 is right: for a non-loop root edge the two deleted darts lie in different rotation cycles, so skipping them is the first return.

```
depcheck: 73 roadmaps, 261 edges, 0 problem(s)
sections: 0 finding(s) against 200acc069435 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- **Read in full:** 22 declarations of `Suggested.lean` (11 definitions, 11 theorems), the 8 declarations and the text of the addition, and all 33 numbered sections of the README with their Checks. The Checks with numerical content were recomputed, by hand or by the runs in the table; none is false.
- **Headlines:** Mader's bound and its consequence, rotation genus, the vertex separator theorem, the two edge separator theorems, the partition theorem, and division for vertices and edges are all stated in `Suggested.lean`, with 2.2 and the edge form of 10.2(c) besides. None is missing, forced through a stand-in or padding. The library near-matches contain no minor, separator or treewidth statement.
- **Locators:** 27 passages opened and correct. [JLS] 13 (star p. 1; Theorems 1–3 and the strong product p. 2; Corollary 4 p. 3; models pp. 3–4; Fact 5 and graph-partitions p. 4; Lemma 7 p. 5; Lemma 8 pp. 5–7; proofs of Theorems 1–3 pp. 7–8). [AST] 11 (§1 with its two remarks; Theorems 1.1, 1.2, 1.4, 1.5; Proposition 1.3; Lemma 2.1; §3; Proposition 4.1). [AKS] 3.
- **The collection:** all 13 declarations the README names were read, in the four files it names: `Map.Sparse` and `Cut`; `Step`, `Step.led`, `sum_load`, `Step.load_le`, `Step.centers`, `Step.cross_le`, `Step.progress`, `decay`, `iterates`; `Rule.step`; `SparseGenus`. They say what the README reports: the bound 200(|S| + k) on ordered pairs, cuts counted in darts, and a genus class derived from a linear condition on flows.
- **Sibling citations:** 18 rows above, all found with the statement used.
- **Library names:** the Mathlib and Tau Ceti lemmas on the needs lines and in the contracts were located at the pins, among them `Graph.Compatible.of_disjoint_edgeSet`, `SimpleGraph.exists_walk_of_edist_eq_coe`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` and `SimpleGraph.eq_or_strongProd_adj_iff`.
- **Ownership:** searched by object on main and at the open heads. Balanced separators, havens and minor-sparsity occur nowhere else. For treewidth and tree decompositions the matches I read were exclusions or other subjects. Rotation systems are the one overlap (last section).
- **Policy:** the pull request changes only the package folder. The README, the Lean file and the addition have no machine path, pull-request number, hidden character, HTML comment, `lemma`, `set_option` or gap.

Source independence: README and Lean file compared with 4 sources ([JLS], [AST], [AKS], SeparatorProgress.lean) at the 27 locators and by a search for every shared run of 7 or more words; longest run outside titles 11 words, a forced phrase ("is isomorphic to a subgraph of H ⊠ K_⌊p⌋ for some"); largest share [JLS], 22 of 55 citations; contents compared with [JLS] (its §§1–3 against Layers 4, 6 and 7): independent.

Research link: Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990); Layer 7 the edge separator and line-graph theorems of Joret, Lochet and Seweryn (2023); 2.2 the Kostochka–Thomason bound in the proof of Alon, Krivelevich and Sudakov (2022). Layers 8–9 generalise the merging rounds of the OpenAI library. Rests on the texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics for minor-sparsity, merging rounds and the partition theorem (OpenAI collection). Field: graph theory. [JLS]: Electron. J. Combin. 30(4) (2023), read on the article; [AST]: J. Amer. Math. Soc. 3(4) (1990), from [JLS]'s references; [AKS]: preprint of a refereed bound. No author matches the pull request's.

Filed text: 9 sections compared, with the Scope, Neighbours, Conventions, end goal and sources of board issue 40679; departures: none. The comparison of filed §3(d) is carried as mathematics without the other roadmap's name, which an earlier repair settled as not actionable; its reason holds. The outline statuses of filed §2(b) and §6(a) are carried as filed.

## Not verifiable

- [Diestel6Ch7] Proposition 7.2.1 and pp. 185–186: the text is waived and was not opened; 2.1 has its own complete route.
- The journal version of [AST]: not read. The README cites the numbering of the author's copy and says so.
- The README's own random samples (3,000 multigraphs, 1,273 cases, 20,000 maps) are not reproducible as samples. Independent runs of the same tests found no failure.
- Elaboration: no Lean was run in this pass. The 22 types compared were elaborated beforehand; the 8 declarations of the addition were read as source.

## Source issues

- **Gap** in AKS at Lemma 2, pp. 1–2: the source says the lemma holds for every graph on at most n vertices with minimum degree at least n/6; it should be for graphs with at least one vertex, as its proof uses; affects nothing.
- **Misprint** in JLS at the proof of Theorem 1, printed p. 8: the source says the edges at a vertex lie in one bag by Fact 5(iii); it should be Fact 5(i), the clique property; affects nothing.
- **Gap** in JLS at the proof of Lemma 8, printed p. 6: the source says Lemma 7 applies with r = √((h−1)m/Δ), without checking r ≥ 1; it should be noted that every r > 0 is allowed when h ≥ 2; affects the proof.
- **Misprint** in AST at the sentence before Proposition 4.1, Section 4: the source says the separating algorithm is that of Theorem 1.5; it should be Theorem 1.4; affects nothing.

## For the human reviewers

- **Ownership.** An open pull request for a roadmap of surface topology also defines rotation systems, their faces and planarity of multigraphs. README 3.1 compares with it at genus 0 without naming it, since it may not be cited.
- **Supplier scope.** The Scope of PlanarMaps leaves out "maps of positive genus beyond the definitions of Layer 1". The added §1.8 proves statements on deletion and contraction for maps of any genus.
- **Licence.** `sources.toml` records OAI26lib, fetched from a code repository's raw host, as `author-page`. The filed text reports an Apache 2.0 licence file, which I did not open. No declaration here shares a name with the four files read.
- **Not tested.** [Diestel6Ch7] is cited under a waiver; its wording and page numbers were not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "130c510e17d9801a48db0a6573fef7daa0198b7a", "job": "RT-EdgeSeparatorsOfMinorSparseGraphs~2b", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
