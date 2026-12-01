# Review of SpatialLinearPredictionAndLikelihood (pull request #3386 at 67a00c6)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, every numerical Check was recomputed and agrees, the file elaborates with `sorry` as its only warning, and the supplier citations resolve with no upward edge. There are six small corrections (five statements that are one-line corollaries, an unused hypothesis, two README sentences whose hypotheses are looser than the Lean ones, route inputs the supplier contracts do not name, one Check with an unstated variance) and one format note, none blocking. No cited source could be read legally, so no locator was checked against its text; that, and the fact that 7.1 states the Mardia–Marshall theorem under hypotheses the roadmap strengthened itself, is left to the human reviewers.

## C01 — Five statements of `Suggested.lean` follow in one line from another target or from a pinned lemma, so as targets they ask an implementer for nothing

A reader takes each `sorry` for work to be done; these five are done once their parent is. On a probe copy of the file, each of the following closes with one tactic:

- `map_contrast_multivariateGaussian` (5.2, line 710) by `simpa [Matrix.mulVec_mulVec, hA]` from Tau Ceti's `TauCeti.Probability.map_affine_multivariateGaussian` (`TauCeti/Probability/Distributions/Gaussian/Affine.lean`, line 73), with `L = Aᵀ` and `c = 0`;
- `det_borderedMatrix_ne_zero_of_posDef` (2.3, line 382) by one `exact` from `det_borderedMatrix_ne_zero_iff`, since a positive definite `K` has trivial kernel;
- `exists_isUnbiasedPredictor_iff` (2.1, line 336) by `simp [isUnbiasedPredictor_iff x x₀ hε hc]`;
- `isBestAffinePredictor_cokriging_iff` (4.1, line 623) by one `simpa` from `isBestAffinePredictor_iff` applied to the field `(k, t) ↦ Z_k(t)` on `Fin q × T`, which is the route the README gives.

The fifth, `exists_matheronEstimator_not_condNegDef` (6.1, line 820), is the README's Check of 6.1 (sites `0, …, 4`, data `(2, 1, 0, 2, 2)`, coefficients `(−1, 1, −1, 1)`, value `1 > 0`, which I recomputed) with the witness hidden behind `∃`. The smallest repair would be to say in each docstring that the statement is a corollary or a sanity check of the one it follows from, or to keep these as README bullets and Checks only; the first of the five could instead cite the Tau Ceti lemma in the supplier contracts, where it already stands.

## C02 — `IsBestAffinePredictor.affineMSE_le_comp` assumes that the predictor from the subfamily is best, and does not need it

The inequality (4.1, `Suggested.lean` line 613) holds for every `(c', w')`, best or not: extend `w'` by `0` along the injection `e`, so that `affineMSE P Y ψ c' (extension) = affineMSE P (Y ∘ e) ψ c' w'`, and apply the optimality `h` of `(c, w)`. This is the README's own route ("extend the subfamily's weights by `0`"), and it never uses `h'`. Dropping `h'` gives the stronger statement a consumer wants: the best predictor from the family beats every affine predictor from a subfamily.

## C03 — The cubic-spline bullet of 3.3 says "at least two distinct sites", while the Conventions allow repeated sites and the Lean statement assumes all sites distinct

Read with the Conventions ("Sites may repeat", line 99), the sentence at line 548 admits the sites `0, 0, 1`, for which the bordered matrix has two equal rows and is singular; the route also needs all sites distinct, since it concludes `bᵢ = 0` from the jump `12bᵢ` of `g'''` at each site. `Suggested.lean` (line 575) takes `n + 2` sites with `StrictMono y`. Writing "at least two sites, pairwise distinct" in the README makes the two agree.

## C04 — The closed-form bullet of 3.1 lists two hypotheses, and the Lean statement has four

The bullet (line 474) asks that `Γ` be nonsingular and `𝟏ᵀΓ⁻¹𝟏 ≠ 0` and then speaks of "the minimum"; `variogramMSE_closedForm` also assumes `γ` even and conditionally negative definite. Without the last, the formula gives a stationary value that is no minimum: for `γ(h) = −|h|/2`, sites `0, 1` and `x₀ = 1/2`, `Γ` is nonsingular and `𝟏ᵀΓ⁻¹𝟏 = −4`, but on `λ = (t, 1 − t)` the function is `−1/2 + t(1 − t)`, unbounded below. The bullet is true as a continuation of the one before it; "for `γ` as in the previous bullet" would say so, and the remark that Cressie "states neither hypothesis" would then be read correctly.

## C05 — Three inputs of proof routes are pinned declarations that the supplier contracts and the Dependencies lines do not name

An implementer of 7.1 reads "a Brouwer fixed-point argument" (line 876) and "the Cramér–Wold device" (line 872) and finds neither under `## Exact supplier contracts` nor in the Dependencies of Layer 7; likewise "the Woodbury identity" of 4.2 (line 628). All three exist at the pins: `TauCeti.brouwerFixedPoint_compactConvex` and its variants (`TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.lean`, lines 125–159), Mathlib's `tendstoInDistribution_iff_tendstoInDistribution_inner` (`Mathlib/Probability/CramerWold.lean`, line 39) and Mathlib's `Matrix.add_mul_mul_inv_eq_sub` (`Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`, line 614). Naming them in the contracts would close the list of inputs.

## C06 — The Check of 1.1 with two observations at one site gives the mean squared error `1 − ρ²` without fixing `Var Z(x₀)`

At lines 192–195 the error of the best predictor is `k₀ − ρ²`; the stated `1 − ρ² = 0.64` holds for `Var Z(x₀) = 1`, which the Check does not say. Adding "and `Var Z(x₀) = 1`" suffices.

## N01 — `starProjection_span_eq_of_isBestAffinePredictor` carries a `letI` in its statement

The instance is needed (without it the projection onto `span (Set.range …)` does not elaborate), so the statement depends on a local instance a user must reproduce. Taking the span of a `Finset` image, for which Mathlib has the instance `FiniteDimensional.span_finset`, would avoid it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Simple kriging (`affineMSE_eq`, `isBestAffinePredictor_iff`, `…_simpleKriging`) | exponential covariance, sites 0, .3, .7, 1.2, x₀ = .5; `ι` empty; `K = (0)` | weights (0, .49016, .49016, 0), variance .197375; empty `ι`: `c = Eψ`; `K = (0)`: `k = 0`, every `w` best | holds | none |
| 1.1 negative control, no intercept | same configuration | `(1 − 𝟏ᵀK⁻¹k)² = .000387`, sum of weights .98033 | agrees | none |
| 1.1 repeated site | `K` all-ones 2×2, `ρ = .6` | `w₁ + w₂ = ρ`; error `k₀ − ρ²`, equal to .64 only if `k₀ = 1` | holds with `k₀ = 1` | C06 |
| 1.2 Projection (orthogonality, Pythagoras, `L²` projection) | same configuration; weights `w = k` | `Var Ẑ = .802625`; `k − Kk` = (−1.163, −1.200, −1.151, −1.012), error 2.1777; projection needs the `letI` | holds | N01 |
| 1.3 Conditional mean, Gaussian conditioning | `t = E(X\|m)` as competitor; `X² − 1` on `X` | `E(X\|m)` is `m`-measurable and in `L²`, so "only if" holds; non-Gaussian: linear error 2, conditional error 0 | holds | none |
| 2.1 Unbiased prediction | `p = 0`; `f ≡ 1`; `f = (1, t)`, all sites 0, `x₀ = 1` | error mean `(f₀ − Fᵀw)·β − c`; `p = 0`: only `c = 0`; `(1, 1) ∉ span (1, 0)` | holds | C01 (existence form) |
| 2.2 Kriging system, solvability, uniqueness | `f = (1, t)` on the configuration; `p = 0`; no unbiased predictor | weights (.00869, .49239, .49284, .00608); `p = 0` gives `Kw = k`; both sides false without unbiasedness | holds | none |
| 2.3 Bordered matrix | `K = diag(1, 0)`, `F = 𝟏`; `F = (1, 0)ᵀ`; `ι` empty with `p = 0, 1` | determinants −1 and 0; empty: 1 (both sides true) and 0 (`F.mulVec` not injective) | holds | C01 (positive definite corollary) |
| 2.4 Universal kriging closed form | configuration with `f = (1, t)`; `p = 0`; `F = (𝟏, 𝟏)` | `Fᵀw = f₀`; error .197622 = .197375 + .000247; `glsMatrix·F = 1`; rank-deficient `F` returns `K⁻¹k` | holds | none |
| 2.5 Contrasts | `ε` and `ε + Y`, `Var Y = 1`, `f ≡ 1`; `p = 0` | `cov(error, cᵀZ) = cᵀFμ = 0`; same weights (.00710, .49230, .49290, .00770); `p = 0`: (.00436, .49148, .49184, .00473) | holds | none |
| 2.6 Ordinary kriging | configuration; `ι` empty | weights sum to 1, error .197619, multiplier −.012363; empty `ι` excluded by `Nonempty` | holds | none |
| 3.1 Kriging with a variogram (error identity, system) | `γ = 1 − e^{−\|h\|}`; Brownian `\|h\|/2`, sites 0, 1; `λ = (1, 1)`; `γ + .7` | `μ = .012363`, minimum .197619; Brownian `λ = (½, ½)`, `μ = 0`, value ¼; `λ = (1, 1)`: 0 against ½; shift 3·10⁻¹⁶ | holds | none |
| 3.1 closed form | `γ = h²/2`, sites 0, 1, 3; `γ = −\|h\|/2`, sites 0, 1 | `det Γ = 9`, `𝟏ᵀΓ⁻¹𝟏 = 0`; non-CND kernel: `−½ + t(1 − t)` unbounded below | Lean holds; README bullet needs context | C04 |
| 3.1 agreement with ordinary kriging | second-order stationary field; `ι` empty | on `∑λ = 1` both sides are `Var(ε₀ − ∑λᵢεᵢ)`; empty `ι`: both sides false | holds | none |
| 3.2 Invariances, exact interpolation | scale 3; shift 2 with `(1, t)`, `(1, t²)`, `(1, sin t)`; `x₀ = .7` | differences 3·10⁻¹⁶, 1·10⁻¹⁶, .0281, .0245; weights `e₃` | holds | none |
| 3.3 Dual kriging | exponential kernel, `f = (1, t)`, data (1, −.5, 2, .3) | `wᵀz = z*(x₀)` = .750000 at .5 and −.025774 at 2 | holds | none |
| 3.3 Cubic spline | sites .4, 1.3, 2.1, 3.6, 4.7; no drift; `f ≡ 1`; sites 0, 0, 1 | determinant 794.3; difference from natural spline 4·10⁻¹⁴; second differences outside hull 10⁻¹⁴; `∑b = .348`; `z''` = ±.446; repeated site: equal rows | holds for distinct sites | C03 |
| 3.3 Minimum norm | `g(y_j) = ∑ᵢ Kx_{ji}(Kx⁻¹z)ᵢ` | equals `z_j`; `h − g ⟂ g` gives `‖h‖² = ‖g‖² + ‖h − g‖²` | holds | none |
| 4.1 Simple cokriging, monotonicity | 4×4 example; competitor not best | variances .6602 and .7600; inequality holds for arbitrary `(c', w')` | holds | C01, C02 |
| 4.2 Bayesian kriging, flat-prior limit | `a = 0, 1, 10, 100`; rank-one `F` | means .73525, .74795, .74999, .75000 → .750000; variances .197375, .197561, .197621, .197622; rank one → .197619 | holds | none |
| 5.1 Profile likelihood | `n = 1`, `X = (1)`; formula for `det(σ²R)` | `log det(σ²R) = n log σ² + log det R` gives the profile formula; `n = 1`: `σ̂² = 0`, excluded | holds | none |
| 5.2 Restricted likelihood | `q = n`; `S = I₂`, `2I₂`, `y = (0, 2)`; `y` of the Check | `q = n`: both sides 0; values −1.34657, −1.19315; `R = 2.212`, `R/4 = .553`, `R/5 = .4424` | holds | C01 (contrast law) |
| 6.1 Matheron's estimator | sites 0, 1, 2, 3, 5; data (2, 1, 0, 2, 2); sites 0…4 | `\|N(1)\| = 3`, `γ̂(1) = 1`, `γ̂(2) = 5/6`; `tr AS = .63212`, `2tr(AS)² = .30427`; CND sum `−4.5 + 6 − .5 = 1` | holds | C01 (counterexample) |
| 6.2 Generalized linear geostatistical models | Gaussian and Poisson cases; `i = j` | .61606; `e³ − e^{2.684} + e^{1.25} = 8.933`; `i = j` excluded by hypothesis | holds | none |
| 7.1 Quadratic-form limit theorem | `A = V = I`; `A = e₁e₁ᵀ`; `A = 0` | ratios `1/n`, 1, `0/0 = 0`; fourth-moment sum `≤ C max λ²/∑λ²` | holds; `hpos` needed | none |
| 7.1 Mardia–Marshall (`mardia_marshall`) | `V = θI`, `X = 𝟏`; `Vᵢ = 0`; `p = 0`; `κ n = Fin 1` | information `diag(n/θ, n/2θ²)`; `Vᵢ = 0` passes (ii) since `0⁻¹ = 0`, fails (iii) (zero row); one site: no root | consistent; orders of magnitude of the route checked | C05 |
| 7.1 Lattice form | `d = 0`; `cᵢ ≡ 0` | `d = 0`: one point, excluded; row sums `≤ ∑g`; `cᵢ ≡ 0` excluded by (iii) | consistent | none |
| Local copies of supplier vocabulary | six definitions against their owners on main | identical bodies in SecondOrderRandomFields (`Suggested.lean` lines 114, 155, 165, 171, 667) and MathematicalStatisticsAsymptotic (line 99) | agree | none |

- Source locators checked against the text: 0 of 70 (no cited work could be read legally).
- Library declarations opened at the pins: 11 (Mathlib `multivariateGaussian` and `multivariateGaussian_of_not_posSemidef`, `TendstoInDistribution`, `RKHS`, `RKHS.kerFun`, `FiniteDimensional.span_finset`, `tendstoInDistribution_iff_tendstoInDistribution_inner`, `Matrix.add_mul_mul_inv_eq_sub`; Tau Ceti `map_affine_multivariateGaussian`, `multivariateGaussianPDFReal`, `brouwerFixedPoint_compactConvex`).
- Cross-roadmap citations resolved: 14 (SecondOrderRandomFields §§1.1, 1.3, 5.1; GaussianLinearModels §§2.2, 2.4, 3.7; MathematicalStatisticsNonparametric §5.8; MathematicalStatisticsAsymptotic §§1.1, 1.2, 1.3, 5.3, 7.3; MathematicalStatisticsFoundations §4.3; KalmanFiltering §§5.2–5.3), and the three open neighbours' sections (ScatteredDataKernelInterpolation 3.3, 3.4, 4.1–4.3; SplinesAndMultiresolution 4.1–4.2; StationaryTimeSeriesAndLinearPrediction 1.1).
- Numerical Checks recomputed: those of Layers 1–6 (over 40 values), all agreeing to the digits printed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpatialLinearPredictionAndLikelihood/Suggested.lean` gives 56 `sorry` warnings and nothing else; pins Mathlib 1b1ccf4, Tau Ceti 2fd255d. Elaborated types compared with the README statements for all 84 declarations: `obsCov`, `crossCov` and `designMatrix` drop an unused `[Fintype ι]`, nothing else changes.
- One-tactic probes: 7 run on probe copies; 4 statements closed (C01); the zero-error conjunct of `isBestAffinePredictor_single` closes by `simp`; the pointwise conjunct of `dualKriging_isMinOn_norm` does not; 1 showed the `letI` is needed (N01).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the roadmap folder.
- Headline theorems: all 56 Lean-named headlines of the README are stated; none is declared not statable.

Overlap check: read SecondOrderRandomFields (main and its open revision), GaussianLinearModels, MathematicalStatisticsSemiparametric, GaussianMarkovRandomFieldsAndTheSPDELink, MarkovRandomFieldsAndAutoModels, StationaryTimeSeriesAndLinearPrediction, GaussianFieldsSupremaAndExcursions, and the named neighbours ScatteredDataKernelInterpolation, SplinesAndMultiresolution, KalmanFiltering; kriging, likelihood and variogram estimation are excluded by SecondOrderRandomFields' scope and owned here; the Yule–Walker form is owned by StationaryTimeSeriesAndLinearPrediction; unique solvability for conditionally positive definite kernels and the native-space minimal norm are owned by ScatteredDataKernelInterpolation, and this roadmap keeps two variants with their stated differences (the cubic kernel with linear drift as a conjunct of its spline theorem, minimum norm in any Mathlib `RKHS`); nothing else shared.

Source independence: 0 passages compared with 0 sources, since no text could be read; largest share Stein 1999 and Gaetan–Guyon 2010, 16 of 70 locators each; contents not compared with either (tables of contents not read). From the locators alone, 1.1, 1.2 and 2.1–2.5 cite Stein §1.2, §1.3 and §1.5 in that order, an order the dependency of the unknown-trend case on the known-mean case forces; Layers 3–7 draw on five other sources.

Research link: Layers 1, 2 and 5 are the prerequisites of prediction under a misspecified covariance and fixed-domain asymptotics (Stein, 1999), and Layer 7 states the increasing-domain asymptotics of Gaussian maximum likelihood of Mardia and Marshall (1984); rests on the README's summary and its Downstream consumers section.

## Not verifiable

- Mardia–Marshall (1984), Theorems 1–3, pp. 138–140, and the three gaps the README finds in its proof (7.1): the publisher's page refused access; no other legal copy sought.
- Stein (1999), §§1.2, 1.3, 1.5, pp. 2–9 (1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 2.5, 4.2): paywalled publisher.
- Gaetan–Guyon (2010), Propositions 1.9, 1.10, 5.1, Theorem 5.2, Corollary 5.1 (1.1, 2.1, 2.2, 2.4, 5.1, 6.1, 7.1): paywalled publisher.
- Diggle–Ribeiro (2007), Theorems 6.1, 6.2, §§4.1–4.2, 5.4.3, 5.4.5 (1.3, 5.1, 5.2, 6.2), with the README's remarks that Theorem 6.1 omits `E X² < ∞`, Theorem 6.2 the nonsingularity, and that the contrast matrix of §5.4.5 is square: paywalled publisher.
- Cressie (1993), §3.2, pp. 119–122, and (2.4.1)–(2.4.3), pp. 69–71 (3.1, 6.1), with the README's remark that the closed form on p. 122 states neither hypothesis: publisher's page refused access.
- Chilès–Delfiner (2012), (3.2)–(3.3), (3.17)–(3.19), p. 170, §3.4.9, §5.3 (1.1, 2.2, 2.3, 3.1, 3.3, 4.1), with the README's remark that the "if and only if" of p. 164 fails in one direction: publisher's page refused access.
- van Lieshout (2019), Theorems 2.2–2.4, §2.10 (1.1, 1.3, 2.4, 2.6), and the Handbook of Spatial Statistics (2010), ch. 6, p. 82 (2.5): publisher's host not open.
- The truth of `mardia_marshall` and `mardia_marshall_lattice` beyond the degenerate cases and the orders of magnitude of the route: no source states them in this form.

Automatic checks set aside as false positives: the section comment over the block of `#check` lines that pin library declarations was reported as a header with no declaration under it; the block of `#check` lines is its content.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited source could be read legally (seven books and one Biometrika paper, all behind publishers' walls). Stein 1999 and Gaetan–Guyon 2010 have the largest share (16 of 70 locators each); wording and arrangement were compared with neither.
- **Scope.** `mardia_marshall` and `mardia_marshall_lattice` (`Suggested.lean` lines 934, 966) carry hypotheses the roadmap strengthened itself (README lines 846–867); no refereed source is cited for the theorem in this form, and the three gaps it attributes to the published proof were not checked.
- **Licence.** README lines 1143–1169 say parts of Layers 1, 2, 5, 6 and 7 are formalised in `MSSS/Geostatistics/` of `github.com/bjbraams/lean-MSSS` (commit 6826ba2, Apache-2.0, by the pull request's author); the Lean statements were not compared with that repository.
- **Licence.** The roadmap has no source manifest; all eight references are commercial publications cited by locator only.
