# Review of RatioAndRegressionEstimators (pull request #4350 at efb7fde)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated identity and inequality (1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 3.3) was recomputed exactly over 1176 small populations with Lean's division conventions, and every number in the Checks and Examples was reproduced; `Suggested.lean` elaborates with `sorry` as its only warning and none of its seven theorems closes in one tactic. There are three small corrections and two format notes, none blocking. Left for a human: the only source cited, Shalabh's lecture notes, could not be read through the sources service, so no locator, wording or arrangement was compared with it, and no refereed source is cited.

## C01 — The unbiasedness (U) of the sample mean is used by every route but is neither a numbered target here nor, on a general finite type, the statement of the supplier it is attributed to

An implementer of 1.1 must first have (U) on an arbitrary finite type `U`, and an open roadmap (ClusterAndSystematicSampling, Conventions, 2.1 and 3.1) cites it as "written out in RatioAndRegressionEstimators, Conventions"; yet it has no id to cite, and the Scope lists it under "Taken from other roadmaps and not restated" while MathematicalStatisticsFoundations 9.5 states it only for `Fin N` (README of that roadmap, the simple-random-sampling bullet of 9.5).

The smallest change is one sentence in Conventions (line 68) saying which it is: either (U) on `U` is 9.5 transported along an equivalence `U ≃ Fin N`, or it is this roadmap's own item (a numbered item of Layer 1, of which 9.5 is the case `U = Fin N`). It would also help to say that its formal statement is part 1 of `moments_regressionEstimator_const` at `β = 0`, which is where `Suggested.lean` tests it.

## C02 — Part 1 of 3.3 holds for `1 ≤ n ≤ N`; only part 2 needs `2 ≤ n`

In 3.3 (line 262) both parts stand under `2 ≤ n ≤ N`, so the exact bias of the mean-of-ratios estimator `r̄ X̄` is stated for less than is true: its route uses only (U), and it held in all 180 cases I enumerated with `n = 1` (`N ≤ 6`, nonzero `x`). Part 2 does need `2 ≤ n`: for `N = 2`, `n = 1`, `x = (1, 3)`, `y = (2, 2)` the Lean coefficient is `1·1/(2·0) = 0`, the estimator is `r̄ X̄` and averages to `8/3`, not `Ȳ = 2`.

State part 1 for `1 ≤ n ≤ N` (in Lean, `1 ≤ n` for the first conjunct and `2 ≤ n →` before the second, as 2.1 does for its part 4); the instance above would serve as the negative-control Check for `2 ≤ n`.

## C03 — The supplier contract lists `Finset.sum_mul_sq_le_sq_mul_sq`, which no route uses

Under "From Mathlib" (line 373) the Cauchy–Schwarz inequality for sums is a consumed declaration, but no route or `*Needs:*` line names it; the only Cauchy–Schwarz step in the README is the Hartley–Ross bound, which the Scope lists under "Not treated" (line 339). The line describes a target that is no longer there. Remove it.

## N01 — The paragraph on related formal work dates the text

"Tau Ceti, at commit `9704c2d`, later than the commit pinned here" (line 316) is true only until the pin moves. Would say instead what the roadmap will do: once the pinned Tau Ceti has those two declarations, (U) and 1.1 cite them and 1.1 is no longer a target.

## N02 — The Hartley–Ross estimator has no primary reference

Every locator is to one set of lecture notes. Would add the original paper of Hartley and Ross for 3.3 and a standard textbook locator (for instance Cochran's *Sampling Techniques*) for the second-order formulas that 3.1 and 3.2 replace, so that a reader without the notes can find them.

## Questions for the author

- The Scope says a later Tau Ceti commit (`9704c2d`) proves (U) and 1.1 in `TauCeti/Probability/PopulationSampling/SimpleRandom.lean`. At the pinned commit that folder has only `Basic.lean` and `Finite.lean`, and the later commit is not in the pinned checkout, so I could not read the two declarations. Do they cover a general finite type and `n = 0`, so that 1.1 becomes a citation as it stands when the pin moves?

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 covariance of sample means | 1176 cases, `N ≤ 6`, `0 ≤ n ≤ N`; `N=2,n=1,y=x=(0,2)`; `n=3>N` | both sides equal in all; `1 = (1/2)·2`; `n=3`: left `0`, right `−1/3` | holds; `n ≤ N` needed | none |
| 1.1 route coefficients | symbolic | `∑yx`: `(N−n)/(nN(N−1))`; `ȲX̄`: `−(N−n)/(n(N−1))` | as printed | none |
| 1.2 sample covariance unbiased | all cases `2 ≤ n ≤ N`; `N=6,n=3` example; `N=2,n=1` | average of `s_YX` `43/10 = S_YX`; `n=1`: every `s = 0`, `S_Y² = 2` | holds; `2 ≤ n` needed | none |
| 2.1 parts 1–4 | `β ∈ {0, 1, −3/2, β₀, R}`, constant `x` (`β₀ = 0`), `n = N` | all equal; example `β₀ = 129/65`, `Var d_β₀ = 157/975`, `Var d_R = 944/4335`, `Var ȳ = 19/12`; `n=N`: `0`, `9/2` | holds | none |
| 2.2 part 1 | least-squares slope and random slope tables; `n = 0` control | example bias `−5009/26208` on both sides; `n=0`: `−1` against `0` | holds; `1 ≤ n` needed | none |
| 2.2 part 2 | same; `S_X² = 0`; constant `b` | example `|0.73400 − 0.40128| = 0.33272 ≤ 0.56942`; constant `b=1`: `1024/2925` on both sides | holds | none |
| 3.1 sandwich | all cases with `min x̄ > 0`, incl. `N = n = 1`, constant `x` | example `59/540 ≤ 5397249071/20490624000 ≤ 236/375`, `V = 944/4335`; constant `x = 3`: all `19/12` | holds | none |
| 3.2 parts 1, 2 | same cases; `N=2,n=1,x=(1,3),y=(2,2)` | example `−63629/1108800 = −73/1445 + (−2200301/320443200)`; `E Ŷ_R = 8/3` | holds | none |
| 3.3 parts 1, 2 | nonzero `x` of both signs, `2 ≤ n ≤ N`; `x=(0,1,2)`; `n = 1` | example `−319/2160` both sides, Hartley–Ross mean `9/2`; zero `x`: `19/9 ≠ 2`; `n=1`: part 1 holds, part 2 gives `8/3 ≠ 2` | holds; part 1 wider | C02 |
| Conventions: design set, zero measure, `popCov = 0` for `N ≤ 1` | `rfl` and `simp` in Lean; `N = 0, 1` | set equals `Set.powersetCard U n` by `rfl`, and the coercion of `univ.powersetCard n`; `(−1)⁻¹·0 = 0`, `0⁻¹ = 0` | true | none |
| Scope: relation to ImportanceSamplingAndVarianceReduction 3.1 | `1 ≤ n < N`, `S_X² > 0` | `Cov(ȳ,x̄)/Var x̄ = S_YX/S_X² = β₀`, the common factor cancels | true | none |
| (U) | all cases `1 ≤ n ≤ N` (2.1 part 1, `β = 0`) | `E ȳ = Ȳ` in all | holds | C01 |

- Source locators checked against the text: 0 of 15 in the layers and Scope (the notes were not readable; see Not verifiable).
- Library declarations opened at the pins: 17. Mathlib: `Set.powersetCard` (`Mathlib/Data/Set/PowersetCard.lean`), `Finset.mem_powersetCard`, `Finset.card_powersetCard`, `uniformOn_apply_finset`, `isProbabilityMeasure_uniformOn`, `covariance_eq_sub`, `covariance_const_mul_right`, `covariance_self`, `variance_add_const`, `variance_sub`, `integral_mono`, `abs_integral_le_integral_abs`, `abs_norm_sub_norm_le`, `EuclideanSpace.norm_eq`, `Finset.sum_mul_sq_le_sq_mul_sq`; Tau Ceti: `Finset.integral_uniformOn_finset`, `Finset.integrable_uniformOn_finset` (`TauCeti/Probability/Distributions/Uniform/Finite.lean`). Each says what the contract says. No simple-random-sampling moment statement at either pin.
- Cross-roadmap citations resolved: MathematicalStatisticsFoundations 9.5 (design on `Fin N`, inclusion probabilities, unbiasedness, variance, divisors: as cited; no Lean statement of them in its `Suggested.lean`); ImportanceSamplingAndVarianceReduction 3.1 and 3.2 (as cited).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates, 7 `sorry` warnings, no error. `#check @name` on all 14 declarations: the seven theorems carry `[Fintype U]`, the measurable space and the singleton class; the definitions drop only binders they do not use; each type equals its README statement. One-tactic probe (`simp`, `rfl`, `simp` with the definitions unfolded): none of the seven closes.
- Headline theorems (difference estimator, estimated slope, ratio sandwich and bias, Hartley–Ross): all in `Suggested.lean`; none declared not statable. No padding.
- Downstream use: Hartley–Ross unbiasedness (Summary), 4 clauses: design → Mathlib `uniformOn` on `{s | s.card = n}`; estimator → `hartleyRoss`; `xᵢ ≠ 0`, `2 ≤ n ≤ N` → hypotheses of 3.3; target `Ȳ` → `popMean`. Ratio sandwich, 5 clauses: `ratioEstimator`; bounds `m`, `M` on every sample → hypothesis of 3.1; `V` → 2.1 part 2 at `β = R`; `1 ≤ n ≤ N`; mean-square error → Mathlib integral. Consumers' use (ClusterAndSystematicSampling 2.1, 3.1: 1.1 and 1.2 on an arbitrary finite type; PPSSamplingHansenHurwitzMidzuno 5.2: `popMean`, `sampleMean`, `ratioEstimator`): provided as stated, on any `Fintype`; (U) → Conventions only (C01).
- Overlap check: read PPSSamplingHansenHurwitzMidzuno, ClusterAndSystematicSampling, ImportanceSamplingAndVarianceReduction, MathematicalStatisticsFoundations (9.5); population and sample means and covariances, 1.1, 1.2 and `ratioEstimator`: this roadmap (both open roadmaps cite it as owner); design, inclusion probabilities, unbiasedness and variance of the sample mean on `Fin N`: MathematicalStatisticsFoundations 9.5 (cited; see C01); optimal control coefficient: ImportanceSamplingAndVarianceReduction 3.1 (cited).
- Source independence: 0 passages compared with 0 sources (none of the three chapters of the notes could be read); largest share SH5, 8 of 15 locators; contents not compared: the table of contents was not read. From the chapter titles in the References alone, the layers are in the order chapter 2, 6, 5, which the `*Needs:*` lines of 3.1 and 3.2 (on 2.1) force.
- Research link: none found in a refereed source. The README cites only Shalabh's lecture notes (IIT Kanpur), whose "second-order" formulas for the ratio and regression estimators the headline targets replace by exact statements; two open roadmaps (cluster and unequal-probability sampling) consume Layer 1 and the ratio estimator. Rests on the README.

## Not verifiable

- SH2, SH5, SH6 (Shalabh, *Sampling Theory*, chapters 2, 5, 6): the sources service did not accept the cited pages as an author's page (the directory name is not the author's name as written), and no other legal copy was sought. All seven sampled targets (1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 3.3) cite only these notes, so no page, hypothesis or formula was checked against them, including the form `Ȳ (f/n) C_X (C_X − ρ C_Y)` quoted in 3.2.
- The later Tau Ceti commit and the three outside repositories named under "Related formal work": not opened.
- Ownership against open pull requests was checked for the two closest open roadmaps and by a search of all open heads for ratio, regression, difference and Hartley–Ross estimators; no other owner appeared.

## Source issues

- none

## For the human reviewers

- **Scope.** Every locator is to one author's lecture notes on a university personal page (SH2, SH5, SH6); no refereed source is cited. The README marks 1.1, 1.2, 2.2 part 2, 3.1 and 3.2 as proved here, without a source stating them.
- **Licence.** The notes are cited by plain `http` links to a personal directory at IIT Kanpur; the sources service could not classify the host, and the notes carry no licence that I could read.
- **Not tested.** SH5 has the largest share of the locators (8 of 15); its text and contents were not read, so wording and arrangement were not compared with it.
- **Later library work.** The README says a Tau Ceti commit after the pin proves (U) and 1.1 in another shape; if so, 1.1 becomes a citation when the pin moves.
