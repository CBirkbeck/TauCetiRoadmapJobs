# Review of GroebnerEliminationAndBezout (pull request #4774 at db20106)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the three lines changed since `f0db72c` found nothing wrong. The one small correction of the previous review is repaired: the open-access citation of 1.2 now says that Eder–Faugère give the criterion with reduction to zero, which is what the cited page states. There is no finding, no small correction and no format note. Left to the human reviewers, as before: five cited texts are behind paywalls, the exact constants of Layer 5 rest on the author's own formalization, and the Fulton link is an archived copy.

## Previous findings

The previous review (of `f0db72c`) had no finding. Its one small correction:

- C01 — repaired: 1.2, lines 190–192, now reads "open access: Eder–Faugère, the text after Definition 2.6 and Theorem 2.8, p. 6, over a field and for finite `G`, with reduction to zero in the place of representations below the lcm".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 criterion below the lcm (the statement the changed citation supports) | `{2, 3}` over `ℚ`; `{x y − 1, y² − 1}` lex `x > y`; `{x − y, y² − 1}` lex `x > y` | `S = 3·2 − 2·3 = 0`, lcm exponent `0`, first disjunct; `S = x − y`, lead `x` divisible by neither `x y` nor `y²`, no representation below `x y²`; `S = x − y³ = (x − y) − y(y² − 1)`, terms `x`, `y³` below `x y²` | true | none |
| 1.2 open-access citation against the text | Eder–Faugère p. 6 | after Definition 2.6: standard representations of every nonzero member of `⟨G⟩` give a Gröbner basis (ederfaugere2014 lines 371–372); Theorem 2.8: S-polynomials reducing to zero, finite `G` (lines 379–380); printed page `6` | the new qualifier is accurate | none |

The rows for all other statements stand as in the previous review, of `f0db72c`: the change touches no statement.

Citations of other roadmaps in the changed section, opened on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (Check) | GroebnerGeometry 1.4 | yes | yes | its Check has the same pair `{x y − 1, y² − 1}` with `S = x − y` and the criterion with remainder `0` |

- Source locators checked against the text: 2 (Eder–Faugère, the text after Definition 2.6 and Theorem 2.8, both on printed p. 6), both correct and both described correctly by the new qualifier.
- Library declarations opened at the pins: 3, those of the *Needs* line of 1.2: `MonomialOrder.IsGroebnerBasis.isRemainder_sPolynomial_zero` and `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero` (Tau Ceti, `TauCeti/RingTheory/MvPolynomial/Groebner/Buchberger.lean`), `MonomialOrder.degree_sPolynomial_lt_sup_degree` (Mathlib, `Mathlib/RingTheory/MvPolynomial/MonomialOrder.lean`); all present. The pins are unchanged (Mathlib `9a422c5`, Tau Ceti `f98bd9c`).
- Cross-roadmap citations resolved: 1 (table above); no citation of the README is unresolved on main or at the open heads, and no open pull request changes this roadmap or drops an id it cites.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against main the pull request changes nothing outside the roadmap folder. The automatic checks all passed.
- Elaboration of `Suggested.lean`: no error, 20 `sorry` warnings and no other warning. The file is unchanged since `f0db72c`.
- Pull request text: the title and the description agree with the head; the change adds a qualifier to one citation and alters nothing they describe (31 named theorems, 20 admitted, 11 proved, the suppliers, the pins).

Overlap check: read GroebnerGeometry, ZeroDimensionalIdeals, MacaulayHilbertFunctions (all on main); as in the previous review, the eventual Hilbert polynomial is GroebnerGeometry 4.9's and is not defined here, the multiplicity of a point is ZeroDimensionalIdeals 2.1's and is consumed in its Tau Ceti form, the Hilbert function is MacaulayHilbertFunctions' and is copied with a citation; the change touches none of these.

Source independence: changed passages only: 1 passage compared with 1 source (Eder–Faugère, p. 6), none shared; largest share Cox–Little–O'Shea IVA, 26 of 58 locators in the layers, whose text could not be read; the change adds, removes or reorders no layer, so the contents were not compared again: independent as in the previous review.

Research link: Layer 5 states degree bounds in the line of Hermann (1926), Dubé (1990), Mayr–Ritscher (2013) and Liang (2020); Layers 4 and 6 are the dimension theorem and Bézout's theorem as in Cox–Little–O'Shea (2015) and Fulton (2008). Rests on the README's references and on Liang's, Aschenbrenner's and Fulton's texts.

## Not verifiable

- Cox–Little–O'Shea, *Ideals, Varieties, and Algorithms* (4th ed.): paywalled; §2.9, Theorem 6, p. 108, cited in the changed sentence, and its other locators were not checked against the text.
- Becker–Weispfenning, *Gröbner Bases*: paywalled; Theorem 5.64, p. 219, cited in the changed sentence, and Lemma 5.66, Theorem 5.68, Proposition 5.70 not checked.
- Cox–Little–O'Shea, *Using Algebraic Geometry*: paywalled; Chapter 3, Theorem (5.5), cited for 6.3, not checked.
- von zur Gathen–Gerhard, *Modern Computer Algebra*: paywalled; §21.7, cited for 5.1, 5.2 and 5.4, not checked.
- Dubé (1990): paywalled; cited by title only, no locator depends on it.
- The exact constants of 5.1 and 5.2 (`D + (m + d + 2)^(4^N)`, `deg f + (d + 2)^(8^n)`): no text read states them; Aschenbrenner's Theorem 3.4 has the shape with `A` and `b` of one degree bound.

## Source issues

- **Error** in ederfaugere2014 at Theorem 2.8, p. 6: the source says a finite `G` inside `I` whose S-polynomials all reduce to zero is a Gröbner basis for `I`; it should be the same statement with the further hypothesis that `G` generates `I`, since the empty set lies in every ideal; affects nothing.

## For the human reviewers

- **Not tested.** Cox–Little–O'Shea IVA carries 26 of the 58 source locators of the layers and could not be read: wording was not compared with it, and the arrangement only through the section numbers the README cites.
- **Scope.** The constants of 5.1–5.4 are those of the author's formalization, which the README names under *Prior formalization*; the open texts state bounds of the same shape (Aschenbrenner, Theorem 3.4) or sharper ones (Liang, Corollaries 38 and 42).
- **Licence.** The README says `Suggested.lean` follows the author's own lean-POLY (Apache-2.0, commit `ee86ee8`); the repository was not opened in this review.
- **Licence.** The Fulton link in the References is an archived copy of the author's University of Michigan page; the page itself did not answer. The book's Third Preface says the author makes the edition available without charge.
