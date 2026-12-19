# Review of MinimalSurfaces (pull request #7019 at 3506a9d)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of a head at which this folder is unchanged since `9d49247` (0 lines), together with a check of the pull request's title and description as they now stand. The row for this roadmap describes the change exactly, and the title's count of fifteen roadmaps matches the diff. There are no findings; one small correction concerns the reason the description gives for leaving out the Hausdorff binder of 4.2 and 5.1, and two format notes are carried over, none blocking. One fact is left for the human reviewers.

## C01 — The description's reason for leaving out the Hausdorff hypothesis of 4.2 and 5.1 no longer separates it from what the pull request does

Under "Left out, on purpose" the description says: "Items that would change a Lean statement or need a build: the Hausdorff hypothesis in MinimalSurfaces 4.2 and 5.1, …". The same description now reports that the pull request restates three statements of `TauCetiRoadmap/PolynomialsOverFiniteFields/Suggested.lean` and adds three declarations to `TauCetiRoadmap/PCurvature/Suggested.lean`, which CI builds. A reader therefore cannot tell why this one binder stays out. The fact itself holds: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/Suggested.lean` is unchanged against `main` and contains no `T2Space`.

A wording that would be right: "Items of the earlier reviews that would change a Lean statement and were not taken up here: the Hausdorff hypothesis in MinimalSurfaces 4.2 and 5.1 (both statements hold without it), …".

## N01 — The first two Checks of 6.3c use the equatorial sphere of 6.5, but the *Needs* line of 6.3c does not list 6.5

The values `−8π` and `−16π` need `II = 0` and area `4π` for `S²_eq`, which come from 6.5; 6.3a and 6.3d list 6.5 for the same use. Writing "6.4, 6.5 and the opening of MS7 (Checks only)" (line 1574) would make the line match the description's sentence that the *Needs* lines of 6.3a–6.3d list the sections their Checks use. The edge lies inside Layer 6.

## N02 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume the source surface is Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` and no `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements stay true without it. Adding the binder would bring them into line with the README; the description lists this as left out on purpose (see C01).

## Previous findings

- The previous report raised no finding (no R item) and no small correction.
- Its N01 (6.5 missing from the *Needs* line of 6.3c) — not repaired: the line still ends "6.4 and the opening of MS7 (Checks only)." Carried as N01.
- Its N02 (no Hausdorff binder in 4.2 and 5.1) — not repaired, in untouched text. Carried as N02.

## Verified sound

The folder did not change since `9d49247`, so no statement changed; the rows are for the statements the description's row and N01 rest on.

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 6.3c, first Check (N01) | `S²_eq ⊂ S³`, `V = e₄`, trivial ρ | `q(e₄,e₄) = −2 dμ`, `Q_ρ = −8π` | `Ric(e₄,e₄) = 1 + 1 = 2`, `II = 0`; `−2 · Area = −2 · 4π = −8π`; area and `II` are 6.5's | holds; uses 6.5 |
| 6.3c, second Check (N01) | degree-two branched cover of `S²_eq` | `Q(e₄,e₄) = −16π` | `Area(u) = 2 · 4π = 8π`; `−2 · 8π = −16π` | holds; uses 6.5 |
| Description: "a Check of 6.3b uses 2.1" | `f = x² − y²` in the equation of 2.1 | not minimal | `(1+4y²)·2 + (1+4x²)·(−2) = 8(y² − x²) ≠ 0` | holds |
| Description: *Needs* lines of 6.3a–6.3d carry the markers | the four lines at this head | "(Checks only)" on 6.3a, 6.3b, 6.3c, 6.3d; "(for the comparison only)" on 6.3d | lines 1426, 1507–1508, 1574–1575, 1621–1622 of the README read so | agrees |

The rows for untouched statements stand as in the previous review, of `9d49247`.

No section changed since `9d49247`, so there is no new supplier citation to tabulate; the six citations of the Dependencies paragraph of Layer 6 stand as resolved in the previous review.

- Source locators checked against the text: 0; no passage changed, and the seeded sample falls in no changed passage.
- Library declarations opened at the pin: 0; the change names none. `Suggested.lean` searched for `T2Space`: no occurrence.
- Cross-roadmap citations resolved this round: 0 new.
- Automatic checks: all pass (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against cb366628780b`.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else.
- Record: 11 layers at the merge base and at this head; no heading removed, added or retitled; no Lean declaration changed. Against `main` the folder changes 16 lines of the README (11 insertions, 5 deletions), all on the four *Needs* lines of 6.3a–6.3d and in the Dependencies paragraph of Layer 6.
- Pull request text: the title counts fifteen roadmaps, the table has fifteen rows, and the diff against `main` changes fifteen READMEs and three `Suggested.lean` files (GraphDirectedSystemsAndSchiefsTheorem, PCurvature, PolynomialsOverFiniteFields), as the description says. The MinimalSurfaces row matches the head sentence by sentence (2.1, the opening of MS7, 7.8, the Examples of MS8; both markers; "Independent of Layers 2–5" now qualified). Nothing outside the pull request's fifteen folders changes. One sentence is raised as C01.
- Overlaps: the open pull request that adds MinimalConesAndBernsteinProblem changes this README at two places (near lines 120 and 2729), neither touched here; a trial merge of the two heads succeeds, and the description's shared-folders paragraph names it. No cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main), Surfaces (main), PositiveMass (main and this pull request's head); nothing shared.

Source independence: changed passages only. 0 passages compared, since no passage of the folder changed since `9d49247`; none shared. Largest share: [Chodosh], 60 of 175 bracketed citations (count of an earlier review; the README's citations are unchanged). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach Choi–Schoen's compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983); 6.3a is White's bumpy-metrics notion (2017); 6.3b–6.3d set up the branched area index of Ejiri–Micallef (2008), which Poincare3D §9.5 uses for branched minimal spheres. Rests on the README, its References, and EM as read.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- [Chodosh], the source with the largest share of the locators (60 of 175), is a set of lecture notes on its author's page, not a refereed text; 6.3b cites it beside the refereed [EM].
