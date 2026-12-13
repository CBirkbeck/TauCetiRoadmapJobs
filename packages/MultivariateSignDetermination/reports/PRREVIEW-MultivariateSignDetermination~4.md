# Review of MultivariateSignDetermination (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the one small correction of that review, on the pull request's description, is repaired. The title and description were read sentence by sentence against this head and against the changes to the three supplier folders, and none is contradicted or leaves out a change a reader must know of. There are no findings, no small corrections and no format notes. Left for a human: the book carrying all but one of the source locators still could not be read, so the description's statement that its page locators were verified is unconfirmed.

## Previous findings

- C01 — repaired: the description now reads "The adapted-row step and the agreement with the univariate Tarski query have Lean statements in `Suggested.lean`. The README derives the `1 + 2sr` query bound by counting the tests in the induction."

## Verified sound

The pull request's text against this head:

| sentence of the title or description | what the head shows | result |
|---|---|---|
| title, "Add multivariate sign determination roadmap" | folder absent on the base; 3 files, 522 insertions, 0 deletions; 23 headings and 16 declarations added | agrees |
| "at most `1 + 2sr` adaptively selected moments for `s` tests on `r` distinct real points" | Summary and §3.2 of the README, same bound and same meaning of `s`, `r` | agrees |
| "specialize to a supplied monic Gröbner basis and to the univariate power basis" | §§1.2, 4.1 ("supplied finite monic Gröbner basis") and §4.2 (`AdjoinRoot.powerBasis`) | agrees |
| GroebnerGeometry §1.11, division over a commutative ring, terminal remainders | section added at the end of Layer 1 with `R` a commutative ring; one consumer line; no Lean change | agrees |
| ZeroDimensionalIdeals §3.3, arbitrary real closed fields, nonreduced and zero algebra | section added at the end of Layer 3, "The zero algebra and nonreduced algebras are included"; one Lean statement | agrees |
| RealRootCountingAndIsolation §2.4; layer guide, dependencies, scope, references, Lean | section added at the end of Layer 2; each of the five named places changed; `inertia_eq_signVariations_charpoly` added | agrees |
| "§2.2 supplies the split Descartes identity, and §§4.1 and 4.3 supply the univariate comparison" | §2.4 needs §2.2; this README's §4.2 needs §§4.1, 4.3, both on main | agrees |
| "grounded at the roadmap's existing Tau Ceti pin" | the change touches no manifest or toolchain file | agrees |
| "a Lean definition using characteristic-polynomial sign variations" | `MultiplicationTable.tarskiQuery`, body `Var(p) − Var(p ∘ (−X))` for the table matrix's `charpoly` | agrees |
| "all three changed suggested Lean files" | `Suggested.lean` of this roadmap, of RealRootCountingAndIsolation and of ZeroDimensionalIdeals; GroebnerGeometry's is unchanged | agrees |

Adversarial table (the diff changes no statement; statements the description cites):

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| `MultiplicationTable.tarskiQuery` with `tarskiQuery_eq_sum` (§2.2) | `ℚ[x]/(x² − 2)`, basis `(1,x)`, `h = 1` and `h = x` | `h = 1`: matrix `diag(2,4)`, `X² − 6X + 8`, `2 − 0 = 2` = two real points. `h = x`: `[[0,4],[4,0]]`, `X² − 16`, `1 − 1 = 0 = sign(√2) + sign(−√2)` | agree | none |
| the `1 + 2sr` bound (§3.2) | `s = 0`; `r = 0`; `s = 1`, points `−1, 1`, test `x` | `s = 0`: one moment, bound 1. `r = 0`: unit moment 0, bound 1. Third: moments `2, 0, 2`, three used, bound 5; counts `(1,0,1)` | holds | none |

The rows for the untouched statements stand as in the previous review, of `c9802d9`.

- Source locators checked against the text: 0 (no passage changed; the book could not be read, as before).
- Library declarations opened at the pin: Mathlib `Algebra.TensorProduct.liftEquiv` and `liftEquiv_symm_apply` (`Mathlib/RingTheory/TensorProduct/Basic.lean`), the "base-change equivalence" of the description; Tau Ceti `fullMatrix_fin_succ` (`…/SignDetermination/Moments.lean`), `exists_isUnit_fullMatrix_submatrix` (`…/Adapted.lean`), `Polynomial.tarskiQuery` (`…/Defs.lean`), `determineSigns_tarskiQuery` (`…/Recursive.lean`).
- Cross-roadmap citations resolved: 5, as in the previous review (GroebnerGeometry §1.11, ZeroDimensionalIdeals §3.3, RealRootCountingAndIsolation §2.4 at this head; RealRootCountingAndIsolation §§4.1, 4.3 on main); the automatic resolver reports none missing.
- Elaboration: `Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: the three supplier folders only (supplier additions, each with a review of its own); nothing else.
- Overlap check: read ZeroDimensionalIdeals, RealRootCountingAndIsolation, RealAlgebraicGeometry (completed), UniformQuantifierEliminationForRealClosedFields, GroebnerGeometry; weighted trace signature → ZeroDimensionalIdeals §3.3; univariate Hermite matrix and inertia through Descartes → RealRootCountingAndIsolation; univariate recursive sign determination and `Polynomial.tarskiQuery` → RealAlgebraicGeometry (in Tau Ceti), which UniformQuantifierEliminationForRealClosedFields also consumes without restating; adapted rows inside the candidates and the bound → this roadmap; nothing else shared.
- Source independence: changed passages only; 0 passages compared, since no passage changed; largest share Basu–Pollack–Roy, 13 of 14 locators in the References, whose text could not be read; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: The headline targets are the multivariate Hermite signature theorem and the sign determination with `1 + 2sr` Tarski queries of Basu–Pollack–Roy (2006), the algebraic core of quantifier elimination over real closed fields; Cohen–Mahboubi (2012) and Cordwell–Tan–Platzer (2021) are formal precedents. Rests on the README's References.

## Not verifiable

- Basu–Pollack–Roy (2006): every locator of the README into it (Theorem 4.57, §4.6, Proposition 10.59, Algorithms 10.11 and 10.13, Propositions 12.5 and 12.7, Algorithms 12.4–12.5 and 12.7–12.8, with their pages) remains unchecked, as in the previous review; the text was not read this round.
- The description's sentences "The source locators … were checked against their sources" and "Verified the BPR page locators against the 2006 second edition" report the author's own checking and could be neither confirmed nor contradicted.
- Cohen–Mahboubi carries no locator.

No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- Not tested: Basu–Pollack–Roy carries 13 of the 14 locators in `TauCetiRoadmap/MultivariateSignDetermination/README.md` and could not be read; wording and arrangement were not compared with it, and the description's "Verified the BPR page locators" is unconfirmed.
- Scope: the main source is a monograph on algorithms; the README states identities and existence theorems, with the count of moments as its only complexity statement (§3.2, §4.1).
- Licence: none observed; the description says the text and Lean interfaces were drafted with an AI system other than the project's.
