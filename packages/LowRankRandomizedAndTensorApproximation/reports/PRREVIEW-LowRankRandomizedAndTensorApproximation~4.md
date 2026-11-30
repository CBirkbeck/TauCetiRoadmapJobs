# Review of LowRankRandomizedAndTensorApproximation (pull request #3263 at 875845a)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 13 lines changed since d085059, which add to the `*Needs:*` lines of 4.2, 5.1 and 6.1 the argument through minors for the lower semicontinuity of matrix rank; the argument is correct. There are no findings and one small correction, not blocking: the new clause says the step is not a library fact, but the pinned Tau Ceti proves it. For the humans: the two Hackbusch monographs, Foucart–Rauhut and Trefethen–Bau still could not be read, and seven Lean names follow the author's own public formalisation.

## C01 — The closedness of the matrices of rank at most `r` is in the pinned Tau Ceti, so "a step proved here and not a library fact" in 4.2 is not true at the pin

The new clause of the `*Needs:*` line of 4.2 (line 511), and "proved here through minors as in 4.2" in 5.1 (line 608) and 6.1 (line 678), send an implementer to prove what the library has. `Matrix.isClosed_setOfPred_rank_le` (`TauCeti/LinearAlgebra/Matrix/Rank/Closed.lean`, line 105) states that `{A : Matrix m n K | A.rank ≤ r}` is closed over any topological field with closed points, and `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` (`TauCeti/LinearAlgebra/Matrix/Rank.lean`, line 148) is the characterization by `(r + 1) × (r + 1)` minors that the clause describes. Both elaborate against the pin for `Matrix (Fin m) (Fin n) ℝ` and `Matrix (Fin m) (Fin n) ℂ`. The note of the previous review that prompted the clause searched only Mathlib, and was incomplete in that respect.

The smallest change: in the three `*Needs:*` lines replace the clause by "Tau Ceti `Matrix.isClosed_setOfPred_rank_le`", and add the name to "From Tau Ceti" with (4.2, 5.1, 6.1). The sketch through minors may stay as a description of what that declaration proves. No statement of `Suggested.lean` is affected.

## Questions for the author

- Lim's (3.41) is on page 64 of the arXiv version and (3.42), (3.43) on page 65; if the pagination agrees with the journal's (first page 555) these are pp. 618 and 619, against pp. 619 and 620 in 4.1–4.2. The printed version could not be opened: are the pages right?

## Previous findings

- N01 (the previous report had no finding; its one format note) — partly repaired: 4.2 now reads "lower semicontinuity of `Matrix.rank`, a step proved here and not a library fact: a limit of matrices of rank at most `r` has every `(r + 1) × (r + 1)` minor zero"; an owner is named, but the wrong one (C01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 `*Needs:*`: a limit of matrices of rank ≤ `r` has rank ≤ `r` (minors) | `diag(1, 1/n) → diag(1, 0)`, `r = 1`; `r = 0`; `r ≥ min(m, n)`; reverse direction | 2×2 minor `1/n → 0`, limit rank `1 ≤ 1`; 1×1 minors are entries, limit `0`; no minors, bound trivial; rank drops `2 → 1`, so lower, not upper | holds | C01 (owner) |
| 4.2 `*Needs:*`: rank ≥ `r + 1` gives a nonzero `(r + 1)`-minor | `diag(1, 1, 0)`, `r = 1`; pinned `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` | minor on rows, columns `{0, 1}` is `1`; `A.rank ≤ p ↔ ∀ r c, (A.submatrix r c).det = 0` over a field | holds | none |
| "not a library fact" (4.2, and by reference 5.1, 6.1) | probe of `Matrix.isClosed_setOfPred_rank_le r` at `Matrix (Fin m) (Fin n) ℝ` and `ℂ` | both examples elaborate with no error | false at the pin | C01 |
| 5.1, 6.1 use of the step (closedness of Tucker and TT sets) | sets as finite intersections of preimages of `{rank ≤ r}` under the continuous unfoldings | preimage of closed under continuous is closed; intersection closed | holds | none |

The rows for the untouched statements stand as in the previous review, of d085059.

- Source locators checked against the text: 0 (the changed passages carry no locator; the sampled 4.2 and 6.1 change only in their `*Needs:*` lines).
- Library declarations opened at the pin: 2 (`TauCeti/LinearAlgebra/Matrix/Rank/Closed.lean` line 105; `TauCeti/LinearAlgebra/Matrix/Rank.lean` line 148), and probed by elaboration.
- Cross-roadmap citations in the changed lines resolved on main: 2 (BilinearComplexityAndBorderRank §2.3, AsymptoticSpectra §3.1), unchanged by the diff.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 42 `sorry` warnings, no other warning and no error; the file did not change, so no `#check @name` comparison was needed again.
- The pull request's title and description agree with this head: the change adds no supplier, section, declaration or import. Nothing changed outside the folder.
- Overlap check: the closest roadmaps (GaussianComparisonInequalities, BilinearComplexityAndBorderRank, RandomProjectionsAndSketching and the others the previous review names) were read for the previous review, of d085059, and not read again: the change adds no object and no id, so ownership stands as recorded there; nothing newly shared.

Source independence: changed passages only: 3 passages (the three `*Needs:*` clauses) compared with 2 sources (Lim; Martinsson–Tropp), none shared, the argument through minors being a standard one of a dozen words; largest share Hackbusch 2012, 21 of 61 locators, text not readable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020), Layer 3 Gordon's (1988) restricted singular value bounds, Layer 4 the border-rank phenomenon of De Silva–Lim (2008) recalled by Lim (2021), Layers 5–7 Hackbusch (2012, 2015); README references and the texts of Martinsson–Tropp, Halko–Martinsson–Tropp and Lim.

## Not verifiable

- Hackbusch, *Tensor Spaces and Numerical Tensor Calculus* (2012): paywalled; the locators of 4.2 beside the changed `*Needs:*` line.
- Hackbusch, *Hierarchical Matrices* (2015), Trefethen–Bau (1997), Foucart–Rauhut (2013): not readable; no changed passage cites them.
- Printed page numbers of Lim: only the arXiv version was readable (the question above).

## Source issues

- none

## For the human reviewers

- Licence: the "Prior formalization" section of `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` says seven Lean names follow `NASC/LowRankApproximation.lean` of the pull request author's repository `bjbraams/lean-NASC` (commit 92a6dba, Apache-2.0 by GitHub's licence field); `modeUnfold` and `cutUnfold` have the same bodies there.
- Not tested: Hackbusch 2012 has the largest share of locators and its text could not be read; wording was not compared with it, nor with Hackbusch 2015, Foucart–Rauhut or Trefethen–Bau.
