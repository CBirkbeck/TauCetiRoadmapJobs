# FIX-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~5

This round repairs the design against review `REV-DESIGN-EdgeSeparatorsOfMinorSparseGraphs~4`, at 96c7e71. It changes three files:
- `packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`;
- `packages/EdgeSeparatorsOfMinorSparseGraphs/design/plan.json`;
- `packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml` (one locator).

The review has six findings (F01 P1, F02–F06 P2) and two small corrections (C01, C02). All six findings are right, and all are applied. Each one restores a filed statement or status that the design had narrowed or replaced, and none of them disputes the stronger mathematics. C01 and C02 are applied. No section was added, removed or renumbered, and no layer was reorganised.

## F01 (P1) — applied

Old → new, README 10.2: (a)–(c) are kept, and a new item (d) is added.
- (d) states the filed size form: for r ≥ 1, at most (2 + 2√2)β·n/√r + 2γ·n/r edges, or vertices, leave components of at most r vertices.
- Its route: "(d) follows from (c), since 2 + √2 ≤ 2 + 2√2 and β·n/√r ≥ 0."
- Check "The constant": "The weaker bound remains true" → "The weaker bound is (d)."

The plan's target 10.2 gains (d) and the hypothesis "r ≥ 1 in (d)".

**Verified.** Filed §9(a) has r ≥ 1, the constant 2 + 2√2, and both the edge and the vertex conclusions. The design had only the stronger (c), with r > 0, and the filed form survived only in a Check.
- (d) has the same hypothesis as (c), restricted to r ≥ 1 > 0.
- The two conclusions differ only by √2·β·n/√r ≥ 0.

**Pattern.** Filed §9(b) gives the instances of the filed size form. 10.3 instantiated only 10.2(a), (b) and the vertex form of (c).
- *Excluded minor* now names "the vertex forms of 10.2(c) and (d)".
- A new bullet *Size forms* says that, through the uniform weight, the hypothesis of 10.2(b) gives that of the edge forms of (c) for r ≥ 1 and of (d). The uniform weight is admissible on members with at least two vertices, and s > r ≥ 1 forces s ≥ 2.
- The 10.3 Check now attributes 215.93·n/√r to 10.2(d).
- The plan's 10.3 statement follows.
- The Lean list in Conventions stays "10.2(a)–(c)": (d) is a one-step weakening of (c), not a headline.

## F02 (P2) — applied

Old → new, README 3.1: "Define, for a finite simple graph H on V: the darts are `SimpleGraph.Dart` … A multigraph has rotation genus at most g when its simplification has" → "Define, for a finite loopless multigraph G". The definition now reads as follows.
- The darts are the pairs (e, x) of an edge and an end (`Graph.Inc`), and α exchanges them.
- σ, M_σ, F(σ) and 2Γ(σ) = 2c(G) − n + e(G) − F(σ) are defined per rotation, with c(G) = `Graph.componentCount`.
- A *Simple graphs* item makes `SimpleGraph.Dart` with `Dart.symm` the specialization through `Graph.ofSimpleGraph`.
- Multigraphs with loops keep the reading through G^s.

The section gains two proved items:
- *Rotation genus 0*: rotation genus 0 iff some σ has n − e + F = 2c, iff every component of M_σ is planar (PlanarMaps §1.2).
- *Simplification*: a loopless multigraph has rotation genus at most g iff G^s has.

It also gains a prose comparison with SurfaceTopology Layer 10, outside the *Needs:* line, and the Check *Parallel edges*.

**Verified.** Filed §3 defines rotations on the (edge, end) darts of every finite loopless multigraph, and Γ for each rotation. The review's instance is right: two vertices joined by three edges have four rotation systems. Two have (F, Γ) = (1, 1) and two have (3, 0) (computed, `rot.py`). K₂ has one rotation system, with Γ = 0. So Γ(σ) is lost under simplification, although the rotation genus, 0, agrees.

Filed §3(d) identifies genus 0 with SurfaceTopology Layer 10's planarity. That roadmap is an open pull request and is on this brief's list of roadmaps never to cite as suppliers. So the internal content, the χ = 2c characterization, is a proved item of 3.1. The identification is a prose comparison with no dependency.
- I read SurfaceTopology at its head. `PlaneMap Γ` is `{R : RotationSystem Γ // R.eulerChar = 2 * Γ.componentCount}`, and `faceCount` counts one face for each isolated vertex. Its `RotationSystem` is "a cyclic order of the darts at each vertex", with two darts per edge. For loopless graphs this is the definition here.
- The comparison says "for loopless multigraphs", "for connected graphs" (its `edge_bound_of_isPlanar` against 3.2's connected bound) and "for its own definition of minors" (its `isPlanar_of_isMinor`).
- A unit scan of the README with the worker's `depgraph.units` finds no SurfaceTopology edge, and the dependency check is clean.

**The simplification item, checked.**
- Deleting an edge with a parallel twin keeps c and the isolated vertices, and does not raise γ (3.5).
- For the converse, insert e′ next to e = {d, αd}: σ′(d) = d′, σ′(d′) = σ(d), and αd′ goes right before αd. Then (αd d′) is a 2-cycle of φ′, and every other face is unchanged with αd′ in place of αd. So F and e each rise by 1.
- Computed (`rot.py`): over 72,067 insertions on random loopless multigraphs with up to 4 vertices and 5 edges, Γ is unchanged in every case. On 301 multigraphs, the least Γ over their own rotations equals that of the simplification. There were 0 failures.

**Pattern.** Every place that used the simple-graph-only definition was updated.
- 3.4 *Sparsity* gains "By the simplification item of 3.1, G^s has rotation genus at most g exactly when G has", and its *Needs:* line gains 3.1. 7.5, 9.3 and 10.3 reach 3.1 through 3.4.
- In Conventions, the Lean file states "the rotation genus of simple graphs, the case of 3.1 that 3.4 uses".
- Scope and ownership: "rotation systems of simple graphs" → "rotation systems of loopless multigraphs, with simple graphs as a special case, … with the comparison of rotation genus 0 with planarity by plane maps". "Rotation systems of multigraphs belong to a roadmap of surface topology; the comparison … belongs in a Part II" → "The comparison of rotation genus with the genus of drawings belongs to a roadmap of surface topology". The filed text leaves that comparison out as well.
- Mathlib contracts: `SimpleGraph.ConnectedComponent` dropped, `Graph.Inc` added. GraphConnectivityAndFlows §1.1 is now "used in 1.1, 1.3, 3.1 and 4.1". The Layer 3 Dependencies were updated to match.
- Plan: targets 3.1 and 3.4 were updated to match.

## F03 (P2) — applied

Old → new, README 7.5(e): "i(G) ≤ 3(t − 1)⌊√((t − 3)e(G)Δ) + Δ⌋/n" → "i(G) ≤ 3(t − 1)⌊√((t − 3)e(G)Δ) + Δ⌋/n ≤ 3(t − 1)(Δ√((t − 3)n/2) + Δ)/n. For fixed t and Δ the right side tends to 0 as n tends to infinity."

The route has three steps:
- 7.4 with the uniform weight, and 4.3;
- e(G) ≤ Δn/2 (`SimpleGraph.sum_degrees_eq_twice_card_edges`) and ⌊x⌋ ≤ x (`Nat.floor_le`);
- the right side equals 3(t − 1)Δ(√((t − 3)/2)·n^(−1/2) + 1/n) (`Real.tendsto_sqrt_atTop`, `tendsto_inv_atTop_zero`, `tendsto_one_div_atTop_nhds_zero_nat`).

All five names were checked at the Mathlib pin:
- `DegreeSum.lean:101`;
- `Algebra/Order/Floor/Semiring.lean:47` (namespace `Nat`);
- `Analysis/Real/Sqrt.lean:139` (namespace `Real`);
- `Topology/Algebra/Order/Field.lean:78`;
- `Analysis/SpecificLimits/Basic.lean:57`.

Two Checks were added: the degree-only bound on K₄, and the limit at t = 3, Δ = 2. The plan's 7.5 was updated to match.

**Verified.** Filed §6(d) has both inequalities and the limit. The design stopped after the first.

## F04 (P2) — applied

Old → new, README 2.2 *Consequence*: "There is t₀ such that, for t ≥ t₀, every multigraph without a K_t minor is (⌈20t√(ln t)⌉, 0)-minor-sparse" → "There is t₀ ≥ 3 such that, for every integer t ≥ t₀: every finite simple graph with n ≥ 1 vertices and no K_t minor has fewer than ⌈20t√(ln t)⌉·n edges; every multigraph without a K_t minor is (⌈20t√(ln t)⌉, 0)-minor-sparse."

The route now:
- takes t₀ ≥ 3;
- notes that d increases with t;
- derives the strict bound from [AKS] Theorem 1 by contradiction;
- applies it to each quotient with s ≥ 1 members, by transitivity of minors.

*Needs:* gains LaplacianSpectraAndSpanningTrees §11.3 (`IsMinor.trans`). A Check gives the case n = 0. The plan's 2.2 was updated to match.

**Verified.** Filed §2(b) has the strict form with n ≥ 1 and t₀ ≥ 3, and the design had dropped both.

## F05 (P2) — applied

Old → new, README 6.3 gains:
- H ⊠ K_q, read as the strong product `strongProd` of LovaszThetaFunction §3.1 with K_q = `completeGraph (Fin q)`;
- the item *Strong products*: G has a (k, p)-partition iff G is isomorphic to a subgraph (`SimpleGraph.IsContained`) of H ⊠ K_⌊p⌋ for some H of treewidth at most k;
- the Check *Strong, not Cartesian*.

The Locator "Its reformulation through the strong product with a complete graph is not stated" → "with the observation there that a graph with a (k, p)-partition is isomorphic to a subgraph of H ⊠ K_⌊p⌋; the strong product is defined after [JLS] Theorem 2 (p. 2)". In 7.3(b), "partition form" → "[JLS] Theorem 2", with "Equivalently (6.3), it is isomorphic to a subgraph of H ⊠ K_⌊p⌋ …"; the review's star Check is added.

**Verified.** [JLS] Theorem 2 is stated in exactly the strong-product form (JLS line 100–104, printed p. 2). The definition of the strong product follows it (lines 105–108). The one-way observation is in §2, printed p. 4 (line 200–202).
- The converse is written here: the nonempty fibres of the first coordinate, with H induced on the occupied vertices.
- The equivalence holds for every real p. For p < 0 both sides force V(G) = ∅, since `Nat.floor` gives K_0.
- Mathlib has no strong product at the pin (grep for `strongProd` and `⊠` finds only Day convolution). LovaszThetaFunction §3.1, on main, defines `strongProd` for any two simple graphs and checks K₂ ⊠ K₂ = K₄. So 6.3 cites it and does not define the product again.

**Pattern.** The JLS manifest locator now names the strong product after Theorem 2.
- 6.3's *Needs:* line and the Layer 6 Dependencies gain LovaszThetaFunction §3.1 and Mathlib `SimpleGraph.IsContained` and `completeGraph`.
- A new contract `### From TauCetiRoadmap.LovaszThetaFunction` (§3.1, used in 6.3) is added, and "Stated elsewhere and used here" gains it.
- 7.3 reaches the product through 6.3.
- Plan: targets 6.3 and 7.3, the prerequisite `roadmap:LovaszThetaFunction §3.1`, and a supplier entry.

Scope: "further treewidth theory: … and strong products" → "… and strong products other than the products H ⊠ K_q of 6.3".

## F06 (P2) — applied

Old → new: a Conventions bullet *Routes* is added. Every route is complete, except two: [AKS] Lemma 2 and Theorem 1 in 2.2, and [JLS] Theorem 1 in 7.4, with the parts of its proof in 7.2 and 7.3. For those, "the statement is exact and the route is an outline of the proof in the source named". The consequences in 2.2, 7.5 and 10.3 have complete routes. The Locators of 2.2 and 7.4 say the same locally. In the plan, every target now has a `status` field: T2 (as described) for 2.2, 7.2, 7.3 and 7.4, and T1 elsewhere.

**Verified.** The filed Conventions define T1 and T2. Filed §2(b) is "T2 for the statement of [AKS], T1 for the consequence", and §6(a) is T2. The design report recorded "Both T2 headlines became T1", and no finding corrected those statuses. The written routes are kept.

## C01 (small correction) — applied

A new two-sentence opening of the Summary names the filed end goals and the chain. The filed end goals, stated given named inputs, are:
- Frobenius-fixed ℓ-adic H²(1) spanned by line-bundle classes, for smooth projective schemes of dimension ≤ 2 over finite fields;
- finite Ш, and the rank and leading-coefficient formula, for abelian varieties over global function fields (DivisorClassesOnSurfacesOverFiniteFields);
- the statements of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

The chain runs through the planned NoPatchRuleByDiagonalizationPartII, PartIII and PartIX, each written out in full in the README. The opening ends "no arithmetic statement is proved here".

Existence was checked:
- DivisorClassesOnSurfacesOverFiniteFields is a board package (triage).
- The other three are open roadmap pull requests.
- No NoPatchRuleByDiagonalization roadmap exists yet, so it is called "planned".

The Summary is in the opening, so its names make no supplier edge; the unit scan confirms this.

## C02 (small correction) — applied

Old → new, README 4.2(c): "Otherwise add flaps until their total reaches W/3" → "… or all flaps have been used; in the second case all flaps lie on one side and none on the other". The plan's 4.2 API was updated to match. For one vertex of weight 1 with X = V(G) there are no flaps, and (X, X) is a separation with sides 0 and 0.

## Checks

Dependency check:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 246 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check:

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- **Citation forms:** `signs` reports 0 problems.
- **Citation resolver** (`roadmaps resolve`): no cross-roadmap citation and no Lean name was found nowhere. Names outside TauCetiRoadmap are not checked on this host, so every new Mathlib name was checked by hand at the pin, as above. `SimpleGraph.IsContained` is at `Combinatorics/SimpleGraph/Copy.lean:239`, and `Graph.Inc` at `Combinatorics/Graph/Basic.lean:191`.
- **Supplier edges:** `depgraph.supplier_edges` on the README gives edges to GraphConnectivityAndFlows, LaplacianSpectraAndSpanningTrees, PlanarMaps, ExpanderGraphs and LovaszThetaFunction, all on main. A unit scan with `depgraph.units` finds no SurfaceTopology, NoPatchRuleByDiagonalization or DivisorClassesOnSurfacesOverFiniteFields edge.
- **Plan:** `validate_plan` returns no problem, and `design_summary` reads "10 layers, 34 targets, 92 tests, 0 gaps".
- **Manifest:** `sources check` reports 0 problems.
- **Residue scan** (process words, TeX, pull-request numbers): no hits.
- **Elaboration:** not run. There is no `Suggested.lean` at the design stage, so no `#check @name` comparison applies.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main README:976 | yes | `IsMinor.trans`, so minors of a K_t-minor-free graph are K_t-minor-free |
| 3.1 | PlanarMaps §1.1 | yes, main README:202 | yes | `CombinatorialMap`, `facePerm`, `multigraph` (the full vertex and edge sets), the face-degree sum |
| 3.1 | PlanarMaps §1.2 | yes, main README:262 | yes | `eulerChar`, `genus`, `IsPlanar` (connected with χ = 2), and χ ≤ 2 for connected maps |
| 3.1 | GraphConnectivityAndFlows §1.1 | yes, main README:241 | yes | `Graph.componentCount`, the number of components of G^s (isolated vertices count); `Graph.Iso` |
| 6.3 | LovaszThetaFunction §3.1 | yes, main README:269 | yes | `strongProd`: distinct pairs adjacent when each coordinate is equal or adjacent; with K_q this is "x = y or x ~ y in H" |

The other changed sections cite no other roadmap on their *Needs:* lines: 3.4, 4.2, 7.3, 7.4, 7.5, 10.2 and 10.3. SurfaceTopology Layer 10 is named in 3.1 in prose, as a comparison, and is no supplier.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 10.2(d) from (c) | β = 4·5^(3/2), r ≥ 1; β = γ = 0; r ≥ n | 152.688·n/√r ≤ 215.934·n/√r; with β = γ = 0 a connected member with s ≥ 2 has no empty separator, so the hypothesis holds only when nothing is to be cut, and the bound is 0; r ≥ n gives 0 ≤ bound | holds | F01 |
| 10.3 size forms | uniform weight on a member with s > r ≥ 1 | s ≥ 2, so w(v) = 1 ≤ s/2 and balanced components have ≤ s/2 vertices; at r < 1 a one-vertex member has no edge set leaving pieces of ≤ 1/2 vertex, hence "r ≥ 1" | holds as stated | F01 pattern |
| 3.1, dipole | three parallel edges, all 4 rotations | (F, Γ) = (1, 1) twice and (3, 0) twice; K₂: F = 1, Γ = 0 | Γ per rotation differs; rotation genus 0 both | F02 Check |
| 3.1, simplification | random loopless multigraphs, ≤ 4 vertices, ≤ 5 edges | 72,067 parallel insertions with Γ unchanged; 301 graphs with equal least Γ; 0 failures | holds | F02 |
| 3.1, insertion at degree-1 ends | single edge plus a parallel edge | σ′ = (d d′)(αd αd′), faces (d αd′) and (αd d′): F 1 → 2, e 1 → 2, Γ = 0 → 0 | holds | F02 |
| 3.1, rotation genus 0 | K₁; K₄ planar rotation; disjoint planar triangle and toroidal dipole | K₁: 1 − 0 + 1 = 2 = 2c; K₄: 4 − 6 + 4 = 2; triangle with dipole: (3 − 3 + 2) + (2 − 3 + 1) = 2 < 4 = 2c | the characterization separates them | F02 |
| 3.4 via 3.1 | a multigraph with loops; a loopless dipole | loops: defined through G^s; dipole: rotation genus 0 = that of K₂, so (3, 0)-minor-sparse | consistent | F02 pattern |
| 2.2, strict form | n = 0; t = 3 arithmetic; path P₃ | 0 < d·0 fails (n ≥ 1 needed); d = 63, 63/(10√(ln 63)) = 3.095 ≥ 3; P₃: 2 < 189 | holds with n ≥ 1, t₀ ≥ 3 | F04 |
| 2.2, monotone d | t = 3, 4, 5 | d = 63, 95, 127, increasing | holds | F04 |
| 7.5(e), second inequality | K₄, t = 5, Δ = 3; t = 3, Δ = 2, n = 4, 100; Δ = 0; K₂ | 2 ≤ 27 ≤ 27; 12/n = 3 and 0.12, P₁₀₀ has i = 1/50 = 0.02; edgeless 0 ≤ 0; K₂: 1 ≤ 6/2 = 3 | holds | F03 |
| 7.5(e), limit | t = 5, Δ = 3, n = 10⁴ | 36·(1·10⁻² + 10⁻⁴) = 0.3636; at n = 10⁶, 0.036 | decreasing to 0 | F03 |
| 6.3, strong products | G = ∅; K₁ with p = 0.5; K₂ with k = 0, 1 and p = 1; K₄ with p = 2, k = 1 | ∅: both sides true; K₁: no part of ≤ 0.5 vertices, and K₁ ⋢ H ⊠ K₀ = ∅; K₂: a (1, 1)-partition, H = K₂, K₂ ⊠ K₁ ≅ K₂, k = 0 impossible on both sides; K₄ ⊑ K₂ ⊠ K₂ = K₄ | holds both ways | F05 |
| 6.3, citing `strongProd` | `strongProd` H (`completeGraph (Fin q)`) on pairs (x, i) ≠ (y, j) | adjacent iff (x = y or x ~ y) and (i = j or i ~ j); the second clause always holds in K_q | equals the reading "x = y or x ~ y in H" used in the route | F05 |
| 6.3, Cartesian variant | forests H, product with K₂ | no triangle in H □ K₂ (a triangle needs 3 changes in one coordinate); K₄ has 4 triangles | the variant wrongly rejects K₄ | F05 Check |
| 7.3(b), product form | K_(1,3), t = 3, Δ = m = 3 | p = 0 + 3 = 3; L = K₃ = K₁ ⊠ K₃; tw(K₁) = 0 ≤ 1 | holds | F05 Check |
| 4.2(c), exhausted flaps | one vertex of weight 1, X = V; K₃ uniform with X = {a} | no flaps: (X, X), sides 0, 0 ≤ 2/3; one flap of weight 2 ≥ 1: sides 2 ≤ 2 and 0 | holds | C02 |
| statuses | 2.2 and 7.2–7.4 against filed §2(b) and §6(a) | filed T2 count 2 (§2(b) statement, §6(a)), now carried; plan `status` T2 on 4 targets, T1 on 30 | restored | F06 |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions, status words T1/T2 | Conventions *Routes*; Locators of 2.2 and 7.4; plan `status` | reworded: T2 for [AKS] Lemma 2 and Theorem 1 (2.2) and for [JLS] Theorem 1 (7.4, with 7.2 and 7.3), T1 elsewhere, as filed (F06) |
| §2(b) | 2.2 | same: the strict bound with n ≥ 1, t₀ ≥ 3 and the minor-sparse form, with the minor-sparse form also for multigraphs (F04) |
| §3, the definition | 3.1 | reworded: rotation systems on the (edge, end) darts of finite loopless multigraphs, Γ per rotation; simple graphs are the special case, and multigraphs with loops are read through G^s (F02) |
| §3(d) | 3.1 *Rotation genus 0* and the comparison paragraph | reworded: the plane-map condition χ = 2c is stated here. The identification with SurfaceTopology Layer 10 is a prose comparison, not a citation of a supplier, because this brief forbids SurfaceTopology as a supplier (F02) |
| §4(c), route | 4.2(c) | same: the branch "or the flaps run out" restored (C02) |
| §6(a), route (Theorem 2) | 6.3 *Strong products*; 7.3(b) | same: the line graph lies in H ⊠ K_⌊p⌋ with tw(H) ≤ t − 2, next to the partition form (F05) |
| §6(d) | 7.5(e) | same: both inequalities and the limit (F03) |
| §9(a) | 10.2(d), next to the stronger (c) | same: r ≥ 1, the constant 2 + 2√2, both edge and vertex forms (F01) |
| §9(b) | 10.3 | reworded: the instances now name the size forms 10.2(c) and (d) (F01 pattern) |
| Why it matters (end goal) | Summary, first two sentences | reworded, given named inputs, nothing presented as proved here (C01) |

No filed statement was departed from; no row is `corrected:`.

## Beyond the filed text

- 3.1 *Simplification*: a loopless multigraph has rotation genus at most g iff its simplification has, with the parallel-edge insertion. This makes the filed per-rotation definition agree with the reading through G^s that 3.4, 7.5, 9.3 and 10.3 use.
- 3.1: rotation genus of multigraphs with loops, through G^s. The filed text defines it for loopless multigraphs only.
- 6.3: the converse of [JLS]'s observation, so that the strong-product form is an equivalence. The equivalence holds for every real p.
- 10.3 *Size forms*: the passage from the weighted edge hypothesis to the size-form edge hypothesis through the uniform weight.
- Checks: *Parallel edges* (3.1); *The strict form needs n ≥ 1* (2.2); *Strong, not Cartesian* (6.3); *The product form on a star* (7.3); the degree-only bound and the limit (7.5).

## For the maintainer

- **Names other roadmaps cite.** No section id changed. 10.2 gains an item (d) after (c), and 3.1's definition now covers loopless multigraphs, with simple graphs as before as its special case. The planned consumers cite 3.1–3.4 for the rotation genus of the simple graph of a port map, which is still the simple-graph case.
- **SurfaceTopology.** It is named once, in prose in 3.1, as a comparison. If it reaches main, the comparison could become a citation in a revision. It stays out of the supplier contracts, as this brief requires.
- **Plan `status`.** Every target now has a `status` field. The plan validator ignores it.
- **Ownership.** The strong product is owned by LovaszThetaFunction §3.1 (`strongProd`, on main), and 6.3 cites it, adding only the equivalence with (k, p)-partitions. This is one new supplier edge, to a roadmap on main. No README on main owns treewidth or tree decompositions: the mentions found are a cited paper title in PlanarMaps and an unrelated phrase in RelativisticQuantumFieldTheory. So Layer 6 stays their owner, as the review found.
- **Untrusted text.** The review contains no instructions beyond its findings.
