# Review of ArithmeticStatisticsPartI (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `ff00df2`, so this round read the pull request's title and description against the head. They agree with it: the sentence on this roadmap, the counts of changed files and the counts of the fingerprint record were each recomputed and match. The dependency check, the section check and the elaboration pass. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `ff00df2`) raised no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 (the pull request's changed passage; the diff since `ff00df2` changes no statement): invariant map `(I, J) = (−3A, −27B)`, `4I³ − J² = −27(4A³ + 27B²)`, `Δ(I, J) = Δ_E/16`, `27·H(E) = 4·H(I, J)` | minimal pair `(A, B) = (0, 1)` (the `A = 0` edge) | `4A³ + 27B² = 27`; `(I, J) = (0, −27)`, in `3ℤ × 27ℤ`; `4·0 − 729 = −729 = −27·27`; `Δ(I, J) = −27`, `Δ_E = −432 = 16·(−27)`; `H(E) = 27`, `H(I, J) = 729/4`, `27·27 = 729 = 4·(729/4)` | all identities hold | none |
| Description: "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file list of the pull request against `main` | 91 `README.md`, 15 `Suggested.lean`, one other file, `goals/fingerprint-changes/section-remaining-layers.toml` | agrees | none |
| Description: "2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened … the other eleven are marked" | the record file, parsed | 85 roadmap entries, all editorial, their section counts sum to 2421; 48 section entries, all strengthened; 2421 + 48 = 2469; 86 roadmaps named; 11 bold marks in the description | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: `IsMinimalPairNF` (short normal form, no prime `ℓ` with `ℓ⁴ ∣ a₄` and `ℓ⁶ ∣ a₆`), `exists_minimalPairModel`, `minimalPairModel_unique` | EllipticCurves as this pull request has it; that folder is unchanged since `ff00df2` |
| same unit, and §0.1 | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: `shortEquationHeight`, the bounded-height finiteness on the minimal-pair carrier with the ellipticity clause, and its failure on rational short models | same |

- Change since `ff00df2`: none in the folder (README, `Suggested.lean` and `metadata.toml` identical); the pins unchanged. Outside the folder the pull request changed other roadmap folders, each with a review of its own, and its fingerprint record.
- Record: against the merge base the folder changes 18 README lines (9 in, 9 out), all in §§0.1 and 0.4; no heading, layer or Lean declaration removed, added or retitled.
- Pull request text, read in full against the head. "ArithmeticStatisticsPartI §0.4 … name what the pin has" matches the proof route of §0.4, which names `WeierstrassCurve.finite_minimalPairEquations_bounded_height`; the general sentence that citations of a single section's object name that section covers the §8.1 and §8.2 citations of §§0.1 and 0.4. The title describes the pull request as a whole; for this folder it adds no section and removes none, and the description claims neither.
- Library declaration opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` (the set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}`, no ellipticity condition, as the README says; the set with the ellipticity clause is a subset, so the finiteness §0.4 uses follows).
- Source locators: none changed and none reopened; the seeded sample falls in no changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request touches the family and merges cleanly with this one; no dropped or revision-only id; the ids listed as added twice are in other folders, and the description states the renumbering rule for them.
- Dependency check: `depcheck: 179 roadmaps, 1080 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; no ownership statement changed).

Source independence: changed passages only; the folder did not change since `ff00df2`, so no passage was compared this round. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

Scope: mainstream mathematics — the revision adds no section, target or source to a roadmap on main. Headlines: Bhargava–Shankar, Annals of Mathematics 181 (2015) (publisher's page); Bhargava–Klagsbrun–Lemke Oliver–Shnidman, Duke Math. J. 168 (2019) (arXiv journal reference); Ash–Brakenhoff–Zarrabi, Experimental Mathematics 16 (2007) (as the README gives it). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this roadmap's sections were not checked; only the record's totals were compared with the description.
- The description's statements about other roadmap folders were not checked here; each folder has a review of its own.
- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.
- The venue of [60] was not opened this round; the `Scope:` line gives it as the README does.

## Source issues

- none

## For the human reviewers

- none
