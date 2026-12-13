# Review of RealRootCountingAndIsolation (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `4a1df4c`: the closing Dependencies paragraph of Layer 2, and nothing else in the folder. The one format note of the previous review is repaired, and the new paragraph agrees item by item with the `*Needs:*` lines of 2.1–2.4. Accepted, with no finding, no small correction and no format note. The two Basu–Pollack–Roy locators of 2.4 remain unread and are left to the human reviewers.

## Previous findings

- N01 — repaired: "§2.4 uses Mathlib's characteristic polynomial and quadratic-form signatures, and Tau Ceti's real closures, algebraic closedness of `R[i]` and Newton identities."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 inertia through the characteristic polynomial (cited by the changed paragraph) | `[[1,2],[2,1]]`; `[[1,1],[1,1]]` | `X²−2X−3`: `Var = 1`, reflected `X²+2X−3`: `Var = 1`, `ord₀ = 0`; eigenvalues `3, −1`: `(1,1,0)`. `X²−2X`: `Var = 1`, reflected `X²+2X`: `Var = 0`, `ord₀ = 1`; eigenvalues `2, 0`: `(1,0,1)` | true | none |
| 2.4 trace recurrence (the "Newton identities" of the changed paragraph) | `[[1,1],[1,1]]` | `tr H = 2`, `tr H² = 4`: `c₁ = −2`, `2c₂ = −(c₁·2 + c₀·4) = 0`; list `1, −2, 0` is `X²−2X` | true | none |
| Layer 2 Dependencies against the `*Needs:*` lines | 2.1, 2.2, 2.3, 2.4 | 2.1: `List.signVariations`, first and last signs; 2.2: Mathlib sign variations, Descartes' inequality; 2.3: intermediate value theorem, signs at roots; 2.4: charpoly, `sigPos`/`sigNeg`, `exists_realClosure`, `isAlgClosed_quadraticAlgebra`, Newton recurrence. Each clause of the paragraph has its section; no clause names an unused input | agree | none |

The rows of the previous review for untouched statements stand as in that review, of `4a1df4c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies | no other roadmap (Mathlib and Tau Ceti only) | — | — | the changed passage cites no roadmap |

- Source locators checked against the text: 0; the change adds, removes and alters none. Of the seeded sample, only the Dependencies paragraph that closes the layer of 2.1, 2.2 and 2.4 changed; it carries no locator and no statement.
- Library declarations opened at the pins: `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean`), `TauCeti.RealClosure.exists_realClosure` (`TauCeti/FieldTheory/RealClosure/Basic.lean`), `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra` (`TauCeti/FieldTheory/RealClosure/AlgebraicClosed.lean`), `QuadraticForm.sigPos_of_equiv_weightedSumSquares`, `QuadraticForm.sigNeg_of_equiv_weightedSumSquares` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`): present.
- Cross-roadmap citations resolved: MultivariateSignDetermination at this head cites §2.4 (its §2.2 and its supplier list) and §§4.1, 4.3 (its §4.2, with the heading anchor of 4.3); the sections exist under those ids and titles and are unchanged since `4a1df4c`.
- Record: 7 layers at the merge base and at the head, none removed or retitled; the change since `4a1df4c` touches no heading, statement, id or Lean declaration.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RealRootCountingAndIsolation/Suggested.lean`: 42 `sorry` warnings, no error, no other warning; the file is unchanged since `4a1df4c`.
- The pull request's text: "The layer guide, Layer 2 dependency notes, scope, references, and suggested Lean statements reflect the addition" now holds for the dependency notes too; the paragraph on §2.4 agrees with this head; nothing to correct. Outside the folder the pull request changes only its own GroebnerGeometry, MultivariateSignDetermination and ZeroDimensionalIdeals folders.

Overlap check: read PolynomialRemainderSequencesAndResultants, RealSurfacePeriodIndex and RealAlgebraicGeometry as in the previous review; the change touches no owned object; nothing shared.

Source independence: changed passages only; 1 passage (the Dependencies paragraph) compared with 0 sources, since it names library inputs and cites no source; largest share Basu–Pollack–Roy, as before, unread; the change adds, removes and reorders no layer, so the arrangement was not compared: no dependence seen.

Research link: 2.4 is the signature step of Basu–Pollack–Roy's (2006) sign determination, which the new MultivariateSignDetermination roadmap of this pull request consumes; Layers 4–7 state Hermite's root count and the correctness of Descartes and continued-fraction root isolation (Basu–Pollack–Roy 2006; Mignotte 1992). This rests on the README's references; the texts were not read.

## Not verifiable

- Basu–Pollack–Roy, Proposition 8.20, p. 300, and Algorithm 8.18, p. 301 (2.4, untouched by this change): not read in the previous review (publisher's page paywalled, the copy on an author's page timed out) and not retried in this incremental round.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy carries the largest share of the locators, including Proposition 8.20, p. 300, and Algorithm 8.18, p. 301, in 2.4 of the README. Its text was not read; the description says the author checked the pages against the 2006 edition.
