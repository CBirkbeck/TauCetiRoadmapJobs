# Review of PositivstellensatzAndHilbertSeventeenth (pull request #4776 at 6072cf6)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 56 lines changed since `99f6ae0`: the two small corrections and the format note of the previous review are repaired, and the rewritten proof route of 7.4 is correct as written (it also closes a step that the cited proof of Prasolov leaves unjustified). No finding; one small correction, to the pull request's description, which still counts eight `#check` lines where the file now has nine; no format note. The questions left to the human reviewers are those of the previous review: three of the four books and Scheiderer's preprint could not be read, and several Lean names coincide with the author's own lean-POLY.

## C01 — The description counts eight `#check` lines; the file has nine

The paragraph **Compilation** of the description says "Eight Mathlib lemmas that the routes use are checked by `#check` next to the statements that use them". This head adds `#check @MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` before the statement of 7.4 (`Suggested.lean`, section `QuadricNet`), so the file has nine such lines (the others: one in 1.2, one in 3.3, one in 4.1, two in 4.3, three in 7.5). The supplier paragraph of the description already names the Nullstellensatz for 7.4; only the count is out of date. The text that would be right: "Nine Mathlib lemmas that the routes use …".

## Previous findings

The previous review (of `99f6ae0`) had no finding; its small corrections, format note and question are accounted for here.

- C01 — repaired: "Prasolov, Theorem 7.3.4, p. 275, for `F = R(x₁, …, xₙ)`" in 5.2 and in the docstring of `exists_sum_pfisterForm_mul_sq_eq_of_isSumSq`.
- C02 — repaired: the *Needs:* line of 7.4 lists "Hilbert's Nullstellensatz `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`"; the route says the regular-sequence step "is proved within 7.4 from the Nullstellensatz", and the declaration is listed under *From Mathlib*.
- N01 — repaired: `TauCeti.RealClosure.isAlgClosed_of_isQuadraticExtension` is named in the *Needs:* line and route of 5.2, under *From Tau Ceti* and in the docstring.
- Question on Prasolov, Theorem 7.1.6 — answered: the locator in 5.3 and in the docstring of `not_exists_one_add_sum_sq_eq_sum_sq` now reads "p. 251, over `ℝ`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.4 route: dimension count | spaces of ternary forms | quadrics `C(4,2) = 6`, three of them `18`; quartics `C(6,2) = 15`; `18 − 15 = 3`, so onto iff kernel has dimension `3` | holds | none |
| 7.4 route: independence of the three Koszul relations | `a(q₁, −q₀, 0) + b(q₂, 0, −q₀) + c(0, q₂, −q₁) = 0` | first entry `aq₁ + bq₂ = 0`: `a ≠ 0` makes `q₁, q₂` proportional, hence a common zero of `q₀, q₂`; `a = 0` gives `b = 0`, then `cq₂ = 0` | holds | none |
| 7.4 route: every relation is Koszul | `p₂ = aq₀ + bq₁`, scalars by degree | `(p₀ + aq₂)q₀ + (p₁ + bq₂)q₁ = 0`, `q₀, q₁` coprime: `p₀ = cq₁ − aq₂`, `p₁ = −cq₀ − bq₂` | holds | none |
| 7.4 route: `ℓ` a nonzerodivisor modulo `(q₀, q₁)` | `ℓp = aq₀ + bq₁`, restricted to `ℓ = 0` | `ā q̄₀ + b̄ q̄₁ = 0`, coprime binary forms: `ā = c̄ q̄₁`, `b̄ = −c̄ q̄₀`; lift, cancel `ℓ`: `p ∈ (q₀, q₁)` | holds | none |
| 7.4 route: descent | `ℓᴺ = uq₂ + (q₀, q₁)`, `p₂q₂ ∈ (q₀, q₁)` | `ℓᴺp₂ ∈ (q₀, q₁)`; `N` cancellations give `p₂ ∈ (q₀, q₁)`; `ℓᴺ` from radical `= (x, y, z)` | holds | none |
| 7.4 route: choice of `ℓ` | `q = (y², x², z²)` with `ℓ = x`; with `ℓ = x + y + z` | on `x = 0`: `q̄₀ = y²`, `q̄₁ = 0`, common zero `(0, 0, 1)`, so `ℓ = x` fails; common zeros of `q₀, q₁` are `(0, 0, 1)` only, `ℓ = 1` there | general `ℓ` is needed, as the route says | none |
| 7.4 statement against the route | `(x², y², z²)`; `(x², y², xy)` | Hilbert series `(1 + t)³`, degree-4 part `0`, rank `15`; common zero `(0, 0, 1)`, rank `12` | Checks agree with the route | none |
| 7.4 `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` | elaborated type | `[Field k] [Field K] [Algebra k K] [IsAlgClosed K] [Finite σ]`, `vanishingIdeal k (zeroLocus K I) = I.radical` | as the supplier entry describes | none |
| 5.2 locator of Prasolov | statement at the locator | form over `R(x₁, …, xₙ)`, `R` real closed; README now says so | agrees | none |
| 5.3 locator of Prasolov | statement at the locator | `x₁² + ⋯ + xₙ² + 1` not a sum of `n` squares of rational functions over the field written with the letter also used for `ℝ¹⁸ → ℝ¹⁵` | agrees with "over `ℝ`" | none |

The rows of the previous review for untouched statements stand as in that review, of `99f6ae0`.

- Source locators checked against the text: 3, all in Prasolov, read in the Russian third edition on the author's page (Theorem 27.2 = 7.1.6, Lemma 27.2 = 7.1.10 with its proof, Theorem 29.3 = 7.3.4; Prasolov lines 8699–8700, 8891–8943). The proof at the third works over `ℂ` with the power `xⁿ`, as the route now says.
- Library declarations opened at the pins: `TauCeti.RealClosure.isAlgClosed_of_isQuadraticExtension` (TauCeti/FieldTheory/RealClosure/QuadraticExtension.lean) and `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (Mathlib/RingTheory/Nullstellensatz.lean), both present; the second elaborated through the new `#check`.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no other warning, no error. The diff changes two docstrings and adds one `#check`; no signature changed.
- Dependency check: `depcheck: 28 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file changed outside the roadmap folder against the merge base with main.
- Overlaps: no other open pull request changes this roadmap, no cited id is dropped by one.
- Pull request text read against this head: the supplier paragraph names the Nullstellensatz for 7.4 and the Tau Ceti declaration; the count of `#check` lines is out of date (C01); nothing else is contradicted.
- Seeded sample: of the 15 sampled targets only 5.2 and 5.3 fall in changed passages (their Prasolov locators, rows above).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | QuadraticFormInvariantsPartII §1.4 | yes | yes | roundness in every fold, with the diagonal comparison |
| 5.2 | QuadraticFormInvariantsPartII §1.1 | yes | yes | quadratic Pfister forms and the comparison with diagonal forms |
| 5.2 | QuadraticFormInvariantsPartII §5.1 | yes | yes | `C_i` fields |
| 5.2 | QuadraticFormInvariantsPartII §5.6 | yes | yes | transcendence degree `t` over an algebraically closed field is `C_t` |
| 5.2 | QuadraticFormInvariants Layer 1 | yes | yes | a regular isotropic form is universal |
| 5.3 | QuadraticFormInvariantsPartII §2.2 | yes | yes | Cassels–Pfister for an arbitrary form |
| 5.3 | QuadraticFormInvariants Layer 1 | yes | yes | universality |

Section 7.4 cites no other roadmap.

Overlap check: read RealSurfacePeriodIndex, NonnegativePolynomialsAndSumsOfSquares, MultivariateMomentProblemsAndPositivstellensatze (main) and UniformQuantifierEliminationForRealClosedFields (open), as in the previous review; the change adds no object, and the owners stand: one variable and Hilbert's negative half over `ℝ` with NonnegativePolynomialsAndSumsOfSquares, the Archimedean property and the representation theorem with the moment roadmap, the Artin–Lang theorem with RealSurfacePeriodIndex; no object has two owners.

Source independence: changed passages only; 2 passages compared with 1 source (the route of 7.4 and the locator text of 5.3, against Prasolov in Russian), none shared: the route argues through `p₂ ∈ (q₀, q₁)` with a general linear form, the source through a minimal exponent of `x`; largest share Bochnak–Coste–Roy, 53 of about 123 source mentions, text and contents page not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Pfister's question whether `p(ℝ(x₁, …, xₙ)) = 2ⁿ` is open, with `n + 2 ≤ p ≤ 2ⁿ` the state of the art (Benoist 2017, p. 10, read); Schmüdgen's theorem is the entry to the moment-problem literature (Schmüdgen 2017, per the scope text of MultivariateMomentProblemsAndPositivstellensatze). Rests on a source read and on that README.

## Not verifiable

- Bochnak–Coste–Roy 1998, Marshall 2008, Prestel–Delzell 2001: no legal copy readable; every locator into them rests on the author's statement.
- Prasolov 2004, English edition: unreadable; statements were read in the Russian third edition on the author's page, so the English page numbers and the correspondence of numbers (by position within each section) are not confirmed. The qualification "over `ℝ`" added to Theorem 7.1.6 agrees with the Russian text as far as its recognised letters show.
- Scheiderer's preprint: the sources service does not accept its address as an author's page and the published chapter is paywalled; its locators were not checked.
- The description's sentence that every locator of the four books was checked against local copies.

## Source issues

- **Gap** in Prasolov 2004 at the proof of Lemma 7.1.10, pp. 256–258 (Russian third edition, Lemma 27.2, pp. 287–288): the source says the restrictions of the first two forms to the line `x = 0` have no common zero, with no reason; it should be a line chosen to miss the finitely many common zeros of those two forms, since for `(y², x², z²)` the restrictions share `(0, 0, 1)`; affects the proof.

## For the human reviewers

- **Not tested.** Bochnak–Coste–Roy carries 53 of about 123 source mentions; neither its text nor its contents page could be read, so wording and arrangement were compared with it only through the section numbers in the README's locators.
- **Not tested.** Marshall, Prestel–Delzell and the English edition of Prasolov could not be read; their page numbers rest on the author's statement.
- **Licence.** Scheiderer's preprint is linked at an address on the Konstanz mathematics host that the sources service could not classify as the author's page; its text was not read.
- **Licence.** `Ideal.IsReal`, `Ideal.realRadical`, `Ideal.IsReal.isRadical`, `Ideal.mem_realRadical_iff`, `Ideal.isReal_realRadical` and `vanishingIdeal_zeroLocus_eq_realRadical` carry the names used in POLY/Positivity/Positivstellensatz.lean of lean-POLY (commit ee86ee8, Apache-2.0, the pull request author's repository, credited in the README).
