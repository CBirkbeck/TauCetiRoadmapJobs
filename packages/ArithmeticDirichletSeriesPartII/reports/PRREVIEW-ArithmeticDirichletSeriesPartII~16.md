# Review of ArithmeticDirichletSeriesPartII (pull request #6696 at 3ec8b4d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 181 changed lines since `2eed295`. I checked the two new sections (§0.1b, Landau's theorem, with `hasLaplace_landau`; §4.1a, the counting-function transform for coefficients of any sign), the edits to the overview, Conventions, Scope, supplier contracts and references, and the §2.2a rename. The mathematics of both sections is correct: every Check and the counterexample of §4.1a recompute, and the Landau locators match the 1905 paper. Changes are needed because both sections plan as open, owned targets theorems that the pinned Tau Ceti already proves, and the README names none of the declarations. `hasLaplace_landau` and both identities of §4.1a follow from them in a few lines; I checked this by elaboration at the pins. §0.1b also states the same theorem as PositivityOfDirichletSeriesWithKernels §6.3 on `main`. There are three small corrections and two format notes, none blocking, and nothing for the human reviewers to decide.

## R01 (P2) — §0.1b and `hasLaplace_landau` plan as an owned open target a theorem that the pinned Tau Ceti proves and that PositivityOfDirichletSeriesWithKernels §6.3 on `main` already states

An implementer reading §0.1b, its `sorry`'d statement in `Suggested.lean` (line 96) and the Scope entry "Landau's theorem for the Laplace integral of a function that is of one sign for large argument … (§0.1b)" (line 1356) would set out to prove something the library already has. A reader of `main` would also find the theorem owned twice.

The evidence is in three places. `TauCeti/Analysis/LaplaceTransform/Landau.lean` at the Tau Ceti pin `f98bd9c` proves `TauCeti.integrableOn_cexp_neg_mul_smul_ofReal_of_ae_nonneg` and `TauCeti.hasLaplace_ofReal_of_ae_nonneg_of_mem_ball`. They take the hypotheses of §0.1b: a.e. nonnegativity on `(u₀, ∞)`, `F₁` holomorphic on `ball a r`, and the transform equal to `F₁` on the right half of the ball. They conclude convergence on `a − r < Re s` and the value `F₁` on the ball. Their predicate `TauCeti.HasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`) has the same body as the roadmap's `HasLaplace`. Stated verbatim over `TauCeti.HasLaplace`, `hasLaplace_landau` follows from these two theorems: take `A′ = A − r/2`, analyticity from `TauCeti.differentiableOn_of_hasLaplace_re_gt`, and the value by `HasLaplace.unique`. The derivation elaborates at the pins with no error and no `sorry`. Second, PositivityOfDirichletSeriesWithKernels §6.3 on `main` (under RiemannHypothesisForDirichletLFunctions) states the same theorem as its own, with the same hypotheses, the same Taylor-series route and the same two Checks (`f = 1`, `f = sin u`). LaplaceTransformConditionalConvergenceAndAbscissae on `main` names that Layer 6 as the owner of Landau's theorem. Positivity consumes this roadmap, so this roadmap is the right single owner. But only the head of #3027 reduces Positivity §6.3 to a citation of §0.1b, not this pull request.

The smallest repair has two parts:

- **In this roadmap.** Name the two Tau Ceti theorems and their file in §0.1b and under *From Tau Ceti*. List §0.1b in the Scope with what the library already has, instead of under *Owned here*. Drop `hasLaplace_landau` from `Suggested.lean`, which does not restate with `sorry` a statement the pinned library proves. §0.1b can keep its statement and id as the citable record of Landau's theorem.
- **Elsewhere.** Either reduce PositivityOfDirichletSeriesWithKernels §6.3 to a citation in this pull request, or say in the description that it stays a second statement until the rest of #3027 merges.

## R02 (P2) — §4.1a plans as an owned target a theorem that the pinned Tau Ceti proves, with the same hypotheses

The *Needs* line of §4.1a (line 1020) asks for a derivation from §4.1 by linearity. Its *Source* paragraph presents the form "at a single point of absolute convergence with no growth bound" as obtained here. The Scope lists it under *Owned here* (line 1371). A reader is not told that the library already has it.

`TauCeti/NumberTheory/LSeries/SummatoryMellin.lean` at the pin proves the following:

- `TauCeti.hasLaplace_logSummatory`: for `a : ℕ → ℂ`, `0 < s.re` and `LSeriesHasSum a s F`, the transform of `t ↦ ∑_{n ∈ Icc 1 ⌊eᵗ⌋} a n` at `s` is `F / s`. This is the first identity of §4.1a.
- `LSeriesSummable.integrableOn_summatory_mul_cpow` and `LSeriesSummable.integral_summatory_mul_cpow`: the second identity, with absolute convergence on `(1, ∞)`.
- `TauCeti.hasLaplace_logSummatory_ofReal`: the real case.

Its module docstring makes the same contrast with Mathlib's `LSeries_eq_mul_integral` that §4.1a draws. Both identities of §4.1a, as stated, follow from these declarations in four lines; the derivation elaborates at the pins with no error.

Name these declarations and their file in §4.1a and under *From Tau Ceti*, and move §4.1a in the Scope from *Owned here* to what the library already has. The section's statement, Checks and counterexample can stay as they are.

## C01 — `TauCeti.LSeries.landau` is in `TauCeti/NumberTheory/LSeries/Landau/Basic.lean`; the file §0.1b names does not exist at the pin

The last sentence of the theorem paragraph of §0.1b (line 272) sends a reader to `TauCeti/NumberTheory/LSeries/Landau.lean`. At the pin that path is a directory, and the declaration is in `Landau/Basic.lean`. Change the path.

## C02 — The description does not say that §§0.1b and 4.1a are already stated on `main` in PositivityOfDirichletSeriesWithKernels

The description says that several roadmaps of the family RiemannHypothesisForDirichletLFunctions "will cite the sections added here". It does not say that PositivityOfDirichletSeriesWithKernels §6.3 on `main` states the theorem of §0.1b as its own, or that §6.9 (c) there derives the real-coefficient case of §4.1a in its proof. These stay as they are until the rest of #3027 makes them citations. A sentence under "One sentence on `main` that this leaves behind" would cover both, unless R01 is repaired in this pull request.

## C03 — Untouched text: Layers 0, 1, 4 and 5 name no Tau Ceti declaration, although the pin realises several of their items

This is a remark for a separate pull request. At the Tau Ceti pin the following already exist:

- **§0.1:** `TauCeti.HasLaplace` with `HasLaplace.integrable`, `.integral_eq`, `.unique`, `.congr_ae`, `.add`, `.const_smul` and `.comp_mul_left` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`).
- **§0.2:** `TauCeti.HigherPoleTauberian.PoleBoundary`.
- **§1.1:** `squaredSinc` and `squaredSinc_mass`, which `Suggested.lean` restates with `sorry` at line 133.
- **§1.2:** `delangeWeight`.
- **§4.1:** `TauCeti.hasLaplace_logSummatory_ofReal`, `TauCeti.logSummatory_nonneg` and `TauCeti.logSummatory_mono`.
- **§5.2:** `dyadicWeight` with `not_tendsto_summatory_dyadicWeight_div`.

The HigherPole declarations are in `TauCeti/NumberTheory/LSeries/HigherPole/`, and the §4.1 ones in `SummatoryMellin.lean`. Each of these items would keep its statement and gain an *In Tau Ceti:* line. The `Suggested.lean` restatements of what the pin proves would leave that file.

## N01 — The *From Mathlib* bullet on `LSeries_eq_mul_integral` can be read as giving all three lemmas a summability hypothesis

At lines 1494–1499, only `LSeries_eq_mul_integral` (`Mathlib/NumberTheory/LSeries/SumCoeff.lean`) takes `LSeriesSummable f s`; the other two derive it from the bound. Suggested wording: "assuming either `LSeriesSummable f s` and partial sums of `f` that are `O(n^r)`, or partial sums of `‖f‖` (or of a nonnegative real `f`) that are `O(n^r)`".

## N02 — Untouched text: the headings *From Mathlib (pinned 1b1ccf4b)* and *From Tau Ceti (pinned 2fd255d9)* name older pins than the ones the folder builds against

The folder builds against Mathlib `9a422c5b` and Tau Ceti `f98bd9c`. The name this change writes under the second heading, `TauCeti.sum_range_smul_le_sum_range_smul`, exists only at `f98bd9c`. Update the two hashes, or drop them.

## Previous findings

The previous review read this text as part of #3027 at `a918dfc`.

- **C01 (§2.2a cites a name that no longer exists): repaired.** Lines 748, 790 and 1548 now read `TauCeti.sum_range_smul_le_sum_range_smul`, which is at `TauCeti/Algebra/Order/BigOperators/Sum/ByParts.lean` at the pin. The old name no longer occurs.
- **N01 (wording of the `LSeries_eq_mul_integral` bullet): not repaired.** The bullet still reads "assuming `LSeriesSummable f s` (absolute convergence) and partial sums of `f` that are `O(n^r)`, or partial sums of `‖f‖`, or of a nonnegative real `f`". It is carried above as N01, in changed text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| §0.1b `hasLaplace_landau` | `g = e^(−u)`, `A = 0`, `H = 1/(s+1)`, `r = 1` | `A′ = −1/2`: `∫₀^∞ e^(u/2) e^(−u) du = 2 < ∞`; `G = 1/(s+1) = F` on `Re s > 0` | holds |
| §0.1b at a true singularity | `g = 1`, `A = 0` | `F = 1/s`; an `H` equal to `1/s` on the right half-disc equals it off `0`, unbounded: hypothesis unsatisfiable | consistent: `0` is the abscissa |
| §0.1b sign hypothesis (Check) | `g = sin u`, `A = 0` | `F = 1/(1+s²)` analytic on `ball(0,1)`; `∫₀^∞ |sin u| e^(σu) du = ∞` for `σ ≥ 0`, so no `A′ < 0` | conclusion fails; `hg` fails, as the Check says |
| §0.1b degenerate data | `g = 0`; `u₀ = −5` | `F = 0`, every `A′ < A` works; `u₀ < 0` only strengthens `hg` (Lean allows any real `u₀`, README `u₀ ≥ 0`: same class of `g`) | holds |
| §0.1b proof sketch, radii | `A = 0`, `r = 1`, `a = 0.4` | disc about `a` of radius `0.6 > 0.4 = a − A`; `b = −0.1`: `a − b = 0.5 < 0.6` | route valid |
| §0.1b against pinned Tau Ceti (R01) | derivation from the two Landau theorems | statement with `TauCeti.HasLaplace` closes with `A′ = A − r/2`; 0 errors, 0 `sorry` | duplicate |
| §0.1b Mellin form (Check) | `G = 1` on `[1, ∞)`, `Re s > 0` | `∫₁^∞ y^(−s−1) dy = 1/s` = transform of `g(u) = G(e^u) = 1` | holds |
| §4.1a first identity | `c 1 = −1`, `s = 1` | `α = −1` on `[0,∞)`: `∫₀^∞ −e^(−t) dt = −1`; `F(1)/1 = −1` | holds |
| §4.1a first identity | `c 2 = i`, `s = 1` | `∫_(log 2)^∞ i e^(−t) dt = i/2`; `F(1)/1 = i·2^(−1) = i/2` | holds |
| §4.1a second identity | `c n = (−1)^(n+1)`, `s = 2` | `∑_{k odd}(k^(−2) − (k+1)^(−2))/2 = η(2)/2 = π²/24 ≈ 0.411`; `F(2)/2 = (π²/12)/2 ≈ 0.411` | holds |
| §4.1a counterexample to the growth bound | `c n = n^(−1/2)/(log n)²`, `s = 1/2` | `∑ c n n^(−1/2) = ∑ 1/(n log² n) < ∞`; `S_c(N)/N^r ≈ 2N^(1/2−r)/(log N)² → ∞` for `r < 1/2` | holds |
| §4.1a against pinned Tau Ceti (R02) | derivation of both identities | from `hasLaplace_logSummatory`, `integrableOn_summatory_mul_cpow`, `integral_summatory_mul_cpow`: 0 errors, 0 `sorry` | duplicate |
| Mathlib `integral_comp_exp_Ioi` bullet | at the pin, `a = 0`, `h(y) = S_c(y) y^(−s−1)` | `eᵗ h(eᵗ) = S_c(eᵗ) e^(−st)`; `∫_(0,∞) eᵗ h(eᵗ) = ∫_(1,∞) h`, integrability equivalent | holds |
| `LSeries_eq_mul_integral` bullet (N01) | the three lemmas at the pin | unprimed takes `LSeriesSummable` and a bound on `∑ f`; primed a bound on `∑ ‖f‖`; `_of_nonneg` a bound for `f ≥ 0` | true; wording ambiguous |
| §0.1b remark on Completed §8.1 (C01) | `main` §8.1; `TauCeti.LSeries.landau` | §8.1: singularity at the real abscissa for nonnegative coefficients; declaration in `Landau/Basic.lean`, not `Landau.lean` | true; path wrong |
| Seeded target §0.1b locators | landau1905 | general statement p. 548 (landau1905 lines 953–963), proof pp. 547–548 (lines 895–952), §2 Dirichlet case pp. 536–537 (lines 437–467); §4 opens p. 544 | verified |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 0 Dependencies and §0.1b remark | Completed/ArithmeticDirichletSeries §8.1 | yes, on `main` | yes: Landau's theorem for nonnegative Dirichlet series | a comparison, not a need |

- **Source locators checked:** 4 for §0.1b against landau1905 (p. 548; pp. 547–548; pp. 536–537; §4 from p. 544). Delange (1954), p. 213 (delange1954 lines 23–44), for §4.1, on which §4.1a rests. Montgomery–Vaughan was not readable.
- **Mathlib declarations opened at the pin:** `integral_comp_exp_Ioi` and `integrableOn_comp_exp_Ioi` (`IntegralEqImproper.lean`); the three `LSeries_eq_mul_integral` lemmas (`SumCoeff.lean`); `DifferentiableOn.hasFPowerSeriesOnBall` (`CauchyIntegral.lean`); `lintegral_tsum` (`Lebesgue/Add.lean`); `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (`ParametricIntegral.lean`); `summable_norm_iff` (`FiniteDimension.lean`).
- **Tau Ceti declarations opened at the pin:** `TauCeti.HasLaplace` and its API, and `differentiableOn_of_hasLaplace_re_gt` (`LaplaceTransform/Basic.lean`); the two Landau theorems (`LaplaceTransform/Landau.lean`); `TauCeti.LSeries.landau` (`LSeries/Landau/Basic.lean`); five declarations of `SummatoryMellin.lean`; `sum_range_smul_le_sum_range_smul` (`ByParts.lean`); the HigherPole files.
- **Cross-roadmap citations resolved:** Completed §8.1. PositivityOfDirichletSeriesWithKernels §§6.3 and 6.9 (c), on `main` and at #3027's head. The ownership sentence in LaplaceTransformConditionalConvergenceAndAbscissae. No changed *Needs* line cites another roadmap.
- **Automatic checks:** all passed. Elaboration of `Suggested.lean` at the pins gives 20 `sorry` warnings and nothing else. It has no `set_option`. `hasLaplace_landau` carries every binder in its own signature, since no section variable is in scope there. A 51-line derivation of both new sections from the pin elaborates with no error and no `sorry`.
- **Dependency check:** `depcheck: 38 roadmaps, 144 edges, 0 problem(s)`; no upward line and no cycle. Nothing is changed outside the pull request's listed folders.
- **Overlap check:** I read AnalyticNumberTheoryPartIII, PositivityOfDirichletSeriesWithKernels, ProbabilisticAndMetricNumberTheoryPartII, TauberianBoundaryConvergence and LaplaceTransformConditionalConvergenceAndAbscissae. The only shared objects are in PositivityOfDirichletSeriesWithKernels: Landau's theorem for Laplace transforms (its §6.3 = §0.1b) and, within its §6.9 (c), the real-coefficient transform of §4.1a. The owner by order is this roadmap, as Positivity consumes it (R01, C02). Nothing else is shared. #3027 and #5417 also change this folder and merge cleanly with this head.
- **Downstream use:** not tested; this review covers only the change.

Source independence: changed passages only. I compared 6 passages with 3 sources: the §0.1b statement, proof sketch, Dirichlet-series remark and the docstring of `hasLaplace_landau` with landau1905 (German; the README's route is ordered differently and is no translation); the §4.1a *Source* paragraph with Mathlib's `SumCoeff.lean` docstrings; §4.1a with Tau Ceti's `SummatoryMellin.lean` docstring. Nothing is shared beyond forced formulas. Largest share in the changed passages: landau1905, 4 of 6 locators (whole README: delange1954, about 24 of 116). Arrangement not compared, since the change adds, removes and reorders no layer.

Research link: Delange's Tauberian theorem for poles of integer order (Delange 1954) underlies counts with higher-order poles, such as Wood 2019 and Gamburd–Magee–Ronan 2019. §0.1b is Landau's 1905 theorem, which Montgomery–Vaughan 2007, Lemma 15.1, apply to one-sided bounds for prime sums. This rests on the README's sources and on landau1905, read here.

## Not verifiable

- Montgomery–Vaughan (2007), chapter 15, Lemma 15.1 (§0.1b): no legal open copy; cited by its locator alone. Landau (1905) supports the statement of §0.1b independently.

## Source issues

- none

## For the human reviewers

- none
