# Review of SmoothBundlesConnections (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `2279c5e`: the branch merged `main`, which brought the pin bump and with it one changed import in `TauCetiRoadmap/SmoothBundlesConnections/Suggested.lean` (`TauCeti.Topology.FiberBundle.Principal` became `TauCeti.Topology.FiberBundle.Principal.Basic`). The import is right at the new pin, the file elaborates, and against `main` the folder still differs by the one word "momentum" in the Downstream consumers paragraph; the title and description still describe the change. Accepted with no finding, one small correction (pointers in text shared with `main` that the new pin no longer resolves) and no format note; one naming question is left for the human reviewers.

## C01 — Three file pointers and one declaration name in the README do not resolve at the Tau Ceti pin this head now carries

A reader who follows the "From Tau Ceti" row of the supplier table (line 2345) to the files it names finds three of them absent, and one name searched for finds nothing. The declarations themselves are all still in the library; only the pointers are behind. At the pinned Tau Ceti (`f98bd9c`):

- `Topology/FiberBundle/Principal.lean` is now `Topology/FiberBundle/Principal/Basic.lean` (it holds `TauCeti.PrincipalBundle.division`, `trivializationOfSection`, and the instances `trivial` and `pullback`); the same move is what changed the import of `Suggested.lean`;
- `Geometry/Manifold/FiberBundle/Pullback.lean` is now `Geometry/Manifold/FiberBundle/Pullback/Basic.lean` (`contMDiff_pullback_iff`);
- `Geometry/Manifold/Instances/ComplexProjectiveSpace.lean` is now `Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean` (`contDiffOn_affineChart_transition`, `instChartedSpace`, `instIsManifold`);
- `ODE.exists_contDiffAt_localFlow` (B5.0, lines 1318 and 1349, and line 2345) occurs nowhere in the pinned Tau Ceti or Mathlib; `TauCeti/Analysis/ODE/LocalFlow.lean` declares `ODE.exists_contDiffOn_localFlow`.

These sentences are identical on `main`, so this pull request did not write them and a pure rename need not carry the fix: the four pointers can be updated here or in a separate revision of the roadmap. It does not block.

## Previous findings

- none: the review of `2279c5e` raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed import `TauCeti.Topology.FiberBundle.Principal.Basic` in `Suggested.lean` | Module at the pin; elaboration of the file | `TauCeti/Topology/FiberBundle/Principal/Basic.lean` exists; `Principal.lean` does not; it declares `IsEquivariant` (l. 97), `division` (l. 231), `PrincipalBundle.trivial` (l. 293), `pullback` (l. 485). Elaboration: 7 sorry warnings, 0 errors | import correct | none |
| Cited by the changed import: README B1.1's contract that `TauCeti.PrincipalBundle` with `division`, `trivializationOfSection`, `trivial`, `pullback` is Tau Ceti's | grep at the pin | all four present in `Principal/Basic.lean`; README names the old file `Principal.lean` | declarations exist; file pointer stale | C01 |
| Description: folder differs from `main` by a rename only; "Only comments change in the Suggested.lean files" | Diff against merge base `29845f9` | README 1 insertion, 1 deletion ("moment" → "momentum", line 2219); `Suggested.lean` 0 lines (the import change is `main`'s); headings 0, declarations 0 | description true | none |
| Description: "The completed roadmaps are left alone"; roadmaps listed | Diff against the merge base, all files | 22 files, all in the 12 named folders and the SymplecticGeometry family; 0 under `Completed/`; 0 outside the pull request's own folders | description true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `2279c5e`.

- Source locators checked against the text: 0; the diff changes no prose, so the seeded sample (Layer 6 sheaf and Čech items) falls in no changed passage.
- Library declarations opened at the pin (`f98bd9c`): 4 in `Topology/FiberBundle/Principal/Basic.lean`, `contMDiff_pullback_iff` in `Geometry/Manifold/FiberBundle/Pullback/Basic.lean` (l. 123), 3 in `Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean` (ll. 53, 81, 92), `ODE.exists_contDiffOn_localFlow` in `Analysis/ODE/LocalFlow.lean` (l. 42), `ODE.exists_contDiffAt_picard_solution` in `Analysis/ODE/SmoothParameter.lean` (l. 231).
- README file pointers resolved at the pin: 22 distinct, 17 found as written, 2 found relative to `CategoryTheory/Sites/SheafCohomology/` (`Cech/Coefficients.lean`, `Cech/Colimit.lean`), 3 moved (C01).
- Cross-roadmap citations: none in the changed passage; the changed sentence of the previous round (HamiltonianReduction) is unchanged.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/SmoothBundlesConnections/Suggested.lean` rerun: 7 warnings, each `declaration uses sorry` (lines 82, 124, 157, 219, 226, 269, 283), no error.
- Other open pull requests that touch this pull request conflict in other folders only (GaugeQuiltFieldTheory, GeometricQuantization and others), not in this folder; the description states the order (they go first, the rename is reapplied).
- Layer record: 7 layers at the merge base, 0 removed, retitled or added.

Overlap check: read ComplexKahlerGeometry, DifferentialGeometry, LieGroupoidsPoisson; nothing shared. The curvature momentum map is owned by HamiltonianReduction §R5.1, which this README names as a consumer.

Source independence: changed passages only; the change since `2279c5e` is one import line, so 0 passages compared with 0 sources; the folder's one-word change against `main` cites no source; arrangement not compared because no layer is added, removed or reordered.

Research link: The roadmap supplies principal bundles, connections, curvature, holonomy and circle-bundle classification used by Atiyah and Bott's symplectic structure on connections over a surface (as cited in HamiltonianReduction §R5, via Meinrenken and Cannas da Silva) and by prequantization; rests on the README's Downstream consumers section.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Terminology.** The prose now says "momentum map" while the Tau Ceti identifiers beside it keep `moment` (`IsMomentMap`, `momentCocycle`), as the description says. Whether the project adopts "momentum map" throughout is a naming decision.
