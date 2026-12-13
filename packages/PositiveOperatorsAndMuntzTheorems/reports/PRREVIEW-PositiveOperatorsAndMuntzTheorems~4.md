# Review of PositiveOperatorsAndMuntzTheorems (pull request #3468 at 26be0ef)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 105 lines changed since 3757996: the first headline of 5.2 (Gram determinant and distance) is now derived from the pinned Tau Ceti theorem `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`, with its proof written out in `Suggested.lean`, and the README's route, *Needs:* line, scope bullets and supplier contracts were changed to match; the proof elaborates, and the README, the Lean file and the pull-request description agree with one another and with the pin. No cited book could be read legally, and whether a proved statement should stand in `Suggested.lean` is left to the human reviewers.

## Previous findings

The previous review (of 3757996) had no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.2 `det_gram_sumElim_eq_mul_infDist_sq`, by the new route `det G(v, g) = det G(v) · ‖P_{Kᗮ} g‖²` | `ℝ³`, `v = (e₁, e₂)`, `g = (1,2,3)` | `P_{Kᗮ} g = (0,0,3)`, norm² 9; `det [[1,0,1],[0,1,2],[1,2,14]] = 9 = 1 · 9`. | holds | none |
| same, `n = 0` | `K = {0}`, `g = (1,2,3)` | `P_{Kᗮ} g = g`; 1×1 determinant `14`; empty determinant `1`; `infDist(g, {0})² = 14`. | holds | none |
| same, dependent family | `v = (e₁, e₁)`, `g = e₂` | `det [[1,1,0],[1,1,0],[0,0,1]] = 0`; `det G(v) = 0`, so right side `0 · 1 = 0`. | holds ("both sides are `0`") | none |
| same, over `ℂ` | `ℂ²`, `v = (e₁)`, `g = (i, 1)` | `G = [[1, i],[−i, 2]]`, `det = 2 − 1 = 1`; `dist(g, ℂe₁)² = 1`. | holds | none |
| Contract "From Tau Ceti" against the declaration | hypotheses of the pinned theorem | Pinned: finite families `u`, `v`, `W` with `HasOrthogonalProjection`, `span(range u) = W`; conclusion `det G(u ⊕ v) = det G(u) · det G(P_{Wᗮ} v)`. README states the same. | agrees | none |
| 5.2 exact distance, after `Matrix.det_gram_ne_zero_iff_linearIndependent` left the *Needs:* line | where the route divides by `det G(x^λ₀, …)` | Nonvanishing comes from 5.1: for distinct `λₖ > −1/2` every factor `(λⱼ − λᵢ)²` and `λᵢ + λⱼ + 1` is nonzero. The dropped lemma is not used. | route still complete | none |

The diff changes one statement's proof and no statement's type. The rows for the untouched statements stand as in the previous review, of 3757996.

- Source locators checked against the text: 0 (the diff adds or changes no locator; no cited text is legally readable). The sampled targets outside 5.2 are untouched by the diff.
- Library declarations opened at the pin: `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`), `Submodule.starProjection_orthogonal_val` and `Submodule.dist_starProjection_eq_infDist` (`Mathlib/Analysis/InnerProductSpace/Projection/Basic.lean`), `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`; the old spelling is a deprecated alias there, so the two renames in the Lean file are right). The pinned Tau Ceti has no statement of the determinant identity with `Metric.infDist` (its `Gram/Distance.lean` has the inverse-Gram diagonal form only, for independent families), so the 5.2 headline restates nothing.
- Cross-roadmap citations: none added or changed by the diff; the changed section 5.2 cites no other roadmap, so there is no citation table. No name `det_gram_sumElim_eq_mul_infDist_sq` in any other roadmap on main or at an open head.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder against main.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 0 errors, 30 `sorry` warnings, no other warning, the output of the `#check` lines; the proof of the 5.2 headline elaborates.
- Pull-request text against this head: it names the Tau Ceti contract, the import, "30 with `sorry` and one with its proof given" and "30 `sorry` warnings", all as at this head (31 theorems, 3 definitions).
- Padding probe: the proved headline is not a one-tactic consequence (it needs the finite-dimensionality instance, the specialisation to one vector and three rewrites), and 5.2's exact-distance route uses it in this form.
- Overlap check: read SplineApproximationAndTotalPositivity, ChebyshevSeriesAndRationalApproximation, SplinesAndMultiresolution, PolynomialInterpolationAndBestApproximation, HankelFormsAndRealMomentProblems (their scopes as read in the earlier reviews; the diff adds no object); the modulus of continuity is shared and owned by PolynomialInterpolationAndBestApproximation §5.1 (cited here); nothing else shared.

Source independence: changed passages only; 3 changed passages (the 5.2 route, the two scope bullets, the Tau Ceti contract) compared with 0 sources, since they describe a library derivation and no cited text is readable; largest share devore-lorentz, about 50 of 75 source citations in the layers; its contents could not be opened. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the Müntz layers are the base cases of the full Müntz theorems in `C[0, 1]` and `Lᵖ[0, 1]` (Borwein and Erdélyi, 1995, Theorems 4.2.1–4.2.4) and Layer 4 of higher-order Voronovskaya expansions (Gupta and Tachev, 2017) and Ditzian–Totik characterizations; rests on the README's "Beyond this roadmap" section, not on a text read.

## Not verifiable

- DeVore–Lorentz, *Constructive Approximation* (1993): paywalled Springer book, no legal copy found; all its locators unchecked, including Chapter 11, Proposition 5.3 and Theorem 5.4 of the changed section.
- Borwein–Erdélyi, *Polynomials and Polynomial Inequalities* (1995): paywalled; §4.2, E.2 a]–c], pp. 176–177 unchecked.
- de Villiers (2012), Gupta–Tachev (2017), Tikhomirov (1990): unreadable, as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators, DeVore–Lorentz, and the other four books could not be read legally: wording and arrangement were not compared with any text.
- **Licence.** README "Prior formalization" names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as the starting point for §1.3, §§5.2 and 6.2; the Lean statements were not compared with that repository.
- **Proved statement.** `TauCetiRoadmap/PositiveOperatorsAndMuntzTheorems/Suggested.lean` now proves `det_gram_sumElim_eq_mul_infDist_sq` (5.2) in eight lines from the pinned Tau Ceti theorem instead of leaving `sorry`; the README still lists it as an owned target. Whether it stays there is yours to decide.
