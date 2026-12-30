# Review of ArithmeticStatisticsPartI (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review: since the review of `5ec944d` the folder's `README.md`, `Suggested.lean` and `metadata.toml` are unchanged; the 55 changed lines are the generated `STATUS.md` and `PROGRESS.md`, which a merge of `main` brought in and which are not the pull request's text. The pull request's title and description were read again against the head and agree with it, including the new counts of the fingerprint record (2470 sections, 2422 editorial, 48 strengthened). The Tau Ceti pin moved; the declaration §0.4 names is still there, and the dependency check, the section check and the elaboration pass. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report (at `5ec944d`) raised no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.4 (the pull request's changed passage, which the merged progress text also describes; the diff since `5ec944d` changes no statement): `(I, J) = (−3A, −27B)`, `4I³ − J² = −27(4A³ + 27B²)`, `Δ(I, J) = Δ_E/16`, `27·H(E) = 4·H(I, J)` | minimal pair `(A, B) = (−1, 0)` (the `B = 0` edge) | `4A³ + 27B² = −4`; `(I, J) = (3, 0)`, in `3ℤ × 27ℤ`; `4·27 − 0 = 108 = −27·(−4)`; `Δ(I, J) = 4`, `Δ_E = 64 = 16·4`; `H(E) = 4`, `H(I, J) = 27`, `27·4 = 108 = 4·27` | all identities hold | none |
| Description: "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file list of the pull request against `main` | 91 `README.md`, 15 `Suggested.lean`, one other file, `goals/fingerprint-changes/section-remaining-layers.toml` | agrees | none |
| Description: "2470 sections in 86 roadmaps … 2422 editorial and 48 strengthened … the other eleven are marked" | the record file, parsed | 85 roadmap entries, all editorial, section counts summing to 2422; 48 section entries, all strengthened; 2422 + 48 = 2470; 86 roadmaps named (one only by a section entry); 11 bold marks in the entries | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 Elliptic curves over ℚ ordered by height | EllipticCurves §8.1 | yes, "8.1 The minimal-pair integral short equation" | yes: the minimal-pair normal form, its existence and its uniqueness | EllipticCurves as this pull request has it; its README is unchanged since `5ec944d` |
| same unit, and §0.1 | EllipticCurves §8.2 | yes, "8.2 The height of a curve over `ℚ`" | yes: the height of a short equation and the bounded-height finiteness on the minimal-pair carrier | same |

- Change since `5ec944d`: in the folder only `STATUS.md` (48 lines) and `PROGRESS.md` (7 lines), both generated and both from `main`; against `main` the folder's change is still 18 README lines (9 in, 9 out) in §§0.1 and 0.4, with no heading, layer or Lean declaration removed, added or retitled.
- Pull request text, read in full against the head: "ArithmeticStatisticsPartI §0.4 … name what the pin has" matches the proof route of §0.4; the title and the description claim no added or removed section for this folder, and the head has none.
- Library declaration opened at the new Tau Ceti pin: `WeierstrassCurve.finite_minimalPairEquations_bounded_height` in `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`, the set `{W | IsMinimalPairNF W ∧ max (4 * W.a₄.natAbs ^ 3) (27 * W.a₆.natAbs ^ 2) ≤ H}` finite, as §0.4 says.
- Source locators: none changed and none reopened; the seeded sample falls in no changed passage.
- Automatic checks: all passed; the bare `import Mathlib` is form and not raised. Overlaps: one other open pull request touches the family and merges cleanly with this one; no dropped or revision-only id; the ids listed as added twice are in other folders, and the description states the renumbering rule for both.
- Dependency check: `depcheck: 169 roadmaps, 1180 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticStatisticsPartI/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartIII, ArithmeticStatisticsPartV; nothing shared (as in the previous review; no ownership statement changed).

Source independence: changed passages only; the README and `Suggested.lean` did not change since `5ec944d`, so no passage was compared this round. Largest share [1], 36 of about 153 locators (count of an earlier round, text unchanged). No layer added, removed or reordered, so the arrangement was not compared.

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
