# Review of TuttePathsInPlaneGraphs (pull request #10266 at 4a8b58e)
**Verdict:** accepted

**Summary.** Accepted. The one finding of the previous review is repaired: the branch now contains main, its own manifest pins the Tau Ceti commit that has the renamed vertex-connectivity module, and `Suggested.lean` elaborates at this head with `sorry` as the only warning. The only other change turns the file into a Lean module with public imports and an exposed public section; no statement, hypothesis or locator changed. There are no small corrections and no format notes. Tutte's 1956 text is still unread, which is left to the human reviewers.

## Previous findings

- R01 — repaired: the head's `lake-manifest.json` pins Tau Ceti `cfcbe3f`, where `TauCeti/Combinatorics/SimpleGraph/Connectivity/Vertex/Connectivity.lean` exists; `Suggested.lean` elaborates with eleven `sorry` warnings and nothing else. The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
|---|---|---|---|---|
| `SimpleGraph.IsVertexConnected` (supplied by the changed import; hypothesis of 4.2, 5.1–5.3, 6.1–6.3) | `K₄` with `k = 4`, `k = 3`; octahedron with `k = 4` | Pin `cfcbe3f`: body `k + 1 ≤ ENat.card V ∧ ∀ u v, G.IsVertexReachable k u v`; `K₄`: `5 ≤ 4` false, `4 ≤ 4` true | Octahedron: `5 ≤ 6`; deleting any 3 of 6 vertices leaves a connected graph | `K₄` is not 4-connected, as 5.2 needs; unchanged |
| 5.2 `isHamiltonian_of_isVertexConnected_four` (elaborated under the module header) | Type printed by `#check @…` on a scratch copy | `[Fintype V] [DecidableEq V] {G}`, `G.IsVertexConnected 4 → (∃ σ, IsPlaneRotation G σ) → G.IsHamiltonian` | README 5.2: every 4-connected planar graph is Hamiltonian; Herschel graph (3-connected, parts 5 and 6) excluded by the hypothesis | Same generality; no binder lost |
| 5.1 `exists_isHamiltonian_walk_of_isVertexConnected_four` | Type printed by `#check @…` | `… → ∀ {x y}, x ≠ y → ∃ p : G.Walk x y, p.IsHamiltonian` | README 5.1: any two distinct vertices are ends of a Hamiltonian path; `x = y` excluded (a one-vertex walk is not Hamiltonian on ≥ 5 vertices) | Agrees; unchanged |

The rows of the other statements stand as in the previous review, of `c1f1236`.

- The change since `c1f1236`: 10 lines of `Suggested.lean` (`module`, three imports made `public import`, and `@[expose] public section`); the README, `metadata.toml` (`math.CO`, `core = true`) and all 22 declarations are textually unchanged. The diff adds no section, target or source.
- Library declarations opened at the head's pin (`cfcbe3f`): `SimpleGraph.IsVertexConnected` in `TauCeti/Combinatorics/SimpleGraph/Connectivity/Vertex/Connectivity.lean`; `TauCeti.orbitCount` in `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean`.
- Elaboration: `lake env lean` on `Suggested.lean` at this head: eleven `declaration uses sorry` warnings, no error, no other warning. No `set_option`, no `lemma`, no sorried data. Three signatures re-printed with `#check @name`; none changed.
- Automatic checks: all passed at this head. Rerun: `depcheck: 159 roadmaps, 1112 edges, 0 problem(s)`; `sections: 0 finding(s) against 939bf72e7733`. No supplier gap, no fingerprint change, no overlap with an open pull request.
- Change audit: against main the pull request changes only its own folder (3 files, 1016 insertions); no changed passage cites another roadmap, so no table of supplier citations is owed.
- The pull request's text against this head: the last paragraphs state the merge of main, the module system, the build at `4a8b58e` with Tau Ceti `cfcbe3f` and the eleven statements; each agrees with the head. Nothing contradicted or unstated.
- Filed text: none found.

Overlap check: read HamiltonianCycles (main), EdgeSeparatorsOfMinorSparseGraphs (main), MatchingTheory (main); as in the previous review, rotation systems are owned by EdgeSeparatorsOfMinorSparseGraphs and maps by PlanarMaps, both cited; HamiltonianCycles puts Tutte's theorem outside its scope; nothing else shared. The change adds no owned object.

Source independence: changed passages only: the changed lines are a module header, import lines and a section command, with no prose, so 0 passages were compared with 0 sources. Largest share ozeki2014, as before; no layer added, removed or reordered, so the arrangement was not compared again. Tutte 1956 could not be read.

Research link: Ozeki (2014), p. 418, names Tutte subgraphs as the method for Hamiltonicity of graphs on surfaces; Thomas–Yu (1994) use (2.6)–(2.8) for 4-connected projective-planar graphs; Liu–Yu (2021) use Lemma 2.9 to count Hamiltonian cycles in planar triangulations. Rests on the sources read.

Scope: mainstream mathematics — combinatorics; Ozeki, SUT J. Math. 50 (2014); Thomas–Yu, J. Combin. Theory Ser. B 62 (1994), which states the added target as (2.8), read in the authors' manuscript; Tutte, Trans. Amer. Math. Soc. 82 (1956), Thomassen, J. Graph Theory 7 (1983), Sanders, J. Graph Theory 24 (1997), from Ozeki's reference list.

## Filed text

Filed text: none found.

## Not verifiable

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
