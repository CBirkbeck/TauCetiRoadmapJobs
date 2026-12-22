# Review of EdgeSeparatorsOfMinorSparseGraphs (pull request #7764 at 473b646)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding. The sampled source statements, the separator bounds, the merging inequalities and the Lean signatures agree with the roadmap; elaboration and the dependency and section checks pass. Two small corrections and one format note from the previous review remain. A maintainer still needs to settle the planar overlap with SurfaceTopology, whose name this roadmap is forbidden to cite.

## C01 — The consumer paragraph leaves the direct suppliers unclear

The closing sentence can make Part IX look like a direct consumer. In `TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md`, lines 1099–1101, “NoPatchRuleByDiagonalizationPartIX uses this roadmap through Part III” is followed by “All three take this roadmap as a supplier”. The filed motivation and the consumer description distinguish the indirect use. Replace the closing sentence with: “Parts II and III take this roadmap as a supplier; Part IX reaches it through Part III.” This earlier correction is not repaired.

## C02 — The description introduces a supplier list but does not give it

The paragraph beginning “Dependencies (the roadmaps the README cites by name and section” names none, although the README's exact supplier contracts name five. Add: “Suppliers on main: LaplacianSpectraAndSpanningTrees §11.3; GraphConnectivityAndFlows Conventions 2 and §§1.1–1.2; PlanarMaps §§1.1–1.2, with §1.8 added here; ExpanderGraphs §1.1; LovaszThetaFunction §3.1.” In the supplier-addition sentence, “new sections at the end of a layer” should be “a new section, §1.8, at the end of Layer 1”. This earlier correction is not repaired.

## N01 — The random-case Checks cannot be reproduced from the text

The “Random cases” paragraphs in README 8.2 and 8.3, lines 901 and 927, still report 3,000 graphs and 1,273 cases without specifying the samples. One explicit worked instance would make the check reproducible; the existing path calculation already supplies one. The earlier note remains.

## Verified sound

The previous review read this same head and contained no findings. Its C01, C02 and N01 remain as quoted above; there is no intervening change to assess as a repair.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 connected families and quotient | five parallel edges and a loop on two vertices | quotient: 1 edge; bound: (1/2)·2 = 1; loop contributes 0 | agrees | none |
| 1.1 subfamilies and empty labels | K₅ plus 100 isolates; K₄ with two empty labels | 10 > 5 on the K₅ subfamily; K₄: 6 > 4, although 6 ≤ 6 with empty labels included | agrees; subfamilies matter | none |
| 1.2 minor form, both directions | C₅ with three connected branch sets; K₄ versus K₅ | quotient K₃: 3 edges, 3 vertices; five disjoint nonempty branch sets require 5 > 4 vertices | agrees | none |
| 1.3 union and apex | K₄ at (1,2); two copies; wheel on six vertices | 6 = 4+2; 12 > 8+2 but 12 = 8+4; wheel: 10 ≤ 2·6 | agrees | none |
| 1.3 apex estimate | s surviving labels, c,k ≥ 0 | (c+1)(s+k) − c(s−1+k) − (s−1) = c+k+1 ≥ 1 | agrees | none |
| 1.4 examples | K₅, K₆, K₄ minus an edge | 10 = 2·5; 15 > 2·6; 5 > 1·4 | agrees | none |
| 2.1 Mader and excluded-minor consequence; Lean | tree, cycle, K₃ at t=4; empty carrier | n−1 < n; cycle n = n; 3 < 2·3; empty carrier excluded by Nonempty | agrees | none |
| 2.2 density threshold; Lean | t=3,4,5,10,100,100000 | d=63,95,127,304,4292,6786141; d/(10√ln d)=3.095,4.452,5.770,12.714,148.402,171101.215 ≥ t | agrees | none |
| 2.2 AKS auxiliary lemma | empty H; sufficiently large N and sampling size 3.1√ln N | empty H gives B∖A₁=∅; excluded; exponent 3.1 ln N/3 exceeds ln N | agrees | none |
| 3.1 rotation systems | all systems on K₄, K₃,₃, K₅ | genus distributions: (2,14); (0,40,24); (0,462,4974,2340); totals 16,64,7776 | agrees | none |
| 3.1 isolated vertices and rotation condition | two isolates; identity rotation on K₁,₃ | isolates: 2Γ=4−2+0−2=0; star identity: 2Γ=2−4+3−3=−2, excluded | agrees | none |
| 3.1 parallel edges and reversal convention | three parallel edges, same/opposite cyclic orders | same: F=1, Γ=1; opposite: F=3, Γ=0; simplification K₂ admits Γ=0 | agrees | none |
| 3.2 Euler edge bound | K₄, K₅, K₃,₃, K₂; seven parallel edges | 6=6; 10>9; 9≤12 but 9>8 triangle-free; K₂:1>0; parallel:7>6, excluded by simplicity | agrees | none |
| 3.3 minor surgery | contract one edge of K₃,₃; delete middle edge of P₄ | contraction: W₄, n=5,m=8,96 rotations,2 planar; deletion: c=1→2, genus 0→0 | agrees | none |
| 3.4 sparse minors from genus; Lean | g=0,1,2; boundary K₇ at g=1 | chosen h=5,8,9; products 2>0,20>12,30>24; K₇:12=12, not excluded | agrees | none |
| 4.1 weights, flaps and centroid | P₅ uniform; one edge with weights (1,0) | central deletion: largest flap 2≤2.5; heavy-end deletion:0≤0.5; light-end deletion:1>0.5 | agrees | none |
| 4.2 passages and balance conventions | same weighted edge; K₃ uniform | every edge deletion leaves weight 1>0.5; K₃ needs 2 deleted vertices for half-balance, versus 1 for two-thirds | agrees | none |
| 4.3 stars and isoperimetry | K₁,₃ and K₄, uniform weights | least edge cuts 2 and 4; i=1≤3·2/4=1.5; i=2≤3·4/4=3 | agrees | none |
| 5.1 connecting lemma | P₄ with opposite singleton sets, r=2; two isolates, r=1 | no connected meeting set of size≤2; Z of size1≤4/2=2; isolates:Z=∅,0≤2 | agrees | none |
| 5.2 havens and complete minors | K₁₆, h=2; edgeless nonempty graph at order1 | threshold √128=11.314; deleting≤11 leaves≥5 connected vertices; edgeless chosen singleton disappears when deleted | agrees | none |
| 5.3 separator theorem; Lean | h=1; one isolated heavy vertex, h=2; W=0 | no K₁ forces n=0; singleton separator 1≤2√2; W=0 gives 0≤0 with X=∅ | agrees | none |
| 6.1 tree decompositions | K₁,K₂,K₄; triangle with three two-vertex bags | widths 0,1,3; triangle's false width1 fails running intersection; actual width2 | agrees | none |
| 6.2 balanced bags | K₄ uniform; a tree decomposition with edge bags | K₄: separator 2≤bag size4; tree: centroid size1≤bag size2 | agrees | none |
| 6.3 graph-partitions and products | K₂⊠K₂; p<0; rooted empty/nonempty parts | strong product has6 edges, Cartesian product4; floor₊p=0 forces empty graph; nonempty part cannot have size≤0 | agrees | none |
| 7.1 multigraph edge separator; Lean | five parallel edges, h=3, Δ=5; infinite parallel class | minimum cut5≤5·3^(3/2)√2=36.742; infinite incidence ncard=0 is excluded by finite-edge hypothesis | agrees | none |
| 7.2 connecting lemma for edges | isolated common vertex; line graph of triangle | singleton U:0 edges≤r; three vertices of a line-graph tree correspond to3 cycle edges; spanning tree has2≤3 | agrees; source error below | none |
| 7.3 line-graph bounds | K₁,₃ at t=3,Δ=3; P₄ in Lemma8 | line graph K₃=K₁⊠K₃, bags3≤6; external h=2 model need not touch C twice:0 missing adjacency | agrees; source order corrected | none |
| 7.4 JLS headline; Lean | K₁,₁₀₀; m=0 | least cut51≤2·100=200; incorrectly putting Δ inside radical gives20<51; m=0 gives F=∅ | agrees | none |
| 7.5 planar and isoperimetric forms | K₄, weights uniform and (1,1,1,0); P₁₀₀ | least cuts4,5≤44; i(K₄)=2≤27; i(P₁₀₀)=0.02≤0.12 | agrees | none |
| 8.1 loads and rounds | singleton partition of a–b–c, Q=1 | loads2,3,2; C=4 merges since2<4; C=2 does not since2<2 is false; sum7=2·2+3 | agrees | none |
| 8.1 empty parts | one unused label | load0, boundary0; non-centre would require0<0; hence fixed | agrees | none |
| 8.2 merged partition | same path, C=4 | one connected part; merged load3≤5·3=15; cuts0+2=2; load3<7 | agrees | none |
| 8.3 progress | same path, c=1,k=0,M=3; C=2 and4 | C=2:4≤7 and8≤11; C=4:0≤7 and0≤31 | agrees | none |
| 8.3 collection constants | C=1024,c=100; darts versus edges | 824/2²⁰=0.000785828≥1/4096;100/2²⁰=0.000095367≤1/8192; cut darts=2·cut edges | agrees | none |
| 9.1 iteration | R=0; collection a=1,Q=2,b=3 | R=0:e≤e+nonnegative; λ^4096=0.0399544<1/16; final n,Kk coefficients0.122336,0.121359≤1 | agrees | none |
| 9.2 partition headline; Lean | c=3,a=10,Δ=4; Δ=0; c=200 | b=6,R=144,K=13^144·41; Δ=0 givesK=1,cut0; decay0.3677644<e⁻¹<1/2 | agrees | none |
| 9.3 instances | K₆; rotation genus0 and Δ=0 | K₆:15=2.5·6>2·6; excluded-K₇ constant16; edgeless genus0:cut0≤n, singleton size1 | agrees | none |
| 10.1 laminar count | eight uniform points, dyadic blocks of size≥2; zero mass | 7≤16; sum√sizes=12.4853≤27.3137; zero mass forces empty family,0≤0 | agrees | none |
| 10.2(a) weighted vertex division; Lean | W=0; one vertex of weight1, ε=1/2 | W=0 needs no deletion; singleton requires deletion1; β=1,γ=0 bound(2+√2)√2=4.828≥1 | agrees | none |
| 10.2(b) weighted edge division; Lean | component weights(3,1,0), W=4, ε=3/4 | modified weights(1,1,0), total2; balanced cut leaves original masses3≤3 and1<2 | agrees | none |
| 10.2(b) atom restriction | one vertex of weight1, ε=1/2 | component mass1>0.5 after every edge deletion; hypothesis excludes it | agrees | none |
| 10.2(c),(d) size division; Lean | r≥n; compare constants at β=n=r=1,γ=0 | no deletion:0≤bound; 2+√2=3.41421≤2+2√2=4.82843 | agrees | none |
| 10.3 instances | genus0, Δ=4 | β=44.72136; coefficient152.68827 versus weaker215.93383 | agrees | none |
| C01 consumer wording | stated direct and indirect uses | two direct plus one indirect; closing sentence says all three | clarification | C01 |
| C02 description | supplier contracts versus dependency paragraph | five named suppliers versus zero names in that paragraph | omission | C02 |
| N01 random Checks | printed sample counts versus reproducible path | claims3,000/1,273; path gives0+2=2 and progress0≤31; random counts not rerun | form only | N01 |

- Sources: all 15 seeded targets checked, including their derivations when the locator says “written here”; JLS Theorems 1–3, Corollary 4, Fact 5, Lemmas 6–8 and proofs; AST Theorems 1.1–1.2 and 1.5, Propositions 1.3 and 4.1, Lemma 2.1 and §3; AKS Theorem 1, Lemma 2 and proofs; OAI SeparatorSpec, SeparatorProgress, SeparatorDecision and DiskSpec at commit 25d68c0. Diestel's waived locator is excluded from certification.
- Pinned carriers and bounds opened: Mathlib `Graph.toSimpleGraph`/`ofSimpleGraph` (Combinatorics/Graph/Simple.lean:101,120), `IsAcyclic.ncard_edgeSet_add_one_le_card` (Combinatorics/SimpleGraph/Acyclic.lean:501); Tau Ceti `Graph.Connected` (Combinatorics/Graph/Connectivity/Component.lean:98), `componentCount` (:542), `nonloopIncidenceCount` (Combinatorics/Graph/Incidence/Basic.lean:81), `orbitCount` (GroupTheory/Perm/OrbitCount/Basic.lean:120), `isoperimetricConstant` and `strongProd`; Mathlib's three real inequalities and six probability inputs were also opened. Object searches found no native minor models, havens or tree decompositions supplying these targets.
- Lean: all 22 declarations were checked with `#check @name`; no binder was lost. Direct elaboration passed with exactly 11 `sorry` warnings. None of the 11 admitted theorems closed under the one-tactic `simp`, `rfl` or `infer_instance` probes; the opened library near-matches do not supply a one-lemma proof. Two downstream specializations elaborate without extra hypotheses.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; dependency and section checks rerun below. No failed check was set aside. The outside-folder diff is empty after excluding this roadmap and PlanarMaps.
- Supplier audit: five roadmap suppliers, all on main except PlanarMaps §1.8 added in this pull request; every section citation resolved below. All needs and proof-route inputs were read. No upward edge, cycle or new supplier gap found.
- Filed text: 9 sections compared from board issue 40679; departures: none requiring a new finding. The previously settled omission of the forbidden SurfaceTopology citation remains, with its mathematics carried in 3.1; the reason for that settlement still applies. The PlanarMaps addition is §1.8 under the append rule, rather than an edit inside filed §1.2.
- Repository record: this is a new roadmap, not a revision or second copy; no existing layer is removed. No changed fingerprint unit requires classification. `metadata.toml` has `topic = "math.CO"` and `core = true`.
- Venues: [AST, J. Amer. Math. Soc. 3(4) (1990), 801–808](https://doi.org/10.1090/S0894-0347-1990-1065053-0); JLS, Electron. J. Combin. 30(4) (2023), P4.12, printed in the article; [AKS, J. Graph Theory 103(3) (2023), 599–602](https://onlinelibrary.wiley.com/doi/10.1002/jgt.22937); [Diestel, Graph Theory, sixth edition, Springer, 2025](https://link.springer.com/book/10.1007/978-3-662-70107-2). AST and AKS venue metadata were independently checked; source theorem numbering follows the versions actually cited.

Dependency-check output:

```text
depcheck: 73 roadmaps, 261 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against fede61a495ef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GraphConnectivityAndFlows Conventions 2 | main | yes | native multigraphs, actual vertex/edge sets, simplification |
| 1.1 | GraphConnectivityAndFlows §1.1 | main | yes | connected components and isomorphisms |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | branch-set minor models |
| 1.3 | GraphConnectivityAndFlows §1.1 | main | yes | compatible union, with disjoint vertex sets |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | minor transitivity and the cycle criterion |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | models, injections, transitivity, K₃ criterion |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | transitivity |
| 3.1 | PlanarMaps §1.1 | main | yes | dart permutations, faces and map multigraph |
| 3.1 | PlanarMaps §1.2 | main | yes | Euler characteristic, parity and genus |
| 3.1 | PlanarMaps §1.8 | this pull request | yes | total genus and parallel-edge deletion |
| 3.1 | GraphConnectivityAndFlows §1.1 | main | yes | component count includes isolated vertices |
| 3.2 | PlanarMaps §1.1 | main | yes | face degrees sum to dart count |
| 3.3 | PlanarMaps §1.8 | this pull request | yes | deletion does not increase genus; non-loop contraction preserves it |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | finite minors by deletion and contraction |
| 4.1 | GraphConnectivityAndFlows §1.1 | main | yes | components and simplification |
| 4.1 | GraphConnectivityAndFlows §1.2 | main | yes | edge cuts and edge deletion |
| 4.3 | ExpanderGraphs §1.1 | main | yes | unnormalized isoperimetric constant |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | subgraph and minor transport |
| 6.3 | LovaszThetaFunction §3.1 | main | yes | strong product, including equal-coordinate adjacency |
| 7.5 | ExpanderGraphs §1.1, through 4.3 | main | yes | admissible-set bound for isoperimetry |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | induced-subgraph closure of excluded-minor classes |

Overlap check: read SurfaceTopology (#271), LaplacianSpectraAndSpanningTrees and SpanningTreesAndShortestPaths (#5447), PerfectAndChordalGraphs (#7215), NowhereZeroFlowsAndCycleDoubleCovers (#3515), GraphConnectivityAndFlows, StrongPerfectGraphTheorem and UniformInfinitePlanarTriangulation. Minor models belong to LaplacianSpectraAndSpanningTrees §11.3; components and unions to GraphConnectivityAndFlows §1.1; both are cited. SurfaceTopology Layer 10 overlaps the genus-zero specialization, the settled matter for humans below. The other closest scopes share no owned target. Additional local hits in Foams §2.4 and KhovanovHomology §5.5 concern prescribed web/diagram rotations and their adapters, not this general graph carrier or separator bounds. The pin supplies the underlying permutation theory. Tree decompositions and treewidth are explicitly excluded by GraphConnectivityAndFlows and PerfectAndChordalGraphs, so their ownership here is not duplicated.

Headline coverage: Mader's density bound and sparse-minor consequence (2.1), AKS density (2.2), genus sparsity and exclusion (3.4), AST vertex separators (5.3), multigraph edge separators (7.1), JLS edge separators (7.4), connected partitions (9.2), and weighted vertex/edge and edge-size division (10.2) are all represented by the 11 Lean theorems. Their simple definitions use native carriers. No missing carrier or substitute headline was found.

Downstream use: Part II's sparsity/genus comparison, six clauses: port-map multigraph → the consumer's adapter; ordered adjacent label pairs → 1.1, with two ordered pairs per quotient edge; minor relation → LaplacianSpectraAndSpanningTrees §11.3; rotation and isolated faces → 3.1; minor surgery → 3.3 and PlanarMaps §1.8; (3,2g)-sparsity → 3.4 and `isMinorSparse_of_hasRotationGenusLE`. The consumer's available design §§4.3–4.4 uses precisely these clauses. The g=0 specialization elaborates.

Downstream use: Part III's merging/iteration interface, seven clauses: finite multigraph and degrees → GraphConnectivityAndFlows Conventions 2 and `Graph.nonloopIncidenceCount`; empty labelled parts → 1.1; loads and idempotent rounds → 8.1; existence → 8.1(a); connectivity and size → 8.2; progress → 8.3; iteration and the dart normalization → 9.1. At C=1024,c=100,Δ=4 these recover OAI `Step.progress` and `iterates`, including Q=0 and larger K. The roadmap's consumer paragraph and the filed motivation identify this use; a completed Part III package was unavailable.

Downstream use: partition theorem 9.2, six clauses: c,a,Δ and uniform K → 9.2; degree bound → `nonloopIncidenceCount`; connected parts → `Graph.Connected` on induced fibres; size → `Set.ncard`; crossing edges → `Graph.IsLink` with unequal labels; one partition working for all k → the existential outside the universal k in `exists_connected_partition`. A specialization at c=100,a=1,Δ=4 elaborates with the stated finiteness assumptions and only numeral-cast rewrites. K remains symbolic; computing its enormous numeral is unnecessary.

Filed correspondence: board issue 40679 §§1–9 map respectively to README 1.1–1.4; 2.1–2.2; 3.1–3.4 with PlanarMaps §1.8; 4.1–4.3; 5.1–5.3; 7.1–7.5; 8.1–8.3; 9.1–9.3; and 10.2(d) with 10.3. The filed constants and quantifier order remain, including the weaker division constant beside the strengthened form and the collection's dart-count specialization. T2 remains an outlined source proof at 2.2 and 7.4; the other routes retain their complete status. The settled citation exception is recorded above, not silently treated as literal fidelity.

Beyond the filed text: real-bodied acceptance definitions; the general carrier and labelled-empty-part comparisons; AKS's auxiliary lemma stated separately; tree decompositions and line-graph partitions in Layer 6; the explicit laminar count; the stronger constant and weighted division forms; additional negative controls and worked examples. These support the filed targets and preserve their forms.

Source independence: 25 passages compared with four sources (AST, JLS, AKS and OAI26lib), including definitions, proof routes and the two separator docstrings; no copied expression found beyond standard mathematical wording and formulas. Largest share: JLS, 11 of the 27 source mentions in 33 Locator paragraphs. Its contents are §1 Introduction, §2 Preliminaries and §3 Proofs, not a layer-by-layer template for these ten layers. The 6.1/6.3/7.2 inputs to 7.3, and 7.3 into 7.4, force the relevant dependency order. Diestel's waived chapter was not compared.

Research link: AST (1990) supplies excluded-minor separators and its Proposition 4.1 gives recursive division; JLS (2023) proves bounded-degree edge separators and line-graph treewidth bounds; AKS (2023) gives the Kostochka–Thomason density scale. These links are explicit in the source texts. The lowest rung uses pinned multigraphs, connectivity and permutations.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by”, covers OAI26lib's unrefereed sparsity and partition statements. The field is graph theory; AST, JLS, AKS and Diestel supply the refereed theory and research uses, with venues verified above. No cited author or repository owner matches CBirkbeck. Native graph and permutation APIs provide the starting point.

## Not verifiable

- Diestel6Ch7 Proposition 7.2.1, statement p. 185 and proof pp. 185–186: text unavailable and citation expressly waived; theorem and page locators were not certified. The roadmap's written inductive argument was checked separately.
- The random counts in 8.2–8.3, and PlanarMaps §1.8's reported random-map counts, were not reproduced. The displayed small examples and rotation-system distributions were recomputed.
- A completed package for NoPatchRuleByDiagonalizationPartIII or PartIX was unavailable. Part II's design and this roadmap's filed consumer specification were read; no claim is made to have checked absent consumer implementations.
- The global open-roadmap grep failed on an unavailable reference. Local main, completed and package searches, 56 of the 58 supplied open-head directories, and the eight closest scopes were checked. The two unavailable directories were GlobalNumberFields and OneParameterSemigroups.

## Source issues

- **Error** in JLS at Lemma 7, proof, p. 5: the source says a tree in L(G) corresponds to a tree of G with exactly the same edge set; it should take a spanning tree of the connected edge subgraph; a three-vertex path in L(K₃) corresponds to a cycle; affects the proof.
- **Error** in JLS at Lemma 8, proof, p. 6: the source says connected C extends the external K_h model before checking that every A_i is nonempty; it should handle empty A_i first, then extend the model and conclude h≤t−2; affects the proof.
- **Gap** in JLS at the proof of Theorem 2, pp. 7–8: the source applies connected-graph Lemma 8 componentwise with the original graph's edge-count parameter; it should explicitly apply it to G_j and enlarge its bound using m_j≤m; affects the proof.
- **Misprint** in JLS at the proof of Theorem 1, p. 8: the source says the clique of edges incident to x lies in a bag by Fact 5(iii); it should cite Fact 5(i); affects nothing.
- **Misprint** in AKS at Lemma 2 and its proof, p. 2 of arXiv:2202.08530v2: the source calls the induced graph on B G[B], although the ambient graph is H; it should read H[B]; affects nothing.

## For the human reviewers

- SurfaceTopology (#271), `TauCetiRoadmap/SurfaceTopology/README.md`, Layer 10, lines 1686 and 1752–1782, overlaps the genus-zero specialization. Its citation is forbidden; the earlier settlement keeps the comparison mathematics at this README's line 312. Decide the ownership/citation treatment.
