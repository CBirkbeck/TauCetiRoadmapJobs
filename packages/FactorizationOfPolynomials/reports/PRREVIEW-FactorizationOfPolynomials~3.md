# Review of FactorizationOfPolynomials (pull request #4773 at 9044e70)

**Verdict:** accepted

**Summary.** Accepted. The 13 lines changed since `382c2d7` add, to 1.2 of the README and to the docstrings of the two definitions of distinct-degree factorization, the value these definitions take over an infinite field; the added sentences are true (recomputed by hand and confirmed by elaboration), no statement changed, and the file still elaborates at the pins with `sorry` as its only warning. The previous review had no finding; its format note on these definitions is answered, and one format note remains, not blocking. As before, none of the five cited textbooks could be read legally, so the source locators, the scope and the relation to the author's own formalization are left to the human reviewers.

## N01 — `Suggested.lean` carries more than the headline statements

Unchanged from the previous head: its docstring names 14 headline theorems, and the file also admits 35 supporting statements, proves 7 API lemmas, derives 3 corollaries from admitted targets and ends with 14 `#check` lines. All are labelled and nothing misleads; the house form keeps supporting statements in the README only.

## Previous findings

- The previous review, of `382c2d7`, had no finding (no R01).
- Its format note on the two definitions of 1.2 — repaired: "The definitions are meant for a finite `K`; they are written with `Nat.card K` and need no finiteness instance", with the value `1 − X` over an infinite field, in the README and both docstrings.
- Its format note on the size of `Suggested.lean` — not changed: written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 `distinctDegreeRemainder`, infinite `K` (new sentence) | `Nat.card K = 0`, step `i + 1`; `K = ℚ`, `f = X² − 1` | `0^(i+1) = 0`, `X⁰ − X = 1 − X`; `f₁ = (X² − 1)/(X − 1) = X + 1`; scratch `example` under `[Infinite K]` closes by `simp` | sentence true | none |
| 1.2 `distinctDegreeFactor`, infinite `K` (new sentence) | `i ≥ 1`; `i = 0`; `K = ℚ`, `f = X² − 1` | `i ≥ 1`: `0^i = 0`, `gcd(1 − X, f_{i−1})`; `i = 0`: `0⁰ = 1`, `X − X = 0`, `gcd(0, f)` = normalize `f`; `g₁ = X − 1`; both scratch `example`s close by `simp` | true; "for `i ≥ 1`" is needed and present | none |
| 1.2 "The four statements below are for a finite `K`" | elaborated types of the four theorems; `K = ℚ`, `f = X² − 1` | each has `[Finite K]`; over ℚ `g₁ = X − 1` but the degree-1 factors multiply to `X² − 1`, so finiteness is needed | true | none |
| 1.2 factors and remainders, finite `K` (cites the definitions) | `q = 2`, `f = X⁴ + X` | `g₁ = gcd(X² − X, f) = X² + X`, `f₁ = X² + X + 1`, `g₂ = gcd(X⁴ − X, f₁) = X² + X + 1`, `f₂ = 1`; `g₁ g₂ = f` | agrees with the Check | none |

The rows for the untouched statements stand as in the previous review, of `382c2d7`.

- Changed passages read in full: 3 (README 1.2, the two docstrings); statements changed: 0; the two definitions' bodies are unchanged.
- Elaborated signatures compared: the two definitions take `[Field K] [DecidableEq K]` only, as the new sentences say; the four theorems of 1.2 carry `[Finite K]`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FactorizationOfPolynomials/Suggested.lean`: 49 `declaration uses sorry`, no other warning or error; no `set_option`, no sorry'd data.
- Scratch probe: three `example`s under `[Infinite K]` (remainder step, factor at `i + 1`, factor at `0` equal to `normalize f`) all proved by `simp` with the definitions unfolded.
- Dependency check: `depcheck: 49 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the roadmap folder.
- Source locators checked against the text: 0; no sampled target falls in the changed passage, and the passage adds no locator (it keeps von zur Gathen–Gerhard, Algorithm 14.3, p. 381, not readable).
- Pull request text against the head: the Compilation paragraph already says the two definitions of 1.2 take no finiteness instance and that their docstrings give the value over an infinite field; counts (49 admitted, 7 proved, 3 derived, 10 definitions, 2 local copies, 14 `#check`) unchanged and agree.
- Overlaps: no open pull request changes this roadmap, drops an id it cites, or defines one it cites only in a revision.

Overlap check: read PolynomialRemainderSequencesAndResultants, PolynomialsOverFiniteFields, HKZAndSlideReducedBases, PolynomialDecompositionAndRittTheory, GroebnerEliminationAndBezout (open) and ComputationalNumberTheory, GeometryOfNumbersAndQuadraticArithmetic (main), as in the previous review; the change adds no object. Shared objects and owners unchanged: the squarefree part `f / gcd(f, f′)`, owner PolynomialRemainderSequencesAndResultants 4.2; lifting of coprime monic factors modulo `p^k`, owner ComputationalNumberTheory 1.26; `lllCoefficient`, `IsLLLReduced` and the short-vector inequality, owner GeometryOfNumbersAndQuadraticArithmetic 5.1.

Source independence: changed passages only; 3 passages, none comparable with a source (they describe the junk value of `Nat.card` on an infinite type, which no cited book treats, and no source text was readable); largest share von zur Gathen–Gerhard, 37 of 51 citations in the layers; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the layers state the correctness theorems of Berlekamp (1970), Cantor–Zassenhaus (1981), Lenstra–Lenstra–Lovász (1982) and Trager (1976), as the README's references give them; this rests on the README only.

## Not verifiable

- von zur Gathen–Gerhard, *Modern Computer Algebra*, 3rd ed. (Algorithm 14.3 and Theorem 14.4, p. 381, cited in the changed section): no legal copy was readable, as at the previous head.
- The other source locators of the README (Lidl–Niederreiter, Winkler, Pohst–Zassenhaus, Mignotte–Ştefănescu): not readable, as recorded in the previous review; untouched by this change.
- The description's sentence that every locator was read in the cited edition, and its comparison with lean-POLY at commit `be3d095`: not confirmed; the repository was not opened.

Automatic checks set aside as false positives: the rule that a finite field is given by `[Finite K]` and not `[Fintype K]` flagged Layer 2 of `Suggested.lean`; there the instance is forced, because Tau Ceti's `frobeniusFixedSubalgebra` is declared under `[Fintype K]` and 2.1 takes a product over the elements of `K`.

## Source issues

- none

## For the human reviewers

- **Not tested.** No source text was readable: the 51 source citations in the layers (37 into von zur Gathen–Gerhard) are unchecked against the books; wording was not compared, and the arrangement only against that book's chapter titles.
- **Scope.** All five located sources are textbooks; the theorems are those of papers from 1970–1982 (README, References). The subject is the mathematics behind factoring algorithms; the README excludes running times and executable procedures.
- **Licence.** *Prior formalization* says most statements are formalized, many in the same form, in lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, by the pull request's author) at commit `be3d095`; the repository was not opened here.
