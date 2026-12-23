<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44001#issuecomment-8004991428 -->
Red team round 2 pass a (claude) of 548aab7

Verdict: accepted

**Source independence:** 13 passages compared with 4 sources, none shared beyond formulas and the conditions of a test (2.1 test and route against Feuilloley2021 lines 323–347 and GoosSuomela2016 lines 392–397; 2.2 and 2.6 against Feuilloley2021 lines 349–361 and GoosSuomela2016 lines 405–412; 3.3 against Feuilloley2021 lines 436–442; 1.5 against GoosSuomela2016 lines 159–194; 3.1 against lines 682–685; 3.6 route against lines 694–726, same steps in other sentences; 1.7 and 3.2 against lines 1013–1035; 2.5 against lines 1063–1067; 3.4 against FurediSimonovits2013 lines 928–944; the docstrings of `ParentTest`, `SumScheme` and `maskEnv` against the formal library's); largest share GoosSuomela2016, 21 of 44 source mentions on the locator lines; contents compared with GoosSuomela2016 (Sections 2–7): independent (Layer 1 draws on its Sections 2, 3 and 7.1, Layer 2 on 5.1, Layer 3 on 6, 7.1, 5.2–5.4 and 6.1 in that order, Layer 4 on none).

**Research link:** Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes, the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps. Rests on the README Summary and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every remark of round 1 is repaired at this head and no repair introduced an error. The full pass was run again: all 17 theorems of `Suggested.lean` were recomputed as typed on boundary instances, all 27 sections were read with their Checks, every supplier citation was opened on main or at its open head, every cited library name was opened at the pins, and the source locators were read at their pages. Two format notes, neither blocking. Two questions on licence go to the human reviewers.

## Round 1: repairs verified

| round-1 remark | state | witness at this head |
| --- | --- | --- |
| pass b, F01 (P2): the fourth Check of 3.5 was false for a class F containing the empty instance | repaired | 3.5, fourth Check: "With X empty the only instance is the one on the empty vertex set, so F contains no cycle: it is empty or consists of that instance. If F is empty, every verifier is vacuously a scheme … If F consists of the empty instance, no verifier is a scheme for (i) on F". Recomputed: F empty gives s ≡ 0 and 4 > (2/3)√36 = 4 false; F = {empty instance}: 0 vertices is even, the empty labelling is accepted, soundness fails. The added clause on Y empty: edge inputs E(G) → Y force no edge, so no cycle; true. |
| pass a, C01: rows over a monoid in a higher universe were not labels of `SumScheme` | repaired | `Suggested.lean`: `Label : Type*`; the recorded type is `SumScheme : ℕ → (A : Type u_1) → [AddCommMonoid A] → ℕ∞ → Set A → Type (max u_1 (u_2 + 1))`. `Row k A` lies in the universe of `A`, so it is an admissible `Label`. 4.6 now says "with labels in a type of any universe, so that the rows over a monoid of any universe are labels". |
| pass a, C02: second Check of 3.5 said "no instance has n vertices" | repaired | "For (i) at an even n no instance of the property has n vertices, so s(n) = 0". |
| pass a, N01 and pass b, N01: Layer 4 opens at 4.2 | repaired | Layer 4 opening: "The section number 4.1 is not used; the triangular lemma is cited under Scope and ownership instead of being stated here." |
| pass a, N02: unsigned citations in Scope and ownership | repaired | each now carries its roadmap's name, for instance "NoPatchRuleByDiagonalizationPartIII §1.3", "ExpanderConstructions §§1.1–1.2", "GraphSearchStructure §§1.1, 1.2 and 2.1", "SpanningTreesAndShortestPaths §§3.4 and 3.6". |
| pass a, N03: process words in `sources.toml` | repaired as far as asked | the `version_note` of GoosSuomela2016 ends "…pages 1-33. Cite by printed page, definition, theorem and section." The `resolution` field stays; the repair's reason (a field of the manifest schema that the board sets) holds, and I do not raise it again. |
| pass b, C01: no reason in 3.6 why an automorphism exchanges the copies | repaired | 3.6 route: "the k + 1 edges of the joining path are bridges leaving k + j and 2k − j vertices on their two sides (0 ≤ j ≤ k), while a bridge inside a copy cuts off fewer than k vertices of that copy, so an automorphism maps the joining path onto itself…". Recomputed: the smaller side of a path edge is min(k + j, 2k − j) ≥ k; a bridge inside a copy has a side missing the attachment vertex, of at most k − 1 vertices. |
| pass b, C02: contract entry for NoPatchRuleByDiagonalizationPartIII §1.1 read as a supplier | repaired | "not used by any route above, and cited in Scope and ownership for comparison". No `*Needs:*` line names it. |
| pass b, C03: 3.2 silent on inputs | repaired | 3.2: "the identity map of a graph whatever port numberings and inputs its two sides carry, P then depends neither on the port numbering nor on the inputs". True: both instances are in F and the identity is a graph covering, so closure under lifts carries either into P with the other. The third Check of 3.2 (a property not closed under lifts) is consistent with it. |
| pass b, N02: no source for 3.4 | repaired | "[FS] Theorem 3.2 with inequality (3.4), p. 25". Opened: FurediSimonovits2013 lines 935–944, running head of the page reads 25 (line 909); the bound is (1/2)n(1 + √(4n − 3)), the one of 3.4; its Z(m, n, a, b) is the largest number of ones in an m × n matrix with no a × b all-ones submatrix (line 884), which for a = b = 2 is Mathlib's `SimpleGraph.zarankiewicz n n 2 2`. |

## N01 — The "Lean:" sentence of 1.5 says the verifiers range over "every vertex type", and `IdVerifier`, `IdProperty` and `IdVerifier.HasRadius` range over vertex types of the lowest universe

In `Suggested.lean` the three are quantified over `⦃V : Type⦄`. Sections 4.6 and 4.8 say this of their own declarations ("on vertex types of the lowest universe"); 1.5 would say it too. No statement is affected: the instances of 3.5 and 3.6 are finite, and a hypothesis of radius r on fewer vertex types makes the theorems stronger.

## N02 — The `*Needs:*` line of 1.7 lists 1.4 and 1.5, and its route also cites 1.2 directly

The route takes "the port map of the m-cycle (1.2, with stubs at the ports i ≥ 2)". 1.2 is reached through 1.4, so no order changes; adding 1.2 to the line (and to the Dependencies sentence of Layer 1) would match the route.

## The pass: Lean declarations

`Suggested.lean` has 45 declarations (17 theorems with `sorry`, 28 definitions, structures and abbreviations with real bodies). No `set_option`, `lemma`, `#eval`, `#check`, sorry'd data or Tau Ceti import. No Lean was run in this pass; the elaborated types compared are those recorded for this head. No declaration has lost a binder: `[NeZero k]` is on every Layer 4 test and theorem, `[Fintype V]` on 4.5 and 4.8, `[Nonempty X] [Nonempty Y]` (or `Bool`) on the four theorems of 3.5, `V : Type` on 4.8 and in both fields of `SumScheme`.

| declaration | context | instances tried, values on each side | result |
| --- | --- | --- | --- |
| `SpanningTreeTest`, `spanningTreeTest_iff` (2.1) | `V : Type*`, `hG : G.Connected`, `hT : T ≤ G`, `hid` | one vertex, T = ⊥: left holds only for (id v, 0), right: ⊥ is a tree and dist = 0; K₂ with T = ⊥: d = 0 at both ends forces a = 3 and a = 8, d ≥ 1 needs a T-neighbour, so left false, right false (T not connected); triangle with T a path: 3 labellings on each side; a cycle in T: the vertex of largest d has two cycle neighbours with d − 1 against `∃!`; infinite tree: the neighbour with d − 1 is the one on the unique path, the others have d + 1 | true both ways |
| `IdInstance`, `IdInstance.IsoViews`, `IdInstance.IsCycleWithIds` (1.1, 1.3, 3.5) | `X Y Λ V V' : Type*` | two isolated vertices at r = 0: `edist` = ⊤, ball {u}; path a–b–c at a, r = 1: ball {a, b}, edge bc not compared; glued 2n-cycle of 3.5: identifiers ≤ n² ≤ (2n)², so `IsCycleWithIds I (2n)` | as README |
| `IdVerifier`, `IdProperty`, `IdVerifier.HasRadius`, `SoundOnCycles`, `CompleteOnCycles` (1.5, 3.5) | vertex types in `Type` | a verifier of radius r has radius r′ ≥ r: an isomorphism of the larger balls keeps distances from the marked vertex, so restricts | as README; N01 |
| `cycle_lowerBound_odd`, `cycle_lowerBound_not_bipartite` (3.5(i), (ii)) | `hodd`, `4r + 3 ≤ n`, inputs nonempty | blocks n⌊n/2⌋ + n⌈n/2⌉ = n²; strings of at most β bits: 2^(β+1) − 1, so colours ≤ (2^(β+1) − 1)^(4r+2) < (2^(β+1))^(4r+2); if that is ≤ (2/3)√n a class has more than n²/((2/3)√n) = (3/2)n^(3/2) edges, a four-cycle by 3.4; ball of a₂[t], t ≤ r, in the glued cycle: a₂[1..t+r] ∪ b₁[1..r−t+1], inside the recorded 2r + 1; labels there agree with those of C(a₂, b₁) by the two colour equalities; a[r+1] sees a[1] and not b[1]; n = 4r + 3: blocks of 2r + 1 and 2r + 2; glued cycle has 2n vertices, even and bipartite; even n: s = 0 and 4 > (2/3)·6 false at n = 36, so `hodd` is needed; X empty: both hypotheses vacuous and 4 > 4.055 false at n = 37, so `[Nonempty X]` is needed | true |
| `cycle_lowerBound_uniqueMark` (iii) | `X = Bool` | recorded input bit doubles the colours per vertex: q = 2; glued cycle has two marks | true |
| `cycle_lowerBound_spanningTree` (iv) | `Y = Bool` | n-cycle minus the edge of the last vertices: a path, a tree; at n = 4r + 3 that edge is a[2r+1]b[2r+2], outside every swapped ball (these lie in a[1..2r] ∪ b[1..2r]); glued cycle: 2n − 2 selected edges, two paths, not a tree | true |
| `symmetry_lowerBound` (3.6) | inputs `Unit`; soundness on finite connected graphs without automorphism | n = 3k; path edges have sides k + j and 2k − j ≥ k, inner bridges a side ≤ k − 1; reversal gives G₁ ≅ G₂, and for G₁ ≅ G₂ the swap is an automorphism (both copies are shifts of one chosen copy, attached at their first vertex); classes ≥ 2^(k(k−1)/2)/(4·k!), logarithm of order k²/2; window of 2r + 1 vertices carries at most (2r + 1)(9εk² + 1) bits; a verifier that accepts nothing satisfies the conclusion vacuously | true; ε depends on r, as typed |
| `PortMap`, `Env`, `Env.map`, `PortMap.graph`, `PortMap.env`, `PortMap.IsConnectedPartition` (1.2, 1.3) | `k : ℕ`, `V : Type*` | loop flip(v, 0) = (v, 1): `fromRel` needs u ≠ w, no edge; peers v, back ports 1 and 0; two parallel darts: one edge, degree 1 against two non-stub ports; k = 4, L = 2: 2·8⁴ = 8192; empty block: preconnected | as README |
| `ParentTest`, `parentTest_depth`, `parentTest_unique`, `exists_parentTest_iff` (4.3) | `[NeZero k]`, any `V`, any roots | one vertex with k stubs, root: (0, 0), infimum 0; no root, V nonempty: (P3) gives δ ≥ 1 and an infinite descent, no labelling, right side false; π at a stub or loop: δ = δ + 1; triangle r, a, b with δ = (0, 1, 2): 2 > 0 + 1 at b; V empty: both sides true | true |
| `Row`, `Sends`, `read`, `RowCheck`, `SumCheck`, `NameCheck`; `sumCheck_sound`, `existsUnique_sumCheck`, `nameCheck_sound`, `existsUnique_nameCheck` (4.5) | `[NeZero k] [Fintype V]`, `∃!` root | path u–r–v, ports 0 → u, 1 → v at r: σ = (1, 3, 1), τ(u) = 0 + 1 + 0 = 1, τ(v) = 0 + 1 + 1 = 2; a child joined by two parallel edges is read once (its π is one back port); ([3], max): closed form without cancellation; Mk(MB + 1)² ≤ k(M + B + 2)⁵, kM²(M + 1) ≤ k(M + 2)³ | true |
| `SumScheme` (4.6) | `A : Type*`, `Label : Type*`, maps on `V : Type` | rows with `SumCheck` for (⊤, A): 4.5(a); bounded rows, M = 1, weight B + 1: σ = B + 1 > MB, no passing row, (S) vacuous | as README |
| `maskEnv` (4.7) | none | p constant: the environment; p injective: loops kept, other ports (a(v), i); peer in the block: flip of the induced map is flip of G | as README |
| `BlockSystem`, `BlockSystem.IsSolution`, `BlockSystem.Test`; `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test`, `BlockSystem.existsUnique_test` (4.8) | `V : Type`, `[Fintype V]`, `hn`, `hp`, `hled`, `hM`, `hw` or `hω` | a block has exactly one vertex with n(v) = p(v) (two would share the name i); block is a subtype of `V : Type` with at most #V ≤ M vertices, so (U) applies; singleton blocks: rows ((0, 0), w, w); absent name: z_i = 0 for every Hd, so χ(i, Hd₀(i), 0) carries over; parity system, blocks of sizes 1 and 2: headers 1, 0 and 0 at absent names; V empty: the empty labelling, any solution serves; `blockSum_total` needs only (S), hence neither `hp` nor `hM` | true |

Padding: none. No theorem follows from the library or from a definition in one step; `Env.map` is used by `RowCheck` and `BlockSystem.Test`.

Headline theorems (README Summary): the spanning-tree scheme (2.1); the lower bounds for four properties of cycles (3.5) and for symmetry (3.6); parent labels (4.3) and the sum and name schemes (4.5) with exactly one accepted labelling; block systems at radius one (4.8). Each is stated; the module docstring says none is left out. The working forms of 3.5 and 3.6 give the forms with s(n) by completeness (β = s(n) when finite), so they are no stand-ins.

## The pass: README targets

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, counting fact | L = 3 | strings shorter than b: 2^b − 1; three strings need length ≥ log₂ 4 − 1 = 1 | holds | none |
| 1.1 | m = 3 cycle; K₂ with 3, 8 | two neighbours get ports 0, 1; the swap moves the identifiers | holds | none |
| 1.2 | from a numbering; converse with parallel darts; induced map | flip(u, port_u(v)) = (v, port_v(u)); degree 1 with two non-stub ports; induced flip is an involution (partner in U on both sides or a stub) | holds | none |
| 1.3 | r′ ≤ r; environments | shortest paths to points at distance ≤ r′ stay in the ball; L(Lk)^k | holds | none |
| 1.4 | C₂ₘ → Cₘ; P₃ → K₂ | port_u(w) = port_φu(φw) on both ends; middle vertex has two neighbours with one image | holds | none |
| 1.5 | accept-all scheme; P with no instance on n vertices | s = 0; the largest accepted size would be ⊤ | holds | N01 |
| 1.6 | K₂ with 3, 8 and "label = larger identifier" | ((8,8,x),(8,8,x)) rejected at 3; ((8,3,x),(8,8,x)) accepted; a claimed second 3 is the star of no instance | holds | none |
| 1.7 | triangle and 6-cycle, one mark | two opposite marks, same environments | holds | N02 |
| 1.8 | triangle, hexagon with [2] | 0 and 2 proper colourings | holds | none |
| 2.1 Checks | four labelled vertices | 16 + 15 + 6 + 1 = 38; 16·8 + 15·16 + 6·32 + 64 = 624 | holds | none |
| 2.2 | pointer cycle; triangle with two marks and no condition 1 | the vertex of largest d would own both cycle edges; accepted | holds | none |
| 2.3 | ray with w = 0; (1, 2, 4) at root and two children | every constant solves; s = (7, 2, 4) | holds | none |
| 2.4 | root, a < b, a′ under a; s = 0 | c = (4, 2, 1, 1), ν = (0, 1, 3, 2); sibling count gives ν(b) = ν(a′) = 2; (0, 1, 1) | holds | none |
| 2.5 | formulas at a child; three small trees | pre(u₁) = pre(v) + 1, pre(u_(j+1)) = post(u_j) + 1, post(u_m) + 1 = post(v); times (0,3),(1,2); (0,5),(1,4),(2,3); (0,5),(1,2),(3,4); (D1)–(D6) as GraphSearchStructure §1.2 words them | holds | none |
| 2.6 | path u–r–v; triangle and 4-cycle with odd S; k = 0, 1 in (c) | σ = (1, 3, 1), ν = (1, 0, 2); 3 odd, 4 not; k = 0 no label, k = 1 label (0, 0, 1, 0) | holds | none |
| 3.1 | identifiers in [5]; path 1–2 with D = path ⊔ {7} | 5 + 20 + 240 = 265 instances, 1449 descriptions, 265·1449 = 383,985; D passes all but connectivity | holds | none |
| 3.2 | triangle and alternating 6-cycle; 4-cycle with equal ports | back port at 0 is 1 on the triangle, 0 on the 6-cycle; identity covers a numbering outside P | holds | none |
| 3.3 | n = 3, 5, 6; crossing at v_(i+1), v_j | indices i ≡ 2 (mod 3) in [2, n − 1]: 1, 1, 2 = ⌊n/3⌋; ports at the new edge 0 and 1 with the labels the old neighbours had (i ≥ 2, j ≤ n − 1); log₂(√⌊n/3⌋ + 1) − 1 ≥ ½ log₂⌊n/3⌋ − 1 | holds | none |
| 3.4 | n = 1, 2, 3, 4 | e² − ne − n²(n − 1) ≤ 0 gives 1, 3.24, 6, 9.21 against 1, 3, 6, 9; (3/2)n^(3/2): 1.5, 4.24, 7.79, 12 | holds | none |
| 3.5 Checks | n = 2²⁰ + 1; even n; X or Y empty | (2/3)·1024.0005 = 682.7 between 4⁴ and 4⁵; 4 > 4 false at 36; the two cases of F as in the table of repairs | holds | none |
| 3.6 | as in the Lean table | as there | holds | none |
| 4.2 | two λ₁, a T_s ignoring λ₁ | two labellings | holds | none |
| 4.3 Comparison | y(s) = 0, y = δ + 1 | (P1) is the inequality at every arrow, also at stubs; (P2), (P3) the equality; weights 1 make closed walks positive, as `IsBellman.isDist` asks | holds | none |
| 4.4 | path r–a–b | flip(a, 0) = (r, 0), flip(b, 0) = (a, 1): port 0 of r and port 1 of a receive | holds | none |
| 4.5 Comparison | counts | M(MB + 1)² ≤ (M + B + 2)⁵; 4 ≤ (M + B + 2)²; 4M²(M + 1) ≤ (M + 2)⁵ | holds | none |
| 4.6, 4.7, 4.8, Examples of Layer 4 | as in the Lean table | as there | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ExpanderGraphs §5.1 | on main, "5.1 Coverings" | yes | `IsCovering`: surjective, bijective on neighbourhoods; composition. Tau Ceti `SimpleGraph.Hom.IsCovering`, `isCovering_iff`, `IsCovering.bijOn_neighborSet`, `IsCovering.comp` in `TauCeti/Combinatorics/SimpleGraph/Covering.lean` |
| 2.3 | GraphSearchStructure §1.1 | on main, "1.1 Ancestors" | yes | `IsAncestor parent`, closure of `parent b = some a` |
| 2.5 | GraphSearchStructure §§1.2 and 2.1 | on main, "1.2 The axioms", "2.1 The parenthesis theorem" | yes | (D1)–(D6) as the route uses them; `IsDFSForest.isAncestor_iff` with pre u ≤ pre v and post v ≤ post u |
| 3.2 | ExpanderGraphs §5.1 | on main | yes | as for 1.4 |
| 3.6 | GraphSymmetryAndCayleyGraphs §9.2 | on main, "9.2 Asymmetry" | yes | `tendsto_card_nontrivialAut_div_card_isoClasses`; "at least half" for large k follows from the limit 0 |

Opened as well, outside the needs lines: SpanningTreesAndShortestPaths §§3.4 and 3.6 on main (`IsBellman.isDist`: V finite, closed walks of positive length positive; shortest-path trees); ExpanderConstructions §§1.1–1.2 on main (involutive rotation maps, `TauCeti.adjCount`, `TauCeti.isSymm_adjCount` in `TauCeti/Combinatorics/Expanders/RotationMap/Basic.lean`); NoPatchRuleByDiagonalizationPartIII at its open head, §1.1 (well-founded relation, nonempty A, exactly one fixed point: the statement the Scope bullet words) and §§1.2–1.4, 2.1–2.3, 6.1, 6.2 under the titles the Scope bullet gives; BooleanCircuitsAndBitArithmetic §3.1 "The unique solution" at its open head; ArithmeticTensorPricesPartII §8.1 (the maps with four darts at each vertex, in its patch rule) and PlanarPricesInPositiveCharacteristic §2.2 with its clause (c) at their open heads. All are on main or earlier in the merge order. NoPatchRuleByDiagonalizationPartIII names this roadmap once, in its scope paragraph, as planned and not as a supplier: no cycle.

Library names opened at the pins: `SimpleGraph.fromRel` (adjacency v ≠ w and r v w ∨ r w v), `completeBipartiteGraph`, `neighborSet`, `deleteEdges`, `Reachable`, `Preconnected`, `Connected`, `edist`, `dist`, `dist_eq_zero_of_not_reachable`, `induce`, `Iso`, `degree`, `neighborFinset`, `IsTree`, `isTree_iff_existsUnique_path`, `Connected.exists_isTree_le`, `cycleGraph`, `Coloring`, `Colorable`, `IsBipartite`, `Free`, `zarankiewicz` (the largest edge count of a K_(s,t)-free subgraph of the complete bipartite graph on `Fin m ⊕ Fin n`; its file and the folder `Extremal/` hold no numerical bound for s = t = 2, so 3.4 duplicates nothing), `sq_sum_le_card_mul_sum_sq`, `Function.Involutive`, `Nat.clog`, `Prefunctor.IsCovering`. Each is in the file the contracts name. Neither pinned library has port maps, environments, verifiers or labelling schemes.

Ownership against open work: searched the roadmaps on main and the open heads for this roadmap's name and objects; the only other statements are the four-port, ℕ-valued forms of NoPatchRuleByDiagonalizationPartIII and PlanarPricesInPositiveCharacteristic §2.2(c), which Scope and ownership names. The package changes only its own folder; `additions.json` is empty and no gap is declared.

Dependency check, output:

    depcheck: 99 roadmaps, 418 edges, 0 problem(s)

Section check, output:

    sections: 0 finding(s) against 498f80a7e6ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Source independence: 13 passages compared with 4 sources, none shared beyond formulas and the conditions of a test (2.1 test and route against Feuilloley2021 lines 323–347 and GoosSuomela2016 lines 392–397; 2.2 and 2.6 against Feuilloley2021 lines 349–361 and GoosSuomela2016 lines 405–412; 3.3 against Feuilloley2021 lines 436–442; 1.5 against GoosSuomela2016 lines 159–194; 3.1 against lines 682–685; 3.6 route against lines 694–726, same steps in other sentences; 1.7 and 3.2 against lines 1013–1035; 2.5 against lines 1063–1067; 3.4 against FurediSimonovits2013 lines 928–944; the docstrings of `ParentTest`, `SumScheme` and `maskEnv` against the formal library's); largest share GoosSuomela2016, 21 of 44 source mentions on the locator lines; contents compared with GoosSuomela2016 (Sections 2–7): independent (Layer 1 draws on its Sections 2, 3 and 7.1, Layer 2 on 5.1, Layer 3 on 6, 7.1, 5.2–5.4 and 6.1 in that order, Layer 4 on none).

Research link: Layers 1–3 state the local certification theory of Göös and Suomela (2016) and Feuilloley (2021): spanning-tree schemes, universal schemes, the logarithmic and quadratic lower bounds. Layer 4 gives the uniquely accepted labellings that the diagonal argument of the OpenAI formal library uses on four-port maps. Rests on the README Summary and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for Layer 4 and 2.3–2.4, which OAI26lib carries at four ports and values in ℕ (the k-port and monoid forms generalise them). Layers 1–3 pass alone: Theory of Computing 12 (2016) and DMTCS 23:3 (2021), read from the articles' headers. Field: graph theory; no author matches.

## Verified sound

- Declarations read: 45 (17 theorems, 28 definitions, structures and abbreviations), each against its README statement and its recorded elaborated type. Targets read: 27 sections with every Check and Example, the Summary, Conventions, Scope and ownership and the contracts.
- Round-1 remarks checked: 10, all repaired (table above); the six passages the repair changed were recomputed.
- Checks tested: 61 read; the hand-computable ones recomputed (tables above); the counts 624 and 383,985 reproduced.
- Locators verified: in GoosSuomela2016, Sect. 2, p. 3; Sect. 2.1 and Definition 2.2, pp. 5–6; Sect. 2.2, p. 6; Table 2, p. 5; Sect. 3, p. 7; Sect. 3.1, p. 8; Sect. 5.1, pp. 11–12; Theorem 5.1, p. 12; Sect. 6 and Theorem 6.1, pp. 17–18; Sect. 7.1 and Theorem 7.1, pp. 25–26; Theorem 7.2, pp. 26–27 (printed pages from the running foot). In Feuilloley2021, Sect. 4.1, pp. 7–8; Sect. 4.2, pp. 8–9; Sect. 4.3 with Figure 4, p. 11. In FurediSimonovits2013, Theorem 3.2 with (3.4), p. 25. In the formal library, every declaration name the README cites for Map.lean (10 names), SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean and SeparatorProgress.lean (56 names) found in its file.
- Sibling and main citations checked: 5 on needs lines and 14 further sections in 9 roadmaps.
- Filed text: 13 sections compared; departures: none. (§10(a) of the filed text, board issue 40836, is carried as the citation of NoPatchRuleByDiagonalizationPartIII §1.1, which has its hypotheses and conclusion; its citation of BooleanCircuitsAndBitArithmetic follows that text to §3.1; §9(b) "with any inputs" is stated with nonempty input sets, without which the filed inequality fails at X empty, r = 0, n = 37; §13 is stated for every sum scheme with the filed form for rows beside it; the status of §9(c), an outline, is carried in 3.6 and the Conventions.)

## Not verifiable

- The Checks that report a random or exhaustive family (540, 480, 320, 720, 504, 168, 1,982 and 103,156 cases, and the exhaustive Checks of 2.2) were not rerun; the samples are not given. The statements they illustrate were checked on the hand instances above.
- No Lean was elaborated in this pass: the types compared are the recorded ones.
- That the cited declarations of the formal library prove what their names suggest: the files were read as text; names and the shapes of the definitions were confirmed, not the proofs.
- Feuilloley2021, Sect. 2, p. 4 and Sect. 3 with Definitions 2–6, pp. 5–7, were not reopened in this round; round 1 read them.

## Source issues

- **Misprint** in Feuilloley2021 at Section 4.2, p. 9: the source says the distances in the spanning-tree certificates lie between 1 and n; it should be between 0 and n − 1, the root having distance 0; affects nothing.
- **Gap** in GoosSuomela2016 at Theorem 6.1, proof, p. 17: the source says a nontrivial automorphism of the glued graph must swap the two copies, by construction; it should be argued, for instance from the bridges of the joining path having at least k vertices on each side; affects the proof.

## For the human reviewers

- **Licence.** `ParentTest`, `read`, `RowCheck`, `SumCheck`, `NameCheck`, `SumScheme`, `maskEnv`, `BlockSystem.Test` of `Suggested.lean` follow, with k ports and a monoid, `Parent.Test`, `read`, `Check`, `CountCheck`, `NameCheck`, `SumScheme`, `mask`, `Test` of openai/math (SeparatorTree.lean, SeparatorSpec.lean, SeparatorBlock.lean).
- **Licence.** `sources.toml` records OAI26lib, a company's public repository, with the class author-page; the README states Apache License 2.0; the repository's licence file was not opened in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "548aab79dd4779296050e20b0a4e7840b1180965", "job": "RT-LocalCertificationOfGraphProperties~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
