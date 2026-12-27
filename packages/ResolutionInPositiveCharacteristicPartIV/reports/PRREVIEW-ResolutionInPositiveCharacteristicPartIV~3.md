# Review of ResolutionInPositiveCharacteristicPartIV (pull request #9179 at 28f9b8d)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the review of `34cbf87`, and this round found no finding in the two list lines the pull request has since added to `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` or in the title and description read against this head. There is one small correction, to a sentence of the description's validation paragraph, and no format note; neither blocks. The licence question about declarations adapted from OAI26lib remains for the human reviewers.

## C01 — The description's validation paragraph says no path outside the folder changes, and one does

A reader who takes the validation paragraph alone concludes that the pull request touches only the roadmap folder. The sentence says that the diff of the paths outside the roadmap folder has “0 path(s)”. At this head the diff against the base has one path outside the folder: `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, 43 added lines (§1.5, its three-line entry under Downstream consumers and its row in the table of pinned declarations), as the description's own supplier-addition paragraph says two paragraphs earlier.

The text that would be right: “the diff has 1 path outside the roadmap folder, the supplier addition `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, and none beyond it”.

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its one small correction is accounted for here.

- C01 — not repaired: deferred (D01)

## Verified sound

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| PadicFunctionalAnalysis §1.5(b), as cited by 8.2(v) and by the new consumer entry | `x=((1,1),(1,1+p))`, `y=((1,1),(0,p))` in `ℚ_p²`, max norm; `a=(1,−1)`; `a=(1,p⁻²)` | `‖x_1−x_2‖=1/p<1=‖x_1‖`, so `x` fails `C=1`; for `y`, `max(‖a_1‖,‖a_1+a_2p‖)`: at `(1,p⁻²)` it is `p=‖a_2‖‖y_2‖` | `y` is a `1`-orthogonal shear, `x` is not | none |
| 8.2(v) normalisation after the shear | sheared vector of norm `1/p`, scalar `c` with `‖c‖=p` | `‖c·y_2‖=1`; `‖a_1y_1+a_2cy_2‖=max(‖a_1‖,‖a_2‖)` | orthogonal becomes orthonormal; needs `C=1`, which (b) gives over spherically complete `D` | none |

The rows for all other statements stand as in the previous review, of `34cbf87`: no statement of the folder changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 | PadicFunctionalAnalysis §1.5 | yes (this head) | yes | clause (b), `C=1` over a spherically complete field; the new consumer entry names exactly this use |

- Change since `34cbf87`: 0 lines in the folder; 5 lines in `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, a consumer entry at the end of its Downstream consumers and a `§1.5` row in the table of pinned declarations under Exact supplier contracts. Both stand inside that README's own lists, change no old line, and carry no statement, proof, instruction or gap.
- The consumer entry is true: 8.2's route (v), its *Needs:* line and its status cite PadicFunctionalAnalysis §1.5, clause (b) with `C=1`.
- The table row is true at the pin, 5 declarations opened: `TauCeti.IsTOrthogonalFamily` and `TauCeti.IsTOrthogonalFamily.finCons` (TauCeti/Analysis/Normed/Module/Bases/TOrthogonal.lean), `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` (…/Bases/Orthogonal.lean), `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (…/Bases/CountableType.lean), `TauCeti.SphericallyCompleteSpace` (TauCeti/Topology/MetricSpace/SphericallyComplete.lean); they are the five the §1.5 *Needs:* line names.
- The title and description against this head: the summary block's headlines, end goals and chain agree with the README's Summary; the supplier-addition paragraph agrees with the diff (§1.5 after §1.4 on main, one consumer entry, one table row, nothing else in that folder; the five places of this README that cite §1.5 are as listed); the Lean imports only Mathlib and Tau Ceti modules; `metadata.toml` has `core = true`. One sentence is contradicted (C01).
- Automatic checks: all passed at this head (the targeted build, the dependency check, the section check and the supplier-gap check among them); none set aside. Run again here: `depcheck: 168 roadmaps, 951 edges, 0 problem(s)`; `sections: 0 finding(s)`, with MetricUltraproductsOfNormedRings and ResolutionInPositiveCharacteristicPartV read at the heads of the open pull requests that add them. The diff outside the two folders of this pull request is empty.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds with eight `sorry` warnings and nothing else; the file is byte-identical to the one the previous review probed.
- Filed text: 0 sections compared (no passage of the folder changed since `34cbf87`, where 17 were compared); departures: none.
- Overlap check: read ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartVI and MetricUltraproductsOfNormedRings as in the previous review; nothing shared beyond what that review records (MetricUltraproductsOfNormedRings §6.5 owns the distortion of a p-basis; 3.1 and 3.5 extend it here). The one overlap fact, three open pull requests adding a §1.5 to PadicFunctionalAnalysis, is D01.

Source independence: changed passages only — 2 added list lines compared with OAI26lib and the supplier's README; they hold declaration names and a section reference, no source wording. Largest share OAI26lib, all 36 locator groups, as in the previous review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README connects these normed-field and unipotent results to the OpenAI collection's log-resolution route (OpenAI, 2026), then to the conditional function-field BSD statement of DivisorClassesOnSurfacesOverFiniteFields. Section 7.2 identifies the residue-rank condition with inseparable defect. This connection rests on the README, the downstream roadmap and the source declarations read, not on a refereed publication of the new engine.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the unrefereed OpenAI/math source and the published-mathematics, personal-mathematics and importance tests. The field is mathematics: normed fields, unipotent algebra and resolution. Source owner OpenAI does not match CBirkbeck. The lowest rung uses pinned unitriangular groups, bounded series and p-bases.

## Not verifiable

- OAI26lib was not read again this round: no statement or locator of the folder changed. As before, its proofs of the two named statements were read as text and not kernel-checked.
- The description's count of earlier rounds (“3 independent review rounds and 2 red-team rounds”) is a statement about the board's process, not about the change; it was not checked.

## Source issues

- none

## For the human reviewers

- Licence: assess the adaptation of OAI26lib declarations in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`: retract characters, frame actions, diagonal and defect data, and the strict-bound theorem follow openai/math's UT/Character, AR/FrameAction, NA/Saturation/Diagonal, AR/DefectField and AR/StrictDisplacement files.
