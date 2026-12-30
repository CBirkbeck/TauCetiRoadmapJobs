# Review of TuttePathsInPlaneGraphs (pull request #10266 at 6aa043d)
**Verdict:** needs changes

**Summary.** Changes are needed, all of them one-clause repairs: three items of §2.2 on merging faces are stated for a rotation system that need not be plane and fail on a genus-one rotation of `K₂,₃`; a sentence added to §2.3 says no face of a simple graph has length two, which `K₂` refutes; and the Summary's two-edge theorem drops the hypothesis that the arc is a path. The six findings and the correction of the previous review are repaired. There are three small corrections and two format notes; Tutte's 1956 text could again not be read, which is left to the human reviewers.

## R01 (P2) — Three items of §2.2 hold only for a plane rotation, and the section states them for any rotation system.

An implementer who states the items as written states false lemmas. Section 2.2 of `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md` works with an arbitrary rotation system: its first item says the restriction "is a plane rotation when `σ` is", and the second begins "for a plane rotation". The next three items (*merging*, line 269; *faces of a connected subgraph*, line 274; *deleting vertices of a face*, line 276) carry no such hypothesis.

Take `K₂,₃` with parts `{a, b}` and `{p, q, r}`, and the rotation with the cyclic order `p, q, r` at both `a` and `b`. Following `σ * dartReversal` from the dart `a→p` gives `a→p, p→b, b→q, q→a, a→r, r→b, b→p, p→a, a→q, q→b, b→r, r→a`: one face of length 12, so `2c − n + e − F = 2 − 5 + 6 − 1 = 2` and the rotation is not plane. The edge `a p` is not a bridge. Deleting it leaves the faces `(a→q, q→b, b→r, r→a)` and `(a→r, r→b, b→p, p→b, b→q, q→a)`, of lengths 4 and 6. So the deletion of a non-bridge edge splits one face instead of merging two, and the darts of the connected subgraph `G − ap`, which all lie on the one face of `G`, lie on two faces of the restriction.

Begin the three items with "for a plane rotation `σ`" (or say so once before the second item). Every use in Layers 2 to 6 is on a plane rotation.

## R02 (P2) — A face of a simple graph can have length two: the sentence closing §2.3 is false for `K₂`.

The last sentence of §2.3 (lines 312–313) reads "no face of a simple graph has length two, so it is not closed in this way". In `K₂` the only rotation system is the identity, the face permutation is the reversal of darts, and the single face is `(u→v, v→u)`, of length two; a test statement that the face permutation of any rotation system on two vertices has square the identity elaborates at the pins. EdgeSeparatorsOfMinorSparseGraphs §3.1 records the same face in its Check *One edge*, and §2.2 of this README counts the faces left by deleting a bridge with it. There the one-edge arc is closed by its own reverse dart, so the conclusion drawn from the sentence fails as well.

Replace the clause by what is true and is what the argument needs: a face of length two of a simple graph consists of the two darts of an edge whose ends both have degree one, so an arc of length one is closed by a second edge between its ends in no simple graph.

## R03 (P2) — The Summary's theorem on two edges of an arc omits that the arc is a path.

The Summary (lines 23–25) says "any two edges of an arc `W` of a face lie on a `W`-Tutte path joining the ends of the arc". By the Conventions an arc is any walk along consecutive darts of a face, so the facial walk of a triangle `u v w` from `u` back to `u` is an arc; its ends coincide and no path joins them through two edges. Section 6.1 and the Lean statement both have the hypothesis ("an arc of a face that is a path from `u` to `v`"; `hq : q.IsPath`).

Write "any two edges of an arc `W` of a face that is a path" in the Summary.

## C01 — The route of (II-b) inserts the edge `z₁ x` by §2.3, which asks for nonadjacent ends.

In the route for (II) of §4.1 (lines 476–479) the graph left after deleting `z₂` is given the edge `z₁ x` by §2.3, whose insertion is defined for nonadjacent vertices. They are adjacent in the smallest case: the 4-cycle `x z₁ z₂ y` with `Q₂` the edge `x y`. The route of (II-a) already handles this for `z y` through the second item of §2.3. Say the same here: an edge `z₁ x` already present is first deleted and then inserted in the face.

## C02 — The route of §3.3 adds a pendant edge, which §2.3 does not provide.

The route (lines 399–400) joins a new vertex to `a` by "a pendant edge into the face" and cites §2.3, but the insertion of §2.3 joins two vertices that both already have a dart on the face. Either add the pendant case to §2.3 (a new vertex joined at one corner: one face longer by two, genus unchanged, the reverse of the deletion with `δ = 1` in §2.2), or cite §2.2 for it in the route and on the needs line of §3.3.

## C03 — HamiltonianCycles §1.2 is cited in a Check and is missing from the supplier contracts and from the description.

The Check of §5.2 (lines 544–545) uses the bipartite criterion of HamiltonianCycles §1.2 for the Herschel graph. The section `## Exact supplier contracts` has no entry for HamiltonianCycles, and the pull request's description says "HamiltonianCycles supplies its conventions only". Add an entry `From TauCetiRoadmap.HamiltonianCycles` naming the conventions and §1.2 as used by that Check, and in the description write "its conventions and, in one Check, §1.2".

## N01 — The statements of Thomas and Yu have numbers; cite them.

Sections 6.1 and 6.2 and the reference entry cite "Thomas–Yu 1994, §2". In the authors' manuscript the two-edge statement is (2.6), the three-edge statement (2.7), and its consequence for 4-connected graphs with a face of length at least four is (2.8), which is the source of the Check of §5.3.

## N02 — The supplier contracts list EdgeSeparatorsOfMinorSparseGraphs §3.3, which no needs line uses.

Either drop the entry or say in it that §3.3 is named for comparison only.

## Earlier findings

- R01 of the previous review (the facial-segment definition admitted a constant walk off the face): repaired. `IsFacialSegment` now asks `d₀.fst = u` (`Suggested.lean`, lines 87–90), and the Conventions say the first vertex of an arc is the first vertex of `d₀`.
- R02 (gluing absorbed components of `B` without the cut vertex): repaired. §1.3 now takes "the union of the one containing `v` with the component of `G[B]` containing `v`, and the other components of `G[B]`, which have no attachments". Recomputed on the path `0 1 2` with the isolated vertex `3`: flaps `{1, 2}` and `{3}`.
- R03 (deleting a bridge need not leave two faces): repaired as to the counts. §2.2 now gives `2 − δ` faces and asserts nothing of a component with a single vertex. The hypothesis of planarity is still missing from these items: R01 above.
- R04 (closing a one-edge arc by an existing edge): repaired, "a path of length at least two". The sentence added with the repair is R02 above.
- R05 (§3.1 planned again what PlanarMaps §1.5 has): repaired. §3.1 cites PlanarMaps §1.5 and keeps only the comparison of the edges of the map with the edges of `G`; §2.2 cites PlanarMaps §1.6 for the bridge criterion.
- R06 (the order on flaps with one attachment): repaired, "on the flaps with at least two distinct attachments on `P`", with the single-attachment flaps kept out of the order.
- C01 (names absent from the pins): repaired. `SimpleGraph.ConnectedComponent.mem_supp_of_adj_mem_supp`, `SimpleGraph.IsCutVertex`, `SimpleGraph.IsBlock` and `TauCeti.orbitCount` exist at the pins.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
|---|---|---|---|---|
| 1.1 Bridges and attachments | 6-cycle, `T = 0 1 2`; chord `02`; star | Flap `{3,4,5}`, neighbours in `S`: `{0,2}`; chord has both ends in `S` | One nontrivial bridge, then one trivial bridge with 2 attachments; star flaps have 1 | Agrees |
| 1.2 Tutte subgraphs | `K₄`: triangle `abc` with `W = {d}`; edge `ab` with `W = bcd` | Flap `{d}`: 3 attachments, no edge of `W`; flap `{c,d}`: attachments `{a,b}` | Tutte and `W`-Tutte; `W`-Tutte with count 2 | Agrees; vertex variant excluded |
| 1.3 Gluing at a cut vertex | Path `0 1 2` plus isolated `3`; `A = {0,1}`, `B = {1,2,3}`; `S = {0}` and `S = {1}` | Formula: `{1} ∪ {1,2}`, and `{3}`; then `{0}`, `{2}`, `{3}` | Flaps of `G`: `{1,2}`, `{3}`; then `{0}`, `{2}`, `{3}`; attachments equal | Agrees |
| 1.4 Tutte subgraphs in 4-connected graphs | `K₅` vertex; octahedron facial triangle; octahedron 4-set | Attachments 1; 3; each outside vertex has 4 | Tutte, not spanning (1 and 3 vertices); 4 > 3 so not Tutte | Agrees; bound 4 needed |
| 2.1 facial segment | `K₄`, face `013`, constant walk at `2` | `d₀.fst = 2` required, no dart of the face starts at `2` | Predicate false | Previous R01 repaired |
| 2.1 Checks | `K₄`; `n`-cycle; star with three leaves | 16 rotations, 2 with `F = 4`; 1 rotation, `F = 2`; 2 rotations, `F = 1` | `4−6+4 = 2`; `n−n+2 = 2`; `2−4+3−1 = 0` | Agrees |
| 2.2 merging, connected subgraph | `K₂,₃`, order `p,q,r` at both `a`, `b`; delete `ap` | Before: one face of length 12, twice genus 2 | After: faces of lengths 4 and 6; darts of `G − ap` on two faces | Fails without planarity: R01 |
| 2.2 deleting a bridge | `K₂`; leaf edge of path `0 1 2` | `δ = 2`, `2 − δ = 0`; `δ = 1`, `2 − δ = 1` | 0 darts left; one face of 2 darts | Agrees with PlanarMaps §1.8 |
| 2.3 Inserting an edge into a face | 4-cycle `0123`, insert `02` at corners | `σ′(u→w) = a`, `σ′(w→u) = b`: faces `(a…p_b, w→u)`, `(b…p_a, u→w)` | Lengths 3, 3 and old 4; `4 − 5 + 3 = 2` | Agrees |
| 2.3 closing sentence | `K₂` | Face permutation = dart reversal | One face `(u→v, v→u)`, length 2 | Fails: R02 |
| 2.4 faces of 2-connected graphs | Two triangles at a vertex; octahedron | Faces 3, 3, 6 with `5 − 6 + 3 = 2`; `F′ = F − k + 1` | Shared vertex twice on the 6-face; 4 distinct faces per vertex | Hypothesis discriminates |
| 3.1 Sides of an even set of edges | Plane `K₄`, `E` a face boundary; genus-one `K₄` | `s = 1` on that face, 0 on three; torus `F = 2` | Differences 1 exactly on `E`; cycle space dimension `6 − 4 + 1 = 3 > 1` | Agrees |
| 3.2 The two sides of a cycle | `K₄`, triangle `013` | Sides of sizes 1 and 3 | Vertex `2` and its bridge see only the side of size 3 | Agrees |
| 3.3 Disjoint paths | Wheel, rim `abcd`; cube face `abcd` | `a`–`c` paths use `h`, `b` or `d`; cube path `a a′ b′ c′ c` | `b` leaves only by `a`, `c`, `h`; `b` leaves only by `a`, `c`, `b′` | Agrees |
| 3.3 order on flaps | Triangle `abc` with leaf `t` at `a`, `P = ab` | Flap `{t}`: one attachment on `P` | Excluded from the order by the two-attachment clause | Previous R06 repaired |
| 4.1 (I) Ozeki | Tree `xc, cy, cw`; wheel, `x = r₁`, `y = h`, `e = r₂r₃` | No `x`–`y` path through `cw`; path `r₁r₂r₃h`: flap `{r₄,r₅}`, attachments `{r₁,r₃,h}` | Hypothesis fails; path `r₁r₅r₄r₃r₂h` has no flap | Agrees with Theorem 1.2 (I) |
| 4.1 (I′) | Two triangles `wpq`, `wyt` at `w`; `C = wpq`, `x = w` | No `x`–`y` path uses an edge of `C` | Path `w y`: flaps `{t}` (2), `{p,q}` (1) | Holds where (I) is vacuous |
| 4.1 (II-a) | 6-cycle, `Q₁ = 0 1 2`, `z = 0`, `x = 1`, `y = 2` | Path `1 2`; set `{0,1,2}` | Flap `{3,4,5}`, attachments `{0,2}` | Agrees with Theorem 1.2 (II-a) |
| 4.1 (II-b) | 4-cycle `x a y m`, chord `am`, leaves `z₁`, `z₂` at `m` | Paths `xay`, `xmy`: flaps with 5 and 3 attachments | Path `x a m y`: set is `V`, no flap | Agrees; `z₁ x` adjacent case: C01 |
| 4.2 Thomassen | Wheel as above; `K₂` excluded | `IsVertexConnected 2` needs 3 vertices | `r₁r₅r₄r₃r₂h` through `r₂r₃`, no flap | Agrees with Theorem 1.1 |
| 5.1 Hamiltonian-connectedness | Octahedron; cube, two vertices of one part | Route: `T = x c y` forces `C` to be the triangle `xcy` | `024351` Hamiltonian; cube parts 4 and 4, no path | Agrees |
| 5.2 Tutte's theorem | Octahedron; Herschel graph | 4-connected, 6 vertices; parts 5 and 6 | Hamiltonian; not Hamiltonian | Agrees |
| 5.3 Two edges of a face | Octahedron face `024`, edges `02`, `24`; all three edges | Cycle `0241350` contains both | Three edges already close a triangle | Agrees; `K` with 3 vertices excluded by degree 4 |
| 6.1 Two edges of an arc | Octahedron arc `0 2 4`; closed arc of a triangle | Path `024`: flap `{1,3,5}`, 3 attachments, no arc edge | Closed arc: ends equal, no path through two edges | Agrees with (2.6); Summary: R03 |
| 6.2 Three edges of a face | Octahedron face `024` | `W`-Tutte path `b…a` plus `e₁`; ends of `e₁` in the set | Cycle `0240`, flap with 3 attachments, no face edge | Agrees with (2.7), Lemma 18 |
| 6.3 Sanders' theorem | Wheel, `x = h`, `y = r₁`, `e = r₂r₃` | Path `h r₂ r₃ r₄ r₅ r₁`, 6 vertices | No flap; `x` off the face | Agrees with Schmid–Schmidt Theorem 2 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes | yes | rotation systems, `2Γ`, genus 0, the `K₄` enumeration (16, 2 plane) |
| 2.1 | PlanarMaps §§1.1, 1.2 and 1.4 | yes | yes | maps and faces, Euler characteristic, mirror with reversed faces |
| 2.2 | PlanarMaps §§1.2, 1.6 and 1.8 | yes | yes | §1.6 singleton edge cut and dual loop; §1.8 first-return maps and `F + 1 − δ` |
| 2.2 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes | yes | `2Γ` is twice the total genus |
| 2.3 | PlanarMaps §1.8 | yes | yes | total genus unchanged when the two darts lie in different faces |
| 3.1 | PlanarMaps §1.5 | yes | yes | spanning and the constant relations, stated there inside the route of the bipartiteness criterion |
| 3.1 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | yes | yes | the edges of the map are the edges of `G` |
| 4.2 | GraphConnectivityAndFlows §5.1 | yes | yes | set-to-set Menger for vertex-disjoint paths |

- Source locators checked against the text: Ozeki 2014, all 15 (pp. 417, 418, 419, 420, 421, 422, 423–424, 424; Theorems 1.1 and 1.2; Claims 1–3), read at the journal's own open archive; Thomas–Yu (2.1), (2.4), (2.6), (2.7), (2.8) in the authors' manuscript (thomas_yu1994 lines 83–108, 214–228); Schmid–Schmidt Theorem 2 p. 1, §2 p. 4, Lemma 18 p. 15, §3.4 pp. 15–17; Liu–Yu Lemma 2.9 p. 8. Not read: Tutte 1956 (4 locators), Thomassen 1983, Sanders 1996 and 1997.
- Library declarations opened at the pins: Tau Ceti `SimpleGraph.IsVertexConnected` (`Combinatorics/SimpleGraph/Connectivity/VertexConnectivity.lean`), `SimpleGraph.IsCutVertex` (`.../Connectivity/CutVertex.lean`), `SimpleGraph.IsBlock` (`.../Connectivity/Block.lean`), `TauCeti.orbitCount` (`GroupTheory/Perm/OrbitCount/Basic.lean`); Mathlib `SimpleGraph.ConnectedComponent.mem_supp_of_adj_mem_supp` (`Combinatorics/SimpleGraph/Connectivity/Connected.lean`).
- Cross-roadmap citations resolved on main: 13 section ids of four roadmaps (PlanarMaps §§1.1, 1.2, 1.4, 1.5, 1.6, 1.8; EdgeSeparatorsOfMinorSparseGraphs §§3.1, 3.3; GraphConnectivityAndFlows §§2.2, 2.3, 5.1; HamiltonianCycles §1.2 and its scope paragraph). The three definitions restated in the Lean file agree word for word with those of EdgeSeparatorsOfMinorSparseGraphs.
- Lean: the file elaborates at the pins with ten `sorry` warnings and nothing else; the 20 elaborated types were compared with the README, no binder lost; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the ten theorems; all ten headlines are stated, none through a stand-in.
- Automatic checks: all passed, the targeted build, the dependency check, the section check and the supplier-gap check included. Rerun here: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`; `sections: 0 finding(s) against 462f0d70682c`.
- Change audit: the pull request adds one folder of three files and touches nothing else; `core = true` with `math.CO` is right; no fingerprint changes to classify.
- Filed text: none found.
- Downstream use: Ozeki (I), 6 clauses: finite simple graph → Mathlib; connected → `SimpleGraph.Connected`; plane rotation → §2.1 and EdgeSeparatorsOfMinorSparseGraphs §3.1; vertex and edge of a face → §2.1 `faceSubgraph`; path through `e` → Mathlib walks; `C`-Tutte → §1.2 `IsRelTutteSet`. Downstream use: Hamiltonian-connectedness, 4 clauses: 4-connected → Tau Ceti `SimpleGraph.IsVertexConnected`; planar → §2.1; distinct ends → binders; Hamiltonian path → Mathlib `SimpleGraph.Walk.IsHamiltonian`. Downstream use: two edges of a face on a Hamilton cycle, 4 clauses: 4-connected → Tau Ceti; plane rotation and face → §2.1; two edges of the face → `faceSubgraph`; Hamilton cycle → Mathlib `SimpleGraph.Walk.IsHamiltonianCycle`.

Overlap check: read HamiltonianCycles (main), EdgeSeparatorsOfMinorSparseGraphs (main), MatchingTheory (main), PlanarMaps (main) and the open NowhereZeroFlowsAndCycleDoubleCovers and NoPatchRuleByDiagonalizationPartII by search for bridges, attachments, Tutte paths, facial walks and rotation systems; rotation systems and their genus are owned by EdgeSeparatorsOfMinorSparseGraphs, maps, face boundaries and edge deletion by PlanarMaps, both cited; HamiltonianCycles puts Tutte's theorem outside its scope; nothing else shared.

Source independence: 12 passages compared with 4 sources (Ozeki, Thomas–Yu, Schmid–Schmidt, Liu–Yu): the definitions of §§1.1 and 1.2, the statements of §§4.1, 4.2, 6.1, 6.2, 6.3, the routes of (I), (II-a), (II-b), §5.1 and §6.3; none shared beyond what the mathematics forces. Largest share ozeki2014, 15 of 31 locators; contents compared with ozeki2014 (an introduction and one proof section against six layers): independent. Tutte 1956 could not be read.

Research link: Ozeki (2014), p. 418, names Tutte subgraphs as the method for Hamiltonicity of graphs on surfaces; Thomas–Yu (1994) use (2.6)–(2.8) for 4-connected projective-planar graphs; Liu–Yu (2021) use Lemma 2.9 to count Hamiltonian cycles in planar triangulations. Rests on the sources read.

Scope: mainstream mathematics — combinatorics; Ozeki, SUT J. Math. 50 (2014), verified on the article's front page; Thomas–Yu, J. Combin. Theory Ser. B 62 (1994), by its DOI record; Tutte, Trans. Amer. Math. Soc. 82 (1956), Thomassen, J. Graph Theory 7 (1983), Sanders, J. Graph Theory 24 (1997), from Ozeki's reference list.

The four tests: the headlines are existence theorems of finite graph theory; each is stated in a refereed article above; the pull request's author matches the owner of the repository cited under "Prior formalization", which the README uses as a source of proofs on another carrier and for no statement; the lowest layer starts from Mathlib's simple graphs, walks and connected components and Tau Ceti's vertex connectivity.

## Filed text

Filed text: none found.

## Not verifiable

- Tutte 1956 (Theorem I, p. 100; (3.5), p. 103; Theorem II, p. 115; §§1–2), cited in §§1.1, 1.2, 1.4, 5.2 and 5.3: the publisher's archive refused the request (HTTP 403) by DOI and by direct address. The mathematics of these sections was checked independently, the locators were not.
- Thomassen 1983 and Sanders 1996, 1997: paywalled. Their statements were checked as given in Ozeki Theorem 1.1, Thomas–Yu (2.1) and (2.7), and Schmid–Schmidt Theorems 1 and 2 and Lemma 18.
- Thomas–Yu 1994 was read in the authors' manuscript; the page numbers of the published version were not checked, the statement numbers were.
- Chiba–Nishizeki 1986 was not read; the README cites it only as Ozeki, p. 418, reports it.
- LeanSearch was unavailable for the library near-matches; the duplication audit used Loogle's results and direct search of the pinned sources.

## Source issues

- **Gap** in ozeki2014 at §2, proof of statement (ii), parts (a) and (b), p. 424: the source says an edge joining `z` and `y`, or `z₁` and `x`, is added along the outer face; it should first remove that edge when the two vertices are already adjacent; affects the proof.
- **Error** in thomas_yu1994 at §2, paragraph before (2.1), manuscript p. 5: the source says every circuit admissible for the empty edge set in a 4-connected graph is Hamiltonian; it should require at least four vertices, a facial triangle of the octahedron being admissible; affects nothing.

## For the human reviewers

- Not tested: Tutte 1956 could not be read (the publisher returned HTTP 403). Its four locators, among them Theorem II, p. 115, for the two-edge statement of README §5.3, are unverified for a second round.
- Licence: Ozeki 2014 was read at the SUT Journal of Mathematics' own site, a host the sources service does not classify; Project Euclid returned a block page.
- Licence: the README's "Prior formalization" section cites a repository owned by the pull request's author and gives its licence as Apache 2.0; neither the licence nor the Lean statements there were compared in this round.
