# Review of BayesianInverseProblemsAndGaussianPriors (pull request #3261 at 26560d5)

**Verdict:** accepted

**Summary.** Accepted. This was an incremental re-review of the 10 lines added since `69b66ff`: one paragraph of "Prior formalization" naming Statlib as a related library. Each of its claims was checked against the Statlib repository at the commit it names and against 1.2, and all hold; no statement of the README or of `Suggested.lean` changed. There are no findings, no small corrections and no format notes. For the human reviewers, as before: Sullivan's book, Lord–Powell–Shardlow and Da Prato–Zabczyk could not be read, and the Lean was not compared with the author's earlier repository.

## Questions for the author

- 4.2 says that Sullivan's Proposition 5.12 carries the constant `2` with his unhalved distance, so that it is weaker than the bound here by `√2`. I could not read the book. Is the constant there `2` and not `√2`? If it is `√2`, his statement equals this one and the sentence should say so. (Carried from the previous review; the passage is unchanged.)

## Previous findings

The previous review, of `69b66ff`, had no findings, no small corrections and no format notes, so there is nothing to account for. Its one question for the author is carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `infinitePi_kakutani`, divergent half, by the route of the new paragraph | `μₙ = N(0,1)`, `νₙ = N(hₙ,1)`; `hₙ = 1` and `hₙ = 1/n` | affinity `e^{-h²/8}`; `D_{1/2} = -2 log = h²/4`. `hₙ=1`: `∑ 0.25 = ∞`, `∑ sqHellinger = ∑ 0.2350 = ∞`, singular. `hₙ=1/n`: `∑ = π²/24 = 0.4112`, product affinity `0.8142`, not singular | both sides agree | none |
| "a divergent series of squared Hellinger distances makes the sum infinite" | `h = 1 − a` in `[0,1]`; `h = 0.1175`, `h = 1` | `−2 log(1−h) ≥ 2h`: `0.2500 ≥ 0.2350`; at `h = 1` the term is `∞`. So `∑ D_{1/2} ≥ ∑ sqHellinger` (roadmap's normalisation) | true | none |
| "Statlib's squared Hellinger distance is half the `sqHellinger` of this roadmap" | definitions on both sides; `N(0,1)`, `N(1,1)` | Statlib: `2⁻¹ * hellingerDiv 2⁻¹`, with `1 − H² = ∫√(dμ/dν) dν`, so `H² = 0.1175`; roadmap: `2 (1 − affinity) = 0.2350` | true | none |
| Rényi additivity over countable products for order `a > 0` | Statlib `renyiDiv_infinitePi`; order `0` | stated for `[Countable ι]`, `0 < a`, probability factors; at `a = 0` only `≤` (Bernoulli `1/2`, `1/3`: factors `0`, product `∞`) | the paragraph's hypotheses (`a > 0`, probability measures, countable) are Statlib's | none |
| Order `1/2` is `−2 log` of the affinity, infinite exactly for singular measures | Statlib `toReal_renyiDiv_inv_two`, `renyiDiv_inv_two_eq_top_iff`, `sqHellinger_eq_one_iff` | `D_{1/2} = ∞ ↔ H² = 1` in `Hellinger/Renyi.lean`; `H² = 1 ↔ μ ⟂ₘ ν` in `Hellinger/Basic.lean`, both for probability measures | true (the second equivalence is in the neighbouring file) | none |

The rows for the untouched statements stand as in the previous review, of `69b66ff`.

- Source locators checked against the text: none changed. The new paragraph cites two files of a public repository; both were opened at commit `8c95743` (full hash `8c95743db43600d829d675bf3f8675be65e1ef10`), with `Statlib/Divergence/Hellinger/Basic.lean` for the definition, and the repository's README for the licence (Apache-2.0, as stated).
- Library declarations opened at the pins: the pinned Mathlib and Tau Ceti were searched for `renyiDiv`, `sqHellinger` and `hellingerAffinity`: no hit, so the paragraph names nothing the pins already have. The roadmap's `sqHellinger = 2 (1 − hellingerAffinity)` is `Suggested.lean` line 85 and MathematicalStatisticsNonparametric §1.1 (README line 172 on main).
- Cross-roadmap citations: none changed.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Run without the candidate order it reports only that the roadmap is not yet listed in the merge order, which is not a defect. No change outside the roadmap folder.
- Automatic checks: rerun on this head, all text and form checks pass. The worker's own build attempt failed because objects of the shared Mathlib build were unreadable while other jobs were rebuilding them (missing files, and files written by another Lean version); that is not a property of this pull request.
- Elaboration: once those objects were back, `Suggested.lean` elaborates at the pins with 25 `sorry` warnings, no other warning and no error. The file is unchanged since `69b66ff`, so the elaborated signatures and the one-tactic probe stand as in the previous review.
- Pull-request text: the description already names Statlib, the commit, the two results and "no Statlib code is copied", in agreement with the new paragraph; the counts (25 statements, 15 definitions, 8 copies), suppliers, the open dependency and the pins agree with this head.

Overlap check: read RegularizationOfLinearIllPosedProblems, MonteCarloMultilevelAndSDESchemes, KalmanLQGAndSeparation, GaussianChannelsAndWaterFilling, ConjugatePriorsAndPosteriorUpdates, MathematicalStatisticsNonparametric, KalmanFiltering, MathematicalStatisticsSemiparametric (the third list is empty) in the earlier reviews, and the change touches no owned object; the Tikhonov operator: RegularizationOfLinearIllPosedProblems; the Kalman gain, update and conditional law: KalmanFiltering; Hellinger distance, covariance, eigen-expansions, Karhunen–Loève moments: MathematicalStatisticsNonparametric; Mercer's theorem: RandomMatrices; the Banach-space Cameron–Martin translation theorem: StochasticCalculus. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (the three Statlib files named above, statements and docstrings), none shared; largest share St, 31 of 62 locators; the diff adds, removes and reorders no layer, so the contents were not compared again (earlier review: independent). Su (22 locators) and LPS (7) could not be read.

Research link: Layers 3–5 are the well-posedness and MAP theory of Stuart (2010), Theorems 4.1, 4.2 and 5.4; Layer 1 is the Feldman–Hájek theory (proved in Da Prato and Zabczyk, 1992) that function-space sampling and data assimilation (Law, Stuart and Zygalakis, 2015) rest on. Rests on St, read, and on the README's "Downstream consumers".

## Not verifiable

- [Su] Sullivan, *Introduction to Uncertainty Quantification*: paywalled, cited by locator only; none of its 22 locators was checked, nor the README's remarks on its statements.
- [LPS] Lord, Powell and Shardlow: no legal copy; none of its 7 locators was checked.
- [DPZ] Da Prato and Zabczyk: not read; cited only as the place of the proof of the Feldman–Hájek criterion.
- [LSZ] printed pages 17 and 65 of the Springer edition: only the arXiv version was read.

Automatic checks set aside as false positives: the build check reported a failure that came from unreadable objects in the shared Mathlib build (missing files, and files written by a different Lean version while other jobs were rebuilding it), not from this roadmap; the same file elaborates cleanly once the objects are back.

## Source issues

- none

## For the human reviewers

- **Not tested.** Su (22 of 62 locators), LPS (7) and DPZ could not be read: their wording and contents were not compared with Layers 1, 2 and 4. St, with the largest share (31), was read at every locator.
- **Licence.** The README's "Prior formalization" names the author's own repository lean-NASC (stated there as Apache-2.0, commit 92a6dba) as stating targets of all five layers; `Suggested.lean` was not compared with it.
- **Licence.** "Prior formalization" now also names Statlib (Apache-2.0 per its README, commit 8c95743) as a related library and says no code is copied; `Suggested.lean` is unchanged by the commit that added the paragraph.
