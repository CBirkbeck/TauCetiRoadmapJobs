# Review of ConjugatePriorsAndPosteriorUpdates (pull request #3201 at 656b81a)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 31 lines changed since `2eea20c`: the two small corrections and the two format notes of the previous review are all repaired, the repairs are mathematically correct (the new Check of 2.3 was recomputed), and no repair introduced a new problem. There are no findings, no small corrections and no format notes. One thing remains for a human: the text of Diaconis–Ylvisaker (1979), which carries every locator of Layer 2 and the locator the Summary now gives, still could not be read from a legal place.

## Questions for the author

- Does Theorem 1 of Diaconis–Ylvisaker state the converse of 2.2 (finite mass and `n₀ > 0` force `x₀ ∈ 𝒳`) for every open `Θ`, or only for `Θ = ℝ^d`? The route of 2.2 says that both directions follow Theorem 1. The paper could not be read, so this stays a question; the converse as stated is correct by the route given.
- Is the scalar `a` of 2.6 the form of Theorem 3 in the source in dimension `d > 1` (rather than a matrix)? Same obstacle.

## Previous findings

The previous review had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: route of 2.5 now reads "for `θ ∉ Θ` and `n ≥ 1` it is `0`, and `Θᶜ` is `π`-null (for `n = 0` it is the unit mass for every `θ`)".
- C02 — repaired: Conventions now read "at a point of a null set a pointwise claim about the posterior kernel is not determined".
- N01 — repaired: 2.3 has the Check with Lebesgue measure on `(0, ∞)`, `Θ = (−∞, 0)`, `n₀ = −1/2`, `x₀ = −1`, mass `√(2π)`.
- N02 — repaired: "Densities carry the indicator of `Θ`, off which `M` has junk values."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3, new Check (`Θ = E` needed) | Lebesgue on `(0,∞)`, `n₀ = −1/2`, `x₀ = −1` | `∫₀^∞ e^{θx}dx = −1/θ` for `θ<0`, so `M = −log(−θ)`; exponent `θ/2 − ½ log(−θ)`; mass `Γ(½)·2^{½} = √(2π) = 2.5066` | true; consistent with 2.2 (`n₀ > 0` there) | none |
| 2.5, route sentence | `θ ∉ Θ` with `n = 0`, `n = 1` | `n=0`: product over `Fin 0` is the unit mass; `n=1`: tilt by a non-integrable exponent is `0`; `π Θᶜ = 0` by the indicator in 2.1 | true | none |
| 2.6: Summary, docstring and README against the Lean signature | hypotheses `hΘ`, `hU`, `hUne`, `hUν`, `hπΘ`, `hπ`, `hlin`; conjugate prior, one observation | each clause of the new Summary sentence and docstring has its binder; `a = 1/(n₀+1)`, `b = n₀x₀/(n₀+1)`: `a⁻¹b = n₀x₀`, `a⁻¹(1−a) = n₀` | text and statement agree | none |
| Conventions, posterior off atoms | Mathlib's posterior as a conditional kernel | value at a point of marginal mass 0 is fixed by the construction, not by the defining property: "not determined" is the accurate word | true | none |

The rows for the untouched statements stand as in the previous review, of `2eea20c`.

- Source locators checked against the text: 0 new; the one locator the change adds (Summary, Theorem 3, p. 275) repeats the locator of 2.6 and is in the unreadable source.
- Library declarations opened at the pins: none new; the diff cites no new declaration and changes no Lean statement (one docstring only).
- Cross-roadmap citations resolved: the diff adds none; the citation resolver lists none as missing.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else.
- The pull request's text against this head: no sentence contradicted; the description states the corrections made after review and that no Lean statement changed, which the diff confirms.
- Change outside the folder: none.

Overlap check: read PolyaUrnsAndExchangeableSequences, StandardDistributions, MathematicalStatisticsFoundations (the lists as recomputed; no layer changed); nothing shared, owners as in the previous review.

Source independence: changed passages only; 6 changed passages read, 0 compared with a source, since the only source they cite (DiaconisYlvisaker1979) is unreadable; largest share DiaconisYlvisaker1979, 9 of 16 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 2 states Theorems 1–3 of Diaconis and Ylvisaker (1979) on conjugate priors of natural exponential families, on the exponential families of MathematicalStatisticsFoundations Layer 3; Layer 1 identifies Mathlib's posterior kernel for the textbook updates (Gelman et al. 2013). Rests on the README; the 1979 paper was not read.

## Not verifiable

- DiaconisYlvisaker1979, all locators, including the one the Summary now carries (Theorem 3, p. 275): the DOI's landing page offers no PDF link and no other legal copy was found; tried again at this head. The text has been requested.

## Source issues

- none

## For the human reviewers

- **Not tested.** DiaconisYlvisaker1979 has the largest share of the README's locators and is the only source of Layer 2 (sections 2.1–2.6); its text was unreadable, so wording, arrangement and locators were not compared with it.
- **Licence.** Murphy2007 (README References, last entry) is an unpublished note on its author's page; it is cited for 1.4 and 1.5 beside Gelman et al., and only its equation numbers are used.
- **Scope.** Layer 1 (sections 1.1–1.5) consists of textbook conjugate updates, cited to a textbook and a note; the refereed research source of the roadmap is the 1979 paper behind Layer 2.
