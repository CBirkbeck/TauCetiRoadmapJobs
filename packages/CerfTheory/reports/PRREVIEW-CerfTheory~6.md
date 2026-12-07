# Review of CerfTheory (pull request #3782 at 87be010)

**Verdict:** accepted

**Summary.** Accepted. The one finding of the previous review is repaired: §2.7 now states the flow it uses as a target of its own (a field vanishing on the boundary of a manifold with boundary, and its cornered form), with a route through an outer collar, the half-space Seeley extension of ComplexKahlerGeometry K5a and the pinned boundaryless flow; the statement is true and every input of the route resolves. There are one small correction and one format note, neither blocking. For the human reviewers: Milnor, Gompf–Stipsicz and Cerf's Lecture Notes volume are behind paywalls and were not read.

## C01 — The face gluing cited in the cornered case gives a manifold with corners, and the step to the half-space model is left unsaid

In the route of the flow statement (§2.7, line 507) the outer collar `∂_vW × (−1, 0]` is glued along the vertical face "(GeometricTopology §1.3, face gluing), which gives a manifold over the half-space model". GeometricTopology §1.3 states the result of a face gluing as "a manifold with corners" (its first API bullet on the face gluing), so an implementer gets charts over the quadrant model and must still pass to `𝓡∂ m` before "the first case applies". The claim itself is true: at a corner point W is locally `[0, ∞) × [0, ∞) × ℝ^(m−2)` with the second factor the collar coordinate, and the outer collar turns it into `[0, ∞) × (−1, ∞) × ℝ^(m−2)`, a half-space. One clause would close it, for instance "the two right angles along the corners add to a flat boundary, so the glued manifold has no corner points and carries a structure over `𝓡∂ m`"; or state the first case for a manifold with corners whose field vanishes on the whole boundary.

## N01 — The new flow statement of §2.7 carries no locator

Every other target of Layer 2 cites a source; the flow statement (lines 492–499) cites none. A standard reference for flows of fields tangent to (or vanishing on) the boundary would complete it.

## Previous findings

- R01 — repaired: "Let W be a manifold over `𝓡∂ m` and X a smooth time-dependent vector field on W that vanishes, at every time, on `∂W` and outside a fixed compact set. Then X generates a diffeotopy Φ of W", with a cornered form, route and *Needs:*.
- C01 — repaired: the description's summary now reads "the handle-move theorem relates any two handle decompositions of a compact triad, or of a cornered triad with handles away from its vertical face".
- N01 — repaired: the Cerf 1970 entry now lists "property 3°, p. 24, for §2.7".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.7 flow statement, first case | `W = [0, 1]`, `X = x(1−x)∂_x`; `X = ∂_x` | logistic solution `x eᵗ/(1−x+x eᵗ)`, denominator `≥ min(1, eᵗ) > 0`, fixes 0 and 1; `∂_x` sends 1 to `1 + t` | true; boundary hypothesis needed |
| 2.7 flow statement, route | W plus collar `∂W × (−1, 0]`; extension `X̃` with `X̃ = 0` on `∂W` | `∂W` fixed pointwise, so `int W` and the open collar are each invariant (flow lines connected, `∂W` separates) | true; flow from `TauCeti.timeDependentFlowDiffeotopy` (boundaryless, complete suspension) |
| 2.7 flow statement, cornered case | corner chart `[0,∞)_k × [0,∞)_s × ℝ^(m−2)`, field `Y_t` of the face, `Y_t = 0` at `k = 0` | glued chart `[0,∞) × (−1,∞) × ℝ^(m−2)`; extended field `χ(s)·Y_t` has no `∂_s` component, zero on `k = 0` | true; half-space step unsaid (C01) |
| 2.7 isotopy lemma, application of the flow statement | annulus, `f_t = r + (t/4) r(1−r) cos θ` | `X_t = 0` at `r = 0, 1`; W compact; hypotheses of the first case hold though `X_t ≠ 0` at small `r > 0` | provider now exists |
| 2.7 cornered application | `k_t = h_t⁻¹(s)` on U, product metric | `X_t = −∂_t(h_t⁻¹)(s)/∂_s(h_t⁻¹)(s) · ∂_s`: a field of the face, constant along c, zero at `s = 0, 1` | meets the cornered hypothesis |
| 2.7 third Check | `d/dt [x eᵗ/(1−x+x eᵗ)]` | `x(1−x)eᵗ/(1−x+x eᵗ)² = Φ(1−Φ)`; `Φ₀ = x` | true |
| Contract "From ComplexKahlerGeometry" | K5a, §5.4 on main | §5.4 constructs "extension of smooth functions/maps across a smooth boundary by a collar, the half-space Seeley extension and a finite partition of unity" | cited for what it states |

The rows for untouched statements stand as in the previous review, of `923853a`.

- Source locators checked against the text: none new (the diff adds no locator; the reference entry for Cerf, Chapter I, §3.1, property 3°, p. 24, was read in the previous review).
- Library declarations opened at the pin: `TauCeti.timeDependentFlowDiffeotopy` (takes `X : ℝ → …` smooth on `ℝ × M` and completeness of `timeDependentSuspensionField X`; fixes zeros of X) in `Geometry/Diffeomorphism/Diffeotopy/Flow.lean`; `TauCeti.isCompleteVectorField_timeDependentSuspensionField` in `Geometry/Manifold/Flow/TimeDependent.lean`.
- Cross-roadmap citations resolved on main: ComplexKahlerGeometry K5a §5.4 (Seeley extension; RiemannianGeometry and RiemannianManifoldsWithConvexBoundary cite it the same way); GeometricTopology §1.1 (smooth collars), §1.3 (gluing, face gluing, exterior collars); DifferentialGeometry 3.5 (time-dependent flows, boundaryless).
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. Nothing changes outside the folder; the change since `923853a` is in the README only (47 insertions, 9 deletions).
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else; the file is unchanged, and the earlier `#check @` comparison stands.
- Pull request text: title, summary and prose agree with the head (they name the Seeley supplier and the flows on manifolds with boundary; "Depends on: none" is right, ComplexKahlerGeometry being on main).

Overlap check: read DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, SurfacesInFourManifolds, GeometricTopology (open revisions and main), MorseTheory, HeegaardFloer, as in the previous review; for the new target also DifferentialGeometry, ComplexKahlerGeometry and RiemannianManifoldsWithConvexBoundary on main. Flows of fields vanishing on the boundary of a manifold with boundary: no other owner found; this roadmap (§2.7, recorded in its scope paragraph). Half-space Seeley extension: ComplexKahlerGeometry K5a (cited). Absolute one-parameter theory: GaugeQuiltFieldTheory §3.1 (cited). Birth–death normal form: HeegaardFloer (cited).

Source independence: changed passages only: the added prose (the flow statement, its route, the third Check, the K5a contract) cites no outside text and was compared with ComplexKahlerGeometry §5.4's wording only (a roadmap, not a source); 0 passages against sources, none shared. Largest share Laudenbach 2023, about 33 of 75 locators, as in the previous review; the arrangement was not compared again, the change adding, removing and reordering no layer. Milnor, Gompf–Stipsicz and Cerf 1968 could not be read.

Research link: Layer 5 proves Cerf's Γ₄ = 0 theorem (Cerf 1968) by Laudenbach's route (Laudenbach 2023); Layers 2–3 are Cerf's one-parameter theory (Cerf 1970; Laudenbach 2014) as used for handle calculus and, by Gay–Kirby (2015), for Morse 2-functions; Layer 6 is Laudenbach–Poénaru (1972). Rests on the README's references and the texts read.

## Not verifiable

- Milnor, *Lectures on the h-cobordism theorem* (§§3–5, Theorems 3.13, 4.1, 5.4, 7.6 with their pages): paywalled; not read.
- Cerf, *Γ₄ = 0*, Lecture Notes in Math. 53 (main theorem, pp. 29–35, Appendice): paywalled.
- Gompf–Stipsicz, *4-Manifolds and Kirby Calculus* (Theorem 4.2.12): paywalled.
- Laudenbach, Ann. of Math. 97 (1973), and Astérisque 12 (1974); Hirsch, Chapters 2–3; Gluck 1962; Smale 1959; Hatcher 1983; Hatcher–Wagoner: not read (no legal copy found in an earlier round).
- (Carried over, a question no longer blocking anything.) §3.2a's locator Milnor, Theorem 7.6, for the band-sum description of a handle slide in all indices: Milnor could not be read.

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *h-cobordism* (about 14 locators, all of §3.2a's single moves), Gompf–Stipsicz Theorem 4.2.12 (the handle-move theorem) and Cerf's Lecture Notes 53 (Cerf's theorem) are paywalled; wording and locators were not checked against them.
- The route bullets of §5.1 follow §§1–5 of Laudenbach, arXiv:2306.12837v1, in order, with its definition and lemma numbers; the wording is the roadmap's own.
