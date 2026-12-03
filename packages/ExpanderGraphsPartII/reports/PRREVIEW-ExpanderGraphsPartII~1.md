# Review of ExpanderGraphsPartII (pull request #3460 at 6e21155)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all repairable by edits. The two headline statements are true as stated (both recomputed below), but the pairing-model headline of 3.2 is not proved by the source it cites and has no route; the pinned Tau Ceti already has perfect matchings with their count, and ExpanderConstructions on main already owns the graph of an involution of `V × P` with its symmetric adjacency counts, so 3.2 restates both; and Layer 1 names several of its results by topic instead of stating them. There are five small corrections and three format notes, and three points for the human reviewers (an unpublished dissertation as principal source, and Lean text taken from the author's own public repository).

## R01 (P2) — The pinned Tau Ceti already defines perfect matchings as fixed-point-free involutive permutations and counts them, so `IsPerfectMatching` and the sample-space lemma of 3.2 restate the library, and "From Tau Ceti: None" is false

A new roadmap cites what Tau Ceti has; an implementer who follows `Suggested.lean` would build a second copy of an existing API. At the pin, `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean` has `TauCeti.IsPerfectMatching` (line 97, the same two conditions; the roadmap's definition is equivalent to it by `Iff.rfl`, checked), the subtype `TauCeti.PerfectMatching α` with its `Fintype` instance (lines 129–134), `TauCeti.even_card_of_nonempty_perfectMatching` (line 533) and `TauCeti.card_perfectMatching` (line 619: a type with `2m` elements has `(2m − 1)‼` perfect matchings). The statement of `allPairings_nonempty_iff` follows from the last two in eight lines (I elaborated that proof against the pin).

The smallest change: delete the local `IsPerfectMatching`, import `TauCeti.Combinatorics.Enumerative.PerfectMatching` and use `TauCeti.IsPerfectMatching` (or take the sample space to be `TauCeti.PerfectMatching (Fin N × Fin D)`); move the nonemptiness statement from `Suggested.lean` to the README as a consequence of the two library theorems; and replace "None" under "From Tau Ceti" (README line 146) by these four declarations. The sample space then has the explicit size `(ND − 1)‼`, which is worth saying in 3.2.

## R02 (P2) — The graph of a matching of the half-edges `[N] × [D]` is an involutive rotation map, an object ExpanderConstructions on main owns together with the symmetry and constant row sums of its adjacency counts

Two roadmaps would own one object. ExpanderConstructions (on main), Conventions and 1.1, defines a regular multigraph with loops as an involutive `R : V × P → V × P`, defines `adjCount R v w` as the number of ports `i` with `(R (v, i)).1 = w`, and has as an API item of 1.1 that for involutive `R` the matrix `adjCount R` is symmetric with every row sum `Fintype.card P`. With `V = Fin N`, `P = Fin D`, `R = σ`, the adjacency matrix of `pairingGraph N D σ` is `adjCount σ` entry by entry (both count the `p` with `p.1 = u` and `(σ p).1 = v`), so `pairingGraph_adjacencyMatrix_isSymm` and the out-degree half of `pairingGraph_isRegularOfDegree` are that item. The same roadmap's scope section also records that a rotation map without fixed points is a `TauCeti.SerreGraph`. The README (line 34) compares its carrier only with the matrix convention of ExpanderGraphs and the arrow families of DirectedMatrixTreeAndBEST, and does not mention this one, which is the closest.

The smallest change: in 3.2 say that the pairing-model graph of `σ` is the multigraph of the rotation map `σ` in the sense of ExpanderConstructions 1.1, cite that section for the symmetry and the row sums, and keep here only what is new: the identification of the adjacency matrix of `pairingGraph N D σ` with `adjCount σ`, the in-degree statement for an arbitrary permutation, the sample space and the expansion theorem. ExpanderConstructions is on main, so the citation is downward. If the directed carrier of Layer 1 is kept for 3.1 (where the graph is not symmetric and the right degrees vary, so a rotation map does not apply), one sentence in Layer 1 saying so settles the ownership.

## R03 (P2) — The source cited for 3.2 states the theorem without proof and without fixing a model, and its bipartite argument does not transfer to the pairing model, so the headline has neither a proof source nor a route

An implementer is told to "follow Ref [2, Theorem 4.2]" and will find nothing to follow. In Vadhan's notes, Theorem 4.2 (printed p. 49; its text, lines 37–39) is stated for "a random D-regular undirected graph" with no model; line 42 says a simpler bipartite theorem is proved instead, and the proof at lines 51–98 is of Theorem 4.4, where the `KD` right endpoints are independent and failure needs `2K` repeats. In the pairing model that count is wrong for this target: if `S` spans a path on `s` vertices, the `Ds` half-edges of `S` already have `s − 2` repeated endpoints, and `|N(S)| = (D − 1)s + 2`, with no unlikely event at all. A union bound over all `S` on "at least 1.01s repeats" therefore fails (it would need `(N/s)^s (s/N)^{0.505 s}` to be small).

The statement itself is true as written, with the `N₀` the README adds; I checked it as follows, and the smallest change is to put a route of this kind (or a source that proves the non-bipartite case, with its locator) into 3.2 and to say that [2] supplies the statement only. For `S` of size `s ≤ αN`, write `t` for the number of edges inside `S`, `c` for the number of vertices of `S` meeting such an edge, `k` for the number of components of `G[S]` on those vertices, `y = t − c + k` for its cyclomatic number and `r` for the repeats among endpoints outside `S`. Then `Ds − |N(S)| = c − 2k + 2y + r = b + y − k` with `b = t + r` the number of exposed pairs landing in `S` or on a vertex already seen, each of conditional probability at most `(D + 1)s/(N − 2s)`. Failure (`Ds − |N(S)| > 1.01s`) forces either `b > 1.005s`, whose expected number of sets is at most `[C (s/N)^{0.005}]^s` (and `O(1/N)` for `s < 200`, since then `b ≥ s + 1`), or `y − k > 0.005s`, which gives a set `U` of `u ≤ s` vertices spanning at least `u + max(1, 0.005u)` edges, again with expected number `O(1/N) + Σ [C (u/N)^{0.005}]^u`. Both sums tend to `0` for `α` small in terms of `D`. Small case: `N = 2`, `D = 3` has 15 matchings; the 6 with a triple edge give `|N({v})| = 1 < 1.99` and the other 9 give `2`, so the proportion is `9/15`, and the failing configurations have probability of order `1/N`, which is why `N₀` cannot be dropped.

## R04 (P2) — Layer 1.3 names its results by topic ("develop the relationship between…", "establish the fundamental properties of this matrix") and gives no statement, so nothing fixes what the layer proves

A layer is complete when its statements are proved; here there are none to prove, and the one definition has a convention the README does not state. In 1.3 (lines 65–72) the items are "adjacency matrix row sums and out-degree", "column sums and in-degree", "regularity and the corresponding matrix properties", and "the fundamental properties" of the random-walk matrix. The statements that the Lean definitions make true, which I checked on the definitions, are: for every `u : V` the `u`-th row sum of the adjacency matrix is the out-degree of `u` and the `u`-th column sum its in-degree (for `u` outside `G.vertices` both are `0`, by `edgesValid`); the random-walk matrix as defined, with `1` on the diagonal of a zero row, is row-stochastic for every multidigraph; and it is doubly stochastic when `G` is regular of some degree `r` (for `r ≥ 1` a vertex column sums to `r/r = 1` and a non-vertex column to its diagonal `1`; for `r = 0` it is the identity).

The smallest change: replace the four topic lines by these statements (or the ones intended), with their hypotheses. The same applies, more lightly, to the last item of 1.2 ("the distinction … is important"), which is a remark and not a target.

## C01 — "Regular" is described as in-degree equal to out-degree at each vertex, which is the balanced condition, not regularity

The Conventions (line 19) and 1.1 (line 46) say regular digraphs "have equal in-degree and out-degree at every vertex". Read literally this holds for the digraph on `{a, b}` with arcs `a → b`, `b → a`, `a → a` (degrees 2, 2 at `a` and 1, 1 at `b`), which is not regular; `MultiDiGraph.isRegularOfDegree` correctly asks that all in- and out-degrees equal one `r`. Say "all in-degrees and all out-degrees are equal to one number `r`".

## C02 — Vertex expansion is attributed to [2, Def 4.1] "in terms of outgoing neighbourhoods", but that definition uses the in-neighbourhood

In Layer 2 (line 87). Vadhan's Definition 4.1 (notes, printed p. 48, text lines 20–21; the same in the published monograph) takes `N(S)` to be the tails `u` of edges `(u, v)` with head `v ∈ S`. With the README's convention that `(u, v)` runs from `u` to `v`, the definition here is that of the reversed digraph. The two agree on symmetric multidigraphs, so 3.2 is unaffected; for 3.1 the direction is the one of [2, Def 4.3]. One clause saying that the orientation is reversed relative to [2] would do.

## C03 — The Summary does not say where ExpanderGraphs stops, though the roadmap is named its Part II and consumes nothing from it

A reader cannot place the roadmap. ExpanderGraphs on main is about edge expansion and spectra of finite simple graphs, treats multigraphs only as symmetric `ℕ`-valued matrices, has `G(n, p)` as its only random model, and lists random regular graphs in the configuration model under what lies beyond it; vertex expansion, bipartite left-regular multigraphs and the pairing model start here. A sentence to that effect in the Summary (and, in line 34, a reason why arrow families do not serve: the sentence there argues only against matrices) would settle it.

## C04 — `Suggested.lean` carries definitions that no statement in the file uses

`MultiDiGraph.regular`, `cut`, `eST`, `neighbourhood_as_multiset`, `neighbourhoodOfSet_as_multiset` and `randomWalkMatrix` occur in no theorem of the file, and `allM n r` is `Finset.univ` (`simp [allM]` proves it), so `allGraphs` could be the image of `Finset.univ`. The file is meant to hold the headline statements and the definitions they need; these belong in the README as the definitions of 1.2 and 1.3, or need a statement that uses them (R04 would supply two for `randomWalkMatrix`).

## C05 — 1.4 promises that degrees agree, and the Lean statement gives only the transfer of regularity

In 1.4 (line 80) "degree of simple graph and simple graph treated as a multidigraph are the same"; `SimpleGraphtoMultiDiGraph_isRegularOfDegree` states only that `d`-regularity transfers. The pointwise statement (in- and out-degree of `v` both equal `G.degree v`; on `K₂` both are `1`) is the stronger and more useful target; state it in the README, or weaken the README sentence to match.

## N01 — The README uses `$…$` TeX in lines 17, 21 and 119–125; the house style is Unicode, with code spans for formulas.

## N02 — Most Lean names of `Suggested.lean` (all of `MultiDiGraph.*`, `vertexExpander`, the bipartite predicates) are not named in the README, the two theorems of 1.4 have no docstring, and "From Mathlib" lists areas, not declarations (the ones used are `SimpleGraph.Dart`, `SimpleGraph.adjMatrix`, `SimpleGraph.IsRegularOfDegree`, `Matrix.IsSymm`, `Equiv.Perm`).

## N03 — The "Formalisation principles" section and phrases such as "left to the implementing agent", "provides a starting point" and "sanity lemmas (… contributors may restructure)" describe process, not mathematics; a README is timeless and every item sits in a layer.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 degrees, regularity | arcs `a→b, b→a, a→a` | degrees (2,2),(1,1): in = out everywhere; Lean `isRegularOfDegree r` false for all `r` | Lean right, prose loose | C01 |
| 1.2 neighbourhoods | double arc `a⇒b` | set neighbourhood size 1, multiset size 2; `N(∅) = ∅` | consistent | C04 (unused defs) |
| 1.3 adjacency, walk matrix | double arc `a⇒b`; `u ∉ vertices` | `A(a,b) = 2` = out-degree of `a`; row `b` zero, walk matrix puts 1 on diagonal; non-vertex row and column 0 | definitions sound, no statement in README | R04 |
| 1.4 adjacency comparison | `K₂`, edgeless graph | darts `(a,b),(b,a)`: matrix `[[0,1],[1,0]]` both sides; edgeless: 0 both sides | true; not closed by `simp`/`rfl` | none |
| 1.4 regularity transfer | `K₂`, `d = 1` | out-degree = in-degree = 1 at both vertices | true | C05 |
| Layer 2 `vertexExpander` | `S = ∅`; `K < 1`; triple edge on 2 vertices | `0 ≤ 0`; vacuous for `K < 1`; `|N({v})| = 1 < 1.99` fails | matches [2, Def 4.1] up to orientation | C02 |
| Layer 2 bipartite expander | `Ω n r M` | left part `{i | ↑i < n}` of size `n`, `2n` vertices, arcs left→right only, left out-degree `r` | witnesses `n, r` exist for every `M` | none |
| 3.1 `bipartite_vertex_expanders_exist` | `r = 2`; `n = 1, r = 3`; general | `A = 0`: ratio 1; `K ≈ 0.0006 < 1`: ratio 1; failure ≤ `Σ (e³r⁴k/(4n))^k ≤ Σ 4^{-k} = 1/3`; `Ω` injective for `n ≥ 1`, `#allGraphs = n^{rn}` | true, agrees with [3, Thm 31] | none |
| 3.2 regularity of pairing graph | `N=1, D=2`, swap and identity | swap: one loop, two arcs, degrees 2 = D; identity: degrees 2 | true for every permutation | R02 |
| 3.2 symmetry | `N=2, D=1` swap; 3-cycle on `N=3, D=1` | `[[0,1],[1,0]]`; 3-cycle: `A(0,1)=1 ≠ A(1,0)=0`, so the matching hypothesis is used | true | R02 |
| 3.2 nonemptiness | `(N,D) = (0,3), (1,1), (2,1), (3,1)` | nonempty (empty permutation), empty, swap, empty; parities even, odd, even, odd | true; follows from two Tau Ceti theorems | R01 |
| 3.2 `random_regular_graphs_expand` | path in `S`; `N=2, D=3`; two-case first-moment bound | `(D−1)s + 2 ≥ (D−1.01)s`; 9 of 15 matchings good; both expected counts → 0 | true with `N₀`; unsupported by [2] | R03 |

- Source locators checked against the text: 5 ([2] Def 4.1, Thm 4.2, Thm 4.4 with proof; [3] Def 27, Thm 31), all at the cited numbers. Sampled targets 1.1–1.4 carry no locator.
- Library declarations opened at the pin: `TauCeti.IsPerfectMatching` (line 97), `TauCeti.PerfectMatching` (129), `TauCeti.even_card_of_nonempty_perfectMatching` (533), `TauCeti.card_perfectMatching` (619) in `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean`; `TauCeti.SerreGraph` (`TauCeti/Combinatorics/Graph/Serre/Basic.lean` line 42); Mathlib `Graph` (`Mathlib/Combinatorics/Graph/Basic.lean` line 90), `Digraph` (`Mathlib/Combinatorics/Digraph/Basic.lean` line 48).
- Cross-roadmap citations resolved: the README cites ExpanderGraphs and DirectedMatrixTreeAndBEST as comparisons only; both are on main and say what the README attributes to them (multigraphs as `ℕ`-valued matrices; arrow families).
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No `*Needs:*` lines exist.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 theorems); single `import Mathlib`, no `set_option`, no sorried data. `#print allGraphsH` shows `↑r - 2` in `ℝ` and the left part `{i | ↑i < n}`. All 35 signatures compared with the README; no lost binder.
- One-tactic probe: none of the 7 theorems closes by `simp` with the definitions unfolded or by `rfl`; `allM n r = Finset.univ` does.
- Headline theorems: 3.1 (Theorem 31) and 3.2 (the pairing-model theorem); both are stated in `Suggested.lean`, none is unstatable.
- No change outside the roadmap folder.

Overlap check: read ExpanderGraphs, ExpanderConstructions, DirectedMatrixTreeAndBEST (main), ExpanderWalksAndCodes, ExpanderCodes (open); the multigraph of an involution of `V × P` with its adjacency counts is shared with ExpanderConstructions 1.1, which is the owner (R02); vertex expansion as a definition, the left-regular bipartite model and the pairing sample space have no other owner (ExpanderWalksAndCodes 2.4 states Tanner's bound with the neighbourhood written inline, ExpanderCodes leaves vertex expansion out of scope).

Source independence: 8 passages compared with 2 sources; the README prose shares none; the docstrings and declarations of Layers 1 to 3.1 of `Suggested.lean` are those of the listings in [3] (the pull-request author's own text); largest share [3], 4 of 7 locators; contents compared with [3]: Layers 1, 2, 3.1 correspond to §§3.3–3.4, §4.1, §5.1 in the same order, an order the definitions force, with 3.2 having no counterpart and §§3.1–3.2, 4.2–4.4, 5.2 unused: independent.

Research link: 3.1 and 3.2 are the probabilistic existence theorems for vertex expanders in Vadhan's pseudorandomness notes (Theorems 4.4 and 4.2); ExpanderGraphs on main names random regular graphs in the configuration model as the starting point for Friedman's theorem. Rests on [2] and on the ExpanderGraphs README.

## Not verifiable

- Whether [3] proves Theorem 31 completely: its Lemma 30 is recorded there as unformalised (text line 1316); I checked the statement by the bound above, not the source's informal proof line by line.

## Source issues

- none

## For the human reviewers

- Scope: the principal source of 3.1 (Definition 27, Theorem 31) is reference [3], the pull-request author's abridged MSc dissertation, unpublished and hosted in their own GitHub repository; it adapts Vadhan's Theorem 4.4.
- Licence: the declarations of Layers 1 to 3.1 in `Suggested.lean` agree in names, binders and bodies with the public repository `sjh227/LeanExpanderGraph` (listings in [3], e.g. `Ω`, `isBipartiteVertexExpander`); it is the author's own, and I did not read its licence.
- Scope: the README (line 25) asks implementers to reuse results from LeanExpanderGraph, which is neither a pinned library nor a roadmap; whether that code may be ported into Tau Ceti is a licence decision.
