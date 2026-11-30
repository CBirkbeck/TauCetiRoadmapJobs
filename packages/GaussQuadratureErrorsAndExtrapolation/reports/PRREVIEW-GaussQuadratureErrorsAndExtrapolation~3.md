# Review of GaussQuadratureErrorsAndExtrapolation (pull request #3322 at 180b7d6)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the false expression in the Check of 2.2) is repaired, and every theorem, definition and Check I recomputed holds, including the statements changed since (Gauss at n = 0 in 5.3, Lobatto positivity in 1.4, the reduced periodic statement). There are two small corrections, both about what the published Trefethen 2008 paper states (the README and the description quote an earlier report whose constants are weaker), and one format note; none blocks. Three points are left for the human reviewers (textbook scope, the unpublished manuscript of Trefethen's book, the names shared with lean-NASC).

## C01 — The published Trefethen 2008 paper already has the constant 32/15 in (4.13) and the factor ρ² − 1 in (4.14); the README describes the 2006 report instead

A reader who opens SIAM Review 50, the item the References name, finds that 5.4 and 5.3 misdescribe it. In 5.4 (README lines 423–427) the text says the Gauss bound is that of Theorem 4.5, (4.13) "with half its constant: there the constant is 64/15 … so the statement here is stronger on both counts". In 5.3 (lines 393–394) it says (4.14) holds "with (ρ − 1)ρ in place of ρ² − 1". The docstring of `abs_integral_sub_quadrature_le_of_boundedVariation` (`Suggested.lean` line 346) repeats "with half its constant".

The journal article, read from the author's Oxford page, states on p. 77: (4.13) is `32V/(15πk(2n + 1 − k)^k)` for n ≥ k/2, and (4.14) is `64M/(15(1 − ρ⁻²)ρ^{2n+2})` for n ≥ 0, which equals `(64/15) M ρ⁻²ⁿ/(ρ² − 1)`. Its "partial proof" then says that the constants 8 and 1 − ρ⁻¹ are sharpened to 32/15, 64/15 and 1 − ρ⁻² in §5. The file in the Oxford University Research Archive is the earlier report: there (4.13) reads `64V/(15πk(2n + 1 − k)^k)` and (4.14) reads `64M/(15(ρ − 1)ρ^{2n+1})`. So the README is right about the copy it read and wrong about the paper it cites. Both headlines are the published bounds; 5.4 is stronger only in using the total variation in place of the weighted norm of (4.5).

Smallest change. In 5.3: "[Trefethen 2008, Theorem 4.5, (4.14), for Gauss at every n ≥ 0]". In 5.4: "The Gauss bound is [Trefethen 2008, Theorem 4.5, (4.13)] with the total variation in place of the Chebyshev-weighted norm `‖f^{(ν)}‖_T` of its (4.5), which is at least the total variation; the route below reaches the constant 32/15 by bounding each even term by the mean of its coefficient bound and the preceding one." In the docstring, drop "with half its constant". In the References, cite the journal text (it is on the author's page), or say that the archived report of 2006 has 64/15 in (4.13) and (ρ − 1)ρ^{2n+1} in (4.14).

## C02 — The description's "Source findings" paragraph repeats the constant 64/15 for Theorem 4.5, (4.13)

The description says of the Gauss bound of 5.4: "this is Trefethen 2008, Theorem 4.5, (4.13), with half its constant 64/15 and the total variation in place of the Chebyshev-weighted norm". By C01 the published (4.13) has 32/15. The text that would be right: "this is Trefethen 2008, Theorem 4.5, (4.13), with the total variation in place of the Chebyshev-weighted norm". The rest of the description agrees with the head: 25 named headlines, 18 theorems, 10 definitions, 9 local copies, the supplier list, and the figures 0.0183 against 0.0109 for the 9-point rule.

## N01 — Two clauses of 5.4 narrate how the roadmap was written

"the copy read for this roadmap" and "the published editions were not compared" (README lines 428–430) are reading history. A timeless form: "The author's manuscript of 2018 of [Trefethen] states (19.10) as …, a bound that is false (Checks)."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Previous R01 (Check of 2.2) | \|x\|, n = 2 | head: "error 1 − 2/√3 = −0.1547005, of absolute value 0.1547005"; computed −0.15470054 ≤ 1/2 | repaired | none |
| Previous C01 (locator for the Gauss bound of 5.4) | published and archived texts of Trefethen 2008 | locator added; published (4.13) has 32/15, archived report 64/15 | repaired, with a misdescription | C01 |
| Previous C02, N02, N03, N04 | Lean diff since the previous head | bound conjunct removed from the periodic statement; Gauss range `∀ n : ℕ`; positivity conjunct in `lobatto_exact`; 0.6432830 | repaired | none |
| Previous N01 (TeX-style notation) | README | converted to Unicode or code spans | repaired | none |
| 1.1 Gauss error (`exists_gauss_remainder`) | n = 0; a, b wider than the support; atoms | n = 0: ∫ f dμ = f(ξ) μ(ℝ), interior mean value theorem, a < b forced by infinite support; previous round: h = 2/3, 8/45, 8/175 | holds | none |
| 1.2 measures, nodes, `radau_lobatto_spec` | n = 0, 1 on [−1, 1]; a = −1, b = 2 for Lebesgue on [0, 1] | Radau −1, 1/3 (weights 1/2, 3/2); Lobatto −1, 0, 1 (1/3, 4/3, 1/3); OP General 6.1 applies with y = a then y = b | holds | none |
| 1.3 Radau exactness, positivity, error | n = 0; route for the weight at a | n = 0: weight μ(ℝ), exact in degree 0; weight at a = ∫ πₙ² dμ / πₙ(a)² > 0 | holds | none |
| 1.4 Lobatto exactness, positivity, error | atoms at 0, 1, n = 1; trapezoid; positivity route | weights 7/6, 2/3, 7/6; γ = −1/5 + 1/2 − 5/12 + 1/8 = 1/120; (b − t)πₙ² gives weight at a > 0; t²: 2/3 − 2 = −4/3 | holds, sign pinned | none |
| 2.1 Steklov and polynomial form | a = b; a > b; √x trapezoid; Newton–Cotes 9 | a > b: μ = 0, no nodes; 0.5, 0.6035534, 0.6432830, 0.6581302, 0.6635812; weights sum 2·16445 − 4540 = 28350 | holds | none |
| 2.2 near-best | \|x\|, n = 1, 2; n = 0 | error 1 ≤ 2; −0.1547005 ≤ 1/2; n = 0: error μ(ℝ) against 0; Trefethen 2008 Theorem 4.1 gives 4E₂ₙ₊₁ for n + 1 points | holds | none |
| 3.1 Euler–Maclaurin | x⁴, N = 2, m = 1; m = 0 sign | 13/160 − 1/12 = −1/480 = B₄/4! · (1/2)⁴ · 24; m = 0: h²(b − a) f″(ξ)/12 | holds | none |
| 3.2 periodic case | 1/(2 − cos 2πx), N = 2, 4, 8; cos 2πx, N = 1 | T = 2/3, 7/12, 0.5773810; errors 0.0893164, 0.0059831, 0.0000307; bound (1/6)(2π)²/2 = 3.2899 ≥ 1 | holds | none |
| 4.1 Richardson tableau and orders | one step on c₀h^{p₀}; index shift j + k | c₀h^{p₀}(1 + (1 − q^{−p₀})/(q^{−p₀} − 1)) = 0; (q^{j+k})^{p_k} = q^{k p_k}(q^j)^{p_k}; entry uses A_j, …, A_{j+k} only | holds | none |
| 4.2 Romberg tableau and error | q^{−p_k} at q = 1/2; T₀₁ | 4^{k+1} − 1, the classical denominator; T₀₁ = T₀₀ = 1/2, error 3/10, formula 1/30 | holds; k ≤ i needed | none |
| 5.1 `integral_chebyshevT` | k = 0, …, 4 | 2, 0, −2/3, 0, −2/15; odd branch avoids 1 − k² = 0 at k = 1 | holds | none |
| 5.2 Clenshaw–Curtis | n = 1, …, 20; n = 0 | n = 3: 1/9, 8/9, 8/9, 1/9; n = 4: 1/15, 8/15, 4/5, 8/15, 1/15; all positive, sum 2, degree n (odd), n + 1 (even); n = 0: 2 ≠ 0 on x | holds | none |
| 5.3 analytic rates | 1/(x − 2), ρ = 3, M = 3; Gauss n = 0; n = 1 control | Gauss 0.09861, 7.703e−3, 5.731e−4, 3.047e−6 against 1.6, 0.1778, 0.01975, 2.439e−4; CC 0.0125, 1.996e−4, 1.061e−7 against 0.5333, 0.05926, 7.316e−4; E(T₂) = 4/3; control 1.0991 < 4/3 | holds; equals published (4.14) | C01 |
| 5.4 bounded-variation rates | \|x\|, n = 4, 8, 16; ν = 2, c = 0.3, n = 20; sweep ν ≤ 3, c = 0, 0.3, 0.95, n = 4, …, 48; edges (ν, n) = (1,1), (2,1), (4,2); V = 0 | 0.0551496, 0.0183102, 0.0053784 against 0.169765, 0.0848826, 0.0424413; 2.771e−5 against 4.465e−4; 0 violations; edge (2,1): 0.0374 ≤ 0.679; sum: V/(πν · 2n⋯(2n + 1 − ν)) | holds; equals published (4.13) with total variation | C01 |
| Local copies (9 definitions) | compared with the owners' files on main and at the open head | all 9 bodies identical | verbatim | none |

- Source locators checked against the text: 5, in Trefethen 2008 (Theorem 4.1; (4.5); Theorem 4.5, (4.13) and (4.14); Theorem 5.1), in both the journal text and the archived report. The locators into the six books: 0.
- Library declarations opened at the pin: 6 (`trapezoidal_integral` and `trapezoidal_error_le_of_c2`, Mathlib/MeasureTheory/Integral/IntervalIntegral/TrapezoidalRule.lean:40, 252; `Polynomial.Chebyshev.node`, …/Chebyshev/Extremal.lean:52; `integral_eq_sumZeroes`, …/Chebyshev/ChebyshevGauss.lean:109; `exists_eq_const_mul_setIntegral_of_nonneg`, Mathlib/MeasureTheory/Integral/MeanValue.lean:116; `bernoulli`, Mathlib/NumberTheory/Bernoulli.lean:197). No Gauss, Radau, Lobatto, Romberg, Richardson, Clenshaw–Curtis or Euler–Maclaurin statement in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 22 sections in 7 roadmaps, six on main and ChebyshevSeriesAndRationalApproximation at its open head (3.2, 3.3, 3.4, 5.1, 5.2); each states what the contract says.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: 18 `declaration uses sorry` warnings and nothing else. The file has no `variable` line; `#check @name` on all 37 declarations shows every binder in its own signature.
- One-tactic probe (`simp`, `rfl`, `infer_instance`) on a copy: none of the 18 theorems closes.
- Automatic checks: all passed.
- Headlines: all 18 named theorems are statable at the pins and stated; none is a stand-in.

Overlap check: read QuadratureRulesAndPeanoKernels, PolynomialInterpolationAndBestApproximation, RungePhenomenonAndLebesgueConstants, ChebyshevSeriesAndRationalApproximation, SecondKindIntegralEquations, RungeKuttaOrderTheoryAndBSeries; nothing shared. QuadratureRulesAndPeanoKernels 4.1 is the signed-weight criterion for Lebesgue measure and distinct nodes, and lists Gauss, Clenshaw–Curtis, Romberg beyond one step and Euler–Maclaurin as not treated; 2.1 here is the positive-weight form for a general measure and dense set. RungeKuttaOrderTheoryAndBSeries uses Radau and Lobatto node polynomials on [0, 1] for collocation orders, not the rules' error theory.

Source independence: 6 passages compared with 2 texts of one source (Trefethen 2008, journal text and archived report), none shared; largest share Gautschi OP, 7 of 30 locators, all in its §1.4 and all in Layer 1; its text and table of contents could not be read, so the contents comparison rests on the locators: one layer of five draws on it.

Research link: Layer 5 states the Gauss and Clenshaw–Curtis rates of Trefethen (2008, Theorems 4.5 and 5.1), refined by Xiang–Bornemann (2012); Layers 1–4 are the classical error theory of Gautschi (2004), Brass–Petras (2011) and Kress (2014). Rests on the README's references and the two papers read.

## Not verifiable

- Gautschi, *Orthogonal Polynomials* (Corollary to Theorem 1.48, (1.4.14), (1.4.21)–(1.4.24), pp. 24–26): no legal copy; 1.1–1.4 verified by computation only.
- Gautschi, *Numerical Analysis* (§3.2.3(c), pp. 175–176; (3.84), (3.87), Theorem 3.2.2, p. 191): no legal copy; 2.2 checked against Trefethen 2008, Theorem 4.1, and 4.1 by computation.
- Stoer–Bulirsch ((3.3.4), p. 157; pp. 158–159; (3.4.3), p. 161; (3.4.7), p. 165): no legal copy; 3.1 and 4.2 verified by computation only.
- Brass–Petras (Theorems 5.2.1, 5.4.1, 7.1.1, 7.6.5; Definition 5.3.1): no legal copy; the constant sign of the Peano kernel of the Romberg entries rests on this citation.
- Kress (Theorem 12.4, Corollary 12.5, p. 222): no legal copy.
- Trefethen, *Approximation Theory and Approximation Practice*, Chapter 19 (Theorems 19.3–19.5, (19.6)–(19.10), the remark on 144/35): the author's page carries Chapters 1–6 only; the claim that (19.10) is misstated in the manuscript of 2018 was not checked against any copy.
- Ownership against the board's packages under review: the two listed (AnalyticNumberTheory, LawrenceVenkateshMethod) are unrelated by title and were not opened.

## Source issues

- none

## For the human reviewers

- Scope: six of the seven README sources are textbooks or monographs (Gautschi 2004 and 2012, Stoer–Bulirsch 2002, Brass–Petras 2011, Kress 2014, Trefethen 2013); the research input is Trefethen, SIAM Review 2008.
- Licence: README lines 427–430 and 606–607 rely on "the author's manuscript of 2018" of Trefethen's book for (19.10); where that copy was read is not stated, and the published editions were not compared.
- Licence: README lines 579–590 say the names of 1.1 and 3.1 follow lean-NASC (commit 609a366, Apache-2.0, `NASC/Quadrature.lean`), by the pull request's author; I did not open that repository.
- Not tested: Gautschi, *Orthogonal Polynomials* (largest share, 7 of 30 locators) could not be read; wording and arrangement were not compared with it.
