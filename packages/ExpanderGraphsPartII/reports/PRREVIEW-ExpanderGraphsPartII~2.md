# Review of ExpanderGraphsPartII (pull request #3460 at 636cd02)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason that is not mathematical: the last commit adds four `.DS_Store` files outside the roadmap folder. The mathematics of the four earlier findings is repaired: the perfect matchings are now the library's, the pairing graph is tied to the rotation maps of ExpanderConstructions, and the new proof route for 3.2 is correct (I recomputed every step and constant). There are ten small corrections and three format notes, none blocking, and four points for the human reviewers.

## R01 (P2) — The pull request now adds four `.DS_Store` files outside the roadmap folder

A roadmap pull request changes its own folder only; these are macOS Finder files, binary, and one of them is 243 kB. The commit `636cd02` adds `.DS_Store`, `.github/.DS_Store`, `Completed/.DS_Store` and `TauCetiRoadmap/.DS_Store` (`git diff --stat origin/main...HEAD` lists them; none is on main). The head the previous review read had no change outside the folder.

The smallest change: remove the four files from the branch (`git rm --cached` each, then commit).

## C01 — "Regularity is equivalent to constant row and column sums" (1.3) is true only for the rows and columns of vertices of the graph

In 1.3, line 70. In `Suggested.lean` the adjacency matrix is indexed by the whole type `V`, while `isRegularOfDegree` quantifies over `G.vertices`. Take `V = Fin 2`, `vertices = {0}` and one loop at `0`: the graph is regular of degree 1 and the row sums are `(1, 0)`. Say "every row and every column indexed by a vertex of `G` has sum `r`" (or state it for `vertices = Finset.univ`).

## C02 — The random-walk matrix of 1.3 still has no statement

Line 73 keeps "Establish the fundamental properties of this matrix, particularly for regular directed graphs", and the README does not give the convention of the Lean definition (a zero row gets `1` on the diagonal). The statements the definition makes true: it is row-stochastic for every multidigraph, and doubly stochastic when `G` is regular of some degree. Replace the sentence by these (or by the ones intended) and state the zero-row convention.

## C03 — The note added to Layer 2 says that [2, Def 4.1] has an error and that its orientation is reversed "relative to [2]"

Line 88. Vadhan's Definition 4.1 is not in error: it takes `N(S)` to be the tails of edges whose head is in `S`, a convention. What is meant is that this roadmap's neighbourhood is the outgoing one, so its definition is that of [2, Def 4.1] for the reversed digraph, and the two agree on symmetric multidigraphs. Write that.

## C04 — Three sentences of 3.2 describe the text before the route was added

Line 116 says the result is established "following Ref [2, Theorem 4.2]" and line 97 calls it the principal reference, while line 129 says that [2] supplies the statement only. Line 188 lists "nonemptiness of the sample space" among the sanity lemmas of `Suggested.lean`, which no longer states it, and says "the proof strategy is left to the implementing agent" below a complete route. Line 125 says twice that the sample space is nonempty exactly when `ND` is even. Bring the three in line with line 129 and with the file.

## C05 — The two statements added to `Suggested.lean` ask an implementer for nothing

`pairingGraph_adjacencyMatrix_apply` holds by `rfl` (checked on a copy of the file), and `pairingGraph_inDegree` is the second half of `pairingGraph_isRegularOfDegree`, which is stated two declarations above for every permutation (one `exact` from it closes it). The comparison they stand for, that the adjacency matrix of the pairing graph is `adjCount σ` of ExpanderConstructions 1.1, cannot be written in Lean at the pins, since `adjCount` is not in Tau Ceti. Either mark the first as a sanity check that fixes the convention and drop the second, or keep both facts in the README only, as items (i) and (ii) of line 122 already do.

## C06 — "From Tau Ceti" names a module and one definition, but the README uses two theorems of that module

Line 125 asserts that the sample space is nonempty exactly when `ND` is even and then has `(ND − 1)‼` elements. These are `TauCeti.even_card_of_nonempty_perfectMatching` and `TauCeti.card_perfectMatching` (both in `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean`); name them in the contract, with `TauCeti.PerfectMatching` if the subtype is meant as the sample space.

## C07 — The Summary still does not say where ExpanderGraphs stops

Unchanged from the previous review. ExpanderGraphs on main treats edge expansion and spectra of simple graphs, multigraphs only as symmetric `ℕ`-valued matrices, and `G(n, p)` as its only random model; vertex expansion, left-regular bipartite multigraphs and the pairing model start here. One sentence in the Summary would place the roadmap. Line 34 now explains the choice against rotation maps and matrices; it still gives no reason against the arrow families of [5].

## C08 — `Suggested.lean` still carries definitions no statement uses

Unchanged: `MultiDiGraph.regular`, `cut`, `eST`, `neighbourhood_as_multiset`, `neighbourhoodOfSet_as_multiset` and `randomWalkMatrix` occur in no theorem, and `allM n r` is `Finset.univ`. They belong in the README as the definitions of 1.2 and 1.3, or need a statement that uses them.

## C09 — 1.4 still promises that degrees agree, and the Lean statement gives only the transfer of regularity

Unchanged (line 81). State in the README that the in- and out-degree of `v` both equal `G.degree v`, or weaken the sentence to what `SimpleGraphtoMultiDiGraph_isRegularOfDegree` says.

## C10 — The description does not name the roadmap's suppliers

The description gives the three layers and nothing else. Since this head the roadmap consumes ExpanderConstructions (Conventions and 1.1, the involutive rotation map and `adjCount`) and the perfect-matching file of Tau Ceti; a sentence saying that it is a new roadmap with these two suppliers, and that ExpanderGraphs and DirectedMatrixTreeAndBEST are compared with but not consumed, would be right.

## N01 — The route of 3.2 (lines 129–186) is written in `$…$` and `$$…$$` TeX; the house style is Unicode, with code spans or indented blocks for formulas. The code spans of lines 21 and 120–127 contain TeX commands (`\to`, `\times`, `\sigma`, `\ge`, `\alpha`), which are displayed literally. The case lines of Steps 3 and 4 and the milestones M0–M5 have no list markers and run together as one paragraph.

## N02 — `pairingGraph_adjacencyMatrix_apply` and `pairingGraph_inDegree` have no docstring; most Lean names of the file are still not named in the README, and `pairingGraph N D σ`, `adjCount σ` in line 122 are not in code font; the ExpanderConstructions contract stands under "From Tau Ceti" although it is a roadmap (a heading "From TauCetiRoadmap.ExpanderConstructions" would hold it); "From Mathlib" still lists areas, not declarations.

## N03 — "Formalisation principles", "left to the implementing agent", "provides a starting point", "Milestones for the implementer" and "sanity lemmas (… contributors may restructure)" describe process; a README is timeless.

## Previous findings

- R01 — repaired: the local definition and `allPairings_nonempty_iff` are gone, `allPairings` filters by `TauCeti.IsPerfectMatching`, the import is added; the contract names the module and the definition only (C06).
- R02 — repaired: Layer 1 says why the directed carrier is kept for 3.1, and 3.2 says the graph of σ is "the multigraph of the rotation map σ in the sense of ExpanderConstructions [6, 1.1]", symmetry and row sums taken from there.
- R03 — repaired: 3.2 says "[2] supplies the statement only" and gives a five-step route (exposure, deficiency identity, dichotomy, two union bounds, summation), which I recomputed; three older sentences now disagree with it (C04).
- R04 — partly repaired: 1.3 now states row sum = out-degree, column sum = in-degree and the regularity equivalence (C01); the random-walk matrix still has "Establish the fundamental properties of this matrix" (C02).
- C01 — repaired: "there exists some `r` such that in-degree = `r` and out-degree = `r` at every vertex".
- C02 — partly repaired: the added note is garbled (C03).
- C03, C04, C05 — not repaired: C07, C08, C09.
- N01 — partly repaired, and the new route adds far more TeX (N01). N02 — partly repaired (docstrings in 1.4). N03 — not repaired.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 regularity (new wording) | arcs `a→b, b→a, a→a` | degrees (2,2),(1,1): no single `r`; excluded by the new wording, as by `isRegularOfDegree` | prose = Lean | none |
| 1.3 row and column sums | double arc `a⇒b`; `u ∉ vertices` | row `a` = 2 = out-degree, column `b` = 2 = in-degree; non-vertex row 0 = out-degree 0 | true for every `u : V` | none |
| 1.3 regularity ⟺ constant sums | `V = Fin 2`, `vertices = {0}`, loop at 0 | regular of degree 1; row sums (1, 0) | true on vertex rows only | C01 |
| `allPairings` with `TauCeti.IsPerfectMatching` | `(N,D) = (2,3), (1,2), (0,3), (1,1)` | sizes 15 = 5‼, 1 = 1‼, 1, 0; parity of `ND` even, even, even, odd | agrees with line 125 | C06 |
| `pairingGraph_adjacencyMatrix_apply` | `N=2, D=1`, swap | both sides `[[0,1],[1,0]]`; equals `adjCount σ` (ports `i` with `(σ(u,i)).1 = v`) | true by `rfl` | C05 |
| `pairingGraph_inDegree` | 3-cycle on `N=3, D=1`; identity on `N=1, D=2` | in-degrees 1, 1, 1 and 2 | true for every permutation; half of regularity lemma | C05 |
| 3.2 Step 0(a) | `ND = 4, m = 1`; `ND = 6, m = 2` | 1 of 3 matchings = `1/(ND−1)`; `1/(5·3)` = 1 of 15; each ≤ `(ND−2m)^{-m}` | true | none |
| 3.2 Step 1 identity | `N=2, D=3, S={v}`: triple edge; loop + edge; path on `s` vertices | `t=0,r=2,c=0`: 1; `t=1,r=0,c=1`: 2; `t=s−1,c=s,r=0`: `(D−1)s+2` | `\|N(S)\| = Ds−2t−r+c` holds | none |
| 3.2 Step 3 | general | bad-step probability ≤ `(Ds+(D−1)Ds)/(ND−2Ds) = Ds/(N−2s)`; expected count `(ea)^s·as/N` and `[e·a^{1.005}x^{0.005}]^s` | as stated | none |
| 3.2 Step 4 | `u = 1, D = 3`; general | `m_1 = 2 > 3/2`: probability 0; bound `[(2/3)eDu/N]^m ≤ (eDu/N)^m`; counts `(e²D)^u·eDu/N`, `[e²D(eD)^{0.005}x^{0.005}]^u` | as stated | none |
| 3.2 Step 5 | constants | `e·a^{1.005} = C` exactly; `ρ ≤ C/(2C) = 1/2`; `Σ sρ^s ≤ 2`; `Σ_{s≤199} s = 19900 ≤ 2·10⁴` | failure ≤ `(K₁+K₂+4/α)/N` | none |
| `random_regular_graphs_expand` | `N=2, D=3` | 9 of 15 matchings good; statement unchanged, now supported by the route | true with `N₀` | none |

The rows for the untouched statements stand as in the previous review, of `6e21155`.

- Source locators checked against the text: 3 ([2] Def 4.1, Thm 4.2, Thm 4.4 with its proof; Vadhan cs225 Chap4 lines 20–21, 37–39, 48–60), for the changed sentences of Layer 2 and 3.2.
- Library declarations opened at the pin, in `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean`: `TauCeti.IsPerfectMatching`, `TauCeti.even_card_of_nonempty_perfectMatching`, `TauCeti.card_perfectMatching`. `adjCount` is in no file of the pinned Tau Ceti.
- Cross-roadmap citations resolved: ExpanderConstructions, Conventions and 1.1, on main: rotation map `R : V × P → V × P`, `adjCount R v w` = number of ports `i` with `(R (v, i)).1 = w`, symmetric with row sums `Fintype.card P` for involutive `R`; fixed points are half-loops. As the README says.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (8 theorems); `import Mathlib` and one `TauCeti.*` module that exists at the pin; no `set_option`, no sorried data. `#check` of the changed declarations compared with the README: no lost binder.
- One-tactic probe of the two added theorems: `rfl` closes the first, `exact (pairingGraph_isRegularOfDegree N D σ v (by simp [pairingGraph])).2` the second.
- Outside the folder: four `.DS_Store` files (R01).

Overlap check: read ExpanderConstructions, ExpanderGraphs, DirectedMatrixTreeAndBEST (main), ExpanderWalksAndCodes, ExpanderCodes (open); the multigraph of an involution of `V × P` with its adjacency counts is owned by ExpanderConstructions 1.1 and is now cited from 3.2 and Layer 1; nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source ([2]), none shared beyond a five-word quotation of Theorem 4.2; the route of 3.2 is not that of [2, Theorem 4.4] (other events, an exposure of the matching, two cases); largest share [3], 4 of 9 locators; no layer added, removed or reordered, so the arrangement stands as in the previous review.

Research link: 3.1 and 3.2 are the probabilistic existence theorems for vertex expanders in Vadhan's pseudorandomness notes (Theorems 4.4 and 4.2); ExpanderGraphs on main names random regular graphs in the configuration model as the starting point for Friedman's theorem. Rests on [2] and on the ExpanderGraphs README.

## Not verifiable

- Whether [3] proves Theorem 31 completely (untouched; as in the previous review).

## Source issues

- none

## For the human reviewers

- Scope: the principal source of 3.1 (Definition 27, Theorem 31) is reference [3], the pull-request author's abridged MSc dissertation, unpublished and hosted in their own GitHub repository; it adapts Vadhan's Theorem 4.4.
- Scope: the README (line 129) says no published proof of the 3.2 headline in the pairing model was located; its route is the roadmap's own, and [2] states the theorem without a model or a proof.
- Licence: the declarations of Layers 1 to 3.1 in `Suggested.lean` agree in names, binders and bodies with the public repository `sjh227/LeanExpanderGraph`; it is the author's own, and I did not read its licence.
- Scope: the README (line 25) asks implementers to reuse results from LeanExpanderGraph, which is neither a pinned library nor a roadmap; whether that code may be ported into Tau Ceti is a licence decision.
