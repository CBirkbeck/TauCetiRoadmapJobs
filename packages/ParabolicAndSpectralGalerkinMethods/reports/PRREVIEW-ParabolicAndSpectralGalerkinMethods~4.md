# Review of ParabolicAndSpectralGalerkinMethods (pull request #3259 at e3044b4)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one small correction of the previous review is repaired: the Ern–Guermond comparison in 1.3 now states the step restriction through their time scale, spelled out as twice the squared norm of `ι` over the coercivity constant, which is what the source has at Theorem 67.9. There are no small corrections and no format notes. Four of the five books still cannot be read legally, so their printed locators and the defects attributed to Shen–Tang–Wang are left to the human reviewers, with one licence point.

## Previous findings

- C01 — repaired: "for `k` at most half of their time scale (twice the squared norm of `ι : V →L[ℝ] H` divided by the coercivity constant of `a`)"; the symbol `ρ` now denotes only the Ritz defect in the README.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3 Ern–Guermond comparison (changed sentence) | text at EG3 lines 6646–6652, 6188–6191, 5762–5765; units; heat equation on `(0, π)` with `‖v‖_V = ‖v'‖` | source: time scale `2 ι²/α`, `ι` the operator norm of `V ↪ L`, step `≤ 1/2` of it; `a(v,v) ≥ (α/ι²)‖v‖_L²`, so `ι²/α` is a time; `ι = 1`, `α = 1`, scale `2`, decay `e^{-t/4}` in (67.15), weaker than `e^{-t}` | described correctly | none |
| 1.3 `backwardEuler_error_le` (cited by the changed text; statement untouched) | `n = 0`; `k`-restriction | left `‖ι(U⁰ − u(0))‖`, right `‖ι(U⁰ − Ru 0)‖ + ‖ι(Ru 0 − u 0)‖`, triangle inequality; the Lean statement has `0 < k` only, so the restriction belongs to the compared variant, as the sentence says | consistent | none |

The rows for the untouched statements stand as in the previous review, of `fe2bce1`.

- Source locators checked against the text: 2 (Ern–Guermond III Theorem 67.9 with (67.15) at EG3 lines 6646–6653; the definition of the time scale at EG3 lines 6188–6191 and 5762–5765); both agree with the changed sentence.
- `ρ` in the README at this head: lines 51–52, 167–168, 286–298, 315, 324, each the Ritz defect or the right-hand side of the error equation of 3.1; no remaining use for the time scale.
- The diff changes no Lean statement, no section number, no supplier citation and no file outside the folder.
- Elaboration of `Suggested.lean` at the pins: no error, 37 `sorry` warnings, no other warning.
- Dependency check: `depcheck: 41 roadmaps, 344 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Title and description read against this head: the change touches nothing they describe (suppliers, counts of headlines and `sorry`, the Shen–Tang–Wang remarks); they stand.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms, PolynomialInterpolationAndBestApproximation; ownership as in the previous review (trigonometric truncation and interpolation shared with FastAndNonequispacedFourierTransforms §§5.2–5.3, which owns the band `−N ≤ k < N` with integer orders, this roadmap the symmetric truncation with real orders; Céa, Aubin–Nitsche, Strang and `HasAdjointH2Regularity` owned by GalerkinMethodsAndLagrangeFiniteElements and cited; the maximum-norm Bernstein inequality owned by PolynomialInterpolationAndBestApproximation §4.1 and cited); the change bears on none of it.

Source independence: changed passages only; 1 passage compared with 1 source (EG3), none shared (the sentence paraphrases a formula; longest shared run 3 words); largest share Thomée, 43 of 83 mentions of a source by name; its text and table of contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–4 are the standard a priori theory of Thomée (2006) and Ern–Guermond (2021) for parabolic Galerkin methods; Layers 5–7 the spectral approximation theory of Shen–Tang–Wang (2011) and Canuto et al. (2006); the README names reduced-order models, parallel-in-time and Radau IIA methods as users. Rests on the README.

## Not verifiable

- Thomée, every locator: no legal copy found.
- Shen–Tang–Wang, Canuto et al. and Bartels, every locator, and the defects the README attributes to Shen–Tang–Wang: paywalled.
- Ern–Guermond III, printed page 153 of the Springer volume: the open text has other page numbers, as the References say.

## Source issues

- none

## For the human reviewers

- **Not tested.** Thomée (2006), the source with the largest share of locators, and Shen–Tang–Wang (2011) could not be read: wording and arrangement were not compared with either.
- **Licence.** README "Prior formalization" says `IsDGHeatStep` has the same definition as in `NASC/TimeDependentGalerkin.lean` of github.com/bjbraams/lean-NASC (the pull request author's repository); its licence was not read.
- **Source errata.** README Conventions and 5.2, and the description, assert four defects in Shen–Tang–Wang (the constant of Theorem 2.2; `m`-independence in Theorems 3.38, 3.44, 4.1); none could be checked against the book.
