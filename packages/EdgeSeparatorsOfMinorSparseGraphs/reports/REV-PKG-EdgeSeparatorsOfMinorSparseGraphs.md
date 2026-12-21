<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41973#issuecomment-7928190498 -->
Review (codex) of 9a66f0d

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Graph separators are research combinatorics: JLS is Electronic Journal of Combinatorics 30(4) (2023), verified on its printed title page; AST is JAMS 3(4) (1990), verified in JLS’s bibliography and institutional publication metadata. The exact general constants of §9.2 and weighted division are locally derived, not the fixed-parameter OAI26lib statements. Decision 1 covers those formal statements, but whether it covers these extensions needs a maintainer’s decision.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 4 sources (AST, JLS, AKS, OAI26lib), with no copied non-forced prose identified; largest share JLS, appearing in 11 of 33 Locator paragraphs (paragraphs may cite more than one source). JLS’s three sections are Introduction, Preliminaries, Proofs, not the roadmap’s ten-layer organization. Its tree-decomposition inputs precede its line-graph argument because 7.3 explicitly needs 6.1/6.3; independent merging and division branches have their own dependencies. No table of source data or exercises was reused. Diestel wording was not tested because of the waiver.

**Research link:** AST (Alon–Seymour–Thomas, 1990) supplies the excluded-minor separator theorem; JLS (Joret–Lochet–Seweryn, 2023) develops its bounded-degree edge analogue via line graphs. AKS (Alon–Krivelevich–Sudakov, 2022 preprint) supplies the density input. These connections are stated and used in the README and supported by the opened sources.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The multigraph edge-separator headline is absent from the acceptance file.

   The finished roadmap could satisfy every theorem in the acceptance file without supplying one of its explicitly advertised headline bounds. The summary of `packages/EdgeSeparatorsOfMinorSparseGraphs/README.md`, line 14, and §7.1, line 708, promise a balanced edge separator of size at most Δ·h^(3/2)√n for a finite multigraph with bounded non-loop degree and no K_h minor, under the half-total-weight hypothesis. In `packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean`, line 183, `exists_balanced_edge_separator` instead takes a `SimpleGraph`, t ≥ 3, and the JLS bound. Neither it nor the vertex-separator theorem states the multigraph conclusion; the module docstring does not identify this headline as unavailable.

   Add the §7.1 theorem, using the existing definitions. The following type was elaborated successfully against precisely those definitions and the pins, with only the expected admission warning; no new carrier is needed:

   ```lean
   example {V E : Type*} (G : Graph V E) (hV : V(G).Finite) (hE : E(G).Finite)
       (h Δ : ℕ) (hh : 1 ≤ h)
       (hm : ¬ HasMinor G.toSimpleGraph (SimpleGraph.completeGraph (Fin h)))
       (hd : ∀ v ∈ V(G), G.nonloopIncidenceCount v ≤ Δ)
       (w : V → ℝ) (hw : ∀ v, 0 ≤ w v)
       (hb : ∀ v ∈ V(G), w v ≤ totalWeight G w / 2) :
       ∃ F ⊆ E(G), (F.ncard : ℝ) ≤ Δ * (h : ℝ) ^ (3 / 2 : ℝ) * Real.sqrt V(G).ncard ∧
         ComponentsWeighAtMost G w F (totalWeight G w / 2) := by sorry
   ```

   For a concrete distinction, two vertices joined by five parallel edges have Δ = 5, no K₃ minor, and require all five edges to be deleted under uniform weights. Their simplification has one edge: a theorem counting its deleted edges does not itself state the required multigraph bound. The added signature counts five edge identities and its bound is 5·3^(3/2)√2 ≈ 36.742.

2. **F02** (P2) The filed comparison with SurfaceTopology is no longer carried by name.

   A reader cannot recover the filed identification with the other roadmap’s actual planarity predicate. In the filed text, board issue 40679, §3(d) identifies genus zero with SurfaceTopology Layer 10’s `PlaneMap`, and identifies the planar specializations with `isPlanar_of_isMinor`, `edge_bound_of_isPlanar` and `not_isPlanar_K5`. The package replaces this at README line 308 with an unnamed comparison with “planarity defined by plane maps”; line 300 instead names PlanarMaps’ componentwise Euler-characteristic criterion. These are sound mathematics, but the specified cross-roadmap comparison and its citation have disappeared.

   The cited object still exists: pull request 271, `TauCetiRoadmap/SurfaceTopology/README.md`, Layer 10, lines 1730–1783 at its inspected head, defines faces including isolated vertices, `PlaneMap` by Euler characteristic twice the component count, and the three named results. Restore a short, explicit comparison with these definitions and results, including the distinction between its contraction-based minors and §1.2’s branch-set relation. Keep it a comparison outside the supplier and Needs lists: SurfaceTopology is explicitly prohibited as a supplier. No dependency on that roadmap’s proofs is needed to compare the displayed definitions. For two disjoint isolated vertices both conventions give F = 2 and χ = 4 = 2c; requiring χ = 2 would instead reject them. This preserves the filed identification while retaining the present independent proof route.

3. **F03** (P2) The filed specialization of iteration to the collection’s cut bound was dropped.

   The downstream reader loses the explicitly filed calculation connecting the general merging theorem to the port-map cut convention. The filed text, board issue 40679, §8’s Check, takes Δ = 4, C = 1024, c = 100, 2a ≤ Q, 4Q ≤ 2^b, R = 4096b and K ≥ 1025^R(4Q + 1), and derives 2a·e(P_R) ≤ n + Kk. README §9.1, line 953, retains only λ^4096 = 0.03995 < 1/16. The scope comparison, line 1133, explicitly says that the collection’s forms are not derived here. The omitted calculation is a filed mathematical statement, not just historical commentary.

   Restore that specialization beside the existing Check and qualify line 1133 accordingly. The derivation is short: §9.1 gives 2a·e(P_R) ≤ 4a·16^(−b)n + (100/824)(n + Kk); the filed hypotheses imply the claimed bound. At a = 1, Q = 2, b = 3, its coefficient on n is 4/4096 + 100/824 ≈ 0.122336 ≤ 1 and that on Kk is 100/824 ≈ 0.121359 ≤ 1. The factor two is essential because the collection counts cut darts. The source really uses these parameters: OAI26lib, SeparatorProgress.lean, `iterates`, lines 393–398 of its extraction, and SeparatorSpec.lean, `Cut.bound`, lines 74–78 of that extraction. This need not introduce another Lean headline or re-prove the source.

**Summary.** Possibly out of scope: the general partition constants are newly derived here, beyond the fixed-constant formal result covered by the maintainers’ decision. Changes are needed for three P2 findings: one missing Lean headline and two departures from the filed specification. The main Lean file elaborates, both dependency checks pass, and the recomputed genus distributions agree; there are no small corrections or format notes. The scope question is for the maintainers and does not determine this verdict.

## Verified sound

Read all ten layers, the definitions, routes and Checks, all 21 declarations of Suggested.lean, the proposed PlanarMaps §1.8 unit and its eight declarations, metadata, source manifest and all nine numbered sections of the filed text. No previous review or maintainer notes were supplied. No second copy of this roadmap on main was found. The package uses genuine definitions rather than admitted data, contains no `set_option`, and does not import another roadmap. The merging and division constructions are mathematical existence arguments; no executable algorithm or runtime is a target. `topic = "math.CO"` with `core = true` agrees with the repository’s filing rule for combinatorics.

The main file passed `lake env lean` from the pinned content checkout, with exactly ten warnings, all for `sorry`, and no errors. An independent file containing `#check @name` for every one of its 21 declarations also passed; no standing hypothesis disappeared. In particular the partition precedes the universal quantifier over k, the rotation-genus conclusion retains finite V(G), and the edge separator retains the half-total-weight hypothesis.

The one-tactic probe replaced each of the ten theorem admissions by alternatives using `simp`, `rfl`, `infer_instance` and `assumption`; all ten failed to close their goal. Reading the object-level library matches found no single named library theorem giving one of these complete headlines. There is no identified padding in Suggested.lean. These failed probes are not proofs of mathematical independence.

The whole PlanarMaps file plus the addition could not be elaborated because its existing BienaymeGaltonWatsonTrees import has no object file. A separate probe using the unchanged PlanarMaps carrier block through `IsPlanar`, its library imports, and the addition did elaborate: only `sorry` warnings. This verifies the new signatures on their intended carriers, but not every downstream importer. The addition’s id 1.8 follows the existing last Layer 1 unit 1.7; its content concerns maps of every genus and belongs in that layer.

Mechanical outputs:

```text
depcheck: 70 roadmaps, 253 edges, 0 problem(s)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check recognizes the supplied addition; there is no upward or cyclic dependency in the package’s current supply graph.

The following table records computed witnesses, including every seeded target and each headline. A successful instance checks a convention or boundary; it is not a substitute for the stated proof route.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 1.1 families and sparse quotient | five parallel edges plus a loop; K₅ and 100 isolates | quotient 1 ≤ (1/2)·2; subfamily 10 > 5 despite total n = 105 | multiplicity and subfamily controls distinguish wrong definitions | none |
| 1.2 minor form | C₅ branch sets of sizes 1,1,3; K₄ versus K₅ | quotient K₃ has 3 edges and 3 sets; 5 nonempty disjoint sets cannot fit into 4 vertices | directions agree | none |
| 1.3 union and apex | two K₄; wheel on six vertices | 12 ≤ 8+4, but 12 > 8+2; wheel 10 ≤ 2·6 but 10 > 6 | constants add; apex shift works | none |
| 1.4 complete graphs | K₁, K₅, K₆ | K₁ asks 0 ≤ c; K₅: 10 = 2·5; K₆: 15 > 2·6 | singleton also excludes negative c | none |
| 2.1 Mader | P₃, C₃; t = 3 | 2 < 3; 3 = 3, and C₃ is a K₃ model | density threshold separates examples | none |
| 2.2 density and logarithms | t = 3 and 10; empty graph | d = 63, ratio ≈3.095; d = 304 > 128; strict empty bound 0 < 0 is false | nonempty hypothesis retained; these do not test the unknown asymptotic threshold | none |
| 3.1 rotations | all rotations of K₄, K₃,₃, K₅ | genus counts (2,14), (0,40,24), (0,462,4974,2340) respectively | independently enumerated; agree exactly | none |
| 3.1 isolated vertices and wrong rotation | n isolates; identity on K₁,₃ darts | 2Γ = 2n−n−n = 0; wrong rotation gives 2−4+3−3 = −2 | one-cycle condition excludes wrong model | none |
| 3.2 Euler | K₄, K₅, K₃,₃, K₂ | 6 = 6; 10 > 9; 9 > 8 triangle-free; 1 > 0 at n = 2 | n ≥ 3 and simple-graph hypotheses matter | none |
| 3.3 minors | C₅ to C₃; contract an edge of K₃,₃ | genus 0 to 0; contracted graph has n = 5, m = 8, meeting planar bound 8 ≤ 9 | compatible with monotonicity | none |
| 3.4 excluded complete order | g = 0,1,2 | h = 5,8,9; products 2 > 0, 20 > 12, 30 > 24; h = 7 at g = 1 gives 12 = 12 | strict inequality required | none |
| 3.1 filed planarity comparison | two isolated vertices | χ = 2−0+2 = 4 = 2·2, versus incorrect χ = 2 | predicates agree on disconnected control | R02 restores named comparison |
| 4.1 weights and centroid | edge weights (1,0); P₅ uniform | deleting heavy vertex leaves 0 ≤ 1/2; deleting other leaves 1 > 1/2; centroid flaps 2 ≤ 2.5 versus 3 > 2.5 | positive and negative controls | none |
| 4.2 transitions and separation | K₃ uniform, X a singleton | remaining weight 2 ≤ 2W/3 = 2 but 2 > W/2 = 1.5 | 2/3 separation differs from 1/2 balance | none |
| 4.3 stars and isoperimetry | K₁,₃; K₄ | minimum edge cuts 2,4; i = 1 ≤ 1.5 and 2 ≤ 3 | constants and edge counts agree | none |
| 5.1 connecting sets | P₅ ends, r = 2; two isolated vertices | required connecting size 5 > 2; endpoint separator 1 ≤ 5/2; disconnected separator 0 ≤ 2 | extended distance is essential | none |
| 5.2 haven theorem | edgeless two vertices; h = 1 | β(∅) has size 1; deleting its vertex leaves 0 vertices in the required flap | order-1 haven impossible; nonempty haven gives K₁ | none |
| 5.3 AST | empty graph h = 1; K₄ with excluded K₅ | empty cost 0 = bound; K₄ balanced vertex cost 2 ≤ 5^(3/2)·2 ≈22.361 | degeneracies covered | none |
| 6.1 tree decompositions | K₁, K₂, K₃; three edge-bags | widths 0,1,2; wrong disconnected bag occurrence would give width 1 for K₃ | connected-occurrence condition matters | none |
| 6.2 balanced bags | P₅; K₁ | bag bound 2 while centroid cost 1; singleton bag size 1 = k+1 | no bags-minus-one error | none |
| 6.3 graph partitions | K₂ ⊠ K₂; empty graph p = 0 | strong product has 4 vertices,6 edges; box product has 4 edges; empty partition has 0 parts | correct product and empty case | none |
| 7.1 multigraph edges | five parallel edges, uniform weights | minimum cut 5; bound 5·3^(3/2)√2 ≈36.742 | theorem true on control; absent signature | R01 |
| 7.2 edge connecting lemma | isolated v in every A_i | U = {v}: 1 ≤ r+1 and tree has 0 ≤ r edges | removing no-isolates hypothesis is valid | none |
| 7.3 line graph | star with Δ = m = 3, t = 3 | p = 3; line graph K₃ has treewidth 2 and one part of size 3; bag bound 6 ≥ 3 | root and blow-up bounds consistent | none |
| 7.4 JLS | star with 100 leaves | least cut 51; stated bound 200; wrong-root formula gives 20 < 51 | Δ outside radical is necessary | none |
| 7.5 genus and expansion | K₄, g = 0, Δ = 3 | edge bound 44 versus actual 4; expansion bound 27 versus i = 2 | specializations agree | none |
| 8.1 merging | P₃, Q = 1 | loads (2,3,2), total 7 = 2·2+3; C = 4 merges leaves, C = 2 cannot (2 < 2 fails) | strict heavy condition matters | none |
| 8.2 merged partition | same P₃ and C = 4 | merged load 3 ≤ 7 ≤ 15; cut identity 0+2 = 2 | connectivity, load and disjoint edge accounting agree | none |
| 8.3 progress | same graph, c = 1,k = 0,M = 3 | x = 2,y = 0,x_c = 0; 0 ≤ 7 and 16·0 ≤ 14·2+3 = 31 | both inequalities consistent | none |
| 9.1 iteration | R = 0; collection constants | K = QΔ+1; e ≤ e+nonnegative term; λ^4096 ≈0.03995444 < 0.0625 | geometric decay agrees | none |
| 9.1 filed port specialization | a = 1,Q = 2,b = 3 | coefficient of n ≈0.122336 ≤ 1; coefficient of Kk ≈0.121359 ≤ 1 | dart-count specialization valid | R03 restores it |
| 9.2 partition | Δ = 0; c = 3,Δ = 4,a = 10 | b = R = 0,K = 1,cut = 0; b = 6,R = 144,K = 41·13^144 | degenerate case and constants agree | none |
| 9.3 instances | g = 1, c = 3 | k = 2 gives n+K versus filed n+2K; both retained | stronger and filed forms present | none |
| 10.1 laminar count | dyadic blocks of U with 8 vertices,a = 1 | 7 ≤ 16; sum √size = 12.485281 ≤ 27.313708 | geometric sum is 2+√2 | none |
| 10.2 weighted division | W = 0; ε ≥ 1; one heavy vertex | empty cut cost 0; all component weights ≤ W ≤ εW; heavy mass 1 > ε if ε < 1 | zero/large threshold and necessary atomic bound agree | none |
| 10.2 heavy-vertex reweighting | D weights (0.6,0.2), global threshold 0.65 | modified weights (0.2,0.2), threshold 0.2; isolated heavy vertex has original weight 0.6 ≤0.65 | route fixes the otherwise inadmissible recursive call | none |
| 10.3 instances | g = 0,Δ = 4 | β = 44.72136; (2+√2)β ≈152.688; (2+2√2)β ≈215.934 | displayed rounding and r ≥ 1 condition agree | none |
| addition 1.8 cells and genus | single edge; planar triangle | deletion/contraction edge gives (V,E,F,c)=(0,0,0,0), genus 0; triangle deletion (3,2,1,1), contraction (2,2,2,1), both genus 0 | degree-one exceptions essential | none |
| addition 1.8 positive genus and components | three parallel edges in equal rotation; middle edge of P₄ | (2,3,1) gives χ=0,genus1; deletion (2,2,2) gives χ=2,genus0; P₄ deletion χ:2→4,c:1→2,genus0→0 | total genus controls disconnected maps | none |
| addition 1.8 exclusion of loops | one loop | original (1,1,2), deletion empty F=0; excluded non-loop formula would give F=1 | non-loop hypothesis excludes counterexample | none |

Source sample: all 15 named targets were examined. For 2.1, Diestel’s locator remains waived; its minimality argument was checked against AKS Theorem 1, printed p. 2, lines 90–96. Targets 3.1–3.3 use the resolved PlanarMaps sections and the addition, rather than a claimed external theorem. AST §1 supports 4.1 and 4.2; AST Theorem 1.5 and §3 support 5.2; Proposition 1.3 supports 7.1. JLS introduction, printed p. 1, and Corollary 4, printed p. 3, support 4.3. JLS Lemma 7, printed p. 5, supports the route of 7.2, with its extra isolated-vertex case supplied locally. JLS Theorem 1, printed p. 2, and proof, printed p. 8, support 7.4. OAI26lib `Step.led`, `Step.load_le`, `Step.cross_le`, `decay` and `iterates` give the comparisons in 8.2 and 9.2, not their new arbitrary constants. Targets 10.1 and 10.3 have local derivations; AST Proposition 4.1 is only the claimed O-bound comparison. AKS Lemma 2 and Theorem 1 were also read, including the sufficiently-large-parameter convention. No additional unverified author locator was identified beyond the settled waiver.

The external sample preserves the mathematical hypotheses. For JLS, zero total weight is handled separately by the empty cut and positive total by scaling; edge-free graphs are explicitly removed before using positive m and Δ. For 10.2(b), an overweight atom is reweighted only in a piece of weight exceeding εW, so the remaining weight is positive; this makes the heavy vertex’s new component a singleton of positive-weight support and leaves only light recursive children. The denominator restrictions r>0 and ε>0 are explicit.

Supplier citations were resolved against main, not a revision’s proposed numbering. The table includes each section-level cross-roadmap use; repeated citations in the supplier list and dependency summaries resolve to the same entries.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes | yes | README 241–280: actual-vertex connectivity and representation bridges |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | README 976–993: branch models and transitivity |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes | yes | compatible union, including separate edge-name compatibility |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | K₃-minor/cycle equivalence, line 992 |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | injective subgraphs, transitivity, cycle criterion |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | transitivity |
| 3.1 | PlanarMaps §§1.1,1.2 | yes | yes | README 202–299: cells, χ and genus |
| 3.1 | PlanarMaps Layer 1 addition §1.8 | supplied | yes | reviewed unit, total genus and deletion |
| 3.1 | GraphConnectivityAndFlows §1.1 | yes | yes | components include isolated actual vertices |
| 3.2 | PlanarMaps §1.1 | yes | yes | face degrees sum to dart cardinality, line 212 |
| 3.3 | PlanarMaps Layer 1 addition §1.8 | supplied | yes | non-loop deletion and contraction |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | finite minors in steps, lines 988–991 |
| 4.1 | GraphConnectivityAndFlows §§1.1,1.2 | yes | yes | components and deletion, README 241 and 342 |
| 4.3 | ExpanderGraphs §1.1 | yes | yes | README 120–146: admissible sets and isoperimetric infimum |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | subgraph inclusion and transitivity |
| 6.3 | LovaszThetaFunction §3.1 | yes | yes | README 269–294: strong product, not box product |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | minor closure under subgraphs |
| addition §1.8 | PlanarMaps §§1.1,1.2 | yes | yes | internal supplier prerequisites, cells and monodromy |
| addition §1.8 | BelyiMaps 0.6 via named Tau Ceti declarations | library | yes | permutation-triple Euler inequality and parity |

Pinned declarations opened include `Graph.Connected` and `Graph.connected_iff_toSimpleGraph_connected` in `TauCeti/Combinatorics/Graph/Connectivity/Component.lean`, lines 98 and 464; `Graph.nonloopIncidenceCount` in `TauCeti/Combinatorics/Graph/Incidence/Basic.lean`, line 81; `TauCeti.orbitCount` in `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`, line 120; `SimpleGraph.isoperimetricConstant` and `SimpleGraph.isoperimetricConstant_le` in `TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean`, lines 225 and 244; and `PermutationTriple.IsConnected` in `TauCeti/Combinatorics/PermutationTriple/Basic.lean`, line 450. The last includes nonemptiness, so the empty-map genus comparison is not accidentally asserted for a connected empty map. Non-loop degree is a cardinality of edge identities, with infinite-set junk value zero; the partition theorem explicitly assumes finite edges. Isoperimetry uses one orientation of each crossing pair, and an empty index set at n≤1 gives zero; §4.3 correctly assumes n≥2.

Object searches in the graph libraries and the roadmap search distinguish terminal separators/Menger and minimal separators of chordal graphs from weighted balanced separators. The branch-set definition is explicitly attributed to its existing owner, and its small predicate encoding uses a fresh namespace. No source formalization’s full declaration name is reused. The eight closest roadmap scopes were read: their shared basic objects have the owners below. No conflicting addition id or dropped cited supplier id was found.

Overlap check: read SurfaceTopology, LaplacianSpectraAndSpanningTrees, PerfectAndChordalGraphs, SpanningTreesAndShortestPaths, NowhereZeroFlowsAndCycleDoubleCovers, GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation, StrongPerfectGraphTheorem; minors belong to LaplacianSpectraAndSpanningTrees, connectivity and terminal cuts to GraphConnectivityAndFlows, finite maps to PlanarMaps, planarity’s named predicate to SurfaceTopology (R02); tree decompositions and weighted balanced separators are not claimed by the other scopes. Mathlib owns the shared simple graphs, trees and line graphs.

Headline coverage: Mader and its sparsity consequence, AKS density, rotation-genus sparsity/exclusion, AST vertex separators, JLS simple edge separators, the partition theorem and all three advertised division signatures occur in Lean. The additional summary headline §7.1 is R01. All definitions needed for it already elaborate.

Downstream use: bounded-degree multigraph edge separator, 6 clauses: finite graph → conventions/native Graph; excluded minor → 1.2 and LaplacianSpectraAndSpanningTrees §11.3; non-loop degree → Tau Ceti incidence count; admissible weight → 4.1; half-weight component condition → 4.1; quantitative bound → 4.2 and 5.3, assembled in 7.1. Its missing Lean statement is R01.

Downstream use: uniform-in-k connected partition, 6 clauses: labelled partition and connectivity → 1.1; degree bound → Tau Ceti incidence count; rounds → 8.1; size K → 8.2 and 9.1; cut bound → 8.3 and 9.2; partition chosen before k → 9.2 and `exists_connected_partition`. The filed port-map specialization is R03.

Downstream use: recursive division, 6 clauses: class on fixed native graph carriers → Lean 10.2; induced closure → its explicit h𝒢; admissible weights → 4.1; local separator bounds → hsep and 5.3/7.1/7.4; laminar counting → 10.1; global ε or r cutoff with constants → 10.2. The heavy-vertex clause of the weighted edge form has the explicit reweighting route above.

Filed text: 9 sections compared; departures: R02, R03.

## Filed text

All rows refer to the filed text in board issue 40679.

| filed section | package location | comparison |
|---|---|---|
| §1 | 1.1–1.4 | reworded; connected-family version proves equivalence to the partition form; minor theory cited from its owner |
| §2 | 2.1–2.2 | reworded; finite cases retained inside explicitly extended multigraph statements; T2 density route identified as an outline |
| §3 | 3.1–3.4 and addition §1.8 | moved; deletion/contraction carried at the supplier’s next free id; NOT CARRIED: named §3(d) comparison, R02 |
| §4 | 4.1–4.3 | reworded; all five clauses and weighted-edge negative control retained |
| §5 | 5.1–5.3 | reworded; connected vertex sets can be replaced by spanning trees; haven and separator constants unchanged |
| §6 | 7.1–7.5, with Layer 6 prerequisites | moved; JLS route remains an outline, consequences retain complete routes; simultaneous edge bounds give the filed minimum |
| §7 | 8.1–8.3 | moved; labelled empty parts extend the filed partition representation; connectivity used where required |
| §8 | 9.1–9.3 | moved; original n+Kk and n+2gK bounds explicitly retained beside improvements; NOT CARRIED: port-map specialization Check, R03 |
| §9 | 10.2(d),10.3 | moved; filed r≥1 and 2+2√2 forms explicitly retained as targets, beside stronger division results |

No filed T1 theorem was made conditional on an extra theorem hypothesis; AKS and JLS proof-outline statuses are retained. The arithmetic end goal is preserved in the opening, with planned consumers explicitly described as planned.

## Beyond the filed text

Added material includes general labelled partitions with empty parts, the explicit simplification/transport interface for rotation genus, total genus for disconnected maps, the tree-decomposition and graph-partition prerequisites, r>0 extensions of the connecting lemmas, explicit strong-product equivalence, the laminar square-root count, and weighted division with the improved constant 2+√2. The original partition and division bounds remain targets. The graph-theoretic routes of these additions were read and their boundary cases are recorded above; the exact scope of the new constants is separately referred to the maintainers.

## Not verifiable

- Diestel6Ch7 Proposition 7.2.1, printed pp. 185–186, is settled as waived. Its pages were not read or requested again. The locally stated induction was examined independently and its contraction step agrees with AKS.
- The complete supplier file’s elaboration is blocked by its pre-existing missing BienaymeGaltonWatsonTrees object file. Only the unchanged carrier-block probe plus all new declarations passed; downstream importers were not built.
- The package’s historical random-test totals (3,000 graphs, 1,273 sparsity tests, 20,000 maps/80,116 operations) have no supplied reproducible seeds or output. They were not independently certified. The small exact computations above are independent.
- The external formal collection was read as source text, not built. Its SeparatorSpec, SeparatorDecision and DiskSpec files were obtained legally through the sources service under the existing OAI26lib key; the author’s manifest entry was preserved. DiskSpec states `SparseGenus`; the separate claimed implementation in DiskRouting was not built or checked here.
- Object searches and opened declarations support the comparisons reported above; they do not certify every probability/analysis lemma in the long supplier catalogue or every possible near-match. No missing declaration is alleged on that basis.

Automatic checks set aside as false positives: the unresolved PlanarMaps §1.8 citation is resolved by the supplied addition, not a missing external contract.

Source independence: 20 passages compared with 4 sources (AST, JLS, AKS, OAI26lib), with no copied non-forced prose identified; largest share JLS, appearing in 11 of 33 Locator paragraphs (paragraphs may cite more than one source). JLS’s three sections are Introduction, Preliminaries, Proofs, not the roadmap’s ten-layer organization. Its tree-decomposition inputs precede its line-graph argument because 7.3 explicitly needs 6.1/6.3; independent merging and division branches have their own dependencies. No table of source data or exercises was reused. Diestel wording was not tested because of the waiver.

Research link: AST (Alon–Seymour–Thomas, 1990) supplies the excluded-minor separator theorem; JLS (Joret–Lochet–Seweryn, 2023) develops its bounded-degree edge analogue via line graphs. AKS (Alon–Krivelevich–Sudakov, 2022 preprint) supplies the density input. These connections are stated and used in the README and supported by the opened sources.

Scope: POSSIBLY OUT OF SCOPE — Graph separators are research combinatorics: JLS is Electronic Journal of Combinatorics 30(4) (2023), verified on its printed title page; AST is JAMS 3(4) (1990), verified in JLS’s bibliography and institutional publication metadata. The exact general constants of §9.2 and weighted division are locally derived, not the fixed-parameter OAI26lib statements. Decision 1 covers those formal statements, but whether it covers these extensions needs a maintainer’s decision.

AST’s venue is also independently recorded in [Princeton’s publication record](https://collaborate.princeton.edu/en/publications/a-separator-theorem-for-nonplanar-graphs/). AKS has a [Tel Aviv University publication record](https://cris.tau.ac.il/en/publications/complete-minors-and-average-degree-a-short-proof/) reporting publication in 2023; this review’s theorem-number verification used only the manifest’s arXiv v2. No identity of the package author with a source author was supplied, so none is inferred. The lowest-level graph, permutation and counting carriers are available at the pins.

## Source issues

The first error has the small witness L(K₃): a spanning path in its three vertices selects all three edges of the original triangle, which are not a tree. The package avoids it by taking a connected vertex set. The second locator is corrected by the package’s use of 6.1(i).

- **Error** in JLS at proof of Lemma 7, printed p. 5: the source says a tree in the line graph yields a tree with exactly its vertex-edge set; it should be a connected edge set, from which a spanning tree is taken; affects the proof.
- **Misprint** in JLS at proof of Theorem 1, printed p. 8: the source says Fact 5(iii) places a vertex’s incident-edge clique in a bag; it should be Fact 5(i); affects nothing.
- **Misprint** in AKS at Lemma 2, printed p. 2: the source says G[B] has at most six components although the lemma’s graph is H; it should be H[B]; affects nothing.

## For the human reviewers

- README §9.2 and §10.2 give general constants derived locally; OAI26lib carries fixed-parameter port-map results. Decide whether scope decision 1 covers these extensions. This is not a mathematical finding.
- OAI26lib is an unrefereed formal repository; no matching fully qualified declaration was copied into Suggested.lean. Its licence was not independently audited. JLS’s opened copy bears CC BY-ND 4.0; only mathematical facts were restated.
- Diestel6Ch7 remains waived, so wording and the precise printed locator were not independently compared with that source.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9a66f0d2eaec239d941d800c0eedb13ab7ae1897", "job": "REV-PKG-EdgeSeparatorsOfMinorSparseGraphs", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
