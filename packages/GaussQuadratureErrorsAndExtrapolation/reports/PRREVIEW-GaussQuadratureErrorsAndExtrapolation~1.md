# Review of GaussQuadratureErrorsAndExtrapolation (pull request #3322 at adbda3d)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: a Check in 2.2 asserts a false equation (`2 − 2/√3 = 0.1547005`). Every stated theorem, definition and other Check that I recomputed is correct, the supplier citations all resolve, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and four format notes, none blocking. Three points are left for the human reviewers (textbook scope, the unpublished Trefethen manuscript, the names shared with lean-NASC).

## R01 (P2) — The Check of 2.2 for n = 2 states the false equation 2 − 2/√3 = 0.1547005

In the first Check of 2.2 (README line 251) the text reads "n = 2 has error 2 − 2/√3 = 0.1547005". A reader who recomputes the expression gets 0.8452995, which exceeds the bound 1/2 quoted in the same sentence, so the Check appears to refute the theorem it tests.

For f = |x| and Lebesgue measure on [−1, 1], ∫ f = 1 and the two-point Gauss rule gives 2/√3 = 1.1547005. The error (integral minus rule, the README's convention) is therefore 1 − 2/√3 = −0.1547005, with absolute value 0.1547005 ≤ 1/2. Only the expression is wrong; the decimal is the correct absolute error.

Smallest change: "n = 2 has error 1 − 2/√3 = −0.1547005, of absolute value 0.1547005, against 2 · 2 · E₃ = 1/2".

## C01 — The Gauss bound of 5.4 is a published theorem and can carry a locator

In 5.4 (README lines 416–419) the bound `(32/15) V/(πν(2n + 1 − ν)^ν)` for 2n ≥ ν is introduced as the roadmap's replacement for (19.10), with a route but no source. A reader takes it for a new result.

It is in print: L. N. Trefethen, "Is Gauss quadrature better than Clenshaw–Curtis?", SIAM Review 50 (2008), 67–87, Theorem 4.5, (4.13), p. 77. That theorem has the same constant, the same denominator and the same range n ≥ k/2. Its V is the Chebyshev-weighted variation norm of (4.5), p. 75, which is at least the total variation, so the README's statement with the total variation is slightly stronger. The README's route (the coefficient bound of ChebyshevSeriesAndRationalApproximation 3.4, then the sum over even k ≥ 2n + 2) covers the difference. I recomputed it: the sum is `V/(πν · 2n(2n − 1)⋯(2n + 1 − ν)) ≤ V/(πν(2n + 1 − ν)^ν)`.

Smallest change: add this locator at the Gauss bound, saying that V there is the weighted variation, and add the paper to the References. The sentence about (19.10) can then say only what the manuscript states differently.

## C02 — The second conclusion of the periodic statement follows from the first in one step

`trapezoidal_sub_integral_of_periodic` (`Suggested.lean` lines 249–252) ends with a bound for `|f^{(2m+2)}| ≤ M`. That bound is the first conjunct with `|f^{(2m+2)}(ξ)| ≤ M` inserted. As the README says, it is also a consequence of QuadratureRulesAndPeanoKernels 5.1, since `∫ |f^{(2m+2)}| ≤ M (b − a)`. As a target it asks an implementer for nothing beyond the first conjunct.

If it is kept as a sanity check against QuadratureRulesAndPeanoKernels 5.1, the docstring would say so. Otherwise it can stay in the README as a remark and leave the Lean statement.

## N01 — TeX-style exponents and subscripts outside code spans

About 88 lines write `^{…}` and `_{…}` in running text, for example `C^{2n}` and `f^{(2n)}` in 1.1 and the displayed formula of 3.1. The house style is Unicode or a code span.

## N02 — The Gauss range in 5.3 could be n ≥ 0

Trefethen 2008, Theorem 4.5, (4.14), states the analytic Gauss bound for every n ≥ 0. At n = 0 (one node, weight 2) the term k = 2 has `|E(T₂)| = |−2/3 + 2| = 4/3 ≤ 32/15`, so the README's route also covers it. The range n ≥ 1 is correct but narrower than the source supports.

## N03 — Lobatto positivity is statable beside Radau positivity

`radau_exact` carries the positivity of the Radau weights, while the positivity of the Lobatto weights is a prose target in 1.4. It is statable in the same form (`∀ i, 0 < interpWeight μ (lobattoNode μ a b n) i`) and would fit as a second conjunct of `lobatto_exact`.

## N04 — One trapezoidal value in the first Check of 2.1 is off in the last digit

For √x on [0, 1] with N = 4 the sum is 0.25 · (1/2 + 1/2 + √(1/2) + √(3/4)) = 0.64328305, which rounds to 0.6432830; the Check has 0.6432831.

## Questions for the author

- Does a published edition of Trefethen's book (2013 or 2019) state (19.10) in the form `(n − 2ν − 1)^{2ν+1}`? The References cite the published editions "by chapter, theorem and equation number, which the editions share", but 5.4 and the References attribute the false form only to "the author's manuscript of 2018". If the published text has it, say so with the edition. If only the manuscript has it, the published Theorem 19.4 needs no correction and the remark can say that. I could not check: no legal copy of Chapter 19 was readable.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Gauss error (`exists_gauss_remainder`) | Lebesgue [−1,1], n = 1, 2, 3; eᵗ, n = 2; atoms at 0, 1; n = 0; negative control | h = 2/3, 8/45, 8/175; quotient 1.0403504, ξ = 0.0395576; atoms: mean 1/2, h₁ = 7/12, f''(ξ) = 1.6813709; n = 0 is the interior mean value theorem; control forces ξ = 0 | holds | none |
| 1.1 Check, weight eᵗ on [0,1] | n = 1, f = t³ | node 0.5819767, ξ = 0.5495990 | holds | none |
| 1.2 measures, nodes, `radau_lobatto_spec` | n = 0, 1 on [−1,1]; a outside the support | Radau −1, 1/3 with weights 1/2, 3/2; Lobatto −1, 0, 1 with 1/3, 4/3, 1/3; n = 0 nodes a, b distinct since a < b | holds | none |
| 1.3 Radau exactness, positivity, error | n = 1, 2 Lebesgue; atoms n = 1 | γ₁ = 4/9; n = 2 rule exact to degree 4, error on t⁵ = 0.1066667 = 8/75; atoms: node 8/9, weights 21/16, 27/16, γ = 7/108 = 0.0648148 | holds | none |
| 1.4 Lobatto exactness and error | n = 0, 1, 2 Lebesgue; atoms n = 1; eᵗ, n = 0 | γ = 4/3, 4/15, 32/525; atoms: weights 7/6, 2/3, 7/6, γ = 1/120; trapezoid on t²: 2/3 − 2 = −4/3 = −γ; quotient 1.1036 | holds, sign pinned | none |
| 2.1 Steklov and polynomial form | a = b; a > b (no nodes, μ = 0); trapezoid on √x | forward direction trivial, converse by bounded Σw; 0.5, 0.6035534, 0.6432830 (README: 0.6432831), 0.6581302, 0.6635812; Newton–Cotes 9-point weights sum to 28350 | holds | N04 |
| 2.2 near-best (`abs_integral_sub_gauss_le`) | \|x\|, n = 1, 2; n = 0 | n = 1: error 1 ≤ 2; n = 2: rule 1.1547005, error −0.1547005 ≤ 1/2; README writes 2 − 2/√3 = 0.8452995; n = 0: error μ(ℝ), bound 0 | theorem holds; Check expression false | R01 |
| 3.1 Euler–Maclaurin | x⁴, N = 1, 2, m = 0, 1; eˣ, N = 1 | 3/10 = ξ², ξ = 0.5477226; remainder −1/30; N = 2: 13/160 − 1/12 = −1/480; eˣ: 0.1408591, ξ = 0.5249114 | holds | none |
| 3.2 periodic case | 1/(2 − cos 2πx), N = 2, 4, 8; cos 2πx; eˣ | T = 2/3, 7/12, 0.5773810; errors 0.0893164, 0.0059831, 0.0000307; bounds m = 0, 1, 2 at N = 8: 0.0514, 0.00370, 0.000939; N²·error for eˣ → 0.14319 = (e − 1)/12 | holds | C02 |
| 4.1 Richardson tableau and orders | A = 3 + 5h + 7h², q = 1/2; exponents 1, 2.5, 4; wrong denominator | T_{j,1} = 3 − 14h² (−7/32 at j = 3), T_{j,2} = 3; orders 1.0001, 2.5001, 4.002; wrong sign gives 169/64 | holds | none |
| 4.2 Romberg error | x⁴ T₁₁; x⁶ T₂₂; eˣ and x¹⁰, k ≤ 3; T₀₁ | 5/24, difference 1/120 = formula; 55/384, difference 1/2688 = formula; 24 quotients in range; T₀₁ = 1/2 against formula 1/30 | holds | none |
| 5.1 `integral_chebyshevT` | k = 0, …, 4 | 2, 0, −2/3, 0, −2/15; k = 1 on the odd branch, no division by zero | holds | none |
| 5.2 Clenshaw–Curtis weights | n = 1, …, 20; n = 0; node convention at the pin | n = 3: 1/9, 8/9, 8/9, 1/9; n = 4: 1/15, 8/15, 4/5, 8/15, 1/15; positive, symmetric, sum 2, degree n (odd) or n + 1 (even); n = 3 on x⁴ gives 1/3; `node n i = cos(iπ/n)` | holds | none |
| 5.3 analytic rates | 1/(x − 2), ρ = 3, M = 3; n = 1 control; Gauss n = 0 | Gauss 7.703e−3, 5.731e−4, 3.047e−6 against 0.1778, 0.01975, 2.439e−4; CC 0.012499, 1.996e−4, 1.061e−7 against 0.5333, 0.05926, 7.316e−4; control 1.0991 < 4/3 | holds | N02 |
| 5.4 bounded-variation rates | \|x\|, n = 4, 8, 16; ν = 2, c = 0.3, n = 20; sweep ν = 1, 2, 3, c = 0, 0.3, 0.95, n = 4, …, 48; V = 0 | errors 0.0551496, 0.0183102, 0.0053784 against 0.169765, 0.0848826, 0.0424413; manuscript form 0.010865, 6.18e−4; 2.771e−5 against 8.942e−7 and 4.465e−4; sweep: 0 violations | holds | C01 |
| Local copies (9 definitions) | compared with the owners' `Suggested.lean` | six of SpecialFunctionsOrthogonalPolynomialsGeneral, two of PolynomialInterpolationAndBestApproximation, one of ChebyshevSeriesAndRationalApproximation: identical bodies | verbatim | none |

- Source locators checked against the text: 6, all in Trefethen 2008 (Theorems 4.1, 4.2, 4.5, 5.1, 5.2 and (5.6)), as the published counterparts of 2.2, 5.1, 5.2, 5.3 and 5.4. The README's own locators into its six books: 0 (see Not verifiable).
- Library declarations opened at the pin: `Polynomial.Chebyshev.node` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Extremal.lean:52), `trapezoidal_integral` and `trapezoidal_error_le_of_c2` (Mathlib/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule.lean:40, 252), `Polynomial.Chebyshev.integral_eq_sumZeroes` (…/Chebyshev/ChebyshevGauss.lean:109), `MeasureTheory.Measure.support` (Mathlib/MeasureTheory/Measure/Support.lean:59), `exists_eq_const_mul_setIntegral_of_nonneg` (Mathlib/MeasureTheory/Integral/MeanValue.lean:116). No quadrature rule, Euler–Maclaurin formula or Lebesgue integral of `T_k` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 22 section citations in 7 roadmaps. Six are on main: SpecialFunctionsOrthogonalPolynomialsGeneral 2.1–2.3, 5.1, 5.3, 5.5, 6.1; AsymptoticExpansions 13.1; ArithmeticInterpolationDeterminants 1.1; PolynomialInterpolationAndBestApproximation 2.1; RungePhenomenonAndLebesgueConstants 1.2; QuadratureRulesAndPeanoKernels 1.1, 1.2, 2.1, 2.4, 4.1, 5.1. One is an open new roadmap: ChebyshevSeriesAndRationalApproximation 3.2, 3.3, 3.4, 5.1, 5.2. Each states what the contract says.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 18 `declaration uses sorry` warnings and nothing else. `#check @name` for all 37 declarations: there are no section variables, and every binder is in its own signature.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 18 theorems closes.
- Automatic checks: all passed except the TeX-syntax scan (N01).
- Pull-request text: the counts (18 theorems, 10 definitions, 9 copies), the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d), the supplier list and the 9-point figure 0.0183 against 0.0109 agree with the head.

Overlap check: read the scope sections of QuadratureRulesAndPeanoKernels, PolynomialInterpolationAndBestApproximation, RungePhenomenonAndLebesgueConstants and ChebyshevSeriesAndRationalApproximation; for SecondKindIntegralEquations and RungeKuttaOrderTheoryAndBSeries, the passages that mention quadrature. Nothing shared: QuadratureRulesAndPeanoKernels lists Gauss and Clenshaw–Curtis rules, Romberg beyond one step and the Euler–Maclaurin expansion as not treated; ChebyshevSeriesAndRationalApproximation names the quadrature rates as a downstream use. A search of all open heads and main for Clenshaw–Curtis, Radau, Lobatto, Romberg and Steklov found no second owner.

Source independence: 7 passages compared with 2 sources (Trefethen 2008, Xiang–Bornemann 2012), none shared; largest share Gautschi OP, 7 of 25 locators, all in its §1.4 and all in Layer 1; its text and table of contents could not be read, so the contents comparison rests on the locators only: one layer of five draws on it, no run of chapters is followed.

Research link: Layer 5 states the Gauss and Clenshaw–Curtis rates of Trefethen (2008, Theorems 4.5 and 5.1) and Trefethen's book (2013), whose optimal form is Xiang–Bornemann (2012); Layers 1–4 are the classical error theory of Gautschi (2004) and Brass–Petras (2011). Rests on the README's references and the two papers read.

## Not verifiable

- Gautschi, *Orthogonal Polynomials* (Corollary to Theorem 1.48, (1.4.14), (1.4.21)–(1.4.24), pp. 24–26): publisher page paywalled, no legal copy found; the statements of 1.1–1.4 were verified by computation only.
- Gautschi, *Numerical Analysis* (§3.2.3(c), pp. 175–176; (3.84), (3.87), Theorem 3.2.2, p. 191): paywalled; 2.2 and 4.1 verified by computation and, for 2.2, against Trefethen 2008, Theorem 4.1.
- Stoer–Bulirsch ((3.3.4), p. 157; pp. 158–159; (3.4.3), p. 161; (3.4.7), p. 165): paywalled; 3.1 and 4.2 verified by computation only.
- Brass–Petras (Theorems 5.2.1, 5.4.1, 7.1.1, 7.6.5; Definition 5.3.1): publisher page refused access; the constant sign of the Peano kernel of the Romberg entries rests on this citation alone.
- Kress (Theorem 12.4, Corollary 12.5, p. 222): paywalled; SecondKindIntegralEquations cites the same two results at the same page.
- Trefethen, *Approximation Theory and Approximation Practice*, Chapter 19 (Theorems 19.3–19.5, (19.6)–(19.10), the remark on 144/35): no legal copy found; the published paper Trefethen 2008 was read in its place. The claim that (19.10) is misstated in the 2018 manuscript was not checked against any copy.
- Ownership against the board's packages under review: the two listed (AnalyticNumberTheory, LawrenceVenkateshMethod) are unrelated by title and were not opened.

## Source issues

- none

## For the human reviewers

- Scope: all six README sources are textbooks or monographs (Gautschi 2004 and 2012, Stoer–Bulirsch 2002, Brass–Petras 2011, Kress 2014, Trefethen 2013); the most recent research input I could confirm is Trefethen, SIAM Review 2008.
- Licence: README lines 417–419 and 595–596 rely on "the author's manuscript of 2018" of Trefethen's book for (19.10); where that copy was read and whether the published editions agree is not stated.
- Licence: README lines 570–579 say the names of 1.1 and 3.1 follow lean-NASC (commit 609a366, Apache-2.0, `NASC/Quadrature.lean`), by the pull request's author; I did not open that repository.
- Not tested: Gautschi, *Orthogonal Polynomials* (largest share, 7 of 25 locators) could not be read; wording and arrangement were not compared with it.
