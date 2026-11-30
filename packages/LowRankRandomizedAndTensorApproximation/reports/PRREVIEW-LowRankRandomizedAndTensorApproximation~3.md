# Review of LowRankRandomizedAndTensorApproximation (pull request #3263 at d085059)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 111 lines changed since fbf8842, and the one finding of the previous review is repaired. The route of Chevet's inequality (2.2) now compares with a process whose increments do dominate, and the identity it states was recomputed and holds. There are no findings, no small corrections and one format note, not blocking. For the humans: the two Hackbusch monographs, Foucart–Rauhut and Trefethen–Bau still could not be read, and seven Lean names follow the author's own public formalisation.

## N01 — "Lower semicontinuity of `Matrix.rank`" in the `*Needs:*` line of 4.2 names no owner

The pinned Mathlib has no statement under that description (a search of it for rank together with semicontinuity returns nothing), so an implementer cannot tell whether it is a library fact or a step to prove. A clause saying that it is proved here (a limit of matrices of rank at most `r` has every `(r + 1)`-minor zero) would settle it; the same wording stands in 5.1 and 6.1.

## Questions for the author

- Lim's (3.41) is on page 64 of the arXiv version and (3.42), (3.43) on page 65; if the pagination agrees with the journal's (first page 555) these are pp. 618 and 619, against pp. 619 and 620 in 4.1–4.2. The printed version could not be opened: are the pages right?

## Previous findings

- R01 — repaired: 2.2 now takes `Y_{u,v} = ‖b‖ ⟪g, a⟫ + ‖a‖ ⟪h, b⟫` with `a = Sᵀ u`, `b = T v`, states the increment identity, and bounds `sup Y` pointwise before Jensen; the failed constant-weight process is a negative-control Check.
- C01 — repaired: 1.1 and 1.2 name `ContinuousLinearMap.nnnorm_sub_comp_rightSingularBasis_starProjection` and `ContinuousLinearMap.exists_rank_le_nnnorm_sub_eq_singularValue` in the routes, the `*Needs:*` lines and "From Tau Ceti"; both are pinned by `#check`.
- C02 — repaired: 2.2 cites [HMT, Proposition 10.1, (10.2), and Proposition A.2], 2.3 cites [HMT, Proposition 10.2, (10.3)] with its hypotheses `k ≥ 2`, `l − k ≥ 2` and the added cases `k = 0, 1`; [HMT] is in the References.
- C03 — repaired: the description lists GaussianComparisonInequalities and BilinearComplexityAndBorderRank under "Suppliers, on main"; both folders are on main with the cited sections.
- N01 — repaired: 4.2 no longer needs 4.4 (rank at most one is excluded by flattening ranks), and the `*Needs:*` line of 4.4 says which item needs what.
- N02 — repaired: 2.3 names `TauCeti.Probability.hasLaw_wishartGram_gaussian_nonsingularWishartMeasure` and `TauCeti.Probability.ae_posDef_wishartGramMeasure`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 route, increment identity | general expansion; `a=(1,0)`, `a′=(0,2)`, `b=(1,1)`, `b′=(1,−1)`; the README's instance | both sides `‖a‖²‖b‖²+‖a′‖²‖b′‖²−2‖b‖‖b′‖α−2‖a‖‖a′‖β+2αβ`; `20 − 10 = 2 + 8`; `0.0722 ≥ 0.0361 > 0.02` | holds | none |
| 2.2 route, `sup Y` and Jensen | unit `u`, `v` | `‖b‖⟪Sg,u⟫ ≤ ‖T‖‖Sg‖`, `‖a‖⟪Tᵀh,v⟫ ≤ ‖S‖‖Tᵀh‖`; `E‖Sg‖ ≤ ‖S‖_F` | holds | none |
| 2.2 `integral_opNorm_mul_toMatrix_mul_le` against HMT | Proposition 10.1 (10.2), Proposition A.2 | same inequality, real `S`, `T`, standard Gaussian `G` (HMT lines 2714–2720, 3205–3207) | supported | none |
| 2.3 `lintegral_frobNorm_sq_pinv_toMatrix` | HMT (10.3) with `p = l − k`; `k = 0`; `k = 1`; Gram law at `S = 1`, `k ≤ l` | `k/(p − 1) = k/(l − k − 1)`; `0 = 0`; `E 1/χ²_l = 1/(l − 2)`; hypotheses `S.PosDef`, `p ≤ ν` met | holds | none |
| 1.1 route (spectral error) | `diag(3,1)`, `k = 1`; pinned type | `T − T P_V = diag(0,1)`, norm `1 = a₁`; `‖T − T ∘ V.starProjection‖₊ = T.singularValue n` | holds | none |
| 1.2 route (attainment) | pinned type; `k = 0` | `∃ R, rank R ≤ n ∧ ‖T − R‖₊ = T.singularValue n`; `R = 0`, `‖T‖ = a₀` | holds | none |
| 3.5 remark on the printed width bound | `N = 2, 3, 10, 1000` | `2√(log(N/2))`: `0`, `1.2735`, `2.5373`, `4.9858`; `√(2 log M)`: `0`, `1.4823`, `2.7592`, `5.1228`; `N²/4 < N(N−1)/2` iff `N > 2` | holds | none |
| 4.2 route (rank one excluded by flattenings) | `a = e₀`, `b = e₁`, first flattening | rows `(0,1,1,0)` and `(1,0,0,0)`: rank `2`; limits of rank-one tensors have flattening rank at most `1` | holds | N01 |
| Beyond this roadmap, sharper constant | HMT (10.4), `p = l − k` | `e √(k + p)/p = e √l/(l − k)` | supported | none |

The rows for the untouched statements stand as in the previous review, of fbf8842.

- Source locators checked against the text: 6 (HMT arXiv: Propositions 10.1, 10.2, A.1, A.2, A.5, equations (10.2)–(10.4); MT arXiv v3: §8.6.2).
- Library declarations opened at the pin: 4 (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Attainment.lean` lines 84, 100; `TauCeti/Probability/Distributions/Wishart/Agreement.lean` lines 80, 91), each compared with what the README says of it.
- Cross-roadmap citations resolved on main: 5 (GaussianComparisonInequalities §§2.2, 5.1, 5.2; BilinearComplexityAndBorderRank §§2.1, 2.3); the new relative links resolve.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: 42 `sorry` warnings and nothing else; the four new `#check` lines elaborate. No statement of `Suggested.lean` changed (two imports, four `#check` lines, the docstring).
- Seeded sample: of its targets, 1.2 and 3.5 fall in changed passages and were checked above (the HM and TB locators of 1.2 are not readable); the others are untouched.
- The pull request's title and description agree with this head (suppliers on main, nine imports, 42 headlines, HMT among the sources).
- Overlap check: read GaussianComparisonInequalities, BilinearComplexityAndBorderRank, RandomProjectionsAndSketching, DenseEigenvalueAlgorithms, MatrixFactorizationsAndSparseElimination, GroupTheoreticMatrixMultiplication, QuasiMonteCarloSparseGridsAndTractability, QuadraticFormsAndMultivariateTests; ownership as in the previous review (the Gaussian width as a named definition, Gordon's tails and Gaussian subspace embeddings: this roadmap; algebraic border rank and `W`: BilinearComplexityAndBorderRank; the rectangular SVD: DenseEigenvalueAlgorithms; the truncated expansion for compact operators: QuasiMonteCarloSparseGridsAndTractability); the change adds no object.

Source independence: changed passages only: 4 passages compared with 2 sources (Halko–Martinsson–Tropp, Martinsson–Tropp), none shared beyond formulas; largest share Hackbusch 2012, 21 of 61 locators (58 at the previous head and three new ones into Halko–Martinsson–Tropp), text not readable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020), Layer 3 Gordon's (1988) restricted singular value bounds, Layer 4 the border-rank phenomenon of De Silva–Lim (2008) recalled by Lim (2021), Layers 5–7 Hackbusch (2012, 2015); README references and the texts of Martinsson–Tropp, Halko–Martinsson–Tropp and Lim.

## Not verifiable

- Hackbusch, *Tensor Spaces and Numerical Tensor Calculus* (2012): paywalled; the locators of 4.2 and 4.4 beside the changed routes, and the misprint reported at Corollary 10.2.
- Hackbusch, *Hierarchical Matrices* (2015) and Trefethen–Bau (1997): not readable; the locators of 1.1 and 1.2 beside the changed routes.
- Foucart–Rauhut (2013): paywalled; no changed passage cites it.
- Printed page numbers of Martinsson–Tropp, Halko–Martinsson–Tropp and Lim: only the arXiv versions were readable; theorem, proposition and equation numbers were checked there.

## Source issues

- **Error** in Martinsson–Tropp 2020 at §8.6.2 (arXiv v3; the README cites printed p. 451): the source says `√(2 log #E)` is below `2 √(log(N/2))` for the `N(N − 1)/2` normalized chords; it should be at most `√(2 log(N(N − 1)/2))`, which is larger for `N ≥ 3` (`1.482` against `1.274` at `N = 3`); affects a stated result.

## For the human reviewers

- Licence: the "Prior formalization" section of `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` says seven Lean names follow `NASC/LowRankApproximation.lean` of the pull request author's repository `bjbraams/lean-NASC` (commit 92a6dba, Apache-2.0 by GitHub's licence field); `modeUnfold` and `cutUnfold` have the same bodies there.
- Not tested: Hackbusch 2012 has the largest share of locators and its text could not be read; wording was not compared with it, nor with Hackbusch 2015, Foucart–Rauhut or Trefethen–Bau.
