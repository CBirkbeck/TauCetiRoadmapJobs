# Review of ConsumerTheoryDuality (pull request #7134 at 78f175a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `5cf9e1b`. Accepted: the change deletes one bullet of "Neighbouring roadmaps" in the scope section, the remark on UtilityRepresentationTheorems, which is neither on main nor an open roadmap; no statement, target, `*Needs:*` line, supplier or Lean declaration changes, nothing left in the folder refers to the deleted text, and the description says exactly this. There are three small corrections, all in untouched text and carried over from the earlier review, and no format note; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: README.md, Summary, the Slutsky bullet, line 26: the bullet omits two hypotheses of 5.1

The bullet says that for a continuous `u` with single-valued Marshallian demand "the derivative in `p` of the Hicksian demand at level `ū` is the Slutsky matrix". Section 5.1 states this only where `x` is differentiable at `(p, e(p, ū))` and some bundle reaches `ū`. For `x₁ + 2√x₂` at `ū = 2` the Hicksian demand is `h₂ = (q₁/q₂)²` for `q₁ ≤ q₂` and `h₂ = 1` for `q₁ > q₂`, so at `p = (1, 1)` the one-sided values of `∂h₂/∂q₁` are `2` and `0` and there is no derivative.

Adding "where `x` is differentiable at `(p, e(p, ū))` and some bundle reaches `ū`" makes the bullet the statement of 5.1. This is for a separate pull request; this one did not write the sentence.

## C02 — Untouched text: Suggested.lean, `hasFDerivAt_hicksian_slutskyMatrix`, line 197: the differentiability hypothesis also guards the conjunct that does not need it

The README's 5.1 gives the identification `hicksianDemand u q ū = {x q (e(q, ū))}` for every `q ≫ 0` with no differentiability, and the derivative "if `x` is differentiable at `(p, e(p, ū))`". In the Lean statement `hd` (line 201) is a hypothesis of the whole conjunction, so the identification is available only for demand functions differentiable at one point, and the route of 5.2, which uses it for an `x` that may be nowhere differentiable, cannot take it from this theorem.

Either make `hd` the antecedent of the second conjunct, or state the identification as its own theorem with `hu`, `hx`, `hū` only. For a separate pull request.

## C03 — Untouched text: README.md, Examples of Layer 1, line 150: the linear-utility formulas lack the ranges the other two examples carry

"Linear utility `x₁ + x₂`: `v = m/min(p₁, p₂)`, `e = ū min(p₁, p₂)`" has no range. For `ū = −1` every bundle of the orthant reaches the level, so `e = 0`, not `−min(p₁, p₂)`; for `m = −1` the budget set is empty and `v = 0` by the convention for the supremum, not `−1/min(p₁, p₂)`. The Cobb–Douglas and Leontief lines say "for `ū ≥ 0`"; add `ū ≥ 0` and `m ≥ 0` here. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope, bullet on ConvexAnalysisAndDuality (adjacent to the deletion): `e(p, ū)` is minus the support function of the upper contour set at `−p` | Leontief `min(x₁, x₂)`, `ū = 1`, `p = (1, 2)`; unreachable level | `e = 3`; `sup(−p·x) = −3` at `(1, 1)`, minus is `3`; empty set: support `−∞`, `e = 0`, excluded by "reachable" | true | none |
| The deleted bullet: nothing here uses UtilityRepresentationTheorems | search of README.md and Suggested.lean for the roadmap's name, "Debreu", "preference" | 0 remaining mentions of the name or of Debreu; "preference" only in "revealed preference" (out of scope list); no `*Needs:*` or contract names it | removal leaves no dangling reference | none |
| Summary, Slutsky bullet (5.1) | `x₁ + 2√x₂`, `p = (1, 1)`, `ū = 2` | `h₂ = (q₁/q₂)²` for `q₁ ≤ q₂`, `1` for `q₁ > q₂`; one-sided `∂h₂/∂q₁`: `2` and `0` | hypothesis omitted, untouched | C01 |
| 5.1 in Lean | compare signature with README 5.1 | `hd` precedes the colon; first conjunct mentions neither `p` nor a derivative | narrower than README, untouched | C02 |
| Layer 1 Examples, linear utility | `ū = −1`; `m = −1` | `e = 0 ≠ −min(p₁, p₂)`; `v = 0 ≠ −1/min(p₁, p₂)` | range omitted, untouched | C03 |

- Earlier review (of this roadmap's text at the head that reached main; it had no findings): its three small corrections are not repaired and lie in untouched text the change does not affect: C01–C03 above.
- Record: the README at the merge base and at the head have the same 5 layers, headings and items; the diff is 9 deleted lines of one bullet under "Neighbouring roadmaps", no layer item.
- Source locators checked against the text: 0; the diff adds or changes no statement and no locator, so no target of the seeded sample falls in changed or affected text.
- Cross-roadmap citations resolved on main for the bullets that remain: ConvexAnalysisAndDuality 2.1, 3.3, 3.4; KakutaniFixedPointAndContinuousGames 2.2; MathematicalStatisticsFoundations 8.4; NonlinearProgrammingOptimality's scope list (sensitivity to parameters): 6 of 6 present. UtilityRepresentationTheorems is not on main and not among the open roadmaps.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. The README names no roadmap as a supplier.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else; no `set_option`; the file is unchanged by this pull request, so the `#check` comparison and the one-tactic probe were not repeated (22 elaborated types as listed by the worker, 0 lost binders).
- Automatic checks: all passed. Changes outside the folder are the nine other roadmap folders of the pull request, each reviewed separately.
- The pull request's text: the title and the row for this roadmap ("the neighbour bullet on UtilityRepresentationTheorems (Debreu's theorem, not used) is removed"; "none was a supplier, a *Needs:* entry or a Lean declaration"; "No Lean file changes") agree with the head.

Overlap check: read KakutaniFixedPointAndContinuousGames, OptimalControlAndHamiltonJacobi, InventoryTheory; nothing shared

Source independence: changed passages only: 0 passages compared with 0 sources, since the diff adds and rewrites no text; largest share Border's Crib Sheet, 7 of 20 locators, as the earlier review counted; contents not compared, the diff adds, removes and reorders no layer.

Research link: the headline targets are the classical duality theorems of demand theory (the duality identities, Shephard's lemma, Roy's identity, the Slutsky equation), which the README takes from Border's lecture notes (2016–2020); the README names no research that uses them. Rests on the README's References.

Scope: mainstream mathematics — the change adds no section, target or source, so the check of what it adds passes without more. The roadmap's own sources, unchanged and on main, are Border's four lecture notes (author's Caltech page, not refereed); no venue was verified in this review.

## Not verifiable

- That the pull requests of the roadmaps the description calls closed are closed: only their absence from main and from the open roadmaps was checked.

## Source issues

- none

## For the human reviewers

- none
