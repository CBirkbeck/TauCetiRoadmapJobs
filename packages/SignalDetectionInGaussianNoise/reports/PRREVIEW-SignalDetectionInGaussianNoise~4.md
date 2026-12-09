# Review of SignalDetectionInGaussianNoise (pull request #3425 at 063bbb5)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 6 lines changed since `4a0b608`, which follow the new library pins: the two Tau Ceti file paths in the supplier contracts and the one import of `Suggested.lean` now name the modules `Erf/Basic` and `Bessel/I`, and both hold the cited declarations with the statements the README gives. The file elaborates with its 11 `sorry` warnings only. Two format notes carried from the previous review remain, none blocking; the two questions for the human reviewers stand.

## N01 — Two docstring lines of `Suggested.lean` exceed 100 characters, and two type variables are unused

The docstrings of `IsStatisticalTest` (line 35, 102 characters) and `deflection` (line 51, 101 characters) are over the usual line limit; a line break after the label fixes both. `variable {Θ X S : Type*}` (line 33) carries `Θ` and `S`, which nothing uses.

## N02 — One sentence of the pull-request description has lost its verb

"The review the description of the atlas-lean deflection credit, added DiscriminantAnalysisAndLogisticRegression …" would read "The review corrected the description of …" (or whichever verb is meant).

## Previous findings

- none: the previous report (of `4a0b608`) had no finding (no R-numbered remark). Its other remarks at this head:
- N01 — not repaired: lines 35 and 51 of `Suggested.lean` are 102 and 101 characters; `variable {Θ X S : Type*}` is unchanged (N01 above).
- N02 — not repaired: "The review the description of the atlas-lean deflection credit, added …" is still in the description (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract line for `Real.integral_exp_mul_cos_mul_cos` and `Real.besselI_zero` (`TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`), used by 4.1 | `n = 0, κ = 0`; `n = 0, κ = 1`; `n = 1, κ = 0` | `∫ 1 = 2π = 2π·I₀(0)`, `I₀(0) = 1`; `2π·I₀(1) = 2π·1.26607 = 7.9549`; `∫ cos θ = 0 = 2π·I₁(0)`, `I₁(0) = 0` | pin states `∫ θ in -π..π, exp(κ cos θ) cos(nθ) = 2π besselI n κ`; agrees with the README | none |
| Contract line for `Real.hasDerivAt_besselI` (same file) | `ν = 0`, `x ≠ 0`; `x = 0` | pin: derivative `besselI (ν+1) x + ν/x · besselI ν x` under `x ≠ 0`; at `ν = 0` gives `I₀' = I₁`; `x = 0` excluded on both sides | agrees | none |
| Contract line for `Real.hasDerivAt_erfInv` (`TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean`), used by 3.1 | `y = 0`; `y = ±1` | pin: `√π/2 · exp(erfInv(y)²)` for `y ∈ Ioo (-1) 1`; at `0`: `√π/2 = 0.8862 = 1/erf′(0) = 1/(2/√π)`; endpoints excluded on both sides | agrees | none |

The rows for the untouched statements stand as in the previous review, of `4a0b608`; the diff changes no Lean statement (one import line only).

- Source locators checked against the text: 0; the changed passages carry no source locator, so no target of the seeded sample falls in them.
- Library declarations opened at the pin: 8 in the two renamed files (`Real.hasDerivAt_erfInv`, in the root `Real` namespace of `Erf/Basic.lean`; `Real.besselI`, `besselI_zero`, `besselI_pos`, `hasDerivAt_besselI`, `continuous_besselI_natCast`, `hasSum_besselI_natCast`, `integral_exp_mul_cos_mul_cos` in `Bessel/I.lean`); the 17 other names of "From Tau Ceti" were found again in their cited files, and all 25 library file paths the README names exist at the pins.
- Cross-roadmap citations: none in the changed passages; no citation of the README is found nowhere, no open pull request changes this roadmap or drops an id it cites, and main has no folder of this name.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SignalDetectionInGaussianNoise/Suggested.lean`: 11 `sorry` warnings, nothing else. The automatic checks all passed (a note on the bare `import Mathlib`, not raised).
- The pull request's text: agrees with this head (a new roadmap, 11 theorems, 11 definitions, three Tau Ceti modules described by subject, not by path); the head changes nothing outside the folder against the base.
- Headline theorems and padding: unchanged since the previous review (no statement changed).

Overlap check: read MathematicalStatisticsFoundations, RandomizedSmoothing, DiscriminantAnalysisAndLogisticRegression (main), GaussianChannelsAndWaterFilling, HypothesisTestingExponents, CircularDataInference, MathematicalStatisticsNonparametric (open), as in the previous review; the change touches no owned object. Shared objects and owners stand: the white-noise shift bound, RandomizedSmoothing 1.2; the deflection bound for a sample's scatter matrix, DiscriminantAnalysisAndLogisticRegression 2.1; the Neyman–Pearson lemma and the definition of a test, MathematicalStatisticsFoundations; the Rice law, StandardDistributions 10.5. Each is cited in Scope and ownership.

Source independence: changed passages only: 3 changed lines compared with 0 sources (they are two library file paths and one import, with no prose from a source), none shared; largest share Nowak-ECE830-L8, 6 of 19 locators; no layer added, removed or reordered, so the contents comparison stands as before: independent. Fawcett2006 and Modiano-1636-L89 could not be read.

Research link: Layer 4's envelope statistic is the phase-maximized matched filter that Allen, Anderson, Brady, Brown and Creighton (2012) use in gravitational-wave searches; Layer 3 states the Gaussian case of the ROC slope and concavity studied by Medlock and Oppenheim (2020). Both rest on the README's references and on the two texts, which were read.

## Not verifiable

- Fawcett, §7, p. 868 and §5, p. 867, Fig. 6 (cited in 2.1): behind the publisher's paywall; the locator stands uncertified. The theorem of 2.1 is proved in the README.
- Modiano, Lectures 8 and 9 (cited in 1.3 as a comparison): no legally readable copy was available to this review. The target of 1.3 is proved in the README and does not rest on it.
- The declarations of facebookresearch/atlas-lean named under "Prior formalization": no copy of that repository was available to this review.

## Source issues

- none

## For the human reviewers

- **Scope.** Four of the seven references are course notes or slides (Nowak-ECE830-L8, Nowak-ECE830-L6, Modiano-1636-L89, Schniter-EE806) and one is an arXiv preprint (MedlockOppenheim); the refereed ones are Fawcett2006 and FINDCHIRP. No textbook is cited.
- **Licence.** `TauCetiRoadmap/SignalDetectionInGaussianNoise/README.md`, under "Prior formalization" in Scope and ownership, names facebookresearch/atlas-lean (commit f99a5a5dc) as proving forms of 1.2, 1.3 and 2.1; its licence and its statements were not compared with `Suggested.lean`.
