# Review of PositivstellensatzAndHilbertSeventeenth (pull request #4776 at c0802cc)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 8 lines changed since `5835e6c`: the previous report had no finding, and its one small correction (the wording of the locator of 7.2) is repaired in the README and in the docstring, in agreement with §2.1 of the paper of Pfister and Scheiderer and without a new problem. `Suggested.lean` elaborates with `sorry` as its only warning and the dependency check reports no problem. No finding, no small correction and no format note remain. The four books that carry almost every locator still could not be read, which is left to the human reviewers.

## Previous findings

- none: the previous report (of `5835e6c`) had no finding. Its one small correction at this head:
- C01 (locator of 7.2 said "for binary forms over `ℝ`") — repaired: "for binary forms of degrees 2, 3, 4 over `ℝ`; the route here is over every ordered real closed field and for all degrees of `p₃`, `p₄`" (README 7.2 and the docstring of `Polynomial.exists_quartic_decomposition`).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 `Polynomial.exists_quartic_decomposition`, locator reworded | Source §2.1 (PS10 lines 253–259, printed p. 6) and §§2.2–2.3 (lines 267–296, printed p. 7) | Source: `f₂, f₃, f₄` binary forms of degree `j = 2, 3, 4` over `ℝ`; same `h₁, h₂` (line 285). Matches the new wording | holds | none |
| 7.2, the added claim "for all degrees of `p₃`, `p₄`" | `p = (t²+1, 2t³, t⁴)`; `p = (0, 0, t⁶+1)`, degree 6 | First: `4p₂p₄−p₃² = 4t⁴`, `η = −2t²`, `ξ = 0`, `l = (t, 1)`, `h = (t², 0)`; `2h₁l₁ = 2t³`, `h₁² = t⁴`. | holds | none |
| 7.2, same claim, second instance | `p = (0, 0, t⁶+1)` | `l = 0`, `p₃ = 0`, `p₄ = (t³)² + 1²`, `ξ = 0`: the route uses no degree of `p₄` | holds | none |
| 7.2, elaborated type | type at this head against the README | `natDegree p₂ ≤ 2`, `p₂ ≥ 0`, `p₄ ≥ 0`, `p₃² ≤ 4p₂p₄` ⇒ `∃ l₁ l₂ h₁ h₂ ξ` with the three identities; no degree bound on `p₃`, `p₄`; `[IsRealClosed R]` in scope | equals the README | none |

The rows for the untouched statements stand as in the previous review, of `5835e6c`.

- Source locators checked against the text: 3, all in Pfister–Scheiderer, arXiv:1009.3144v1 (§2.1 on printed p. 6; §§2.2–2.3 on printed p. 7; the formulas for `h₁`, `h₂`). All agree. Locators into the four books: 0, as before. Of the seeded sample only 7.2 falls in the changed passages.
- Library declarations opened at the pin: none; the diff changes no library name and no statement.
- Cross-roadmap citations resolved: none new; the diff touches none.
- Dependency check: `depcheck: 49 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no other warning, no error. The diff changes a docstring only; the elaborated type of `Polynomial.exists_quartic_decomposition` is unchanged.
- Automatic checks: all passed at this head. No file changed outside the roadmap folder.
- Pull request text read against this head: its sentences on 7.2 and 7.3 ("cite it by that version's numbers and pages (Proposition 1.1 (a), §§2.1–2.3, Proposition 2.4), over `ℝ`") remain true; no sentence is contradicted and the change needs no mention.

Overlap check: read MultivariateMomentProblemsAndPositivstellensatze, NonnegativePolynomialsAndSumsOfSquares and RealSurfacePeriodIndex as in the previous reviews, the change (a locator's wording) not bearing on them; owners unchanged: Schmüdgen's theorem here, the Archimedean property and the representation theorem with the moment roadmap, the statements over `ℝ` with NonnegativePolynomialsAndSumsOfSquares; no object has two owners.

Source independence: changed passages only: 2 passages compared with 1 source (Pfister–Scheiderer), none shared; largest share Bochnak–Coste–Roy, 53 of 82 source mentions, text and contents page not readable; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The Positivstellensatz and Schmüdgen's theorem are what the moment-problem literature builds on (Schmüdgen 2017, as the roadmap on multivariate moment problems states in its *Beyond this roadmap*); Pfister's bound and Cassels–Pfister belong to the algebraic theory of quadratic forms. Rests on the README and that roadmap's text.

## Not verifiable

- Bochnak–Coste–Roy 1998, Marshall 2008, Prestel–Delzell 2001, Prasolov 2004: no legal copy readable, as in the previous reviews; the change touches none of their locators.
- Pfister–Scheiderer: only the arXiv version was read; the README cites that version and does not claim the published numbering.
- The description's sentence that every locator of the four books was checked against local copies.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bochnak–Coste–Roy carries 53 of the 82 source mentions; neither its text nor its contents page could be read, so wording and arrangement were compared only through the section numbers in the README's locators.
- **Licence.** The README says most of Layers 2–8 are formalized in the author's own repository lean-POLY (Apache-2.0 per its page); the Lean statements here were not compared with it name by name.
- **Not tested.** Marshall, Prestel–Delzell and Prasolov could not be read either; every page number and theorem number into them rests on the author's statement.
