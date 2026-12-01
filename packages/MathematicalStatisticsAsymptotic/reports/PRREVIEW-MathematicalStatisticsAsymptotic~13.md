# Review of MathematicalStatisticsAsymptotic (pull request #3391 at 80333b9)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`673e3d9`), and its one change against `main`, the rewritten Bahadur–Kiefer item of "Beyond this roadmap", still agrees with LawOfTheIteratedLogarithm, StochasticCalculus §6.3 and 5.8 at this head. This round read the pull request's title and description against the head: what they say of this roadmap (the E3 row) is right, but the description predates the last commit and misstates the pull request's size and its `Suggested.lean` changes. There is no finding, one small correction and no format note; the questions left for a human are the standing ones on source access and licences.

## C01 — The description predates the last commit: it counts two `Suggested.lean` files and 20 files, and the head changes three and 21

A reader who relies on the description to know what the pull request removes is told "It changes two `Suggested.lean` files" and asked to "read the diff (20 files)". At this head the diff against the merge base has 21 files (121 insertions, 139 deletions), and a third Lean file changes: `TauCetiRoadmap/LocalVariationalFieldTheory/Suggested.lean` loses the declarations `realField_descent` and `realField_finrank` and its "Real fields" section, with a docstring sentence naming `TauCeti.realPointsEquiv` and `TauCeti.finrank_selfAdjoint_submodule` in their place. The same commit changes the LocalVariationalFieldTheory README in ways the description does not state: the positive-metric Yang–Mills comparison of §4.1 is now stated there against `|F_A|²` instead of being taken from SmoothBundlesConnections B8.1–B8.2, that supplier citation is dropped from the Layer 4 dependencies and from the supplier contract, and three more links (in §2.3, in the Klein–Gordon paragraph and in the Levi-Civita paragraph of Layer 6) point to layer headings. So "removes or restates no target" and "It adds one statement to a README" are no longer the whole account either. None of this touches the MathematicalStatisticsAsymptotic folder; the E3 row describes its change exactly.

The text would be right as: "It changes three `Suggested.lean` files: … and `LocalVariationalFieldTheory` (the two real-field theorems, which the pinned Tau Ceti proves as `TauCeti.realPointsEquiv` and `TauCeti.finrank_selfAdjoint_submodule`, are no longer restated)", with "(21 files)", and a sentence under S7 or in a row of its own for the Yang–Mills comparison now stated in LocalVariationalFieldTheory §4.1, the dropped SmoothBundlesConnections B8.1–B8.2 citation and the three further anchors.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (at `673e3d9`) had no finding. Its small correction C01, on line 33 of the LawOfTheIteratedLogarithm overview, is the deferred point D01: that line is unchanged at this head and the pull request does not touch that folder.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result / change |
|---|---|---|---|---|
| Changed clause against main (README lines 2265–2268): LawOfTheIteratedLogarithm supplies scalar laws only; StochasticCalculus §6.3 the Brownian law | LawOfTheIteratedLogarithm headings 1.1, 2.1, 2.2, 3.1, 3.2 and scope line 339; StochasticCalculus §6.3 (README 2011–2018), `brownian_lil` (Suggested.lean 423–430) | Layers: Kolmogorov bound, Kolmogorov, Khinchin, Hartman–Wintner, cluster set, all real sums; line 339 puts "laws for empirical processes" outside scope | `brownian_lil`: limsup `1`, liminf `−1` of `B_t/√(2t log log t)`; `2B` would give `±2`, excluded by `IsBrownianReal` | agree; no change |
| Bahadur–Kiefer constant of the same item (untouched) | uniform `F` (`f = 1`), `p = 1/2`, `p = 1/4` | `(32p(1−p)/27)^{1/4}`: `0.737788`, `0.686589` | `2^{5/4}·3^{−3/4}·(p(1−p))^{1/4}`: `0.737788`, `0.686589` | agree |
| 5.8 Bahadur representation against "5.8 owns the representation in probability" | README lines 1166–1174; uniform, `p = 1/2`, `n = 10⁸` | a.s. order gives `√n·|Rₙ| ≈ 0.738·10⁻²·2.23 ≈ 0.0165` | 5.8 claims `√n·Rₙ → 0` in probability only | agree: the a.s. rate is finer and outside |

The rows for the untouched statements stand as in the previous review, of `673e3d9`.

- Folder diff since `673e3d9`: 0 lines. Folder diff against the merge base `e4921d5`: 5 lines of README.md (3 insertions, 2 deletions), no heading, layer or Lean declaration removed, added or retitled.
- Source locators checked: 0 (the changed passage cites no source; no sampled section lies in it or cites it). 5.8, which it names, was read.
- Cross-roadmap citations resolved at this head: 2 (LawOfTheIteratedLogarithm, StochasticCalculus §6.3); neither folder is changed by this pull request.
- Library declarations opened: none needed; the changed passage no longer makes a claim about the libraries.
- Dependency check: `depcheck: 18 roadmaps, 213 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean` with `lake env lean`: exit 0, 87 warnings, all `sorry`; no `set_option`. The file is identical to the merge base, so signature and padding checks were not repeated.
- Pull-request text against the head: title and the E3 row agree with the head; "18 roadmap READMEs" agrees (18 READMEs among 21 files); the `Suggested.lean` count, the file count and the account of LocalVariationalFieldTheory do not (C01). No file outside the eighteen named folders changes. The description as quoted to this review is cut after "What was verified"; the rest was not read.

Overlap check: read MathematicalStatisticsNonparametric, MathematicalStatisticsSemiparametric, MathematicalStatisticsHigherOrderAndResampling, MathematicalStatisticsFoundations (main), SpatialLinearPredictionAndLikelihood, RefinedMinimaxLowerBounds, GaussianFieldsSupremaAndExcursions, MarkovChainMonteCarloGuarantees, GaussianChannelsAndWaterFilling (open) as in the previous review, the folder being unchanged; nothing shared. LawOfTheIteratedLogarithm owns the scalar laws, StochasticCalculus §6.3 the Brownian law, and no roadmap owns the empirical-process law or the Bahadur–Kiefer theorem.

Source independence: changed passages only; 0 passages changed since `673e3d9`, and the one passage changed against main cites no source, none shared; largest share vdv, 82 of 120 locators as counted by an earlier review, no locator changed; no layer added, removed or reordered, so contents were not compared again.

Research link: the roadmap develops the first-order asymptotic and robust theory of van der Vaart (1998), van der Vaart–Wellner (2023), Jurečková–Sen (1996) and Huber: Donsker classes, Z-estimators, local asymptotic normality, minimax robustness; its empirical processes and limits of experiments feed the nonparametric and semiparametric statistics roadmaps. Rests on the README overview and References.

## Not verifiable

- vdv outside Chapter 20 (including Cor 21.5, the locator of 5.8), vdvw, js and huber: not readable legally in earlier rounds; no changed passage cites them, so they were not requested again.
- Kiefer's 1967 paper is not cited by the README; the constant of the untouched Bahadur–Kiefer item was checked by arithmetic only.
- The part of the pull request's description after the cut in the copy given to this review.

## Source issues

- none

## For the human reviewers

- Not tested: vdv has the largest share of the locators and only its Chapter 20 was readable in earlier rounds; the wording and contents comparisons against the rest rest on earlier reviews.
- Licence: TauCetiRoadmap/MathematicalStatisticsAsymptotic/README.md lines 2280–2282 and 2308–2311 cite lean-CKSD and Statlib (the latter Apache 2.0), with the QMD definition shaped on `Statlib/Inference/QMD.lean`; neither repository was opened in this review.
