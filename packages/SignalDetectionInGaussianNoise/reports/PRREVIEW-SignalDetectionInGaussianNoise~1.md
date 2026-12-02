# Review of SignalDetectionInGaussianNoise (pull request #3425 at c354846)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated formula was recomputed (the two matched-filter probabilities, the equality case of the deflection bound, the area identity on point masses and two-atom laws, the slope and area of the Gaussian ROC, the phase average and maximum, the Rayleigh and Marcum probabilities), and all agree with the README and with `Suggested.lean`. There are three small corrections (a section number in one citation, a hypothesis dropped from an attributed statement, a Mathlib lemma the route of 1.3 re-derives) and three format notes, none blocking. Two sources could not be read, and the human reviewers have two questions on scope and licence.

## C01 — Medlock and Oppenheim's Eq. (7) is in §3, not §2

In 3.1 (README line 270) and in the References (line 622) the slope formula `f₁(γ)/f₀(γ)` is located at "§2, Eq. (7)". In arXiv:2012.08391v1, §2 is the background section and ends with the two forms of the decision region (Eqs. (3)–(4)); Eq. (7) stands in §3, on the optimality of a concave score-threshold ROC (MedlockOppenheim line 95 for the heading of §2, line 127 for the heading of §3, line 167 for Eq. (7)). A reader who opens §2 does not find the equation.

Write "§3, Eq. (7)" in both places. The pull-request description has the same locator ("arXiv:2012.08391v1, §2, Eq. (7)", and "corrected the locator of Medlock–Oppenheim's Eq. (7) (§2)"); it would read "§3" as well.

## C02 — The strict concavity attributed to Medlock and Oppenheim's §1 is stated there for a continuous ROC only

3.1 (README line 271) says that "§1 states that the ROC of likelihood-ratio tests is strictly concave". The source states it for an ROC of likelihood-ratio tests that is assumed continuous (MedlockOppenheim lines 49–53). Without that clause the sentence disagrees with the Check of the same section: at `d = 0` the curve `gaussianROC 0` is the diagonal, which is not strictly concave.

Add the clause: "§1 states that a continuous ROC of likelihood-ratio tests is strictly concave".

## C03 — The route of 1.3 re-derives a Cauchy–Schwarz inequality that Mathlib states for positive definite matrices

The route of 1.3 (README lines 150–157) proves `B(q, b)² ≤ B(q, q) B(b, b)` for `B(a, b) = ⟪a, S b⟫` from the nonnegativity of `B(q − t b, q − t b)`. The pinned Mathlib has this as `Matrix.PosDef.star_dotProduct_mulVec_mul_le` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`, line 678): for positive definite `A`, `(x ⬝ A y)² ≤ (x ⬝ A x)(y ⬝ A y)`. With `A = S`, `x = q`, `y = S⁻¹s` and `S S⁻¹ = 1` it is the inequality half of `sq_inner_le_deflection_sq_mul`. `LinearMap.BilinForm.apply_sq_le_of_symm` (`Mathlib/LinearAlgebra/SesquilinearForm/Basic.lean`, line 801) is the same inequality for a symmetric nonnegative bilinear form, and is what DiscriminantAnalysisAndLogisticRegression 2.1 cites for its route.

The target stays: the form with `S⁻¹` and the equality case are not in Mathlib. The route would name the Mathlib lemma for the inequality, keep its own argument for the equality case, and list the lemma in the `*Needs:*` line of 1.3 and under "From Mathlib".

## N01 — "The open roadmap" in Scope and ownership dates the text

Lines 483–485 call HypothesisTestingExponents, GaussianChannelsAndWaterFilling and PowerSpectraAndWienerKhinchin "the open roadmap …". Naming each roadmap without "open" says the same and stays true after they merge.

## N02 — Two unused type variables and three layer labels in `Suggested.lean`

`variable {Θ X S : Type*}` (line 32) keeps `Θ` and `S` from the definition's original home; only `X` is used. The docstring of `IsStatisticalTest` is labelled 1.2 and those of `matchedFilter` and `deflection` 1.1, while the README introduces all three under Conventions.

## N03 — The module docstring does not say that every headline is stated

One sentence, "every headline theorem of the README is stated here; none is left out as not statable", would let a reader know the file is complete without comparing it with the README.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `rnDeriv_multivariateGaussian_shift` | one coordinate `S = (σ²)`; `ι` empty; `S = 0`, `s ≠ 0` | density quotient `exp(mx/σ² − m²/(2σ²))` = formula; empty: both sides `1`; `S = 0`: `δ_s` vs `δ_0`, not `≪` | holds; `PosDef` needed | none |
| 1.2 `matchedFilter_mostPowerful` | `S = [[1, .6],[.6, 1]]`, `s = (1, −.5)`, `τ = .9`; `s = 0`, `τ = 1` | `d = 1.7002`; simulated 0.2984, 0.8796 vs `Φ(−τ/d) = 0.2983`, `Φ(d − τ/d) = 0.8792`; `s = 0`: `0` vs `Φ(0) = 1/2` | holds; `s ≠ 0` needed | none |
| 1.2 `isGreatest_power_gaussianROC` | `s = 0`; `ι` empty; `S = I` | `gaussianROC 0 α = Φ(−Φ⁻¹(1 − α)) = α`, attained by the constant test `α`; `S = I` gives RandomizedSmoothing 1.2's bound `Φ(Φ⁻¹(α) + ‖s‖)` | holds | none |
| 1.3 `sq_inner_le_deflection_sq_mul` | `S = diag(1, 9)`, `s = (1, 1)`, `q = (9, 1)`, `(1, 0)`; `s = 0` | `100 = (10/9)·90`; `1 < 10/9`; `s = 0`: `0 = 0` for all `q`, only `q = 0` a multiple | holds; `s ≠ 0` needed for the iff | C03 |
| 2.1 `integral_rocCurve` | `μ₀ = μ₁ = δ₀`; `δ₀, δ₁`; `μ₀ = μ₁ = (δ₀ + δ₁)/2`; inner integral for general `y` | curve `α`, area `1/2 = 0 + 1/2`; curve `1`, area `1`; curve `α` on both halves, `1/2 = 1/4 + 1/4`; `F(y−) + μ₀{y}/2` | holds | none |
| 2.1 exact size | `μ₀ = (δ₀ + δ₁)/2`, `α = 1/4` | `t = 1`, `γ = 1/2`, size `0 + 1/2·1/2 = 1/4` | holds | none |
| 3.1 `hasDerivAt_gaussianROC` | `d = −2, 0, 1, 3` at `α = 0.3` | difference quotients 0.047416, 1.000000, 1.024701, 0.053568 vs `exp(dz − d²/2)` 0.047416, 1, 1.024701, 0.053568 | holds | none |
| 3.1 `strictConcaveOn_gaussianROC` | `d = 0`; `d < 0`; `d > 0` | `d = 0`: diagonal, not strict; `d < 0`: slope increasing; `d > 0`: `z` decreasing so slope decreasing, `Φ(d − z) > Φ(−z) = α` | holds; `d > 0` needed | C01, C02 (citation) |
| 3.2 `integral_gaussianROC` | `d = −2, 0, 1, 3` | quadrature 0.07865, 0.50000, 0.76025, 0.98304 vs `Φ(d/√2)` 0.07865, 0.5, 0.76025, 0.98305 | holds | none |
| 4.1 `rnDeriv_randomPhaseLaw` | `a = −1.7`, `(y_c, y_s) = (0.3, −1.1)`; `a = 0` | phase average 0.5149207 vs `exp(−a²/2) I₀(a r)` 0.5149207; `a = 0`: `1` | holds, also for `a < 0` | none |
| 4.2 `isGreatest_phase_likelihoodRatio` | same point; `(3, 4)`, `a = −2` | grid maximum 1.637709 vs `exp(\|a\| r − a²/2)` 1.637709; `exp(8)` at `(cos θ, sin θ) = (−3/5, −4/5)` | holds | none |
| 4.3 `envelopeTest_mostPowerful` | `a = −1.7`, `τ = 1.4`; `τ = 0`; `τ = −1`; `a = 0`, `τ = 1.1` | simulated 0.3746, 0.7427 vs `exp(−τ²/2) = 0.3753`, `marcumQ = 0.7441`; `marcumQ 2 0 = 1.0000`; `τ = −1`: `1` vs `0.607`; 0.54607 both | holds; `τ ≥ 0` needed | none |
| `marcumQ` (definition) | `a = ±1.3`, `b = 0.7` | 0.8970728 for both signs, so the Lean integrand with `I₀(a x)` is the Rice tail for negative `a` too | determines the object | none |
| Worked numbers | Layer 3 and Layer 4 examples | `Φ(1/√2) = 0.76025`, `Φ(3/√2) = 0.98305`, `Φ⁻¹(0.99) = 2.32635`, `√(2 log 100) = 3.03485`, median amplitude `2.86176` | agree with the README | none |

- Source locators checked against the text: 8 (Nowak Lecture 8 §1, §1.3, §3, Example 4; Nowak Lecture 6 Lemma 1; Medlock–Oppenheim §1 and Eq. (7); Schniter's four slides; Allen et al. §IV, Eqs. (4.1)–(4.2)); one wrong (C01).
- Library declarations opened at the pins: 46, all present with the statements the supplier contracts give (for example `ProbabilityTheory.multivariateGaussian`, `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean` line 166; `Real.besselI`, `TauCeti/Analysis/SpecialFunctions/BesselI.lean` line 81; `MeasureTheory.Measure.quantile`, `TauCeti/Probability/Quantile.lean` line 164).
- Cross-roadmap citations resolved on main: MathematicalStatisticsFoundations 1.3, 6.1, 6.2 (the copied definition is identical; `integral_le_of_generalized_neyman_pearson` has the hypotheses the routes use), RandomizedSmoothing 1.2, DiscriminantAnalysisAndLogisticRegression 1.3 and 2.1, StandardDistributions 10.5, MathematicalStatisticsNonparametric 3.3, MathematicalStatisticsAsymptotic 8.3.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SignalDetectionInGaussianNoise/Suggested.lean`: 11 `sorry` warnings, nothing else. The automatic checks all passed.
- Elaborated types compared with the README statements for all 22 declarations: same hypotheses and generality; `quadratureSignal` and `envelope` drop instance binders their types do not need, and no hypothesis is lost.
- One-tactic probe (`simp`, `rfl`, `simp` with the definitions unfolded, `infer_instance`, `norm_num`, `aesop`, `grind`, a split followed by `simp`): none of the 11 theorems closes. All headline theorems of the Summary are stated; none is a stand-in.
- Duplication: no other roadmap, on main or open, states Marcum's function, the ROC area identity, the matched filter or the envelope test; the pinned Tau Ceti has none of the 11 targets.

Overlap check: read MathematicalStatisticsFoundations, StandardDistributions, RandomizedSmoothing (main), GaussianChannelsAndWaterFilling, HypothesisTestingExponents, MathematicalStatisticsAsymptotic, GaussianTailsAndOrthantProbabilities, QuadraticFormsAndMultivariateTests (open) and DiscriminantAnalysisAndLogisticRegression; shared objects: the white-noise shift bound, owner RandomizedSmoothing 1.2, with the coloured-noise form and exact probabilities here; the deflection bound for a sample's scatter matrix, owner DiscriminantAnalysisAndLogisticRegression 2.1, with the form for every positive definite `S` here; the Neyman–Pearson lemma and the definition of a test, owner MathematicalStatisticsFoundations; the Rice law, owner StandardDistributions 10.5. Each is cited in Scope and ownership.

Source independence: 13 passages compared with 5 sources, none shared (longest common run three words); largest share Nowak-ECE830-L8, 6 of 19 locators; contents compared with Nowak-ECE830-L8 (§1 white noise, §2 the noise model, §3 coloured noise): independent. Fawcett2006 and Modiano-1636-L89 could not be read.

Research link: Layer 4's envelope statistic is the phase-maximized matched filter that Allen, Anderson, Brady, Brown and Creighton (2012) use in gravitational-wave searches; Layer 3 states the Gaussian case of the ROC slope and concavity studied by Medlock and Oppenheim (2020). Both rest on the README's references and on the two texts, which were read.

## Not verifiable

- Fawcett, §7, p. 868 and §5, p. 867, Fig. 6 (cited in 2.1): the article is behind the publisher's paywall and no open copy was found; the locator stands uncertified. The theorem of 2.1 is proved in the README and was checked by computation.
- Modiano, Lectures 8 and 9 (cited in 1.3 as a comparison): the course page could not be shown to be an author's own page, so the text was not read; it has been requested. The target of 1.3 is proved in the README and does not rest on it.
- The declarations of facebookresearch/atlas-lean named under "Prior formalization": no copy of that repository was available to this review.

## Source issues

- **Misprint** in Nowak-ECE830-L8 at §3, p. 4 (the log-likelihood ratio): the source says the ratio is of `P₁` to `P₂` and writes the first quadratic form with `Σ`; it should be `P₁` to `P₀` and `Σ⁻¹`; affects nothing.
- **Misprint** in Nowak-ECE830-L8 at §1, p. 1: the source says the second density holds because `W = X − S` under `H₀`, and the expanded log-likelihood has `−2Xᵀ` without `S`; it should be under `H₁`, and `−2XᵀS`; affects nothing.

## For the human reviewers

- **Scope.** Four of the seven references are course notes or slides (Nowak-ECE830-L8, Nowak-ECE830-L6, Modiano-1636-L89, Schniter-EE806) and one is an arXiv preprint (MedlockOppenheim); the refereed ones are Fawcett2006 and FINDCHIRP. No textbook is cited.
- **Licence.** `TauCetiRoadmap/SignalDetectionInGaussianNoise/README.md` lines 492–507 name facebookresearch/atlas-lean (commit f99a5a5dc) as proving forms of 1.2, 1.3 and 2.1; its licence and its statements were not compared with `Suggested.lean`.
