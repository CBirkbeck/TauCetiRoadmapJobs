# Review of FiniteOperatorCalculus (pull request #4385 at 2633145)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 6 lines changed since 69a40be, all in the definition paragraph of 4.2, and the one format note of the previous review is repaired by them. The new sentence and its counterexample over `𝔽₂` were recomputed and are true, and the witness generalises to every positive characteristic, so the sentence's general claim holds as well. There are no findings, no small corrections and no format notes. As before, none of the cited texts could be read from a legal place, so the locator of 4.2 is unverified; that, the overlap of names with the author's own formalisation, and the supplier still in an open pull request are left to the human reviewers.

## Previous findings

- N01 — repaired: 4.2 now reads "over a commutative ring, `deg sₙ = n` and `s′ₙ₊₁ = (n + 1) sₙ` … The theorems about Appell sequences are stated over `A`: the binomial form fails in positive characteristic", with a witness over `𝔽₂`.

The previous review had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 definition of `IsAppell` over a commutative ring, and the new sentence that the binomial form fails in positive characteristic | `𝔽₂`, `sₙ = xⁿ` (`n ≠ 3`), `s₃ = x³ + x²`; the same shape over `𝔽_p` | `s′₃ = 3x² + 2x = x² = 3s₂`; `s′₄ = 0 = 4s₃`; degrees `n`; binomial sum at `n = 3` is `x³ ≠ s₃`. Over `𝔽_p`: `s_{2p−1} = x^{2p−1} + x^p` works alike | true: Appell, `s₀ ≠ 0`, binomial form false | none |
| 4.2 `isAppell_iff` over a `ℚ`-algebra, against the new sentence | `ℚ × ℚ`, `(e xⁿ)`; `s₀ = 0`; the `𝔽₂` witness | Appell with lead `e ≠ 0` and binomial form holds; `deg s₁ < 1`; `𝔽₂` is no `ℚ`-algebra, so the witness is outside the theorem | true; the Lean statement has `[Algebra ℚ A]`, the definition `[CommRing R]`, as the README now says | none |
| 6.4 `RiordanGroup.isAppell_toSheffer_iff` (cites the changed definition) | "stated over `A`" against its statement | stated "over a nontrivial `A`", a `ℚ`-algebra by *Conventions* | agrees with the new sentence | none |

The rows for the untouched statements stand as in the previous review, of `69a40be`.

Supplier citations, resolved again at this round (SpecialFunctionsOrthogonalPolynomialsGeneral and FormalLagrangeInversion on main, BellPolynomialsAndRiordanArrays at its open head); 4.2 is the only changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, on main | yes | read again: lowering criterion for `u′(0) = 1`, `f(0) = 1`; Bernoulli and `Heₙ` Sheffer with `u(t) = t` |
| 1.1 | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, on main | yes | `derivativeAction`; unchanged since 69a40be |
| 2.3 | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, on main | yes | `IsSheffer`; unchanged since 69a40be |
| 4.1 | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, on main | yes | normalized lowering criterion; unchanged since 69a40be |
| 5.4 | SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 | yes, on main | yes | lowering criterion with the bridge of 2.3; unchanged since 69a40be |
| 2.2 | BellPolynomialsAndRiordanArrays 1.1 | yes, open head | yes | triangularity and diagonal; unchanged since 69a40be |
| 2.2 | BellPolynomialsAndRiordanArrays 6.1 | yes, open head | yes | `expRiordanArray`; unchanged since 69a40be |
| 2.2 | BellPolynomialsAndRiordanArrays 6.2 | yes, open head | yes | fundamental theorem, row-polynomial corollary; unchanged since 69a40be |
| 3.4 | BellPolynomialsAndRiordanArrays 6.4 | yes, open head | yes | Stirling array named as the same statement, not consumed; unchanged since 69a40be |
| 5.3 | FormalLagrangeInversion 4.1 | yes, on main | yes | solution of `w = t φ(w)` and reversion; unchanged since 69a40be |
| 5.3 | FormalLagrangeInversion 4.3 | yes, on main | yes | power corollary; unchanged since 69a40be |
| 5.4 | FormalLagrangeInversion 7.2 | yes, on main | yes | tree function coefficients; unchanged since 69a40be |
| 6.2 | BellPolynomialsAndRiordanArrays 6.2 | yes, open head | yes | product of exponential arrays; unchanged since 69a40be |
| 6.3 | BellPolynomialsAndRiordanArrays 2.1 | yes, open head | yes | group and product law; unchanged since 69a40be |
| 6.3 | BellPolynomialsAndRiordanArrays 6.3 | yes, open head | yes | exponential matrix, faithful; unchanged since 69a40be |
| 6.4 | BellPolynomialsAndRiordanArrays 2.3 | yes, open head | yes | Appell and Lagrange subgroups; unchanged since 69a40be |
| 6.5 | BellPolynomialsAndRiordanArrays 6.4 | yes, open head | yes | the three arrays, instances only; unchanged since 69a40be |

- Source locators checked against the text: 0 (the one locator in the changed passage, Roman, Section 2.5, pp. 26–27, is unreadable; see Not verifiable).
- Library declarations: the change names none; `IsAppell` (`[CommRing R]`) and `isAppell_iff` (section variables `[CommRing A] [Algebra ℚ A]`) were read in `TauCetiRoadmap/FiniteOperatorCalculus/Suggested.lean` against the new sentence and agree with it. `Suggested.lean` is unchanged since 69a40be.
- Cross-roadmap citations resolved: 17 rows above; each cited heading exists where cited (SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 and FormalLagrangeInversion 4.1, 4.3, 7.2 on main; BellPolynomialsAndRiordanArrays 1.1, 2.1, 2.3, 6.1–6.4 at its open head).
- Elaboration: `Suggested.lean` elaborates with 32 `sorry` warnings, no other warning and no error; no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. The pull request changes nothing outside the folder against main.
- Pull request text: read against this head. It already says that `IsAppell` is declared over a commutative ring; the counts, pins and supplier list are untouched by the change and no sentence is contradicted.

Overlap check: read BellPolynomialsAndRiordanArrays, EulerAndNorlundPolynomials, StirlingLahAndBellNumbers, FormalLagrangeInversion, SpecialFunctionsOrthogonalPolynomialsGeneral; nothing shared. The overlap report lists no other pull request changing this roadmap, no dropped id and no second copy; the owners stand as in the previous review (`derivativeAction`, `IsSheffer` and the normalized lowering criterion: SpecialFunctionsOrthogonalPolynomialsGeneral 10.3; Riordan group and exponential arrays: BellPolynomialsAndRiordanArrays; Stirling and Lah expansions: StirlingLahAndBellNumbers), and the change adds no object.

Source independence: changed passages only: 1 passage compared with 0 sources, because Roman's text could not be read; the added sentence and its `𝔽₂` example are the roadmap's own remark about its Lean generality, not a statement taken from a source. Largest share Rota–Kahaner–Odlyzko, 45 of about 103 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the theorems of Rota–Kahaner–Odlyzko (1973) and Roman (1984), in the Riordan-group form of Shapiro et al. (2022) (README references); Sheffer theory is what SpecialFunctionsOrthogonalPolynomialsGeneral 10.3 and BellPolynomialsAndRiordanArrays (*Downstream consumers*) build on and hand over.

## Not verifiable

- Roman 1984, Section 2.5, pp. 26–27 (the locator of the changed definition in 4.2): a book; the sources service finds no legal copy by authors, title and year. The locator itself is unchanged since the previous review.
- Rota–Kahaner–Odlyzko 1973, Kung–Rota–Yan 2009, Shapiro et al. 2022, Comtet 1974: unread, as in the previous review; this covers every target of the seeded sample, none of which the change touches other than 4.2.

## Source issues

- none

## For the human reviewers

- **Not tested.** Rota–Kahaner–Odlyzko (1973) has about 45 of the 103 locators; neither it nor the other four sources could be read, so wording and arrangement were not compared with any source text.
- **Licence.** The README (*Prior formalization*) says the author's lean-COMB (Apache-2.0) proves most of the roadmap; several `Suggested.lean` names coincide with names it lists (for example `isBasicSequence_descPochhammer`, `umbralComp_shefferPoly`, `IsBasicSequence.eq_sum_connection`).
- **Supplier in an open pull request.** BellPolynomialsAndRiordanArrays is consumed (2.2, 6.2–6.5, seven local copies) and is still an open pull request; this roadmap merges after it.
