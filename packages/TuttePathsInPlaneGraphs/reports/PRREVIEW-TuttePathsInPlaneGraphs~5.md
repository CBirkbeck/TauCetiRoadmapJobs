# Review of TuttePathsInPlaneGraphs (pull request #10266 at be5fc52)
**Verdict:** accepted

**Summary.** Accepted: the change since the previous review is a reflow of long lines and two reworded sentences, and it alters no statement, hypothesis, locator or Lean signature. Both format notes of the previous review are repaired, and there are no findings, no small corrections and no format notes. Tutte's 1956 text could again not be read, which is left to the human reviewers.

## Previous findings

- N01 — repaired: no line of `Suggested.lean` exceeds 100 characters (the longest is 100), and the README lines the note named are reflowed; the longest README line is now 109 characters, in text the change did not touch.
- N02 — repaired: the Summary reads "any two edges of an arc `W` of a face, where `W` is a path, lie on a `W`-Tutte path joining the ends of the arc".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
|---|---|---|---|---|
| Summary, two edges of an arc (reworded) | Closed arc of a triangular face; arc `t₁t₂t₃` of a 4-face | Closed arc: ends coincide, so it is no path and is excluded by "where `W` is a path" | §6.1 and Lean: `q.IsPath`, `IsFacialSegment σ d q`, path from `u` to `v` | Summary, §6.1 and Lean state the same hypothesis |
| 6.2 Hamilton cycle through three edges (cited by the reworded sentence of "Prior formalization") | Square antiprism, top face `t₁t₂t₃t₄`, `tᵢ ~ wᵢ, wᵢ₊₁`; octahedron | Face has 4 edges; `t₁t₂t₃t₄w₄w₃w₂w₁t₁` has 8 vertices, joins `t₄w₄` and `w₁t₁` are edges | Octahedron: every face has 3 edges; three edges of one face close a triangle on 3 of 6 vertices | Bound 4 needed and present (`4 ≤ (faceSubgraph σ d).edgeSet.ncard`); statement unchanged |
| 6.2 route, "follows from the latter theorem and 1.4" | `C`-Tutte cycle on 3 vertices, face with ≥ 4 vertices | A face vertex off the cycle lies in a component with ≤ 2 attachments on `C` | 1.4: in a 4-connected graph such a component has ≥ 4 attachments | Contradiction, so the cycle is Hamiltonian; the reworded sentence agrees with §6.2 |

The rows of the other statements stand as in the previous review, of `587875e`.

- The change, compared word by word with `587875e`: outside line breaks, it differs in two places only, the Summary clause on the arc `W` and the sentence on Thomas–Yu (2.8) in "Prior formalization". No heading, `*Needs:*` line, supplier citation, locator or Lean signature changed; no section, target or source was added, the lines of §2.2 (the items *merging* and *faces of a connected subgraph*) were broken anew with their words unchanged, and the supplier citations of that section are checked in the table below, against the suppliers on main.

Supplier citations of the section whose lines the change touches:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | PlanarMaps §1.2 | yes, "Connectedness, Euler characteristic, genus" | yes | `IsPlanar` is connected with `eulerChar = 2`; §2.2 uses it for the map of a component, as §2.1 defines plane rotations |
| 2.2 | PlanarMaps §1.6 | yes, "Graph distance" | yes | Its bridge criterion: in a planar map a singleton is an edge cut iff the dual edge is a loop, i.e. the two darts share a face; §2.2 applies it to the component's map, which is connected |
| 2.2 | PlanarMaps §1.8 | yes, "Deleting and contracting an edge" | yes | First-return maps, `δ`, cells of the deletion (`F + 1 − δ` faces when the darts share a face, `F − 1 − δ` otherwise), total genus not raised; non-loop edges only, which covers simple graphs. Computed: a bridge's one face becomes `2 − δ`; a non-bridge has `δ = 0`, two faces become one |
| 2.2 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes, "Rotation systems and rotation genus" | yes | `IsRotationSystem`, `twiceRotationGenus` for simple graphs; item *The genus of the map*: `2Γ(σ)` is twice the total genus of PlanarMaps §1.8, as §2.2's route uses |

- Lean: `Suggested.lean` elaborates at the pins with eleven `sorry` warnings and nothing else; the diff of the file changes docstring line breaks only, so the elaborated types are those read in the previous review. No `set_option`, three imports (one Mathlib module, two Tau Ceti modules).
- Automatic checks: all passed, the targeted build, the dependency check, the section check and the supplier-gap check included. Rerun: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`; `sections: 0 finding(s) against 462f0d70682c`.
- Change audit: the pull request touches only its own folder; `metadata.toml` has `topic = "math.CO"` and `core = true`; no fingerprint change to classify.
- The pull request's text against this head: eleven theorems stated with `sorry` (counted: eleven); "an arc that is a path"; (2.6), (2.7) and (2.8); "It does not state (2.8); the roadmap derives the Hamilton cycle in (2.8) from (2.7) and §1.4" agrees with the reworded README sentence. Nothing contradicted, nothing unstated.
- The sentence that the cited repository does not state (2.8) was checked against the repository's file in the previous review; it was not opened again this round.
- Filed text: none found.

Overlap check: read HamiltonianCycles (main), EdgeSeparatorsOfMinorSparseGraphs (main), MatchingTheory (main); as in the previous review, rotation systems are owned by EdgeSeparatorsOfMinorSparseGraphs and maps by PlanarMaps, both cited; HamiltonianCycles puts Tutte's theorem outside its scope; nothing else shared. The change adds no owned object.

Source independence: changed passages only: 2 passages compared with 1 source (Thomas–Yu: the Summary clause on two edges of an arc against (2.6), the sentence on (2.8)); none shared beyond what the mathematics forces. Largest share ozeki2014, as before; no layer added, removed or reordered, so the arrangement was not compared again. Tutte 1956 could not be read.

Research link: Ozeki (2014), p. 418, names Tutte subgraphs as the method for Hamiltonicity of graphs on surfaces; Thomas–Yu (1994) use (2.6)–(2.8) for 4-connected projective-planar graphs; Liu–Yu (2021) use Lemma 2.9 to count Hamiltonian cycles in planar triangulations. Rests on the sources read.

Scope: mainstream mathematics — combinatorics; Ozeki, SUT J. Math. 50 (2014); Thomas–Yu, J. Combin. Theory Ser. B 62 (1994), which states the added target as (2.8), read in the authors' manuscript; Tutte, Trans. Amer. Math. Soc. 82 (1956), Thomassen, J. Graph Theory 7 (1983), Sanders, J. Graph Theory 24 (1997), from Ozeki's reference list.

## Filed text

Filed text: none found.

## Not verifiable

- Tutte 1956 (Theorem I, p. 100; (3.5), p. 103; Theorem II, p. 115): not read, as in the previous reviews; no changed passage cites it.
- Thomas–Yu 1994 was read in the authors' manuscript; that the published version carries the same statement numbers was not checked, and the reference entry says which version the numbers are from.
- Thomassen 1983 and Sanders 1996, 1997: paywalled; no changed passage rests on them.

## Source issues

- **Gap** in ozeki2014 at §2, proof of statement (ii), parts (a) and (b), p. 424: the source says an edge joining `z` and `y`, or `z₁` and `x`, is added along the outer face; it should first remove that edge when the two vertices are already adjacent; affects the proof.
- **Error** in thomas_yu1994 at §2, paragraph before (2.1), manuscript p. 5: the source says every circuit admissible for the empty edge set in a 4-connected graph is Hamiltonian; it should require at least four vertices, a facial triangle of the octahedron being admissible; affects nothing.

## For the human reviewers

- Not tested: Tutte 1956 could not be read (the publisher returned HTTP 403 in an earlier round). Its four locators, among them Theorem II, p. 115, for the two-edge statement of README §5.3, are unverified.
- Licence: Ozeki 2014 was read at the SUT Journal of Mathematics' own site, a host the sources service does not classify; Project Euclid returned a block page.
- Licence: the README's "Prior formalization" section cites a repository owned by the pull request's author, described as Apache 2.0; the licence was not read. The Lean statement of (2.8) has no counterpart there.
