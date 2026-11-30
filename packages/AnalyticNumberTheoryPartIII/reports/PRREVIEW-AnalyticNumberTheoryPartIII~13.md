# Review of AnalyticNumberTheoryPartIII (pull request #3306 at d60f4fa)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 86 changed lines since `699d335`. I checked the new Fourier form at a Dini point and the two Dini-point targets of 7.3 (Laplace and Mellin) in the README and in `Suggested.lean`, their routes, the three new Checks, the reference and the description, and whether this head repairs the one finding of the previous review. It does: Dini's test for the Fourier integral is now a target of 7.3 with its own route, and no declaration absent at the pin is cited. The statements, routes and Checks are correct (computed instances are in the table). Accepted; two format notes, neither blocking, one question for the author and one licence question for the human reviewers.

## N01 — The Fourier form at a Dini point has no locator

The new paragraph of 7.3 (line 233) states Dini's test for the Fourier integral and gives a route, but no source; the description says that no verified locator was found. I could not supply one from a text I can read either. If the cited `pntplus-laplaceinversion` file proves the Fourier step as a statement of its own, citing it at this paragraph as well would give an implementer a place to look.

## N02 — The module docstring's list of README targets that are not stated omits the new Fourier form

The last paragraph of the module docstring of `Suggested.lean` (lines 46–51) lists the README targets that stay in the README. The Fourier inversion at a Dini point of 7.3 is now one of them and could be added to that list in a clause.

## Questions for the author

- The README (line 247) and the References entry (line 1708) say that the fork's `laplaceIntegralCpowTrunc_tendsto_of_integrable_local_quotient` is the Laplace form in the variable `x = e^{u₀}` with Dini's condition imposed on `h`. The sources service has no licence class for the file's host, so I did not read it, and that description and the normalisation `(2π)⁻¹ ∫_{−T}^{T}` of its truncation are unchecked. Is that its hypothesis and normalisation? (Tau Ceti's main branch credits the same file in the upstream repository `AlexKontorovich/PrimeNumberTheoremAnd`, at commit `5754873`, in the module docstring of `TauCeti/Analysis/Fourier/Inversion.lean`.)

## Previous findings

- R01 (P2) of the review at `798b9e3`, "the route of both Dini-point targets rests on two Tau Ceti declarations that the pinned Tau Ceti does not have": repaired. 7.3 now states "*Fourier inversion at a Dini point.* Let `h : ℝ → E` be integrable, `E` a complete normed complex space …" with a route through Fubini, the Riemann–Lebesgue lemma and 7.2; the route of the Laplace and Mellin forms reads "apply the Fourier form above to `h`" and uses Mathlib's `mellin_eq_fourier`; the *Needs* line and the list under From Tau Ceti no longer name the two absent declarations.
- C01 (the description on the Fourier form): repaired. The description now says "Dini's test for the Fourier integral, which §7.3 states as a target of its own", which the head bears out, and "as in the two-sided Laplace transform of the README's Conventions section".
- N01 (Layer 7's Dependencies paragraph): no longer applies, since 7.3 uses no new Tau Ceti input; its inputs (7.2, the Riemann–Lebesgue lemma, `mellin_eq_fourier`) are in the *Needs* line and the paragraph.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| 7.3 Fourier form at a Dini point | `h = 1_[0,1]`, `u₀ = 1/2` (Dini holds); control `u₀ = 0` (jump) | `(2/π)Si(πR)`: `0.9798, 0.9980, 0.9999` at `R = 10, 100, 1000.3` vs `h = 1`; control `(1/π)Si(2πR) → 0.5000` ≠ `h(0) = 1` | holds; hypothesis needed | none |
| Route: Fubini kernel and window mass | `∫_{−R}^{R} e^{2πit(u₀−u)} dt`; `w = 2πRv` | `sin(2πRv)/(πv)`; `∫_{−δ}^{δ} = (2/π) I(2πRδ) → 1` by 7.2 | holds | none |
| 7.3 Laplace form at a Dini point (`tendsto_truncated_laplaceInv_of_dini`) | `g = 1_[0,∞)`, `c = 2`, `G = 1/s`; `u₀ = 1`; control `u₀ = 0` | `u₀ = 1`: `0.9544` (T=50), `1.0031` (T=400) vs `1`; `u₀ = 0`: `0.4873, 0.4984` vs `g(0) = 1` | holds; Dini needed | none |
| Route: Laplace to Fourier | `y = 2πξ`, `G(c+iy) = 𝓕h(y/2π)` | `(2π)⁻¹dy = dξ`, limits `±T/2π`, factor `e^{cu₀}`; limit `e^{cu₀}h(u₀) = g(u₀)` | holds | none |
| Route: quotients of `h` and `g` differ by a bounded term | `(e^{−c(u₀−v)} − e^{−cu₀})/v`, `c = 2`, `u₀ = 1` | `0.171, 0.2704, 0.2709, 0.465` at `v = −0.5, −10⁻³, 10⁻³, 0.5` | bounded | none |
| 7.3 Mellin form at a Dini point (`tendsto_truncated_mellinInv_of_dini`) | `f = 1_(0,1]`, `σ = 1`; `x₀ = 1/2, 2`; control `x₀ = 1` | `x₀ = 1/2`: `1.0183, 0.9984` (T = 50, 400) vs `1`; `x₀ = 2`: `−0.0046, 0.0004` vs `0`; `x₀ = 1`: `0.4936, 0.4992` vs `f(1) = 1` | holds; Dini needed | none |
| Route: Mellin to Laplace | `t = x₀e^v`; factor `|e^v − 1|/(|v|e^v)`; `x₀^{−s} = e^{su₀}` | factor `1.166, 1.005, 0.995, 0.864` at `v = −0.3, −0.01, 0.01, 0.3`; `MellinConvergent f σ` ⇔ `h` integrable | holds | none |
| Check: Dini fails at the jump of `1_(0,1]` | `x₀ = 1`, `t ∈ (1, 1 + δ)` | quotient `1/(t − 1)`, integral `∞`; Perron limit `0.4992 → 1/2` ≠ `1` | true | none |
| Check: Dini without local bounded variation | `(t − 1) sin(1/(t − 1))` | quotient `|sin| ≤ 1`; variation ≥ `Σ_{k≤K} 2/((k+½)π) = 1.50, 4.38, 7.31` at `K = 10, 10³, 10⁵` | true | none |
| Check: local bounded variation without Dini | `1/log(1/|t − 1|)` | monotone in `|t − 1|`; `∫_ε^{1/2} dv/(v log(1/v)) = 2.30, 3.50, 5.81` at `ε = 10⁻³, 10⁻¹⁰, 10⁻¹⁰⁰` | true | none |
| Lean signatures of the two new theorems | `#check @name` on both | hypotheses `Integrable (e^{−cu} g)`, `0 < δ`, quotient on `(−δ, δ)`; `MellinConvergent f ↑σ`, `0 < δ < x₀`, quotient on `(x₀ − δ, x₀ + δ)`; limits `g u₀`, `f x₀` | equal to the README | none |
| "Neither pinned library has this test" (description) | search of both pins for Dini and for truncated Fourier inversion | Mathlib: only `fourierInv_fourier_eq` (integrable transform, continuity) and uniform-space Dini; Tau Ceti: no `Fourier/Inversion.lean` | true at the pins | none |

- **The change and the seeded sample.** Of the 15 seeded targets only 7.3 lies in changed text, and 7.2 in text the change relies on (the limit `I(x) → π/2`); the new passages carry one locator, `pntplus-laplaceinversion`, which could not be read. The other 13 lie in text the change neither alters nor affects.
- **Library declarations opened at the pins.** Mathlib: `mellin_eq_fourier` (`Mathlib/Analysis/MellinInversion.lean` line 49), `Real.zero_at_infty_fourier` (`Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean` line 212, for `f : ℝ → E`), `MeasureTheory.Integrable.fourierInv_fourier_eq` (`Mathlib/Analysis/Fourier/Inversion.lean` line 166, not a match). Tau Ceti: `TauCeti.Contour.tendsto_integral_sin_div_atTop` (`TauCeti/Analysis/Contour/WorkedExamples/HalfDisc/SineIntegral.lean` line 351). On Tau Ceti's main branch, past the pin, the Dini lemma is at `TauCeti/Analysis/Fourier/Inversion.lean` line 320, as the description says.
- **Ownership.** Searched every roadmap on main and at the open heads for Dini's condition and for the Dirichlet–Jordan test: SpecialFunctionsGamma has the periodic Dini test, RealFunctionsDerivativesAndVariation the Dini derivatives, AnalyticNumberTheoryPartI uses the bounded-variation form; none states Dini's test for Fourier integrals. No roadmap cites this roadmap's 7.3.
- **The other open pull request changing this roadmap (#3027).** A three-way merge of its README and `Suggested.lean` with this head from the merge base gives 0 conflicts; the description's merge-order paragraph states the order. No id is dropped on either side.
- **Automatic checks.** All passed. Dependency check: `depcheck: 45 roadmaps, 392 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration of `Suggested.lean`.** 29 "declaration uses `sorry`" warnings and nothing else; no `set_option`, no `lemma`; imports are `Mathlib` and two Tau Ceti modules.
- **Padding.** `simp`, `rfl`, `tendsto_const_nhds` and `simp_all` leave the Laplace goal open; the Mellin form is of the same shape. Neither is padding.
- **Record and files outside the folder.** No layer or item of the README at the merge base is removed or retitled (5 deleted lines, all rewrapped text of the Layer 7 bullet); no file outside the folder changes.

Overlap check: read ZerosOfLFunctions, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartI on main, and RiemannHypothesisStatementsAndConsequences and RieszSumsOverPrimesAndExceptionalZeros at their open head; nothing shared with the change (AnalyticNumberTheoryPartI uses the bounded-variation form of 7.3, which this roadmap owns on main).

Source independence: changed passages only; 6 passages (the Fourier paragraph, the Dini paragraph, the three Checks, the two docstrings) compared with 1 text, the module of Tau Ceti's main branch that proves the Fourier form; nothing shared beyond two clauses of about ten words each listing what is not assumed, which the mathematics forces. `pntplus-laplaceinversion` could not be read and was not compared. Largest share `kontorovichtao-pntplus`, 29 of about 90 mentions of a source key; no layer added, removed or reordered, so contents were not compared.

Research link: 7.3's inversion forms are the Perron step of the contour route from a zero-free region to a prime number theorem with error term in Ingham's form (Platt–Trudgian 2020); other headlines are Erdős problem 392 (Alexeev et al. 2025) and the Goldbach ranges of Helfgott–Platt 2013. Rests on the README's summary and references.

## Not verifiable

- `pntplus-laplaceinversion` (`PrimeNumberTheoremAnd/LaplaceInversion.lean` in the Tau Ceti fork, commit `88fda43`): the sources service has no licence class for the host and the repository is not its author's own page; not read.
- The 13 seeded targets outside 7.2 and 7.3 lie in untouched, unaffected text accepted at its merge; not re-read this round.

## Source issues

- none

## For the human reviewers

- **Licence.** `pntplus-laplaceinversion` (README lines 247 and 1708) is a file in the project's fork of PrimeNumberTheoremAnd at `88fda43`, stated Apache-2.0; the sources service could not classify its host, so it was not read.
