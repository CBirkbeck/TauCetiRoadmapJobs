# Review of CerfTheory (pull request #3782 at 923853a)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason. The four findings and three small corrections of the previous review are repaired, and the repaired statements are true: the isotopy lemma of §2.7 with `Φ_t` the identity on `V₀ ∪ V₁` only, and the definition of a generic path of Morse data in §3.3, which now agrees with Laudenbach's. But the new route of §2.7 integrates a vector field that is nonzero arbitrarily close to `V₀`, on a manifold with boundary, and the flow it cites is stated for boundaryless manifolds and compactly supported fields only; nobody owns that step. There is one small correction and one format note. For the human reviewers: Milnor, Gompf–Stipsicz and Cerf's Lecture Notes volume are behind paywalls and were not read.

## R01 (P2) — The route of §2.7 flows a field that does not vanish near the boundary, and no supplier gives a flow on a manifold with boundary

The last step of the route (§2.7, lines 483–489) lifts the path `k_t` by the field `X_t = −(∂_t k_t) grad k_t / |grad k_t|²` and says "its flow preserves W". The *Needs:* line gives "DifferentialGeometry Layer 3 (flows)" for it. An implementer who opens that supplier finds nothing to apply, so the lemma, and with it the "No event" step of §3.4, has no provider for the map `Φ`.

How I know. On the annulus of §2.7's own second Check, `f_t = r + (t/4)·r(1 − r)·cos θ` and `h_t = id`, so `∂_t k_t = (1/4)·r(1 − r)·cos θ`, which is nonzero at every small `r > 0` with `cos θ ≠ 0`. The field vanishes on `V₀` but on no neighbourhood of it (that is what the Check proves about `Φ₁`), so it is not compactly supported in the interior. On a cornered triad it is in addition nonzero on the vertical face whenever `h_t ≠ id`. DifferentialGeometry states that its two-sided flows (3.1–3.5) "are for boundaryless `M`"; the pinned declarations say the same (`TauCeti.timeDependentFlowDiffeotopy` and `TauCeti.exists_timeDependentFlow` carry `[BoundarylessManifold I M]`, in `Geometry/Diffeomorphism/Diffeotopy/Flow.lean` and `Geometry/Manifold/Flow/TimeDependent.lean`). This README's own contract, under "From TauCetiRoadmap.DifferentialGeometry", reads "flows of time-dependent compactly supported vector fields on boundaryless manifolds". §2.6 stays inside that contract (its field is "supported in a compact subset of the interior"); §2.7 no longer does. Restricting to the interior gives a complete field there (`|X_t| ≤ r/3` in the example), but the smoothness up to the boundary of the extension by the identity is then a statement of its own.

The smallest change: state the missing step as a target of §2.7 (or of §2.6) and let the route cite it. For instance: on a compact manifold with boundary, a smooth time-dependent field that vanishes on `∂W` generates a diffeotopy of W fixing `∂W` pointwise; on a cornered triad, the same for a field vanishing on `V₀ ∪ V₁` and equal on the collar c to a field of the vertical face extended constantly. One route: add an open outer collar (GeometricTopology §§1.1, 1.3), extend the field with compact support (across the vertical face by the product structure), apply the boundaryless flow, and restrict; each `V_i` is fixed pointwise, so W is carried to itself. Then correct the *Needs:* line of §2.7.

## C01 — The description's summary can be read as claiming the handle-move theorem for relative triads, which this head no longer states

The summary block says "On compact smooth triads, including relative and cornered versions, Cerf theory studies functions … proving the one-parameter theorem and the handle-move theorem." At this head §3.5 states the handle-move theorem for a compact triad and for cornered triads; the sentence about relative triads ("with every handle and every isotopy away from U") was removed, rightly, since §2.7 no longer fixes U. A reader should be told: for instance "the one-parameter theorem (relative and cornered) and the handle-move theorem (absolute and cornered)".

## N01 — The reference entry for Cerf 1970 does not list the locator §2.7 now uses

§2.7 cites Chapter I, §3.1, property 3°, p. 24; the entry under References lists properties 1° and 2° for §§2.3, 2.5 and 3.3 only. Add "property 3° for §2.7".

## Questions for the author

- (Carried over.) §3.2a cites Milnor, Theorem 7.6 and its construction, for the geometric statement that after a slide the attaching sphere of q is the band sum of the old one with a parallel copy of the attaching sphere of p. Laudenbach, *Reidemeister–Singer*, §1.5, cites the same theorem only for the effect of a slide on the Morse complex. Is there a locator for the band-sum statement in all indices? I could not read Milnor or Gompf–Stipsicz.

## Previous findings

- R01 — repaired: "every `Φ_t` the identity on `V₀ ∪ V₁`", with the locator Cerf, Chapter I, §3.1, property 3°, p. 24, and the annulus as a Check. The repair's route has a new gap (R01 of this report).
- R02 — repaired: "no `ξ_t`-trajectory runs from p to q if `ind q < ind p`, at any time, or if `ind q = ind p`, except at finitely many slide times"; pairs with `ind q > ind p` unconstrained; Summary restricted to handles of the same index.
- R03 — repaired: "isotopic to the identity relative to the complement of `S² × [0, 1]`".
- R04 — repaired: "a convex open subset of the affine subspace of functions equal to the height on U".
- C01 — repaired: "the belt sphere of the saddle's 1-handle, two points, meeting the attaching circle of that 2-handle in one point".
- C02 — repaired: "the hypothesis `V₀ ≠ ∅` is what makes the statement non-empty … the statement holds vacuously".
- C03 — repaired: "a smaller concentric closed cap `B′` inside the interior of B … the identity on the shell between `∂B′` and `∂B`, a neighbourhood of its boundary".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.7 isotopy lemma, statement | annulus, `f_t = r + (t/4)r(1−r)cos θ`; cornered collar | `∂_r f_t = 1 + (t/4)(1−2r)cos θ ≥ 3/4`; `f_t = 0` iff `r = 0`; `X_t = 0` on `V₀ ∪ V₁`, so `Φ_t` fixes them pointwise | true |
| 2.7 clause "identity on U when `h_t = id` on `f₀(U)`" | `k_t = h_t⁻¹ ∘ f₀` on U | equals `f₀` on U, so `∂_t k_t = 0` and `X_t = 0` there | true |
| 2.7 route, flow step | same annulus | `∂_t k_t = r(1−r)cos θ/4 ≠ 0` for small `r > 0`; `\|X_t\| ≤ r/3`; supplier flow needs boundaryless M | no provider (R01) |
| 2.7 cornered clause | product metric on the collar, `k_t = h_t⁻¹(s)` on U | `grad k_t` along `∂_s`, tangent to the vertical face; zero at `s = 0, 1` | true; flow unowned (R01) |
| Conventions 10, isotopy of decompositions | `Φ_t` of 2.7 | identity on `V₀` pointwise: meets the new wording; old wording (a neighbourhood) fails on the annulus | consistent with 2.7 and 3.4 |
| 3.3 generic path of Morse data | `ind q < ind p`, `= ind p`, `> ind p` in a level of dimension `m − 1` | sums `≤ m − 3` (never in a 1-parameter family), `m − 2` (isolated times), `≥ m − 1` (unconstrained) | true; agrees with Laudenbach 2014 §1.5 |
| 3.3 second Check | `m = 3`, cancelling pair of indices 1, 2, finger move | `1 + 1 = 2 =` dimension of the torus level; counts 1 and 3, locally constant away from tangencies | true |
| 3.4 "No event" | interval with a tangency of an index-1/index-2 pair | decomposition of 3.2a needs only excellent `f_t`; attaching sphere of q moves by isotopy of its level | true; rests on 2.7 (R01) |
| 3.5 handle-move theorem | relative clause removed; `V₀ = ∅` Check | premise "no handle of index 0" never holds for nonempty W | true; description (C01) |
| 1.2 first Check | height `+ λb`, `λ` small and `λ = 2` | in the space for small λ; value above 1 at `λ = 2`; `W ∖ U` compact, so `0 < f < 1` is open | true |
| 5.1 "Equivalently" | `ℓ = z + ε b(z) h(x)`, b flat at 0 and 1 | field of 2.6 vanishes where `∂_t ℓ_t = 0`, i.e. off `S² × [0, 1]`; no δ needed | true |
| 5.1 pair form to function form | `r_s(z) = (1−s)z + s(z+1)/3` | slope `1 − 2s/3 > 0`; `r_s([0,1]) = [s/3, 1 − s/3]`; `r_s ∘ ℓ ∘ ρ_s⁻¹ = z` off `S² × [s/3, 1 − s/3]` | true |
| 3.2a first Check | `m = 2`, `λ = 1` | belt sphere of dimension `2 − 1 − 1 = 0`: two points | true |
| 5.2 from the ball to the sphere | `B′ ⊂ int B` | `A ∘ f = id` on the shell `B ∖ int B′`, a neighbourhood of `∂B′` in the complement | true |

The rows for untouched statements stand as in the previous review, of `51b3a74`.

- Source locators checked against the text: 2. Cerf 1970, Chapter I, §3.1, property 3°, printed p. 24 (cerf1970 lines 752–756; the group at lines 676–677); Laudenbach 2014, §1.5 (laudenbach2014 lines 122–139).
- Library declarations opened at the pin: `TauCeti.timeDependentFlowDiffeotopy`, `TauCeti.compactlySupportedFlowDiffeotopy` (`Geometry/Diffeomorphism/Diffeotopy/Flow.lean`), `TauCeti.exists_timeDependentFlow`, `TauCeti.timeDependentFlowDiffeomorph` (`Geometry/Manifold/Flow/TimeDependent.lean`): all under `[BoundarylessManifold I M]`.
- Cross-roadmap citations resolved on main: DifferentialGeometry Layer 3 (boundaryless, as its "Boundary and corners" section says) and its scope paragraph (inward semiflows are DeRhamCohomologyAndDuality's); GeometricTopology §3.3 and §3.4 (no flow on a manifold with boundary).
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. Nothing changes outside the folder; the change since `51b3a74` is in the README only.
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else; the file is unchanged since the previous review, whose `#check @` comparison stands.
- Pull request text: title and prose agree with the head, except the summary sentence of C01.

Overlap check: read DiffeomorphismGroupsOfThreeManifolds, KnottedSurfaceMovies, SurfacesInFourManifolds, GeometricTopology (open revisions and main), MorseTheory, FourManifolds, as in the previous review; the change moves no ownership. Absolute one-parameter theory: GaugeQuiltFieldTheory §3.1 (cited). Closed-manifold theory and birth–death normal form: HeegaardFloer M.5 (cited). Proof of `TauCeti.CerfTheorem`, `π₀ Diff(D³, ∂) = 0`, handle calculus of cobordisms: this roadmap.

Source independence: changed passages only: 2 passages compared with 2 sources (§2.7's account of property 3° with Cerf 1970 p. 24; §3.3's definition with Laudenbach 2014 §1.5), none shared beyond what the mathematics forces. Largest share Laudenbach 2023, about 33 of 75 locators, as in the previous review; the arrangement was not compared again, the change adding, removing and reordering no layer. Milnor, Gompf–Stipsicz and Cerf 1968 could not be read.

Research link: Layer 5 proves Cerf's Γ₄ = 0 theorem (Cerf 1968) by Laudenbach's route (Laudenbach 2023); Layers 2–3 are Cerf's one-parameter theory (Cerf 1970; Laudenbach 2014) as used for handle calculus and, by Gay–Kirby (2015), for Morse 2-functions; Layer 6 is Laudenbach–Poénaru (1972). Rests on the README's references and the texts read.

## Not verifiable

- Milnor, *Lectures on the h-cobordism theorem* (§§3–5, Theorems 3.13, 4.1, 5.4, 7.6 with their pages): paywalled; not read.
- Cerf, *Γ₄ = 0*, Lecture Notes in Math. 53 (main theorem, pp. 29–35, Appendice): paywalled.
- Gompf–Stipsicz, *4-Manifolds and Kirby Calculus* (Theorem 4.2.12): paywalled.
- Laudenbach, Ann. of Math. 97 (1973), and Astérisque 12 (1974); Hirsch, Chapters 2–3; Gluck 1962; Smale 1959; Hatcher 1983; Hatcher–Wagoner: not read (no legal copy found in an earlier round).

## Source issues

- none

## For the human reviewers

- Not tested: Milnor's *h-cobordism* (about 14 locators, all of §3.2a's single moves), Gompf–Stipsicz Theorem 4.2.12 (the handle-move theorem) and Cerf's Lecture Notes 53 (Cerf's theorem) are paywalled; wording and locators were not checked against them.
- The route bullets of §5.1 (README lines 788–830) follow §§1–5 of Laudenbach, arXiv:2306.12837v1, in order, with its definition and lemma numbers; the wording is the roadmap's own.
