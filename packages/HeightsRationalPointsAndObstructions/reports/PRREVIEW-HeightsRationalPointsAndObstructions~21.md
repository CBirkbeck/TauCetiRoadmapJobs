# Review of HeightsRationalPointsAndObstructions (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 52 lines changed since `9b33c79`. The change touches only the two generated files `PROGRESS.md` and `STATUS.md`, which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so no statement, locator or supplier citation of the roadmap changed. No finding. One format note is carried, not blocking; nothing is left for a human to decide.

## N01 — The code-font names of the sections this pull request adds are proposed names that `Suggested.lean` does not declare

Examples: `projectiveCycleHeight_eq_chowSphericalHeight` (5.9b.1), `fekete_superadditive_error` (5.17d.1), `symmetricPower_maxSlope_bounds` (5.17f.2). A reader cannot tell a proposal from a declaration; a proposed name would be written in prose, or declared.

## Previous findings

- N01 — not repaired: the proposed names of 5.9b.1–5.17f.2 remain in code font without a declaration (N01 above).

The previous review had no finding and no small correction.

## Supplier citations of the changed sections

No section of the README is changed, so no changed section cites another roadmap; the ten citations of the previous review's table stand as read there, of `9b33c79`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.14 linear coordinate changes (the statement the changed status text reports on) | `T(x,y) = (x, x+y)` on ℙ¹; `[1:1]` over ℚ and over ℚ(i); `T⁻¹`; `A = 0` | Over ℚ: `h[1:1] = 0`, `h[1:2] = log 2`, bound `log 2`. Over ℚ(i), relative: `2 log 2 = [K:ℚ] log 2`, attained. `T⁻¹(x,y) = (x, y−x)`: same bound. `A = 0`: no image point | holds; both Checks of 0.14 agree with the statement, and injectivity is needed |

No statement is changed by the diff; the rows for the untouched statements stand as in the previous review, of `9b33c79`.

- Origin of the change: the folder differs from the head read before only in `PROGRESS.md` (7 lines added) and `STATUS.md` (22 added, 23 removed), both generated; against `main` the folder still differs only in `README.md`, by the same 249 added and 7 removed lines the earlier reviews read. `Suggested.lean` is unchanged.
- Record: no heading, layer, item or Lean declaration is removed or retitled; the 13 added sections (5.9b.1–5.9b.2, 5.17a.1, 5.17c.1–5.17c.7, 5.17d.1, 5.17f.1–5.17f.2) are all present at this head.
- Cross-roadmap citations resolved at this head: the two consumers the description names, SingularHermitianMetricsAndL2Methods and SlopesOfHermitianVectorBundles, cite §§5.17c.1–5.17c.6, 5.17d.1, 5.17f.1–5.17f.2 and the parents 5.9b, 5.17a, 5.17c–5.17f; each id exists here.
- Library at the pin: the coordinate-change declarations the status text links (`Matrix.logHeight_mulVec_le`, `HeightClass.pullback_map_mk_logHeight`) are not in the pinned Tau Ceti (searched its `TauCeti` tree); the status file reports a later commit of the library, and the README claims nothing about them.
- Seeded sample: none of the fifteen targets lies in a changed passage (the README is unchanged); no locator of a source is added or changed, and the README flags none as unverified.
- Dependency check: `depcheck: 29 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `declaration uses sorry` warnings and no error. Automatic checks: the worker's run passed every check.
- Pull request text: the sentences about this roadmap (general theory of slopes, heights, Bergman kernels and the change of metric goes to it; it newly supplies SingularHermitianMetricsAndL2Methods and SlopesOfHermitianVectorBundles) agree with the head; the change since `9b33c79` is `main`'s and needs no sentence. The pull request changes nothing outside the roadmap folders named as its own and the family's index. One other open pull request changes this roadmap (the marking of the core roadmaps) and merges cleanly with this head.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and ArakelovGeometryAndAbelianHeightsPartII; nothing shared. The change moves no ownership.

Source independence: changed passages only: 2 generated passages compared (the progress and status text), with 0 sources, since neither cites a source nor is the roadmap's own prose; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: §§5.9b.1–5.17f.2 state the slope-method and Bergman-kernel theorems of Zhang 1995, Bost 2001, Gaudron 2008, Chen 2010, Gaudron–Rémond 2013, Berman 2004 and Hsiao–Marinescu 2014, which the README's finiteness route (Zhang's successive minima, Bogomolov, Vojta–Rémond) uses. Rests on the README's sections and the sources read.

## Not verifiable

- Conrad §9 p. 30, the source of 0.14: not opened in this review; the change does not touch its locator.

## Source issues

- none

## For the human reviewers

- none
