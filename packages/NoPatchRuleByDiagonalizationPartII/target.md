Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartII
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part II: discs, routing and sparse minors of port maps

Filed as board issue #40722. It is the second entry of a family of ten, which restates the part of the collection's Lean development that proves the failure of the patch rule:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | target triaged `design`; design submitted (job #41591, board pull request #41683, head 3d77636), round 2 of review: needs changes, one P2 finding outside this part's subject; not yet in the merge order |
| II | this roadmap | target #40722 |
| III–X | NoPatchRuleByDiagonalizationPartIII, …, PartX | targets #40844, #40748, #40750, #40782, #40785, #40846, #40917, #40922, available, no triage file |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed and starts where Part I stops.
- Part I's design states the readings, the formats and the named statements, and leaves the routes of the classes to the later parts. Its 4.1 names the two classes this target proves: (OL), the open lifts of PlanarPricesInPositiveCharacteristic §2.2(a), and (SR), the sparse minors of its §2.2(b), each with "Part II" as the part that writes its route.
- This target uses Part I's vocabulary and plans nothing Part I plans. It adds the theory of discs on port maps: the area calculus, the disc criterion, routing, substitution, sparse minors, cable assemblies and grids.
- Base is Part I, as for the other later parts of a family on the board (the board's convention: the base is the family's first part).

**No merge.** Compared by object (structures, statements, the suppliers their files name) with every open target and design on the board:
- *Parts III–X.* They cite this target by its filed section numbers (Consumers) and plan none of its objects. Part III certifies panels at radius one using the labels of filed §2(c)–(d); it does not restate them.
- *NoPatchRuleByDiagonalization (Part I).* It overlaps in three degenerate facts (its 2.1(a)–(c)) and two comparisons (its 2.2(a)–(b)). The design cites them (correction C2); that is a section boundary, not two plans of one theory.
- *EdgeSeparatorsOfMinorSparseGraphs (design #41167).* General minor-sparse graphs, rotation genus and separators. It plans no flow, area identity, routing or port-map statement; its design names this target as a consumer of its 1.1 and 3.1–3.4. Supplier or comparison, not a merge.
- *LocalCertificationOfGraphProperties (#40836, parked on references).* Labelling schemes on graphs. Its §10 (schemes with a unique accepted labelling) is of the same kind as filed §2(c), but its objects are rooted trees in graphs, not runs of a permutation. Shares a style of statement only.
- No other open target or design states port maps, flows, signed areas of flows, discs, open lifts or limited maps.

**Not planned elsewhere.** Details and search patterns are in the report.
- `roadmaps grep` on main and at every open roadmap head finds "open lifts" and "flows exposed on a list" only in PlanarPricesInPositiveCharacteristic (#7654) §2.2. That section states (OL) and (SR) with an outline of the library's steps ("Route detail: an outline"), so the complete routes are this target's (correction C3).
- ArithmeticTensorPricesPartII (#6991) §8.1 defines port maps and the area identity ("disk") and remarks that a map drawn in a disc satisfies it, the converse not claimed. It proves no criterion.
- No roadmap mentions maps with stubs, a combinatorial disc with a boundary list, routing of boundary flows, cable assemblies or the grid as a panel.
- The pinned Mathlib and Tau Ceti have no port maps, flows or areas of flows. Tau Ceti has the hypercube and its connectivity (C6), and permutation triples with their Euler characteristic (BelyiMaps).

## Numbering used in this brief

**This target.** §1–§7 and their clauses are the filed numbering (packages/NoPatchRuleByDiagonalizationPartII/filed.md). The design renumbers into Layer.section ids, as Part I's design did. Parts III–X cite the filed numbers (Consumers), so the README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by Part I's filed numbers. Part I's submitted design renumbered them, and its vocabulary is mostly imported from two open pull requests:

| Filed citation | Where it is at Part I's design (head 3d77636) |
| --- | --- |
| Part I §2 (scales: L, n, N = 2^L, processors, neighbours) | 1.3 (scales of ArithmeticTensorPricesPartII §8.1) |
| Part I §4(a) (port maps, stubs, connected maps, induced maps, partitions into connected blocks) | Layer 2 opening text; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 |
| Part I §4(b) (flows with exposed list, wedge, area, total area, disk, open lift, limited by k) | 2.1; ArithmeticTensorPricesPartII §8.1 (area identity); PlanarPricesInPositiveCharacteristic §2.2 (flows, open lifts, limited maps) |
| Part I §4(c) (panels) | 2.1 (every b ∈ ℕ); PlanarPricesInPositiveCharacteristic §2.2 (b ≥ 1) |
| Part I §4(d) (arcs, k-sparse, cut size) | PlanarPricesInPositiveCharacteristic §2.2 ("sparse up to k", crossing number); comparison with minors 2.2(b) |
| Part I §9(a), §9(b) (the classes (OL), (SR)) | 4.1 (OL), (SR) = PlanarPricesInPositiveCharacteristic §2.2(a), (b) |

Part I's design is still under review; the design of this part re-reads it at its then head.

**EdgeSeparatorsOfMinorSparseGraphs.** The filing cites a numbering of the target. At its design (board pull request of job #41167, head dd5f455):

| Filed citation | EdgeSeparatorsOfMinorSparseGraphs design |
| --- | --- |
| §1(a), (c, k)-minor-sparsity, and the "§1 Check" on ordered pairs | 1.1 (minor-sparsity and its labelled form; its locator line names the collection's form with c = 100) |
| §3 (genus of a simple graph with a rotation) | 3.1 (rotation systems and rotation genus) |
| §3(c), (3, 2g)-minor-sparsity | 3.4 |
| total genus of a map | 3.5 |

## Generality decisions (binding on the design)

- **G1. The disc criterion on maps with stubs of any rotation.**
  - The route of filed §2(a), (b) and (e) never uses the number four. Replace rot by any permutation σ of a finite dart set and keep φ = σ∘flip. Then the port sums become sums over the cycles of σ, they still telescope for ∂c(d) = c(σd) − c(d), and the total area is still well defined: the vertex sums vanish, so a closed list may be rotated (filed §1(a)).
  - The design therefore states the criterion for every finite connected map with stubs (D, σ, α), α an involution whose fixed points are the stubs, with distinct stubs t_0, …, t_(b−1), b ≥ 1. This is the carrier of the addition to PlanarMaps (G4). Statement: every ℚ²-flow with boundary t has total area area(u(t)) iff #(cycles of σ) − E + F₀ = 1 and t lies on one cycle of φ in this cyclic order; iff (M, t) is a disc with boundary t.
  - This general statement is a final target beside the filed four-port one (§2(b), (e)), which stays as filed and is its instance σ = rot. The filed Comparison of §2 ("by (e), Disk(G, t) holds iff (G, t) is a disc with boundary t") becomes this theorem's instance. Filed §2(c) is already stated for any permutation, so it needs no change.
- **G2. Flows in groups without 2-torsion.** Filed §1(b) states the vanishing at stubs off l, and the boundary sum, for groups that are torsion-free (the Lean asks `IsAddTorsionFree`). The route uses only u(d) = −u(d) ⇒ u(d) = 0, which holds exactly when the group has no element of order 2.
  - State §1(b) for abelian groups without elements of order 2. ℤ/3 is an instance that is not torsion-free.
  - Torsion-free groups are the filed instance, and they stay named. The filed counterexample in ℤ/2 shows the hypothesis is sharp.
- **G3. Cable assemblies over every hypercube.** Filed §6 fixes a scale of Part I, but its statements use only L ≥ 1, n ≥ 1, a ∈ ℕ, the cube {0,1}^L and the neighbour map.
  - State §6(a)–(c) for all L, n ≥ 1 and a: the assembly is limited by 2^L·L.
  - The scale (Part I 1.3) is the instance that Parts V and IX use, with N = 2^L.
- **G4. The addition to PlanarMaps stays an addition.** The filing writes, in §2's Needs, an addition to PlanarMaps §1.2:
  - maps with stubs and their triple (BelyiMaps 0.1), with χ = V − E + F, χ ≤ 2, χ even and χ = 2 − 2·genus for connected ones (BelyiMaps 0.6);
  - the stub deletion M°, with χ = χ(M°) + 2z;
  - the dichotomy: one vertex without edges, or z = 0 and M° connected;
  - discs with a boundary list.

  Keep it a planned addition to PlanarMaps (on main), as a new section at the end of PlanarMaps Layer 1, with the sentence that it extends §1.2. Do not withdraw it into an own section; the board refuses withdrawing a filed addition. PlanarMaps owns the combinatorial-map carrier, and its Scope excludes only the topology and the genus-g theory beyond Layer 1's definitions. Coordinate the new id with EdgeSeparatorsOfMinorSparseGraphs, whose 3.5 (deleting and contracting an edge of a map) also says it "belongs with PlanarMaps Layer 1".
- **G5. Four ports elsewhere.** §§3–7 stay on port maps with four ports, the form every consumer uses. The design may state §3 (routing) and §5(a) (contraction) on maps with stubs as well, when their routes are unchanged. It must not do so at the cost of the four-port statements the consumers cite.
- **G6. The constant of §5.** State both forms: the proved bound Σ|l(i)| ≤ 109·#S + 54k, and the filed 200(#S + k), which is (SR)'s constant.

## Corrections the design must make

- **C1. Part I locators.** Cite Part I's design numbering by the table above, and re-check it at the design's head when writing.
- **C2. What Part I already states.** Cite these, and add only the generalisation:
  - Part I 2.1(a) (boundary sums of ℚ²-flows on a list of distinct stubs) is the ℚ² case of filed §1(b). State §1(b) as its generalisation (G2) and say so.
  - Part I 2.1(b) (one vertex with four stubs is a disc along its ports in port order, not along every order) is the filed Check of §2 ("One vertex with four stubs") for b = 4.
  - Part I 2.1(c) is the empty map.
  - Part I 2.2(a) compares port maps *without* stubs with PlanarMaps §1.1. The addition (G4) extends that comparison to stubs; cite 2.2(a) for the stub-free case.
  - Part I 2.2(b) (the arcs of a partition form a minor; k-sparse gives at most 100(#s + k) edges) is filed §5 Comparison (i). Cite it there.
- **C3. (OL) and (SR) are statements of PlanarPricesInPositiveCharacteristic §2.2(a) and (b).**
  - Filed §3(d) and §5(c) are their complete routes, not second statements. Write "the class (OL) of Part I 4.1, which is PlanarPricesInPositiveCharacteristic §2.2(a), holds", with the route here.
  - "A panel is limited by 0, so 0-sparse" is also stated in §2.2(b) there, with a one-line route. Cite it in filed §1(b) and §5(c), and do not prove it a second time.
- **C4. Panels with no terminal.** Part I 2.1 defines panels for every b ∈ ℕ, while PlanarPricesInPositiveCharacteristic §2.2 asks b ≥ 1. Filed §1(b) ("a panel is Limited(G, 0)") and §4 (windows with b terminals) hold for every b. Use Part I's definition and say which instance each consumer needs.
- **C5. Comparisons with roadmaps that are not earlier in the merge order.**
  - EdgeSeparatorsOfMinorSparseGraphs is a board design, not in the merge order. Its design lists this target as a consumer and says it must come after. Cite its 1.1, 3.1, 3.4 and 3.5 on *Needs* lines only once it is ordered before this roadmap. Otherwise state the comparisons of filed §5 (i)–(iii) in prose without a supply citation, as Part I's design did with the same roadmap.
  - SurfaceTopology is in open pull request #271 and not in the merge order. Its Layers 5 (item (vii)), 7 and 10 are comparisons: cite them in prose only, never on *Needs* lines. edge_bound_of_isPlanar and isPlanar_of_isMinor are names in that README, not pinned Lean. Write them unbackticked.
- **C6. Hypercube connectivity is Tau Ceti's.** Filed §6(a) (a function on {0,1}^L unchanged across every coordinate is constant) follows from Tau Ceti's `SimpleGraph.hammingGraph_connected` for `SimpleGraph.hypercube` (TauCeti/Combinatorics/SimpleGraph/Hamming.lean), since `SimpleGraph.hypercube L` is the Hamming graph on `Fin L → Bool`. Cite it as the route; the filed induction is the Lean's and may stay as a remark.
- **C7. Lean locators.** Cite the collection's library by file and declaration name at commit 25d68c0 (e.g. "DiskEuler.lean (disk_iff, criterion_runs)"), not by line. Every filed line locator was checked at that commit and agrees (report), but lines move.
- **C8. The open question of §5 (iv).**
  - Whether Limited(G, k) forces 2Γ ≤ k is equivalent to this: the rank of the area form on closed flows of a connected map is 2 − χ. Limited(G, k) holds iff that rank is at most k, because the first coordinates allowed by a test must lie in the radical of the form on closed flows.
  - The triage recomputed the filed observation on 549 further random connected maps with at most three vertices, with no exception (report). The design keeps it a comparison and does not claim it.
  - Classically it is the nondegeneracy of the intersection pairing on the first homology of a closed orientable surface. No roadmap on the tree states that pairing combinatorially, and it is outside this part.

## Scope

This roadmap owns:

- the area calculus of lists of plane vectors, flows with boundary l with values in any abelian group, their boundary sums (G2), the passage from a disc to a closed disc and to limited maps, transport along bijections of vertex types, and joins of port maps along stubs with their connectivity and additivity of total areas (filed §1);
- the disc criterion: the spaces A, B, C and the map 𝒟, the equivalence of the area identity with surjectivity of 𝒟 plus the boundary order, its dimension form and its form in counts, for port maps and for maps with stubs of any rotation (filed §2(a), (b), (e); G1);
- run structures on a finite set with a permutation, marks and keys, their labels, the local check those labels pass and its uniqueness, the count of marks under the order condition, and the criterion of the area identity by labels (filed §2(c)–(d));
- routings, partial mergers and the routing theorem, with the open lift it gives; the complete route of (OL) (filed §3; C3);
- windows, substitution and the theorem that substituting discs for windows keeps panels, with the remark that a disc window lifts openly (filed §4);
- families of lists of rank at most k, contraction of a limited map along a partition into connected blocks, the slot bound by colourings, and the complete route of (SR) (filed §5; C3, G6);
- cable assemblies of panels over the hypercube, their connectivity and their limitation by one test per cable end (filed §6; G3);
- grids and the theorem that they are panels (filed §7);
- written here: the comparisons of filed §2 and §5 (ii)–(iii) (every finite port map is limited by twice its total genus, and the classical edge bound gives the same sparsity for k ≥ 2Γ), and the addition to PlanarMaps Layer 1 (G4).

Boundaries:

- *Stated elsewhere and cited.*
  - ArithmeticTensorPricesPartII §8.1: port maps, connectedness, the area identity, scales.
  - PlanarPricesInPositiveCharacteristic §2.2: flows exposed on a list, open lifts, limited maps, partitions, arcs, sparseness, panels with b ≥ 1, the statements (a) and (b).
  - Part I: scales (1.3), panels for every b and the degenerate facts (2.1), the comparisons for stub-free maps and minors (2.2), the names of the classes (4.1).
  - PlanarMaps §§1.1–1.2 and BelyiMaps 0.1, 0.6: combinatorial maps, Euler characteristic and genus of triples.
  - Tau Ceti: the hypercube and its connectivity.
- *Not in this part* (as filed):
  - the radius-one certificate of panels, which applies filed §2(c)–(d) with schemes of names and sums (Part III);
  - the separators (Part III, on the merging rounds of EdgeSeparatorsOfMinorSparseGraphs 8.1–8.3 and 9.1);
  - the uses of §§3–7 in the compression and phase arguments (Parts IV, VII–X).
- *Not proved, and not used:*
  - the drawing of a disc with boundary t in a closed disc;
  - the converse of the comparison (ii) of §5 (C8);
  - any surface.

## Final targets

Notation as filed: port maps on finite V with darts V × ℤ/4 and flip; Disk, OpenLift, Limited and Sparse as in the vocabulary of PlanarPricesInPositiveCharacteristic §2.2 and Part I 2.1; area(p) = Σ_(i<j) wedge(p_i, p_j). Every locator is OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal.

1. **Area calculus and joins** (filed §1).
   - (a) area(a ++ b) = area(a) + area(b) + wedge(Σa, Σb), with its corollaries: rotation of a closed list, reversal, negation, zero vectors.
   - (b) For an abelian group A without elements of order 2 (G2), a flow with boundary l vanishes at every stub off l. When V is finite and l is a duplicate-free list of stubs, Σ_(d∈l) u(d) = 0. If the members of l are stubs, Disk(G, l) gives Disk(G, ()) and Limited(G, k) for every k. Disk, OpenLift and panels transport along bijections of vertex types.
   - (c) Join of a family (G_i) along injective stub maps and an involution of ⊔B_i, for connected G_i. Two vertices are joined in the join iff their indices are joined by wiring steps. With nonempty V_i, the join is connected iff the index graph is. For finite I and V_i, the total area is the sum of the total areas of the restrictions.

   Lean: D/DiskBasic.lean (area_append, area_cycle, area_reverse, area_map_neg, Flow.zero, Flow.boundary_sum, Disk.closed, Disk.limited, Disk.rename, OpenLift.rename, Panel.rename, join, join_reach_iff, join_preconn_iff, totalArea_sigma). Status T1.
2. **The disc criterion** (filed §2(a), (b), (e)).
   - Hypotheses: V finite, G connected, b ≥ 1 and t a list of b distinct stubs.
   - Statements:
     - ∂ maps C into the flows with boundary t, 𝒟 is injective, and B is onto.
     - Disk(G, t) ⟺ 𝒟 is onto and every c ∈ C follows the boundary ⟺ dim C + #V = dim A + 1 and every c ∈ C follows the boundary ⟺ #V − E(G) + F₀ = 1 and t_0, …, t_(b−1) lie on one cycle of φ = rot∘flip in this cyclic order. In that case F₀ = F − 1 and #V − E + F = 2.

   Lean: D/DiskEuler.lean (Net, A, B, C, D, D_injective, B_surjective, Follows, disk_iff, criterion, finrank_A, finrank_C, follows_iff). Status T1; the form in counts is written here.
3. **The disc criterion on maps with stubs** (G1). The same equivalences for every finite connected map with stubs (D, σ, α) and distinct stubs t, b ≥ 1, with φ = σα, and the identification with discs with boundary t of the addition to PlanarMaps (G4). Target 2 is its instance σ = rot. Written here; T1 by the route of filed §2 with rot replaced by σ.
4. **Runs and labels with unique local checks** (filed §2(c)–(d)).
   - Hypotheses: a run structure (π, m, κ) on a finite set X with b marks, the keys injective and marked keys below unmarked ones.
   - Statements:
     - The labels pass the local check at every element, and no other labelling does.
     - If the structure is ordered and exactly one element is marked 0, each mark occurs exactly once.
     - For a boundary net with π = φ and m(d) = i exactly at d = t_i: Disk(G, t) holds iff #roots + #V = #{d : d marked or κ(d) < κ(flip d)} + 1 and the structure is ordered.

   Lean: D/DiskEuler.lean (Runs, Check, label, valid, unique, Ordered, Ordered.each, criterion_runs). Status T1.
5. **Routing and (OL)** (filed §3).
   - For V finite, G connected and any set S of stubs, there are a duplicate-free list l enumerating S and a routing of G for l. A duplicate-free l with a routing gives OpenLift(G, l).
   - Hence the class (OL) of Part I 4.1 (PlanarPricesInPositiveCharacteristic §2.2(a)) holds, with complete route.

   Lean: D/DiskRouting.lean (Routing, Routing.openLift, Partial, partial_univ, exists_routing, HasOpenLift.assemblyStep). Status T1.
6. **Substitution in panels** (filed §4(c)).
   - Hypotheses: a finite index set; windows W_i and W′_i with the same b and k_i, W′_i substituting for W_i; an involution of the ports.
   - Statement: if the glued map of the W_i is a panel for its terminals, so is the glued map of the W′_i.
   - Also: a connected window with Disk(W, s) has OpenLift(W, s).

   Lean: D/DiskWindow.lean (Window, Subs, glue, glue_preconn_iff, glue_subs). Status T1; the remark is written here.
7. **Sparse minors and (SR)** (filed §5).
   - (a) For V and I finite, Limited(G, k) and a partition p into connected blocks, the arc lists on S ⊆ I can be chosen duplicate-free with rank at most k.
   - (b) For duplicate-free lists with i ∉ l(i), l(i) empty off S and rank at most k: Σ_i |l(i)| ≤ 109·#S + 54k ≤ 200(#S + k).
   - (c) Hence, for V finite, Limited(G, k) implies Sparse(G, k): the class (SR) of Part I 4.1 (PlanarPricesInPositiveCharacteristic §2.2(b)) holds, with complete route.

   Lean: D/DiskRouting.lean (Skew, Balanced, LowRank, contraction, slot_bound, length_bound, SparseGenus.assemblyStep); D/DiskSpec.lean (Map.Panel.sparse). Status T1.
8. **Every port map is limited by twice its total genus** (filed §5 Comparison (ii), written here). For a finite port map G, let Γ = Σ over the components of (2 − χ)/2, with χ = #V − E + F counted with all cycles of φ. Then G is Limited(G, 2Γ), and hence Sparse(G, 2Γ). Status T1 (written here). Its converse is not claimed (C8).
9. **Cable assemblies** (filed §6; G3).
   - Hypotheses: L, n ≥ 1, a ∈ ℕ, and a panel with a + L·n terminals for each p ∈ {0,1}^L.
   - Statements: the cable assembly is connected, and, when every V_p is finite, Limited by 2^L·L through the sums over the n stubs of each cable end.
   - At a scale of Part I 1.3 this is the filed Limited(N·L).

   Lean: D/DiskCable.lean (neighbor_const, joinCables, joinCables_preconn, joinCables_limited). Status T1.
10. **Grids are panels** (filed §7). For n, m ≥ 0 and b ≤ m + 1:
    - G(n, m) is connected;
    - it is a disc along the up-ports of (0, 0), …, (0, b − 1) in this order;
    - with the terminals j at (0, j), j < b, it is a panel with b terminals.

    Lean: D/DSLGrid.lean (grid, connected, row_sweep, disk, panel). Status T1.
11. **The addition to PlanarMaps Layer 1** (G4, written here). Maps with stubs:
    - their Euler characteristic and genus, with χ ≤ 2, even and equal to 2 − 2·genus when connected;
    - χ = χ(M°) + 2z;
    - the dichotomy;
    - discs with a boundary list.

    It is planned as a unit for PlanarMaps, not as a section of this roadmap.

`Suggested.lean` states targets 2, 3, 5, 7, 9 and 10, with targets 4 and 6 if the carriers stay small. It uses simple definitions only:
- port maps, flows and areas;
- Disk, OpenLift, Limited, Panel and Sparse, restated under their names because a roadmap file cannot import another;
- maps with stubs as an involution and a permutation of a finite type.

It has no sorry'd data.

## Suppliers

- **Earlier in the merge order (open roadmap pull requests):**
  - ArithmeticTensorPricesPartII (#6991, position 517) §8.1: port maps, connectedness, the area identity, scales.
  - PlanarPricesInPositiveCharacteristic (#7654, position 520) §2.2: the vocabulary of flows, open lifts, limited and sparse maps, panels with b ≥ 1, and the statements (a), (b).
- **The base (a board design, not yet in the merge order):** NoPatchRuleByDiagonalization:
  - 1.3, scales;
  - Layer 2: 2.1 (panels for every b; boundary sums; one vertex; the empty map) and 2.2 (comparisons);
  - 4.1, the names (OL) and (SR).

  This roadmap goes after it.
- **On main:**
  - PlanarMaps §§1.1, 1.2 (carrier, Euler characteristic, genus; the addition G4 extends §1.2); §1.5 (the cycle-space route, comparison); §3.5 (disks with an outer face, comparison).
  - BelyiMaps 0.1, 0.6 (permutation triples, Euler characteristic; implemented in Tau Ceti).
  - LaplacianSpectraAndSpanningTrees §11.3 (minors, through Part I 2.2(b)).
  - GraphSearchStructure §4.2 (spanning trees; comparison for filed §3).
  - YoungIntegrationAndRoughPaths §3.1 and Layer 3, Examples (Chen's identity and the Lévy area; comparison for filed §1).
- **To be ordered before this roadmap (C5):** EdgeSeparatorsOfMinorSparseGraphs (design #41167): 1.1, 3.1, 3.4, 3.5, for the comparisons of filed §5.
- **Comparison only, open pull request not in the merge order (C5):** SurfaceTopology (#271) Layers 5, 7, 10.
- **Mathlib (all confirmed at the pin):**
  - `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `LinearMap.finrank_le_finrank_of_injective`, `Module.finrank_prod`;
  - ℚ-linear maps, `Equiv.Perm`, `Function.Involutive`, `List.Nodup`, `Finset.sum`.
- **Tau Ceti (confirmed at the pin):**
  - `SimpleGraph.hypercube`, `SimpleGraph.hammingGraph_connected` (TauCeti/Combinatorics/SimpleGraph/Hamming.lean);
  - `TauCeti.PermutationTriple.eulerChar`, `TauCeti.PermutationTriple.genus`, `TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`, `TauCeti.PermutationTriple.even_eulerChar`, `TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus` (through PlanarMaps §1.2 and BelyiMaps 0.6, for the addition).

## Consumers

The later parts of this roadmap cite this target by its filed section numbers (from their filed texts; the design's id table must cover each):

| Part | Cites |
| --- | --- |
| III (#40844), local certificates | §2(c), §2(d): the labels and the criterion by labels, for the panel certificate (PC) |
| IV (#40748), bit language and slabs | §7: grids are panels, to lay derivations on a grid |
| V (#40750), host diagonal | §6(a): constancy on the hypercube |
| VI (#40782), crossing implies patch (dyadic) | §1(a)–(c), §2(e), the Comparison of §2 |
| VII (#40785), grammars of records with sockets | §1(b)–(c), §3, §4(a)–(c), §5 |
| VIII (#40846), the compression round | §3(d), §4(a), §5(c) |
| IX (#40917), compression implies phase A | §5(c), §6(a)–(c) (with a = ℓ_h) |
| X (#40922), phase B and the final statements | §3(d), §5(c) |

Through Part I 4.1 and 4.3, the classes (OL) and (SR) enter the inputs (I2_φ) and (I3_φ), and so the failure of the patch rule in every reading (Part I 5.2). That failure reaches the end goals that Part I's Summary names, through PlanarPricesInPositiveCharacteristic §2.5 and ArithmeticTensorPricesPartII §8.1. PlanarMaps receives the addition (G4).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal, commit 25d68c0.
  - Licence class `author-page`, certified, Apache-2.0. Machine-written and unrefereed; consulted as text, not built.
  - Same key, commit and licence as Part I and PlanarPricesInPositiveCharacteristic. Recorded in packages/NoPatchRuleByDiagonalizationPartII/sources.toml.
  - Files restated: DiskBasic, DiskEuler, DiskRouting, DiskWindow, DiskSpec, DiskCable, Scale, Soup (the neighbour map) and DSLGrid. All were read through the sources service at that commit, and every file:line locator of the filed Source lines agrees there (report).
- **No book or paper is cited**, as filed. The classical facts the comparisons name are cited at their homes in the tree: Euler characteristic of permutation triples (BelyiMaps 0.6), cycle space and face boundaries (PlanarMaps §1.5), Chen's identity (YoungIntegrationAndRoughPaths §3.1), rotation genus and minor-sparsity (EdgeSeparatorsOfMinorSparseGraphs), surfaces (SurfaceTopology).
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **The base is a design under review.** Part I's design (board pull request #41683) is in round 2 of review and not in the merge order, so its section ids may still move. The design of this part must read Part I at its head when writing. It follows the board's citation forms for a supplier that is only a board design (signed citations were tolerated at the design stage; the package stage may need the bare form). It must also check that Part I enters the merge order after position 520 and before this roadmap.
2. **Open supplier pull requests.** ArithmeticTensorPricesPartII (#6991) and PlanarPricesInPositiveCharacteristic (#7654) are still open. If either renumbers §8.1 or §2.2, the citations must follow. Run `roadmaps overlaps` on both before submitting.
3. **The addition to PlanarMaps (G4).**
   - A design repair cannot write `additions/` files, and at the package stage the section check applies no addition. So citations of the new PlanarMaps id stay unresolved until the unit is on main. On *Needs* lines, cite the layer the unit ends (PlanarMaps Layer 1) and keep the exact id elsewhere. Flag the staging question to the maintainer rather than withdraw the addition.
   - PlanarMaps is also touched by open pull request #7229, which drops none of the ids cited here today.
   - The new id must not collide with a unit EdgeSeparatorsOfMinorSparseGraphs may yet place at the end of PlanarMaps Layer 1.
4. **EdgeSeparatorsOfMinorSparseGraphs not ordered (C5).** Until it precedes this roadmap, the comparisons of filed §5 (i)–(iii) cannot cite it as a supplier.
5. **`Suggested.lean` size.** The statements need port maps, flows, total areas, Disk, OpenLift, Limited, Sparse, joins, windows, panels and cable assemblies, restated as simple definitions. The general carrier of G1 adds maps with stubs. Elaboration cost and fidelity to the supplier wording are the formalisation risks. None of these carriers needs sorry'd data.
6. **Source quality.** The library is machine-written, unrefereed and not pinned; only the commit fixes it. Every route of the filed text is written out in full (Status T1 throughout). The triage recomputed the central criterion on 434 random instances (report), so nothing here rests on an unrefereed step that is not written.
7. **The open converse (C8).** A reviewer may ask whether "limited" is exactly bounded genus. It is the rank statement of C8: classical in substance, but outside this part and unproved here. The design must keep it a stated open comparison.
