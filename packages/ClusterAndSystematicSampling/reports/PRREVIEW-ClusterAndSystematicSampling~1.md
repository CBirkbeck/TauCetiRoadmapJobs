# Review of ClusterAndSystematicSampling (pull request #4373 at e0e26bc)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1 to 4, every Check and every worked example was recomputed by exact rational enumeration with Lean's conventions for division by zero, and all agree; `Suggested.lean` elaborates with `sorry` as its only warning and matches the README hypothesis for hypothesis. There is one small correction and there are three format notes, none blocking. The four cited texts (chapters of one set of lecture notes) could not be read through a legal channel, so no locator, wording or arrangement was checked against them: that, and the scope question it raises, is left to the human reviewers.

## C01 — The Mathlib lemma named in the route of 1.2 gives the inequality only, not the equality case that part 3 rests on

In the route of 1.2 (README line 139) the identity `M ∑ dᵢ² − (∑ dᵢ)² = ½ ∑ (dᵢ − dⱼ)²` is glossed as "the Cauchy–Schwarz inequality `Finset.sum_mul_sq_le_sq_mul_sq` with its equality case". An implementer reading this expects the characterisation of `ρ = 1` to come from the library. At the pin, `Finset.sum_mul_sq_le_sq_mul_sq` (`Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`) states `(∑ f g)² ≤ (∑ f²)(∑ g²)` and nothing about equality; the supplier contract for it (line 528) also lists the inequality alone.

The displayed identity already gives both the bound and the equality case, so the smallest change is to say so: the inequality is also `Finset.sum_mul_sq_le_sq_mul_sq`, while the equality case of part 3 comes from the identity itself, proved here.

## N01 — The route of 4.2 uses 1.1 and its `*Needs:*` line does not list it

The step `P_z = (n − 1)ρ_wst ∑ z²` is argued "as in 1.1" (line 350); it is 1.1 part 1 applied to `z` and the columns. The line would read `*Needs:* 1.1, 3.1; (A).`

## N02 — The Dependencies line of Layer 3 names Layer 2 for definitions that are in Conventions

3.1 uses the cluster size, the cluster variance and the group mean, all defined in Conventions; nothing of 2.1 or 2.2 enters its statement or route. Naming Conventions there would keep an implementer of Layer 3 from waiting on Layer 2.

## N03 — [SH2] is listed in References and cited nowhere

Chapter 2 of the notes appears only in the reference list; the unbiasedness of the sample mean and the variance formula are taken from RatioAndRegressionEstimators. Cite it at (U), or drop the entry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Decomposition (D) | 1305 equal-size cluster maps, `N, M ≤ 4`, empty type and empty clusters | `TSS = betweenSS + withinSS` exactly; README example `197/3 = 41/3 + 52` | holds | none |
| 1.1 parts 1–3 | same maps incl. `M = 0`, `M = 1`, `N = 0`, `N = 1`, constant `y` | example: `3 · 41/3 = 41 = (1 − 74/197) · 197/3`; `S_b² = 41/27`, `S² = 197/33`, `ρ = −37/197`; part 3: `9 · 3 · 41/27 = 41 = 11 · (123/197) · 197/33` | holds, no hypothesis on `M` needed | none |
| 1.2 range and both iffs | `M ≥ 2`, random, constant, cluster-constant and equal-mean populations | `y = (0,1,1,0)`, clusters `{1,3},{2,4}`: `ρ = −1 = −1/(M−1)`; cluster-constant: `ρ = 1`; constant: `ρ = 0`, both iffs false on both sides | holds | none |
| 1.2 Check, unequal sizes | clusters `{1,2},{3},{4},{5},{6}`, `y = (2,2,−1,−1,−1,−1)` | pair mean `8/2 = 4`, `TSS/N_U = 2`, `ρ = 2 > 1` | Check true, separates equal from unequal sizes | none |
| 2.1 parts 1–4 | all `1 ≤ n ≤ N`, all samples of clusters; `n = 0`, `N = 1`, `M = 0` | example `n = 2`: variance over 6 pairs `41/108 = (1/2)/2 · 41/27`; `n = 0`: mean `0` against `Ȳ = 5/2` | holds; `1 ≤ n` needed | none |
| 2.2 parts 1–3 | `1 ≤ n < N`, `NM ≤ 10`, nonconstant `y`, incl. `M = 1` | example: `(41/108)/(197/396) = 451/591 = (11/9)(123/197)`; `M = 1`: `deff = 1`, `ρ = 0`, both sides of 3 false | holds | none |
| 3.1 parts 1–3 | 275 random stratum maps, up to 6 units, 3 strata, all allocations `1 ≤ m_a ≤ M_a`; empty type | Check: support `12` sets, `S_a² = 9, 0, 16`, variance `209/384 = 27/128 + 1/3`; `m = (1,0)`: mean `1/2` against `Ȳ = 2` | holds; `1 ≤ m a` needed | none |
| 4.1 parts 1–5 | `n, k ≤ 4` incl. `n = 0`, `k = 0`, `n = 1`, `k = 1`; constant, row-constant, column-constant, checkerboard | `n = k = 2`, `y = (0,1,1,0)`: `Var_sy = 0`, `ρ_w = −1 < −1/3`, `Var_SRS = 1/12` | holds; parts 1–3 need no hypothesis | none |
| 4.2 parts 1–3 | `n, k ≥ 1`, `nk ≤ 12`, same populations | same example: `S²_wst = 1/2`, `ρ_wst = −1`, `Var_st = 1/8 > 0 = Var_sy`; formula 1 gives `(2/8)(1/2)(1 − 1) = 0` | holds with denominator `(N − n)(n − 1) S²_wst` | none |
| 4.3 parts 1–3 | `n, k ≤ 4`, three `(a, b)` | `(3,4)`, `b = 3`: `117/4`, `45/4`, `15/4`; `(5,2)` by formula: `33/4`, `9/4`, `9/20`; ratio `(nk+1)/(k+1)` | holds | none |
| 4.4 | argument rechecked; `k = 1` and `n = 0` | mixed second difference of the estimator's mean is `0`; of `(t²+u²)/k − ((t+u)/k)²` it is `−2/k²`; `k = 1`: variance `0`, `v = 0` unbiased | holds; both hypotheses needed | none |
| 4.5 parts 1–2 | all permutations for `nk ≤ 6`, `k ≥ 1`, `n = 0` included, random `f` | `N = 4`, `n = k = 2`, `y = (0,1,1,0)`: average over 24 orders `1/12 = (1/2)/2 · 1/3` | holds | none |
| Layer 1 and 2 Examples | binary population formula; estimator of `S²`; unequal clusters `(5 | 1,1,1)` | estimator averages to `197/33` over 6 samples; `m̄ = 3`, `Ȳ = 2`, `S_MY = −4`, `−(1/4)(−4) = 1` | true | none |
| Definition of `ρ` | ordered against unordered pairs; divisor `N_U` against `N_U − 1` | example value `−37/197` fixes the divisor `N_U`; a divisor `N_U − 1` would give `−37·11/(197·12)` and break 1.1 part 1 | determined by 1.1 and its Check | none |
| Route of 1.2 (C01) | `Finset.sum_mul_sq_le_sq_mul_sq` opened at the pin | states `(∑ f g)² ≤ (∑ f²)(∑ g²)` only | no equality case in the library lemma | reword |

- Source locators checked against the text: 0 of 25 (12 to [SH9], 10 to [SH11], 2 to [SH4], 1 to [SH2]); no text could be read (see Not verifiable).
- Library declarations opened at the pin: 14 (`ProbabilityTheory.uniformOn`, `isProbabilityMeasure_uniformOn`, `Finset.mem_powersetCard`, `Finset.card_powersetCard`, `variance_eq_sub`, `covariance_self`, `covariance_eq_sub`, `Finset.sum_fiberwise`, `Finset.sum_mul_sq_le_sq_mul_sq`, `Fintype.card_piFinset`, `Fintype.card_perm`, `Finset.card_map`, `finProdFinEquiv`, Tau Ceti `Finset.integral_uniformOn_finset` and `Finset.integrable_uniformOn_finset` in `TauCeti/Probability/Distributions/Uniform/Finite.lean`); all exist with the stated content, `finProdFinEquiv (j, i) = i + n j`.
- Cross-roadmap citations resolved: 5. RatioAndRegressionEstimators (open, new roadmap) Conventions, 1.1 `covariance_sampleMean_uniformOn` (`n ≤ N`), 1.2 `integral_sampleCov_uniformOn` (`2 ≤ n ≤ N`); GaussianLinearModels 4.1 on main (three definitions, identical bodies, and the decomposition in prose); MathematicalStatisticsFoundations 9.5 on main (design and moments of the sample mean, for `Fin N`). The four copied definitions and the three copied layout definitions agree with their owners' bodies.
- Duplication by object: the pinned Mathlib and Tau Ceti contain no intracluster or intraclass correlation, cluster sample, stratified design, systematic design or design effect; no other roadmap's Lean file, open or on main, declares any of the eleven definitions introduced here.
- Elaboration: `Suggested.lean` elaborates under the defaults, ten `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorry'd data. Elaborated signatures compared with the README: the only binders not carried are unused instance arguments of definitions (`[MeasurableSpace (Finset U)]` on `popMean` and the like), which change no statement.
- One-tactic probe: none of the ten theorems closes with `rfl`, `simp`, `infer_instance`, `norm_num` or `tauto`; nothing is padding. All headline theorems of the README are stated; none is declared not statable.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Downstream use: the README names no consumer; the statements taken are three of the headlines of its Summary.
  - Downstream use: exact design effect (2.2), 6 clauses: cluster map and equal sizes → Conventions `clusterSize`; design on clusters → MathematicalStatisticsFoundations 9.5 / Mathlib `uniformOn`; cluster-sample mean → `clusterSample`, `sampleMean` (RatioAndRegressionEstimators); comparison design of `nM` units → same; `ρ` → `intraclusterCorr`; `y` not constant, `1 ≤ n < N` → hypotheses in the Lean signature.
  - Downstream use: systematic variance and comparison with simple random sampling (4.1), 5 clauses: population `Fin (n * k)` and columns → `sysColumn` via `finProdFinEquiv`; design → `systematicDesign`; `S²`, `S²_wsy` → `popCov`, `popMean (clusterVar sysColumn y)`; `ρ_w` → `intraclusterCorr sysColumn y`; comparison → `uniformOn {s | s.card = n}`.
  - Downstream use: no unbiased variance estimator (4.4), 4 clauses: estimator → function of sample and population; locality → agreement of `y` on `s`; unbiasedness for every `y` → integral against `systematicDesign`; `n ≥ 1`, `k ≥ 2` → hypotheses, both shown necessary.

Overlap check: read RatioAndRegressionEstimators, PPSSamplingHansenHurwitzMidzuno, RandomEffectsAndVarianceComponents, GaussianLinearModels, ImportanceSamplingAndVarianceReduction, FiniteSamplingDiscrepancy. Population and sample means and covariances: owner RatioAndRegressionEstimators, cited. Group means and within/between sums of squares: owner GaussianLinearModels 4.1, cited. The simple random sampling design: owner MathematicalStatisticsFoundations 9.5, cited. The intraclass correlation of RandomEffectsAndVarianceComponents is the model parameter `σα²/(σα² + σ²)`, another object; the stratified estimate of ImportanceSamplingAndVarianceReduction Layer 5 uses independent draws from conditional laws, another object; PPSSamplingHansenHurwitzMidzuno leaves cluster, stratified and systematic designs untouched. Nothing else shared. Ownership against the open pull requests was checked by searching the READMEs and Lean files at their heads.

Source independence: 0 passages compared with 0 sources; largest share SH9, 12 of 25 locators; contents not compared: none of [SH2], [SH4], [SH9], [SH11], nor a table of contents of any, could be read.

Research link: none found. The README gives textbook lecture notes as its only sources and names no research result that uses its targets; no source text was read.

## Not verifiable

- Every locator of the seeded sample (1.1, 1.2, 2.1, 2.2, 3.1, 4.1, 4.2, 4.3, 4.4, 4.5) into [SH4], [SH9] and [SH11]: the sources service refused the four lecture-note addresses (it could not match the hosting account to the author's name), no local copy is held, and no other copy was sought. The statements themselves were verified by computation and their routes are written out in the README.
- The remark in 4.2 that the notes print the denominator of `ρ_wst` as `(N − 1)(n − 1) S²_wst`: the printed formula was not seen. The README's own form, with `(N − n)(n − 1) S²_wst`, is the one the enumeration confirms.
- The statements about outside formalisations in Scope (StatLean, atlas-lean, paulklemstine/Lean): those repositories were not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** All 25 source locators point to four chapters of one author's unpublished lecture notes (README, References); no refereed source is cited. The subject is classical survey sampling; the README names no later theory using the targets.
- **Licence.** The notes are served from an institutional personal page under an account name that differs from the author's name by one letter; the sources service did not classify it as the author's page. Whether it is a legal place to read from is for you.
- **Not tested.** [SH9] has the largest share of the locators (12 of 25); its text and contents, and those of [SH11] (10), were not read, so wording and arrangement were not compared. Layer 4 in particular was not set beside the sections of [SH11].
- **Licence.** The README credits StatLean (Apache-2.0) for parts 1–2 of 3.1 on a different design and says nothing is used; the repository was not opened, so the Lean of 3.1 was not compared with it.
