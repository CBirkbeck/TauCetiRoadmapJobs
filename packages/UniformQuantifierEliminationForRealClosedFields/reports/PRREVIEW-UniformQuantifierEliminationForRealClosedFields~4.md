# Review of UniformQuantifierEliminationForRealClosedFields (pull request #4759 at 9993a66)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 8 lines changed since `153d0a4`: the one small correction of the previous review is repaired, the change touches only the citation sentence of 1.2 and no statement, and `Suggested.lean` still elaborates at the pins with its eleven `sorry` warnings and nothing else. There are no findings, no small corrections and no format notes. The questions left for a human are those of the previous reviews: the relation to K3BlochGroups §5.8, the licence of the author's prior formalization, and the three paywalled sources.

## Previous findings

- C01 — repaired: "from Cohen–Mahboubi, §6.2.1, formula (6.2), p. 31, a conjunction of strict inequalities `Qᵢ > 0` … neither statement has zero members, equalities or the polynomial `C C′`"; (6.2) is the strict formula on that page.

## Source issues

- none

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 realizability on the line (citation reworded, statement unchanged) | `Q = (X)`, `τ = (+)` and `τ = (0)`; `Q = (X, X − 1)`, `τ = (+,+)` | Source's (6.2), `n = 1`: product `X`, derivative `1` has no root, witness at `+∞`, sign `+`. `τ = (0)`: only the README's root clause (root 0 of `C C′`); (6.2) has no equality. `(+,+)`: derivative root `½` gives `(+,−)`, `+∞` gives `(+,+)` | citation describes (6.2) exactly; "neither statement has equalities" true of (6.2) | none |

The rows for the untouched statements stand as in the previous review, of `153d0a4`.

- Source locators checked against the text: 1 (Cohen–Mahboubi §6.2.1, formula (6.2), printed p. 31; cohen-mahboubi-2012 lines 1353–1369: the running head gives page 31, (6.1) has the equation `P(x) = 0`, (6.2) is the conjunction of strict inequalities alone, and the witness sentence names `+∞`, `−∞` and a root of the derivative of the product). The seeded sample falls in the changed passage only at 1.2.
- The Basu–Pollack–Roy half of the changed sentence (Lemma 2.75, p. 67) is unchanged in content and remains unreadable.
- Cross-roadmap citations: the diff adds or changes none; none is reported as found nowhere. Six of this roadmap's own names reported as occurring nowhere in the pinned libraries are declared in `Suggested.lean`.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings, no error and no other warning; no `set_option`; single `import Mathlib` followed by eleven Tau Ceti modules. The change is to the README only, so no signature changed and the comparison of elaborated types and the one-tactic probe stand as in the previous reviews.
- Dependency check output: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.
- The pull request's title and description were read against this head: the description's account of 1.2 ("adapted from Basu–Pollack–Roy, Lemma 2.75"), the counts (42 Lean-named statements, 11 admitted, 20 proved, 10 derived, 3 definitions) and the sources paragraph (Cohen–Mahboubi §5.2, §6.2.1) agree with it; the change leaves nothing in them unstated.

Overlap check: read RealRootCountingAndIsolation, PolynomialRemainderSequencesAndResultants, PositivstellensatzAndHilbertSeventeenth, RealAlgebraicGeometry, LogicAndDefinabilityInNumberTheory, SaturationAndQuantifierElimination and K3BlochGroups §5.8 as in the previous review (the change bears on none of them); the real Nullstellensatz and the Positivstellensatz are PositivstellensatzAndHilbertSeventeenth's and are named as outside this roadmap; the Tarski query, signed subresultants and sign determination are RealAlgebraicGeometry's, cited through Tau Ceti; first-order quantifier elimination, completeness and model completeness are K3BlochGroups §5.8's, cited; nothing else shared.

Source independence: changed passages only: 1 passage compared with 1 source (cohen-mahboubi-2012), none shared (longest common run four words, forced by the mathematics); largest share Bochnak–Coste–Roy, 19 of 45 citations, whose text and table of contents could not be read; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the Tarski–Seidenberg and transfer theorems of Bochnak–Coste–Roy 1998 and Basu–Pollack–Roy 2006, by the monic reduction of Cohen–Mahboubi 2012 (read); the README's consumers are semialgebraic cohomology over real closed fields (MotivesAndAlgebraicCycles §7.6a, after Benoist–Wittenberg). Rests on the README and that one text.

## Not verifiable

- Basu–Pollack–Roy, Lemma 2.75 (p. 67), the other statement the changed sentence describes: paywalled, recorded as uncertified.
- All other locators of Bochnak–Coste–Roy, Basu–Pollack–Roy and Marker: as in the previous reviews, not readable.
- The description's sentence that every locator was checked against the printed page in local copies.

Automatic checks set aside as false positives: one name the README was said to present as its own undeclared declaration is Mathlib's evaluation lemma for `MvPolynomial.finSuccEquiv`, whose name ends in a prime; the README lists it under Mathlib and the Lean file pins it with `#check`, which elaborates.

## For the human reviewers

- **Scope.** Targets 4.2, 5.2, 6.1 and 6.2 are, as the README says (Scope and ownership), forms or corollaries of the first-order theorems K3BlochGroups §5.8 owns on main; this roadmap plans a second, algebraic proof of them.
- **Licence.** The README (Prior formalization) names the author's own repository lean-POLY at commit ee86ee8 as proving most of Layers 1–6; its licence was not read and the Lean statements were not compared with it.
- **Not tested.** Bochnak–Coste–Roy has the largest share of the citations (19 of 45); its text and table of contents could not be read, so wording and arrangement were not compared with it. The same holds for Basu–Pollack–Roy and Marker.
