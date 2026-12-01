# Review of SplinesAndMultiresolution (pull request #3317 at 3cb0799)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, its one format note is repaired, and the 14 changed lines assert no false mathematics. The two other changes add sentences about what Stoer–Bulirsch's theorem (2.4.3.3) and Cohen's Theorem 2.10.1 say; the stated results are true whatever those texts print, but neither book could be read, so the two sentences stay as questions for the author and for the human reviewers. No small corrections and no format notes.

## Questions for the author

- §4.3 (README lines 423–425) now says SB's theorem (2.4.3.3) "bounds the cases `k ≤ 2` by constants `c_k ≤ 2` independent of the partition and puts the factor `K` only in the case `k = 3`". Is that the displayed inequality of the theorem, or does the display carry the factor `K` for all `k = 0, …, 3`, with the `K`-free bounds for `k ≤ 2` appearing only in its proof? In the second case "as in SB's proof of the theorem" would be the accurate wording. The inequality stated in §4.3 is unaffected (since `K ≥ 1`, it implies the form with `K`). I could not open the book: the sources service finds no legal copy.
- §6.3 (README lines 571–573) now says [C, Thm 2.10.1, (2.10.14), p. 104] "is stated for the whole family with no restriction on `N`". I could not open the book to confirm it, for the same reason. The case `N = 1` of the stated decay is true independently (below).

## Previous findings

- The previous report had no finding (R-numbered); its R01 of the round before was already repaired.
- N01 (format note) — repaired: "Without `[x₀, xₙ] ⊆ U` the integral formula can fail (Checks). … Off the nondecreasing tuples continuity can fail (Checks)."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 continuity, "integral formula can fail" | `U = (−1,1) ∪ (2,4)`, `f = 1_{[3/2,∞)}`, nodes `(0,3)`; `f` polynomial | divided difference `1/3`, integral `0`; for polynomials the formula holds on any `U` | "can fail" is exact; the Check supports it | none |
| 1.3 continuity, "off the nondecreasing tuples continuity can fail" | `f = y³`, nodes `(0,1,0)` and `(0,1,ε)` | `(0,1,0)`: `f''(0)/2 = 0`; `(0,1,ε)`: `((1+ε+ε²) − 1)/ε = 1+ε → 1` | discontinuous there; sentence true | none |
| 4.3 `completeSpline_error_le_two` (statement unchanged; sentence about SB changed) | `K` against `1`; uniform mesh `K = 1`; Hall–Meyer constants | `h ≤ K·step ≤ K·h` gives `K ≥ 1`, so `2Lh^{4−k} ≤ 2KLh^{4−k}`; `5/384, 1/24, 3/8 ≤ 2`; Lean: `k ≤ 2` bound `2*L*h^(4-k)`, `k = 3` bound `2*K*L*h` | README and Lean agree; `K`-free form implies the `K` form | none |
| 6.3 `daubechiesScaling_fourier_decay` (statement unchanged; locator sentence changed) | `N = 1` (Haar), `φ = 1_{[0,1)}` | exponent bound `1 − ½log₂3 ≈ 0.2075`; `|φ̂(ω)| ≤ min(1, 1/(π|ω|))`, decay exponent `1 > 0.2075` | true at `N = 1`; Lean has `s < N*(1 − logb 2 3/2)`, no lower bound on `N` beyond the mask | none |

The rows for the untouched statements stand as in the previous review, of `4095616`.

- Source locators checked against the text: 0 (the changed passages cite SB and C; neither has a legal copy).
- Library declarations: none new in the changed passages; `Suggested.lean` is unchanged since `4095616`.
- Cross-roadmap citations: none added or changed; the citation resolver reports none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 42 `sorry` warnings, no error, no other warning.
- Files changed outside the folder: none.
- Pull request text against this head: the change is three sentences of commentary; counts, suppliers and the headline list of the description still agree with the head.
- Automatic checks: all passed.

Overlap check: read ClassicalApproximationSpaces, ApproximationSpaces, PolynomialInterpolationAndBestApproximation (main), ChebyshevSeriesAndRationalApproximation, GaussQuadratureErrorsAndExtrapolation, FastAndNonequispacedFourierTransforms, ScatteredDataKernelInterpolation, SecondKindIntegralEquations (open) as in the previous reviews; the change adds no object; dyadic B-spline basis: ClassicalApproximationSpaces CA-E03, cited; Hilbert-basis `n`-term spaces: ApproximationSpaces AS-A13, cited; Peano kernel of a quadrature rule: QuadratureRulesAndPeanoKernels, named under "Not owned"; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read; largest share DL, 20 of 83 locators as counted in the earlier review; contents not compared with DL (no layer added, removed or reordered).

Research link: Layers 5–7 supply the abstract Jackson, Bernstein and thresholding theorems that wavelet characterizations of Besov spaces and `n`-term wavelet approximation in `Lᵖ(ℝ^d)` (DeVore 1998; Cohen 2003; Temlyakov's property) rest on; rests on the README's "Downstream consumers" and "Beyond this roadmap", no source read.

## Not verifiable

- [SB, (2.4.3.3), p. 109]: the new sentence on where the theorem places the factor `K`; the sources service finds no legal copy.
- [C, Thm 2.10.1, (2.10.14), p. 104]: the new clause that the theorem has no restriction on `N`; no legal copy.
- [DL, Ch. 4, (f), p. 120] for continuity in the nodes: no legal copy, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited texts (S, DL, SB, C, D98) could be read legally; no locator, no wording and no table of contents was compared. DL has the largest share, 20 of 83 locators.
- **Not tested.** §4.3 (README lines 423–425) describes the displayed inequality of SB (2.4.3.3), p. 109, as `K`-free for `k ≤ 2`; someone holding the book can confirm whether the display or only the proof is `K`-free.
- **Not tested.** §6.3 (README lines 571–573) says Cohen's Thm 2.10.1, p. 104, has no restriction on `N`; someone holding the book can confirm it.
- **Scope.** ClassicalApproximationSpaces on main says in its scope that it owns dyadic splines and B-splines; this roadmap owns B-splines on arbitrary knots and cites CA-E03 as the dyadic instance (README, "Not owned").
- **Licence.** The README's "Prior formalization" says the B-spline recurrence and several statements match the author's own repository lean-NASC (Apache-2.0, commit 609a366, `NASC/SplinesAndKernels.lean`); I did not open that repository.
