<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41167#issuecomment-7910946574 -->
Review (codex) of d356df5

Verdict: needs_changes

**Source independence:** 18 passages compared with 5 sources; no non-forced copied expression or reused source material found; largest share JLS, 11 of 27 locator incidences; contents compared with JLS: independent.

**Research link:** AST (1990) supplies excluded-minor vertex separators. Joret–Lochet–Seweryn (2023), Theorems 1–3, connects edge separators with line-graph treewidth and product structure. Layers 8–9 generalize merging estimates from OpenAI's tensor-diagonal formal development. These links are supported by the opened sources and the README's consumer paragraph.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI merging/partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph and permutation APIs supply its lowest layer.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The rotation-genus argument still consumes a PlanarMaps section that has not been supplied.

   An implementer cannot obtain the general deletion and contraction theorem from the cited supplier. In `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`, §3.1, lines 282 and 292, and §3.3, lines 345–353, consume PlanarMaps §1.8. The supplier contract, lines 1137–1160, describes it, but this package contains neither `additions.json` nor an addition unit. On main, `TauCetiRoadmap/PlanarMaps/README.md` ends its numbered Layer 1 units with §1.7 at line 465, followed by Examples at 502 and Dependencies at 509. The head of revision #7229 likewise ends with §1.7, at line 469; it has no §1.8. The structured plan still uses `gap:map-edge-deletion-contraction` at lines 331 and 435.

   Re-raised: F01. Adding the prerequisites to the prose contract is useful, but it does not supply the cited section. The previous repair's staging objection does not satisfy this review's explicit rule that a gap is blocking at this stage. Install the general unit as `packages/EdgeSeparatorsOfMinorSparseGraphs/additions/map-edge-deletion-contraction.md`, registered in `additions.json`, at the end of PlanarMaps' “Layer 1: combinatorial maps”, under §1.8; include the supplier signatures where required, and cite the installed unit. Its Needs line should name PlanarMaps §§1.1–1.2 and the two transposition declarations already specified. No change of the mathematical formulas is requested: the single edge gives deletion and contraction face count zero and genus zero, and the triangle gives face counts one and two, respectively, with genus zero in both cases. The additional finite checks below support these formulas.

2. **F02** (P2) The structured plan still assigns treewidth one to the singleton path.

   The plan's test contradicts both its own preceding value and the repaired README. In target 6.1 of `packages/EdgeSeparatorsOfMinorSparseGraphs/design/plan.json`, line 826, the test says “tw(K1) = 0, tw(K2) = 1, paths have treewidth 1”. The path on one vertex is K₁; its singleton bag has width zero. Thus this instance gives treewidth 0, not 1. The README already restricts its path statement to “n ≥ 2” in §6.1, line 623, and the repaired tree Check in §6.2, line 642, correctly separates K₁.

   Change only the last clause of that plan test to “paths on at least two vertices have treewidth 1”. The one-vertex and two-vertex paths then give 0 and 1, respectively. This is the remaining occurrence of the pattern behind previous F05, rather than a failure of the repair to README §6.2.

3. **F03** (P2) The strict forest edge bound in §1.4 needs a nonempty vertex set.

   The sentence used in the forest argument is false for an allowed quotient. In `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`, §1.4, line 165, “An acyclic graph has fewer edges than vertices” includes the empty graph: its two counts are zero, so the asserted inequality is 0 < 0. The connected family S = ∅ is allowed by §1.1 and gives exactly this quotient. The cited declaration, `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, explicitly requires `[Nonempty V]` at `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:501`; the supplier description in the README, line 1104, already records that restriction correctly.

   Replace that sentence by: “A nonempty acyclic quotient has fewer edges than vertices; for the empty quotient the required inequality is 0 ≤ 0.” This preserves the forest theorem, its generality, and the intended proof. It gives 0 ≤ 0 for S = ∅ and 0 < 1 for a singleton quotient.

**Summary.** The design needs changes because the general map-surgery supplier is still absent. The repairs correct the union, weight, distance, partition and numerical statements, but the singleton-path error survives in the structured plan, and a forest proof sentence omits the empty case. There are three P2 findings, no small corrections and no format notes.

## Verified sound

I read the 33 numbered sections, their Needs lines, the structured plan and the five-entry source manifest. The earlier adversarial table has computed values for every numbered section; those values are retained as evidence for unchanged material, not described as new executions. This round independently rechecked all fifteen seeded targets, every changed mathematical passage, the remaining occurrences of the repaired patterns, and the headline/downstream clauses. There were no maintainer notes to adjudicate. The design and source manifest are unchanged by this review.

The pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, matching `design/plan.json`. This is a new roadmap, not a second copy of a roadmap on main. Its generality remains finite native multigraphs, loops and parallel edges allowed, simple quotients, nonnegative real weights, and general merging constants. The finite greedy and recursive arguments establish existence; the targets do not request implementations or complexity results. No route-specific restriction, copied non-forced passage, sorry'd data, `set_option`, or machine path was found in the design.

**Previous findings and repairs.** The quoted words in this table are the present design, not quotations from a source.

| previous remark | status | repaired passage and verification |
|---|---|---|
| F01, absent supplier | partly repaired | The contract at README line 1152 now says “The section rests on PlanarMaps §§1.1–1.2 and these two Tau Ceti lemmas, and nothing else.” The prerequisites resolve; the section itself still does not exist. R01. |
| F02, incompatible union | repaired | §1.3, line 130: “with disjoint vertex sets and disjoint edge sets”. `Graph.Compatible.of_disjoint_edgeSet` supplies compatibility. Distinct edge tags yield two edges on four vertices; a shared edge tag yields incompatible link predicates. |
| F03, overview weights | repaired | Overview line 11: “Let t ≥ 3” and “no vertex weighs more than half the total”; line 13: “reals β, γ ≥ 0 and ε > 0” and “no vertex more than ε times the total”. The plan's 10.2(b) also carries the admissible-weight assumption. A weight-one singleton is excluded when ε = 1/2; a zero-weight singleton satisfies the hypotheses and needs no cut. |
| F04, truncated distance | repaired | §5.1, line 490: “one more than the least extended distance `SimpleGraph.edist`” and “∞ when there is no such path”. The new Needs line names the extended-distance API. On isolated u,v the distance to v is ∞, whereas the old natural distance is 0. |
| F05, treewidth of K₁ | partly repaired | §6.2, line 642: “A tree with at least two vertices has treewidth 1” and “The tree K₁ has treewidth 0”. That Check and plan target 6.2 are repaired; the same singleton error remains in plan target 6.1, R02. |
| F06, empty new part | repaired | §6.3, line 657: “Let X ⊆ V(G) be nonempty” and a partition of “G[V(G) ∖ X]”. Line 666 uses the empty partition when n = 0. X = ∅ is now rejected, and adding an isolated singleton gives two legitimate parts. The use in §7.3 has nonempty E_i and satisfies the adjacency condition. |
| F07, rounded decay bound | repaired | §9.2, line 943: “< 0.36777”. At c = 200 the value is 0.367764448898611738… < 0.36777; c = 1 gives 0.343608915805816650…. The plan uses the corrected bound too. |
| C01, empty labels | repaired | §1.1, line 103: “weakens this one inequality” and “still rejects K₄, through T⁺ itself”. T gives 6 ≤ 6 under the alternative; T⁺ gives 6 > 4. Removing empty labels proves equivalence for c ≥ 0. |
| C02, acceptance coverage | repaired | Conventions line 60 now includes “7.1, 7.4, 9.2 and 10.2(a)–(c)”. |
| C03, minor-model namespace | repaired | Conventions line 61 says “in this roadmap's own namespace” and preserves §11.3's ownership. The four named fields agree with `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/Suggested.lean:739`. |
| N01, process prose | repaired | The consumer descriptions at lines 1050–1052 state mathematical uses directly. The surface-comparison sentence at line 1089 no longer describes the review or merge status. |

**Seeded source sample.** All fifteen targets are accounted for. “Authored” means that the design supplies its own statement and derivation and does not claim that a source contains that exact generalization. AST's theorem/section locators were read; its parenthetical page numbers could not be certified as printed pagination, as explained under Not verifiable.

| sampled target | text opened at the locator | result |
|---|---|---|
| 1.1 Connected families and minor-sparsity | OAI26lib, `SeparatorSpec.lean`, `Map.arcs`, `Map.Sparse`, lines 38–48 | Ordered arcs count each simple quotient edge twice, turning 200 into 100. Restricting to occupied labels gives the design's form. The repaired empty-label explanation is correct. |
| 1.3 Operations | Authored; native compatibility and union definitions at the pin | Connected families split across vertex-disjoint components. Summing the two inequalities gives c(s+k+k′), with no sign change. The added edge-disjointness hypothesis supplies the native union. The apex and ceiling arguments hold under their stated restrictions. |
| 2.2 The order t√(ln t) | AKS, Theorem 1, printed p. 1; Lemma 2, pp. 1–2; proof, pp. 2–3, lines 18–34, 44–135 | The large-parameter quantifiers, minimum degree N/6, domination error, 3.1√ln N, six components and density normalization match. The design retains the asymptotic threshold rather than claiming the consequence for small t. |
| 3.2 Euler's edge bound | Authored; PlanarMaps §1.1, lines 212–215, and §3.1's formula | Face-degree sum is 2e. Removing the isolated and one-edge components gives the stated all-graph inequality; connected n ≥ 3 gives the sharper bounds. R01 affects the upstream genus supplier. |
| 4.1 Weights, flaps and balanced separators | AST §1, flap paragraph and Proposition 1.3, lines 93–105; JLS proof of Theorem 1, printed p. 8, lines 375–389 | Half-total convention, nonnegative weights and the weighted-tree centroid agree. Scaling requires a positive factor; W = 0 is handled directly. |
| 4.2 Passages | AST remark before Proposition 1.3, §1, lines 93–100; JLS introduction, printed p. 1 | The separation assertion has the 2/3 balance used by AST. The authored edge conversions preserve the necessary condition on deleted vertices' weights. |
| 4.3 Stars and isoperimetry | JLS introduction, printed p. 1, lines 50–54; Corollary 4 proof, printed p. 3, lines 141–152 | The star cut is ⌈n/2⌉. Choosing n/3 ≤ \|S\| ≤ n/2 gives exactly h(G) ≤ 3\|F\|/n with the pinned boundary convention. |
| 5.2 Havens and complete minors | AST Theorem 1.5 and §3 proof, lines 141–153 and 248–316 | The haven domain uses ≤ κ, the covey conditions and potential agree, and the order estimates fit. The design supplies the k = 0 singleton step explicitly. |
| 6.1 Tree decompositions and treewidth | JLS §2, printed p. 4, definition and Fact 5(i)–(iv), lines 176–204 | Vertex/edge coverage and connected occurrence sets give the usual decomposition. Width through bag cardinalities supplies the stated empty-graph convention. The generic facts and README values agree; R02 concerns the plan's path test. |
| 7.1 Edge separators from vertex separators | AST Proposition 1.3, §1, lines 101–105, plus authored §4.2(a) | Passing through a vertex separator gives Δh^(3/2)√n with the per-vertex half-total condition. This is an authored corollary, not attributed as AST's own edge theorem. |
| 7.4 The edge separator theorem | JLS Theorem 1, printed p. 2, lines 83–93; proof, p. 8, lines 366–390 | The floor encloses the root plus Δ. Admissible normalized weights give the positive-total case; W = 0 is trivial. The forest endpoint t = 3 is justified directly by the centroid argument. |
| 7.5 Rotation genus, planar forms and isoperimetry | Authored genus substitution; JLS Corollary 4 proof, printed p. 3 | The explicit h(G) bound is the same cut/size argument, with n ≥ 2. The genus specialization uses §3.4 and remains subject to R01. |
| 8.2 The merged partition | OAI26lib, `SeparatorProgress.lean`, `Step.led`, `Step.load_le`, `Step.cross_le`, lines 109–140, 222–253, 312–322 | The source fixes C = 1024. The design derives general C and the stronger undirected cut estimate explicitly; idempotence makes the charged unordered pairs distinct. |
| 9.1 Iteration | OAI26lib, `SeparatorProgress.lean`, `decay`, `iterates`, lines 363–420 | The source's fixed constants and dart counts are correctly distinguished. The design's general recurrence and geometric sum give its stated bound, including C = 1,c = 0 and R = 0. |
| 9.2 The partition theorem | OAI26lib, `SeparatorProgress.lean`, `iterates`; `SeparatorSpec.lean`, `Cut`, lines 74–78 | The source has Δ = 4 and directed cuts. The design's general Δ and explicit constants follow from §9.1; the partition is chosen before k. The repaired decimal bound is valid. |

Five further wording comparisons were made in §§1.2, 2.1, 5.1, 6.3 and 7.2. In particular, [Diestel6Ch7, Proposition 7.2.1, printed pp. 185–186](https://www.math.uni-hamburg.de/%68ome/diestel/books/graph.theory/preview/Ch7.pdf) supports the exponential average-degree threshold; the source was fetched through the source service and read on the same author-hosted PDF after the local extractor failed. AST Lemma 2.1 explicitly uses infinity for unreachable vertices. JLS §2 supports the nonempty graph-partition convention, and Lemma 7's proof permits the isolated-vertex extension and requires taking a spanning tree of the connected original edge set. No source was flagged as unverified in the design; the five cited works each retain one manifest key.

**Adversarial computations.** The following table covers the sample, headline statements, repaired passages and findings. Finite tests are witnesses for conventions and boundaries, not proofs of the universal theorems. New exhaustive probes covered 2,994 connected merging cases: all simple graphs on 0–4 vertices, all connected set partitions plus one empty label, C in {1,2,4}, Q in {1,2}; progress was checked at c = 1,3 with the least nonnegative admissible k. They checked connectivity, load bounds and both progress inequalities. Separately, all permutations of the paired dart sets with 1–3 edges gave 1,105 non-loop edge cases; deletion and contraction each satisfied both first-return identities, the face formulas and the genus bounds.

| statement | instances tried | computed values on each side | result | change |
|---|---|---|---|---|
| Repaired overview, edge weights | K₁, w = 1 or 0; ε = 1/2 | 1 > W/2 = εW = 1/2 excludes the obstruction; w = 0 gives cut 0 and component weight 0 ≤ 0 | holds with repaired hypotheses | none |
| 1.1 sparsity and empty labels | five parallel edges plus a loop on two vertices; K₄ on six labels | quotient edges 1 ≤ (1/2)·2 = 1, while multiplicity would give 5 > 1; K₄: 6 > 4, alternative on all labels 6 ≤ 6, alternative on occupied labels 6 > 4 | correct definition and repaired Check | none |
| 1.2 minor form | C₅ with branch sizes 1,1,3; K₄ versus K₅ | quotient K₃ has 3 = 1·3 edges; 5 disjoint nonempty sets cannot fit into 4 vertices | both directions use the same connected-family count | none |
| 1.3 disjoint unions | two edges with shared or distinct identities; two K₄ | shared e: link(e,0,1) is true/false in the two graphs; tagged union 2 = (1/2)·4; two K₄: 12 ≤ 8+4, but 12 > 8+2 | repaired compatibility and additive k hold | none |
| 1.3 vertex deletion and integer constants | C₅ plus apex; c = −1,k = 0 on empty graph | wheel 10 ≤ (1+1)·6 = 12 and 10 > 6; empty graph 0 ≤ −1·0 = 0 and 0 ≤ ⌈−1⌉·0 = 0 | nonnegative restrictions suffice where stated; natural ceiling is harmless here | none |
| 1.4 forest proof sentence | empty quotient; singleton quotient | strict claim gives 0 < 0, false; repaired cases give 0 ≤ 0 and 0 < 1 | sentence false, theorem unaffected | R03 |
| 2.1 Mader headline | P₅; C₅; K₅ at t = 5 | 4 < 5; 5 = 5 and a K₃ model; 10 < 4·5 = 20 despite own K₅ model | sufficient threshold, not converse | none |
| 2.2 arithmetic | t = 3,4,5,10,100,100000 | d = 63,95,127,304,4292,6786141; ratios d/(10√ln d) = 3.0951,4.4518,5.7702,12.7142,148.4019,171101.2146, each ≥ t; each d ≤ t⁴ | correct numerical consequence; no assertion these exceed d₀ | none |
| 3.1 rotation convention | K₂; edgeless n; invalid identity on K₁,₃ | 2Γ = 2−2+1−1 = 0; 2n−n−n = 0; invalid identity gives 2−4+3−3 = −2 | isolated correction and one-cycle condition matter | R01 for supply |
| 3.2 Euler bounds | K₄ at genus 0; K₅; K₃,₃; K₂ | 6 = 3·4−6; 10 > 9; 9 > 2·6−4 = 8; K₂ gives 1 > 0 in excluded small-n bound but 1 ≤ 6 in general bound | correct stated hypotheses | none |
| 3.4 genus-sparsity headline | g = 0,1,2; K₇ at g = 1 | excluded h = 5,8,9; products (h−3)(h−4) = 2,20,30 > 0,12,24; K₇ has 21 = 3·7−6+6 | strict threshold correct | R01 for upstream supply |
| 4.1 weights and centroid | edge weights (1,0); uniform P₅ | deleting heavy end leaves 0 ≤ 1/2; deleting light end leaves 1 > 1/2; middle of P₅ leaves 2,2 ≤ 2.5, neighbour leaves 3 > 2.5 | positive and negative controls | none |
| 4.2 conversions and separation | uniform K₃; weighted edge | separation at X={a} has side weights 2,0 ≤ 2; residual flap 2 > 1.5; weighted edge always retains a weight-1 component > 0.5 after edge deletion | 2/3 differs from 1/2; admissibility necessary | none |
| 4.3 stars and isoperimetry | K₁,₃; K₄; K₂ | exhaustive minimum edge cuts 2,4,1; isoperimetry 1,2,1 ≤ 1.5,3,1.5 | normalizations correct | none |
| 5.1 repaired distance route | isolated u,v, r=1; P₄ endpoints, r=2.5; A₁ empty | d(v)=∞, no connecting set, Z=∅ gives 0 ≤ 2; P₄ endpoint d=4 > 2.5, three layers of size 1 ≤ 4/2.5=1.6; empty A₁ gives d≡∞ and cut 0 | unreachable and nonintegral-r cases work | none |
| 5.2 haven/covey | edgeless graph; K₃, h=1 | edgeless β(∅)={u} would force nonempty β({u}) ⊆ ∅; on K₃ the potential changes from 2(3+3)=12 to 1+2(2+3)=11 after adding one singleton | obstruction and decreasing potential agree | none |
| 5.3 AST headline | empty graph, h=1; uniform K₂, h=3 | empty separator 0 ≤ 0; one vertex suffices in K₂, 1 ≤ 3√6 = 7.348… | correct boundary and nontrivial instance | none |
| 6.1 decomposition and plan test | K₁,K₂,K₃,K₄; edge bags of K₃ on a path | minimum bag sizes 1,2,3,4 give widths 0,1,2,3; three two-vertex bags disconnect one vertex's occurrence set; singleton path has 0 ≠ 1 | README sound; plan test false | R02 |
| 6.2 repaired tree Check | K₁; P₃ | widths 0,1; bag bounds 1,2 versus centroid bounds 1,1 | corrected split is sound | none |
| 6.3 repaired extension | X=∅; K₁ plus an isolated new vertex; empty graph | ∅ violates \|X\|≥1; two singleton parts have size 1 and host K₂ of width 1; empty partition has 0 parts and width 0 | nonempty and empty cases now agree | none |
| 7.1 edge conversion headline | K₁,₃, h=3; loops-only graph | minimum cut 2 ≤ 3·3^(3/2)·2 = 31.1769…; loops-only cut 0 = Δh^(3/2)√n at Δ=0 | loop and degree conventions agree | none |
| 7.4 JLS headline | K₁,₁₀₀, t=3; W=0 | required cut 51 ≤ 2·100 = 200; incorrect placement of Δ gives 20 < 51; zero weights require cut 0 | exact formula and scaling correct | none |
| 7.5 genus and isoperimetry | K₄,g=0,t=5 | vertex bound 22.3607… versus optimum 2; simple edge bound 4⌊√72+3⌋=44 versus optimum 4; isoperimetric bound 27 versus value 2 | correct specialization | R01 for genus supply |
| 8.2 merged partition | singleton P₃, C=4,Q=1, plus empty label | loads 2,3,2,0; merged load 3 ≤ 7 ≤ 15 at centre; cut identity 0+2=2; empty label stays fixed | holds | none |
| 8.3 progress | singleton P₃,C=2,Q=1,c=1,k=0,M=3 | x=y=x_c=2; first inequality 4 ≤ 7; second 8 ≤ 11 | holds | none |
| 9.1 iteration | P₃,C=4,Q=1,c=1,R=1,k=0; C=1,c=0; R=0 | λ=7/8,K=15, cut 0 ≤ 7/4+3/2=3.25; C=1,c=0 gives λ=0 and sparsity forces e=0; R=0 keeps e(P)=e(G) | boundary denominators and geometric sum valid | none |
| 9.2 partition headline and decay | c=3,Δ=4,a=10; Δ=0; c=200 | b=6,R=144,K=41·13^144; Δ=0 gives b=R=0,K=1, cut 0; endpoint decay 0.367764448898611738… < 0.36777 | corrected bound and uniformity in k hold | none |
| 10.2 division headline | P₄,r=2,β=1,γ=0; edge weights (3,1),ε=3/4; W=0 | one middle-edge cut leaves sizes 2,2; 1 ≤ (2+√2)4/√2 = 9.65685…; heavy reweighting is (1,1), residual original weights 3,1 ≤ εW=3; W=0 needs cut 0 | weighted and size clauses fit | none |
| Proposed PlanarMaps §1.8 | K₂; triangle; paired dart sets with ≤3 edges | K₂: deletion F=1+1−2=0, contraction F=1−1=0, all genera 0; triangle F=2→1 or 2→2, genus 0→0; 1105/1105 cases pass each operation | formulas consistent, supplier absent | R01 |

**Pinned library and ownership audit.** I opened the following definitions or theorem signatures. The native `Graph` carries actual vertex and edge sets and unique unordered endpoints; it does not impose finiteness, simplicity or looplessness. The design adds finite actual sets, and counts only non-loop edge identities. `Graph.Connected` excludes the empty graph. These distinctions are used in the computations above.

| object | declarations opened at the pins | verified content |
|---|---|---|
| multigraphs and simplification | `Graph`, `Mathlib/Combinatorics/Graph/Basic.lean:90`; `Graph.toSimpleGraph`, `Graph.ofSimpleGraph`, `Graph.toSimpleGraphOfSimpleGraphIso`, `Mathlib/Combinatorics/Graph/Simple.lean:101,120,133` | Native incidence carrier; actual-vertex simplification; comparison isomorphism. |
| compatibility and union | `Graph.Compatible`, `Graph.Compatible.of_disjoint_edgeSet`, Basic.lean:428,455; `Graph.Compatible.union`, `TauCeti/Combinatorics/Graph/Union.lean:39` | Shared edges must have identical links; edge-disjointness supplies the condition; union uses disjunction of links. |
| deletions and edge cuts | `Graph.deleteEdges`, `Graph.deleteVerts`, `Mathlib/Combinatorics/Graph/Delete.lean:99,176`; `Graph.edgeCut`, `Mathlib/Combinatorics/Graph/Connected/EdgeCut.lean:35` | Edge deletion preserves vertices; the cut condition counts crossing edges, never loops. |
| connectedness and bridges | `Graph.Connected`, `Graph.connected_iff_toSimpleGraph_connected`, `TauCeti/Combinatorics/Graph/Connectivity/Component.lean:98,464`; `Graph.toSimpleGraph_reachable_iff`, `Connectivity/Walk/OfSimpleGraph.lean:462`; `Graph.toSimpleGraphDeleteVertsIso`, `TauCeti/Combinatorics/Graph/Delete.lean:148` | Nonempty connectedness and its simplification/deletion transport. |
| degrees | `Graph.nonloopIncidenceCount`, `TauCeti/Combinatorics/Graph/Incidence/Basic.lean:81` | Cardinality of incidence set minus loop set; parallel edge identities remain distinct. |
| trees and distance | `SimpleGraph.IsTree`, `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:56,501`; `SimpleGraph.edist`, `edist_eq_top_of_not_reachable`, `exists_walk_of_edist_eq_coe`, `Metric.lean:54,86,115` | Connected acyclic trees; strict forest bound needs nonemptiness; unreachable extended distance is top; finite distance is attained by a walk. |
| graph and permutation carriers | `SimpleGraph.Dart`, `Dart.symm`, `Mathlib/Combinatorics/SimpleGraph/Dart.lean:31,96`; `SimpleGraph.lineGraph`, `LineGraph.lean:37`; `SimpleGraph.cycleGraph`, `CycleGraph.lean:33`; `Equiv.Perm.SameCycle`, `Mathlib/GroupTheory/Perm/Cycle/Basic.lean:54` | Darts are adjacent ordered pairs; line-graph vertices are edges; the cycle graph is empty for n=0,1; cycle relation uses integer powers. |
| orbit and Euler counts | `TauCeti.orbitCount`, `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean:120`; `TauCeti.PermutationTriple.even_eulerChar`, `eulerChar_le_two_mul_card_monodromyOrbits`, `TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean:112,137` | Fixed points are counted as cycles; parity and component Euler bound support total genus. |
| transpositions | `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle`, `orbitCount_mul_swap_of_sameCycle`, `TauCeti/GroupTheory/Perm/SwapFactors.lean:371,396` | Different cycles merge; distinct points on one cycle split it. |
| expansion | `SimpleGraph.isoperimetricConstant`, `isoperimetricConstant_le`, `TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean:225,244` | Infimum over nonempty finite S with 2\|S\|≤n, using one crossing boundary. |
| probability | `ProbabilityTheory.uniformOn`, `Mathlib/Probability/UniformOn.lean:60`; `iIndepFun_pi`, `Probability/Independence/Basic.lean:893`; `measure_sum_ge_le_of_iIndepFun`, `hasSubgaussianMGF_of_mem_Icc`, `Probability/Moments/SubGaussian.lean:771,850` | Product-coordinate independence and centered bounded-variable estimates; finite sampling supplies measurability and integrability. |
| scalar estimates | `MeasureTheory.mul_meas_ge_le_integral_of_nonneg`, `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean:1183`; `measure_biUnion_finset_le`, `MeasureTheory/OuterMeasure/Basic.lean:78`; `Real.one_sub_le_exp_neg`, `Analysis/Complex/Exponential.lean:667`; `Real.exp_neg_one_lt_half`, `Analysis/Complex/ExponentialBounds.lean:71`; `Real.sum_sqrt_mul_sqrt_le`, `Analysis/Real/Sqrt.lean:505` | Markov, finite union bound, exponential decay, and Cauchy–Schwarz with nonnegative inputs. |

Object searches in the pinned combinatorics libraries and the roadmap search found no existing minor-sparsity, balanced excluded-minor separator or tree-decomposition API replacing these targets. Minor models remain owned by LaplacianSpectraAndSpanningTrees §11.3; its Lean fields were inspected at `TauCetiRoadmap/LaplacianSpectraAndSpanningTrees/Suggested.lean:739–747`. The fixed-graph rotation predicate specializes the dart-map carrier of PlanarMaps. The proposed general map surgery belongs there, rather than becoming a second map library here.

The closest scopes were read on main and, where applicable, at the supplied open heads. PerfectAndChordalGraphs excludes tree decompositions and treewidth (`TauCetiRoadmap/PerfectAndChordalGraphs/README.md:490–495`; #7215, corresponding scope paragraph). GraphConnectivityAndFlows excludes treewidth and general contractions at README:2190. SurfaceTopology #271, README Layers 2 and 5, concerns surface realization and rotation systems on multigraph presentations; no surface-realization theorem is consumed here. UniformInfinitePlanarTriangulation's README:1123–1163 owns local maps, probability and peeling, and imports finite maps from PlanarMaps; its first-return submap operation is not the any-genus face/genus surgery theorem. StrongPerfectGraphTheorem's README:2557–2596 concerns Berge and perfect-graph decompositions. SpanningTreesAndShortestPaths #5447, README:804–860, owns forest exchange, shortest paths and tree enumeration. NowhereZeroFlowsAndCycleDoubleCovers #3515, README:206–215, owns flows and cycle covers. None of those scopes owns the balanced minor-sparse separator, merging or treewidth targets here.

The open revisions #5447 and #7229 retain the cited existing minor and map sections. No dropped supplier id, dependence on revision-only numbering, conflicting second copy, or competing addition of §1.8 was verified. The board-package index was read before making the absence checks.

Overlap check: read SurfaceTopology, PerfectAndChordalGraphs, LaplacianSpectraAndSpanningTrees, SpanningTreesAndShortestPaths, NowhereZeroFlowsAndCycleDoubleCovers, GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation and StrongPerfectGraphTheorem; minors → LaplacianSpectraAndSpanningTrees §11.3; native connectivity/cuts → GraphConnectivityAndFlows §§1.1–1.2; finite dart maps → PlanarMaps §§1.1–1.2; surface realization → SurfaceTopology; treewidth and balanced minor-sparse separators/merging → this roadmap. The results/headings closest-roadmap list was empty.

**Supplier sections.** Each Needs citation was resolved against main, with the supplied open revisions checked for drift. Repeated scope/contract citations have the same resolution. The final rows also check the newly spelled-out prerequisites and the root-deletion comparison of the proposed unit.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes, README:241 | yes | connected sets, components, isomorphisms |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, README:976 | yes | branch sets, transitivity, injective maps |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes, README:241 | yes | compatible native union; the repair supplies compatibility |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes, README:976 | yes | K₃ minor iff cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes, README:976 | yes | minor composition and cycle base case |
| 3.1 | PlanarMaps §1.1 | yes, README:202 | yes | map cells, underlying multigraph, σα convention |
| 3.1 | PlanarMaps §1.2 | yes, README:262 | yes | parity, Euler bound, connected genus |
| 3.1 | PlanarMaps §1.8 | no, main and #7229 | no | R01 |
| 3.2 | PlanarMaps §1.1 | yes, README:202 | yes | face-degree sum |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, README:976 | yes | finite minors in elementary steps |
| 3.3 | PlanarMaps §1.8 | no, main and #7229 | no | R01 |
| 4.1 | GraphConnectivityAndFlows §1.1 | yes, README:241 | yes | components and simplification |
| 4.1 | GraphConnectivityAndFlows §1.2 | yes, README:342 | yes | cuts and deletion |
| 4.3 | ExpanderGraphs §1.1 | yes, README:120 | yes | isoperimetric constant and admissible-set bound |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, README:976 | yes | excluded H implies excluded K_h |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, README:976 | yes | induced-subgraph closure of minor exclusion |
| proposed supplier contract | PlanarMaps §1.1 | yes, README:202 | yes | arbitrary finite map permutations and cells |
| proposed supplier contract | PlanarMaps §1.2 | yes, README:262 | yes | Euler characteristic, parity and component bound |
| scope/contract comparison | PlanarMaps §3.5 | yes, README:1064 | yes, for its stated disk specialization | next surviving dart is the first-return rotation; this is not general contraction |

The merge-order command returned:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 224 edges, 0 problem(s)
```

The section command returned:

```text
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:292: PlanarMaps §1.8: not in the README
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:353: PlanarMaps §1.8: not in the README
sections: 2 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The two unresolved citations are one missing supplier issue, R01, not two findings. All 33 numbered sections carry Needs lines. Absence from the merge order at design stage is not a defect.

**Headline acceptance coverage.** The overview and end sections give seven headline groups: Mader minor-sparsity (§2.1); genus minor-sparsity/excluded orders (§3.4); AST weighted vertex separators (§5.3); the degree-times-AST edge bound (§7.1); JLS edge separators (§7.4); bounded connected partitions (§9.2); and weighted/size recursive division (§10.2). Conventions line 60 now includes all of them. Their conclusions use native finite graphs, weights, permutations and finite sets with simple local predicates. The planned local minor-model encoding preserves the supplier's ownership and namespace separation.

No `Suggested.lean` is present in this design deliverable. Thus there are zero sorried declarations to probe for padding, no import header or binder scope to elaborate, and no existing module docstring to audit for missing statements. These package-stage tests are not falsely reported as passed. The design's acceptance coverage is now complete; the actual signatures remain to be reviewed when written. The README's code-font names resolve to libraries or named supplier APIs, including the explicitly described local copy of the minor-model fields. No undeclared acceptance-test theorem name is presented as already implemented here.

Downstream use: JLS weighted edge separator (overview and §7.4), 7 clauses: finite simple graph → Conventions and Mathlib `SimpleGraph`; t ≥ 3 and excluded K_t → §§1.2,7.4 and LaplacianSpectraAndSpanningTrees §11.3; m and Δ → Conventions; nonnegative weight and total → §4.1; per-vertex half-total bound → §7.4 and repaired overview; balanced residual components → §4.1; explicit floor bound → §§7.3–7.4. The zero-edge and zero-weight cases have empty cuts.

Downstream use: connected partition theorem (overview, §9.2 and the named Part III consumer), 7 clauses: finite multigraph with actual edge counts → Conventions; c,a ≥ 1 and bounded Δ → §9.2; explicit b,R,K independent of k → §9.2; labelled rounds allowing empty parts → §8.1; connectedness and size control → §§8.2,9.1; sparsity for each k ≥ 0 → §§1.1–1.2; a·e(P) ≤ n+Kk/2 for the same partition → §§8.3,9.1–9.2. The consumer constants C=1024,c=100 satisfy C−2c=824>0; the conversion from undirected cuts to the source's dart counts remains explicitly outside this roadmap's comparison.

Downstream use: recursive division (overview and §10.2), 7 clauses: induced-hereditary finite graph class → §10.2; β,γ ≥ 0 and ε,r > 0 → §10.2; weighted balanced-separator assumptions → §§4.1,10.2(a)–(b); per-vertex ε-total bound for edges → §10.2(b); residual weight/size bounds → §§4.1,10.2; recursive cost → §10.1; explicit total bounds → §10.2. At W=0 or r≥n, delete nothing. The heavy-vertex reweighting isolates its positive weight from all other positive weight and justifies the edge recursion.

**Independence and scope.** The eighteen comparisons comprise the thirteen source-backed sampled sections and five further sections named above; §§1.3 and 3.2 are authored derivations instead. Shared short phrases were mathematical names or necessary hypotheses, not reproduced exposition. No figure, source table, exercise list or formal declaration was copied into a design file. The source with the largest share is JLS: 11 of the 27 source incidences in Locator paragraphs (AST 7, OAI26lib 6, AKS 2, Diestel6Ch7 1). Its sections are Introduction, Preliminaries, The proofs; the roadmap does not map its ten layers onto that arrangement. Layers 6–7 require the connecting and decomposition inputs, Layers 8–9 require the sparsity and merging estimates, and Layer 10 requires the separator definition and laminar count; these Needs lines explain the mathematical order.

Source independence: 18 passages compared with 5 sources; no non-forced copied expression or reused source material found; largest share JLS, 11 of 27 locator incidences; contents compared with JLS: independent.

Research link: AST (1990) supplies excluded-minor vertex separators. Joret–Lochet–Seweryn (2023), Theorems 1–3, connects edge separators with line-graph treewidth and product structure. Layers 8–9 generalize merging estimates from OpenAI's tensor-diagonal formal development. These links are supported by the opened sources and the README's consumer paragraph.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI merging/partition development's unrefereed status. The remaining subject is finite graph theory: JLS, Electronic Journal of Combinatorics 30(4) (2023), and AST, Journal of the American Mathematical Society 3(4) (1990), verified in JLS's header and reference [1]. Native graph and permutation APIs supply its lowest layer.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). There is no design-stage `Suggested.lean`; no warning count, `#check @name` output or one-tactic Lean result is claimed.
- AST's theorem and section text was read in the author's copy. Its page-position markers were not certified as printed page numbers. The journal version and agreement of its numbering with the author copy were not independently read.
- The historical random runs reported in §§8.2–8.3 and the proposed supplier contract have no seed or samples in the design. This review's finite enumerations are independent checks, not verification of those historical counts.
- The original design author's identity was not supplied, so comparison of that identity with the named source authors cannot be completed.
- No automatic check was set aside as a false positive. The local Diestel PDF extractor failed, but the theorem and printed running-page numbers were subsequently read from the same registered author-hosted source through the browser; this caused no remaining source gap.

## Source issues

- **Error** in JLS at Lemma 7, proof, printed p. 5: the source says a tree in the line graph yields a tree with precisely those original edges; it should be a connected edge set, followed by a spanning tree; affects the proof.
- **Misprint** in JLS at Theorem 1, proof, printed p. 8: the source says Fact 5(iii) places an incident-edge clique in a bag; it should be Fact 5(i); affects nothing.

## For the human reviewers

- The previous repair reported that design-stage editing could not create supplier addition files. PlanarMaps §1.8 remains absent. Arrange an addition-capable repair; the present review contract does not permit accepting the gap.
- OAI26lib is public formalization text. No Lean file is present here, so copied-declaration reuse cannot yet be assessed; check attribution and licence if package-stage code is adapted from it.
- The original design author's identity was not supplied; source-author matching remains unverified. The source owners are recorded in `packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml`.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d356df571fa019b073d536ed8b46075f671af5bd", "job": "REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
