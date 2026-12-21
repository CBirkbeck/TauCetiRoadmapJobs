# Review of GeometricTopology (pull request #7633 at 71ab85c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 52 changed lines since `1871f3a`. I checked every declaration that §§1.6 and 2.1 now name against the pinned Tau Ceti (f98bd9c3) by elaborating their types. Each proves the item it is named for, at the section's generality. The items keep their statements, so both `editorial` classifications hold, and nothing blocks. There are four small corrections and one format note. The supplier contracts and the Scope section still describe the old state of the text, and one contract wrongly gives `IsLocallyFlat.comp` a chart-compatibility hypothesis. A Check still refers to the composition construction that the change deleted. The route named for Brown's Theorem 1 needs a Hausdorff ambient manifold, which the statement does not mention. The description leaves out the hypothesis the collar theorem gains. Nothing is left for a human to decide.

## C01 — The supplier contracts and the Scope section still describe the library as it was before this change, and one contract misstates `IsLocallyFlat.comp`

A reader of the bookkeeping sections gets the opposite of what §§1.6 and 2.1 now say.

- **Contracts, line 11225.** The "From Tau Ceti" contracts list `comp` "under its chart-compatibility hypothesis". At the pin, `TauCeti.IsLocallyFlat.comp` takes only `IsLocallyFlat (F × F') G' g` and `IsLocallyFlat F F' f`. I elaborated its type to confirm this, and its docstring says no compatibility is assumed.
- **Contracts, lines 11079–11081.** The introduction to those contracts still says that "Layer 1.6 transfers the pinned compact PL comparison from coordinate spaces to finite-dimensional normed spaces". §1.6 now names that transfer as the pinned `TauCeti.IsPLOn.isPiecewiseAffineOn_of_isCompact_of_finiteDimensional`.
- **Scope and ownership, Layer 2 bullet, lines 10684–10685.** It gives Layer 2 "the structural theory of locally flat embeddings beyond what Tau Ceti has at the pins (composition and codimension-one collaring)". §2.1 now says composition is the pinned `TauCeti.IsLocallyFlat.comp`.

The smallest repair:
- Delete "under its chart-compatibility hypothesis".
- Drop the Layer 1.6 clause from the contracts' introduction.
- Write "(composition, realised by the pinned `TauCeti.IsLocallyFlat.comp`, and codimension-one collaring)" in the Scope bullet.
- Add the five declarations the changed sections now consume to the matching "From Tau Ceti" bullets:
  - `TauCeti.IsPLOn.isPiecewiseAffineOn_of_isCompact_of_finiteDimensional`, `TauCeti.hasGroupoid_PLGroupoid_boundary` and `TauCeti.IsPLMap.symm` to the PL groupoid bullet;
  - `TauCeti.isCollared_subtypeVal_boundary` to the boundaries and collars bullet;
  - `TauCeti.IsLocallyBicollared.exists_isBicollar` to the locally flat bullet.

## C02 — The Check "Composite of axes" in §2.1 (line 1087) still refers to "the construction", which the change deleted

The Check says that "the construction gives rotation × identity as slice chart". The composition bullet used to spell out the chart `((φ ∘ θ⁻¹) × id_B) ∘ ψ`. Now it only names `TauCeti.IsLocallyFlat.comp`, so "the construction" no longer refers to anything in the README.

The Check itself is true. Take `f(t) = (0, t)`, flattened by a rotation through −90°, and `g(p) = (p, 0)`, flattened by the identity. The chart is then rotation × identity, and it sends `(0, t, 0)` to `(t, 0, 0)`. Either add back one clause describing the chart: "the outer chart, followed by the change from the chart it induces along `g` to the inner chart, times the identity of the outer complementary model". Or write "the slice chart built in the proof of `TauCeti.IsLocallyFlat.comp`".

## C03 — The route named for Brown's Theorem 1 in §2.1 (lines 1079–1083) covers only a Hausdorff `M`, but the statement does not say Hausdorff

The new route is "the pinned equivalence with local bicollaring and `TauCeti.IsLocallyBicollared.exists_isBicollar`". That theorem carries `[T2Space M]` (and `[LocallyConnectedSpace N]`, which `ChartedSpace.locallyConnectedSpace` supplies). The statement asks for a "connected `n`-manifold `M`". The Conventions make `T2Space` an explicit hypothesis, and the same bullet now writes "Hausdorff manifold" for the collar theorem.

I wrote the deduction in Lean, with `T2Space M`, `ConnectedSpace M`, a compact connected `N` charted on `EuclideanSpace ℝ (Fin n)` and `IsLocallyFlat (EuclideanSpace ℝ (Fin n)) ℝ f`. It elaborates in two lines. Without `T2Space M` the named route gives nothing. Say "connected Hausdorff `n`-manifold `M`", as for the collar theorem, or say that the route covers the Hausdorff case. I did not settle whether the statement can fail for a non-Hausdorff `M`.

## C04 — The description does not mention that the collar theorem's statement gains the Hausdorff hypothesis, and §2.1's items were not moved into "The pin has"

The description says the change "moves those items into 'The pin has'". That holds for §1.6. In §2.1 the composition item stays as its own bullet with the declaration named, and the collar theorem joins the list of pinned results in the separating-hypersurfaces bullet.

More importantly, the description is silent on one change to a statement. The base text asked for a collar on "the boundary of every topological manifold with compact boundary"; the head says "a Hausdorff manifold". This is a correct repair: the half-line with a doubled origin has compact boundary `{0, 0'}` and no collar. A reader of the description should still know about it. Suggested text: "§2.1 records `TauCeti.IsLocallyFlat.comp` and the topological collar theorem `TauCeti.isCollared_subtypeVal_boundary` in place; the collar theorem is now stated for Hausdorff manifolds, the hypothesis the pinned theorem carries and without which it fails."

## N01 — §1.6's *Needs:* line (line 709) still lists Mathlib `ContinuousLinearEquiv` and finite-dimensional compactness

Only the deleted route for the normed-space compact comparison used these two. The one remaining target, gluing along PL collars, does not, so they could be dropped.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.6 compact comparison on finite-dim normed spaces (pinned `…_of_finiteDimensional`) | `f = abs` on `[−1,1]`; interpolation of `n²` on `ℝ`; `E = 0` | 2 affine cells; slopes `2n+1`, no finite cover (non-compact); `K ⊆ {0}`, ≤1 cell | pinned type: `FiniteDimensional ℝ E`, `F` any real topological module, which is more general than the README | none |
| 1.6 boundary of a PL manifold is PL (`hasGroupoid_PLGroupoid_boundary`) | `[0,∞)` on `𝓡∂ 1`; closed disc | boundary `{0}` on `𝓡 0`; boundary `S¹` on `𝓡 1` | pinned for `𝓡∂ (n+1)` → `𝓡 n`, matching the README's half-space model | none |
| 1.6 PL inverse (`IsPLMap.symm`, convex polyhedral range) | `doubleRight`; `x³`; range of `𝓡∂ n` | inverse slopes 1 and 1/2, PL; `x³` is not PL, so out of scope; `range = {y : 0 ≤ y 0}` is a convex polyhedron (a Lean proof elaborates from `isConvexPolyhedron_setOf_le` and `range_modelWithCornersEuclideanHalfSpace`) | covers both models of §1.6; for `𝓡∂ n` the pin has no named lemma (its half-space lemma is for `TauCeti.modelWithCornersHalfSpace`) | none |
| 1.6 gluing along PL collars (still a target) | `[0,1] ∪_{1∼0} [0,1]` | `[0,2]`; seam chart `x ↦ x` is affine | unchanged requirement | none |
| 2.1 composition (`IsLocallyFlat.comp`) | `f(t)=(0,t)`, `g(p)=(p,0)` | `g∘f(t)=(0,t,0)`, rot×id sends it to `(t,0,0)`; model `ℝ×(ℝ×ℝ)` | elaborated type: only `TopologicalSpace`/`Zero` instances, no chart compatibility | C01, C02 |
| 2.1 topological collar (`isCollared_subtypeVal_boundary`) | half-line with doubled origin; closed disc | `∂M = {0,0'}` compact, no collar (non-Hausdorff open image); disc `c(x,t) = (1 − t/2)x` | needs `T2Space M` and compact `∂M`, as the README now states; requirement weakened, not strengthened | C04 |
| 2.1 Brown Theorem 1 route | equator in `S²`; Möbius-band core | two components, bicollar exists; complement connected, not bicollared (separation needed) | route elaborates with `T2Space M` plus `ChartedSpace.locallyConnectedSpace` | C03 |
| Check "Composite of axes" | as in the composition row | rotation × identity flattens `(0,t,0)` to `(t,0,0)` | true; antecedent removed | C02 |
| Fingerprint 1.6 `editorial` | base versus head requirements | 4 required items → 3 pinned with statements kept + gluing | editorial is correct | none |
| Fingerprint 2.1 `editorial` | base versus head requirements | composition and Brown Thm 1 unchanged; collar gains a necessary Hausdorff hypothesis | editorial is correct (nothing more required) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6, 2.1 | no other roadmap | — | — | the changed passages cite only Tau Ceti, Mathlib and their own layers |

- Library declarations opened at the pin and their types elaborated (9): `Topology/PL/Compact.lean` (`IsPLOn.isPiecewiseAffineOn_of_isCompact_of_finiteDimensional`), `Geometry/Manifold/PLGroupoid/Boundary.lean` (`hasGroupoid_PLGroupoid_boundary`), `PLGroupoid/Inverse.lean` (`IsPLMap.symm`), `LocallyFlat/Basic.lean` (`IsLocallyFlat.comp`), `Boundary/Collar/Topological.lean` (`isCollared_subtypeVal_boundary`), `Boundary/Collar/Brown.lean` (`IsLocallyCollared.isCollared`), `LocallyFlat/Separation.lean` (`IsLocallyBicollared.exists_isBicollar`), `LocallyFlat/Bicollar.lean` (`isLocallyFlat_iff_isEmbedding_and_isLocallyBicollared`), `ModelWithCorners/Polyhedron.lean`; Mathlib `range_modelWithCornersEuclideanHalfSpace`, `ChartedSpace.locallyConnectedSpace`.
- Two Lean probes elaborate: the convex-polyhedral range of `𝓡∂ n`, and Brown's Theorem 1 in local-flatness form from the two pinned results.
- Record comparison with the base: no layer, heading or Lean declaration removed or retitled; the three §1.6 items moved into "The pin has" and the §2.1 composition and collar items all keep their statements.
- Cross-roadmap citations of the changed ids: §6.1 of DehnSurgeryIntersectionGraphs on main cites "GeometricTopology §2.1 (Brown's collaring theorem)", which is still stated. SurgeryTheory (#7227) cites §1.6 for PL inverses, which is still stated. #7634 adds only §11.1a and does not touch §§1.6 or 2.1.
- Automatic checks: all passed. Dependency check: `depcheck: 55 roadmaps, 197 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request) with `lake env lean`: 40 `sorry` warnings, no other message. None of the newly pinned items is restated there.
- `metadata.toml`: `topic = "math.GT"`, `core = true`, correct.
- Seeded sample (4.2, 4.4.3, 4.4.6, 4.5, 4.5.1, 4.6, 4.6.7, 4.7.2, 4.8, 4.10.4, 5.2, 5.4.1, 6.1, 6.5, 8.1): none falls in the changed or affected passages, so none was rechecked. Downstream-use check: not applicable to a review of a change.

Overlap check: read GeometricTopologyPartII (#3784), TanglesLongKnotsAndSatellites (#3779), DehnSurgeryIntersectionGraphs, GraphManifolds and SurfacesInFourManifolds (main), plus a search of every open head and main for PL inverses, PL boundaries, composition of locally flat maps and the topological collar theorem. Nothing is shared: GeometricTopology is the only owner, and SurgeryTheory (#7227) cites §1.6 for PL inverses.

Source independence: changed passages only. I compared 3 passages (the §1.6 opening paragraph, and the §2.1 composition and separating-hypersurface bullets) with the pinned Tau Ceti docstrings of the declarations they name. They share nothing beyond the declarations' statements. The only source locator in the changed text is Brown 1962, Theorem 2 (1 of 1), whose text is not readable. Arrangement not compared: no layer was added, removed or reordered.

Research link: the README's headline targets are resolved problems from Kirby's list and classical 3-manifold theorems: Property P (Kronheimer–Mrowka 2004), the non-sliceness of the Conway knot (Piccirillo 2020) and virtual Haken (Agol 2013). The changed sections are the PL and locally flat foundations (Brown 1962) that Layers 2.2–2.3 and 6 build on. This rests on the README overview, the `Suggested.lean` docstring and km2004, p. 295.

Scope: mainstream mathematics — the change adds no section, target or source and passes without more. Headline sources include Kronheimer–Mrowka, Geom. Topol. 8 (2004) 295–310, verified on the cached published text, and Brown, Ann. of Math. 75 (1962) 331, verified through Crossref (DOI 10.2307/1970177).

## Not verifiable

- Brown, *Locally flat imbeddings of topological manifolds*, Ann. of Math. 75 (1962), Theorem 2, the locator that the change attaches to the topological collar theorem. The text is not in the sources cache, and the journal copy is on JSTOR, behind a paywall. Crossref confirms only the venue and first page.

## Source issues

- none

## For the human reviewers

- none
