# Review of ArithmeticStatisticsPartI (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `b02b7ee` (0 lines), so this round read the pull request's title and description against this head and reran the automatic checks, the dependency direction and the elaboration. The description's entry for this roadmap agrees with the head clause by clause, and nothing the change does to the folder is left unstated. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `b02b7ee`) raised no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4, invariant map `(I, J) = (−3A, −27B)` on a minimal pair of EllipticCurves §8.1, with `4I³ − J² = −27(4A³ + 27B²)` and `27·H(E) = 4·H(I, J)` (the passage the description's entry describes) | `(A, B) = (−1, 1)`, a minimal pair | `4A³ + 27B² = 23`; `(I, J) = (3, −27)`; `4·27 − 729 = −621 = −27·23`; `H(E) = max(4, 27) = 27`; `H(I, J) = max(27, 729/4) = 729/4`; `27·27 = 729 = 4·(729/4)` | both identities hold | none |
| §0.4 proof route: Northcott from the Tau Ceti theorem stated without ellipticity | `H = 27` | `4·|A|³ ≤ 27` gives `|A| ≤ 1`; `27B² ≤ 27` gives `|B| ≤ 1`: 9 pairs; `4A³ + 27B² = 0` only at `(0, 0)`; elliptic members: 8 | README's set (8) ⊆ library's set ⊆ the 9-pair box | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b02b7ee`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: the predicate, existence and uniqueness of the minimal-pair model | EllipticCurves as this pull request has it; its README is unchanged since `b02b7ee` |
| same unit, and §0.1 | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: the height, bounded-height finiteness, its failure on rational models | same |

- Change since `b02b7ee`: none in the folder. In `TauCetiRoadmap/EllipticCurves/` only the generated `PROGRESS.md` and `STATUS.md` changed; the pins are unchanged.
- Record: against the merge base the folder changes 18 README lines (9 in, 9 out), all in §§0.1 and 0.4; no heading, layer or Lean declaration removed, added or retitled.
- Pull request text: the title and the full description (read from the pull request, beyond the cut of the quoted copy) against the head. The entry for this roadmap has four clauses: no layer divided; the citations of EllipticCurves Layer 8 in §§0.1 and 0.4 name §8.1 or §8.2, one layer citation kept; the *Needs:* paragraph lists §§8.1–8.2; the proof route names `WeierstrassCurve.finite_minimalPairEquations_bounded_height` in place of "requested from Layer 8". Each matches the nine changed lines. The line of the generated list ("Also changed by #5417") agrees with the open pull requests. No section, headline, declaration or supplier of this roadmap is added or removed. The title describes the pull request as a whole; the entry says that here no layer is divided.
- Library declaration opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` (set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}`, no ellipticity condition).
- Source locators: none changed and none reopened; the seeded sample falls in no changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request (#5417) changes this roadmap and merges cleanly; no dropped or revision-only id of this roadmap. The ids listed as added twice are in other folders, which have reviews of their own.
- Dependency check: `depcheck: 40 roadmaps, 144 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; no ownership statement changed).

Source independence: changed passages only; no passage changed since `b02b7ee`, so none compared this round. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

Scope: mainstream mathematics — the revision adds no section, target or source to a roadmap on main. Headlines: Bhargava–Shankar, Annals of Mathematics 181 (2015) (publisher's page); Bhargava–Klagsbrun–Lemke Oliver–Shnidman, Duke Math. J. 168 (2019) (arXiv journal reference); Ash–Brakenhoff–Zarrabi, Experimental Mathematics 16 (2007) (as the README gives it). No cited author is the pull request's author.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.
- The venue of [60] was not opened this round; the `Scope:` line gives it as the README does.

## Source issues

- none

## For the human reviewers

- none
