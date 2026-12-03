# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at fddcee8)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence. This was an incremental re-review of the 46 lines changed since `d77f4dc`, all in the README: the new citation of Shiryaev for Kakutani's dichotomy in 1.2, the links and supplier contract for RegularizationOfLinearIllPosedProblems §4.1, and a heading. The sentence added with the Shiryaev citation says that products with `νₙ ≪ μₙ` are "equivalent or mutually singular", which is false and is refuted by the Check of the same section (R01, P2); the other changed passages were checked and hold. There are no small corrections and no format notes. For the human reviewers: Shiryaev's book could not be read, in addition to the three texts reported before.

## R01 (P2) — With factors that are only absolutely continuous, the products are not "equivalent or mutually singular": the dichotomy is `ν ≪ μ` or `ν ⟂ μ`

The sentence added to the Kakutani item of 1.2 (README lines 219–222) reads "with `νₙ ≪ μₙ`, the products are equivalent or mutually singular, and `ν ≪ μ` exactly when `∑ (1 - ∫ √(dνₙ/dμₙ) dμₙ) < ∞`". A reader takes from it that one-sided hypotheses on the factors give two-sided equivalence of the products, which is exactly what the item itself was rewritten to avoid claiming.

The Check of the same section (lines 290–294) is a counterexample: `μ₀ = ½ (δ₀ + δ₁)`, `ν₀ = δ₀`, `μₙ = νₙ` for `n ≥ 1`. Here `ν₀ ≪ μ₀`, the affinity is `a₀ = ½ · √2 = 0.707107` and the series is the single term `2 - √2 = 0.585786`, so `ν ≪ μ`; but `μ{x₀ = 1} = ½` and `ν{x₀ = 1} = 0`, so `μ ≪ ν` fails and the products are neither equivalent nor mutually singular, as the Check says in those words. The second clause of the same sentence (`ν ≪ μ` exactly when the series converges) already gives the correct alternative: when the series diverges the products are singular, and when it converges `ν ≪ μ` only. I could not read Shiryaev's text (it is paywalled), so I cannot say which form his Theorem 3 prints; whatever it prints, the sentence as written asserts a false statement.

The smallest change: replace "the products are equivalent or mutually singular" by "either `ν ≪ μ` or `ν ⟂ μ`". The item's statement, its route, the Lean statement `infinitePi_kakutani` and the Checks need no change.

## Questions for the author

- 4.2 says that Sullivan's Proposition 5.12 carries the constant `2` with his unhalved distance, so that it is weaker than the bound here by `√2`. I could not read the book. Is the constant there `2` and not `√2`? If it is `√2`, his statement equals this one and the sentence should say so. (Carried from the earlier reviews; the passage is unchanged.)
- 1.2 cites [Sh, Chapter 7, §6, Theorem 3, p. 169, and Corollary 1 of Theorem 4, p. 172] "for real coordinates". I could not read the third edition of *Probability-2*. Do the theorem numbers and pages there carry the one-sided hypothesis `νₙ ≪ μₙ` and the alternative `ν ≪ μ` or `ν ⟂ μ`, as R01 assumes?

## Previous findings

The previous review, of `d77f4dc`, had no findings (no R-numbered point) and no small corrections. Its one format note is accounted for here:

- N01 (the Kakutani item of 1.2 cites no source) — repaired: lines 219–224 now cite "[Sh, Chapter 7, §6, Theorem 3, p. 169, and Corollary 1 of Theorem 4, p. 172]" and the References list [Sh]; the sentence added with it is wrong (R01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2, new sentence: "with `νₙ ≪ μₙ`, the products are equivalent or mutually singular" | `μ₀ = ½(δ₀+δ₁)`, `ν₀ = δ₀`, equal factors after | `a₀ = 0.707107`, series `= 2 − √2 = 0.585786`; `ν ≪ μ`; `μ{x₀=1} = ½`, `ν{x₀=1} = 0` | false: neither equivalent nor singular | R01 |
| 1.2, new sentence: `ν ≪ μ` exactly when `∑(1 − ∫√(dνₙ/dμₙ)dμₙ) < ∞` | same instance; `N(0,1)` vs `N((n+1)^{-1/2},1)` | convergent: `ν ≪ μ` by the item; divergent: `μ ⟂ ν`, `ν ≠ 0`, so `ν ≪ μ` fails; Gaussian series `∑(1−e^{−1/(8(n+1))}) = ∞` | true under `νₙ ≪ μₙ` | none |
| 1.2, "the summand being `sqHellinger(μₙ, νₙ)/2`" | `a₀ = 1/√2` | `1 − a₀ = 0.292893`; `sqHellinger/2 = (2−√2)/2 = 0.292893` | agrees with `aₙ = 1 − sqHellinger/2` of the route | none |
| 1.2 `infinitePi_kakutani` (Lean, unchanged) | elaborated type | `((∀ n, ν n ≪ μ n) → Summable … → infinitePi ν ≪ infinitePi μ) ∧ (¬Summable … → infinitePi μ ⟂ₘ infinitePi ν)` | concludes `ν ≪ μ` only; not affected by R01 | none |
| Supplier contract: for `α > 0`, `R_α y` is the unique minimizer of `‖K x − y‖² + α‖x‖²` | `K = ½`, `α = ¼`, `y = 1` on ℝ | minimizer of `(x/2 − 1)² + x²/4`: `x = 1`; `R_α y = (¼+¼)⁻¹·½ = 1` | agrees with RegularizationOfLinearIllPosedProblems §4.1 (variational characterization, lines 366–368 on main) | none |
| 5.3 (relinked, unchanged): functional `½‖y − A C^{1/2} h‖² + ½‖h‖²` is the Tikhonov functional at `α = 1` | `A C^{1/2} = k`, scalar | `½((kh − y)² + h²)`, minimizer `h = ky/(k²+1) = (1 + k²)⁻¹ k y` | `= tikhonov k 1 y` | none |
| 5.3 (relinked, unchanged): isotropic gain is `tikhonov A (γ/c)` | `A = a` scalar, `c = 2`, `γ = 3`, `a = 1` | gain `ca/(ca²+γ) = 2/5`; `a/(a² + γ/c) = 1/2.5 = 2/5` | equal | none |

The rows for the untouched statements stand as in the previous review, of `d77f4dc`.

- Source locators checked against the text: 0 of 1 new ([Sh] is paywalled and not in the cache; see Not verifiable). No other locator changed.
- Cross-roadmap citations resolved: RegularizationOfLinearIllPosedProblems §4.1 on main defines `tikhonov` and the variational characterization (`tikhonov_spec`) with the functional `‖K x − y‖² + α‖x‖²`, as the six relinked citations and the rewritten supplier contract say; the link target `../RegularizationOfLinearIllPosedProblems/README.md` exists on main (the roadmap is not in this branch's tree, which predates it; the link resolves at the merge).
- The renamed heading "Beyond this roadmap" is linked from nowhere in the README, so no anchor broke.
- Dependency check with the candidate order: `depcheck: 34 roadmaps, 258 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against the published order the only report is that the roadmap is not yet listed, which is not a defect. No change outside the roadmap folder.
- Automatic checks: rerun on this head; all text and form checks pass.
- Elaboration: `Suggested.lean` (unchanged since `d77f4dc`) elaborates at the pins with 25 `sorry` warnings, no other warning and no error.
- Pull-request text: read against this head; the description's suppliers (RegularizationOfLinearIllPosedProblems §4.1 on main), counts and the one-sided Kakutani statement agree with it; the change adds no supplier and removes nothing the description names.

Overlap check: read RegularizationOfLinearIllPosedProblems §4.1 on main for this change, and PointProcessLikelihood, MonteCarloMultilevelAndSDESchemes, KalmanLQGAndSeparation, GaussianChannelsAndWaterFilling, MathematicalStatisticsNonparametric, KalmanFiltering, MathematicalStatisticsSemiparametric in the earlier reviews (the third list is empty); the Tikhonov operator and its variational characterization: RegularizationOfLinearIllPosedProblems; Kakutani's dichotomy for infinite products: this roadmap, consumed by PointProcessLikelihood; the Kalman gain, update and conditional law: KalmanFiltering; Hellinger distance, covariance, eigen-expansions, Karhunen–Loève moments: MathematicalStatisticsNonparametric. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages (the Shiryaev sentence of 1.2, the supplier contract for §4.1) compared with 0 sources read (Sh could not be read; the contract was compared with the supplier roadmap, whose formula it restates), none shared; largest share St, 31 of 63 locators; the diff adds, removes and reorders no layer, so the contents were not compared again (earlier review: independent). Su (22 locators), LPS (7) and Sh (1) could not be read.

Research link: Layers 3–5 are the well-posedness and MAP theory of Stuart (2010), Theorems 4.1, 4.2 and 5.4; Layer 1 is the Feldman–Hájek theory (proved in Da Prato and Zabczyk, 1992) that function-space sampling and data assimilation (Law, Stuart and Zygalakis, 2015) rest on. Rests on St, read, and on the README's "Downstream consumers".

## Not verifiable

- [Sh] Shiryaev, *Probability-2*, 3rd edition (Springer, 2019): paywalled, not in the sources cache; the locators "Chapter 7, §6, Theorem 3, p. 169" and "Corollary 1 of Theorem 4, p. 172", and the README's description of what they state, were not checked.
- [Su] Sullivan, *Introduction to Uncertainty Quantification*: paywalled, cited by locator only; none of its locators was checked, nor the README's remarks on its statements.
- [LPS] Lord, Powell and Shardlow: no legal copy; none of its locators was checked.
- [DPZ] Da Prato and Zabczyk: not read; cited only as the place of the proof of the Feldman–Hájek criterion.
- [LSZ] printed pages 17 and 65 of the Springer edition: only the arXiv version was read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Su (22 of 63 locators), LPS (7), Sh (1) and DPZ could not be read: their wording and contents were not compared with Layers 1, 2 and 4. St, with the largest share (31), was read at every locator.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-NASC (stated there as Apache-2.0, commit 92a6dba) as stating targets of all five layers; `Suggested.lean` was not compared with it.
- **Licence.** "Prior formalization" also names Statlib (Apache-2.0 per its README, commit 8c95743) as a related library and says no code is copied; the restated `infinitePi_kakutani` was not compared with Statlib.
