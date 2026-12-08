# Review of ExpanderGraphsPartII (pull request #3460 at 3ea0a21)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the four `.DS_Store` files are gone and the pull request again changes only its own folder, whose three files are byte for byte those the previous review read. No finding remains. The ten small corrections and three format notes of the previous review are unanswered and are written again below; none blocks. Four points are left for the human reviewers (the unpublished principal source of 3.1, the roadmap's own proof route for 3.2, and two licence questions about the author's Lean repository).

## C01 — "Regularity is equivalent to constant row and column sums" (1.3) is true only for the rows and columns of vertices of the graph

In 1.3, line 70. In `Suggested.lean` the adjacency matrix is indexed by the whole type `V`, while `isRegularOfDegree` quantifies over `G.vertices`. Take `V = Fin 2`, `vertices = {0}` and one loop at `0`: the graph is regular of degree 1 and the row sums are `(1, 0)`. Say "every row and every column indexed by a vertex of `G` has sum `r`" (or state it for `vertices = Finset.univ`).

## C02 — The random-walk matrix of 1.3 has no statement

Line 73 says "Establish the fundamental properties of this matrix, particularly for regular directed graphs", and the README does not give the convention of the Lean definition (a zero row gets `1` on the diagonal). The statements the definition makes true: it is row-stochastic for every multidigraph, and doubly stochastic when `G` is regular of some degree. Replace the sentence by these (or by the ones intended) and state the zero-row convention.

## C03 — The note in Layer 2 says that [2, Def 4.1] has an error and that its orientation is reversed "relative to [2]"

Line 88. Vadhan's Definition 4.1 is not in error: it takes `N(S)` to be the tails of edges whose head is in `S`, a convention. What is meant is that this roadmap's neighbourhood is the outgoing one, so its definition is that of [2, Def 4.1] for the reversed digraph, and the two agree on symmetric multidigraphs. Write that.

## C04 — Three sentences of 3.2 describe the text before the route was added

Line 116 says the result is established "following Ref [2, Theorem 4.2]" and line 97 calls it the principal reference, while line 129 says that [2] supplies the statement only. Line 188 lists "nonemptiness of the sample space" among the sanity lemmas of `Suggested.lean`, which does not state it, and says "the proof strategy is left to the implementing agent" below a complete route. Line 125 says twice that the sample space is nonempty exactly when `ND` is even. Bring the three in line with line 129 and with the file.

## C05 — Two statements of `Suggested.lean` ask an implementer for nothing

`pairingGraph_adjacencyMatrix_apply` holds by `rfl`, and `pairingGraph_inDegree` is the second half of `pairingGraph_isRegularOfDegree`, which is stated two declarations above for every permutation (one `exact` from it closes it). The comparison they stand for, that the adjacency matrix of the pairing graph is `adjCount σ` of ExpanderConstructions 1.1, cannot be written in Lean at the pins, since `adjCount` is not in Tau Ceti. Either mark the first as a sanity check that fixes the convention and drop the second, or keep both facts in the README only, as items (i) and (ii) of line 122 already do.

## C06 — "From Tau Ceti" names a module and one definition, but the README uses two theorems of that module

Line 125 asserts that the sample space is nonempty exactly when `ND` is even and then has `(ND − 1)‼` elements. These are `TauCeti.even_card_of_nonempty_perfectMatching` and `TauCeti.card_perfectMatching` (both in `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean`); name them in the contract, with `TauCeti.PerfectMatching` if the subtype is meant as the sample space.

## C07 — The Summary does not say where ExpanderGraphs stops

ExpanderGraphs on main treats edge expansion and spectra of simple graphs, multigraphs only as symmetric `ℕ`-valued matrices, and `G(n, p)` as its only random model; vertex expansion, left-regular bipartite multigraphs and the pairing model start here. One sentence in the Summary would place the roadmap. Line 34 explains the choice against rotation maps and matrices; it gives no reason against the arrow families of [5].

## C08 — `Suggested.lean` carries definitions no statement uses

`MultiDiGraph.regular`, `cut`, `eST`, `neighbourhood_as_multiset`, `neighbourhoodOfSet_as_multiset` and `randomWalkMatrix` occur in no theorem, and `allM n r` is `Finset.univ`. They belong in the README as the definitions of 1.2 and 1.3, or need a statement that uses them.

## C09 — 1.4 promises that degrees agree, and the Lean statement gives only the transfer of regularity

Line 81. State in the README that the in- and out-degree of `v` both equal `G.degree v`, or weaken the sentence to what `SimpleGraphtoMultiDiGraph_isRegularOfDegree` says.

## C10 — The description does not name the roadmap's suppliers

The description gives the three layers and nothing else. The roadmap consumes ExpanderConstructions (Conventions and 1.1, the involutive rotation map and `adjCount`) and the perfect-matching file of Tau Ceti; a sentence saying that it is a new roadmap with these two suppliers, and that ExpanderGraphs and DirectedMatrixTreeAndBEST are compared with but not consumed, would be right.

## N01 — The route of 3.2 (lines 129–186) is written in `$…$` and `$$…$$` TeX; the house style is Unicode, with code spans or indented blocks for formulas. The code spans of lines 21 and 120–127 contain TeX commands (`\to`, `\times`, `\sigma`, `\ge`, `\alpha`), which are displayed literally. The case lines of Steps 3 and 4 and the milestones M0–M5 have no list markers and run together as one paragraph.

## N02 — `pairingGraph_adjacencyMatrix_apply` and `pairingGraph_inDegree` have no docstring; most Lean names of the file are not named in the README, and `pairingGraph N D σ`, `adjCount σ` in line 122 are not in code font; the ExpanderConstructions contract stands under "From Tau Ceti" although it is a roadmap (a heading "From TauCetiRoadmap.ExpanderConstructions" would hold it); "From Mathlib" lists areas, not declarations.

## N03 — "Formalisation principles", "left to the implementing agent", "provides a starting point", "Milestones for the implementer" and "sanity lemmas (… contributors may restructure)" describe process; a README is timeless.

## Previous findings

- R01 — repaired: the commit "Remove stray files" deletes `.DS_Store`, `.github/.DS_Store`, `Completed/.DS_Store` and `TauCetiRoadmap/.DS_Store`; the pull request now differs from main only inside `TauCetiRoadmap/ExpanderGraphsPartII/`, and no `.DS_Store` is tracked.
- C01 to C10 — not repaired (the folder is unchanged): written again above under the same numbers.
- N01 to N03 — not repaired: written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `pairingGraph_adjacencyMatrix_isSymm` (cited by 3.2, item (i)) | `N=2, D=2`, σ pairs the two half-edges at each vertex; `N=3, D=1`, σ a 3-cycle (not a matching) | first: matrix `diag(2, 2)`, symmetric, each loop counted twice, row sums 2 = D; second: `A(0,1) = 1`, `A(1,0) = 0` | true; the matching hypothesis is needed and present | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `636cd02`.

- Change since the previous head: 0 lines in the folder (three files identical); outside it, four deletions that undo the four additions, so the difference from main outside the folder is empty.
- Dependency check: `depcheck: 47 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (8 theorems, at lines 142, 148, 229, 280, 284, 290, 295, 308); single `import Mathlib` and one `TauCeti.*` module; no `set_option`, no sorried data.
- Automatic checks at this head: only the two on TeX syntax in the README fail, both real and both of form (N01).
- Overlaps: no other open pull request changes this roadmap, no cited id is dropped or defined only by an open revision; no unresolved citation or Lean name.
- Pull request text: title and description read against this head; nothing in them is contradicted, the suppliers remain unnamed (C10).
- Source locators, library declarations and cross-roadmap citations: none newly opened, since no passage changed; those of the previous review stand.

Overlap check: read ExpanderConstructions, ExpanderCodes, DirectedMatrixTreeAndBEST (main), ExpanderWalksAndCodes (open); the multigraph of an involution of `V × P` with its adjacency counts is owned by ExpanderConstructions 1.1 and is cited from 3.2 and Layer 1; nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share [3], 4 of 9 locators; no layer added, removed or reordered, so the arrangement stands as in the previous reviews.

Research link: 3.1 and 3.2 are the probabilistic existence theorems for vertex expanders in Vadhan's pseudorandomness notes (Theorems 4.4 and 4.2); ExpanderGraphs on main names random regular graphs in the configuration model as the starting point for Friedman's theorem. Rests on [2] and on the ExpanderGraphs README.

## Not verifiable

- Whether [3] proves Theorem 31 completely (untouched; as in the previous reviews).

## Source issues

- none

## For the human reviewers

- Scope: the principal source of 3.1 (Definition 27, Theorem 31) is reference [3], the pull-request author's abridged MSc dissertation, unpublished and hosted in their own GitHub repository; it adapts Vadhan's Theorem 4.4.
- Scope: the README (line 129) says no published proof of the 3.2 headline in the pairing model was located; its route is the roadmap's own, and [2] states the theorem without a model or a proof.
- Licence: the declarations of Layers 1 to 3.1 in `Suggested.lean` agree in names, binders and bodies with the public repository `sjh227/LeanExpanderGraph`; it is the author's own, and I did not read its licence.
- Scope: the README (line 25) asks implementers to reuse results from LeanExpanderGraph, which is neither a pinned library nor a roadmap; whether that code may be ported into Tau Ceti is a licence decision.
