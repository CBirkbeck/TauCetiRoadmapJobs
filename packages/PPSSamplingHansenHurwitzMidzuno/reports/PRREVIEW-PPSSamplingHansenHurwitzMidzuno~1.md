# Review of PPSSamplingHansenHurwitzMidzuno (pull request #4388 at f65d07f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and worked number of the README was recomputed by exact rational enumeration (with `x/0 = 0` and natural subtraction) and each agrees with its Lean signature; `Suggested.lean` elaborates with `sorry` as the only warning and no target closes in one tactic. There are two small corrections and three format notes, none blocking. The one cited source ([SH7], lecture notes) could not be read from a legal place, so no page locator, wording or arrangement was compared with it: that, the scope, and the definitions that share their bodies with an outside library are left to the human reviewers.

## C01 — `MeasureTheory.integral_fintype` is not in the file the supplier contract names

In "From Mathlib" (README line 562) the contract places `MeasureTheory.integral_fintype` in `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`. At the pinned Mathlib the declaration is in `Mathlib/MeasureTheory/Integral/Bochner/SumMeasure.lean` (`theorem integral_fintype [Fintype X] (hf : Integrable f μ)`), so a reader who opens the named file does not find it. Replace the file name; the statement quoted for it is right.

## C02 — Part 1 of 5.3 does not use `1 ≤ n ≤ N`

In 5.3 (README line 426; `sygEstimator_midzunoDesign`) the nonnegativity of the Sen–Yates–Grundy estimator is stated under `1 ≤ n ≤ N`, but it holds for every `n`. For `n = 0`, `midzunoDesign p 0 = midzunoDesign p 1` because `n − 1` is natural subtraction, and `n = 1` is covered. For `n > N` each set `{t | |t| = n − 1, i ∉ t}` is empty, `uniformOn ∅ = 0`, the design is the zero measure, every `πᵢ` and `πᵢⱼ` is `0`, and the estimator is `0` on every sample. Only part 2 needs the bounds. Either say in one clause that part 1 holds for every `n`, or leave the statement and note that the bounds are there for part 2.

## N01 — A sentence of Scope describes Tau Ceti at a commit later than the pin

"Tau Ceti at commit `9704c2d`, later than the pin, has the inclusion probabilities of uniform samples (`TauCeti/Probability/Distributions/Uniform/Finite/Inclusion.lean`)" (README line 539) points at a file that the pinned Tau Ceti does not have (its `Uniform/` folder has `Finite.lean` and no `Finite/` folder), and the sentence dates the text. When the pin reaches that commit, cite the declarations as a supplier contract for the Check of 1.1; until then the sentence would read better without the commit.

## N02 — Only lecture notes are cited for results that have primary papers

All fifteen page locators go to [SH7]. The results are named after their authors (Horvitz and Thompson; Hansen and Hurwitz; Des Raj; Murthy; Midzuno; Sen; Yates and Grundy), and a reader holding the journal literature has no locator. A second, published locator for each headline (the original paper or a standard monograph) would help; none is required by a stated result, since each route is written out in the README.

## N03 — One docstring line of `Suggested.lean` is 120 characters

Line 130 (the docstring of `moments_hansenHurwitz`) exceeds the 100-character limit; break it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `integral_horvitzThompson_eq_sum` | `D = δ_{{0}}`, `y = (1,3)`; 600 random designs `N ≤ 5` with `πᵢ = 0` units, random and fixed size | Check: mean `1`, `Y = 4`. Random: `E[HT] = ∑_{πᵢ≠0} yᵢ` exactly in every case | true | none |
| 1.2 `variance_horvitzThompson_eq_sum_sum` | same 600 designs | `Var = ∑∑(πᵢⱼ − πᵢπⱼ)zᵢzⱼ` exactly, zero-`πᵢ` units included | true | none |
| 1.3 `variance_horvitzThompson_of_fixedSize` | `½δ_∅ + ½δ_U`, `y=(1,3)`; `½δ_{0} + ½δ_{1}`; random fixed-size designs; SRS `N=2, n=1` | Non-fixed size: `16` vs `−4`. `π₀₁ = 0`: estimator `0`, variance `4`. Fixed size: both sides equal; part 2 equal when all `πᵢⱼ > 0`. SRS example: `4 = (4/1)(1/2)·2` | true; both hypotheses needed | none |
| 2.1 `moments_hansenHurwitz` | 60 random `(p, y, n)`, `N, n ≤ 3`, zero `pᵢ` with `yᵢ = 0`, `y ∝ p` cases; `p=(1,0), y=(1,3)`; `n=1, p=(¼,¾), y=(1,1)`; `y=(1,2,4,9)` equal `p` | Mean `Y`; both variance forms equal; `Var = 0 ⇔ y = Yp`; estimator mean `= Var` for `n ≥ 2`. Controls: mean `1 ≠ 4`; variance `4/3` vs estimate `0`; `76 = 76`; example `127/6` | true | none |
| 3.1 `successiveLaw_isProbabilityMeasure_and_map` | `p=(1,2,3,4)/10`, `n = 0..4`, all `m ≤ n`; `p=(1,0), n=2` | Total mass `1` for each `n`; prefix marginal equals the law of length `m` exactly. With a zero `pᵢ`: mass `0` (positivity needed) | true | none |
| 3.2 `moments_desRaj` | same `p`, `y=(3,1,4,6)`, `n = 1..4` | `E z_r = 14` all `r`; `E[z_r z_s] − 196 = 0`; variance estimate `= Var`: `1979/120`, `56767/6804`, `56767/12096`. Check: `E a_{w1} = 3551/252`; `n=2` closed form holds on every word | true | none |
| 3.3 `variance_desRaj_two` | `N=2, p=(¼,¾), y=(1,2)`; `N=4` example; 40 random `N ≤ 5` | `1/12 = 1/12` (`z̄ = 7/2`, `17/6`); `1979/120 = 1979/120`; random: equal. Route identity for `Var z_1` re-derived by hand | true | none |
| 4.1 `integral_and_variance_unorderedEstimator` | 100 random laws on words, `N, n ≤ 3`, `n = 0`, zero-mass classes | `E t_u = E t`; `Var t = Var t_u + E(t − t_u)²` exactly | true | none |
| 4.2 `murthy_two` | `N=4` example; `N=2`; 40 random `N ≤ 5`; `p = (⅓,⅓,⅓)` | Form of `m` on every word; `Var m = 1673387/111384 =` formula `=` mean of estimate; difference to Des Raj `204401/139230 = E(desRaj − m)²`; `N=2`: `0 = 0` | true | none |
| 5.1 `midzunoDesign_inclusionProb` | 300 random `(p, n)`, every `1 ≤ n ≤ N ≤ 5`, zero `pᵢ`; `N=5, n=3` Check | Mass `1`; `P(s) = ∑pᵢ/C(N−1,n−1)`; parts 3–5 exact incl. `N = 1, 2` (junk division). Check: `1/10`, `π₀₁ = 4/15`, gap `19/300` | true | none |
| 5.2 `integral_ratioEstimator_midzunoDesign` | random positive `x`, `N ≤ 5`; `x=(1,0,2)`; SRS `N=2`; `N=5, n=3` Check | Mean `= Ȳ` exactly. Controls: `1 ≠ 7/3`; SRS `8/3 ≠ 2`, design `2`; `22/5` vs SRS `2593/600` | true | none |
| 5.3 `sygEstimator_midzunoDesign` | 300 random designs, every subset `s`; `p=(1,0,0), n=2`; `n=1` | Estimator `≥ 0` on every `s`; mean `= Var[HT]` when `p > 0`, `n ≥ 2`. Controls: `0` vs `16`; `0` vs `1`. Part 1 also holds for `n = 0`, `n > N` | true; C02 | note unused bounds |
| 5.4 `exists_midzunoDesign_inclusionProb_eq_iff` | `N=5, n=3` both Checks; `n = N`; `N = 1` | `P = 2π − 1`: `(−4/5,−1/5,4/5,3/5,3/5)` infeasible; `(0,0,2/5,0,3/5)` feasible, `∑P = 1`. `n=N`: condition forces `π ≡ 1`; `N=1`: `A = 0/0 = 0`, `π₀ = 1 = p₀` | true | none |
| Copied definitions | bodies of `popMean`, `sampleMean`, `ratioEstimator` against RatioAndRegressionEstimators at its open head | identical bodies and section variables (Conventions; 3.1) | agree | none |

- Source locators checked against the text: 0 of 15 (the text could not be read; see Not verifiable).
- Library declarations opened at the pin: 20 (17 Mathlib, among them `integral_fintype` in `Bochner/SumMeasure.lean`, `Measure.map_dirac`, `Pi.instMeasurableSingletonClass`, `integral_condVar_add_variance_condExp` in `Probability/CondVar.lean`, `StdSimplex` in `Geometry/Convex/ConvexSpace/Defs.lean`; 3 Tau Ceti in `Probability/Distributions/Categorical.lean`). All exist with the stated content; one file name is wrong (C01).
- Cross-roadmap citations resolved: 4 (RatioAndRegressionEstimators Conventions and 3.1 at its open head; MathematicalStatisticsFoundations 9.5 and 4.2 on main). RatioAndRegressionEstimators' scope lists the Midzuno–Sen design as not treated, so 5.2 has one owner.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 13 `sorry` warnings, nothing else. `#check` types (the worker's elaborated signatures, compared with the README): all 13 theorems keep `[MeasurableSingletonClass _]`, `[IsProbabilityMeasure D]` and every hypothesis; the definitions drop only instances their bodies do not use.
- One-tactic probe (`simp`, `rfl`, `infer_instance` on a scratch copy): none of the 13 theorems closes. Pinned Tau Ceti and Mathlib have no inclusion probability, Horvitz–Thompson, Hansen–Hurwitz, successive-sampling or Midzuno declaration; Tau Ceti's `sampleWithoutReplacement` is the uniform case only. Mathlib's law of total variance is the abstract form of 4.1 and is cited there, not restated.
- Downstream use: 5.2 (the statement RatioAndRegressionEstimators' scope leaves to an unequal-probability roadmap), 6 clauses: finite `U` → Mathlib `Fintype`; `p` in the simplex with `pᵢ = xᵢ/∑x`, `x > 0` → Mathlib `StdSimplex`, hypotheses in 5.2; design → `midzunoDesign` (Conventions, 5.1); `1 ≤ n ≤ N` → 5.2; `ratioEstimator`, `popMean` → RatioAndRegressionEstimators 3.1 and Conventions; expectation → Mathlib Bochner integral. In `Suggested.lean` as `integral_ratioEstimator_midzunoDesign`.
- Downstream use: 4.1 (ordered to unordered), 4 clauses: law `μ` on `Fin n → U` → Mathlib; `t` arbitrary; `t_u` → `unorderedEstimator` (Conventions); mean and variance identities → 4.1. Downstream use: 2.1, 5 clauses: `ppsWithReplacement` → Tau Ceti `categoricalMeasure` and Mathlib `Measure.pi`; `hansenHurwitz` → Conventions; `yᵢ = 0` where `pᵢ = 0`; `n ≥ 1` (`n ≥ 2` for part 5); moments → 2.1. Both in `Suggested.lean`.

Overlap check: read RatioAndRegressionEstimators, ClusterAndSystematicSampling, MathematicalStatisticsFoundations; simple random sampling and its inclusion probabilities: MathematicalStatisticsFoundations 9.5 (cited, used only in a Check); `popMean`, `sampleMean`, `ratioEstimator`: RatioAndRegressionEstimators (cited); designs with unequal probabilities, the Horvitz–Thompson and Sen–Yates–Grundy estimators: this roadmap alone (ClusterAndSystematicSampling lists probability-proportional-to-size selection of clusters as not treated). Ownership against the other open pull requests was checked by searching their heads for the objects; no other owner.

Source independence: 0 passages compared with 1 source, because the text of SH7 could not be read from a legal place; largest share SH7, 15 of 15 page locators; contents not compared with SH7 (its table of contents was not read).

Research link: classical design-based survey sampling: the estimators of Horvitz–Thompson, Hansen–Hurwitz, Des Raj and Murthy, the Midzuno–Sen design and the Sen–Yates–Grundy variance estimator, as the README names them (it gives no years and no later research that uses them). Rests on the README alone; scope flagged to the human reviewers.

## Not verifiable

- All sampled locators (1.1, 1.2, 1.3, 2.1, 3.1, 3.2, 3.3, 4.1, 4.2, 5.1, 5.2, 5.3, 5.4) into SH7, pp. 6–31: the sources service refused the only URL given (the host is in no licence class, and the URL was not accepted as an author's page); no other copy was looked for. The mathematics of each statement was verified independently by computation.
- The README's sentences about what SH7 does or does not state (for example that p. 31 omits the feasibility condition of 5.4, or that p. 24 states parts 2 and 3 of 4.2 without proof): same reason.
- The outside formalisations credited in Scope (lean-CKSD, atlas-lean, formal-papers, Stat-Lean, llm-audit-lean) were not opened; their declaration names and the claim that they assume every `πᵢ > 0` are the README's.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source is a set of lecture notes (SH7, a course chapter on an institutional page); no refereed source is cited. The subject is classical textbook survey-sampling theory; the README names no later theory or current research that uses the headline results.
- **Licence.** SH7's host is in no licence class known to the sources service, and the URL was not accepted as an author's own page; whether the notes may be read and cited from there is undecided.
- **Licence.** The README (Scope, lines 516–520) says `inclusionProb`, `pairInclusionProb` and `horvitzThompson` of `Suggested.lean` have the same bodies as `CKSD.inclusionProb`, `CKSD.jointInclusionProb`, `CKSD.horvitzThompson` in bjbraams/lean-CKSD, `CKSD/LinearModels/SurveySampling.lean` (stated Apache-2.0).
- **Not tested.** SH7 carries every locator and its text and table of contents were not read: wording and arrangement were not compared. By the page ranges the pull request gives, Layers 2, 3, 4 follow the notes' order (pp. 6–8, 9–17, 18–24); Layer 1 (pp. 24–29) is moved first.
