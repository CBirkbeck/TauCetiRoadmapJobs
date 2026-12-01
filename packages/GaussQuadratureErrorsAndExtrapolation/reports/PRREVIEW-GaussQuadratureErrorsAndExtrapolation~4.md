# Review of GaussQuadratureErrorsAndExtrapolation (pull request #3322 at 659bb65)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 37 lines changed since 180b7d6; the previous report had no finding, and its two small corrections and one format note are all repaired: 5.3, 5.4, the docstring of the bounded-variation theorem, the References and the description now describe the published Trefethen 2008 paper correctly, with page locators that I checked against the journal text. There are no small corrections and no format notes. Four points remain for the human reviewers (textbook scope, the unpublished manuscript of Trefethen's book, the names shared with lean-NASC, one source not read).

## Previous findings

- none: the previous report (of 180b7d6) had no finding (R). Its other remarks:
- C01 — repaired: 5.3 now reads "[Trefethen 2008, Theorem 4.5, (4.14), p. 77, for Gauss at every n ≥ 0]"; 5.4 "(4.13), p. 77] with the total variation in place of the Chebyshev-weighted norm"; the docstring drops "half its constant".
- C02 — repaired: the description now reads "this is Trefethen 2008, Theorem 4.5, (4.13), p. 77, with the total variation in place of the Chebyshev-weighted norm".
- N01 — repaired: 5.4 now reads "The author's manuscript of 2018 of [Trefethen] states (19.10) as … a bound that is false (Checks)"; the two clauses of reading history are gone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.4 Gauss bound against Trefethen 2008, Theorem 4.5, (4.13), p. 77 (changed attribution; statement unchanged) | \|x\| (ν = 1, V = 2), n = 4, 8, 16; source read at the locator | errors 0.0551496, 0.0183102, 0.0053784; bounds 0.1697653, 0.0848826, 0.0424413; source: 32V/(15πk(2n+1−k)^k), n ≥ k/2, journal p. 77 | holds; equals the published bound | none |
| 5.4 "weighted norm … at least the total variation" | f = \|x − c\|, c = 0, 0.3, 0.95 | V = 2; weighted norm 2/√(1 − c²) = 2, 2.0966, 6.4051; weight 1/√(1 − x²) ≥ 1 on (−1, 1) | true | none |
| 5.4 negative control, manuscript form of (19.10) | \|x\|, n = 8, 16 | 0.010865 and 6.182e−4, below the errors 0.0183102 and 0.0053784 | false bound, as the README says | none |
| 5.3 Gauss bound against Theorem 4.5, (4.14), p. 77 (changed attribution) | 1/(x − 2), ρ = 3, M = 3, n = 0, …, 3 | errors 0.09861, 7.703e−3, 5.731e−4, 4.194e−5; source form 64M/(15(1 − ρ⁻²)ρ^{2n+2}) = README form = 1.6, 0.1778, 0.01975, 2.195e−3 | holds; the two forms agree | none |
| References: the archived report's (4.14) is weaker | same instance | (ρ − 1)ρ^{2n+1} form: 2.133, 0.237, 0.02634, 2.926e−3; ratio (ρ + 1)/ρ = 4/3 | consistent with "earlier text" | none |
| Beyond this roadmap: Theorem 5.1, (5.1), p. 78, proof pp. 78–80 | source read at the locator | (5.1) on journal p. 78, same bound for n > n_k, n_k depending on k only; proof ends before §6 on p. 80 | locator right | none |
| `abs_integral_sub_quadrature_le_of_boundedVariation` (docstring only changed) | elaboration at this head | signature unchanged: Gauss range `ν ≤ 2 * n`, constant `32 / 15`, `(2 * n + 1 − ν) ^ ν` | agrees with README 5.4 | none |

The rows for the statements the diff does not touch stand as in the previous review, of 180b7d6.

- Source locators checked against the text: 4, all in the journal text of Trefethen 2008 read from the author's page (Theorem 4.5 with (4.13) and (4.14), p. 77; (4.5); Theorem 5.1 with (5.1), p. 78; the proof, pp. 78–80). The seeded sample falls in the changed passages only at 5.3 and 5.4.
- Library declarations opened at the pin: 0 new; the diff changes no Lean statement and names no library declaration.
- Cross-roadmap citations resolved: the diff adds none; none is reported missing on main or at the open heads.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean` at this head: 18 `declaration uses sorry` warnings and nothing else. The `#check` comparison and the one-tactic probe were not rerun: only a docstring changed.
- Automatic checks: all passed.
- Pull request text against this head: title and description agree (25 named headlines, 18 theorems, 10 definitions, 9 local copies, the supplier list, the journal pages for the 2008 paper, 0.0183 against 0.0109).
- Duplication and arrangement: not repeated; the diff adds, removes or reorders no layer, target or supplier.

Overlap check: read QuadratureRulesAndPeanoKernels, PolynomialInterpolationAndBestApproximation, RungePhenomenonAndLebesgueConstants, ChebyshevSeriesAndRationalApproximation, SecondKindIntegralEquations, RungeKuttaOrderTheoryAndBSeries (their scope as in the previous review; the change touches no owned object); nothing shared.

Source independence: changed passages only: 4 passages compared with 1 source (Trefethen 2008, journal text), none shared; largest share Gautschi OP, 7 of 30 locators, all in Layer 1; its text and table of contents could not be read; the arrangement was not compared again, the diff changing no layer.

Research link: Layer 5 states the Gauss and Clenshaw–Curtis rates of Trefethen (2008, Theorems 4.5 and 5.1), refined by Xiang–Bornemann (2012); Layers 1–4 are the classical error theory of Gautschi (2004), Brass–Petras (2011) and Kress (2014). Rests on the README's references and the two papers read.

## Not verifiable

- The References' description of the archived report of Trefethen 2008 (64/15 in (4.13), (ρ − 1)ρ²ⁿ⁺¹ in (4.14)): not reopened this round; it agrees with what the previous review read there.
- Trefethen 2008, partial proof of Theorem 4.5, p. 77: the text extraction shows the weakened factor as "1 − ρ" where 1 − ρ⁻¹ is needed; the page could not be rendered, so whether the print has the exponent is not known.
- Trefethen, *Approximation Theory and Approximation Practice*, Chapter 19, and the manuscript of 2018: no legal copy; the claim that the manuscript misstates (19.10) was not checked against any copy.
- Gautschi (both books), Stoer–Bulirsch, Brass–Petras, Kress: no legal copy, as in the previous review; the diff changes no locator into them.

## Source issues

- none

## For the human reviewers

- Scope: six of the seven README sources are textbooks or monographs (Gautschi 2004 and 2012, Stoer–Bulirsch 2002, Brass–Petras 2011, Kress 2014, Trefethen 2013); the research input is Trefethen, SIAM Review 2008.
- Licence: README lines 425–427 and 604–605 rely on "the author's manuscript of 2018" of Trefethen's book for (19.10); where that copy was read is not stated.
- Licence: README lines 577–588 say the names of 1.1 and 3.1 follow lean-NASC (commit 609a366, Apache-2.0, `NASC/Quadrature.lean`), by the pull request's author; I did not open that repository.
- Not tested: Gautschi, *Orthogonal Polynomials* (largest share, 7 of 30 locators) could not be read; wording and arrangement were not compared with it.
