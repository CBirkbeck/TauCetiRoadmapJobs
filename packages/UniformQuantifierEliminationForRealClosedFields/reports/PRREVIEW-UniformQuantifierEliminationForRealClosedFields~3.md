# Review of UniformQuantifierEliminationForRealClosedFields (pull request #4759 at 153d0a4)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 120 lines changed since `08b519a`: the three small corrections of the previous review are repaired, no statement changed, and `Suggested.lean` still elaborates at the pins with its eleven `sorry` warnings and nothing else. There is one small correction (the rewritten citation in 1.2 says that neither source has equalities, while the cited section of Cohen–Mahboubi opens with a formula that has one) and no format note; nothing blocks. The questions left for a human are those of the previous review: the relation to K3BlochGroups §5.8, the licence of the author's prior formalization, and the three paywalled sources.

## C01 — The citation in 1.2 says that neither source has equalities, but Cohen–Mahboubi §6.2.1 displays one

In 1.2 (README lines 147–150) the rewritten citation ends "neither source has zero members, equalities or the polynomial `C C′`". A reader who opens Cohen–Mahboubi at §6.2.1, p. 31, meets first the formula (6.1), `∃x, P(x) = 0 ∧ ⋀ Qᵢ(x) > 0`, which has an equation; it is the witness statement for the strict formula (6.2), the one the README adapts, that has none (cohen-mahboubi-2012 lines 1354–1369). The sentence is true of the statements cited and reads as false of the section. It would be exact as "neither statement has zero members, equalities or the polynomial `C C′`", or with "the witness statement for (6.2)" in place of "§6.2.1".

## Previous findings

- C01 — repaired: the docstring now reads "They are the headline theorems, and a formalization of the roadmap is tested against these eleven", calls the proved theorems "sanity checks", and the five one-term Boolean instances are README prose.
- C02 — repaired: "and from Cohen–Mahboubi, §6.2.1, p. 31, which treats a conjunction of strict inequalities `Qᵢ > 0` and finds the witness at `±∞` or at a root of the derivative of the product" (one imprecision introduced: C01 above).
- C03 — repaired: "with coefficients in an ordered real closed field `R` is solvable in `R` exactly when it is solvable in a real closed field `R′` receiving `R` by a ring homomorphism".

## Source issues

- **Misprint** in cohen-mahboubi-2012 at §5.2, printed page 23 (first line): the source says the polynomial R is defined by the change of variable giving the monic polynomial; it should be that S, the monic polynomial of (5.2), is defined by it; affects nothing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 degree of the specialized family (proof rewritten through the combination statement, statement unchanged) | `P = aX² + X`, `d + 1 = 2` and `d + 1 = 1`, at `a = 0` and `a ≠ 0` | `deg ≤ 2 ∧ ¬ deg ≤ 1`: false at `a = 0` (degree 1), true at `a ≠ 0` (degree 2); `deg ≤ 1 ∧ ¬ deg ≤ 0`: true, false | equals `deg = d + 1` in all four | none |
| 2.3 sign of the leading coefficient (proof rewritten over the index `Fin(n+1) ⊕ Fin(n+1)`) | `P = aX² + X`, `ε = +`; `P = aX`, `a = 0` | `∃ d ≤ 2, deg = d ∧ sign coeff_d = ε`: `a > 0` → `d = 2`; `a = 0` → `d = 1`, coefficient 1; `a < 0` → none. Zero polynomial: `d = 0`, sign 0 = sign of leading coefficient 0 | true | none |
| 2.3 sign at `−∞` (same rewriting) | `P = aX² + X`, `a = 0`, `ε = −` | `d = 1`: `coeff₁ · (−1)¹ = −1`, sign `−`; specialized `X`: `lc · (−1)^deg = −1` | true | none |
| 2.2 negation, conjunction, disjunction as README prose | combination with `F(P) = ¬P()`, `P true ∧ P false`, `∃ i, P i` | each is the combination statement at a finite index (`Unit`, `Bool`, `ι`); the rewritten proofs of 2.3 use exactly this and elaborate | true; no name of a removed theorem remains in either file | none |
| 1.2 realizability on the line (citation changed, statement unchanged) | `Q = (X, X − 1)`; strict condition `(+,+)` | product `X² − X`, derivative root `½` gives `(+,−)`; `(+,+)` is the condition at `+∞`: the source's three-way alternative, strict case | consistent with the source's statement for (6.2) | C01 |
| Summary, transfer bullet (6.1) | `R = ℚ`, `R′ = ℝ`, `t² = 2` | solvable in `ℝ`, not in `ℚ`; `ℚ` is excluded by the added hypothesis | bullet now equals 6.1 and the Lean statement | none |

The rows for the untouched statements stand as in the previous review, of `08b519a`.

- Source locators checked against the text: 1 (Cohen–Mahboubi §6.2.1, printed p. 31, cohen-mahboubi-2012 lines 1354–1369). The two locators the change adds, Bochnak–Coste–Roy Theorem 4.1.4 (p. 84) and Theorem 4.4.2 (p. 92), are to a text that could not be read.
- Cross-roadmap citations resolved: 3 in the changed passage of *Beyond this roadmap*. RealSurfacePeriodIndex §0.5a is the Artin–Lang theorem on main; PositivstellensatzAndHilbertSeventeenth, at the head of its open pull request, states the Positivstellensatz in its 2.1 and the real Nullstellensatz in its 3.3, takes its points from RealSurfacePeriodIndex §0.5a, and says of this roadmap's 6.1 "none is consumed"; the two texts agree. It is named as the owner of results outside this roadmap, not as a supplier.
- Declarations: 45 in `Suggested.lean` (41 theorems, one instance, three definitions): 11 admitted, 20 proved from the pins, 10 derived, as the docstring and the description count them. The five removed theorems are named nowhere in the README or the Lean file.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; no `set_option`, single `import Mathlib` with eleven Tau Ceti modules. The change alters no signature, so the comparison of elaborated types with the README and the one-tactic probe of the eleven targets stand as in the previous review.
- Dependency check output: `depcheck: 46 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- The pull request's title and description were read against this head: the counts (42 Lean-named statements, 11 admitted, 20 proved, 10 derived), the sentence on `Suggested.lean` and the paragraph on PositivstellensatzAndHilbertSeventeenth agree with it.

Overlap check: read RealRootCountingAndIsolation, PolynomialRemainderSequencesAndResultants, RealAlgebraicGeometry, LogicAndDefinabilityInNumberTheory, SaturationAndQuantifierElimination, K3BlochGroups §5.8 as in the previous review, and now PositivstellensatzAndHilbertSeventeenth; the real Nullstellensatz and the Positivstellensatz are that roadmap's and are named as outside this one; the Tarski query, signed subresultants and sign determination are RealAlgebraicGeometry's, cited through Tau Ceti; first-order quantifier elimination, completeness and model completeness are K3BlochGroups §5.8's, cited; nothing else shared.

Source independence: changed passages only: 1 passage compared with 1 source (cohen-mahboubi-2012), none shared (longest common run four words, forced by the mathematics); largest share Bochnak–Coste–Roy, now 19 of 45 citations (one added by the change, carrying two theorem numbers), whose text and table of contents could not be read; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the Tarski–Seidenberg and transfer theorems of Bochnak–Coste–Roy 1998 and Basu–Pollack–Roy 2006, by the monic reduction of Cohen–Mahboubi 2012 (read); the README's consumers are semialgebraic cohomology over real closed fields (MotivesAndAlgebraicCycles §7.6a, after Benoist–Wittenberg). Rests on the README and that one text.

## Not verifiable

- Bochnak–Coste–Roy, *Real Algebraic Geometry*, Theorem 4.1.4 (p. 84) and Theorem 4.4.2 (p. 92), the two locators the change adds: paywalled, recorded as uncertified. The roadmap of the Positivstellensatz cites Theorem 4.4.2, p. 92, for the same theorem, which is agreement between two texts of one author, not a check.
- All other locators of Bochnak–Coste–Roy, Basu–Pollack–Roy and Marker: as in the previous review, not readable.
- The description's sentence that every locator was checked against the printed page in local copies.

Automatic checks set aside as false positives: one name the README was said to present as its own undeclared declaration is Mathlib's evaluation lemma for `MvPolynomial.finSuccEquiv`, whose name ends in a prime; the README lists it under Mathlib and the Lean file pins it with `#check`.

## For the human reviewers

- **Scope.** Targets 4.2, 5.2, 6.1 and 6.2 are, as the README says (Scope and ownership), forms or corollaries of the first-order theorems K3BlochGroups §5.8 owns on main; this roadmap plans a second, algebraic proof of them.
- **Licence.** The README (Prior formalization) names the author's own repository lean-POLY at commit ee86ee8 as proving most of Layers 1–6; its licence was not read and the Lean statements were not compared with it.
- **Not tested.** Bochnak–Coste–Roy has the largest share of the citations (19 of 45); its text and table of contents could not be read, so wording and arrangement were not compared with it. The same holds for Basu–Pollack–Roy and Marker.
