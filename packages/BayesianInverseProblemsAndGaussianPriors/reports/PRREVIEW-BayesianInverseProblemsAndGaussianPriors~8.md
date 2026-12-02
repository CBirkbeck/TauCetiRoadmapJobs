# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at d77f4dc)

**Verdict:** accepted

**Summary.** Accepted. This was an incremental re-review of the 47 lines changed since `26560d5`: Kakutani's dichotomy in 1.2 now asks only `νₙ ≪ μₙ` of the factors and concludes `ν ≪ μ`, in the README and in `Suggested.lean`, with two new Checks and a new downstream consumer. The one-sided statement, its route and both Checks were recomputed and hold, and the README, the Lean statement, the consumer's citation and the pull request's description agree. There are no findings and no small corrections, and one format note (the Kakutani item has no source locator). For the human reviewers, as before: Sullivan's book, Lord–Powell–Shardlow and Da Prato–Zabczyk could not be read, and the Lean was not compared with the author's earlier repository.

## N01 — The Kakutani item of 1.2 cites no source

The item (line 212) and the References name no text for Kakutani's dichotomy, and the form now stated, with factors that are only absolutely continuous, is the less commonly quoted one, so a reader cannot look it up. A locator to a text that states the one-sided product-martingale form would help; the route given is complete without it.

## Questions for the author

- 4.2 says that Sullivan's Proposition 5.12 carries the constant `2` with his unhalved distance, so that it is weaker than the bound here by `√2`. I could not read the book. Is the constant there `2` and not `√2`? If it is `√2`, his statement equals this one and the sentence should say so. (Carried from the earlier reviews; the passage is unchanged.)

## Previous findings

The previous review, of `26560d5`, had no findings, no small corrections and no format notes, so there is nothing to account for. Its one question for the author is carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `infinitePi_kakutani`, first half: `νₙ ≪ μₙ`, summable ⇒ `ν ≪ μ` | `μ₀ = ½(δ₀+δ₁)`, `ν₀ = δ₀`, equal factors after | density `2·1{0}`; `a₀ = ½·√2 = 0.707107`; `sqHellinger = 2 − √2 = 0.585786`; `ν = δ₀ ⊗ rest ≪ μ` | holds; matches the Check | none |
| Same half, converse direction not claimed | same instance | `μ{x₀=1} = ½`, `ν{x₀=1} = 0`: `μ ≪ ν` fails; `ν ≪ μ`, `ν ≠ 0`: not singular | Check true; Lean concludes only `infinitePi ν ≪ infinitePi μ` | none |
| Hypothesis `νₙ ≪ μₙ` is needed | `μ₀ = δ₀`, `ν₀ = δ₁`, equal after | `a₀ = 0`, series `= 2 < ∞`; `ν{x₀=1} = 1`, `μ{x₀=1} = 0`: singular, `ν ≪ μ` false | negative control true; hypothesis excludes it | none |
| Second half: divergent series ⇒ singular, no hypothesis on factors | `aₖ ∈ [0,1]`, `∑(1−aₖ) = ∞`; some `aₖ = 0`; `N(0,1)`, `N((n+1)^{-1/2},1)` | `∏aₖ ≤ exp(−∑(1−aₖ)) = 0`; a zero factor gives `0`; Gaussian: `∑ 2(1−e^{−1/(8(n+1))}) = ∞` | true; junk-free (`sqHellinger` real, in `[0,2]`) | none |
| Route identity `∫(√Mₘ−√Mₙ)² dμ = 2(1−∏_{m≤k<n} aₖ)` | general `m < n`; the instance of row 1 with `m=0`, `n=1` | `∫Mₘ = ∫Mₙ = 1`, `∫√(MₘMₙ) = ∏aₖ` by independence; instance: `½(√2−1)² + ½ = 2−√2`, right side `2(1−1/√2) = 2−√2` | true; uses only `∫dνₖ/dμₖ dμₖ = 1`, `aₖ > 0`, both from `νₖ ≪ μₖ` | none |
| "For equivalent factors the first half, applied in both directions, gives equivalent products" | `N(0,1)`, `N(1/(n+1),1)` | `sqHellinger` symmetric (MathematicalStatisticsNonparametric §1.1, metric bullet); `∑hₙ² = π²/6`, series `≤ ∑hₙ²/4 = 0.4112`; both directions apply | true; the criterion's route (line 264) uses it so | none |
| Downstream consumer line (PointProcessLikelihood, Poisson laws) | piece laws Poisson(0) vs Poisson(λ), `λ = 1` | `δ₀ ≪ Poisson(1)`, not conversely; affinity `e^{−1/2} = 0.6065 > 0` | one-sided factors do occur there; its §1.6, §1.7 cite 1.2 with these hypotheses | none |

The rows for the untouched statements stand as in the previous review, of `26560d5`.

- Source locators checked against the text: none changed; the changed passages carry no locator (N01). St and LSZ were searched for Kakutani's theorem: neither states it.
- Library declarations opened at the pins: the pinned Mathlib and Tau Ceti were searched for a Kakutani product dichotomy and for absolute continuity or singularity of `Measure.infinitePi`: no hit; `sqHellinger`, `hellingerAffinity`: no hit (local copies of MathematicalStatisticsNonparametric §1.1, README lines 169–181 on main).
- Cross-roadmap citations resolved: PointProcessLikelihood (open, new roadmap) §1.6, §1.7 and its supplier contract cite 1.2 with `νᵢ ≪ μᵢ`, the one-sided conclusion and the unconditional singular half, as this head states them; it declares Kakutani "not a target here", so 1.2 is the single owner.
- Dependency check with the candidate order: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. Without it the only report is that the roadmap is not yet listed in the merge order, which is not a defect. No change outside the roadmap folder.
- Automatic checks: rerun on this head; all text and form checks pass.
- Elaboration: `Suggested.lean` elaborates at Mathlib `1b1ccf4` and Tau Ceti `2fd255d` with 25 `sorry` warnings, no other warning, no error. `#check @infinitePi_kakutani` gives `((∀ n, ν n ≪ μ n) → Summable … → infinitePi ν ≪ infinitePi μ) ∧ (¬Summable … → infinitePi μ ⟂ₘ infinitePi ν)` with both probability-measure binders kept: the README's statement.
- One-tactic probe on the changed theorem (`simp`, `rfl`, `infer_instance`, `aesop`, `tauto`): none closes it; both halves remain as goals.
- Pull-request text: the description states the one-sided hypothesis, single ownership and the consumer, and its counts (25 statements, 15 definitions, 8 copies), suppliers, open dependency and pins agree with this head.

Overlap check: read PointProcessLikelihood at its head for this change, and RegularizationOfLinearIllPosedProblems, MonteCarloMultilevelAndSDESchemes, KalmanLQGAndSeparation, GaussianChannelsAndWaterFilling, MathematicalStatisticsNonparametric, KalmanFiltering, MathematicalStatisticsSemiparametric in the earlier reviews (the third list is empty); Kakutani's dichotomy for infinite products: this roadmap, consumed by PointProcessLikelihood; the Tikhonov operator: RegularizationOfLinearIllPosedProblems; the Kalman gain, update and conditional law: KalmanFiltering; Hellinger distance, covariance, eigen-expansions, Karhunen–Loève moments: MathematicalStatisticsNonparametric. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages (the 1.2 item, its two Checks, the Lean docstring) compared with 2 sources (St, LSZ), neither of which treats the theorem, none shared; largest share St, 31 of 62 locators; the diff adds, removes and reorders no layer, so the contents were not compared again (earlier review: independent). Su (22 locators) and LPS (7) could not be read.

Research link: Layers 3–5 are the well-posedness and MAP theory of Stuart (2010), Theorems 4.1, 4.2 and 5.4; Layer 1 is the Feldman–Hájek theory (proved in Da Prato and Zabczyk, 1992) that function-space sampling and data assimilation (Law, Stuart and Zygalakis, 2015) rest on. Rests on St, read, and on the README's "Downstream consumers".

## Not verifiable

- [Su] Sullivan, *Introduction to Uncertainty Quantification*: paywalled, cited by locator only; none of its 22 locators was checked, nor the README's remarks on its statements.
- [LPS] Lord, Powell and Shardlow: no legal copy; none of its 7 locators was checked.
- [DPZ] Da Prato and Zabczyk: not read; cited only as the place of the proof of the Feldman–Hájek criterion.
- [LSZ] printed pages 17 and 65 of the Springer edition: only the arXiv version was read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Su (22 of 62 locators), LPS (7) and DPZ could not be read: their wording and contents were not compared with Layers 1, 2 and 4. St, with the largest share (31), was read at every locator.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-NASC (stated there as Apache-2.0, commit 92a6dba) as stating targets of all five layers; `Suggested.lean` was not compared with it.
- **Licence.** "Prior formalization" also names Statlib (Apache-2.0 per its README, commit 8c95743) as a related library and says no code is copied; the restated `infinitePi_kakutani` was not compared with Statlib.
