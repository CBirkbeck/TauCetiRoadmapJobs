# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** An incremental re-review of 51 changed lines since `146eab3`. The folder's change is the merge of `main`, which brings the two generated files `PROGRESS.md` and `STATUS.md` to the state they have on `main`; `README.md` and `Suggested.lean` are byte for byte as the previous review read them, so no statement, citation or supplier changed. The pull request's title and description agree with this head for this folder. No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem (LocalFactorsOfTwistsAndTypes §6.4) stays on record as a deferred finding. Nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators. Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2 modulus formula `δ_mod(m(B,λ)) = |λ|_F^(n²)·|det B|_E^(−n)`, which the changed status text cites in the column convention as `|ν|^(−n²)·|det Δ|_E^n` | n = 1, E a field; n = 1, E = F×F; general n; λ = 1 | Conjugation X ↦ λ(B*)⁻¹XB⁻¹ on the n²-dimensional skew-adjoint radical: F-determinant λ^(n²)·N(det B)^(−n). n = 1: `|λ|_F·|B|_E⁻¹` both sides; split: `|λ|·|b₁b₂|⁻¹`; λ = 1: `|det B|_E^(−n) = δ_EHLS⁻¹` | README (row vectors) and the status text (column vectors, the inverse character, with Δ = B, ν = λ) agree | none |

The rows for the untouched statements stand as in the previous review, of `146eab3`.

No section of the README changed, so no *Needs:* line or supplier citation is in a changed section and the table of supplier citations has no row.

- Changed files: `PROGRESS.md` (9 lines added) and `STATUS.md` (24 added, 18 removed), both generated; at this head each is identical to its copy on `main`, and the difference between the merge base and this head in the folder is `README.md` alone (34 insertions, 7 deletions), as in the previous review.
- Source locators checked against the text: 0; the change touches no locator, and the seeded targets lie outside the changed passages.
- Cross-roadmap citations resolved: 1 (RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes §6.4, on `main` and at this head: still `n ≥ 2` with equal central characters, no citation of §10.8, so D01 stands).
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 33 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.
- Pull request's text against this head: against `main` the pull request changes 42 files, 38 `README.md` and 4 `Suggested.lean` (ArithmeticLocallySymmetricSpaces, HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII, ShimuraVarietiesPartII), in 38 roadmap folders and nothing outside `TauCetiRoadmap/`, as "README files (38) and four Lean files" says; the new-units table lists §10.8 for this roadmap; the Sources and Overlap notes on §10.8 (read in full from the live description) match the head.
- Record: 11 layers at the merge base, none removed or retitled; headings added against `main`: §10.8 and the SmoothRepresentationsOfLocalGroupsPartII contract; none removed.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no README of this folder changed since); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Two ids this pull request adds to other suppliers (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17) are also added by other open pull requests: the second to merge renumbers its addition and its citations; neither is in this folder. Several open pull requests that change other folders of this pull request conflict with it in those folders; none conflicts in this folder.

Source independence: 0 passages compared, changed passages only: the change adds no prose of the roadmap (two generated status files, which cite no source). Largest share CFK, as in the previous review. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; the change does not touch them.

## Source issues

- none

## For the human reviewers

- none
