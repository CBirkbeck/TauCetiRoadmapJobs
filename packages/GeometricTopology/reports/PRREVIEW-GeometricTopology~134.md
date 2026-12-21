# Review of GeometricTopology (pull request #7633 at 71ab85c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `1871f3a`. The head is the one the previous review read, so I checked again, from the pinned Tau Ceti (f98bd9c3), every declaration that §§1.6 and 2.1 now name: each exists under the name given and proves the item it is named for at the section's generality, the items keep their statements, and both `editorial` classifications hold. Nothing blocks. The previous review had no findings; its four small corrections and one format note are not yet taken up and are repeated below (stale supplier contracts and Scope bullet, a Check whose antecedent was deleted, a route that needs a Hausdorff ambient manifold, and a description that omits the Hausdorff hypothesis the collar theorem gains). Nothing is left for a human to decide.

## C01 — The supplier contracts and the Scope section still describe the library as it was before this change, and one contract misstates `IsLocallyFlat.comp`

A reader of the bookkeeping sections is told the opposite of what §§1.6 and 2.1 now say.

- In the "From Tau Ceti" contracts (line 11225) the closure API lists `comp` "under its chart-compatibility hypothesis". At the pin `TauCeti.IsLocallyFlat.comp` (`Geometry/Manifold/LocallyFlat/Basic.lean`) takes only `IsLocallyFlat (F × F') G' g` and `IsLocallyFlat F F' f`; its elaborated type has no other hypothesis, and §2.1 now says so.
- The introduction to those contracts (lines 11079–11081) still says "Layer 1.6 transfers the pinned compact PL comparison from coordinate spaces to finite-dimensional normed spaces"; §1.6 now names that transfer as the pinned `TauCeti.IsPLOn.isPiecewiseAffineOn_of_isCompact_of_finiteDimensional`.
- The Layer 2 bullet of Scope and ownership (lines 10684–10685) gives Layer 2 "the structural theory of locally flat embeddings beyond what Tau Ceti has at the pins (composition and codimension-one collaring)"; §2.1 now says composition is pinned.

The smallest repair: delete "under its chart-compatibility hypothesis"; drop the Layer 1.6 clause from the contracts' introduction; write "(composition, realised by the pinned `TauCeti.IsLocallyFlat.comp`, and codimension-one collaring)" in the Scope bullet; and add the five declarations the changed sections now consume to the matching "From Tau Ceti" bullets (`TauCeti.IsPLOn.isPiecewiseAffineOn_of_isCompact_of_finiteDimensional`, `TauCeti.hasGroupoid_PLGroupoid_boundary`, `TauCeti.IsPLMap.symm`, `TauCeti.isCollared_subtypeVal_boundary`, `TauCeti.IsLocallyBicollared.exists_isBicollar`), none of which the contracts name.

## C02 — The Check "Composite of axes" in §2.1 (line 1087) refers to "the construction", which the change deleted

The Check says "the construction gives rotation × identity as slice chart". The composition bullet used to spell out the chart `((φ ∘ θ⁻¹) × id_B) ∘ ψ`; it now only names `TauCeti.IsLocallyFlat.comp`, so "the construction" has no antecedent in the README. The Check is true: with `f(t) = (0, t)` flattened by the rotation through −90° and `g(p) = (p, 0)` flattened by the identity, rotation × identity sends `g(f(t)) = (0, t, 0)` to `(t, 0, 0)`. Either restore one clause describing the chart (the outer chart, followed by the change from the chart it induces along `g` to the inner chart, times the identity of the outer complementary model), or write "the slice chart built in the proof of `TauCeti.IsLocallyFlat.comp`".

## C03 — The route named for Brown's Theorem 1 in §2.1 (lines 1080–1083) covers only a Hausdorff `M`, and the statement does not say Hausdorff

The new route is "the pinned equivalence with local bicollaring and `TauCeti.IsLocallyBicollared.exists_isBicollar`". That theorem (`Geometry/Manifold/LocallyFlat/Separation.lean`) carries `[T2Space M]`, with `[CompactSpace N]`, `[PreconnectedSpace N]`, `[LocallyConnectedSpace N]` and `[PreconnectedSpace M]`. The statement asks for "a connected `n`-manifold `M`"; the Conventions make `T2Space` an explicit hypothesis, and the same bullet writes "Hausdorff manifold" for the collar theorem. I wrote the deduction in Lean with `T2Space M`, `ConnectedSpace M`, a compact connected `N` charted on `EuclideanSpace ℝ (Fin n)` and `IsLocallyFlat (EuclideanSpace ℝ (Fin n)) ℝ f`: it elaborates in three lines (`ChartedSpace.locallyConnectedSpace` supplies local connectedness). Without `T2Space M` the named route gives nothing. Say "connected Hausdorff `n`-manifold `M`", as for the collar theorem. I did not settle whether the statement fails for a non-Hausdorff `M`.

## C04 — The description does not say that the collar theorem's statement gains the Hausdorff hypothesis, and §2.1's items were not moved into "The pin has"

The description says the change "moves those items into 'The pin has'". That is so for §1.6. In §2.1 the composition item stays as its own bullet with the declaration named, and the collar theorem joins the pinned results of the separating-hypersurfaces bullet.

It is also silent on the one change to a statement: the base asked for a collar on "the boundary of every topological manifold with compact boundary", the head says "a Hausdorff manifold". The repair is right (the half-line with a doubled origin has compact boundary `{0, 0'}` and no collar, since any two neighbourhoods of the two origins meet), and a reader of the description should know of it. Suggested text: "§2.1 records `TauCeti.IsLocallyFlat.comp` and the topological collar theorem `TauCeti.isCollared_subtypeVal_boundary` in place; the collar theorem is now stated for Hausdorff manifolds, the hypothesis the pinned theorem carries and without which it fails."

## N01 — §1.6's *Needs:* line (line 714) still lists Mathlib `ContinuousLinearEquiv` and finite-dimensional compactness

Only the deleted route for the normed-space comparison used them; the one remaining target, gluing along PL collars, does not, so they could be dropped.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.6 compact comparison on finite-dimensional normed spaces (pinned `…_of_finiteDimensional`) | `abs` on `[−1,1]`; `E = 0`; non-compact `ℝ` with slopes `2n+1` | 2 affine cells; `K ⊆ {0}`, one cell; infinitely many slopes, no finite cover, compactness needed | elaborated type: `FiniteDimensional ℝ E`, `F` any real topological module, `IsPLOn f s → IsCompact s → IsPiecewiseAffineOn f s`; covers the README's statement | none |
| 1.6 boundary of a PL manifold is PL (`hasGroupoid_PLGroupoid_boundary`) | `[0,∞)`, `n = 0`; closed disc, `n = 1` | boundary `{0}` on `𝓡 0`; `S¹` on `𝓡 1` | instance from `PLGroupoid (𝓡∂ (n+1))` to `PLGroupoid (𝓡 n)` on the boundary; the README's half-space model | none |
| 1.6 PL inverse (`IsPLMap.symm`) | `x ↦ x` for `x ≤ 0`, `2x` for `x ≥ 0`; `x³`; range of `𝓡∂ n` | inverse slopes 1 and 1/2, PL; `x³` not PL, not an instance; range `{y : 0 ≤ y 0}` is `{−y 0 ≤ 0}`, a half-space | hypothesis `IsConvexPolyhedron (range I)` and finite dimension; met by `𝓡 n` (`ModelWithCorners.isConvexPolyhedron_range`) and `𝓡∂ n` (`isConvexPolyhedron_setOf_le`) | none |
| 1.6 gluing along PL collars (still a target) | `[0,1] ∪_{1∼0} [0,1]` | `[0,2]`, seam chart affine | requirement unchanged from the base | none |
| 2.1 composition (`IsLocallyFlat.comp`) | `f(t)=(0,t)`, `g(p)=(p,0)` | `g∘f(t)=(0,t,0)`; rotation × identity gives `(t,0,0)`; model `ℝ × (ℝ × ℝ)` | elaborated type: two `IsLocallyFlat` hypotheses, only `TopologicalSpace`/`Zero` instances | C01, C02 |
| 2.1 topological collar (`isCollared_subtypeVal_boundary`) | half-line with doubled origin; closed disc | `∂M = {0,0'}` compact, no collar; disc: `c(x,t) = (1 − t/2)x` | type: `[T2Space M]`, `IsCompact (boundary M)`, charted on `EuclideanHalfSpace (n+1)`; as the README now states | C04 |
| 2.1 Brown's Theorem 1, route | equator of `S²`; core of the Möbius band | complement has 2 components, bicollar `(x,t) ↦` latitude `t`; complement connected, hypothesis fails and no bicollar | probe elaborates with `T2Space M`; route needs it | C03 |
| Check "Composite of axes" | as in the composition row | `(0,t,0) ↦ (t,0,0)` | true; antecedent "the construction" gone | C02 |
| Fingerprint 1.6, `editorial` | base items against head items | base: 4 targets; head: 3 of them named as pinned with statements kept, gluing kept as target | editorial holds | none |
| Fingerprint 2.1, `editorial` | base items against head items | composition and Theorem 1 statements unchanged; collar gains a hypothesis without which it is false | nothing more is required: editorial holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6, 2.1 | no other roadmap | — | — | the changed passages cite only Tau Ceti, Mathlib and this roadmap's own Layers 1.3 and 1.6 |

- Library declarations opened at the pin and their types elaborated in one probe file (9): `Topology/PL/Compact.lean`, `Geometry/Manifold/PLGroupoid/Boundary.lean`, `PLGroupoid/Inverse.lean`, `LocallyFlat/Basic.lean`, `Boundary/Collar/Topological.lean`, `LocallyFlat/Separation.lean`, `LocallyFlat/Bicollar.lean`, `ModelWithCorners/Polyhedron.lean`, `Analysis/Convex/Polyhedron/Basic.lean`; Mathlib `range_modelWithCornersEuclideanHalfSpace`, `ChartedSpace.locallyConnectedSpace`.
- One Lean probe elaborates: Brown's Theorem 1 in local-flatness form from the two pinned results (only a style-linter message).
- Record comparison with the base: no layer, heading or Lean declaration removed or retitled; every moved item keeps its statement.
- Cross-roadmap citations of the changed ids: DehnSurgeryIntersectionGraphs on main cites GeometricTopology §2.1 for Brown's collaring theorem, still stated there.
- Automatic checks: all passed. Dependency check: `depcheck: 62 roadmaps, 230 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 40 `sorry` warnings, no other message. None of the newly pinned items is restated there.
- `metadata.toml`: `topic = "math.GT"`, `core = true`. Nothing changed outside the folder but the pull request's own fingerprint record.
- Seeded sample (1.4, 1.5, 3.3, 4.4, 4.6.4, 4.6.5, 4.7.8, 4.11.1, 4.11.2, 5.4.1, 5.4.2, 6.3, 8.2, 9.2, 10.2): none lies in the changed or affected passages, so none was rechecked. Downstream-use check: not applicable to a review of a change.

Overlap check: read DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds (scope sections on main), and searched GeometricTopologyPartII (#3784), TanglesLongKnotsAndSatellites (#3779) and every other open head and main for PL inverses, PL boundaries, composition of locally flat embeddings and the topological collar theorem; nothing shared: GeometricTopology is the only owner, SurgeryTheory (#7227) and DehnSurgeryIntersectionGraphs cite its §§1.6 and 2.1, and #7634 adds only §11.1a.

Source independence: changed passages only; 3 passages (the §1.6 opening paragraph, the §2.1 composition bullet, the §2.1 separating-hypersurfaces bullet) compared with the pinned Tau Ceti docstrings of the declarations they name: nothing shared beyond the statements and one clause of nine words on chart compatibility in the project's own library. The only source locator in the changed text is Brown 1962, Theorem 2 (1 of 1), text not readable. Arrangement not compared: no layer added, removed or reordered.

Research link: the README's headline targets are resolved problems of Kirby's list and classical 3-manifold theorems: Property P (Kronheimer–Mrowka 2004), non-sliceness of the Conway knot (Piccirillo 2020), virtual Haken (Agol 2013). The changed sections are the PL and locally flat foundations (Brown 1962) under Layers 2 and 6. Rests on the README overview and its sources.

Scope: mainstream mathematics — the change adds no section, target or source and passes without more. Headline sources include Kronheimer–Mrowka, Geom. Topol. 8 (2004) 295–310, verified on the cached published text, and Brown, Ann. of Math. 75 (1962) 331, verified through Crossref (DOI 10.2307/1970177).

## Not verifiable

- Brown, *Locally flat imbeddings of topological manifolds*, Ann. of Math. 75 (1962), Theorems 1 and 2, the locators the changed bullet gives for the bicollaring and collar theorems: the text is not among the cached sources and the journal copy is behind JSTOR's paywall. The base text carries the same two numbers for the same two statements.

## Source issues

- none

## For the human reviewers

- none
