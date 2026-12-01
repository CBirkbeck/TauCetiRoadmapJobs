# Review of SpatialLinearPredictionAndLikelihood (pull request #3386 at 1c27b8a)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false. The six small corrections and the format note of the previous review are all repaired at this head, every numerical Check was recomputed and agrees, the file elaborates with `sorry` as its only warning, and no supplier citation points upward. There is one format note and nothing blocking. As before, none of the eight cited works could be read legally, so no locator was checked against its text; that, the hypotheses of 7.1 that the roadmap strengthened itself, and the reuse of the author's own formalization are left to the human reviewers.

## N01 — The block of 48 `#check` lines pins ubiquitous declarations along with the consumed ones

`Suggested.lean` lines 97–144 pin `fderiv`, `Metric.ball`, `ContDiffOn`, `HasFDerivAt`, `Matrix.fromBlocks`, `Matrix.PosDef` and the like beside the Tau Ceti lemmas the routes consume. A pin earns its line when the declaration could move or change (the Tau Ceti Gaussian lemmas, `Fintype.range_linearCombination`, the Cramér–Wold theorem); the others would break the statements themselves if they changed. The list would read better with only the first kind.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Simple kriging (`affineMSE_eq`, `isBestAffinePredictor_iff`, `…_simpleKriging`) | exponential covariance, sites 0, .3, .7, 1.2, `x₀ = .5`; `ι` empty; `K = (0)` | weights (0, .490164, .490164, 0), variance .197375; intercept penalty .000387; empty `ι`: `c = Eψ`; `K = (0)`: `k = 0` | holds | none |
| 1.1 repeated site | all-ones 2×2 `K`, `ρ = .6`, `k₀ = 1` | `w₁ + w₂ = ρ`; error `1 − .36 = .64` for (.6, 0), (.3, .3), (1.6, −1) | holds | none (earlier C06 repaired) |
| 1.2 Projection (orthogonality, Pythagoras, linearity, `L²` projection) | same configuration; weights `w = k` | `Var Ẑ = .802625`; `k − Kk` = (−1.163, −1.200, −1.151, −1.012); error 2.17772; statement elaborates with no local instance | holds | none (earlier N01 repaired) |
| 1.3 Conditional mean, Gaussian conditioning | competitor `s = E(X\|m)`; `X² − 1` on `X` | `E(X\|m)` is `m`-measurable and in `L²`, so "only if" holds; linear error 2, conditional error 0 | holds | none |
| 2.1 Unbiased prediction | `p = 0`; `f ≡ 1`; `f = (1, t)`, all sites 0, `x₀ = 1` | error mean `(f₀ − Fᵀw)·β − c`; `p = 0`: only `c = 0`; `(1, 1) ∉ span (1, 0)` | holds | none |
| 2.2 Kriging system, solvability, uniqueness | `f = (1, t)` on the configuration; `p = 0`; no unbiased predictor | weights (.008688, .492392, .492842, .006077); `p = 0` gives `Kw = k`; both sides false without unbiasedness | holds | none |
| 2.3 Bordered matrix | `K = diag(1, 0)` with `F = 𝟏` and `F = (1, 0)ᵀ`; empty `ι`, `p = 0` | determinants −1 and 0; empty case: determinant 1, both sides true | holds | none |
| 2.4 Universal kriging closed form | configuration with `f = (1, t)`; `F = 𝟏` | error .197622 = .197375 + .000247; `w·z = f₀·β̂ + k·K⁻¹(z − Fβ̂)` by expansion; GLS row (.36102, .10881, .13898, .39119) | holds | none |
| 2.5 Contrasts | `ε` and `ε + Y`, `Var Y = 1`, `f ≡ 1`; `p = 0` | `cov(error, cᵀZ) = cᵀFμ = 0`; same weights (.00710, .49230, .49290, .00770); `p = 0`: (.00436, .49148, .49184, .00473) | holds | none |
| 2.6 Ordinary kriging | configuration; `ι` empty | weights sum to 1, error .197619, multiplier −.012363; empty `ι` excluded by `Nonempty` | holds | none |
| 3.1 Variogram error identity and system | `γ = 1 − e^{−\|h\|}`; Brownian `\|h\|/2`, sites 0, 1; `λ = (1, 1)` | `μ = .012363`, minimum .197619; Brownian `λ = (½, ½)`, `μ = 0`, value ¼; `λ = (1, 1)`: 0 against ½ | holds | none |
| 3.1 Closed form | `γ = h²/2`, sites 0, 1, 3; `γ = −\|h\|/2`, sites 0, 1 | `det Γ = 9`, `𝟏ᵀΓ⁻¹𝟏 = 0`; non-CND kernel: `𝟏ᵀΓ⁻¹𝟏 = −4`, stationary value −¼, unbounded below | holds | none (earlier C04 repaired) |
| 3.1 Agreement with ordinary kriging | second-order stationary field; `ι` empty | both sides are `Var(ε₀ − ∑λᵢεᵢ)` on `∑λ = 1`; empty `ι`: both sides false | holds | none |
| 3.2 Invariances, exact interpolation | shift 2 with `(1, t)`, `(1, t²)`, `(1, sin t)`; `x₀ = .7` | differences 2·10⁻¹⁶, .02807, .02455; weights `e₃`; uniqueness from `Kv + Fμ = 0`, `Fᵀv = 0` | holds | none |
| 3.3 Dual kriging | exponential kernel, `f = (1, t)`, data (1, −.5, 2, .3) | `wᵀz = z*(x₀)` = .750000 at .5 and −.025774 at 2 | holds | none |
| 3.3 Cubic spline | sites .4, 1.3, 2.1, 3.6, 4.7; no drift; `f ≡ 1`; two sites | bordered determinant 794.3; `∑b = ∑bᵢyᵢ = 0`, `z''` at both ends 10⁻¹⁴; no drift `∑b = .3476`; `f ≡ 1`: ±.4464 | holds | none (earlier C03 repaired) |
| 3.3 Minimum norm | `g(y_j) = ∑ᵢ Kx_{ji}(Kx⁻¹z)ᵢ` | equals `z_j`; `h − g ⟂ g` gives `‖h‖² = ‖g‖² + ‖h − g‖²` | holds | none |
| 4.1 Simple cokriging, monotonicity | 4×4 example; non-injective `e`; no integrability | variances .660201 and .760000; integrands agree pointwise with fibre-summed weights, so no `L²` hypothesis is needed | holds | none (earlier C02 repaired) |
| 4.2 Bayesian kriging, flat-prior limit | `a = 0, 1, 10, 100, 10⁴`; rank-one `F` | means .735246, .747949, .749985, .750000, .750001; variances .197375, .197561, .197621, .197622; rank one → .197619 | holds | none |
| 5.1 Profile likelihood | `n = 1`; `q = 0`; `n = 0` | `det(σ²R) = σ²ⁿ det R` gives the formula; `n = 1`: `σ̂² = 0`, excluded; `n = 0`: `y ∈ range`, excluded | holds | none |
| 5.2 Restricted likelihood | `q = 0`; `q = n`; `S = I₂`, `2I₂`, `y = (0, 2)`; the Check's `y` | `q = 0`: `det(AᵀSA) = det(AᵀA) det S`; `q = n`: both sides 0; −1.34657, −1.19315; 2.212, .553, .4424 | holds | none |
| 6.1 Matheron's estimator | sites 0, 1, 2, 3, 5; data (2, 1, 0, 2, 2); sites 0…4 | `γ̂(1) = 1`, `γ̂(2) = 5/6`; `tr AS = .632121`, `2tr(AS)² = .304265`; CND sum `−4.5 + 6 − .5 = 1` | holds | none |
| 6.2 Generalized linear geostatistical models | Gaussian and Poisson cases; `i = j` | .616060; `e³ − e^{2.68394} + e^{1.25} = 8.93321`; `i = j` forces `v(μᵢ) = 0`, consistent | holds | none |
| 7.1 Quadratic-form limit theorem | `A = V = I`; `A = e₁e₁ᵀ`; `A = 0` | ratios `1/n`, 1, `0/0 = 0`; `A = 0` gives law `δ₀`, excluded by positivity | holds | none |
| 7.1 Mardia–Marshall (`mardia_marshall`) | `V = θI`, `X = 𝟏`; `p = 0`; `q = p = 0`; `Vᵢ = 0` on a subsequence; bounded sizes | information `diag(n/θ, n/2θ²)`; `p = 0`: exact GLS law, covariance `≤ M(XᵀX)⁻¹`; zero row contradicts (iii); bounded sizes excluded | consistent; route's orders of magnitude rechecked block by block | none |
| 7.1 Lattice form | `d = 0`; `cᵢ ≡ 0`; row sums | `d = 0` excluded; `cᵢ ≡ 0` gives `tᵢᵢ = 0`, excluded by (iii); row and column sums `≤ ∑g` | consistent | none |
| Local copies of supplier vocabulary | six definitions against owners on main and at their open revisions | bodies identical in SecondOrderRandomFields and MathematicalStatisticsAsymptotic, on main and at both open heads | agree | none |

- Earlier remarks: C01 (five one-line corollaries removed; 51 theorems remain), C02 (`h'` dropped, "every affine predictor from `Y ∘ e`"), C03 ("at least two sites, pairwise distinct"), C04 ("for `γ` even and conditionally negative definite, as in the previous bullet"), C05 (three pinned inputs named in the contracts), C06 ("with `Var Z(x₀) = 1`"), N01 (range of `Fintype.linearCombination`): all repaired.
- Source locators checked against the text: 0 of about 70 (no cited work could be read legally).
- Library declarations opened at the pins: 9 (Mathlib `tendstoInDistribution_iff_tendstoInDistribution_inner`, `Mathlib/Probability/CramerWold.lean` line 39; Tau Ceti `map_affine_multivariateGaussian`, `Affine.lean` line 73; `condDistrib_multivariateGaussian`, `Conditional/Basic.lean` line 532; `range_toEuclideanLin_toBlocks₂₁_le`, `Block.lean` line 58; `posSemidef_covMatrix` and the trace identity, `Covariance.lean` lines 119, 131; `brouwerFixedPoint_compactConvex_continuousOn`, line 140; `mgf_sum_mul_sq_pi_gaussianReal`, `ChiSquared.lean` line 191; the quadratic-form file); no kriging, variogram or best-predictor declaration exists at either pin.
- Cross-roadmap citations resolved: 14 on main (SecondOrderRandomFields §§1.1, 1.3, 5.1; GaussianLinearModels §§2.2, 2.4, 3.7; MathematicalStatisticsNonparametric §5.8; MathematicalStatisticsAsymptotic §§1.1, 1.2, 1.3, 5.3, 7.3; MathematicalStatisticsFoundations §4.3; KalmanFiltering §§5.2–5.3), unchanged at the two open revisions, and the three open neighbours' sections (ScatteredDataKernelInterpolation 3.3, 3.4, 4.1–4.3; SplinesAndMultiresolution 4.1–4.2; StationaryTimeSeriesAndLinearPrediction 1.1).
- Numerical Checks recomputed: those of Layers 1–7 that state a value (over 45), all agreeing to the digits printed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpatialLinearPredictionAndLikelihood/Suggested.lean` gives 51 `sorry` warnings and nothing else. Elaborated types compared with the README statements for all 79 declarations: `obsCov`, `crossCov` and `designMatrix` drop an unused `[Fintype ι]`; nothing else changes.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, each also after `intros`) on a probe copy: none of the 51 theorems closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the roadmap folder. Headline theorems: all 51 Lean-named headlines of the README are stated; none is declared not statable.

Overlap check: read SecondOrderRandomFields (main and its open revision), GaussianLinearModels, MathematicalStatisticsSemiparametric, GaussianMarkovRandomFieldsAndTheSPDELink, MarkovRandomFieldsAndAutoModels, StationaryTimeSeriesAndLinearPrediction, MathematicalStatisticsAsymptotic (main and its open revision), and the named neighbours ScatteredDataKernelInterpolation, SplinesAndMultiresolution, KalmanFiltering. Kriging, likelihood and variogram estimation are excluded by SecondOrderRandomFields and by GaussianMarkovRandomFieldsAndTheSPDELink and owned here; the Yule–Walker form is owned by StationaryTimeSeriesAndLinearPrediction; unique solvability for conditionally positive definite kernels and the native-space minimal norm (a prose target there) are owned by ScatteredDataKernelInterpolation, and this roadmap keeps two variants with their stated differences (the cubic kernel with linear drift inside its spline theorem; minimum norm in any Mathlib `RKHS`); nothing else shared.

Source independence: 0 passages compared with 0 sources, since no text could be read; largest share Stein 1999 and Gaetan–Guyon 2010, 16 of about 70 locators each; contents not compared with either (tables of contents not read). From the locators alone, 1.1, 1.2 and 2.1–2.5 cite Stein §1.2, §1.3 and §1.5 in that order, an order the dependency of the unknown-trend case on the known-mean case forces; Layers 3–7 draw on five other sources.

Research link: Layers 1, 2 and 5 are the prerequisites of prediction under a misspecified covariance and fixed-domain asymptotics (Stein, 1999), and Layer 7 states the increasing-domain asymptotics of Gaussian maximum likelihood of Mardia and Marshall (1984); rests on the README's summary and its Downstream consumers section.

## Not verifiable

- Mardia–Marshall (1984), Theorems 1–3, pp. 138–140, and the three gaps the README finds in its proof (7.1): the publisher's page refused access (tried again this round by DOI); no other legal copy sought.
- Stein (1999), §§1.2, 1.3, 1.5, pp. 2–9 (1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 2.5, 4.2): paywalled publisher (tried again by DOI).
- Gaetan–Guyon (2010), Propositions 1.9, 1.10, 5.1, Theorem 5.2, Corollary 5.1 (1.1, 2.1, 2.2, 2.4, 5.1, 6.1, 7.1): paywalled publisher.
- Diggle–Ribeiro (2007), Theorems 6.1, 6.2, §§4.1–4.2, 5.4.3, 5.4.5 (1.3, 5.1, 5.2, 6.2), with the README's remarks that Theorem 6.1 omits `E X² < ∞`, Theorem 6.2 the nonsingularity, and that the contrast matrix of §5.4.5 is square: paywalled publisher.
- Cressie (1993), §3.2, pp. 119–122, and (2.4.1)–(2.4.3), pp. 69–71 (3.1, 6.1), with the README's remark that the closed form on p. 122 states neither hypothesis: not readable legally.
- Chilès–Delfiner (2012), (3.2)–(3.3), (3.17)–(3.19), p. 170, §3.4.9, §5.3 (1.1, 2.2, 2.3, 3.1, 3.2, 3.3, 4.1), with the README's remark that the "if and only if" of p. 164 fails in one direction: not readable legally.
- van Lieshout (2019), Theorems 2.2–2.4, §2.10 (1.1, 1.3, 2.4, 2.6), and the Handbook of Spatial Statistics (2010), ch. 6, p. 82 (2.5): not readable legally.
- The truth of `mardia_marshall` and `mardia_marshall_lattice` beyond the degenerate cases and the orders of magnitude of the route: no source states them in this form.

Automatic checks set aside as false positives: the section comment over the block of `#check` lines that pin library declarations was reported as a header with no declaration under it; the `#check` lines are its content.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source could be read legally (seven books and one Biometrika paper). Stein 1999 and Gaetan–Guyon 2010 have the largest share (16 of about 70 locators each); wording and arrangement were compared with neither.
- **Scope.** `mardia_marshall` and `mardia_marshall_lattice` (`Suggested.lean` lines 900, 932) carry hypotheses the roadmap strengthened itself (README lines 865–886); no refereed source states the theorem in this form, and the three gaps attributed to the published proof were not checked.
- **Licence.** Names and statements of `Suggested.lean` (for example `affineMSE`, `IsBLUP`, `isBLUP_iff`, `remlLogLik_iid_lt`, `matheronMatrix_properties`, `latticeBox`) agree with `MSSS/Geostatistics/Kriging.lean`, `Likelihood.lean` and `VariogramEstimation.lean` of `github.com/bjbraams/lean-MSSS` at 6826ba2 (Apache-2.0, by the pull request's author; README lines 1179–1207).
- **Licence.** The roadmap has no source manifest; all eight references are commercial publications cited by locator only.
