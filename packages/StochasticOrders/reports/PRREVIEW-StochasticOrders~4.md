# Review of StochasticOrders (pull request #3055 at 97b7655)

**Verdict:** accepted

**Summary.** Accepted: the previous review left no finding, and the 14 lines changed since only restate the Cauchy sanity check of the mean residual life order with Mathlib's `cauchyMeasure 0 1` in place of a hand-written density, the same law, and record that name in the README and the supplier contracts. The statement is true and still elaborates. There are no small corrections and one format note, not blocking. The four cited books still could not be read, so the locators, and the comparison of wording and arrangement with Shaked–Shanthikumar, are left to the human reviewers.

## N01 — The Cauchy sanity check is one step from a Tau Ceti lemma that the README does not name

The pinned Tau Ceti has `TauCeti.Probability.not_integrable_id_cauchyMeasure` (`TauCeti/Probability/Distributions/Cauchy/Basic.lean`, line 288): a Cauchy law with nonzero scale has no first moment. Since the first clause of `MeanResidualLifeLE` is `Integrable id μ`, `not_meanResidualLifeLE_cauchy` follows from it at once. It is already marked as a sanity check of the definition, so nothing needs to change; the supplier contracts (under "From Tau Ceti") would be more complete if they named this lemma beside `ProbabilityTheory.cauchyMeasure`.

## Previous findings

- none: the previous report, of `1dbbdb2`, had no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `not_meanResidualLifeLE_cauchy` (`Suggested.lean` line 503; Check of 3.5, README lines 396–398) | `cauchyMeasure 0 1`; truncated first moment at `R = 10, 1000`; survival clause with `μ = ν`; degenerate scale `γ = 0` | density `π⁻¹·1·((x−0)²+1²)⁻¹` equals the former `π⁻¹(1+x²)⁻¹`; `∫₀^R x/(π(1+x²)) = ln(1+R²)/(2π)` = `0.7345`, `2.199`, unbounded; survival clause `S(t)·I(t) ≤ S(t)·I(t)`, equality | true; same law as before; first clause `Integrable id` fails | none |
| Same, the scale parameter | `γ = 0`: Mathlib defines `cauchyMeasure x₀ 0 = dirac x₀` | `δ₀` has a first moment and is below itself, so the statement would be false at scale `0`; the file has scale `1 ≠ 0` | the nonzero scale is needed and present | none |
| Supplier-contract line `ProbabilityTheory.cauchyMeasure` (README line 790) | Mathlib `Mathlib/Probability/Distributions/Cauchy.lean` line 126 | `cauchyMeasure : ℝ → ℝ≥0 → Measure ℝ`, with a probability-measure instance at line 137; the Check is in 3.5 as the line says | true | none |

The rows for the untouched statements stand as in the previous review, of `1dbbdb2`.

- Source locators checked against the text: 0; the diff adds, changes and removes no locator, and none of the four books could be read (below).
- Library declarations opened at the pin: 3. Mathlib `ProbabilityTheory.cauchyPDFReal` (`Mathlib/Probability/Distributions/Cauchy.lean` line 42), `ProbabilityTheory.cauchyMeasure` (line 126); Tau Ceti `TauCeti.Probability.not_integrable_id_cauchyMeasure` (`TauCeti/Probability/Distributions/Cauchy/Basic.lean` line 288).
- Cross-roadmap citations resolved: none new; the change touches no citation, and the resolver reports none found nowhere.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with exit code 0, 50 `sorry` warnings and no error; the new `#check @ProbabilityTheory.cauchyMeasure` prints `ℝ → ℝ≥0 → Measure ℝ`.
- Automatic checks: all passed on this head.
- Pull request text: read against this head; 48 headlines, 50 `sorry` (2 sanity checks), 11 owned definitions, 3 copies, the import list and the suppliers are as the head has them; the change alters nothing they describe.
- Headlines and padding: no headline changed. One-tactic probe of the changed statement, decided by reading (the object file of the Tau Ceti module is not among the imports built): it closes from the Tau Ceti lemma of N01 applied to the first clause; it is marked as a sanity check.

Overlap check: read MeansMajorizationAndDiscreteInequalities, StandardDistributions, MathematicalStatisticsFoundations; nothing shared. As before, the convex order, its stop-loss form and majorization are owned by MeansMajorizationAndDiscreteInequalities §4.1 and §6.1–6.2, the usual order through distribution functions by StandardDistributions §7.13, the compact Strassen theorem by MathematicalStatisticsFoundations §7.5; all are cited, not restated. The change adds no object of its own: the Cauchy law is Mathlib's.

Source independence: changed passages only; 2 passages compared (the Check of 3.5 and the docstring of the sanity check) with 0 sources, since they cite none and none of the four books could be read; largest share Shaked–Shanthikumar, 53 of 66 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The headline targets are the ordered-coupling theorem of Strassen and Kamae–Krengel–O'Brien, Strassen's martingale coupling and the Karlin–Novikoff criterion, as stated in Shaked–Shanthikumar (2007), Marshall–Olkin–Arnold (2011), Rachev–Rüschendorf (1998) and Liggett (1985); the README names monotone-likelihood-ratio testing, stop-loss comparison of risks and Holley-type domination as uses. Rests on the README.

## Not verifiable

- The attribution of the route of 2.2 to Rachev–Rüschendorf: the book could not be read legally; the argument itself was recomputed in an earlier review and holds.
- Every locator into Shaked–Shanthikumar, *Stochastic Orders*: paywalled, no legal copy found.
- Marshall–Olkin–Arnold, 17.A.5, 17.C.1, 17.C.8–17.C.10, 17.C.12, 17.C.15, (13a) and the page locators of 5.3–5.4: paywalled, no legal copy found.
- Rachev–Rüschendorf, Thm 3.5.5, pp. 146–147, and Liggett, Ch. II, Thm 2.4, p. 72 (2.2): no legal copy found.
- The attribution of the counterexample of 3.5 to Shaked–Shanthikumar, Remark 1.C.2: the numbers are right; whether the remark uses this example was not checked.
- The seeded sample of sections: only 3.5 falls in a changed passage, and the changed sentence carries no locator; the locators of the other sampled sections are into the books above.

## Source issues

- none

## For the human reviewers

- Not tested: Shaked–Shanthikumar carries 53 of the 66 locators in the layers; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it (nor with the other three books).
- Licence: nothing observed; the three definitions copied into `Suggested.lean` (lines 55–74) come from the roadmap MeansMajorizationAndDiscreteInequalities, which is on main.
