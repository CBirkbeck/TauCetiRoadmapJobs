# Review of CombinatorialConvexPolytopes (pull request #4859 at b1c0a15)

**Verdict:** needs changes

**Summary.** Changes are needed because the polygon-angle route rebuilds a boundary construction already owned by a roadmap on main. The numerical checks found no counterexample to the fourteen Lean targets, and elaboration and the dependency checks pass. There are no small corrections and one continuing format note. Source-access and external-code provenance questions remain for human reviewers.

## R01 (P2) — The polygon-angle route rebuilds the boundary construction owned by DiscreteAndEuclideanGeometryDictionary §1.6

The route assigns the same prerequisite to two roadmaps. In TauCetiRoadmap/CombinatorialConvexPolytopes/README.md, §2.4, lines 250–255, “List the vertices … by their angle around a relative interior point” starts a proof that consecutive vertices give all the sides. TauCetiRoadmap/DiscreteAndEuclideanGeometryDictionary/README.md on main, §1.6, lines 267–276, already requires the side description and the angular-order boundary polygon; its Agreement clause explicitly identifies these sides with this roadmap's facets.

Use that section for the cyclic boundary listing and side description, after passing by an affine isometry to the plane of P. Cite DiscreteAndEuclideanGeometryDictionary §1.6 in the route, Needs and supplier contracts, and retain the angle identification and angle-sum proof here. This keeps the angle theorem at its stated generality without planning the boundary construction again.

## N01 — The label on §2.1 still leaves the prior-formalization distinction implicit

In TauCetiRoadmap/CombinatorialConvexPolytopes/README.md, line 165, “[New.]” remains unqualified although lines 580–583 credit an external Euclidean proof. “New in this transported form” would make the distinction clear at the target.

## Previous findings

- R01 — repaired: §2.1, lines 163–165, says “This is the Euler relation for polytopes in Euclidean space of RandomTessellations §1.3”; lines 174–188 transport that statement and its face counts. The earlier ownership repair remains effective.
- C01 — repaired: the description says “It builds on EulerianPosetsAndCdIndex on main” and identifies the RandomTessellations addition and transport.
- N01 — repaired: Scope now says “RandomTessellations §1.3 owns the Euler relation” and “OrderAndChainPolytopes §1.1 asks”; the obsolete branch-status descriptions have not returned.
- N02, carried as N01 in the preceding report — not repaired: “[New.]” remains at §2.1. Carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| IsConvexPolytope | Empty set, square, open interval | Empty hull=∅; four-corner hull=square; finite hull compact, open interval not compact | Positive and negative models separated | None |
| faces | Square top edge, diagonal, empty set | y maximizers=top edge; diagonal cannot be maximizers without all four vertices; faces(∅)={∅} | Correct exposed-set convention | None |
| faceDim | ∅, translated point, segment from (1,0) to (1,1) | Affine dimensions 0,0,1; ordinary linear span of segment has dimension 2 | Affine dimension retained | None |
| faceRank | ∅, point, segment, square | Ranks 0,1,2,3 versus dimensions 0,0,1,2 | Empty face distinguished | None |
| faceNumber | Empty set, square, cube | ∅: all 0; square: (4,4,1,0); cube: (8,12,6,1,0) | Improper and out-of-range counts correct | None |
| IsFacet | Point, segment, square | Facet counts 0,2,4; square vertex dimension gives 0+1≠2 | Convention excludes empty facets | None |
| Face | Square and cube | Poset cardinalities 10 and 28; square vertex-to-top interval has 4 elements | Inclusion order matches | None |
| IsSimplicialPolytope | Tetrahedron, cube, point | Facet vertices/ranks: 3/3 versus 4/3; point has 0 facets | Cube excluded; point included | None |
| IsSimplePolytope | Cube, octahedron, point | Edges per vertex: 3=3, 4≠3, 0=0 | Octahedron excluded | None |
| hVector | Pentagon, octahedron, cube, ∅ | (1,3,1), (1,3,3,1), (1,5,−1,1), (1) | Transform does not assume simpliciality | None |
| IsShelling | Square edges 01,12,23,30 versus 01,23,12,30 | First order: successive old intersections have 1,1,2 vertices; second order's first intersection is empty | Wrong order rejected | None |
| restrictionCard | Square order 01,12,23,30 | Restriction sizes (0,1,1,2); histogram (1,2,1)=h | Correct restriction convention | None |
| momentCurve | t=2, d=0,1,3 | (), (2), (2,4,8) | Exponents begin at one | None |
| cyclicPolytope | T={0,1,2}, d=1,2 | d=1: [0,2], two vertices; d=2: triangle with three vertices | Exceptional dimension-one input excluded | None |
| interiorAngle | Square corner, interval midpoint, singleton, ∅ | Suprema π/2, π, 0, 0 respectively | Angle definition evaluated on and off vertices | None |
| IsEulerian | Singleton poset, two-chain, three-chain | μ(bottom,top)=1,−1,0; predicted signs 1,−1,1 | Three-chain is negative control | None |
| §1.1 vertices and faces | Square; ∅ | Four extreme/exposed points; 10 faces; top edge=hull of its two vertices; ∅ has 0 vertices and 1 face | Conclusions compatible, including empty case | None |
| §1.2 vertex figures | Cube, octahedron, point | Faces through vertex: 8,10,1; figure faces: triangle 8, square 10, empty polytope 1; ranks drop by 1 | Bijection and boundary case match | None |
| §1.3 graded lattice and diamonds | Square; cube; empty polytope | Square: 8 rank-two intervals, each with 2 intermediates; cube: 48; ∅: 0; covers increase rank by 1 | Computed on every interval | None |
| §2.1 Euler relation | Point, segment, square, cube, ∅ | 1=1; 2−1=1; 4−4+1=1; 8−12+6−1=1; ∅ gives 0≠1 | Nonemptiness necessary | None |
| §2.1 higher-dimensional Checks | 4-cube, 4-cross-polytope | 16−32+24−8+1=1; 8−24+32−16+1=1 | Both equal supplier value | None |
| §2.1 transport | Square under (x,y)↦(2x,y), embedded planar square | Face dimensions 0,1,2 and counts (4,4,1) on both sides; Euler sum 1=1 | Ambient dimension does not enter count | None |
| §2.2 Eulerian face poset | Octahedron vertex-to-top interval; singleton interval | Alternating ranks 1−4+4−1=0; μ(vertex,top)=−1=(−1)^3; singleton μ=1=(−1)^0 | Signs and induction base agree | None |
| §2.3 three-dimensional inequalities | Tetrahedron; cube | Tetrahedron: 6=6,4=4 both ways; cube: 12<18,6<12,12=12,8=8 | Both equality characterizations agree | None |
| §2.3 negative equality control | Square pyramid; triangular prism | Pyramid: 8<9,5<6 both ways; prism: 9<12,5<8,9=9,6=6 | Neither equality for pyramid; simple equality for prism | None |
| §2.4 angle sum | Equilateral triangle, square, regular hexagon | 3π/3=π=(3−2)π; 4π/2=2π=(4−2)π; 6·2π/3=4π=(6−2)π | Values agree | R01 concerns ownership of boundary input |
| §2.5 Descartes | Cube, regular tetrahedron, octahedron, right triangular prism | 8π/2=4π; 4π=4π; 6·2π/3=4π; prism 6·2π/3=4π | Defects use face angles | None |
| §3.1 simplex faces | Triangular facet of octahedron; point's empty proper face | Subsets of sizes 0,1,2,3 span ranks 0,1,2,3; empty proper face has rank/cardinality 0=0 | Empty subset treated separately | None |
| §3.2 simplicial Dehn–Sommerville | Pentagon, octahedron, 4-cross-polytope, ∅; cube negative control | h equals reverse: (1,3,1), (1,3,3,1), (1,4,6,4,1), (1); cube h₁=5≠−1=h₂ | Simplicial hypothesis needed | None |
| §3.2 supplier polynomial identity | Octahedron, x=2; empty polytope | g(1)=27=−g(−2); empty supplier sums 0=0, treated separately from g=1 | Coefficients and exceptional case match | None |
| §3.3 simple Dehn–Sommerville | Segment, cube, 4-cube, empty set | Both sides: (1,−1), (1,−3,3,−1), (1,−4,6,−4,1), (0) | All permitted k evaluated | None |
| §3.4 shellings | Square, pentagon, tetrahedron, octahedron | Counts 16,40,24,4224; histograms always (1,2,1),(1,3,1),(1,1,1,1),(1,3,3,1)=h | Every vertex has a star-first order | None |
| §3.5 cyclic h-vector | C(6,3), C(8,4), C(8,5), C(9,6) | h=bound: (1,3,3,1); (1,4,10,4,1); (1,3,6,6,3,1); (1,3,6,10,6,3,1) | Exact binomial values | None |
| §3.5 neighbourliness | d=4, S={0,1}; S=∅ | t²(t−1)² at 0,1,2 gives 0,0,4; empty product=1, but empty hull is exposed | Empty set bypasses polynomial hyperplane | None |
| §3.5 face-count Checks | C(7,4), C(8,4), C(9,6) | Proper f=(7,21,28,14), (8,28,40,20), (9,36,84,117,90,30) | Counts from facet subsets agree | None |
| §3.6 McMullen inequality | Octahedron; 4-cross-polytope | 3≤3,6≤12,3≤15; respectively 4≤4,12≤20,12≤36,4≤28 | Every permitted k evaluated | None |
| §3.6 h and f bounds | 4-cross-polytope against C(8,4) | h: (1,4,6,4,1)≤(1,4,10,4,1); f: (8,24,32,16)≤(8,28,40,20); top 1=1; higher 0=0 | Bound includes all face numbers | None |
| §3.6 degeneracies | ∅, point, segment | h bounds (1)≤(1), (1)≤(1), (1,1)≤(1,1); matching cyclic face counts 0,1,(2,1) | Natural subtraction causes no counterexample | None |
| §3.6 vertex-figure identity | Octahedron, k=0,1,2 | Six square figures give sums 6,12,6; (k+1)hₖ₊₁+(3−k)hₖ gives 6,12,6 | Empty-face rank convention agrees | None |

- Sources: seven requested locators read in two texts: Gallier2008 Theorem 7.4 (p. 117), Corollary 7.5 (p. 119), Theorem 7.8 (p. 127), Propositions 7.9–7.10 (pp. 130–132); Pak2009 Theorems 8.1 (pp. 72–73) and 25.3 (p. 242). Five additional definition/docstring passages compared below.
- Native definitions opened: Mathlib/Analysis/Convex/Exposed.lean:55 (`IsExposed` does not require convexity or nonemptiness); TauCeti/Analysis/Convex/Polyhedron/Basic.lean:62 (`IsConvexPolyhedron` uses continuous affine inequalities, without boundedness). The roadmap adds finite-hull and finite-dimensional hypotheses.
- Twelve principal library conclusions opened: TauCeti/Analysis/Convex/Polyhedron/Face.lean:191, :216, :226; Polyhedron/MinkowskiWeyl.lean:114; MinkowskiCaratheodory.lean:85; Polyhedron/Facet.lean:185; Polyhedron/Simplex.lean:35; Extreme.lean:238; Exposed.lean:82, :138, :143; Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean:173. The finite-hull interface combines these rather than rebuilding polyhedral face theory.
- Seven transport/counting inputs checked at the pins: `ContinuousLinearEquiv.ofFinrankEq`, `LinearMap.image_convexHull`, `AffineMap.map_vectorSpan`, `LinearEquiv.finrank_map_eq`, `IsExposed.isCompact`, `IncidenceAlgebra.mu_apply`, `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`; angle-additivity hypotheses were also read in Mathlib/Geometry/Euclidean/Triangle.lean:368.
- Lean: original file and all 30 independent `#check @name` probes elaborate; the 14 theorem signatures retain their required finite-dimensional hypotheses. `IsEulerian` drops Fintype and BoundedOrder exactly like its supplier; §2.2 explicitly carries both. No changed signature was needed. All 14 one-tactic probes failed to close with `rfl`, `simp` or `infer_instance`; no direct native theorem with the complete target was located.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent original-file elaboration and three downstream-use probes produced only the 14 expected sorry warnings. No failed automatic check was set aside.
- Repository checks: the folder is new, with no base units to preserve or fingerprint changes to classify; core=true is appropriate. The outside-folder diff is empty after the two authorized roadmap folders and fingerprint record are excluded. The title and description disclose the new folder, supplier change, section exchange and library-interface rewrite.
- Filed text: none found.

Dependency output: `depcheck: 164 roadmaps, 1089 edges, 0 problem(s)`.

Section output: `sections: 0 finding(s) against 9c0ef690386a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | RandomTessellations §1.1 | yes, README:116; Suggested.lean:372 | yes | Faces are nonempty compact exposed sets, graded by vectorSpan dimension |
| 2.1 | RandomTessellations §1.3 | yes, README:162 at this head | yes | Nonempty finite hull, intrinsic dimension, alternating count 1 |
| Layer 2 Dependencies | RandomTessellations §1.1, §1.3 | yes | yes | Same transport inputs; signs explicitly repeated |
| 2.2 / Layer 2 Dependencies | EulerianPosetsAndCdIndex, Conventions (Eulerian) | yes, main README:58; Suggested.lean:58 | yes | Identical Möbius-sign predicate; no independent Eulerian-poset theory planned |
| 3.2 / Layer 3 Dependencies | EulerianPosetsAndCdIndex §2.2 | yes, main README:164; Suggested.lean:70 | yes | Proper Boolean lower intervals, rank n, sums indexed i<n |
| Scope | ConvexAnalysisAndDuality §1.3 | yes, main README:167 | yes | Minkowski–Weyl; pinned Tau Ceti supplies the used direction |
| Scope | LatticePointEnumeration §5.1 | yes, main README:483 | yes | Rational/lattice refinement, including finite vertices and hull reconstruction |
| Scope | RandomTessellations §3.1 | yes | yes | Averaged incidence Euler relation consumes its §1.3 |
| Scope | IntegralGeometryOfConvexBodies, Beyond this roadmap | yes, main README:759 | yes | Polytope Euler relation expressly outside its implementation scope |
| Scope | OrderAndChainPolytopes §1.1 | yes, main README:26 | yes | Dimension, facets and face-lattice comparisons named for the two polytopes |

Headlines checked: face-lattice finiteness, vertex figures and grading; Euler–Poincaré and Eulerianity; three-dimensional bounds and equality cases; polygon angle sum and Descartes; both Dehn–Sommerville forms; shellings; cyclic-polytope structure; McMullen inequality and upper bounds. All fourteen have Lean targets on native carriers with real definitions; no headline is omitted or represented by sorry'd data.

Downstream use: Euler–Poincaré, five clauses: finite hull → IsConvexPolytope/§1.1; nonempty intrinsic-dimensional input → §2.1; face count → faceNumber and RandomTessellations §1.1; Euclidean relation → RandomTessellations §1.3; alternating integer sum → §2.1. Direct use of the Lean target elaborates.

Downstream use: simplicial Dehn–Sommerville, five clauses: simpliciality → IsSimplicialPolytope/§3.1; finite graded face poset → §§1.1,1.3; Eulerianity → §2.2; Boolean proper intervals → §3.1 and EulerianPosetsAndCdIndex §2.2; h transform and symmetry for k≤d → hVector/§3.2. Direct use of the Lean target elaborates.

Downstream use: simplicial upper bound, six clauses: simplicial finite hull and intrinsic dimension → §§1.1,3.1; vertex count → extremePoints and §1.1; star-first shelling count → §3.4; cyclic comparison object with matching vertex count → §3.5; h inequality → §3.6; all-index face comparison → §3.6, with top/higher-dimensional counts checked separately. Direct use of the Lean target elaborates without additional hypotheses.

Overlap check: read DelaunayTriangulations (#4857), EulerianPosetsAndCdIndex (main), RegularCellComplexes (main and #7637), UnimodularTriangulationsAndKnudsenMumfordWaterman (#6810), IntegerHullsAndChvatalGomoryCuts (#4685), DiscreteAndEuclideanGeometryDictionary (main), LatticePointEnumeration, ConvexAnalysisAndDuality, OrderAndChainPolytopes, IntegralGeometryOfConvexBodies and RandomTessellations. Eulerian-poset theory belongs to EulerianPosetsAndCdIndex; Euclidean Euler to RandomTessellations; abstract shellability to RegularCellComplexes, with geometric polytope shellings here; rationality to LatticePointEnumeration; native polyhedral face theory to Tau Ceti. The polygon boundary construction belongs to DiscreteAndEuclideanGeometryDictionary §1.6 (R01). Delaunay, lattice triangulations and integer hulls add distinct structures. Object searches of open heads, main and readable board packages found no second copy of this roadmap or duplicate fully qualified Lean name.

Source independence: twelve passages compared with two mathematical texts, including the seven readable sampled locators and five further passages (h-vector convention, simple-polytope convention, moment-curve definition, angle-defect convention and the Dehn–Sommerville docstring). No copied exposition or reused table was identified. Largest share: ZieglerDiscGeoI, 11 of 21 keyed citation sites before References; its wording and contents remain untested. Gallier's contents do not determine this roadmap's order: Euler and Eulerianity precede shellings, and the poset route supplies Dehn–Sommerville independently. Stated needs force vertex figures before grading, §3.2 before §3.5, and §§3.4–3.5 before §3.6.

Research link: McMullen (1970) proves the upper bound theorem through shelling counts; Bruggesser–Mani (1971) supplies line shellings. Gallier2008 §7.4 explicitly connects these results. The face-lattice Eulerianity here supplies the setting for the Bayer–Billera/Bayer–Klapper enumerative theory named in EulerianPosetsAndCdIndex.

Scope: mainstream mathematics — polytope combinatorics: Ziegler, Springer GTM 152 (1995), central theory; McMullen, Mathematika 17 (1970), upper bounds; Bruggesser–Mani, Math. Scand. 29 (1971), shellings. Venues verified through [Springer](https://link.springer.com/book/10.1007/978-1-4613-8431-1), [Cambridge](https://www.cambridge.org/core/journals/mathematika/volume/542A8225AA64FF78FBA87FED40A2DA5A), and the [journal record](https://journals.msp.org/mscand/article/view/2310).

Scope evidence: the field is geometry and enumerative combinatorics. Ziegler's notes, Gallier's arXiv notes and Pak's manuscript present classical published notions, rather than introducing personal mathematics; their named authors and the cited repository owners do not match brettkoonce. Descartes' angular-defect theorem is also stated in the [Cambridge foreword to Polyhedron Models](https://www.cambridge.org/core/books/abs/polyhedron-models/foreword/95AD43666BAF058FB8B2E96791B480E3). The programme serves polytope face-number theory, with its lowest rung directly on pinned convex hulls, exposed subsets and polyhedral faces.

## Not verifiable

- ZieglerDiscGeoI: the cited FU Berlin URL timed out; Lemma 2.23, Propositions 2.25–2.26 and 2.30–2.32, Corollaries 2.27, 2.44–2.45 and 3.59, Theorems 2.36 and 2.43, Lemmas 2.41 and 3.89–3.90, and Definition 3.77 were not certified against that text.
- BruggesserMani1971: the publisher landing page and venue were verified; the sources service refused its unclassified host, so Lemma 2, Proposition 2 and the Corollary were not read in the primary text. Gallier provides a readable shelling statement and proof.
- McMullen1970: the DOI resolved to a Wiley page returning HTTP 403; pp. 181–183 were not read. The numerical checks and reconstructed argument do not certify the locator.
- External formalization claims in README:543–606, including absence of sorry, exact generality and licence compatibility, were not independently certified against all cited external commits; they are not dependencies of the Lean build.

## Source issues

- **Misprint** in Gallier2008 at the proof of Corollary 7.5(2), printed p. 119: the source says supporting facets are partitioned by whether they contain the exterior point x; it should be whether they contain the vertex v; affects the proof.
- **Misprint** in Gallier2008 at the proof of Theorem 7.8, printed p. 127: the source says the reversed restriction set is R_j minus F_j; it should be the vertices of F_j minus R_j; affects the proof.
- **Error** in Gallier2008 at Proposition 7.9, printed p. 130: the source says every sampled moment-curve point is a vertex when n>d; it should additionally require d≥2 or n=d+1 for that conclusion; affects nothing. The roadmap already excludes d=1,n=3, whose hull has two vertices.
- **Error** in Pak2009 at Remark 8.2, printed p. 73: the source says f_(d−2)−d f_(d−1) is at least positive C(d+1,2); it should be at least −C(d+1,2), from h₂≥h₁; affects nothing. The cube gives −6, not a number at least 6.

## For the human reviewers

- Not tested: ZieglerDiscGeoI carries 11 of 21 keyed citation sites. Its text and contents could not be read, so wording and arrangement against the principal source remain unchecked.
- Access: Bruggesser–Mani's publisher page is verified, but the sources service does not classify its host; McMullen's DOI returned HTTP 403. Their primary-text locators remain uncertified.
- Licence: README:597–606 identifies two definitions as coinciding in content with google-deepmind/formal-papers. External code provenance and licence compatibility were not independently settled; mathematical agreement alone does not certify permission to reuse code.
