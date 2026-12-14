# Review of StationaryTimeSeriesAndLinearPrediction (pull request #3198 at 4cb00d7)

**Verdict:** accepted

**Summary.** Accepted: the eleven theorems, the five definitions and every Check were recomputed by hand, including orders 0 and 1, singular autocovariance matrices, non-stationary families and the junk values of the matrix inverse, of `0/0` and of a divergent `tsum`, and none failed; `Suggested.lean` elaborates with `sorry` as its only warning and states every headline. There are two small corrections (the scope calls a roadmap that is on main "open", and does not name two roadmaps on main that refer to this one) and three format notes, none blocking. Grandell's notes, which carry most of the locators, could not be read from a legal place; that and the fact that both cited sources are lecture notes are left to the human reviewers.

## C01 — PositiveDefiniteSequencesAndToeplitzForms is on main, not "an open roadmap, not on main"

Scope and ownership (README line 479) and the description's paragraph on suppliers both say "PositiveDefiniteSequencesAndToeplitzForms (an open roadmap, not on main)". The roadmap is on main, with Toeplitz sections in its §§3.1–3.4 and the determinant criterion `forall_posDef_toeplitzSection_iff` in §3.3. A reader takes from the sentence that nothing on main owns Toeplitz matrices of a sequence. What the sentence says about content still holds: that roadmap states positivity through determinants and no prediction-error, Durbin–Levinson or partial-autocorrelation result, so 1.2, 1.3 and 2.3 restate nothing.

Smallest change: drop the parenthesis in both places ("PositiveDefiniteSequencesAndToeplitzForms, §§3.1–3.3, treats Toeplitz matrices …"), and in the README drop "this roadmap does not depend on that one" or keep it as it is; the rest stands.

## C02 — The scope does not name two roadmaps on main that state the neighbouring forms of 1.1 and 1.2 and refer to this roadmap

Scope and ownership lists "orthogonal polynomials on the unit circle" as outside the scope but does not name OrthogonalPolynomialsOnTheUnitCircle, which is on main. Its §1.2 is the Szegő recursion and its §1.5 the product formula for Toeplitz determinants of a measure on the circle (through `∏ ‖Φⱼ‖²`), the spectral-measure form of 2.1 and 1.2 here; its opening says that this roadmap owns the real Durbin–Levinson recursion, and its downstream consumers name the Kolmogorov–Szegő formula as what this roadmap leaves out. Likewise SpatialLinearPredictionAndLikelihood (on main), §1.1, characterizes best affine predictors of a second-order field in `L²(P)` by the system `𝐊w = 𝐤`, singular case included, and its scope names 1.1 here as the stationary case in an inner product space, "neither roadmap consumes the other". A reader of this README sees neither relation.

Nothing is owned twice: the statements here are about a family in a real inner product space and are not derivable from the other two without Herglotz's theorem or a passage to `L²(P)`. Smallest change: two bullets under "Stated by other roadmaps and not restated", one for each roadmap with the sections above, each saying in one clause how the statement here differs.

## N01 — The *Needs:* lines of 2.1 and 2.2 omit 2.0

Both statements are about `predCoeff` (and 2.2 about `pacf`), defined in 2.0; only 2.3 and 2.4 list 2.0 (README lines 227 and 259).

## N02 — 2.2 has a second locator in a source the README already cites

For 2.2 the only locator is Grandell, Thm. 5.2, p. 41. Wang, Corollary 5.1, printed p. 72, states the same identity (the partial autocorrelation at lag `k` is the last coefficient `φ_kk`), for a zero-mean stationary process whose autocovariance tends to zero. It could be added beside Grandell's.

## N03 — The step "equal Gram matrices give equal distances" has a declaration in the pinned Tau Ceti

The routes of 1.2, 2.2 and 2.3 pass from one family to another with the same Gram matrix by going back to the system of 1.1. The pinned Tau Ceti has the isometry between the two spans, `TauCeti.spanEquivOfInnerEq` with `TauCeti.spanEquivOfInnerEq_apply` (`TauCeti/Analysis/InnerProductSpace/Gram/Rigidity.lean`). The routes may cite it; nothing in the statements changes, and the description's "nothing from Tau Ceti is used" would then read "no Tau Ceti statement is restated".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.0 `IsSecondOrderStationary`, `autocov`, `autocovMatrix` | cosine series; `λ = π`; `X t = tA`; `s = h, t = 0` | `⟪X s, X t⟫ = cos λ(t−s)`; `(−1)ʰ`; `‖X 1‖ = ‖A‖`, `‖X 0‖ = 0`; `γ(−h) = γ(h)`; Gram entry `γ(j−i) = γ(i−j)` | holds | none |
| 1.1 `isLeast_norm_sub_iff_yuleWalker` | `n = 0`; `γ(h) = 2^(−abs h)`; constant series, `n = 2`; `X 0 = X 1 = A`, `X 2 = 0` | error `γ(0)`; `a = (1/2, 0, …)`, error `3/4`; `a₀+a₁ = 1`, error `0`; system `a = 1`, optimum `a = 0` | holds; stationarity needed | none |
| 1.2 `det_autocovMatrix_eq_prod` | `n = 0`; `γ = (2, 1, 0, …)`; cosine, `λ = π/3` | `1 = 1`; `Dₙ = 2Dₙ₋₁ − Dₙ₋₂ = n+1`, `d_k² = (k+2)/(k+1)`; `det Γ₂ = 3/4`, `det Γ₃ = 0 = d₂` | holds, singular case included | none |
| 1.3 `posDef_autocovMatrix_of_tendsto_zero` | `n = 0, 1`; cosine `λ = π/3`; zero series; the route's bound | empty matrix PD; `Γ₁ = (γ(0))`; `Γ₃` singular, `γ ↛ 0`; `Γ₁ = (0)`; `γ(0) ≤ (γ(0)/λ)^{1/2} (∑ γ(m−j)²)^{1/2} → 0` | holds; both hypotheses needed | none |
| 2.0 `predCoeff`, `pacf` | `n = 0, 1` (`n − 1 = 0` in ℕ); zero series; `γ(h) = 2^(−abs h)` at lag 2 | span `0`, `pacf X 0 = 1`, `pacf X 1 = γ(1)/γ(0)`; `0/0 = 0`; raw correlation `1/4`, residual correlation `0` | determines the object; raw correlation excluded | none |
| 2.1 `predCoeff_succ` | `n = 0`; AR(2) `γ = (1, 2/5, −1/20, −1/8)`; MA(1) `θ = 1/2`; constant series `n = 1`; block algebra | `γ(1)/γ(0)`; `κ = 2/5, −1/4, 0`, `v = 21/25, 63/80`; `κ = 2/5, −4/21, 8/85`, `v = 21/20, 85/84, 341/340`; `0 ≠ 1 − 0·1` | holds without stationarity (PD gives symmetry); PD needed | none |
| 2.2 `pacf_eq_predCoeff_last` | `n = 0` with `γ(0) = 0` and `> 0`; cosine lags 2, 3; `X = (e₁, e₂, 2e₁)` | `0 = 0`, `γ(1)/γ(0)` both sides; `(−3/4)/(3/4) = −1 = κ₂`, `0 = 0` (inverse of singular `Γ₃`); `pacf = 1`, last coefficient `2` | holds, singular case included; stationarity needed | none |
| 2.3 `posDef_autocovMatrix_succ_iff` | `n = 0`; cosine; constant; MA(1) `θ = 1`; `X(−1) = e₁/2, X 0 = e₁, X 1 = e₂` | `γ(0)² > γ(1)²` both sides; `pacf X 2 = −1`, `Γ₃` singular; `1/2, −1/3, 1/4`; `Γ₂ = [[1,1/2],[0,1]]`, `pacf X 1 = 0` | holds in both directions; stationarity needed | none |
| 2.4 `pacf_eq_zero_of_lt` | `p = 0`; AR(2) at lags 3–5; MA(1) `θ = 1`, `p = 0` | indices `h−1−j ∈ [h−p, h−1] ⊆ [1, h−1]`; numerator `⟪W, r₀⟫ = 0`; hypothesis fails, `pacf X 1 = 1/2` | holds with no stationarity | none |
| 3.1 `summable_abs_of_convolution_eq` | `φ = 0`; constant `c ≠ 0`; `1 − z/2 + z²/4`; `1 − 2z`; `1 − z` | vacuous; `ψ = (1/c, 0, …)`; roots `1 ± i√3`, `ψ = (1, 1/2, 0, −1/8, −1/16, 0, 1/64)`, `∑ψ² = 80/63`; `2ʲ`; `1` | holds; root condition needed | none |
| 3.2 `exists_causal_solution_iff` | `φ = 0`; `φ = 1 − z/2`; `Z = 0`, `φ = 1 − 2z`; finitely supported sequences | both sides false; `γ(0) = (4/3)σ²`; `ψ = 0` solves; divergent series give `0 = Z t`, finite `ψ` forced to `2^(−j)` | holds; `σ² > 0` and completeness needed | none |
| 3.3 `hasSum_of_bounded_solution` | constant `φ`; `X t = 2^(−t)A`, `Z = 0`; `φ = 1 − z`, `X = A` | `Z = cX`, sum `X`; unbounded, series `0`; `ψ ≡ 1`, series `0 ≠ A`; tail `C·A·∑_{j>N−d} abs ψⱼ` | holds without completeness | none |
| 3.4 `wold_decomposition` | white noise; MA(1) `abs θ < 1`; `W + C`; cosine | `ψ = (1,0,…)`, `V = 0`; `ψ₁ = θ`, `V = 0`; `V = C`; `X t = 2cos(λ)X(t−1) − X(t−2)`, `σ² = 0` | holds; `Mᵤ = Mᵤ₋₁ ⊕ ℝ Z u` checked | none |
| C01, C02: scope sentences | main's folder list; the three READMEs on main | all three roadmaps present on main; determinant criterion §3.3, product formula §1.5, kriging system §1.1 | text out of date, mathematics unaffected | C01, C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.0 | MathematicalStatisticsFoundations §9.6 | yes, on main | yes: the condition `⟪X s, X t⟫ = ⟪X 0, X (t − s)⟫`, the symmetry and positive semidefiniteness | over `𝕜`; used here over `ℝ` |

- Source locators checked against the text: 8 in Wang (Thm. 2.5, p. 31; (5.2), p. 65; Properties 1–2 and Prop. 5.1, p. 66; the definition of §5.4 and Example 5.4, p. 71; Prop. 5.3, p. 73; §6.5, p. 101), each supporting the statement with the hypotheses the README reports; 0 of 13 in Grandell.
- Library declarations opened at the pin: 21 of Mathlib (`Matrix.gram` and three Gram lemmas, `GramMatrix.lean`; `Matrix.PosDef`, whose definition includes `IsHermitian`, with `submatrix`, `det_pos`, `isUnit`, `PosSemidef.posDef_iff_isUnit`, `PosDef.lean`; `det_fromBlocks₁₁`; `nonsing_inv_apply_not_isUnit`; `norm_eq_iInf_iff_real_inner_eq_zero`; `starProjection`, `starProjection_inner_eq_zero`, `starProjection_tendsto_closure_iSup`; `Orthonormal.inner_products_summable`; `OrthogonalFamily.summable_iff_norm_sq_summable`; `Metric.infDist`; `Summable.of_norm`; `summable_norm_sum_mul_antidiagonal_of_summable_norm`; `Polynomial.Splits.eq_prod_roots`; `IsAlgClosed.splits`), all present in the files the README names; 1 of Tau Ceti (`spanEquivOfInnerEq`).
- Duplication by object: the pinned Mathlib and Tau Ceti have no autocovariance, Yule–Walker, Durbin–Levinson, partial-autocorrelation, causal-autoregression or Wold statement; Tau Ceti's Toeplitz files at the pin are Hardy-space operators and symmetric-function minors.
- Cross-roadmap citations resolved: MathematicalStatisticsFoundations §9.6, KalmanFiltering Layers 2–4 (orthogonality principle §2.5, innovations Layer 4), PositiveDefiniteSequencesAndToeplitzForms §§3.1–3.3, all on main.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; the folder is the pull request's only change.
- Elaboration: `Suggested.lean` gives 11 `sorry` warnings and nothing else; the 16 elaborated types agree with the README (`[CompleteSpace E]` in 3.2 and 3.4 only). One-tactic probe (`simp`, `rfl`, `simp` with the five definitions unfolded) on a copy: 0 of 11 close.
- Headline theorems (1.1–1.3, 2.1–2.4, 3.1–3.4): all 11 stated; none declared not statable.
- Downstream use: Wold decomposition for `X : ℤ → Lp ℝ 2 μ`, 5 clauses: Hilbert space → Mathlib `Lp`; stationarity → 1.0; closed spans and projections → Mathlib `topologicalClosure`, `starProjection`; innovation and `ψ` → 3.4; conclusions → 3.4. Durbin–Levinson with partial autocorrelations in `Lp`, 4 clauses: `Γₙ` → 1.0; coefficients, `pacf` → 2.0; recursion → 2.1; identification and positivity → 2.2, 2.3. Both were written against `Lp ℝ 2 μ` on a copy of the file and elaborated with no further instance or hypothesis.

Overlap check: read PositiveDefiniteSequencesAndToeplitzForms, PowerSpectraAndWienerKhinchin, SpatialLinearPredictionAndLikelihood, KalmanFiltering, GaussianMarkovRandomFieldsAndTheSPDELink and OrthogonalPolynomialsOnTheUnitCircle (all on main) and KalmanLQGAndSeparation (open); second-order stationarity and positive semidefiniteness of `Γₙ`: owner MathematicalStatisticsFoundations §9.6; Toeplitz sections and determinant positivity tests: PositiveDefiniteSequencesAndToeplitzForms; Szegő recursion and determinants of circle measures: OrthogonalPolynomialsOnTheUnitCircle, which names this roadmap as owner of the real Durbin–Levinson recursion; best affine prediction in `L²(P)`: SpatialLinearPredictionAndLikelihood §1.1, which names 1.1 here as separate; lattice autoregressions without zeros on the torus: GaussianMarkovRandomFieldsAndTheSPDELink Layer 5 (stationary, not causal, solutions); nothing owned twice.

Source independence: 13 passages compared with 1 source (the 8 locators and 5 further passages: the routes of 1.1, 1.2, 2.4 and 3.2 and the docstring of `pacf`, against wang-stat720 lines 2882–2907, 4085–4106, 3101–3109, 1521–1532 and 3091–3097), none shared beyond what the mathematics forces; largest share Grandell, 13 of 21 locators, whose text and table of contents could not be read; contents compared with wang-stat720: independent (Layer 1 draws on its §5.2 and §6.5, Layer 2 on §§5.4–5.5, Layer 3 on §2.3 and on a theorem it does not contain).

Research link: Layers 1–2 are the Hilbert-space form of the Szegő recursion and Toeplitz determinants of OrthogonalPolynomialsOnTheUnitCircle (Simon; Golinskii), whose downstream consumers name the Kolmogorov–Szegő prediction formula as the continuation; the statements are those of Brockwell–Davis (1991), which the README names. Rests on the README and that roadmap on main.

## Not verifiable

- Grandell, *Time series analysis* (KTH notes): Def. 1.4, p. 2, and p. 9; Def. 2.9, p. 14; Thm. 2.3, p. 15; Thm. 4.2 and the remark, p. 32; Thm. 4.3, p. 33; Thm. 5.1 (i)–(v), p. 39; Def. 5.5 and Thm. 5.2, p. 41; Example 5.3, p. 45. The only copy named is on a KTH course page, whose host the sources service does not classify and whose address names no author; no other copy was sought. Every statement these locators accompany was verified mathematically, and all but 2.2 and 3.4 have a Wang locator that was read.
- The checkout of the pinned libraries became unavailable during the review, after the elaboration, the probes and the Mathlib checks above; the one Tau Ceti declaration of N03 was read from the pinned revision in the library's git history.

## Source issues

- **Misprint** in wang-stat720 at Corollary 5.1, printed p. 72: the source says the autocovariance tends to zero as the lag tends to zero; it should be as the lag tends to infinity; affects nothing.
- **Misprint** in wang-stat720 at §6.5, printed p. 101: the source says the quadratic form is the sum over `j` of squared prediction residuals divided by `ν_j`; it should be divided by `ν_{j−1}`, as its determinant formula indicates; affects nothing.
- **Misprint** in wang-stat720 at Remark 5.1, printed p. 66: the source says uniqueness follows from a proposition whose number is left unresolved; it should be Proposition 5.1; affects nothing.
- **Misprint** in wang-stat720 at §5.2, printed p. 67: the source says the norm of a vector is its inner product with itself; it should be the square root of that; affects nothing.

## For the human reviewers

- **Scope.** Both cited sources are lecture notes (Grandell, KTH, undated; Wang, University of South Carolina, 2015). The README names Brockwell–Davis (Springer, 1991) as their main source but gives no locator into it (`TauCetiRoadmap/StationaryTimeSeriesAndLinearPrediction/README.md`, References).
- **Licence.** Grandell's PDF is on a KTH course page (`math.kth.se/matstat/gru/5b1545/ts.pdf`); the host could not be classified as the author's own page, and the README states no licence.
- **Not tested.** Grandell has the largest share of the locators (13 of 21); its text and table of contents could not be read, so wording and arrangement were compared with Wang only.
