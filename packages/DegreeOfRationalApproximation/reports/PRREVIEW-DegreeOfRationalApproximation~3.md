# Review of DegreeOfRationalApproximation (pull request #10500 at 925cff0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `42ec43d`. Accepted: no finding; one small correction and one format note, neither blocking. The change rewrites the proof route of §5.3 and extends its first Check; the new scale `(4m)!`, the sign `(−1)^(m+1)`, both integrals, the polynomial identity, the factor `27^(−m)` and the values 49 and 245 were all recomputed and are correct, and the sentence it replaces ("scaled by (m + 4m)!") was indeed wrong. The one locator of the changed passage, into Braess, could not be read legally and is left to the human reviewers, as in the earlier reviews.

## C01 — The record classifies the change as `strengthened`, but what §5.3 asks to be proved is unchanged

The record under `goals/fingerprint-changes/` marks both units (`5.3` and its item `3m`) as `strengthened`, which reopens them: `TauCetiRoadmap/DegreeOfRationalApproximation/STATUS.md` (line 33) records "all of §5.3" as done, and that completion would no longer carry over. The statement of the item is word for word the one at the merge base (for x ≥ 0 the denominator is positive at −x and the error is at most 3^(−3m)), the declaration `norm_exp_neg_sub_pade_le` in `Suggested.lean` is untouched, and the *Needs:* line is the same. Only the route (the scale factor, the sign, where the inequality holds) and a Check changed; a route is not mandatory and a Check is not a target. By the repository's rule ("editorial: what must be proved is unchanged, as when … a statement is reworded, or a typo is fixed") the kind would be `editorial` for both entries. `strengthened` is the cautious choice and asserts nothing false, so this does not block; if it is kept on purpose, nothing else needs to change. If it is changed, the description's third bullet ("Record the corrected check as strengthened") follows it.

## N01 — The new Check writes its value with a Lean expression

In the first Check of §5.3 (line 461), `4! · (padeDen 1 3).eval (−1)` is Lean syntax inside a Check, which the other Checks of the roadmap avoid; "4!·q(−1) for the denominator q of the (1, 3) approximant" says the same. That line is also about 130 characters long, the only one in the file past 100.

## Previous findings

- none: the previous report on this roadmap (of another pull request, at `cc14eb4`) had no finding, no small correction and no format note open.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | MatrixFunctionsAndMatrixEquations 4.1 | yes, on main: `### 4.1 The Padé approximants` (README line 410) | yes: defines `padeNum`, `padeDen`; the bodies in its `Suggested.lean` (lines 352–359) equal the local copies here (lines 219–227) | the *Needs:* line itself is unchanged |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3 route: the scale is (4m)! | §4.1 scales by (m + n)!; (m, n) = (m, 3m) | (m + 3m)! = (4m)!; the base text's (m + 4m)! = (5m)! is 120 at m = 1, not 24 | new text correct, old wrong | none |
| 5.3 route: `q(−x) = ∫₀^∞ [t(t + x)³]^m e^(−t) dt` | §4.1 at z = −x, n = 3m; (m, x) = (1, 1), (1, 2.5), (2, 1), (2, 2.5), (3, 1), (3, 2.5) | (4m)!·padeDen: 49, 122.125, 84158, 238986.40625, 1005151902, 2948110046.777; integral (Simpson): same to 10 digits | true | none |
| 5.3 route: `e^(−x) q(−x) − p(−x) = (−1)^(m+1) ∫₀^x [t³(x − t)]^m e^(−t) dt` | sign: (−1)^(3m)·(−x)^(4m+1), then t = ux; same six pairs | (−1)^(7m+1) = (−1)^(m+1). m=1: 0.0260926 both sides at x=1, 1.0246305 at 2.5; m=2: −0.00198989, −2.8011718; m=3, x=2.5: 9.13282 | true | none |
| 5.3 route: `t(x + t)³ = 27t³(x − t) + t(x + 7t)(x − 2t)²` | 169 rational points (t, x), exact arithmetic; degree 4 | equal at all 169 points, more than a degree-4 identity in two variables needs | true | none |
| 5.3 route: numerator integral ≤ 27^(−m) × denominator integral | on [0, x] the remainder term t(x + 7t)(x − 2t)² ≥ 0 and t³(x − t) ≥ 0; six pairs | ratios 5.3·10⁻⁴, 8.4·10⁻³ (≤ 0.037037); 2.4·10⁻⁸, 1.2·10⁻⁵ (≤ 0.0013717); 1.7·10⁻¹³, 3.1·10⁻⁹ (≤ 5.08·10⁻⁵) | true | none |
| 5.3 headline: error ≤ 3^(−3m), denominator positive (statement unchanged) | m = 1, 2, 3, grid on [0, 40]; README against `norm_exp_neg_sub_pade_le` | sup 0.0239208, 0.00084062, 3.0534·10⁻⁵ against 0.037037, 0.0013717, 5.0805·10⁻⁵; Lean: x ≥ 0, `padeDen m (3 * m)`, bound (1/3)^(3m), as the README | true, agree | none |
| 5.3 Check, new sentences: 49 and 245 | ∫₀^∞ t(t + 1)³ e^(−t) dt term by term; padeDen 1 3 at −1 | 4! + 3·3! + 3·2! + 1! = 24 + 18 + 6 + 1 = 49; padeDen value 1 + 3/4 + 1/4 + 1/24 = 49/24; ×24 = 49, ×120 = 245; q(−1) = 1 + 6 + 18 + 24 = 49 | true | N01 |
| 5.3 Check, first sentence (unchanged): p(−x) = 24 − 6x, q(−x) = x³ + 6x² + 18x + 24 | 24·padeNum 1 3 at 0, −1, −2; 24·padeDen 1 3 at 0, −1, −2, −3 | 24, 18, 12 and 24, 49, 92, 159; the cubic gives 24, 49, 92, 159 | true | none |
| 4.1 (cited by the changed text; unchanged) | (m, n) = (m, 3m) at z = −x as above | p, q integrals and remainder reproduce the six rows above | consistent with 5.3 | none |

- Source locators checked against the text: 0 of 1 in the changed passage ([B, Ch. V, (5.19), p. 143, proof p. 144], unchanged by the diff); B could not be read legally.
- Library at the pin: `TauCeti/RingTheory/PowerSeries/Pade.lean` is the only Padé file of the pinned Tau Ceti; it has no `norm_exp_neg_sub_pade_le`, so the README names no realising declaration for §5.3 and none is owed at the pin.
- Cross-roadmap citations resolved: 1 (the table above); the search of main and of the open heads lists no citation and no Lean name found nowhere.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 42ec43dccaf7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning, the five `#check` lines print their types. The diff changes no Lean line, so the one-tactic probe and the signature comparison were not repeated.
- Record at the merge base against the head: no layer, heading, item or declaration removed, renumbered or retitled; nothing changed outside the folder but the pull request's own fingerprint record.
- Pull request text against this head: the title and the three bullets agree with the diff (scale (4m)!, the contributions 24, 18, 6, 1 with total 49, kind `strengthened`, no Lean change); the linked run on the author's fork was not opened.
- Filed text: none found.

Overlap check: read ChebyshevSeriesAndRationalApproximation, PolynomialInterpolationAndBestApproximation, GaussQuadratureErrorsAndExtrapolation; nothing shared (the first owns formal Padé approximation over a field in its Layer 8, MatrixFunctionsAndMatrixEquations 4.1 owns the Padé polynomials of e^z, and the (m, 3m) bound on [0, ∞) is stated only here; the other open pull request that touches this folder merges cleanly with this one).

Source independence: changed passages only; 0 passages compared with 0 sources, because B, the only source the changed passage cites, could not be read legally; largest share B, 22 of 37 locators; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 gives the elementary bounds that Stahl's asymptotics for E_nn(|x|) sharpen, Layer 5 those that the Gonchar–Rakhmanov limit for e^(−x) on [0, ∞) sharpens, and Layer 4 is Meinardus's asymptotics as proved by Braess (1986); this rests on the README ("Beyond this roadmap", §4.2), which gives no other years.

Scope: mainstream mathematics — the change corrects a proof route and adds no target. The headline targets are stated in Braess, *Nonlinear Approximation Theory* (Springer, 1986; publisher's page seen, DOI 10.1007/978-3-642-61609-9) and Rivlin, *Chebyshev Polynomials* (Wiley, 2nd ed., 1990; library catalogues seen); Trefethen (SIAM, 2013) not verified.

## Filed text

Filed text: none found.

## Not verifiable

- The locator [B, Ch. V, (5.19), p. 143, proof p. 144] of §5.3, with its remark on "(5.18)": Braess's book is behind the publisher's paywall and no legal copy was found. The route the change writes was verified by computation and does not depend on the source.
- The sup errors of the Check were recomputed on a grid of [0, 40] with step 0.01, not proved.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` ("Mathlib names used in the routes") was reported as having no declaration under it; it is followed by the five `#check` lines that pin Mathlib names, which is what such a comment is for, and the diff does not touch it.

## Source issues

- none

## For the human reviewers

- Not tested: B (Braess) has the largest share of the locators (22 of 37) and could not be read; the wording of the changed passage was not compared with it.
- Licence: T is cited from "the author's manuscript" (README, References), with no public location given; untouched by this change.
