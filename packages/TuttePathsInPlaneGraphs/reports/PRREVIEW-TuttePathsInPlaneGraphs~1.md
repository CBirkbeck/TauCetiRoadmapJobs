# Review of TuttePathsInPlaneGraphs (pull request #10266 at a94a702)
**Verdict:** needs changes

**Summary.** Changes are needed: the facial-segment definition accepts a walk outside its face, and four auxiliary statements omit cases needed for their stated generality. A sixth finding concerns face-boundary results already owned by PlanarMaps. There is one small correction and no format notes; the original Tutte two-edge locator remains for human verification because its text was inaccessible.

## R01 (P1) — The facial-segment definition admits a constant walk at a vertex outside the face.

The promised inclusion of every facial arc in its face subgraph is false with this definition. In `TauCetiRoadmap/TuttePathsInPlaneGraphs/Suggested.lean`, lines 86–90, a zero-length walk makes both dart lists empty, and nothing relates its vertex to the initial dart. In a plane `K₄`, choose the face with vertices `{0, 1, 3}` and the constant walk at `2`: the defining equality is `[] = []`, but its support `{2}` is outside the face. This contradicts §2.1 of `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 218–219.

The following witness elaborates at the pins, with the roadmap namespace open:

```lean
example {V : Type*} {G : SimpleGraph V} (σ : Equiv.Perm G.Dart)
    (d : G.Dart) (x : V) :
    IsFacialSegment σ d (SimpleGraph.Walk.nil : G.Walk x x) := by
  refine ⟨d, Equiv.Perm.SameCycle.refl _ _, ?_⟩
  simp
```

Add `d₀.fst = u` to the witness in `IsFacialSegment`. This retains constant arcs at vertices of the face and excludes this counterexample. The positive-length hypotheses in the headline signatures already exclude this particular counterexample there.

## R02 (P2) — The gluing formula incorrectly absorbs components of B that do not contain the cut vertex.

The first formula of §1.3 would identify a disconnected vertex set as one flap. In `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 156–161, take `G` to be the path `0–1–2` together with isolated vertex `3`, `A = {0,1}`, `B = {1,2,3}`, `v = 1`, and `S = {0}`. All stated hypotheses hold, and `v` is a cut vertex. The component containing `v` in `G[A] − S` is `{1}`. The claimed union with all of `B` is `{1,2,3}`, whereas the actual flaps are `{1,2}`, with attachment `{0}`, and `{3}`, with no attachments.

Replace all of `B` in this formula by the component of `G[B]` containing `v`, and retain the other components of `G[B]` as separate flaps. Ozeki's Claim 1, printed p. 420, works in a connected graph and does not justify the broader formula as written. The corrected formula also covers disconnected graphs without narrowing the section's scope.

## R03 (P2) — Deleting a bridge need not produce two dart-orbit faces.

The face-deletion statements promise faces that do not exist under the roadmap's definition. In §2.2 of `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 266–278, deleting the sole edge of `K₂` leaves no darts and therefore no faces, rather than two faces. Deleting a leaf edge of a three-vertex path leaves one two-dart face and an isolated vertex. Likewise, deleting the two ends of that path leaves a singleton component adjacent to the deleted set, but no face on which its vertex could lie, contrary to the last item.

Carry through the degree-one correction already stated in PlanarMaps §1.8, `TauCetiRoadmap/PlanarMaps/README.md`, lines 521–530: deletion in one face changes its dart-orbit face count by `1 − δ`, where `δ` counts degree-one ends. In the connected-subgraph and vertex-deletion assertions, distinguish components with an edge from singleton components and handle the latter without selecting a face dart. The isolated-vertex correction in the genus formula does not create a dart-orbit face.

## R04 (P2) — The adjacent-endpoint insertion claim fails for a one-edge facial path.

The last assertion of §2.3 cannot close every facial path by an existing edge in a simple graph. In `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 303–306, take a triangle `a b c` and let `Q` be its single edge from `a` to `b`. Deleting `ab` deletes `Q` itself. Reinserting it restores a triangle, whose two faces have length three; it cannot make `Q` followed by the reverse of `ab` into a face of length two.

Require length at least two for this adjacent-endpoint construction, and treat a one-edge arc separately. The use in Ozeki's proof of (II-a), printed p. 424, has a third, distinct vertex on `Q`, so it satisfies the repaired hypothesis.

## R05 (P2) — Section 3.1 re-plans the face-boundary theorem already owned by PlanarMaps §1.5.

The cycle-space calculation has two owners. Section 3.1 of `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 348–361, asks for spanning by face boundaries and uniqueness of face coefficients modulo constants, then gives the dimension-and-dual-connectivity proof. PlanarMaps §1.5 already states that calculation explicitly in `TauCetiRoadmap/PlanarMaps/README.md`, lines 378–393: its edge coefficient is the sum of the two incident face coefficients, its kernel consists of constants, and Euler's formula gives surjectivity onto the binary cycle space.

Import that result by PlanarMaps §1.5 in the supplier contracts and needs. Keep any required comparison between its map carrier and the native simple-graph representation as the local target, explaining that comparison, rather than planning the spanning proof again. The bridge/face equivalence used in §2.2 can similarly cite PlanarMaps §1.6, lines 439–445, for the singleton-cut/dual-loop statement.

## R06 (P2) — The flap order is stated for flaps that cannot form its defining cycle.

The last consequence of §3.3 is undefined for a flap with only one attachment on `P`. In `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 401–407, take a facial triangle `a b c`, add a pendant vertex `t` at `a`, let `P` be `ab`, and let `X = {a,b,c}`. The flap `{t}` has extreme attachments `x_B = y_B = a`. Its bridge edge `at` lies on no cycle, so the asserted cycle through this flap, and hence its side away from `C`, does not exist.

Restrict this order to flaps with at least two distinct attachments on `P`, and specify the equality case of the reflexive relation. These are the bridges in Ozeki's family `B₂` on printed p. 421; the source separates them from one-attachment bridges before defining the order. Keep the latter available for the subsequent attachment bounds.

## C01 — The supplier inventory names declarations absent from the pinned library.

A reader cannot resolve the advertised implemented APIs. `TauCetiRoadmap/TuttePathsInPlaneGraphs/README.md`, lines 125–126 and 695–705, names `SimpleGraph.IsFlap` and its two associated declarations, and `TauCeti.CombinatorialMap` with three associated declarations. None occurs in the pinned Mathlib or Tau Ceti sources. PlanarMaps plans the latter interface; the Lean file already represents flaps by connected components of the induced complement.

Describe these as the corresponding planned interfaces or cite the actual connected-component API, for example `SimpleGraph.ConnectedComponent.mem_supp_of_adj_mem_supp` in `Mathlib/Combinatorics/SimpleGraph/Connectivity/Connected.lean`, line 707. Update the repeated credits in the overview and Layer 1 as well. This is an inventory correction: the native representation and the cited roadmap already provide a route to the intended objects.

## Verified sound

The rows below record concrete tests, including failed tests; they do not certify the unrepaired assertions. Octahedron labels use opposite pairs `(0,1)`, `(2,3)`, `(4,5)`. Face-vector coordinates for `K₄` are `(01,02,03,12,13,23)` over `𝔽₂`.

| Statement | Instances tried | Computed premise or left side | Computed conclusion or right side | Result / change |
|---|---|---|---|---|
| 1.1 bridges and attachments | Six-cycle; S={0,1,2}; then add chord 02 | Complement component {3,4,5}; neighbours in S={0,2} | One nontrivial bridge; chord adds one trivial bridge, attachments {0,2} | Agrees |
| 1.1 singleton attachments | Star, centre 0; S={0}, then S={1} | Three singleton components; then one component {0,2,3} | Attachment sets {0},{0},{0}; then {1} | Agrees |
| 1.2 relative Tutte predicate | K₄ triangle 012; W isolated vertex 3 | Flap {3}, attachments {0,1,2}; W edges=∅ | Tutte=true; relative=true, despite flap meeting W's vertex | Excludes vertex-intersection variant |
| 1.2 comparison and monotonicity | K₄ edge 01, W triangle 123 | Flap {2,3}, attachments {0,1}; trivial bridges have two ends | Relative=true; removing W edges retains true | Agrees |
| 1.2 empty and full sets | Empty graph; K₄ with S=∅ or S=V | Empty attachment sets or no flaps | Bounds 0≤3 and 0≤2; predicates true | Expected degeneracies |
| 1.2 edges internal to S | Six-cycle, S={0,1,2}; toggle chord 02 | Complement stays {3,4,5}; attachments stay {0,2} | Tutte and relative predicates unchanged; new trivial bridge has two attachments | Agrees |
| 1.3 gluing | Path 012 plus isolated 3; A=01, B=123, S={0} | Claimed glued flap {1,2,3} | Actual flaps {1,2}, {3}; attachments {0}, ∅ | Fails: R02 |
| 1.3 gluing at a retained vertex | Same graph, S={1} | Induced-side flaps {0}, {2}, {3} | Global flaps {0}, {2}, {3}; attachments {1}, {1}, ∅ | Second formula agrees |
| 1.4 four-connectivity threshold | K₅ singleton; octahedron triangle 024 | Attachment counts 1 and 3; occupied vertex counts 1 and 3 | Both Tutte; spanning=false in both cases | Four-vertex qualification essential |
| 1.4 exclusion with four vertices | Octahedron S={0,1,2,3} | Each remaining singleton has four attachments | 4≤3 is false | Agrees with spanning criterion |
| 2.1 rotation genus | All sixteen K₄ rotation systems | n=4,e=6; F=4 twice, F=2 fourteen times | Twice genus 0 twice, 2 fourteen times | Agrees |
| 2.1 isolated-vertex convention | Empty graph; one isolated vertex; K₂ | (c,n,e,F+isolates)=(0,0,0,0),(1,1,0,1),(1,2,1,1) | 2c−n+e−F−isolates=0 in all cases | Agrees |
| 2.1 facial successor and mirror | Square 0123, both orientations | Faces (01,12,23,30) and (10,03,32,21) | Successor starts at previous endpoint; reversing swaps oriented boundary walks | Agrees |
| 2.1 facial-segment definition | K₄ face 013, nil at 2 | Dart equality []=[]; SameCycle(d,d)=true | Predicate=true; support {2} is not in face {0,1,3} | Fails: R01; Lean witness elaborated |
| 2.2 restriction and deletion | Plane K₄ minus one edge | n=4,e=5,F=3; face lengths 3,3,4 | 4−5+3=2; sum lengths=10=2e | Nondegenerate check agrees |
| 2.2 deleting bridges and face vertices | K₂ minus its edge; path 012 minus {0,2} | Remaining darts=0 in both | Faces=0; promised two faces or containing face absent | Fails: R03 |
| 2.3 inserting a nonedge | Square 0123, insert 02 | Original face lengths 4,4 | New face lengths 3,3,4; 4−5+3=2 | Agrees |
| 2.3 existing-edge case | Triangle abc; Q=ab | Q length=1; closing walk ab,ba has length 2 | Actual face lengths 3,3 | Fails: R04 |
| 2.4 facial cycles | Figure eight of two triangles; octahedron | Figure-eight face lengths 3,3,6; common vertex repeats | Octahedron: four distinct faces at each vertex, 24 total incidences=2e | Hypothesis discriminates |
| 3.1 binary face boundaries | Plane K₄ | Face vectors 21,56,11,38; XOR=0, rank=3 | 16 face labelings / 2 constant labelings = 8 cycle-space elements | Agrees; ownership R05 |
| 3.1 genus restriction | Genus-one K₄ rotation | F=2, so face-boundary rank≤1 | Binary cycle-space dimension 6−4+1=3 | Nonplanar variant fails as claimed |
| 3.2 two sides | K₄, triangle 013 | Face labels: one selected face versus three others | Sides have sizes 1 and 3; vertex 2 and its bridge see only the latter | Agrees |
| 3.3 alternating endpoints | Wheel with four rim vertices; cube square face | 81 wheel path-pairs; 256 cube path-pairs for alternating pairs | Vertex-disjoint pairs=0 in each enumeration | Agrees |
| 3.3 ordering flaps | Triangle abc plus leaf t at a; P=ab, X=abc | Flap {t}; both extrema=a; edge at is a bridge | Number of cycles through t=0 | Fails: R06 |
| 4.1 (I) Ozeki headline | Wheel hub 0, rim 12345, x=1,y=0,e=23 | Path 1230: remaining flap {4,5}, attachments {0,1,3} | Path 154320: all six vertices; no flaps, relative=true | Correctly distinguishes Tutte from relative Tutte |
| 4.1 (I) necessary path hypothesis | Tree edges xc,cy,cw | Unique x–y path xcy does not use cw | Number of x–y paths through cw=0 | Hypothesis essential |
| 4.1 (I′) vertex form | Six-cycle; x=0,y=3,w=1 | Path 0123 contains w | Remaining flap {4,5}, attachments {0,3}; relative=true | Agrees |
| 4.1 (II-a) headline | Six-cycle; Q=012,z=0,x=1,y=2 | Path 12 avoids 0; augmented support {0,1,2} | Flap {3,4,5}, attachments {0,2}; Q-relative=true | Agrees |
| 4.1 (II-b) headline | Six-cycle; Q=012,z₁=3,z₂=4 | Path 012 avoids 3,4; augmented support {0,1,2,3,4} | Flap {5}, attachments {0,4}; Q-relative=true | Agrees |
| 4.2 Thomassen headline | Wheel above, x=1,y=0,e=23 | Two-connected; 154320 uses e | Support has six vertices; relative=true | Agrees |
| 5.1 Hamiltonian-connectedness headline | Octahedron, opposite endpoints 0,1; adjacent endpoints 0,2 | Eight Hamiltonian paths for each ordered endpoint pair | Witnesses 024351 and 034152 each visit all six vertices once | Agrees |
| 5.1 connectivity qualification | Cube, endpoints 0,3 in same bipartition class | Bipartition sizes 4,4; Hamiltonian paths would have opposite-part ends | Hamiltonian paths from 0 to 3=0 | Three-connectivity does not suffice |
| 5.2 Tutte headline | Octahedron | Four-connected, six vertices | 32 oriented Hamiltonian cycles anchored at 0 | Agrees |
| 5.3 two face edges headline | Octahedron face 024; prescribe 02,24 | Six Hamiltonian cycles anchored at 0 contain both edges | Witness 0241350; all six vertices occur | Agrees; original locator unavailable |
| 5.3 three-edge negative control | Same graph; prescribe 02,24,40 | Prescribed triangle already uses degree two at all three vertices | Hamiltonian cycles containing all three=0 | README warning agrees |
| 6.1 two arc edges headline | Octahedron facial arc 024; prescribe 02,24 | Path 024 contains both; flap {1,3,5}, attachments {0,2,4} | No arc edge meets flap; relative=true despite three attachments | Agrees |
| 6.1 repeated prescribed edge | Same graph, arc 02, e=f=02 | Path 02; complement attachments {0,2} | Relative=true, attachment count 2 | No distinct-edge hypothesis needed |
| 6.2 three face edges headline | Octahedron face 024; prescribe its three edges | Cycle 0240 contains all; opposite flap has three attachments | No selected-face edge enters flap; relative=true, Hamiltonian=false | Agrees |
| 6.3 Sanders headline | Wheel, x=0,y=1,e=23 on rim | Path 023451 uses e; all six vertices occur | Relative=true; x is off the selected face | Off-face endpoint allowed |
| 6.3 both endpoints off the face | Octahedron face 024; x=1,y=3,e=02 | Path 140253 uses 02; neither endpoint lies on face 024 | All six vertices occur; no flaps, relative=true | Tests the extra generality |

Every cross-roadmap prerequisite in a section's needs line was resolved against main. Grouped section lists are split into individual rows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | Yes, README line 279 | Yes | Rotation systems, genus and comparison with maps |
| 2.1 | PlanarMaps §1.1 | Yes, README line 202 | Yes | Darts, rotations, faces |
| 2.1 | PlanarMaps §1.2 | Yes, README line 262 | Yes | Euler characteristic and genus |
| 2.1 | PlanarMaps §1.4 | Yes, README line 341 | Yes | Dual and mirror; mirror-face identification uses dart reversal |
| 2.2 | PlanarMaps §1.2 | Yes, README line 262 | Yes | Euler count; local overstatement is R03 |
| 2.2 | PlanarMaps §1.8 | Yes, README line 502 | Yes, with its degree-one correction | First-return restriction and deletion; R03 drops that correction |
| 2.2 | EdgeSeparatorsOfMinorSparseGraphs §3.1 | Yes, README line 279 | Yes | Twice genus and total-genus comparison |
| 2.3 | PlanarMaps §1.8 | Yes, README line 502 | Yes | Deletion identities used in reverse; R04 concerns the local path hypothesis |
| 3.1 | PlanarMaps §1.4 | Yes, README line 341 | Yes | Connected dual; §1.5 additionally owns the proposed result |
| 3.1 | FreeGroupsAndLimitGroups §2.2a | Yes, README line 295 | Yes | Binary cycle space and finite connected dimension |
| 4.2 | GraphConnectivityAndFlows §5.1 | Yes, README line 1188 | Yes | Set-to-set vertex Menger, explicit formulation at line 1230 |

The additional convention/scope citations resolve: GraphConnectivityAndFlows §§2.2 and 2.3 (README lines 650 and 664); EdgeSeparatorsOfMinorSparseGraphs §3.3 (line 363); HamiltonianCycles conventions and §1.2 (line 121). The displayed library inventories have the exception C01.

- Source sample: all 15 selected targets examined; Ozeki §1 pp. 417–419 and §2 pp. 420–424, Thomas–Yu (2.4), (2.6), (2.7), Schmid–Schmidt Theorem 2 and Lemma 18, and Liu–Yu Lemma 2.9 read; original-source limits are below.
- Source coverage: §§1.1/1.3/1.4/2.2/2.3/2.4/3.3/4.1/5.1 checked against Ozeki; §6.1 against Thomas–Yu and Liu–Yu; §6.2 against Thomas–Yu and Schmid–Schmidt; §6.3 against Schmid–Schmidt; §§3.1–3.2 checked by their stated algebraic route and suppliers; §5.3 tested but its Tutte locator uncertified.
- Pinned definitions opened: Mathlib `SimpleGraph/Dart.lean` lines 31, 96; `SimpleGraph/Hamiltonian.lean` lines 38, 327; `SimpleGraph/Connectivity/Connected.lean` lines 632, 636, 703, 707, all under `Mathlib/Combinatorics/`.
- Tau Ceti declarations opened: `Combinatorics/SimpleGraph/Connectivity/VertexConnectivity.lean` lines 227, 236; `GroupTheory/Perm/OrbitCount/Basic.lean` line 120; `Combinatorics/Graph/Serre/Basic.lean` line 918; `Cycle/Coordinates.lean` lines 34, 40 and `Cycle/FiniteBasis.lean` lines 122, 128 under that Serre directory; CutVertex and Block definitions also inspected.
- Lean: direct elaboration succeeded with ten `sorry` warnings only; all 20 elaborated declaration types compared with the README, with no headline binder loss; all ten one-tactic probes retained `sorry`; the R01 witness proved. All ten declared headlines are present and use native carriers with real-bodied definitions.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; independently rerun dependency and section checks passed with the outputs below. No failed check was set aside.
- Change audit: one new folder, three files, 967 added lines; no outside-folder changes or removed units; `core = true` matches combinatorics; description and generated opening summary match the change. No changed fingerprints require classification.
- Filed text: none found.

Independent check output:

```text
depcheck: 169 roadmaps, 1167 edges, 0 problem(s)
sections: 0 finding(s) against 462f0d70682c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: Ozeki (I), from the opening and §4.1, six clauses: finite simple graph → Mathlib `SimpleGraph` and `Fintype`; connectedness → `SimpleGraph.Connected`; plane rotation → §2.1 and EdgeSeparatorsOfMinorSparseGraphs §3.1; face vertex and edge → §2.1; distinct endpoints and existing edge-containing path → native walks; relative Tutte conclusion → §§1.1–1.2 and §4.1. All clauses occur in the elaborated headline.

Downstream use: Hamiltonian-connectedness, from the opening and §5.1, five clauses: finite graph → native graph and `Fintype`; four-connectivity → Tau Ceti `SimpleGraph.IsVertexConnected`; planarity → §2.1; arbitrary distinct endpoints → explicit binders; spanning path → Mathlib `Walk.IsHamiltonian` and §5.1. The signature requires `DecidableEq V`, which changes representation, not the finite-graph statement.

Downstream use: three prescribed face edges, from the opening and §6.2, five clauses: finite two-connected graph → native graph and Tau Ceti connectivity; plane rotation and face → §2.1; three edge-membership hypotheses → native subgraph edge sets; cycle → Mathlib `Walk.IsCycle`; relative Tutte conclusion → §1.2 and §6.2. Repeated prescribed edges remain allowed, as in the sources.

Overlap check: read HamiltonianCycles (main, #10191 and #6810), NowhereZeroFlowsAndCycleDoubleCovers (#3515), SurfaceTopology (#271), NoPatchRuleByDiagonalizationPartII (#7944 and its board package), EdgeSeparatorsOfMinorSparseGraphs and MatchingTheory on main; also PlanarMaps and FreeGroupsAndLimitGroups. Rotation genus belongs to EdgeSeparatorsOfMinorSparseGraphs; map operations and face-boundary spanning belong to PlanarMaps; binary cycle modules belong to FreeGroupsAndLimitGroups/Tau Ceti. HamiltonianCycles excludes the planar Tutte targets; the other scopes do not own them. Duplicate ownership is R05. No cited id is dropped by an open revision, and no conflicting edit to this folder was found.

Source independence: 22 passages compared with four mathematical sources (Ozeki, Thomas–Yu, Schmid–Schmidt, Liu–Yu), including definitions, proof routes and headline/docstring statements; no non-mathematically-forced copying found. Largest share: Ozeki, 15 of 32 explicit work-and-locator citations outside the bibliography. Its two sections, introduction and proof, do not match the roadmap's six layers; the needs force bridges → rotations → sides → path existence → applications. Tutte's original text was unavailable for wording comparison.

Research link: Ozeki (2014), introduction p. 418, identifies Tutte paths as tools for Hamiltonicity on surfaces; Thomas–Yu (1994), §§2 and 4, use the path results for projective-planar Hamiltonicity. These published results, rather than the contributor's separate formalization, motivate the headlines. See [Ozeki](https://www.rs.tus.ac.jp/sutjmath/_userdata/50-2/15-SUTJM14-29-ozeki.pdf) and [Thomas–Yu](https://thomas.math.gatech.edu/PAP/ham.pdf).

Scope: mainstream mathematics — combinatorics; [Ozeki, SUT J. Math. 50 (2014)](https://www.rs.tus.ac.jp/sutjmath/_userdata/50-2/15-SUTJM14-29-ozeki.pdf); [Thomassen, JGT 7 (1983)](https://onlinelibrary.wiley.com/toc/10970118/1983/7/2); Tutte, Trans. AMS 82 (1956); [Thomas–Yu, JCTB 62 (1994)](https://www.sciencedirect.com/science/article/pii/S0095895684710586); Sanders, JGT 21 (1996), 24 (1997). Venues verified through article fronts/publisher records; Tutte through the published bibliographies.

The four scope tests pass. The targets are mathematical existence theorems in finite graph theory. Their central notions and headlines have the published sources above; the accessible Ozeki and Thomas–Yu texts establish the connection to surface Hamiltonicity. The contributor's GitHub organization `fireflySentinel-experiments` matches the acknowledged prior-formalization owner, but supplies proof material on another carrier, not unpublished personal headline mathematics. The lowest layer starts directly from pinned simple graphs, walks and connected components. The prior `GNW/PlanarTutte.lean`, `GNW/PlanarOzeki.lean` and `GNW/PlanarThomasYu.lean` files were inspected; their carriers and declaration signatures differ from these targets.

## Not verifiable

- LeanSearch was unavailable (HTTP 500); the duplication audit used direct searches of the pinned libraries and the supplied roadmap heads.
- Tutte 1956, Theorem I p. 100, (3.5) p. 103 and Theorem II p. 115: AMS DOI route returned HTTP 403; Ozeki corroborates the ordinary Hamiltonicity consequence, but the exact two-edge locator in §5.3 was not certified.
- Thomassen 1983, pp. 169–176: Wiley DOI route returned HTTP 403; Ozeki Theorem 1.1 and its introduction supply the statements used here, and Chiba–Nishizeki's author-hosted correction was read.
- Sanders 1996, JGT 21, pp. 43–50: Wiley DOI route returned HTTP 403; the three-edge statement was checked instead in Thomas–Yu (2.7) and Schmid–Schmidt Lemma 18.
- Sanders 1997, JGT 24, pp. 341–345: Wiley DOI route returned HTTP 403; the statement and route were checked in Schmid–Schmidt Theorem 2 and §3.4, arXiv:1707.05994v1.

## Source issues

- **Error** in thomas_yu1994 (Thomas–Yu 1994) at §2, paragraph before (2.1), author manuscript printed p. 5: the source says every empty-set-admissible circuit in a four-connected graph is Hamiltonian; it should be every such circuit with at least four vertices; affects nothing.

## For the human reviewers

- The original Tutte 1956 text was inaccessible through AMS. Verify Theorem II, printed p. 115, for the precise two-prescribed-face-edge statement in README §5.3 and for source wording; other accessible sources do not settle that exact locator.
