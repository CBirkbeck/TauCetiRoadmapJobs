<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42361#issuecomment-7955464798 -->
Review (claude) of 8fb7aeb

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources, none shared (the verifier of 2.1 against Feuilloley2021 lines 327–339 and GoosSuomela2016 lines 392–397; 3.2 against GoosSuomela2016 lines 1025–1035; the outline of 3.6 against lines 694–726; 1.7, 3.1, 2.6, 3.3, 1.5, 1.8, 2.2 at their locators; 4.1 and 4.6 against the library's `triangular` and `SumScheme`); largest share GoosSuomela2016, 27 of 53 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3 and 7.1 feed Layer 1, 5.1 Layer 2, and 6, 7.1, 5.2–5.4, 6.1 Layer 3, in another order).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The opening of Layer 3 says that every property of finite connected graphs with identifiers has a scheme "with labels of order n² bits", and for the unbounded identifiers of this roadmap that fails

   A reader takes the opening paragraph of Layer 3 (line 387) as the layer's first theorem. Section 3.1 is careful: it gives the count n⌈log₂ N⌉ + n(n − 1)/2 + n⌈log₂ #X⌉ for identifiers below N and adds "of order n² when N is bounded by a polynomial in n". The opening sentence drops both conditions, while the Conventions make identifiers arbitrary injective maps to ℕ with a bound "a hypothesis where it is used", and the class F of 3.1 bounds no identifier.

   Instance. Let F be the finite connected graphs with identifiers, without inputs, and P the paths one of whose ends has twice the identifier of the other; P is closed under the isomorphisms of 1.1, which keep identifiers. Take any scheme of radius r for P with labels in `List Bool`, an n ≥ 2r + 2, and suppose s(n) = β is finite. For b > n let I_b be the path v₁, …, v_n with identifiers 2b, 1, 2, …, n − 2, b. Each I_b has an accepted labelling of size at most β; the interior vertices carry one of at most (2^(β+1) − 1)^(n−2) families of labels, so infinitely many b share one, and among them are b ≠ b′ with b′ ∉ {2b, 4b}. On the path with identifiers 2b, 1, …, n − 2, b′ take the label of I_b at v₁, the common interior labels, and the label of I_b′ at v_n. A vertex v_j sees v₁ only if j ≤ r + 1 and v_n only if j ≥ n − r, and n ≥ 2r + 2 makes these exclusive, so every view of radius r is a view of I_b or of I_b′ and the labelling is accepted; but 2b ≠ 2b′ and b′ ≠ 4b, so the instance is not in P. Hence s(n) = ⊤ for every n ≥ 2r + 2 and every radius: P has a scheme (3.1), and none with labels of order n² bits.

   Smallest change: put the hypothesis of 3.1 into the sentence, for example "Every property of finite connected graphs with identifiers has a scheme, with labels of order n² bits when the identifiers are bounded by a polynomial in n and the inputs lie in finite sets". On the instance above the amended sentence claims only the scheme, which 3.1 provides.

**Summary.** The three findings of the first round are repaired, and so are its three small corrections and two format notes; the sampled locators, the library names at the pins and the supplier citations all hold. One finding remains (P2), in the sentence the last repair rewrote: the opening of Layer 3 promises labels of order n² bits for every property of connected graphs with identifiers, which fails for the unbounded identifiers this roadmap allows. The repair is one clause. There are two small corrections and one format note, none blocking.

## Repairs of the first round

- **F01 (the Summary's lower bound without "n odd"): repaired.** The bullet now reads "for n ≥ 4r + 3, with n odd for the first two properties, and q = 2 for marks and 1 otherwise". The working form of 3.5 is scoped "for the same n", the numeric Check uses the odd n = 2^20 + 1, and a Check for even n is added. Recomputed: (2/3)·√(2^20 + 1) = 682.67, 4^4 = 256 < 682.67 < 1024 = 4^5; at r = 0 and n = 36, 4 > (2/3)·6 = 4 fails.
- **F02 ("exactly the properties closed under lifts"): repaired for the clause raised.** The opening of Layer 3 now reads "with port numbers only, every property closed under lifts has one", which is 3.2, and the instance is a Check of 3.2. The first clause of the same sentence carries the defect of R01 below.
- **F03 (a disconnected description "lies in P"): repaired.** The second Check of 3.1 now reads "The clause 'the graph of D is connected' follows from D ∈ P, as P ⊆ F and the graphs of F are connected. It is needed when the last clause is read through a predicate Q on all finite descriptions with P = Q ∩ F". Recomputed on the path 1 – 2 with D = (path 1 – 2) ⊔ (vertex 7): Q(D) holds (3 vertices), N_D(1) = {2}, N_D(2) = {1}, the path has 2 vertices and is not in P.
- **C01, C02, C03, N01, N02: applied.** 1.5 restricts the passage to [n] to verifiers of radius r, star verifiers and local tests; 3.4 is "written here" in the README, the plan and the manifest alike; the Conventions name 3.5 (working form) and 4.8 among the formal statements; Theorems 6.3 and 6.4 of [GS] carry the right subjects (GoosSuomela2016 lines 739 and 756); the paths in the Mathlib contracts are those of the pin (`SimpleGraph.completeBipartiteGraph` in `Mathlib/Combinatorics/SimpleGraph/Basic.lean`, `SimpleGraph.Free` in `Mathlib/Combinatorics/SimpleGraph/Copy.lean`).

## C01 — The first Check of 3.2 states the logarithmic scheme for non-bipartiteness "with identifiers" without the bound on identifiers that its source assumes

The Check (line 420) ends "with identifiers it has a scheme with labels of order log n bits ([GS] Sect. 5.1, p. 12)". In [GS] the identifiers lie in {1, …, poly(n)} (GoosSuomela2016 lines 110–111, printed p. 3) and the graphs are connected (line 413, p. 12); the scheme rests on the spanning tree of 2.1, whose labels have ⌈log₂ N⌉ + ⌈log₂ n⌉ bits. In this roadmap identifiers are unbounded unless a bound is stated, so the sentence needs the clause: "on connected graphs with identifiers bounded by a polynomial in n". I did not find an instance refuting the sentence as written; it is the same missing clause as in R01, in a cited remark.

## C02 — The third example of Layer 4 calls (1, 0) the unique solution, and a solution in the sense of 4.8(b) has a value at every name

In the Examples of Layer 4 (line 663) the blocks have sizes 1 and 2, so V has three vertices and, the names being injective, I has at least three names, one of which leads no block. By 4.8(b) a solution is a map Hd : I → H satisfying χ at every name, "its block present or not"; at a name without block z_i = 0, so the parity check forces Hd = 0 there. The unique solution is therefore 1 on the block of size 1, 0 on the block of size 2 and 0 at every other name; "(1, 0)" lists only its values on the two blocks. Saying so ("its unique solution takes the values 1 and 0 on the two blocks and 0 at the names that lead no block") makes the example agree with the definition; the conclusion that exactly one labelling passes is unaffected.

## N01 — The statement of 3.5 points to 2.1 ("as in 2.1") and its needs line does not list 2.1

Property (iv) is stated in full in 3.5 itself (edge inputs in {0, 1} select the edges), so the pointer is not needed: drop "as in 2.1", or list 2.1 on the needs line of 3.5.

## Adversarial table

Rows cover the passages the repairs changed, the sampled targets and the headline theorems; values are recomputed in this round.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Layer 3 opening, "order n² bits" | paths with end identifiers 2b and b′, n ≥ 2r + 2, labels of at most β bits | (2^(β+1) − 1)^(n−2) interior labellings against infinitely many b; no vertex sees both ends; mixed instance accepted, 2b ≠ 2b′ | fails without a bound on identifiers | R01 |
| Summary, lower bounds (repaired) | (i) on cycles, r = 1, n = 10000; (iii), n = 8, r = 1 | even n excluded; blocks of 4 and 4 ≥ 2r + 1 = 3, glued 16-cycle has two marks | holds | none |
| 3.5 route | colour count; r = 0, n = 3; views near the new edges; (iv) | at most (q(2^(β+1) − 1))^(4r+2) colours, so a class with more than n²/((2/3)√n) = (3/2)n^(3/2) edges; blocks of 1 and 2, triangle to hexagon; ball of a₂[t], t ≤ r, inside a₂[1..2r] ∪ b₁[1..r]; 2n − 2 selected edges on 2n vertices | holds | none |
| 3.5 Checks (repaired) | n = 2^20 + 1; even n = 36, 38 | 682.67 between 4^4 and 4^5, s ≥ 4; 4 > 4 false, 4 > 4.11 false | hold | none |
| 3.2 Check (added) | C₄ with edge ports 0, 1, 0, 1 at both ends; C₄ with port 0 back, 1 forward | first: ports {0, 1} at each vertex, equal on every edge; second: v₀v₁ is port 1 at v₀, port 0 at v₁; identity is surjective and bijective on neighbourhoods | holds | none |
| 3.2 statement | g with {g(u) : u ∈ N(v)} = N_D(g(v)), deg v = deg_D(g(v)); instances with inputs | g is bijective on neighbourhoods, image closed under D-adjacency so all of D; the identity between two input assignments is a covering, so a lift-closed P ignores inputs and ports | holds | none |
| 3.1 Checks | instances on at most 3 vertices, identifiers in [5]; Q = "at least three vertices" | 5 + 20 + 240 = 265 instances, 1 + 5 + 20 + 80 + 320 + 1024 − 1 = 1449 descriptions, product 383,985; D satisfies Q and is disconnected | hold | none |
| 3.4 | n = 1, 2, 3, 4; derivation | e² − ne − n²(n − 1) ≤ 0 gives (n/2)(1 + √(4n − 3)) = 1, 3.24, 6, 9.21 against maxima 1, 3, 6, 9; (3/2)n^(3/2) = 1.5, 4.24, 7.79, 12 | holds | none |
| 3.6 | bridges of the joining path against bridges inside a copy; count | smaller side at least k against at most k − 1; classes at least 2^(k(k−1)/2)/k!, half asymmetric, half of those connected by complements: factor 1/4 | outline sound | none |
| 1.2 | loop at one vertex, k = 2; parallel edges u ⇉ w; cycle with k = 3; empty map | peers v, v with back ports 1, 0; underlying K₂ of degree 1 with two non-stub ports; flip(v_i, 1) = (v_(i+1), 0), stub at port 2; preconnected and not `Connected` | holds | none |
| 1.5 (repaired sentence, counting fact) | P = F, verifier depending on the vertex type; L = 3 | suprema 0 and 1 differ without the clause; at most 2^(m+1) − 1 strings of length ≤ m, so m ≥ log₂ 4 − 1 = 1 | holds | none |
| 1.7 | triangle with one mark, 6-cycle, k = 2 | flip_H(v_i, 1) = (v_(i+1), 0) maps to flip_G; marks at v₀ and v₃ | holds | none |
| 1.8 | (c) with A read on the inputs; triangle, hexagon | an isomorphism of views keeping inputs keeps the labels x; 0 and 2 proper 2-colourings | holds | none |
| 2.1 (headline) | graphs on 4 vertices; cycle of T; two components | 16 + 15 + 6 + 1 = 38, 128 + 240 + 192 + 64 = 624; a vertex of largest d has two cycle neighbours with d − 1; two roots accepted when G is disconnected | holds | none |
| 2.2 | pointer cycle; triangle with two marks, condition 1 dropped; one vertex | ends of a pointer edge differ by 1 in d, so the vertex of largest d would own two edges; accepted with labels (id, 0, 0); q = 0 needs [max(Δ, 1)] | holds | none |
| 2.3 | root with children a, b, w = (1, 2, 4); ray with w = 0; well-foundedness | s = (7, 2, 4); every constant solves; accessibility of b needs that of par(b) only | holds | none |
| 2.4 | r with children a < b, a′ under a; path; s = 0 | c = (4, 2, 1, 1), start(b) = 3, ν = (0, 1, 3, 2); sibling count gives ν(b) = ν(a′) = 2; (0, 1, 2); (0, 1, 1) | holds | none |
| 2.5 (uses 2.4) | general step | pre(u₁) = pre(v) + 1, pre(u_(j+1)) = pre(u_j) + 2c(u_j) = post(u_j) + 1, post(u_m) + 1 = post(v) | holds | none |
| 2.6 | path u – r – v; triangle and 4-cycle with S odd; parallel edges on a port map | σ = (1, 3, 1), ν = (1, 0, 2); root holds 3 ∈ S and 4 ∉ S; a child is read at the one port its pointer names | holds | none |
| 4.1 | Φ(f)(i) = 1 + Σ_(j<i) f(j); v = ¬v, v = v; A empty | 1, 2, 4; 0 and 2 solutions; no f when I is nonempty | holds | none |
| 4.2 | T₁ with two passing λ₁, T_s ignoring λ₁ with one passing λ_s | 2 passing labellings | holds | none |
| 4.3, 4.5 (headline) | triangle δ = (0, 1, 2); Bellman form y = δ + 1; counts | (P1) fails at b, 2 > 1; y(root) = y(s) + 1, y(v) ≤ y(u) + 1; δ ≤ #V − 1 < M, σ ≤ MB, M(MB + 1)² ≤ (M + B + 2)^5, 4M²(M + 1) ≤ (M + 2)^5 | holds | none |
| 4.6 | M = 1, one vertex, weight B + 1; M = 0 | σ = B + 1 > MB, no bounded row, (S) vacuous; no map with a root and 0 vertices, (U) vacuous | holds | none |
| 4.8 (headline), Layer 4 example | blocks of sizes 1 and 2, parity check | three names, z = 0 at the name without block, solution (1, 0, 0) | statement holds; the example lists two values | C02 |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | yes, on main | yes | `IsCovering f`: surjective, bijective on neighbourhoods; Tau Ceti `SimpleGraph.Hom.IsCovering`, `SimpleGraph.Hom.IsCovering.bijOn_neighborSet` in `TauCeti/Combinatorics/SimpleGraph/Covering.lean` |
| 3.2 | ExpanderGraphs §5.1 | yes, on main | yes | same definition; the Check added by the repair uses only that the identity is a covering |
| 2.3 | GraphSearchStructure §1.1 | yes, on main | yes | `IsAncestor parent`, closure of `parent b = some a` |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | yes, on main | yes | (D1)–(D6) checked against the formulas of 2.5; `IsDFSForest.isAncestor_iff` is stated in §2.1 and declared in that roadmap's Lean file |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | yes, on main | yes | `tendsto_card_nontrivialAut_div_card_isoClasses`, for isomorphism classes |

Comparisons outside the needs lines, resolved in this round: SpanningTreesAndShortestPaths §§3.4 (`IsBellman.isDist`, finite V, closed walks of positive length of positive weight) and 3.6; ExpanderConstructions §1.1; and, at their open heads, BooleanCircuitsAndBitArithmetic §3.1 (the unique solution of the gate equations), ArithmeticTensorPricesPartII §8.1 (maps with four darts at each vertex and an involution, under "Patch rule") and PlanarPricesInPositiveCharacteristic §2.2 (its clause (c), names and sums). NoPatchRuleByDiagonalization names its Part III (names, sums, panel certificates, separators) among its planned parts, which supports the chain of the Summary.

Dependency check output:

    candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
    depcheck: 80 roadmaps, 291 edges, 0 problem(s)

Section check output:

    sections: 0 finding(s) against 6bfa62fb5ecf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Duplication: Mathlib's `SimpleGraph.zarankiewicz` file has no bound for the four-cycle (its theorems are the order characterisations and the comparisons with `extremalNumber`), Tau Ceti has none, and no roadmap, on main or open, states one or treats labelling schemes with a local verifier (searched by object: Zarankiewicz, proof-labelling schemes, locally checkable proofs and labellings, port numberings).

Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, PlanarPricesInPositiveCharacteristic, NEXPNotSubsetPPoly (open) and GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderConstructions (main); the third list is empty. Shared: maps with four ports on finite sets, owner ArithmeticTensorPricesPartII §8.1; their environments, tests and the existence of name and sum labels at four ports, owner PlanarPricesInPositiveCharacteristic §2.2; this roadmap owns the forms for k ports, any vertex set and any commutative monoid, and its Scope and ownership says so. The run structures with unique local checks of NoPatchRuleByDiagonalizationPartII §2.4 are labels on orbits of a permutation, another object. Nothing else is shared.

Source independence: 12 passages compared with 3 sources, none shared (the verifier of 2.1 against Feuilloley2021 lines 327–339 and GoosSuomela2016 lines 392–397; 3.2 against GoosSuomela2016 lines 1025–1035; the outline of 3.6 against lines 694–726; 1.7, 3.1, 2.6, 3.3, 1.5, 1.8, 2.2 at their locators; 4.1 and 4.6 against the library's `triangular` and `SumScheme`); largest share GoosSuomela2016, 27 of 53 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3 and 7.1 feed Layer 1, 5.1 Layer 2, and 6, 7.1, 5.2–5.4, 6.1 Layer 3, in another order).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Verified sound

- Filed text: 13 sections compared; departures: none. The repairs touched only text the design added (the Summary bullet now carries the filed "n odd in (i) and (ii)" of §9(b) of the filed text, board issue 40836); the citation of BooleanCircuitsAndBitArithmetic §3(a) follows that text to its present id §3.1; "within distance M − 1" of the filed §11(c) stays corrected as a plain slip.
- Sources, the sampled targets 1.2, 1.5, 1.7, 1.8, 2.2, 2.3, 2.4, 2.6, 3.1, 3.2, 3.4, 3.6, 4.1, 4.2, 4.6: every locator into GoosSuomela2016 (Sect. 2, p. 3; Sect. 2.1 and Definition 2.2, pp. 5–6; Sect. 2.2, p. 6; Table 2, p. 5; Sect. 3, p. 7; Sect. 3.1, p. 8; Sect. 5.1, pp. 11–12; Theorem 5.1, p. 12; Sect. 6 and Theorem 6.1, pp. 17–18; Sect. 7.1 and Theorem 7.1, pp. 25–26; Theorem 7.2, pp. 26–27) and Feuilloley2021 (Sect. 2, p. 4; Sect. 3 and Definitions 2–6, pp. 5–7; Sect. 4.1, pp. 7–8; Sect. 4.2, pp. 8–9; Sect. 4.3 with Figure 4, p. 11) opened at the printed page and found to support the statement. In OAI26lib: Map.lean (`Map.Adj`, `Map.Reach`, `Map.Preconn`, `Map.induce`, `Map.Part`, `Env.card` = L·(4L)⁴), SeparatorTree.lean (`triangular` with a nonempty codomain; `Totals`, `totals`, `Totals.root_val`, `Totals.bound`; `start`, `Prefix`, `prefix_exists`, `Prefix.unique`, `Prefix.window`, `Prefix.numbering`; `sumScheme`, `nameScheme`), SeparatorSpec.lean (`SumScheme` with bound (M+B+2)^10, whose fields `valid` and `sound` are (U) and (S) of 4.6 at four ports) and SeparatorBlock.lean (`compile`), each in the form the locator says. 3.4 has no source and says so. The author flagged no locator as unverified.
- Library names at the pins, opened: `SimpleGraph.zarankiewicz` (K_(s,t)-free subgraphs of the complete bipartite graph on `Fin m ⊕ Fin n`, so the statement of 3.4 at (n, n, 2, 2) is the four-cycle bound), `sq_sum_le_card_mul_sum_sq`, `SimpleGraph.Free`, `SimpleGraph.completeBipartiteGraph`, `SimpleGraph.IsBipartite`, `SimpleGraph.cycleGraph`, `SimpleGraph.edist`, `SimpleGraph.dist_eq_zero_of_not_reachable`, `SimpleGraph.isTree_iff_existsUnique_path`, `SimpleGraph.Connected.exists_isTree_le` (no finiteness), `SimpleGraph.Preconnected`, `SimpleGraph.Connected` (preconnected and nonempty), `Nat.clog`, `Prefunctor.IsCovering`; Tau Ceti `TauCeti.adjCount`, `TauCeti.isSymm_adjCount`, `SimpleGraph.Hom.IsCovering`, `SimpleGraph.Hom.isCovering_iff`, `SimpleGraph.Hom.IsCovering.bijOn_neighborSet`, `SimpleGraph.Hom.IsCovering.comp`. All exist with the stated content.
- Downstream use: the name labels of PlanarPricesInPositiveCharacteristic §2.2(c) at four ports, 5 clauses: alphabet of at most (M + 2)^10 labels → 4.5(b), count 4M²(M + 1) ≤ (M + 2)^5; exactly one passing labelling on a connected map with at most M vertices and one root → 4.5(b) with its bounded rows; a passing labelling only if connected with at most M vertices → 4.5(b), first sentence and "τ ∈ [M] forces #V ≤ M"; names distinct → 4.5(b), τ a bijection; nothing passes on a nonempty map without a root → 4.5(b), last sentence.
- Downstream use: the sum labels of the same clause, 3 clauses: alphabet of at most (M + B + 2)^10 labels → 4.6, Mk(MB + 1)² labels with the comparison of 4.5; uniqueness for weights at most B → (U) of 4.6; the total at every vertex for all weights → (S) of 4.6.
- Downstream use: 4.8 (block systems for the planned NoPatchRuleByDiagonalizationPartIII), 7 clauses: port map → 1.2; blocks led by names → 1.2 and 4.8; sum scheme → 4.6; masked environments → 4.7; system and solution → 4.8(b); test → 4.8(c); uniqueness → 4.2.
- Headline theorems: 2.1(b), 3.5, 4.3(b)–(c) with 4.5(a), and 4.8; the Conventions plan a formal statement for each.
- No gap, no upward citation, no cycle, no algorithm, no copied passage, no machine path and no process residue in the README, the plan or the manifest. The plan lists no supplier addition and the design needs none.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); the design has no Lean file, so the one-tactic probe and the signature checks do not apply at this stage.
- The computed Checks on random or exhaustive samples (the counts 540, 480, 320, 103,156, 720, 504, 168 and 1,982) were not rerun; their hand-checkable parts are in the table.
- SeparatorProgress.lean (`Led`) of OAI26lib was not opened in this round; the first round found it.
- The licence file of the openai/math repository was not opened.
- Automatic checks set aside as false positives: the name `IsDFSForest.isAncestor_iff`, reported as found in no pinned library, is a declaration of GraphSearchStructure's Lean file, stated in its §2.1, and the README cites it as such.

## Source issues

- **Misprint** in Feuilloley2021 at Sect. 4.2, p. 9: the source says the distances in the spanning-tree certificate range between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- Licence: the manifest records OAI26lib, a company's public repository, with the class author-page; the README states Apache License 2.0. The Lean files were read, the licence file was not.
- Licence: the names planned for the Lean file (`ParentTest`, `SumCheck`, `NameCheck`) are close to the library's `Parent.Test`, `CountCheck`, `NameCheck` (SeparatorTree.lean); the package's signatures should be compared with that file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8fb7aebc49b9e6fc11a215d3009a3294085511db", "job": "REV-DESIGN-LocalCertificationOfGraphProperties~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
