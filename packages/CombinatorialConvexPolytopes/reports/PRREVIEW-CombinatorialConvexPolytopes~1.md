# Review of CombinatorialConvexPolytopes (pull request #4859 at 4eecc1c)
**Verdict:** needs changes

**Summary.** Changes are needed: three proof passages fail on empty faces or the first shelling facet, and the independent Euler–Poincaré target duplicates RandomTessellations §3.1. The stated Lean targets elaborate, and the computed examples support their formulas. There are two small corrections and no format notes. Three source texts remain unavailable; in particular, a human must arrange the wording and contents comparison against Ziegler's notes.

## R01 (P2) — The interval-dimension formula is wrong when the lower face is empty.

The route in §1.2, `TauCetiRoadmap/CombinatorialConvexPolytopes/README.md:103`, cannot use “dimension `dim F - dim G - 1`” for the explicitly included case `G = ∅`. The conventions at lines 42–44 assign the empty face dimension zero. For a segment F, the formula therefore gives zero, whereas `[∅, F]` has four elements and is the face lattice of a one-dimensional segment; a point's face lattice has two elements.

State that `[∅, F]` is the face lattice of F itself. Apply the displayed quotient-dimension formula to nonempty strict lower faces, and treat `G = F` as the one-element lattice of the empty polytope. This changes the route, not the graded-lattice target.

## R02 (P2) — The Euler relation already has an owner on main.

Planning a second proof of the same Euler relation leaves two roadmaps owning it. `TauCetiRoadmap/RandomTessellations/README.md:349–352`, on main, expressly owns the polytope Euler relation as a prose target in §3.1. The ownership paragraph at `TauCetiRoadmap/CombinatorialConvexPolytopes/README.md:444–452` acknowledges this and then calls §2.1 “a separate statement” because it changes the ambient carrier, counting representation and proof route. Those changes do not define another theorem: finite-dimensional real normed spaces admit linear equivalences with Euclidean space, and the paragraph itself identifies its nonempty compact exposed faces with the faces counted here. On the cube both counts are `(8, 12, 6, 1)` and both Euler sums are `1`.

Keep RandomTessellations §3.1 as the owner. Replace §2.1's independent Euler-proof commitment and the separate-ownership claim with that citation, and specify the face-count transport needed to obtain this formulation. If the supplier needs a more general statement, append that statement in its appropriate layer in the same pull request and cite it. Preserve the section as the place where the downstream targets obtain the Euler relation.

## R03 (P2) — A point has a proper face but no facet under these definitions.

The route of §3.1 starts with “A proper face lies in a facet” (`TauCetiRoadmap/CombinatorialConvexPolytopes/README.md:281`). This excludes an allowed input: for the simplicial polytope `P = {v}`, its empty face is proper, but `IsFacet P F` requires `faceDim F + 1 = 0`, which no natural number satisfies. A Lean probe using the actual definitions verified that the empty set is a proper face of a singleton and that a singleton has no facet.

Handle the empty face directly, with its empty affinely independent vertex family and rank zero. Then use the facet argument for a nonempty proper face. The theorem's present generality can stay.

## R04 (P2) — The first shelling facet must be exempt from the nonempty-intersection condition.

The claimed equivalence with `IsShelling` fails at the first facet: §3.4 says that “each facet meets the union of the earlier ones in a nonempty union of its own facets” (`TauCetiRoadmap/CombinatorialConvexPolytopes/README.md:348–350`). In a clockwise shelling of a square, the first edge meets the empty preceding union in the empty set. Every nonempty union of that edge's facets contains an endpoint. The actual Lean definition, at `Suggested.lean:75–78`, imposes its intersection condition only when an earlier index exists.

Change “each facet” to “each facet after the first”. Keep the first facet's empty restriction set, which supplies the contribution to `h₀`.

## C01 — The core classification is missing.

`TauCetiRoadmap/CombinatorialConvexPolytopes/metadata.toml:1` contains only `topic = "math.CO"`. This roadmap builds convex geometry and combinatorics, so add `core = true`; otherwise workers selecting core roadmaps pass it over.

## C02 — The description still calls roadmaps on main open pull requests.

The description says “EulerianPosetsAndCdIndex (an open pull request, declared below)” and “OrderAndChainPolytopes (open pull request by Jin-Cheng Guu)”. Both folders are present on main, and the former's Conventions and §2.2 already provide the cited contracts. Say “EulerianPosetsAndCdIndex on main” and “OrderAndChainPolytopes §1.1”. Likewise remove the obsolete parenthesis at `TauCetiRoadmap/CombinatorialConvexPolytopes/README.md:455`. The title and description otherwise correctly identify this as a new roadmap; no existing sections or declarations were removed.

## Verified sound

The headline targets are the face lattice and vertex figures (§§1.1–1.3), Euler and the Eulerian property (§§2.1–2.2), three-dimensional bounds and angle identities (§§2.3–2.5), simplicial faces, both Dehn–Sommerville forms and shellings (§§3.1–3.4), and cyclic polytopes and the upper bound theorem (§§3.5–3.6). All fourteen have signatures. The following computations test the definitions, each target and every finding; they do not certify the inaccessible source locators.

| Statement | Instances tried | Computed left side / construction | Computed right side / comparison | Result; change |
|---|---|---|---|---|
| `IsConvexPolytope` | Empty set; interval; entire real line | Empty hull; hull of `{0,1}`; finite real hull bounded | `∅`; `[0,1]`; ℝ unbounded | First two satisfy; line excluded |
| `faces` | Square edge; square diagonal; empty polytope | Maximizers of x-coordinate give edge; diagonal midpoint interior; only empty subset | Edge exposed; diagonal not exposed; `faces ∅ = {∅}` | Correct distinction |
| `faceDim` | Empty set, point, segment, square | Vector-span ranks `0,0,1,2` | Declared dimensions `0,0,1,2` | Correct; R01 concerns its use |
| `faceRank` | Empty set, vertex, edge, square | `0,1,2,3` | Maximal-chain positions `0,1,2,3` | Correct empty-face shift |
| `faceNumber` | Empty set; square; out-of-range index | `f(∅)=(0)`; square `(4,4,1)`; `f₃=0` | Nonempty faces by dimension: `0`; `4,4,1`; none | Correct |
| `IsFacet` | Square; point | Four edges; no nonempty face with dimension plus one zero | Four codimension-one faces; zero facets | Correct; R03 |
| `Face` | Point and square | `2` and `10` subsets with inclusion order | Empty/whole point; empty, four vertices, four edges, square | Correct carrier |
| `IsSimplicialPolytope` | Tetrahedron, octahedron, cube, point | Facet vertex counts `3,3,4,none` | Affinely independent: true, true, false, vacuous | Correct distinction |
| `IsSimplePolytope` | Cube, octahedron, triangular prism, point | Edges per vertex `3,4,3,0` | Dimensions `3,3,3,0` | True, false, true, true |
| `hVector` | Square; cube; empty set | `(1,2,1)`; `(1,5,−1,1)`; `(1)` | Binomial transform of `(4,4,1)`; `(8,12,6,1)`; `(0)` | Correct; cube symmetry correctly fails |
| `IsShelling` | Square clockwise order; opposite edges first | Each later edge meets prior boundary at endpoints; disjoint second edge has no ridge | First order true; opposite-first false | Correct; R04 concerns prose |
| `restrictionCard` | Clockwise square shelling | Sizes `0,1,1,2` | Counts by size `(1,2,1)` | Correct |
| `momentCurve` | d=0; d=3, t=−2 | Empty tuple; `(−2,4,−8)` | Powers starting at one | Correct signs and indexing |
| `cyclicPolytope` | d=1, T={0,1,2}; d=0, singleton T | Segment `[0,2]`; one point | Two vertices, not three; dimension zero | §3.5 excludes the first vertex claim |
| `interiorAngle` | Singleton; square vertex; square interior | `sup ∅=0`; `π/2`; `π` | Degenerate value; right angle; opposite rays | Correct; vertex hypothesis matters |
| `IsEulerian` | Segment face lattice; three-element chain | Endpoint Möbius values `1`; `0` | Rank-two sign `1`; `1` | Segment satisfies; chain fails |
| §1.1 `faces_spec` | Segment; square; cube | Vertex counts `2,4,8`; face totals `4,10,28` | Hull recovers each face; face intersections stay among listed faces | Compatible with all clauses |
| §1.2 `face_graded` | Square; four-cube | Ranks `0…3`, `0…5`; `8`, `248` rank-two intervals | Each cover increment `1`; every such interval has `2` intermediates | Target passes |
| §1.2 interval route | G=∅, F=segment | Claimed dimension `1−0−1=0` | Actual quotient lattice has `4` elements, dimension `1` | False; R01 |
| §1.3 `vertexFigure_faces` | Cube at origin; octahedron at e₁; point | Triangle `(3,3,1)`; square `(4,4,1)`; empty section | Faces through vertex have shifted ranks `0…3`; point rank `1→0` | Correct correspondence |
| §2.1 `euler_poincare` | Point, segment, tetrahedron, cube, octahedron, empty set | `1`; `2−1`; `4−6+4−1`; `8−12+6−1`; `6−12+8−1`; `0` | `1,1,1,1,1`; empty excluded | Formula passes; ownership R02 |
| §2.2 `isEulerian_face` | Square bottom-to-top; cube vertex-to-top; empty lattice | Möbius values `−1,−1,1` | Rank-difference signs `−1,−1,1` | All 13,773 sampled intervals agree |
| §2.3 three-dimensional bounds | Cube; octahedron; square pyramid | Cube `12≤18,6≤12,12≤12,8≤8`; octahedron `12≤12,8≤8,12≤18,6≤12` | Simple equality only; simplicial equality only; pyramid `5<6` both ways | Bounds and both converses pass |
| §2.4 polygon angle sum | Equilateral triangle; square; regular hexagon | `3(π/3)=π`; `4(π/2)=2π`; `6(2π/3)=4π` | `(3−2)π`; `(4−2)π`; `(6−2)π` | Correct |
| §2.5 Descartes | Regular tetrahedron; cube; octahedron; right equilateral prism | `4π`; `8(π/2)`; `6(2π/3)`; `6(2π/3)` | `4π` in every case | Correct normalization |
| §3.1 `properFace_simplex` | Tetrahedron triangle; square edge; point's empty face | Subset-hull ranks `0,1,2,3`; `0,1,2`; `0` | Subset cardinalities; empty family independent | Target passes; route R03 |
| §3.2 `hVector_symm` | Octahedron; four-cross-polytope; empty polytope | `(1,3,3,1)`; `(1,4,6,4,1)`; `(1)` | Reversed vectors identical | Correct |
| §3.3 simple Dehn–Sommerville | Cube; four-cube; triangular prism; segment | `(1,−3,3,−1)`; `(1,−4,6,−4,1)`; `(1,−2,2,−1)`; `(1,−1)` | Identical vectors from the opposite sums | Correct for every k |
| §3.4 `shelling` | Square, pentagon, tetrahedron, octahedron | `16,40,24,4224` shellings; restriction counts `(1,2,1),(1,3,1),(1,1,1,1),(1,3,3,1)` | Respective h-vectors; all `4,5,4,6` vertices admit star-first orders | Target passes |
| §3.4 first-facet route | First square edge | Intersection with preceding union `∅`; restriction size `0` | Nonempty union of endpoint facets has cardinality ≥1 | False equivalence; R04 |
| §3.5 `cyclicPolytope_spec` | C(6,3); C(8,4); C(8,5); C(9,6) | h=`(1,3,3,1);(1,4,10,4,1);(1,3,6,6,3,1);(1,3,6,10,6,3,1)` | Binomial formula gives exactly those vectors | Correct |
| §3.6 `upperBound` | Octahedron; four-cross-polytope; empty set; point | Octahedron `3≤3,6≤12,3≤15`; four-cross h=`(1,4,6,4,1)`; both d=0 cases `h₀=1` | Four-dimensional bound `(1,4,10,4,1)`; d=0 bound `1` | Correct, including truncated subtraction |
| §3.6 face comparison | Four-cross-polytope against C(8,4); j>4 | `(8,24,32,16,1)`; `0` | `(8,28,40,20,1)`; `0` | Coordinatewise inequality |
| Layer 3 example | C(7,4) | f=`(7,21,28,14,1)`; h=`(1,3,6,3,1)` | `21=C(7,2)`; cyclic bound attained | Correct |

Additional face-vector computations were `f(C(8,5))=(8,28,52,50,20,1)`, `f(C(9,6))=(9,36,84,117,90,30,1)`, and `f([0,1]⁴)=(16,32,24,8,1)`. Their alternating sums are respectively `1,1,1`; their face-rank Möbius signs and diamonds agree with the targets.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2; Layer 2 Dependencies | EulerianPosetsAndCdIndex, Conventions (Eulerian) | Yes, main README:58–60 and Suggested.lean:60 | Yes | Same Möbius-sign predicate; the face grading is supplied here |
| 3.2; Layer 3 Dependencies | EulerianPosetsAndCdIndex 2.2 | Yes, main README:164–169 and Suggested.lean:73 | Yes | Requires Eulerianity and Boolean proper lower intervals; supplied by §§2.2 and 3.1 |

Downstream use: Eulerian face lattice, five clauses: polytope and exposed faces → §1.1; rank/finite grading → §1.2; vertex-figure reduction → §1.3; Euler sums → §2.1, ownership repair R02; Möbius recurrence and predicate → Mathlib `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne` and EulerianPosetsAndCdIndex Conventions. The Lean theorem explicitly retains all order instances and the grade comparison.

Downstream use: Descartes' theorem, four clauses: finite-dimensional real inner-product ambient space → Mathlib instances and explicit Lean binders; three-dimensional polytope and facet incidences → §§1.1–1.2; polygon interior-angle sums → §2.4; total defect equals 4π → §2.5 with the Euler input of §2.1. The nested finite-support sums are over vertices and incident facets.

Downstream use: simplicial upper bound, six clauses: finite simplicial polytope and its vertex count → §§1.1 and 3.1; h-vector → Conventions; symmetry → §3.2 and EulerianPosetsAndCdIndex §2.2; vertex-star shellings and restriction counts → §3.4; comparison cyclic polytope → §3.5; inequalities for all allowed k and every face index j → §3.6. All clauses occur in the elaborated signatures; the d=0 and out-of-range face indices were tested separately.

- Source sample: all 14 requested targets examined; 8 cited loci checked in 3 readable texts, plus Gallier Definition 7.5 and Proposition 7.7. Hliněný §3, pp. 4–6; Gallier Theorem 7.4, p. 117, Corollary 7.5, p. 119, Theorem 7.8, p. 127, Propositions 7.9–7.10, pp. 130–132; Pak Theorem 8.1, pp. 72–73, and Theorem 25.3, p. 242. Other requested locators are listed below as unverified.
- Native-library comparison: opened exposed-face operations in `Mathlib/Analysis/Convex/Exposed.lean:55–140`, extreme-point hull containment in `Extreme.lean:293`, finite-hull compactness in `Topology.lean:367`, affine-independent rank in `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean:171`, Möbius recurrence in `Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean:383–388`, triangle-angle identities in `Mathlib/Geometry/Euclidean/Triangle.lean:316,369`, and `TauCeti/Analysis/Convex/Polyhedron/Basic.lean:56`; none provides the fourteen combined targets.
- Ownership: read all 6 distinct closest-roadmap scopes, both RegularCellComplexes heads, the EulerianPosetsAndCdIndex revision, and 4 additional named boundary roadmaps; searched main, open work and board packages by object. Resolved both supplier contracts on main; R02 is the confirmed duplicate.
- External provenance: read 8 cited PaperLib files at `91adefe`, Kalai's Euler proof at `41deb21`, and 3 atlas-lean files at `3641e5c`; verified the displayed statements and relevant ambient/full-dimension hypotheses. No proof code was imported or executed.
- Automatic checks: all reported checks passed, including the targeted build, dependency check and supplier-gap check; no failed check was set aside. Independent dependency run: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. The section check is unavailable in this checkout.
- Lean verification: direct elaboration succeeded with precisely 14 `sorry` warnings; checked all 30 elaborated types. No required theorem binder disappeared. `IsEulerian` drops unused finiteness/boundedness binders exactly as its supplier does; its use here retains them explicitly. All 14 targets resisted `simp`, `rfl` and `infer_instance`; inspected library near-matches supplied no single-lemma proof. The singleton-facet boundary probe elaborated.
- Computation: 17 rational-coordinate models, 13,773 intervals and 4,440 diamond intervals; all advertised shelling counts recomputed by exhaustive enumeration. No target was replaced by a computational claim; these are review tests only.
- Filed text: none found.

Overlap check: read EulerianPosetsAndCdIndex (main and #6810), DelaunayTriangulations (#4857), RegularCellComplexes (#7635 and #7637), DiscreteAndEuclideanGeometryDictionary (#7843 and its package), UnimodularTriangulationsAndKnudsenMumfordWaterman, and LatticePointEnumeration. Eulerian-poset Dehn–Sommerville belongs to EulerianPosetsAndCdIndex; regular-cell shellings to RegularCellComplexes; finite-point triangulations to DelaunayTriangulations; polygon boundary/incircle and parallelohedron results to the dictionary; lattice triangulations and lattice-point enumeration to their respective roadmaps. This roadmap owns exposed-polytope face theory and its polytope-specific shelling/counting statements. Separately, RandomTessellations owns the Euler relation (R02); ConvexAnalysisAndDuality owns Minkowski–Weyl. No second copy, dropped cited id or competing edit of this folder was found.

Source independence: 13 passages compared with 3 readable sources; no unforced shared wording found. Ziegler [Z] has the largest share, 19 of 34 full locator occurrences in target prose, excluding the reference-list recap and inline repetitions. Gallier's and Pak's contents do not determine these three layers. Ziegler's text and contents were unavailable, so independence against that source remains unverified.

Research link: shellings, Dehn–Sommerville and cyclic face numbers supply the extremal face-number theory culminating in McMullen's upper bound theorem (1970). Gallier §7.4, pp. 130–132, and [McMullen's publisher abstract](https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/S0025579300002850) substantiate that connection; the roadmap's last layer explicitly targets it.

Scope: mainstream mathematics — convex geometry/combinatorics; Ziegler (Springer, 1995), Federico (Springer, 1982), Bruggesser–Mani (Math. Scand. 29, 1971), McMullen (Mathematika 17, 1970), Hliněný (Springer, EuroComb 2021). Publisher pages and Hliněný's bibliography verify venues. The cited Gallier, Pak and Ziegler manuscripts present this published theory.

Scope evidence: the targets are mathematical theorems about finite convex hulls, face incidence and extremal face counts. Published coverage is verified through [Ziegler's monograph](https://link.springer.com/book/10.1007/978-1-4613-8431-1), [Federico's treatment of Descartes](https://link.springer.com/book/10.1007/978-1-4612-5759-2), [Bruggesser–Mani's journal record](https://journals.msp.org/mscand/article/view/2310), McMullen's record above, and Hlineny2016, bibliography item 4, p. 6. The manuscripts' authors and the named repository owners are distinct from brettkoonce; no target is presented as that contributor's new mathematics. The lowest layer directly extends pinned `convexHull`, `IsExposed`, `extremePoints` and `vectorSpan`, so it meets the existing library without an intervening foundational programme. The standard extremal theory supplies the importance-and-fit connection. No maintainers' exception was needed.

## Not verifiable

- Ziegler2013, all cited locators in §§1.1–1.3, 2.3, 3.1 and the routes of §§2.1, 3.3–3.6: the sources service could not certify the cited FU Berlin wiki URL as an author page; text and contents were not retrieved, and no alternative host was sought.
- BruggesserMani1971, Lemma 2, Proposition 2 and its Corollary, Proposition 3: official publisher metadata was readable, but the sources service could not retrieve/classify the full text; Gallier independently verifies the shelling statements used in §3.4.
- McMullen1970, pp. 181–183 and the proof of Lemma 3: DOI resolution reached a Wiley HTTP 403; the publisher abstract verifies the result's scope, not those proof steps.
- The section check is unavailable because this checkout lacks `.github/scripts/check_sections.py`; no replacement checker was written.
- External-provenance claims not fully certified: PaperLib's rank-three face polynomial, asymptotic bound/pulling and sphere/Gauss–Bonnet files; XTRose29's contest solution; Isabelle's AFP proof. The attempted Gauss–Bonnet module path returned 404 and repository-tree retrieval did not complete. These are not treated as pinned suppliers or as verified absence claims.

## Source issues

- **Misprint** in Gallier2008 at Corollary 7.5(2), proof, p. 119: the source classifies supporting facets by whether they contain the exterior point x; it should classify them by whether they contain the vertex v; affects the proof.
- **Error** in Gallier2008 at Corollary 7.5(1), p. 119: the source permits any two prescribed facets as first and last, without requiring them distinct; it should require distinct facets when the polytope has more than one facet; affects nothing.
- **Misprint** in Gallier2008 at Theorem 7.8, proof, p. 127: the source reverses the set difference describing the complementary restriction set; it should take the facet's vertices minus the original restriction set; affects the proof.
- **Misprint** in Gallier2008 at §7.4, three-dimensional bounds, p. 130: the source displays the edge bound 6n−3 and claims simplicial equality; it should give the sharp edge bound 3n−6; affects nothing.
- **Error** in Gallier2008 at Proposition 7.9, p. 130: the source says all sampled moment-curve points are vertices without a dimension restriction; it should restrict that assertion to d≥2 or n=d+1; affects nothing.

## For the human reviewers

- Ziegler [Z] supplies the largest locator share, but its text and contents were unavailable. Arrange a legally readable copy and the outstanding wording/arrangement comparison; Bruggesser–Mani and McMullen also need source-text verification.
