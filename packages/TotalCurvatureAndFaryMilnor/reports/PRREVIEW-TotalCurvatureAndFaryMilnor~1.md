# Review of TotalCurvatureAndFaryMilnor (pull request #3336 at d250d9f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every one of the twelve targets was recomputed on degenerate instances (`n = 0, 1, 2`, dimension 0, 1 and 2, empty and one-point intervals, junk angles at a zero vector) and read against its source at the locator, and no statement, Check or route step was found false. There are three small corrections (the limit theorem 4.3 is narrower than the statements it cites, the hypothesis on `o` in 1.2 is stronger than its route uses, one page number) and three format notes, none blocking. Two questions are left for the human reviewers: the scope, and the invitation to reuse an external Apache-2.0 development.

## C01 — 4.3 is stated for equally spaced inscribed polygons only, while both sources it says "state it" state something wider

A reader of 4.3 ("Sullivan, Proposition 3.1, p. 8, and Petrunin–Zamora Barrera, Exercise 4.11, p. 46, state it") expects one statement in three places. Sullivan's proposition is the limit along any sequence of inscribed polygons whose mesh tends to zero (Sullivan line 320), and the exercise is the supremum over all inscribed polygons (PetruninZamora line 1428); 4.3 and its Lean form take only `Polygon.inscribed γ L m`, the `m` equally spaced times. The Summary's "converges to it as the mesh goes to zero" reads as the general form too.

Nothing is false, and 4.2 with 4.3 already gives the supremum form. The route of 4.3 does not use equal spacing: with steps `h_k` the bounds become `‖c_k − h_k γ'(μ_k)‖ ≤ h_k² ω(h)` and `‖d_k − T(μ_k)‖ ≤ 2 h_k ω(h)/v₀`, the errors still sum to `4Lω(h)/v₀`, and the Riemann sum is a tagged one. Either would do: state 4.3 for strictly increasing times as in 4.2 with mesh tending to zero, or keep it and write that it is the equally spaced case of Sullivan's proposition and, with 4.2, gives the supremum of the exercise.

## C02 — In 1.2 the route uses only that `o` is not a vertex, not that `o` is off the polygon

The hypothesis `o ∉ p.boundary ℝ` is stronger than what the statement needs, so an implementer carries a boundary condition that no step consumes. The route uses `o ≠ p_i` and `p_{i-1} ≠ p_i` for the angle sum (`EuclideanGeometry.angle_add_angle_add_angle_eq_pi` asks only `p₂ ≠ p₁`, `Mathlib/Geometry/Euclidean/Triangle.lean` line 316) and then the triangle inequality for angles, which has no hypotheses. Two instances with `o` inside an edge: the 2-gon `(−e₁, e₁)` with `o = 0` gives `π + π = 2π ≤ 2π`; the triangle `(0, 2e₁, e₂)` with `o = e₁` gives `π + 3π/4 + π/4 = 2π ≤ 2π`.

The source assumes `o` off the curve (PetruninStadler line 124), so the statement is not narrower than the source. The hypothesis `∀ i, o ≠ p i` would be the sharp one; if the source's form is preferred, a sentence in 1.2 saying that the route only uses `o ≠ p_i` would do.

## C03 — The remark on loops in a line cited in 2.1 is on page 11 of Sullivan, not page 10

In 2.1, "Sullivan, Proposition 4.1 with `k = 1`, p. 10, and the remark after it on loops in a line" gives one page for both. The proposition is on p. 10 (Sullivan line 421); the remark that a loop in a line has total curvature `2π` times its number of local maxima follows the proof on p. 11 (Sullivan lines 460–463). Write "p. 10, and the remark after its proof, p. 11".

## N01 — Two section comments of `Suggested.lean` carry other titles than the README's layers

"Layer 2: height functions and projections" and "Layer 4: closed curves" in the Lean file; "Layer 2: heights, projections and Fenchel's theorem" and "Layer 4: closed curves and smooth knots" in the README.

## N02 — The "Prior formalization" paragraph narrates a search

"the only Lean statement … found", "read at commit cdbb4b9", "read at their default branches" date the text. The facts (which repository states what, and that nothing here is derived from it) can be said without the search.

## N03 — The References list locators the layers never cite

Petrunin–Zamora Barrera "Observation 3.10 and Theorem 3.11 p. 31" and Sullivan "Lemma 4.2 p. 11" appear only in the References (both are where the list says: PetruninZamora lines 900–902, Sullivan line 478). Cite them where they are used (3.10 at the definition of `curveTotalCurvature`, for instance) or drop them from the list.

## Questions for the author

- Is finite-dimensionality needed in 3.2 and 4.4? The route of 2.2 already restricts to the finite-dimensional span `F` of the vertices, and 3.1, 4.2 and the Tau Ceti tameness theorems are stated in any real inner product or normed space. What stopped me from making this a correction: 3.2 in `E` from 3.2 in `F` needs combinatorial equivalence to be carried along the affine inclusion of `F`, and I did not find that statement at the pinned Tau Ceti (only `Polygon.isSimple_map_iff` for simplicity).

## Verified sound

| Statement | Instances tried | Left side / hypothesis | Right side / conclusion | Result |
|---|---|---|---|---|
| `turningAngle`, `totalCurvature` | 2-gon `(0,e₁)`; triangle `(0,e₂,e₁)`; `(0,1,0,1)` in ℝ; `n=0`; `m=1` inscribed | angles `π,π`; `π/2,3π/4,3π/4`; four `π`; empty sum; `∠(0,0)=π/2` | `2π`; `2π`; `4π`; `0`; junk `π/2` as README says | sound |
| 1.1 insert vertex | `n=1` (vacuous: `p 0 ≠ p 0`); `n=2`, `c=e₂`; `c` collinear between and beyond; `c=a` (hypothesis fails) | `2π` | `2π`; `π+0+π=2π`; `π+π+0=2π` | sound; `insertNth i.succ` gives `(0,e₂,e₁)` as the Check says |
| 1.2 Fáry angle bound | square, centre; 2-gon `(−e₁,e₁)`, `o=e₂`; `o` inside an edge (two cases); `n=0` | `2π`; `π`; `2π`, `2π`; `0` | `2π`; `2π`; `2π`, `2π`; `0` | sound; hypothesis stronger than needed (C02) |
| 1.3 DNA | 2-gon diameter; regular `m`-gon; `(−1,1)` in ℝ; 2-gon `(0,4e₁)` outside ball; flat vertex | `4`; `2m sin(π/m)`; `4`; `8`; `‖s_i−s_{i−1}‖=0` | `2π`; `2π`; `2π`; `2π`; `φ_i=0` | sound; strictness needs one `φ_i>0`, as the route says |
| `heightMaxCount`, 2.1 Milnor | 2-gon; `(0,1,0,1)` in ℝ (`σ` = ½δ₁+½δ₋₁); square in ℝ²; `n=0`, `E=0`; lune for `b=−a`, `b=a` | `2π`; `4π`; `2π`; `0`; `π/(2π)=½`, `0` | `2π·1`; `2π·2`; `2π·1` a.e.; `2π·0`; half-sphere `½`, empty `0` | sound; constant `2π` pinned |
| `IsConvexPlanar`, 2.2 Fenchel | square in ℝ³; triangle twice (`n=6`); 2-gon in ℝ² and in ℝ; simple polygon with a flat vertex | `2π`; `4π`; `2π`, `2π`; `2π` | convex planar; convex planar, not simple; yes, no plane in ℝ, not simple; convex planar | sound; iff only under simplicity, both directions checked |
| 2.3 Fáry projection | `E=ℝ` 2-gon (excluded by `2 ≤ finrank`); square in ℝ²; 2-gon in ℝ² | `2π`; `2π`; `2π` | `π` (junk, so hypothesis needed); two reversals `2π` a.e.; `2π` a.e. | sound; in ℝ² agrees with 2.1 |
| 3.1 unknotting criterion | `n=3`; `n=4` (`v=w`); run `H,S,T` with middle not highest; `x,y,z` collinear; `u=0` | one max, distinct heights; injectivity fails for `u=0` | `q=p`; triangle `(x,z,v)` simple; `p'` keeps one max; subdivision move | sound; route checked edge by edge against `Polygon.IsDeltaMove` |
| 3.2 polygonal Fáry–Milnor | convex planar; dimension 1 (no simple polygon); dimension 2 | `∫ count < 2`, count `≥1` a.e. | count `=1` on positive measure, minus null coincidence set | sound |
| `unitTangent`, `curveTotalCurvature` | circle radius `r`; variant `∫‖γ''‖` | `‖T'‖=1`, integral `2π` | variant gives `2πr` | sound; definition separated from the variant |
| 4.1 hemisphere | `a>b`; `a=b`; `E=ℝ` (constant); great circle; half great circle (not closed); jump `x→−x→x` (not continuous) | vacuous; one point; constant; length `2π`; `π`; variation `4<2π` | any `z`; `z=γ a`; `z=γ a`; none (sharp); none; none (continuity needed, assumed) | sound |
| 4.2 inscribed polygons | `n=1` (vacuous); `n=2` (Fenchel `2π`); circle regular `m`-gon; `L ≤ 0` (excluded by `t 0 < t 0 + L`) | `2π`; `2π` | `∫κ ≥ 2π`; `2π` | sound; `C²` where the source says smooth, route supplied |
| 4.3 limit | circle; double traversal within `L`; `m=0,1` | `2π` for `m≥2`; `→4π`; `0`, `π/2` | `2π`; `4π`; limit unaffected | sound; error terms `h²ω/4`, `2hω/v₀`, `4Lω/v₀` recomputed; narrower than cited (C01) |
| 4.4 smooth Fáry–Milnor | `dim E = 1` (no embedding); `dim E = 2`; `k=1` (excluded) | `∫κ < 4π` | `Φ₁.trans Φ₂`, `final` a homeomorphism (`isHomeomorph_final`) | sound; conclusion not vacuous |

- Source locators checked against the text: 22 of 22 in the layers (Sullivan 7, PetruninStadler 7, PetruninZamora 8), all at the stated result; one page slip (C03); plus 3 locators that stand only in the References (N03).
- Library declarations opened at the pins: 11 Mathlib (among them `Polygon.HasNondegenerateEdges` `Geometry/Polygon/Basic.lean` 43, `Polygon.boundary` 72, `angle_add_angle_add_angle_eq_pi` `Geometry/Euclidean/Triangle.lean` 316, `angle_eq_angle_add_add_angle_add_of_mem_span` `…/TriangleInequality.lean` 204, `toSphere_apply'` `HaarToSphere.lean` 66, `addHaar_submodule` `EqHaar.lean` 172) and 15 Tau Ceti (among them `Polygon.insertVertex` `Geometry/Polygon/Basic.lean` 67, `Polygon.IsSimple` `Simple.lean` 109, `IsSimple.three_le` 191, `Polygon.IsDeltaMove` `DeltaMove.lean` 107, `CombinatoriallyEquivalent` 615, `exists_ambientIsotopy_image_boundary` `AmbientIsotopy.lean` 707, `eventually_isSimple_inscribed` `KnotTheory/InscribedPolygon.lean` 66, `uniformSphereMeasure` `Sphere/Basic.lean` 77); every one exists with the hypotheses the supplier contracts give.
- Duplication by object: no total curvature, turning angle, Fenchel or Fáry–Milnor statement in the pinned Mathlib or Tau Ceti; none in another roadmap except RiemannianGeometry R4.9.6a (Fenchel in `ℝ³`, inside its route), which the scope section names and which is not a target here.
- Cross-roadmap citations resolved on main: 3 of 3 (GeometricTopology; MeanWidthAndCauchyFormulas 4.1, Crofton for curves; RiemannianGeometry R4.9.6a).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap has no roadmap supplier; nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12 of them). One-tactic probe (`rfl`, `simp`, `simp` with the six definitions unfolded, `infer_instance`, `positivity`) on a copy: none of the 12 theorems closes. The 18 elaborated types were compared with the README statements: same hypotheses, no binder lost.
- Headline theorems (Milnor's formula with Fáry's projection form, Fenchel for polygons with equality, Fáry–Milnor polygonal, Fáry–Milnor smooth): all four statable and stated; no padding.

Overlap check: read PlanarTopology, MeanWidthAndCauchyFormulas, MathematicalBilliards, GeometricMeasureTheory; nothing shared (Crofton for length stays MeanWidthAndCauchyFormulas 4.1; Fenchel for curves in `ℝ³` stays RiemannianGeometry R4.9.6a and is only a remark here).

Source independence: 19 passages compared with 3 sources (12 statements, 7 routes and docstrings), none reproduces a source sentence, longest shared run about 7 words; the routes of 1.2, 1.3 and 4.1 keep the sources' letters for the same proof ideas; largest share PetruninZamora, 8 of 22 locators; contents compared with PetruninZamora (chapters 2 to 4, sections A to F) and Sullivan (§1 to §9): independent.

Research link: The targets are Fenchel 1929, Fáry 1949 and Milnor 1950; Sullivan 2008 develops them as the theory of curves of finite total curvature in geometric knot theory, and Petrunin–Stadler 2023 surveys six proofs. Rests on the README's references and the three texts read.

## Not verifiable

- Milnor 1950, Fáry 1949, Fenchel 1929, Borsuk 1947: not read; the README attributes them through Sullivan and Petrunin–Stadler, and the one inner locator (Milnor, Lemma 1.1) was confirmed as Sullivan gives it (Sullivan line 244).
- The description of the external Lean repositories in "Prior formalization" (the atlas-lean file at commit cdbb4b9, the submitter, the twelve repositories said to contain nothing): not opened. The public lean-eval problem page was read and agrees with the README on what it shows (`ℝ³`, cross-product curvature, hypothesis `≤ 4π`, no proof).

## Source issues

- **Gap** in PetruninZamora at Theorem 4.9, proof, printed page 45: the source says each external angle strictly exceeds the corresponding distance between consecutive apexes of the unfolded triangles; it should be at most for each vertex and strict for at least one, since both vanish at a vertex with zero external angle; affects the proof.

## For the human reviewers

- Scope: the headline theorems date from 1929 to 1950; the texts read are a 2008 survey chapter (Sullivan), an arXiv textbook (PetruninZamora) and an expository Monthly article (PetruninStadler). The primary papers are cited through them only.
- Licence: `TauCetiRoadmap/TotalCurvatureAndFaryMilnor/README.md` line 554 says an implementer may reuse the analytic lemmas of atlas-lean's Umlaufsatz development (described at line 529 as Apache-2.0). That repository was not opened in this review.
