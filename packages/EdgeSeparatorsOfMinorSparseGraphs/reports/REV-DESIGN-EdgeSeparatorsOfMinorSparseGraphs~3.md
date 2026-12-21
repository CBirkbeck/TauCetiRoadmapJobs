<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41167#issuecomment-7912058215 -->
Review (claude) of 8371bbd

Verdict: needs_changes

**Source independence:** 18 passages compared with 4 sources (JLS, AST, AKS, OAI26lib), none shared; largest share JLS, 11 of 27 locators; contents compared with JLS: independent. The text of Diestel6Ch7 could not be read.

**Research link:** AST (1990) gives the excluded-minor vertex separator of Layer 5; Joret–Lochet–Seweryn (2023), Theorems 1–3, give the edge separator of Layer 7 through the treewidth of line graphs; Layers 8–9 generalise the merging estimates of OpenAI's tensor-diagonal formal library. Rests on the sources read and on the README's Downstream consumers.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI merging/partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph and permutation APIs supply its lowest layer.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "the reading of the formula" in 7.4 says that every balanced edge separator of K_(1,100) has 51 edges, but larger ones exist

   The Check is there to pin where Δ sits in the bound of 7.4, and it does so by comparing the bound with the size of balanced edge separators of a star. As written (in 7.4, **Checks**, second bullet, README line 821) it asserts an exact size for all of them: "every balanced edge separator has ⌈101/2⌉ = 51 edges (4.3)". That is false. The set of all 100 edges is a balanced edge separator (every component is one vertex of weight 1 ≤ 101/2), and it has 100 edges. What 4.3 proves, and what the argument needs, is the lower bound: deleting j edges leaves the centre in a component of 101 − j vertices, and 101 − j ≤ 50.5 forces j ≥ 51.

   The smallest change is one word: "every balanced edge separator has at least ⌈101/2⌉ = 51 edges (4.3)". Tested on the instance that refutes the original: all 100 edges, 100 ≥ 51; a set of 51 edges, centre component 50 ≤ 50.5, balanced; a set of 50 edges, centre component 51 > 50.5, not balanced. The comparison the Check draws is unaffected: the true bound 200 covers 51, and the misreading 20 does not. The same sentence is worded correctly elsewhere ("least" in 4.3 and in the Check of 7.1, "at least" in the Checks of 5.3 and 6.2, "needs 51 edges" in the plan's test of 7.4), so this is the only occurrence.

**Summary.** The design needs one change: a Check of 7.4 says that every balanced edge separator of the star K_(1,100) has 51 edges, which is false as written (the intended statement is "at least 51"). The three findings of the previous round are repaired, and the new section 3.5 on deleting and contracting an edge of a combinatorial map passed an independent exhaustive check. There is one finding (P2), five small corrections and four format notes.

## C01 — Section 3.5 is a statement about every combinatorial map and is held here only because the design stage could not add it to PlanarMaps

Section 3.5 (total genus; deletion and contraction of a non-loop edge of a map) says of itself, in its opening sentence and again in Scope and ownership, that it belongs with PlanarMaps Layer 1. PlanarMaps is on main, ends its Layer 1 at §1.7 (also at the head of its open revision, #7229), and states no such surgery; no other roadmap on main or open does either (searched by object: first-return rotations, deletion and contraction of a map edge, total genus). So nothing is duplicated and nothing is unowned, and the previous finding is settled. But a reader of PlanarMaps will not find a general fact about maps in a roadmap on separators. The package stage can write supplier additions: it would move 3.5 unchanged to the end of PlanarMaps Layer 1 as its next unit and cite it from 3.1 and 3.3. If it stays here, nothing else needs to change.

## C02 — The route of 7.4 goes through 7.3, which assumes Δ, m ≥ 1, while 7.4 is stated for every m and Δ

7.4 allows m = 0 (and Δ = 0), and 7.5(c), 7.5(e) and 10.3 use it there (an edgeless induced subgraph is a member of the class). The statement is true in that case: the graph has no edge, F = ∅, and the components are single vertices of weight at most W/2. One sentence in the route of 7.4 saying so closes the case; alternatively 7.3 can note that an edgeless line graph has the empty partition.

## C03 — The Check "comparison with 2.1" in 2.2 gives the wrong reason for the restriction t ≥ t₀

The Check (README line 250) says the exponential bound is better for small t, "which is why this section is stated for t ≥ t₀ only". The restriction comes from [AKS] Theorem 1, which holds only for d ≥ d₀ (AKS line 18: d a sufficiently large integer); the route of 2.2 itself says "Take t₀ with ⌈20t₀√(ln t₀)⌉ ≥ d₀". The numbers in the Check are right (128 against 304 at t = 10). Replace the last clause by the true reason, or drop it.

## C04 — The manifest's `cited_for` lists and one locator no longer match the README

In `packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml`, the entry OAI26lib is recorded as cited for 1.3, 1.4, 3.1–3.4 and 9.3, and its locator names `DiskRouting.lean` (`length_bound`, `SparseGenus.assemblyStep`) and `Disk.lean` (`Limited`); the README cites the library only in 1.1, 8.1–8.3, 9.1 and 9.2 (and `DiskSpec.lean` in the scope comparison), and none of those three declarations. The entry AST is recorded as cited for 10.1 and 10.3, whose locators say "written here". Conversely 9.1 cites `decay` of `SeparatorProgress.lean`, which the manifest's locator does not list (it is a private theorem there, OAI26lib line 363). Bring the lists into line with the README.

## C05 — The three downstream consumers are roadmaps a reader cannot find

Downstream consumers names NoPatchRuleByDiagonalizationPartII, PartIII and PartIX and says what each takes from which sections. None of them is on main, in the merge order, among the open roadmap pull requests, or among the board's listed packages. Say that they are planned roadmaps, so that a reader does not look for them; the description of what each will use can stay.

## N01 — The page numbers given for [AST] are positions in the file, not printed numbers

The author's copy prints a "0" on its first sheet and no number on the others, so "(p. 2)", "(p. 3)", "(pp. 3–4)", "(p. 5)" count sheets. The theorem and section numbers already identify every passage (Theorem 1.2, Proposition 1.3, Theorem 1.5, Lemma 2.1, §3, Proposition 4.1); the pages can be dropped or called sheets.

## N02 — The K_t-models of [JLS] §2 begin on printed page 3

1.2 cites them at "(p. 4)"; the definition starts at the foot of p. 3 and ends on p. 4. "(pp. 3–4)".

## N03 — Section 3.5 stands after the two sections that need it

3.1 and 3.3 list 3.5 in their *Needs:* lines and it needs neither, so there is no cycle. If it stays in this roadmap (C01), an opening sentence in Layer 3 saying that 3.5 is read first would help; the guide under "How to read the build" does not mention it.

## N04 — Three letters carry two meanings each

h is a natural number in Conventions and the isoperimetric constant in 4.3 and 7.5(e), where 7.5 also sets h = 5 + ⌊√(12g)⌋; c is a real constant and c(H), c(M) a number of components; M is a load bound in 8.3 and a map in 3.5. A different letter for the isoperimetric constant in 7.5(e) would remove the one place where both meanings meet in a formula.

## Questions for the author

- Layer 3 and 10.1–10.2 are "written here" with no source. The Euler edge bound for embedded graphs and recursive division by separators are textbook material; would a textbook locator be worth adding beside the derivations? I did not open one, so I name none.

## Verified sound

**Previous findings.** Quotations are from the design as it now stands.

| previous finding | status | repaired passage and what I checked |
|---|---|---|
| F01, PlanarMaps §1.8 cited but absent | repaired, applied differently | "### 3.5 Total genus; deleting and contracting an edge of a map … This section belongs with PlanarMaps Layer 1 (combinatorial maps)." 3.1 and 3.3 now need "3.5"; the plan has target 3.5 and `"gaps": []`; no "1.8" and no gap wording remains in either file. The section check reports no unresolved citation. Where the section should live is C01. |
| F02, treewidth of the one-vertex path in the plan | repaired | plan target 6.1, test "small graphs": "tw(K1) = 0, tw(K2) = 1, paths on at least two vertices have treewidth 1". P₁: width 0; P₂: 1; P₅: 1. |
| F03, forest bound on the empty quotient | repaired | 1.4: "A nonempty acyclic quotient has fewer edges than vertices (… which assumes a nonempty vertex type). For the empty family S = ∅ the required inequality is 0 ≤ 0." S = ∅: 0 ≤ 1·0; one member: 0 < 1; two joined members: 1 < 2. The pinned lemma has `[Finite V] [Nonempty V]`. |

**Passages the repair changed or added.** I checked 3.5 by my own enumeration, independent of the author's. For every permutation σ of 2m darts with α = (0 1)(2 3)…, m ≤ 3 (disconnected maps, loops and multiple edges included), and every non-loop edge: the face permutation of M ∖ e is the first return of τσα and that of M / e the first return of σα; the face, vertex and edge counts; the component counts by δ; γ(M ∖ e) ≤ γ(M) ≤ γ(M ∖ e) + 1 with equality on different faces and whenever δ ≥ 1; γ(M / e) = γ(M); a deletion that raises c has both darts in one face. All 1,105 non-loop cases pass for deletion and for contraction (72 of them lower γ). On 20,000 random maps with at most six edges, all 34,788 non-loop cases pass (5,105 lower γ). The composition convention is PlanarMaps': φ(d) = σ(α d), read off its figure-eight Check (σ = (0 1 2 3), φ = (0 2)).

**Seeded sample.** All fifteen targets.

| target | text read at the locator | result |
|---|---|---|
| 4.3 | JLS introduction, printed p. 1 (line 54); Corollary 4 and proof, printed p. 3 (lines 136–152) | star value ⌈n/2⌉ and the choice n/3 ≤ \|S\| ≤ n/2 agree; the explicit constant 3 is the README's |
| 5.1 | AST Lemma 2.1 and proof (lines 193–233) | k − 1 stacked copies, d counts vertices, ∞ when unreachable, t = ⌈r⌉ layers; README adds k = 1 and r < 1 |
| 5.3 | AST Theorem 1.2, Proposition 1.3, haven reduction (lines 71–76, 101–105, 141–150) | h ≥ 1, weights ≥ 0, bound h^(3/2)n^(1/2), balance 1/2 for flaps and 2/3 for separations: as stated |
| 6.1 | JLS §2, printed p. 4 (lines 176–193) | definition and Fact 5(i)–(iv) agree; README's third condition (connected node set) is equivalent to the path form |
| 6.2 | JLS proof of Theorem 1, printed p. 8 (lines 372–389) | same node choice, through u(x); README's version for any anchor map is its own |
| 6.3 | JLS §2, printed p. 4 (lines 196–204) | nonempty parts, extra edges allowed, (k, p), rooted at a clique: agree |
| 7.1 | AST Proposition 1.3 with 4.2(a) | written here; not attributed to AST |
| 7.4 | JLS Theorem 1, printed p. 2 (lines 83–93); proof p. 8 | t ≥ 3, weights in [0, 1/2] of total 1, floor around √((t−3)mΔ) + Δ: agree after scaling |
| 7.5 | JLS Corollary 4, printed p. 3 | (e) is the explicit form; (a)–(d) written here |
| 8.3 | OAI26lib `Step.centers`, `Step.progress` (lines 268–271, 324–329) | fixed 1024 and 200 on ordered pairs, i.e. c = 100; README's general form is its own |
| 9.1 | OAI26lib `decay`, `iterates` (lines 363–365, 393–398) | 4096·b rounds, load bound 1025^t(4Q + 1): the case C = 1024, Δ = 4 |
| 9.2 | OAI26lib `iterates` (lines 393–435), which concludes `Cut` | degree 4 (line 430) and fixed constants; README's constants are general |
| 10.1 | written here | derivation checked below |
| 10.2 | AST Proposition 4.1 (lines 420–427) | weighted vertex form, 0 < ε ≤ 1, O-bound, no proof: as the README says |
| 10.3 | written here | arithmetic checked below |

Other locators opened: AKS Theorem 1 and Lemma 2 (printed p. 1, lines 18–34) and the start of the proof (p. 2, lines 90–100); AST Theorem 1.1, 1.4, the remark on Gilbert–Hutchinson–Tarjan (line 85) and §3 (lines 248–316); JLS Lemmas 7 and 8 with proofs (printed pp. 5–7).

**Adversarial table.**

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.4 Check, star | K_(1,100): all 100 edges; 51 edges; 50 edges | 100 edges: components of weight 1 ≤ 50.5, size 100 ≠ 51; 51: centre component 50 ≤ 50.5; 50: 51 > 50.5 | "every … has 51" false; "at least 51" true | R01 |
| 7.4 theorem | t = 3, K_(1,100); m = 0 | bound 2⌊0 + 100⌋ = 200 ≥ 51; Δ under the root: 2⌊√100⌋ = 20 < 51; m = 0: F = ∅, singletons ≤ W/2 | holds; route silent at m = 0 | C02 |
| 4.3 stars | n = 2, 3, 4 | n − j ≤ n/2 gives j ≥ 1, 2, 2 = ⌈n/2⌉ | holds | none |
| 4.3 isoperimetric bound | K_(1,3); K₄; two isolated vertices | h = 1 ≤ 3·2/4; h = 2 ≤ 3·4/4; h = 0 ≤ 0 | holds; S or its complement lies in [n/3, n/2] | none |
| 5.1 | path, ends, 1 ≤ r < n; two isolated vertices, r = 1; k = 1, A₁ = ∅; k = 2, r = 1/2 | Z = A₁: 1 ≤ n/r; d(v) = ∞, Z = ∅, 0 ≤ 2; Z = ∅, 0 ≤ 0; Z = V, n ≤ 2n | holds | none |
| 5.3 | h = 1; h = 2, n ≥ 1; Kₙ | n = 0, \|X\| = 0 ≤ 0; 1 ≤ 2^(3/2)n^(1/2); ⌈n/2⌉ ≤ (n+1)^(3/2)n^(1/2) | holds | none |
| 6.1 | K₁, K₂, K₃, K₄; empty graph; three edge bags of K₃ on a path | widths 0, 1, 2, 3; one node, empty bag, width 0; a vertex in bags 1 and 3 only | holds; third condition needed | none |
| 6.2 | K₁; P₃; Kₙ | bag of 1 vs centroid 1; bag of 2 vs centroid 1; bag n ≥ ⌈n/2⌉ | holds; flaps of H − B_v avoid v's bag, so their nodes lie in one component of T − v | none |
| 6.3 | X = ∅ on K₁; K₁ plus a new isolated vertex; n = 0; gluing with h = 0 | ∅ would be a part; two singleton parts, host K₂ of width 1; empty partition; disjoint union of hosts | holds | none |
| 7.1 | h = 2; K_(1,n−1), h = 3 | only loops, F = ∅; ⌈n/2⌉ ≤ (n−1)·3^(3/2)·n^(1/2) | holds | none |
| 7.5 | K₄, g = 0, Δ = 3; (e) with t = 5 | 4⌊√72 + 3⌋ = 44 ≥ 4; 5^(3/2)·2 = 22.36 ≥ 2; 3·4·⌊6 + 3⌋/4 = 27 ≥ h(K₄) = 2 | holds | none |
| 8.3 | path a–b–c, Q = 1, C = 2, c = 1, k = 0, M = 3 | x = y = x_c = 2: 4 ≤ 1·(4 + 3) = 7; 8 ≤ (4 − 2 + 2)·2 + 3 = 11 | holds; derivation rechecked line by line (layer cake, (H), 8.2(d)) | none |
| 9.1 | C = 4, c = 1, Q = 1; C = 1024, c = 100 | λ = 1 − 2/16 = 7/8; λ = 1 − 824/2^20, λ^4096 = e^(−3.2200) = 0.0400 < 1/16 | holds; Σλ^i ≤ C²/(C − 2c) | none |
| 9.2 | c = 3, Δ = 4, a = 10; Δ = 0; a = Δ = 1; c = 200 | b = 6, R = 144, K = 13^144·41; b = R = 0, K = 1; b = 0, R = 0, e(G) ≤ n/2; (1 − 1/1600)^1600 = 0.367764 | holds: a·e(P) ≤ n/2 + (n + Kk)/2 | none |
| 10.1 | dyadic blocks of 2^J points, a = 1 | 2^J − 1 ≤ 2^(J+1); Σ√\|D\| = 2^J Σ_(1≤j≤J) 2^(−j/2) < (1 + √2)2^J ≤ (2 + √2)2^J; Σ_(j≥0) 2^(−j/2) = 3.41421 | holds | none |
| 10.2 | (b) with a vertex heavier than w(D)/2; W = 0; r ≥ n | reweighted total 2(w(D) − w(v)), v at exactly half, component of v keeps w(v) ≤ εW, others ≤ w(D) − w(v) < w(D)/2; nothing heavy; nothing deleted | holds | none |
| 10.3 | simple graphs, m ≤ Δs/2; genus 0, Δ = 4 | (h−1)(√((h−3)Δ²s/2) + Δ) = β√s + γ; β = 44.72, (2 + √2)β = 152.69, (2 + 2√2)β = 215.93 | holds | none |
| 2.1 Mader | step t → t + 1; K₅ at t = 5 | e = 2^(t−2)\|V\| and e − 1 − τ < 2^(t−2)(\|V\| − 1) give τ ≥ 2^(t−2); 10 < 20 | holds | none |
| 3.1 enumeration | K₄, K₃,₃, K₅, K_(1,3), K₂, edgeless | 16: 2/14; 64: 0/40/24; 7776: 0/462/4974/2340; 2 systems, Γ = 0; 1 system, Γ = 0; Γ = 0 | table reproduced | none |
| 3.3 Check | K₅ minus two disjoint edges | 96 systems: 2 of Γ = 0 (58 of Γ = 1, 36 of Γ = 2) | reproduced | none |
| 3.4 | g = 0, 1, 2; K₇ at g = 1 | h = 5, 8, 9 with (h−3)(h−4) = 2, 20, 30 > 0, 12, 24; 12 is not > 12 | holds | none |
| 3.5 | single edge; triangle; three parallel edges, same and opposite orders; P₄ middle edge; loop; 1,105 exhaustive and 34,788 random cases | F: 1 → 0, 0; 2 → 1 (deletion), 2 (contraction); (V, E, F, c, γ) = (2, 3, 1, 1, 1) and (2, 3, 3, 1, 0); χ 2 → 4, c 1 → 2; loop: actual 0, formulas 1 and 2 | holds for non-loop edges | none |
| 9.3 | K₆; genus g | c = 2⁴ = 16 vs 5 ≤ 2c iff c ≥ 5/2; k = 2g gives n + K·2g/2 = n + gK | holds | none |

**Library declarations opened at the pins** (file, line): `Graph.toSimpleGraph`, `Graph.ofSimpleGraph`, `Graph.toSimpleGraphOfSimpleGraphIso` (Mathlib/Combinatorics/Graph/Simple.lean 101, 120, 133); `Graph.induce`, `Graph.deleteVerts`, `Graph.deleteEdges` (Graph/Delete.lean 154, 176, 99); `Graph.Compatible.of_disjoint_edgeSet` (Graph/Basic.lean 455); `Graph.edgeCut` (Graph/Connected/EdgeCut.lean 35: edges with one end in S and one outside); `SimpleGraph.Dart`, `Dart.symm` (SimpleGraph/Dart.lean 31, 96); `SimpleGraph.IsTree`, `IsAcyclic.ncard_edgeSet_add_one_le_card` with `[Finite V] [Nonempty V]` (Acyclic.lean 56, 501); `cycleGraph` (CycleGraph.lean 33); `lineGraph` (LineGraph.lean 37); `edist`, `edist_eq_top_of_not_reachable`, `exists_walk_of_edist_eq_coe` (Metric.lean 54, 86, 115); `completeGraph` (SimpleGraph/Basic.lean 325); `Equiv.Perm.SameCycle` (GroupTheory/Perm/Cycle/Basic.lean 54); the seven probability and measure lemmas of 2.2 and the three real-analysis lemmas (all present under the cited names). Tau Ceti: `Graph.Connected`, `Graph.connected_iff_toSimpleGraph_connected`, `Graph.componentCount` (Combinatorics/Graph/Connectivity/Component.lean 98, 464, 542); `Graph.toSimpleGraph_reachable_iff` (Connectivity/Walk/OfSimpleGraph.lean 462); `Graph.toSimpleGraphDeleteVertsIso` (Graph/Delete.lean 148); `Graph.Compatible.union` (Graph/Union.lean 39); `Graph.nonloopIncidenceCount` (Graph/Incidence/Basic.lean 81: incidence set minus loop set); `TauCeti.orbitCount` (GroupTheory/Perm/OrbitCount/Basic.lean 120); `SimpleGraph.isoperimetricConstant`, `isoperimetricConstant_le` (Combinatorics/SimpleGraph/Isoperimetric.lean 225, 244: infimum over nonempty S with 2|S| ≤ n, value 0 for n ≤ 1); `PermutationTriple.even_eulerChar`, `eulerChar_le_two_mul_card_monodromyOrbits`, `genus` (Combinatorics/PermutationTriple/EulerCharacteristic.lean 112, 137, 169); `orbitCount_swap_mul_add_one_of_not_sameCycle`, `orbitCount_swap_mul_of_sameCycle`, `orbitCount_mul_swap_add_one_of_not_sameCycle` (GroupTheory/Perm/SwapFactors.lean 306, 332, 371: left multiplication merges or splits, right multiplication merges, as 3.5 uses them). No minor-sparsity, tree decomposition, balanced separator or rotation-system declaration exists in the pinned Mathlib or Tau Ceti combinatorics folders.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes, on main | yes | "Two minor facts": K₃ is a minor iff there is a cycle |
| 3.1 | PlanarMaps §1.1 | yes, on main and at the head of #7229 | yes | `CombinatorialMap`, φ = σα, cells as cycles |
| 3.1 | PlanarMaps §1.2 | yes, on main and at the head of #7229 | yes | `eulerChar`, `genus`, evenness, χ ≤ 2c |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, on main | yes | "Minors in steps", for finite vertex types |
| 3.5 | PlanarMaps §1.1 | yes | yes | any finite dart type, any genus, connected or not |
| 3.5 | PlanarMaps §1.2 | yes | yes | χ = V − E + F, χ even, χ ≤ 2c by monodromy orbits |
| 3.5 (remark) | PlanarMaps §3.5 | yes, on main | yes | "rotate to the next surviving dart in its old cyclic order" is the first-return rotation |

The other supplier citations (GraphConnectivityAndFlows Conventions 2 and §§1.1–1.2; ExpanderGraphs §1.1; LaplacianSpectraAndSpanningTrees §11.3 from 1.2, 2.1, 5.3 and 10.3) were resolved again on main: §1.1 there has `Graph.Iso`, `Graph.Compatible.union`, components and `componentCount`; §1.2 has `edgeCut` and `deleteEdges`; ExpanderGraphs §1.1 defines the constant over nonempty S with 2|S| ≤ n; the `MinorModel` fields `branch`, `pairwise_disjoint`, `connected`, `exists_adj` and the direction "`G.IsMinor H`: H is a minor of G" are as the Conventions say. All four suppliers are on main. No cited supplier is on the list of roadmaps never to cite.

The dependency check:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 227 edges, 0 problem(s)
```

The section check:

```text
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. All 34 sections carry a *Needs:* line; the plan has 34 targets, 87 tests and no gap.

**Duplication and ownership.** This is a new roadmap: no folder of this name on main, and no open pull request names it. Searched by object on main and at the open heads: balanced separators and separator theorems (only the a–b separators of PerfectAndChordalGraphs, a different notion); minor-sparsity, Mader, havens (none); tree decompositions and treewidth (GraphConnectivityAndFlows and PerfectAndChordalGraphs both exclude them, as the README says); rotation systems (PlanarMaps and GeometricTopology mention them only as outside their scope or for knot diagrams); laminar counts (none of this kind). No maintainer notes were left for this roadmap. No id cited here is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read SurfaceTopology, LaplacianSpectraAndSpanningTrees, PerfectAndChordalGraphs, SpanningTreesAndShortestPaths, NowhereZeroFlowsAndCycleDoubleCovers, GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation, StrongPerfectGraphTheorem (the third list is empty); minor models → LaplacianSpectraAndSpanningTrees §11.3; multigraph connectivity and cuts → GraphConnectivityAndFlows §§1.1–1.2; combinatorial maps and genus → PlanarMaps §§1.1–1.2; nothing else shared.

**Headline theorems.** From the Summary: Mader's bound (2.1); rotation genus gives (3, 2g)-minor-sparsity and excludes K_h (3.4); the Alon–Seymour–Thomas vertex separator (5.3); the edge separator at bounded degree (7.1); the Joret–Lochet–Seweryn edge separator (7.4); the partition theorem (9.2); division (10.2). The Conventions list all of them, with 1.2, for the companion Lean file. There is no `Suggested.lean` at the design stage, so there is nothing to probe for padding and no elaboration: not available (this lane does not elaborate).

Downstream use: the Joret–Lochet–Seweryn edge separator (the title; 7.4), 6 clauses: finite simple graph → Mathlib `SimpleGraph` with the Conventions; no K_t minor, t ≥ 3 → Conventions and LaplacianSpectraAndSpanningTrees §11.3; maximum degree at most Δ and m edges → Conventions; weight with w(v) ≤ W/2 → 4.1; balanced edge separator → 4.1; the bound (t − 1)⌊√((t − 3)mΔ) + Δ⌋ → 7.3 and 7.4.

Downstream use: the partition theorem (Summary and the consumer that takes 8.1–8.3 and 9.1; 9.2), 6 clauses: finite multigraph with degrees at most Δ → Conventions (`Graph`, `Graph.nonloopIncidenceCount`); c, a ≥ 1 and K = (4c + 1)^(8cb)(aΔ + 1) → 9.2; connected parts of at most K vertices → 8.2(b), 9.1; (c, k)-minor-sparse for real k ≥ 0 → 1.1; the same partition for every k → 9.1, 9.2; a·e(P) ≤ n + K·k/2 → 8.3, 9.1, 9.2.

Downstream use: minor-sparsity in labelled form with rotation genus (the consumer that takes 1.1 and 3.1–3.4), 5 clauses: labelled partition with possibly empty parts → 1.1; (c, k)-sparse over occupied labels → 1.1; equivalence with minor-sparsity → 1.1 (labelled form); rotation system and genus of a simple graph → 3.1 on Mathlib `SimpleGraph.Dart` and PlanarMaps §§1.1–1.2; genus at most g gives (3, 2g) → 3.2, 3.3, 3.4, 3.5.

**Independence.** I compared 18 passages with the sources: the thirteen source-backed sampled sections and 4.2, 5.2, 7.2, 7.3 and 2.2. What coincides is forced (formulas, the four conditions on a covey, the three conditions of a tree decomposition, lists of hypotheses); no sentence or proof plan follows a source clause by clause, and no table, figure or list is taken over. JLS has the largest share of the locators, 11 of 27 (AST 7, OAI26lib 6, AKS 2, Diestel6Ch7 1). Its contents are Introduction, Preliminaries, The proofs; the ten layers do not map onto them, and the order of Layers 4–7 is forced by the *Needs:* lines (5.1 → 7.2 → 7.3; 6.1, 6.3 → 7.3; 6.2 → 7.4). The pull request author's name matches no author or owner of a cited source.

Source independence: 18 passages compared with 4 sources (JLS, AST, AKS, OAI26lib), none shared; largest share JLS, 11 of 27 locators; contents compared with JLS: independent. The text of Diestel6Ch7 could not be read.

Research link: AST (1990) gives the excluded-minor vertex separator of Layer 5; Joret–Lochet–Seweryn (2023), Theorems 1–3, give the edge separator of Layer 7 through the treewidth of line graphs; Layers 8–9 generalise the merging estimates of OpenAI's tensor-diagonal formal library. Rests on the sources read and on the README's Downstream consumers.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI merging/partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph and permutation APIs supply its lowest layer.

## Not verifiable

- Diestel6Ch7, Proposition 7.2.1 (2.1): the cached extraction of the chapter is empty (no PDF text extractor on this worker), so the statement and pages 185–186 were not read this round. The mathematics of 2.1 was checked directly; the previous review read the text.
- OAI26lib: only `SeparatorProgress.lean` is in the cache. `Map.Sparse` and `Cut` of `SeparatorSpec.lean` are seen only through their uses there (lines 269 and 398); `Rule.step` of `SeparatorDecision.lean` and `SparseGenus` of `DiskSpec.lean` were not read. The sources service refused the other files' addresses as being in no licence class, and I did not look further.
- AST: the journal version was not read; the numbering cited is that of the author's copy.
- The author's random runs (35,014 cases in 3.5; 3,000 and 1,273 in 8.2 and 8.3) carry no seed. My own runs agree with every statement but cannot reproduce those counts.
- Elaboration: not available (this lane does not elaborate; there is no Lean file at this stage).
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in JLS at Lemma 7, proof, printed p. 5: the source says a tree in the line graph gives a tree of G with exactly those edges; it should be a connected edge set, of which a spanning tree is taken; affects the proof.
- **Misprint** in JLS at Theorem 1, proof, printed p. 8: the source says Fact 5(iii) puts the edges at a vertex in one bag; it should be Fact 5(i); affects nothing.

## For the human reviewers

- Section 3.5 is general PlanarMaps material held in this roadmap because the design stage cannot write supplier additions (`design/README.md`, 3.5 and Scope and ownership). Whether it moves to PlanarMaps Layer 1 at the package stage is yours to decide.
- OAI26lib is recorded with licence class `author-page` for a file on a code host (`sources.toml`); the repository's licence was not read. No Lean is adapted from it yet.
- Diestel6Ch7 could not be read on this worker; wording of 2.1 was not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8371bbd2bd87462787374249e2c9ada7515b2426", "job": "REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
