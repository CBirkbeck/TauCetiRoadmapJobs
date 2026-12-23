<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44001#issuecomment-8005402819 -->
Red team round 2 pass b (claude) of 548aab7

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources, none shared beyond formulas (2.1 test and route against Feuilloley2021 lines 325–347; 2.2 and 2.6(a) against lines 349–361; 3.3 against lines 434–442; 1.4 and 1.7 against GoosSuomela2016 lines 1013–1022; 3.2 against lines 1023–1035; 3.6 route against lines 694–726, same steps, own sentences; 2.5 and 2.6(c) against lines 1051–1067; 3.4 against FurediSimonovits2013 lines 928–949, a formula only); largest share GoosSuomela2016, 21 of 44 source mentions on the 27 locator lines; contents compared with GoosSuomela2016 (Sections 2–7): independent (Layer 1 draws on its Sections 2, 3 and 7.1, Layer 2 on 5.1 and 7.2, Layer 3 on 5.3–5.4, 6 and 7.1 in another order, Layer 4 on none).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every remark of round 1 (one finding, five small corrections, five format notes over the two passes) is repaired at this head, and no repair introduced an error. The full pass was run again: all 17 theorems of `Suggested.lean` were recomputed as typed on boundary instances, all 27 sections were read with their Checks, and every supplier citation, pinned declaration and source locator I rely on was opened again. No finding. One small correction and two format notes, none blocking. No departure from the filed text.

Source independence: 8 passages compared with 3 sources, none shared beyond formulas (2.1 test and route against Feuilloley2021 lines 325–347; 2.2 and 2.6(a) against lines 349–361; 3.3 against lines 434–442; 1.4 and 1.7 against GoosSuomela2016 lines 1013–1022; 3.2 against lines 1023–1035; 3.6 route against lines 694–726, same steps, own sentences; 2.5 and 2.6(c) against lines 1051–1067; 3.4 against FurediSimonovits2013 lines 928–949, a formula only); largest share GoosSuomela2016, 21 of 44 source mentions on the 27 locator lines; contents compared with GoosSuomela2016 (Sections 2–7): independent (Layer 1 draws on its Sections 2, 3 and 7.1, Layer 2 on 5.1 and 7.2, Layer 3 on 5.3–5.4, 6 and 7.1 in another order, Layer 4 on none).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes and the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps; README Summary and the three sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Earlier findings at this head

| round 1 remark | state | the repaired passage (`packages/LocalCertificationOfGraphProperties/README.md` unless said) | checked |
| --- | --- | --- | --- |
| pass b, F01 (P2): fourth Check of 3.5 false when F contains the empty instance | repaired | line 487: "With X empty the only instance is the one on the empty vertex set, so F contains no cycle: it is empty or consists of that instance. If F is empty, every verifier is vacuously a scheme … If F consists of the empty instance, no verifier is a scheme for (i) on F …" | F = ∅: s ≡ 0, and 4 > (2/3)√36 = 4 is false, 4 > 4.055 false at n = 37. F = {empty instance}: 0 is even, the empty labelling is accepted, soundness fails. Y empty: an edge input E(G) → ∅ forces no edge, so no cycle. All three clauses true |
| pass a, C01: rows over a monoid in a higher universe were not labels of `SumScheme` | repaired | `Suggested.lean` line 354: `Label : Type*`; README line 615: "with labels in a type of any universe, so that the rows over a monoid of any universe are labels" | the recorded elaborated type is `Type (max u_1 (u_2 + 1))`; `BlockSystem.Test` and the four theorems of 4.8 take `S.Label` in any universe |
| pass a, C02: "no instance has n vertices" in the second Check of 3.5 | repaired | line 485: "For (i) at an even n no instance of the property has n vertices" | true: the supremum in s(n) is over an empty family |
| pass a N01, pass b N01: Layer 4 opens at 4.2 | repaired | line 514: "The section number 4.1 is not used; the triangular lemma is cited under Scope and ownership instead of being stated here." | no section renumbered |
| pass a, N02: bare section signs in the Scope bullets | repaired | lines 691–697: each citation now carries its roadmap's name (`NoPatchRuleByDiagonalizationPartIII §1.3`, `ExpanderConstructions §§1.1–1.2`, `GraphSearchStructure §§1.1, 1.2 and 2.1`, `SpanningTreesAndShortestPaths §§3.4 and 3.6`) | every cited section opened again (table below) |
| pass a, N03: process words in `sources.toml` | repaired for the `version_note`; the `resolution` field stays, as the board's own field | `sources.toml`, GoosSuomela2016: "…with the journal's printed page numbers 1-33. Cite by printed page, definition, theorem and section." | the reason given (the board sets and reads that field) is not a matter of the roadmap's text; settled |
| pass b, C01: route of 3.6 gave no reason for the exchange of the copies | repaired | line 497: "the k + 1 edges of the joining path are bridges leaving k + j and 2k − j vertices on their two sides (0 ≤ j ≤ k), while a bridge inside a copy cuts off fewer than k vertices of that copy, so an automorphism maps the joining path onto itself; …" | path edges: smaller side min(k + j, 2k − j) ≥ k; inner bridge: the side without the attachment vertex has at most k − 1 vertices. An automorphism keeps the multiset of side sizes, so it permutes the path edges and fixes or reverses the path on k + 2 vertices. Correct |
| pass b, C02: contract entry for NoPatchRuleByDiagonalizationPartIII §1.1 read as a supplier | repaired | line 736: "not used by any route above, and cited in Scope and ownership for comparison" | 2.3, 2.4 and 4.5 prove their uniqueness by induction on #Desc(v) and on h; no route names the lemma |
| pass b, C03: 3.2 silent on inputs | repaired | line 419: "…and so is the identity map of a graph whatever port numberings and inputs its two sides carry, P then depends neither on the port numbering nor on the inputs" | `SimpleGraph.Hom.isCovering_id` is in the pinned Tau Ceti (`TauCeti/Combinatorics/SimpleGraph/Covering.lean`); the third Check of 3.2 (a property not closed under lifts) stays consistent |
| pass b, N02: 3.4 named no source | repaired | line 460: "[FS] Theorem 3.2 with inequality (3.4), p. 25 (the bound of Reiman …)" | FurediSimonovits2013 lines 935–944, running head of the page reads 25: Z(n, n, 2, 2) ≤ ½n(1 + √(4n − 3)), the bound of 3.4; Z is defined by all-ones a × b submatrices (line 884), which for a = b = 2 is Mathlib's `SimpleGraph.zarankiewicz n n 2 2` |

No repair changed a statement of a theorem; the diff between the two heads touches the passages above, the References and `sources.toml` only.

## C01 — The example of 1.7 holds for a trivial reason, because the class it names contains the empty map

A reader takes the second sentence of 1.7 (line 197), "no local test certifies, on the connected port maps with k ≥ 2 ports and inputs in {0, 1}, that exactly one vertex has input 1", for the consequence of the covering argument. As worded it needs no covering: by the Conventions (line 24) the map on the empty set is connected, it has no vertex of input 1, and its empty labelling is accepted, since a labelling is accepted when it is accepted at every vertex (1.5, line 151; the second Check of 4.5 says the same of the empty map). So soundness fails for every test on that class, for every k, before the m-cycle is mentioned. The statement is true, but as a target it asks an implementer for nothing.

What the route proves is the claim on the nonempty connected port maps: the m-cycle and the 2m-cycle are nonempty, the 2m-cycle covers the m-cycle and carries two marks. That form implies the filed one, since a scheme on a class restricts to a scheme on a subclass closed under isomorphism (the API of 1.5). Would the author add it beside the sentence, for instance: "The same holds on the nonempty connected port maps, which is what the route shows; on the class with the empty map the claim is immediate, as the empty labelling of the empty map is accepted." The filed sentence stays as it is.

## N01 — The route of 1.7 uses 1.2 (the port map of the m-cycle, "1.2, with stubs at the ports i ≥ 2"), and its `*Needs:*` line lists 1.4 and 1.5 only; 1.2 is reached through 1.4, so no edge is wrong, but the line would match the route with 1.2 added.

## N02 — "Exact supplier contracts" lists NoPatchRuleByDiagonalizationPartIII §1.1, a comparison no route uses, but not SpanningTreesAndShortestPaths §§3.4 and 3.6 (the Comparison of 4.3) nor ExpanderConstructions §§1.1–1.2 (1.2), which are cited in the same way; one line each, marked "for comparison", would make the list complete.

## Verified sound

Counts: 44 declarations of `Suggested.lean` read (17 theorems, each with `sorry` in its body only; 27 definitions, structures and abbreviations with real bodies; no `set_option`, `lemma`, `#eval`, `#check`, axiom, sorry'd data; imports are six Mathlib modules); 27 numbered sections read in full, each with a locator line and a `*Needs:*` line; 18 printed locators opened again (all 14 in GoosSuomela2016; Definitions 2–6, Sect. 4.2 and Figure 4 in Feuilloley2021; the one in FurediSimonovits2013), all at their pages by the running heads and feet, the other three of Feuilloley2021 having been verified in round 1 and not reopened; 20 declaration names of the formal library found again in SeparatorTree.lean, SeparatorBlock.lean and SeparatorProgress.lean; every Check that can be done by hand recomputed (tables below); 5 supplier citations on `*Needs:*` lines and 16 further cross-roadmap sections opened.

Headline theorems (README Summary): the spanning-tree scheme (2.1), the lower bounds for four properties of cycles (3.5) and for symmetry (3.6), parent labels (4.3), sum and name schemes with exactly one accepted labelling (4.5), block systems at radius one (4.8). Each is stated in `Suggested.lean`; the working forms of 3.5 and 3.6 give the forms with s(n) by completeness and are not stand-ins. No padding: no theorem follows from the library or from a definition in one step, and every definition is used by a headline.

### Suggested.lean: declarations, context, values

No Lean was run in this pass; the elaborated types are those recorded for this head, compared one by one with the README. `[NeZero k]` is on every Layer 4 test and theorem, `[Fintype V]` on 4.5 and 4.8, `[Nonempty X] [Nonempty Y]` (or `Bool`) on the four theorems of 3.5, `V : Type` on 4.8 and in the fields of `SumScheme`; no declaration lost a binder.

| declaration | context | instances tried, values on each side | result |
| --- | --- | --- | --- |
| `SpanningTreeTest`, `spanningTreeTest_iff` | `hG : G.Connected`, `hT : T ≤ G`, `hid`, any `V` | one vertex, T = ⊥: left side holds exactly for (id v, 0), right side: ⊥ is a tree and dist = 0; K₂ with T = ⊥: d = 0 at both ends forces a = 3 and a = 8, d ≥ 1 needs a T-neighbour, so no labelling on the left, T not a tree on the right; triangle with T a path: 3 labellings on each side; a cycle in T: the vertex of largest d has two cycle neighbours with d − 1, against `∃!`; two components: two roots accepted, so `hG` is needed | true both ways |
| `IdInstance`, `IdInstance.IsoViews`, `IdInstance.IsCycleWithIds` | `X Y Λ V V' : Type*` | two isolated vertices, r = 0: edist = ⊤, ball {u}; path a–b–c at a, r = 1: ball {a, b}, edge bc not compared; an isomorphism of balls of radius r′ ≥ r restricts to the balls of radius r (distances from the marked vertex are computed inside the ball) | as README 1.1, 1.3, 3.5 |
| `IdVerifier`, `IdProperty`, `IdVerifier.HasRadius`, `SoundOnCycles`, `CompleteOnCycles` | vertex types in `Type` | the glued cycle of 3.5 has 2n vertices and identifiers ≤ n² ≤ (2n)², so `IsCycleWithIds I (2n)` holds and soundness applies to it | as README 1.5, 3.5 |
| `cycle_lowerBound_odd`, `_not_bipartite` | `hodd`, `4r + 3 ≤ n` | blocks n⌊n/2⌋ + n⌈n/2⌉ = n²; ⌊n/2⌋ ≥ 2r + 1; strings of at most β bits: 2^(β+1) − 1, so fewer than (2^(β+1))^(4r+2) colours; if that is ≤ (2/3)√n a class has more than n²/((2/3)√n) = (3/2)n^(3/2) edges, a four-cycle by 3.4; ball of a₂[t], t ≤ r: a₂[1..t + r] ∪ b₁[1..r − t + 1], inside the recorded part; a[t] with t > r is at distance min(t, n − t) > r from b[1]; glued cycle: 2n vertices, bipartite; n = 36, r = 0 without `hodd`: 4 > 4 false | true |
| `cycle_lowerBound_uniqueMark` | `X = Bool`, `[Nonempty Y]` | glued cycle has two marks; q = 2 covers the recorded input bits | true |
| `cycle_lowerBound_spanningTree` | `Y = Bool`, `[Nonempty X]` | n-cycle minus the edge of the last vertices is a path, a tree; that edge has an end at index ≥ 2r + 1, outside the balls of the swapped vertices; glued cycle: 2n − 2 selected edges, two paths, not a tree; `deleteEdges` ignores the values of the edge input off the graph, as `IsoViews` does | true |
| `symmetry_lowerBound` | inputs `Unit`; soundness on finite connected asymmetric instances | n = 3k; hybrid labelling: copy 1 from G₁⊙G₁, the window 1, …, 2r + 1 common, the rest from G₂⊙G₂; a vertex j ≤ r + 1 of the path sees [j − r, j + r] ⊆ copy 1 ∪ window, a vertex j ≥ r + 2 sees nothing below 2, so not the vertex k + 1; classes ≥ 2^(k(k−1)/2)/(4·k!); window bits ≤ (2r + 1)(9εk² + 1) | true; ε after A and r, as stated |
| `PortMap`, `Env`, `Env.map`, `PortMap.graph`, `PortMap.env`, `PortMap.IsConnectedPartition` | `k : ℕ`, `V : Type*` | loop flip(v, 0) = (v, 1): `fromRel` needs u ≠ w, no edge; two parallel darts: one edge; empty block: preconnected; k = 4, L = 2: 2·8⁴ = 8192 | as README 1.2, 1.3 |
| `ParentTest`, `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` | `[NeZero k]`, any `V`, any roots | π at a stub or loop gives δ = δ + 1, so the walk along π moves in the graph; (P1) holds along both directions of an edge, the flip being an involution; no root and V nonempty: no valid labelling and the infimum is ⊤; V empty: both sides of the iff hold; triangle with δ = (0, 1, 2): (P1) fails at b as 2 > 0 + 1 | true |
| `Row`, `Sends`, `read`, `RowCheck`, `SumCheck`, `NameCheck` | `[AddCommMonoid A]`, `[NeZero k]` where used | entry at port i is (row of u, j) with flip(v, i) = (u, j); `Sends` says δ(u) ≠ 0 and π(u) = j, so flip(u, π(u)) = (v, i): the receiving ports of 4.4; of two parallel darts only the one at π(u) sends | as README 4.5 |
| `sumCheck_sound`, `existsUnique_sumCheck`, `nameCheck_sound`, `existsUnique_nameCheck` | `[NeZero k] [Fintype V]`, `∃!` root | path u–r–v: σ = (1, 3, 1), τ = (1, 0, 2); ([3], max): closed form needs no cancellation; V empty excluded by `∃!` | true |
| `SumScheme` | `Label : Type*`, vertex types in `Type` | M = 0: no map with at most 0 vertices and a root, and no labelling by an empty label set of a map with a root; M = 1, weight B + 1: σ = B + 1 > MB, (S) vacuous | as README 4.6 |
| `maskEnv`, `BlockSystem`, `BlockSystem.IsSolution`, `BlockSystem.Test` | `[AddCommMonoid A]` | p constant: the environment itself; a stub of G stays (a(v), i); the three clauses of `Test` read block name `.2.1`, header `.2.2.1`, labels `.2.2.2 s`, as 4.8(c) | as README 4.7, 4.8 |
| `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` | `V : Type`, `[Fintype V]`, `hn`, `hp`, `hled`, `hM`, `hw`/`hω` | the block of v is a subtype in `Type` with exactly one root (led and injective names), so (U) and (S) apply to it; V empty: the empty labelling, any solution serves; absent block: z = 0 whatever Hd; parity system with blocks of sizes 1 and 2: unique solution (1, 0, 0, …); `blockSum_total` rightly without `hp`, `hM`; `headers_of_test` with `hp`, without `hM` and `hω` | true |

### README targets: the adversarial table

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.2 both directions | loop, k = 2; two parallel edges; empty map | no edge, connected; underlying K₂ of degree 1 against two non-stub ports; empty map connected, empty graph not `Connected` | holds |
| 1.3 | k = 4, L = 2; two isolated vertices | 8192; ball {u} for `edist`, {u, w} for `dist` | holds |
| 1.4 | C₂ₘ → Cₘ; P₃ → K₂; stub and loop under a covering | environments agree; middle vertex has two neighbours with one image; stub to stub, loop to loop | holds |
| 1.5 | accept-all scheme; three strings | s = 0; one string of length ≥ log₂ 4 − 1 = 1 | holds |
| 1.6(b) | K₂ with identifiers 3, 8 | ((8, 8, x), (8, 8, x)) rejected at 3; ((8, 3, x), (8, 8, x)) accepted; a claimed second identifier 3 gives the star of no instance | holds |
| 1.7 | k = 2: triangle and hexagon; k = 1: two joined vertices over one stub vertex; the empty map | two marks on the cover; the empty map is connected, unmarked and accepted | true; C01 |
| 1.8 | triangle, hexagon with [2] | 0 and 2 proper colourings | holds |
| 2.1 Check | four labelled vertices | 16 + 15 + 6 + 1 = 38; 16·8 + 15·16 + 6·32 + 64 = 624 | holds |
| 2.2 | triangle, two marks, no condition 1; one vertex | accepted, as the Check says; label (id, 0, 0) with q ∈ [max(0, 1)] | holds |
| 2.3 | ray, w = 0; (1, 2, 4) at (r, a, b); well-foundedness of `fun a b ↦ par b = some a` | every constant solves; s = (7, 2, 4); an infinite descending chain is an infinite parent walk | holds |
| 2.4 | root, a < b, a′ under a; s = 0 | c = (4, 2, 1, 1), ν = (0, 1, 3, 2); sibling count gives ν(b) = ν(a′) = 2; (0, 1, 1) | holds |
| 2.5 | one child; path of 3; two children; the six axioms of GraphSearchStructure §1.2 for r u v := par v = some u | (0, 3), (1, 2); (0, 5), (1, 4), (2, 3); (0, 5), (1, 2), (3, 4); (D5) is the definition of r, (D6) is pre(v) < post(par v) | holds |
| 2.6 | path u–r–v; k = 0, 1 in (c) | σ = (1, 3, 1), ν = (1, 0, 2); no label for k = 0; (0, 0, 1, 0) for k = 1 | holds |
| 3.1 | one vertex; path 1–2 with D = path ⊔ {7} | accepted with the honest D; the connectivity clause rejects | holds |
| 3.2 | triangle and the two numberings of the 6-cycle; 4-cycle with equal ports | back port at 0 is 1 on the triangle, 0 on the alternating 6-cycle; identity covering leaves P | holds |
| 3.3 | n = 3, 5, 6, 10 | indices 2, 5, 8, … ≤ n − 1: 1, 1, 2, 3 = ⌊n/3⌋; ports at the new edge are 0 at v_(i+1) and 1 at v_j, as before; log₂(L + 1) − 1 ≥ ½log₂⌊n/3⌋ − 1 | holds |
| 3.4 | n = 1, 2, 3, 4 | 1, 3.24, 6, 9.21 against 1, 3, 6, 9; 1.5, 4.24, 7.79, 12 | holds |
| 3.5 Checks | n = 2²⁰ + 1; n = 36; X empty; Y empty | (2/3)·1024.0005 = 682.7, 4⁴ < 682.7 < 4⁵; 4 > 4 false; both cases of F | holds |
| 3.6 | bridges of the glued graph; k = 1 | sides (k + j, 2k − j); P₃ with the reversal | holds |
| 4.2 | two λ₁ and one λ_s | two labellings | holds |
| 4.3 Comparison | y(s) = 0, y = δ + 1 in `IsBellman` of SpanningTreesAndShortestPaths §3.4 | at a root 1 = 0 + 1; off R the inequality is (P1) and the equality (P3); weights 1, closed walks positive, V finite | holds |
| 4.4 | path r–a–b | flip(a, 0) = (r, 0), flip(b, 0) = (a, 1): port 0 of r and port 1 of a receive | holds |
| 4.5 counts | general k; k = 4 | Mk(MB + 1)² ≤ k(M + B + 2)⁵ as MB + 1 ≤ (M + B + 2)²; kM²(M + 1) ≤ k(M + 2)⁵; 4 ≤ (M + B + 2)² | holds |
| 4.6, 4.7, 4.8 | as in the Lean table; singleton blocks | rows ((0, 0), w, w); 884 + 571 + 527 = 1982 | holds |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | on main, "### 5.1 Coverings" | yes | surjective homomorphism, bijective on neighbourhoods; pinned `SimpleGraph.Hom.IsCovering`, `isCovering_iff`, `IsCovering.bijOn_neighborSet`, `IsCovering.comp` in `TauCeti/Combinatorics/SimpleGraph/Covering.lean` |
| 2.3 | GraphSearchStructure §1.1 | on main, "### 1.1 Ancestors" | yes | `IsAncestor parent`, closure of `parent b = some a` |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | on main, "### 1.2 The axioms", "### 2.1 The parenthesis theorem" | yes | (D1)–(D6) with the relation as first argument; `IsDFSForest.isAncestor_iff` |
| 3.2 | ExpanderGraphs §5.1 | on main | yes | as for 1.4 |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | on main, "### 9.2 Asymmetry" | yes | `tendsto_card_nontrivialAut_div_card_isoClasses`, the form for isomorphism classes that the count uses |

Also opened, outside `*Needs:*` lines: SpanningTreesAndShortestPaths §§3.4 and 3.6 on main (`IsBellman.isDist`: V finite, closed walks of positive length of positive weight); ExpanderConstructions Layer 1 with §§1.1–1.2 on main, and `TauCeti.adjCount`, `TauCeti.isSymm_adjCount` at the pin; NoPatchRuleByDiagonalizationPartIII §§1.1–1.4, 2.1–2.3, 6.1, 6.2 at its open head (§1.1 has the hypotheses and conclusion of the filed triangular lemma); BooleanCircuitsAndBitArithmetic §3.1, ArithmeticTensorPricesPartII §8.1 (the maps with four darts at each vertex are defined there, under "Patch rule") and PlanarPricesInPositiveCharacteristic §2.2 with its clause (c) at their open heads. All are on main or earlier in the merge order; the roadmaps the Summary names for the end goals exist under those names. NoPatchRuleByDiagonalizationPartIII names this roadmap as planned, in its scope paragraph only: no cycle.

Dependency check, output:

    depcheck: 95 roadmaps, 402 edges, 0 problem(s)

Section check, output:

    sections: 0 finding(s) against b1404d5ba04c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Library at the pins: `SimpleGraph.zarankiewicz` (`Mathlib/Combinatorics/SimpleGraph/Extremal/Zarankiewicz.lean`) is the largest edge count of a `completeBipartiteGraph (Fin s) (Fin t)`-free subgraph of the complete bipartite graph on `Fin m ⊕ Fin n`; that file compares it with `extremalNumber` and has no numerical bound, and neither pinned library has a Kővári–Sós–Turán or Reiman bound, so 3.4 duplicates nothing. Neither library has port maps, environments, verifiers, rooted forests by parent maps or the schemes.

Ownership: searched the roadmaps on main, the open heads and the board's packages for the Zarankiewicz bound, proof-labelling schemes, port numberings and locally checkable proofs. The only other statements are the four-port, ℕ-valued forms that the Scope paragraph names; no declaration shares a fully qualified name with another roadmap's. Additions to suppliers: none made (`additions.json` is empty), none needed, and the plan declares no gap. Policy: the pull request changes only the package folder; no pull-request number, process narrative or machine path in the README or the Lean file.

Filed text: 13 sections compared; departures: none. (§10(a) of the filed text, board issue 40836, is carried as the citation of NoPatchRuleByDiagonalizationPartIII §1.1; §9(b) "with any inputs" is carried with nonempty input sets, the correction of the design rounds, which the instance X = ∅, r = 0, n = 37 confirms; §13 is stated for every sum scheme with the filed form for rows beside it, now also a case of the Lean statements; statuses as filed, the outline being 3.6 alone. C01 offers a sentence beside the filed §2(d), not a change to it.)

## Not verifiable

- The Checks that report a random or exhaustive family (540 cases in 2.3; 480 and 320 in 2.4–2.5; 383,985 pairs in 3.1; 103,156 coincidences in 3.3; 720 and 504 in 4.3–4.4; 504 and 168 in 4.5; 1,982 in 4.8): the samples are not given. The statements they illustrate were checked by argument and on the hand instances above.
- That the cited declarations of the formal library compile: the files were read as text; I confirmed names and the shapes of definitions, not proofs.
- Whether the survey of Füredi and Simonovits has a published version whose numbering agrees with the arXiv version cited: the copy read names no venue, and I opened no other.

## Source issues

- **Gap** in GoosSuomela2016 at Theorem 6.1, proof, p. 17: the source says a nontrivial automorphism of the glued graph must swap the two copies, by construction; it should be argued, for instance from the bridges of the joining path having at least k vertices on each side; affects the proof.
- **Misprint** in Feuilloley2021 at Section 4.2, p. 9: the source says the distances in the spanning-tree certificates lie between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.

## For the human reviewers

- **Licence.** The definitions `PortMap`, `Env`, `ParentTest`, `read`, `SumCheck`, `NameCheck`, `SumScheme`, `maskEnv`, `BlockSystem.Test` of `Suggested.lean` follow, with k ports and a monoid, those of openai/math `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/` (Map.lean, SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean; Apache-2.0 as the manifest records).
- **Licence.** `sources.toml` records the formal library, a company's public repository, with the class author-page; I did not open the repository's licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "548aab79dd4779296050e20b0a4e7840b1180965", "job": "RT-LocalCertificationOfGraphProperties~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
