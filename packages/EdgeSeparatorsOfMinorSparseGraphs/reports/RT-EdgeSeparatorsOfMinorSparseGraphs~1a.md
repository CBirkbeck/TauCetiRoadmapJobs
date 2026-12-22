<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41973#issuecomment-7930963485 -->
Red team round 1 pass a (claude) of dca424a

Verdict: needs_changes

**Source independence:** 13 passages compared with 4 sources, none shared beyond what the mathematics forces (the closest are the definitions of a separation and of a haven, AST lines 47–50 and 141–144, each a one-sentence definition in symbols); largest share JLS, 22 of 55 source citations; contents compared with JLS (its §§1–3 against Layers 4, 6 and 7): independent.

**Research link:** Alon–Seymour–Thomas (1990) prove the separator theorem of Layer 5; Joret–Lochet–Seweryn (2023) the edge separator theorem and line-graph product structure of Layers 6–7; Alon–Krivelevich–Sudakov (2022) the density bound of 2.2. Layers 1 and 8–9 generalise the sparsity predicate and merging rounds of the OpenAI formal library. Rests on the opened sources and the README.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets published mathematics for minor-sparsity and the partition theorem (OpenAI collection). Field: graph theory. Refereed: AST, J. Amer. Math. Soc. 3 (1990), read in JLS's references; JLS, Electron. J. Combin. 30(4) (2023), read on the article; AKS, an arXiv preprint of the refereed Kostochka–Thomason bound. No cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Lemma 2 of [AKS], as restated in 2.2, is false for the graph with no vertex

   An implementer who formalises the first Prove item of 2.2 (line 229) as written gets a false statement. The hypothesis "minimum degree at least N/6" is a condition on every vertex, as "degrees at most Δ" is in the Conventions, so it holds vacuously when H has no vertex. Take such an H, any N ≥ N₀, s = 1 and A₁ = ∅ (it has 0 ≤ N·e^(−√(ln N)/3) vertices, and 1 ≤ N/√(ln N)). Then B ⊆ ∅, so B cannot meet the complement of A₁, and the second conclusion fails. With s = 0 the statement holds for the empty graph (B = ∅), so the defect is exactly the case s ≥ 1.

   The source excludes this case without saying so: its proof uses |V| > δ(H) ≥ n/6 (AKS line 63), which needs a vertex. Under Mathlib's `SimpleGraph.minDegree`, which is 0 on an empty vertex type, the hypothesis would fail instead; the README does not say which reading is meant, and the roadmap is otherwise explicit about n ≥ 1 (the two other items of 2.2, and the Check "The strict form needs n ≥ 1").

   Smallest repair: in line 229, "Let H be a graph with at least one vertex and at most N vertices, with minimum degree at least N/6". On the refuting instance the hypothesis now fails. The use in the route of Theorem 1 is unaffected: there H_i is connected with δ(H_i) > d/3, so it has a vertex. A negative-control Check would fit beside the existing one: "the graph with no vertex, s = 1, A₁ = ∅: no B exists".

**Summary.** One finding (P2), three small corrections and two format notes. The finding is a missing nonemptiness hypothesis in the restated Lemma 2 of [AKS] (2.2). Every Lean statement was read against its README statement and tested on degenerate instances; none is false as typed, none is padding, and every headline of the Summary is stated. The supplier addition PlanarMaps §1.8 was re-derived case by case and holds.

## C01 — The route of 3.3 announces four steps and treats three

Line 362 says "it suffices to treat four steps", and the list has three: deleting an isolated vertex, deleting an edge, contracting an edge. These are exactly the three steps of LaplacianSpectraAndSpanningTrees §11.3 (minors in steps), so nothing is missing from the mathematics; a reader looks for a fourth case that is not there. Write "three steps".

## C02 — 7.3 states Lemma 8 with a covey, which is defined in 5.2, and its Needs line does not list 5.2

The statement of 7.3(a) (line 752) takes "a covey U₁, …, U_h in G − C", and the route uses "the covey gives h ≤ t − 1". Coveys are defined in 5.2; the Needs line of 7.3 (line 772) lists 1.2, 6.1, 6.3 and 7.2. Listing 5.2 creates no cycle (5.2 needs 1.2 and 5.1 only). Either add 5.2 for the definition, or phrase the hypothesis through 1.2 ("a connected family with complete quotient"), which the Needs line already covers.

## C03 — `Function.Involutive.toPerm` is listed under a file that does not contain it

In the Mathlib contracts (line 1148), `Equiv.Perm.SameCycle` and `Function.Involutive.toPerm` are both listed under `Mathlib/GroupTheory/Perm/Cycle/Basic.lean`. At the pin, `SameCycle` is there, and `Function.Involutive.toPerm` is in `Mathlib/Logic/Equiv/Basic.lean`. Name the second file for the second declaration.

## N01 — The Needs lines of 3.1 and 3.3 cite the added section as "PlanarMaps Layer 1 (…the section this roadmap adds…)"

Lines 310 and 373. Everywhere else (the layer guide, the routes, Dependencies, Scope, the contracts) the section is `PlanarMaps §1.8`. When the roadmap is ported and PlanarMaps has the section, these two lines would read `PlanarMaps §1.8` like the rest; the parenthesis then goes.

## N02 — "the collection" and "port maps" are used before they are explained

"Port maps" first appears in the Conventions (line 62) and is explained only in Scope (line 1133, "multigraphs of degree at most 4"); "the collection" first appears in the Locator of 1.1 (line 96) and is never introduced (the Conventions call the same thing "the formal library"). One clause at the first use of each would do.

## Verified sound

Counts: 22 Lean declarations read (11 definitions, 11 theorems), all compared with the elaborated signatures; 33 README sections read (1.1–10.3) and the added unit PlanarMaps §1.8 with its 8 Lean declarations; 31 source locators verified against the texts ([JLS] 17, [AST] 9, [AKS] 5); 97 Checks read (91 in the README, 6 in the added unit), 92 of them recomputed or re-derived by hand and 5 computer runs not repeated (listed under Not verifiable); 17 supplier citations opened on main; 46 pinned declarations located.

- **Mechanical checks.** Dependency check: `depcheck: 70 roadmaps, 253 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against ac8473df00a2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **What the pull request changes.** Only `packages/EdgeSeparatorsOfMinorSparseGraphs/` (README, Suggested.lean, additions, filed text, metadata, one line of the manifest) and two reports. No machine path, pull-request number, `lemma`, `set_option`, hidden character or HTML comment in the README, the Lean file or the addition.
- **Headlines and padding.** Headlines of the Summary: Mader's bound and its consequence (2.1), rotation genus (3.4), the separator theorem (5.3(a)), the two edge-separator theorems (7.1, 7.4), the partition theorem (9.2), division for vertices and edges (10.2(a), (b)). All are stated in `Suggested.lean`, with 2.2 and 10.2(c) besides. None follows by one tactic or one library lemma, none restates a definition, and each definition is used by a stated theorem. No near-match in the pinned Mathlib or Tau Ceti (no graph minors, treewidth or tree decompositions at the pins; only matroid minors).
- **Ownership.** Minor-sparsity, balanced separators, havens, coveys, treewidth, tree decompositions and Mader-type bounds occur in no roadmap on main and in no open roadmap pull request, except as exclusions (GraphConnectivityAndFlows, PerfectAndChordalGraphs). The one overlap is listed for the human reviewers. No other board package adds to PlanarMaps.
- **Never-cite list.** None of its names occurs in the README or the Lean file.

### Suggested.lean declarations

No `variable` block: every binder is in the signature. "README" is the section whose statement was compared.

| declaration | README | context and instances tried | values | result |
|---|---|---|---|---|
| `HasMinor` | 1.2, Conventions | W = `Fin 0`; branch set empty | empty family is a model; `SimpleGraph.Connected` needs a vertex, so empty branch sets are refused | the relation of LaplacianSpectraAndSpanningTrees §11.3 |
| `IsConnectedFamily` | 1.1 | A ⊄ V(G) | `Graph.induce` has vertex set A at the pin, so `A ⊆ V(G)` is needed and present | agrees |
| `quotientGraph` | 1.1 | 5 parallel edges and a loop | one quotient edge; `fromRel` drops A = B | agrees |
| `IsMinorSparse` | 1.1 | S = ∅; K₅ + 100 isolated vertices | 0 ≤ c·k; 10 > 5 on the five singletons | agrees |
| `hasMinor_completeGraph_of_two_pow_mul_card_le` | 2.1 | t = 3 tree and cycle; K₅ at t = 5 | n − 1 < n, no K₃; n ≥ n, K₃; 10 < 20, hypothesis fails | true; `t - 3` guarded by `ht` |
| `isMinorSparse_of_not_hasMinor` | 2.1 | S = ∅; infinite G | 0 ≤ 0; families are finite | true |
| `exists_hasMinor_completeGraph_of_density` | 2.2 | s = 0; source says "at least d/(10√ln d) vertices" | K₀ always a minor; K_s ⊆ K_m for s ≤ m | true as the source's Theorem 1 |
| `dartReversal`, `IsRotationSystem` | 3.1 | K_(1,3), σ = id | start kept, but three darts at the centre in three cycles: refused | agrees |
| `twiceRotationGenus` | 3.1 | K₄ planar; K₂; edgeless n; two isolated vertices | 2−4+6−4 = 0; 2−2+1−1 = 0; 2n−n+0−n = 0; 4−2+0−2 = 0 | agrees |
| `HasRotationGenusLE` | 3.1 | K₅, g = 0 | least 2Γ is 2 | agrees |
| `isMinorSparse_of_hasRotationGenusLE` | 3.4 | h = 3, 4 (ℕ subtraction); g = 0…3 | (h−3)(h−4) = 0, 0, so no claim; h = 5, 8, 9, 11 with 2 > 0, 20 > 12, 30 > 24, 56 > 36 | true; `hV` present |
| `totalWeight`, `FlapsWeighAtMost`, `ComponentsWeighAtMost` | 4.1 | edge uv, w = (1, 0) | {u}: flap weight 0; {v}: flap weight 1 > 1/2; no edge set works | agrees |
| `exists_balanced_vertex_separator` | 5.3(a) | h = 1; h = 2; Kₙ, h = n + 1 | V(G) = ∅, X = ∅; X = ∅ or one vertex, 1 ≤ 2.83√n; ⌈n/2⌉ ≤ (n+1)^1.5·√n | true |
| `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` | 7.1 | 5 parallel edges, h = 3; edge with w = (1, 0) | need 5 ≤ 36.74; `hw'` fails, as it must | true; `hE` keeps `ncard` honest |
| `exists_balanced_edge_separator` | 7.4 | m = 0; W = 0; K_(1,100), t = 3 | F = ∅; F = ∅; need 51 ≤ 200 | true; formula as [JLS] Theorem 1 |
| `exists_connected_partition` | 9.2 | Δ = 0; aΔ = 1; c = 3, Δ = 4, a = 10 | b = R = 0, K = 1; b = 0, K = 2, e(G) ≤ n/2; b = 6, R = 144, K = 13^144·41 | true |
| `division_weighted_vertex` | 10.2(a) | ε > 1; W = 0 | X = ∅ in both | true |
| `division_weighted_edge` | 10.2(b) | one heavy vertex; E(G) infinite | `hwε` fails; F = E(G) has `ncard` 0 and leaves single vertices, so the conclusion still holds | true |
| `division_size_edge` | 10.2(c) | r < 1 with a vertex; r ≥ n | hypothesis fails on the one-vertex member (1 > 1/2), vacuous; F = ∅ | true |

### Adversarial pass on the README

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 1.1 labelled form, both directions | K₄ with 6 labels | T⁺: 6 > 4; T: 6 ≤ 6 for that T, 6 > 4 for T⁺ | equivalent for c ≥ 0 | none |
| 1.2 minor form | 5-cycle; K₄ | K₃ minor, 3 ≤ 3; no family of 5 members | holds | none |
| 1.3 deleting a vertex | wheel on 6 vertices | c + k + 1 = 2 ≥ 0; 10 ≤ 12, 10 > 6 | holds | none |
| 1.3 unions | two K₄ | 12 > 8 + 2, 12 ≤ 8 + 4 | k adds | none |
| 1.4 Kₙ | n = 5, 6, c = 2 | 4 ≤ 4; 15 > 12 | iff holds | none |
| 2.1 induction step | d = 2^(t−2) | e − 1 − τ < d(n − 1) ≤ e − d, so τ ≥ d; neighbourhood has ≥ 2^(t−3)·|N| edges | route closes | none |
| 2.2 Lemma 2 | V(H) = ∅, s = 1, A₁ = ∅ | hypothesis vacuous; no B meets the complement | fails | R01 |
| 2.2 consequence | t = 3, 10 | d = 63 ≤ 81, ratio 3.095; d = 304 against 128 | holds | none |
| 3.1 2Γ = 2γ(M_σ) | c₁ isolated vertices | 2(c − c₁) − (n − c₁) + e − (F − c₁) = 2c − n + e − F | identity holds | none |
| 3.1 adding a parallel edge | d′ after d, d″ before αd | φ(d′) = αd, φ(αd) = d′; old face passes through d″ | F and e rise by 1 | none |
| 3.2 all graphs | c₁ isolated, c₂ single edges | e ≤ 3n − 6c + 6Γ + c₂ + 3c₁, and c₂ + 3c₁ ≤ 6c | holds | none |
| 3.2 short faces | degree 2 and 3 in a simple graph | degree 2 forces both ends of degree 1; degree 3 with c = a forces a loop | holds | none |
| 3.4 arithmetic | h(h−1)/2 ≤ 3h − 6 + 6g | equivalent to (h−3)(h−4) ≤ 12g; K₇ at g = 1: 12 = 12 | holds | none |
| 4.2(c) | flaps all below W/3; one flap ≥ W/3 | sides < 2W/3 and ≤ 2W/3; sides ≤ 2W/3 | holds | none |
| 4.3 isoperimetric | K₂; path on 3; K₄ | 1 ≤ 1.5; 1 ≤ 2; 2 ≤ 3 | holds; library's constant uses 2|S| ≤ n | none |
| 5.1 | k ≥ 2, r < 1; layers 1…⌈r⌉ | Z = V(G), n ≤ (k−1)n/r; some layer ≤ (k−1)n/⌈r⌉ | holds | none |
| 5.2 orders | k ≤ h − 1 | (k−1)n/√(hn) ≤ √(hn); |X ∪ Z| ≤ h√(hn) | fits the haven's order | none |
| 6.3 strong products | p < 0; 0 ≤ p < 1 | no part, G empty, ⌊p⌋ = 0 on both sides | iff holds | none |
| 7.2 | isolated vertex in every A_i; E₁ = ∅ | U = {v}; second alternative, then single-vertex component | holds without the source's hypothesis | none |
| 7.3 part size | h ≤ t − 2 | Δ(√((h−1)m/Δ) + 1) = √((h−1)Δm) + Δ ≤ p | holds | none |
| 7.4 route | u(x) = v; isolated x | x isolated in G − F; any node serves | holds | none |
| 7.5 | K₄: (c), (e) | 4⌊√72 + 3⌋ = 44; 27 and 27 against i = 2 | holds | none |
| 8.1–8.3 | path a–b–c, Q = 1 | loads 2, 3, 2; C = 4 merges, C = 2 does not; (d) 0 + 2 = 2 | holds | none |
| 8.3 against the library | C = 1024, c = 100 | 8192·824/2^20 = 6.44 ≥ 2; 8192·100/2^20 = 0.78 ≤ 1 | gives `Step.progress` (OAI26lib line 329) | none |
| 9.1 against the library | a = 1, Q = 2, b = 3 | λ^4096 = 0.03995; 0.12234 and 0.12136 | gives the bound of `iterates` (OAI26lib lines 393–398) | none |
| 9.2 | C = 4c, Q = a | λ = 1 − 1/(8c); (1 − 1/1600)^1600 = 0.367764 < 1/2; a·e(P) ≤ n/2 + (n + Kk)/2 | holds | none |
| 10.1 | dyadic blocks | 2^J − 1 ≤ 2^(J+1); Σ√|D| < (1 + √2)·2^J | holds | none |
| 10.2(b) reweighting | v heavier than w(D)/2 | w′(v) = w′(D)/2; other components < w(D)/2 | admissible | none |
| 10.3 | Δ = 4, h = 5 | 152.69 and 215.93 | holds | none |
| PlanarMaps §1.8, deletion faces | φ(x) = d; fixed points of τφ | first return of τφ gives σ′α′; fixed points number δ; no 2-cycle unless a loop | F ± 1 − δ | none |
| PlanarMaps §1.8, contraction | both ends of degree 1; one end | 2-cycle (d αd) of φ lost, V − 2; V − 1, F kept | as stated | none |
| PlanarMaps §1.8, total genus | δ = 2, 1, 0 | χ − 2 with c − 1; χ with c; χ + 2 with c or c + 1 | γ′ ≤ γ ≤ γ′ + 1 | none |
| PlanarMaps §1.8, `two_mul_totalGenus` | empty map | not connected at the pin (`IsConnected` asks n ≠ 0), so no clash between total genus 0 and `genus` 1 | true | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | yes, main | yes | components, `Graph.Connected`, `Graph.Iso` |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | `MinorModel`, `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans` |
| 1.3 | GraphConnectivityAndFlows §1.1 | yes, main | yes | `Graph.Compatible.union` |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | K₃ is a minor iff there is a cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | as 1.2 and 1.4 |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | transitivity |
| 3.1 | PlanarMaps §§1.1 and 1.2 | yes, main | yes | `CombinatorialMap`, `facePerm` = σα, `multigraph`, `eulerChar`, `genus`, χ ≤ 2c |
| 3.1 | PlanarMaps Layer 1 (the added §1.8) | added by this package | yes | total genus; deleting a parallel edge does not raise it |
| 3.1 | GraphConnectivityAndFlows §1.1 | yes, main | yes | `Graph.componentCount`, isolated vertices counted |
| 3.2 | PlanarMaps §1.1 | yes, main | yes | face degrees sum to the number of darts |
| 3.3 | PlanarMaps Layer 1 (the added §1.8) | added by this package | yes | deletion and contraction with their total genus |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | minors in steps, for finite vertex types; three steps (C01) |
| 4.1 | GraphConnectivityAndFlows §§1.1 and 1.2 | yes, main | yes | components; edge cuts under deletion of edges |
| 4.3 | ExpanderGraphs §1.1 | yes, main | yes | the constant, over nonempty S with 2|S| ≤ n |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | subgraphs are minors |
| 6.3 | LovaszThetaFunction §3.1 | yes, main | yes | `strongProd`; K₂ ⊠ K₂ = K₄ is a Check there |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes | as 5.3 |
| PlanarMaps §1.8 | PlanarMaps 1.1, 1.2 | yes, main | yes | cells, `eulerChar`, `IsConnected.eulerChar_le_two` |

The addition: `### 1.8` follows `### 1.7`, the last unit of PlanarMaps Layer 1, in its form; PlanarMaps mentions no 1.8; it carries no source line, no record line and no gap, and its statement follows from the route written in it. Its five Tau Ceti lemmas exist at the pin in `TauCeti/GroupTheory/Perm/SwapFactors.lean` and `TauCeti/Combinatorics/PermutationTriple/EulerCharacteristic.lean`. Its eight Lean names occur nowhere in PlanarMaps' Lean file.

### Sources

Verified at their locators: [JLS] Theorems 1–3 (p. 2), the strong product (p. 2), Corollary 4 and its proof (p. 3), K_t-models, tree-decompositions, Fact 5 and graph-partitions (pp. 3–4), Lemma 7 with its proof (p. 5), Lemma 8 with its proof (pp. 5–7), the proofs of Theorems 1–3 (pp. 7–8), the star (p. 1), all by the printed page numbers; [AST] §1 (separations, flaps, havens, the remark on Gilbert, Hutchinson and Tarjan), Theorems 1.1, 1.2, 1.4, 1.5, Proposition 1.3, Lemma 2.1 with its proof, the proof of Theorem 1.5, Proposition 4.1; [AKS] Theorem 1 (p. 1), Lemma 2 (pp. 1–2), the proof of Theorem 1 (pp. 2–3). The README's remark that Lemma 7 of [JLS] does not use its hypothesis on isolated vertices is correct (JLS lines 222–232). OAI26lib `SeparatorProgress.lean`: `Step`, `Step.led`, `sum_load`, `Step.load_le`, `Step.centers`, `Step.cross_le`, `Step.progress`, `decay`, `iterates` are as the README describes them.

Source independence: 13 passages compared with 4 sources, none shared beyond what the mathematics forces (the closest are the definitions of a separation and of a haven, AST lines 47–50 and 141–144, each a one-sentence definition in symbols); largest share JLS, 22 of 55 source citations; contents compared with JLS (its §§1–3 against Layers 4, 6 and 7): independent.

Research link: Alon–Seymour–Thomas (1990) prove the separator theorem of Layer 5; Joret–Lochet–Seweryn (2023) the edge separator theorem and line-graph product structure of Layers 6–7; Alon–Krivelevich–Sudakov (2022) the density bound of 2.2. Layers 1 and 8–9 generalise the sparsity predicate and merging rounds of the OpenAI formal library. Rests on the opened sources and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets published mathematics for minor-sparsity and the partition theorem (OpenAI collection). Field: graph theory. Refereed: AST, J. Amer. Math. Soc. 3 (1990), read in JLS's references; JLS, Electron. J. Combin. 30(4) (2023), read on the article; AKS, an arXiv preprint of the refereed Kostochka–Thomason bound. No cited author is the pull request's author.

### Filed text

Compared section by section: board issue 40679, Scope, Neighbours, Conventions and §§1–9, with "Why it matters" and "Known sources". §1 is in 1.1–1.4 (the filed definition by minors is the equivalence 1.2); §2 in 2.1–2.2; §3 in 3.1–3.4 and its addition in PlanarMaps §1.8, with (i) and (ii) as filed; §4 in 4.1–4.3; §5 in 5.1–5.3; §6 in 7.1–7.5; §7 in 8.1–8.3; §8 in 9.1–9.3 (the filed n + K·k follows from the stated n + K·k/2, and 9.3 keeps n + 2g·K); §9 in 10.2(d) and 10.3. The two outline statuses (§2(b), §6(a)) are carried in the Conventions bullet on routes; every other route is complete, as filed. The comparison of §3(d) with another roadmap's planarity is carried as mathematics without that roadmap's name: the repair report of the package's second round settles this as not actionable (its F02), the reason given there still holds, and it is not raised again. Beyond the filed text: Layer 6 (the filed Scope keeps treewidth out; the route of 7.3–7.4 needs it and no roadmap owns it), the strong-product form of 6.3, 10.1, the forms 10.2(a)–(c), [Diestel6Ch7], and the Lean file.

Filed text: 9 sections compared; departures: none.

## Not verifiable

- [Diestel6Ch7] Proposition 7.2.1 and its pages 185–186 (2.1): the text is waived and was not opened. The statement cited is the classical one, and 2.1 carries its own complete route.
- OAI26lib `SeparatorSpec.lean` (`Map.Sparse`, `Cut`), `SeparatorDecision.lean` (`Rule.step`) and `DiskSpec.lean` (`SparseGenus`): only `SeparatorProgress.lean` was available to me. What the README says of `Cut` agrees with how `iterates` uses it (OAI26lib lines 393–435).
- The journal version of [AST] was not read; the numbering cited is that of the copy on the first author's page, as the References say.
- Five computer runs behind Checks were not repeated: the enumeration table of 3.1 and the count "2 of 96" in 3.3 (the numbers of rotation systems, 16, 64, 7776 and 96, were recomputed), the random cases of 8.2 and 8.3, and the 20,000 random maps of PlanarMaps §1.8. The clauses they test were re-derived by hand.
- No Lean was elaborated in this pass. The signatures compared are the elaborated ones supplied with the package.
- Ownership against open pull requests was checked by search over their heads, not by reading each roadmap.

## Source issues

- **Misprint** in JLS at the proof of Theorem 1, printed p. 8: the source cites Fact 5(iii) for the bag containing all edges at a vertex; it should be Fact 5(i), the clique property; affects nothing.
- **Gap** in JLS at the proof of Lemma 8, printed p. 6: the source applies Lemma 7 with r = √((h−1)m/Δ), though Lemma 7 assumes r ≥ 1 and Δ is only an upper bound for the degrees; it should assume m ≥ Δ, or allow every r > 0 when h ≥ 2; affects the proof.

## For the human reviewers

- **Ownership.** SurfaceTopology (an open pull request) states planarity of multigraphs by rotation systems in its Layer 10. Layer 3 here states the same at g = 0 without naming it (README line 308). The owner is undecided.
- **Licence.** `sources.toml` records OAI26lib, a file fetched from a code repository's raw host, with `licence_class = "author-page"`. The filed text reports an Apache 2.0 licence file. No Lean declaration here shares a name or carrier with that library.
- **Not tested.** [Diestel6Ch7] is waived: its locator (Proposition 7.2.1, pp. 185–186) was not checked against the text.
- **Supplier scope.** PlanarMaps' Scope leaves out "maps of positive genus beyond the definitions of Layer 1". The added §1.8 treats maps of any genus through cells, Euler characteristic and components.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dca424ad401bafe09b2e6987cdd77fbfb0534df4", "job": "RT-EdgeSeparatorsOfMinorSparseGraphs~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-p3"} -->
