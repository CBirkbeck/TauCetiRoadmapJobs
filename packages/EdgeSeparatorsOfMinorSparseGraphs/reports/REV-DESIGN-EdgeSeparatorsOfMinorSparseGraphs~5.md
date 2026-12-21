<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41167#issuecomment-7925258265 -->
Review (codex) of dd5f455

Verdict: accepted

**Source independence:** 20 passages compared with 4 sources (JLS, AST, AKS, OAI26lib), with no non-forced prose copying or reused tables found; largest share JLS, 11 of 27 source attributions in 34 Locator paragraphs. The comparisons include the source-backed sampled passages and additional passages in 4.2, 4.3, 5.2, 5.3, 6.1, 6.3 and 7.4. JLS's contents are Introduction, Preliminaries, The proofs; the roadmap's ten mathematical layers do not reproduce that arrangement. Dependencies 5.1→7.2→7.3, 6.1→6.3→7.3 and 6.2→7.4 force the overlapping order; merging and division are separate branches. Diestel's text remains waived and unread.

**Research link:** AST (1990) supplies excluded-minor vertex separators; Joret–Lochet–Seweryn (2023), Theorems 1–3 and Corollary 4, connects line-graph treewidth, product structure, edge separators and expansion. Layers 8–9 generalize OpenAI's formal merging/partition statements. This rests on the opened sources and the README's stated motivation.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph and permutation APIs supply the starting objects.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: all six previous findings and both small corrections are repaired. The restored statements agree with the filed specification, and the sampled sources, mathematical boundary cases and supplier interfaces support them. There are no new findings, small corrections or format notes. Both dependency checks pass; Lean elaboration is unavailable in this design lane.

## Verified sound

Read the 34 target sections in `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`, their statements in `design/plan.json`, and the five entries in `sources.toml`. The plan pins match `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The plan has ten layers and no supplier gaps. This is a new roadmap, not a second copy of one on main.

The review independently checked the repaired passages and all fifteen sampled targets. For unchanged targets, the round-4 adversarial rows with numerical values remain applicable; they are distinguished below from computations repeated this round. No acceptance claim here relies on an earlier bare assertion that a section was sound.

### Previous findings and their repairs

All locations in this table are in the design README unless otherwise indicated. The quoted words are the design's, not source passages.

| previous remark | status | repaired passage and verification |
|---|---|---|
| F01, division headline replaced | repaired | 10.2(d), line 1080: “at most (2 + 2√2)β·n/√r + 2γ·n/r edges” and “The same holds with sets of vertices”. The hypothesis is r ≥ 1. This is an explicit target, also in plan target 10.2; 10.3 instantiates it. The stronger coefficient 2 + √2 remains in (c), and the difference √2βn/√r is nonnegative. |
| F02, multigraph rotations lost | repaired | 3.1, line 277: “Define, for a finite loopless multigraph G”; the darts retain the pair (edge, end), and Γ is defined for each rotation. The items “Rotation genus 0” and “Simplification” retain both the componentwise Euler test and the minimum-genus comparison. The four rotations of the three-edge dipole have genus distribution {0:2, 1:2}, recomputed here. |
| F03, expansion tail omitted | repaired | 7.5(e), lines 854–859, states both inequalities and “For fixed t and Δ the right side tends to 0 as n tends to infinity.” Plan target 7.5 agrees. Degree sum gives m ≤ Δn/2; the last expression is a fixed nonnegative multiple of n^(−1/2) and n^(−1). |
| F04, strict density omitted | repaired | 2.2, consequence: “every finite simple graph with n ≥ 1 vertices and no K_t minor has fewer than ⌈20t√(ln t)⌉·n edges”. The common threshold is t₀ ≥ 3; plan target 2.2 agrees. The empty graph is explicitly excluded from the strict inequality. |
| F05, strong product omitted | repaired | 6.3, line 723, gives the partition/product equivalence; 7.3(b) explicitly gives the line graph as a subgraph of H ⊠ K_⌊p⌋. Plan targets 6.3 and 7.3 agree. LovaszThetaFunction §3.1 is the owner of the product, and is now cited. |
| F06, outline statuses upgraded | repaired | Conventions, “Routes”: “the statement is exact and the route is an outline of the proof in the source named”, for AKS and the JLS route. Their consequences retain complete routes. Plan status fields distinguish these cases rather than claiming the outlines complete. |
| C01, programme's end goals missing | repaired | Summary, line 3: “whose end goals are arithmetic and are stated there given named inputs”, followed by the filed divisor-class, rank, leading-coefficient and finiteness goals and the planned Part II/III/IX chain. This preserves the qualification and does not assert an arithmetic consequence of the separator theorem. |
| C02, exhausted flaps omitted | repaired | 4.2(c), line 499: “or all flaps have been used; in the second case all flaps lie on one side and none on the other”. For X = V on a vertex of weight 1, the separation is (X,X), with side weights 0 and 0. |

The repair patterns were checked in the rest of the design: simple-graph bounds remain about simple H (also explicit in plan 3.2); all multigraph genus instances pass through 3.1 and simplification; 7.4 retains the edgeless branch; 10.3 retains the size hypotheses r ≥ 1 needed to apply uniform admissible edge weights; the older bound of 9.2 remains a target beside the strengthened bound. The existing location of general map surgery in 3.5 remains the settled arrangement: it states the prerequisite locally and explains its mathematical home in PlanarMaps Layer 1.

### Seeded source sample

The four readable source keys were checked in the supplied legal cache. “Local derivation” below means that the design provides the argument, rather than attributing its generalization to a theorem with different hypotheses. No author-flagged unresolved locator was found beyond the settled Diestel citation.

| target | locator read | verification |
|---|---|---|
| 1.1 | OAI26lib, SeparatorSpec.lean, `Map.arcs`, `Map.Sparse`, lines 38–48 | Ordered pairs give twice the undirected count, so 200 becomes c=100. Empty labels do not contribute arcs. Real parameters and arbitrary finite multigraphs are local generalizations. |
| 1.2 | JLS §2, printed pp. 3–4, lines 170–175; LaplacianSpectraAndSpanningTrees §11.3 | Nonempty connected disjoint branch sets and adjacency are correct. A quotient is a minor; a general model yields a spanning subgraph of that quotient. |
| 1.4 | Local derivations; supplier §11.3; Mathlib Acyclic.lean:501 | The forest argument uses nonemptiness only for the strict edge bound, and treats the empty quotient separately. Complete graphs test the exact threshold n−1≤2c. |
| 2.2 | AKS Theorem 1, printed p. 1; Lemma 2, pp. 1–2; proof, pp. 2–3 | Thresholds d₀ and N₀ are needed. Constants 1/10, 3.1, six components and 65 connecting vertices agree. The strict consequence is a local inversion of the theorem, with n≥1. |
| 3.2 | Local derivation; PlanarMaps §1.1 | Face degrees sum to 2e. For simple graphs the exceptional degree-two face is a single-edge component. Removing isolated/single-edge components gives the displayed correction terms. |
| 3.3 | Local derivation; LaplacianSpectraAndSpanningTrees §11.3 | Elementary minor steps include deletion of edges and isolated vertices and edge contraction. Parallel edges after contraction are removed using 3.5, with isolated vertices treated by 3.1. |
| 3.5 | Local derivation; PlanarMaps §§1.1–1.2; Tau Ceti SwapFactors.lean | Left multiplication splits or merges faces; right multiplication merges endpoint rotations. First return removes exactly the cycles contained in the deleted pair. δ and the single-edge exception are necessary. |
| 4.1 | AST §1, lines 93–105; JLS proof of Theorem 1, printed p. 8 | Flaps, half-weight balance and the weighted tree node agree. Vertex deletion and edge deletion have distinct admissibility requirements, correctly retained. |
| 5.1 | AST Lemma 2.1 and proof, §2, lines 193–233 | r≥1, the factor (k−1)n/r, distance counting vertices, and the stacked-graph argument agree. The extension to k≥2, 0<r<1 is proved locally by Z=V. |
| 7.1 | AST Proposition 1.3; local 4.2(a) | The extra condition w(v)≤W/2 permits isolating separator vertices; degree multiplicity gives Δ times the vertex bound. |
| 7.5 | JLS Corollary 4 and proof, printed p. 3 | The boundary of a union of components lies in F and its size is at least n/3. The explicit floor formula, degree-only estimate and limit are local consequences, not quotations of the source's O-bound. |
| 8.2 | OAI26lib SeparatorProgress.lean, `Step.led`, `Step.load_le`, `Step.cross_le`, lines 109, 235, 312 | Source multiplier 1025 is C+1 at C=1024. The design counts undirected edges and proves the corresponding stronger cut inequality locally. |
| 8.3 | Same file, `Step.centers`, `Step.progress`, lines 268–329 | Source sparsity is fixed at 100 and its cuts count darts. The threshold sum and the general C²−C+2c coefficient are supplied by the displayed derivation. |
| 9.1 | Same file, `decay`, `iterates`, lines 363–435 | The source uses 4096b rounds and degree four. The design's arbitrary-round geometric sum, denominator C−2c and uniform quantification over k are explicit local generalizations. |
| 10.2 | AST Proposition 4.1, §4, lines 420–427; local 10.1 | AST states normalized weighted vertex division with an O-bound. The explicit constants, edge division and size forms are proved here; the source is correctly identified as a comparison. |

Also read JLS Theorems 1–3, Fact 5, Lemmas 7–8 and the relevant proofs; AST Theorem 1.5 and its haven proof. Mathematical existence arguments using minimality, a finite ordering or recursive separation do not specify an executable algorithm or a running-time target.

### Adversarial table

The rows cover every sampled target, headline and repaired mathematical passage. Counts of random tests reported by the author are not used as evidence. Rows marked “inherited” use the previous review's explicit computed values on unchanged statements; all other numerical rows were recomputed by direct arithmetic or finite enumeration this round.

| statement | instances tried | values on both sides | result | change |
|---|---|---|---|---|
| 1.1, quotient and labels | five parallel edges plus a loop; K₄ with six labels | quotient 1=(1/2)·2, versus multiplicity 5>1; K₄: 6>4 on occupied labels, although 6≤6 on all labels | multiplicity and empty-label conventions correct | none |
| 1.2, minor form | C₅ contracted to three branches; K₄ | quotient K₃ has 3=1·3 edges; five nonempty disjoint branches require 5>4 vertices | both directions consistent | none |
| 1.3, unions/apex (inherited) | two K₄; wheel on six vertices | 12≤8+4 but 12>8+2; wheel 10≤12 but 10>6 | constants add; vertex step holds | none |
| 1.4, complete/empty | K₁,K₅,K₆; empty forest | thresholds c≥0,2,2.5; K₆ has 15>2·6; empty family 0≤0 | no strict empty-graph overclaim | none |
| 2.1, density (inherited) | t=3; minimal contraction | tree n−1<n; e=dn and e−1−τ<d(n−1) give τ>d−1, hence τ≥d | induction threshold correct | none |
| 2.2, restored strict form | t=3,4,5,10,100,100000; n=0 | d=63,95,127,304,4292,6786141; d/(10√ln d)=3.0951,4.4518,5.7702,12.7142,148.4019,171101.2146; empty strict inequality 0<0 fails | conversion works; threshold still needed | none |
| 3.1, all rotations | K₄,K₅,K₃,₃ | genus distributions K₄ {0:2,1:14}; K₅ {1:462,2:4974,3:2340}; K₃,₃ {1:40,2:24}; totals 16,7776,64 | exact enumeration agrees | none |
| 3.1, repaired multigraph interface | three-edge dipole, all four rotations; K₂ | dipole (F,Γ)=(1,1) twice, (3,0) twice; K₂ (1,0) | per-rotation genus retained; minimum genus agrees | none |
| 3.1, parallel insertion | one edge plus a parallel edge | V=2, E:1→2, F:1→2, χ=2→2, Γ=0→0 | insertion creates exactly one digon face | none |
| 3.1, zero genus | isolated vertex; planar triangle beside toroidal dipole | χ=1−0+1=2=2c; disjoint χ=2+0=2<4=2c | isolated face and component count essential | none |
| 3.2, edge bounds | K₄,K₅,K₃,₃,K₂ | 6=3·4−6; 10>9; 9≤12 but 9>8; K₂ has 1>0 | simplicity and n≥3 restrictions appropriate | none |
| 3.3, contraction (inherited) | K₃,₃ edge contraction; C₅ | K₃,₃ minimum genus 1; contracted K₅ minus two disjoint edges has 2 planar rotations among 96, minimum 0; C₅ and K₃ minimum 0 | genus can fall, not increase | none |
| 3.4, excluded orders | g=0,1,2 | h=5,8,9; (h−3)(h−4)=2,20,30 > 0,12,24; K₇ at g=1 gives 21=3·7−6+6 | strict inequality correct | none |
| 3.5, surgery | single edge; planar triangle; toroidal dipole | deletion/contraction faces 1→0/0, 2→1/2, 1→2/1; genus 0→0/0, 0→0/0, 1→0/1 | δ and isolated-component corrections correct | none |
| 3.5, disconnected output | middle edge of P₄; single loop as excluded input | P₄: F 1→2, χ 2→4, c 1→2, γ=0; loop deletion gives F=0 versus inapplicable formula 1 | total genus and non-loop hypothesis necessary | none |
| 4.1, weights and centroid | edge weights (1,0); P₅ uniform | delete heavy vertex: flap 0≤1/2; delete light vertex: 1>1/2; centroid flaps 2≤2.5, adjacent choice 3>2.5 | notions distinguish the wrong choices | none |
| 4.2(c), repaired exhaustion | one vertex, X=V, weight 1 | no flaps; side weights 0,0≤2/3 | exhausted branch valid | none |
| 5.1, connecting set | two isolated vertices, A₁={u}, A₂={v}, r=1; P₃ ends, r=1 | distance ∞>1; Z=∅ gives 0≤2; P₃ needs 3>1 vertices, endpoint cut 1≤3 | infinity convention and alternative valid | none |
| 5.2–5.3 (inherited) | edgeless graph; h=1; K₃ uniform | no {u}-flap inside β(∅)={u}; no K₁ minor forces n=0, cut size 0; K₃ cut size 2≤4^(3/2)√3=13.8564 | haven/AST boundary cases valid | none |
| 6.1–6.2 (inherited) | K₁,P₃,K₄ | treewidth 0,1,3; bag bounds 1,2,4; K₄ least balanced vertex cut 2≤4 | conventions correct | none |
| 6.3, restored product equivalence | K₄,k=1,p=2; K₁,p=0.5; empty graph,p=−1 | K₂⊠K₂ has 4 vertices,6 edges; K₂□K₂ has 4 edges and no triangle; floor(0.5)=floor(−1)=0, so product empty; empty partition satisfies all part bounds | both implications and negative p covered | none |
| 7.1,7.4 | star K₁,₁₀₀ uniform; m=0 | removing 50/51 edges leaves centre size 51/50 against 50.5; minimum 51≤200; zero-edge admissible graph uses 0≤0 | radical placement and admissibility correct | none |
| 7.3, product corollary | star K₁,₃,t=3,Δ=m=3 | p=3; L(G)=K₃=K₁⊠K₃; host treewidth 0≤1; bag bound 6≥3 | restored theorem supported | none |
| 7.5, restored tail | K₄,t=5,Δ=3; fixed t=3,Δ=2 | i(K₄)=2≤27≤27; degree-only bound 12/n gives 3 at n=4 and 0.12 at n=100; P₁₀₀ has i=0.02 | degree bound and limit correct | none |
| 8.1–8.2 | P₃ singleton labels,Q=1,C=4/2 | loads 2,3,2 total 7=2·2+3; C=4: merged load 3≤7≤15, cut 0+2=2; C=2: cut 2+0=2 | empty labels have load 0 and cannot merge by 0<0 | none |
| 8.3 | same P₃,C=2,c=1,k=0,M=3 | x=y=x_c=2; Cx_c=4≤7; C²y=8≤11 | both progress inequalities valid | none |
| 9.1 | C=1,c=0; C=4,c=1; source constants | λ=0,7/8,1−824/2²⁰; last λ^4096=0.03995444<1/16; R=0 uses λ⁰=1 | denominator positive, no 0/0 | none |
| 9.2–9.3 | c=3,Δ=4,a=10; Δ=0; k=2g | b=6,R=144,K=13^144·41; Δ=0 gives R=0,K=1,0≤n+k/2; Kk/2=gK and weaker Kk=2gK | partition chosen before k; filed weaker bound retained | none |
| 10.1 (inherited) | uniform dyadic blocks,J=0,1,2,3,a=1 | counts 0,1,3,7≤2,4,8,16; square-root sums 0,1.4142,4.8284,12.4853≤3.4142,6.8284,13.6569,27.3137 | geometric constants correct | none |
| 10.2, weighted edge route | component weights (6,2,2), stopping threshold 6; W=0 | modified (4,2,2), total 8, max 4=8/2; heavy vertex becomes terminal of original weight 6; other pieces ≤4<5; W=0 deletes 0 | admissible reweighting and zero branch valid | none |
| 10.2(d),10.3 | β=4·5^(3/2),γ=0,r≥1; r≥n | coefficients 152.6882723≤215.9338255; r≥n deletes 0; split size s>r≥1 implies s≥2 and uniform weight 1≤s/2 | filed constant and both size forms restored | none |

### Suppliers and duplication

The object search covered the open-head roadmap index and main, and the pinned graph/permutation directories. Mathlib supplies graph containment, simple darts, paths, cycles, trees and finite graph counts; Tau Ceti supplies multigraph connectedness/deletion/union, expansion and permutation orbit arithmetic. The library's `BipartiteRibbonGraph` is a bipartite edge-rotation carrier, not the general fixed-point-free dart involution map used here. No pinned minor model, general `CombinatorialMap`, tree decomposition, minor-sparsity or headline separator theorem was found.

The following are the resolved external section citations, including every supplier citation of a changed section. README paths in this table are under `TauCetiRoadmap/<roadmap>/README.md`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | main:241 | yes | components, connectedness and isomorphisms |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | branch sets, subgraphs, transitivity |
| 1.3 | GraphConnectivityAndFlows §1.1 | main:241 | yes | compatible union |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | K₃ minor iff cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | minor models and extension |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | transitivity |
| 3.1 | PlanarMaps §1.1 | main:202 | yes | map carrier, faces and underlying multigraph |
| 3.1 | PlanarMaps §1.2 | main:262 | yes | χ≤2c, evenness, connected genus and planarity |
| 3.1 | GraphConnectivityAndFlows §1.1 | main:241 | yes | component count includes isolated vertices; isomorphisms |
| 3.1 comparison | SurfaceTopology Layer 10 | pull request 271, lines 1685,1733–1744 | yes, comparison only | isolated faces and χ=2c; excluded as a supplier |
| 3.2 | PlanarMaps §1.1 | main:202 | yes | sum of face degrees |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | minor steps |
| 3.5 | PlanarMaps §1.1 | main:202 | yes | map and cell counts |
| 3.5 | PlanarMaps §1.2 | main:262 | yes | Euler characteristic and connected components |
| 3.5 comparison | PlanarMaps §3.5 | main:1064 | yes, comparison only | root-edge deletion uses surviving rotation |
| 4.1 | GraphConnectivityAndFlows §1.1 | main:241 | yes | components and simplification |
| 4.1 | GraphConnectivityAndFlows §1.2 | main:342 | yes | edge cuts/deletion |
| 4.3 | ExpanderGraphs §1.1 | main:120 | yes | infimum over nonempty sets of size at most n/2 |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | injective homomorphism and transitivity |
| 6.3 | LovaszThetaFunction §3.1 | main:269 | yes | strong product; K₂⊠K₂=K₄ |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | main:976 | yes | induced-subgraph/minor closure |

All five suppliers are on main. The open LaplacianSpectraAndSpanningTrees revision retains §11.3; the main statement is sufficient. The overlap data reports no dropped supplier id, conflicting change to this roadmap, or dependency on numbering available only in a revision. The board-package index was read before making the ownership assessment.

Overlap check: read SurfaceTopology, LaplacianSpectraAndSpanningTrees, PerfectAndChordalGraphs, NowhereZeroFlowsAndCycleDoubleCovers, SpanningTreesAndShortestPaths, GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation and StrongPerfectGraphTheorem; minors belong to LaplacianSpectraAndSpanningTrees, multigraph connectivity and terminal cuts to GraphConnectivityAndFlows, finite map carriers to PlanarMaps, surface realization to SurfaceTopology, and strong products to LovaszThetaFunction. The loopless rotation interface is a specialization on PlanarMaps' carrier, with an explicit SurfaceTopology comparison; no surface-realization result is re-planned. Balanced separators, tree decompositions and the sparsity/merging results remain this roadmap's. Chordal minimal separators, nowhere-zero flows, shortest paths, random triangulations and Berge decompositions are different objects.

Dependency check output:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 250 edges, 0 problem(s)
```

Section check output:

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Pinned declarations and acceptance targets

The declarations newly used by the repair exist at the pins: `Graph.Inc`, Mathlib/Combinatorics/Graph/Basic.lean:191; `SimpleGraph.IsContained`, Mathlib/Combinatorics/SimpleGraph/Copy.lean:239; `SimpleGraph.sum_degrees_eq_twice_card_edges`, DegreeSum.lean:101; `Nat.floor_le`, Mathlib/Algebra/Order/Floor/Semiring.lean:47; `Real.tendsto_sqrt_atTop`, Mathlib/Analysis/Real/Sqrt.lean:139; `tendsto_inv_atTop_zero`, Mathlib/Topology/Algebra/Order/Field.lean:78; `tendsto_one_div_atTop_nhds_zero_nat`, Mathlib/Analysis/SpecificLimits/Basic.lean:57. The last three provide the two limiting terms in 7.5(e); floor requires the nonnegative radical expression.

Other decisive pinned definitions opened or located this round:

| file at pin | declaration and relevant content |
|---|---|
| Mathlib/Combinatorics/Graph/Simple.lean:101,120,133 | `Graph.toSimpleGraph` has adjacency `u ≠ v ∧ G.Adj u v`; `ofSimpleGraph` and `toSimpleGraphOfSimpleGraphIso` transport the carriers. Simplification does not preserve edge multiplicity. |
| Mathlib/Combinatorics/Graph/Basic.lean:455; Connected/EdgeCut.lean:35 | `Compatible.of_disjoint_edgeSet` and `Graph.edgeCut`; a cut has endpoints on opposite sides and excludes loops. |
| Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:56,501 | `IsTree` includes connectedness; the forest edge bound requires a nonempty vertex type. |
| Mathlib/Combinatorics/SimpleGraph/Metric.lean:54,86,115; LineGraph.lean:37 | Extended distance is ℕ∞, is ∞ when unreachable, and finite distance is witnessed by a walk; line-graph vertices are edges. |
| TauCeti/Combinatorics/Graph/Connectivity/Component.lean:98,464 | `Graph.Connected` excludes the empty graph; simplification preserves connectedness. |
| TauCeti/Combinatorics/Graph/Delete.lean:148; Connectivity/Walk/OfSimpleGraph.lean:462; Incidence/Basic.lean:81 | Deletion/simplification isomorphism, reachability comparison, and non-loop incidence count. |
| TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean:225,244 | Infimum over nonempty S with 2|S|≤n and its bound by any such S. |
| TauCeti/GroupTheory/Perm/SwapFactors.lean:306,332,371 | The two left-swap cycle counts and right-swap merge; splitting requires distinct darts, supplied by the edge involution. |
| TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean:112,137,169 | Evenness, χ≤2c, and connected genus. The library's truncated connected genus is not total genus of a disconnected map. |
| Mathlib/Probability/Moments/SubGaussian.lean:771,850; Independence/Basic.lean:893 | Independent subgaussian sum bound, bounded-variable hypothesis and product independence; finite uniform sampling meets measurability assumptions. |
| Mathlib/Analysis/Real/Sqrt.lean:505 | `Real.sum_sqrt_mul_sqrt_le` requires nonnegative summands, satisfied by the dyadic cardinality/mass sums. |

The headline list is sparse-minor bounds (1.2, 2.1, 3.4), AST and bounded-degree separators (5.3, 7.1), JLS (7.4), the partition theorem (9.2), and weighted/size division (10.2). Conventions explicitly plans those acceptance statements. Simple predicates on native finite graphs and permutations suffice for these signatures; the minor-model carrier is attributed to its supplier. This design contains no `Suggested.lean`, so there are no sorried theorems to probe for padding, no elaborated binders to compare, and no data admitted with `sorry` or option override. Elaborating is **not available (this lane does not elaborate; say so in the report)**. No passing Lean build is claimed.

Downstream use: excluded-minor edge separator (Summary and filed §6), 6 clauses: finite simple G → Conventions/native SimpleGraph; no K_t minor and t≥3 → 1.2 and supplier §11.3; degree/m counts → Conventions; admissible weight → 4.1/7.4; half-weight component conclusion → 4.1/7.4; explicit floor bound → 7.3–7.4.

Downstream use: partition independent of k (Summary, consumers and filed §8), 6 clauses: arbitrary finite multigraph → GraphConnectivityAndFlows Conventions 2; c,a≥1 and Δ → 9.2; explicit b,R,K → 9.2; connected parts → 8.2/9.1; size≤K → 9.1; one partition satisfying the cut estimate for every admissible k → 9.2, with rounds chosen in 8.1 before k.

Downstream use: division (Summary and filed §9), 6 clauses: induced-hereditary class → 10.2; β,γ≥0 → 10.2; connected members above r≥1 → 10.2(d); balanced vertex or edge separator premise → 4.1/10.2(d); components of size≤r → 10.2(d); filed constant and both types of deletion → 10.2(d), instantiated by 10.3.

### Fidelity to the filed text

Compared all nine numbered sections of the filed text, board issue 40679, as well as its Conventions, scope, motivation and citations. Earlier corrections recorded in the repair reports remain corrections; no false filed version is reinstated.

| filed section, board issue 40679 | design location | result |
|---|---|---|
| §1 | 1.1–1.4 | reworded; connected-family and labelled forms carry the partition criterion, minors, unions, apex and examples; real-parameter generalization is additional |
| §2 | 2.1–2.2 | reworded; both strict and non-strict consequences retained, with the AKS outline status |
| §3 | 3.1–3.5 | reworded; loopless rotations, Euler bounds, minor closure, sparsity and zero-genus comparison retained; surgery remains locally stated with its PlanarMaps ownership explanation |
| §4 | 4.1–4.3 | reworded; both conversions, grouping, star lower bound and expansion retained |
| §5 | 5.1–5.3 | reworded; connected vertex sets realize the tree branch sets; AST statements, constants and complete-route status retained |
| §6 | 6.1–6.3, 7.1–7.5 | reworded; partition/product forms, separator formula, genus instances, both expansion inequalities and limit retained; JLS route remains an outline |
| §7 | 8.1–8.3 | reworded; labelled extension specializes to occupied labels and carries all six assertions |
| §8 | 9.1–9.3 | reworded; exact K and uniformity retained, with n+Kk explicitly beside n+Kk/2; k=2g retains the filed n+2gK instance |
| §9 | 10.1–10.3 | reworded; 10.2(d) retains r≥1 and both edge/vertex forms with 2+2√2; stronger and weighted forms are additional |

Filed text: 9 sections compared; departures: none.

## Beyond the filed text

The design adds real-parameter/labelled formulations, detailed map and tree-decomposition interfaces, a direct simplification comparison for rotations, the converse product/partition comparison, weighted division, and the sharper 2+√2 and Kk/2 bounds. The stated local derivations and the computed cases above support these additions. Their stronger conclusions retain the filed forms as explicit consequences. No new supplier addition is claimed.

Source independence: 20 passages compared with 4 sources (JLS, AST, AKS, OAI26lib), with no non-forced prose copying or reused tables found; largest share JLS, 11 of 27 source attributions in 34 Locator paragraphs. The comparisons include the source-backed sampled passages and additional passages in 4.2, 4.3, 5.2, 5.3, 6.1, 6.3 and 7.4. JLS's contents are Introduction, Preliminaries, The proofs; the roadmap's ten mathematical layers do not reproduce that arrangement. Dependencies 5.1→7.2→7.3, 6.1→6.3→7.3 and 6.2→7.4 force the overlapping order; merging and division are separate branches. Diestel's text remains waived and unread.

Research link: AST (1990) supplies excluded-minor vertex separators; Joret–Lochet–Seweryn (2023), Theorems 1–3 and Corollary 4, connects line-graph treewidth, product structure, edge separators and expansion. Layers 8–9 generalize OpenAI's formal merging/partition statements. This rests on the opened sources and the README's stated motivation.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph and permutation APIs supply the starting objects.

## Not verifiable

- Diestel6Ch7, Proposition 7.2.1, is settled as waived by the review instructions. It was not requested again or compared for wording. The density induction was checked directly, including its AKS minimality step.
- AST's published journal version was not read; the designated author copy has no printed page numbers. Its locators were checked by theorem/section, and its journal venue is corroborated by JLS reference [1].
- The author's historical random-run totals have no reproducible seed here. The exact rotation enumeration above was repeated independently; the prior review's explicitly computed unchanged cases are identified as inherited.
- Lean elaboration, padding probes and `#check @name` are unavailable in this design lane; no `Suggested.lean` exists. Package-stage acceptance must test the actual file.
- No package metadata exists yet. This combinatorics roadmap should have `core = true` when packaged; no absent design-stage metadata is charged as a defect.
- The supplied design does not identify a human author for source-author identity comparison. The mathematical statements were checked independently of that attribution.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in JLS at Lemma 7, proof, printed p. 5: the source says a tree in the line graph yields a tree with exactly its vertex-edge set; it should be a connected edge set followed by a spanning tree; affects the proof.
- **Misprint** in JLS at Theorem 1, proof, printed p. 8: the source says Fact 5(iii) places a vertex's incident edges in one bag; it should be Fact 5(i); affects nothing.
- **Misprint** in AST at the introduction to Proposition 4.1, §4 (no printed page): the source says the separating algorithm is Theorem 1.5; it should be Theorem 1.4, while 1.5 is the haven theorem; affects nothing.

## For the human reviewers

- Diestel6Ch7 remains waived and unread; the wording of 2.1 was not compared with it. JLS, which has the largest locator share, was read and its arrangement checked.
- The supplied files do not identify the package's human author, so source-author identity comparison remains unavailable. OpenAI's development falls under scope decision 1; this design reproduces no external Lean code.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "dd5f455e6c445505fa88742bf6b5ecfd97473f03", "job": "REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
