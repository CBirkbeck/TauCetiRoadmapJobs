# Review of SpatialCoxAndClusterProcesses (pull request #3389 at 8a2cf62)

**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review (joint measurability of a Gaussian field with only almost surely continuous paths) is repaired, and the rewritten existence bullet of 3.1 is correct as stated, with each of its hypotheses needed. No finding, no small correction and no format note. The overlap with the open PointProcesses proposal, one licence and the ten sources that could not be read remain for the human reviewers.

## Previous findings

The previous review (of 9187f92) had no finding; its one small correction:

- C01 — repaired: "Almost surely continuous paths suffice: then a version of Y, with the same finite-dimensional laws, is jointly measurable […]; when every path is continuous, Y itself is jointly measurable" (README lines 459–463).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.1 Existence, first sentence (changed) | Y(x) = ξ·abs(x)^(−1/2), Y(0) = 0, ξ standard normal, μ Lebesgue on ℝ | jointly measurable and Gaussian; ∫ over [−1, 1] of exp(ξ/√abs(x)) is ∞ when ξ > 0, probability 1/2 | local integrability needed and present |
| 3.1 Existence, version clause (changed) | Y = G + 1 on the diagonal copy of a non-Borel V in the Cantor set (previous C01) | Y not jointly measurable; Y′ = Y on the continuity event, 0 off it, is Carathéodory, Y′(x) = Y(x) a.s. for each x | "a version" true; "Y itself" only for all paths continuous, as now written |
| 3.1 Existence, local boundedness (changed) | S = ℝ, K = [−a, a]; μ = dx/abs(x) (not locally finite) | ∫_K exp(Y) dμ ≤ μ(K) · sup_K exp(Y) < ∞; with dx/abs(x): ∞ near 0 since exp(Y(0)) > 0 | "for μ locally finite" needed and present; compact closure of windows from the Conventions |
| 3.3 `stationary_logGaussianCox_iff` (cites the passage) | hypotheses in Lean | joint measurability and a.s. continuity are separate binders (Suggested.lean line 627) | agrees with the repaired bullet |

The rows of the previous review, of 9187f92, stand for every untouched statement.

- Changed lines: 13, all in the existence bullet of 3.1 (README lines 458–465); no Lean statement, section number, supplier or name changed; nothing changed outside the folder.
- Source locators in the changed passage: MW §5.6.1 and vL §4.10.2, p. 120, both carried unchanged and unreadable (below); the seeded sample falls in the change only at 3.1.
- Elaboration: `Suggested.lean` elaborates with exit code 0, 38 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: read against this head; the description does not describe the existence bullet in detail and nothing in it is made wrong by the change (51 headlines, 38 Lean names, 38 `sorry`, four suppliers on main).
- Overlap check: read SpatialPointProcessFoundations, SecondOrderRandomFields, PointProcesses (open); as in the previous review, Cox and Poisson cluster processes are also stated by the open PointProcesses proposal, which the project does not cite, and SpatialPointProcessFoundations on main leaves them to a consumer, so this roadmap owns them on those carriers; nothing else shared, and the change adds no object.

Source independence: changed passages only; 1 passage, whose cited sources (MW, vL) could not be read, so no text was available to compare; its content is a standard measurability argument in the roadmap's own words; largest share MW, 21 of 83 locators, contents not compared (unreadable); no layer added, removed or reordered.

Research link: Layer 3 states the product-density, stationarity and ergodicity theorems of Møller, Syversveen and Waagepetersen (1998) for log-Gaussian Cox processes; Layers 2, 4 and 5 give the pair correlations that Møller and Waagepetersen (2007) fit by minimum contrast; Layer 1 is the Cox theory of Last and Penrose (2018), Chapter 13. Rests on the README's citations and on LP as read.

## Not verifiable

- MW §5.6.1 (after (5.21)) and vL §4.10.2, p. 120, cited at the changed bullet: no legal copy found in earlier rounds and none recorded since; the bullet's mathematics was checked directly (table above).
- MSW, MW07, DVJ1, CSKM, IPSS, D, and the paywalled DVJ2 and K: as in the previous review; their locators are unchecked.

Automatic checks set aside as false positives: the one hit on the name of a roadmap the project does not cite is a directory name inside a file path of the external lean-MSSS repository (Prior formalization, README line 974), not a mention of that roadmap.

## Source issues

- none

## For the human reviewers

- Scope/ownership: the open PointProcesses proposal (#417) also states Cox processes (joint-law form, its Layer 9) and Poisson cluster processes (its Layer 6); this roadmap's 1.1 proves the window and joint-law forms equivalent. Which form the library treats as primary is undecided.
- Licence: `logGaussianCox_parameters_injective` is, by the README's Prior formalization section, proved again from the author's lean-MSSS repository (`MSSS/PointProcesses/Cox.lean`, commit 6826ba2); that repository's licence was not read.
- Not tested: MW has the largest share of the locators (21 of 83); its text and table of contents could not be read, so wording and arrangement were not compared with it.
- Sources: ten of the eleven cited works (all but Last–Penrose, read from an author's page) had no legal copy here; their locators, about 85% of the total, are unverified.
