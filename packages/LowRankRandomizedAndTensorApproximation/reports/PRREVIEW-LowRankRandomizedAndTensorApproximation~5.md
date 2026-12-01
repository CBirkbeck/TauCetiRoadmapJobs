# Review of LowRankRandomizedAndTensorApproximation (pull request #3263 at 93a6d99)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 26 lines changed since 875845a, which replace "proved here" for the lower semicontinuity of matrix rank in 4.2, 5.1 and 6.1 by a citation of Tau Ceti's `Matrix.isClosed_setOfPred_rank_le`, add it and the characterization by minors to the supplier contracts, and import and pin both in `Suggested.lean`. The citation is correct at the pin and the previous small correction is repaired. There are no findings, no small corrections and no format notes. For the humans: the two Hackbusch monographs, Foucart–Rauhut and Trefethen–Bau still could not be read, and seven Lean names follow the author's own public formalisation.

## Questions for the author

- Lim's (3.41) is on page 64 of the arXiv version and (3.42), (3.43) on page 65; if the pagination agrees with the journal's (first page 555) these are pp. 618 and 619, against pp. 619 and 620 in 4.1–4.2. The printed version could not be opened: are the pages right?

## Previous findings

- C01 (the previous report had no finding; its one small correction) — repaired: 4.2 now reads "lower semicontinuity of `Matrix.rank`: Tau Ceti `Matrix.isClosed_setOfPred_rank_le` (the matrices of rank at most `r` form a closed set; …)"; 5.1 and 6.1 cite the same name; "From Tau Ceti" lists it with (4.2, 5.1, 6.1).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2, 5.1, 6.1 `*Needs:*`: `Matrix.isClosed_setOfPred_rank_le` gives closedness of `{rank ≤ r}` over `ℝ`, `ℂ` | probe at `Matrix (Fin m) (Fin n) ℝ`, `… ℂ`, and general `Fintype` index types over `ℝ` | all three examples elaborate with no message; pinned hypotheses `Field`, `IsTopologicalRing`, `T1Space`, `Finite m`, `Fintype n` hold | holds | none |
| 4.2 parenthesis: rank ≤ `r` iff all `(r + 1) × (r + 1)` minors vanish | `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` at `Fin 2 × Fin 2`, `p = 1`; `diag(1, 1/n) → diag(1, 0)`; `diag(1,1)` | probe elaborates; minor `1/n → 0`, limit rank `1 ≤ 1`; `det = 1 ≠ 0`, rank `2 > 1` | holds | none |
| 4.2 `topBorderRank_wTensorOf` route (uses the cited step) | `a = e₀`, `b = e₁`, flattening of `W` at party 0 | rows `e₀⊗e₁ + e₁⊗e₀` and `e₀⊗e₀`, independent: rank `2 > 1`, so `W` is outside the closed set of flattening rank ≤ 1 | holds | none |
| 5.1, 6.1 closedness routes | Tucker and TT sets as finite intersections of preimages of `{rank ≤ r}` under continuous (linear) unfoldings | preimage of closed is closed; finite intersection closed; `0` has rank `0 ≤ r` | holds | none |

The rows for the untouched statements stand as in the previous review, of 875845a.

- Source locators checked against the text: 0 (the changed passages carry no locator; of the seeded sample only 4.2 falls in them, and it changes only in its `*Needs:*` line).
- Library declarations opened at the pin: 2 (`TauCeti/LinearAlgebra/Matrix/Rank/Closed.lean` line 105; `TauCeti/LinearAlgebra/Matrix/Rank.lean` line 148), both probed by elaboration; the imported module `TauCeti.LinearAlgebra.Matrix.Rank.Closed` exists and is built at the pin.
- Cross-roadmap citations in the changed lines resolved on main: 2 (BilinearComplexityAndBorderRank §2.3, AsymptoticSpectra §3.1), unchanged by the diff.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 42 `sorry` warnings, no other warning and no error; the two new `#check @name` lines print the types quoted above; no statement changed, so no further `#check` comparison was needed.
- The pull request's title and description agree with this head: the description names the closedness declaration with §§4.2, 5.1, 6.1, lists the new import, and gives the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d) of the manifest. Nothing changed outside the folder.
- Overlap check: the closest roadmaps (GaussianComparisonInequalities, RandomProjectionsAndSketching, BilinearComplexityAndBorderRank and the others the earlier full review names) were read for that review and not read again: the change adds a library citation and no object or id of the roadmap's own, so ownership stands as recorded there; nothing newly shared.

Source independence: changed passages only: 4 passages (the three `*Needs:*` clauses and the docstring sentence) compared with 2 sources (Lim; Martinsson–Tropp), none shared; largest share Hackbusch 2012, 21 of 61 locators, text not readable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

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
