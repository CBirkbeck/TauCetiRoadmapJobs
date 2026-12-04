# Review of MathematicalStatisticsAsymptotic (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`80333b9`), and its one change against `main`, the rewritten Bahadur–Kiefer item of "Beyond this roadmap", still agrees with LawOfTheIteratedLogarithm, StochasticCalculus §6.3 and 5.8 at this head. This round read the pull request's title and description against the head: the description has been brought up to date (three `Suggested.lean` files, 21 files, the LocalVariationalFieldTheory changes), and what it says of this roadmap, the E3 row, is exact. There is no finding, no small correction and no format note; the questions left for a human are the standing ones on source access and licences.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (at `80333b9`) had no finding. Its small correction C01, on the pull request's description, is repaired: the description now reads "It changes three `Suggested.lean` files", "(21 files)", and states the Yang–Mills comparison of LocalVariationalFieldTheory §4.1, the dropped citation and the further links under S7.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result / change |
|---|---|---|---|---|
| Changed clause against main (README lines 2265–2268): LawOfTheIteratedLogarithm supplies scalar laws only; StochasticCalculus §6.3 the Brownian law | LawOfTheIteratedLogarithm headings 1.1, 2.1, 2.2, 3.1, 3.2 and scope line 339 on main; StochasticCalculus §6.3 (README 2011), `brownian_lil` (Suggested.lean 423–430) | Layers: Kolmogorov bound, Kolmogorov, Khinchin, Hartman–Wintner, cluster set, all for real sums; line 339 puts "the laws for empirical processes" outside scope | `brownian_lil`: limsup `1`, liminf `−1` of `B_t/√(2t log log t)`; `2B` would give `±2`, excluded by `IsBrownianReal` | agree; no change |
| Bahadur–Kiefer constant of the same item (untouched) | uniform `F` (`f = 1`), `p = 1/2`, `p = 1/4` | `(32p(1−p)/27)^{1/4}`: `0.737788`, `0.686589` | `2^{5/4}·3^{−3/4}·(p(1−p))^{1/4}`: `0.737788`, `0.686589` | agree |
| 5.8 Bahadur representation against "5.8 owns the representation in probability" | README lines 1166–1174 | 5.8 states `√n(F_n^{-1}(p) − ξ − (p − Fₙ(ξ))/f) → 0` in probability | boundary item states an almost sure `n^{−3/4}(log log n)^{3/4}` order, at `n = 10⁸`, `p = 1/2`: `√n·|Rₙ| ≈ 0.0165` | agree: the a.s. rate is finer and outside |

The rows for the untouched statements stand as in the previous review, of `80333b9`.

- Folder diff since `80333b9`: 0 lines. Folder diff against the merge base `e4921d5`: 5 lines of README.md (3 insertions, 2 deletions); no heading, layer or Lean declaration removed, added or retitled.
- Source locators checked: 0 (the changed passage cites no source; no sampled section lies in it or cites it). 5.8, which it names, was read.
- Cross-roadmap citations resolved on main: 2 (LawOfTheIteratedLogarithm, StochasticCalculus §6.3); this pull request changes neither folder.
- Library declarations opened: none needed; the changed passage makes no claim about the libraries.
- Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MathematicalStatisticsAsymptotic/Suggested.lean` with `lake env lean`: exit 0, 87 warnings, all "declaration uses `sorry`"; no error, no `set_option`. The file is identical to the merge base, so signature and padding checks were not repeated.
- Pull-request text against the head: title and E3 row agree with the folder's change; "18 roadmap READMEs", "three `Suggested.lean` files" and "(21 files)" agree with the diff against the merge base (21 files: 18 READMEs and the Lean files of ExpanderGraphs, LinearFormsInLogarithms, LocalVariationalFieldTheory); the 20 links of S7 add up (3+1+1+3+1+1+1+9); the five commits since `80333b9` (SatoTateGroups §8.2 and Chebotarev contract, StableHomotopyKTheory, LocalVariationalFieldTheory positive definite `κ`, the AdelicAlgebraicGroups row, ArithmeticStatisticsPartV pp. 26–36) are each stated; no `STATUS.md`, `umbrellas/` or `.github/` file changes; no file outside the eighteen named folders changes. The description as quoted to this review is cut inside "Left for a human decision" (item S4); the rest was not read.

Overlap check: read MathematicalStatisticsNonparametric, MathematicalStatisticsSemiparametric, MathematicalStatisticsHigherOrderAndResampling, MathematicalStatisticsFoundations (main) and the open SignalDetectionInGaussianNoise, PointProcessLikelihood, SpatialLinearPredictionAndLikelihood, RefinedMinimaxLowerBounds, EquivalenceOfGaussianMeasuresAndInfillAsymptotics as listed, the folder being unchanged and the earlier comparison standing; nothing shared. LawOfTheIteratedLogarithm owns the scalar laws, StochasticCalculus §6.3 the Brownian law, and no roadmap owns the empirical-process law or the Bahadur–Kiefer theorem.

Source independence: changed passages only; 0 passages changed since `80333b9`, and the one passage changed against main cites no source, none shared; largest share vdv, 82 of 120 locators as counted by an earlier review, no locator changed; no layer added, removed or reordered, so contents were not compared again.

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
