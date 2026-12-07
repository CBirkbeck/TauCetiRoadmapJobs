# Review of RandomEffectsAndVarianceComponents (pull request #4370 at a9219f1)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the scope paragraph says that in unbalanced one-way random models `MSA` is not a scaled chi-squared variable, and on the example it gives (two groups of sizes 1 and 2) `MSA` is exactly a scaled `χ²(1)` and the `F` ratio is exactly a scaled `F(1, 1)`. Every stated theorem, definition, Check and worked number was recomputed and holds, and the ten Lean statements agree with the README. There is one small correction and two format notes, none blocking. Oehlert's book, which carries most of the locators, could not be read through the project's source service; that is left to the human reviewers.

## R01 (P2) — With two groups the unbalanced one-way random model still has an exact scaled chi-squared `MSA` and an exact scaled `F` ratio, so the scope sentence is false on its own example

In "Scope and ownership", under "Not treated" (README lines 533–535): "for two groups of sizes `1` and `2` it is not a combination of `id` and `P_V`), and `MSA` is not a scaled chi-squared variable." A reader takes from this that the balanced hypothesis of Layer 2 is forced by the laws themselves, and that no exact `F` statement exists outside it; for two groups that is wrong, and a later roadmap on unbalanced designs would inherit the claim.

With two groups the effect space `E` is a line, so `betweenSS = ‖P_E Y‖²` is the square of one centred Gaussian variable whatever the covariance. For sizes `(1, 2)` and `σα = σ = 1`, exact rational arithmetic gives `P_E C P_E = (7/3) P_E` and `P_E C P_{Vᗮ} = 0`, with `C = id + ∑_a 1_a 1_aᵀ`: so `SSA ~ (7/3) χ²(1)`, independent of `SSE ~ χ²(1)`, and `MSA/MSE ~ (7/3) F(1, 1)`. The first half of the sentence is true (`C` is not in the span of `id` and `P_V`); the conclusion drawn from it is not. The claim does hold from three groups on: for sizes `(1, 1, 2)` the restriction of `P_E C P_E` to `E` has the two eigenvalues `2` and `5/2`, so `SSA` is `2 χ²(1) + (5/2) χ²(1)` with independent terms, which is no multiple of `χ²(2)`.

Smallest change: restrict the claim, for instance "and for three or more groups of unequal sizes with `σα ≠ 0`, `MSA` is not a scaled chi-squared variable (sizes `1, 1, 2`: weights `2` and `5/2` on `E`); with two groups `E` is a line and `MSA/MSE` is still a scaled `F(1, N − 2)`". The description of the pull request repeats the claim ("the covariance leaves the span of the strata projections, so no exact chi-squared law") and needs the same qualifier.

## C01 — Oehlert's Example 11.6 is labelled "the bounds of 2.4", but degrees `9` and `81` with multiplier `20` are not a layout of Layer 2

In the Examples of Layer 2 (README lines 284–286) the numbers `0.0074` and `0.267` are right: with the `F(9, 81)` quantiles at `0.95` and `0.05` and the ratio `46.706/20.368`, `(R/q − 1)/20` gives `0.00740` and `0.2672`. But 2.4 is stated for the one-way model, where `a − 1 = 9` and `n = 20` force within degrees `a(n − 1) = 190`, and `a(n − 1) = 81` has no integer `n` with `a = 10`. So the example is the formula of `varianceRatioBound` with other degrees, not an instance of the theorem `measureReal_varianceRatio_and_icc_mem`, and a reader who tries to match it to 2.4 cannot. Say so in the example ("the same formula with degrees `9` and `81` and multiplier `20`, from a design other than the one-way layout"), or say which pair of independent chi-squared variables of Layer 4 it is an instance of.

## N01 — The `*Needs:*` line of 2.2 omits inputs its route uses

The route of 2.2 uses `betweenSS = ‖P_E y‖²`, `withinSS = ‖P_{Vᗮ} y‖²` and the two dimensions, which come from TwoWayAnovaAndBalancedDesigns 1.2 and 1.3 (they are in the route of 2.1, not in its statement), and Mathlib's `isGaussian_map` and `covarianceBilin_stdGaussian`; the line lists only 1.1, 2.1 and one Tau Ceti lemma.

## N02 — One overlong line

The last Check of 3.1 (README line 348) runs two sentences onto one line of about 190 characters.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 strata lemma (`hasLaw_pi_norm_sq_starProjection_div`) | `L` empty; `W l = ⊥`; non-spanning family; `τ` constant; non-orthogonal lines | `⊥`: degree `0`, noncentrality `0`, law `δ₀` (pin: `noncentralChiSquaredMeasure k 0 = chiSquaredMeasure k`, `chiSquaredMeasure 0 = dirac 0`); Check 3: covariance `2·(2/√2)² = 4` | holds | none |
| 1.1 noncentrality convention | supplier GaussianLinearModels 3.2; pin definition | pin: Poisson(`l/2`) mixture of `χ²(k + 2n)`, so `l = ‖P v‖²`; README uses `‖P μ‖²/τ` after rescaling by `τ^(−1/2)` | consistent | none |
| 2.1 covariance and expected mean squares | `(a, n) = (2, 2)`, `a = 1`, `n = 1`; `m ≠ 0` | `Cov(Yᵢ, Yⱼ) = σα²[f i = f j] + σ²δᵢⱼ = (σ² id + nσα² P_V)ᵢⱼ`; `E SSA = 3`, `E SSE = 2` at `σα = σ = 1`; estimate mean `((σ² + nσα²) − σ²)/n = σα²` | holds | none |
| 2.2 laws | `a = 1`, `n = 1`, `σα = 0`, `σ = 0` | weights `σ² + nσα²` on `E`, `σ²` on `Vᗮ`; degree `0` gives `δ₀` and the sum of squares is `0`; `σ = 0`: `0/0 = 0 ≠ χ²(N − a)` | holds; `σ ≠ 0` needed | none |
| 2.3 scaled `F`, negative estimate, power | `a = n = 2`; `(a, n) = (10, 4)`; `(5, 3, 2)`, `(4, 2, 0)`; `c < 0` | `G(x) = √(x/(2 + x))`: `(3 + 4θ)^(−1/2)`, `1/3` at `θ = 3/2`, power `1 − √(18/26) = 0.168`; `(9, 30)`: `0.5388`, `0.1374`; `0.0379`, `0.5211`, `0.7389`, `0.0500`; `c < 0`: both sides `1` | holds | none |
| 2.4 intervals | data `{1, 3}`, `{4, 8}`, `α₁ = α₂ = 1/10`; `θ = 0` | `SSA = 16`, `SSE = 10`, `R = 16/5`, `q = 2/99`, `162/19`, `L = −253/810`, `U = 787/10`, `−253/557`, `787/797`; `L, U > −1/n ≥ −1/2` | holds | none |
| Layer 2 Example (Oehlert 11.6) | degrees `(9, 81)`, multiplier `20` | bounds `0.00740`, `0.2672`; one-way with `a = 10`, `n = 20` has degrees `(9, 190)` | numbers right, label wrong | C01 |
| 3.1 Williams' interval | route on `A ∩ B`; `η = 0`; levels summing above `1`; product Check | `kη = XW`, `S₁/c_hi ≤ X ≤ S₁/c_lo`, `1 − f_hi/F_O ≤ W ≤ 1 − f_lo/F_O`, `W ≥ 0`; `η = 0`: coverage `1 − a₁ − a₂ = 0.9505 ≥ 0.95`; min of `XW` on `[1, 2] × [−1/2, 1]` is `−1 < −1/2` | holds | none |
| Layer 3 Example (Oehlert 11.7) | printed points; exact quantiles | printed: `−0.1121`, `8.477`; with `F_O = 2.29`: `−0.1136`; exact quantiles `2.5476`, `0.2397`, `21.034`, `2.2196`: `−0.1109`, `8.479` | holds | none |
| 4.1 two-way random | layouts `1×1×1`, `2×3×2`, `3×2×1`, `2×1×2`, `1×3×2`, exact rationals from the Lean definition | `P C P = w P` on each stratum with `w = σ² + rσAB² + brσA²`, `σ² + rσAB² + arσB²`, `σ² + rσAB²`, `σ²`; dimensions `a − 1`, `b − 1`, `(a − 1)(b − 1)`, `N − ab` | holds | none |
| 4.2 mixed, unrestricted | same layouts; `a = 1` | weights `σ² + rσAB²`, `σ² + rσAB² + arσB²`, `σ² + rσAB²`, `σ²`; `a = 1`: degree `0`, `betweenSS f μ = 0` | holds | none |
| 4.3 mixed, restricted | same layouts; `(a, b, r) = (2, 3, 1)` | interaction covariance `rσAB²(P_C − P_{V_g})`; column weight `σ² + arσB²`; column mean `2·3 = 6` against `2·4 = 8` unrestricted; effect variance `(a − 1)/a` | holds | none |
| 5.1 relative-efficiency identity | `(g, r) = (1, 2)`, `(2, 2)`, `(3, 5)`, `(4, 2)` with `σb = 2`, `σ = 1`; `r = 1`; `T` empty | estimate, target, sample variance: `5, 5, 5`; `11/3` thrice; `31/7` thrice; `23/7` thrice; `r = 1`: estimate `0`; `T` empty: `0 ≠ σ²` | holds | none |
| Scope: unbalanced one-way | sizes `(1, 2)`, `(1, 1, 2)`, `(1, 2, 3)` | `(1, 2)`: `P_E C P_E = (7/3) P_E`, `dim E = 1`, `P_E C P_{Vᗮ} = 0`; `(1, 1, 2)`: eigenvalues `2`, `5/2` | sentence false for two groups | R01 |
| Lean signatures against README | all 28 elaborated types | binders dropped only on copied definitions (`FiniteDimensional`, `Fintype`) whose bodies do not use them; `Nonempty`, `σ ≠ 0`, `0 < n`, `2 ≤ card` present where the README has them | agree | none |
| One-tactic probe | ten theorems with `rfl`, `simp`, `infer_instance`, `exact?` | none closes (ten errors, one per theorem) | no padding | none |

Downstream use: strata lemma as NestedAndSplitPlotDesigns 2.2 and 4.1 consume it, 7 clauses: Gaussian law → Mathlib `IsGaussian`; mean → Bochner integral; covariance → Mathlib `covarianceBilin`; orthogonal family → `Submodule.IsOrtho`; projections → `Submodule.starProjection`; positive weights → hypothesis of 1.1; product of noncentral laws → `Measure.pi`, Tau Ceti `noncentralChiSquaredMeasure`. A probe instance of 1.1 on the three strata `𝟙`, `factorSpace f ⊓ 𝟙ᗮ`, `(factorSpace f)ᗮ` elaborates with no further hypothesis.

Downstream use: scaled `F` law 2.3, 8 clauses: balanced layout → hypothesis `hf`; standard Gaussian `Z` → Mathlib `stdGaussian`; model → `oneWayRandom` (2.1); mean squares → `msBetween`, `msWithin` (2.1) on GaussianLinearModels 4.1; `σ ≠ 0`, `a, n ≥ 2` → hypotheses; `F` law → Tau Ceti `fisherSnedecorMeasure`; `G` → Mathlib `cdf`; route → 2.2, 1.1, GaussianLinearModels 3.2, TwoWayAnovaAndBalancedDesigns 1.2, 1.3.

Headline theorems (ten, all stated in `Suggested.lean`): 1.1; 2.1; 2.2; 2.3; 2.4; 3.1; 4.1; 4.2; 4.3; 5.1. None is declared not statable.

Dependency check output: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`.

Overlap check: read NestedAndSplitPlotDesigns, TwoWayAnovaAndBalancedDesigns, AnalysisOfCovariance, BlockDesignAnalysisAndOptimality, ClusterAndSystematicSampling, GaussianLinearModels, MathematicalStatisticsFoundations, StandardDistributions; nothing shared. NestedAndSplitPlotDesigns cites 1.1 and copies `msBetween`, `msWithin` from here; the other open ones list random effects as not treated; GaussianLinearModels excludes them; the `F` and chi-squared laws are cited from Tau Ceti.

Source independence: 6 passages compared with 1 source (Bilodeau2021), none shared; largest share Oehlert, 18 of 25 locators; contents not compared with Oehlert (text and table of contents not readable); by the README's own locators the layers are no run of its sections (Layers 2 and 3 both draw on §11.6, Layer 4 on §11.3 and §12.4, Layer 1 on none).

Research link: Layers 1, 2 and 4 are the exact distribution theory of balanced variance-component models that Bilodeau (2021) derives by conditioning; Layer 3 is Williams' interval as given by Oehlert (2000); rests on the README's citations and Bilodeau2021 §2–§4. NestedAndSplitPlotDesigns uses 1.1.

- Source locators checked against the text: 6 of Bilodeau (arXiv v1: Lemma 1 p. 3, Bilodeau2021 line 68; §2 p. 4, line 125; §3 pp. 4–5, lines 145–196; Comment 3 pp. 6–7, lines 214–234; Comment 4 p. 7, lines 235–246); 0 of Oehlert.
- Library declarations opened at the pin: 31 names resolved (17 Tau Ceti, 14 Mathlib), all present in the files the README names; bodies read for `fisherSnedecorMeasure`, `noncentralChiSquaredMeasure`, `Measure.quantile`, `Measure.cdf_quantile`, `hasLaw_fisherSnedecor_of_chiSquared`, `chiSquaredMeasure_zero`, `noncentralChiSquaredMeasure_zero_noncentrality`, `Measure.continuous_cdf_of_noAtoms`.
- Cross-roadmap citations resolved: GaussianLinearModels 2.1, 2.2, 3.2, 4.1 on main; TwoWayAnovaAndBalancedDesigns 1.1, 1.2, 1.3, 3.1 at its open head; the six copied definitions agree with their originals.
- Pinned Tau Ceti has no declaration of any object owned here (searched for sums of squares, intraclass correlation, variance components, centred-covariance predicate).
- Automatic checks: all passed at this head, the targeted build included; the elaboration of a probe copy gave only the ten expected failures of the one-tactic probe.
- Numbers recomputed: every Check and Example with a closed form or a quantile (2.1, 2.3, 2.4, 3.1, 4.3, 5.1, Examples 11.6, 11.7, mealybug `61.69`, `3.48`, `3.29`); simulation results were not rerun.

## Not verifiable

- Every Oehlert locator (§11.3 Displays 11.1 and 11.2 pp. 257–259; §11.4 p. 260; §11.5 pp. 264–266; §11.6 Display 11.6 and pp. 269–271, Examples 11.6 and 11.7; §11.7 pp. 271–272; §11.8 pp. 272–274; §12.4 pp. 285–288; §13.2.3 pp. 322–324): the source service found no legal copy and did not accept the URL the README gives as an author's page; no other copy was sought. The statements themselves are proved in the README's routes and were checked there.
- The simulation figures in the Checks (Kolmogorov–Smirnov results, frequencies, the `98%` of negative lower ends): not rerun.

## Source issues

- none

## For the human reviewers

- **Not tested.** Oehlert (2000) carries 18 of the README's 25 source locators; its text and table of contents could not be read, so wording and arrangement were compared with Bilodeau only.
- **Licence.** The README links Oehlert's book at `users.stat.umn.edu/~gary/book/fcdae.pdf` as "the author's edition"; the source service could not classify that host as the author's own page.
