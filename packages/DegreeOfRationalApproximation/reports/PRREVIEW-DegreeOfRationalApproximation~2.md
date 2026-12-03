# Review of DegreeOfRationalApproximation (pull request #3498 at cc14eb4)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 12 README lines changed since 06709e8: the previous report had no finding, and its one small correction (the two Tau Ceti files absent at the pin) and its one format note (the unexplained "(5.53)" in §3.4) are both repaired, the new sentence of §3.4 being correct as computed. The three cited books still could not be read legally, so the two new equation locators into Braess, like all the others, are left to the human reviewers.

## Questions for the author

- Rivlin's exercises 3.4.6–3.4.7 are placed on pp. 169–170 and 3.4.10–3.4.12 on p. 180, with Theorem 3.6 on pp. 171–172 between them. Is p. 180 right for all three? The book could not be read here.
- §3.1 attributes to [B, Ch. V, §5E, p. 153] Newman's bound with "type (n + 1, n), constant 1". Is the constant 1 there stated for every n, or from some n on? The book could not be read here; the README's own route gives 3 and is complete without it.

## Previous findings

- none: the previous report (of 06709e8) had no finding (no R-numbered remark).
- Its C01 — repaired: the item "formalized in Tau Ceti" is gone from "Not owned" in "Scope and ownership"; the README no longer names a Tau Ceti file, and the route of §1.1 proves the Fejér bound itself.
- Its N01 — repaired: §3.4 now reads "a polynomial p of degree n whose quotient x (p(x) − p(−x))/(p(x) + p(−x)), the form of §3.1 [B, (5.53), p. 153], has the stated error", and the *Needs:* line names the quotient.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.4 route, new sentence: the error of x (p(x) − p(−x))/(p(x) + p(−x)) is 2x p(−x)/(p(x) + p(−x)) for x > 0 | p = (x + 0.3)(x + 0.05)(x + 1.7) at x = 0.1, 0.5, 0.9; algebra | Both sides −0.0347826, 0.1003717, 0.2177936. x − x(p − p⁻)/(p + p⁻) = 2x p⁻/(p + p⁻) identically | true | none |
| 3.4 type of the quotient against the headline E_(n+1,n) | deg p = 3, deg p = 2 | n = 3: numerator x·(odd part), degree 4 = n + 1; denominator even part, degree 2 ≤ n. n = 2: degrees 2 and 2 | type (n + 1, n), as stated | none |
| 3.4 "the form of §3.1" and the *Needs:* line | §3.1 prose (line 235) and `newmanFun` (`Suggested.lean` line 178) | Both are x (p(x) − p(−x))/(p(x) + p(−x)); §3.1 gives the same error 2x p(−x)/(p(x) + p(−x)) for x ≥ 0 | agree | none |
| Scope, "Not owned" after the deletion | search of the README for Tau Ceti paths and for "formalized" | no hit; the pinned Tau Ceti has no `Analysis/Polynomial/BestApproximation.lean` and no `Analysis/Fourier/Fejer.lean`, and nothing in the README says it has | consistent | none |

The rows for the untouched statements stand as in the previous review, of 06709e8; `Suggested.lean` is unchanged since that head.

- Source locators checked against the text: 0 of the 2 new ones ([B, (5.53), p. 153], [B, (5.54), p. 153]); B could not be read legally.
- Library at the pin: the two directories named by the deleted item listed again; neither file exists, and the README no longer cites them.
- Cross-roadmap citations in the changed passages: ChebyshevSeriesAndRationalApproximation 7.1 (unchanged, exists at its open head); the search of main and of all open heads reports no citation and no Lean name found nowhere.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning (18 theorems), the five `#check` lines print their types. The diff changes no Lean statement, so the padding probe and the signature comparison stand as before.
- Pull request text against this head: the description now places the two Tau Ceti files "after the pin (not consumed)", which agrees with the README; counts (18 theorems, 4 owned definitions, 9 local copies), suppliers and errata agree with the head. No layer, heading or declaration was added or removed.

Overlap check: read ChebyshevSeriesAndRationalApproximation, GaussQuadratureErrorsAndExtrapolation, StiffStabilityDAEsAndGeometricIntegration, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, PolynomialInterpolationAndBestApproximation, MatrixFunctionsAndMatrixEquations, RungePhenomenonAndLebesgueConstants; nothing shared (as in the previous review for the first, third, fifth and sixth; the change touches no ownership statement other than deleting a pointer, and no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 0 passages compared with 0 sources, because B, the only source the changed passages cite, could not be read legally; largest share B, 22 of 37 locators; no layer was added, removed or reordered, so the arrangement was not compared again (and the contents of B were not read).

Research link: Layer 3 gives the elementary bounds that Stahl's asymptotics E_nn(|x|) ∼ 8e^(−π√n) sharpens, Layer 5 those that the Gonchar–Rakhmanov limit sharpens, and Layer 4 is Meinardus's asymptotics in Braess's proof; this rests on the README ("Beyond this roadmap", §4.2), which gives no years.

## Not verifiable

- The two new locators [B, (5.53), p. 153] and [B, (5.54), p. 153] in §3.4: Braess, *Nonlinear Approximation Theory*, is behind a publisher paywall. The algebra they are cited for was computed here and is correct whatever the equation numbers are.
- As before: every locator into B, into R (Rivlin, *Chebyshev Polynomials*) and into T (Trefethen, Chapter 25); no legal copy of any of the three was found.
- As before: the limit in §4.2, the constants of Schönhage's theorem in §5.2, the bound 54^(−n)/2 of §5.4 and the bound of §3.4 for n ≥ 27 were checked for consistency at small parameters only.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as having no declaration under it; it is followed by the five `#check` lines that pin Mathlib names, which is what such a comment is for.

## Source issues

- none

## For the human reviewers

- Not tested: B has the largest share of the locators (22 of 37) and could not be read; wording and arrangement were not compared. By the README's page ranges, Layers 4, 5, 3 draw on Ch. V pp. 137–140, 140–145, 152–157.
- Licence: T is cited from "the author's manuscript" (README, References), with no public location given; no legal copy was found.
- Licence: the description names a public formalisation by the pull request's author (lean-CKMA, `CKMA/Analysis/Approximation/Polynomial/Newman.lean`); `Suggested.lean` was not compared with it.
- Not tested: R could not be read either; the nine locators of Layer 1 are unchecked.
