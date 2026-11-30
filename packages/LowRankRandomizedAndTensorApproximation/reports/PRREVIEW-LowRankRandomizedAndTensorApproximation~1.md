# Review of LowRankRandomizedAndTensorApproximation (pull request #3263 at fbf8842)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the proof route of Chevet's inequality (2.2) asserts an increment comparison that is false, although the inequality itself is true and a one-line change of the comparison process repairs the route. Every other statement survived the computed checks, and `Suggested.lean` elaborates with `sorry` as the only warning. There are three small corrections and two format notes, none blocking. For the humans: four of the six sources (the two Hackbusch monographs, Foucart–Rauhut, Trefethen–Bau) could not be read, and seven Lean names follow the author's own public formalisation.

## R01 (P2) — The route of 2.2 claims that the increments of `X_{u,v} = ⟪Sᵀ u, G T v⟫` are dominated by those of `Y_{u,v} = ‖T‖ ⟪g, Sᵀ u⟫ + ‖S‖ ⟪h, T v⟫`; they are not

An implementer who follows the route of 2.2 (README lines 229–234) will try to prove an inequality that fails, so the Sudakov–Fernique comparison of GaussianComparisonInequalities §2.2 cannot be applied to this pair. Chevet's inequality itself is unaffected.

Take `S` the `2 × 1` matrix with entries `1, 0`, `T` the `1 × 2` matrix `(1, 0)`, so `G` is a scalar `g₀` and `‖S‖ = ‖T‖ = 1`. Then `X_{u,v} = u₀ v₀ g₀` and `Y_{u,v} = g u₀ + h v₀`. For `u = v = e₀` and `u′ = v′ = (0.9, √0.19)`: `E (X − X′)² = (1 − 0.81)² = 0.0361`, while `E (Y − Y′)² = 0.1² + 0.1² = 0.02`. In general, with `a = Sᵀ u`, `b = T v`, the claim would need `‖a ⊗ b − a′ ⊗ b′‖² ≤ ‖T‖² ‖a − a′‖² + ‖S‖² ‖b − b′‖²`, which holds when `‖a‖ = ‖a′‖ = ‖S‖` and `‖b‖ = ‖b′‖ = ‖T‖` (the case `S = T = 1` of GaussianComparisonInequalities 5.1) but not on an ellipsoid, where the norms vary.

The smallest repair is to change the comparison process to `Y_{u,v} = ‖T v‖ ⟪g, Sᵀ u⟫ + ‖Sᵀ u‖ ⟪h, T v⟫`. With `α = ⟪a, a′⟫`, `β = ⟪b, b′⟫`, one computes `E (Y − Y′)² − E (X − X′)² = (‖a‖‖b‖ − ‖a′‖‖b′‖)² + 2 (‖a‖‖a′‖ − α)(‖b‖‖b′‖ − β) ≥ 0` by Cauchy–Schwarz (at the instance above: `0.0722 ≥ 0.0361`), and `sup Y ≤ ‖T‖ ‖S g‖ + ‖S‖ ‖Tᵀ h‖` pointwise, so the rest of the route (finite nets, monotone convergence, Jensen) stands as written. The instance above would make a good negative-control Check for the choice of `Y`.

## C01 — The pinned Tau Ceti already proves the spectral half of 1.1 and the attainment in 1.2 for operators, and the README does not name those declarations

The routes of 1.1 and 1.2 rebuild the spectral error of the truncation from the action on the singular basis. At the pin, `ContinuousLinearMap.nnnorm_sub_comp_rightSingularBasis_starProjection` (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Attainment.lean`, line 84) is exactly `‖T − T ∘ P_V‖ = a_n(T)` for `V` the span of the first `n` right singular vectors, and `truncSVD A k` is the matrix of `A ∘ P_V` since `σᵢ uᵢ = A vᵢ` at every index; `ContinuousLinearMap.exists_rank_le_nnnorm_sub_eq_singularValue` (line 100) is the attainment. So `isLeast_rankApproximation_l2` and the spectral clause of `truncSVD_spec` are the matrix reading of these.

Name the two declarations in the `*Needs:*` lines of 1.1 and 1.2 and under "From Tau Ceti", and say in 1.2 that what remains is the translation of rank and norm through `Matrix.toEuclideanLin`.

## C02 — The locator of 2.2 and 2.3 points at a proof sketch that uses the two results and refers elsewhere for them

At the cited place (the sketch of proof of Theorem 11.5), Martinsson–Tropp apply Chevet's bound to `Σ₂ Ω₂ Ω₁†` and call the pseudoinverse moment a well-known estimate, referring to Halko–Martinsson–Tropp, Propositions 10.1 and 10.2, for both; the identity `E ‖Γ†‖_F² = k/(l − k − 1)` is not written there. Halko–Martinsson–Tropp, *Finding structure with randomness* (SIAM Review 53, 2011), Proposition 10.1, (10.2), and Proposition 10.2, (10.3), are the statements. Cite them at 2.2 and 2.3 and add the paper to the References; note that Proposition 10.2 assumes `k ≥ 2` and `l − k ≥ 2`, while 2.3 also covers `k = 0, 1` (true: for `k = 1` the value is `E 1/χ²_l = 1/(l − 2)`).

## C03 — The description lists GaussianComparisonInequalities and BilinearComplexityAndBorderRank as open pull requests; both are on main

"Suppliers, open PRs: #2695 GaussianComparisonInequalities … #3124 BilinearComplexityAndBorderRank" describes an earlier state: both were merged on 2026-11-29 and their folders are on main, with the sections cited (§2.2, §5.1, §5.2; §2.1, §2.3) unchanged. The text that would be right moves the two entries under "Suppliers, on main" and drops the "open PRs" heading.

## N01 — The `*Needs:*` lines of 4.2 and 4.4 name each other

4.2 needs only the closedness of rank one (the first item of 4.4), and the non-closedness (the second item of 4.4) needs 4.2; written by section, the two lines read as a cycle. Naming the item in each line would remove it. (Rank at most one can also be excluded in 4.2 by the flattening rank alone, without 4.4.)

## N02 — The route of 2.3 uses more of Tau Ceti than its `*Needs:*` line names

"`Γ Γᵀ` is Wishart" and "full row rank almost surely" are available at the pin in `TauCeti/Probability/Distributions/Wishart/Agreement.lean` (`hasLaw_wishartGram_gaussian_nonsingularWishartMeasure`, line 80; `ae_posDef_wishartGramMeasure`, line 91); naming them would spare an implementer the search.

## Questions for the author

- The description says Martinsson–Tropp, p. 474, write `‖Σ₁‖_F` for `‖Σ₂‖_F`, and that p. 451 has `√(2 log(N/2))`. The arXiv version (v3), the only one I could read, has `‖Σ₂‖_F` in the sketch of proof of Theorem 11.5 and `2 √(log(N/2))` in §8.6.2. Are both remarks about the printed version only?
- Lim's (3.41) is on page 64 of the arXiv version and (3.42), (3.43) on page 65; if the pagination agrees with the journal's (first page 555) these are pp. 618 and 619, against pp. 619 and 620 in 4.1–4.2. I could not open the printed version: are the pages right?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `truncSVD_spec` | `diag(3,1)`, `k=1`; `[[1,1],[1,1]]`; `k ≥ min(m,n)`; `σᵢ = 0` | `σᵢuᵢ = Avᵢ` all `i`, so sum is `A P_V`; errors `1,1`; `0,0`; `A_k = A` | holds | C01 |
| 1.2 `isLeast_rankApproximation_l2` | `diag(3,1)`, `k=1`; `k=0` | `‖diag(1,1)‖ = 1` for `B = diag(2,0)`; set `{‖A‖}`, value `σ₀` | holds | C01 |
| 1.3 `isLeast_rankApproximation_frobenius_sq` | `diag(3,2,1)`, `k=1`; `B = A_k` | `4 + 1 = 5`; Hoffman–Wielandt both sides equal the tail | holds | none |
| 1.3 Mirsky (prose) | `B` of rank `≤ k` | `σ_{i+k}(A) ≤ σᵢ(A − B) + σ_k(B) = σᵢ(A − B)` | holds | none |
| 2.1 `rangeFinder_error_le` (+ Frobenius) | general; `k=0`; `σ_{k−1}=0`; `k > n` | `A − AΩR′ = (A − A_k) − E V₁V₁ᴴ`, orthogonal row spaces; `A_k = A` gives left side `0` | holds | none |
| 2.2 `integral_opNorm_mul_toMatrix_mul_le` | `S=T=1`; `S=e₀ᵀ,T=e₀`; route at `S=(1,0)ᵀ`, `T=(1,0)` | `√m+√n`; `0.798 ≤ 2`; increments `0.0361 > 0.02` | statement holds, route false | R01 |
| 2.3 `lintegral_frobNorm_sq_pinv_toMatrix` | `(2,4)`, `(5,10)`, `(20,40)`; `k=0`; `k=1`; `(1,2)` | `2`, `1.25`, `1.0526`; `0=0`; `1/(l−2)`; `∫ r⁻¹e^{−r²/2} = ∞` | holds | C02, N02 |
| 2.3 `integral_opNorm_pinv_toMatrix_le` | `(2,4)`, `(20,40)`, `k=0` | bounds `1.414`, `1.026`; `0 ≤ 0` | holds | none |
| 2.4 `rangeFinder_expected_l2_le` | `diag(e^{−i})`, `k=1`, `l=3`; rank `< k`; `k > n`; `k=0` | tail `0.156512`; `2e⁻¹ + 0.79788·0.39562 = 1.0514`; right side `0` and `PA = A` a.s.; `‖A‖` | holds | none |
| 2.4 `rangeFinder_expected_frobenius_sq_le` | same example | `2 · 0.156512 = 0.31302` | holds | none |
| 3.1 `integral_norm_stdGaussian_mem_Ioo` | `k = 1, 2, 10, 20` | `0.79788`, `1.25331`, `3.0843`, `4.4166`; `k²/(k+1) > k−1` | holds | none |
| 3.1 `gaussianWidth_inter_sphere` | `k = 0` (excluded), `k ≥ 1` | empty set: both sides `0`; else norm of projection | holds | none |
| 3.1 `gaussianWidth_le_sqrt_two_log_card` | singleton; `e₀..e₇`; `{±2u}` | `0 = 0`; `1.4236 ≤ 2.0393`; `1.596 > 1.177` | holds | none |
| 3.2 `stdGaussian_add_le_le_exp` | `f = x₀`, `t = 2`; `ℓ¹` control; `L = 0` | `0.0228 ≤ 0.1353`; `0.1587 > 0.1353` at `L = 1`; exponent `0` | holds | none |
| 3.3 `integral_iSup_norm_toMatrix_le` | singleton; unit `u, v` increments | both sides `a(d)`; `2(1−α)(1−β) ≥ 0` | holds | none |
| 3.4 `gordon_tail_lower/upper` | `d=20`, `w=1.4236`, `t=0.1, 0.3`; `n=0` | thresholds `0.3581`, `1.4183`; bounds `0.905`, `0.407`; vacuous | holds | none |
| 3.5 `isSubspaceEmbedding_gaussian` | `k=3,d=400,t=0.1`; `a<0`; `k=0` | `a=0.7634`, `ε=0.4172`, `0.2707`; `b>3/2`, `b²−1>1`; trivial | holds | none |
| 3.5 `stdGaussian_bad_pair_le` | `N=0,1,2`; all points equal; `N=1000` | `log 0 = 0`, no bad pair; `5.1228`, `0.24996+0.25 ≤ 0.5`, `1.44·10⁻⁸` | holds | none |
| 4.1 `isRankLE_iff_tensorRank_le` | no party; some `n_p = 0`; two parties | `c = r` vs `sInf ∅ = 0`; empty array, both true; matrix rank | holds | none |
| 4.2 `tensorRank_wTensorOf` | `b = a`; relabelling to the supplier's `W` | `3a⊗a⊗a`, rank 1; supports `(0,0,0),(0,1,1),(1,0,1)` after swapping at party 2 | holds | N01 |
| 4.2 `topBorderRank_wTensorOf` | `a=e₀,b=e₁`, `n=10` | difference: sup `0.1`, Frobenius `√0.0301 = 0.1735` | holds | N01 |
| 4.3 `topBorderRank_le_borderRank` | degree `0`; `W` | evaluate at `ε`, divide by `εʰ`: limit `T`; `2 ≤ 2` | holds | none |
| 4.4 `isClosed_setOf_isRankLE_one` | no party; some `n_p = 0` | set `{1}`; one-point space | holds | none |
| 4.4 `not_isClosed_setOf_isRankLE` | `r=2`; `r=3`; four parties | slice space dimension `r`, rank-one elements span `r−1`; contraction with `e₀*` keeps rank | holds | N01 |
| 4.5 `isRankLE_of_tendsto_of_bounded` | constant sequence; sequence of 4.2 | hypothesis = conclusion; factors of size `n`, unbounded | holds | none |
| 5.1 Tucker iff, closed, best approximation | `d=0`; `r_j=0`; `e₀³+e₁³` | every scalar, empty condition; `T=0`; unfolding ranks `2,2,2` | holds | none |
| 5.2 `sqDist_kronApply_le`, `hosvd_projection_error_sq_le` | `d=0`; `d=2`, `r=(k,k)` | `0 ≤ 0`; error tail, bound `2 ·` tail; `‖T‖² − tr(UᴴTTᴴU)` = tail | holds | none |
| 5.3 `hosvd_quasi_optimal` | all `r_j ≥` rank | count `0`, error `0` | holds | none |
| 6.1 TT iff, closed, best approximation | `d=0`; `d=1`; inner `r_k=0`; end rank `≠ 1` | set `{1}`; all vectors; `T=0`, rank `0`; empty set | holds | none |
| 6.2 `hasTensorTrain_ttTruncate`, `sqDist_ttTruncate_le` | fold order; `d=2`; non-orthonormal frames | `foldr` applies cut `d−1` first; `P T`; `rank(UUᴴ) ≤ r_k` | holds | none |
| 6.3 `ttTruncate_quasi_optimal` | `d=1`; `d=2`; `d=0` (excluded) | `0 ≤ 0`; factor `1`; right side `−‖T−1‖²` | holds | none |
| 7.1 `taylorKernel_separable` | `m=2,q=4`; `q=0`; `m=0`; arbitrary `κ` | `C(5,2)=10`; one zero term; `1`; multilinearity suffices | holds | none |
| 7.2 `abs_sub_taylorKernel_le` | log, `q=4,8`; `1/r`; `(y−x)³`; `γ ≤ 0`, `C<0` | `1/64`, `4.88·10⁻⁴`; `1/16`; `271 > 3`; vacuous or both sides `0` | holds | none |
| 7.3 `galerkin_block_approx` | `X` or `Y` empty; integrability | both sides `0`; `κ`, `κ_q` bounded on compact `X × Y` at distance `≥ δ` | holds | none |
| 7.4 `abs_log_sub_taylor_le` | `η=1, 4, 1/4`, `r=12`; `r=1` | `2.352·10⁻⁷` (actual `2.268·10⁻⁷`), `1.927·10⁻³`, `3.319·10⁻¹³`; `log(1+η/2) ≤ η/2` | holds | none |

- Source locators checked against the text: 16 (Martinsson–Tropp arXiv v3: Theorems 8.4, 11.4, 11.5, (8.3), (8.5), (11.2), §§8.4, 8.6, 8.7, 11.1.1, Algorithm 7, Remark 8.5; Lim arXiv v1: (3.41)–(3.43) and the algebraic alternative; Halko–Martinsson–Tropp arXiv v2: Propositions 10.1, 10.2). Theorem and equation numbers agree; printed pages were not checkable.
- Hackbusch 2012: the 21 cited pages fall in the chapters their numbers name, by the publisher's chapter page ranges (Crossref).
- Library declarations opened at the pin: 9 (`SingularValues.lean` lines 263, 377, 738; `EckartYoung.lean` lines 65, 98; `Attainment.lean` lines 84, 100; `Wishart/Inverse/Moments.lean` line 377; `Wishart/Inverse/Basic.lean` line 286).
- Cross-roadmap citations resolved on main: 16 (GaussianComparisonInequalities §§2.2, 3.1–3.2, 5.1, 5.2; BilinearComplexityAndBorderRank §§2.1, 2.3; AsymptoticSpectra §§3.1, 3.2; RandomProjectionsAndSketching §§1.3, 5.1, 5.2; MathematicalStatisticsAsymptotic §3.3; RandomMatrices §2.2; SpectralSteepestDescent §2.1; GaussianIsoperimetryAndClusters §8.4). The six local copies agree with their owners' definitions character for character.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: 42 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a scratch copy: none of the 42 closes. The elaborated types were compared with the README statements; the two declarations flagged as losing a binder (`tensorRank`, `modeUnfold`) do not use it.
- Headline theorems: all 42 named headlines are stated; none is absent or forced through a stand-in.
- Overlap check: read GaussianComparisonInequalities, BilinearComplexityAndBorderRank, RandomProjectionsAndSketching, DenseEigenvalueAlgorithms, MatrixFactorizationsAndSparseElimination, GroupTheoreticMatrixMultiplication, QuasiMonteCarloSparseGridsAndTractability; the Gaussian width as a named definition, Gordon's tails and Gaussian subspace embeddings: this roadmap (the first writes the width inline and excludes the tails, the third excludes random embeddings); algebraic border rank and `W`: BilinearComplexityAndBorderRank; the rectangular SVD: DenseEigenvalueAlgorithms; the truncated expansion for compact operators: QuasiMonteCarloSparseGridsAndTractability, for matrices and the Frobenius norm: this roadmap.

Source independence: 12 passages compared with 3 sources (Martinsson–Tropp, Lim, Halko–Martinsson–Tropp), none shared beyond formulas; largest share Hackbusch 2012, 21 of 58 locators, text not readable; contents compared with its chapter list: independent (Layer 4 draws on Chs. 3 and 9, Layer 5 on Chs. 4, 8 and 10, Layer 6 on Chs. 11 and 12).

Research link: Layer 2 states the range-finder bounds of Halko–Martinsson–Tropp (2011) as surveyed by Martinsson–Tropp (2020), Layer 3 Gordon's (1988) restricted singular value bounds, Layer 4 the border-rank phenomenon of De Silva–Lim (2008) recalled by Lim (2021), Layers 5–7 Hackbusch (2012, 2015); README references and the texts of Martinsson–Tropp and Lim.

## Not verifiable

- Hackbusch, *Tensor Spaces and Numerical Tensor Calculus* (2012): paywalled; every locator of Layers 4–6 into it, including sampled 4.4, 5.3, 6.2, 6.3, and the misprint reported at Corollary 10.2.
- Hackbusch, *Hierarchical Matrices* (2015): paywalled; every locator of Layer 7 (sampled 7.3) and the second locator of 1.1–1.3.
- Foucart–Rauhut (2013): paywalled; Proposition 8.1, Theorem 8.40, Lemma 8.25, Theorem 9.21, (9.26) (sampled 3.1, 3.3).
- Trefethen–Bau (1997): the publisher's page refused the request; Theorems 5.8, 5.9 (sampled 1.1).
- Printed page numbers of Martinsson–Tropp and Lim: only the arXiv versions were readable, and the pagination of the first differs from the journal's.

## Source issues

- **Error** in Martinsson–Tropp 2020 at §8.6.2 (arXiv v3, p. 33; the README cites printed p. 451): the source says the width of the set of normalized chords is below `2 √(log(N/2))`; it should be at most `√(2 log(N(N − 1)/2))`, which is larger for `N ≥ 3`; affects a stated result.

## For the human reviewers

- Licence: README lines 907–921 say seven Lean names follow `NASC/LowRankApproximation.lean` of the pull request author's repository `bjbraams/lean-NASC` (commit 92a6dba, Apache-2.0 by GitHub's licence field); `modeUnfold` and `cutUnfold` have the same bodies there.
- Not tested: Hackbusch 2012 has the largest share of locators (21 of 58) and its text could not be read; wording was not compared with it, nor with Hackbusch 2015, Foucart–Rauhut or Trefethen–Bau.
