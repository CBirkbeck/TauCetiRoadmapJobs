# Review of DegreeOfRationalApproximation (pull request #3498 at 06709e8)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result was recomputed or re-derived (degenerate cases, the routes of §§1.1–1.3, 2.1–2.2, 3.1–3.3, 4.1, 5.2–5.4, and the numerical Checks), `Suggested.lean` elaborates with `sorry` as its only warning, and the supplier direction is clean. There is one small correction and one format note, neither blocking. None of the three cited books could be read legally, so no source locator, no wording and no table of contents was checked against the text: that is left to the human reviewers.

## C01 — The two Tau Ceti files that "Scope and ownership" calls formalized are not in the pinned Tau Ceti

In "Not owned" (README lines 542–545) the item "formalized in Tau Ceti" names `TauCeti/Analysis/Polynomial/BestApproximation.lean` (the error of best polynomial approximation and de la Vallée-Poussin's polynomial bound) and `TauCeti/Analysis/Fourier/Fejer.lean` (nonnegativity of the Fejér kernel). A reader who opens the library at the pin of this pull request (Tau Ceti 2fd255d) finds neither: `TauCeti/Analysis/Polynomial/` has no `BestApproximation.lean`, `TauCeti/Analysis/Fourier/` has no `Fejer.lean`, and the only Fejér material at the pin is the private `fejerSum` of `TauCeti/Analysis/Bochner/Herglotz.lean`. An implementer of §1.1 who relies on the second file for `|σ_k(f)| ≤ M` has nothing to import.

The smallest change: drop the item, or name declarations that exist at the pin. If the Fejér bound is not in the library, the route of §1.1 already proves it (a nonnegative kernel of mean 1), so nothing else changes.

## N01 — The route of §3.4 refers to "(5.53)" without saying what it is

In §3.4 (lines 321–323 and the *Needs:* line 327) "a polynomial of degree n whose function (5.53) has the stated error" and "§3.1 (the form (5.53) of the error)" use a source equation number that the README never states, so a reader without the book cannot tell which function is meant. If it is the quotient `x (p(x) − p(−x))/(p(x) + p(−x))` of §3.1 with its error `2x p(−x)/(p(x) + p(−x))`, saying so in words would do.

## Questions for the author

- Rivlin's exercises 3.4.6–3.4.7 are placed on pp. 169–170 and 3.4.10–3.4.12 on p. 180, with Theorem 3.6 on pp. 171–172 between them. Is p. 180 right for all three? The book could not be read here.
- §3.1 attributes to [B, Ch. V, §5E, p. 153] Newman's bound with "type (n + 1, n), constant 1". Is the constant 1 there stated for every n, or from some n on? The book could not be read here; the README's own route gives 3 and is complete without it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 mean: reproduction, 3M, 4Eₙ | n = 0, 1, 2; T_(n+1); kernel norm | n = 0: empty sum, τ = 0, so n ≥ 1 needed (Lean has it). τ = 2σ_(2n−1) − σ_(n−1). T_(n+1) ↦ (n−1)/n. ‖V₁‖₁ = 1.4359911 | true | none |
| 1.1 kernel norm independent of n | identity Σ csc²(u + πl/n) = n² csc²(nu) | numerator period 2π/n; integral reduces to ∫\|1 + 2cos θ\|/2π = 1/3 + 2√3/π = 1.43599112 | true | none |
| 1.2 (π/4)\|a_(n+1)\| ≤ Eₙ | \|x\| at n = 1, 5; clamp(10x) at n = 0 | ∫₀^π \|cos((n+1)θ)\| = 2 gives 4/π. 1/3 ≤ 1/2; 1/35 ≤ 0.0676; a₁ = 1.2711143, (π/4)a₁ = 0.9983308 ≤ 1 | true | none |
| 1.2 tail (3.36), prose | coefficient of T_k in f − τf | n < k < 2n: 1 − (2n − k)/n = (k − n)/n; k ≥ 2n: 1 | true | none |
| 1.3 projection of \|x\| | a₀, a₂, a₄, a₆; s_n(0); x = 1, n = 2 | 0.636620, 0.424413, −0.084883, 0.036378; s_n(0) telescopes to 2/(π(2⌊n/2⌋+1)); tail equal; 0.06103 at x = 1 | true | none |
| 1.3 Eₙ(\|x\|) ≥ 1/(2π(2n−1)) | n = 0, 1, 2, 3, 4 | n = 0: −1/(2π) < 0 trivial. max of 2⌊k/2⌋+1 over n ≤ k ≤ 2n−1 is 2n−1. \|τ(0)\|/4 = 0.159155, 0.053052, 0.038905, 0.027284 | true | none |
| 1.3 exact order, prose | both inequalities | n/(2π(2n−1)) > 1/(4π); 2⌊n/2⌋+1 ≥ n | true | none |
| 2.1 lower bound with defect | r = 0; n = 0; a > b; three Checks | deg(P₀Q − PQ₀) ≤ max(μ+n, m+ν) = m+n−d; r = 0: d = n, m+2 points, m+1 zeros of P. E₀₀ = 0.55125; x ∈ R₁₁ with 2 points | true | none |
| 2.2 evenness | a < 0, a = 0; r = 0 | empty or one-point interval: trivial. Even coprime P, Q: P(−x) = ±P, both odd impossible unless P = 0 | true | none |
| 2.2 substitution x ↦ x² | a = −1, a = 0; (0,0), (1,1), (2,2) | a = −1: 0 against 1/2. E₁₁(√x) = 0.043689012692076 with a = λ, b = 3.1914879, c = 2.3829758 equioscillating at the four stated points | true | none |
| 3.1 Newman's function, type and 3e^(−√n) | n = 0, 1, 2, 4, 16, 64; ξ = e^(−1/n) | N₀ = 0, N₁ = x². Sup errors 0.25, 0.088143, 0.027823, 0.0014713, 1.2433·10⁻⁵. 2Sₙ ≥ √n: 1.5138 ≥ 1.4540. Control 0.0025520 > 0.0010064 | true | none |
| 3.1 ratio bound R ≤ e^(−2Sₙ) | n = 2, 5, 10 | 0.20672 ≤ 0.22938; 0.031114 ≤ 0.042113; 0.0032347 ≤ 0.0058020 | true | none |
| 3.2 Braess's lemma | n = 0, p = 1; n = 1, p = 1 and x + 1; zero at 0; constant p | n = 0 fails (1 ≯ 1). ∫ log t dt/t = −π²n/2; zeros contribute > −π²k/2; 3 − 2√2 = 0.171573 > e^(−π) = 0.043214 | true for n ≥ 1 | none |
| 3.3 E_nn(\|x\|) ≥ e^(−π√(n+1)) | n = 0, 2; p = P + xQ ≠ 0; odd n | \|x p(−x)/p(x)\| ≤ λ on (λ, 1] from \|p(x) − p(−x)\| ≤ 2\|p(x)\|. 0.043214 ≤ 1/2; 0.0043334 ≤ 0.043689 | true | none |
| 3.4 E_(n+1,n)(\|x\|) ≤ 6n e^(−π√n+7) | n = 3, 16, 26, 27 | 85.539, 0.36714; bound ≥ 3e^(−√n) for n ≤ 26 (0.018889 ≥ 0.018308), so §3.1 implies it there; 0.014457 < 0.016613 at 27 | consistent; n ≥ 27 rests on the source | none |
| 4.1 Perron's integrals and remainder | (1,0), (0,1), (1,1), (2,2); z = 1/3 | (1,0): e^z − 1 − z = z²∫(1−u)e^(uz), difference 2.8·10⁻¹⁶; with u in place of 1 − u, 0.0073126. (0,1): −z²∫u e^(uz) = e^z(1−z) − 1 | true | none |
| 4.2 Meinardus's asymptotics | (0,0), (1,0), (1,1); filter | sinh 1/1 = 1.1752; 0.2788/0.25 = 1.1152; formula 1/48 at (1,1). e^x − u = 2Re(e^z̄ δ) − \|δ\|² checked | consistent; the limit rests on the source | none |
| 5.1 `expDecayError` | (0,0), (m,0), (0,1) | zero function gives 1 in the set; E₀₀ = 1/2; stated (0,1) approximant: errors −0.0935703, +0.0935703, −0.0935703, sup 0.0935703 | determined | none |
| 5.2 Taylor reciprocals ≤ 2^(−n) | n = 0, 1, 2, 4, 8 | error = −∫₀^x tⁿe^(−t)/∫₀^∞(t+x)ⁿe^(−t). Sup 0.20363, 0.068997, 0.011483, 0.00049303 | true | none |
| 5.2 Schönhage's bounds | n = 0, 1; Laguerre coefficients | 0.068041 ≤ 0.5 ≤ 1.4142; 0.052705 ≤ 0.280711. Coefficients (−1)^k 4/3^(k+1), tail 2/9^(n+1), 2/9 at n = 0 | consistent; rests on the source | none |
| 5.3 (m, 3m) Padé ≤ 3^(−3m) | m = 0, 1, 2, 3; identity; (1,1) control | t(x+t)³ − 27t³(x−t) = t(x+7t)(x−2t)² expanded. Sup 0.023921, 0.00084062, 3.0534·10⁻⁵. Control 0.875, 0.99601 | true | none |
| 5.4 degree reduction | n = 0, 1; deg q < n | α = lim p/q, \|α\| ≤ ε, deg(p − αq) ≤ n − 1 in both cases. E₁₀ = 1/2 > 0.187141 | true for n ≥ 1 | none |
| 5.4 E_nn(e^(−x)) ≥ 54^(−n)/2 | n = 0, 1 | n = 0: 1/2 = E₀₀. n = 1: 0.0092593 ≤ E₀₁/2 = 0.046785 ≤ E₁₁ | consistent; rests on the source | none |
| Scope: Tau Ceti files (C01) | the two named paths at pin 2fd255d | neither file exists; `fejerSum` private in `TauCeti/Analysis/Bochner/Herglotz.lean` line 75 | false pointer | C01 |

- Source locators checked against the text: 0 of 35 (20 to B, 9 to R, 6 to T); none of the three texts could be read legally.
- Library declarations opened at the pins: the five pinned by `#check` (types printed by the elaboration), `Set.domRestrict` (Mathlib `Data/Set/Monotone.lean` line 115), `TauCeti.chebyshevTHilbertBasis` (`TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/HilbertBasis.lean` line 30); the two files of C01 looked for and not found.
- Cross-roadmap citations resolved: ChebyshevSeriesAndRationalApproximation 1.1, 1.4, 1.5, 3.1, 3.2, 7.1, 7.2, 8.1 at its open head; PolynomialInterpolationAndBestApproximation 2.1, 2.2, 5.2; MatrixFunctionsAndMatrixEquations 4.1; LaguerreJacobi 1.1, 1.3, 2.3; ClassicalApproximationSpaces CA-C02 on main; StiffStabilityDAEsAndGeometricIntegration 1.1 at its open head. All exist with the cited content.
- Local copies: the nine copied definitions agree character for character with their owners' `Suggested.lean` files.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings, no error, no other warning. One-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`, `positivity`) on a copy: all 18 theorems stay open, so nothing is padding. The elaborated types of all 31 declarations were compared with the README; no binder is lost and the generality agrees.
- Headline theorems (all stated in `Suggested.lean`, none unstatable): the mean with constants 3 and 4, Rivlin's coefficient bound, the projection of \|x\|, Eₙ(\|x\|) ≥ 1/(2π(2n−1)), the lower bound with defect, evenness, the substitution, Newman's function, Braess's lemma, the lower bound e^(−π√(n+1)), the upper bound with exponent π, Perron's integrals, Meinardus's asymptotics, Taylor reciprocals, Schönhage, the (m, 3m) Padé bound, degree reduction, the geometric lower bound.
- The pull request's title and description agree with the head: 18 theorems, 4 owned definitions, 9 local copies, pins Mathlib 1b1ccf4 and Tau Ceti 2fd255d, suppliers and the four recorded errata as stated.

Overlap check: read ChebyshevSeriesAndRationalApproximation, PolynomialInterpolationAndBestApproximation, MatrixFunctionsAndMatrixEquations, StiffStabilityDAEsAndGeometricIntegration, ClassicalApproximationSpaces; nothing shared (the first lists Newman's theorem and Stahl's asymptotics as beyond its scope; the Padé polynomials stay with MatrixFunctionsAndMatrixEquations 4.1; the torus operators stay with ClassicalApproximationSpaces CA-C02). Ownership against the 25 open pull requests whose files were given was checked through the search of all open heads; no other owner of Newman's, Braess's, Meinardus's, Schönhage's or Perron's results was found.

Source independence: 0 passages compared with 0 sources, because none of B, R, T could be read legally; largest share B, 20 of 35 locators; contents of B not read, so the arrangement was not compared.

Research link: Layer 3 gives the elementary bounds that Stahl's asymptotics E_nn(|x|) ∼ 8e^(−π√n) sharpens, Layer 5 those that the Gonchar–Rakhmanov limit sharpens, and Layer 4 is Meinardus's asymptotics in Braess's proof; this rests on the README ("Beyond this roadmap", §4.2), which gives no years.

## Not verifiable

- Every locator into B (Braess, *Nonlinear Approximation Theory*): the text is behind a publisher paywall; this covers the sampled targets 2.1, 2.2, 3.1–3.4, 4.1, 4.2, 5.2–5.4 and the four errata the README records.
- Every locator into R (Rivlin, *Chebyshev Polynomials*): no legal copy found; this covers the sampled targets 1.1–1.3.
- Every locator into T (Trefethen, Chapter 25): no legal copy found (the README cites the author's manuscript); this covers 2.2, 3.1 and "Beyond this roadmap".
- The limit in §4.2, the constants of Schönhage's theorem in §5.2, the bound 54^(−n)/2 of §5.4 and the bound of §3.4 for n ≥ 27 were checked only for consistency at small parameters, not against a proof.
- Numerical Checks not recomputed: Braess's function in §3.4 (its construction is not fully stated), the Remez values of §1.3 for n = 4, 8, 16 and of §4.2 beyond (0,0), (1,0), (1,1), and the 50-digit claims.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as having no declaration under it; it is followed by the five `#check` lines that pin Mathlib names, which is what such a comment is for.

## Source issues

- none

## For the human reviewers

- Not tested: B has the largest share of the locators (20 of 35) and could not be read; wording and arrangement were not compared. By the README's page ranges, Layers 4, 5, 3 draw on Ch. V pp. 137–140, 140–145, 152–157.
- Licence: T is cited from "the author's manuscript" (README, References), with no public location given; no legal copy was found.
- Licence: the description names a public formalisation by the pull request's author (lean-CKMA, `CKMA/Analysis/Approximation/Polynomial/Newman.lean`); `Suggested.lean` was not compared with it.
- Not tested: R could not be read either; the nine locators of Layer 1 are unchecked.
