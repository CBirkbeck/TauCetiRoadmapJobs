# Review of ParametricApproximationAndModelReduction (pull request #3325 at 9e7c686)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired (§2.1 now cites the two Mathlib lemmas, the scope sentence is corrected, and `isUnit_of_re_coercive` is a proved Check that elaborates), and the Check of §5.3 now gives the supremum of the error where it is attained, which I recomputed. There are no small corrections and no format notes. The texts of [BGW], [QMN], [Su] and [LPS], the printed numbering of [DHP] and one licence fact are left to the human reviewers.

## Previous findings

- R01 — repaired: "This is Mathlib's `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` and `ContinuousLinearMap.antilipschitz_of_forall_le_inner_map`, whose hypothesis r ‖v‖² ≤ |⟨T v, v⟩| is weaker" (README lines 188–191); scope lines 634–638; "From Mathlib" lines 657–659; the Lean proof elaborates.
- C01 — repaired: "the error is largest near ω = ±0.927, where it is 0.047620, and the bound 2(η₁ + η₂) is 0.055518; the error there exceeds η₁ = 0.025647" (lines 428–430).
- The question on the numbering of [DHP] is answered in the References: "Theorem and proposition numbers are those of the printed text, which in §3 differ from those of the arXiv preprint." The printed text could not be read here (see Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `isUnit_of_re_coercive` (now proved) | `T = 1 + i`; `T = i`; `T = 0`; the Mathlib lemmas at the pin | `r = 1`, `|T⁻¹f| = |f|/√2 ≤ |f|`; `re⟨v, iv⟩ = 0`, no `r`; `|⟨v,Tv⟩| = |⟨Tv,v⟩| ≥ re⟨v,Tv⟩`; proof elaborates, no `sorry` | true; proved from Mathlib | none |
| 2.1 scope sentence | Mathlib's hypothesis against a coercive real part | `‖x‖² c ≤ ‖⟪f x, x⟫‖` over `RCLike`, no symmetry assumed; implied by `r‖v‖² ≤ re⟨v, Tv⟩` | true | none |
| 5.3 Check, `norm_realTransfer_sub_le`, `r = 1` | the system of §5.1; scan of `ω` in `[0, 3)` at step `10⁻⁴`; the grid of 8001 points; `ω = 0` | `η₀ = 0.1068695`, trace `PQ = 0.0120833`, `Aᵣ = −0.2767397`; sup error `0.0476204` at `ω = 0.9274`; grid max `0.047554` at `ω = 1`; `0.047072` at 0; bound `0.055518` | true | none |
| [DHP] numbering note | arXiv v1 against the README's numbers | preprint: Proposition 3.6, Theorems 3.9, 3.10; README: 3.9, 3.12, 3.13; a uniform shift of 3, equation numbers equal | consistent; printed text unread | none |

The rows for the untouched statements stand as in the previous review, of `db278e2`.

- Source locators checked against the text: 3 in [DHP] (arXiv v1, lines 1393, 1541, 1561) for the numbering note; the changed passages cite no new locator. The seeded sample falls in the changed passages only at §5.3, whose source [BGW] is unread.
- Library declarations opened at the pin: `ContinuousLinearMap.antilipschitz_of_forall_le_inner_map` and `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` (`Mathlib/Analysis/InnerProductSpace/Positive.lean:433`, `:444`); the four `#check` lines print their types.
- Cross-roadmap citations in the changed passages: OperatorTheory/UnboundedOperators §4.7 (unchanged from the previous round); none found unresolved.
- Dependency check: `depcheck: 15 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings (36 before; the description's count of 35 agrees) and the four `#check` outputs, no other message.
- Automatic checks: all passed on this head.
- Pull request text: the description names the two Mathlib lemmas for §2.1, four proved Checks and 35 `sorry`; all agree with the head.

Overlap check: read MatrixFunctionsAndMatrixEquations, MinimalRealizationsOfLinearSystems, LowRankRandomizedAndTensorApproximation, LinearSystemsAndControl, ReLUNetworkExpressivity, UniversalApproximation, and CompressedSensingRecovery as in the previous review; nothing shared, and the change adds no object: it hands invertibility under a coercive real part to Mathlib.

Source independence: changed passages only; 3 passages compared with 2 sources (CD, DHP), none shared beyond formulas; largest share QMN, 14 of 57 citations, with CD and BGW at 13 each; no layer added, removed or reordered, so the arrangement was not compared again; the texts and contents of QMN and BGW could not be read.

Research link: Layer 1 is the width and greedy comparison of DeVore, Petrova and Wojtaszczyk as in Cohen–DeVore 2015, Theorem 8.3; Layer 2 the summability theory of CD Theorem 3.9; Layer 8 Yarotsky's super-convergence as in DeVore–Hanin–Petrova 2021, Theorems 8.10 and 8.11. Rests on the two texts read and the README's references.

## Not verifiable

- [DHP], the printed theorem and proposition numbers of §3 (Theorems 3.12, 3.13, Proposition 3.9): only the arXiv preprint (v1) was read, where they are Theorems 3.9, 3.10 and Proposition 3.6; the publisher's page could not be read.
- [BGW], the locator of the §5.3 bound (p. 501) and every other locator of Layers 5 and 6: the publisher's page refuses the request and no open copy was found; the Check was verified numerically.
- [QMN], [Su], [LPS]: paywalled books, not in the sources cache (untouched passages).

## Source issues

- none

## For the human reviewers

- **Licence.** The README's section "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author) as proving several statements; `existsUnique_stochasticGalerkin` has the same name there. I did not open that repository.
- **Not tested.** [QMN], the source with the largest share of the locators (14 of 57), and [BGW] (13) could not be read: wording and contents were not compared with them.
- **Sources.** [BGW], [QMN], [Su] and [LPS] are cited by locator alone; Layers 3 to 7 were checked as mathematics, not against their texts. The printed numbering of [DHP] §3 rests on the author's statement.
