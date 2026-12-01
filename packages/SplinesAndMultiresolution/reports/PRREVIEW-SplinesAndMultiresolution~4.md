# Review of SplinesAndMultiresolution (pull request #3317 at 4095616)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduces no new problem. The route of the continuity theorem of §1.3 now uses the recurrence where `x₀ < xₙ` and the Hermite–Genocchi integral only where `[x₀, xₙ] ⊆ U`, and the new negative-control Check is correct as recomputed. There are no small corrections and one format note, not blocking. No cited text could be read, so the locator questions of the earlier rounds stay with the human reviewers.

## N01 — "Without `[x₀, xₙ] ⊆ U` the integral formula fails" reads as universal

In the route of continuity in §1.3 (README line 145) the formula can fail without the hypothesis, as the Check shows, but it holds for instance for every polynomial `f`; "can fail" would say exactly what the Check proves.

## Questions for the author

- §4.3 says the mesh ratio `K` enters only the third-derivative bound "as in the source's statement" [SB, (2.4.3.3), p. 109]. The stated inequality is true either way; I could not open the book to confirm the sentence about the source. (Carried from the previous review; the passage is unchanged.)
- §6.3 derives the decay exponent "from Thm 2.10.1, (2.10.14), p. 104" of [C] at each `N ≥ 1`. I could not open the book to confirm that the theorem at that locator covers every `N`. (Carried; unchanged.)

## Previous findings

- R01 — repaired: "At a tuple with `x₀ < xₙ` the denominator of the recurrence does not vanish nearby … on nondecreasing tuples with `[x₀, xₙ] ⊆ U` the definition equals the Hermite–Genocchi integral".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 continuity in the nodes (`continuousOn_dividedDifference`), statement | Lean signature against README; `U` disconnected | binders `f, n, U, IsOpen U, ContDiffOn ℝ n f U`; set `{x | Monotone x ∧ ∀ i, x i ∈ U}`; unchanged since `31c2dc2` | agrees with README; true for every open `U` | none |
| 1.3 route, case `x₀ < xₙ` | `n = 0`; `n = 1`, nodes `(0, 3)`, `U = (−1,1) ∪ (2,4)` | `n = 0`: `f(x₀)`, continuous on `U`; `n = 1`: `(f(x₁) − f(x₀))/(x₁ − x₀)`, denominator near `3`, terms continuous | sound; tail and init stay nondecreasing in `U`, `f` is `C^{n−1}` | none |
| 1.3 route, constant tuple | `(c, …, c)`, `J ⊆ U` an interval around `c` | nearby monotone tuples have hull in `J`; integral at `(c,…,c)` is `f⁽ⁿ⁾(c)·vol Δₙ = f⁽ⁿ⁾(c)/n!`, the derivative branch | sound; a monotone tuple is constant or has `x₀ < xₙ`, so the two cases are exhaustive | none |
| 1.3 new Check (route) | `U = (−1,1) ∪ (2,4)`, `f = 1_{[3/2, ∞)}`, nodes `(0, 3)` | divided difference `(1 − 0)/3 = 1/3`; `deriv f = 0` everywhere (not differentiable at `3/2`, junk `0`), integral `∫₀¹ f'(3s) ds = 0`; `3/2 ∈ [0,3] ∖ U` | Check true; `f` locally constant on `U` | none |
| 1.3 mean value theorem (cites the changed route) | hypothesis `Icc (x 0) (x last) ⊆ U` | hull in `U`, so the integral form applies and gives `f⁽ⁿ⁾(ξ)/n!` by the mean value of a weight of mass `1/n!` | consistent with the narrowed formula | none |

The rows for the untouched statements stand as in the previous review, of `31c2dc2`.

- Source locators checked against the text: 0 (the changed passage cites DL only; paywalled).
- Library declarations: none new in the changed passages; `Suggested.lean` is unchanged since `31c2dc2`.
- Cross-roadmap citations: none added or changed; the citation resolver reports none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 42 `sorry` warnings, no error, no other warning.
- Files changed outside the folder: none.
- Pull request text against this head: the change is to a route and a Check only; counts, suppliers and headline list in the description still agree with the head.
- Automatic checks: all passed.

Overlap check: read ClassicalApproximationSpaces, ApproximationSpaces, PolynomialInterpolationAndBestApproximation (main), ChebyshevSeriesAndRationalApproximation, GaussQuadratureErrorsAndExtrapolation, FastAndNonequispacedFourierTransforms, ScatteredDataKernelInterpolation, SecondKindIntegralEquations (open) as in the previous reviews; the change adds no object; dyadic B-spline basis: ClassicalApproximationSpaces CA-E03, cited; Hilbert-basis `n`-term spaces: ApproximationSpaces AS-A13, cited; Peano kernel of a quadrature rule: QuadratureRulesAndPeanoKernels, named under "Not owned"; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read; largest share DL, 20 of 83 locators as counted in the earlier review; contents not compared with DL (no layer added, removed or reordered).

Research link: Layers 5–7 supply the abstract Jackson, Bernstein and thresholding theorems that wavelet characterizations of Besov spaces and `n`-term wavelet approximation in `Lᵖ(ℝ^d)` (DeVore 1998; Cohen 2003; Temlyakov's property) rest on; rests on the README's "Downstream consumers" and "Beyond this roadmap", no source read.

## Not verifiable

- [DL, Ch. 4, (f), p. 120] for continuity in the nodes (the sampled target §1.3 in the changed passage): the sources service resolves the book only to the publisher's paywalled page; no legal copy.
- [SB, (2.4.3.3), p. 109] and [C, Thm 2.10.1, (2.10.14), p. 104]: no legal copy, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited texts (S, DL, SB, C, D98) could be read legally; no locator, no wording and no table of contents was compared. DL has the largest share, 20 of 83 locators.
- **Not tested.** §4.3 says the `K`-free form of the bounds for `k ≤ 2` is "as in the source's statement" of SB (2.4.3.3), p. 109; someone holding the book can confirm it.
- **Scope.** ClassicalApproximationSpaces on main says in its scope that it owns dyadic splines and B-splines; this roadmap owns B-splines on arbitrary knots and cites CA-E03 as the dyadic instance (README, "Not owned").
- **Licence.** The README's "Prior formalization" says the B-spline recurrence and several statements match the author's own repository lean-NASC (Apache-2.0, commit 609a366, `NASC/SplinesAndKernels.lean`); I did not open that repository.
