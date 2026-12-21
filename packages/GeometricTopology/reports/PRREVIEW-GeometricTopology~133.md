# Review of GeometricTopology (pull request #7634 at 27fc816)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 45 changed lines since `1871f3a`. The review covers the new §11.1a in full: its statements, route, Checks, *Needs:* line and citations. Ownership was checked by object across main and the open roadmap pull requests, and the dependency check, section check and elaboration were run. The statements are true, but two things need changing. The route given for the projection form cannot make `π` simplicial, and the section's own dimension-drop Check is a counterexample. The tetrahedron Check misdescribes its configuration. There are also two small corrections and two format notes, none blocking. One point is left for a human: the new wording could not be compared with Rourke–Sanderson, which the manifest records as uncertified.

## R01 (P2) — The route for the projection form does not produce a simplicial map: a simplex of `K` need not map onto a simplex of `L`, and then no compatible derived subdivisions exist

An implementer who follows the route (§11.1a, lines 10168–10171) is stuck at its last step. The dimension-drop Check of the same section is a counterexample. Take the triangle `A = (0,0)`, `B = (2,0)`, `C = (1,1)` and `π(x, y) = x`:

- The image family is the segment `[0, 2]`, so `L` may be that segment with vertices `0` and `2`.
- The pulled-back cell is the whole triangle, which the first statement may triangulate as itself.
- In derived subdivisions `K′` and `L′`, the vertex `C` forces `π(C) = 1` to be the chosen point of `[0, 2]`. So the vertices of `L′` are `0`, `1` and `2`.
- The point chosen on the edge `AC` maps into the open interval `(0, 1)`, which contains no vertex of `L′`. So `π : K′ → L′` is simplicial for no choice of points.

Choosing barycentres compatibly requires every cell of `K` to map onto a simplex of `L`. Triangulating only the images `π (P i)`, and then re-triangulating the pulled-back cells, does not give that.

The smallest repair is to rewrite the route:

1. Triangulate the `P i` by a complex `K₁` (first statement).
2. Triangulate the finite polyhedral family of images `π σ`, for `σ ∈ K₁`, by `L`.
3. The cells `σ ∩ π⁻¹(ρ)`, for `σ ∈ K₁` and `ρ ∈ L` with `ρ ⊆ π σ`, form a cell complex subdividing `K₁`. On each cell, `π` is a linear surjection onto a simplex of `L`.
4. Take a derived subdivision `L′` of `L`, and the derived subdivision of this cell complex in which the point of each cell `C` lies over the point of `L′` in `π C`. It is built by coning each cell from its point in order of dimension, as the pinned `Geometry.SimplicialComplex.exists_subdivision` does with prescribed points; that declaration then belongs on the *Needs:* line.

## R02 (P2) — The tetrahedron Check misdescribes the projection: a generic image can be a triangle, and when it is a quadrilateral two edges, not one, project into its interior

The Check (lines 10195–10197) speaks of "the image quadrilateral" and of "the edge of the tetrahedron projecting into the interior of the image". Take `A = (1,1,1)`, `B = (1,−1,−1)`, `C = (−1,1,−1)`, `D = (−1,−1,1)`.

- Under `(x, y, z) ↦ (y, z)` the image is the square with corners `(±1, ±1)`. Both `AB` and `CD` project onto its diagonals, which cross at the origin. The origin is the intersection of the subcomplexes `π(AB)` and `π(CD)` of `L`, so it is a vertex of `L`. Since `π` is injective on each of these edges, both are subdivided in `K`, at `(1,0,0)` and `(−1,0,0)`.
- Projecting along `(1,1,1)` is equally generic (every nearby direction gives the same picture). There `A` lands at the centroid of the triangle of the other three images, so the image is a triangle. `K` can then be the three tetrahedra spanned by `A`, the centroid `(−1/3,−1/3,−1/3)` of `BCD`, and an edge of `BCD`. No edge of the tetrahedron is subdivided.

A repair would say that the plane is chosen so that the image is a quadrilateral, for instance the projection above. It would also say that `L` has the four vertex images and the crossing of the diagonals as vertices, and that each of the two edges projecting onto the diagonals is subdivided in `K` at its point over the crossing.

## C01 — "The pullback of a subdivision along `π` is a target here", but §11.1a states no such target

Lines 10171–10173 announce a target that the section never states, with no hypotheses and no conclusion, so an implementer cannot tell what to prove. Either drop "is a target here" and keep the contrast with the injective pullback of `Analysis/Convex/SimplicialComplex/Subdivision/Map.lean`, or state it. A true form would be: for `π` simplicial from `K` to `L` and a subdivision `L′` of `L`, there is a subdivision `K′` of `K` with `π` simplicial from `K′` to `L′`. The extreme points of the cells `σ ∩ π⁻¹(ρ′)` map to vertices of `L′`, so triangulating the cells without new vertices works.

## C02 — Matoušek's book is cited in §11.1a but has no entry in the References

Line 10178 cites Matoušek, *Using the Borsuk–Ulam theorem*, Section 1.6, but `## References` has no entry for it. A suitable entry: J. Matoušek, *Using the Borsuk–Ulam Theorem*, Universitext, Springer (2003), Section 1.6.

## N01 — The *Needs:* line names Tau Ceti files instead of declarations, and these are not in the Tau Ceti supplier contracts

Name the declarations used (lines 10185–10189), for instance `Geometry.SimplicialComplex.exists_isSubdivision_convexHull_subset_of_inter_nonempty`, `exists_finite_isSubdivision_isSubdivision` and `IsSubdivision.exists_finite_extension`, and add them to the *Simplicial complexes* bullet of the Tau Ceti contracts. The nearest pinned results would belong there too: `Geometry.SimplicialComplex.exists_space_eq_union` (`Union.lean`, the first statement for two finite complexes) and Mathlib's `Matrix.det_vandermonde` (the independence of points on the moment curve).

## N02 — The density statement of *General position* and its relative form carry no locator

Lines 10178–10183: give a source, or show in the text how it follows from a cited result.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §11.1a, union of a finite polytope family triangulated, each `P i` a subcomplex | empty family; a point; `T₁ = (0,0),(2,0),(0,1)`, `T₂ = (1,0),(3,0),(1,−1)` | `∅` by the empty complex; `{x}` by one vertex; `T₁ ∩ T₂ = [1,2]×{0}`, so `(1,0)` and `(2,0)` are vertices | true | none |
| §11.1a, projection form (statement) | triangle `A=(0,0)`, `B=(2,0)`, `C=(1,1)`, `π(x,y)=x` | `K = {A(1,0)C, (1,0)BC}`, `L` with vertices `0,1,2`: each triangle maps onto an edge | true | none |
| §11.1a, route of the projection form | same triangle, `L₀ = [0,2]`, `K₀ = ABC` | `C` forces the point `1` of `L′`; the point chosen on `AC` maps into `(0,1)`, no vertex of `L′` | fails | R01 |
| Check: tetrahedron projection | regular `A,B,C,D` above; directions `(1,0,0)` and `(1,1,1)` | square, with `AB` and `CD` both cut, at `(±1,0,0)`; along `(1,1,1)` a triangle, no edge cut | false as worded | R02 |
| Check: two triangles meeting in a segment | `T₁`, `T₂` above | intersection of subcomplexes is a subcomplex carrying `[1,2]×{0}`; endpoints are vertices | true | none |
| Check: dimension drop | triangle above | onto `[0,2]`; `AC(1,0)` and `(1,0)BC` map onto `[0,1]` and `[1,2]` | true | none |
| Check: `K₅`, `K₃,₃` by the moment curve | `t = 0,…,4` in `ℝ³` | `4×4` Vandermonde with distinct nodes is nonzero, so disjoint edges stay disjoint; both graphs non-planar | true | none |
| Moment-curve realization in `ℝ^(2d+1)` | `d = 0, 1, 2` | `2, 4, 6` points: `∏ (t_j − t_i) ≠ 0`; two `d`-simplices span at most `2d+2` points | true | none |
| Density of non-vanishing vertex positions, relative form | `p = x₁`; `p = det(v₁ − v₀, v₂ − v₀)` with `v₀ = 0` fixed | zero sets `{x₁ = 0}` and the collinear triples are nowhere dense; `p` nonzero on the slice | true | N02 (locator) |
| Contrast with `Subdivision/Map.lean` | `IsSubdivision.existsUnique_isSubdivision_map_eq` at the pin | hypothesis `hf : InjOn f K.space` | true | none |
| "pullback of a subdivision along `π` is a target here" | the text of §11.1a | no statement with hypotheses | unstated | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.1a | GeometricTopology §11.1 (own) | yes | yes: the realization `|K|` used by the moment-curve embedding | no other roadmap cited |

- Source locators checked against the text: 0 of 3. Rourke–Sanderson Theorem 2.11, Addendum 2.12 and Theorem 2.14 are uncertified. The title of Matoušek's Section 1.6, "Dimension of geometric realizations", was checked on the author's page and matches the content cited.
- Library declarations opened at the pins:
  - Tau Ceti `CommonSubdivision/Basic.lean`: `exists_space_eq_inter`, `exists_isSubdivision_isSubdivision`.
  - Tau Ceti `CommonSubdivision/Finite.lean`: `exists_finite_isSubdivision_isSubdivision`.
  - Tau Ceti `Arrangement.lean`: both theorems.
  - Tau Ceti `Relative.lean`: `IsSubdivision.exists_finite_extension`, `restrictConvexHull`.
  - Tau Ceti `Subdivision/Map.lean`: both theorems.
  - Tau Ceti `Union.lean`: `exists_space_eq_union`.
  - Tau Ceti `Subdivision.lean`: `exists_subdivision`.
  - Tau Ceti `Topology/PL/Simplicial.lean`: `IsPLOn.exists_isSubdivision_eqOn`.
  - Tau Ceti `Rank/Polynomial.lean`: its density theorems, which use a coarser topology than the Euclidean one.
  - Mathlib: `Matrix.det_vandermonde`.
  - Neither library states the finite-family triangulation, the projection form, the moment-curve realization or the Euclidean density statement.
- Ownership, searched by object on main and at every open head (moment curve, realizations in `ℝ^(2d+1)`, polyhedral families, simplexwise linear maps, vertex perturbation): CombinatorialConvexPolytopes and LinearAlgebraMethodInCombinatorics use moment-curve independence only inside their routes, and no roadmap owns these statements.
- Dependency check: `depcheck: 55 roadmaps, 197 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78`. The worker's automatic checks all passed.
- `lake env lean` on `Suggested.lean`, which the pull request leaves unchanged: 40 `sorry` warnings, no errors. §11.1a adds no headline theorem.
- No unit's fingerprint changes. `metadata.toml` has `core = true` and is unchanged. No file outside the folder changes, and no gap is introduced.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites and PolyhedralAndCubicalComplexesDictionary (open), and DehnSurgeryIntersectionGraphs, GraphManifolds and SurfacesInFourManifolds (main). SuturedManifoldsAndTautFoliations and the open SurfacesInFourManifolds heads were searched by object only. Nothing is shared, and GeometricTopology, on main, is the owner of §11.1a's objects. The conflict that the overlap report lists for #1791 lies in `TauCetiRoadmap/BelyiMaps/README.md`, which this pull request does not touch.

Source independence: changed passages only; 0 passages compared with a source text, because neither source cited by §11.1a could be read (Rourke–Sanderson is uncertified; Matoušek has no legal copy). Six passages of §11.1a were compared with the docstrings of the pinned Tau Ceti files it cites, and none is shared. The largest share of locators is Rourke–Sanderson, 2 of 3. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layer 11, which §11.1a supplies, carries Moise's triangulation theorems (Moise 1977) and Manolescu's disproof of the triangulation conjecture (Manolescu 2016, §11.4). The roadmap also states Piccirillo's theorem that the Conway knot is not slice (2020, §6.3) and Agol's virtual Haken theorem (2013, §7.4). This rests on the README and its cited sources.

Scope: mainstream mathematics — the new statements are classical PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology* (Springer, Ergebnisse 69, 1972), and Matoušek, *Using the Borsuk–Ulam Theorem* (Springer, 2003). Venues were checked in library records and on Matoušek's own page. No cited work is by the pull request's author.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Theorem 2.11 with Addendum 2.12, and Theorem 2.14: the manifest records the book as uncertified, so the locators were not read.
- Matoušek, Section 1.6: a Springer book with no legal copy. The author's page offers only Chapter 2 and Sections 3.3–3.5 as samples, and its table of contents gives 1.6 as "Dimension of geometric realizations".
- The seeded sample of targets lies outside the changed and affected text, so in a review of the change it was not checked.

## Source issues

- none

## For the human reviewers

- Not tested: Rourke–Sanderson has the largest share of §11.1a's locators (2 of 3) and is recorded as uncertified, so the wording of §11.1a (README lines 10159–10202) was not compared with it.
