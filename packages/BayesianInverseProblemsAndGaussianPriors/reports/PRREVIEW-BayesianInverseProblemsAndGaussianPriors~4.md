# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at 69b66ff)

**Verdict:** accepted

**Summary.** Accepted. This was an incremental re-review of the 70 lines changed since `6b515c1`: the two small corrections and the format note of the previous review are repaired, the repairs introduce no new problem, and no statement of the README or of `Suggested.lean` changed. There are no findings, no small corrections and no format notes. For the human reviewers, as before: Sullivan's book, Lord–Powell–Shardlow and Da Prato–Zabczyk could not be read, and the Lean was not compared with the author's earlier repository.

## Questions for the author

- 4.2 says that Sullivan's Proposition 5.12 carries the constant `2` with his unhalved distance, so that it is weaker than the bound here by `√2`. I could not read the book. Is the constant there `2` and not `√2`? If it is `√2`, his statement equals this one and the sentence should say so.

## Previous findings

The previous review, of `6b515c1`, had no findings; its two small corrections and its format note are accounted for here.

- C01 — repaired: 3.2 (lines 469–471) now reads "a version of the conditional law of `u` given `y`; when `X` is a nonempty standard Borel space it equals Mathlib's `condDistrib` and `posterior` almost everywhere"; the route (lines 480–482) carries the same restriction.
- C02 — repaired: the supplier contract (lines 792–795) places `hilbertSchmidtEnergy` in `HilbertSchmidt/Basic.lean` and the compactness theorem in `HilbertSchmidt/Columns.lean`.
- N01 — repaired: the 19 library pins of `Suggested.lean` are `#check @…` lines under `/-! … -/` comments; the one remaining `example` is the instance test for the continuous functional calculus.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 `bayes_additiveNoise` (cited by the changed sentence) | `X = ℝ`, `N(0,1)` prior and noise, `G = id`; `X` with a σ-algebra that is not standard Borel | `Z(0) = 1/√2 = 0.70711`, posterior `N(y/2, ½)`, equal to `condDistrib` on `ℝ`; disintegration needs only Tonelli, no hypothesis on `X` | true; the Lean statement asserts the disintegration only, for every `X` | none |
| 3.2 identification with `condDistrib` and `posterior` | hypotheses at the pin | `condDistrib` under `[StandardBorelSpace Ω] [Nonempty Ω]` on the conditioned variable; `posterior` under the same on the parameter space; uniqueness lemma needs a finite kernel, satisfied a.e. where `Z < ∞` | the restricted sentence is true | none |
| 1.1 supplier contract for `hilbertSchmidtEnergy` | files at the pin | definition at `HilbertSchmidt/Basic.lean` line 89; compactness theorem at `HilbertSchmidt/Columns.lean` line 257 | true | none |

The rows for the untouched statements stand as in the previous review, of `6b515c1`.

- Source locators checked against the text: 1 (St Theorem 6.31, St line 4382, PDF page 95 = printed page 544; hypotheses continuous `G`, support `ℝ^m`, `μ₀(X) = 1`, as the README reports them). The other locators are untouched.
- Library declarations opened at the pins: 5 (Mathlib `condDistrib_ae_eq_of_measure_eq_compProd`, `Probability/Kernel/CondDistrib.lean` line 164; `posterior` and `posterior_eq_withDensity`, `Probability/Kernel/Posterior.lean` lines 66 and 287; Tau Ceti `hilbertSchmidtEnergy` and `isCompactOperator_of_hilbertSchmidtEnergy_ne_top`, as in the table).
- Cross-roadmap citations: none changed.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 25 `sorry` warnings, no other warning and no error; the `#check` lines print the pinned types. No statement changed, so the elaborated signatures and the one-tactic probe stand as in the previous review.
- Pull-request text: the counts (25 statements, 15 definitions, 8 copies), suppliers, the open dependency and the pins agree with this head; the change since `6b515c1` alters nothing they describe.

Overlap check: read RegularizationOfLinearIllPosedProblems, MonteCarloMultilevelAndSDESchemes, KalmanLQGAndSeparation, GaussianChannelsAndWaterFilling, ConjugatePriorsAndPosteriorUpdates, MathematicalStatisticsNonparametric, KalmanFiltering, MathematicalStatisticsSemiparametric (the third list is empty) in the previous review, and the change touches no owned object; the Tikhonov operator: RegularizationOfLinearIllPosedProblems; the Kalman gain, update and conditional law: KalmanFiltering; Hellinger distance, covariance, eigen-expansions, Karhunen–Loève moments: MathematicalStatisticsNonparametric; Mercer's theorem: RandomMatrices; the Banach-space Cameron–Martin translation theorem: StochasticCalculus. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages compared with 1 source (St, at Theorem 6.31), none shared; largest share St, 31 of 62 locators; the diff adds, removes and reorders no layer, so the contents were not compared again (previous review: independent). Su (22 locators) and LPS (7) could not be read.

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
