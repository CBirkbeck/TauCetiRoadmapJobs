<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41973#issuecomment-7932414646 -->
Red team round 2 pass a (claude) of 130c510

Verdict: accepted

**Source independence:** 15 passages compared with 4 sources, none shared beyond short definitions the mathematics forces; largest share JLS, 22 of 55 source citations; contents compared with JLS (introduction, preliminaries, proofs): independent, only Layers 6 and 7 draw on it.

**Research link:** Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990); Layers 6–7 the edge separator and line-graph theorems of Joret, Lochet and Seweryn (2023), which answer a question of Lasoń and Sulkowska; 2.2 is the Kostochka–Thomason bound as proved by Alon, Krivelevich and Sudakov (2022). Rests on the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions") meets published mathematics for minor-sparsity, merging rounds and the partition theorem (OpenAI collection). Field: graph theory. Refereed: JLS, Electron. J. Combin. 30(4) (2023), on the article; AST, J. Amer. Math. Soc. 3 (1990), from JLS's references; AKS, J. Graph Theory 103 (2023), from a publication listing. No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The one finding of round 1 (raised by both passes) is repaired, its small corrections are applied, and no repair introduced an error. The full second pass found no P1 or P2. Accepted; two small corrections and two format notes, none blocking.

## The earlier findings at this head

| earlier remark | repaired passage | status, witness |
|---|---|---|
| 1a F01, 1b F01 (P2): Lemma 2 of [AKS] false for the graph with no vertex | 2.2: "Let H be a graph with at least one vertex and at most N vertices, in which every vertex has degree at least N/6" | repaired. On V(H) = ∅, s = 1, A₁ = ∅ the hypothesis now fails. The source's step \|V\| > δ(H) ≥ n/6 (AKS line 63) is available. The new route sentence (the remaining graph is connected, with degrees above d/3 = N/6 for N = 2d) is what AKS lines 111–115 and 131–135 state. The new Check "Lemma 2 needs a vertex" is true, s = 0 included. |
| 1a C01: "four steps" in 3.3 | "it suffices to treat three steps" | repaired; LaplacianSpectraAndSpanningTrees §11.3 lists three |
| 1a C02, 1b C01: 7.3 uses coveys | Needs of 7.3: "1.2, 5.2, 6.1, 6.3, 7.2"; Dependencies of Layer 7 likewise | repaired; 5.2 needs 1.2 and 5.1, no cycle |
| 1a C03: file of `Function.Involutive.toPerm` | "`Mathlib/Logic/Equiv/Basic.lean`: `Function.Involutive.toPerm`" | repaired; the definition is in that file at the pin |
| 1b C02: d ≤ t⁴ without argument; two filed Checks missing | 2.2: "For t ≥ 4, d ≤ 20t√(ln t) + 1 ≤ 21·t^(3/2) ≤ t⁴"; Checks *K_(t−1)* in 2.1 and *Growth for fixed t* in 7.4 | repaired; 21 ≤ 4^(5/2) = 32, 63 ≤ 81; both Checks recomputed and true |
| 1b C03: edge counts without finiteness | `E(G').Finite →` in `hsep` and `hE : E(G).Finite` in `division_weighted_edge` and `division_size_edge` | repaired; every edge of an induced subgraph is an edge of G, so the route still applies `hsep` |
| 1b C04: only the edge half of 10.2(c) is in Lean | Conventions and the module docstring: "10.2(a), (b) and the edge form of 10.2(c)" | repaired |
| 1a N02: "the collection", "port maps" unexplained | Conventions: "OAI26lib, called the collection below", "port maps, its multigraphs of degree at most 4" | repaired |
| 1b N02: strong product at the pin | contract line for `SimpleGraph.strongProd` and `SimpleGraph.eq_or_strongProd_adj_iff` | repaired; both are in the named file |
| 1a N01, 1b N01: Needs lines of 3.1 and 3.3 name PlanarMaps Layer 1, not §1.8 | unchanged | not applied, with a reason that holds: PlanarMaps on main has no 1.8 yet, so the exact citation resolves only once the addition is in place. Not raised again. |

## C01 — The needs line of 8.1 omits 1.1, where labelled partitions are defined

Section 8.1 fixes "a labelled partition p : V(G) → ι with parts P_i", and 8.2(b) speaks of p being connected. Both notions are defined in 1.1. The needs line of 8.1 (line 865) names only Mathlib and Tau Ceti declarations, 8.2 (line 890) names only 8.1, and the Dependencies paragraph of Layer 8 repeats this. A reader who follows those lines concludes that merging rounds can be built before Layer 1, whereas the introduction rightly says that Layers 8–9 use Layer 1. Adding 1.1 to the needs line of 8.1 and to "8.1 uses …" in the Dependencies suffices, and makes no cycle, since 1.1 rests on no section of this roadmap.

## C02 — 3.2 never says that H is a simple graph, and its bounds fail for multigraphs

3.2 states its bounds "for connected H" and "for every H and σ" (from line 339), after a section whose main object is a loopless multigraph G. That H is simple is carried only by the letter, through the Conventions and one item of 3.1. The reason given for the first face item, "because H has no loops", points a reader towards loopless multigraphs. For those the bounds are false: double each edge of a triangle and draw the pairs as digons. Then n = 3, e = 6 and there are 5 faces, so Γ = 0, but 6 > 3·3 − 6 = 3. Two vertices joined by seven parallel edges, with opposite orders at the two ends, have 7 faces and Γ = 0, and 7 > 3·2. No use is affected: 3.3, 3.4 and 7.5(c) apply 3.2 to simple graphs only. Opening the section with "Let H be a finite simple graph, σ a rotation system of H" fixes it.

## N01 — [AKS] has appeared in a journal

The References give only the arXiv version. Princeton's publication page lists the paper in the Journal of Graph Theory 103 (2023), no. 3, 599–602. The entry could name it beside the arXiv version, whose numbering is the one read and cited.

## N02 — The added PlanarMaps section could point to Tau Ceti's own edge contraction

`TauCeti/Combinatorics/RibbonGraph/Contraction.lean` contracts a non-loop edge of a rotation system. It replaces ρ by `swap x (α x) * ρ`, takes faces as the cycles of `α * ρ`, and keeps the two darts as fixed points (`TauCeti.isPretransitive_closure_swap_mul_swap_mul`, `TauCeti.SpanningTreeContraction`). The addition removes the darts by a first return, and also treats deletion, disconnected maps and end degrees, so it duplicates nothing. One sentence comparing the two would spare an implementer from rebuilding the connectedness step, and would warn of the opposite order of multiplication.

## Suggested.lean, declaration by declaration

The file has no `variable` block, so every binder is in the signature. The elaborated types supplied with the package were compared with the README.

| declaration | README | instances | values on each side | result |
|---|---|---|---|---|
| `HasMinor` | Conventions, 1.2 | W empty; an empty branch set | the empty family is a model; `Connected` refuses an empty set | the relation of LaplacianSpectraAndSpanningTrees §11.3 |
| `IsConnectedFamily` | 1.1 | A outside V(G) | refused by `A ⊆ V(G)` | agrees |
| `quotientGraph` | 1.1 | five parallel edges and a loop | one edge; no loop | agrees |
| `IsMinorSparse` | 1.1 | S = ∅; K₅ and 100 isolated vertices, (1, 0) | 0 ≤ c·k; 10 > 5 | agrees |
| `hasMinor_completeGraph_of_two_pow_mul_card_le` | 2.1 | t = 3, tree and cycle; t = 4, K₃ | n − 1 < n; n ≥ n; 3 < 6 | true |
| `isMinorSparse_of_not_hasMinor` | 2.1 | S = ∅; infinite G | 0 ≤ 0; the families are finite | true |
| `exists_hasMinor_completeGraph_of_density` | 2.2 | s = 0; s below the maximum | the empty model; K_s inside K_m | [AKS] Theorem 1 |
| `dartReversal`, `IsRotationSystem` | 3.1 | K_(1,3), σ = 1 | three darts at the centre in three cycles: refused | agrees |
| `twiceRotationGenus`, `HasRotationGenusLE` | 3.1 | K₂; two isolated vertices; K₅ | 2 − 2 + 1 − 1 = 0; 4 − 2 + 0 − 2 = 0; least value 2 | agrees |
| `isMinorSparse_of_hasRotationGenusLE` | 3.4 | h = 3, 4; g = 0, 1, 2 | (h − 3)(h − 4) = 0, no claim; 2 > 0, 20 > 12, 30 > 24 | true |
| `totalWeight`, `FlapsWeighAtMost`, `ComponentsWeighAtMost` | 4.1 | edge uv, w = (1, 0) | {u}: 0 ≤ 1/2; {v}: 1 > 1/2; no edge set works | agrees |
| `exists_balanced_vertex_separator` | 5.3(a) | h = 1; Kₙ with h = n + 1 | V(G) = ∅; ⌈n/2⌉ ≤ (n + 1)^(3/2)·√n | true |
| `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` | 7.1 | five parallel edges, h = 3 | 5 ≤ 36.74 | true |
| `exists_balanced_edge_separator` | 7.4 | m = 0; K_(1,100), t = 3 | F = ∅; 51 ≤ 200 | [JLS] Theorem 1 |
| `exists_connected_partition` | 9.2 | Δ = 0; aΔ = 1; c = 3, Δ = 4, a = 10 | K = 1; K = 2 and a·e ≤ n/2 + …; b = 6, R = 144 | true |
| `division_weighted_vertex` | 10.2(a) | W = 0; ε ≥ 1 | X = ∅ in both | true |
| `division_weighted_edge` | 10.2(b) | one heavy vertex, ε < 1; W = 0 | `hwε` fails; F = ∅ | true |
| `division_size_edge` | 10.2(c) | r < 1; r ≥ n | `hsep` fails on one vertex (1 > 1/2); F = ∅ | true |

## The adversarial pass

| statement | instances | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 labelled form | K₄ on four of six labels | T⁺: 6 > 4; \|T\|: 6 ≤ 6 | equivalent for c ≥ 0 | none |
| 1.2 minor form | 5-cycle; W = ∅ | 3 ≤ 3; 0 ≤ c·k | iff holds | none |
| 1.3 operations | two K₄; wheel | 12 > 10, 12 ≤ 12; (c+1)(s+k) − c(s−1+k) − (s−1) = c + k + 1 ≥ 0 | holds | none |
| 1.4 complete graphs | n = 1, 5, 6 | 0 ≤ 2c; 4 ≤ 4; 15 > 12 | iff holds | none |
| 2.1 step | d = 2^(t−2) | e − 1 − τ < d(n − 1) ≤ e − d, so τ ≥ d | closes | none |
| 2.1 Check K_(t−1) | t = 3, 4, 5 | edges 1, 3, 6 against 2, 6, 16 | true | none |
| 2.2 Lemma 2 | no vertex, s = 1; s = 0 | now excluded; B = ∅ works | true | none |
| 2.2 consequence | t = 3, 4, 5, 10, 100, 10⁵ | d = 63, 95, 127, 304, 4292, 6786141; ratio 3.095, 4.45, 5.77, 12.71, 148.4, 171101 | d ≤ t⁴, ratio ≥ t | none |
| 3.1 genus distributions | K₄; K₃,₃; K₅; three parallel edges; star | recomputed: 2, 14; 40, 24; 462, 4974, 2340; 2, 2; 2 | as tabulated | none |
| 3.1 adding a parallel edge | d′ after d, d″ before αd | φ(d′) = αd, φ(αd) = d′, the old face passes d″ | e and F rise by 1 | none |
| 3.2 | simple H; doubled triangle | e ≤ 3n − 6c + 6Γ + c₂ + 3c₁; 6 > 3 | true for simple H | C02 |
| 3.3 Check | K₃,₃ with an edge contracted | recomputed: 2, 58, 36 of 96 | as stated | none |
| 3.4 | g = 1, h = 7, 8 | 12 = 12; 20 > 12 | holds | none |
| 4.1 centroid | step into heavy flap A | the flap behind weighs W − w(A) < W/2 | walk stops | none |
| 4.2(c) | all flaps below W/3; one at least W/3 | both sides ≤ 2W/3 | holds | none |
| 4.3 | K_(1,3); K₄ | 1 ≤ 3/2; 2 ≤ 3 | holds | none |
| 5.1 | r < 1 with k ≥ 2; r not an integer | n ≤ (k−1)n/r; d ≥ ⌈r⌉ on the last copy | holds | none |
| 5.2 | adding T; replacing by Z | count +1 − 2 or less; \|X ∪ Z\| ≤ h√(hn) | minimality contradicted | none |
| 5.3 | h = 2, n ≥ 1 | 1 ≤ 2.83√n | holds | none |
| 6.1 | clique ∅ in (i), (iii); K₃ | the tree has a node; tw = 2 | holds | none |
| 6.3 | p < 0; h = 0 in gluing; X = ∅ | no vertex on both sides; disjoint union; excluded | holds | none |
| 7.2 | r < 1, k ≥ 2 | F = E(G), or a vertex in every A_i | holds | none |
| 7.3(a) | h = 1; new part; F not empty | T = one vertex; Δ\|T\| ≤ √((h−1)Δm) + Δ ≤ p for h ≤ t − 2; the parts E₁, …, E_h, F number at most t − 1 | induction closes | none |
| 7.4 Growth | t = 3; t = 4 | 2Δ ≤ 2√(Δn) for Δ ≤ n; 3⌊√(mΔ) + Δ⌋ | true | none |
| 7.5 | K₄; weight 1, 1, 1, 0; path on 100 | 44; 5 edges; 27 against 2; 0.12 ≥ 0.02 | true | none |
| 8.1–8.3 | path a–b–c; 4,000 random labelled partitions, own program | loads 2, 3, 2; (L), (c), (d), (e) and both inequalities of 8.3 hold in every case, k least | holds | C01 |
| 8.3 and the collection | C = 1024, c = 100 | 824/128 = 6.44 ≥ 2; 100/128 ≤ 1 | gives `Step.progress` | none |
| 9.1 | a = 1, Q = 2, b = 3 | λ^4096 = 0.039954; 0.12234 | as stated | none |
| 9.2 | C = 4c, Q = a; c = 200 | λ = 1 − 1/(8c); 0.3677644 < 1/2; a·e ≤ n/2 + (n + Kk)/2 | holds | none |
| 9.3 | genus g; K₆, t = 7 | K·2g/2 = gK; c = 16 against 5/2 | holds | none |
| 10.1 | dyadic blocks | 2^J − 1 ≤ 2^(J+1); (1 + √2)2^J ≤ (2 + √2)2^J | holds | none |
| 10.2(b) | v heavier than w(D)/2 | w′(v) = w′(D)/2; the other pieces < w(D)/2 | admissible | none |
| 10.3 | Δ = 4, h = 5 | 152.69; 215.93 | as stated | none |
| PlanarMaps §1.8 | all rotations of maps with at most 3 edges and 15,000 random ones with 4 to 6, own program | 77,174 non-loop edges: counts of vertices, edges, faces and components, and total genus, for deletion and contraction | every clause holds | N02 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | main | yes | components, `Graph.Connected`, `Graph.Iso` |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | `MinorModel`, `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans` |
| 1.3 | GraphConnectivityAndFlows §1.1 | main | yes | `Graph.Compatible.union` |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | K₃ is a minor iff there is a cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | as 1.2 and 1.4 |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | transitivity |
| 3.1 | PlanarMaps §§1.1 and 1.2 | main | yes | `facePerm` = σα, `multigraph`, `eulerChar`, `genus`, χ ≤ 2c |
| 3.1 | PlanarMaps Layer 1 (the added §1.8) | this package's addition | yes | total genus under deletion |
| 3.1 | GraphConnectivityAndFlows §1.1 | main | yes | `Graph.componentCount`, isolated vertices counted |
| 3.2 | PlanarMaps §1.1 | main | yes | face degrees sum to the number of darts |
| 3.3 | PlanarMaps Layer 1 (the added §1.8) | this package's addition | yes | deletion and contraction |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | three steps, finite vertex set |
| 4.1 | GraphConnectivityAndFlows §§1.1 and 1.2 | main | yes | components; boundaries under deletion of edges |
| 4.3 | ExpanderGraphs §1.1 | main | yes | infimum over nonempty S with 2\|S\| ≤ n |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | subgraphs are minors |
| 6.3 | LovaszThetaFunction §3.1 | main | yes | `strongProd`; K₂ ⊠ K₂ = K₄ is a Check there |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | as 5.3 |
| PlanarMaps §1.8 | its own 1.1 and 1.2 | main | yes | 1.7 is the last unit of that layer, so 1.8 is the next free id |

## Verified sound

- Counts: 22 declarations of `Suggested.lean` and 8 of the addition read; 33 numbered sections and the added unit read; 30 locators opened in [JLS], [AST] and [AKS]; every numerical Check recomputed, except the random runs named below; 18 supplier citations opened.
- Dependency check: `depcheck: 72 roadmaps, 261 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against a727fc08bfd8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Headlines: the density bound and its consequence (2.1), rotation genus (3.4), the vertex separator theorem (5.3(a)), the two edge separator theorems (7.1, 7.4), the partition theorem (9.2) and division (10.2(a), (b)) are all stated in Lean, with 2.2 and the edge form of 10.2(c) besides. None is missing, forced through a stand-in, or padding.
- Ownership: searches of main and the open roadmap pull requests for treewidth, tree decompositions, balanced separators, separator theorems, complete minors, rotation systems and first-return maps found no other owner except the one named to the human reviewers. The combinatorics and permutation folders of the pinned libraries have no graph minors, treewidth or first-return maps.
- Policy: no `lemma`, `set_option`, sorry'd data, pull-request number or gap. The pull request changes only the package's folder.
- [OAI26lib] SeparatorProgress.lean: `Step`, `Step.led`, `sum_load`, `Step.load_le`, `Step.centers`, `Step.cross_le`, `Step.progress`, `decay` and `iterates` exist; the constants of the last three are as the README describes them.
- Beyond the filed text: Layer 6, 10.1, 10.2(a)–(c), the strong-product form in 6.3, the multigraph form 7.1 and the sharper constant K·k/2 in 9.2. All were checked above.

Filed text: 9 sections compared; departures: none

Source independence: 15 passages compared with 4 sources, none shared beyond short definitions the mathematics forces; largest share JLS, 22 of 55 source citations; contents compared with JLS (introduction, preliminaries, proofs): independent, only Layers 6 and 7 draw on it.

Research link: Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990); Layers 6–7 the edge separator and line-graph theorems of Joret, Lochet and Seweryn (2023), which answer a question of Lasoń and Sulkowska; 2.2 is the Kostochka–Thomason bound as proved by Alon, Krivelevich and Sudakov (2022). Rests on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions") meets published mathematics for minor-sparsity, merging rounds and the partition theorem (OpenAI collection). Field: graph theory. Refereed: JLS, Electron. J. Combin. 30(4) (2023), on the article; AST, J. Amer. Math. Soc. 3 (1990), from JLS's references; AKS, J. Graph Theory 103 (2023), from a publication listing. No cited author is the pull request's author.

## Not verifiable

- [Diestel6Ch7] Proposition 7.2.1 and pages 185–186: the text is waived and was not opened. 2.1 has its own complete route.
- `Map.Sparse`, `Cut`, `Rule.step` and `SparseGenus` of the collection: their files were not available. The use of `Sparse` and `Cut` in SeparatorProgress.lean agrees with the README.
- The README's own random runs (8.2, 8.3 and PlanarMaps §1.8) were not repeated with its counts; independent runs of the same statements are in the table.
- No Lean was elaborated in this pass. The types compared were supplied with the package, and the 8 declarations of the addition were read as source.
- The journal versions of [AST] and [AKS] were not read.

## Source issues

- **Gap** in AKS at Lemma 2, pp. 1–2: the source says the lemma holds for every graph on at most n vertices of minimum degree at least n/6; it should assume a vertex, as its proof does; affects nothing.
- **Gap** in JLS at the proof of Lemma 8, p. 6: the source applies Lemma 7 with r = √((h−1)m/Δ) without checking r ≥ 1, while Δ is only an upper bound for the degrees; it should allow every r > 0 when h ≥ 2; affects the proof.
- **Misprint** in JLS at the proof of Theorem 1, p. 8: the source says Fact 5(iii) puts the edges at a vertex in one bag; it should be Fact 5(i); affects nothing.
- **Misprint** in AST at the sentence before Proposition 4.1, §4: the source says the separating algorithm is that of Theorem 1.5; it should be Theorem 1.4; affects nothing.

## For the human reviewers

- **Ownership.** The open roadmap SurfaceTopology defines rotation systems, their faces and planarity of multigraphs. Layer 3 here (3.1) states rotation genus on PlanarMaps' maps and compares genus 0 with planarity without naming that roadmap, which may not be cited as a supplier.
- **Licence.** `sources.toml` classes OAI26lib, fetched from a code repository's raw host, as `author-page`. The filed text reports an Apache 2.0 licence. No Lean declaration here shares a name with SeparatorProgress.lean.
- **Not tested.** [Diestel6Ch7] is cited under a waiver; its locator was not checked against the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "130c510e17d9801a48db0a6573fef7daa0198b7a", "job": "RT-EdgeSeparatorsOfMinorSparseGraphs~2a", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
