# Review of MathematicalStatisticsAsymptotic (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `e4921d5`. The rewritten Bahadur–Kiefer item of "Beyond this roadmap" was checked against LawOfTheIteratedLogarithm, StochasticCalculus §6.3 and 5.8 of this roadmap, and every clause of it is true: the first states only scalar laws for partial sums and puts empirical-process laws outside its scope, the second states the Brownian law, and 5.8 states the representation in probability. The folder is unchanged since the head the previous review read, and that review's one small correction (the diff size in the description) no longer applies. There is no finding, one small correction and no format note; the questions left for a human are the standing ones on source access and licences.

## C01 — After this change, LawOfTheIteratedLogarithm's overview describes this roadmap's boundary item in words it no longer uses

A reader of LawOfTheIteratedLogarithm who follows its sentence "MathematicalStatisticsAsymptotic names the absence of a law of the iterated logarithm as the obstacle to the Bahadur–Kiefer theorem" (overview, TauCetiRoadmap/LawOfTheIteratedLogarithm/README.md line 33) to this roadmap finds, at this head, an item that says the opposite: the scalar laws exist, and the obstacle is the missing law for the oscillation modulus of the uniform empirical process (TauCetiRoadmap/MathematicalStatisticsAsymptotic/README.md lines 2265–2267). The pull request does not touch that folder. No stated result is affected. The sentence would be right as "MathematicalStatisticsAsymptotic names the missing law of the iterated logarithm for the uniform empirical process as the obstacle to the Bahadur–Kiefer theorem", in this pull request or a later one; the "Downstream consumers" bullet of that README (line 305) is in the past tense and can stay.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result / change |
|---|---|---|---|---|
| Changed clause: LawOfTheIteratedLogarithm does not state the oscillation-modulus law; it supplies scalar laws for partial sums (README.md:2265–2267) | LawOfTheIteratedLogarithm on main and at this head: overview :31–35, headings 1.1, 2.1, 2.2, 3.1, 3.2, consumers :305–308, scope :337–339 | Layers: Kolmogorov's bound, Kolmogorov, Khinchin, Hartman–Wintner, cluster set, all for real sums; :339 lists "laws for empirical processes" outside scope | Clause: scalar laws only, no empirical-process law | agree; no change |
| Changed clause: StochasticCalculus §6.3 states the law for Brownian motion | §6.3 "path growth" (README:2011–2014), `brownian_lil` (Suggested.lean:423–430); `B ↦ 2B`; `t ≤ e` | limsup, liminf of `B_t/√(2t log log t)` are `1`, `−1`; for `2B` (not standard): `2`, `−2`, excluded by `IsBrownianReal` | `t ≤ e`: `log log t ≤ 0`, `√ = 0`, quotient `0`; irrelevant along `atTop` | agree; no change |
| A scalar law it supplies, on one instance (LawOfTheIteratedLogarithm 2.2) | Rademacher `±1` | `σ² = 1`, `Var Sₙ = n`, bound `|Xᵢ| ≤ 1 = o(√(n/log log n))` | limsup `Sₙ/√(2n log log n) = 1`; at `n = 10⁶`: `√(2·10⁶·2.626) ≈ 2292` | agree |
| Bahadur–Kiefer constant (untouched; the statement the changed text bounds) | uniform `F` (`f = 1`), `p = 1/2` and `p = 1/4` | `(32·¼/27)^{1/4} = (8/27)^{1/4} ≈ 0.7378`; `(32·(3/16)/27)^{1/4} = (2/9)^{1/4} ≈ 0.6866` | `2^{5/4}·3^{−3/4}·(p(1−p))^{1/4}`: `2.3784·0.4387·0.7071 ≈ 0.7378`; `2.3784·0.4387·0.6580 ≈ 0.6866` | agree; `X ↦ cX` scales both sides by `c` |
| 5.8 Bahadur representation against "5.8 owns the representation in probability" | uniform `F`, `p = 1/2`, `n = 10⁸` | a.s. order gives `√n·|Rₙ| ≲ 0.738·n^{−1/4}(log log n)^{3/4} = 0.738·0.01·2.23 ≈ 0.0165 → 0` | 5.8 (README:1171–1174) claims `√n·Rₙ → 0` in probability only | agree: the a.s. rate is finer and rightly outside |

- Previous review (at 7e07ecc, accepted, no finding): its one small correction said the description's "64 insertions, 40 deletions" disagreed with the head. At this head the pull request against its merge base changes 18 files with 64 insertions and 40 deletions, so the sentence is now right: repaired. The folder itself did not change between the two heads.
- Seeded sample: none of the fifteen sampled sections lies in the changed passage or cites it; 5.8, which the passage names, was read (README:1166–1180). 0 source locators checked: the changed passage cites no source.
- Cross-roadmap citations resolved, on main and at this head: LawOfTheIteratedLogarithm (overview, layers, consumers, scope) and StochasticCalculus §6.3; both are on main and neither folder is changed by this pull request. A search of every open head and of main finds the Bahadur–Kiefer theorem and an empirical-process law of the iterated logarithm stated nowhere. §6.3 is mentioned, not consumed; the supplier contract (README:2550–2559, §1.2 and §1.4) is unaffected.
- Library at the pins: no probabilistic law of the iterated logarithm and no Bahadur or Kiefer declaration; the only textual matches are `Mathlib/Analysis/SpecialFunctions/Log/InvLog.lean:85` and `TauCeti/NumberTheory/ArithmeticDirichletSeries/Deriv.lean:114`, both unrelated.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean` with `lake env lean`: exit 0, 87 warnings, all `sorry`; no `set_option`. The file is identical to the merge base, so no signature or padding check was repeated.
- Record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Pull-request text against the head: the E3 row, "It changes no `Suggested.lean`", "It does not add, remove or restate any target", "18 roadmap READMEs" and the diff size all agree with the head. No file outside the eighteen named folders changes.

Overlap check: read MathematicalStatisticsNonparametric, MathematicalStatisticsSemiparametric, MathematicalStatisticsHigherOrderAndResampling, MathematicalStatisticsFoundations (main), SpatialLinearPredictionAndLikelihood, RefinedMinimaxLowerBounds, GaussianFieldsSupremaAndExcursions, MarkovChainMonteCarloGuarantees, GaussianChannelsAndWaterFilling (open) by search for the objects of the changed passage, and LawOfTheIteratedLogarithm and StochasticCalculus in full where cited; nothing shared. LawOfTheIteratedLogarithm owns the scalar laws, StochasticCalculus §6.3 the Brownian law, and no roadmap owns the empirical-process law or the Bahadur–Kiefer theorem.

Source independence: changed passages only; 1 passage compared with 0 sources (it cites none; its phrase "supplies the scalar laws" is LawOfTheIteratedLogarithm's own README wording, a roadmap and not a source), none shared; largest share vdv, 82 of 120 locators as counted by an earlier review, no locator changed; no layer added, removed or reordered, so contents were not compared again.

Research link: the roadmap develops the first-order asymptotic and robust theory of van der Vaart (1998), van der Vaart–Wellner (2023), Jurečková–Sen (1996) and Huber: Donsker classes, Z-estimators, local asymptotic normality, minimax robustness; its empirical processes and limits of experiments feed the nonparametric and semiparametric statistics roadmaps. Rests on the README overview and References.

## Not verifiable

- vdv outside Chapter 20 (including Cor 21.5, the locator of 5.8), vdvw, js and huber: not readable legally in earlier rounds; no changed passage cites them, so they were not requested again.
- Kiefer's 1967 paper is not cited by the README; the constant of the untouched Bahadur–Kiefer item was checked by arithmetic only.

## Source issues

- none

## For the human reviewers

- Not tested: vdv has the largest share of the locators and only its Chapter 20 was readable in earlier rounds; the wording and contents comparisons against the rest rest on earlier reviews.
- Licence: TauCetiRoadmap/MathematicalStatisticsAsymptotic/README.md lines 2280–2282 and 2308–2311 cite lean-CKSD and Statlib (the latter Apache 2.0), with the QMD definition shaped on `Statlib/Inference/QMD.lean`; neither repository was opened in this review.
