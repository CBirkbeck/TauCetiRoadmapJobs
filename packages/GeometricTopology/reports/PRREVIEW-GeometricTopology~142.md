# Review of GeometricTopology (pull request #7658 at b101a9c)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 25 changed lines since `8c9484b`. The pull request adds one section, §2.1a. I checked its statements by computation, its citations, the dependency and section checks, and the elaboration of `Suggested.lean`. The interior half of the PL local-flatness criterion is correct. The boundary half is false: the definition gives no model at boundary points, and the ball pair it names puts the small ball inside the boundary of the large one, so it is not the link pair of a neat submanifold (R01, blocking). There are three small corrections and one format note, none blocking. The human reviewers have one point: the only source the section cites could not be read.

## R01 (P1) — The boundary half of the §2.1a criterion is false: the definition has no boundary model, and the model pair it names is not a proper ball pair

An implementer cannot prove this clause. The open revision that adds §1.6a (#7657) defines neat PL submanifolds by the same "standard half pair", so it inherits the error. §2.1a (lines 1149–1153) defines PL local flatness only with the model `(ℝ^m, ℝ^n × {0})`. It then asserts that at a boundary point local flatness is equivalent to the link pair being "the half pair `(Δ^(m−1), Δ^(n−1))` of a face of the boundary of a simplex". For `n < m`, every `(n−1)`-face of `Δ^(m−1)` lies in `∂Δ^(m−1)`. Two instances show the clause fails in each direction:

- **The neat ray.** Take `H = ℝ × [0, ∞)`, `R = {0} × [0, ∞)` and `x = 0`, triangulated with the vertices `x`, `(±1, 0)` and `(0, 1)`. Then `Lk_H x` is the arc `(−1, 0)–(0, 1)–(1, 0)` and `Lk_R x = {(0, 1)}`, an interior point of that arc. The stated model `(Δ¹, Δ⁰)` is an arc with an endpoint. No homeomorphism of an arc sends an interior point to an endpoint, since removing the point disconnects the arc in one case only. Yet `(H, R)` is itself the half-space model of a neat pair, so the "only if" direction fails.
- **An edge in the boundary.** Take the triangle `K = abc`, its edge `L = ab`, and `x = a`. The link pair is `([b, c], {b})`, exactly the stated face pair. But `a` is a boundary point of `|K|`: `H₂(|K|, |K| ∖ a) = 0`, against `ℤ` for `ℝ²`. So no neighbourhood of `a` is PL homeomorphic, by a map sending `a` to `0`, to a neighbourhood of `0` in `ℝ²`, and the "if" direction fails under the definition. `L` is not neat either. If `x` need not go to `0`, the definition as written makes the neat ray PL locally flat instead (the half-disc with a radius is PL homeomorphic to the disc with a diameter), and the first instance applies.

The smallest repair has three parts:
1. In the definition, ask for a PL homeomorphism of pairs that takes `x` to `0`. At a point of `∂|L|` of a neat pair (`|L| ∩ ∂|K| = ∂|L|`), ask for a neighbourhood of `0` in the half-space pair `(ℝ^(m−1) × [0, ∞), ℝ^(n−1) × {0} × [0, ∞))`.
2. Replace the boundary model by the cone on the standard pair one dimension down, `(c ∗ ∂Δ^(m−1), c ∗ ∂τ)` for an `(n−1)`-face `τ` of `Δ^(m−1)`. This is the link pair of `0` in that half-space pair. Its underlying balls are `Δ^(m−1)` and `Δ^(n−1)`, but the small ball meets the boundary of the large one only in its own boundary; for `n = 1` it is the cone point, an interior point.
3. Say that PL local flatness at boundary points gives the neat local flatness of §2.1.

The neat ray, with the boundary edge as negative control, would make a Check. The pull request's description already calls the boundary model "the standard ball pair", which is what the repaired text would say.

## C01 — The link pair is written with the links in `K` and `L`, but `v` is a vertex of the subdivision

Line 1144 has `(Lk_K v, Lk_L v)` "for `x` a vertex `v` of a subdivision of the pair". When `x` is not a vertex of `K`, `Lk_K v` is undefined. Write `(Lk_K′ v, Lk_L′ v)` for a subdivision `(K′, L′)` of the pair with `x` as a vertex `v`.

## C02 — §2.1 already names this notion "locally unknotted", and §2.1a gives it a second name without saying so

At line 1005, §2.1 calls a PL embedding locally unknotted when "every point has a chart in which the pair is the standard affine pair". That is §2.1a's PL local flatness. The PL criterion of §2.1 (line 1048) is §2.1a's "if" direction combined with its last sentence. A reader meets two names for one predicate and cannot tell that they agree. One clause in §2.1a would fix this: that PL local flatness is the local unknottedness of §2.1, and that §2.1's PL criterion follows from the criterion and the implication to topological local flatness.

## C03 — Layer 2's dependency notes do not record that §2.1a needs Layer 11

§2.1a's *Needs:* line cites §§11.1 and 11.1a. The `### Dependencies` of Layer 2 (line 1259) still lists only Layers 1.1, 1.6 and 11.2. The build guide under *How to read the build* says Layer 11.1 precedes Layer 2.3 but does not mention §2.1a. One sentence in Layer 2's Dependencies would do: "Layers 11.1 and 11.1a for the link pairs of §2.1a".

## N01 — The *Needs:* line could name the pinned PL-homeomorphism relation and the pinned stellar invariance of vertex links

The pin has `PreAbstractSimplicialComplex.PLHomeomorphic` (`AlgebraicTopology/SimplicialComplex/Realization/PL.lean`). It also has, for a single complex, that a vertex link is stellar equivalent across a stellar move (`PreAbstractSimplicialComplex.stellarEquivalent_link_stellarSubdivision_of_notMem`, `exists_singleton_mem_stellarSubdivision_stellarEquivalent_link`), and hence PL homeomorphic (`PreAbstractSimplicialComplex.StellarEquivalent.plHomeomorphic`). Naming these would show where the first invariance statement starts. The pin has neither the pair form nor arbitrary subdivisions.

## Questions for the author

- §2.1 (line 1056) and the References (line 11911, "Chapter 3 (links, …)") place Rourke–Sanderson's links of points of polyhedra in Chapter 3. §2.1a cites Chapter 2, Lemma 2.19 and Corollary 2.21. Which is right, and do those results treat link pairs or only links of single polyhedra? No legal copy of the book was available to check.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1a, link-pair definition | square `abcd` split by diagonal `ac`, `x` its midpoint; non-full `L′ = {v} ∪ ab` in triangle `vab` | `(4-cycle abcd, {a, c})`; `Lk_L′ v = ∅` while `|Lk_K′ v| ∩ |L′| = ab`; near `v` the pair is the cone on `(ab, ∅)` | sound; notation slip | C01 |
| invariance under retriangulation | the same `x`; second triangulation with the side midpoints added | `(4-cycle, {a, c})` against `(8-cycle, {a, c})`: PL homeomorphic pairs | sound | none |
| invariance under PL homeomorphism of pairs | `(ℝ², ℝ × 0)` at `0` under `(s, t) ↦ (s, t)` for `s ≤ 0` and `(2s, t)` for `s ≥ 0` | `(circle, two points)` at `0` and at its image `0` | sound | none |
| interior criterion | `(m, n) = (2, 1), (4, 2), (m, 0), (m, m)`, `m = 0` | circle with 2 points; `(S³, triangle)`, complement `π₁ = ℤ`; `(S^(m−1), ∅)`; `(∂Δ^m, ∂Δ^m)`; `(∅, ∅)`: each the link of `0` in its model | sound | none |
| boundary criterion | neat ray `{0} × [0, ∞)` in `ℝ × [0, ∞)` at `0`; edge `ab` of triangle `abc` at `a` | ray: (arc, interior point), not the stated (arc, endpoint); edge: equals the stated pair, yet `H₂(|K|, |K|∖a) = 0 ≠ ℤ` | false | R01 |
| half-space link (the repair) | `(ℝ^(m−1) × [0, ∞), ℝ^(n−1) × 0 × [0, ∞))` at `0`, `ℓ¹` unit sphere | `e_m ∗ (∂◇^(m−1), ∂◇^(n−1)) ≅ c ∗ (∂Δ^(m−1), ∂τ^(n−1))`; for `(2, 1)`: (arc, interior point) | matches the ray | R01 |
| PL flat at every point ⇒ `TauCeti.IsLocallyFlat` | the interior of the PL neighbourhood pair as an `OpenPartialHomeomorph` into `ℝ^n × ℝ^(m−n)` | `y ∈ |L| ↔ φ y ∈ ℝ^n × {0}` on the source, which is `IsSliceChart (univ ×ˢ {0})` | sound without boundary; boundary variant unnamed | R01 |
| Check: an edge through a disc | diagonal of a two-triangle square, `x` interior | `(4-cycle, opposite vertices) ≅ (∂Δ², two vertices)` | true | none |
| Check: cone on the trefoil | `⟨x, y ∣ x² = y³⟩ → S₃`, `x ↦ (12)`, `y ↦ (123)`; standard `(∂Δ⁴, ∂τ)` | non-abelian image, against complement `π₁ = ℤ` for the triangle `∂τ` | true | none |
| §2.1 PL criterion (affected, unchanged) | §2.1a "if" direction combined with PL ⇒ topological | standard sphere pair at every point ⇒ locally flat, as §2.1 says; one notion under two names | consistent | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1a | GeometricTopology §1.6 (own) | yes, line 637 | yes: PL maps and their inverses | — |
| §2.1a | GeometricTopology §2.1 (own) | yes, line 986 | yes: the pinned topological local flatness | — |
| §2.1a | GeometricTopology §11.1 (own) | yes, line 10052 | yes: a closed vertex star is the cone on the link | — |
| §2.1a | GeometricTopology §11.1a (own) | yes, line 10184, on main | yes: triangulating finite polyhedral families, so common subdivisions | — |
| §2.1a | Tau Ceti `PreAbstractSimplicialComplex.link` | `SimplicialComplex/LinkStar.lean` | yes | — |
| §2.1a | Tau Ceti `TauCeti.IsLocallyFlat` | `Geometry/Manifold/LocallyFlat/Basic.lean` | yes; defined for arbitrary topological spaces | — |

- Record: the README at `8c9484b` against the head has 11 layers each, none removed or retitled, and 0 headings removed. One section was added; no fingerprint changes.
- Sources: the changed text has 1 locator (Rourke–Sanderson, Chapter 2, 2.19 and 2.21), which could not be opened. None of the seeded sample falls in or is affected by the change.
- Library declarations opened at the pin: `PreAbstractSimplicialComplex.link`, `closedStar` (`LinkStar.lean`); `TauCeti.IsLocallyFlat`, `IsSliceEmbedding` (`LocallyFlat/Basic.lean`); `PLHomeomorphic` (`Realization/PL.lean`); `StellarEquivalent.plHomeomorphic` (`Subdivision/Stellar/PL.lean`); the stellar link theorems (`Subdivision/Stellar/Link.lean`); `simplexBoundary` (`Simplex/Basic.lean`).
- Automatic checks: every check passed at this head. The dependency check printed `depcheck: 66 roadmaps, 243 edges, 0 problem(s)` and the section check `sections: 0 finding(s) against 8c9484b1fba1`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeometricTopology/Suggested.lean` gave 40 `sorry` warnings and no error. The file is unchanged by the pull request.
- Downstream use: §2.1a interior criterion, 7 clauses: finite triangulated pair → §11.1a, Mathlib `Geometry.SimplicialComplex`; subdivision with `x` as a vertex → §11.1 (pinned stellar subdivision); link → `PreAbstractSimplicialComplex.link`; PL homeomorphism of pairs → §1.6 (`TauCeti.IsPLOn`), pinned `PLHomeomorphic` for single complexes; model `(ℝ^m, ℝ^n × 0)` → Mathlib `EuclideanSpace`; standard pair → `simplexBoundary`; topological consequence → `TauCeti.IsLocallyFlat`. The boundary clause's half-space model has no provider (R01).
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds (open and on main), DehnSurgeryIntersectionGraphs, GraphManifolds and RegularCellComplexes (which cites Dorn–Douglas). I also searched every open head and main for link pairs, local unknottedness and PL local flatness: no hits outside GeometricTopology itself. Nothing shared. The open revisions adding §1.6a, §1.7.1a and §11.1b merge cleanly with this one.
- Filed text: none found.

## Filed text

Filed text: none found.

Source independence: changed passages only. 3 passages (the statement paragraph and two Checks) could not be compared with a source text: the one source they cite, Rourke–Sanderson, has no legal copy (recorded as uncertified). The wording is notation and short standard formulae. Largest share in the changed text: `rourke-sanderson1972`, 1 of 1 locators. Arrangement not compared, since no layer was added, removed or reordered.

Research link: §2.1a supplies the link-pair criterion behind the PL local-flatness statements of Layer 2.1 (the cone on the trefoil, Zeeman unknotting, after Rourke–Sanderson, 1972) and the link pairs of a subcomplex used in Layer 6.4's PL form of Levine's Proposition 1.3 (Levine, 2016). This rests on the README.

Scope: mainstream mathematics — §2.1a states standard PL topology (link-pair invariance, the PL local-flatness criterion), cited to Rourke–Sanderson, *Introduction to Piecewise-Linear Topology* (Springer Berlin Heidelberg, 1972; venue verified from the Crossref record of DOI 10.1007/978-3-642-81735-9). The source is not the pull request author's; the roadmap is on main.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Lemma 2.19 and Corollary 2.21 (§2.1a): no legal copy; the manifest records the book as uncertified, and only the publisher's DOI record was read.

## Source issues

- none

## For the human reviewers

- Not tested: Rourke–Sanderson (`rourke-sanderson1972`), the only source §2.1a cites, could not be read, so neither the wording of §2.1a nor its locators 2.19 and 2.21 were compared with it.
