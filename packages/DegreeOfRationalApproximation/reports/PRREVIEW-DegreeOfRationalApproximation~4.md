# Review of DegreeOfRationalApproximation (pull request #10500 at 3cc6786)

**Verdict:** accepted

**Summary.** Accepted: the corrected Padé normalization is unchanged, and the revised description and both editorial fingerprint classifications agree with it. There are no findings or small corrections; one earlier format note remains, without blocking acceptance. The earlier source-access and licence questions remain for human reviewers.

## N01 — The Check in §5.3 uses Lean evaluation syntax

In `TauCetiRoadmap/DegreeOfRationalApproximation/README.md`, line 461, `4! · (padeDen 1 3).eval (−1)` could read “4!·q(−1), for the normalized denominator q of the (1, 3) approximant.” This retains the previous review's optional format note.

## Previous findings

- No R-numbered finding remained in the previous review.
- C01 — repaired: both entries in `goals/fingerprint-changes/DegreeOfRationalApproximation-fx1-pade-integral-scaling.toml` now say `editorial`; their notes and the description correctly distinguish the unchanged theorem from its corrected route and Check.
- N01 — not repaired: the Check at README line 461 is unchanged; the optional wording suggestion is retained above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.3 normalization Check, cited by the description and fingerprint notes | m = 1, x = 1; exact rational arithmetic | Integral: 24 + 18 + 6 + 1 = 49; normalized q(−1) = 49/24; 4!q(−1) = 49; 5!q(−1) = 245 | Correct normalization; wrong scale distinguished | None |

The rows for untouched statements stand as in the previous review of `925cff0`.

- Incremental diff: 0 folder lines; no outside change except the PR's own fingerprint record. Against the merge base: 14 README lines, no heading, target, declaration or supplier removed or added.
- Fingerprints: 2 editorial entries compared with the destination branch and head; the error bound, hypotheses, dependencies and Lean signature are unchanged. The record check reads both as editorial, with 0 problems.
- Source sample: 0 newly changed targets or locators; the previous source limitations stand. No new library audit or one-tactic probe was needed because no Lean statement changed.
- Supplier citation rechecked: MatrixFunctionsAndMatrixEquations §4.1 on main, README lines 410–418 and Suggested.lean lines 352–359, supplies the normalized Padé polynomials used in §5.3; the local definitions agree.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 42ec43dccaf7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic gate: no substance failure, including no supplier gap; only the section-heading false positive described below. Targeted build passed; direct elaboration passed with only `sorry` warnings (the build also emitted a module-system advisory for the existing Mathlib import).
- PR title and description: all three bullets agree with README §5.3 and the record; no Lean change or omitted supplier/section change. The supplied elaborated type of `norm_exp_neg_sub_pade_le` retains x ≥ 0 and both conclusions.
- Filed text: none found.

Overlap check: unchanged from the audit of `925cff0`, which read ChebyshevSeriesAndRationalApproximation, PolynomialInterpolationAndBestApproximation and GaussQuadratureErrorsAndExtrapolation; no new shared ownership. MatrixFunctionsAndMatrixEquations §4.1 owns the exponential Padé polynomials; this roadmap owns their half-line bound. The unchanged overlap with #6810 is still reported to merge cleanly.

Source independence: changed passages only; 0 passages compared with 0 sources because no folder passage changed since `925cff0`. The inherited largest share is B, 22 of 37 locators, whose text remains unverified; no layer was added, removed or reordered, so arrangement was not rechecked.

Research link: Layer 3 gives the elementary bounds that Stahl's asymptotics for E_nn(|x|) sharpen, Layer 5 those that the Gonchar–Rakhmanov limit for e^(−x) on [0, ∞) sharpens, and Layer 4 is Meinardus's asymptotics as proved by Braess (1986); this rests on the README ("Beyond this roadmap", §4.2), which gives no other years.

Scope: mainstream mathematics — the change corrects a proof route and adds no target. The headline targets are stated in Braess, *Nonlinear Approximation Theory* (Springer, 1986; publisher's page seen, DOI 10.1007/978-3-642-61609-9) and Rivlin, *Chebyshev Polynomials* (Wiley, 2nd ed., 1990; library catalogues seen); Trefethen (SIAM, 2013) not verified.

## Filed text

Filed text: none found.

## Not verifiable

- B, Ch. V, (5.19), p. 143, proof p. 144: the previous review found only the publisher's paywall and no legal copy. That source limitation remains; no new locator or source comparison was required this round.

Automatic checks set aside as false positives: the section comment “Mathlib names used in the routes” in `Suggested.lean`, line 301, was reported as having no declaration under it; lines 303–307 contain the five `#check` commands it describes, so it is not an empty target section.

## Source issues

- none

## For the human reviewers

- Not tested: B (Braess) has the largest share of the locators (22 of 37) and could not be read; the wording of the changed passage was not compared with it.
- Licence: T is cited from "the author's manuscript" (README, References), with no public location given; untouched by this change.
