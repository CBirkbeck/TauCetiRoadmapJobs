# Review of SmoothBundlesConnections (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `cdf5b6b`, and this round read the pull request's title and description against the head. Both describe the change correctly: against `main` the folder differs by one word of prose ("curvature momentum maps" in the Downstream consumers paragraph of `TauCetiRoadmap/SmoothBundlesConnections/README.md`, line 2219), no heading, layer, citation or Lean declaration changes, and the description's statement that the completed roadmaps are left alone now holds. Accepted with no finding, no small correction and no format note; one naming question is left for the human reviewers.

## Previous findings

- none: the review of `cdf5b6b` raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Cited by the one changed sentence: HamiltonianReduction consumes B1.1's descent, B1.4's quotients, and B3–B5 for gauge spaces and curvature momentum maps | Each clause resolved in `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md` at this head | B1.1: lines 1433, 1461. B1.4: lines 849, 857, 1356. B3.1, B4.1, B4.2: §R5.1 *Needs*, line 1783. B5.2: lines 1862, 1870. Consumer's term "curvature momentum map": line 1763 | true; wording agrees | none |
| Description: "SmoothBundlesConnections" is among the renamed roadmaps; "Lean identifiers and file paths" unchanged | Folder diff against the merge base `109d9bc` | README: 1 insertion, 1 deletion (line 2219, 96 characters); `Suggested.lean`: 0 lines; headings 0 removed, 0 added | description true | none |
| Description: "The completed roadmaps are left alone" | Files under `Completed/` in the pull request's diff against its merge base | 0 files (the one-word change to `Completed/AnalyticToricGeometry/README.md` present at `cdf5b6b` is gone) | description true | none |
| Description: "Only comments change in the Suggested.lean files"; renamed headings keep their anchors | Word diff of the three changed `.lean` files; heading lines against added anchor lines | Lean: 12 × "moment" → "momentum", 1 × "fixed-moment" → "fixed-momentum", nothing else, no identifier token. Headings: 11 renamed, 11 `<a id=…>` lines added | description true | none |
| Description: the roadmaps listed | Folders in the diff against the merge base | 12 named non-family folders + SymplecticGeometry family (3 sub-roadmaps and index); 21 files; 0 files elsewhere | list complete | none |

The rows of the previous review for untouched statements stand as in the previous review, of `cdf5b6b`.

- Source locators checked against the text: 0; the diff changes no passage, so the seeded sample (Layer 6 sheaf and Čech items) falls in no changed text.
- Library declarations opened: 0; `Suggested.lean` is identical to the merge base.
- Cross-roadmap citations resolved: the 6 clauses of the changed sentence, in HamiltonianReduction at this head (first row).
- Dependency check: `depcheck: 46 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/SmoothBundlesConnections/Suggested.lean` rerun: 7 warnings, each `declaration uses sorry` (lines 82, 124, 157, 219, 226, 269, 283), no error.
- Changes outside the pull request's own roadmap folders: none (the diff against the merge base, with the listed folders and the SymplecticGeometry index excluded, is empty).
- Other open pull requests that touch this pull request conflict only in `TauCetiRoadmap/GaugeQuiltFieldTheory/README.md` and `TauCetiRoadmap/GeometricQuantization/README.md`, not in this folder; the description states the order (they go first, the rename is reapplied).
- Layer record: 7 layers at the merge base, 0 removed, retitled or added.

Overlap check: read ComplexKahlerGeometry, DifferentialGeometry, LieGroupoidsPoisson; nothing shared. The curvature momentum map is owned by HamiltonianReduction §R5.1, which this README names as a consumer.

Source independence: changed passages only; no passage changed since `cdf5b6b`, so 0 passages compared with 0 sources; the folder's one-word change against `main` cites no source; arrangement not compared because no layer is added, removed or reordered.

Research link: The roadmap supplies principal bundles, connections, curvature, holonomy and circle-bundle classification used by Atiyah and Bott's symplectic structure on connections over a surface (as cited in HamiltonianReduction §R5, via Meinrenken and Cannas da Silva) and by prequantization; rests on the README's Downstream consumers section.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Terminology.** The prose now says "momentum map" while the Tau Ceti identifiers beside it keep `moment` (`IsMomentMap`, `momentCocycle`), as the description says. Whether the project adopts "momentum map" throughout is a naming decision.
