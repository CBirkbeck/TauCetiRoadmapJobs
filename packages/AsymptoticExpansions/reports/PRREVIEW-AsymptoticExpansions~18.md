# Review of AsymptoticExpansions (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `344f8b7`, with the pull request's title and description read against the head. The one changed sentence, in the Mathlib supplier contract, now says that the layers' Laplace integrals agree with the `laplace` of Mathlib pull request #40582 up to `neg_mul` and `smul_eq_mul`; a Lean probe at the pins confirms it, and both small corrections of the previous review are repaired. Accepted with no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- none: the review of `344f8b7` had no finding (R). Its two small corrections are both repaired: the description now reads "read the diff (21 files)", which the head matches; the contract now reads "this shape up to `neg_mul` and `smul_eq_mul`".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence (Mathlib supplier contract, README lines 1593–1595): the `*` form of the layers is the pull request's integrand up to `neg_mul` and `smul_eq_mul` | `q : ℝ → ℂ`, `z : ℂ`; `cexp (-(z*t)) * q t` against `cexp ((-z)*t) • q t` on `Ioi 0` | `simp only [neg_mul, smul_eq_mul]` closes; `simp only [neg_mul]` alone leaves `… * q t = … • q t` | holds; both lemmas are needed | none |
| Same sentence, the `•` form | `q : ℝ → E`, `E` a complex normed space | `simp only [neg_mul]` closes | holds | none |
| "The layers write Laplace integrals out as … `•` …, or with `*` for `•`" | README Conventions (line 102), README 4.1 (line 442), `Suggested.lean` lines 149, 161, 167 | Conventions: `cexp (−(z * t)) • q t`; 4.1 and the three Lean statements: `cexp (−(…)) * q …` | holds | none |
| Scope-boundary clause (README lines 1508–1513): `laplace` and `LaplaceConvergent` are of Mathlib pull request #40582 | pinned Mathlib and Tau Ceti | 0 occurrences of `LaplaceConvergent` and `HasLaplace` at the pins | holds | none |
| Description, E4 row: "Mathlib's" replaced in the scope boundary; contract says "up to `neg_mul` and `smul_eq_mul`" where it said "exactly this shape" and "a rewrite by definition" | the folder's diff against the merge base `e4921d5` | 1 file, 5 insertions, 4 deletions: exactly these two passages; 0 headings, 0 Lean declarations changed | holds | none |
| Description: "18 roadmap READMEs", "three `Suggested.lean` files", "the diff (21 files)", "`origin/main` at `e4921d58`" | diff of the head against the merge base | 21 files: 18 READMEs and 3 `Suggested.lean` (ExpanderGraphs, LinearFormsInLogarithms, LocalVariationalFieldTheory); merge base `e4921d58` | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `344f8b7`.

- Change since `344f8b7`: 6 lines of `TauCetiRoadmap/AsymptoticExpansions/README.md` (3 insertions, 3 deletions), one sentence of the Mathlib supplier contract. Record: 13 layers at the merge base, 13 at the head, same titles; no heading, item, id or Lean declaration removed.
- Source locators: none in the changed sentence; no target of the seeded sample lies in or depends on it; the README flags no locator as unverified.
- Library declarations: the pinned Mathlib and Tau Ceti searched for `LaplaceConvergent` and `HasLaplace` (none); `neg_mul` and `smul_eq_mul` used in the probe at the pins.
- Cross-roadmap citations: the changed sentence cites none; the citation resolver reports none unresolved. The two Lean names it lists (`Asymptotics.IsAsymptoticScale`, `Asymptotics.HasAsymptoticExpansion`, README lines 1425–1426) are this roadmap's own pinned definitions (README line 69 on), not library claims.
- Automatic checks: all passed. Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 39 `sorry` warnings and nothing else. The file is unchanged, so no declaration was probed for padding.
- Pull request text: title and description (as far as quoted) read against the head. For this folder the E4 row, "removes no target of a README", the file counts and the merge-base hash agree with the head. The other folders the pull request changes are roadmap folders of its own; nothing is changed outside roadmap folders.
- Other open pull requests on this folder: two, both reported as merging cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none.

Overlap check: read SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder, SpecialFunctionsStruve and ArithmeticDirichletSeriesPartII (all on `main`), as in the previous review; nothing shared. The special-function roadmaps consume Watson's lemma from this roadmap; ArithmeticDirichletSeriesPartII owns `HasLaplace`, and this roadmap defines no Laplace transform. Ownership against the open pull requests was not checked beyond this: the change introduces no object.

Source independence: changed passages only; 1 passage compared with 1 source (the declarations of Mathlib pull request #40582 as the README quotes them), nothing shared beyond declaration and lemma names; largest share DLMF Chapter 2, named on 116 README lines against 16 for the other references; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the methods of DLMF Chapter 2 (Watson's lemma, Laplace's method, stationary phase, Euler–Maclaurin; Olver 1974, Wong 1989, Bleistein–Handelsman 1975 in the README's references) are what SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder and SpecialFunctionsStruve consume for large-argument expansions. Rests on the README's references and those roadmaps' text.

## Not verifiable

- The sentence "DLMF assumes for 2.3.8 only that the integral converges for large `x`" (untouched): DLMF §2.3 is not among the texts held for this roadmap, and it was not fetched since no change touches it.
- The definition of `laplace` in Mathlib pull request #40582 was taken as the README quotes it; the pull request was not fetched again this round.
- The other open pull requests' versions of this folder: their files were not available here.
- The description beyond the point where its quotation is cut, and its parts about the other roadmap folders (each has a review of its own).

## Source issues

- none

## For the human reviewers

- none
