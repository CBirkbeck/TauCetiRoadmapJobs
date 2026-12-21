<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41167#issuecomment-7908898980 -->
Review (codex) of f37b8a9

Verdict: needs_changes

**Source independence:** 20 source-backed passages compared with 5 source identities: ten source-backed sampled sections, the additional Mader locator, and nine further passages in §§4.2,4.3,6.1,6.2,6.3,7.3,8.1,8.3 and 9.1. No non-mathematically-forced copied passage or reused figure/table was found. Counting source incidences in the explicit Locator paragraphs, JLS has the largest share, 11 of 27. Its contents are §1 Introduction, §2 Preliminaries, §3 Proofs; the roadmap does not reproduce that arrangement. Layers 6–7 depend on the AST connecting lemma in Layer 5 and on the tree-decomposition facts; Layers 8–9 branch from Layer 1 and Layer 10 from §4.1. Their mathematics, not JLS's section order, forces the relevant sequences.

**Research link:** AST (1990) supplies excluded-minor vertex separators; Joret–Lochet–Seweryn (2023), Theorems 1–3, links edge separators to line-graph treewidth and graph product structure. Layers 8–9 generalize the merging estimates in OpenAI's formal tensor-diagonal development. These connections are stated in the sources and the README's consumer paragraph.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI merging/partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's publication header and reference [1]. Native graph and permutation APIs supply its lowest layer.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The rotation-genus argument cites a supplier section that has not been added.

   An implementer cannot obtain the map operations used by §§3.1 and 3.3 from their stated supplier. In `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`, lines 279, 289, 342–350 and 1130–1153, PlanarMaps §1.8 supplies total genus, first-return deletion and contraction. On main, `TauCetiRoadmap/PlanarMaps/README.md` has §1.7 at line 465, then Examples at line 502 and Dependencies at line 509: it has no §1.8. The open revision #7229 also has no such section. This package has neither `additions.json` nor an addition unit; the prose contract and the `gaps` entry of `design/plan.json` do not install the statement.

   Supply the stated unit at the end of PlanarMaps' Layer 1, using the package addition files and §1.8, and cite that unit. Give it its own Needs line for PlanarMaps §§1.1–1.2 and the named Tau Ceti permutation results. The formulas themselves passed the single-edge, triangle and exhaustive finite-permutation checks below; this finding concerns the missing supplier, not a request to change those formulas.

2. **F02** (P2) Disjoint vertex sets do not make native multigraphs compatible.

   The union in §1.3 may not exist on the advertised carrier. The disjoint-union statement, line 130, infers compatibility from disjoint vertex sets. Take actual vertices `{0,1}` and `{2,3}`, but give both graphs the same sole edge identity `e`, linking `0,1` in the first graph and `2,3` in the second. Their vertex intersection has size zero; their edge intersection has size one; their link relations on `e,0,1` have truth values true and false. Mathlib's `Graph.Compatible` explicitly requires those link relations to agree on shared edges (`Mathlib/Combinatorics/Graph/Basic.lean:428`), and `Graph.Compatible.union` requires that proof (`TauCeti/Combinatorics/Graph/Union.lean:39`).

   Require disjoint actual edge sets as well, or explicitly assume compatibility, or form the disjoint union on tagged vertex and edge types. `Graph.Compatible.of_disjoint_edgeSet` at Basic.lean:455 supplies the first repair. Distinct edge tags turn the example into the intended two-edge disjoint union, and the stated sparsity estimate then applies unchanged.

3. **F03** (P2) The overview's edge-separator promises omit the admissibility conditions on weights.

   The overview states more than §§7.4 and 10.2 prove. At line 11, the simple-graph separator claim has neither `t ≥ 3` nor a restriction on vertex weights; even its uniform-weight reading fails on `K₁`: `m = Δ = 0`, the proposed bound is zero, and its sole component has weight `1 > 1/2` after every possible edge deletion. At line 13, the weighted division claim similarly omits `w(v) ≤ εW` in the edge version. The class of edgeless graphs has zero-size balanced edge separators for every admissible half-total weight, but `K₁` with weight one and `ε = 1/2` cannot be divided by edges into components of weight at most `1/2`.

   Carry the hypotheses of §7.4 into line 11, and those of §10.2(a)–(b) into line 13: positive ε, nonnegative β and γ, the appropriate separator assumption, and the vertex-weight bound for the edge conclusion. With those restrictions the two singleton counterexamples are excluded exactly where needed, while the zero-weight singleton remains allowed and needs no deletion.

4. **F04** (P2) The connecting-lemma route must distinguish unreachable vertices from vertices at distance zero.

   The distance API named in §5.1 does not support the stated distance-layer argument without an extra reachability condition. Lines 487–490 use `SimpleGraph.dist` to find a short connecting path or a separating distance layer. At the pin, `dist` is `(edist u v).toNat` (`Mathlib/Combinatorics/SimpleGraph/Metric.lean:210`), and `dist_eq_zero_of_not_reachable` at line 268 makes unreachable pairs have distance zero. On two isolated vertices with `A₁ = {u}`, `A₂ = {v}`, `k = 2`, `r = 1`, that distance is zero, yet there is no connecting set; the correct alternative is `Z = ∅`, with `0 ≤ 2`.

   Use extended distance to the first set, plus one to count vertices, with the infimum of an empty set equal to infinity; alternatively restrict each finite distance layer to reachable vertices. Cite `SimpleGraph.edist` and the corresponding reachability lemmas in Needs. AST Lemma 2.1, proof in §2 (AST lines 207–222), explicitly assigns infinity to the unreachable case. This repairs the route without changing the theorem or adding connectedness to G.

5. **F05** (P2) The singleton tree does not have treewidth one.

   The Check in §6.2, line 636, says that a tree has treewidth 1, whereas the conventions and §6.1 give `tw(K₁) = 0`. The singleton is a tree at the pin: `SimpleGraph.IsTree` requires connectedness and acyclicity, not two vertices (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:56`); connectedness requires a nonempty vertex type (`Connectivity/Connected.lean:359`). Its one bag has cardinality one and width zero, so the balanced-bag bound is one, equal to the centroid bound, rather than the claimed comparison of two against one.

   Say “a tree with at least two vertices has treewidth 1” in this Check. Keep `K₁` as the width-zero boundary case already recorded in §6.1.

6. **F06** (P2) Adding an empty set does not produce a graph-partition.

   The extension statement in §6.3, line 651, permits an empty new set X, although line 643 requires every part to be nonempty. For instance take `G = K₁`, its one-part `(1,1)`-partition, `h = 1`, and `X = ∅`. All the listed size and adjacency conditions on X hold (`0 ≤ 1` and no forbidden edge), but the proposed new partition contains the empty set. The one-part Check at line 660 has the same defect for the empty graph: `{V(G)} = {∅}` is not a partition into nonempty parts.

   Require X to be nonempty and disjoint from the old vertex set, and state that the conclusion partitions the extended graph on `V(G) ∪ X`. Restrict the one-part Check to `n ≥ 1`; use the empty partition for `n = 0`. Taking X to be one new isolated vertex in the example gives two nonempty parts and preserves the asserted width bound.

7. **F07** (P2) The numerical upper bound in the decay Check is slightly too small.

   The claimed inequality in §9.2, line 936, fails at the included endpoint `c = 200`: `(1 − 1/1600)^1600 = 0.3677644488986196…`, which is greater than `0.36776`. The corresponding test in `design/plan.json` repeats it. This is an upper-bound inequality, so rounding the left side to five decimals does not make it valid.

   Replace `≤ 0.36776` by `< 0.36777`, keeping the subsequent comparison with `e^(−1)`. The function `(1 − 1/x)^x` increases for `x > 1`, so the endpoint controls this finite range; the recomputed endpoint is below the repaired bound. The proof of the partition theorem uses the exact exponential inequality and is unaffected.

**Summary.** The design needs changes: its map-surgery supplier has not been supplied, and several statements lose hypotheses at the empty graph, an empty part, or a heavy vertex. The connecting-lemma route needs the extended distance, and a numerical upper bound needs correction. The main quantitative arguments survived the computations below; there are seven findings, three small corrections and one format note.

## C01 — The empty-label example distinguishes one inequality, but not the universally quantified sparsity predicate.

The calculation in §1.1, lines 100–103, is correct for the particular six-element T, but “wrongly accept” could be read as accepting the partition under the alternative definition. That alternative still rejects it by taking T to be the four occupied labels: `6 > 4`. For `c ≥ 0`, quantifying over every T makes the two versions equivalent: apply the alternative to T⁺, and in the other direction use `|T⁺| ≤ |T|`.

Say that empty labels weaken this particular inequality, without claiming that the altered universally quantified predicate accepts K₄. A Check of the actual count can still record `|T⁺| = 4`, `|T| = 6` and six adjacent pairs.

## C02 — The planned acceptance-test list omits the sharper edge theorem and the weighted division forms.

Line 60 lists §7.1 but not the headline §7.4, and lists only §10.2(c) although the overview promises weighted division. These statements use the same finite graph, minor, weight and separator data already intended for that file; they need no tree-decomposition carrier in their conclusions. Include §7.4 and §10.2(a)–(b) in the design's planned acceptance coverage. This is a correction to the design list, not a finding about a nonexistent package-stage Lean file.

## C03 — The namespace of the proposed local minor-model encoding should be explicit.

Line 61 says the acceptance file will restate the minor model “under that roadmap's names”. The supplier already declares `TauCetiRoadmap.LaplacianSpectraAndSpanningTrees.SimpleGraph.MinorModel` and `IsMinor` in `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/Suggested.lean:739,747`. Without a Lean file here it is not possible to determine whether the intended names actually collide, or are nested beneath this roadmap's namespace.

Specify that any temporary, simple encoding for the acceptance test lives in this roadmap's namespace, with its agreement with supplier §11.3 explained. Preserve the supplier's ownership and use its pinned API when available; the same short names under a distinct namespace cause no collision.

## N01 — Process labels can be removed from the mathematical scope prose.

“Filed target” in the consumer list and “under review and not on main” in Scope and ownership are process descriptions (`design/README.md:1043–1044,1081`). The mathematical roles and the proposed comparison can be stated without those labels.

## Verified sound

This is the first review; there were no earlier findings or maintainer review notes to reconcile. I read all 33 numbered target sections and their proof routes, examples and Needs lines, both design files, the manifest, and the relevant supplier sections. Mathlib is pinned at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; Tau Ceti at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, matching `plan.json`.

The intended generality is finite native multigraphs with loops and parallel edges, sparse *simple* quotients, arbitrary nonnegative real weights, and general merging constants. The constructive proofs of existence are mathematical arguments, not implementation or complexity targets. No second copy of this roadmap exists on main. No copied source passage, sorry'd data, set_option, private machine path, or forbidden computational deliverable was found in the design.

The fifteen seeded targets were checked as follows. “Authored” means that the README explicitly gives its own statement and a derivation, rather than attributing the result to a numbered source theorem.

| sampled target | source and locator checked | outcome |
|---|---|---|
| 1.1 | OAI26lib, SeparatorSpec.lean, Map.Sparse and Map.arcs, lines 38–48 | Ordered arcs count twice the simple quotient edges; coefficient 200 becomes 100. Restricting to occupied labels gives the stated labelled form; C01 concerns its Check. |
| 1.4 | Authored; Mathlib Acyclic.lean:501; supplier §11.3 | Forest proof uses the nonempty bound only on nonempty quotients; empty quotient is 0 ≤ 0. Cycle degree and complete-graph threshold checked. |
| 2.2 | AKS Theorem 1 and Lemma 2, printed pp. 1–3, lines 18–34,44–135 | The large-parameter quantifiers, minimum degree N/6, domination error, 3.1√ln N and six components agree. The consequence's ceiling arithmetic is valid. |
| 3.1 | Authored; PlanarMaps §§1.1–1.2; pinned permutation-triple results | Isolated-vertex correction and σα convention agree; R01 blocks the cited total-genus supplier section. |
| 3.3 | Authored; supplier §11.3 and proposed map surgery | Deletion, contraction, simplification and isolated-vertex bookkeeping agree with direct computations; missing supplier is R01. |
| 3.4 | Authored from §§1.2,3.2,3.3 | The inequalities give (3,2g)-sparsity and the stated excluded orders, including g = 0. |
| 4.1 | AST §1, flap definition and Proposition 1.3; JLS proof of Theorem 1, printed p. 8 | Half-total convention and centroid route agree; zero weight and the one-heavy-vertex obstruction checked. |
| 5.1 | AST Lemma 2.1, §2, lines 193–233 | The statement agrees, including the tree/connected-set equivalence; the extension to k ≥ 2 and 0 < r < 1 is valid. R04 concerns the chosen distance API. |
| 5.2 | AST Theorem 1.5 and §3 proof, lines 248–316 | The potential, covey conditions and replacement argument agree. For k = 0 the README supplies a singleton separately. |
| 7.2 | JLS Lemma 7, printed p. 5, lines 216–232 | The removal of the isolated-vertex hypothesis is justified by the last case of the proof. A spanning tree, rather than the exact original edge set, gives the conclusion. |
| 7.4 | JLS Theorem 1, printed pp. 2 and 8, lines 83–93,366–390 | Δ is outside the root; admissible weights and line-graph bags give the stated bound. W = 0 is trivial, positive W permits scaling. The t = 3 forest case is also valid. |
| 7.5 | JLS Corollary 4 and its proof, printed p. 3, lines 128–152; authored genus specialization | Boundary/size normalization yields the factor 3/n; K₄ checks agree. |
| 8.2 | OAI26lib, SeparatorProgress.lean, Step.led, Step.load_le, Step.cross_le | The source uses 1024 and directed cut counts. The README's general-C load bound and stronger undirected cut estimate follow from H and idempotence; tested independently. |
| 10.1 | Authored dyadic count; Mathlib Real.sum_sqrt_mul_sqrt_le | Disjointness within each dyadic weight interval and Cauchy–Schwarz give exactly 2 and 2 + √2. |
| 10.2 | AST Proposition 4.1, §4, lines 420–427, for comparison; authored argument | The source supplies only the excluded-minor weighted vertex O-bound. The README correctly claims its explicit constants, general class and edge extension as its own derivation. Heavy-vertex reweighting is valid. |

Additional source checks: Mader's threshold is [Diestel, Proposition 7.2.1, printed pp. 185–186](https://www.math.uni-hamburg.de/%68ome/diestel/books/graph.theory/preview/Ch7.pdf), with average degree at least 2^(t−2); the README's nonempty-graph restriction avoids a null denominator. JLS Fact 5, its graph-partition definition, Lemma 8 and the proofs of Theorems 2–3 support §§6.1–6.3 and 7.3. OAI26lib's Rule.step was read in SeparatorDecision.lean, its SparseGenus in DiskSpec.lean, and its Limited and SparseGenus.assemblyStep in Disk.lean and DiskRouting.lean. Limited is a condition on flows and a linear test, not the rotation genus defined here; the README correctly keeps them distinct. The manifest's five source identities were retained unchanged.

The following computations are witnesses, not proofs by finite testing. Rotation systems were enumerated as a cyclic order at each vertex; faces were cycles of σα. For map surgery, I enumerated all permutations σ on paired dart sets with one through four edges and every non-loop edge: 81,745 deletions and 81,745 contractions satisfied both first-return identities, the face formulas and the genus inequalities. For merging I enumerated all simple graphs on zero through four vertices, all set partitions with an additional empty label, C in {1,2,4} and Q in {1,2}: 6,036 cases satisfied H, L, load and cut bounds and both progress inequalities for c = 1 and 3 with least admissible k. This independently covers the conventions; it does not reproduce the author's unspecified random runs.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| Overview edge claims | K₁, w = 1, t = 3; ε = 1/2 | bound 0; surviving weight 1 > 1/2 | fails | R03 |
| 1.1 family/labelled/simplification/monotonicity | two vertices, five parallel edges and a loop; K₄ on six labels | quotient 1 ≤ (1/2)·2 = 1; multiplicity 5 > 1; K₄ gives 6 > 4, while six-label inequality is 6 ≤ 6 | formulas sound; Check qualification | C01 |
| 1.2 minor form and complete models | C₅ to K₃; K₄ versus K₅ | branch sizes 1,1,3; quotient 3 ≤ 3; five nonempty disjoint sets cannot fit in four vertices | sound | none |
| 1.3 unions/apex/integer constants | two K₄; C₅ plus apex; shared native edge identity | 12 ≤ 8 + 4 = 12 but 12 > 8 + 2; wheel 10 ≤ 12; compatibility true ↔ false fails | union hypothesis missing | R02 |
| 1.4 examples | empty graph; K₁ at c = 0 and −1; K₅,K₆ at c = 2 | empty 0 ≤ 0; singleton 0 ≤ 0 but 0 ≤ −1 false; K₅ 10 ≤ 10; K₆ 15 > 12 | sound, including both directions of threshold | none |
| 2.1 Mader | t = 3, path and C₅; t = 5, K₅ | path 4 < 5; C₅ 5 = 5 with K₃ model; K₅ 10 < 4·5 = 20 despite own minor | sound | none |
| 2.2 AKS consequence | t = 3,4,5,10,100,100000 | d = 63,95,127,304,4292,6786141; d/(10√ln d) = 3.0951,4.4518,5.7702,12.7142,148.402,171101.215, each ≥ t | arithmetic sound; asymptotic threshold retained | none |
| 3.1 rotations | K₂; edgeless n; star; K₄,K₃,₃,K₅ | 2Γ = 2−2+1−1 = 0; 2n−n−n = 0; invalid identity on star gives −2; distributions (2,14), (0,40,24), (0,462,4974,2340) | all stated counts reproduced | R01 for supplier only |
| 3.2 Euler bounds | K₄,K₅,K₃,₃ at genus zero; K₂ | 6 = 6; 10 > 9; 9 > 8 for triangle-free bound; K₂ 1 > 0 but 1 ≤ 6 in general bound | hypotheses and tests sound | none |
| 3.3 minors | K₃,₃ edge contraction; triangle; single edge | contracted graph has genus distribution (2,58,36), total 96; triangle faces 2 → 1 on deletion, 2 → 2 on contraction; K₂ map faces 1 → 0, genus 0 → 0 | formulas sound | R01 |
| 3.4 sparsity/excluded order | g = 0,1,2; K₇ at g = 1 | h = 5,8,9; products 2 > 0,20 > 12,30 > 24; K₇ 21 = 21 | sound strict threshold | none |
| 4.1 definitions/centroid | weighted edge (1,0); P₅; W = 0 | delete heavy end: flap 0 ≤ 1/2; delete light end: 1 > 1/2; P₅ flaps 2,2 ≤ 2.5 versus 1,3; zero weights 0 ≤ 0 | sound | none |
| 4.2 passages | K₃ uniform; weighted edge | separation side weights 2,0 ≤ 2; residual flap 2 > 1.5; heavy end prevents edge conversion | sound | none |
| 4.3 stars/isoperimetry | K₁,₃ and K₄ | minimal edge cuts 2,4; h = 1 ≤ 1.5 and 2 ≤ 3 | sound | none |
| 5.1 connecting sets | P₄, endpoints, r = 2; two isolated vertices, r = 1 | shortest connected set 4 > 2; Z one vertex gives 1 ≤ 2; isolated distance 0 but no path; Z = ∅ gives 0 ≤ 2 | theorem sound, route needs extended metric | R04 |
| 5.2 haven/covey | edgeless graph; h = 1 | β(∅) = {u}; β({u}) would be nonempty inside ∅, impossible; nonempty graph has one-set K₁ model | sound | none |
| 5.3 AST | empty graph, h = 1; K₂ with h = 3 uniform | empty separator 0 ≤ 0; K₂ needs one vertex, 1 ≤ 3√6 = 7.348… | sound | none |
| 6.1 tree decompositions | K₁,K₂,K₃,K₄ | minimal bag sizes 1,2,3,4, widths 0,1,2,3; three edge-bags on a path omit running intersection for one K₃ vertex | sound | none |
| 6.2 balanced bags | K₁; P₃ | K₁ tw = 0, bound 1 versus claimed tw = 1; P₃ tw = 1, bound 2 versus actual centroid size 1 | Check fails at singleton | R05 |
| 6.3 partitions | empty graph; K₁ plus empty proposed part | {∅} has one empty part; required empty parts = 0; new X has size 0 ≤ 1 but is not nonempty | missing hypothesis and false Check | R06 |
| 7.1 edge conversion | star K₁,₃, h = 3; Δ = 0 admissible weight | minimum cut 2 ≤ 3·3^(3/2)·2 = 31.177…; edgeless cut 0 = bound | sound | none |
| 7.2 edge connecting lemma | edge plus isolated v; A₁ = A₂ = {v}, r = 1 | connected set size 1 ≤ 2, spanning tree has 0 ≤ 1 edges | isolation hypothesis unnecessary | none |
| 7.3 line graph partition | star K₁,₃, t = 3 | p = 3, L(G) = K₃; one part size 3 ≤ 3, host tw = 0 ≤ 1; bag bound 6 ≥ 3 | sound boundary | none |
| 7.4 JLS | K₁,₁₀₀, t = 3 uniform; W = 0 | minimum cut 51 ≤ 2·100 = 200; misplaced root would give 20 < 51; zero-weight cut 0 | sound theorem | R03 only in overview |
| 7.5 genus/isoperimetry | K₄, g = 0, t = 5 | genus bound 4 floor(√72+3) = 44 versus cut 4; vertex bound 22.360… versus 2; h bound 27 versus 2 | sound | none |
| 8.1 rounds/load | singleton partition of P₃; extra empty label | loads 2,3,2,0; total 7 = 2·2+3; C = 4 merges leaves; C = 2 leaves centres, 2 ≤ 2 | sound | none |
| 8.2 merging | same P₃ at C = 4 | merged load 3 ≤ 7 ≤ 15; cut identity 0+2 = 2 | sound | none |
| 8.3 progress | P₃, C = 2,Q = 1,c = 1,k = 0,M = 3 | x = y = x_c = 2; first 4 ≤ 7; second 8 ≤ 11 | sound | none |
| 9.1 iteration | P₃ with C = 4,Q = 1,c = 1,R = 1 | λ = 7/8,K = 15; final cut 0 ≤ (7/8)·2+3/2 = 3.25; source constants λ^4096 = 0.03995444 < 0.0625 | sound | none |
| 9.2 explicit constants/decay | c = 3,a = 10,Δ = 4; Δ = 0; c = 200 | b = 6,R = 144,K = 41·13^144; Δ = 0 gives b = R = 0,K = 1; decay 0.3677644489 > 0.36776 | theorem sound; finite Check false | R07 |
| 9.3 applications | K₆, excluded K₇; genus-zero ε = 1/10 | density 15/6 = 2.5; 15 > 2·6 = 12; excluded-minor c = 16; a = 10 gives cut ≤ n/10 | sound | none |
| 10.1 laminar count | eight equally weighted points, dyadic blocks, a = 1 | count 4+2+1 = 7 ≤ 16; square-root sum 4√2+4+√8 = 12.485… ≤ (2+√2)·8 = 27.314… | sound | none |
| 10.2 division | P₄, r = 2,β = 1,γ = 0; edge weights (3,1), ε = 3/4 | one cut gives sizes 2,2; bound (2+√2)·4/√2 = 9.656…; reweighted (1,1), residual original weights 3,1 ≤ 3 | sound with stated weight hypotheses | R03 only in overview |
| 10.3 constants | genus zero, Δ = 4 | β = 44.72136…; (2+√2)β = 152.68827…; alternative constant 215.93383… | sound to displayed precision | none |
| Proposed PlanarMaps §1.8 | K₂; triangle; exhaustive maps | K₂ F deletion 1+1−2 = 0, contraction 1−1 = 0; triangle 2−1 = 1 and 2; genus 0 in all three | identities sound; supplier missing | R01 |

The library audit opened the following declarations at the pins; these are existing inputs, not new targets:

| object | declaration and file at pin | content used |
|---|---|---|
| native graphs and simplification | `Graph`, Mathlib/Combinatorics/Graph/Basic.lean:90; `Graph.toSimpleGraph`, `Graph.ofSimpleGraph`, `Graph.toSimpleGraphOfSimpleGraphIso`, Simple.lean:101,120,133 | actual vertex and edge sets; simplification forgets loops and multiplicity |
| deletions and cuts | `Graph.deleteEdges`, `Graph.deleteVerts`, Delete.lean:99,176; `Graph.edgeCut`, Connected/EdgeCut.lean:35 | edge deletion preserves vertices; cuts count actual edges |
| connectivity | `Graph.Connected`, TauCeti/Combinatorics/Graph/Connectivity/Component.lean:98; `Graph.connected_iff_toSimpleGraph_connected`, same file:464 | nonempty connected subgraphs, equivalent simple connectivity |
| deletion bridge | `Graph.toSimpleGraphDeleteVertsIso`, TauCeti/Combinatorics/Graph/Delete.lean:148; `Graph.toSimpleGraph_reachable_iff`, Connectivity/Walk/OfSimpleGraph.lean:462 | induced complement and reachability transport |
| degree | `Graph.nonloopIncidenceCount`, TauCeti/Combinatorics/Graph/Incidence/Basic.lean:81 | ncard of incidenceSet minus loopSet |
| trees and distance | `SimpleGraph.IsTree`, Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:56; acyclic edge bound:501; Metric.lean:210,268 | nonempty trees; nonempty hypothesis on strict edge bound; unreachable distance zero |
| darts, cycles and line graph | `SimpleGraph.Dart`, Dart.lean:31; `SimpleGraph.cycleGraph`, CycleGraph.lean:33; `SimpleGraph.lineGraph`, LineGraph.lean:37; `Equiv.Perm.SameCycle`, Mathlib/GroupTheory/Perm/Cycle/Basic.lean:54 | native simple-graph carriers; orbit relation |
| genus input | `TauCeti.orbitCount`, GroupTheory/Perm/OrbitCount/Basic.lean:120; `PermutationTriple.even_eulerChar`, Combinatorics/PermutationTriple/EulerCharacteristic.lean:112; `eulerChar_le_two_mul_card_monodromyOrbits`, same file:137 | cycles include fixed points; Euler parity and component bound |
| transpositions | `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle`, `orbitCount_mul_swap_of_sameCycle`, GroupTheory/Perm/SwapFactors.lean:371,396 | different cycles merge; one cycle splits at distinct darts |
| expansion | `SimpleGraph.isoperimetricConstant`, `isoperimetricConstant_le`, TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean:225,244 | infimum over nonempty sets with 2|S| ≤ n |
| probability | `ProbabilityTheory.uniformOn`, Mathlib/Probability/UniformOn.lean:60; `iIndepFun_pi`, Probability/Independence/Basic.lean:893; `measure_sum_ge_le_of_iIndepFun`, `hasSubgaussianMGF_of_mem_Icc`, Probability/Moments/SubGaussian.lean:771,850 | finite probability and independent bounded centered variables |
| estimates | `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, Mathlib/MeasureTheory/Integral/Bochner/Basic.lean:1183; `measure_biUnion_finset_le`, MeasureTheory/OuterMeasure/Basic.lean:78; `Real.one_sub_le_exp_neg`, Analysis/Complex/Exponential.lean:667; `Real.exp_neg_one_lt_half`, ExponentialBounds.lean:71; `Real.sum_sqrt_mul_sqrt_le`, Analysis/Real/Sqrt.lean:505 | Markov, union bound, exponential decay and nonnegative square-root Cauchy–Schwarz |

Object searches at the pins found no graph-minor model, tree-decomposition or minor-sparse balanced-separator API implementing these new theorems. Tau Ceti's `BipartiteRibbonGraph` is a bipartite incidence carrier without isolated vertices (`TauCeti/Combinatorics/RibbonGraph/Basic.lean:53`); it is not the fixed-simple-graph rotation predicate. `SpanningTreeContraction` in RibbonGraph/Contraction.lean retains contracted darts as fixed points, whereas the proposed map surgery removes them by first return. Those nearby results do not already state the missing PlanarMaps unit.

Supplier citations were resolved individually, including all numbered Needs references. The Scope and contracts repetitions resolve to the same sections below. The unnumbered comparison with PlanarMaps §3.5 was also opened: it concerns deletion of a root edge of a planar disk, not arbitrary-genus contraction.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes, main:241 | yes | components, connectedness and isomorphisms |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main:976 | yes | branch sets, transitivity, injective maps |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes, main:241 | yes, with compatibility | R02 omits the required native-graph condition |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main:976 | yes | K₃ minor iff cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main:976 | yes | minor composition and cycle base case |
| 3.1 | PlanarMaps §1.1 | yes, main:202 | yes | maps, σα, cells and underlying graph |
| 3.1 | PlanarMaps §1.2 | yes, main:262 | yes | Euler characteristic, connectedness, parity |
| 3.1 | PlanarMaps §1.8 | no | no | R01 |
| 3.2 | PlanarMaps §1.1 | yes, main:202 | yes | face-degree sum |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main:976 | yes | finite minors by three elementary operations |
| 3.3 | PlanarMaps §1.8 | no | no | R01 |
| 4.1 | GraphConnectivityAndFlows §1.1 | yes, main:241 | yes | components and simplification |
| 4.1 | GraphConnectivityAndFlows §1.2 | yes, main:342 | yes | edge cuts/deletion |
| 4.3 | ExpanderGraphs §1.1 | yes, main:120 | yes | isoperimetric bound, realized at the pin |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main:976 | yes | an excluded H implies excluded K_h |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main:976 | yes | closure under induced subgraphs |
| proposed supplier unit | PlanarMaps §1.1 | yes, main:202 | yes | map permutations and cells |
| proposed supplier unit | PlanarMaps §1.2 | yes, main:262 | yes | component Euler bound and parity |

The dependency command returned:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 219 edges, 0 problem(s)
```

The section command returned:

```text
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:289: PlanarMaps §1.8: not in the README
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:350: PlanarMaps §1.8: not in the README
sections: 2 finding(s) against e77da600b9d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line occurred. All 33 numbered sections have Needs lines. The supplier addition is the only unresolved section. This design's absence from the merge order is not a defect.

Overlap check: read SurfaceTopology (#271), LaplacianSpectraAndSpanningTrees (main and overlap with #5447), PerfectAndChordalGraphs (main and #7215), SpanningTreesAndShortestPaths (#5447), NowhereZeroFlowsAndCycleDoubleCovers (#3515), GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation and StrongPerfectGraphTheorem; minors belong to LaplacianSpectraAndSpanningTrees §11.3, native connectivity/cuts to GraphConnectivityAndFlows §§1.1–1.2, dart maps to PlanarMaps §§1.1–1.2, and the surface-realization comparison to SurfaceTopology. The fixed-simple-graph rotation predicate here specializes PlanarMaps rather than declaring SurfaceTopology's multigraph carrier. The other scopes claim no balanced minor-sparse separator, merging or treewidth theorem stated here.

Specifically, PerfectAndChordalGraphs excludes tree decompositions and treewidth in its scope paragraph (main:493; revision #7215:510); GraphConnectivityAndFlows excludes general contractions and treewidth (main:2190). UniformInfinitePlanarTriangulation's scope at line 1123 concerns local maps, distributions and peeling and imports finite maps from PlanarMaps. StrongPerfectGraphTheorem's scope at line 2557 concerns Berge decompositions and perfect graphs, not treewidth. The overlapping words “separator” and “tree” therefore do not establish duplicate ownership. The published numbering of the cited suppliers is retained at the supplied open heads; no dropped citation or conflicting copy of this roadmap was found.

The headline inventory is: Mader minor-sparsity (§2.1); genus minor-sparsity and excluded complete minors (§3.4); AST weighted vertex separators (§5.3); the degree-times-AST edge bound (§7.1); the sharper JLS bound (§7.4); bounded connected partitions (§9.2); and weighted recursive division (§10.2). Their subsidiary carriers can be expressed with small definitions on native graphs, permutations and finite sets. C02 records omissions in the proposed acceptance list. There is no `Suggested.lean` in this design deliverable, so theorem-by-theorem padding and binder probes have no declarations to run on. No padding declaration was found or prescribed, and no Lean build result is claimed.

Downstream use: JLS weighted edge separator (overview and §7.4), 7 clauses: finite simple graph → Conventions and Mathlib SimpleGraph; excluded K_t with t ≥ 3 → §1.2 and supplier §11.3; edge count and degree bound → Conventions; nonnegative weight and total → §4.1; per-vertex half-total condition → §7.4; balanced residual components → §4.1; explicit floor bound → §§7.3–7.4. The overview's missing admissibility clause is R03.

Downstream use: connected partition theorem (overview, §9.2 and named Part III consumer), 7 clauses: finite multigraph and actual edge counts → Conventions; c,a ≥ 1 and bounded Δ → §9.2; explicit b,R,K independent of k → §9.2; labelled rounds with empty parts → §8.1; connectedness and load bound → §8.2 and §9.1; sparsity for each k → §§1.1–1.2; a·e(P) ≤ n+Kk/2 for the same partition → §§8.3,9.1–9.2. The C = 1024, c = 100 specialization is available with C−2c = 824 > 0; translating its undirected cuts into the consumer's dart counts remains that consumer's comparison, as the Scope paragraph says.

Downstream use: recursive division (§10.2 and overview), 7 clauses: induced-hereditary finite graph class → §10.2; β,γ ≥ 0 and ε or r positive → §10.2; admissible weighted balanced separators → §4.1 and §10.2(a)–(b); per-vertex ε-total bound for edges → §10.2(b); residual components of bounded weight/size → §4.1; recursive cost → §10.1; explicit total bounds → §10.2. For W = 0 or r ≥ n the empty deletion supplies the boundary cases; for a heavy vertex the reweighting computation above supplies the edge step. R03 repairs the overview, not these detailed clauses.

Source independence: 20 source-backed passages compared with 5 source identities: ten source-backed sampled sections, the additional Mader locator, and nine further passages in §§4.2,4.3,6.1,6.2,6.3,7.3,8.1,8.3 and 9.1. No non-mathematically-forced copied passage or reused figure/table was found. Counting source incidences in the explicit Locator paragraphs, JLS has the largest share, 11 of 27. Its contents are §1 Introduction, §2 Preliminaries, §3 Proofs; the roadmap does not reproduce that arrangement. Layers 6–7 depend on the AST connecting lemma in Layer 5 and on the tree-decomposition facts; Layers 8–9 branch from Layer 1 and Layer 10 from §4.1. Their mathematics, not JLS's section order, forces the relevant sequences.

Research link: AST (1990) supplies excluded-minor vertex separators; Joret–Lochet–Seweryn (2023), Theorems 1–3, links edge separators to line-graph treewidth and graph product structure. Layers 8–9 generalize the merging estimates in OpenAI's formal tensor-diagonal development. These connections are stated in the sources and the README's consumer paragraph.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI merging/partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's publication header and reference [1]. Native graph and permutation APIs supply its lowest layer.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). This is a design with no `Suggested.lean`; no imports, `#check @name` output, one-tactic Lean probes or warning count can be certified.
- AST's theorem/section text was read in the author's copy, but its numbered PDF positions could not be certified as printed page numbers. The journal version was not read; no equivalence of its numbering with the author copy is asserted. The theorem and section locators above are the verified locators. The author-copy text is available at [AST's author-hosted PDF](https://web.math.princeton.edu/~nalon/PDFS/spr.pdf).
- The author's exact random runs in §§8.2–8.3 and the supplier contract are not reproducible from the design, which records no seed or samples. The exhaustive tests above are independent evidence, not a certification of those historical counts.
- Personal-authorship comparison: the brief identifies no original pull-request author for this new design. The cited mathematical authors and OpenAI source owner are visible, but an author-name match cannot be determined from the provided identity information.

## Source issues

- **Error** in JLS at Lemma 7, proof, printed p. 5: the source says a tree in the line graph yields a tree with precisely those original edges; it should be a connected edge set, followed by a spanning tree; affects the proof.
- **Misprint** in JLS at Theorem 1, proof, printed p. 8: the source says Fact 5(iii) places an incident-edge clique in a bag; it should be Fact 5(i); affects nothing.

## For the human reviewers

- The six OAI26lib files are public formalization text rather than refereed publications. No Lean file is present here, so reuse of formal declarations cannot yet be assessed; check attribution/licence if the package copies code rather than independently stating its targets.
- The original design author's identity was not supplied, so the personal-authorship comparison remains unverified. Source owners are recorded in `packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml`.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f37b8a98046f33c5d7cecff037ee23da17b30c2e", "job": "REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
