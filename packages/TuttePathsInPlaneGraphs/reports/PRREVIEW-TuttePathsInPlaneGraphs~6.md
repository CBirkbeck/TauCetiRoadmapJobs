# Review of TuttePathsInPlaneGraphs (pull request #10266 at c1f1236)
**Verdict:** needs changes

**Summary.** Changes needed, on one point that is not mathematical: the only change since the previous review renames one import of `Suggested.lean` to a Tau Ceti module that the Tau Ceti commit pinned on this branch does not contain, so the file does not build at this head. The new name is the right one for main's pin; merging main into the branch repairs it without touching the roadmap. No statement, hypothesis, locator or signature changed; there are no small corrections and no format notes. Tutte's 1956 text is still unread, which is left to the human reviewers.

## R01 (P2) — `Suggested.lean` imports a module that the Tau Ceti commit pinned at this head does not have, so the file does not elaborate there.

An implementer who checks out this head and builds the roadmap's Lean file gets an import error before any statement is read, so none of the eleven headline statements is tested at this head.

Line 2 of `TauCetiRoadmap/TuttePathsInPlaneGraphs/Suggested.lean` now reads `import TauCeti.Combinatorics.SimpleGraph.Connectivity.Vertex.Connectivity`. The branch's `lake-manifest.json` pins Tau Ceti at `9843f4f`, where the module is `TauCeti/Combinatorics/SimpleGraph/Connectivity/VertexConnectivity.lean` and no `Connectivity/Vertex/` directory exists; elaborating the file from this head stops with "object file … of module TauCeti.Combinatorics.SimpleGraph.Connectivity.Vertex.Connectivity does not exist", and the build of the module exits 1 with "bad import". The module of the new name exists only from main's pin, `cfcbe3f`, on (main's `lake-manifest.json`; the branch is 373 commits behind main and its merge base is `462f0d7`). There the old file is gone and the new one still defines `SimpleGraph.IsVertexConnected` with the same body, `k + 1 ≤ ENat.card V ∧ ∀ u v, G.IsVertexReachable k u v`, so the rename is the right one for main; the description's "passed with … Tau Ceti `cfcbe3f`" is about the merge with main, not about this head.

The smallest change: merge main into the branch (or rebase on it), so that the head's own `lake-manifest.json` pins `cfcbe3f` and the import resolves. No line of the roadmap folder needs to change. The file could not be elaborated here at `cfcbe3f`, so that it builds there with `sorry` as the only warning is still to be confirmed at the new head.

## Previous findings

- none — the previous report (of `be5fc52`) made no finding, small correction or format note; its two format notes of the round before were already repaired there.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
|---|---|---|---|---|
| `SimpleGraph.IsVertexConnected` (the carrier the changed import supplies; hypothesis of 5.1, 5.2, 5.3, 6.2) | `K₄` with `k = 4` and `k = 3`; octahedron with `k = 4` | Pin `9843f4f`, `VertexConnectivity.lean`: `k + 1 ≤ ENat.card V ∧ ∀ u v, IsVertexReachable k u v`; `K₄`: `5 ≤ 4` false, `4 ≤ 4` true | Pin `cfcbe3f`, `Vertex/Connectivity.lean`: the same body; octahedron: `5 ≤ 6`, and deleting any 3 of 6 vertices leaves a connected graph | Same definition at both pins; `K₄` is not 4-connected, as §5.2 needs; no statement changed |

The rows of the other statements stand as in the previous review, of `be5fc52`.

- The change: one line of `Suggested.lean`, the second import; the README, `metadata.toml` and every declaration are unchanged (diff of the folder against `be5fc52`: 1 insertion, 1 deletion). The README does not name the module.
- Library declarations opened: `SimpleGraph.IsVertexConnected` in `TauCeti/Combinatorics/SimpleGraph/Connectivity/VertexConnectivity.lean` (pin `9843f4f`) and in `TauCeti/Combinatorics/SimpleGraph/Connectivity/Vertex/Connectivity.lean` (pin `cfcbe3f`); between the two pins that file gains statements (complete bipartite graphs, vertex boundaries, a set-to-set Menger corollary) and two imports, and loses none that the roadmap uses. `TauCeti.orbitCount` is in `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean` at both.
- Elaboration: `lake env lean` on `Suggested.lean` at this head fails on the import (R01); no signature was elaborated this round.
- Automatic checks: the build of the roadmap's module fails, and the import is reported as not existing at the pin; both are real at this head and are R01. Rerun: `depcheck: 160 roadmaps, 1119 edges, 0 problem(s)`; `sections: 0 finding(s) against 462f0d70682c`. No supplier gap, no fingerprint change.
- Change audit: the pull request touches only its own folder; no changed section cites another roadmap, so no table of supplier citations is owed.
- The pull request's text against this head: eleven theorems with `sorry`, the suppliers, the sources and "updated the vertex connectivity import" agree with the head; the sentence on the Lean build names Tau Ceti `cfcbe3f`, which is main's pin and not this head's (see R01); nothing else contradicted or unstated.
- Filed text: none found.

Overlap check: read HamiltonianCycles (main), EdgeSeparatorsOfMinorSparseGraphs (main), MatchingTheory (main); as in the previous review, rotation systems are owned by EdgeSeparatorsOfMinorSparseGraphs and maps by PlanarMaps, both cited; HamiltonianCycles puts Tutte's theorem outside its scope; nothing else shared. The change adds no owned object.

Source independence: changed passages only: the one changed line is an import and has no prose, so 0 passages were compared with 0 sources. Largest share ozeki2014, as before; no layer added, removed or reordered, so the arrangement was not compared again. Tutte 1956 could not be read.

Research link: Ozeki (2014), p. 418, names Tutte subgraphs as the method for Hamiltonicity of graphs on surfaces; Thomas–Yu (1994) use (2.6)–(2.8) for 4-connected projective-planar graphs; Liu–Yu (2021) use Lemma 2.9 to count Hamiltonian cycles in planar triangulations. Rests on the sources read.

Scope: mainstream mathematics — combinatorics; Ozeki, SUT J. Math. 50 (2014); Thomas–Yu, J. Combin. Theory Ser. B 62 (1994), which states the added target as (2.8), read in the authors' manuscript; Tutte, Trans. Amer. Math. Soc. 82 (1956), Thomassen, J. Graph Theory 7 (1983), Sanders, J. Graph Theory 24 (1997), from Ozeki's reference list.

## Filed text

Filed text: none found.

## Not verifiable

- That `Suggested.lean` elaborates at Tau Ceti `cfcbe3f` with `sorry` as the only warning: the branch pins `9843f4f`, and no build of the renamed module at `cfcbe3f` was available to this review.
- Tutte 1956 (Theorem I, p. 100; (3.5), p. 103; Theorem II, p. 115): not read, as in the previous reviews; no changed passage cites it.
- Thomas–Yu 1994 was read in the authors' manuscript; that the published version carries the same statement numbers was not checked.
- Thomassen 1983 and Sanders 1996, 1997: paywalled; no changed passage rests on them.

## Source issues

- **Gap** in ozeki2014 at §2, proof of statement (ii), parts (a) and (b), p. 424: the source says an edge joining `z` and `y`, or `z₁` and `x`, is added along the outer face; it should first remove that edge when the two vertices are already adjacent; affects the proof.
- **Error** in thomas_yu1994 at §2, paragraph before (2.1), manuscript p. 5: the source says every circuit admissible for the empty edge set in a 4-connected graph is Hamiltonian; it should require at least four vertices, a facial triangle of the octahedron being admissible; affects nothing.

## For the human reviewers

- Not tested: Tutte 1956 could not be read (the publisher returned HTTP 403 in an earlier round). Its four locators, among them Theorem II, p. 115, for the two-edge statement of README §5.3, are unverified.
- Licence: Ozeki 2014 was read at the SUT Journal of Mathematics' own site, a host the sources service does not classify; Project Euclid returned a block page.
- Licence: the README's "Prior formalization" section cites a repository owned by the pull request's author, described as Apache 2.0; the licence was not read. The Lean statement of (2.8) has no counterpart there.
