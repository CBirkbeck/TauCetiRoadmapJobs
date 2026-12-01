# Review of MathematicalStatisticsAsymptotic (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `e4921d5`. The rewritten Bahadur–Kiefer item of "Beyond this roadmap" is correct as it stands. LawOfTheIteratedLogarithm states only scalar laws for partial sums and places the empirical-process laws outside its scope. StochasticCalculus §6.3 states the law for Brownian motion (`brownian_lil`). 5.8 states the representation in probability. No roadmap and neither pinned library states the law for the oscillation modulus of the uniform empirical process that the theorem needs. There is no finding and one small correction, to the diff size the description gives. There are no format notes, and the only questions for a human are the standing ones on source access and licences.

## C01 — The description gives the diff as 64 insertions and 40 deletions; the head has 60 and 37

A reader who sizes the diff from the description ("a human should read the diff (64 insertions, 40 deletions)") expects more than the head carries. At this head the one commit, 7e07ecc, against the merge base changes 18 files with 60 insertions and 37 deletions (per-file counts summed, and the short diff statistics agree). The description would read "a human should read the diff (60 insertions, 37 deletions)".

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result / change |
|---|---|---|---|---|
| Changed clause: LawOfTheIteratedLogarithm does not state the oscillation-modulus law and supplies scalar laws for partial sums (README.md:2265–2267) | LIL README on main and at this head: overview :31–35, 2.1, 2.2, 3.1, 3.2, scope :310–339 | Owns Kolmogorov's bound, Kolmogorov's, Khinchin's and Hartman–Wintner laws, for real partial sums; :337–339 puts laws for empirical processes out of scope | Clause claims scalar laws only, no empirical-process law | agree; no change |
| Changed clause: StochasticCalculus §6.3 states the law for Brownian motion | §6.3 "path growth" (README:2011), `brownian_lil` (Suggested.lean:423 on main); `B ↦ 2B`; `t ≤ e` | a.s. limsup/liminf of `B_t/√(2t log log t)` are `1`, `−1`; for `2B`, `2`, `−2` | for `t ≤ e`, `log log t ≤ 0`, `√ = 0`, quotient `0`: irrelevant along `atTop` | agree; no change |
| Scalar law it supplies (LIL 2.1, 2.2, 3.1), checked on one instance | Rademacher `±1` | `σ = 1`, `B_n = n`, `m_n = 1 = o(√(n/log log n))` | limsup of `S_n/√(2n log log n)` is `1` by 2.1 (Khinchin case) and by 3.1 | agree |
| Bahadur–Kiefer order (untouched, the statement the changed text bounds) | `p = 1/2`, `F` uniform (`f = 1`); rescaling `X ↦ cX` | `(32·(1/4)/27)^{1/4} = (8/27)^{1/4} ≈ 0.7378` | `2^{5/4}·3^{−3/4}·(1/4)^{1/4} ≈ 2.3784·0.4387·0.7071 ≈ 0.7378`; `Rₙ ↦ cRₙ`, `f ↦ f/c`, right side `↦ c·` | agree; normalisation consistent |
| 5.8 `tendstoInProbability_bahadur_remainder` against "5.8 owns the representation in probability" | uniform `F`, `p = 1/2`, `n = 10^8` | a.s. order gives `√n|Rₙ| ≲ 0.738·n^{−1/4}(log log n)^{3/4} ≈ 0.738·0.01·2.230 ≈ 0.0165 → 0` | 5.8 (README:1171–1174) claims `√n Rₙ → 0` in probability only, no a.s. rate | agree: Kiefer's order is finer, rightly left beyond scope |

- Previous review, of pull request #2320 at 11c85f7: no finding, so nothing to recheck.
- Seeded sample: none of the fifteen sampled sections lies in the changed passage or is affected by it. 5.8, which the unchanged clause names, was read at README:1166–1212. 0 source locators were checked, because the changed passage cites no source.
- Cross-roadmap citations resolved on main and at this head: LawOfTheIteratedLogarithm (overview, 2.1, 2.2, 3.1, 3.2, scope, downstream consumers) and StochasticCalculus §6.3. A search of every open head and of main finds no roadmap that states the Bahadur–Kiefer theorem or an empirical-process law of the iterated logarithm. The StochasticCalculus supplier contract (README:2550–2559, §1.2 and §1.4 consumed) is consistent with the new mention of §6.3, which is not a consumption.
- Libraries at the pins have no probabilistic law of the iterated logarithm. The only matches for the phrase are `Mathlib/Analysis/SpecialFunctions/Log/InvLog.lean:85` (derivative of `log ∘ log`) and `TauCeti/NumberTheory/ArithmeticDirichletSeries/Deriv.lean:114`, and nothing at either pin mentions Bahadur or Kiefer.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both roadmaps the change names are on main.
- Automatic checks: the worker's gate passed every check, build included. A local rerun flags only the seventeen other folders of this pull request (set aside below).
- Elaboration of `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean` with `lake env lean`: exit 0, 87 warnings, all `sorry`, for 87 theorems; no `set_option`. The file is unchanged since the merge base, so the earlier `#check @name` and padding results stand.
- Pull-request text against the head: the E3 row and the sentences "It changes no `Suggested.lean`" and "It does not add, remove or restate any target" agree with this folder's change. "18 roadmap READMEs" agrees with the head, and the diff size does not (C01). No file outside the eighteen named folders changes.

Overlap check: read MathematicalStatisticsNonparametric, MathematicalStatisticsSemiparametric, MathematicalStatisticsHigherOrderAndResampling, MathematicalStatisticsFoundations (on main), SpatialLinearPredictionAndLikelihood, RefinedMinimaxLowerBounds, GaussianFieldsSupremaAndExcursions, MarkovChainMonteCarloGuarantees and GaussianChannelsAndWaterFilling (open), plus LawOfTheIteratedLogarithm and StochasticCalculus. The changed passage moves no object. LawOfTheIteratedLogarithm owns the scalar laws and StochasticCalculus §6.3 the Brownian law, and nobody owns the empirical-process law or the Bahadur–Kiefer theorem. The open roadmaps cite only sections 1.1, 1.3, 3.3 and 7.5 here, which this change does not touch. Nothing is shared.

Source independence: changed passages only. 1 passage was compared with 0 sources: the changed sentence cites no source, and its 4-word overlap ("supplies the scalar laws") is with LawOfTheIteratedLogarithm's own README, not with a source. None is shared. The largest share is vdv, 82 of 120 locators as counted in an earlier review, and this diff changes no locator. No layer is added, removed or reordered, so the contents comparison was not repeated.

Research link: the roadmap develops the first-order asymptotic and robust theory of van der Vaart (1998), van der Vaart–Wellner (2023) and Jurečková–Sen (1996): Donsker classes, Z-estimators, Le Cam's local asymptotic normality and Huber's minimax theorem. Its empirical processes and limits of experiments are consumed by the nonparametric and semiparametric statistics roadmaps. This line rests on the README overview and References.

## Not verifiable

- vdv outside Chapter 20 (including Cor 21.5, the locator of 5.8), vdvw, js §2.4 and huber: earlier reviews could not read them legally. No changed passage cites them, so they were not fetched again.
- Kiefer's 1967 paper on the Bahadur representation is not cited by the README. The constant of the untouched Bahadur–Kiefer item was checked by arithmetic only, not against a text.

Automatic checks set aside as false positives: the local rerun reports the seventeen other roadmap folders this pull request changes as changes outside the folder; the pull request is a multi-roadmap revision and each of those folders is its own.

## Source issues

- none

## For the human reviewers

- Not tested: vdv has the largest locator share, and only its Chapter 20 was readable in earlier rounds. The whole-book contents comparison rests on an earlier review.
- Licence: TauCetiRoadmap/MathematicalStatisticsAsymptotic/README.md:2281 and :2308–2311 cite lean-CKSD and Statlib (Apache 2.0), with the QMD definition shaped on `Statlib/Inference/QMD.lean`. Neither repository was opened.
