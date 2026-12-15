# Review of ArithmeticStatisticsPartI (pull request #4629 at b02b7ee)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `58e8cbd` (0 lines), so this round checked the pull request's title and description against this head, the automatic checks, the dependency direction and the elaboration. The one small correction of the previous review is repaired: the description now has an entry for this roadmap that states the repointed EllipticCurves citations of §§0.1 and 0.4, the new *Needs:* item and the rewritten proof-route sentence, and each of its clauses agrees with the head. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `58e8cbd`) raised no finding (no R-numbered remark). Its small correction C01 — repaired: the description now reads "ArithmeticStatisticsPartI: no layer is divided, and one passage is also rewritten", and names the Tau Ceti theorem that replaces "requested from Layer 8" in §0.4's proof route.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 proof route (line 725), which the description's new entry cites: finiteness of minimal-pair elliptic equations of height ≤ X follows from the Tau Ceti theorem stated without ellipticity | `X = 32` | `4·|A|³ ≤ 32` gives `|A| ≤ 2`; `27B² ≤ 32` gives `|B| ≤ 1`: a box of 15 pairs. `4A³ + 27B²` on it: `(−2, ±1) ↦ −5`, `(−1, ±1) ↦ 23`, zero only at `(0, 0)` | README's set ⊆ library's set ⊆ the 15-pair box; dropping ellipticity only enlarges the set | none |
| Description: citations in §§0.1 and 0.4 name §8.1 (minimal pair, existence, uniqueness) and §8.2 (height, finiteness), one layer citation kept | all 9 changed lines against the merge base | §8.1 cited on lines 699, 701, 703, 721, 723, 725, 807; §8.2 on 101, 699, 701, 725; "EllipticCurves Layer 8's predicate, height and finiteness" kept on 701; *Needs:* (727) lists §§8.1–8.2 | description agrees with the head | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `58e8cbd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: the predicate, `exists_minimalPairModel`, `minimalPairModel_unique` | EllipticCurves as this pull request has it; unchanged since `58e8cbd` |
| same unit, and §0.1 (line 101) | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: the height, the bounded-height finiteness, its failure on rational models | same |

- Change since `58e8cbd`: none in the folder; outside it, AdmissiblePairsAndPadicHodgeStructures, PadicHodgeTheory and ReductiveGroups changed, none of which this README cites in a changed passage; EllipticCurves is unchanged since `58e8cbd`.
- Record: against the merge base the folder changes 18 README lines (9 in, 9 out), all in §§0.1 and 0.4; no heading, layer or Lean declaration removed, added or retitled.
- Pull request text: title and full description read against the head. The entry for this roadmap has four clauses (no layer divided; §8.1/§8.2 repointing with one layer citation kept; the *Needs:* item §§8.1–8.2; the proof route naming `WeierstrassCurve.finite_minimalPairEquations_bounded_height`); each matches the diff. No section, headline, declaration or supplier is added or removed, so nothing is left unstated.
- Library declaration opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` (the set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}`, no ellipticity condition).
- Source locators: none changed and none reopened; the seeded sample falls in no changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request (#5417) changes this roadmap and merges cleanly; no dropped or revision-only id.
- Dependency check: `depcheck: 30 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; no ownership statement changed).

Source independence: changed passages only; no passage changed since `58e8cbd`, so none compared this round. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

## Not verifiable

- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.

## Source issues

- none

## For the human reviewers

- none
