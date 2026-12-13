# Review of MultivariateSignDetermination (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the adapted-row theorem of §3.2 is now stated in `Suggested.lean` on the pinned `fullMatrix`, and the two small corrections and three format notes are repaired as well. The two new Lean statements were recomputed on small instances and neither was found false or closable in one tactic. One small correction remains, on the pull request's description, and it does not block. Left for a human: the book carrying all but one of the source locators, among them the five this change adds, still could not be read.

## C01 — The description says the adapted-row step is stated in the README only; the head also states it, and the univariate query comparison, in Lean

The description reads "The adapted-row induction and its query bound are stated in the README." At this head `TauCetiRoadmap/MultivariateSignDetermination/Suggested.lean` declares `exists_adapted_rows_succ` (the inductive step of §3.2) and `weightedQuery_eq_polynomial_tarskiQuery` (the query half of §4.2), and only the count `1 + 2sr` is left to the README. A reader of the description alone would not look for either statement in the Lean file. A sentence that would be right: "The adapted-row step and the agreement with the univariate Tarski query have Lean statements; the `1 + 2sr` bound, which follows from the former by the count of §3.2, is stated in the README."

## Previous findings

- R01 — repaired: `exists_adapted_rows_succ` is declared after `signMomentMatrix_mulVec`, §3.2 names it, and the docstring says "The `1 + 2sr` query bound follows from the adapted-row refinement as in README §3.2."
- C01 — repaired: `weightedQuery_eq_polynomial_tarskiQuery` states the agreement with `Polynomial.tarskiQuery`; the docstring now confines the missing Hermite matrix to "the matrix comparison of README §4.2".
- C02 — repaired: §3.2 reads "the tensor product of `signMatrix` and the old matrix, with the adjoined coordinate first in each pair, as in `fullMatrix_fin_succ`", which is the order of the pinned lemma.
- N01 — repaired: §§1.1, 2.1, 2.2 name `MultiplicationTable`, `MultiplicationTable.Represents`, `.mulCoords`, `.leftMulMatrix`, `.hermiteMatrix`, `.tarskiQuery` at their prose statements.
- N02 — repaired: §3.1 now takes values in "a linearly ordered commutative ring", the generality of `signMomentMatrix_mulVec`.
- N03 — repaired: §4.1 and the scope say "supplied finite monic Gröbner basis"; §§1.2, 2.1, 3.1, 4.2 carry locators at their claims (not checked against the text, see below).

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | GroebnerGeometry §1.11 | yes, at this head (end of Layer 1) | yes: every maximal division chain by a finite monic Gröbner basis ends at the normal form | since `4a1df4c` only its `ℤ` Check gained "in the same lexicographic order" |
| §2.2 | ZeroDimensionalIdeals §3.3 | yes, at this head (end of Layer 3) | yes: signature of `u ↦ trace(h u²)` over real closed `R` is the signed count of `R`-algebra maps | since `4a1df4c` only a misprinted backtick was fixed |
| §2.2 | RealRootCountingAndIsolation §2.4 | yes, at this head (end of Layer 2) | yes: inertia of a symmetric matrix through `Var(p(X))`, `Var(p(−X))` | statement unchanged since `4a1df4c` |
| §4.2 | RealRootCountingAndIsolation §4.1 | yes, on main | yes: `Her(f, g)` with trace entries in the power basis | — |
| §4.2 | RealRootCountingAndIsolation §4.3 | yes, on main | yes: signature of `Her(f, g)` is `TaQ(g, f)` over a real closed field | — |

Adversarial table (statements the change adds or alters):

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| `exists_adapted_rows_succ` (§3.2) | `s = 1`, old columns `(−),(+)`, rows `0,1`; new columns `(−,−),(0,−),(+,+),(0,+)` | old matrix `[[1,1],[−1,1]]`, det 2; candidate rows `(0,0),(1,0),(0,1),(1,1)` give rank 4 on the four columns | holds | none |
| `exists_adapted_rows_succ`, degenerate | `C' = ∅`; `C = ∅`, `C' ≠ ∅`; `s = 0` | empty matrix is a unit; tail hypothesis fails, vacuous; `[1]` forces one old column, ≤ 3 new columns, rows from invertible `signMatrix` | holds | none |
| §3.2 Kronecker order | pinned `fullMatrix_fin_succ` | `signMatrix ⊗ₖ fullMatrix (Fin n)` along `Fin.consEquiv`, adjoined coordinate first; README now the same; Lean uses `Fin.tail` | agree | none |
| `weightedQuery_eq_polynomial_tarskiQuery` (§4.2) | `p = 1`; `p = x²`, `g = 1`; `p = x²`, `g = x`; `p = x² − 2`, `g = x` | charpoly `1`: 0 = 0 (no root); `X² − 2X`: 1 − 0 = 1 = one distinct root; `X²`: 0 = `sign 0`; `X² − 16`: 1 − 1 = 0 = `1 − 1` | agree | none |
| §3.1 value ring | `CommRing`, `LinearOrder`, `IsStrictOrderedRing` in Lean | README "linearly ordered commutative ring"; sign multiplicative there (no zero divisors) | agree | none |

The rows for the untouched statements stand as in the previous review, of `4a1df4c`.

- Source locators checked against the text: 0 of the 5 added (all in Basu–Pollack–Roy, unreadable); the Cordwell–Tan–Platzer locators are unchanged.
- Library declarations opened at the pin: `fullMatrix`, `signMatrix`, `fullMatrix_fin_succ` (`TauCeti/Geometry/RealAlgebraic/SignDetermination/Moments.lean`), `Polynomial.tarskiQuery`, `Polynomial.tarskiQuery_eq_sum` (`…/SignDetermination/Defs.lean`, distinct roots through `roots.toFinset`), Mathlib `Fin.consEquiv`.
- Cross-roadmap citations resolved: 5 (table above), all at this head or on main.
- Elaboration: `Suggested.lean` gives eight `sorry` warnings and nothing else; no `set_option`, no sorried data. `#check @` of the two new theorems shows every written binder. One-tactic probe on a scratch copy: neither new theorem closes by `simp`, `rfl` or `exact` with the pinned unrestricted adapted-row theorem or `tarskiQuery_eq_sum`.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder since `4a1df4c`: consumer and dependency lines and two wording fixes in the three supplier folders, each reviewed separately; nothing else outside.
- Overlap check: read ZeroDimensionalIdeals, RealRootCountingAndIsolation, RealAlgebraicGeometry (completed), UniformQuantifierEliminationForRealClosedFields, GroebnerGeometry; weighted trace signature → ZeroDimensionalIdeals §3.3; univariate Hermite matrix and inertia through Descartes → RealRootCountingAndIsolation; univariate recursive sign determination → RealAlgebraicGeometry Layer 3; adapted rows inside the candidates and the bound → this roadmap; nothing else shared.
- Source independence: changed passages only; 0 passages compared, since the passages the change adds cite only Basu–Pollack–Roy, whose text could not be read; largest share Basu–Pollack–Roy, 13 of 14 locators in the References; the change adds, removes and reorders no layer, so the arrangement was not compared again.
- Research link: The headline targets are the multivariate Hermite signature theorem and the sign determination with `1 + 2sr` Tarski queries of Basu–Pollack–Roy (2006), the algebraic core of quantifier elimination over real closed fields; Cohen–Mahboubi (2012) and Cordwell–Tan–Platzer (2021) are formal precedents. Rests on the README's References.

## Not verifiable

- Basu–Pollack–Roy (2006), the locators this change adds: Theorem 4.57, pp. 130–131; §4.6, pp. 150–152; Proposition 10.59 at the claim of §3.1; Algorithm 10.13, p. 396; Propositions 12.5 and 12.7, pp. 450–451. The DOI belongs to a paywalled publisher and the copy on an author's page timed out again; the numbers, the pages and what each supports are unchecked, as are the locators carried from the previous head.
- Cordwell–Tan–Platzer was read in its arXiv version (v2) in the previous review, not the ITP proceedings the README cites.
- Cohen–Mahboubi carries no locator.

No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- Not tested: Basu–Pollack–Roy carries 13 of the 14 locators in `TauCetiRoadmap/MultivariateSignDetermination/README.md` and could not be read; wording and arrangement were not compared with it, and the description's "Verified the BPR page locators" is unconfirmed.
- Scope: the main source is a monograph on algorithms; the README states identities and existence theorems, with the count of moments as its only complexity statement (§3.2, §4.1).
- Licence: none observed; the description says the text and Lean interfaces were drafted with an AI system other than the project's.
