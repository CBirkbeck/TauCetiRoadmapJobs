# Review of SignalDetectionInGaussianNoise (pull request #3425 at 4a0b608)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 29 lines changed since `c354846`; the previous report had no finding, and its three small corrections and three format notes are all taken up correctly (the locator of Medlock–Oppenheim's Eq. (7), the continuity clause in the attributed concavity statement, the Mathlib Cauchy–Schwarz lemma in the route of 1.3, the wording of the scope bullet, the docstring labels and the completeness sentence). The new Mathlib citation was opened at the pin and instantiated; it gives the inequality of 1.3 as the README says. Two format notes remain, none blocking; the two questions for the human reviewers stand.

## N01 — Two docstring lines of `Suggested.lean` now exceed 100 characters, and two type variables are still unused

The relabelled docstrings of `IsStatisticalTest` (line 35, 102 characters) and `deflection` (line 51, 101 characters) are over the usual line limit; a line break after the label fixes both. `variable {Θ X S : Type*}` (line 32) still carries `Θ` and `S`, which nothing uses.

## N02 — One sentence of the pull-request description has lost its verb

"The review the description of the atlas-lean deflection credit, added DiscriminantAnalysisAndLogisticRegression …" would read "The review corrected the description of …" (or whichever verb is meant).

## Previous findings

- none: the previous report (of `c354846`) had no finding (no R-numbered remark). Its other remarks at this head:
- C01 — repaired: "Oppenheim, §3, Eq. (7): the slope of the ROC of a threshold test at threshold `γ` is `f₁(γ)/f₀(γ)`" (3.1), and "§1, §3, Eq. (7)" in the References; the description says §3 as well.
- C02 — repaired: "§1 states that a continuous ROC of likelihood-ratio tests is strictly concave" (3.1).
- C03 — repaired: "Mathlib states this inequality for positive definite matrices as `Matrix.PosDef.star_dotProduct_mulVec_mul_le` (with `A = S`, `x = q`, `y = S⁻¹s`), so only the equality case needs the argument with `t`"; the lemma is in the `*Needs:*` line and under "From Mathlib".
- N01 — repaired: the scope bullet names the three roadmaps without "open".
- N02 — partly repaired: the three docstrings are labelled "Conventions"; `Θ` and `S` remain (N01 above).
- N03 — repaired: "Every headline theorem of the README is stated here; none is left out as not statable."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 `sq_inner_le_deflection_sq_mul`, through the newly cited `Matrix.PosDef.star_dotProduct_mulVec_mul_le` with `A = S`, `x = q`, `y = S⁻¹s` | `S = diag(1, 9)`, `s = (1, 1)`, `q = (9, 1)` and `(1, 0)`; `S = [[1, .6],[.6, 1]]`, `s = (1, −.5)`, `q = (1, 0)`; `s = 0` | `x⬝Ay = ⟪q, s⟫ = 10`, `x⬝Ax = 90`, `y⬝Ay = 10/9`: `100 ≤ 100`; `1 ≤ 10/9`; `y = (2.03125, −1.71875)`, `1 ≤ 2.890625`; `y = 0`: `0 ≤ 0` | the lemma is the inequality half; the equality case is not in it | none |
| 3.1 `strictConcaveOn_gaussianROC` against the reworded attribution | `d = 0`; `d > 0` | `gaussianROC 0 α = α`: continuous, not strictly concave, excluded by `d > 0`; the attributed sentence now carries the source's continuity clause | theorem and Check agree; the source's sentence is recorded under Source issues | none |
| Contract line for the Mathlib lemma | statement at the pin over `ℝ` | pin: `star (star x ⬝ᵥ A *ᵥ y) * (star x ⬝ᵥ A *ᵥ y) ≤ (star x ⬝ᵥ A *ᵥ x) * (star y ⬝ᵥ A *ᵥ y)`; over `ℝ` `star` is the identity, giving the README's form | agrees | none |

The rows for the untouched statements stand as in the previous review, of `c354846`; the diff changes no Lean statement (three docstring labels and one docstring sentence only).

- Source locators checked against the text: 2 (MedlockOppenheim line 127 for the heading of §3 and line 167 for Eq. (7); lines 49–53 for the continuity clause of §1); both now right.
- Library declarations opened at the pin: 1 new, `Matrix.PosDef.star_dotProduct_mulVec_mul_le` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean`, line 678), hypotheses `A.PosDef` over an ordered commutative star ring; the others stand as in the previous review.
- Cross-roadmap citations in the changed scope bullet: GaussianChannelsAndWaterFilling's exclusion of the matched filter read at its open head (its README line 460); no citation found nowhere; no id cited here is dropped by an open pull request.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SignalDetectionInGaussianNoise/Suggested.lean`: 11 `sorry` warnings, nothing else. The automatic checks all passed.
- Headline theorems and padding: unchanged since the previous review (no statement changed); the docstring's new sentence that every headline is stated agrees with the 11 theorems of the file.
- The pull request's text: the title and description agree with this head (a new roadmap, 11 theorems, 11 definitions, §3 for Eq. (7)); no change outside the folder.
- Duplication: a search of the open roadmap heads and main for the matched filter and Marcum's function finds this roadmap and the exclusion in GaussianChannelsAndWaterFilling only.

Overlap check: read MathematicalStatisticsFoundations, StandardDistributions, RandomizedSmoothing (main), GaussianChannelsAndWaterFilling, HypothesisTestingExponents, MathematicalStatisticsAsymptotic, GaussianTailsAndOrthantProbabilities, QuadraticFormsAndMultivariateTests (open) and DiscriminantAnalysisAndLogisticRegression, as in the previous review, with the changed scope bullet checked again at this head; shared objects: the white-noise shift bound, owner RandomizedSmoothing 1.2; the deflection bound for a sample's scatter matrix, owner DiscriminantAnalysisAndLogisticRegression 2.1; the Neyman–Pearson lemma and the definition of a test, owner MathematicalStatisticsFoundations; the Rice law, owner StandardDistributions 10.5. Each is cited in Scope and ownership.

Source independence: changed passages only: 3 passages compared with 1 source (MedlockOppenheim), none shared (longest common run four words, "ROC of likelihood-ratio tests" being forced by the subject); largest share Nowak-ECE830-L8, 6 of 19 locators; no layer added, removed or reordered, so the contents comparison stands as before: independent. Fawcett2006 and Modiano-1636-L89 could not be read.

Research link: Layer 4's envelope statistic is the phase-maximized matched filter that Allen, Anderson, Brady, Brown and Creighton (2012) use in gravitational-wave searches; Layer 3 states the Gaussian case of the ROC slope and concavity studied by Medlock and Oppenheim (2020). Both rest on the README's references and on the two texts, which were read.

## Not verifiable

- Fawcett, §7, p. 868 and §5, p. 867, Fig. 6 (cited in 2.1): behind the publisher's paywall; the locator stands uncertified. The theorem of 2.1 is proved in the README.
- Modiano, Lectures 8 and 9 (cited in 1.3 as a comparison): no legally readable copy was available to this review. The target of 1.3 is proved in the README and does not rest on it.
- The declarations of facebookresearch/atlas-lean named under "Prior formalization": no copy of that repository was available to this review.

## Source issues

- **Error** in MedlockOppenheim at §1, p. 1 (first paragraph): the source says a continuous ROC of likelihood-ratio tests on any pair of densities must be strictly concave; it should be concave, strictly when the likelihood ratio has no atoms (identical laws give the diagonal); affects nothing.
- **Misprint** in Nowak-ECE830-L8 at §3, p. 4 (the log-likelihood ratio): the source says the ratio is of `P₁` to `P₂` and writes the first quadratic form with `Σ`; it should be `P₁` to `P₀` and `Σ⁻¹`; affects nothing.
- **Misprint** in Nowak-ECE830-L8 at §1, p. 1: the source says the second density holds because `W = X − S` under `H₀`, and the expanded log-likelihood has `−2Xᵀ` without `S`; it should be under `H₁`, and `−2XᵀS`; affects nothing.

## For the human reviewers

- **Scope.** Four of the seven references are course notes or slides (Nowak-ECE830-L8, Nowak-ECE830-L6, Modiano-1636-L89, Schniter-EE806) and one is an arXiv preprint (MedlockOppenheim); the refereed ones are Fawcett2006 and FINDCHIRP. No textbook is cited.
- **Licence.** `TauCetiRoadmap/SignalDetectionInGaussianNoise/README.md`, under "Prior formalization" in Scope and ownership, names facebookresearch/atlas-lean (commit f99a5a5dc) as proving forms of 1.2, 1.3 and 2.1; its licence and its statements were not compared with `Suggested.lean`.
