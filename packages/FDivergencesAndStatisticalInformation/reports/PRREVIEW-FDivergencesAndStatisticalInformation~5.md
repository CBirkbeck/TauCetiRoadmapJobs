# Review of FDivergencesAndStatisticalInformation (pull request #9623 at d05a209)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `151dbbc`: the new route of §5.7 target 2 (Chernoff's formula when the supremum is not attained), its *Needs:* line and one new Check. The route was recomputed step by step and the Check evaluated; both are correct, the previous report had no finding, and none arises: accepted, with four format notes (two about untouched text), none blocking. Nothing new is left for a human to decide beyond the licence statements about Statlib, which this change does not touch.

## N01 — Untouched text: Mathlib pull-request numbers in §5.1 and in "Exact supplier contracts"

`README.md`, §5.1 (line 797) and the paragraph before "From Tau Ceti" name Mathlib draft pull requests by number; a reader a year from now cannot tell what they became. Naming the notions they define would do. For a separate pull request.

## N02 — Untouched text: `Suggested.lean` imports another roadmap's module

Line 3 imports `TauCetiRoadmap.RenyiDivergenceAndPrivacy.Suggested` for `renyiDiv` and `hellingerIntegral`; the house rule is Mathlib and Tau Ceti modules only. The file elaborates as it is. For a separate pull request.

## N03 — The sentence that says which code-font names are Statlib's stands at the end of the README

The sentence in "Implementation provenance: Statlib" tells the reader that names such as `fDiv_map_le` (§2.3) are not declared in `Suggested.lean`; thirteen such names appear from §1.1 on. The same sentence in the Conventions would reach the reader where the names first occur.

## N04 — The new route of §5.7 differentiates `g`, and nothing cited gives the derivative

The route (line 987 on) uses `g'` on `(0, 1)` and the vanishing of `g'` at an interior maximum. The cited items give concavity only (§5.3, Tau Ceti `convexOn_log_toReal_hellingerIntegral`). The derivative exists (differentiation of the Hellinger integral under the integral sign, dominated near an interior order), so nothing is false; the *Needs:* line could name the Mathlib lemma used, for instance `hasDerivAt_integral_of_dominated_loc_of_deriv_le`. Outside the interior-maximum case the route does not need it: by §5.4 target 3, `klDiv ρ_a μ − klDiv ρ_a ν` is a supergradient of `g` at `a`.

## Previous findings

- The previous report (of `151dbbc`) had no finding. Its format notes N01–N03 are not changed by this head and stand above under the same numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §5.7 route: `klDiv ρ_a μ = g + (1−a) g'`, `klDiv ρ_a ν = g − a g'` | by hand with `g = −log H_a`, `g' = −E_ρ[log(p/q)]`; `(¼,¾)`, `(½,½)` at `a = 0.3, 0.6, 0.8` | `a = 0.3`: `0.0675265` both sides and `0.0133960` both sides; `a = 0.6`: `0.0205801`, `0.0514990`; `a = 0.8`: `0.0048487`, `0.0879723` | true | none |
| §5.7 route: `(1−a) g'(a) ≤ g(a) − g(2a−1)` for `a > ½` | concavity: `g(2a−1) ≤ g(a) − (1−a) g'(a)`; `Ber ½`, `δ_false` | `g = a log 2`: `(1−a) log 2 ≤ (1−a) log 2`, equality; right side `→ 0` at `1` | true | none |
| §5.7 route: limit `−log μ{dν/dμ > 0}`, finite | `Ber ½`, `δ_false` | `H_a → μ{q > 0} = ½`, limit `log 2`; positive mass when not mutually singular | true | none |
| §5.7 route: reduction to probability measures; singular case | formula of §5.2 target 1; `δ₀`, `δ₁` | `renyiDiv` of finite measures is that of the normalised ones for `a ≠ 1`, and the factor is `0` at `1`; singular: `H_a = 0`, both sides `∞` | true | none |
| §5.7 Check, supremum not attained | `μ = Ber ½`, `ν = δ_false`, `a = 0.25, 0.5, 0.9, 0.99, 0.999` | `g = 0.17329, 0.34657, 0.62383, 0.68622, 0.69245 = a log 2`; at `1`: `0 · ∞ = 0`; only `ξ = δ_false` is finite: `max(log 2, 0) = 0.693147` | true; agrees with the Check of §5.3 | none |
| §5.7 target 2 (statement unchanged) against the new Check | same pair | `sup_{[0,1]} = log 2 = chernoffDiv 1`; `klDiv ρ_a μ = 0.693147` for every `a < 1` | true | none |

The rows of the previous review for untouched statements stand as in that review, of `151dbbc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.7 | RenyiDivergenceAndPrivacy §1.3 | yes, at this head | yes | `renyiDiv α P Q = ∞ ↔ P ⟂ₘ Q` for `0 ≤ α < 1`: the singular case and the finiteness of `g` |
| 5.7 | RenyiDivergenceAndPrivacy §§2.1–2.2 | yes, at this head | yes | limit at order `1`, monotonicity in the order |
| 5.7 | RenyiDivergenceAndPrivacy §3.2 | yes, at this head | yes | additivity over products, `α ≥ 0`, for target 3 |

- Source locators checked against the text: 0; the change adds no locator and no source. No target of the seeded sample lies in the changed passage (§5.4 and §5.6 are cited by it and unchanged).
- Own sections the route cites: §5.3 target 3 (the two suprema agree), §5.4 targets 1–3 (the Rényi measure is a probability measure, compensation identity, variational formula): each states what the route uses.
- Dependency check: `depcheck: 179 roadmaps, 1067 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6e43f9625d4d`. Elaboration of `Suggested.lean`: exit 0, `sorry` warnings only; the file is unchanged since `151dbbc`.
- Fingerprints: 11 units of this folder, all recorded `editorial`. The three this head touches (5.7, 5.7.2, 5.7.4) were read at the base and here: the targets are word for word the same, the route, the *Needs:* line and a Check change; `editorial` is right. The other eight stand as read at `151dbbc`.
- Pull request's text: "The route covers a supremum that is not attained, with an example as a Check" and "21 sections change: 17 are recorded as editorial, and 4.1–4.4 of RenyiDivergenceAndPrivacy as strengthened" agree with this head (11 + 6 editorial, 4 strengthened). No change outside the two roadmap folders and the fingerprint record.
- Record against the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration removed.
- Overlap check: read RenyiDivergenceAndPrivacy (at this head), HypothesisTestingExponents, EValues; the Chernoff information of the open HypothesisTestingExponents is the number `chernoffDiv 1` of §5.7, owner this roadmap, on `main`, statement unchanged by this pull request; nothing else shared.
- Filed text: none found.

Source independence: 1 passage compared with 1 source (changed passages only: the new route of §5.7 against the proof of van Erven–Harremoës Theorem 32, which treats the attained case; the limiting argument is the roadmap's own), none shared; largest share van Erven–Harremoës, 5 of about 18 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: The integral representation is Liese–Vajda (2006); the variational formula, countable additivity and Chernoff information are van Erven–Harremoës (2014); the Bayes-risk bounds are those of Chen–Guntuboyina–Zhang (2016) and Gerchinovitz–Ménard–Stoltz (2020), used for minimax lower bounds (Tsybakov 2009). Rests on the README's sources; van Erven–Harremoës read.

Scope: mainstream mathematics — Liese–Vajda, IEEE Trans. Inform. Theory 52 (2006) (DOI resolves to IEEE Xplore); van Erven–Harremoës, same journal 2014, and Sason–Verdú, 2016 (arXiv texts read); Chen–Guntuboyina–Zhang, JMLR 2016, and Gerchinovitz–Ménard–Stoltz, Statist. Sci. 2020 (venues as the README gives them); Cheng–Hirche–Rouzé, arXiv, short version ISIT 2024.

## Filed text

Filed text: none found.

## Not verifiable

- none in the changed passages.

Automatic checks set aside as false positives: the scan for `sorry` inside definitions flagged nine definitions; in each the `sorry` proves a proposition (convexity, continuity, monotonicity, right-continuity, the side conditions of the outer measure and the measure, the hypotheses passed to `ofReal`) while the data are written out, and none of them is changed by this pull request.

## Source issues

- none

## For the human reviewers

- Licence: the README says the targets follow Statlib (Apache 2.0), whose authors include the pull request's author, and that its other authors agree to copying. Neither was checked; this head does not change those sentences.
