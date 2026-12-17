# Review of SmoothBundlesConnections (pull request #6771 at 7bfbea6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `8cfa2e6`. The change is one new bullet in B5.0 (smooth dependence of parallel transport on a smooth finite-dimensional family of principal connections, along a fixed piecewise smooth path); its statement was computed on the circle bundle and through the frame-change law, its inputs are all in B5.0's existing *Needs:* line, nothing else states it, and the file elaborates. Accepted with no finding, two small corrections (one of them in untouched text) and one format note; one point of merge order is left for the human reviewers.

## C01 — Untouched text: B5.0 names a Tau Ceti declaration, and the supplier table three files, that the pin does not have

The new bullet asks for a "parameter-augmented-field adapter" on top of the local-flow theorem that B5.0's text (line 1318) and its *Needs:* line (line 1357) call `exists_contDiffAt_localFlow`. A reader who searches the pinned Tau Ceti for that name finds nothing: `TauCeti/Analysis/ODE/LocalFlow.lean` declares `ODE.exists_contDiffOn_localFlow`. In the "From Tau Ceti" row of the supplier table (line 2353), `Topology/FiberBundle/Principal.lean`, `Geometry/Manifold/FiberBundle/Pullback.lean` and `Geometry/Manifold/Instances/ComplexProjectiveSpace.lean` are likewise absent at the pin (each is now a directory with a `Basic.lean`).

These sentences are `main`'s, so this is for a separate revision: write `exists_contDiffOn_localFlow` in the three places and `…/Basic.lean` for the three files. It does not block.

## C02 — In the new bullet, the cover of the path does not depend on the parameter, so compactness of the parameter set is not what that sentence needs

"Compact parameter sets admit a common finite chart/interval cover" (line 1337) reads as if the cover could vary with the connection. With the bundle and the path fixed, the finite cover of the compact interval by trivialising charts is the same for every parameter, compact set or not. What compactness of the parameter set gives is a uniform bound on the coefficient `A(a,γ(t))(γ̇(t))`, hence one local existence time for the group equation and uniform continuity of the transport in the parameter, which is the form CanonicalTensorDeformationsOfLocalSystems §4.1 asks for ("uniformly on compact parameter sets").

The sentence is true as it stands. It would say what is used if it read, for instance: "The finite chart/interval cover depends only on the path; on a compact parameter set the coefficient is uniformly bounded, so the transport is uniformly continuous in the parameter."

## N01 — "On each smooth path piece the theorem is smooth" (line 1336)

The transport is meant, not the theorem: "on each smooth piece the transport is smooth in the initial point and the parameter; compose the finitely many piece transports".

## Previous findings

- none: the previous review of this folder (of another pull request, at `36aec1b`) raised no finding. Its small correction on the unresolved pointers lies in untouched text and is written again as C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New bullet, B5.0: a smooth finite-dimensional family of principal connections gives transport smooth in initial point and parameter | Parameter space a point; constant path; trivial circle bundle over `S¹`, `A_a = a dθ`, a ∈ ℝ | Point: reduces to B5.0's first bullet. Constant path: identity for every a. Circle: transport `exp(−2πia)·`, smooth in (a, fibre point); sign as in B5.0's second Check | true | none |
| "In a local frame the coefficient is A(a,γ(t))(γ̇(t))"; augmented field | Field on S×G×ℝ; circle, frame change `s′=s·e^{iφ}` | Field `(0, −dR_g A(a,γ(t))γ̇(t), 1)`: zero parameter component, time component 1, as the paragraph's caveat requires. `A′=A+dφ`, `g′=e^{−iφ(γ)}g`: `ġ′/g′ = −i(A+dφ)(γ̇) = −iA′(γ̇)` | covariant under B3.1's law | none |
| "On each smooth path piece … compose the finitely many piece transports" | ℝ, `A = a dx`, speed 1 then 2 | Lift `θ̇ = −a` then `−2a`: only continuous in t at the break; endpoint map `(p,a) ↦ T₂(T₁(p,a),a)` is a composite of smooth maps | true for the endpoint transport | N01 |
| "Compact parameter sets admit a common finite chart/interval cover" | S = ℝ (non-compact), `A_a = a dθ` on `S¹` | One cover of `[0,2π]` serves every a; coefficient `a` unbounded on ℝ, bounded on compacts | true; compactness not needed for the cover | C02 |
| "Associated … transport … continuous for polynomial parameter families … No polynomiality of the transport itself" | Trivial line bundle over `S¹`, `D + h·c dθ`, h ∈ ℂ, c ≠ 0 | Family is degree 1 in h; holonomy `exp(−2πhc)` (dual character: `exp(2πhc)`): entire and continuous in h, not a polynomial | true; the disclaimer is needed | none |
| CanonicalTensorDeformationsOfLocalSystems §4.1 (same pull request) citing "B5.0 with the same-PR family-of-connections clarification" | Its use: continuity in h along a fixed piecewise smooth path, uniform on compacts | B5.0 new bullet gives smoothness in h ∈ ℂ ≅ ℝ²; continuity on a compact set is uniform | citation resolves and covers the use | none |
| B5.0 *Needs:* line against the new bullet | Each input the bullet names | Group equation and patching: B5.0 itself; frame change: B3.1 (`A′=Ad_(g⁻¹)A+g⁻¹dg`); associated transport: B3.3; flows: Tau Ceti `contMDiffOn_maximalIntegralCurve` (`Geometry/Manifold/IntegralCurve/Flow.lean`), `ODE.exists_contDiffOn_localFlow` | all listed; one name stale | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B5.0 | DifferentialGeometry 3.5 | yes, on `main` ("3.5 Time-dependent flows") | yes: flows of time-dependent fields on a time slab, the interface the augmented field uses | line unchanged |
| B5.0 | LieGroups Layer 0 | yes, on `main` (RepresentationTheory/LieGroups, "the exponential map and one-parameter subgroups") | yes for the translations and one-parameter subgroups; complete evolution is B5.0's own target, as its text says | line unchanged |

- Source locators checked against the text: 0. The new bullet carries no locator and derives from B5.0's own targets and B3.1, B3.3; the seeded sample (five Layer 6 sheaf and Čech items) falls in no changed or affected passage.
- Library declarations opened at the pin: `contMDiffOn_maximalIntegralCurve` (`TauCeti/Geometry/Manifold/IntegralCurve/Flow.lean`), `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`); no declaration of parameter-dependent principal transport found by object search (`parallelTransport`, `horizontalLift`: only Riemannian-submersion files).
- Cross-roadmap citations resolved: 2 (table above), plus the consumer citation from CanonicalTensorDeformationsOfLocalSystems §4.1 and the existing one from RiemannianGeometry (B5.0, path families).
- Duplication: searched the roadmaps on `main` and the open heads for families of connections and parameter-dependent transport; only this bullet and its consumer state it. B5.0's third bullet is about families of paths, not of connections.
- Layer record: 7 layers at the merge base, 0 removed, retitled or added; 0 headings and 0 Lean declarations changed.
- Dependency check: `depcheck: 39 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/SmoothBundlesConnections/Suggested.lean` rerun: 7 warnings, each `declaration uses sorry` (lines 82, 124, 157, 219, 226, 269, 283), no error.
- Changes outside the pull request's two folders: none. The description states the B5.0 addition. The open terminology pull request that also edits this README merges with this head in this file; its one conflict is in SymplecticGeometry's generated status file and exists against `main` alone.

Downstream use: continuity of transport in the deformation parameter (CanonicalTensorDeformationsOfLocalSystems §4.1), 3 clauses: polynomial family of connections on a fixed bundle → B5.0 new bullet (a smooth family); fixed piecewise smooth path → B5.0 new bullet; uniform on compacts → smoothness plus compactness.

Overlap check: read ComplexKahlerGeometry, DifferentialGeometry, LieGroupoidsPoisson; nothing shared. Time-dependent flows are owned by DifferentialGeometry 3.5, which B5.0 cites; transport in families of connections has no other owner.

Source independence: changed passages only; 1 passage compared with 0 sources (the new bullet cites none, and the texts of B5.0's two sources, Kobayashi–Nomizu and Kolář–Michor–Slovák, are not among the texts held); arrangement not compared because no layer is added, removed or reordered.

Research link: The roadmap supplies principal bundles, connections, holonomy and flat bundles; the new bullet serves the deformation of a flat connection to its semisimple endpoint on compact Kähler manifolds (Simpson 1992; Godfard 2025, as cited by the consumer roadmap in this pull request). Rests on the README's Downstream consumers and that roadmap's sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Merge order.** This folder's 8-line change is carried by a pull request that adds a new roadmap and declares a dependency on another open pull request (#6769, InductionRestriction); the B5.0 bullet itself needs nothing from either.
