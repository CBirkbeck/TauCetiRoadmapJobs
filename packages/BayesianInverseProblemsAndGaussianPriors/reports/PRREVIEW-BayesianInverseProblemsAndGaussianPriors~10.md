# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at e45f171)

**Verdict:** accepted

**Summary.** Accepted: this roadmap folder is ready for a human's final approval. This was an incremental re-review of the 2 lines changed since `fddcee8`, one sentence of the Kakutani item of 1.2; it now states the one-sided alternative correctly (`ν ≪ μ` or `μ ⟂ₘ ν`), which repairs the only finding of the previous review, and it agrees with the Checks of the section and with the Lean statement. There are no findings, no small corrections and no format notes. For the human reviewers: four cited texts (Sullivan, Lord–Powell–Shardlow, Shiryaev, Da Prato–Zabczyk) could not be read, as reported before.

## Questions for the author

- 4.2 says that Sullivan's Proposition 5.12 carries the constant `2` with his unhalved distance, so that it is weaker than the bound here by `√2`. I could not read the book. Is the constant there `2` and not `√2`? If it is `√2`, his statement equals this one and the sentence should say so. (Carried from the earlier reviews; the passage is unchanged.)
- 1.2 cites [Sh, Chapter 7, §6, Theorem 3, p. 169, and Corollary 1 of Theorem 4, p. 172] "for real coordinates". I could not read the third edition of *Probability-2*. Do the theorem numbers and pages there carry the one-sided hypothesis `νₙ ≪ μₙ` and the alternative `ν ≪ μ` or `ν ⟂ μ`, as the sentence now says? (Carried; the sentence as written is true whatever the answer, the question is about the locator.)

## Previous findings

- R01 — repaired: README lines 220–222 now read "with `νₙ ≪ μₙ`, the products satisfy either `ν ≪ μ` or `μ ⟂ₘ ν`, and `ν ≪ μ` exactly when `∑ (1 - ∫ √(dνₙ/dμₙ) dμₙ) < ∞`". The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2, changed sentence: with `νₙ ≪ μₙ`, either `ν ≪ μ` or `μ ⟂ₘ ν` | `μ₀ = ½(δ₀+δ₁)`, `ν₀ = δ₀`, equal factors after (the section's Check) | `a₀ = 0.707107`, series `2 − √2 = 0.585786 < ∞`: `ν ≪ μ`; `μ{x₀=1} = ½`, `ν{x₀=1} = 0`, so not singular, not equivalent | first alternative holds; the former counterexample is now an instance | none |
| same sentence, divergent side | `N(0,1)` vs `N((n+1)^{-1/2},1)` | `sqHellinger = 2(1 − e^{−1/(8(n+1))}) ≈ 1/(4(n+1))`, series diverges: `μ ⟂ₘ ν`; `ν ≠ 0`, so `ν ≪ μ` fails | second alternative holds; the two are exclusive | none |
| same sentence, hypothesis `νₙ ≪ μₙ` needed | `μ₀ = δ₀`, `ν₀ = δ₁`, equal after (the negative control) | `ν₀ ≪ μ₀` fails; series `= 2 < ∞` yet `μ ⟂ₘ ν` | outside the hypothesis; no conflict with "`ν ≪ μ` exactly when the series converges" | none |
| same sentence, "the summand being `sqHellinger(μₙ, νₙ)/2`" | `a₀ = 1/√2` | `1 − a₀ = 0.292893`; `(2 − √2)/2 = 0.292893` | equal | none |
| 1.2 `infinitePi_kakutani` (Lean, unchanged, cited by the sentence) | elaborated type | `((∀ n, ν n ≪ μ n) → Summable … → infinitePi ν ≪ infinitePi μ) ∧ (¬Summable … → infinitePi μ ⟂ₘ infinitePi ν)` | same direction of `≪` and same order in `⟂ₘ` as the sentence | none |

The rows for the untouched statements stand as in the previous review, of `fddcee8`.

- Source locators checked against the text: 0 of 0 new (the diff changes no locator; [Sh], beside the changed sentence, is paywalled, see Not verifiable).
- Library declarations opened: none new; the diff names no library declaration.
- Cross-roadmap citations resolved: none changed. EquivalenceOfGaussianMeasuresAndInfillAsymptotics (open, new in the closest-roadmap list) was read: its scope section and its §§2.2–2.6 cite this roadmap's §§1.2–1.3 as owner of Kakutani's dichotomy, the diagonal criterion and the Feldman–Hájek theorem on a Hilbert space, and state none of them as targets.
- Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks at this head: all passed.
- Elaboration: `Suggested.lean` (unchanged since `d77f4dc`) elaborates at the pins with 25 `sorry` warnings, no other warning and no error.
- Pull-request text: read against this head; "whose factors need only be absolutely continuous" and the consumers paragraph agree with the changed sentence; the change adds no supplier and removes nothing the description names.

Overlap check: read EquivalenceOfGaussianMeasuresAndInfillAsymptotics and PointProcessLikelihood (open) for this change, and RegularizationOfLinearIllPosedProblems, KalmanFiltering, MathematicalStatisticsNonparametric, KalmanLQGAndSeparation, GaussianChannelsAndWaterFilling in the earlier reviews (the third list is empty); Kakutani's dichotomy, the diagonal criterion and the Feldman–Hájek theorem on a Hilbert space: this roadmap, consumed by EquivalenceOfGaussianMeasuresAndInfillAsymptotics and PointProcessLikelihood; the Tikhonov operator: RegularizationOfLinearIllPosedProblems; the Kalman gain and update: KalmanFiltering; Hellinger distance, covariance and eigen-expansions: MathematicalStatisticsNonparametric. HypothesisTestingExponents mentions none of these objects. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage (the Shiryaev sentence of 1.2) compared with 0 sources read (Sh could not be read; the changed words are a formula), none shared; largest share St, 31 of 63 locators; the diff adds, removes and reorders no layer, so the contents were not compared again (earlier review: independent). Su (22 locators), LPS (7) and Sh (1) could not be read.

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
