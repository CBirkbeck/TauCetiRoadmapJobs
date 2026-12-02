# Review of ParabolicAndSpectralGalerkinMethods (pull request #3259 at d0d86da)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change does two things, and both are correct: the time terms of the three θ-scheme bounds in `Suggested.lean` are now parenthesised so that each integral ends where the README's formula ends it (the new Check of 1.3 computes two instances that separate the two readings, and both recompute), and the two Jacobi facts that ZerosOfOrthogonalPolynomials §1.3 owns on main are cited from there instead of being stated a second time. There is one format note, not blocking. Four of the five books still cannot be read legally, so their locators and the defects attributed to Shen–Tang–Wang remain for the human reviewers.

## N01 — "The open roadmap FastAndNonequispacedFourierTransforms" dates the text

In 5.2 (README line 465) and in Scope and ownership (line 693) the roadmap is called "the open roadmap"; the phrase becomes false when that roadmap merges. The name with its section says everything needed: "FastAndNonequispacedFourierTransforms §5.3 states …".

## Previous findings

- none: the previous report, of `e3044b4`, had no finding, small correction or format note to carry.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3 `backwardEuler_error_le` (parenthesised) | scalar `a(u,v) = uv`, `u = e^{-t}`, `k = 0.1`, `n = 1`, `U⁰ = 1` | `U¹ = 1/1.1 = 0.909091`, `u = 0.904837`, error `4.254e-3`; right side `0.1·(1 − e^{-0.1}) = 9.516e-3`; old parse `nk·k·∫ = 9.52e-4`, below the error | true as now parsed; the old parse was false | none |
| 1.3 `crankNicolson_error_le` (parenthesised) | scalar, `u = t²`, `f = 2t + t²`, `k = 1`, `U⁰ = 0` | `F⁰ = f(1/2) = 5/4`, `(3/2)U¹ = 5/4`, `U¹ = 5/6`, error `1/6`; right side `0 + (1/4)·2 = 1/2`; old parse `(1/8)(0 + (1/4)·2) = 1/16` | true as now parsed; the old parse was false | none |
| 2.2 `exists_crankNicolson_error_le` (parenthesised) | parse of the last two terms | `ofReal (k²/8) * (∫ ‖u3‖) + ofReal (k²/4) * ∫ ‖w2‖`; the `u3` integral closes at its bracket, the `w2` integral is last, so nothing is captured | agrees with README 2.2 | none |
| 1.3 new Check (negative control) | both instances above | `4.254e-3 ≤ 9.52e-3`; `1/6 ≤ 1/2`; folded values `9.52e-4 < 4.254e-3` and `0.0625 < 0.1667` | the Check is true and separates the two forms | none |
| 6.1 citation of ZerosOfOrthogonalPolynomials §1.3 | the supplier's README on main, lines 141–144; `α = β = 0`, `n = 2`; `α = β = −1`, `n = 1` | supplier states both facts for `α, β > −1`, the same formula; `C (3/2)⁻¹ · (3X² − 1)/2 = X² − 1/3`; at `(−1, −1)` `jacobi = 0`, so the hypothesis is needed and is kept here | cited statement is the supplier's | none |
| 7.1 "L_N' is a multiple of `p_{N-1}^{1,1}` by 6.1 and the identification" | `N = 2` | `L₂ = (3X² − 1)/2`, `L₂' = 3X`; `p₂^{0,0} = X² − 1/3`, derivative `2X = 2·p₁^{1,1}` with `p₁^{1,1} = X` | consistent | none |

The rows for the untouched statements stand as in the previous review, of `e3044b4`.

- Every `∫⁻` and `∫` of `Suggested.lean` read for a trailing term captured by the binder (lines 189, 200, 232–233, 252–254, 325, 347–348, 374–376, 395, 513, 525, 545): none remains; each integral is either bracketed or the last term.
- Cross-roadmap citations resolved on main: ZerosOfOrthogonalPolynomials §1.3 (both facts, lines 141–144; its copy of `jacobi`, `Suggested.lean` lines 46–50, agrees verbatim with lines 592–596 here); LaguerreJacobi §3.2 (leading coefficient, lines 425–429), §3.3, §4.1, §4.3; the links to GalerkinMethodsAndLagrangeFiniteElements and KrylovMethodsAndOrthogonalPolynomials (both folders on main). FastAndNonequispacedFourierTransforms is an open new roadmap, cited as a scope boundary only.
- Seeded sample: of its targets the diff touches 1.3, 6.1 and 7.1; no source locator was added or changed in them.
- Elaboration of `Suggested.lean` at the pins: no error, 35 `sorry` warnings, no other warning (37 before; the two removed theorems are the two now cited).
- Dependency check: `depcheck: 19 roadmaps, 244 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No file outside the folder is changed.
- Title and description against this head: 38 theorems, 35 `sorry`, 3 proved, so 36 headlines with a Lean name; the supplier list names ZerosOfOrthogonalPolynomials §1.3 and the reduced LaguerreJacobi contract; every supplier is on main. Nothing to correct.
- Padding: the diff adds no declaration; the removal took out two statements another roadmap owns.

Overlap check: read ZerosOfOrthogonalPolynomials (scope and §1.3), GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms; the orthogonality of the Jacobi measure and the identification of its Gram–Schmidt polynomials with the Jacobi polynomials are owned by ZerosOfOrthogonalPolynomials §1.3 (on main) and now cited, no other roadmap states them; the rest as in the previous review.

Source independence: changed passages only; the diff adds no source locator and no passage that restates a source (the added Check is the roadmap's own computation, the other changes are supplier citations), so 0 passages were compared with sources; largest share Thomée, 43 of 83 mentions of a source by name; its text and table of contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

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
- **Neighbouring text.** `TauCetiRoadmap/ZerosOfOrthogonalPolynomials/README.md` on main (lines 156–161, 535–536) says this roadmap states the two Jacobi facts in its 6.1 and gives this pull request's number; at this head they are cited, so those sentences are out of date.
