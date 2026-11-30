# Review of SplinesAndMultiresolution (pull request #3317 at 31c2dc2)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the route of the new continuity theorem of §1.3 asserts the Hermite–Genocchi formula for every nondecreasing tuple with entries in an open set `U`, and the formula fails when the interval spanned by the nodes leaves `U`. The theorem itself, its Lean statement and every recomputed Check are sound, and the wrong value of §7.4 from the previous round is corrected; a one-clause change to the route settles it. There are no small corrections and no format notes. No cited text could be read, so the two locator questions of the previous round stay open for the human reviewers.

## R01 (P2) — The route of the continuity theorem in §1.3 states the Hermite–Genocchi formula on all nondecreasing tuples in `U`; it fails when `[x₀, xₙ]` is not contained in `U`

In §1.3 (README lines 136–144) the theorem is stated for an arbitrary open set `U`, and its route begins "on nondecreasing tuples the definition equals the Hermite–Genocchi integral `∫_{Δₙ} f⁽ⁿ⁾(∑ sᵢ xᵢ) ds`". The integral evaluates `f⁽ⁿ⁾` on the whole interval `[x₀, xₙ]`, which the hypotheses do not place inside `U`, so as written the identity is false and an implementer following the route cannot prove the theorem at the stated generality.

Take `U = (−1, 1) ∪ (2, 4)` and `f` equal to `0` below `3/2` and `1` from `3/2` on; `f` is smooth on `U`. At the nodes `(0, 3)` the divided difference is `(1 − 0)/3 = 1/3`, while Mathlib's `deriv f` is `0` everywhere (junk `0` at `3/2`), so the integral is `0`. The theorem is still true there: a nondecreasing tuple with `x₀` and `xₙ` in different components of `U` has `xₙ − x₀` bounded away from `0` nearby, and the recurrence with induction on `n` gives continuity; a tuple with `x₀` and `xₙ` in one component has all its neighbours in that interval, where the integral formula holds.

The smallest change is in the route: "on nondecreasing tuples with `[x₀, xₙ] ⊆ U` the definition equals the Hermite–Genocchi integral …; when `x₀` and `xₙ` lie in different components of `U` the recurrence, whose denominator does not vanish nearby, reduces to order `n − 1`". Alternatively the theorem could take the hypothesis `[x₀, xₙ] ⊆ U` that the mean value theorem and Leibniz's rule already carry, which is all that the three stated uses need.

## Questions for the author

- §4.3 now says the mesh ratio `K` enters only the third-derivative bound "as in the source's statement" [SB, (2.4.3.3), p. 109]. I still could not open the book, and my recollection is of a displayed bound with `K` for every `k`. The stated inequality is true either way; could a human with the book confirm the sentence?
- §6.3 now derives the decay exponent "from Thm 2.10.1, (2.10.14), p. 104" of [C], at each `N ≥ 1`. I could not open the book to confirm that the theorem at that locator covers every `N`.

## Previous findings

- R01 — repaired: the Check of §7.4 reads "`0.776, 0.760, 1.096` against `‖c‖_τ^τ … = 1.693`", the values of the previous recomputation.
- C01 — repaired, with a new problem: continuity in the nodes is a target of §1.3 with a Lean statement and a negative control at `(0, 1, 0)`; its route overstates the integral formula (R01 above).
- N01 — repaired: the module docstring names the three corollaries left in prose by choice and the interpolation statement of §7.4 as not statable, with the missing carriers.
- N02 — repaired: §§2.2, 2.3, 2.4, 3.3 and 4.3 each carry one explicit instance with its value; all recomputed below.
- N03 — repaired: the three one-tactic statements are proved `example`s, and the README's Checks no longer name them.
- N04 — repaired: "Not owned" names QuadratureRulesAndPeanoKernels, Layer 1, §1.1, and says how the Peano form of §2.3 differs.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3 continuity in the nodes (`continuousOn_dividedDifference`) | `n = 0`; `y³` at `(0, ε, 1)`, `(0, 1, ε)`, `(0, 1, 0)`; disconnected `U`, nodes `(0, 3)` | `f(x₀)`; `1 + ε → 1 = ` value at `(0,0,1)`; `1 + ε` vs `0` off monotone; dd `1/3`, continuous nearby | statement true for every open `U` | none to the statement |
| 1.3 route: Hermite–Genocchi | `U = (−1,1) ∪ (2,4)`, step `f`, nodes `(0, 3)`; equal nodes | dd `1/3`, integral `0`; simplex volume `1/n!` gives `f⁽ⁿ⁾(x)/n!` | false when `[x₀, xₙ] ⊄ U` | R01 |
| 1.3 mean value theorem (route cites continuity) | hypothesis `Icc (x 0) (x last) ⊆ U` | hull in `U`, so the integral form applies; limit of `ξ` stays in the compact interval | sound | none |
| 2.2 Check, knots `2, 2, 3, 4, 4`, degree 3 | points `21/10, 9/4, 5/2, 11/4, 29/10, 3, 7/2, 19/10` | recurrence `7/500, 5/64, 1/4, 27/64, 243/500, 1/2, 1/4, 0` equals `(x−2)²(7−2x)/2` on `[2,3)`; `g'(2) = 0`, `g''(2) = 3` | sound | none |
| 2.3 Check, Peano form for `eʸ sin 3y` | knots `(0, ½, ½, 2)`, `(0, 1, 2, 3, 5)` | `−0.194378024398` both sides; `−0.277594441350` both sides | sound | none |
| 2.4 Checks, degree 1 on `0, 1, 2, …` | Marsden at `x = 3/2`; de Boor–Fix at `ξ = 1/2` | `N₀ = N₁ = 1/2`, sum `y − 3/2`; `λ₀f = f(½) + f'(½)/2`: `1` on `N₀`, `0` on `N₁` | sound; agrees with the Lean sign `(−1)^ν` | none |
| 3.3 Check, knots `0, 1, 2, 3`, degree 1 | sites `(1/2, 5/2)`, `(5/2, 11/4)` | rows `(½, 0), (0, ½)`, det `1/4`; rows `(0, ½), (0, ¼)`, det `0`, `N₀(5/2) = 0` | sound | none |
| 4.3 Check, `y⁴` on `0, 1/10, 1` | complete spline, slope at `1/10` is `−4/125` | ratios `0.002864, 0.008669, 0.0874486 = 85/972, 1.05556 = 19/18`; bounds `0.01302, 0.04167, 0.375, 41/9` | sound | none |
| 7.4 Check | `τ = ½, 1, 2` | text `0.776, 0.760, 1.096`; previous recomputation `0.776, 0.760, 1.096` against `1.6928` | sound | none |

The rows for the untouched statements stand as in the previous review, of `17c618d`.

- Source locators checked against the text: 0 (the changed passages cite DL, SB and C, none legally readable).
- Library and supplier citations opened: QuadratureRulesAndPeanoKernels on main, README lines 46–47 (truncated power of degree `0` is the indicator of `t < y`) and 63–65 (Layer 1, §1.1); the pinned Tau Ceti's divided-difference files are the symmetric-algebra operators, a different object.
- Ownership of the new target: no roadmap on main or at an open head states continuity of divided differences in the nodes or the Hermite–Genocchi formula (search over open heads and main).
- Dependency check: `depcheck: 3 roadmaps, 12 edges, 0 problem(s)`; no file outside the folder is changed.
- Elaboration of `Suggested.lean`: 42 `sorry` warnings, no error, no other warning. One-tactic probe of the new theorem (`simp`, `fun_prop`): not closed.
- Elaborated signature of `continuousOn_dividedDifference` compared with the README: `f`, `n`, `U`, `IsOpen U`, `ContDiffOn ℝ n f U`, the set `{x | Monotone x ∧ ∀ i, x i ∈ U}`; no binder lost.
- Pull request text against this head: the counts (42 `sorry` declarations, one proved Check theorem, three proved `example`s) and the supplier list (QuadratureRulesAndPeanoKernels 1.1 as a boundary) agree with the head.
- Automatic checks: all passed.

Overlap check: read ClassicalApproximationSpaces, ApproximationSpaces, PolynomialInterpolationAndBestApproximation (main), QuadratureRulesAndPeanoKernels (main), ChebyshevSeriesAndRationalApproximation, GaussQuadratureErrorsAndExtrapolation, FastAndNonequispacedFourierTransforms, ScatteredDataKernelInterpolation, SecondKindIntegralEquations (open) as in the previous review, and searched them for the new target; dyadic B-spline basis: ClassicalApproximationSpaces CA-E03, cited; Hilbert-basis `n`-term spaces: ApproximationSpaces AS-A13, cited; Peano kernel of a quadrature rule: QuadratureRulesAndPeanoKernels, now named under "Not owned"; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read; largest share DL, 20 of 83 locators as counted in the previous review; contents not compared with DL (no layer added, removed or reordered).

Research link: Layers 5–7 supply the abstract Jackson, Bernstein and thresholding theorems that wavelet characterizations of Besov spaces and `n`-term wavelet approximation in `Lᵖ(ℝ^d)` (DeVore 1998; Cohen 2003; Temlyakov's property) rest on; rests on the README's "Downstream consumers" and "Beyond this roadmap", no source read.

## Not verifiable

- [DL, Ch. 4, (f), p. 120] for continuity in the nodes, [SB, (2.4.3.3), p. 109] for the `K`-free bounds and [C, Thm 2.10.1, (2.10.14), p. 104] for the decay exponent: no legal copy of DL, SB or C, as in the previous review.
- The addenda "all degrees `0` to `3` … (rational arithmetic)" of §2.2, "The same duality holds exactly for degrees `0` to `3`" of §2.4 and "random configurations" of §3.3 were not rerun this round; the previous review ran equivalent computations with no mismatch.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited texts (S, DL, SB, C, D98) could be read legally; no locator, no wording and no table of contents was compared. DL has the largest share, 20 of 83 locators.
- **Not tested.** §4.3 (README line 416) says the `K`-free form of the bounds for `k ≤ 2` is "as in the source's statement" of SB (2.4.3.3), p. 109; someone holding the book can confirm it.
- **Scope.** ClassicalApproximationSpaces on main says in its scope that it owns dyadic splines and B-splines; this roadmap owns B-splines on arbitrary knots and cites CA-E03 as the dyadic instance (README, "Not owned").
- **Licence.** The README's "Prior formalization" says the B-spline recurrence and several statements match the author's own repository lean-NASC (Apache-2.0, commit 609a366, `NASC/SplinesAndKernels.lean`); I did not open that repository.
