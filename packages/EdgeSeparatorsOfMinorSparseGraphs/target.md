Verdict: design
Name: EdgeSeparatorsOfMinorSparseGraphs
Base: none
Owner: none

## Scope

This roadmap is the tree's home for three connected subjects. Nothing on main, in the open roadmap
pull requests or in the board's packages owns any of them (see the report).

1. **Sparse minors.** Finite multigraphs all of whose minors satisfy a linear edge bound. The two
   classical sources of such bounds are an excluded complete minor and bounded genus, where genus is
   defined combinatorially by rotation systems.
2. **Balanced separators.** Vertex and edge separators that are balanced with respect to vertex
   weights, the passages between them, the separator theorem for graphs excluding a minor, and its
   edge form at bounded degree.
3. **Partitions.** Partitions of minor-sparse multigraphs of bounded degree into connected parts of
   bounded size with few edges between parts, obtained by merging rounds along heavy edges, and
   recursive division into pieces of bounded size.

The filed organisation follows from the mathematics and is kept. Sections cited as "filed §n" are
the target's.

- **Layer 1, minors with linear edge bounds.**
  - Filed §1: (c, k)-minor-sparse multigraphs and their partition form.
  - Filed §2: excluded complete minors.
  - Filed §3: genus at most g by rotation systems, with deletion and contraction of an edge of a
    combinatorial map.
- **Layer 2, balanced separators.**
  - Filed §4: the notions, and the passages between vertex separators, edge separators and
    separations.
  - Filed §5: the separator theorem of [AST].
  - Filed §6: edge separators at bounded degree, with the genus and planar forms and the
    isoperimetric bound.
- **Layer 3, merging and division.**
  - Filed §7: one merging round and its progress inequality.
  - Filed §8: the iteration of rounds and the partition theorem.
  - Filed §9: recursive division.

Layer 3 depends only on filed §1. It uses §§2–3 only for its examples. Layer 2 uses §3 only for
its genus corollaries. So the three layers may be built in parallel once §1 stands.

**Not in this roadmap** (as filed, confirmed):

- treewidth and tree decompositions, which enter only the route of filed §6(a);
- shallow minors and bounded expansion;
- algorithms and running times;
- separator bounds with a better dependence on h or g, including Gilbert–Hutchinson–Tarjan's
  O(√(gn)), which [AST] §1 names;
- the Lipton–Tarjan bound 2√2·n^(1/2), which is [AST] Theorem 1.1 and is cited there without proof;
- the comparison of rotation genus with the genus of drawings in surfaces (Heffter–Edmonds–Ringel),
  which is SurfaceTopology Layer 5's (an open pull request).

### Decisions for the design

- **D1. Design, not a merge, not a duplicate, not a Part II.**
  - Overlap with open targets:
    - Among the open targets, only NoPatchRuleByDiagonalizationPartII (#40722),
      NoPatchRuleByDiagonalizationPartIII (#40844) and, through Part III,
      NoPatchRuleByDiagonalizationPartIX (#40917) touch this material.
    - All three state the collection's four-port forms. They already cite this target by name as
      their supplier: Part II cites §§1 and 3 in its §5; Part III cites §§1, 7 and 8 in its §6.
    - They are consumers, and their specialisations to four ports with the Lean's constants
      belong to them.
    - LocalCertificationOfGraphProperties (#40836) states labelling schemes, not separators. It
      shares only a source folder.
  - Possible existing owners, none of which owns this material:
    - GraphConnectivityAndFlows owns separators between terminals. Its Scope and ownership leaves
      out general contractions, treewidth, drawings and planar embeddings.
    - PerfectAndChordalGraphs owns minimal a–b separators and leaves out treewidth.
    - LaplacianSpectraAndSpanningTrees §11.3 owns minors of simple graphs.
  - Part II: no existing roadmap continues in this direction, so this is not a Part II.
- **D2. Deletion and contraction of an edge of a combinatorial map are owned here, in filed §3.**
  - The filing writes them as an addition to PlanarMaps §1.2. Under the principle that existing
    roadmaps are built on and never re-planned, this roadmap states them once, for maps of any
    genus, and says that their natural home is PlanarMaps §1.2.
  - This fits PlanarMaps' own Scope and ownership, which leaves out "maps of positive genus beyond
    the definitions of Layer 1" and the planarity of graphs.
  - PlanarMaps §3.5 (reversible deletion of the root edge of a rooted planar disk) is compared,
    not re-planned. On a rooted planar disk, deleting the root edge here keeps the same surviving
    rotations as §3.5's `IsRootEdgeDeletion`.
  - The cycle-count step reuses Tau Ceti's transposition lemmas:
    - `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` (merging two cycles);
    - `TauCeti.orbitCount_mul_swap_of_sameCycle` (splitting one cycle);
    - both in `TauCeti/GroupTheory/Perm/SwapFactors.lean`.
  - NoPatchRuleByDiagonalizationPartII also files an addition to PlanarMaps §1.2 (maps with stubs).
    It comes later in the merge order, so it should cite this roadmap's deletion calculus rather
    than restate the transposition step.
- **D3. No new carrier for rotation systems.**
  - A rotation system of a finite loopless multigraph G is a permutation σ of the darts (edge, end)
    whose cycles are the dart sets of the non-isolated vertices.
  - (darts, σ, α) is then a PlanarMaps §1.1 `CombinatorialMap`. Its face permutation is
    `facePerm` = σα, and its underlying `multigraph` is identified with G minus its isolated
    vertices by GraphConnectivityAndFlows §1.1 isomorphisms.
  - Γ(σ) is the sum over components of PlanarMaps §1.2 `genus`. The bound χ ≤ 2c is Tau Ceti's
    `eulerChar_le_two_mul_card_monodromyOrbits`.
  - The notion should be named distinctly (for example "rotation genus at most g"). SurfaceTopology
    (#271, open, not on main and not in the merge order) defines `RotationSystem Γ` (its Layer 5)
    and `Graph.IsPlanar` (its Layer 10). Until it merges, filed §3(d) is a comparison with an
    unmerged roadmap and supplies nothing.
- **D4. Balanced separators use GraphConnectivityAndFlows' vocabulary.**
  - The vocabulary is Conventions 2, the components and `Graph.componentCount` of §1.1, Mathlib's
    `Graph.edgeCut` and edge deletion as in §1.2, and vertex deletion.
  - w-balanced vertex and edge separators, flaps and separations are new here. They are relative to
    a weight, not to terminals.
- **D5. Generality: state at the generality the proofs support.**
  - (a) **Filed §7, any partition.** Merging rounds and their claims (c)–(e) do not use
    connectivity.
    - State them for every partition of V(G). Use a labelled form p : V(G) → ι with possibly empty
      fibres (an empty fibre has load 0 and is fixed), which is how the consumers state it.
    - Assume connected parts only in (b), that P_f is connected, and (f), the progress inequality
      through §1(a).
    - Reason: NoPatchRuleByDiagonalizationPartIII §6(b) has to repeat the route of filed §7(c)
      because §7(c) is filed for connected partitions only.
    - The partition form of §1(a) should likewise accept labelled partitions.
  - (b) **Filed §9, weighted form.**
    - The general statement is weighted, as in [AST] Proposition 4.1. Suppose every G′ ∈ 𝒢 with s
      vertices and every weight has a balanced vertex separator of at most β√s + γ vertices. Then
      for every weight w and 0 < ε ≤ 1, some set X of at most (2 + √2)·β·√(n/ε) + 2γ/ε vertices
      leaves only components of weight at most ε·W.
    - The route is filed §9's laminar count, with Cauchy–Schwarz at each dyadic level:
      Σ√|D| ≤ √(N_j·n).
    - The size form is the uniform weight with ε = r/n. The same Cauchy–Schwarz step improves its
      constant from the filed 2 + 2√2 to 2 + √2. The filed bound stays true and can be a Check.
    - The edge form needs, in addition, w(v) ≤ ε·W at every vertex, and a step for a vertex heavier
      than half its piece. The design either states it with that hypothesis or keeps it
      unweighted.
  - (c) **Filed §5, multigraphs.** The theorem holds for multigraphs through G^s, since flaps and
    vertex separators do not see multiplicities. State it so.
  - (d) **Filed §8(b), real c.** Integer c ≥ 1 loses nothing: (c, k)-minor-sparse implies
    (⌈c⌉, k)-minor-sparse by §1(b). Record this as a remark rather than weakening the constants.
  - (e) **Filed §1, the Lean definition.** Take the partition form of §1(a) as the Lean definition.
    It quantifies over partitions of V(G), not over all types carrying a minor. The minor form is
    then a theorem, through LaplacianSpectraAndSpanningTrees §11.3.
- **D6. Statuses.**
  - Every headline is T1, except two:
    - Filed §6(a), [JLS] Theorem 1, is T2. Its route needs tree decompositions, treewidth of strong
      products ([JLS] Fact 5) and [JLS] Lemma 8, and no roadmap in the tree owns treewidth.
    - Filed §2(b), [AKS] Theorem 1, is T2.
  - Every other final target has a T1 route. The filed §6(b) bound Δ·h^(3/2)·n^(1/2) gives a
    complete edge-separator theorem independently of §6(a).
  - The design may make §2(b) T1: the [AKS] proof is self-contained, with Lemma 2 a short
    probabilistic count. Nothing downstream needs it.
- **D7. The collection's Lean is cited by declaration at a pinned commit.**
  - It is the openai/math repository, folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/`,
    at commit 25d68c0. The six files cited were last changed in commit 2c4c41b and are identical at
    25d68c0.
  - Cite it by declaration name, with file line numbers only as working references:
    `Map.Sparse` and `Cut` in SeparatorSpec.lean; `Step`, `sum_load`, `Step.load_le`,
    `Step.centers`, `Step.cross_le`, `Step.progress` and `iterates` in SeparatorProgress.lean;
    `Rule.step` in SeparatorDecision.lean; `SparseGenus` in DiskSpec.lean; `length_bound` and
    `SparseGenus.assemblyStep` in DiskRouting.lean; `Limited` in Disk.lean.
  - The filed line numbers are the files' own lines and were all confirmed.
  - The collection is machine-written and not refereed. No route here rests on it.
- **D8. Name.**
  - EdgeSeparatorsOfMinorSparseGraphs is kept. It is used by no roadmap, pull request or package,
    and the two consumer targets already cite it.
  - The roadmap also states vertex separators. The README's first paragraph should say so.

## Final targets

Conventions as filed. G is a finite multigraph: a Mathlib `Graph` with finite V(G) and E(G), loops
and parallel edges allowed. G^s is `Graph.toSimpleGraph`; n = |V(G)|; e(·) counts non-loop edges
with multiplicity; deg(v) counts non-loop edges at v. A weight is w : V(G) → [0, ∞) with W = w(V(G)).
An X-flap is the vertex set of a component of G − X.

1. **Minor-sparsity** (filed §1; written here; the collection's form is `Map.Sparse` with c = 100).
   For reals c, k ≥ 0, G is (c, k)-minor-sparse when every minor H of G^s satisfies
   e(H) ≤ c(|V(H)| + k). Minors are those of LaplacianSpectraAndSpanningTrees §11.3.
   - (a) This holds iff, for every partition of V(G) into parts inducing connected subgraphs of G^s
     and every set S of parts, at most c(|S| + k) pairs of distinct parts of S are joined by an
     edge.
   - (b) The property is closed under minors and under change of multiplicities, and is monotone in
     (c, k).
   - (c) A disjoint union of a (c, k)-minor-sparse and a (c, k′)-minor-sparse multigraph is
     (c, k + k′)-minor-sparse.
   - (d) Adding an apex vertex gives (c + 1, k).
   - (e) Every G is (c, e(G^s)/c)-minor-sparse for c > 0. Forests are (1, 0)-minor-sparse. K_n is
     (c, 0)-minor-sparse iff n − 1 ≤ 2c.
2. **Excluded complete minors** (filed §2(a); [Diestel6Ch7] Proposition 7.2.1, Mader's theorem; the
   route uses the minimality step of the proof of [AKS] Theorem 1). For an integer t ≥ 3:
   - every finite simple graph with at least one vertex and e(G) ≥ 2^(t−3)·|V(G)| has a K_t minor;
   - so every multigraph without an H minor, for any simple H on t vertices, is
     (2^(t−3), 0)-minor-sparse.

   Filed §2(b), the order t·√(ln t), is T2 from [AKS] Theorem 1 and Lemma 2, with the explicit
   consequence ⌈20t·√(ln t)⌉ for t ≥ t₀.
3. **Rotation genus** (filed §3; written here). Γ(σ) = (2c(G) − n + e(G) − F(σ))/2, where F(σ)
   counts the face cycles plus the isolated vertices. G has rotation genus at most g if some σ has
   Γ(σ) ≤ g. Then:
   - (a) e(G) ≤ 3n − 6 + 6Γ(σ) for connected simple G with n ≥ 3, and e(G) ≤ 3(n + 2g) for every
     simple G of rotation genus at most g.
   - (b) Minors of simple graphs of rotation genus at most g have rotation genus at most g.
   - (c) If G^s has rotation genus at most g, then G is (3, 2g)-minor-sparse and has no K_h minor
     whenever (h − 3)(h − 4) > 12g, in particular for h = 5 + ⌊√(12g)⌋.
   - Supporting statements of the map calculus (D2): deleting an edge whose darts lie at two
     different vertices changes the face count by +1 if its darts share a face and by −1 otherwise,
     corrected for ends of degree 1; contracting such an edge keeps the face count, corrected
     likewise.
4. **Passages** (filed §4; written here; [AST] §1 after Theorem 1.2 for (c); [JLS] introduction for
   (d) and proof of Corollary 4 for (e)).
   - (a) A w-balanced vertex separator X with w(x) ≤ W/2 on X gives a w-balanced edge separator of
     at most Σ_(x∈X) deg(x) edges.
   - (b) Any set that meets an end of every non-loop edge of a w-balanced edge separator is a
     w-balanced vertex separator.
   - (c) If every X-flap weighs at most 2W/3, there is a separation (A, B) with A ∩ B = X and
     w(A ∖ B), w(B ∖ A) ≤ 2W/3.
   - (d) The star K_(1,n−1): its centre alone is a balanced vertex separator, but every balanced
     edge separator has at least ⌈n/2⌉ edges.
   - (e) For simple G with n ≥ 2 and a balanced edge separator F, h(G) ≤ 3|F|/n, where h(G) is
     ExpanderGraphs §1.1's isoperimetric constant.
5. **The separator theorem** (filed §5; [AST] Lemma 2.1, Theorem 1.5 with its proof in §3,
   Proposition 1.3, Theorem 1.2; T1).
   - (a) Lemma 2.1: for subsets A_1, …, A_k and r ≥ 1, either a tree with at most r vertices meets
     every A_i, or some set Z of at most (k − 1)n/r vertices has no Z-flap meeting all of them.
   - (b) A haven of order h^(3/2)n^(1/2) forces a K_h minor.
   - (c) If G has no K_h minor (h ≥ 1), then for every weight w some w-balanced vertex separator has
     at most h^(3/2)n^(1/2) vertices.
   - (d) The same G has a separation of that order with both sides weighing at most 2W/3.
   - (c) and (d) also hold for an excluded H on h vertices and for multigraphs (D5(c)).
6. **Edge separators** (filed §6).
   - (a) [JLS] Theorem 1, T2. Let t ≥ 3 and let G be simple without a K_t minor, with m edges and
     maximum degree Δ, and let w : V → [0, 1/2] with W = 1. Then some F with
     |F| ≤ (t − 1)·⌊√((t − 3)mΔ) + Δ⌋ leaves components of weight at most 1/2.
   - (b) T1: for G simple without a K_h minor, with degrees at most Δ and w(v) ≤ W/2, some
     w-balanced edge separator has at most Δ·h^(3/2)·n^(1/2) edges.
   - (c) For rotation genus at most g, with h = 5 + ⌊√(12g)⌋: a vertex separator of at most
     h^(3/2)n^(1/2) vertices, and an edge separator of at most
     min(Δh^(3/2)n^(1/2), (h − 1)⌊√((h − 3)·3(n + 2g)·Δ) + Δ⌋) edges. For planar graphs these are
     5^(3/2)n^(1/2) and 4⌊√(6nΔ) + Δ⌋.
   - (d) h(G) ≤ 3(t − 1)⌊√((t − 3)e(G)Δ) + Δ⌋/n, the form of [JLS] Corollary 4.
7. **One merging round** (filed §7; written here; the collection's form is `Step` and
   `Step.progress` in SeparatorProgress.lean, with C = 1024).
   - Setting: the load of a part is ℓ(A) = Q·deg(A) + |A|. A round is an idempotent f on the parts
     satisfying (H) and (L) of filed §7.
   - Claims:
     - (a) A round exists.
     - (b) P_f is connected when P is.
     - (c) A merged part's load is at most (C + 1) times the load of its centre.
     - (d) e(P_f) + Σ_(f(A)≠A) e(A, f(A)) ≤ e(P).
     - (e) Σ_A ℓ(A) = 2Q·e(P) + n.
   - (f) Progress: if G is (c, k)-minor-sparse and every load is at most M, then with x = Q·e(P)
     and y = Q·e(P_f):
     - C²y ≤ (C² − C + 2c)x + c(n + Mk);
     - C·x_c ≤ c(2x + n + Mk), where x_c is Q times the number of edges between distinct centres.
   - Generality as in D5(a).
8. **The partition theorem** (filed §8; written here; the collection's form is `iterates` with the
   structure `Cut`).
   - (a) Iteration: let C > 2c, λ = 1 − (C − 2c)/C² and K = (C + 1)^R(QΔ + 1). After R rounds
     from the singletons, every part has at most K vertices, and
     e(P_R) ≤ λ^R e(G) + c(n + Kk)/(Q(C − 2c)) for every k for which G is (c, k)-minor-sparse.
   - (b) Theorem: let c, a ≥ 1 and Δ ≥ 0 be integers, b the least integer with 2^b ≥ aΔ, R = 8cb
     and K = (4c + 1)^R(aΔ + 1). Every multigraph with degrees at most Δ has a connected partition
     into parts of at most K vertices with a·e(P) ≤ n + K·k for every real k ≥ 0 for which it is
     (c, k)-minor-sparse. The partition does not depend on k.
   - (c) Examples: K_t-minor-free multigraphs, rotation genus g, and planar multigraphs (εn edges
     split them into pieces of at most K(3, Δ, ⌈1/ε⌉) vertices).
9. **Recursive division** (filed §9; written here; compare [AST] Proposition 4.1). Take a class
   closed under induced subgraphs whose connected members on s > r vertices have β√s + γ edge (or
   vertex) separators into pieces of at most s/2 vertices. Then every member has a set of at most
   (2 + 2√2)βn/√r + 2γn/r edges (or vertices) leaving components of at most r vertices. The
   design should state the weighted form and the constant 2 + √2 of D5(b).

**Acceptance test.** `Suggested.lean` states targets 1(a), 2, 3(c), 5(c), 6(b), 8(b) and 9 with
`sorry`, against the pinned Mathlib and Tau Ceti. Neither LaplacianSpectraAndSpanningTrees §11.3's
`MinorModel` nor PlanarMaps' `CombinatorialMap` is in Tau Ceti at the pin, so:

- minor-sparsity is defined in its partition form (D5(e));
- the minor form in 1(a) uses a local branch-set structure with the fields of §11.3's
  `MinorModel`;
- rotation genus is defined on `Equiv.Perm` of the darts, with faces counted by Tau Ceti's
  `orbitCount`, or through `TauCeti.PermutationTriple`, which carries `eulerChar` and `genus`.

## Suppliers

All are on main, hence earlier than this roadmap in any merge order.

- **LaplacianSpectraAndSpanningTrees §11.3:** `MinorModel`, `IsMinor`, transitivity, minors by
  steps, and K₃ as a minor iff there is a cycle (filed §§1–3 and 5).
- **GraphConnectivityAndFlows:**
  - Conventions 2: multigraphs as Mathlib `Graph`, and `Graph.toSimpleGraph`.
  - §1.1: components, `Graph.componentCount`, multigraph isomorphisms.
  - §1.2: `Graph.edgeCut`, deletion of edges, separators between terminals, which are compared
    and not restated.
- **PlanarMaps:**
  - §1.1: `CombinatorialMap`, `facePerm`, `multigraph`, face degrees summing to |D|.
  - §1.2: `eulerChar`, `genus`, χ ≤ 2c.
  - §3.5: compared in D2.
- **ExpanderGraphs §1.1:** `isoperimetricConstant`, implemented in Tau Ceti as
  `SimpleGraph.isoperimetricConstant` (filed §§4(e) and 6(d)).
- **Tau Ceti:**
  - BelyiMaps 0.5–0.6 through PlanarMaps: `TauCeti.PermutationTriple.eulerChar`,
    `eulerChar_le_two_mul_card_monodromyOrbits` and `IsConnected.two_sub_two_mul_genus`.
  - `TauCeti.orbitCount_mul_swap_add_one_of_not_sameCycle` and
    `TauCeti.orbitCount_mul_swap_of_sameCycle`.
- **Mathlib (all confirmed at the pin):**
  - `Graph`, `Graph.toSimpleGraph`, `Graph.edgeCut`;
  - `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card`, `SimpleGraph.exists_isCycle_of_card_le`,
    `SimpleGraph.Connected.exists_isTree_le`, `SimpleGraph.lineGraph`;
  - `Real.one_sub_le_exp_neg`, `Real.exp_neg_one_lt_half`.
- **Compared only, not suppliers:**
  - SurfaceTopology Layers 5 and 10 (open pull request #271, not in the merge order);
  - IncidenceGeometryAndTheCrossingLemma 1.1, the planar edge bound for straight-line drawings
    (open pull request #3375);
  - PerfectAndChordalGraphs, minimal separators.

## Consumers

- **NoPatchRuleByDiagonalizationPartII** (open target #40722) uses targets 1 and 3: its class (SR)
  and the Comparison of its §5 read the collection's k-sparsity as (100, k)-minor-sparsity, and use
  rotation genus for maps of total genus Γ.
- **NoPatchRuleByDiagonalizationPartIII** (open target #40844) uses targets 1, 7 and 8: its §6 takes
  the merging round, the progress inequality and the iteration with the Lean's constants (C = 1024,
  c = 100, Δ = 4), and its §10 builds the certified separator on them.
- **Through Part III:** NoPatchRuleByDiagonalizationPartIX (the mesoscopic separator) and
  NoPatchRuleByDiagonalization Part I §10(a), the class (CS).
- **Merge order.** This roadmap must precede these targets when they enter the merge order. It has
  no supplier off main.

## Sources

All were read in legal copies and recorded in `packages/EdgeSeparatorsOfMinorSparseGraphs/sources.toml`.
No text is missing, so there are no requests in `needs-references.toml`.

- **[AST]** N. Alon, P. Seymour, R. Thomas, "A Separator Theorem for Graphs with an Excluded Minor
  and its Applications".
  - Copy read: on the first author's page (author-page). It prints no venue, and its numbering is
    the one cited.
  - Locators: Theorem 1.1 (named only); Theorem 1.2; Proposition 1.3; Theorem 1.5 with its proof in
    §3; Lemma 2.1; Proposition 4.1.
  - The journal version, "A separator theorem for nonplanar graphs", J. Amer. Math. Soc. 3 (1990),
    DOI 10.1090/S0894-0347-1990-1065053-0, could not be read through the sources service (the
    publisher refused it). It is not needed, and its numbering was not compared.
- **[JLS]** G. Joret, W. Lochet, M. T. Seweryn, "Edge Separators for Graphs Excluding a Minor",
  Electron. J. Combin. 30(4) (2023), #P4.12, DOI 10.37236/11744.
  - Copy read: the published article deposited in HAL (CC BY-ND 4.0).
  - Locators, by printed page: the star example (p. 1); Theorem 1 (p. 2, for t ≥ 3); Theorems 2–3
    (p. 2); Corollary 4 and its proof (p. 3); Fact 5 (p. 4); Lemmas 6–8 (p. 5); the proofs (pp. 5–8).
- **[AKS]** N. Alon, M. Krivelevich, B. Sudakov, "Complete minors and average degree – a short
  proof", arXiv:2202.08530v2. Cite the arXiv version read: Theorem 1, its proof (the minimality
  step), and Lemma 2.
- **[Diestel6Ch7]** R. Diestel, *Graph Theory*, sixth edition (2025), Chapter 7, the free preview on
  the author's page. Proposition 7.2.1 is Mader's theorem in its average-degree form, the classical
  statement of filed §2(a).
- **[OAI26lib]** The openai/math repository, folder
  `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/`, at commit 25d68c0. It is machine-written
  and not refereed, was consulted as text, and nothing was built. It is the formal source of the
  forms compared in filed §§1, 3, 7 and 8 (D7).

## Risks

- **Treewidth has no home.** [JLS] Theorem 1 (target 6(a)) needs tree decompositions, the treewidth
  of a strong product and [JLS] Lemma 8. Either the design keeps 6(a) at T2, as filed, or a separate
  target for tree decompositions and treewidth is filed first. Absorbing treewidth here would widen
  the scope. No other target depends on 6(a) alone: the T1 bound 6(b) covers edge separators.
- **The haven argument.** The route of target 5(b) follows the extremal choice in [AST]'s proof of
  Theorem 1.5. It is complete but long, and it is the hardest formalisation step of Layer 2.
- **The map calculus of filed §3.** The first-return maps, the bridge case and ends that become
  isolated make for a fiddly case analysis. Tau Ceti's transposition lemmas cover the cycle counts.
  The filing's computer check (9,986 random maps) and this triage's recomputation of the genus
  distributions (K₄: 2 of 16 rotation systems planar; K₅: 462 of 7,776 of genus 1; K₃,₃: 40 of 64 of
  genus 1) agree with the statements.
- **Two rotation-system carriers.** If SurfaceTopology merges with its own `RotationSystem`, a
  comparison section has to identify the two. D3 keeps this roadmap on PlanarMaps' carrier so that
  only one comparison is needed.
- **Acceptance test against the pin.** Minors and combinatorial maps exist only as roadmap
  definitions, not in Tau Ceti at the pin. `Suggested.lean` must carry minimal local definitions, as
  set out above.
- **Constants.** K in target 8(b) is astronomically large: 13^144·41 for c = 3, Δ = 4, a = 10. The
  theorem's value is the bound linear in k and a partition built round by round. Target 9 gives
  polynomial bounds for a fixed excluded minor. A Check should say this, so that readers do not
  mistake 8(b) for the efficient bound.
- **The formal source.** The collection is machine-written. Every route here is written out (T1) or
  taken from a refereed source (T2), so nothing depends on it.
