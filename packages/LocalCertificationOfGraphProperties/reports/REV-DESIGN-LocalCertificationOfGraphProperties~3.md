<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42361#issuecomment-7974141790 -->
Review (claude) of 13d360e

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources, none shared (the verifier and route of 2.1 against Feuilloley2021 lines 323–349 and GoosSuomela2016 lines 392–397; 2.2 against Feuilloley2021 lines 349–353; 2.6 against lines 353–360 and GoosSuomela2016 lines 403–407; 3.1 against Feuilloley2021 lines 288–300; 3.2 against GoosSuomela2016 lines 1023–1035; 3.3 against the caption at Feuilloley2021 lines 436–443; the route of 3.5 against GoosSuomela2016 lines 458–467; 3.6 against lines 693–726; 1.7 against lines 1015–1021; 1.5 against lines 187–196 and Feuilloley2021 lines 243–270; 1.6(b) against GoosSuomela2016 lines 271–274; the parent test of 4.3 against the library's `Parent.Test`, a formula); largest share GoosSuomela2016, 26 of 52 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3 and 7.1 feed Layer 1, 5.1 and 7.2 Layer 2, and 6, 7.1, 5.2–5.4, 6.1 Layer 3, in another order; Layer 4 has no counterpart).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 2.6(c) asserts that an accepted labelling exists exactly when the instance is connected, on port maps with any number k of ports, and at k = 0 the one-vertex map is connected and has no labelling

   An implementer who states 2.6(c) as written, with the label type the text gives, proves a false completeness clause, or silently adds a hypothesis the README does not have. Section 1.2 fixes k ∈ ℕ, so "finite port maps with k ports" in 2.6(c) includes k = 0, and (c) says "on port maps the pointer is a port in [k]" (2.2(d) says the same). Take V = {v}, k = 0, v marked. The set of darts V × [0] is empty, the map is a port map, and it is connected (one vertex). A label is (d, q, σ, ν) with q ∈ [0] = ∅, so there is no labelling of V, hence no accepted one; yet (c) says "An accepted labelling exists exactly when the instance is connected". Section 4.3 states the same construction with "k ≥ 1 ports" and its route marks the use ("0 on R, using k ≥ 1"); 2.6(c) lacks the clause. If the pointer is instead meant to stay a natural number, as the labels "(a, d, q) as in 2.2" are, the statement holds at k = 0, so the two readings the text allows differ on this instance.

   Smallest change: in 2.6(c) write "On finite port maps with k ≥ 1 ports" (and the same in the plan's statement of 2.6). On the instance above with k = 1 instead: the one dart is a stub, the labelling (d, q, σ, ν) = (0, 0, 1, 0) is accepted (d = 0 at the marked vertex, no child, σ = w = 1, ν = 0), and the map is connected, as claimed. I looked for the pattern elsewhere: 4.3–4.6 and 4.8 say k ≥ 1, 1.7 says k ≥ 2, and 1.2–1.4 and 4.7 hold at k = 0 (with L labels there are L·(L·0)⁰ = L environments).

**Summary.** The finding, the two small corrections and the format note of the previous round are all repaired, and the sampled locators, the library names at the pins, the supplier citations and the filed text all hold. One finding remains (P2): 2.6(c) is stated for port maps with any number k of ports, takes the pointer in [k], and fails at k = 0, where the one-vertex map is connected and has no labelling at all; the repair is the clause "k ≥ 1" that 4.3 already carries. There are two small corrections and no format note.

## Repairs of the previous round

- **The opening of Layer 3 ("labels of order n² bits" without a bound on identifiers): repaired.** It now reads "Every property of finite connected graphs with identifiers has a scheme, with labels of order n² bits when the identifiers are bounded by a polynomial in n and the inputs lie in finite sets". Recomputed on the instance that refuted the old sentence (paths with end identifiers 2b and b′, n = 2r + 2): the identifiers are not bounded by a polynomial in n, so the amended sentence claims only the scheme, which 3.1 gives. At n = 10, N = 100, #X = 2: 10·7 + 45 + 10 = 125 bits.
- **The same pattern elsewhere: repaired.** 2.6(a) now reads "For identifiers below N, maximum degree Δ and w with values in [B + 1] ⊆ ℕ, the labels lie in [N] × [n] × [max(Δ, 1)] × [nB + 1]", and the plan's statements of 2.6 and 3.1 carry the same clauses. I looked for the pattern in every other label count: 2.1(c), 2.2(c), 3.1, 4.5, 4.6 and 4.8 name their bounds. (C02 below concerns which labelling the count of 2.6(a) speaks of.)
- **The first Check of 3.2: repaired.** It now reads "on connected graphs with identifiers bounded by a polynomial in n it has a scheme with labels of order log n bits ([GS] Sect. 2, p. 3 and Sect. 5.1, p. 12)". Both locators hold: the identifier convention is on printed p. 3 (GoosSuomela2016 lines 110–111) and the non-bipartiteness scheme on connected graphs on p. 12 (line 413).
- **The third example of Layer 4: repaired.** It now gives the solution at every name: "1 at the name leading the block of size 1 and 0 at every other name, the name leading the block of size 2 and the names leading no block (whose block sum is the empty sum 0) alike". Recomputed with V = {x, y, y′}: block sums 1, 2, 0, parities 1, 0, 0.
- **The pointer "as in 2.1" in 3.5: repaired.** Item (iv) reads "the edges selected by edge inputs in {0, 1} form a spanning tree", and the needs line of 3.5 is unchanged.

## C01 — In 1.6(b) the new verifier "runs A on the star read from the labels", and that star may be the star of no instance, where A has no value

By 1.5 a star verifier is a family of decisions on the instances of F that agree on isomorphic stars; it is not a function on arbitrary records. On K₂ with identifiers 3 and 8, if the label of the vertex 8 claims the identifier 3, the star read from the labels at the vertex 3 has own identifier 3 and a neighbour with identifier 3, which is the star of no instance (identifiers are injective), so "runs A" does not say what the vertex 3 decides. The statement is unaffected: such a labelling is rejected at the vertex 8, whose second entry is not its identifier, so any fixed decision works. Saying it, for example "and rejects when the star read from the labels is the star of no instance of F", makes the verifier of (b) a defined object.

## C02 — The count of 2.6(a) holds for the labelling built in the completeness argument, and the sentence says "the labels"

In an accepted labelling the pointer of the root is unconstrained (condition 3 of 2.2 speaks only of d ≥ 1): on one vertex with identifier 0 and w = 1, the label (0, 0, 17, 1) is accepted and 17 ∉ [max(0, 1)]. Section 2.2(c) says "the labels of (a)"; the sentence the last repair rewrote in 2.6(a) would read the same way with "the labels of the labelling built from a spanning tree, with q = 0 at the root, lie in …".

## Adversarial table

Rows cover the passages the repairs changed, the sampled targets, the headline theorems and the target of R01; the values are computed in this round.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6(c) | k = 0, V = {v} marked; k = 1, same V; parallel edges u ⇉ w, u marked | [0] = ∅: no labelling, map connected; (0, 0, 1, 0) accepted; w points through one of its two ports, so it is a child of u at exactly one port, σ = (2, 1), ν = (0, 1) | fails at k = 0 | R01 |
| 2.6(a), (b) | path u – r – v, ids 1, 2, 3, N = 4, Δ = 2, B = 1; triangle and 4-cycle, S odd; one vertex with q = 17 | σ = (1, 3, 1) ≤ nB = 3, ν = (1, 0, 2); root holds 3 ∈ S, 4 ∉ S; accepted with q outside [1] | holds for the honest labels | C02 |
| Layer 3 opening (repaired) | n = 10, N = n², #X = 2; N = 2^n | 70 + 45 + 10 = 125 ≤ 2n²; n² + n(n − 1)/2 + n is still of order n², so the clause is sufficient, not necessary, as written | holds | none |
| 1.2 | loop at one vertex, k = 2; cycle, k = 3, m ≥ 3; parallel edges; induced map on U; k = 0 | back ports 1, 0; flip(v_i, 1) = (v_(i+1), 0), stub at 2; K₂ of degree 1 against 2 non-stub ports; flip(u, j) = (v, i) with u ∈ U returns to (v, i) ∈ U × [k], so the induced flip is an involution; empty dart set | holds | none |
| 1.4 | 2m-cycle onto m-cycle; path on 3 vertices onto K₂; K₂ with edge ports (0 at u, 1 at w) onto one vertex with the loop 0 ↔ 1 | port_u(w) = port_(φu)(φw) = 1 for w = u + 1, the numbering of the 2m-cycle; middle vertex has 2 neighbours over 1; a covering of port maps may send an edge to a loop, and the text claims only stubs to stubs and loops to loops | holds | none |
| 1.5 | accept-all verifier; P empty at n; L = 3 strings | s(n) = 0 against ⊤ for the largest size; sup ∅ = 0; 2^(m+1) − 1 ≥ 3 gives m ≥ 1 = log₂ 4 − 1 | holds | none |
| 1.6 | K₂, ids 3, 8, "label = larger identifier"; a label claiming identifier 3 at the vertex 8; products with P₁ ∌ I | ((8, 8, x), (8, 8, x)) rejected at 3 (entry 8 ≠ 3), ((8, 3, x), (8, 8, x)) accepted at both; read star at 3 has two identifiers 3; λ₁ rejected somewhere, so the pair is | statement holds; (b) leaves a decision undefined | C01 |
| 1.7 | triangle with one mark, 6-cycle, k = 2 and k = 5 | λ ∘ φ has the environments of λ; marks at v₀, v₃; ports 2, 3, 4 stubs on both sides | holds | none |
| 2.1 (headline) | cycle of T with a vertex of largest d; two components; 4 vertices | both cycle neighbours would need d − 1 against "exactly one"; two roots with distinct a accepted; 16 + 15 + 6 + 1 = 38 graphs, 128 + 240 + 192 + 64 = 624 pairs | holds | none |
| 2.2 | triangle with two marks, condition 1 dropped; one vertex; d = 0 at an unmarked vertex | (id, 0, 0) twice and a pointer: accepted; q = 0 ∈ [max(0, 1)]; condition 2 rejects | holds | none |
| 2.5 | root with one child; path of 3; root with two children; general step; (D4) at the root | (0, 3), (1, 2); (0, 5), (1, 4), (2, 3); (0, 5), (1, 2), (3, 4); pre(u₁) = pre(v) + 1, pre(u_(j+1)) = pre(u_j) + 2c(u_j) = post(u_j) + 1, post(u_m) + 1 = pre(v) + 1 + 2(c(v) − 1) = post(v); the root's block [0, 2n − 1] lies in no other, so par = none | holds | none |
| 3.1 | graphs on ≤ 3 vertices, ids in [5]; D with an isolated extra vertex | 5 + 20 + 240 = 265 instances, 1450 − 1 = 1449 descriptions, 265·1449 = 383,985; D disconnected is rejected by the connectivity clause | holds | none |
| 3.3 | n = 3, 5, 6, 10; i = 2, j = 8 on ten vertices; i = 1 | indices 2 mod 3 in [2, n − 1]: 1, 1, 2, 3 = ⌊n/3⌋; at v₃ port 0 leads to v₈ with label λ(v₂) and far port 1, at v₈ port 1 leads to v₃ with label λ(v₉) and far port 0; at i = 1 the far port would be 0, not 1, so i ≥ 2 is used | holds | none |
| 3.5 (headline) | n = 4r + 3; r = 0, n = 3; colour count; (iv); even n | blocks of 2r + 1 and 2r + 2, so the unselected edge a[2r + 1]b[2r + 2] has an end outside the recorded b[1..2r + 1] and no recorded edge is unselected; triangle to hexagon; fewer than (q·2^(β+1))^(4r+2) ≤ (2/3)√n colours give a class with more than (3/2)n^(3/2) edges; 2(n − 2) + 2 = 2n − 2 selected edges on 2n vertices; 4 > (2/3)√36 = 4 false | holds | none |
| 3.5 Checks | n = 2^20 + 1 | (2/3)·1024.0005 = 682.67, 4⁴ = 256 < 682.67 < 1024 = 4⁵, so s ≥ 4 | hold | none |
| 3.6 | cut after path vertex r; count | balls of path vertices j ≤ r reach j + r ≤ 2r, the ball of r + 1 is {1, …, 2r + 1}, so every view is one of the two symmetric graphs; (2^(β+1))^(2r+1) ≥ 2^(k(k−1)/2)/(4·k!) forces β of order k²/(2(2r + 1)) = n²/(18(2r + 1)) | outline sound | none |
| 4.2 | T₁ with two passing λ₁, T_s blind to λ₁; S empty | 2 passing labellings; the product over ∅ is one point, so exactly one | holds | none |
| 4.3 (headline) | triangle, δ = (0, 1, 2); 4-cycle r, a, c, b; stub at π; empty V; ray without root | (P1) fails at b: 2 > 0 + 1; two ports of c at depth 1, least one chosen; δ = δ + 1 impossible; empty labelling valid and every vertex reaches R vacuously; δ ≥ 1 everywhere and a walk of δ steps to ∅ | holds | none |
| 4.5 (headline) | path u – r – v, ports r: 0 → u, 1 → v; counts; stub sender | σ = (1, 3, 1), τ(u) = 0 + 1 + 0 = 1, τ(v) = 0 + 1 + 1 = 2; M(MB + 1)² ≤ (M + B + 2)⁵, 4M²(M + 1) ≤ (M + 2)⁵ as M²(M + 1) ≤ (M + 2)³ and 4 ≤ (M + 2)²; a vertex whose π is a stub fails (P3), so no stub sends | holds | none |
| 4.8 (headline), Layer 4 example | blocks {x}, {y, y′}, a name leading no block; headers of two solutions | z = 1, 2, 0; Hd = 1, 0, 0; on a present block χ is the clause of the common header, on an absent one that of Hd₀ | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | yes, on main | yes | `IsCovering f`: surjective and bijective on neighbourhoods; Tau Ceti `SimpleGraph.Hom.IsCovering` and `SimpleGraph.Hom.IsCovering.bijOn_neighborSet` in `TauCeti/Combinatorics/SimpleGraph/Covering.lean` |
| 3.2 | ExpanderGraphs §5.1 | yes, on main | yes | same definition; the repaired Check uses nothing more |
| 2.3 | GraphSearchStructure §1.1 | yes, on main | yes | `IsAncestor parent`, the reflexive-transitive closure of `parent b = some a`, so Desc(v) = {u : `IsAncestor par v u`} |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | yes, on main | yes | (D1)–(D6) read against the formulas of 2.5 (table above); `IsDFSForest.isAncestor_iff` is stated in §2.1 and declared in that roadmap's Lean file |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | yes, on main | yes | `tendsto_card_nontrivialAut_div_card_isoClasses`, for isomorphism classes, which is what the count of 3.6 uses |

Comparisons outside the needs lines, resolved now: SpanningTreesAndShortestPaths §§3.4 (`IsBellman.isDist`) and 3.6 and ExpanderConstructions §1.1 on main; BooleanCircuitsAndBitArithmetic §3.1, ArithmeticTensorPricesPartII §8.1 (its patches: four darts at each vertex and an involution) and PlanarPricesInPositiveCharacteristic §2.2 (its clause (c), names and sums) at their open heads. NoPatchRuleByDiagonalizationPartIII is neither on main nor an open roadmap; the README calls it planned, and NoPatchRuleByDiagonalizationPartII names it among its later parts.

Dependency check output:

    candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
    depcheck: 85 roadmaps, 336 edges, 0 problem(s)

Section check output:

    sections: 0 finding(s) against c10350b35727 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Duplication, by object: no roadmap on main or open treats labelling schemes with a local verifier, port numberings as instances or a bound for the Zarankiewicz number of the four-cycle (searched for proof-labelling, locally checkable, local certification, port numbering); Mathlib's `SimpleGraph.zarankiewicz` is a definition with no such bound. Tau Ceti's `TauCeti.adjCount` asks for a finite port type and decidable equality of vertices, not a finite vertex type, so the "finite V" of the API line of 1.2 is harmless.

Overlap check: read NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalization, EdgeSeparatorsOfMinorSparseGraphs, PlanarPricesInPositiveCharacteristic (open) and GraphSearchStructure, SpanningTreesAndShortestPaths, ExpanderConstructions (main); the third list is empty. Shared: maps with four ports on finite sets, owner ArithmeticTensorPricesPartII §8.1; the existence of name and sum labels at four ports, owner PlanarPricesInPositiveCharacteristic §2.2; this roadmap owns the forms for k ports, any vertex set and any commutative monoid, and its Scope and ownership says so. Nothing else is shared.

Source independence: 12 passages compared with 3 sources, none shared (the verifier and route of 2.1 against Feuilloley2021 lines 323–349 and GoosSuomela2016 lines 392–397; 2.2 against Feuilloley2021 lines 349–353; 2.6 against lines 353–360 and GoosSuomela2016 lines 403–407; 3.1 against Feuilloley2021 lines 288–300; 3.2 against GoosSuomela2016 lines 1023–1035; 3.3 against the caption at Feuilloley2021 lines 436–443; the route of 3.5 against GoosSuomela2016 lines 458–467; 3.6 against lines 693–726; 1.7 against lines 1015–1021; 1.5 against lines 187–196 and Feuilloley2021 lines 243–270; 1.6(b) against GoosSuomela2016 lines 271–274; the parent test of 4.3 against the library's `Parent.Test`, a formula); largest share GoosSuomela2016, 26 of 52 locators; contents compared with GoosSuomela2016: independent (its Sects. 2, 3 and 7.1 feed Layer 1, 5.1 and 7.2 Layer 2, and 6, 7.1, 5.2–5.4, 6.1 Layer 3, in another order; Layer 4 has no counterpart).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Verified sound

- Filed text: 13 sections compared; departures: none. The design states §7(c) of the filed text, board issue 40836, precisely (R01 is about that precise form, which the filed text does not give); the Check of §8 carries the hypotheses the previous round asked for; §13 is carried as the case of 4.8 for the rows of 4.5, said to follow from the form for every sum scheme; the citation of BooleanCircuitsAndBitArithmetic §3(a) follows that text to its present id §3.1. The Summary names the end goal of the filed "Why it matters for the library" in its own words.
- Sources, the sampled targets 1.2, 1.4, 1.5, 1.6, 1.7, 2.2, 2.5, 2.6, 3.1, 3.3, 3.5, 3.6, 4.2, 4.3, 4.5: every locator opened at the printed page and found to support the statement. GoosSuomela2016: Sect. 2, p. 3; Sect. 2.1 and Definition 2.2, pp. 5–6; Sect. 3.1, p. 8; Sect. 5.1, pp. 11–12; Theorem 5.1, p. 12, with the proof in Sects. 5.3–5.4 from p. 13 to p. 17; Sect. 6, p. 17; Theorem 6.1, pp. 17–18; Sect. 7.1, pp. 25–26, and Theorem 7.1, p. 26; Theorem 7.2, pp. 26–27. Feuilloley2021: Sect. 2, p. 4; Sect. 3 and Definitions 2–6, pp. 5–7; Sect. 4.1, pp. 7–8; Sect. 4.2, pp. 8–9; Sect. 4.3 with Figure 4, p. 11. OAI26lib at the recorded commit: every declaration named in the locators of 1.2, 1.3, 2.3, 2.4 and 4.1–4.8 occurs in the file named (Map.lean, SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean, SeparatorProgress.lean); `SumScheme` has the bound (M + B + 2)^10 and fields `valid` and `sound` that are (U) and (S) of 4.6 at four ports, `NameScheme` the bound (M + 2)^10, and `exists_valid` the hypotheses the locator of 4.3 gives. The author flagged no locator as unverified.
- Library names at the pins, opened: `SimpleGraph.edist`, `SimpleGraph.dist`, `SimpleGraph.dist_eq_zero_of_not_reachable` (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`); `SimpleGraph.IsTree`, `SimpleGraph.isTree_iff_existsUnique_path`, `SimpleGraph.Connected.exists_isTree_le` (no finiteness) (`Acyclic.lean`); `SimpleGraph.zarankiewicz` (subgraphs of the complete bipartite graph on `Fin m ⊕ Fin n` free of `completeBipartiteGraph (Fin s) (Fin t)`); `sq_sum_le_card_mul_sum_sq`; `SimpleGraph.completeBipartiteGraph` (`Basic.lean`); `SimpleGraph.Free` (`Copy.lean`); `SimpleGraph.IsBipartite` (`Bipartite.lean`, an abbreviation of `Colorable 2`); `SimpleGraph.cycleGraph`; `SimpleGraph.Coloring`, `SimpleGraph.Colorable`; `SimpleGraph.induce`, `SimpleGraph.Iso` (`Maps.lean`); `SimpleGraph.LocallyFinite`, `SimpleGraph.degree`, `SimpleGraph.neighborFinset` (`Finite.lean`); `SimpleGraph.Reachable`, `SimpleGraph.Preconnected`, `SimpleGraph.Connected`; `Function.Involutive` (`Mathlib/Logic/Function/Basic.lean`); `Nat.clog`; `Prefunctor.IsCovering`; Tau Ceti `TauCeti.adjCount`, `TauCeti.isSymm_adjCount`, `SimpleGraph.Hom.IsCovering`, `SimpleGraph.Hom.isCovering_iff`, `SimpleGraph.Hom.IsCovering.bijOn_neighborSet`, `SimpleGraph.Hom.IsCovering.comp`. All exist with the stated content.
- Downstream use: the name labels at four ports (PlanarPricesInPositiveCharacteristic §2.2(c), and the planned NoPatchRuleByDiagonalizationPartIII of the README's consumers), 5 clauses: an alphabet of at most (M + 2)^10 labels → 4.5(b) with its comparison, 4M²(M + 1) ≤ (M + 2)⁵; exactly one passing labelling on a connected map with at most M vertices and one root → 4.5(b), bounded rows; a passing labelling only on a connected map with at most M vertices → 4.5(b), first sentence, and "τ ∈ [M] forces #V ≤ M"; distinct names → 4.5(b), τ a bijection onto [#V]; no passing labelling on a nonempty map without a root → 4.5(b), last sentence.
- Downstream use: the sum labels of the same clause, 3 clauses: alphabet of at most (M + B + 2)^10 labels → 4.6, Mk(MB + 1)² labels with the comparison of 4.5; uniqueness for weights at most B → (U) of 4.6; the total at every vertex for all weights → (S) of 4.6.
- Downstream use: block systems (4.8, for the planned NoPatchRuleByDiagonalizationPartIII), 7 clauses: port map with k ≥ 1 ports → 1.2; blocks led by injective names → 1.2 and 4.8; sum scheme → 4.6; masked environments → 4.7; system and solution → 4.8(b); test at radius one → 4.8(c) with 4.7; uniqueness → 4.8 with 4.2.
- Headline theorems: 2.1(b), 3.5, 4.3(b)–(c) with 4.5(a), and 4.8; each Summary bullet is a statement the layers make with the same hypotheses, and the Conventions plan a formal statement for each.
- No gap, no upward citation, no cycle, no algorithm, no copied passage, no machine path and no process residue in the README, the plan or the manifest. The plan lists no supplier addition and the design needs none.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); the design has no Lean file, so the one-tactic probe and the signature checks do not apply at this stage.
- The computed Checks on random or exhaustive samples (the counts 540, 480, 320, 103,156, 720, 504, 168 and 1,982) were not rerun; their hand-checkable parts are in the table.
- The body of the proof of [GS] Theorem 5.1 (Sect. 5.3 after the definition of the cycles C(a, b), and Sect. 5.4) was read only for its place and its use of the Bondy–Simonovits theorem; the route of 3.5 is the roadmap's own and was checked on its own terms.
- The licence file of the openai/math repository was not opened.
- Automatic checks set aside as false positives: the name `IsDFSForest.isAncestor_iff`, reported as found in no pinned library, is a declaration of GraphSearchStructure's Lean file, stated in its §2.1, and the README cites it as such.

## Source issues

- **Misprint** in Feuilloley2021 at Sect. 4.2, p. 9: the source says the distances in the spanning-tree certificate range between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- Licence: the manifest records OAI26lib, a company's public repository, with the class author-page; the README states Apache License 2.0. The Lean files were read, the licence file was not.
- Licence: the parent test of 4.3 has the three clauses of the library's `Parent.Test` (SeparatorTree.lean), and the names planned for the Lean file (`ParentTest`, `SumCheck`, `NameCheck`) are close to the library's; the package's signatures should be compared with that file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "13d360e1737e8513b5e9e45631af4da69e317e11", "job": "REV-DESIGN-LocalCertificationOfGraphProperties~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
