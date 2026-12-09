# Review of GeneralizedRiemannHypothesisFromWindowBounds (pull request #4811 at a1addea)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/GeneralizedRiemannHypothesisFromWindowBounds/`
**Verdict:** accepted

**Summary.** An incremental re-review of 5 changed lines since `ac43bb3`: the header of `Suggested.lean` now imports four Mathlib modules in place of all of Mathlib, a change that came in with `main` (the file is identical to `main`'s; against `main` this pull request still changes only the three sentences of 6.22 and 6.23). The file elaborates with the new header, no statement changed, and the previous small correction is repaired: the description now states the conflict with #3027 in this README. Accepted: no finding, no small correction, no format note. The scope and licence questions about the text on `main` remain for the human reviewers.

## Previous findings

- The previous review (at `ac43bb3`) raised no finding. Its small correction C01 is repaired: the description now says "In GeneralizedRiemannHypothesisFromWindowBounds the change conflicts with #3027 as well: #3027 moves 6.22 and 6.23 to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3", with the three replacements to repeat. Checked against #3027's head (that README, lines 1410, 1437, 1503) and ExplicitPrimeCounting (10 mentions of the gap on `main`, none at this head).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `psiAP_isBigO` (6.5; elaborates through the newly imported `VonMangoldt` and `PrimesInAP` modules) | `(q, a) = (1, 0), (3, 1), (3, 2), (4, 3)` at `x = 100`, `10⁴` | `ψ − x/φ(q)`: `−5.955, 13.397`; `−4.554, 34.790`; `−5.796, −30.182`; `−5.001, −12.052`; bound `√x log² x = 212.08, 8483.04` | consistent; `q = 0` excluded by `NeZero`, `ZMod 1` has the unit `0`, `φ(1) = 1` | none |
| Module docstring, `riemannZeta 1 = (γ − log 4π)/2` (needs the newly imported `EulerMascheroni` chain) | `s = 1` | `(0.57722 − 2.53102)/2 = −0.97690 ≠ 0`; Mathlib `riemannZeta_one`, `Mathlib/NumberTheory/Harmonic/ZetaAsymp.lean` | agrees | none |
| 6.22–6.23 (changed against `main`, unchanged since `ac43bb3`) | ExplicitPrimeCounting §§6.1, 6.3, 6.5 at this head; ExplicitZetaBounds §5.3 | §5.3 exists ("The explicit zero count for primitive Dirichlet L-functions"); §§6.1–6.5 cite it at 7 places; no `gap:dirichlet-zero-count-error` left | citations resolve | none |

The rows for the untouched statements stand as in the previous review, of `ac43bb3`.

- Changed text: the six import lines of `Suggested.lean` (four new Mathlib modules, two Tau Ceti modules as before); `git diff origin/main HEAD` on that file is empty, so the 5 lines are `main`'s. The README is unchanged since `ac43bb3`.
- Elaboration: `Suggested.lean` gives 11 `sorry` warnings and nothing else (lines 105, 165, 183, 193, 200, 210, 219, 230, 241, 256, 273: the same eleven theorems, shifted by the three added lines); no `set_option`; no declaration added, removed or restated.
- Automatic checks: all passed on the folder. Dependency check output: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record check: 7 layers at the merge base and at this head; no heading or item removed, renumbered or retitled.
- Seeded sample: none of the fifteen targets (3.1, 5.4, 5.5, 6.2, 6.3, 6.5, 6.8, 6.10, 6.13, 6.15, 6.17, 6.19, 6.21, 6.26, 6.31) lies in a changed passage; 6.5 is the statement of the table's first row. The README flags no locator as unverified.
- Files changed outside the folder: every one lies in a roadmap folder the pull request owns; the family's index files are unchanged against `main`; nothing outside `TauCetiRoadmap/` is changed against `main`.
- Pull request's text: "No other Lean changes" holds for this folder (its `Suggested.lean` equals `main`'s); "Four further roadmaps described some of these gaps as open; those sentences now say what the consumer takes from which section" describes this folder's change; "Every cited roadmap is on `main`" holds here. The description was read as it stands on the pull request, whose head has moved past `a1addea`.
- Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (#3027), ExplicitPrimeCounting (`main` and this head), RiemannHypothesisStatementsAndConsequences; the shared object is the explicit zero count for primitive Dirichlet L-functions, owned by ExplicitZetaBounds §5.3 and cited here; 6.22 and 6.23 are the statements #3027 moves to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3, and the description now says so. No open pull request drops an id this README cites.

Source independence: changed passages only; 1 passage compared (the import header, which cites no source), nothing shared; largest share FormalProof, about 42 of 66 locators (earlier reviews); no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are the Riemann hypothesis and GRH for Dirichlet L-functions, announced as proved by Alpöge (2026) (README Summary; Announcement). Layer 6, with the changed 6.22–6.23, removes GRH hypotheses from explicit theorems of Ramaré–Rumely (1996), Bennett–Martin–O'Bryant–Rechnitzer (2018) and Lamzouri–Li–Soundararajan (2015) (README; ExplicitPrimeCounting §§6.1–6.5).

## Not verifiable

- FormalProof, Announcement and the other sources of the untouched text: not read this round; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the headline is the Riemann hypothesis; it rests on ThetaChainsAndFrobeniusPrimeSums §10.11 and an unrefereed announcement (source Announcement). No refereed source states it.
- Licence (unchanged): the README cites about 42 file and declaration locators of an external Lean formalisation (FormalProof) whose repository states no licence.
- Merge order: this pull request and #3027 conflict in this README; #3027's head moves Layer 6, with the three changed sentences, to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions. The description now states it.
