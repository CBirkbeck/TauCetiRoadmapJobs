# FIX-PKG-EdgeSeparatorsOfMinorSparseGraphs~2

This round answers the review REV-PKG-EdgeSeparatorsOfMinorSparseGraphs (verdict needs_changes, three P2 findings, no small corrections, no format notes). The review's section "For the human reviewers" lists no finding, and nothing was changed because of it. Files changed: `packages/EdgeSeparatorsOfMinorSparseGraphs/README.md` and `packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean`. Unchanged: `metadata.toml`, `sources.toml`, `design/plan.json` (its `gaps` list is still empty), `additions.json` and `additions/`.

## F01 (P2) — applied

Old: 7.1 (the multigraph edge separator, Δ·h^(3/2)·n^(1/2) edges) was a Summary headline that `Suggested.lean` did not state. New: `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` states it on `Graph V E`, with `hV`, `hE`, `1 ≤ h`, no `K_h` minor of `G.toSimpleGraph`, `nonloopIncidenceCount ≤ Δ` on V(G), `w ≥ 0`, and `w v ≤ W/2` on V(G). README 7.1 names it, says that parallel edges count, adds Tau Ceti's degree to its Needs, and gains the five-parallel-edges Check. The Conventions list, the module docstring and the Tau Ceti contract now name 7.1 too.

The signature is the one the review suggests, with this file's binder names (`hG`, `hΔ`, `hw'`) and its existing definitions. No new carrier is needed. Why it is a headline and not padding: the Summary lists it among the separator headlines, and it does not follow in one tactic from the library, because it needs 5.3(a) and the passage 4.2(a). Adversarial rows are below.

## F02 (P2) — not actionable in this package: the worker's gate refuses every mention of SurfaceTopology, so neither its name nor its declaration names can be restored; the comparison's mathematics is made explicit instead

**Why the name cannot come back.** SurfaceTopology is on this brief's list of roadmaps never to cite. The gate's dropped-names check (`scan_dropped_names` in the worker's `gates.py`, reading the operator's `dropped-names.txt`, which lists SurfaceTopology) refuses any match of `\bSurfaceTopology\b` in the README or in `Suggested.lean` outside the import header. The package lane hit exactly this refusal (`dropped=1`, recorded in `reports/PKG-EdgeSeparatorsOfMinorSparseGraphs.md`). Writing that roadmap's declaration names without its name (`isPlanar_of_isMinor`, `edge_bound_of_isPlanar`, `not_isPlanar_K5`) would point at a roadmap the text may not name. The operator lists such names because "our roadmaps never cite" them, so this would get around the rule's purpose. Whether this roadmap may name SurfaceTopology at all is the operator's decision about that list, not something an edit here can settle.

**What was changed** (the mathematics the finding asks for, checked against the open head of SurfaceTopology Layer 10, where `PlaneMap` asks for Euler characteristic equal to twice the component count, with one face per isolated vertex, and `SimpleGraph.IsMinor` is "a contraction of a subgraph"):

- The comparison paragraph in 3.1 now states the edge bound it compares with, e ≤ 3n − 6 for connected simple graphs on n ≥ 3 vertices.
- It also states the distinction the finding names. For finite simple graphs, minors defined as contractions of subgraphs are the branch-set minors of 1.2, in both directions, and so closure of planarity under either kind of minor is 3.3 at g = 0.
- New 3.1 Check *Twice the components, not 2*. Two isolated vertices have n − e + F = 4 = 2c and Γ = 0. A condition asking for Euler characteristic 2 would reject them.

The paragraph stays a comparison outside every Needs line.

## F03 (P2) — applied

Old: 9.1 kept only λ^4096 = 0.03995 < 1/16, and Scope said the collection's forms "are not derived here". New: a sub-Check of 9.1 restores the filed specialization. With Δ = 4, 2a ≤ Q, 4Q ≤ 2^b, R = 4096b and K = 1025^R(4Q + 1), it derives 2a·e(P_R) ≤ 4a·16^(−b)n + (100/824)(n + Kk) ≤ n + Kk. It also covers the Q = 0 case, larger K, the dart factor and the a = 1, Q = 2, b = 3 witness. Scope now says that 8.3 and 9.1 give the collection's inequalities.

**The same pattern elsewhere.** Filed §7 states the same kind of comparison for one round: the bound of (f) at C = 1024 and c = 100 implies the collection's `Step.progress`. The README's 8.3 Check had lost that implication. It is restored: since 824/2^20 ≥ 1/4096 and 100/2^20 ≤ 1/8192, the bound gives 2x + 4096·2y ≤ 4096·2x + n + M·k. These are the collection's x and y, counted in darts. I checked the parameters and the dart count against OAI26lib, at its pinned commit 25d68c0: SeparatorProgress.lean `Step.progress` (OAI26lib line 329), `iterates` with `2*a ≤ Q`, `4 * Q ≤ 2^b` and `1025^(4096*b) * (Q*4+1) ≤ K` (lines 393–398), and SeparatorSpec.lean, where `cross` counts darts (lines 50–51) and `Cut.bound` is `a * G.cross key ≤ Nat.card V + K * k` (line 78, in its own cached extraction). The README cites these by file and declaration name only.

## Checks run

- **Elaboration.** `lake env lean packages/EdgeSeparatorsOfMinorSparseGraphs/Suggested.lean`, run from the content checkout: exit 0, 11 warnings, all `declaration uses 'sorry'` (the 11 theorems), no errors. No `TauCeti.*` module needed building.
- **Signatures.** I put `#check @name` for all 22 declarations into one scratch file (a copy of the file with the checks appended) and elaborated it once: no errors. I compared every elaborated type with its README statement. The new theorem elaborates with every hypothesis in its own signature: `G.vertexSet.Finite`, `G.edgeSet.Finite`, `1 ≤ h`, `¬HasMinor G.toSimpleGraph (completeGraph (Fin h))`, `∀ v ∈ G.vertexSet, G.nonloopIncidenceCount v ≤ Δ`, `0 ≤ w v`, `w v ≤ totalWeight G w / 2`. Its exponent is the real number 3/2 (`Real.rpow`), as in `exists_balanced_vertex_separator`. The other 21 types are unchanged and agree with the README. There is no `variable` block, so no binder can drop out.
- **Dependency check:** `depcheck: 70 roadmaps, 253 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- **Section check:** `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **`roadmaps resolve` on the README:** one lead, `PlanarMaps §1.8: PlanarMaps has no 1.8 (checked main, #7229)`. That is the section this package adds (`additions/deleting-and-contracting-an-edge-of-a-map.md`), so it is not a missing citation. Lean names found nowhere: none.
- **The gate's text scans**, run through the worker's own `gates` functions on the two files: no hits for readme-ids-missing, latex, tex, prnum, long-fences, layer-ids, target-ids, private-paths, residue, round-labels, sorry-data, set_option or empty-sections. None of the never-cite names appears in either file.
- **Ownership.** No new object is introduced. The new Lean name occurs on no roadmap on main, in no open roadmap pull request (`roadmaps grep`) and nowhere in the pinned Tau Ceti.

## Supplier citations of the changed sections

The changed sections are 3.1 (comparison paragraph and a Check), 7.1, 8.3 (a Check), 9.1 (a Check) and Scope. Only 3.1 cites other roadmaps on its Needs line, and that line is unchanged. 7.1 cites 4.2, 5.3 and a Tau Ceti declaration. 8.3 and 9.1 cite no roadmap in what changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PlanarMaps §§1.1 and 1.2 | yes, main | yes | the map carrier, faces, `eulerChar`, `genus`, χ ≤ 2c; Needs line unchanged |
| 3.1 | PlanarMaps Layer 1 (the added §1.8) | added by this package | yes | total genus and deletion of a parallel edge; unit unchanged |
| 3.1 | GraphConnectivityAndFlows §1.1 | yes, main | yes | `Graph.componentCount` (isolated vertices are components), `Graph.Iso`; unchanged |
| 7.1 | Tau Ceti `Graph.nonloopIncidenceCount` | yes, pin (`TauCeti/Combinatorics/Graph/Incidence/Basic.lean` line 81) | yes | number of non-loop edge identities at a vertex; parallel edges counted separately; 0 for an infinite set, excluded by `hE` |

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 Lean, h = 1 | V(G) nonempty, and empty | nonempty: branch set {v} is a `K₁` minor, so the hypothesis fails; empty: F = ∅, bound Δ·1·√0 = 0, no components | holds | none |
| 7.1 Lean, h = 2 | edges are loops only | F = ∅; components are single vertices, w(v) ≤ W/2 by `hw'`; 0 ≤ bound | holds | none |
| 7.1 Lean, parallel edges | 5 parallel edges, uniform weight, h = 3, Δ = 5, n = 2 | least F has 5 edges (in G^s: 1); bound 5·3^1.5·√2 = 36.742 | holds; counts edges of G | Check added |
| 7.1 Lean, `hw'` needed | edge uv, w = (1, 0) | no balanced edge separator exists (the component of u weighs 1 > 1/2) | needed | none |
| 7.1 Lean, `hE` | infinite parallel class at a finite vertex set | `nonloopIncidenceCount` = 0 and `ncard` of an infinite F = 0 (junk) | `hE` keeps the honest reading | kept |
| 7.1 Lean, Δ = 0, loops | one vertex with a loop | F = ∅, bound 0, component weighs w(v) ≤ W/2 | holds | none |
| 7.1 Lean, star | K_(1,n−1), n = 2…8, uniform weight, h = 3 | least edge separator ⌈n/2⌉ = 1, 2, 2, 3, 3, 4, 4 ≤ (n−1)·5.196·√n | holds | none |
| 7.1 Lean, W = 0 | all weights 0 | every component weighs 0 ≤ 0 | holds | none |
| 3.1 comparison, minor notions | contraction of a subgraph to branch sets, and back | fibres disjoint, connected, joined where H is; deleting outside vertices and edges between non-adjacent branch sets, then contracting, gives exactly H | the two notions agree on finite simple graphs | added |
| 3.1 comparison, edge bound | K₄, K₂ | 6 = 3·4 − 6; K₂ (n = 2) lies outside n ≥ 3 | as stated | "e ≤ 3n − 6, n ≥ 3" made explicit |
| 3.1 Check, χ = 2c | two isolated vertices | n = 2, e = 0, F = 2, c = 2: χ = 4 = 2c, 2Γ = 4 − 2 + 0 − 2 = 0; condition χ = 2 rejects | tells the two conventions apart | Check added |
| 8.3 Check, `Step.progress` | C = 1024, c = 100 | 824/2^20 = 7.86·10⁻⁴ ≥ 1/4096 = 2.44·10⁻⁴; 100/2^20 = 9.54·10⁻⁵ ≤ 1/8192 = 1.22·10⁻⁴; ×8192 gives 2x + 8192y ≤ 8192x + n + Mk | implies the collection's form (darts = 2·edges) | sentence added |
| 9.1 Check, cut bound | grid 0 ≤ a < 20, max(1, 2a) ≤ Q < 80, b < 12 with 4Q ≤ 2^b (exact rationals) | coefficient of n, 4a·16^(−b) + 200a/(824Q), and of Kk, 200a/(824Q), both ≤ 1 everywhere | holds | restored |
| 9.1 Check, witness | a = 1, Q = 2, b = 3 | 4/4096 + 100/824 = 0.122336; 100/824 = 0.121359; λ^4096 = 0.0399544 < 0.0625 | as written | restored |
| 9.1 Check, Q = 0 | a = 0 forced | (H) needs load < 0, so nothing merges; bound 0 ≤ n + Kk | trivial, as filed | restored |
| 9.1 Check, larger K | K′ ≥ 1025^R(4Q + 1) | parts ≤ K ≤ K′; c(n + Kk) ≤ c(n + K′k) for k ≥ 0 | holds | stated |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §3(d) | 3.1 comparison paragraph and a new Check; 3.4 | reworded: stated as mathematics, now with the edge bound e ≤ 3n − 6, the agreement of contraction-of-subgraph minors with branch-set minors, and the disconnected control. NOT CARRIED: the name SurfaceTopology Layer 10 and its declaration names (`isPlanar_of_isMinor`, `edge_bound_of_isPlanar`, `not_isPlanar_K5`), because the worker's gate refuses any mention of a never-cite roadmap (F02) |
| §6(b) | 7.1 | reworded (as accepted: the multigraph form, which contains the filed simple-graph form through `Graph.ofSimpleGraph`); now Lean-stated (F01) |
| §7 (its Source note on `Step.progress`) | 8.3 Check *The collection's constants* | same: the implication to the collection's one-round inequality is carried again |
| §8 (its Check on the collection's constants) | 9.1 Check *The collection's constants* and its sub-Checks; Scope comparison | same: the filed specialization 2a·e(P_R) ≤ 4a·16^(−b)·n + (100/824)(n + Kk) ≤ n + Kk carried again (F03) |

No other filed section was touched. No row is `corrected:`.

## Beyond the filed text

- The Lean statement of 7.1, `exists_balanced_edge_separator_of_nonloopIncidenceCount_le`.
- The 7.1 Check *Parallel edges count*, and the 3.1 Check *Twice the components, not 2*.
- In the 3.1 comparison, the sentence on the agreement of the two definitions of minors. The finding asked for it; the filed §3(d) only notes that the other roadmap defines minors as contractions of subgraphs.
- In the 9.1 Check, the a = 1, Q = 2, b = 3 witness and the remark that the bound weakens with K (the filed text has K ≥ 1025^R(4Q + 1) and no worked numbers).

## Doubts about the filed text

- §3(d) names SurfaceTopology Layer 10 and three of its declarations. The gate refuses that name (see F02), so the identification is carried as mathematics only. I read SurfaceTopology at its open head, read-only, for this comparison: its `PlaneMap` and `faceCount` conventions agree with 3.1, and its `edge_bound_of_isPlanar` is stated for every simple planar graph on n ≥ 3 vertices. The comparison here claims only the connected case, as the filed text does.

## For the maintainer

- F02 depends on the operator's never-cite list. If SurfaceTopology is ever allowed to be named, the comparison paragraph in 3.1 is the place for the name and the three declaration names. A re-raise of F02 should go to a human.
- No name that other roadmaps cite changed. One Lean declaration was added to this package, and nothing was removed or renamed. The PlanarMaps §1.8 addition is unchanged.
- No fetched or quoted text asked for any action; nothing suspicious to quote.
