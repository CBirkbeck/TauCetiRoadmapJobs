# Review of DeligneWeightsAndPurity (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `6f70bdc`. The one changed sentence, the slope-data bullet of §5.13, now cites NewtonPolygons §0.1 for the polygon order and the canonical interpolation, which is where NewtonPolygons on main states both; it agrees with the section's *Needs:* line and its supplier-contract heading. The previous review had no finding and its one small correction is repaired; the dependency check is clean and `Suggested.lean` elaborates. Accepted with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review (of `6f70bdc`) had no finding (no R item).
- C01 — repaired: "Prove equality of these heights and compatibility with NewtonPolygons §0.1's polygon order and canonical interpolation." (`TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, line 1335). No "§0.7" of NewtonPolygons remains in the README.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §5.13 bullet: heights compatible with NewtonPolygons §0.1's order and interpolation | `diag(1,q)`; rank 0; `diag(1,q²)` over `𝔽_(q²)` | slopes `(0,1)`, heights `(0,0,1)`, `∞` for `k>2`; rank 0 gives height 0 on `{0}`, not all-`∞`; `v(q²)/v(q²)=1`, slopes `0,1` | pass |
| §5.13 bullet against NewtonPolygons §0.1 | carrier, order, interpolation | §0.1 heading present on main; it states convex heights, the pointwise order of polygons and `TauCeti.linearInterpolate`; the table row for former §0.7 ends "the order on the subtype of polygons is §0.1" | pass |
| §5.13 bullet against its own *Needs:* and contract | lines 1335, 1360, 3512 | all three name NewtonPolygons §0.1 and §0.6; remaining "0.7" tokens are this roadmap's own §0.7 or SchemeAndStackFoundations §0.7 | pass |

The rows of the previous review for untouched statements stand as in the previous review, of `6f70bdc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.13 | NewtonPolygons §0.1 | yes, on main (`### 0.1 Convex height functions and existence`) | yes: polygon carrier, its order, canonical interpolation | — |
| 5.13 | NewtonPolygons §0.6 | yes, on main (`### 0.6 Slope presentations and reconstruction`) | yes: finite slope data, heights, start and initial height | unchanged since the previous review |

- Source locators checked against the text: 0 new; the changed line is a cross-roadmap citation and carries none. None of the 15 seeded sample targets lies in §5.13, so none was rechecked.
- Library declarations opened: 0 new; `TauCeti.linearInterpolate` is named in NewtonPolygons §0.1 as read on main.
- Cross-roadmap citations resolved: 2 (the table above); NewtonPolygons is on main and not changed by this pull request.
- Record: the head has all 11 layers of the README at the merge base with their titles; no item, id or Lean declaration is removed; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 37 roadmaps, 151 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DeligneWeightsAndPurity/Suggested.lean` gives 5 `sorry` warnings (lines 83, 97, 112, 155, 180) and no error; the file is unchanged, so the `#check` comparison and the one-tactic probe were not repeated.
- Pull request text: "20 roadmaps" matches the 20 folders changed; "the corrected Newton-polygon citation" is this folder's change; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder. The repository's goals generator at this head reports "Goals in sync: GRH (4206 items), LMFDB (1181 items)".
- Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves, WeightsInEtaleCohomology; nothing shared. The polygon carrier is owned by NewtonPolygons and cited. The other open pull request that changes this roadmap (the one marking core roadmaps) merges cleanly with this head.
- Source independence: changed passages only; 1 passage compared with 1 source (WII §1.10), none shared (the changed line is a citation); arrangement not compared (no layer added, removed or reordered); largest share WII as on main.
- Research link: the roadmap states Deligne's Weil I and Weil II (1974, 1980) with Laumon's Fourier-transform route, and §5.13 is the Newton polygon of Frobenius stalks of Weil II (1.10.6); rests on the README's references and the WII text read in the previous review.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders reported three files under `goals/` (the two item lists and the diagnostics list); they are generated lists, the pull request does not change the generator, and the repository's generator run in its comparing mode at this head reports them in sync, so they follow from the README repairs and are no hand edit.

## Source issues

- none

## For the human reviewers

- none
