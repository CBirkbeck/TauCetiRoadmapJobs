# Review of FriedmanAndBlockedRankTests (pull request #4361 at 15d95d8)

**Verdict:** accepted

**Summary.** Accepted: every stated identity, moment formula, bound and junk-value convention was recomputed by exact enumeration on the literal definitions and by hand, the two limits were checked against their routes and the pinned declarations, and no statement is false or missing a hypothesis. There are one small correction (most targets cite no source, and none cites the primary literature) and three format notes, none blocking. Neither cited source could be read from a legal place, so its locators are unverified; that, the two hosts in the References and the scope are left to the human reviewers.

## C01 — Seven targets cite no source, and the two sources that are cited are not where the headline formulas come from

A reader cannot check from the README that the variance `2(k − 1)(n − 1)/n` of 2.2, Page's moments in 3.1, Page's limit in 3.2, the sign-test reduction 3.3, the midrank identities 1.1 and 1.2 or the tie statements 4.2 and 4.3 are the literature's: each says only "(Proved here.)", and the locators that do appear (2.1, 2.2, 2.3, 2.4, 4.1) are for the form of the statistic, the within-block moments and the bare statement of the limit, in an article on incomplete designs and a set of lecture notes. The proofs written in the README are complete and I recomputed every formula (table below), so no result is unsupported; what is missing is the pointer.

Would you add, for each of these targets, a locator into a text that states it: the original papers of Friedman, of Kendall and Babington Smith and of Page for 2.2, 2.3 and 3.1, or a standard text such as Hollander–Wolfe–Chicken, which MathematicalStatisticsNonparametric 3.3 already cites for the sign test this roadmap consumes. I have not opened these, so I name no page.

## N01 — The only treatment of a `k = 1` design is called `R_1`

In the Checks of 2.2 (line 216, "`R_1 = n`") and of 3.1 (line 332, "`L = R_1 = n`") the single treatment is written `R_1`, while the Conventions index treatments from `0` and 3.3 uses `R_0`, `R_1` for the two treatments. Write `R_0`.

## N02 — The Dependencies line of Layer 4 omits Layer 2

4.1 states an equality with `friedmanStatistic` and its `*Needs:*` line lists the algebra of 2.2, but the layer's Dependencies (line 478) read "Layer 1; Tau Ceti exchangeability; Mathlib". Add Layer 2 (2.2).

## N03 — One sentence of the scope section narrates a search

"No formalization of Friedman's statistic, Kendall's `W` or Page's statistic was found" (lines 523–524) reports what a search returned on a given day; the pull request's description already carries it. A timeless form would say what the named libraries contain, as the preceding sentences do.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: junk values | `n = 0`; `k = 0`; `k = 1`; all blocks constant | `Q = 0·Σ − 0 = 0`; `Q = 0 − 3n = −3n`; `W = Q/0 = 0`; `Q_t = (k−1)·0/0 = 0` | as stated | none |
| 1.1 `sum_midrank` | all `x ∈ {0..k−1}^k`, `k ≤ 5`; `(1,1,2)`; `(5,5,5)`; `k = 0` | sum `= k(k+1)/2` each; `(3/2,3/2,3)` sum 6; `(2,2,2)`; `0 = 0`; midrank `= (s+1+rank)/2` each | true | none |
| 1.2 `sum_sq_midrank_sub` | same enumeration; `(1,1,2)`; `(2,7,7,7,9)`; constant `k = 3` | both sides equal each; `3/2 = 2 − 1/2`; `8 = 10 − 2`; `0 = 2 − 2` | true | none |
| 2.1 `measure_rank_eq_perm_and_moments` | `k = 0`, `n = 0`, `k = 1`, `k = 2`, `k = 3`; block law `δ_(0,0)` | `1 = (0!ⁿ)⁻¹`; `1 = (k!⁰)⁻¹`; mean 1, var 0; var `1/4 = 3/12`, cov `−1/4 = −3/12`; var `2/3`, cov `−1/3`; rank `(2,2)` not a permutation | true; no-ties needed | none |
| 2.2 `integral_variance_friedmanStatistic` | all `(k!)ⁿ` rank matrices, `k ≤ 4`, `n ≤ 3`; `n = 0`; `k = 0` | `E Q = k−1` each; `Var Q`: (2,2) 1, (2,3) 4/3, (3,2) 2, (3,3) 8/3, (4,2) 3, (4,3) 4, `n = 1` 0; `Q = 0 ≠ k−1`; `Q = −3n` | true; `0 < n`, `0 < k` needed | none |
| 2.3 `kendallW_mem_Icc_and_spearman` | all rank matrices `k ∈ {2,3,4}`, `n ≤ 3`; `(1,2,3),(3,2,1)`; `k = 1`; `n = 0` | `0 ≤ W ≤ 1`, `W = 1` iff rows equal, `n²W = n + 2Σρ` each; `4·0 = 2 + 2(−1)`; `W = 0 ≠ 1`; `W = 0`, right side of iff true | true; `0 < n`, `2 ≤ k` needed | none |
| 2.4 `tendstoInDistribution_friedmanStatistic` | covariance `sΠ`, `s = k(k+1)/12`; `k = 1`; `k = 0`; `k = 3` | diagonal `(k²−1)/12`, off-diagonal `−(k+1)/12`; `c‖U‖² = ‖Z_n‖²/s`; `Q ≡ 0`, limit `δ₀ = chiSquaredMeasure 0`; `Q = −3n` diverges; `tr Σ = 2`; `Var Q → 2(k−1)` | true; `0 < k` needed | none |
| 3.1 `integral_variance_pageStatistic` | same enumeration; `k = 0`; `n = 0`; `k = 1` | `(E L, Var L)`: (2,3) 27/2, 3/4; (3,2) 24, 4; (3,3) 36, 6; (4,2) 50, 50/3; (4,3) 75, 25; `0, 0`; `0, 0`; `n, 0` | true for all `n`, `k` | none |
| 3.2 `tendstoInDistribution_pageStatistic` | `k = 1`; `k = 2` | variance 0, statistic `0/0 = 0`, limit `δ₀ ≠ N(0,1)`; `L = 4n + S`, `v = 1/4 > 0`, `(L − 9n/2)/√(n/4)` | true; `2 ≤ k` needed | none |
| 3.3 `friedmanStatistic_two_and_signCount` | all sign patterns `n ≤ 5`; `n = 0`; tied block `n = 1`; `m > n`; `m = 0` | `Q = (2S−n)²/n` each; `0 = 0/0`; `Q = 7`, right side 1; both sides 0; both sides 1; `E T⁴ = 3n² − 2n` gives `Var Q = 2(n−1)/n` | true; no-ties needed | none |
| 4.1 `tieCorrectedFriedman_eq_friedmanStatistic` | all rank matrices `k ≤ 4`, `n ≤ 3`; `n = 0`; `k = 1`; `k = 0` | `Q_t = Q` each; `0 = 0`; `0 = 0`; `Q_t = 0`, `Q = −3n` | true; `0 < k` needed | none |
| 4.2 `sum_perm_midrankSum_tieCorrectedFriedman` | blocks `(1,1,2),(3,1,2),(5,5,5)`; `(0,0,1,2),(1,1,1,0)`; all constant; `n = 0` | mean 6, variance `7/6 = 42/36`, `E Q_t = 2`, uncorrected mean `7/6`; mean 5, variance `15/8 = 90/48`, `E Q_t = 3`; `Q_t = 0`; `0 = 0` | true | none |
| 4.3 `integral_tieCorrectedFriedman` | `n = 0`, `k ≤ 1`; bound | hypothesis unsatisfiable (no nonconstant block), vacuous; `0 ≤ Q_t ≤ n(k−1)` by `(Σ_b w)² ≤ n Σ_b w²` | true | none |
| Scope: Cochran's `Q` equals `Q_t` on binary data | all `{0,1}` layouts `k = 3`, `n = 3`; by hand | centred midrank `= (k/2)(x_bj − r_b/k)`; ratio `(k−1)(kΣC² − N²)/(kN − ΣR²)` each | true | none |
| Layer 2 Example: moments of `W` | `k = 3`, `n = 2` | `E W = 1/2`, `Var W = 2·1/(8·2) = 1/8` | true | none |
| C01 (locators) | targets 1.1, 1.2, 3.1, 3.2, 3.3, 4.2, 4.3 | 0 source locators in each; 6 locators in all (3 per source) | correction | add locators |

Downstream use: Friedman's chi-squared limit (2.4, first headline of the Summary), 8 clauses: block laws `ℕ → Measure (Fin k → ℝ)` → Mathlib; probability measures → Mathlib; exchangeability → Tau Ceti `ExchangeableFamily`; no ties → a.e. `Function.Injective`; product law → Mathlib `Measure.pi`; statistic → `friedmanStatistic` (2.2); convergence → Mathlib `TendstoInDistribution`; limit law and its probability instance → Tau Ceti `chiSquaredMeasure`, `isProbabilityMeasure_chiSquaredMeasure`. Stated in `Suggested.lean`; elaborates.

Downstream use: the midrank identities consumed by JonckheereTerpstraAndTrendTests 3.1 (open), 3 clauses: `midrank` → 1.1 definition; `midrank = (#{<} + 1 + rank)/2` → second conjunct of `sum_midrank`; centred sum of squares → `sum_sq_midrank_sub`. Both in `Suggested.lean`.

Overlap check: read JonckheereTerpstraAndTrendTests (open; cites 1.1 and 1.2 here and names Page's statistic as owned here, restates nothing), MathematicalStatisticsNonparametric (main; owner of `rank`, `spearmanRho`, the sign test and the Kruskal–Wallis statistic, all cited here; has no midrank and no block design), GaussianLinearModels (main; 4.4 owns the parametric two-way layout, named here only); nothing shared.

- Source locators checked against the text: 0 of 6 (neither text readable from a legal place; see below).
- Library declarations opened at the pin: 11 Mathlib (`Measure.pi_pi`, `Measure.pi_map_pi`, `iIndepFun_pi`, `IndepFun.variance_sum`, `variance_sum`, `tendstoInDistribution_inv_sqrt_mul_sum_sub`, `TendstoInDistribution.continuous_comp`, `Measure.infinitePi_map_restrict`, `gaussianReal_map_const_mul`, `CFC.sqrt_eq_iff`, `Submodule.finrank_orthogonal_span_singleton`) and 7 Tau Ceti (`ExchangeableFamily`, `blockLaw`, `chiSquaredMeasure`, `isProbabilityMeasure_chiSquaredMeasure`, `map_norm_sq_starProjection_stdGaussian`, `multivariateGaussian_zero_eq_map_stdGaussian_sqrt`, `covMatrix`); all exist with the statements the contracts give. `ExchangeableFamily` on `Fin k` reduces to invariance under permutations, as the Conventions say.
- Cross-roadmap citations resolved on main: MathematicalStatisticsNonparametric 3.1 (`rank`, `rank_eq_sort_symm_add_one`), 3.3 (`spearmanRho`, `measure_card_gt_ge`, Kruskal–Wallis), 4.2 (Kruskal–Wallis limit); MathematicalStatisticsAsymptotic 1.2 (`tendstoInDistribution_inv_sqrt_smul_sum_sub_euclidean`); GaussianLinearModels 4.4. The copied `rank` and `spearmanRho` are identical to the supplier's.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, nothing else; no `variable` line in the file, so every binder is in its own signature, and the 21 elaborated types agree with the README statements.
- One-tactic probe (`simp` before each `sorry`): none of the 12 theorems closes; no padding.
- Automatic checks: all passed at this head. Change outside the folder: none.
- Headlines of the Summary (2.2, 3.1, 2.4, 3.2, 2.3, 3.3, 4.3) are all stated in `Suggested.lean`; none is declared not statable.

Source independence: 0 passages compared with 0 sources (neither text could be read legally); the 6 locators split 3 to Skillings–Mack and 3 to Borkowski, no largest share; contents not compared. By the README's own description its four layers (midranks; Friedman and `W`; Page and two treatments; ties) are not the sections of an article on incomplete block designs.

Research link: 2.4 is the complete-block case of the limit that Skillings and Mack (1981) state, and 1.1–1.2 are used by the open roadmap JonckheereTerpstraAndTrendTests 3.1; this rests on the README only. No link to current research was found.

## Not verifiable

- Skillings and Mack, Technometrics 23 (1981), §2 p. 172, the Theorem pp. 172–173, §3 p. 173 (cited in 2.1, 2.2, 2.4 and Scope): the linked copy is on a host that is not the publisher's, and the publisher's page is paywalled; not read.
- Borkowski, lecture notes §9.1, pp. 199–200 (cited in 2.2, 2.3, 4.1): the host could not be confirmed as the author's own page; not read.
- The external formalisations named under "Related formal work" (four declaration names in two repositories): not opened.

## Source issues

- none

## For the human reviewers

- Licence: the References link the Technometrics article (Skillings–Mack 1981) at a `stat.cmu.edu` copy, not the publisher's page; whether that host is a legal place could not be settled.
- Licence: the second source is unpublished lecture notes (Borkowski, `math.montana.edu/jobo`); the page could not be confirmed as the author's own.
- Not tested: wording and arrangement were compared with neither source, since neither text was read.
- Scope: the only sources are one refereed article and one set of lecture notes; Friedman's, Kendall–Babington Smith's and Page's papers are not cited; the subject is classical textbook nonparametric statistics; no current research use is named in the README.
- Reuse: `sum_midrank` in `Suggested.lean` shares its name with a theorem the README attributes to google-deepmind/formal-papers-2026; the README says definition and statement differ; that repository was not opened.
