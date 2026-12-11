# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at 7550235)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `adeab3b` (0 lines), so this round read the pull request's title and description against this head and against `main` as it is now. The mathematics of §8.8 and the two list entries stand as accepted; the description agrees with the head for this folder except for one sentence that an intervening merge has overtaken. Accepted with no finding, one small correction and no format note; nothing is left for a human to decide.

## C01 — The description says the consumer of §8.8 keeps its token because an open pull request edits it, and that pull request has merged

The description explains the three kept tokens by "two because their consumers are edited by #4811 and #5289, and the one in RefinedTraceMethodsPartII because that roadmap was edited by a batch that has since merged". Of the two, #5289 edits SmallRamificationAndAbelianVarietyBaseCasesPartII and #4811 edits ComplexMultiplicationAndExplicitReciprocityPartII, the consumer of this folder's §8.8. #4811 is no longer open: it merged into `main` on 2026-12-11, after this branch's merge base, and `main` still carries `gap:etale-order-discriminant` in that roadmap (its 12.1 and 12.4 *Needs:* lines and the "What GlobalNumberFields must provide" contract). A reader is told that an open pull request stands in the way of the citation when none does; the case is now the same as the RefinedTraceMethodsPartII one.

The text that would be right: "one because its consumer is edited by #5289, and two, in ComplexMultiplicationAndExplicitReciprocityPartII and RefinedTraceMethodsPartII, because those roadmaps were edited by batches that have since merged (#4811 for the former)". The rest of the paragraph, the table row "AbelianVarietiesOverFiniteFields | §8.8 | ComplexMultiplicationAndExplicitReciprocityPartII (token kept)" and the count "3 have their statement but keep their token" remain true. Nothing in the folder changes.

## Previous findings

- none: the previous report (of `adeab3b`) had no finding, no small correction and no format note; its one carried point, the consumer paragraph under Downstream consumers, was repaired there and reads the same at this head.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.8, every order, with the nested-order formula (second Check), the statement the description's "Library declarations" note cites | `ℤ[π, V]` of index 4 in `ℤ[α]²`, `E ≅ ℚ(√−7)²`; `ℤ[π]` of index 2 in it; `T⁴ + 3T² + 4` | `4²·(−7)·(−7) = 784`; `2²·784 = 3136`; `8²·49 = 3136`; `16·4·(9−16)² = 3136` | all four agree | none |
| 8.8, every order, coupled case (first Check), cited by the Downstream consumers paragraph | `{(a,b) ∈ ℤ² : a ≡ b mod 2}`, basis `(1,1)`, `(0,2)` | Gram `[[2,2],[2,4]]`, det `8 − 4 = 4`; index 2, `2²·1·1 = 4`; projections-only model gives 1 | holds; the wrong model is excluded | none |

The rows of the previous review, of `adeab3b`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (paragraph on 8.8) | ComplexMultiplicationAndExplicitReciprocityPartII §12.1 | yes, on `main` now and at this head | yes: the centre order of a CM point, a full order in a product of CM fields, with `D_x = J_x² ∏ D_Ki` | a consumer named only under Downstream consumers; the text of 12.1 is unchanged by the merge of #4811 as far as this use goes |
| Downstream consumers (paragraph on 8.8) | ComplexMultiplicationAndExplicitReciprocityPartII §12.4 | yes, on `main` now and at this head | yes: its route uses the same discriminant formula | same |

- Change since `adeab3b`: 0 lines in the folder. Against the merge base: 79 insertions, 0 deletions in `README.md`, one heading added (8.8), no layer or item removed or retitled; `Suggested.lean` unchanged.
- Pull request text against this head: the title (9 closed: 6 citations and 3 stated by their consumer); "6 new units in 6 supplier roadmaps" (the table has six rows, one unit each); "Ten README files, and the `Suggested.lean` of SporadicOrders" with one docstring line of the BelyiMaps `Suggested.lean` (the diff against `main` touches exactly those 12 files, all in the ten named folders); 9 + 3 + 1 = the 13 requests stated; the §8.8 table row; the note that the request was declared against GlobalNumberFields, archived, and is answered in §8.8; the "Library declarations" note (8.8 cites the nested-order formula from Tau Ceti and keeps as targets the maximal order of a product and the formula for every order). One sentence is out of date: C01.
- States of the pull requests the description names for this folder's consumer, read from the repository: #4811 merged (it changes ComplexMultiplicationAndExplicitReciprocityPartII), #5289 open (it changes SmallRamificationAndAbelianVarietyBaseCasesPartII, not this consumer).
- Library declarations reopened at the pin (8): `Algebra.regularDiscr_eq_discr`, `Algebra.algebraMap_regularDiscr`, `Algebra.regularDiscr_ne_zero`, `Subring.regularDiscr_eq_relIndex_sq_mul` in Tau Ceti `RingTheory/Discriminant/Regular.lean`; Mathlib `Algebra.discr_eq_discr` (`RingTheory/Discriminant.lean`), `NumberField.discr_eq_discr` (`NumberTheory/NumberField/Discriminant/Defs.lean`), `IsArtinianRing.equivPi` (`RingTheory/Artinian/Module.lean`), `Algebra.discr_eq_discr_of_algEquiv` beside them.
- Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed, including the targeted build. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, nothing else. No statement of `Suggested.lean` changed, so no one-tactic probe was run.
- Trial merge of this head with `main` as it is now: clean; `main` has not changed this folder since the merge base.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, FaltingsFinitenessAndIsogenyTheorems; nothing shared. No id dropped, none defined only by an open revision, none doubly added; no other open pull request conflicts with this one in this folder.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change since `adeab3b` and §8.8 cites library declarations and no source; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018); §8.8 feeds the CM discriminant comparison of ComplexMultiplicationAndExplicitReciprocityPartII 12.1. Rests on the README's Summary and References and on that section.

## Not verifiable

- No source text was read: nothing in the folder changed, §8.8 carries no source locator, and the other 14 seeded targets are untouched text that the earlier reviews read.
- The description's statements about the other nine folders were not checked here beyond the counts above; each has its own review.

## Source issues

- none

## For the human reviewers

- none
