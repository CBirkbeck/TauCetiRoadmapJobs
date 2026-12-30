# Review of TuttePathsInPlaneGraphs (pull request #10266 at 587875e)
**Verdict:** accepted

**Summary.** Accepted: the three findings and the three small corrections of the previous review are repaired, and the repairs introduce no new problem. The one target the change adds, the Hamilton cycle through three edges of a face with at least four edges in a 4-connected plane graph, is statement (2.8) of Thomas and Yu, was read there, and is stated in the README and in Lean with the same hypotheses. There are no small corrections and two format notes, none blocking. Tutte's 1956 text could again not be read, which is left to the human reviewers.

## N01 — Several lines changed by the repairs run past the line limit.

In `TauCetiRoadmap/TuttePathsInPlaneGraphs/Suggested.lean` the docstrings of the theorems of 6.1 and 6.2 (lines 170 and 180) are 122 and 124 characters long; in the README the edited lines 26, 272, 278, 280 and 489 are between 116 and 155. Reflow them.

## N02 — In the Summary, "an arc `W` of a face that is a path" can be read as saying the face is a path.

Line 23 of the README: "any two edges of an arc `W` of a face, where `W` is a path," would remove the ambiguity; §6.1 already words it so.

## Previous findings

- R01 — repaired: the three items of §2.2 now begin "for a plane rotation, deleting an edge that is not a bridge…", "for a plane rotation, if `H` is connected…", "for a plane rotation, let `X` be a set of vertices of a face".
- R02 — repaired: "a face of length two of a simple graph consists of the two darts of an edge whose ends both have degree one, and no simple graph has a second edge between the ends of an arc of length one".
- R03 — repaired: the Summary reads "any two edges of an arc `W` of a face that is a path lie on a `W`-Tutte path joining the ends of the arc" (wording: N02).
- C01 — repaired: the route of (II-b) reads "(2.3; an edge `z₁ x` already present is first deleted, 2.2)".
- C02 — repaired: §2.3 has the item "*a pendant vertex*" on the vertex type `Option V`, and the route of §3.3 reads "a pendant vertex at `a` and then three insertions, 2.3".
- C03 — repaired: the supplier contracts have "From TauCetiRoadmap.HamiltonianCycles" with the conventions and §1.2 "used in the Check of 5.2"; the description says "its conventions and, in one Check, §1.2".
- N01 — repaired: §§6.1, 6.2, 4.1, 4.2, 1.3 and the reference entry cite Thomas–Yu (2.1), (2.2), (2.3), (2.4), (2.6), (2.7), (2.8).
- N02 — repaired: the entry for EdgeSeparatorsOfMinorSparseGraphs §3.3 is gone from the supplier contracts.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
|---|---|---|---|---|
| 6.2 Hamilton cycle through three edges (new) | Square antiprism, top face `t₁t₂t₃t₄`, edges `t₁t₂`, `t₂t₃`, `t₃t₄`; octahedron | Face has 4 edges; cycle `t₁t₂t₃t₄w₃w₂w₁w₄t₁`, 8 vertices, all five joins are edges | Octahedron: every face has 3 edges, three edges of one close a triangle | Agrees with (2.8); bound 4 needed and present in README and Lean |
| 6.2 route of the new statement | `C`-Tutte cycle on 3 vertices, face with ≥ 4 vertices | A face vertex off the cycle ends an edge of `C`: its flap has ≤ 2 attachments | 1.4, first item: a vertex of `S` is no attachment, so ≥ 4 attachments | Contradiction as 1.4 (fourth item) states; `1.4` now on the needs line |
| 2.2 merging, for a plane rotation | 4-cycle with a chord (plane); `K₂,₃` genus one | Faces 3, 3, 4; delete chord: faces 4, 4 (3 + 3 − 2) | `K₂,₃`: `2 − 5 + 6 − 1 = 2`, not plane, now outside the hypothesis | Agrees; R01 repaired |
| 2.3 face of length two | `K₂`; path `0 1 2` | `φ(u→v) = σ(v→u) = v→u` forces `σ` to fix both darts: both degrees 1 | `K₂`: face length 2; path: one face of length 4 | Agrees; R02 repaired |
| 2.3 pendant vertex (new item) | `K₂` with `a = u→v`, new vertex `h` | `σ′(a) = n`, `σ′(n) = a`; face `v→u, n, h→u, a`: length 4 = 2 + 2 | `2c − n + e − F = 2 − 3 + 2 − 1 = 0` | Agrees; PlanarMaps §1.8 with `δ = 1`: `V − 1`, `E − 1`, `F`, `c` unchanged |
| 3.3 route | Pendant `h` at `a`, then `hb`, `hc`, `hd` | `h` has the dart `h→a` on the face, so §2.3's insertion applies | Three insertions each cut one face in two | Agrees; C02 repaired |
| 4.1 (II-b) route | 4-cycle `x z₁ z₂ y` with `Q₂ = xy` | `z₁ x` is an edge | Deleted first (2.2), then inserted (2.3) | C01 repaired |
| 6.1 against (2.6) | Thomas–Yu (2.6) | `u, v, e, f` in clockwise order, `F` the `vu`-segment, `F`-snake from `u` to `v` | README: `W` an arc that is a `u`–`v` path, `e, f ∈ W`, `W`-Tutte path | Same statement |
| Summary, two edges of an arc | Closed arc of a triangle | Ends coincide: no path | Now excluded by "that is a path" | R03 repaired |

The rows of the other statements stand as in the previous review, of `6aa043d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | PlanarMaps §§1.2, 1.6 and 1.8 | yes | yes | §1.6 singleton edge cut and dual loop; §1.8 cells of the deletion, `F + 1 − δ` |
| 2.2 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes | yes | rotation systems of simple graphs, `2Γ` |
| 2.3 | PlanarMaps §1.8 | yes | yes | cells, components and total genus of a deletion, `δ = 1` included |
| 4.2 | GraphConnectivityAndFlows §5.1 | yes | yes | Menger for vertex-disjoint paths |
| 5.2 (Check) | HamiltonianCycles §1.2 | yes | yes | bipartite graph with unequal parts is not Hamiltonian |

- Source locators checked against the text this round: Thomas–Yu (2.1), (2.2), (2.3), (2.4), (2.5), (2.6), (2.7), (2.8) in the authors' manuscript (thomas_yu1994 lines 83–98, 105–108, 142–147, 207–228); all eight support the sentences that cite them.
- Prior formalization: the file `PlanarThomasYu.lean` of the cited repository was opened; it declares `thomasYu_2_6` and `thomasYu_2_7` and no statement of (2.8), as the README says. The new Lean theorem shares neither name nor carrier with it.
- Library and roadmap citations resolved on main: PlanarMaps §§1.2, 1.6, 1.8; EdgeSeparatorsOfMinorSparseGraphs §3.1; GraphConnectivityAndFlows §5.1; HamiltonianCycles Conventions and §1.2.
- Lean: `Suggested.lean` elaborates at the pins with eleven `sorry` warnings and nothing else; the elaborated type of `exists_isHamiltonianCycle_three_edges_of_face` keeps `[Fintype V]`, `[DecidableEq V]`, `IsVertexConnected 4`, the plane rotation and `4 ≤ (faceSubgraph σ d).edgeSet.ncard`; one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `aesop`) does not close it.
- Automatic checks: all passed, the targeted build, the dependency check, the section check and the supplier-gap check included. Rerun: `depcheck: 169 roadmaps, 1164 edges, 0 problem(s)`; `sections: 0 finding(s) against 462f0d70682c`.
- Change audit: the pull request touches only its own folder (three files); `core = true` with `math.CO`; no fingerprint change to classify. The description agrees with the head: eleven theorems, (2.6)–(2.8), the HamiltonianCycles sentence.
- Filed text: none found.

Overlap check: read HamiltonianCycles (main), EdgeSeparatorsOfMinorSparseGraphs (main), MatchingTheory (main); as in the previous review, rotation systems are owned by EdgeSeparatorsOfMinorSparseGraphs and maps by PlanarMaps, both cited; HamiltonianCycles puts Tutte's theorem outside its scope; nothing else shared. The change adds no owned object beyond the statement (2.8).

Source independence: changed passages only: 7 passages compared with 1 source (Thomas–Yu: the statements of §6.1, §6.2 and its new second statement, the sentences citing (2.1), (2.2), (2.3), (2.4)); none shared beyond what the mathematics forces. Largest share ozeki2014, as before; no layer added, removed or reordered, so the arrangement was not compared again. Tutte 1956 could not be read.

Research link: Ozeki (2014), p. 418, names Tutte subgraphs as the method for Hamiltonicity of graphs on surfaces; Thomas–Yu (1994) use (2.6)–(2.8) for 4-connected projective-planar graphs; Liu–Yu (2021) use Lemma 2.9 to count Hamiltonian cycles in planar triangulations. Rests on the sources read.

Scope: mainstream mathematics — combinatorics; Ozeki, SUT J. Math. 50 (2014); Thomas–Yu, J. Combin. Theory Ser. B 62 (1994), which states the added target as (2.8), read in the authors' manuscript; Tutte, Trans. Amer. Math. Soc. 82 (1956), Thomassen, J. Graph Theory 7 (1983), Sanders, J. Graph Theory 24 (1997), from Ozeki's reference list.

## Filed text

Filed text: none found.

## Not verifiable

- Tutte 1956 (Theorem I, p. 100; (3.5), p. 103; Theorem II, p. 115): not read, as in the previous review; no changed passage cites it.
- Thomas–Yu 1994 was read in the authors' manuscript; that the published version carries the same statement numbers was not checked, and the reference entry says which version the numbers are from.
- Thomassen 1983 and Sanders 1996, 1997: paywalled; the changed passages cite them only through Thomas–Yu (2.1) and (2.7), which were read.

## Source issues

- **Gap** in ozeki2014 at §2, proof of statement (ii), parts (a) and (b), p. 424: the source says an edge joining `z` and `y`, or `z₁` and `x`, is added along the outer face; it should first remove that edge when the two vertices are already adjacent; affects the proof.
- **Error** in thomas_yu1994 at §2, paragraph before (2.1), manuscript p. 5: the source says every circuit admissible for the empty edge set in a 4-connected graph is Hamiltonian; it should require at least four vertices, a facial triangle of the octahedron being admissible; affects nothing.

## For the human reviewers

- Not tested: Tutte 1956 could not be read (the publisher returned HTTP 403 in the previous round). Its four locators, among them Theorem II, p. 115, for the two-edge statement of README §5.3, are unverified.
- Licence: Ozeki 2014 was read at the SUT Journal of Mathematics' own site, a host the sources service does not classify; Project Euclid returned a block page.
- Licence: the README's "Prior formalization" section cites a repository owned by the pull request's author, described as Apache 2.0; the licence was not read. The new Lean statement of (2.8) has no counterpart there.
