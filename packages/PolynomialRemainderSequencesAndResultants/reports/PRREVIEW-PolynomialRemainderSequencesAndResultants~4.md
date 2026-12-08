# Review of PolynomialRemainderSequencesAndResultants (pull request #4757 at aeca0fc)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 51 lines changed since `d88fb81`: the small correction and the two format notes of the previous review are all repaired, the repairs introduce no new problem, and the changed mathematics (the value of `Res_{m,n}(f̄, 0)` in the route of 7.1, the sign relation between Swan's resultant and Mathlib's in 7.2) was recomputed and holds. There are no findings, no small corrections and no format notes. As before, none of the cited texts could be read through a legal route, so no locator was checked against its text; that and four further points are left to the human reviewers.

## Previous findings

The previous report (of `d88fb81`) had no findings; its three remarks are accounted for here.

- C01 — repaired: 4.2 now says "The statement over every field is a target of this roadmap, in prose", with the perfect-field case named by FactorizationOfPolynomials 1.0 and the `p`-th power part and reduction owned there; "Scope and ownership" agrees.
- N01 — repaired: the `*Needs:*` lines of 5.1, 6.2 and 7.1 list the inputs of their corollaries, marked "for the corollaries only", and 7.1 and the Mathlib contract name `Polynomial.resultant_zero_right`.
- N02 — repaired: 7.2 describes Swan's resultant as "for monic `f, g` … the product of `f(βⱼ)` over the roots `βⱼ` of `g`"; the expression with the colliding `b` and `n` is gone from the bullet and from the negative control.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 7.1 route, case `ḡ = 0` (changed) | `m ≥ 1`; `m = 0, n ≥ 1`; Mathlib's statement at the pin | pin: `resultant f 0 m n = 0 ^ m * f.coeff 0 ^ n`; `m ≥ 1`: `0`, `f̄` of degree `m` has a root; `m = 0`: `coeff 0 = lc(f̄) ≠ 0`, value `lc(f̄)ⁿ ≠ 0`, no root | holds; `f̄(0)` is `coeff 0` | none |
| 7.2 sign of Swan's resultant against Mathlib's (changed) | `r = s = 1`; `r = 2, s = 3, a = 2, b = 3` | Mathlib: `a − b`, Swan's product `b − a = (−1)¹(a − b)`; Mathlib `(−1)⁹(8 − 9) = 1`, product of `βⱼ² − 2` over `β³ = 3` is `−(8 − 9) = 1 = (−1)³(8 − 9)`, `(−1)^{rs} = 1` | holds: `(−1)^{rs}(−1)^{(r+1)s} = (−1)ˢ` | none |
| 7.2 negative control (changed) | `X − a`, `X − b` | `(−1)ˢ(a − b) = b − a`; value of `X − a` at the root `b` is `b − a`; Mathlib's resultant is `a − b` | holds | none |
| 4.2 every-field form and its perfect-field case (changed) | `GF(3)`: `X(X+1)³`; perfect field in general | `f′ = (X+1)³`, quotient `X`: the factor with `3 ∤ e`; over a perfect field `P′ ≠ 0`, so `eP′ ≠ 0` iff `p ∤ e` | holds; agrees with FactorizationOfPolynomials 1.0 at its open head | none |

The rows for the untouched statements stand as in the previous review, of `d88fb81`.

- Source locators checked against the text: 0; no cited text was readable (see below). No locator was added or changed by the diff.
- Library declarations opened at the pins: Mathlib `Polynomial.resultant_zero_right`, `Polynomial.exists_mul_add_mul_eq_C_resultant` (`RingTheory/Polynomial/Resultant/Basic.lean`), `Polynomial.flt` (`NumberTheory/FLT/Polynomial.lean`), `MvPolynomial.finSuccEquiv` (`Algebra/MvPolynomial/Equiv.lean`); Tau Ceti `Polynomial.tarskiQuery`, `Polynomial.cauchyIndex_derivative_mul_univ`, `Polynomial.cauchyIndex_derivative` (`Algebra/Polynomial/Sturm/CauchyIndex/Basic.lean`). All exist and say what the README uses them for.
- Cross-roadmap citations resolved: FactorizationOfPolynomials 1.0 at its open head. It names `PolynomialRemainderSequencesAndResultants 4.2` as the owner of the gcd with the derivative over every field, calls its own squarefree part the perfect-field case consumed from 4.2, and keeps the `p`-th power part and the reduction through `p`-th roots. The two texts now agree and the citation runs one way.
- Dependency check: `depcheck: 46 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, 38 `sorry` warnings and nothing else; the added `#check @Polynomial.resultant_zero_right` prints the type quoted in the table. The diff changes no declaration, so no signature was compared again.
- The pull request's text against the head: it states the ownership of 4.2 and Swan's resultant in the words of this head, names `Polynomial.flt` and the Tarski query among the suppliers, and its counts (38 admitted, 8 proved, 12 definitions and the copied `bezout`) are unchanged by the diff; no sentence contradicted, no change left unstated.
- Overlap check: read FactorizationOfPolynomials, RealRootCountingAndIsolation, GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals, RealAlgebraicGeometry (main); shared: the squarefree part over a perfect field, owner this roadmap's 4.2 as the every-field form, with FactorizationOfPolynomials 1.0 naming the perfect-field case and citing 4.2; the Bézout matrix, owner HypergeometricMotives §3.8; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since no cited text could be read through a legal route; largest share von zur Gathen–Gerhard, about 21 of about 57 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again (previous result: independent by the chapter numbers of its locators; its table of contents itself was not read).

Research link: Layer 7 states the trinomial discriminant of Swan (1962), used for the parity of the number of irreducible factors over finite fields; Layer 6 is Basu–Pollack–Roy (2006), Theorem 9.4, behind Hermite-type real root counting; Layer 5 is Mason–Stothers and Davenport's inequality (Lang 2002, Prasolov 2004). Rests on the README's references and "Downstream consumers".

## Not verifiable

- Swan, Lemma 3, p. 1104 (7.2, a changed passage): the journal's page is on a host the sources service does not classify, so the text was not read. That Swan's resultant is the product of `f(βⱼ)` over the roots of `g` for monic `f, g` was therefore not read in the paper; it is the only convention under which the sign `(−1)ˢ` attributed to his Lemma 3 agrees with the recomputed values.
- von zur Gathen–Gerhard, p. 394 and Exercise 14.22 (ii), p. 425 (4.2); Lang, Ch. IV §7, and Prasolov, Theorems 4.3.1 and 4.3.3 (5.1); Basu–Pollack–Roy, Lemma 9.5 (6.2); Cox–Little–O'Shea, Ch. 3 §6 (7.1); Prasolov, Example 1.3.10 (7.2): no legal copy, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited text could be read legally (von zur Gathen–Gerhard has the largest share, about 21 of about 57 locators). No locator or wording was compared with a text, and its table of contents was not opened.
- **Licence.** Swan's 1962 paper appears to be open on the journal's own site, a host the sources service does not classify; a human can confirm and supply it for Lemma 3 and Theorem 2 of 7.2.
- **Licence.** The pull request's "Prior formalization" says the statements and names follow the author's own lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit ee86ee8); the repository was not opened for this review.
- **Scope.** Nine of the ten sources are textbooks or monographs and one is a 1962 article; the subject is classical computer algebra (Euclidean algorithm, squarefree decomposition, resultants, Bézoutian).
- **Scope.** 2.1, Layer 3 and 4.3 state the pseudo-division loop, the extended Euclidean algorithm and Yun's algorithm as recursively defined sequences with identities and no cost statement; whether that is "mathematical background of an algorithm" is a human's call.
