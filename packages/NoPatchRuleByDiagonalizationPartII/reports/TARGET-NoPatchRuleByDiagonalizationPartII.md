# Triage report: TARGET-NoPatchRuleByDiagonalizationPartII (#40722)

**Verdict: `part-ii`** of NoPatchRuleByDiagonalization. The name is kept as NoPatchRuleByDiagonalizationPartII.

The target holds the disc theory of port maps that the collection's diagonal argument rests on:
- the area calculus and joins;
- the disc criterion, with its labels with unique local checks;
- routing;
- substitution in panels;
- sparse minors of limited maps;
- cable assemblies;
- grids.

It writes the complete routes of the classes (OL) and (SR). Those classes are stated, with route outlines only, by PlanarPricesInPositiveCharacteristic §2.2(a)–(b), and Part I's design names them in its 4.1.

## What was read

- The whole filed text, packages/NoPatchRuleByDiagonalizationPartII/filed.md (§§1–7, the reasons, the sources, the licence note).
- **Part I.**
  - The triage (packages/NoPatchRuleByDiagonalization/target.md), the filed text (its §§2, 4 and 9) and the two design reviews.
  - The submitted design README, read from board pull request #41683 at head 3d77636 (read-only `gh api`): Layers 1–5, Downstream consumers, Scope and ownership.
- **Suppliers in open roadmap pull requests**, read with `roadmaps show`:
  - PlanarPricesInPositiveCharacteristic at #7654: §§2.1–2.2 in full;
  - ArithmeticTensorPricesPartII at #6991: §8.1 in full;
  - SurfaceTopology at #271: the headings, Layer 5's list of intermediate results with item (vii), Layer 7's list, and Layer 10's declarations.
- **Roadmaps on main:** PlanarMaps §§1.1, 1.2, 1.5, Scope and ownership; BelyiMaps 0.1, 0.6 (headings); GraphSearchStructure §4.2; YoungIntegrationAndRoughPaths §3.1 and Layer 3, Examples.
- **EdgeSeparatorsOfMinorSparseGraphs:** its triage (packages/EdgeSeparatorsOfMinorSparseGraphs/target.md); its design README and plan.json at board pull request head dd5f455 (job #41167): 1.1, 3.4, Downstream consumers, and the comparison with the collection.
- **The filed texts of every other part of the family and of LocalCertificationOfGraphProperties**, from their board issues (read-only `gh issue view`): #40844, #40748, #40750, #40782, #40785, #40846, #40917, #40922, #40836. Each was searched for citations of "Part II §…".
- **The pinned libraries:**
  - Mathlib: `LinearMap.finrank_range_add_finrank_ker` and `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` (LinearAlgebra/FiniteDimensional/Lemmas.lean), `LinearMap.finrank_le_finrank_of_injective` (LinearAlgebra/Dimension/StrongRankCondition.lean), `Module.finrank_prod` (LinearAlgebra/Dimension/Constructions.lean).
  - Tau Ceti: `SimpleGraph.hypercube` and `SimpleGraph.hammingGraph_connected` (Combinatorics/SimpleGraph/Hamming.lean); `TauCeti.PermutationTriple.eulerChar`, `genus`, `IsConnected`, `IsConnected.eulerChar_le_two`, `even_eulerChar`, `IsConnected.two_sub_two_mul_genus` (Combinatorics/PermutationTriple/Basic.lean and EulerCharacteristic.lean).

## Searches (ownership and duplication)

`roadmaps grep --readme-only`, over main and the heads of all open roadmap pull requests:

| Pattern | Result |
| --- | --- |
| `lifts openly\|open lifts\|disk along\|limited by k\|cable assembl` | no match |
| `open lift` | only PlanarPricesInPositiveCharacteristic §2.2 (#7654); other hits unrelated ("wide-open lift", "clopen liftability") |
| `flows exposed` | no match (#7654 has "a flow exposed on l") |
| `map with stubs\|maps with stubs\|dangling half\|partial involution\|involution with fixed points\|open boundary darts\|ribbon graph with boundary` | no match |
| `stub` | PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII and EulerSystemsAndKolyvaginSystems (an unrelated use); the many GeometricTopology hits are the word "Tubular" |
| `hypercube graph\|hypercube.*connected` | no match; the owner is Tau Ceti's Hamming.lean (GraphSpectra on main lists `hammingGraph_connected` as API) |
| `area identity` (counted by roadmap) | main hits are unrelated area formulas; among open pull requests only #6991 and #7654 use it in this sense |

Other checks:
- `roadmaps overlaps PlanarMaps`: one other open pull request touches PlanarMaps (#7229, a LinkDiagrams refactor), and it drops no id cited here.
- The pinned Mathlib and Tau Ceti were grepped for `PortMap`, `totalArea`, `RotationSystem`, `CombinatorialMap`, `def wedge` and shoelace. Only unrelated hits: root systems, optimal transport, billiard wedges, exterior powers.
- `roadmaps resolve` on target.md: no cross-roadmap citation and no Lean name found nowhere.

## Findings

1. **No owner of the subject.**
   - ArithmeticTensorPricesPartII §8.1 defines the maps and the area identity, and claims only that a map drawn in a disc satisfies it.
   - PlanarPricesInPositiveCharacteristic §2.2 defines flows, open lifts, limited and sparse maps and panels. It states (a) open lifts and (b) sparse minors with "Route detail: an outline of the library's steps". Its outline of (b) (contraction, three colours, slots, averaging) is the route that filed §5 writes in full.
   - So this target is not a duplicate. Its §3(d) and §5(c) are the complete routes of statements PlanarPricesInPositiveCharacteristic owns (correction C3).
2. **Part I already states five facts this target touches** (correction C2):
   - its 2.1(a): boundary sums of ℚ²-flows, the ℚ² case of filed §1(b);
   - its 2.1(b): one vertex with four stubs, the filed Check of §2;
   - its 2.1(c): the empty map;
   - its 2.2(a): stub-free port maps as PlanarMaps maps;
   - its 2.2(b): minors with at most 100(#s + k) edges, which is filed §5 Comparison (i).

   PlanarPricesInPositiveCharacteristic §2.2(b) also already states, with a route, that a panel is limited by 0 and so 0-sparse. The design cites all of these.
3. **Locator tables.**
   - The filing cites Part I by Part I's filed numbers, which the submitted design renumbered: §2 → 1.3, §4 → Layer 2 and the two suppliers, §9(a)–(b) → 4.1.
   - It cites EdgeSeparatorsOfMinorSparseGraphs by the target's numbers, which the design renumbered: §1(a) → 1.1, §3 → 3.1, §3(c) → 3.4, total genus → 3.5.

   Both tables are in target.md.
4. **Consumers cite the filed numbers.** From the other parts' filed texts:
   - III: §2(c)–(d);
   - IV: §7;
   - V: §6(a);
   - VI: §1(a)–(c), §2(e) and the §2 Comparison;
   - VII: §§1(b)–(c), 3, 4(a)–(c), 5;
   - VIII: §§3(d), 4(a), 5(c);
   - IX: §§5(c), 6(a)–(c);
   - X: §§3(d), 5(c).

   The design must keep a table from these ids to its own.
5. **Generality.**
   - The route of §2 is independent of the number of ports: replace rot by any rotation σ. This gives the criterion for every finite connected map with stubs, the carrier of the filed addition to PlanarMaps, as a final target beside the filed one (G1).
   - §1(b) needs only the absence of elements of order 2, not torsion-freeness. The Lean has `IsAddTorsionFree` (DiskBasic.lean, the variable line before Flow.zero, OAI26lib line 103). The filed ℤ/2 example shows the hypothesis is sharp (G2).
   - §6 uses only L, n ≥ 1, a and the cube, not a scale (G3).
   - §6(a) is a consequence of Tau Ceti's `SimpleGraph.hammingGraph_connected` (C6).
6. **Addition to PlanarMaps.**
   - The filed addition (maps with stubs, χ = χ(M°) + 2z, discs with a boundary list) extends the carrier PlanarMaps owns. Its Euler facts are those of Tau Ceti's permutation triples, which PlanarMaps §1.2 already uses.
   - PlanarMaps' Scope excludes only the topology and the higher-genus theory beyond Layer 1's definitions. The addition is kept as planned (G4), with the staging risk recorded.
   - EdgeSeparatorsOfMinorSparseGraphs' 3.5 also "belongs with PlanarMaps Layer 1". The two units must not collide in their ids.
7. **Merge order.**
   - Positions: ArithmeticTensorPricesPartII 517, PlanarPricesInPositiveCharacteristic 520.
   - NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs and LocalCertificationOfGraphProperties are not in the merge order.
   - SurfaceTopology is in open pull request #271 only.
   - This roadmap goes after Part I (hence after 520). EdgeSeparatorsOfMinorSparseGraphs, whose design lists this target as a consumer that must come after it, should precede it. Until then the §5 comparisons cite it in prose only (C5).

## Source and locator checks

The only source is the collection's Lean library, recorded as `OAI26lib` (author-page, certified). It is the same key, commit 25d68c0 and licence class as Part I and PlanarPricesInPositiveCharacteristic. DiskBasic.lean was fetched with the manifest. The other eight files were read through the sources service at the same commit without touching the manifest.

In each extraction a file line N is extraction line N + 4. Witnesses, as file line → extraction line:

- **DiskBasic.lean** (`OAI26lib` line): area_append 36 → 40; Flow.zero 101 → 105; Flow.boundary_sum 127 → 131; Disk.closed 133 → 137; Disk.limited 144 → 148; Panel.limited 148 → 152; join 276 → 280; join_reach_iff 311 → 315; join_preconn_iff 337 → 341; totalArea_sigma 344 → 348.
- **DiskEuler.lean:** potential_exists 39; area_formula 72; rot 84; face 89; Net 95; A 119; B 126; C 134; deriv 144; flow_deriv 146; D 159 → 163; D_injective 172; B_surjective 232; exact_discrepancy 280; Follows 296; integrate 299; integrated_area 340; disk_iff 357; criterion 386; finrank_A 408; Runs 449 → 453; Check 464; label 596; valid 598; unique 611; Ordered 648; Ordered.each 651; marked 685; mem_C 697; finrank_C 709; follows_iff 725; criterion_runs 742.
- **DiskRouting.lean:** Routing 44 → 48; Routing.openLift 67; Partial 88; partial_singleton 108; Partial.rotate 130; setEdge 159; Partial.insert 177; partial_univ 278; wipe 332; exists_routing 340 → 344; HasOpenLift.assemblyStep 384; Skew 407; Balanced 408; LowRank 411 → 415; representatives 416; contraction 458 → 462; slots 582; colors_count 600; slots_many 626; RowOk 639; row_push 657; rows 710; area_axis 729; slot_bound 745 → 749; length_bound 812 → 816; SparseGenus.assemblyStep 834 → 838.
- **DiskWindow.lean:** Window 18 → 22; Subs 41; admissible_iff 57; Subs.pull 68; Subs.exists_iff 83; Subs.unique 89; glue 103; glue_preconn_iff 125; flow_iff 129; glue_subs 185 → 189.
- **DiskSpec.lean:** HasOpenLift 18; SparseGenus 24; Map.Panel.sparse 28 → 32.
- **DiskCable.lean:** neighbor_induct 22; neighbor_const 50; cableTerm 54; cableStub 73; joinCables 79 → 83; joinCables_preconn 94 → 98; blocks 134; area_rev_neg 155; joinCables_limited 170 → 174.
- **Scale.lean:** Scale 35; L_pos 96; n_pos 98.
- **Soup.lean:** neighbor 172 → 176.
- **DSLGrid.lean:** turn 23; grid 53 → 57; connected 65; cell_glue 85; row_sweep 94; area_prefix 111; start 123; disk 126 → 130; terminal 172; terminal_iff 175; panel 187 → 191.

Every file:line locator of the filed Source lines agrees at commit 25d68c0. The README should still cite by file and declaration (C7).

Statements compared with the Lean text, and found as filed:
- the run structure of §2(c): fields perm, mark, injective key, and priority of marked keys (DiskEuler.lean extraction lines 453–472);
- the routing of §3(a) (DiskRouting.lean extraction lines 48–54);
- the hypotheses of exists_routing (finite V, connected G, a predicate of stubs);
- the hypotheses of contraction (finite V and I) and of length_bound (nodup, i ∉ l(i), lists empty off S);
- the window fields of §4(a), including "port 0 of a terminal vertex is a stub and not a port" (DiskWindow.lean extraction lines 22–33);
- the substitution relation Subs (extraction lines 45–51);
- the cable wiring (p, i, j) ↦ (ν(p, i), i, n − 1 − j) and the N·L tests (DiskCable.lean extraction lines 65–66, 174–182);
- the grid's terminals and disc list (DSLGrid.lean extraction lines 127–131, 176–191).

No book or paper is cited, and none is needed. Every text is legally readable, so no `needs-references.toml` is written.

## Mathematics checked

- **§2(e) by hand.**
  - dim A = b + E: a stub off t is 0, each edge gives one dimension, each t_i one.
  - dim C = b + F₀: the cycles of φ without t, and the b chains ending at the t_i.
  - So the dimension form of (b) is #V − E + F₀ = 1.
  - With the order condition all t_i lie on one cycle, so F = F₀ + 1 and χ = 2.
- **§2(e) and §5 Comparison (iv) by computation.** A script in the job's scratch directory (exact rational linear algebra) draws random port maps with at most three vertices and random duplicate-free stub lists. It decides the area identity as the vanishing of a bilinear form on a basis of the flows with boundary t.
  - Of 434 connected instances with stubs, the area identity held on 228. It held exactly when the condition of §2(e) held, with no disagreement.
  - On all 549 connected maps drawn, the rank of the area form on closed flows equalled 2 − χ.

  Limited(G, k) is equivalent to that rank being at most k, because the first coordinates allowed by a test must lie in the radical of the form on closed flows. So the filed open question (iv) is exactly this rank statement (C8). The design keeps it open, as filed.
- **§5(b) arithmetic.** For colourings with c(i) = 0, c(a) = 1, c(b) = 2 there are 3^(#I−3) per pair. Hence 3^#I·|l(i)| ≤ 54·Σ_c slots_i(c) + 3^#I. With slots(c) ≤ 2#S + k this gives Σ|l(i)| ≤ 109#S + 54k ≤ 200(#S + k). For #I ≤ 2 every list has at most one entry and the inequality is immediate.
- **§1 Comparison.** For a piecewise linear path with increments p_1, …, p_m, the difference of the second-level signature coordinates at the words [0, 1] and [1, 0] is Σ_(a<b) wedge(p_a, p_b) = area. Chen's identity at the two words gives the formula of §1(a). This matches YoungIntegrationAndRoughPaths §3.1 and its Layer 3 Examples (twice the Lévy area).
- **§5 Comparison (ii).**
  - Closed flows of a connected map: dimension E − #V + 1.
  - The ∂c with c constant on the cycles of φ: dimension F − 1, and they vanish at stubs because φ = rot there.
  - The radical contains them. So 2 − χ tests suffice.

## Why this verdict

- **Not a duplicate.** No roadmap, pull request, package or library writes the disc criterion, routing, substitution, the slot bound, cable assemblies or grids as panels. The only statements of (OL) and (SR) carry outline routes.
- **Not a merge.** No open target or design plans this theory. Parts III–X consume it. Part I and PlanarPricesInPositiveCharacteristic supply its vocabulary. EdgeSeparatorsOfMinorSparseGraphs and LocalCertificationOfGraphProperties share comparisons or a style of statement, not objects.
- **`part-ii`.** It continues Part I in Part I's direction: Part I's 4.1 assigns these routes to "Part II". The board's convention for later parts takes the family's first part as Base.

## Untrusted text

Nothing in the filed text, the issue bodies, the pull-request READMEs or the fetched Lean files asked for any action. No passage was treated as an instruction.

## Files written

- packages/NoPatchRuleByDiagonalizationPartII/target.md
- packages/NoPatchRuleByDiagonalizationPartII/sources.toml: the `OAI26lib` entry, recorded by the sources service, with authors, title, year and a version note added (`sources check`: 0 problems).
- this report.
