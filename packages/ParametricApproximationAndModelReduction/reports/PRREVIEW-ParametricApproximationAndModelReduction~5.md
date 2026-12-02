# Review of ParametricApproximationAndModelReduction (pull request #3325 at 9e7c686)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review, which had no open point, and this round read the pull request's title and description against the head: every supplier, section number, declaration name and count they give agrees with the README and `Suggested.lean`. There are no small corrections and no format notes. The texts of [BGW], [QMN], [Su] and [LPS], the printed numbering of [DHP] and one licence fact are left to the human reviewers.

## Previous findings

- The previous report had no finding (R), small correction (C) or format note (N) open; the folder has 0 changed lines since, so nothing was repaired and no repair could introduce a problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: "35 headlines with a Lean name … (35 `sorry`); four further declarations are proved Checks" | count of `theorem` in `Suggested.lean`; elaboration | 39 theorems; 35 `sorry` warnings; the 4 named Checks at lines 244, 371, 384, 433 carry none | agrees | none |
| Description: §2.3 finite case p = 1 implies CompressedSensingRecovery §2.2 for q > 1 (`tsum_rpow_compl_le`) | x = (4, 3, 2, 1), n = s = 2, q = 2; q = 1 | tail √5 = 2.236; §2.3 bound 10·3^(−1/2) = 5.774; §2.2 bound 10·2^(−1/2) = 7.071; factors 0.577 ≤ 0.707; at q = 1 both factors 1 | true; "q > 1" is the case that needs it | none |
| Description: "the 2^M − 1 bound" (`lebesgueConst_le`, §4.2) | M = 1, 3, 6, column sums 2^(M−1−i) | 1; 4 + 2 + 1 = 7; 32 + … + 1 = 63 | agrees with README line 328 and Lean line 459 | none |
| Description: pins "Mathlib 1b1ccf4 and Tau Ceti 2fd255d" | the manifest | mathlib `1b1ccf4`, TauCeti `2fd255d` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `9e7c686`, and the reviews before it.

- Pull request text against the head: 11 supplier lines checked against "Exact supplier contracts" and the layers (LinearSystemsAndControl §§1.1, 2.1, 2.2, 4.1, 5.1–5.3; IterativeMethodsForLinearSystems §4.1; ReLUNetworkExpressivity §1.1, §§6.1–6.3; MathematicalStatisticsAsymptotic §3.5; ClassicalApproximationSpaces CA-E10; GalerkinMethodsAndLagrangeFiniteElements §§1.1, 1.3; MatrixFunctionsAndMatrixEquations §§6.2, 6.3; KrylovSubspaceMethodsAndOptimalRelaxation §1.1; OperatorTheory/UnboundedOperators §4.7; LowRankRandomizedAndTensorApproximation Conventions, §§1.1, 1.3; the Mathlib and Tau Ceti names): all as the README has them. The eight roadmaps called "on main" are on main; LowRankRandomizedAndTensorApproximation and CompressedSensingRecovery are open new roadmaps, as the description says.
- Cross-roadmap citations resolved this round: 2 at open heads. LowRankRandomizedAndTensorApproximation has `tailSq` in its Conventions and §§1.1, 1.3 with the cited subjects; CompressedSensingRecovery §2.2 states the tail bound for q ≥ 1 and its scope section names this roadmap's §2.3 as owner of Stechkin's inequality, so neither consumes the other.
- The "Prior formalization" paragraph of the description agrees with the README's section of that name (same commit, same list of proved and `sorry` statements).
- Source locators checked against the text: 0 this round; no passage of the folder changed, and the description cites no locator.
- Library declarations: the four `#check` lines of `Suggested.lean` print their types at the pin (`differentiableAt_inverse`, `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map`, `ContinuousLinearMap.antilipschitz_of_forall_le_inner_map`, `IsCoercive`).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and the four `#check` outputs, no error and no other message.
- Automatic checks: all passed on this head.

Overlap check: read MatrixFunctionsAndMatrixEquations, MinimalRealizationsOfLinearSystems, LowRankRandomizedAndTensorApproximation, LinearSystemsAndControl, ReLUNetworkExpressivity and CompressedSensingRecovery as in the previous reviews; nothing shared. Stechkin's inequality is owned here (§2.3), and CompressedSensingRecovery's scope section says so.

Source independence: changed passages only; none changed, so 0 passages compared this round; largest share QMN, 14 of 57 citations, with CD and BGW at 13 each; no layer added, removed or reordered, so the arrangement was not compared again; the texts and contents of QMN and BGW could not be read.

Research link: Layer 1 is the width and greedy comparison of DeVore, Petrova and Wojtaszczyk as in Cohen–DeVore 2015, Theorem 8.3; Layer 2 the summability theory of CD Theorem 3.9; Layer 8 Yarotsky's super-convergence as in DeVore–Hanin–Petrova 2021, Theorems 8.10 and 8.11. Rests on the two texts read and the README's references.

## Not verifiable

- The description's sentence that `Suggested.lean` compiles "also with `autoImplicit` off": not tested, since the file may not be elaborated under an option override here; under the defaults it elaborates.
- The description's account of lean-NASC at commit 609a366: compared with the README only; the repository was not opened.
- [DHP], the printed theorem and proposition numbers of §3: only the arXiv preprint was read in an earlier round (untouched passages).
- [BGW], [QMN], [Su], [LPS]: paywalled, not in the sources cache (untouched passages).

## Source issues

- none

## For the human reviewers

- **Licence.** The README's section "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author) as proving several statements; `existsUnique_stochasticGalerkin` has the same name there. I did not open that repository.
- **Not tested.** [QMN], the source with the largest share of the locators (14 of 57), and [BGW] (13) could not be read: wording and contents were not compared with them.
- **Sources.** [BGW], [QMN], [Su] and [LPS] are cited by locator alone; Layers 3 to 7 were checked as mathematics, not against their texts. The printed numbering of [DHP] §3 rests on the author's statement.
