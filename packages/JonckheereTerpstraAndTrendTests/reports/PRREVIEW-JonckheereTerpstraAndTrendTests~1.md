# Review of JonckheereTerpstraAndTrendTests (pull request #4387 at 443e3e0)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: 4.3 says its variance bound `N³/4` is coarser than Terpstra's (5.4), and for groups of size one with `N ≥ 12` it is the smaller of the two. Every stated result, Check value and source locator that was recomputed or read agrees with the text. There is one small correction (the description counts 13 definitions, the file has 14) and one format note; two facts are left for the human reviewers.

## R01 (P2) — The variance bound of 4.3 is not coarser than Terpstra's (5.4): for groups of size one it is smaller

In the source paragraph of 4.3 (line 407) the README says "the variance bound here is coarser than his (5.4)". A reader takes from this that Terpstra's inequality implies `Var J ≤ N³/4`, and it does not.

Terpstra's (5.4), p. 331, bounds the variance by `¼ Σ_{i<j} nᵢ nⱼ (nᵢ + nⱼ − 1) + 2 Σ_{i<j<k} nᵢ nⱼ n_k` (the first coefficient is illegible in the scan read here and was reconstructed from his covariance bounds on the same page; the triple term alone suffices for what follows). With every `nᵢ = 1` the triple term is `2·C(N, 3) = N(N − 1)(N − 2)/3`: at `N = 12` it is `440`, against `N³/4 = 432`, and the ratio tends to `4/3`. So in the Mann–Kendall layout the bound here is the sharper one. For two groups of size `n` the order is the other way: (5.4) gives `n²(2n − 1)/4`, about `n³/2`, against `N³/4 = 2n³`. His (5.5), `σ² < 12 σ₀²`, shows the same pattern (`≈ N³/3` for singletons).

The smallest change: replace "is coarser than his (5.4) and has a shorter proof" by a statement that the two bounds are not comparable (smaller than (5.4) for groups of size one and `N ≥ 12`, larger for two equal groups), that it holds without continuity, and has a shorter proof.

## C01 — The description counts 13 definitions; the file has 14

The description says "All 9 theorems are `sorry`; the 13 definitions have real bodies (four copied verbatim …)". `Suggested.lean` at this head declares 14 definitions: the four copied ones (`uStatistic`, `kendallTau`, `mannWhitney`, `hajekProjection`) and ten of its own (`pairScore`, `jonckheere`, `groupSize`, `kendallS`, `jonckheereNullMean`, `terpstraComponent`, `jonckheereNullVariance`, `tieSize`, `jonckheereTiedVariance`, `trendWeight`). The text that would be right: "the 14 definitions have real bodies".

## N01 — The last Check of 3.1 names a three-term form without saying what `A`, `B`, `C` are

In the Checks of 3.1 (line 248) the form `A/72 + B/(36N(N − 1)(N − 2)) + C/(8N(N − 1))` is quoted with `A`, `B`, `C` undefined, so the Check cannot be recomputed. Writing the three numerators out (or dropping the bullet) would do.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Terpstra's identity | 500 random tied layouts, `N ≤ 7` incl. `N = 0, 1`; `g = (0,0,1)`, `x = (2,1,1)` | `2J − S = (N² − Σnᵢ²)/2` and `N(N−1)/2·τ̂ = S` on all; example `J = 1/2`, `S = −1`, `2J − S = 2` | holds | none |
| 2.1 Terpstra's decomposition | sizes `(2,2)`, `(1,2,2)`; empty earlier set; `k = 0` | component variances `0`, `5/3`; `2/3 + 3 = 11/3`; empty product gives `mannWhitney = 0 =` component | consistent; Lean third clause matches `mannWhitney z.1 z.2` orientation | none |
| 2.2 null mean and variance | all orderings: `(2,2)`, `(1,2,2)`, `(2,2,2)`, `(1,1,1,1,1)`, `(1,3)`, `(0,2,1)`, `(3)` | `(2, 5/3)`, `(4, 11/3)`, `(6, 19/3)`, `(5, 25/6)`, `(3/2, 5/4)`, `(1, 2/3)`, `(0, 0)`; formula equal each time | holds | none |
| 3.1 moments given the values | the six listed layouts, all-equal `(2,2,1)`, `N = 2` tied, `N = 0, 1`, 60 random `N ≤ 7` | `3/2`, `49/15`, `86/15`, `(11/2, 201/40)`, `306/35`, `269/35`, `0`, `0`, `0`, `0`; enumeration = formula with `0/0 = 0` | holds | none |
| 3.2 exchangeable law | i.i.d. `(1/2,1/3,1/6)`, sizes `(2,2)`; mixture `1/3`, `2/3` with `(1/5,4/5)` | `E J = 2`, `Var J = 7/6 = E[tied variance]`; mixture `367/450` on both sides | holds | none |
| 3.3 Mann–Kendall | `(1,1,2,2,2)`, `(1,2,3,4,5)`, `(1,1,1,2)`, `(3,3)`, `(1,2)`, `(1,2,2,3)`, `N = 0, 1` | mean `0`; variances `12`, `50/3`, `5`, `0`, `1`, `23/3`, `0`, `0`; formula equal each time | holds | none |
| 4.1 projection and remainder | 3000 size vectors; `(2,3)`; `(1,1)` by hand | `v − Σw²/12 = (N² − Σnᵢ²)/24` always; `5/2`, `3`, `1/2`; `(1,1)`: `1/4 − 2/6 + 1/6 = 1/12` | holds | none |
| 4.2 normal limit | `(1, N−1)`; `k = 2`; all `nᵢ = 1`; `N = 0` | ratio `3 − 3/N`, `v = (N²−1)/12`; ratio `3n₀n₁/N`; `(N³−N)/N²`; `72v = 2(N³−Σn³) + 3(N²−Σn²)` | hypothesis forces `v/N² → ∞`; negative control excluded | none |
| 4.3 consistency | 40 random layouts `N ≤ 5`, non-identical laws on `{0,1,2}`; singletons `N = 12`; two groups of `n` | mean formula exact; `Var J ≤ N³/4` always; `v ≤ 5N³/72`; (5.4): `≥ 440 > 432`; `≈ n³/2 < 2n³` | theorem holds; the comparison with (5.4) does not | R01 |

- Downstream use (taken from the Summary's headlines; the README names no consumers): normal limit 4.2, 5 clauses: atomless `P` → Mathlib `NullSingletonClass`; layouts → Conventions; hypothesis ratio → `groupSize`; standardization → `jonckheereNullMean`, `jonckheereNullVariance` (2.2); convergence in law → Mathlib `TendstoInDistribution`, `gaussianReal`. Stated in Lean.
- Downstream use: tied variance under exchangeability 3.2, 4 clauses: exchangeable `μ` → Tau Ceti `ExchangeableFamily` (with `m = N` it gives invariance under every permutation); `J` → 1.1; tied variance → 3.1 `jonckheereTiedVariance`; `Var`, integral → Mathlib. Stated in Lean.
- Source locators checked against the text: 9 of 9 (Terpstra §1 p. 327; §3 (3.1)–(3.2) p. 328; §4 Lemma 1, Lemma 2, Theorem I p. 329; Theorem II (4.2) pp. 329–330; Theorem III and (4.3) p. 330; §5 (5.4) p. 331 and Theorem IV pp. 331–332; §6 pp. 332–333).
- Library declarations opened at the pin: 12 (Mathlib `IndepFun.variance_sum`, `variance_sum`, `meas_ge_le_variance_div_sq`, `iIndepFun_pi`, `Measure.pi_map_pi`, `tendstoInMeasure_of_tendsto_eLpNorm`, `TendstoInDistribution`, `TendstoInDistribution.continuous_comp`, `measurePreserving_eval_multivariateGaussian`; Tau Ceti `ExchangeableFamily`, `blockLaw`, `cdf_map_eq_volume_restrict`); all exist with the stated content.
- Cross-roadmap citations resolved: 12 (MathematicalStatisticsNonparametric 3.1 `rank`, `measure_rank_eq_perm`; 3.3 `mannWhitney`, `kendallTau`, `mannWhitney_eq_rankSum`, `integral_variance_mannWhitney`, Kendall's null variance; 4.2; MathematicalStatisticsAsymptotic 1.1, 1.2, 6.1 with the four names; FriedmanAndBlockedRankTests 1.1, 1.2 at its open head). The four copied definitions agree with their originals on main.
- Outside credits: the four PaperLib declarations exist at commit `91adefe64` in the two named files.
- Automatic checks: all passed; dependency check `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; nothing changed outside the folder.
- Elaboration: the one-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`) closes none of the 9 theorems; elaborated signatures compared with the README statements, no binder lost, no change.
- Overlap check: read FriedmanAndBlockedRankTests, MathematicalStatisticsNonparametric, MathematicalStatisticsAsymptotic; nothing shared (Friedman owns midranks and Page's statistic, cited or left there; the Mann–Whitney moments and limit stay with MathematicalStatisticsNonparametric and are cited; no other roadmap, Mathlib or Tau Ceti states the Jonckheere–Terpstra or Mann–Kendall statistic).
- Source independence: 6 passages compared with 1 source (1.1, 2.1, 2.2, 3.1, 4.2, 4.3 against Terpstra §§3–6), none shared; largest share terpstra1952, 9 of 9 locators; contents compared with terpstra1952: independent (his §4 is split between Layers 2 and 4, his §6 precedes his §§4–5 material as Layer 3, and Layer 4's projection is not in the paper).
- Research link: The headline targets are the results of Terpstra (1952), §§3–6: decomposition, null moments, normal limit, consistency, tied moments; 3.2, 4.2 and 4.3 are stated under weaker hypotheses than his. Rests on the source read and the README.

## Not verifiable

- Kendall, *Rank Correlation Methods* (the origin of the tied variance of 3.1): not read; the formula was checked against Terpstra §6 and by enumeration.
- The first coefficient of Terpstra's (5.4): illegible in the scan's text; reconstructed from his covariance bounds, and R01 does not depend on it.
- That no formalization of the Jonckheere–Terpstra or Mann–Kendall statistic exists outside the pinned libraries and the roadmaps: only the four named PaperLib declarations were checked.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's only reference is Terpstra (1952); Jonckheere's 1954 paper, Mann (1945) and Kendall's book, whose names the roadmap carries, are neither cited in References nor were they read (the description says so).
- **Licence.** The README credits google-deepmind/formal-papers (Apache-2.0, commit `91adefe64`) as related work; the declarations of `Suggested.lean` share no name or statement with the two files read there.
