# Review of RandomEffectsAndVarianceComponents (pull request #4370 at 8fa7245)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the new scope paragraph on unbalanced one-way random models was recomputed in exact arithmetic and holds sentence by sentence (two groups: an exact scaled `F(1, N − 2)`; three or more groups of unequal sizes: distinct weights on the effect space). The earlier small correction and both format notes are repaired too, and the description of the pull request now carries the same qualifier. There are no small corrections and no format notes. Oehlert's book, which carries most of the locators, still could not be read through the project's source service; that is left to the human reviewers.

## Previous findings

- R01 — repaired: "For two groups `E` is a line, `w = σ² + σα² · 2n₁n₂/N` … For three or more groups of unequal sizes the weights differ (sizes `1, 1, 2` with `σα = σ = 1`: `2` and `5/2`)". Recomputed; the description has the qualifier.
- C01 — repaired: "It is not an instance of 2.4: a one-way layout with `a − 1 = 9` and `n = 20` has within degrees `190`, not `81`." The attribution to a three-factor random model could not be read in Oehlert (see Not verifiable).
- N01 — repaired: "*Needs:* 1.1, 2.1; TwoWayAnovaAndBalancedDesigns 1.2, 1.3; Tau Ceti `noncentralChiSquaredMeasure_zero_noncentrality`; Mathlib `isGaussian_map`, `covarianceBilin_stdGaussian`."
- N02 — repaired: the last Check of 3.1 is wrapped; no README line exceeds 100 characters.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Scope: `C` maps `Vᗮ` to itself as `σ² id`; `SSE` independent of `SSA` | sizes `(1,2)`, `(3,5)`, `(1,1,2)`, `(1,2,3)`, `(2,2,3)`, `(1,3,3,3)`, `σα = σ = 1`, exact rationals | `P_{Vᗮ} C P_{Vᗮ} = P_{Vᗮ}` and `P_E C P_{Vᗮ} = 0` on all six | holds | none |
| Scope: `C` not in the span of the strata projections when unbalanced, `σα ≠ 0` | general sizes | `C𝟙 = σ²𝟙 + σα² ∑ n_a 1_a`, a multiple of `𝟙` only for equal `n_a`; every combination of `P_𝟙`, `P_E`, `P_{Vᗮ}` has `𝟙` as eigenvector | holds | none |
| Scope: two groups, `w = σ² + σα²·2n₁n₂/N` | `(1,2)`, `(3,5)` | `P_E C P_E = w P_E` with `w = 7/3` (formula `1 + 4/3`) and `19/4` (formula `1 + 30/8`); `MSA/MSE ~ (w/σ²) F(1, N − 2)`, `w/σ² = 1 + θ·2n₁n₂/N` | holds | none |
| Scope: weights all equal exactly when sizes equal or at most two groups | `(2,2,2)`, `(1,1,1,1)`, `(1,1,2)`, `(1,2,3)`, `(2,2,3)`, `(1,3,3,3)`, `(4)`; general argument | `(tr M)² = (a − 1) tr M²` for `M = P_E C P_E`: `36 = 2·18`, `36 = 3·12` equal; `81/4 ≠ 41/2`, `289/9 ≠ 302/9`, `2116/49 ≠ 2132/49`, `2601/25 ≠ 2763/25` unequal. In general a scalar compression forces `1/n_a + 1/n_b` constant over pairs, so equal sizes for `a ≥ 3` | holds | none |
| Scope: sizes `1, 1, 2` have weights `2` and `5/2` | exact | `tr M = 9/2 = 2 + 5/2`, `tr M² = 41/4 = 4 + 25/4`; by hand: eigenvectors `(1, −1, 0, 0)` and `(1, 1, −1, −1)` | holds | none |
| Scope: `SSA` not a scaled chi-squared variable with two distinct weights | weights `2`, `5/2` | `∏(1 − 2wᵢt)^(−1/2)` has branch points `t = 1/4` and `t = 1/5`; `(1 − 2ct)^(−k/2)` has one | holds | none |
| 1.1 Check: unbalanced one-way with `σα ≠ 0` not stratified | `σα = 0` | `σα = 0`: `C = σ² id`, in the span, so the qualifier is needed and present | holds | none |
| Layer 2 Example (Oehlert 11.6) | degrees `(9, 81)`, multiplier `20`; a `10 × 2 × 10` crossing with `2` replicates | `(10 − 1)(2 − 1) = 9`, `9·1·9 = 81`, `10·2 = 20`, consistent with a two-factor interaction against the three-factor one; one-way `a = 10`, `n = 20`: `190` | consistent | none |
| 2.2 `*Needs:*` line | names and sections cited | TwoWayAnovaAndBalancedDesigns 1.2, 1.3 present at its open head; `isGaussian_map`, `covarianceBilin_stdGaussian` present at the pin and listed under "From Mathlib" | holds | none |

The rows for the untouched statements stand as in the previous review, of `a9219f1`. No Lean statement changed (`Suggested.lean` is byte-identical to that head).

Dependency check output: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`.

Overlap check: read NestedAndSplitPlotDesigns, TwoWayAnovaAndBalancedDesigns, AnalysisOfCovariance, BlockDesignAnalysisAndOptimality, ClusterAndSystematicSampling, GaussianLinearModels, MathematicalStatisticsFoundations, StandardDistributions (as in the previous review; the change adds no target and no owned object); nothing shared.

Source independence: changed passages only; 3 passages (the scope paragraph, the Example of Layer 2, the 2.2 `*Needs:*` line) compared with 1 source (Bilodeau2021, which has no unbalanced model), none shared; largest share Oehlert, 18 of 25 locators; contents not compared with Oehlert (text and table of contents not readable); no layer added, removed or reordered.

Research link: Layers 1, 2 and 4 are the exact distribution theory of balanced variance-component models that Bilodeau (2021) derives by conditioning; Layer 3 is Williams' interval as given by Oehlert (2000); rests on the README's citations and Bilodeau2021 §2–§4. NestedAndSplitPlotDesigns uses 1.1.

- Source locators checked against the text: 0 new (the change adds none; Bilodeau2021 searched for an unbalanced model, none).
- Library declarations opened at the pin: 2 (`ProbabilityTheory.isGaussian_map` in `Mathlib/Probability/Distributions/Gaussian/Basic.lean`, `ProbabilityTheory.covarianceBilin_stdGaussian` in `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`).
- Cross-roadmap citations resolved: 2 (TwoWayAnovaAndBalancedDesigns 1.2 and 1.3 at its open head).
- Numbers recomputed: 9 size tuples in exact rational arithmetic for the scope paragraph; the degrees and multiplier of the Layer 2 Example.
- Automatic checks: all passed at this head, the dependency check and the targeted build included; `Suggested.lean` elaborates with ten `sorry` warnings and nothing else.
- Pull request text: title and description read against the head; the "Not treated" bullet now states the two-group exception; nothing contradicted. No file changed outside the folder.

## Not verifiable

- That Oehlert's Example 11.6 concerns the machine-by-glue and three-way mean squares of a three-factor random model: Oehlert's text is not readable through the source service; the degrees `9`, `81` and the multiplier `20` are consistent with such a design.
- Every other Oehlert locator, as in the previous review: no legal copy through the source service.
- The simulation figures in the Checks: not rerun.

## Source issues

- none

## For the human reviewers

- **Not tested.** Oehlert (2000) carries 18 of the README's 25 source locators; its text and table of contents could not be read, so wording and arrangement were compared with Bilodeau only.
- **Licence.** The README links Oehlert's book at `users.stat.umn.edu/~gary/book/fcdae.pdf` as "the author's edition"; the source service could not classify that host as the author's own page.
