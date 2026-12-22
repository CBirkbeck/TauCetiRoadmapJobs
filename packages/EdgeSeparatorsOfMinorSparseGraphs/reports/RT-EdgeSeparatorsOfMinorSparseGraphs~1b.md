<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41973#issuecomment-7930895395 -->
Red team round 1 pass b (claude) of dca424a

Verdict: needs_changes

**Source independence:** 19 passages compared with 3 sources ([AKS] 3, [JLS] 9, [AST] 7), none shared beyond statements the mathematics forces (the four properties of 6.1 keep the letters (i)–(iv) of [JLS] Fact 5, in other words and with (iii) restated for vertex sets); largest share JLS, 22 of 55 locators; contents compared with JLS (introduction, preliminaries, proofs): independent, ten layers of which only Layers 6 and 7 draw on it.

**Research link:** Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990); Layer 7 the edge separator and line-graph treewidth theorems of Joret, Lochet and Seweryn (2023); Layer 2 the Kostochka–Thomason bound in the proof of Alon, Krivelevich and Sudakov (2022). Rests on the three texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for minor-sparsity, merging rounds and the partition theorem (OpenAI collection). Field: graph theory. Others: [JLS], Electron. J. Combin. 30(4) (2023), on the deposit; [AST], J. Amer. Math. Soc. 3(4) (1990), from [JLS]'s references; [AKS], arXiv preprint of the refereed Kostochka–Thomason bound.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Lemma 2 of 2.2 is false for the graph with no vertex, so its statement is not "exact" as the Routes convention says

   An implementer who states the lemma as written in 2.2 (the first bullet under "Prove", line 229) gets a false statement when "minimum degree at least N/6" is read as "every vertex has degree at least N/6", which is how the hypothesis is used in the route (each chosen vertex has a sixth of the vertices as neighbours). Take H with no vertex, any N ≥ N₀, s = 1 and A₁ = ∅. All hypotheses hold: 0 ≤ N vertices, the degree condition is vacuous, 1 ≤ N/√(ln N), |A₁| = 0. The only candidate is B = ∅, and the second conclusion, that B meets the complement of A₁, fails because that complement is empty. The source has the same gap: its proof uses that the number of vertices exceeds the minimum degree ([AKS] line 63), which needs a vertex. In the application (the route of Theorem 1) H is the neighbourhood of a vertex of positive degree, so nothing downstream changes. The smallest repair is to write "Let H be a graph with at least one vertex and at most N vertices, in which every vertex has degree at least N/6"; on the instance above the hypothesis then fails. With Mathlib's `SimpleGraph.minDegree`, which is 0 on an empty vertex type, the statement happens to be true for N > 0, but the README does not name that reading, and Conventions says the statement is exact.

One finding (P2), four small corrections and two format notes. Everything else I could compute, read in a source or open at the pins was found correct; the tables below show the values.

## C01 — 7.3 uses coveys, which 5.2 defines, and its needs line does not list 5.2

7.3(a) takes "a covey U₁, …, U_h in G − C" (line 752) and its route twice forms a covey of h + 1 members; the notion is defined in 5.2 (line 534). The needs line of 7.3 (line 772) lists 1.2, 6.1, 6.3 and 7.2, and 7.2 needs only 5.1, so 5.2 is reached by no chain. Adding 5.2 creates no cycle (5.2 needs 1.2 and 5.1). The Dependencies paragraph of Layer 7 (line 834) would gain the same item.

## C02 — The route of the consequence in 2.2 asserts d ≤ t⁴ without the argument the filed text gives, and two filed Checks are no longer in the text

Conventions says the consequences in 2.2 have complete routes, but the route (line 249) only states that d = ⌈20t√(ln t)⌉ ≤ t⁴ for t ≥ 3, and the Check (line 259) tests six values. The filed text, §2 of board issue 40679, has the argument: for t ≥ 4, 20t√(ln t) + 1 ≤ 21·t^(3/2) ≤ t⁴, and t = 3 by computation (63 ≤ 81); it also records the computed range 3 ≤ t < 10⁵, which I recomputed and found true for every t in it. One sentence in the route would close this.

Two by-hand Checks of the filed text are also absent: in §2, that K_(t−1) has no K_t minor and (t − 1)(t − 2)/2 < 2^(t−3)(t − 1) edges, as 2.1 requires; and in §6, that for fixed t the bound of 7.4 grows like √(Δn) because m < 2^(t−3)·n by 2.1, with the value 3⌊√(mΔ) + Δ⌋ at t = 4. Both are true and would fit the Checks of 2.1 and 7.4. I count them as Checks, not as filed statements, so they are no departure; if the repair worker reads them as statements, they are carried by restoring the two sentences.

## C03 — `division_weighted_edge` and `division_size_edge` count edges with `Set.ncard` and assume no finiteness of the edge sets

The README states 10.2 for finite multigraphs. The Lean statements assume `V(G).Finite` only, and `F.ncard` is 0 for an infinite `F`. Both statements stay true as typed: a member with infinitely many edges is served by F = E(G), which has `ncard` 0 and leaves single vertices, of weight at most εW by `hwε` in (b), and of size 1 ≤ r in (c) when r ≥ 1, while for r < 1 the hypothesis `hsep` fails on a one-vertex member (1 ≤ 1/2 is false) unless the class has only empty graphs. But for such members the hypothesis and the conclusion hold through the junk value, not through the mathematics. `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` and `exists_connected_partition` carry `hE : E(G).Finite` for this reason. Adding `E(G').Finite →` to `hsep` and `(hE : E(G).Finite)` to the two theorems gives the README's generality.

## C04 — The docstring and Conventions say that 10.2(a)–(c) are stated, and the vertex half of (c) is not

10.2(c) has an edge form and a vertex form (line 1040). `division_size_edge` states the edge form only; the module docstring says so ("its size form for edges"), but Conventions (line 65) lists "10.2(a)–(c)" without the restriction. Writing "10.2(a), (b) and the edge form of (c)" there would match the file.

## N01 — The needs lines of 3.1 and 3.3 cite "PlanarMaps Layer 1 (… the section this roadmap adds at the end of that layer)" where every other place cites PlanarMaps §1.8

Lines 310 and 373. The opening of Layer 3, the Dependencies paragraph (line 408), Scope and the supplier contracts all write PlanarMaps §1.8. A needs line that cites one section by its id, and says nothing about how the section came to be there, reads like the rest: `PlanarMaps §§1.1, 1.2 and 1.8` in 3.1, `PlanarMaps §1.8` in 3.3.

## N02 — The strong product of 6.3 is in the pinned Tau Ceti and the contracts do not name it

`SimpleGraph.strongProd`, with `SimpleGraph.eq_or_strongProd_adj_iff` (equal or adjacent in the product exactly when equal or adjacent in each coordinate, the fact 6.3 uses for a complete second factor), is in `TauCeti/Combinatorics/SimpleGraph/StrongProduct.lean`. The list "From Tau Ceti" could name both beside the citation of LovaszThetaFunction §3.1.

## Declarations of Suggested.lean (22) and of the addition (8)

No `variable` block exists in either file, so every binder is in the declaration's own signature. I compared the elaborated type of each of the 22 declarations with its README statement, and read the 8 declarations of the addition as source; I ran no Lean.

| declaration | README | binders and context | compared | result |
|---|---|---|---|---|
| `HasMinor` | Conventions, 1.2 | `G : SimpleGraph V`, `H : SimpleGraph W`, no instances | the three fields of `MinorModel` in LaplacianSpectraAndSpanningTrees `Suggested.lean` (`pairwise_disjoint`, `connected`, `exists_adj`) | identical |
| `IsConnectedFamily` | 1.1 | `G : Graph V E`, `S : Finset (Set V)` | `Graph.induce` has vertex set A, so `A ⊆ V(G)` is needed and present; Tau Ceti `Graph.Connected` gives nonempty | agrees |
| `quotientGraph` | 1.1 | on `↥(S : Set (Set V))` | `fromRel` adds A ≠ B; `Graph.Adj` allows loops but A, B disjoint | agrees |
| `IsMinorSparse` | 1.1 | `c k : ℝ` | S = ∅ gives 0 ≤ c·k on both sides of 1.2 | agrees |
| `hasMinor_completeGraph_of_two_pow_mul_card_le` | 2.1 | `[Fintype W] [Nonempty W]`, `3 ≤ t` | t = 3: n edges force a cycle; K₅ at t = 5: 10 < 20, hypothesis fails; empty W excluded | true |
| `isMinorSparse_of_not_hasMinor` | 2.1 | `[Fintype W]`, no finiteness of G | quotient on s ≥ 1 members with more than 2^(t−3)s edges has K_t, hence H | true |
| `exists_hasMinor_completeGraph_of_density` | 2.2 | `W : Type u` inside ∃ d₀ | [AKS] Theorem 1: \|E\|/\|V\| ≥ d, order d/(10√ln d) | agrees with source |
| `dartReversal`, `IsRotationSystem`, `twiceRotationGenus`, `HasRotationGenusLE` | 3.1 | `H : SimpleGraph W` | K₂: 2 − 2 + 1 − 1 = 0; star with σ = 1 fails the cycle clause; isolated vertices counted in F | agrees |
| `isMinorSparse_of_hasRotationGenusLE` | 3.4 | `hV : V(G).Finite` | ℕ subtraction: h = 3, 4 give (h−3)(h−4) = 0, premise false; h = 5, g = 0: 2 > 0 | true |
| `totalWeight`, `FlapsWeighAtMost`, `ComponentsWeighAtMost` | 4.1 | `w : V → ℝ` | `deleteVerts X = induce (V(G) ∖ X)`; `deleteEdges` keeps vertices | agrees |
| `exists_balanced_vertex_separator` | 5.3(a) | `hV`, `1 ≤ h`, `hw` | h = 1: V(G) = ∅, X = ∅; W = 0: X = ∅ | agrees with [AST] Proposition 1.3 |
| `exists_balanced_edge_separator_of_nonloopIncidenceCount_le` | 7.1 | `hV`, `hE`, `hΔ`, `hw'` | five parallel edges: 5 ≤ 36.74; edge uv with w = (1, 0): `hw'` fails | true |
| `exists_balanced_edge_separator` | 7.4 | `[Fintype W] [DecidableRel G.Adj]` | m = 0: F = ∅; K_(1,100): 51 ≤ 200 | agrees with [JLS] Theorem 1 |
| `exists_connected_partition` | 9.2 | `hV`, `hE`, `1 ≤ c`, `1 ≤ a` | c = 3, Δ = 4, a = 10: `Nat.clog 2 40` = 6, R = 144; Δ = 0: K = 1 | true |
| `division_weighted_vertex` | 10.2(a) | `hV`, `hβ`, `hγ`, `hε` | W = 0: X = ∅; n = 0 | true |
| `division_weighted_edge` | 10.2(b) | as above, `hwε` | one vertex of weight 1, ε < 1: `hwε` fails | true (C03) |
| `division_size_edge` | 10.2(c) | `hr : 0 < r` | r ≥ n: F = ∅; r < 1: `hsep` fails on one vertex | true (C03, C04) |
| `IsFirstReturn` | PlanarMaps §1.8 | `p : D → Prop` | k is the least positive exponent with p; ρ determined | agrees |
| `componentCount`, `totalGenus` | PlanarMaps §1.8 | `[Fintype D] [DecidableEq D]` | empty map: c = χ = 0, value 0 | agrees |
| `IsEdgeDeletion`, `IsEdgeContraction` | PlanarMaps §1.8 | `M' : CombinatorialMap {x // x ≠ d ∧ x ≠ M.α d}` | `CombinatorialMap` has fields σ, α and two proofs only, so `∃!` is meaningful | agrees |
| `two_mul_totalGenus` | PlanarMaps §1.8 | | `PermutationTriple.IsConnected` requires n ≠ 0, so the empty map (total genus 0, `genus` 1) is not connected | true |
| `edgeDeletion_spec`, `edgeContraction_spec` | PlanarMaps §1.8 | `hd : ¬ M.σ.SameCycle d (M.α d)` | rows of the adversarial table below | true |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 labelled form, both predicates | K₄ on 4 of 6 labels, T all six | 6 > 1·(4 + 0); with \|T\|: 6 ≤ 6 on T, 6 > 4 on T⁺ | holds; the two predicates agree for c ≥ 0 | none |
| 1.1 monotonicity | c < 0 or k < 0 | c(s + k) ≤ c′(s + k′) needs s + k ≥ 0 and c′ ≥ 0 | hypotheses 0 ≤ c, 0 ≤ k present | none |
| 1.2 minor form | W = ∅; H = quotient | 0 ≤ c·k on both sides | iff holds in both directions | none |
| 1.3 union | two K₄ | (1, 2) each; eight singletons 12 > 8 + 2, 12 ≤ 8 + 4 | k adds | none |
| 1.3 deleting a vertex | wheel W₅ | c + k + 1 ≥ 0 closes; 10 ≤ 2·6, 10 > 6 | holds | none |
| 1.4 complete graphs | K₁, c < 0; K₅, K₆ | K₁: 0 ≤ c iff 0 ≤ 2c; 4 ≤ 4; 15 > 12 | iff holds | none |
| 2.1 route | step t → t + 1 | e − 1 − τ < d(n − 1) ≤ e − d gives τ ≥ d; neighbourhood has min degree ≥ 2^(t−2) | sound | none |
| 2.2 Lemma 2 | H with no vertex, s = 1, A₁ = ∅ | B = ∅ does not meet the complement of A₁ | false as written | R01 |
| 2.2 consequence | t = 3, 4, 5, 10, 100, 10⁵ and all 3 ≤ t < 10⁵ | d = 63, 95, 127, 304, 4292, 6786141; ratios 3.095, 4.45, 5.77, 12.7, 148.4, 171101; d ≤ t⁴ throughout | holds | C02 |
| 3.1 enumeration | K₄, K₃,₃, K₅, three parallel edges, K_(1,3) | recomputed: 2/14; 40/24; 462/4974/2340; 2/2; 2 systems with Γ = 0 | as tabulated | none |
| 3.1 genus of the map | isolated vertices | 2Γ = 2(c_M + i) − (V′ + i) + E − (F′ + i) = 2c_M − V′ + E − F′ | equals twice the total genus | none |
| 3.1 adding a parallel edge | new darts after d and before αd | φ(d′) = αd, φ(αd) = d′; old face reroutes through d″ | F and e rise by one | none |
| 3.2 | K₄, K₅, K₃,₃, K₂ | 3F ≤ 2e + 3c₁ + c₂ gives e ≤ 3n − 6c + 6Γ + 3c₁ + c₂; 6 = 6; 10 > 9; 9 > 8; 1 > 0 | holds, n ≥ 3 needed | none |
| 3.3 Check | K₃,₃ with an edge contracted | recomputed: 96 systems, 2 with Γ = 0 (58 with 1, 36 with 2) | as stated | none |
| 3.4 | g = 0, 1, 2; h = 7 at g = 1 | (h−3)(h−4) = 2, 20, 30 against 0, 12, 24; 12 is not > 12 | holds | none |
| 4.2(c) | K₃ uniform | X = ∅: 3 > 2; X = {a}: 2 ≤ 2 and 0 | holds | none |
| 4.3 | K_(1,3), K₄, n = 2 | i = 1 ≤ 1.5; i = 2 ≤ 3; least separators 2 and 4 | holds | none |
| 5.1 | r not an integer; n = 0; k = 1 with A₁ = ∅ | d > r on the last copy gives d ≥ ⌈r⌉, so each of ⌈r⌉ layers is crossed; least layer ≤ (k−1)n/⌈r⌉ | holds | none |
| 5.2 orders | k < h | \|Z\| ≤ (h − 2)n/√(hn) ≤ √(hn); \|X ∪ T\| ≤ h√(hn) | fit | none |
| 5.3 | h = 1, 2; K_n | n = 0; 1 ≤ 2^(3/2)√n; ⌈n/2⌉ ≤ (n+1)^(3/2)√n | holds | none |
| 6.3 strong products | p < 0; empty G; K₄ = K₂ ⊠ K₂ | ⌊p⌋ = 0 and no vertex on both sides | iff holds | none |
| 7.2 | e(G) = 0; isolated vertex in every A_i; 0 < r < 1 | F = ∅ or E(G), single-vertex component gives U | holds | none |
| 7.3 new part | \|T\| ≤ √((h−1)m/Δ) + 1 | Δ\|T\| ≤ √((h−1)Δm) + Δ ≤ p needs h ≤ t − 2, stated | holds | none |
| 7.5 Checks | K₄; t = 3, Δ = 2 | 4⌊√72 + 3⌋ = 44; (e) 27 and 27; 12/n | as stated | none |
| 8.1–8.2 | path a–b–c, Q = 1 | loads 2, 3, 2; C = 4 merges, C = 2 does not; (d) 0 + 2 = 2 | holds | none |
| 8.3 | derivation | C·x_c ≤ c(2x + n + Mk); x − x_c ≤ C(x − y); product by C | both inequalities follow | none |
| 8.3, 9.1 collection's constants | C = 1024, c = 100 | 8192·824/2^20 = 6.44 ≥ 2; 8192·100/2^20 = 0.78 ≤ 1; λ^4096 = 0.039954 | as stated | none |
| 9.2 | C = 4c, Q = a | λ = 1 − 1/(8c); c/(Q(C−2c)) = 1/(2a); a·e ≤ n/2 + (n + Kk)/2; (1 − 1/1600)^1600 = 0.3677644 | holds | none |
| 10.1 | dyadic blocks; 𝓛 = ∅ | 2^J − 1 ≤ 2^(J+1); Σ 2^(−j/2) = 2 + √2 | holds | none |
| 10.2(b) | heavy vertex v in D | w′(v) = w(D) − w(v) = W′/2; other parts < w(D)/2; w(D) − w(v) > 0 since w(v) ≤ εW < w(D) | route sound | none |
| 10.3 | Δ = 4, h = 5 | β = 44.72; 152.69 and 215.93 | as stated | none |
| PlanarMaps §1.8 deletion | single edge; triangle; path on 4, middle edge; path on 3, end edge | F: 1 + 1 − 2 = 0; 2 − 1 = 1; 1 + 1 = 2; 1 + 1 − 1 = 1 | clauses hold | none |
| PlanarMaps §1.8 total genus | all cases of δ and of one or two faces | same face: γ′ = c′ − χ/2 − 1 + δ, equal to γ for δ = 1, 2 and γ or γ − 1 for δ = 0; different faces: δ = 0, χ′ = χ, c′ = c | clauses hold | none |
| PlanarMaps §1.8 contraction | pendant edge; single edge; three parallel edges | merged cycle (αd, d, x₁ … x_k) loses two darts; V − 2 and F − 1 only when σ fixes both | clauses hold | none |
| PlanarMaps §1.8 loop | single loop | φ = 1, F = 2; empty map has F = 0 | excluded by `hd` | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphConnectivityAndFlows §1.1 | main | yes | connectedness, components, `Graph.Iso` |
| 1.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | `MinorModel`, `IsMinor`, `IsMinor.of_injective`, `IsMinor.trans` |
| 1.3 | GraphConnectivityAndFlows §1.1 | main | yes | `Graph.Compatible.union` |
| 1.4 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | K₃ is a minor iff there is a cycle |
| 2.1 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | as 1.2 and 1.4 |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | `IsMinor.trans` |
| 3.1 | PlanarMaps §§1.1 and 1.2 | main | yes | `CombinatorialMap`, `facePerm`, `multigraph`, `eulerChar`, `genus`, χ ≤ 2c |
| 3.1 | PlanarMaps Layer 1 (the added §1.8) | the package's addition | yes | total genus; deletion of a parallel edge; N01 |
| 3.1 | GraphConnectivityAndFlows §1.1 | main | yes | `Graph.componentCount`, `Graph.Iso` |
| 3.2 | PlanarMaps §1.1 | main | yes | the face degrees sum to the number of darts |
| 3.3 | PlanarMaps Layer 1 (the added §1.8) | the package's addition | yes | deletion and contraction with their total genus; N01 |
| 3.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | minors in steps, for a finite vertex type |
| 4.1 | GraphConnectivityAndFlows §§1.1 and 1.2 | main | yes | components, `Graph.componentCount`, edge cuts and deletion of edges |
| 4.3 | ExpanderGraphs §1.1 | main | yes | `isoperimetricConstant`; `isoperimetricConstant_le` is at the pin in `TauCeti/Combinatorics/SimpleGraph/Isoperimetric.lean` |
| 5.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | `IsMinor.of_injective`, `IsMinor.trans` |
| 6.3 | LovaszThetaFunction §3.1 | main | yes | `strongProd`; K₂ ⊠ K₂ = K₄ is a Check there; N02 |
| 10.3 | LaplacianSpectraAndSpanningTrees §11.3 | main | yes | as 5.3 |
| PlanarMaps §1.8 | its own 1.1, 1.2; Tau Ceti swap lemmas, `even_eulerChar`, `eulerChar_le_two_mul_card_monodromyOrbits` | main and pin | yes | the three swap lemmas are in `TauCeti/GroupTheory/Perm/SwapFactors.lean` with the stated conclusions |

The addition: PlanarMaps Layer 1 ends at 1.7 on main, and no sentence of its README mentions §1.8, so 1.8 is the next free id. The unit has the heading level and the "Define, Prove, Checks, Needs" form of 1.7, no record line and no source line; its statements follow from 1.1, 1.2 and the cited Tau Ceti lemmas by the route it gives, which I checked case by case (table above). Its remark on 3.5 holds: `nextAfterRootDeletion` skips at most the two root darts, which for a non-loop root edge lie in different σ-cycles, so it is the first-return map. The open pull request that revises PlanarMaps has the same Layer 1, ending at 1.7, and no first-return map.

The dependency check and the section check, run on the package's README:

```
depcheck: 70 roadmaps, 253 edges, 0 problem(s)
sections: 0 finding(s) against ac8473df00a2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 22 of `Suggested.lean` (11 theorems, 11 definitions) and 8 of the addition; no `lemma`, no `set_option`, no sorry'd data, no `#check` or `#eval`. All 22 names occur in the README. Nothing is padding: each definition is used by a stated headline, and each theorem needs a layer of the roadmap.
- Headline theorems: the Summary's five groups (2.1, 3.4; 5.3(a), 7.1, 7.4; 9.2; 10.2(a), (b)) are all stated, with 2.2 and the edge form of 10.2(c) besides. None is absent or forced through a stand-in.
- Targets read: all 33 numbered sections with their Checks, and the unit PlanarMaps §1.8.
- Locators verified in the texts: [AKS] Theorem 1 (p. 1), Lemma 2 (pp. 1–2), proof of Theorem 1 (pp. 2–3); [JLS] introduction (p. 1), Theorems 1–3 and the strong product (p. 2), Corollary 4 and its proof (p. 3), §2 with K_t-models, tree decompositions, Fact 5 and graph-partitions (pp. 3–4), Lemmas 6–8 (p. 5), proof of Theorem 1 (p. 8), the page numbers being the printed ones (the deposit's cover sheet shifts the file's pages by one); [AST] Theorems 1.1, 1.2 and the remark after it, Proposition 1.3, Theorems 1.4, 1.5, the remark on Gilbert, Hutchinson and Tarjan, Lemma 2.1 with its proof, the definition of a covey and the setup of the proof of Theorem 1.5, Proposition 4.1. 23 locators, all correct. The README's remark that [JLS] Lemma 7 does not use its hypothesis on isolated vertices is right: the proof's last case handles a single-vertex component.
- Checks tested: every Check with a number in it was recomputed (the adversarial table); the three enumerations of 3.1 and the one of 3.3 were recomputed over all rotation systems. None is false; none is vacuous.
- Sibling citations checked: 17 needs-line citations of five roadmaps on main, all found with the statement used; the addition's own needs.
- Library claims checked at the pins: `Graph.toSimpleGraph` (on V(G), adjacency u ≠ v with a link), `Graph.ofSimpleGraph` (all vertices, edge set `G.edgeSet`), `Graph.induce`, `Graph.deleteVerts`, `Graph.deleteEdges`, `Graph.edgeCut`, `Graph.nonloopIncidenceCount`, `Graph.componentCount`, `TauCeti.orbitCount`, `SimpleGraph.isoperimetricConstant` (infimum over nonempty S with 2\|S\| ≤ n), `SimpleGraph.IsAcyclic.ncard_edgeSet_add_one_le_card` (assumes `Nonempty`), `Real.exp_neg_one_lt_half`, `Real.sum_sqrt_mul_sqrt_le`, `SimpleGraph.edist_eq_top_of_not_reachable`, `SimpleGraph.exists_walk_of_edist_eq_coe`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.iIndepFun_pi`, `SimpleGraph.IsContained`. No minor model, tree decomposition, treewidth, haven or rotation system of a graph is in the pinned Mathlib or Tau Ceti.
- Ownership: no roadmap on main and no open roadmap pull request states treewidth, tree decompositions, balanced separators, havens, minor-sparsity or Mader's bound (searched by object). Rotation systems of a multigraph are also defined in one open pull request; see the last section.
- Policy: the pull request changes only the package folder with its addition and the two reports; no pull-request number, machine path or process narrative in the README or docstrings.
- Filed text: 9 sections compared, with the Scope, Neighbours and Conventions paragraphs; departures: none. The comparison of §3(d) without the other roadmap's name was settled in the last repair report as not actionable, and the reason given there holds (that roadmap may not be cited); I do not raise it again. §6(b) is carried by the more general multigraph form 7.1, §9(a) as 10.2(d) beside the sharper 10.2(c), §8(b) with the sharper n + K·k/2 and the filed n + K·k beside it. Statuses agree: 2.2 and 7.4 are outlines, the rest complete.

Source independence: 19 passages compared with 3 sources ([AKS] 3, [JLS] 9, [AST] 7), none shared beyond statements the mathematics forces (the four properties of 6.1 keep the letters (i)–(iv) of [JLS] Fact 5, in other words and with (iii) restated for vertex sets); largest share JLS, 22 of 55 locators; contents compared with JLS (introduction, preliminaries, proofs): independent, ten layers of which only Layers 6 and 7 draw on it.

Research link: Layer 5 is the separator theorem of Alon, Seymour and Thomas (1990); Layer 7 the edge separator and line-graph treewidth theorems of Joret, Lochet and Seweryn (2023); Layer 2 the Kostochka–Thomason bound in the proof of Alon, Krivelevich and Sudakov (2022). Rests on the three texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for minor-sparsity, merging rounds and the partition theorem (OpenAI collection). Field: graph theory. Others: [JLS], Electron. J. Combin. 30(4) (2023), on the deposit; [AST], J. Amer. Math. Soc. 3(4) (1990), from [JLS]'s references; [AKS], arXiv preprint of the refereed Kostochka–Thomason bound.

## Not verifiable

- The elaboration of `Suggested.lean` and of the addition's declarations: I may not run Lean here. The elaborated types of the 22 declarations I compared were produced before this pass; the 8 declarations of the addition I read as source only.
- [Diestel6Ch7] Proposition 7.2.1 and its pages 185–186: the citation is waived and I did not open the text.
- The collection's `Map.Sparse` and `Cut` (SeparatorSpec.lean), `Rule.step` (SeparatorDecision.lean) and `SparseGenus` (DiskSpec.lean): only SeparatorProgress.lean is among the texts I could read. In it I found `Step`, `Step.led`, `sum_load`, `Step.load_le`, `Step.centers`, `Step.cross_le`, `Step.progress`, `decay` and `iterates`, the last with the hypotheses 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)(4Q + 1) ≤ K that the Check of 9.1 uses.
- The random experiments: 3,000 multigraphs in 8.2, 1,273 cases in 8.3, and 80,116 deletions and contractions on 20,000 maps in PlanarMaps §1.8. I verified the statements they test by hand, not the counts.
- The journal version of [AST]: not read; the README cites the numbering of the author's copy.

## Source issues

- **Gap** in AKS at Lemma 2, pp. 1–2: the source says the lemma holds for every graph on at most n vertices of minimum degree at least n/6; it should assume at least one vertex, as its proof does; affects nothing.
- **Misprint** in JLS at the proof of Theorem 1, p. 8: the source says that the edges at a vertex lie in a common bag by Fact 5(iii); it should be Fact 5(i), the clique property; affects nothing.
- **Misprint** in AST at the sentence before Proposition 4.1, §4: the source says the separating algorithm is that of Theorem 1.5; it should be Theorem 1.4, which states the algorithm; affects nothing.

## For the human reviewers

- **Ownership.** An open pull request for a roadmap of surface topology also defines rotation systems, faces and planarity of a multigraph. This README defines rotation genus on PlanarMaps' maps (3.1) and compares the two without naming that roadmap, which may not be cited.
- **Licence.** The filed text says the collection's repository is under the Apache License 2.0 with an unfilled copyright line; I did not open the licence file. No declaration of `Suggested.lean` shares a name or a statement with SeparatorProgress.lean.
- **Licence.** [AST] was read on its first author's page and [AKS] on arXiv, whose page shows no journal reference; [Diestel6Ch7] is cited by locator under a waiver and was not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dca424ad401bafe09b2e6987cdd77fbfb0534df4", "job": "RT-EdgeSeparatorsOfMinorSparseGraphs~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-p4"} -->
