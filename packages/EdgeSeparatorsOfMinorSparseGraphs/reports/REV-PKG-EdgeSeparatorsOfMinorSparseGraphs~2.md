<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41973#issuecomment-7929861349 -->
Review (codex) of dca424a

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Graph separators are research combinatorics; JLS, Electronic Journal of Combinatorics 30(4) (2023), is verified on its title page and running heads. AST’s JAMS 3(4) (1990) venue was established in round 1. The general partition and weighted-division constants extend OAI26lib’s fixed-parameter statements; whether decision 1 covers those extensions remains for maintainers. No identification of the package author with a source author was supplied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** the previous comparison of 20 passages across AST, JLS, AKS and OAI26lib was supplemented by rereading the seeded locators and five further passages (the §7.1 docstring, §§8.3 and 9.1 comparisons, §3.1 comparison and scope comparison). No non-forced copied prose was identified. JLS remains the largest share, 11 of 33 Locator paragraphs; its Introduction/Preliminaries/Proofs structure does not match the ten layers. The line-graph dependencies force §§6–7; merging and division form independent branches. Diestel wording remains untested under its waiver.

**Research link:** AST (Alon–Seymour–Thomas, 1990) supplies excluded-minor vertex separators; JLS (Joret–Lochet–Seweryn, 2023) proves their bounded-degree edge counterpart through line graphs. AKS (Alon–Krivelevich–Sudakov, 2022 preprint) supplies the density estimate. These connections are stated in the README and supported by the opened sources.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the general partition and division constants extend the fixed-parameter formal statements covered by the maintainers’ decision. Accepted: the actionable findings are repaired, and no new blocking finding was established. The acceptance file elaborates and the repaired calculations agree with their sources; there are no small corrections or format notes. The scope question remains for the human reviewers and does not determine this verdict.

## Previous findings

- **F01 — repaired.** `packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean`, lines 186–193, now states `exists_balanced_edge_separator_of_nonloopIncidenceCount_le`, including finite vertex and edge sets, exclusion of a complete minor, the non-loop degree bound and the half-total atom bound. Its conclusion counts `F.ncard` in the original multigraph. README §7.1 now says “parallel edges counted separately”. Five parallel edges require a cut of five edges, and the displayed bound is 36.742346; simplification alone would count one.
- **F02 — partly repaired; settled as not actionable.** README §3.1, line 308, now explicitly compares the planar edge bound, the two minor conventions and componentwise Euler characteristic. In particular, it says “For finite simple graphs this is the relation of 1.2” and explains both directions. The prohibited roadmap name and its declaration names remain absent. The previous repair attributes that omission to the explicit naming prohibition and records it as not actionable. This review does not re-raise it. The mathematical comparison was checked against SurfaceTopology Layer 10 at its open head: `PlaneMap` uses twice the component count, and its minor relation is a contraction of a subgraph.
- **F03 — repaired.** README §9.1 now restores `2a·e(P_R) ≤ 4a·16^(−b)·n + (100/824)·(n + K·k) ≤ n + K·k`, with the filed parameters and the factor two for darts. The related omission in §8.3 is also repaired: its Check derives `2x + 4096·2y ≤ 4096·2x + n + M·k`. The scope paragraph now says that §8.3 gives the progress inequality and §9.1 the cut bound. The source parameters are precisely OAI26lib, SeparatorProgress.lean, `Step.progress` and `iterates` (lines 325–329 and 393–398).

No maintainer notes were supplied. The repaired patterns were checked elsewhere: the other summary headlines have signatures; the genus comparison uses the same isolated-vertex convention throughout; the original weaker partition and division bounds remain explicit targets beside their improvements.

## Verified sound

The incremental review relies on the previous round’s computed adversarial rows for unchanged material, rather than treating its general assurances as evidence. The fifteen seeded sections were reread, together with all changed passages, the eleven theorem signatures and eleven definitions, the PlanarMaps addition, its eight declarations, the metadata and manifest, and the nine numbered sections of the filed text. The additional checks below give explicit values. No admitted definition, `set_option`, route-specific restriction, new supplier gap, or executable algorithm target was identified. The finite ordering used to prove that merging rounds exist is an existence proof. The metadata’s `math.CO` and `core = true` agree with the combinatorial content.

**Elaboration and padding.** Running `lake env lean` on the package’s actual Suggested.lean from the pinned content checkout returned exit 0, with eleven warnings, all `declaration uses sorry`, and no errors. A separate copy with `#check @name` for all 22 declarations also passed. No binder was lost: in particular §7.1 retains both finiteness assumptions, its degree bound and its atom bound; §9.2 chooses the partition before quantifying over k. Each of the eleven theorem bodies was independently replaced in a scratch copy by alternatives testing `simp`, `rfl`, `infer_instance` and `assumption`; all eleven goals remained unproved. These failures are only padding probes, not truth proofs. Object searches found no pinned theorem supplying any of those whole conclusions by a single exact application.

The headline coverage is: §2.1 density and sparsity (two theorems); §2.2 asymptotic density (one); §3.4 genus sparsity and excluded minors (one conjunction); §5.3(a) vertex separators; §7.1 multigraph edge separators; §7.4 JLS edge separators; §9.2 partitions; and §10.2(a)–(c) division (three). All eleven are stated. Their simple definitions have actual bodies on pinned graph, set, permutation and counting carriers. `HasMinor` explicitly identifies its owner and reproduces its branch-set predicate, rather than leaving an uninterpreted condition. There is no substitute theorem about arbitrary scalar data.

**Supplier addition.** The unchanged PlanarMaps carrier block through `IsPlanar`, followed by all eight added declarations, elaborated with only admission warnings. The addition concerns arbitrary finite dart types and any genus; it is not restricted to planar maps or this consumer. Main’s Layer 1 ends with §1.7 at line 465 and its Examples start at line 502, so §1.8 is the next unit. First returns, the exceptional single-edge component and total genus account for the isolated cells lost when passing from graphs to maps. The complete supplier/importer build limitation is recorded below.

Mechanical outputs:

```text
depcheck: 70 roadmaps, 253 edges, 0 problem(s)
sections: 0 finding(s) against 0d430d9398bb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Adversarial evidence.** All inequalities below were recalculated, except the explicitly marked inherited enumeration. Successful small instances support conventions and boundary cases; the sources and proof routes supply the general results.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 connected families | five parallel edges and a loop; K₅ with 100 isolates | quotient 1 ≤ ½·2; K₅ subfamily 10 > 5 although full cover has ≥101 parts | excludes multiplicity and full-cover substitutes | none |
| 1.2 minor form | C₅ branch sets of sizes 1,1,3; K₄ versus K₅ | quotient has 3 edges on 3 sets; five disjoint nonempty sets require ≥5 vertices, exceeding 4 | both directions compatible | none |
| 1.3 operations | two K₄; six-vertex wheel | 12 = 8+4 > 8+2; wheel 10 ≤ 12 but 10 > 6 | sum of constants and apex shift correct | none |
| 1.4 examples | K₁, K₅, K₆ | singleton inequality 0 ≤ c; 10 = 2·5; 15 > 2·6 | negative c and sharp complete-graph threshold handled | none |
| 2.1 density | P₃ and C₃, t=3 | 2 < 3; 3 = 3 and triangle gives K₃ | nonempty threshold correct | none |
| 2.2 order t√ln t | t=3; t=10; empty graph | d=63, ratio 3.0951095 ≥3, 63≤81; d=304 >128; empty strict bound 0<0 fails | sufficiently large threshold and nonempty clause retained | none |
| 3.1 rotations | two isolates; K₂; identity on star darts | χ=4=2c, 2Γ=0; 2−2+1−1=0; wrong star rotation gives 2−4+3−3=−2 | one-cycle condition and isolated faces necessary | none |
| 3.1 enumeration, inherited | K₄; K₃,₃; K₅ | genus counts (2,14), (0,40,24), (0,462,4974,2340) | unchanged computed rows retained from round 1 | none |
| 3.2–3.4 genus headlines | K₄, K₅, K₃,₃; g=0,1,2 | 6=6; 10>9; 9>8 triangle-free; excluded orders 5,8,9 have products 2>0,20>12,30>24 | strict inequality and n≥3 retained | none |
| 4.1–4.2 weights and passages | edge weights (1,0); uniform K₃ | deleting heavy vertex leaves 0≤½; no edge cut fixes atom 1>½; singleton deletion in K₃ leaves 2≤2 but 2>1.5 | atom hypothesis and two balance conventions distinguished | none |
| 4.3 stars/isoperimetry | K₁,₃; K₄ | minimum balanced cuts 2,4; expansion 1≤3·2/4 and 2≤3·4/4 | correct edge normalization | none |
| 5.1 connecting sets | endpoints of P₅, r=2; two isolates | connector needs 5>2 vertices; endpoint separator 1≤5/2; disconnected separator 0≤2 | unreachable distance must be infinity | none |
| 5.2–5.3 haven/AST | two isolates, order 1; empty graph; K₄ excluding K₅ | chosen singleton flap loses its only vertex; empty cost 0=bound; K₄ cut 2≤22.360680 | haven and separator boundary cases agree | none |
| 6.1 treewidth | K₁,K₂,K₃ | widths 0,1,2; three edge-bags falsely suggest 1 for K₃ if connected occurrence is omitted | defining condition essential | none |
| 6.2 balanced bags | P₅; K₁ | centroid cost 1≤2=k+1; singleton cost 1=0+1 | bag-size convention correct | none |
| 6.3 graph-partitions | K₂⊠K₂; empty graph | four vertices/six edges versus Cartesian four edges; empty partition has zero parts | product and empty case agree | none |
| 7.1 new signature | five parallel edges; loops only; h=1 | least cut 5≤36.742346; Δ=0 gives cut 0 and bound 0; nonempty graph has K₁, empty graph has cut 0 | original edges counted; no vacuity beyond boundary | none |
| 7.1 atom hypothesis | edge with weights (1,0) | every component containing heavy vertex has weight 1>W/2=½ | hypothesis necessary | none |
| 7.2 edge connector | common isolated vertex, k=2,r=½ | singleton size 1≤1.5, spanning tree 0≤½ | extra isolated case justified | none |
| 7.3 line graphs | star, Δ=m=3,t=3 | p=3, line graph K₃ has width 2, one part of size 3; bag allowance 2·3=6≥3 | product and bag bounds consistent | none |
| 7.4 JLS headline | 100-leaf star | least balanced cut 51≤200; erroneous radical placement gives 20<51 | Δ outside radical essential | none |
| 8.1–8.2 merging | P₃, Q=1,C=4, both leaves sent to centre | loads (2,3,2), sum 7=2·2+3; merged load 3≤7≤15; cut identity 0+2=2 | connectivity, loads, edge accounting agree | none |
| 8.3 repaired comparison | C=1024,c=100 | 824/2²⁰=.0007858276≥1/4096=.0002441406; 100/2²⁰=.0000953674≤1/8192=.0001220703 | multiplying by 8192 gives stated dart inequality | none |
| 9.1 repaired iteration | a=1,Q=2,b=3; Q=0 | λ⁴⁰⁹⁶=.0399544448<.0625; coefficients .1223357858≤1 and .1213592233≤1; Q=0 forces a=0 and cut cost 0 | source specialization restored | none |
| 9.1 initial time | R=0 | K=QΔ+1; edge bound e≤e+nonnegative error | no geometric-series division by zero, C>2c | none |
| 9.2 partition headline | Δ=0; c=3,a=10,Δ=4 | b=R=0,K=1,cut=0; otherwise b=6,R=144,K=41·13¹⁴⁴ | explicit constants and k-independent partition agree | none |
| 9.3 filed genus instance | g=1,c=3 | stronger error K·2/2=K≤2K, filed error retained | improvement does not replace filed target | none |
| 10.1 laminar count | dyadic blocks of an eight-point uniform set, a=1 | 7≤16; √8+2√4+4√2=12.485281≤27.313708 | geometric factor 2+√2 correct | none |
| 10.2 division headlines | W=0; ε≥1; overweight atom | empty cut cost 0; W≤εW; atom 1>ε for ε<1 cannot be divided by edges | zero and large thresholds, atom restriction correct | none |
| 10.2 edge reweighting | piece weights (.6,.2), threshold .65 | new weights (.2,.2), half total .2; heavy component original weight .6≤.65 | admissible recursive application, heavy child stops | none |
| 10.3 constants | g=0,Δ=4 | β=44.72136; coefficients 152.6883 and 215.9338 | stronger and filed bounds both retained | none |
| addition 1.8 | single edge; triangle; three parallel edges in equal rotation | single edge→empty, genus 0; triangle deletion (3,2,1), contraction (2,2,2), χ=2; parallel map (2,3,1),χ=0,g=1→digon (2,2,2),g=0 | exceptions and genus decrease correct | none |
| addition 1.8 disconnected/loop controls | middle edge of P₄; single loop | deletion χ:2→4,c:1→2,total genus 0→0; loop deletion gives F=0, not excluded formula F−1=1 | total genus and non-loop hypothesis essential | none |

**Source sample.** Every seeded item was checked at its stated locus or against its explicitly local derivation. §§1.2–1.4 are local branch-set/counting arguments; JLS §2, printed pp. 3–4 (lines 170–175), supports the complete-minor model comparison. §2.2 uses AKS Theorem 1, p. 1, Lemma 2, pp. 1–2, with sufficiently large integers as explicitly stipulated at lines 24–25. §3.1 uses PlanarMaps §§1.1–1.2 and the addition, not an unstated external genus theorem. §4.2 is AST §1 after Theorem 1.2 (lines 93–105); §4.3 is JLS introduction p. 1 and Corollary 4 proof p. 3. §5.1 is AST Lemma 2.1 (lines 193–233), including infinity for unreachable sets. §6.1 is JLS §2 and Fact 5, p. 4; §6.2 is the proof of Theorem 1, p. 8. §7.2 is Lemma 7, p. 5, with the explicitly proved isolated-vertex extension; §7.3 is Lemma 8, pp. 5–7, and Theorems 2–3, pp. 2, 7–8; §7.4 is Theorem 1, pp. 2, 8. §§8.2 and 9.1 have local general proofs and compare, without claiming identical generality, OAI26lib `Step.led`, `Step.load_le`, `Step.cross_le`, `decay`, `iterates`. Zero total weight is treated separately before normalizing JLS weights; the empty line graph is handled before applying positive-edge bounds. The Diestel waiver remains settled; no new unverified author locator was found.

**Resolved suppliers.** Main was used for existing roadmaps; §1.8 is resolved to the supplied addition. Each row below covers the section’s external needs, with repeated supplier-contract citations resolving to the same statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes | yes | README 241–280, nonempty connected sets and bridges to simplification |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | README 976–993, branch sets, subgraphs and transitivity |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes | yes | compatible union, distinct edge names required |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | K₃-minor iff cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | minor operations and transitivity |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | transitivity |
| 3.1 | PlanarMaps §§1.1,1.2 | yes | yes | README 202–300, darts, cells, Euler characteristic |
| 3.1 | PlanarMaps §1.8 | addition | yes | total genus and edge deletion |
| 3.1 | GraphConnectivityAndFlows §1.1 | yes | yes | component count includes isolates; isomorphisms |
| 3.2 | PlanarMaps §1.1 | yes | yes | face-degree sum |
| 3.3 | PlanarMaps §1.8 | addition | yes | deletion and contraction |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | minors by steps |
| 4.1 | GraphConnectivityAndFlows §§1.1,1.2 | yes | yes | components and deletion, README 342–375 |
| 4.3 | ExpanderGraphs §1.1 | yes | yes | README 120–145, admissible-set inequality |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | injective containment and transitivity |
| 6.3 | LovaszThetaFunction §3.1 | yes | yes | README 269–290, strong product |
| 7.1 | Tau Ceti Graph.nonloopIncidenceCount | yes | yes | finite edge set makes count honest; multiplicity retained |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes | yes | induced-subgraph closure |
| addition 1.8 | BelyiMaps 0.6 via pinned permutation triples | yes | yes | even Euler characteristic and χ≤2c, also PlanarMaps §1.2 |

**Pinned objects and duplication.** Opened `Mathlib/Combinatorics/Graph/Simple.lean`, lines 101–135: simplification is on actual vertices with adjacency `u ≠ v ∧ G.Adj u v`; `ofSimpleGraph` keeps all vertices and the original simple edge set. Opened `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`, line 501: its strict forest inequality requires a nonempty type; the package handles the empty family separately. Opened `Mathlib/Combinatorics/SimpleGraph/LineGraph.lean`, line 37: vertices are actual edges, adjacent exactly when distinct and meeting. These provide carriers, not the separator headlines.

Opened `TauCeti/Combinatorics/Graph/Connectivity/Component.lean`, lines 98 and 464: connectedness excludes the empty graph and agrees with connectedness of the simplification. Opened `TauCeti/Combinatorics/Graph/Incidence/Basic.lean`, line 81: non-loop incidence is `(incidenceSet x ∖ loopSet x).ncard`, counting parallel identities but becoming zero for an infinite set. Opened `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`, line 120: cycle count includes fixed points. Opened `TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean`, line 244: the bound requires a nonempty set of size at most half the vertices. The package’s hypotheses and conventions match these interfaces. Searches by minor models, tree decompositions and balanced separators did not find a pinned implementation of the headline results. No same-name duplication was identified. The nearest complete-graph library matches provide complete graphs and their embeddings, not density-to-minor theorems.

The board package index was read before assessing ownership. The open-head object search and main scopes distinguish terminal separators, chordal separators, spanning-tree theory, random planar maps and Berge decompositions from the balanced-separator programme. No second copy on main or conflicting addition of §1.8 was identified. SurfaceTopology’s planar specialization overlaps only the comparison boundary: this package states arbitrary rotation genus and does not rebuild its drawing theory.

Overlap check: read SurfaceTopology, LaplacianSpectraAndSpanningTrees, PerfectAndChordalGraphs, SpanningTreesAndShortestPaths, NowhereZeroFlowsAndCycleDoubleCovers, GraphConnectivityAndFlows, UniformInfinitePlanarTriangulation and StrongPerfectGraphTheorem; minor models belong to LaplacianSpectraAndSpanningTrees, connectivity and terminal cuts to GraphConnectivityAndFlows, finite combinatorial maps to PlanarMaps, planar drawing theory to SurfaceTopology; balanced separators, arbitrary rotation genus and the required tree decompositions belong here. The results/headings list was empty.

Downstream use: bounded-degree excluded-minor separators, 6 clauses: finite multigraph → Conventions and native Graph; minor exclusion → §1.2 and LaplacianSpectraAndSpanningTrees §11.3; degree → native nonloopIncidenceCount; nonnegative weights and half-total atoms → §4.1; balanced deletion → §4.2; numerical bound → §7.1 and its Lean theorem. The sharper simple-graph formula is §7.4 and its Lean theorem.

Downstream use: connected bounded-size partitions, 6 clauses: finite multigraph and non-loop degrees → Conventions; c,a≥1 and Δ → §9.2 binders; explicit K → §9.2 and Nat.clog; connected parts → §8.2; one partition for all admissible k → §9.1 and the existential-before-universal Lean quantifiers; cut bound and dart conversion → §§9.2 and 9.1’s repaired Check.

Downstream use: recursive division, 6 clauses: induced-subgraph-closed class → §10.2 and its Lean h𝒢; separator premise → §10.2 hsep; weight and atom restrictions → §4.1 and §10.2(b); positive ε or r → explicit binders; component thresholds → native component predicates; total cost → §10.1 and the three division theorems. The downstream interfaces are mathematical graph statements; no arithmetic conclusion is asserted here.

Filed text: 9 sections compared; departures: none. The naming omission already settled under F02 is recorded above.

## Filed text

The specification is the filed text of board issue 40679. The comparison is section by section, not by its older layer arrangement.

| filed section | carried in | status |
|---|---|---|
| §1 | §§1.1–1.4 | reworded; minor interface cited from its owner |
| §2 | §§2.1–2.2 | reworded; density constants and T1/T2 distinction retained |
| §3 | §§3.1–3.4; PlanarMaps addition §1.8 | reworded; §3(d) mathematics retained, naming omission settled under F02 |
| §4 | §§4.1–4.3 | reworded; all passages and normalization retained |
| §5 | §§5.1–5.3 | reworded; trees represented by connected vertex sets admitting spanning trees |
| §6 | §§7.1,7.4,7.5; route in §§6.1–7.3 | reworded; F01 repaired |
| §7 | §§8.1–8.3 | reworded; source-constant progress comparison restored |
| §8 | §§9.1–9.3 | reworded; original n+Kk target remains, F03 repaired |
| §9 | §§10.2(d),10.3 | reworded; original r≥1 and 2+2√2 bound retained |

## Beyond the filed text

The package adds general labelled partitions with empty fibres, the explicit simple-graph rotation signature and transport, total genus and full map cell counts, the tree-decomposition/graph-partition inputs, r>0 connecting extensions, weighted division and its 2+√2 bound. This round additionally supplies the missing §7.1 signature, parallel-edge and disconnected-planarity controls, and the numerical witness for the restored cut specialization. The additions preserve the filed statements beside stronger forms.

## Not verifiable

- Diestel6Ch7 Proposition 7.2.1 remains waived; its text and precise printed locator were not reopened or requested again.
- The PlanarMaps addition was checked on its unchanged carrier block, not through every importer of the complete supplier. The earlier complete-supplier check was blocked by its existing roadmap import for BienaymeGaltonWatsonTrees; that is not a missing TauCeti module that the authorized targeted build would repair.
- Historical random-test totals in the README and addition have no supplied seeds or reproducible logs. They are not certified here. The exact examples above are independent of those totals.
- OAI26lib was read as formal source text, not built. Its fixed-parameter statements do not independently certify the package’s general constants. The separate DiskRouting implementation was not verified.
- Search-service failures in the supplied near-match material are not evidence of absence. The duplication conclusions above use local object searches and the opened supplier statements; they are not an exhaustive automated proof of absence across all possible library formulations.

Automatic checks set aside as false positives: PlanarMaps §1.8 is supplied by the included addition, so its absence from the unmodified supplier is not a gap.

Source independence: the previous comparison of 20 passages across AST, JLS, AKS and OAI26lib was supplemented by rereading the seeded locators and five further passages (the §7.1 docstring, §§8.3 and 9.1 comparisons, §3.1 comparison and scope comparison). No non-forced copied prose was identified. JLS remains the largest share, 11 of 33 Locator paragraphs; its Introduction/Preliminaries/Proofs structure does not match the ten layers. The line-graph dependencies force §§6–7; merging and division form independent branches. Diestel wording remains untested under its waiver.

Research link: AST (Alon–Seymour–Thomas, 1990) supplies excluded-minor vertex separators; JLS (Joret–Lochet–Seweryn, 2023) proves their bounded-degree edge counterpart through line graphs. AKS (Alon–Krivelevich–Sudakov, 2022 preprint) supplies the density estimate. These connections are stated in the README and supported by the opened sources.

Scope: POSSIBLY OUT OF SCOPE — Graph separators are research combinatorics; JLS, Electronic Journal of Combinatorics 30(4) (2023), is verified on its title page and running heads. AST’s JAMS 3(4) (1990) venue was established in round 1. The general partition and weighted-division constants extend OAI26lib’s fixed-parameter statements; whether decision 1 covers those extensions remains for maintainers. No identification of the package author with a source author was supplied.

## Source issues

- **Error** in JLS at proof of Lemma 7, printed p. 5: the source says a tree in the line graph yields a tree with exactly its vertex-edge set; it should be a connected edge set from which a spanning tree is taken; affects the proof.
- **Misprint** in JLS at proof of Theorem 1, printed p. 8: the source says Fact 5(iii) places an incident-edge clique in a bag; it should be Fact 5(i); affects nothing.
- **Misprint** in AKS at Lemma 2, printed p. 2: the source says G[B] has at most six components although the graph is H; it should be H[B]; affects nothing.

## For the human reviewers

- README §§9.2 and 10.2 state locally derived general constants beyond OAI26lib’s fixed-parameter port-map results. The earlier scope question remains: does maintainers’ decision 1 cover these extensions?
- OAI26lib is an unrefereed formal repository; its licence was not independently audited. JLS’s copy bears CC BY-ND 4.0; mathematical statements, rather than its prose or figures, are used.
- Diestel6Ch7 is waived, so its wording and printed locator remain untested.
- The filed §3(d) comparison name remains omitted under the naming prohibition; F02 was settled as not actionable. Its mathematical content is now explicit in README §3.1.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "dca424ad401bafe09b2e6987cdd77fbfb0534df4", "job": "REV-PKG-EdgeSeparatorsOfMinorSparseGraphs~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
