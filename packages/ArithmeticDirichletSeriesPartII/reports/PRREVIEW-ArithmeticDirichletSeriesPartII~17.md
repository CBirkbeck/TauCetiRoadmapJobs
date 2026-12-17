# Review of ArithmeticDirichletSeriesPartII (pull request #6696 at 9fa97cc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 188 changed lines since `2eed295`. I checked the two new sections (§0.1b, Landau's theorem; §4.1a, the counting-function transform for coefficients of any sign), the edits to the overview, Conventions, Scope, supplier contracts, references and the module docstring, and the §2.2a rename. Both findings of the previous review are repaired: each section now names the Tau Ceti declarations that prove it, the Scope lists both under what is not owned here, and `hasLaplace_landau` is gone from `Suggested.lean`. The statements, Checks and the counterexample recompute, every named library declaration is at the pins with the hypotheses the README gives, and the Landau page locators match the 1905 paper. Accepted, with three small corrections (two about the description, one about untouched text) and three format notes, none blocking; nothing is left for the human reviewers to decide.

## C01 — The description still names `hasLaplace_landau`, which the head no longer declares

The description's bullet reads "Landau's theorem for Laplace and Mellin integrals of functions of one sign (§0.1b, `hasLaplace_landau`), and the counting-function transform for coefficients of any sign (§4.1a)". At this head `Suggested.lean` declares no `hasLaplace_landau` (its change is two docstring lines), and both sections are records of theorems the pinned Tau Ceti proves, which a reader of the description is not told.

Text that would be right: "ArithmeticDirichletSeriesPartII, 2 sections: Landau's theorem for Laplace and Mellin integrals of functions of one sign (§0.1b) and the counting-function transform for coefficients of any sign (§4.1a). Both are proved in the pinned Tau Ceti; the sections state them, name the declarations, and add nothing to `Suggested.lean`."

## C02 — The description does not say that PositivityOfDirichletSeriesWithKernels §6.3 on `main` states the theorem of §0.1b as its own

The Scope (line 1432) says §0.1b and §4.1a "are the sections other roadmaps cite". On `main`, PositivityOfDirichletSeriesWithKernels §6.3 (under RiemannHypothesisForDirichletLFunctions) still states Landau's theorem for `HasLaplace` with its own proof sketch, and its §6.9 (c) derives the real-coefficient case of §4.1a from §4.1; neither cites the new sections, and that folder is not in this pull request. The description has a paragraph of this kind for Brauer's theorem ("One statement on `main` that this part states a second time") but none for these two.

A sentence there would cover it, for example: "PositivityOfDirichletSeriesWithKernels §6.3 on `main` states Landau's theorem of ArithmeticDirichletSeriesPartII §0.1b, and its §6.9 (c) derives the real case of §4.1a; #3027 makes them citations. Until then `main` states each twice."

## C03 — Untouched text: Layers 0, 1, 4 and 5 name no Tau Ceti declaration, although the pin realises several of their items

A remark for a separate pull request. Only §0.1b and §4.1a carry an *In Tau Ceti:* line. At the pin, `TauCeti.HasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`) realises §0.1; `PoleBoundary`, `squaredSinc` with `squaredSinc_mass`, `delangeWeight`, and `dyadicWeight` with `not_tendsto_summatory_dyadicWeight_div` (`TauCeti/NumberTheory/LSeries/HigherPole/`) realise parts of §§0.2, 1.1, 1.2 and 5.2; `TauCeti.hasLaplace_logSummatory_ofReal`, `TauCeti.logSummatory_nonneg` and `TauCeti.logSummatory_mono` (`SummatoryMellin.lean`) realise §4.1. Each item would keep its statement and gain an *In Tau Ceti:* line, and the restatements with `sorry` of what the pin proves (for instance `squaredSinc_mass`) would leave `Suggested.lean`.

## N01 — Untouched text: the headings *From Mathlib (pinned 1b1ccf4b)* and *From Tau Ceti (pinned 2fd255d9)* name older pins than the folder builds against

The folder builds against Mathlib `9a422c5b` and Tau Ceti `f98bd9c`, and the Landau and summatory declarations this change lists under the second heading are read at `f98bd9c`. Update the two hashes, or drop them.

## N02 — Untouched text: three locators are line numbers a reader cannot use

The Scope cites `SharpCutoff.lean`, "line 125" (line 1422), which moves with the next commit of the library; §0.1 (line 148), the Osele reference (line 1663) and the docstring of `HasLaplace` in `Suggested.lean` (line 53) carry "osele-laplace line …", a place in a private text extraction. The declaration name and file, and Osele's declaration names, are enough.

## N03 — §0.1b and §4.1a are also added by #3027

The second of the two pull requests to merge renumbers its addition and its citations; the description already says that #3027 drops these files once this part is on `main`.

## Previous findings

- **R01 (§0.1b and `hasLaplace_landau` planned as an open target what Tau Ceti proves): repaired in this roadmap.** §0.1b now has "*In Tau Ceti:* `TauCeti.integrableOn_cexp_neg_mul_smul_ofReal_of_ae_nonneg` … and `TauCeti.hasLaplace_ofReal_of_ae_nonneg_of_mem_ball`", the same under *From Tau Ceti*, the Scope lists it under *Not owned here*, and `Suggested.lean` no longer declares `hasLaplace_landau`. The second part (a sentence in the description about PositivityOfDirichletSeriesWithKernels §6.3) is not made: C02.
- **R02 (§4.1a planned as an owned target): repaired.** §4.1a names `TauCeti.hasLaplace_logSummatory`, `LSeriesSummable.integrableOn_summatory_mul_cpow`, `LSeriesSummable.integral_summatory_mul_cpow` and `TauCeti.hasLaplace_logSummatory_ofReal`; the Scope lists it under *Not owned here*; the *Source* paragraph now says the form "is that of the Tau Ceti declarations above".
- **C01 (wrong file for `TauCeti.LSeries.landau`): repaired.** The path reads `TauCeti/NumberTheory/LSeries/Landau/Basic.lean`, where the declaration is.
- **C02 (description silent on Positivity §§6.3, 6.9 (c)): not repaired.** Carried as C02.
- **C03 (untouched layers name no declaration): untouched.** Carried as C03.
- **N01 (wording of the `LSeries_eq_mul_integral` bullet): repaired.** It reads "assuming either `LSeriesSummable f s` … and partial sums of `f` that are `O(n^r)`, or partial sums of `‖f‖` (or of a nonnegative real `f`) that are `O(n^r)`".
- **N02 (pin hashes in two headings): untouched.** Carried as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| §0.1b Landau's theorem | `g = e^(−u)`, `A = 0`, `H = 1/(s+1)`, `r = 1` | `A′ = −1/2`: `∫₀^∞ e^(u/2) e^(−u) du = 2 < ∞`; value `1/(s+1) = F` on `Re s > 0` | holds |
| §0.1b at a true singularity (Check 1) | `g = 1`, `A = 0` | `F = 1/s`; no `H` analytic on a disc about `0` agrees with `1/s` on its right half | hypothesis unsatisfiable, as it must be |
| §0.1b sign hypothesis (Check 2) | `g = sin u`, `A = 0`, `r = 1` | `1/(1+s²)` analytic on `ball(0,1)` (poles `±i` on the rim); `∫|sin u| e^(σu) = ∞` for `σ ≥ 0` | conclusion fails; sign hypothesis fails |
| §0.1b proof sketch, radii | `A = 0`, `r = 1`, `a = 0.4` | radius `r − (a − A) = 0.6 > 0.4`; `b = −0.1`: `a − b = 0.5 < 0.6` | route valid; needs `a − A < r/2` as stated |
| §0.1b *In Tau Ceti* line | the two Landau theorems at the pin | convergence for `a − r < Re s`; value `F₁ s` on `ball a r`; hypotheses: a.e. `0 ≤ f` on `(u₀, ∞)`, `F₁` differentiable on the ball | README's `A′ ∈ (A − r, A)` follows |
| §0.1b Mellin form (Check 3) | `G = 1`; `hasLaplace_comp_exp_iff` at `a = 0` | `∫₁^∞ y^(−s−1) dy = 1/s`; lemma: set `Ioi (exp 0) = Ioi 1`, exponent `−(s+1)`, integrability on both sides | holds |
| §4.1a first identity (Check 1) | `c 1 = −1`, `s = 1` | `∫₀^∞ −e^(−t) dt = −1`; `F(1)/1 = −1` | holds |
| §4.1a first identity (Check 3) | `c 2 = i`, `s = 1` | `i ∫_(log 2)^∞ e^(−t) dt = i/2`; `F(1)/1 = i·2^(−1)` | holds |
| §4.1a second identity (Check 2) | `c n = (−1)^(n+1)`, `s = 2` | `(1/2) ∑_{k odd} (k^(−2) − (k+1)^(−2)) = η(2)/2 = π²/24`; `F(2)/2 = π²/24` | holds |
| §4.1a counterexample to the growth bound | `c n = n^(−1/2)/(log n)²`, `s = 1/2` | `∑ 1/(n log² n) < ∞`; `S_c(N) ≈ 2√N/(log N)²`, not `O(N^r)` for `r < 1/2` | holds |
| §4.1a *In Tau Ceti* line | `SummatoryMellin.lean` at the pin | `hasLaplace_logSummatory`: `0 < s.re`, `LSeriesHasSum a s F` ⟹ transform `F / s`; the two `LSeriesSummable` lemmas on `Ioi 1`, value `LSeries a s / s` | matches both identities |
| `LSeries_eq_mul_integral` bullet | the three lemmas at the pin | all take `0 ≤ r < s.re`; unprimed adds `LSeriesSummable`; primed bounds `∑‖f‖`; `_of_nonneg` for real `f ≥ 0` | bullet true |
| `Suggested.lean` docstring | the file at the head | no `hasLaplace_landau`; 19 theorems with `sorry`, no other diagnostic | consistent with README |
| Seeded target §0.1b, locators | landau1905 | general statement p. 548 (lines 953–963); proof pp. 547–548 (lines 895–952); Dirichlet case pp. 536–537 (lines 437–467) | pages verified |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1b and Layer 0 Dependencies | Completed/ArithmeticDirichletSeries §8.1 | yes, on `main` (bold label 8.1) | yes: Landau's theorem for Dirichlet series with nonnegative coefficients | a comparison, not a need |

- **Source locators checked:** 3 page locators of §0.1b against landau1905; the label "§2" by the paper's own back-references (landau1905 lines 327, 857). Montgomery–Vaughan not readable.
- **Mathlib declarations opened at the pin:** `integral_comp_exp_Ioi`, `integrableOn_comp_exp_Ioi` (`IntegralEqImproper.lean`); three `LSeries_eq_mul_integral` lemmas (`SumCoeff.lean`); `DifferentiableOn.hasFPowerSeriesOnBall` (`CauchyIntegral.lean`); `lintegral_tsum` (`Lebesgue/Add.lean`); `hasDerivAt_integral_of_dominated_loc_of_deriv_le`; `summable_norm_iff`.
- **Tau Ceti declarations opened at the pin (`f98bd9c`):** `HasLaplace`, `HasLaplace.unique`, `differentiableOn_of_hasLaplace_re_gt` (`LaplaceTransform/Basic.lean`); the two Landau theorems (`Landau.lean`); `hasLaplace_comp_exp_iff` (`Mellin.lean`); five declarations of `SummatoryMellin.lean`; `LSeries.landau` (`Landau/Basic.lean`); `sum_range_smul_le_sum_range_smul` (`ByParts.lean`); the HigherPole definitions of C03.
- **Cross-roadmap citations resolved:** Completed §8.1; PositivityOfDirichletSeriesWithKernels §§6.3, 6.9 (c) on `main` (C02). No changed *Needs* line cites another roadmap.
- **Automatic checks and elaboration:** all checks passed. `Suggested.lean` elaborates at the pins with 19 `sorry` warnings and nothing else; no `set_option`; the change adds no declaration, so no binder comparison was needed.
- **Dependency check:** `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`; no upward line and no cycle. Nothing is changed outside the pull request's listed folders.
- **Record:** no layer or item of the README at `2eed295` is removed or retitled; two headings added (§0.1b, §4.1a).
- **Overlap check:** read AnalyticNumberTheoryPartIII, PositivityOfDirichletSeriesWithKernels, ProbabilisticAndMetricNumberTheoryPartII; the shared objects are Landau's theorem for Laplace transforms (Positivity §6.3 = §0.1b) and the real case of §4.1a inside Positivity §6.9 (c); both are proved in Tau Ceti and owned by neither roadmap's open targets (C02). Downstream use: not tested (a review of the change).

Source independence: changed passages only. 6 passages compared with 3 sources (the §0.1b statement, proof sketch, Dirichlet remark and *Source* paragraph with landau1905, in German and ordered differently; the §4.1a *Source* paragraph with Mathlib's `SumCoeff.lean`; the §4.1a statement with Tau Ceti's `SummatoryMellin.lean` docstrings), none shared beyond forced formulas; largest share in the changed passages landau1905, 4 of 5 locators; arrangement not compared (no layer added, removed or reordered).

Research link: Delange's Tauberian theorem for poles of integer order (Delange 1954) underlies counts with higher-order poles such as Wood 2019 and Gamburd–Magee–Ronan 2019; §0.1b is Landau's 1905 theorem, which Montgomery–Vaughan 2007 apply to one-sided bounds for prime sums. Rests on the README's sources and on landau1905, read here.

## Not verifiable

- Montgomery–Vaughan (2007), chapter 15, Lemma 15.1 (§0.1b): no legal open copy; cited by its locator alone. Landau (1905) supports the statement independently.
- The label "§4" for Landau (1905), pp. 547–548: the copy is an OCR of a scan in which the section headings are not legible; the pages and the statements on them were read.

## Source issues

- none

## For the human reviewers

- none
