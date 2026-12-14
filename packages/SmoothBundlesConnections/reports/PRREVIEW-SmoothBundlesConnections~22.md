# Review of SmoothBundlesConnections (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** An incremental re-review of 70 changed lines since `22651bd`: the branch merged `main` again, which brought one changed citation in the README (the *Needs:* line of B2.4 now cites DifferentialGeometry 5.5a instead of 5.5) and the generated progress and status files. The citation resolves and states what B2.4 uses, the file elaborates, and against `main` the folder still differs by the one word "momentum" in the Downstream consumers paragraph, as the title and description say. Accepted with no finding, one small correction carried from the previous review (pointers in text shared with `main` that the Tau Ceti pin does not resolve) and no format note; one naming question is left for the human reviewers.

## C01 — Three file pointers and one declaration name in the README do not resolve at the pinned Tau Ceti

A reader who follows the "From Tau Ceti" row of the supplier table (line 2345) to the files it names finds three of them absent, and one name searched for finds nothing. The declarations are all in the library; only the pointers are behind. At the pinned Tau Ceti:

- `Topology/FiberBundle/Principal.lean` is `Topology/FiberBundle/Principal/Basic.lean`;
- `Geometry/Manifold/FiberBundle/Pullback.lean` is `Geometry/Manifold/FiberBundle/Pullback/Basic.lean`;
- `Geometry/Manifold/Instances/ComplexProjectiveSpace.lean` is `Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean`;
- `ODE.exists_contDiffAt_localFlow` (B5.0, lines 1318 and 1349, and line 2345) occurs nowhere in the pinned Tau Ceti or Mathlib; `TauCeti/Analysis/ODE/LocalFlow.lean` declares `ODE.exists_contDiffOn_localFlow`.

These sentences are identical on `main`, so this pull request did not write them and a pure rename need not carry the fix: the four pointers can be updated here or in a separate revision of the roadmap. It does not block.

## Previous findings

- none: the review of `22651bd` raised no finding. Its small correction C01 is not repaired (the text is `main`'s, unchanged: line 2345 still names `Topology/FiberBundle/Principal.lean` and `ODE.exists_contDiffAt_localFlow`) and is written again above as C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| B2.4 *Needs:* line, changed to "DifferentialGeometry 5.5a, 12.4; Tau Ceti `riemannianVolume`" (line 997) | Cited sections at this head; the measure at the pin | 5.5a (DifferentialGeometry README l. 1900) states densities and their integral; 12.4 (l. 2920) the Riemannian density and measure; `riemannianVolume` at `Riemannian/VolumeDensity/Volume.lean` | citation resolves and covers the use | none |
| B2.4 prose "DifferentialGeometry 5.5's density integral" and B2 Dependencies "5.5 and 12.4" (line 1100), which the changed line leaves beside it | DifferentialGeometry's own numbering note | Its opening text (l. 38) says citations of a single section 5.5 resolve to 5.5a and 5.5b; the density integral is in 5.5a | both spellings valid | none |
| B2.4 Check: Lebesgue density on ℝⁿ and `2dx∧dy` | n = 1, 2; scaling by 2 | 5.5a's scaling `(c • μ)(v) = c·μ(v)`: `2•|dx∧dy|` on the standard basis is 2, so the measure is twice Lebesgue; unscaled gives 1 | consistent with 5.5a | none |
| Description: folder differs from `main` by a rename only; "Only comments change in the Suggested.lean files" | Diff against merge base `e8d110d` | README 1 insertion, 1 deletion ("moment" → "momentum", line 2219); `Suggested.lean`, `PROGRESS.md`, `STATUS.md` 0 lines; headings 0, declarations 0 | description true | none |
| Description: "The completed roadmaps are left alone" | Diff against the merge base, all files | 24 files, all in the pull request's named folders and the SymplecticGeometry family; 0 under `Completed/`; 0 outside those folders | description true | none |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B2.4 | DifferentialGeometry 5.5a | yes, on `main` and at this head | yes: `Density`, rough densities, the integral of densities and its agreement with the top-form integral | the change is `main`'s |
| B2.4 | DifferentialGeometry 12.4 | yes | yes: the Riemannian density, the measure `TauCeti.riemannianVolume` and its bridge to densities | unchanged |

- Source locators checked against the text: 0; the changed README line cites no source, and the seeded sample (Layer 6 sheaf and Čech items) falls in no changed passage.
- Library declarations opened at the pin: `TauCeti.riemannianVolume` (`Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean`), `ODE.exists_contDiffOn_localFlow` (`Analysis/ODE/LocalFlow.lean`), and the directory `Topology/FiberBundle/` (no `Principal.lean`).
- Cross-roadmap citations resolved: 2 (the table above), plus the numbering note of DifferentialGeometry for the two remaining "5.5" spellings.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/SmoothBundlesConnections/Suggested.lean` rerun: 7 warnings, each `declaration uses sorry` (lines 82, 124, 157, 219, 226, 269, 283), no error.
- Changes outside the pull request's own folders: none. One other open pull request changes this roadmap (a meta change marking core roadmaps); the two heads merge cleanly.
- Layer record: 7 layers at the merge base, 0 removed, retitled or added. `PROGRESS.md` and `STATUS.md` are identical to `main`'s.

Overlap check: read ComplexKahlerGeometry, DifferentialGeometry, LieGroupoidsPoisson; nothing shared. Densities and their integral are owned by DifferentialGeometry 5.5a, which B2.4 cites; the curvature momentum map by HamiltonianReduction §R5.1, which this README names as a consumer.

Source independence: changed passages only; the change since `22651bd` in the README is one *Needs:* line citing no source, so 0 passages compared with 0 sources; the folder's one-word change against `main` cites no source; arrangement not compared because no layer is added, removed or reordered.

Research link: The roadmap supplies principal bundles, connections, curvature, holonomy and circle-bundle classification used by Atiyah and Bott's symplectic structure on connections over a surface (as cited in HamiltonianReduction §R5, via Meinrenken and Cannas da Silva) and by prequantization; rests on the README's Downstream consumers section.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Terminology.** The prose now says "momentum map" while the Tau Ceti identifiers beside it keep `moment` (`IsMomentMap`, `momentCocycle`), as the description says. Whether the project adopts "momentum map" throughout is a naming decision.
