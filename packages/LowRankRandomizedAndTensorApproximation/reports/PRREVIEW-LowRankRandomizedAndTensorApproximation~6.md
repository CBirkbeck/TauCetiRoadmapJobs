# Review of LowRankRandomizedAndTensorApproximation (pull request #3263 at 6f0e5b6)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 13 lines changed since 93a6d99, which turn the two mentions of MatrixFactorizationsAndSparseElimination into links and add to the reference for Lim that it is cited by the journal's printed pages. The link resolves to a roadmap on main whose Conventions section says what is attributed to it, and the remark on pagination is true of the arXiv version; no statement changed. There are no findings, no small corrections and no format notes. For the humans: the journal's pages of Lim, the two Hackbusch monographs, Foucart–Rauhut and Trefethen–Bau still could not be read, and seven Lean names follow the author's own public formalisation.

## Previous findings

- The previous report had no finding, small correction or format note. Its one question (the pages of Lim) is answered at this head: the reference reads "cited by the journal's printed pages; the arXiv version is paginated differently".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, matrix norms (changed line): `frobNorm` is Mathlib's Frobenius norm, the spectral norm is `Matrix.Norms.L2Operator`, as in MatrixFactorizationsAndSparseElimination (Conventions) | `[[3,0],[4,0]]`; identity of order 2 | `frobNorm` `√(9+16) = 5`, Mathlib's `(∑‖a‖²)^(1/2) = 5`, entrywise sup `4`; identity: Frobenius `√2`, spectral `1`. `frobNorm_eq_norm` is proved in the file | holds | none |
| 4.2 `topBorderRank_wTensorOf`, cited to Lim (3.43) (reference line changed) | `ε = 1/n`, three parties | `n ⊗(a_p + b_p/n) − n ⊗a_p = W + (1/n)(bba + bab + abb) + (1/n²) bbb`; difference `O(1/n)`; agrees with the limit Lim displays at (3.43) | holds | none |
| 4.1 `IsRankLE`, 4.2 `topBorderRank`, cited to Lim (3.41), (3.42) | `r = 0`; `r = 1` | `r = 0`: empty sum, only `T = 0`; Lim (3.41) a sum of `r` products, (3.42) the least `r` attained in a limit: same objects | holds | none |

The rows for the untouched statements stand as in the previous review, of 93a6d99.

- Source locators checked against the text: 3 (Lim (3.41), (3.42), (3.43), in the arXiv version, at Lim lines 2527, 2540, 2559: arXiv pp. 64, 65, 65; the equation numbers and the content support 4.1 and 4.2). The seeded sample's 4.1 falls in the changed passages only through this reference line.
- The arXiv version of Lim is paginated 1–208 (Lim line 6) and the journal 555–764, that is 210 pages: the new remark "the arXiv version is paginated differently" is true.
- Cross-roadmap citations resolved on main: 1 (MatrixFactorizationsAndSparseElimination, `## Conventions`, whose matrix-norm bullet names `Matrix.Norms.L2Operator` and `Matrix.Norms.Frobenius` and says there is no default norm); the relative link target exists on main. It is cited for conventions, not as a supplier.
- Library declarations opened at the pin: 0 new (the diff cites none).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 42 `sorry` warnings, no other warning and no error; the file is unchanged since 93a6d99, so no `#check` comparison was needed.
- The pull request's title and description agree with this head: the description already says the matrix conventions are those of MatrixFactorizationsAndSparseElimination (on main, Conventions) and that no result of it is consumed. Nothing changed outside the folder.
- Overlap check: the closest roadmaps (GaussianComparisonInequalities, BilinearComplexityAndBorderRank, RandomProjectionsAndSketching and the others the earlier full review names) were read for that review and not read again: the change adds two links and a remark on pagination, and no object or id; nothing newly shared.

Source independence: changed passages only: 3 passages (the two sentences on conventions and the reference line) compared with 1 source (Lim, arXiv version), none shared; largest share Hackbusch 2012, 21 of 61 locators, text not readable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020), Layer 3 Gordon's (1988) restricted singular value bounds, Layer 4 the border-rank phenomenon of De Silva–Lim (2008) recalled by Lim (2021), Layers 5–7 Hackbusch (2012, 2015); README references and the texts of Martinsson–Tropp, Halko–Martinsson–Tropp and Lim.

## Not verifiable

- Printed page numbers of Lim (pp. 619, 620 in 4.1–4.2): only the arXiv version was readable; a request for the journal's text through the sources service did not return. The pages are consistent with the arXiv ones (64, 65) and the journal's first page 555, but were not read.
- Hackbusch, *Tensor Spaces and Numerical Tensor Calculus* (2012), Hackbusch, *Hierarchical Matrices* (2015), Trefethen–Bau (1997), Foucart–Rauhut (2013): not readable; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- Licence: the "Prior formalization" section of `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` says seven Lean names follow `NASC/LowRankApproximation.lean` of the pull request author's repository `bjbraams/lean-NASC` (commit 92a6dba, Apache-2.0 by GitHub's licence field); `modeUnfold` and `cutUnfold` have the same bodies there.
- Not tested: Hackbusch 2012 has the largest share of locators and its text could not be read; wording was not compared with it, nor with Hackbusch 2015, Foucart–Rauhut or Trefethen–Bau.
