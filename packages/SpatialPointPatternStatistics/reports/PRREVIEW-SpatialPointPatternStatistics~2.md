# Review of SpatialPointPatternStatistics (pull request #3451 at 2f91bd5)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since `Suggested.lean` now states the ergodic case of the consistency theorem of 4.5 on the roadmap's own carriers, and the repair introduced no new problem. I recomputed every Check the change rewrote (all the former Monte Carlo figures are now closed forms or quadratures, and all are right) and both changed Lean statements. One small correction and one format note remain from the previous review, neither blocking, and there is one question about a new sentence on a source. No source could be read from a legal place, so the locators, the edition of the most-cited book and the new statement that Diggle's formula (12.5) is in error are left to the human reviewers.

## C01 — The identifiability Check of 2.5 still says two parameter pairs agree "exactly" at r = 0.05; at the printed σ they agree to 1.2 × 10⁻⁷

In the last Check of 2.5 (README, lines 359–361) the sentence "(30, 0.045012) agrees with (25, 0.05) there exactly" is unchanged. I get `thomasK 25 0.05 0.05 − thomasK 30 0.045012 0.05 = 1.2 × 10⁻⁷`; exact agreement holds at the solution σ = 0.0450116… of `(1 − e^(−r²/(4σ²)))/30 = (1 − e^(−1/4))/25`. Write "for σ ≈ 0.045012, the solution of that equation, the agreement is exact", or give the difference.

## N01 — The dependency summary of "How to read the build" omits two edges the layers state

Line 90 is unchanged: it says Layers 5 and 6 need Layer 1 and reuse the edge correction of Layer 4, while 5.2 lists 2.1 in its *Needs:* line and Layer 6 states no estimator.

## Questions for the author

- In 6.2 (README, lines 702–704) the text now says that the factor λ⁻² of D (12.5) "is wrong in that formula", because D's σ² r(s, t) is the covariance of a mean-one field R. If the function under the integral in D (12.5) is instead the covariance of the unnormalised intensity Λ = λR, the factor λ⁻² is correct there and the two formulas agree. Which of the two does D (12.5) integrate? I could not read D, so I could not check; the roadmap's own formula was verified in the previous review and does not depend on the answer. If the source is right in its own notation, the earlier wording (the factor is absorbed by the reweighting) was the true one.

## Previous findings

- R01 — repaired: `ae_tendstoUniformlyOn_ratioTranslationK_of_ergodic` (`Suggested.lean`, lines 701–716) states the ergodic case with `ErgodicVAdd`, intensity λ > 0 on the unit cube and K(r₀) < ∞; the bullet of 4.5 carries the name; the docstring's list drops it.
- C01 — repaired: the description lists DeterminantalPointProcesses §§2.2 and 7.3 under "Suppliers, on main"; SpatialCoxAndClusterProcesses is the only open supplier.
- C02 — repaired: `lam` is tied by `intensity P N (unitCube d ×ˢ univ) = lam` and `c_w` is `markPairMean (typicalMarkLaw P N) w`; both definitions now occur in the statement, and 5.3 says the same.
- C03 — not repaired: "(30, 0.045012) agrees with (25, 0.05) there exactly" (README, line 360); written again as C01.
- N01 — not repaired: "Layers 5 and 6 need Layer 1 and reuse the edge correction of Layer 4" (README, line 90); written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.5 `ae_tendstoUniformlyOn_ratioTranslationK_of_ergodic` (new) | d = 0; observable integrability; r > r₀ with K = ∞; a_n ≤ 0 early | d = 0: law trivial, N = nδ₀, K̂ = (n−1)/n = K; 𝔼f = λ and λ²K(r₀) < ∞, so L¹; truncation gives ∞; tail of a_n positive, nested | true; `ErgodicVAdd` extends `VAddInvariantMeasure` (stationarity in scope) | none |
| 5.3 `lintegral_markTranslationEstimator` (changed) | lam² c_w ∈ (0, ∞); overlap identity | λ²c_w · (λ²c_w)⁻¹ ∫_b b_w = ∫_b b_w; ∫1_W(x)1_W(x+h)dx = ❘W∩(W−h)❘ = ❘W∩(W+h)❘, cancels the weight | true; hypotheses `hlam0`, `hcw0`, `hcw` make the cancellation valid | none |
| 1.3 Check, α₂^! by Mecke | Poisson λ = 3, B = [−0.4, 0.4] | 3² · 0.8 = 7.2 on both sides | true | none |
| 2.2 Check, polar formula d = 3 | g = e^(−t), r = 1.3 | 4π(2 − e^(−1.3) · 6.29) = 3.59115 | true | none |
| 2.5 Check, identifiability | (25, 0.05) vs (30, 0.045012) and (30, 0.045) at r = 0.05 | 1.197 × 10⁻⁷; 3.909 × 10⁻⁶; exact root σ = 0.04501164 | "exactly" is a rounding | C01 |
| 3.2 Check, Poisson F = G | λ = 50, r = 0.02, 0.05, 0.08 | 0.060899, 0.324768, 0.634069 | true | none |
| 4.1 Check, mixed Poisson | Gamma(2, scale 1.5), ❘W❘ = 4 | 𝔼Λ = 3, Var Λ = 4.5, g − 1 = 1/2; 0.75 + 4.5 = 5.25 both ways; ratio to 0.75 is 7 | true | none |
| 4.4 Checks, Ripley mean on the unit square | general t; n = 5, t = 0.2; n = 3, t = 0.7; n = 3, t = 1.0 | inner integral π min(t, D(x))²; 0.100531; 1.026254; ∫π min(1, D²) = 2.959713, times 2/3 = 1.973142 vs 2.094395 | true | none |
| 5.2 cross-type K (changed wording) | i ≠ j independent components | product density λ_iλ_j, so 𝒦_ij Lebesgue; λ²c_wK_w = λ_iλ_jK_ij with c_w = p_ip_j | true | none |
| 5.3 Check, Thomas with independent marks | κ = 20, σ = 0.03, r = 0.06, exponential marks mean 2 | r²/(4σ²) = 1; π · 0.0036 + (1 − e⁻¹)/20 = 0.0429158; c_w = 4 | true | none |
| 6.2 Check, space–time Poisson | r = 0.1, v = 0.2 | π · 0.01 · 0.2 = 0.0062832 | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `7c60c63`.

- Source locators checked against the text: 0 (no source readable; the change adds no new locator, it repeats GG Theorem 5.7, p. 214 and MW Proposition 4.4).
- Library declarations opened at the pin: `ErgodicVAdd` (`Mathlib/Dynamics/Ergodic/Action/Basic.lean`, line 31), which extends `VAddInvariantMeasure`.
- Cross-roadmap citations resolved for the changed passages: DeterminantalPointProcesses §§2.2, 7.3 and FiniteGibbsPointProcesses §§4.1, 4.3 (both on main, headings present); GeometryOfNumbersAndQuadraticArithmetic §4.2 (tempered Følner sequences and the pointwise theorem, on main).
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 34 roadmaps, 258 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 24 `declaration uses sorry` warnings, no other message; no `set_option`. `#check @name` of the two changed theorems on a scratch copy: binders as in the README.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on the two changed theorems: neither closes.
- Description counts confirmed: 41 bold headlines in the layers, 24 with a Lean name, 24 `sorry`.
- Pull request text against this head: the ergodic case, the supplier lists and the counts agree; nothing to correct.

Overlap check: read SpatialCoxAndClusterProcesses, SpatialPointProcessFoundations, FiniteGibbsPointProcesses; nothing shared. The change adds no object; a search of the open heads and main for the K-function, its estimator and mark-weighted K finds them only here, and SpatialCoxAndClusterProcesses places them outside itself.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the nine could be read); largest share MW (Møller–Waagepetersen 2004), about 32 of 86 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again (and the contents of MW were not read).

Research link: Layers 1–4 formalise Ripley's (1977) K-function and estimator, the second-order intensity-reweighted stationarity of Møller–Waagepetersen (2004, 2007) and Heinrich's consistency theorem as given by Gaetan–Guyon (2010); Layer 7 is minimum contrast estimation for Cox and cluster models (Møller–Waagepetersen 2007 §8.2). Rests on the README's citations only.

## Not verifiable

- The locators of the changed passages (GG Theorem 5.7, p. 214, for the ergodic case; MW Proposition 4.4 and its notation; IPSS p. 353; D (12.5) and (12.6)): no legal copy of any of the nine sources was found in the previous round, and none is recorded for this roadmap.
- The README's new statement that the factor λ⁻² of D (12.5) is an error of the source: the mathematics of the roadmap's formula was checked, the reading of D was not.

## Source issues

- none

## For the human reviewers

- **Not tested.** MW (Møller–Waagepetersen 2004) has the largest share of locators (about 32 of 86); neither its text nor its contents page could be read, so wording and arrangement were compared with no source.
- **Licence.** The README (Conventions, line 141) says the edition of MW used "has no printed page numbers" and cites it by item number only; which copy that is was not determined.
- **Licence.** The README names a prior formalisation by the pull request's author (lean-MSSS, `MSSS/GibbsPointProcesses/SummaryStatistics.lean`); `Suggested.lean` was not compared with it.
- **Not tested.** The README (6.2, lines 702–704) now asserts that Diggle's formula (12.5) carries a wrong factor λ⁻²; D could not be read, so this statement about a published source is unchecked.
