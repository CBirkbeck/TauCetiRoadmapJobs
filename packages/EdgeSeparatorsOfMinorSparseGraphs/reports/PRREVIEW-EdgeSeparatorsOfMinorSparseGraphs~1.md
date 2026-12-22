# Review of EdgeSeparatorsOfMinorSparseGraphs (pull request #7764 at 473b646)
**Verdict:** accepted

**Summary.** Accepted: no finding. I checked the statements, the sampled locators and the Lean signatures. The JLS, AST and AKS locators hold at the cited theorems and printed pages, and every Check I recomputed agrees with its section, including the constants of Layers 8–10 against the OpenAI collection's `Step.progress` and `iterates`. `Suggested.lean` elaborates with `sorry` as its only warning, and every signature carries its README hypotheses. There are two small corrections (a self-contradictory consumer sentence, and a description that names none of the suppliers) and one format note. One matter is left for the human reviewers: the planar case overlaps with a roadmap on the board's dropped-names list.

## C01 — The Downstream consumers paragraph says all three NoPatch parts take this roadmap as a supplier, though the line above it says Part IX reaches it only through Part III

A reader building the merge order from this paragraph would list NoPatchRuleByDiagonalizationPartIX as a direct consumer. The README itself says "NoPatchRuleByDiagonalizationPartIX uses this roadmap through Part III" and then closes with "All three take this roadmap as a supplier" (Downstream consumers, lines 1099–1101). The board target for this roadmap also lists Part IX under "Through Part III". Suggested wording: "Parts II and III take this roadmap as a supplier; Part IX reaches it through Part III."

## C02 — The pull request's description names none of the roadmaps this new roadmap takes as suppliers

The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, …)" lists nothing. A reader of the description therefore does not learn that the roadmap rests on five roadmaps on main. It would be right to list them: LaplacianSpectraAndSpanningTrees §11.3, GraphConnectivityAndFlows Conventions 2 and §§1.1–1.2, PlanarMaps §§1.1, 1.2 and 1.8, ExpanderGraphs §1.1, and LovaszThetaFunction §3.1. In the same place, "new sections at the end of a layer" should read "a new section, §1.8, at the end of Layer 1".

## N01 — The "Random cases" Checks of 8.2 and 8.3 report computer experiments (3,000 random multigraphs, 1,273 cases) that a reader cannot rederive from the text

The worked path a–b–c above them already tests the same clauses. One more small worked instance, or the reduction to one, would read better than a reported count.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 1.3 Operations | K₄ at (1,2); 2K₄; wheel W₅; one-vertex step | 6 ≤ 4+2; 12 > 8+2, 12 ≤ 8+4; 10 ≤ 12, 10 > 6; slack (c+1)(s+k) − c(s−1+k) − (s−1) = c+k+1 | holds |
| 2.1 Mader (Lean too) | tree vs n-cycle at t=3; K_(t−1); t=4 | n−1 edges, no K₃; (t−1)(t−2)/2 < 2^(t−3)(t−1); 3 < 6 | holds; Lean binders = README |
| 2.2 order t√(ln t) | t = 3, 4, 5, 10, 100, 10⁵; n = 0 | d = 63, 95, 127, 304, 4292, 6.79·10⁶; ratios 3.095, 4.45, 5.77, 12.7, 148, 1.7·10⁵ ≥ t; 0 < 0 fails | holds |
| 2.2 AKS Lemma 2 | statement vs AKS p. 1–2; empty H | e^(−√(ln n)/3) confirmed by proof's exponent 3.1 ln n/3; B = ∅ fails complement clause | holds |
| 3.1 Checks | theta graph both orders; K_(1,3) identity σ | same order: one 6-cycle face, 2Γ = 2; opposite: three 2-cycles, Γ = 0; −2 | holds |
| 3.2 Euler bound | K₄, K₅, K₃,₃, K₂, seven-edge digon | 6 = 6; 10 > 9; 9 ≤ 12 but 9 > 8; 1 > 0, 1 ≤ 6; 2Γ = 0 with 7 > 6 | holds |
| 3.3 Minors | K₃,₃ contracted | K₅ minus two disjoint edges = wheel W₄, 3!·2⁴ = 96 systems, 3-connected so 2 planar | holds |
| 3.4 (Lean too) | g = 0, 1, 2; K₇; h = 3 with ℕ-subtraction | h = 5, 8, 9; 20 > 12, 12 ≯ 12, 30 > 24; 21 = 21; (h−3)(h−4) = 0 | holds |
| 4.2 passages | single weighted edge; K₃ uniform | {u} balanced, no edge separator; ∅: 3 > 2; ({a,b,c},{a}) weights 2, 0; 2 > 3/2 | holds |
| 4.3 stars, i(H) | K_(1,3); K₄; K_(1,n−1) | 2 edges, i = 1 ≤ 1.5; 4 edges, i = 2 ≤ 3; ⌈n/2⌉ edges vs one vertex | holds |
| 5.1 connecting lemma | k = 1; path; two isolated vertices; r < 1, k ≥ 2 | Z = ∅; Z = A₁, 1 ≤ n/r; d(v) = ∞, 0 ≤ 2; n ≤ (k−1)n/r | holds |
| 5.2 havens | orders; h = 1; edgeless | (k−1)n/√(hn) ≤ √(hn); X∪Z ≤ h^(3/2)n^(1/2); n ≥ 1; no {u}-flap inside {u} | holds |
| 5.3(a) (Lean too) | h = 1, 2; Kₙ uniform; W = 0 | n = 0; 1 ≤ 2^1.5·√n; ⌈n/2⌉ ≤ (n+1)^1.5·√n; X = ∅ | holds |
| 6.1 tree decompositions | K₃ without third condition; K₁, K₂, K₄ | width 1 vs tw 2; tw 0, 1, 3 | holds |
| 6.2 balanced bags | trees; Kₙ uniform | 2 vertices vs centroid 1; ⌈n/2⌉ ≤ n | holds |
| 6.3 strong products | K₂⊠K₂; forest □ K₂; p < 0 | K₄ (LovaszThetaFunction §3.1 Check); triangle-free; ⌊p⌋ = 0 both sides empty | holds |
| 7.1 (Lean too) | five parallel edges; star | 5 ≤ 5·3^1.5·√2 = 36.74; ⌈n/2⌉ ≤ (n−1)·3^1.5·√n | holds |
| 7.2 edge connecting lemma | edge + isolated v, A₁ = A₂ = {v}; k = 1; edgeless, k ≥ 2 | U = {v}; F = ∅; Z = ∅, singleton components | holds |
| 7.3 Lemma 8 route | new part size; star K_(1,3) | Δ(√((h−1)m/Δ)+1) = √((h−1)Δm)+Δ ≤ p for h ≤ t−2; K₃ = K₁⊠K₃ | holds |
| 7.4 JLS (Lean too) | K_(1,100); forests; m = 0 | 51 ≤ 2·100 = 200, under-root reading 20 < 51; 2Δ vs centroid Δ; F = ∅ | holds |
| 7.5 | K₄; path P₁₀₀ | 4⌊√72+3⌋ = 44 vs 4 and 5 edges; 27 vs i = 2; 0.12 vs 0.02 | holds |
| 8.2 merged partition | path a–b–c, C = 4, Q = 1 | merged load 3 ≤ 15; (d) 0+2 = 2; 3 < 2+3+2 | holds |
| 8.3 progress | C = 1024, c = 100 vs OAI `Step.progress` (darts = 2·edges) | 1 − 824/2²⁰; 824/2²⁰ ≥ 1/4096, 100/2²⁰ ≤ 1/8192 ⇒ 2x + 4096·2y ≤ 4096·2x + n + Mk | holds |
| 9.1 iteration | R = 0; OAI `iterates` parameters | λ^4096 = 0.03995 < 1/16; 4a·16^(−b) ≤ 2^(−3b−1); a=1, Q=2, b=3: 0.12234, 0.12136 | holds |
| 9.2 partition (Lean too) | c=3, Δ=4, a=10; Δ = 0; decay at c = 200 | b=6, R=144, K=13^144·41; K = 1; (1−1/1600)^1600 = 0.3677644 < e^(−1) | holds |
| 10.1 laminar count | dyadic blocks of 2^J | 2^J − 1 ≤ 2^(J+1); 2^J·Σ2^(−j/2) < (1+√2)2^J ≤ (2+√2)2^J | holds |
| 10.2 division (Lean (a),(b),(c)) | one heavy vertex; W = 0; modified weight w′ | 1 > ε; nothing split; w′(v) = w′(D)/2, other parts < w(D)/2 | holds |
| 10.3 instances | rotation genus 0, Δ = 4 | β = 44.72; 152.69·n/√r vs 215.93·n/√r | holds |
| Downstream consumers (C01) | README lines 1099–1101; target's "Through Part III" | Part IX via Part III ≠ "all three" suppliers | small correction |

- Source locators checked against the text: 24. JLS Theorems 1–3 (p. 2), Corollary 4 (p. 3), §2 with Fact 5 and graph-partitions (p. 4), Lemma 7 (p. 5), Lemma 8 and its proof (pp. 5–7), proofs of Theorems 2, 3 and 1 (pp. 7–8), star (p. 1). AST Theorems 1.1, 1.2, 1.5, Proposition 1.3, the remark after 1.2, Lemma 2.1, §3 and Proposition 4.1. AKS Theorem 1 (p. 1), Lemma 2 (pp. 1–2), proof (pp. 2–3). OAI `Map.Sparse`, `Cut`, `Step`, `sum_load`, `Step.led`/`load_le`/`cross_le`/`centers`/`progress`, `decay`, `iterates`, `Rule.step`, `SparseGenus`.
- Library declarations opened at the pins: Mathlib `Graph.toSimpleGraph : SimpleGraph V(G)`, `Graph.ofSimpleGraph` and `Graph.toSimpleGraphOfSimpleGraphIso` (Combinatorics/Graph/Simple.lean), `Graph.induce`/`deleteVerts`/`deleteEdges` (Delete.lean), `Graph.edgeCut` (Connected/EdgeCut.lean), `Compatible.of_disjoint_edgeSet`. Tau Ceti `Graph.Connected` and `componentCount` (Graph/Connectivity/Component.lean), `Graph.Iso`, `toSimpleGraphDeleteVertsIso`, `nonloopIncidenceCount`, `TauCeti.orbitCount` (orbits including fixed points), `isoperimetricConstant(_le)`, `strongProd`, `eq_or_strongProd_adj_iff`, `isPretransitive_closure_swap_mul_swap_mul`, `even_eulerChar`, `eulerChar_le_two_mul_card_monodromyOrbits`. Mathlib and Tau Ceti have no graph minors, treewidth, havens or rotation systems.
- Cross-roadmap citations resolved: 10 (table below). All suppliers are on main except PlanarMaps §1.8, which this pull request adds.
- Automatic checks: all passed at this head. I reran the dependency check (`depcheck: 73 roadmaps, 261 edges, 0 problem(s)`) and the section check (`sections: 0 finding(s)`).
- Elaboration: `Suggested.lean` gives only `sorry` warnings. A `#check @name` run over 15 declarations (the other 7, all definitions, read directly) shows every README hypothesis in the signatures and no lost binder. No padding, decided by reading the statements against the library at the pin: every theorem is a deep result, and no definition restates a library one.
- Venues verified: AKS in J. Graph Theory 103(3) (2023) 599–602 and AST in J. Amer. Math. Soc. 3(4) (1990) 801–808, both via Crossref; JLS in Electron. J. Combin. 30(4) (2023) #P4.12, from the article.
- Filed text: 9 sections compared; departures: none. The comparison of filed §3(d) is carried as mathematics in 3.1 without the name SurfaceTopology, which is on the board's dropped-names and never-cite lists. Filed §3's "addition to PlanarMaps §1.2" is placed, under the addition rule, as PlanarMaps §1.8.
- Fingerprints: no unit of this folder changes fingerprint.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes (main) | yes | `Graph.Connected`, components, `Graph.Iso` |
| 1.2, 1.4, 2.1, 2.2, 3.3, 5.3, 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes (main) | yes | `MinorModel`, `IsMinor.of_injective`, `IsMinor.trans`, minors in steps (finite V), K₃ iff cycle |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes | yes | `Graph.Compatible.union` |
| 3.1 | PlanarMaps §§1.1, 1.2 | yes (main) | yes | `CombinatorialMap`, `multigraph`, `eulerChar`, `genus`, χ ≤ 2c |
| 3.1, 3.3 | PlanarMaps §1.8 | yes (this pull request) | yes | total genus c − χ/2; deletion does not raise it, contraction keeps it |
| 3.1 | GraphConnectivityAndFlows §1.1 | yes | yes | `Graph.componentCount`, `Graph.Iso` |
| 3.2 | PlanarMaps §1.1 | yes | yes | face degrees sum to the number of darts |
| 4.1 | GraphConnectivityAndFlows §§1.1, 1.2 | yes | yes | components; edge cuts and deletion of edges |
| 4.3, 7.5 | ExpanderGraphs §1.1 | yes (main) | yes | isoperimetric constant bounded by any admissible S |
| 6.3 | LovaszThetaFunction §3.1 | yes (main) | yes | `strongProd`; K₂ ⊠ K₂ = K₄ Check |

Overlap check: read SurfaceTopology, LaplacianSpectraAndSpanningTrees, PerfectAndChordalGraphs, SpanningTreesAndShortestPaths and NowhereZeroFlowsAndCycleDoubleCovers (open), and GraphConnectivityAndFlows, StrongPerfectGraphTheorem and UniformInfinitePlanarTriangulation (main). The shared objects and their owners:
- minor models: LaplacianSpectraAndSpanningTrees §11.3 (cited);
- multigraph components and unions: GraphConnectivityAndFlows §1.1 (cited);
- planarity by rotation systems, the planar edge bound and minor-closure of planarity: SurfaceTopology Layer 10 (open, dropped name), here only as the g = 0 case of 3.1–3.4.

PerfectAndChordalGraphs and GraphConnectivityAndFlows both leave treewidth out, and nothing else is shared.

Downstream use: NoPatchRuleByDiagonalizationPartIII's iteration (9.1 at C = 1024, c = 100, Δ = 4, per its board target), 7 clauses:
- finite multigraph → Mathlib `Graph` and GraphConnectivityAndFlows Conventions 2;
- degrees → Tau Ceti `Graph.nonloopIncidenceCount`;
- labelled partition, connectivity and (c, k)-sparsity → 1.1;
- load and round → 8.1;
- existence → 8.1(a);
- one-round bounds → 8.2 and 8.3;
- minor-sparsity → `IsMinorSparse`.

A probe Lean statement of 8.3 against these carriers elaborates. It needed only `Mathlib.Combinatorics.Graph.Connected.EdgeCut` and a finite label type, both as the README says.

Downstream use: NoPatchRuleByDiagonalizationPartII's reading, 6 clauses:
- labelled (100, k)-sparsity → 1.1;
- the minor relation → LaplacianSpectraAndSpanningTrees §11.3 and `HasMinor`;
- rotation system, faces and components → 3.1 with `TauCeti.orbitCount` and Mathlib `ConnectedComponent`;
- edge bound → 3.2;
- closure under minors → 3.3 and PlanarMaps §1.8;
- conclusion → 3.4, stated in Lean.

Downstream use: headline 9.2, 6 clauses:
- constants c, a, Δ and b = `Nat.clog 2 (a*Δ)` → 9.2;
- degrees → `nonloopIncidenceCount`;
- connected parts → Tau Ceti `Graph.Connected` on `Graph.induce`;
- part sizes → `Set.ncard`;
- e(P) → links with differently labelled ends;
- minor-sparsity → `IsMinorSparse`.

It is stated in Lean as `exists_connected_partition`.

Source independence: 20 passages compared with 4 sources (JLS, AST, AKS, OAI26lib). They are the 15 sampled sections plus 5.2's route, 6.3's graph-partition definition, 7.3(a) and the docstrings of `exists_balanced_vertex_separator` and `exists_balanced_edge_separator`; a 7-word overlap scan was run as well. Nothing is shared beyond titles, formulas and forced one-line definitions (a separation, a haven, d(u)). Largest share: JLS, 11 of 27 source citations in 33 Locator paragraphs. Contents compared with JLS (§1 Introduction, §2 Preliminaries, §3 Proofs): independent. Only Layers 6–7 draw on JLS, and 7.3's needs on 6.1, 6.3 and 7.2 force that order.

Research link: Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990), and 10.2 its division corollary ([AST] Proposition 4.1). Layers 6–7 are the edge separator and line-graph theorems of Joret, Lochet and Seweryn (2023), which answer a question of Lasoń and Sulkowska. 2.2 is the Kostochka–Thomason bound as proved by Alon, Krivelevich and Sudakov (2023). This rests on the three texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for (c, k)-minor-sparsity and the merging-round partition theorem. OAI SeparatorSpec and SeparatorProgress carry them, at constants that 9.1's Check recovers. Field: graph theory. Refereed: AST, J. Amer. Math. Soc. 3(4) (1990); JLS, Electron. J. Combin. 30(4) (2023); AKS, J. Graph Theory 103(3) (2023); venues via Crossref and the article. No cited author is the pull request's author.

## Not verifiable

- [Diestel6Ch7] Proposition 7.2.1, statement p. 185 and proof pp. 185–186 (2.1): the citation is settled as waived and its text is not in the cache, so the page numbers are unchecked.
- The random-case counts of 8.2 and 8.3 (3,000 multigraphs, 1,273 cases) and PlanarMaps §1.8's 20,000 maps are reported computations that I did not rerun.
- NoPatchRuleByDiagonalizationPartIX's use of this roadmap: it has no package or pull request to read, only board targets that name it.

## Source issues

- **Misprint** in JLS at the proof of Theorem 1, p. 8: the source says the choice of a node u(x) whose bag contains the edges at x follows from Fact 5(iii); it should be Fact 5(i), which says that cliques lie in a bag; affects nothing.
- **Gap** in JLS at the proof of Theorem 2, pp. 7–8: the source applies Lemma 8, stated for a connected G with m edges, to C = G_j − x inside the possibly disconnected G; it should apply the lemma to the component G_j and note that p for m_j ≤ m edges is at most p; affects nothing.

## For the human reviewers

- SurfaceTopology Layer 10 (open, on the board's dropped-names list) owns planarity of multigraphs by rotation systems, the planar edge bound and minor-closure of planarity. This roadmap states these as the g = 0 case of 3.1–3.4 without naming it (README 3.1, comparison paragraph, line 312).
