# Review of CombinatorialConvexPolytopes (pull request #4859 at f993330)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired and the repair introduces no new problem. The route of §2.4 now carries the polygon to the plane `vectorSpan ℝ P` by an affine isometry and takes the sides and the angular-order listing from DiscreteAndEuclideanGeometryDictionary §1.6, which states them on main; the transport was recomputed on a triangle in ℝ³ and every Mathlib declaration it names exists at the pin. There are no small corrections and no format notes. The source-access and external-code questions of the previous review remain for the human reviewers.

## Previous findings

- R01 — repaired: §2.4, lines 253–290, "`K` is a convex polygon in the sense of DiscreteAndEuclideanGeometryDictionary §1.6", then "§1.6 gives `n ≥ 3` and, listing the vertices in their angular order … exactly the `n` sides"; Needs, Dependencies, Scope and supplier contracts cite §1.6.
- N01 — repaired: §2.1, lines 167–169, now reads "[New in this transported form: KitaKen1/kalai-three-pow-five proves the relation for hulls of finite sets in `EuclideanSpace ℝ (Fin d)`, not in a normed space or for `faceNumber`; see Prior formalization.]"

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.4 transport `φ w = w + c`, `K = φ⁻¹' P` | Triangle (1,0,0),(0,1,0),(0,0,1) in ℝ³, c=(1,0,0) | W=span{(−1,1,0),(−1,0,1)}, dim 2; K has vertices 0,(−1,1,0),(−1,0,1); vectorSpan K=W, interior nonempty | K is a convex polygon of the supplier | None |
| §2.4 exposed faces, V to W | l=x₁ on the same triangle | On P maximised at (1,0,0), value 1; l∘subtype on K maximised at 0, value 0=1−l(c) | Maximiser sets correspond; constant shift only | None |
| §2.4 exposed faces, W to V | l'=w₂ composed with the projection onto W | proj c=(2/3,−1/3,−1/3); at φ(−1,1,0)=(0,1,0): proj=(−1/3,2/3,−1/3), value 2/3=1+(−1/3) | Formula `l' w + l'(proj c)` holds | None |
| §2.4 angle sum after transport | Same triangle; unit square in a coordinate plane of ℝ³ | Sides √2, angles 3·π/3=π=(3−2)π; square 4·π/2=2π=(4−2)π | Equal on P and K | None |
| §2.4 degenerate inputs | ∅, point, segment, P in infinite-dimensional V | faceDim 0,0,1≠2, excluded; finrank 2 forces W finite-dimensional, so the projection onto W exists | Hypothesis `faceDim P = 2` suffices | None |
| §2.4 cone at a vertex | Square, vertex (0,0), sides on the axes | Half-planes x≥0, y≥0 meet in the quadrant spanned by (1,0),(0,1); sup of ∠ u v w there is π/2 | interiorAngle equals the angle of the two sides | None |
| §2.1 label | Cube | 8−12+6−1=1 on both the Euclidean and the transported count | Statement unchanged; label only | None |

The rows for the statements the change does not touch stand as in the previous review, of `b1c0a15`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | DiscreteAndEuclideanGeometryDictionary §1.6 | yes, on main, README lines 247–277 | yes | Convex polygon = finite hull with nonempty interior in a Euclidean plane; n ≥ 3 vertices; n sides = exposed faces of dimension one, each a segment between two vertices, K in one closed half-plane of each; angular-order vertex family whose edges are the sides |
| 2.4 | DiscreteAndEuclideanGeometryDictionary, Conventions | yes, lines 51–55 | yes | Euclidean plane = affine space over a real inner product space of dimension 2; W over itself qualifies; angle is `EuclideanGeometry.angle` |
| 2.1 | RandomTessellations §1.1 | yes, at this pull request's head (also on main), `TauCetiRoadmap/RandomTessellations/README.md` | yes | `faces K k`: nonempty compact exposed subsets of `K ⊆ Eucl d` whose `vectorSpan` has `finrank` `k`, as the transport of §2.1 reads them; `Eucl d` is `EuclideanSpace ℝ (Fin d)` |
| 2.1 | RandomTessellations §1.3 | yes, at this pull request's head, which adds the section (main has the relation only as a prose target inside §3.1) | yes | Hull `K` of a nonempty finite subset of `Eucl d`, `j = finrank ℝ (vectorSpan ℝ K)`: `∑_{k ≤ j} (-1)^k #(faces K k) = 1`; covers `e '' P` for every nonempty polytope `P`; its *Needs:* is its own 1.1, so no cycle |
| Layer 2 Dependencies | DiscreteAndEuclideanGeometryDictionary §1.6 | yes | yes | Same use |
| Scope | DiscreteAndEuclideanGeometryDictionary §1.6 | yes | yes | Its Agreement bullet states that its sides are the `IsFacet` facets of a polytope of face dimension two here |

- Supplier direction: DiscreteAndEuclideanGeometryDictionary is on main and earlier in the merge order; its §1.6 *Needs:* line names Mathlib, Tau Ceti and MathematicalBilliards §7.1 only, so no cycle arises from the new citation.
- Library declarations opened at the pin (13): `Submodule.subtypeₗᵢ` (Analysis/Normed/Operator/LinearIsometry.lean), `Submodule.orthogonalProjectionOnto` and `Submodule.orthogonalProjectionOnto_mem_subspace_eq_self` (Analysis/InnerProductSpace/Projection/Basic.lean), `vsub_mem_vectorSpan`, `AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty` (LinearAlgebra/AffineSpace/AffineSubspace/Defs.lean), `AffineMap.map_vectorSpan` (…/AffineSubspace/Basic.lean), `AffineMap.image_convexHull` (Analysis/Convex/Hull.lean), `image_openSegment` (Analysis/Convex/Segment.lean), `Convex.interior_nonempty_iff_affineSpan_eq_top` (Analysis/Normed/Affine/AddTorsorBases.lean, finite-dimensional, as W is), `AffineIsometry.angle_map` (Geometry/Euclidean/Angle/Unoriented/Affine.lean), and the three angle lemmas kept from before.
- Lean: `Suggested.lean` is unchanged since `b1c0a15`; it elaborates with the 14 `sorry` warnings and nothing else. The signature of §2.4 (`IsConvexPolytope P`, `faceDim P = 2`, finite sum over `P.extremePoints ℝ`) matches the README statement.
- Automatic checks: every worker check passed at this head, including the targeted build and the supplier-gap check. Dependency check, rerun: `depcheck: 170 roadmaps, 1171 edges, 0 problem(s)`. Section check, rerun: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Repository: nothing changes outside this folder, RandomTessellations and the fingerprint record; no unit of this folder changes fingerprint; `core = true` stands.
- Pull request text: the title and description name the new supplier, the transport in §2.4 and the qualified label of §2.1; no sentence contradicts this head.
- Filed text: none found.

Overlap check: read DiscreteAndEuclideanGeometryDictionary, EulerianPosetsAndCdIndex and RegularCellComplexes (main) and DelaunayTriangulations (open); convex polygons with their sides and boundary listing are owned by DiscreteAndEuclideanGeometryDictionary §1.6 and cited here; the angle sum is owned here; nothing else shared beyond what the previous review records.

Source independence: changed passages only — 4 passages compared (the §2.4 route, the Scope paragraph, the supplier-contract bullet, the §2.1 label); they cite no source text and share no wording with Gallier2008 or Pak2009; the layers are unchanged, so the arrangement was not compared again. Largest share ZieglerDiscGeoI, 11 of 21 locators, still untested.

Research link: McMullen (1970) proves the upper bound theorem through shelling counts; Bruggesser–Mani (1971) supplies line shellings. Gallier2008 §7.4 explicitly connects these results. The face-lattice Eulerianity here supplies the setting for the Bayer–Billera/Bayer–Klapper enumerative theory named in EulerianPosetsAndCdIndex.

Scope: mainstream mathematics — polytope combinatorics: Ziegler, Springer GTM 152 (1995), central theory; McMullen, Mathematika 17 (1970), upper bounds; Bruggesser–Mani, Math. Scand. 29 (1971), shellings. Venues verified through [Springer](https://link.springer.com/book/10.1007/978-1-4613-8431-1), [Cambridge](https://www.cambridge.org/core/journals/mathematika/volume/542A8225AA64FF78FBA87FED40A2DA5A), and the [journal record](https://journals.msp.org/mscand/article/view/2310).

## Filed text

Filed text: none found.

## Not verifiable

- ZieglerDiscGeoI, BruggesserMani1971 and McMullen1970: not read, as in the previous review; the change adds no locator into them.
- The external formalization claims of the Prior formalization paragraph, including the scope of KitaKen1/kalai-three-pow-five now quoted in the label of §2.1, were not checked against the external repositories.

## Source issues

- none

## For the human reviewers

- Not tested: ZieglerDiscGeoI carries 11 of 21 keyed citation sites. Its text and contents could not be read, so wording and arrangement against the principal source remain unchecked.
- Access: Bruggesser–Mani's publisher page is verified, but the sources service does not classify its host; McMullen's DOI returned HTTP 403. Their primary-text locators remain uncertified.
- Licence: the Scope section's "Relation to PaperLib" paragraph identifies two definitions as coinciding in content with google-deepmind/formal-papers. External code provenance and licence compatibility were not independently settled.
