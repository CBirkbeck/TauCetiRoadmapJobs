# Design report: EdgeSeparatorsOfMinorSparseGraphs

## Outcome

The design is in `design/README.md`, and the plan is in `design/plan.json`.

- **Size.** 10 layers, 33 targets, 78 tests and 1 gap. The gap is a supplier addition, PlanarMaps §1.8, at the end of PlanarMaps Layer 1. PlanarMaps is on main.
- **Plan check.** The worker's `validate_plan` reports no problems, and `supplier_gap_problems` reports none for the one gap. Its summary line is "design of EdgeSeparatorsOfMinorSparseGraphs: 10 layers, 33 targets, 78 tests, 1 gap (1 for suppliers)".
- **Manifest.** `sources.toml` keeps its five certified entries (JLS, AST, AKS, Diestel6Ch7, OAI26lib), with `cited_for` renumbered to the design. `sources check` reports 0 problems.
- **Direction check.** 0 problems, with no UPWARD or CYCLE line.
- **Sections check.** On content main it reports exactly two UNRESOLVED lines. Both are the Needs lines of 3.1 and 3.3, citing the supplier addition PlanarMaps §1.8, which is not on main yet. On a scratch clone with that section written in, it reports 0 findings. Output and discussion are in the last section.

The README's first paragraph says that the roadmap states vertex separators as well as edge separators (D8).

## Coverage

Every filed statement is covered. The filed → design numbering, for the consumers that cite the filed numbers:

| Filed | Design |
|---|---|
| §1(a) partition form | 1.1 (labelled form), 1.2 (minor form) |
| §1(b) minors, multiplicities, monotonicity | 1.1 (simplification, monotonicity, subgraphs), 1.2 (closure under minors) |
| §1(c) disjoint unions, §1(d) apex | 1.3 (deleting a set X of vertices gives c + \|X\|) |
| §1(e) examples | 1.4 |
| §2(a) Mader | 2.1 |
| §2(b) the order t√(ln t) | 2.2 |
| §3 definition | 3.1 |
| §3(a) edge bounds | 3.2 |
| §3(b) minors | 3.3 |
| §3(c) sparsity and excluded orders | 3.4 |
| §3 map calculus (deletion and contraction) | PlanarMaps §1.8, a supplier addition (see Gaps) |
| §4(a)–(c) passages | 4.2, on the notions of 4.1 |
| §4(d)–(e) stars, isoperimetric constant | 4.3 |
| §5(a) Lemma 2.1 | 5.1 |
| §5(b) havens | 5.2 |
| §5(c)–(d) separator theorem, separations | 5.3 |
| §6(a) [JLS] Theorem 1 | 7.2–7.4, on tree decompositions in Layer 6 |
| §6(b) Δ·h^(3/2)·n^(1/2) | 7.1 |
| §6(c)–(d) rotation genus, planar, isoperimetric | 7.5 |
| §7(a), (e) existence, sum of loads | 8.1 |
| §7(b)–(d) connectivity, loads, cut edges | 8.2 |
| §7(f) progress | 8.3 |
| §8(a) iteration | 9.1 |
| §8(b) partition theorem | 9.2 |
| §8(c) instances | 9.3 |
| §9 recursive division | 10.1–10.3 |

How the triage decisions were settled:

- **D1 (design, own name).** Kept.
- **D2 (map deletion and contraction owned here).** Changed. The brief's gap rule makes a statement that belongs to a supplier on main a supplier addition. The calculus is about combinatorial maps of any genus and uses only PlanarMaps' carrier and Tau Ceti's transposition lemmas, so it becomes PlanarMaps §1.8, at the end of PlanarMaps Layer 1. The README writes the section out in full under "From TauCetiRoadmap.PlanarMaps", as "a section this roadmap adds at the end of Layer 1". The total genus γ = c − χ/2 is part of that section, because the deletion step of 3.3 can disconnect a map.
- **D3 (no new carrier).** Kept for maps; rotation systems are permutations of darts read as PlanarMaps `CombinatorialMap`s.
  - **Change: simple darts.** 3.1 defines rotation systems on `SimpleGraph.Dart` of the simplification, not on the (edge, end) darts of a multigraph. The rotation genus of a multigraph is that of G^s.
  - **Why.** Every use here (sparsity, excluded orders, separators) depends only on G^s. Mathlib's darts and Tau Ceti's `orbitCount` also let the Lean file state rotation genus without a map carrier, as the acceptance test asks.
  - **Multigraph darts.** They are the natural setting for comparing with SurfaceTopology's `RotationSystem`, which is a Part II (below).
- **D4 (GraphConnectivityAndFlows vocabulary).** Kept: 4.1 uses its components and edge deletion, and Mathlib's `Graph.edgeCut`.
- **D5 (generality).** Each item was applied:
  - (a) Rounds are stated on labelled partitions with empty parts. Connectivity is assumed only in 8.2(b) and in the sparsity step of 8.3, and 1.1 has the labelled form.
  - (b) 10.2 is weighted, has the constant 2 + √2, and has an edge form with the hypothesis w(v) ≤ εW.
  - (c) 5.3 is stated for multigraphs.
  - (d) The integer-constant remark is in 1.3.
  - (e) The definition is the partition (connected-family) form, and the minor form is the theorem 1.2.
- **D6 (statuses).** Both T2 headlines became T1, with written routes.
  - [AKS] Theorem 1 (2.2): the route covers Lemma 2 and the proof of Theorem 1. The Mathlib Hoeffding, Markov and union-bound lemmas all exist at the pin.
  - [JLS] Theorem 1 (7.4): this needed a home for tree decompositions. No roadmap on main, no open pull request and no board package owns them; GraphConnectivityAndFlows and PerfectAndChordalGraphs both exclude treewidth. Layer 6 therefore owns tree decompositions, as far as the route needs: the definition, [JLS] Fact 5 (i)–(iv), balanced bags and graph-partitions. Strong products are not stated: Mathlib has none at the pin, and the route uses graph-partitions directly. This departs from the triage's preference (keep §6(a) at T2 unless a treewidth target is filed). The triage's concern about widening the scope is met by stopping at what the route uses; the rest of treewidth theory is a proposed Part II.
- **D7 (collection cited by declaration).** Kept. OAI26lib is cited by file and declaration, and no route rests on it.
- **D8 (name).** Kept.

Statements stronger than filed:

- 9.2 gives a·e(P) ≤ n + K·k/2, and so the filed n + K·k.
- 10.1 and 10.2 give the constant 2 + √2 in place of the filed 2 + 2√2, which survives as a Check.
- 7.2 drops [JLS]'s hypothesis of no isolated vertices.
- 5.1 holds for every r > 0 when k ≥ 2.

## Adversarial pass

There is one row per section, plus one for the supplier addition. The kinds of check run were:

- degenerate cases and vacuity;
- plausible wrong variants of definitions, each separated by a Check;
- hypotheses: whether each is needed (with a witness) or unused;
- generality;
- the arithmetic of every route;
- interfaces with suppliers and pinned declarations;
- agreement with the source at its locator.

Every value marked "computed" was computed by the scratch scripts. The rotation-system enumerator, the map calculus checker and the round simulator are named in the table.

| § | Statement | Instances and computed values | Points checked; outcome |
|---|---|---|---|
| 1.1 | Connected families, (c, k)-minor-sparsity, labelled partitions; labelled form, simplification, monotonicity, subgraphs | Two vertices with five parallel edges and a loop: the only two-member family {{u}, {v}} has 1 quotient edge ≤ (1/2)·2, so it is (1/2, 0)-minor-sparse. Counting with multiplicity gives 5 > 1. K₅ plus 100 isolated vertices: the five singletons of K₅ give 10 > 5. Every covering family has ≥ 101 members and ≤ 10 quotient edges. K₄ labelled by 4 of 6 labels, T all six: 6 joined pairs > 1·(4 + 0). Counting all of T gives 6 ≤ 6. | **Three wrong variants, each separated by a Check:** multiplicities, covering families only, and \|T\| in place of \|T⁺\|. **Converse of the labelled form:** the singleton labels are connected parts, so the labelling is connected. **Monotonicity:** needs \|S\| + k ≥ 0 and c′ ≥ 0, which c, k ≥ 0 give. **Interface:** `Graph.connected_iff_toSimpleGraph_connected` exists at the pin. |
| 1.2 | Minor form, closure under minors, complete minors | C₅ has a K₃ minor with branch sets {v₁}, {v₂}, {v₃, v₄, v₅}; 3 ≤ 1·3. K₄ has no K₅ minor. | **Direction:** H is a spanning subgraph of the quotient, not equal to it, since a model needs edges only where H has them. **Interfaces:** `Graph.toSimpleGraphOfSimpleGraphIso` exists at the pin; the §11.3 fields match the conventions. |
| 1.3 | Disjoint unions, deleting vertices, integer constants | K₄: (1, 2), and not (1, k) for k < 2 (6 ≤ 4 + k). Two disjoint K₄: (1, 4), and not (1, 2), since 12 > 10. Wheel on six vertices: (2, 0) (10 ≤ 12), not (1, 0) (10 > 6). | **Constants add:** k + k′ cannot be max(k, k′) (two K₄). **Vertex deletion:** with s members, c(s − 1 + k) + (s − 1) ≤ (c + 1)(s + k) iff c + k + 1 ≥ 0, true for c, k ≥ 0. **Integer constants:** need k ≥ 0 (so that s + k ≥ 0). |
| 1.4 | Every multigraph; forests; cycles; complete graphs | K₅ is (2, 0) (4 ≤ 4) and K₆ is not (15 > 12). K₄ − e: 5 > 4. K_(1,3): (1, 0) as a forest, but only (c, 3/c) from the first item. K₆: (5/2, 0) and not (2, 0). | **Threshold n − 1 ≤ 2c:** the worst family is s = n, since s(s − 1)/2 ≤ cs iff s − 1 ≤ 2c. **Forests:** go through K₃ minors (§11.3) and `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, both present. **Cycles:** stated for n ≥ 3; for smaller n, `cycleGraph` is a forest. |
| 2.1 | 2^(t−3)·n edges force K_t; multigraphs without H are (2^(t−3), 0)-minor-sparse | t = 3: a tree has n − 1 edges and no K₃ minor; the n-cycle has n edges and one. t = 5: K₅ has 10 < 20 edges, so the bound is sufficient and not necessary. Step: contracting xy in the minimal minor leaves \|V\| − 1 vertices and e − 1 − τ edges, so minimality gives τ > e − 1 − 2^(t−2)(\|V\| − 1) ≥ 2^(t−2) − 1. | **Source read:** [Diestel6Ch7] Prop. 7.2.1 (p. 185) states average degree ≥ 2^(r−2), the same as e ≥ 2^(r−3)·n. The proof (pp. 185–186) uses a minor-minimal graph, and here \|V\| + e is minimised, which is well founded. **Nonemptiness:** the minimal minor has an edge, so the contraction keeps a vertex, and N(v) ≠ ∅ for the induction (n ≥ 1). **H ⊆ K_t:** via `IsMinor.of_injective`. |
| 2.2 | [AKS] Lemma 2, Theorem 1; ⌈20t√(ln t)⌉ for t ≥ t₀ | t = 3, 4, 5, 10, 100, 10⁵: d = 63, 95, 127, 304, 4292, 6786141, all ≤ t⁴. The ratios d/(10√(ln d)) are 3.095, 4.452, 5.770, 12.714, 148.40, 171101.2, each ≥ t (computed). At t = 10, 2.1 gives 128 against 304. | **Constants against the source** ([AKS] pp. 1–3): 3.1√(ln N), N·e^(−√(ln N)/3), six components, 65 connecting vertices, diameter 14, and s ≤ d/(10√(ln d)). **Consequence:** d ≤ t⁴ gives ln d ≤ 4 ln t, so the ratio is ≥ 2t·(1/2) = t. **Imported lemmas:** Hoeffding (`measure_sum_ge_le_of_iIndepFun`, `hasSubgaussianMGF_of_mem_Icc`), `iIndepFun_pi`, `uniformOn`, Markov and the union bound all exist at the pin. |
| 3.1 | Rotation systems, F, 2Γ, rotation genus; existence; 2Γ = 2γ(M_σ); transport | K₄: 16 systems, with 2 at Γ = 0 and 14 at Γ = 1. K₃,₃: 64 systems, 40 at Γ = 1 and 24 at Γ = 2. K₅: 7776 systems, 462, 4974 and 2340 at Γ = 1, 2, 3. K₂, K₃, C₅ and K_(1,3) have Γ = 0. Edgeless graph on n vertices: F = n, Γ = 0, while cycles alone give 2Γ = n. K_(1,3) with σ = id: 2 − 4 + 3 − 3 = −2. Over 300 random graphs, 2Γ was never odd or negative (computed). | **Two wrong variants separated:** F without the isolated vertices, and σ without the one-cycle-per-vertex condition. **Identity:** χ(M_σ) = (n − c₁) − e + (F − c₁) and c(M_σ) = c(H) − c₁, so 2c(M) − χ = 2c(H) − n + e − F. **Counts:** ∏(deg − 1)! gives 16, 64 and 7776. |
| 3.2 | Short faces; e ≤ 3n − 6 + 6Γ; triangle-free e ≤ 2n − 4 + 4Γ; e ≤ 3n + 6Γ | K₄: 6 = 12 − 6. K₅: 10 > 9. K₃,₃: 9 ≤ 12 but 9 > 8. K₂: 1 > 0, while the general bound gives 1 ≤ 6. All agree with the enumeration of 3.1. | **Route arithmetic:** from 3(F − c₁ − c₂) + 2c₂ ≤ 2e and F = 2c − n + e − 2Γ, e ≤ 3n − 6c + 6Γ + 3c₁ + c₂ ≤ 3n + 6Γ, since c₁ + c₂ ≤ c. **Short faces:** degree 1 is impossible (σ keeps start vertices, α moves them); degree 2 forces both ends to have degree 1; a closed face walk of length 3 is a triangle. **Needed hypothesis:** n ≥ 3 (witness K₂). |
| 3.3 | Minors keep rotation genus ≤ g | Contracting an edge of K₃,₃ gives K₅ minus two disjoint edges: 96 systems, Γ distribution {0: 2, 1: 58, 2: 36}, so rotation genus 0 (computed). Wheel on six vertices: {0: 2, 1: 190, 2: 576} (computed). C₅ contracts to K₃, both of genus 0. | **Parallel pairs:** a simple contraction creates one parallel pair per common neighbour; deleting one edge of each pair does not raise γ (§1.8). **Ends of degree 1:** contracting K₂ leaves an isolated vertex, which F counts, so 2Γ = 2γ still holds. **Steps:** §11.3's minors in steps, with transport (3.1). |
| 3.4 | (3, 2g)-minor-sparse; no K_h for (h − 3)(h − 4) > 12g; genus 0 | g = 0: h = 5. g = 1: h = 8, 20 > 12; at h = 7, 12 = 12, and K₇ meets 21 = 3·7 − 6 + 6. g = 2: ⌊√24⌋ = 4, h = 9, 30 > 24. K₅ is (2, 0) with rotation genus 1, where this section gives (3, 2). | **Equivalence:** h(h − 1)/2 ≤ 3h − 6 + 6g iff (h − 3)(h − 4) ≤ 12g. **Choice of h:** (h − 3)(h − 4) > (⌊√(12g)⌋ + 1)² > 12g. **Hypothesis:** h ≥ 3, for the connected bound. **Comparison:** the two constant pairs are not comparable (Check). |
| 4.1 | Weighted vertex and edge separators, flaps, separations; simplification, monotonicity, degenerate cases, scaling, centroid | Edge uv with w(u) = 1, w(v) = 0: {u} is balanced, {v} is not (1 > 1/2), and there is no balanced edge separator. P₅ with uniform weight: the middle vertex leaves flaps of 2 ≤ 2.5, and its neighbour leaves a flap of 3 > 2.5. | **Wrong vertex separated** by the first Check. **Degenerate:** V(G) is always balanced, and E(G) is balanced iff no vertex exceeds W/2. **Centroid:** terminates because the heavy flap strictly shrinks. **Interface:** `Graph.toSimpleGraphDeleteVertsIso` and `Graph.toSimpleGraph_reachable_iff` exist at the pin. |
| 4.2 | (a) vertex → edge; (b) edge → vertex; (c) separations | The edge uv above: {u} is balanced, but no edge separator exists, so (a) needs w(x) ≤ W/2. K₃ with uniform weight: ∅ fails (3 > 2). {a} gives the separation ({a, b, c}, {a}), with sides 2 ≤ 2 and 0. {a} is not balanced at W/2 (2 > 3/2). | **Needed hypothesis:** (a)'s w(x) ≤ W/2 (witness). **(c), greedy:** a single flap of weight ≥ W/3, or flaps added until the total lies in [W/3, 2W/3). **Loops:** never in an edge cut, so (a) counts only non-loop edges. |
| 4.3 | Stars; h(H) ≤ 3\|F\|/n | Star K_(1,n−1): the centre's component has 1 + (n − 1 − \|F\|) ≤ n/2 vertices iff \|F\| ≥ ⌈n/2⌉. K_(1,3): least separator 2, h = 1 ≤ 1.5. K₄: least separator 4 (2 + 2 costs 4, 2 + 1 + 1 costs 5), h(K₄) = 2 ≤ 3. | **Existence of S:** a union of components with size in [n/3, n/2], taking the complement if needed. **Interface:** `SimpleGraph.isoperimetricConstant_le` needs S nonempty with 2\|S\| ≤ n, which is met. |
| 5.1 | Connecting lemma | k = 1: a vertex of A₁, or Z = ∅ if A₁ = ∅. Path on n ≥ 2 vertices with A₁, A₂ its ends and 1 ≤ r < n: no connected set of ≤ r vertices meets both, and Z = A₁ works since 1 ≤ n/r. k ≥ 2 with r < 1: Z = V(G), since n ≤ (k − 1)n/r. k = 1, 0 < r < 1, A₁ ≠ ∅: both alternatives fail, so r ≥ 1 is needed for k = 1. | **Extension to r > 0 for k ≥ 2:** added because 7.3 applies 7.2 with r = √((h − 1)m/Δ), which can be < 1. **Earlier Check corrected:** it used an "inner vertex", which fails at n = 2; it now uses Z = A₁. **Route:** k = 1 is now handled directly; [AST] assumes k ≥ 2 in its proof. **Source:** [AST] Lemma 2.1 has a tree, and a connected set suffices for every use. |
| 5.2 | A haven of order h^(3/2)·n^(1/2) gives a K_h minor | h = 1: κ = n^(1/2) ≥ 0 needs an ∅-flap, so n ≥ 1. Edgeless graph: no haven of order 1, since β({u}) ⊆ {u} would have to be a {u}-flap; consistently, no K₂ minor. Orders: \|X ∪ Z\| ≤ (h − 1)√(hn) + √(hn) = h^(3/2)·n^(1/2), using \|Z\| ≤ (k − 1)n/√(hn) ≤ √(hn). | **Compared line by line with [AST] §3 (pp. 3–4):** the four conditions and the quantity \|𝒞\| + 2(\|β(X)\| + \|X ∪ β(X)\|) match. **Leaps closed in the README:** the empty covey (k = 0, where [AST] starts and 5.1 needs k ≥ 1) is handled by a single vertex of β(X). The size bounds that make β(X ∪ T) and β(Y) defined are now written. The new X uses the vertices of Z (not X) in the enlarged member, as in [AST]. **r = √(hn) ≥ 1:** since β(X) ≠ ∅ forces n ≥ 1. |
| 5.3 | Separator theorem: vertex form, separations, excluded H, multigraphs | h = 1: no K₁ minor means n = 0, and ∅ works. h = 2: no non-loop edge, so ∅ or a heaviest vertex works, and 1 ≤ 2^(3/2)·n^(1/2). Kₙ: under uniform weight, every balanced X has ≥ ⌈n/2⌉ vertices, below (n + 1)^(3/2)·n^(1/2). Genus 0: 5^(3/2) = 11.18 (computed). | **Haven property:** each small X has exactly one heavy flap (two would exceed W). A heavy Y-flap lies in an X-flap, which is then heavy. **W = 0:** ∅ is balanced. **Multigraphs:** flaps and minors are read in G^s (4.1). |
| 6.1 | Tree decompositions, width, treewidth; Fact 5 (i)–(iv); closure; values | K₃: tw = 2. Without the third condition, the three edges as bags on a 3-node path would give width 1. tw(K₁) = 0, tw(K₂) = 1; a path has tw 1. K₄: by (i), a bag of 4, so tw = 3. | **Wrong variant separated:** dropping the connectivity condition. **Convention:** "bags ≤ k + 1" avoids natural subtraction; the empty graph has width 0, since `SimpleGraph.IsTree` needs a node. **Source:** [JLS] Fact 5 (p. 4) states (i)–(iv) for a decomposition of width at most k, as here; the strong product appears only in the reformulation of (k, p)-partitions, which is not stated. |
| 6.2 | Anchored centroid; balanced bags | Trees (tw 1): a separator of 2 vertices, where the centroid gives 1. Kₙ (tw n − 1): at least ⌈n/2⌉ ≤ n. | **Anchoring:** u(x) chooses a bag containing x, and components of H − B_v are connected in T − v by 6.1(ii). **Source:** the choice of node in the proof of [JLS] Theorem 1 (p. 8). |
| 6.3 | Graph-partitions, (k, p)-partitions; blow-up, gluing, adding a part | Singletons with H = G: a (tw(G), 1)-partition. One part: a (0, n)-partition, giving one bag of n vertices. | **Extra edges in H:** needed for rooted cliques of parts that G does not join. **Gluing:** needs no common part besides the roots, so 6.1(iii) applies with the clique {X₁, …, X_h}. **Adding a part:** h ≤ k, so 6.1(iv) applies. |
| 7.1 | Δ·h^(3/2)·n^(1/2) edge separator | h = 2: every edge is a loop, and F = ∅ works. K_(1,n−1): no K₃ minor, Δ = n − 1, least edge separator ⌈n/2⌉, least vertex separator 1, and the bound (n − 1)·3^(3/2)·n^(1/2) covers it. | **Needed hypothesis:** w(v) ≤ W/2 (from 4.2(a)). **The factor Δ:** needed (star). |
| 7.2 | Edge form of the connecting lemma | An edge plus an isolated vertex v, with A₁ = A₂ = {v}: U = {v} works. k = 1: a vertex of A₁, or F = ∅. e(G) = 0: the line graph is empty, Z = ∅, and a vertex in every A_i or F = ∅ works. | **Unused hypothesis in [JLS] Lemma 7:** no isolated vertices; the route handles single-vertex components directly. **Empty edge sets A′_i:** the second alternative of 5.1 then holds with Z = ∅, and the single-vertex case finishes. |
| 7.3 | [JLS] Lemma 8; Theorem 2 (partition form); Theorem 3 | t = 3: p = Δ, and the line graph of K_(1,Δ) is K_Δ, one part of Δ ≤ p edges. New part: Δ(√((h − 1)m/Δ) + 1) = √((h − 1)Δm) + Δ ≤ p, since h ≤ t − 2. | **Order of cases** (catch 2 below). **h ≥ 2 in the no-T case:** a vertex of A₁ would be a T of size 1 ≤ √0 + 1. So 7.2 applies with r > 0. **Reading of p:** Δ outside the root, by the computation in the proof of Lemma 8. **Inductive measure:** 2\|C\| + h decreases in each case. |
| 7.4 | (t − 1)⌊√((t − 3)mΔ) + Δ⌋ edge separator | t = 3: bound 2Δ, while the centroid with its ≤ Δ edges gives Δ. K_(1,100), uniform weight: 51 edges are needed. The bound is 2⌊√0 + 100⌋ = 200. Reading Δ under the root gives 2⌊√100⌋ = 20 < 51, which is false. | **Wrong reading separated** by the star Check. **Normalisation:** [JLS] takes W = 1; scaling (4.1) removes it. **Single-vertex components:** covered by w(v) ≤ W/2. |
| 7.5 | Genus, planar and isoperimetric forms | K₄ (n = 4, Δ = 3, g = 0, h = 5): simple-graph bound 4⌊√72 + 3⌋ = 44 edges, true value 4. Vertex bound 5^(3/2)·2 = 22.36, true value 2 (computed). (e) on K₄ with t = 5: 3·4·⌊√36 + 3⌋/4 = 27, against h(K₄) = 2. | **Substitution:** m ≤ 3(n + 2g) (3.2) inside the floor is monotone. At g = 0, (h − 3)·3n·Δ = 6nΔ. **(e):** 4.3 needs n ≥ 2. |
| 8.1 | Labelled rounds, loads; existence; empty parts; sum of loads | C = 1: (H) would need ℓ(i) < Q·e(P_i, P_(f(i))) ≤ ℓ(i). Path a–b–c, Q = 1: loads 2, 3, 2. At C = 4, b is a centre and a, c go to it (2 < 4). At C = 2, nothing merges (2 < 2 fails), and (L) holds: 2 ≤ 2. | **Greedy (L):** for a later centre i, C·Q·e(P_i, P_j) ≤ ℓ(i) ≤ ℓ(j). **Empty parts:** load 0, so they are centres by (H). **Sum:** Σℓ = Q·Σdeg(P_i) + n = 2Q·e(P) + n. |
| 8.2 | Connectivity, merged loads ≤ (C + 1)ℓ(i), cut edges | Path at C = 4: merged load 3 ≤ 15; (d) holds as 0 + 2 = 2; 3 < 2 + 3 + 2. Round simulator: 3,000 random multigraphs (n ≤ 8, degrees ≤ 5, up to n + 2 labels, empty parts allowed, C ≤ 5, Q ≤ 3). f ∘ f = f, (H), (L), (b)–(e) and centrality of empty parts hold in all cases (computed). | **(c):** Σ_(j≠i) ℓ(j) < C·Q·Σ e(P_j, P_i) ≤ C·Q·deg(P_i) ≤ C·ℓ(i). **(d):** the pairs {i, f(i)} are distinct for distinct non-centres. |
| 8.3 | Progress: C·x_c ≤ c(2x + n + Mk); C²y ≤ (C² − C + 2c)x + c(n + Mk) | Collection constants C = 1024, c = 100: y ≤ x − 824x/2^20 + 100(n + Mk)/2^20. Random cases with connected partitions (c rational in [0, 12], k least by enumeration of label sets): both inequalities hold in all 1,273 cases (computed). | **Layer cake:** labels with load > s have nonempty parts, so T⁺ = T. Σ_(s<M) \|S_s\| = Σ min(ℓ, M) ≤ 2x + n. **Combination:** Cx ≤ c(2x + n + Mk) + C²(x − y) gives the second inequality. **Decrease iff C > 2c** (Check). **k ≥ 0** needed for the M·k term. |
| 9.1 | Iteration: part sizes ≤ K; e(P_R) ≤ λ^R e(G) + c(n + Kk)/(Q(C − 2c)) | R = 0: K = QΔ + 1, and the bound is trivial. C = 1024, c = 100: λ = 1 − 824/2^20, and λ^4096 = 0.03995 < 1/16 (computed). | **λ ∈ [0, 1):** C² ≥ C − 2c, since C ≥ 1 and c ≥ 0. **M = K valid in every round:** the loads at round t are ≤ (C + 1)^t·(QΔ + 1) ≤ K. **Connectivity carried:** by 8.2(b), from the singletons. |
| 9.2 | Partition theorem: a·e(P) ≤ n + K·k/2 | c = 3, Δ = 4, a = 10: aΔ = 40, b = 6, R = 144, K = 13^144·41. Δ = 0: b = 0, R = 0, K = 1. For c = 1, …, 200, (1 − 1/(8c))^(8c) ≤ 0.36776 < e^(−1) = 0.36788 (computed). | **Arithmetic:** λ = 1 − 1/(8c), and c/(Q(C − 2c)) = 1/(2a). λ^R < 2^(−b) ≤ 1/(aΔ). With e(G) ≤ Δn/2, a·e(P) ≤ n/2 + (n + Kk)/2. **Stronger than filed:** K·k/2. **Applicability:** every G is (c, k)-sparse for some k (1.4). |
| 9.3 | Instances: no H minor; rotation genus; genus 0 with ε | ε = 1/10, Δ = 4: pieces have ≤ K(3, 4, 10) = 13^144·41 vertices. K₆ has no K₇ minor, which gives c = 16, while K₆ is (5/2, 0) and not (2, 0). | **Natural c ≥ 1:** 2^(t−3) ≥ 1 for t ≥ 3. **Genus:** k = 2g gives n + gK. **ε:** a = ⌈1/ε⌉ gives e(P) ≤ εn. **Astronomical K:** recorded as a Check, per the triage risk. |
| 10.1 | Laminar count: \|𝓛\| ≤ 2μ(U)/a and Σ√\|D\| ≤ (2 + √2)√(\|U\|μ(U)/a) | Σ_(j≥0) 2^(−j/2) = 2 + √2 = 3.41421 (computed). Dyadic blocks of 2^J elements with a = 1: 2^J − 1 ≤ 2^(J+1) members, and Σ√\|D\| = 2^J·Σ_(1≤j≤J) 2^(−j/2) < 2.4143·2^J. | **Disjointness per level:** nested members would have μ(D) ≤ μ(D′)/2 ≤ 2^j·a. **Cauchy–Schwarz:** `Real.sum_sqrt_mul_sqrt_le` exists at the pin. |
| 10.2 | Division: weighted vertex, weighted edge and size forms | r ≥ n in (c): nothing is deleted. 2 + √2 = 3.414 against 2 + 2√2 = 4.828. One vertex of weight 1 and ε < 1: every component containing it weighs 1 > ε, so (b) needs w(v) ≤ εW. | **(b), heavy vertex step:** w′ = w(D) − w(v) at v is admissible. The component of v keeps weight w(v) ≤ εW and leaves 𝓛, and the others weigh < w(D)/2. **(c):** only connected members are needed. **Source:** [AST] Prop. 4.1 (p. 5) states the weighted vertex form with an O-bound and no proof. |
| 10.3 | Instances: excluded minor, bounded degree, simple graphs, rotation genus | Genus 0, Δ = 4, edge size form: β = 4·5^(3/2) = 44.72, giving 152.69·n/√r (computed). The constant 2 + 2√2 would give 215.93·n/√r. | **Simple graphs:** 7.4 with m ≤ Δs/2 gives β = (h − 1)Δ√((h − 3)/2) and γ = (h − 1)Δ. **Closure under induced subgraphs:** §11.3 transitivity. |
| PlanarMaps §1.8 | Total genus; deletion and contraction of a non-loop edge | Single edge: deletion gives F = 1 + 1 − 2 = 0, contraction F = 1 − 1 = 0. Triangle: deleting an edge gives P₃ with one face, γ = 0; contracting gives a digon with two faces, γ = 0. Map calculus checker: 20,000 random maps with ≤ 6 edges, all 35,014 non-loop deletions and 35,014 contractions satisfy every statement, with 0 failures (computed). | **Different faces force δ = 0:** an end of degree 1 puts d and αd in one face. Such an edge is not a bridge, so c is unchanged. **Interfaces:** `eulerChar_le_two_mul_card_monodromyOrbits`, `even_eulerChar` and the transposition lemmas exist at the Tau Ceti pin. **Compatibility:** on a rooted planar disk, the first-return rotation is §3.5's surviving rotation. |

## Catches in the sources

1. **[JLS] Lemma 7 (p. 5)** assumes no isolated vertices, and its proof does not use the assumption. 7.2 drops it, and a Check exhibits a graph with an isolated vertex.
2. **[JLS] Lemma 8, proof (pp. 5–7).**
   - The proof says (V(C), U₁, …, U_h) is a K_(h+1)-model, so h ≤ t − 2, before treating the case of an empty A_i. That holds only once C is connected and every A_i is nonempty; elsewhere only h ≤ t − 1 (from the covey) is used.
   - 7.3 orders the cases so that h ≤ t − 2 is used only where it holds.
   - The proof also applies Lemma 7 with r = √((h − 1)m/Δ), which may be < 1 when Δ > m. 5.1 and 7.2 therefore hold for every r > 0 when k ≥ 2, and 7.3 notes that h ≥ 2 in that case.
3. **[JLS] extraction.** The text extraction renders ⩾ as ">". It is read as ⩾ throughout (t ≥ 3; Δ, m, h ≥ 1), and that reading was confirmed against the conditions the proofs use.
4. **[JLS] Theorem 1.** p = √((t − 3)Δm) + Δ has Δ outside the root. This follows from the computation of the new part's size in the proof of Lemma 8, and the star K_(1,100) Check shows that the other reading is false.
5. **[AST] proof of Theorem 1.5 (pp. 3–4).** The proof starts from 𝒞 = X = ∅ and applies Lemma 2.1 with k = |𝒞|, including k = 0. Lemma 2.1's proof assumes k ≥ 2, and the case k = 0 is implicit (a single vertex). 5.1 is stated for k ≥ 1, and 5.2 handles k = 0 explicitly.
6. **[AST] Lemma 2.1** needs r ≥ 1 only for k = 1. For k ≥ 2, every r > 0 works with Z = V(G) (5.1).
7. **[JLS] proof of Theorem 1 (p. 8)** cites Fact 5(iii) for the edges at a vertex lying in one bag (JLS line 373). That property is Fact 5(i), the clique property; (iii) is gluing. 7.4 cites 6.1(i).

## Notions moved down from later roadmaps

None. No later roadmap in the merge order states any notion used here.

Tree decompositions and treewidth are not stated anywhere on main, in an open pull request or in a board package, so Layer 6 introduces them rather than moving them down.

## Proposed Part IIs

- **Treewidth theory beyond Layer 6:**
  - minor monotonicity of treewidth;
  - brambles and the duality theorem;
  - the grid-minor theorem;
  - strong products, with the reformulation of (k, p)-partitions as subgraphs of H ⊠ K_⌊p⌋ ([JLS] p. 4).
- **Rotation genus against drawings:**
  - the comparison of rotation genus with the genus of drawings in surfaces;
  - Kuratowski–Wagner;
  - the identification of 3.1's rotation systems with SurfaceTopology's `RotationSystem` on multigraph darts.

  This waits until SurfaceTopology is on main. It is not on main now and is not cited.

## Gaps (planned supplier additions)

| Slug | Supplier and layer | Needed by | Evidence it is unowned |
|---|---|---|---|
| map-edge-deletion-contraction | PlanarMaps, Layer 1: combinatorial maps (new §1.8 after §1.7) | 3.1, 3.3 | PlanarMaps' Scope and ownership leaves out "maps of positive genus beyond the definitions of Layer 1". Its only deletion is §3.5's root-edge deletion on rooted planar disks. `roadmaps overlaps PlanarMaps` lists one open pull request that changes PlanarMaps (#7229, a LinkDiagrams refactor, which does not touch Layer 1). No board package other than this one cites a PlanarMaps §1.8. |

The full statement of the section, with its Checks, is in the README under "From TauCetiRoadmap.PlanarMaps". The computer check is the map calculus row of the adversarial table.

## Suppliers on open pull requests

None. Every supplier is on content main:

- LaplacianSpectraAndSpanningTrees §11.3;
- GraphConnectivityAndFlows Conventions 2 and §§1.1–1.2;
- PlanarMaps §§1.1–1.2, plus the addition §1.8;
- ExpanderGraphs §1.1.

The README lists no SurfaceTopology section and no other roadmap on the never-cite list.

LaplacianSpectraAndSpanningTrees §11.3's own Needs line includes §11.2. This is a scheduling dependency of that roadmap and does not affect the direction here.

## Notes for consumers

- **NoPatchRuleByDiagonalizationPartII** cites filed §§1 and 3. These are now 1.1–1.4 and 3.1–3.4.
  - Its addition to PlanarMaps §1.2 (maps with stubs) should cite PlanarMaps §1.8 for edge deletion and contraction, rather than restate the transposition step.
  - It reads rotation genus for maps of total genus Γ. It gets an upper bound on the rotation genus of the simplification through §1.8's deletion of parallel edges. A map with loops also needs loop deletion, which §1.8 does not state.
- **NoPatchRuleByDiagonalizationPartIII** cites filed §§1, 7 and 8. These are now 1.1 (labelled form), 8.1–8.3, and 9.1–9.2.
  - Rounds are on labelled partitions with empty parts, as it requested.
  - The progress inequality 8.3 needs only (c, k)-sparsity of the labelled partition, which holds for connected partitions of (c, k)-minor-sparse multigraphs.
- **NoPatchRuleByDiagonalizationPartIX** uses this roadmap through Part III.

All three must come after this roadmap in the merge order.

## Sources not readable

None.

- **[Diestel6Ch7]** The PDF is the free preview on the author's page and is image-only. Its text was produced by the tool's own OCR (`tauceti-roadmap sources ocr`), on the operator's machine. Proposition 7.2.1 (statement and proof, pp. 185–186) was read in that text.
- **[AST]** The journal version (J. Amer. Math. Soc. 1990) was not read: the triage recorded that the publisher refused it through the sources service. The author-page copy is cited by its own numbering and pages, and the journal numbering was not compared.

No source file or extracted text was copied into the board.

## Suspicious text

None. No fetched text, issue or pull-request text contained instructions.

## Gate output

**Direction check** (`gate --candidate packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md --only EdgeSeparatorsOfMinorSparseGraphs --order merge-order/ORDER.txt --content …`) on the final README, exit status 0:

```text
candidate: EdgeSeparatorsOfMinorSparseGraphs is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 219 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. "Not in the merge order" is expected at the design stage.

**Sections check** (`gate --sections packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md --name EdgeSeparatorsOfMinorSparseGraphs --content …`) against content main, exit status 1:

```text
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:289: PlanarMaps §1.8: not in the README
UNRESOLVED: TauCetiRoadmap/EdgeSeparatorsOfMinorSparseGraphs/README.md:350: PlanarMaps §1.8: not in the README
sections: 2 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Both lines cite PlanarMaps §1.8. They are the Needs lines of 3.1 (`PlanarMaps §§1.1, 1.2 and 1.8`) and of 3.3.

PlanarMaps §1.8 is the supplier addition that the brief's gap rule requires. It is a new section at the end of PlanarMaps Layer 1, which this roadmap cites, and it does not exist on main until the package lands. An edit to this README cannot clear these lines without hiding a real prerequisite. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no other UNRESOLVED line.

To show that the README is otherwise clean, the check was run on a scratch clone of content main. In that clone, PlanarMaps' README has a §1.8 stub at the end of Layer 1, committed locally because the check reads the committed tree. Exit status 0:

```text
sections: 0 finding(s) against e103ca086321 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation resolver** (`roadmaps resolve packages/EdgeSeparatorsOfMinorSparseGraphs/design/README.md`):

```text
## Cross-roadmap citations found nowhere

- 279: PlanarMaps §1.8: PlanarMaps has no 1.8 (checked main, #7229)

## Lean names found nowhere

None.

Lean names outside TauCetiRoadmap were not checked: no pinned Lake packages on this host.
```

The one lead is the same supplier addition. The tool did not check Mathlib and Tau Ceti names on this host. Every backticked Mathlib and Tau Ceti name in the README was therefore checked by hand against the pinned sources (Mathlib 9a422c5, Tau Ceti f98bd9c), and all exist.

**Manifest** (`sources check packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml`):

```text
packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml: 0 problem(s)
```

**Plan** (the worker's `lanes.design.validate_plan`, `supplier_gap_problems` and `design_summary`):

```text
problems: []
gap problems: [[]]
design of EdgeSeparatorsOfMinorSparseGraphs: 10 layers, 33 targets, 78 tests, 1 gap (1 for suppliers)
```
