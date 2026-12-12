# Answer to human review: DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 848ae0b)

One comment needed an answer (CBirkbeck, comment-7555554780). It makes two points: the moved import, and whether any declaration used in the statements was renamed by the pin bump. The head already meets both. This round changes no file and makes no commit.

## H01 (CBirkbeck) — already satisfied: `TauCetiRoadmap/DiffeomorphismGroupsOfThreeManifolds/Suggested.lean` line 13

Line 13 already reads `public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic`. The change was made in commit `cacb4b5` ("merge main and follow moved imports"), right after merge `f8ba0ca` brought `main` into the branch. That merge includes the pin bump `29845f9`: `git merge-base --is-ancestor 29845f9 HEAD` succeeds, and the head's `lake-manifest.json` and `lean-toolchain` are identical to those of current `main` (`d39b787`), with Tau Ceti at `f98bd9c`, Mathlib at `9a422c5` and Lean 4.37.0-rc1. At that Tau Ceti pin, `Curvature/Scalar.lean` does not exist and `Curvature/Scalar/Basic.lean` does. The latter defines `Bundle.ContMDiffRiemannianMetric.scalarCurvature` (its line 253), the only declaration the file takes from it, used in `isEmpty_or_contractibleSpace_positiveScalarCurvatureMetrics` (`Suggested.lean` lines 252–257). None of the other thirteen Tau Ceti imports has moved: the build below resolves every one of them.

## H02 (CBirkbeck) — already satisfied: `Suggested.lean` builds at the new pins with no renamed declaration

`lake build TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds.Suggested` succeeds at `848ae0b` against the bumped pins. It gives no error and exactly fifteen `declaration uses 'sorry'` warnings, one for each admitted theorem (lines 90, 97, 106, 139, 157, 171, 186, 200, 220, 231, 252, 263, 276, 294, 305). So every library declaration used in the statements resolves under its current name. The pattern also extends to library names that only the README mentions, so these were checked at the pin by file:

- `TauCeti.CerfTheorem`, `TauCeti.SmaleConjecture.cerfTheorem` and `TauCeti.cerfTheorem_iff_natCard_zerothHomotopy_eq_two` are in `Geometry/Diffeomorphism/Cerf.lean`.
- `TauCeti.WatanabeTheorem.not_contractibleSpace_discDiff_four` is in `Geometry/Diffeomorphism/Disc.lean`.
- `TauCeti.RiemannianIsometry.isEmbedding_toDiffeomorph` and `TauCeti.RiemannianIsometry.isTopologicalGroup` are in `Geometry/Manifold/Riemannian/Isometry/Topology.lean`, lines 58 and 88.
- `TauCeti.GeometrizationConjecture` is in `LowDimTopology/Geometrization.lean`, and `TauCeti.IsSeifertFibered` in `LowDimTopology/SeifertFibration.lean`.
- `TauCeti.HyperbolicMetric` is in `Geometry/Manifold/Riemannian/Hyperbolic.lean`, and `TauCeti.MostowRigidity` in `Geometry/Manifold/Riemannian/Hyperbolic/Mostow.lean`.
- `TauCeti.ModelGeometry` is in `Geometry/Manifold/Riemannian/ModelGeometry/Basic.lean`.
- `TauCeti.degreeAtRegularValue` is in `Geometry/Manifold/Degree/Basic.lean`.
- `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology` and the scope `TauCeti.MetricCInfty` are in `Geometry/Manifold/VectorBundle/Riemannian/Topology.lean`.

The citation resolver, run on main `d39b787`, the open heads and the pinned sources, finds no backticked Lean name and no cross-roadmap citation of the README that resolves nowhere.

## Build

`lake build TauCetiRoadmap.DiffeomorphismGroupsOfThreeManifolds.Suggested` ends with `Build completed successfully (20232 jobs).`: fifteen `sorry` warnings and nothing else.

## Gate

```
gate DiffeomorphismGroupsOfThreeManifolds: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
  depcheck: NOT IN ORDER: DiffeomorphismGroupsOfThreeManifolds (insert it after its last supplier)
  note: Suggested.lean line 3, about form: `import Mathlib` imports all of Mathlib; the aim is the Mathlib modules the file needs (`#min_imports` gives a starting list). Never a finding.
```

The single failing count is `depcheck=1`, and its only line is "NOT IN ORDER". This roadmap is still at the design stage, so the merge order does not list it yet. The intake inserts it right after its last supplier, SingularRicciFlows, which is the last line of the order. That is not a defect, and every other check is 0.

## Dependency check

```
NOT IN ORDER: DiffeomorphismGroupsOfThreeManifolds (insert it after its last supplier)
depcheck: 36 roadmaps, 161 edges, 1 problem(s)
```

There is no UPWARD and no CYCLE line. The one problem is the "not in the merge order" line explained above.

## Further checks for this round

- **Adversarial pass.** This round adds or changes no statement, definition or convention, so the pass covers none. The rows of the previous review at `c50fdd2` still stand. The one statement this comment touches is `isEmpty_or_contractibleSpace_positiveScalarCurvatureMetrics`, through its import. It was compared with README §7.2, first bullet. Both state, for a closed connected orientable three-manifold, that the subtype of smooth Riemannian metrics with `0 < g.scalarCurvature x` at every point is empty or contractible. The hypotheses (compact and Hausdorff, boundaryless model `𝓡 3`, `ConnectedSpace`, `TauCeti.Orientable`) are all in the elaborated type, and the generality is the same in both.
- **Signatures.** `Suggested.lean` is unchanged, so its elaborated signatures at the head against these pins stand: 18 declarations, none with a dropped section binder. No new `#check` scratch file was elaborated, because no declaration changed.
- **Ownership and sources.** No construction was added, so no ownership question arises against open pull requests. No source was fetched or requested, and no `needs-references.toml` was written.
