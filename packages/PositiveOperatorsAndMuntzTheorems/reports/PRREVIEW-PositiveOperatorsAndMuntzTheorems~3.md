# Review of PositiveOperatorsAndMuntzTheorems (pull request #3468 at 3757996)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 7 lines removed since f5ab08d: the *Scope and ownership* bullet that called two Gram results "Formalized in Tau Ceti" is gone, which settles the one small correction of the previous review, and nothing that remains (the 5.2 target and its route, the contract "From Tau Ceti: None", the pull-request description) refers to it or is made wrong by its removal. `Suggested.lean` elaborates with 31 `sorry` warnings and no error. No cited book could be read legally, and the relation of the 5.2 headline to Tau Ceti's main branch is left to the human reviewers.

## Previous findings

The previous review (of f5ab08d) had no finding; its one small correction is accounted for here.

- C01 (earlier) — repaired: the bullet is removed; *Not owned here* now lists Mathlib, PolynomialInterpolationAndBestApproximation, HankelFormsAndRealMomentProblems and ToeplitzOperators only, and "From Tau Ceti: None" (README lines 784–786) agrees with the pinned library. The description names the two later declarations.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 `det_gram_sumElim_eq_mul_infDist_sq` (the statement the removed bullet compared itself with) | `ℝ³`, `v₀ = e₁`, `v₁ = e₂`, `g = (1,2,3)`; `n = 0` | `det [[1,0,1],[0,1,2],[1,2,14]] = 10 − 1 = 9 = 1·3²`. `n = 0`: `‖g‖² = 14` both sides. | holds | none |
| *Scope and ownership*, "Owned here" and "Not owned here" after the removal | each remaining bullet against the layers and contracts | Layer 5 bullet still names the Gram-determinant distance formula as owned; 5.2 *Needs* lists Mathlib only; "From Tau Ceti: None". | consistent | none |

The diff changes no statement. The rows for the untouched statements stand as in the previous review, of f5ab08d.

- Source locators checked against the text: 0 (the diff adds or changes no locator; no cited text is legally readable).
- Library at the pin: `TauCeti/Analysis/InnerProductSpace/Gram/` holds `Factor.lean`, `Fischer.lean`, `Hadamard.lean`, `Perturbation.lean`, `Rigidity.lean` only, so "From Tau Ceti: None" and the removal are right at the pin.
- Cross-roadmap citations: none added or changed by the diff.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration: 0 errors, 31 `sorry` warnings, the output of the file's `#check` lines and nothing else; `Suggested.lean` is unchanged since f5ab08d.
- Pull-request text against this head: the description says "Tau Ceti: no contract" and "not named in the README, which describes only the pinned libraries", which is now exactly the README's state; counts (31 headlines, 2 definitions and the local copy) agree with the file.
- Overlap check: read SplineApproximationAndTotalPositivity, ChebyshevSeriesAndRationalApproximation, SplinesAndMultiresolution, GaussQuadratureErrorsAndExtrapolation, PolynomialInterpolationAndBestApproximation, HankelFormsAndRealMomentProblems, QuadratureRulesAndPeanoKernels (their scopes as read in the earlier reviews; the diff adds no object); the modulus of continuity is shared and owned by PolynomialInterpolationAndBestApproximation §5.1 (cited here); nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the diff adds no text, and no cited text is readable); largest share devore-lorentz, about 50 of 75 source citations in the layers; its contents could not be opened. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the Müntz layers are the base cases of the full Müntz theorems in `C[0, 1]` and `Lᵖ[0, 1]` (Borwein and Erdélyi, 1995, Theorems 4.2.1–4.2.4) and Layer 4 of higher-order Voronovskaya expansions (Gupta and Tachev, 2017) and Ditzian–Totik characterizations; rests on the README's "Beyond this roadmap" section, not on a text read.

## Not verifiable

- DeVore–Lorentz, *Constructive Approximation* (1993): paywalled Springer book, no legal copy found; all its locators unchecked.
- Borwein–Erdélyi, *Polynomials and Polynomial Inequalities* (1995): paywalled; §4.2, E.2 a], p. 176 unchecked.
- de Villiers (2012), Gupta–Tachev (2017), Tikhomirov (1990): unreadable, as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators, DeVore–Lorentz, and the other four books could not be read legally: wording and arrangement were not compared with any text.
- **Licence.** README "Prior formalization" names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as the starting point for §1.3, §§5.2 and 6.2; the Lean statements were not compared with that repository.
- **Pin.** The headline `det_gram_sumElim_eq_mul_infDist_sq` (5.2) is not in the pinned Tau Ceti, but on Tau Ceti main it is the one-vector case of `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`Gram/Projection.lean`). Whether the roadmap should own it is yours to decide.
