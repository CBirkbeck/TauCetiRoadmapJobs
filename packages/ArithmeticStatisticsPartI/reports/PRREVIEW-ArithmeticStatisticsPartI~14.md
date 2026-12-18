# Review of ArithmeticStatisticsPartI (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `d6ad8f0` (0 lines), so this round read the pull request's title and description against this head and reran the automatic checks, the dependency direction and the elaboration. The description's paragraph on this roadmap agrees with the head clause by clause, and no change the pull request makes to the folder is left unstated. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `d6ad8f0`) raised no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4, invariant map `(I, J) = (−3A, −27B)` on a minimal pair of EllipticCurves §8.1, with `4I³ − J² = −27(4A³ + 27B²)` and `27·H(E) = 4·H(I, J)` (the passage the description's paragraph describes) | `(A, B) = (1, −1)` and `(0, 2)`, both minimal pairs | `(1, −1)`: `4A³ + 27B² = 31`; `(I, J) = (−3, 27)`; `4·(−27) − 729 = −837 = −27·31`; `H(E) = max(4, 27) = 27`; `H(I, J) = max(27, 729/4) = 729/4`; `27·27 = 729`. `(0, 2)`: `(I, J) = (0, −54)`; `−2916 = −27·108`; `H(E) = 108`; `H(I, J) = 729`; `27·108 = 2916 = 4·729` | both identities hold in both instances | none |
| §0.4 proof route: Northcott from the Tau Ceti theorem stated without ellipticity | `H = 4` | `4·|A|³ ≤ 4` gives `|A| ≤ 1`; `27B² ≤ 4` gives `B = 0`: 3 pairs `(−1, 0), (0, 0), (1, 0)`; `4A³ + 27B² = 0` only at `(0, 0)`; elliptic members: 2 | README's set (2) ⊆ library's set (3), so finiteness passes to it | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: the predicate and the milestones `exists_minimalPairModel` and `minimalPairModel_unique` | EllipticCurves as this pull request has it; its folder is unchanged since `d6ad8f0` |
| same unit, and §0.1 | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: `shortEquationHeight`, bounded-height finiteness on the minimal-pair carrier, its failure on rational models | same |

- Change since `d6ad8f0`: none in the folder; none in `TauCetiRoadmap/EllipticCurves/`; the pins are unchanged. The three files changed elsewhere in the pull request are in DiamondsAndVStacksPartII and EllipticCurveModularity, which this roadmap does not cite.
- Record: against the merge base the folder changes 18 README lines (9 in, 9 out), all in §§0.1 and 0.4; no heading, layer or Lean declaration removed, added or retitled.
- Pull request text: the title and the full description (read from the pull request, beyond the cut of the quoted copy) against the head. The paragraph on this roadmap has four clauses: no layer divided; the citations of EllipticCurves Layer 8 in §§0.1 and 0.4 name §8.1 (minimal pair, existence, uniqueness) or §8.2 (height, bounded-height finiteness), one sentence of §0.4 keeping the layer citation; the *Needs:* paragraph of the height-ordered family lists §§8.1–8.2; the proof route names `WeierstrassCurve.finite_minimalPairEquations_bounded_height` in place of "requested from Layer 8". Each matches the nine changed lines, read one by one. The line of the generated list ("Also changed by #5417") agrees with the open pull requests. No section, headline, declaration or supplier of this roadmap is added or removed. The title describes the pull request as a whole; the paragraph says that here no layer is divided.
- Library declaration opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` (set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}`, no ellipticity condition).
- Source locators: none changed and none reopened; the seeded sample falls in no changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request (#5417) changes this roadmap and merges cleanly; no dropped or revision-only id of this roadmap. The ids listed as added twice are in other folders, which have reviews of their own.
- Dependency check: `depcheck: 43 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; no ownership statement changed).

Source independence: changed passages only; no passage changed since `d6ad8f0`, so none compared this round. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

Scope: mainstream mathematics — the revision adds no section, target or source to a roadmap on main. Headlines: Bhargava–Shankar, Annals of Mathematics 181 (2015) (publisher's page); Bhargava–Klagsbrun–Lemke Oliver–Shnidman, Duke Math. J. 168 (2019) (arXiv journal reference); Ash–Brakenhoff–Zarrabi, Experimental Mathematics 16 (2007) (as the README gives it). No cited author is the pull request's author.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.
- The venue of [60] was not opened this round; the `Scope:` line gives it as the README does.

## Source issues

- none

## For the human reviewers

- none
