# Review of ArithmeticStatisticsPartI (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since the review of `7bbc75a`: `metadata.toml` gains `core = true`, which is the line `main` has (the branch merged `main`), and is right for a number-theory roadmap. The README and `Suggested.lean` are unchanged, the automatic checks, the dependency and section checks and the elaboration pass, and the title and description still agree with the head. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `7bbc75a`) raised no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 (the pull request's changed passage; the diff since `7bbc75a` changes no statement): invariant map `(I, J) = (−3A, −27B)`, `4I³ − J² = −27(4A³ + 27B²)`, `27·H(E) = 4·H(I, J)` | minimal pair `(A, B) = (−1, 1)` | `4A³ + 27B² = 23`; `(I, J) = (3, −27)`; `4·27 − 729 = −621 = −27·23`; `H(E) = max(4, 27) = 27`; `H(I, J) = max(27, 729/4) = 729/4`; `27·27 = 729 = 4·(729/4)` | both identities hold | none |
| `metadata.toml`: `core = true` | topic `math.NT`; the folder's file on `main` | head: `topic = "math.NT"`, `core = true`; `main`: the same two lines; the roadmap builds counting families in number theory, a core area | key present and right; folder's `metadata.toml` equals `main`'s | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: `IsMinimalPairNF`, `exists_minimalPairModel`, `minimalPairModel_unique` named in it | EllipticCurves as this pull request has it; since `7bbc75a` that folder changed only by `core = true` in its `metadata.toml` |
| same unit, and §0.1 | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: `shortEquationHeight`, bounded-height finiteness on the minimal-pair carrier with the ellipticity clause, its failure on rational short models | same |

- Change since `7bbc75a`: one line, `core = true` in `TauCetiRoadmap/ArithmeticStatisticsPartI/metadata.toml`; README and `Suggested.lean` identical; the pins (`lake-manifest.json`, `lean-toolchain`) unchanged.
- Record: against the merge base the folder changes 18 README lines (9 in, 9 out), all in §§0.1 and 0.4; no heading, layer or Lean declaration removed, added or retitled; `metadata.toml` does not differ from `main`.
- Pull request text: title and description read from the pull request against the head. The sentence on this roadmap (§0.4 names what the pin has) matches the proof route, which names `WeierstrassCurve.finite_minimalPairEquations_bounded_height`; the general sentence that citations of a single section's object name that section covers the §8.1 and §8.2 citations. The `core` key is `main`'s, not a change of the pull request, so the description owes it nothing.
- Library declaration opened at the pin: Tau Ceti `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, `WeierstrassCurve.finite_minimalPairEquations_bounded_height` (set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}`, no ellipticity condition, as the README says).
- Source locators: none changed and none reopened; the seeded sample falls in no changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Outside the folder the pull request changes only the other roadmap folders that have reviews of their own and its fingerprint-change record. Overlaps: no other open pull request changes this roadmap; no dropped or revision-only id; the ids listed as added twice are in other folders.
- Dependency check: `depcheck: 109 roadmaps, 511 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; no ownership statement changed).

Source independence: changed passages only; the one changed line is a metadata key, so no passage was compared this round. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

Research link: §0.4 builds the family of elliptic curves over `ℚ` ordered by height with invariants `(−3A, −27B)` and the height `H′`; Bhargava–Shankar (2015) use these to show that the average size of the 2-Selmer group is 3. Rests on the README's summary and [1] §3.

Scope: mainstream mathematics — the revision adds no section, target or source to a roadmap on main. Headlines: Bhargava–Shankar, Annals of Mathematics 181 (2015) (publisher's page); Bhargava–Klagsbrun–Lemke Oliver–Shnidman, Duke Math. J. 168 (2019) (arXiv journal reference); Ash–Brakenhoff–Zarrabi, Experimental Mathematics 16 (2007) (as the README gives it). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this roadmap's sections were not checked.
- The published Annals pagination of [1] was not compared; the README cites arXiv v3 and its printed pages.
- The venue of [60] was not opened this round; the `Scope:` line gives it as the README does.

## Source issues

- none

## For the human reviewers

- none
