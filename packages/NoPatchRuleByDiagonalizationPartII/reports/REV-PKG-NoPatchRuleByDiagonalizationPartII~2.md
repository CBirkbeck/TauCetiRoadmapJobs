<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42355#issuecomment-7941149450 -->
Review (claude) of 70a6c48

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: combinatorics, passes. Published mathematics: the only source is OAI26lib (a formal library, not refereed); the maintainers' decision 1 covers what it carries (2.3, 3.2, 4.3, 5.1, 5.2). The headlines 2.6(b) and 4.4(b) are written here, carried by neither development, and no refereed source is cited for them; none was searched for beyond the README's references. Personal mathematics: no cited author matches the pull request's author. Fit: rests on Tau Ceti's permutation triples and Mathlib's linear algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 25 passages compared with 1 source (the 15 sampled locators and 10 passages of prose and docstrings, among them the partial merger of 3.2, the colouring route of 4.2, the labels of 2.4, the window of 3.3, the cable assembly of 5.1 and the docstrings of `Limited`, `IsFlow`, `IsPanel`), none shared beyond single terms the mathematics fixes; largest share OAI26lib, 15 of 15 locators; contents compared with the files of OAI26lib's folder Diagonal: independent (five layers against six files, two of them split, three sections written here).

**Research link:** The README places this disc theory under the failure of the patch rule of NoPatchRuleByDiagonalization, which the OpenAI formal library (2026) uses towards statements on divisor classes of surfaces over finite fields and on Ш and ranks over function fields; 4.3 and 4.4 are compared with minor-sparsity of graphs of bounded genus. Rests on the README and the filed text.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the criterion for maps with stubs of any rotation (2.6) and the limitation by twice the total genus (4.4) are headlines written here that no cited source carries. The package is accepted: the four repairs of round 1 (F01, F02, F03, F05) hold, the fifth finding (F04) was settled as not actionable for a reason that I checked and found correct, and no new finding came out of the full pass. `Suggested.lean` elaborates with `sorry` as its only warning, no sorried theorem closes under a one-tactic probe, and my own exact computations agree with every statement and Check they touch. There are one small correction and two format notes, none blocking.

## C01 — Two open changes each add a section numbered 1.8 to PlanarMaps Layer 1.

A reader who follows "PlanarMaps §1.8" after both have merged could land on the wrong section. This package's addition (`packages/NoPatchRuleByDiagonalizationPartII/additions.json`) gives the id 1.8 to "Maps with stubs and discs with a boundary"; pull request 7764 (EdgeSeparatorsOfMinorSparseGraphs) gives 1.8 to "Deleting and contracting an edge" in its copy of `TauCetiRoadmap/PlanarMaps/README.md` (line 502 at its head), while main ends the layer at 1.7 (`TauCetiRoadmap/PlanarMaps/README.md`, line 465). The second to merge renumbers its addition and its citations. The README already refers to the other addition by its title, in Scope and ownership (line 521), so nothing else needs to change now.

## N01 — The needs lines of 2.6 and 4.4 name the addition by a layer and a description, where the rest of the text says PlanarMaps §1.8.

Lines 243 and 415 (and the Dependencies paragraphs at lines 261 and 436) write "PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary)"; the statements, the Scope and the supplier contracts write "PlanarMaps §1.8". One form would serve the reader; `PlanarMaps §1.8` is the one the other lines use.

## N02 — Several needs lines list sections that the text itself says are used for a comparison only.

1.1 lists YoungIntegrationAndRoughPaths §3.1 and Layer 3 (line 42) although its Comparison ends "nothing is taken from that roadmap"; 3.2 lists 2.3 and GraphSearchStructure §4.2, and 4.3 and 4.4 list EdgeSeparatorsOfMinorSparseGraphs sections, all for their Comparison paragraphs. The Dependencies paragraphs say "for its comparison", so nothing is false; the needs lines alone would make the area calculus of 1.1 wait for rough paths. The author would either keep them (they are true citations) or say on the line that they serve the comparison.

## Verified sound

### The findings of round 1, one by one

- **F01 (the sharper bound in Lean): repaired.** `PortMap.card_arcs_le_of_limited` (`packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, line 247) now concludes `(G.arcs p S).card ≤ 109 * S.card + 54 * k`, for `G.Limited k`, a finite type of blocks, `G.IsConnectedPartition p` and every `S`; README 4.3 (line 384) states the same bound as its target. On four blocks and k = 0 the right side is 436, as the README's Check says.
- **F02 (two owners of the classes): repaired.** 3.2(b) reads "This is the statement of PlanarPricesInPositiveCharacteristic §2.2(a), the class (OL) of NoPatchRuleByDiagonalization §4.1; that roadmap states and owns it, it is not restated here as a target" (line 290), and 4.3 says the same of (SR) (line 386). The Lean file no longer declares the two class theorems nor the definitions that only they used; its docstring says so (lines 31 to 33). I read PlanarPricesInPositiveCharacteristic §2.2(a) and (b) at the head of pull request 7654: they state exactly these two classes, with the halved area, and both identities are homogeneous.
- **F03 (uniqueness of the cable assembly): repaired.** The docstring of `IsCableAssembly` now reads "When every `(Gp p, terminal p)` is a panel, it determines `G` … without that hypothesis it need not determine `G`" (lines 284 to 285); the README adds the Check "Uniqueness needs panels" (line 468), which I recomputed (table below).
- **F04 (filed comparison citations of SurfaceTopology): settled, not re-raised.** The repair marked it not actionable because the project never cites SurfaceTopology and its submission check refuses any mention of the name. I checked the reason: the project's list of roadmaps that are never cited includes SurfaceTopology, and the project's configuration says that a mention of a name on that list is refused. The reason holds. The mathematics of the two comparisons is still in the text (4.4 Comparison; Scope, "Not proved and not used"). The decision that remains is for a maintainer (last section).
- **F05 (connectedness at L = 0): repaired.** The route of 5.1(b) now splits: "For L = 0 there is one processor and no cable … connected by 1.3(a); this includes a = 0 with G_p the empty map. For L ≥ 1 and n ≥ 1, every G_p … has a + L·n ≥ 1 terminals, hence a vertex" (line 458). 1.3(a) applies at one index with the chain of no steps, and needs no nonempty piece.

The repaired patterns elsewhere: the Lean of 5.1(c) was sharpened in the same round to `G.Limited (2 ^ L * L / 2)`, matching the README's "one test for each cable"; I checked the argument (on a closed flow the wired stubs carry opposite values, so the test at one end of a cable is minus the test at the other) and the numbers (table). No other statement of the README is sharper than its Lean form, and no other statement of another roadmap is restated as a target.

### Elaboration, padding, signatures

`lake env lean` on `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean`, run from the content checkout: exit 0, seven warnings, all `declaration uses sorry`, one per theorem (lines 150, 208, 236, 247, 259, 301, 355). No `set_option`, no sorried data, no import of a roadmap module.

One-tactic probe on a copy, every sorried theorem (all seven, not a sample), with `rfl`, `infer_instance`, `simp` and `simp_all` in turn: none closes (seven errors each time). No declaration restates a definition, mirrors a Check or computes a small value. No padding.

The 39 declarations were compared with their README statements through their elaborated types: every binder the prose has is in the signature (`[Fintype V]`, `hG : G.Connected`, `[NeZero b]`, `Function.Injective t`, the stub hypotheses, `hb : b ≤ m + 1`, the panel hypothesis of the cable theorem). All 39 Lean names occur in the README, and every backticked name the README gives this roadmap is declared.

Headline theorems of the Summary and where they are stated: the disc criterion (2.3(c), `PortMap.isDisk_iff_counts`; 2.6(b), `MapWithStubs.isDisk_iff_counts`); routing (3.2(a), `PortMap.exists_routing`); sparse minors (4.3, `PortMap.card_arcs_le_of_limited`; 4.4(b) with (c), `PortMap.exists_limited_twice_totalGenus`); cables and grids (5.1(c), `limited_of_isCableAssembly`; 5.2, `grid_isPanel`). All are statable and stated; the two classes are cited to their owner.

The addition: the unit's declarations, appended to the definitions of `TauCetiRoadmap/PlanarMaps/Suggested.lean` that they use (`CombinatorialMap` through `IsPlanar`, lines 1 to 246, without the import of another roadmap's file, whose object is not built here), elaborate with three `sorry` warnings and no error from the addition.

### Adversarial computations

Exact rational arithmetic (Python fractions): for each map the space of flows is the null space of the vertex and oddness equations, and the area identity is tested on all pairs of basis flows. These are my own enumerations, not the author's random samples.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3(c), `PortMap.isDisk_iff_counts` | all 764 involutions on the 8 darts of two vertices, connected ones, every list of 1 to 3 distinct stubs | 10,752 cases; area identity holds in 5,664; the count-and-order condition holds in the same 5,664 | 0 mismatches | none |
| 2.3 Check, out of order | one vertex, four stubs, t = (0, 2, 1), flow (1,0), (0,1), (−1,−1), (0,0) | total area 1 − 1 + 1 = 1; area along t = −1 + 1 − 1 = −1; #V − E + F₀ = 1 | count holds, order fails, not a disk | none |
| 2.2(a) key identity | x = (1, 1, −2), y = (0, 1, −1), c = (0, 1, 2) | area = 1 − 1 + 1 = 1; Σ(2c + x)y = 0 + 3 − 2 = 1; Σ c·y = −1 | agrees; the variant fails | none |
| 2.4 labels | π = (d e), no marks, keys 0, 1 | labels (0, 0, none), (0, 1, none); at e: 0 ≤ 1, 0 ≠ 1, 1 = 0 + 1 | all four conditions pass | none |
| 2.5 criterion by labels | one vertex, four stubs, keys 0..3, t = (0, 1, 2) and (0, 2, 1) | roots 3, 3 + 1 = 3 + 1 in both; successor marks 1, 2, 0 against 2 at the first step | first ordered, second not | none |
| 2.6(b), `MapWithStubs.isDisk_iff_counts` | all 24 rotations × 10 involutions on 4 darts, connected, every nonempty list of distinct stubs | 672 cases; identity holds in 456; V − E + F₀ = 1 with the order holds in the same 456 | 0 mismatches | none |
| 2.6 Checks | D = {0,1,2}, σ = (0 1 2), α = 1; D = {0} | area(p, q, r) = wedge(p, q), area(p, r, q) = −wedge(p, q); only flow 0, 1 − 0 + 0 = 1 | as stated | none |
| 2.6, a fixed point of σ | D = {0,1,2}, σ = (1 2), α = (0 1), t = (2) | φ = (0 2 1), V − E + F₀ = 2 − 1 + 0 = 1; flows: u = 0 only | disk, as (b) says | none |
| 3.1 Check | one vertex, l = ((v,0), (v,0)) | admissible x has 2x(v,0) = 0; area 0 = 0; the list ((1,0), (−1,0)) is no u(l) | routing without open lift | none |
| 3.2 Check, genus one | the two-vertex map of line 306 | φ is one cycle of 8 darts; V − E + F = 2 − 3 + 1 = 0; V − E + F₀ = −1; flow (a, −a, 0, 0) at v has area 0 = area(a, −a) | routed, never a disk | none |
| 3.3(b) | window with k = 0 | the zero flow; area 0 = area of the empty list | open lift holds | none |
| 4.2 | #I = 3, l(i) = (a, b); general constants | 1 of 27 colourings; 27·2 ≤ 54 + 27; 54(2#S + k) + #S = 109#S + 54k | constants agree | none |
| 4.2 Check | 1,000 copies of one target | wedge(v, v) = 0, so every area is 0; length 1,000 > 200 | duplicate-free needed | none |
| 4.3, `card_arcs_le_of_limited` | G(1,1), G(2,3), singleton blocks, k = 0; S empty | 8 ≤ 436; 34 ≤ 1,308; 0 ≤ 54k; 200(#S+k) − (109#S+54k) = 91#S + 146k | holds | none |
| 4.4(a), (b), `exists_limited_twice_totalGenus` | all 764 port maps on two vertices, connected or not | rank of the area form on closed flows = 2c − χ in all 764; values 0 (589 maps), 2 (174), 4 (1) | 0 mismatches; 2c − χ natural | none |
| 4.4 Checks | one-vertex torus; figure eight | form 2(st′ − ts′), rank 2, χ = 0; flows a, −a, c, −c with area 0, χ = 1 − 2 + 3 = 2 | as stated | none |
| 5.1(c), `limited_of_isCableAssembly` | (L, n, a) = (3,1,0), (3,1,1), (2,2,0), (1,2,1), (0,1,2), one-row grid panels | closed flows of dimension 5, 5, 5, 1, 0; form rank 2, 2, 0, 0, 0; on the kernel of the 2^L·L/2 = 12, 12, 4, 1, 0 tests the form is 0 in all five; with all ends, 0 as well | holds with one test per cable | none |
| 5.1 Check, reversal | (2,2,0) with the unreversed wiring | form rank 2; value 2 on the kernel of the tests, of half or of all | reversal needed | none |
| 5.1 Check, uniqueness | L = n = 1, a = 0, two all-stub vertices with terminal 0 at one processor, none at the other | first clause empty; 6 darts fixed; the two port-0 darts fixed or exchanged: 2 involutions | not unique without panels | none |
| 5.1(b) at L = 0 | a = 0, n = 1, empty panel | 0 terminals, 0 vertices, one index | connected by 1.3(a) | none |
| 5.2, `grid_isPanel` | counts for G(n, m); b = 0 | (n+1)(m+1) − (2nm+n+m) + (nm+1) = 2; φ((0,0),0) = ((0,0),1), φ((0,0),1) = ((0,1),0) | order left to right; b = 0 is a closed disk | none |
| PlanarMaps §1.8 (addition) | σ a 4-cycle, α = 1; σ = (0 1 2 3), α = (0 1) | χ = 1 + 4 + 1 − 4 = 2, z = 1, χ(M°) = 0; φ = (0 2 3)(1), χ = 1 − 1 + 2 = 2, z = 0, χ(M°) = 2 | χ = χ(M°) + 2z | none |

Convention witnesses recomputed: φ = rot ∘ flip (at one vertex with ports 0, 1 paired, φ fixes (v,1) and cycles (v,0), (v,2), (v,3)); the unit square has area 2 here and 1 in PlanarPricesInPositiveCharacteristic §2.2, which says so in its own Check.

### Sources: the sample

No locator is flagged unverified. OAI26lib is a Lean library: its locators are file and declaration. I read each cited declaration in the text of the file at commit 25d68c0.

| target | read at | result |
|---|---|---|
| 1.2 | D/Disk.lean (Flow, Disk, OpenLift, Limited, Panel, lines 58 to 84); D/DiskBasic.lean (Flow.mono 100, Flow.zero 105, sum_boundary_eq 123, Flow.boundary_sum 131, Disk.closed 137, Disk.limited 148, Panel.limited 152) | as stated; the library asks `IsAddTorsionFree`, which the Locator line says |
| 1.3 | D/DiskBasic.lean (flow_rename_iff 173, Disk.rename, OpenLift.rename, Panel.rename, join 280, join_reach_iff 315, join_preconn_iff 341 with nonempty pieces, totalArea_sigma 348); D/Map.lean (rename 145, Preconn.rename 159) | hypotheses agree |
| 2.1 | D/DiskEuler.lean (rot 88, face 93, Net 99, A 123, B 130, C 138, deriv 148, D 163, D_injective 176, B_surjective 236) | agree; φ(d) = rot(flip d) |
| 2.2 | D/DiskEuler.lean (potential_exists 43, area_formula 76 and the open form at 58, Follows 300, integrate 303, integrated_area 344, disk_iff 361, criterion 390) | agree |
| 2.3 | written here | route checked; enumeration above |
| 2.4 | D/DiskEuler.lean (Runs 453, Check 468, root 488, root_step 520, root_root 551, bounded 576, label 600, valid 602, unique 615, at_root 647, Ordered 652, Ordered.each 655) | the four conditions and the order agree |
| 2.5 | D/DiskEuler.lean (finrank_A 412, mem_C 701, finrank_C 713, follows_iff 729, criterion_runs 746) | agree |
| 2.6 | written here | route checked; enumeration above |
| 3.1 | D/DiskRouting.lean (Routing 48, Flow.pair 34, Routing.openLift 71, with `Nodup`) | agree |
| 3.2 | D/DiskRouting.lean (Partial 92, partial_singleton 112, Partial.rotate 134, Partial.insert 181, partial_univ 282, exists_routing 344, HasOpenLift.assemblyStep 388); D/DiskSpec.lean (HasOpenLift 22) | agree |
| 4.1 | D/DiskRouting.lean (Skew 411, Balanced 412, LowRank 415, representatives 420, contraction 462); D/SeparatorSpec.lean (arcs 38); D/Map.lean (induce 122, Part 142) | agree |
| 4.2 | D/DiskRouting.lean (colors_count 604, slots_many 630, slot_bound 749 with 2#S + k, length_bound 816 with 200) | the library records 200; 109#S + 54k follows from the two lemmas as the route says |
| 4.3 | D/DiskRouting.lean (SparseGenus.assemblyStep 838); D/DiskSpec.lean (SparseGenus 28, Map.Panel.sparse 32); D/SeparatorSpec.lean (Sparse 46) | the library has 200, as the Locator line says |
| 4.4 | written here | route checked; enumeration above |
| 5.2 | D/DSLGrid.lean (turn 27, grid 57, connected 69, cell_glue 89, row_sweep 98, area_prefix 115, start 127, disk 130, terminal 176, terminal_iff 179, panel 191) | ports and terminals agree, b ≤ m + 1 |

Beyond the sample I read D/DiskWindow.lean (Window, Subs, glue_subs) and D/DiskCable.lean (neighbor_const, cableTerm, cableFlip, joinCables_preconn, joinCables_limited) for 3.3 and 5.1; they agree, and the README says where it goes beyond them.

### Library declarations opened at the pins

`IsAddTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`); `LinearMap.finrank_range_add_finrank_ker` and `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`); `Module.finrank_prod` and `Module.finrank_pi` (`Mathlib/LinearAlgebra/Dimension/Constructions.lean`); `LinearMap.finrank_le_finrank_of_injective` (`Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean`); `Equiv.Perm.SameCycle.setoid`, `Function.Involutive.toPerm`, `Function.minimalPeriod`, `finRotate`; `SimpleGraph.hammingGraph`, `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_adj`, `SimpleGraph.hammingGraph_connected` (`TauCeti/Combinatorics/SimpleGraph/Hamming.lean`; connectedness asks a nonempty alphabet, which `Bool` is, also at L = 0); `TauCeti.orbitCount`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_inv`, `Equiv.orbitCount_permCongr` (`TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`); `TauCeti.PermutationTriple.ofTwo`, `IsConnected` (degree nonzero and transitive), `eulerChar`, `genus`, `even_eulerChar`, `IsConnected.eulerChar_le_two`, `IsConnected.two_sub_two_mul_genus` (`TauCeti/Combinatorics/PermutationTriple/Basic.lean` and `EulerCharacteristic.lean`). All exist with the hypotheses the README gives.

### Duplication and ownership

A search of the pinned Mathlib and Tau Ceti by object (port maps, flows on darts with an area form, routings, limited maps, maps with stubs) finds none of them; the `IsDisk` of Tau Ceti is an analytic disc and no match. Across main and the open heads no other `Suggested.lean` declares a fully qualified name of this file. The routing theorem as a linear map and the bound 109·#S + 54k appear in no other roadmap; the two classes belong to PlanarPricesInPositiveCharacteristic §2.2 and are cited.

Overlap check: read NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic, EdgeSeparatorsOfMinorSparseGraphs, ArithmeticTensorPricesPartII, PlanarMaps (main and the head of pull request 7764) and UniformInfinitePlanarTriangulation; port maps and the area identity: ArithmeticTensorPricesPartII §8.1; flows on any list, disks, open lifts, panels: NoPatchRuleByDiagonalization §2.1; limited and sparse maps and the classes (OL), (SR): PlanarPricesInPositiveCharacteristic §2.2; minor-sparsity and rotation genus: EdgeSeparatorsOfMinorSparseGraphs; combinatorial maps: PlanarMaps, which receives maps with stubs as §1.8 from this package (C01 for the shared number); the third list is empty.

### Supplier citations, resolved now

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | YoungIntegrationAndRoughPaths §3.1 | main, line 333 | yes | Chen's identity, p < 2; comparison only |
| 1.1 | YoungIntegrationAndRoughPaths Layer 3 | main, line 331 | yes | signature and Lévy area; comparison only |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | pull request 7807, line 145 | yes | flows on any list in ℚ, ℚ²; (a) boundary sums; its Checks on repeated and non-stub lists |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | pull request 6991, line 683 | yes | maps with four ports, connectedness, area identity |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.2 | pull request 7654, line 140 | yes | limited maps; (b) a panel is limited by 0, panels with b ≥ 1 |
| 1.3, 2.1, 3.1, 3.3, 5.2 | NoPatchRuleByDiagonalization §2.1 | as above | yes | disks, open lifts, panels with any number of terminals |
| 2.6 | PlanarMaps §1.2 | main, line 262 | yes | `IsPlanar`: connected with Euler characteristic 2 |
| 2.6, 4.4 | PlanarMaps §1.8 (addition) | the unit under `additions/` | yes | χ = V − E + F, stub deletion, dichotomy, discs with a boundary |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | pull request 7807, line 376 | yes | (OL), "its route is planned for Part II" |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.2 | as above | yes | (a), the owner of the statement |
| 3.2 | GraphSearchStructure §4.2 | main, line 518 | yes | spanning trees of connected graphs; comparison only |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2 | as above | yes | connected partitions, arcs, limitation |
| 4.3 | NoPatchRuleByDiagonalization §§4.1, 2.2 | lines 376, 175 | yes | (SR); (b): at most 100(#s + k) edges of the minor |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.2 | as above | yes | (b), the owner; its outline gives 200 only |
| 4.3 | EdgeSeparatorsOfMinorSparseGraphs §1.1 | pull request 7764, line 74 | yes | labelled form; it counts nonempty parts, and arcs on S are arcs on its nonempty labels, so the two readings agree |
| 4.4 | PlanarMaps §§1.2, 1.5 | main, lines 262, 372 | yes | genus; the count over 𝔽₂, which the route redoes over ℚ |
| 4.4 | EdgeSeparatorsOfMinorSparseGraphs §§3.1, 3.4 | lines 279, 385 | yes | rotation genus; (3, 2g)-minor-sparsity; comparison only |
| 5.1 | NoPatchRuleByDiagonalization §§1.3, 2.1 | lines 87, 145 | yes | scales, processors, neighbours; panels |
| addition 1.8 | PlanarMaps §§1.1, 1.2, 3.5 | main, lines 202, 262, 1064 | yes | `CombinatorialMap`, its triple, disks with an outer face |

The addition: it belongs in PlanarMaps Layer 1 (it is about every combinatorial map with fixed darts allowed, not about port maps), stands after 1.7 and before the layer's Examples, takes the next id of main, is a `###` heading like 1.7, carries a needs line in the layer's form, no record line and no source line; its statements follow from PlanarMaps §§1.1 and 1.2 and the pinned Tau Ceti declarations by the route it writes, which I checked step by step (the cycles of φ made of stubs are the cycles of σ made of stubs; a connected map with such a cycle has α = 1).

Mechanical checks:

```text
depcheck: 77 roadmaps, 273 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at bc4377d); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against 494b83979b00 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or moved line. Every supplier is on main or earlier in the merge order.

### Completeness, principles, record

Every section has its hypotheses, a locator or "written here", a needs line and a route; every layer its Dependencies. Every Check I evaluated is true and separates the statement from a named wrong variant. No route-specific shortcut, no algorithm, no copied passage, no machine path, no process residue in the README, the Lean file, the manifest or the addition. `metadata.toml` has `core = true` for a roadmap in combinatorics, which is right. The layers are the roadmap's own: the library's file DiskEuler is split over 2.1, 2.2, 2.4 and 2.5 with 2.3 and 2.6 added, DiskRouting is split between Layers 3 and 4, and the needs lines force areas and flows before the criterion, routing (3.2) before contraction (4.1) and contraction before the slot bound (4.2).

Downstream use: the class (OL) (NoPatchRuleByDiagonalization §4.1, PlanarPricesInPositiveCharacteristic §2.2(a)), 4 clauses: finite connected port map → Conventions; any set S of stubs → 3.2(a); an ordering without repetition → the list of 3.2(a); open lifts along it → 3.1 on that list.

Downstream use: the class (SR) (PlanarPricesInPositiveCharacteristic §2.2(b)), 4 clauses: finite map limited by k → Conventions, same test τ; connected partition and a finite set of parts → 4.1; arcs as ordered pairs of distinct parts → the lists of 4.1; at most 200(#s + k) → 4.2 and 4.3, through 109#s + 54k.

Downstream use: limitation of cable assemblies, used by the later parts with 4.3, 3 clauses: panels with a + L·n terminals → NoPatchRuleByDiagonalization §2.1; the join with reversed slots → 1.3 and 5.1; limited by the number of cables → 5.1(c), in Lean with `IsCableAssembly`.

In Lean the two classes are not restated, by ownership; the theorems they follow from are, and elaborate without a hypothesis the README lacks.

Filed text: 9 sections compared (scope and notions, §§1 to 7, why it matters); departures: none. The comparison citations of SurfaceTopology in the filed text, §2 Comparison and §5 Comparison (iii) of board issue 40722, remain uncarried by name: that is finding F04 of round 1, settled as not actionable, and not a new departure. The filed statements are all carried: §1(b) as 1.2(c) beside the wider 1.2(a) and (b); §3(d) and §5(c) as citations of their owner; §5 Comparison (ii) as the target 4.4; §6 with L, n ≥ 1 inside 5.1, whose (c) keeps the N·L tests beside the halved count; the addition moved from "an addition to PlanarMaps §1.2" to the end of the layer as §1.8. The end goal of the filed text opens the Summary.

## Beyond the filed text

Flows and boundary sums for groups without elements of order 2; the criterion for maps with stubs of any rotation as a target (2.6); the rank form of limitation and the integrality of the total genus (4.4(a), (c)); cable assemblies for all natural L, n, a and with one test per cable; the Checks of round 1's repair (uniqueness needs panels, the empty panel at L = 0, the L = 3 instances).

Source independence: 25 passages compared with 1 source (the 15 sampled locators and 10 passages of prose and docstrings, among them the partial merger of 3.2, the colouring route of 4.2, the labels of 2.4, the window of 3.3, the cable assembly of 5.1 and the docstrings of `Limited`, `IsFlow`, `IsPanel`), none shared beyond single terms the mathematics fixes; largest share OAI26lib, 15 of 15 locators; contents compared with the files of OAI26lib's folder Diagonal: independent (five layers against six files, two of them split, three sections written here).

Research link: The README places this disc theory under the failure of the patch rule of NoPatchRuleByDiagonalization, which the OpenAI formal library (2026) uses towards statements on divisor classes of surfaces over finite fields and on Ш and ranks over function fields; 4.3 and 4.4 are compared with minor-sparsity of graphs of bounded genus. Rests on the README and the filed text.

Scope: POSSIBLY OUT OF SCOPE — Field: combinatorics, passes. Published mathematics: the only source is OAI26lib (a formal library, not refereed); the maintainers' decision 1 covers what it carries (2.3, 3.2, 4.3, 5.1, 5.2). The headlines 2.6(b) and 4.4(b) are written here, carried by neither development, and no refereed source is cited for them; none was searched for beyond the README's references. Personal mathematics: no cited author matches the pull request's author. Fit: rests on Tau Ceti's permutation triples and Mathlib's linear algebra.

## Not verifiable

- The author's random samples (786, 729, 700, 310, 300, 2,784 and 3,000 instances) carry no seed; I did not reproduce those counts, and report exhaustive enumerations of my own instead.
- The whole of `TauCetiRoadmap/PlanarMaps/Suggested.lean` with the addition appended was not elaborated: it imports another roadmap's file whose object is not built here. The addition was elaborated against the definitions it uses.
- D/Scale.lean and D/Soup.lean, cited by 5.1 for scales and the neighbour, were not opened: 5.1 is outside the sample, and its statements were checked on D/DiskCable.lean and by computation.
- The licence files of the source repository were not opened; the manifest and the filed text record Apache-2.0.

Automatic checks set aside as false positives: the eleven Lean names reported as found nowhere are this roadmap's own declarations and elaborate; the report that "PlanarMaps §1.8" is defined only by an open revision confuses that pull request's §1.8 with this package's own addition of the same number (C01).

## Source issues

- none

## For the human reviewers

- Scope: 2.6(b) and 4.4(b) (README lines 236 and 410) are marked "written here"; OAI26lib does not carry them and the README cites no refereed source for them. Does decision 1 cover them?
- Filed text: the filed comparisons cite SurfaceTopology (board issue 40722, §2 and §5 Comparison); the project never cites that roadmap, so the README keeps the mathematics without the name. Waive the filed citation, or allow the mention?
- Licence: `wedge`, `PortMap.Limited`, `PortMap.arcs`, `PortMap.IsPanel` and `gridTerminal` of `Suggested.lean` agree in statement with `Disk.lean`, `SeparatorSpec.lean` and `DSLGrid.lean` of openai/math (recorded as Apache-2.0).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "70a6c48754af2e626b224dea78279efca00a3208", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
