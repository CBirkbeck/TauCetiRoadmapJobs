# Review of FactorizationOfPolynomials (pull request #4773 at 5dd0beb)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the four lines changed since `f06c113`, which move the page of Klüners's Theorem 1 from 2 to 3 in the divisor bound of 5.1 and in *References*; the page was read again in the text and is right, and the description gives the same page. There is no finding and no small correction; one format note is carried over, not blocking. The texts that could not be read legally, and the licence and scope questions, remain for the human reviewers as before.

## N01 — `Suggested.lean` carries more than the headline statements

Its docstring names 14 headline theorems; the file also admits 35 supporting statements, proves 7 API lemmas, derives 3 corollaries from admitted targets and has 17 `#check` lines. All are labelled as what they are and nothing misleads; the house form keeps supporting statements in the README only. Unchanged since the previous review.

## Previous findings

- The previous review, of `f06c113`, had no finding.
- C01 (Klüners's Theorem 1 is on page 3) — repaired: "(open account: Klüners, Theorem 1, p. 3)" in 5.1 (line 663), "the coefficient bound (Theorem 1, p. 3)" in *References* (line 1432); the description has "Theorem 1, p. 3 (5.1)".
- N01 (size of `Suggested.lean`) — not changed; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 divisor bound (cited by the changed text) | Klüners's `x⁴ − 11`; `4X² − 1 = (2X − 1)(2X + 1)`; `f = 6 = 3 · 2`; `g = f`, `q = ±1` | `‖f‖₂ = √122 ≈ 11.05`, his `C(3,1)·11.05 → 33`, README `16 · 11.05 ≈ 176.7`; `c = 2 ≤ 4√17 ≈ 16.5`, `4 ≤ 4 · 16.5`; `3 ≤ 6`, `6 ≤ 36`; `\|c\| ≤ ‖f‖₂` | true, also for `f` not monic | none |

The rows for the statements the change does not touch stand as in the previous review, of `f06c113`.

- Source locators checked against the text: 3 (Klüners, author's version: Theorem 1 under the running head "… Factoring Polynomials 3", Klüners line 83, page break at line 75; §2 begins on p. 2, line 52, and runs onto p. 3; the unchanged p. 3 locator of 5.3 is on the same page).
- Library declarations opened at the pin: 5 named by 5.1 beside the changed sentence (`Polynomial.mahlerMeasure_le_sqrt_sum_sq_norm_coeff` and `Polynomial.norm_coeff_le_choose_mul_mahlerMeasure_of_one_le_mahlerMeasure` in `Mathlib/Analysis/Polynomial/MahlerMeasure.lean`; `Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod` in `TauCeti/Analysis/Polynomial/SupNorm/Factor.lean`; `Polynomial.eq_of_map_zmod_eq_of_abs_coeff_le` in `TauCeti/Algebra/Polynomial/Map/ZMod.lean`; `TauCeti.FiniteField.frobeniusFixedSubalgebra` in `TauCeti/FieldTheory/Finite/Frobenius.lean`, declared under `[Fintype K]`); all present.
- Cross-roadmap citations: the changed passages (5.1 and the Klüners entry of *References*) cite no other roadmap, so there is no citation table; the overlap report lists no dropped id, no other pull request changing this roadmap and no second copy.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FactorizationOfPolynomials/Suggested.lean`: 49 `declaration uses sorry`, no other warning, no error; the output of the 17 `#check` lines only. No `set_option`. `Suggested.lean` is unchanged since `f06c113`.
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Outside the folder: the pull request changes nothing against its base outside `TauCetiRoadmap/FactorizationOfPolynomials/`; the other files that differ from `f06c113` come from the merge of main.
- Pull request text against this head: the page of Theorem 1, the eight layers, the counts (49 admitted, 7 proved, 3 derived, 10 definitions) and the suppliers are as the head has them; nothing in it is contradicted by the change.

Overlap check: read PolynomialsOverFiniteFields, PolynomialRemainderSequencesAndResultants, PolynomialDecompositionAndRittTheory (main), HKZAndSlideReducedBases, FactorizationStatisticsOfRandomPolynomials, GroebnerEliminationAndBezout (open), as listed again at this head; the change touches no owned object, and the shared objects stand as in the previous review: the squarefree part `f / gcd(f, f′)`, owner PolynomialRemainderSequencesAndResultants 4.2; lifting of coprime monic factors modulo `p^k`, owner ComputationalNumberTheory 1.26; LLL-reduced families and the short-vector inequality, owner GeometryOfNumbersAndQuadraticArithmetic 5.1.

Source independence: changed passages only: 2 passages (the two locators) compared with 1 source (Klüners), none shared, the change being a page number; largest share von zur Gathen–Gerhard, 37 of 82 locators in the layers, text not readable; the arrangement was not compared again, since the change adds, removes and reorders no layer.

Research link: the layers state the correctness theorems of Berlekamp (1970), Cantor–Zassenhaus (1981), Lenstra–Lenstra–Lovász (1982) and Trager (1976), the classical base that van Hoeij's algorithm (Klüners's survey) builds on; rests on the README's references and on the Lenstra–Lenstra–Lovász and Klüners texts read.

## Not verifiable

- von zur Gathen–Gerhard, *Modern Computer Algebra*, 3rd ed.: no legal copy readable; its 37 locators in the layers are unchecked (unchanged).
- Lidl–Niederreiter, Winkler's book, Pohst–Zassenhaus, Mignotte–Ştefănescu: no legal copy readable; the book locators of 2.3 and 8.1–8.3 are unchecked (unchanged).
- Winkler's lecture notes, chapter 5: the address is a course page whose host is in no licence class and which names no author, so the text was not fetched (unchanged).
- The description's comparison with lean-POLY: the repository was not opened.

Automatic checks set aside as false positives: the rule that a finite field is given by `[Finite K]` and not `[Fintype K]` flagged Layer 2 of `Suggested.lean`; there the instance is forced, because Tau Ceti's `frobeniusFixedSubalgebra` is declared under `[Fintype K]` and 2.1 takes a product over the elements of `K`.

## Source issues

- **Misprint** in Klüners, *The van Hoeij algorithm for factoring polynomials* (author's version) at §2, p. 3: the source says a polynomial of degree `n = 2^ℓ` has Galois group the elementary abelian group with exponent `n`; it should be exponent `ℓ`, a group of order `n`; affects nothing.

## For the human reviewers

- **Not tested.** von zur Gathen–Gerhard has 37 of the 82 source locators in the layers and could not be read: wording and arrangement were not compared with it, beyond the order of the README's own locators.
- **Licence.** Winkler's lecture notes are cited at a course page of RISC Linz (README, *References*); the host could not be classified and the address names no author.
- **Licence.** *Prior formalization* says most statements are formalized, many in the same form, in lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, by the pull request's author); the repository was not opened here.
- **Scope.** The five located sources are textbooks and the theorems are those of papers from 1970–1982 (README, *References*); running times and executable procedures are excluded.
