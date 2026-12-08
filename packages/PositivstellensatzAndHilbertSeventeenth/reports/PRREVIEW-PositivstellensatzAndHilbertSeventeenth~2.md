# Review of PositivstellensatzAndHilbertSeventeenth (pull request #4776 at 5835e6c)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 133 lines changed since `c1d51b4`: the previous report had no finding, and all four of its small corrections and both format notes are repaired without a new problem. The new locators into the paper of Pfister and Scheiderer agree with its arXiv text, the newly named supplier resolves at its open head, and `Suggested.lean` elaborates with `sorry` as its only warning. One small correction and no format note remain, not blocking. The four books that carry almost every locator still could not be read, which is left to the human reviewers.

## C01 — The locator of 7.2 says "for binary forms over `ℝ`" where the source has forms of degrees 2, 3 and 4

In the quartic decomposition of 7.2 (README line 687, and the docstring of `Polynomial.exists_quartic_decomposition`) the statement puts no degree condition on `p₃` and `p₄`, and the citation reads "§§2.1–2.3, pp. 6–7, with the same `l₁, l₂, h₁, h₂`, for binary forms over `ℝ`". In §2.1 of the paper the three coefficients are binary forms of degrees 2, 3 and 4 (PS10 lines 253–259), so a reader who opens the source finds a narrower statement than the citation suggests. The statement here is still supported: the README's route uses the norm form for a nonnegative polynomial of any degree (Proposition 1.1 (a)) and never the degrees of `p₃`, `p₄`. Write "for binary forms of degrees 2, 3, 4 over `ℝ`; the route here is over every ordered real closed field and for all degrees of `p₃`, `p₄`".

## Previous findings

- none: the previous report (of `c1d51b4`) had no finding. Its small corrections and format notes at this head:
- C01 (supplier of Layer 6 not named) — repaired: README lines 587, 592, 615, 939, 1059 and two docstrings now name MultivariateMomentProblemsAndPositivstellensatze; the dependency check sees the edge and reports no problem.
- C02 ("they are not targets") — repaired: "Ten are targets whose proofs are given, to be moved to Tau Ceti as they stand … Four hold by unfolding a definition and are sanity checks of the definitions"; the lists count 10 and 4.
- C03 (locators of 7.2 and 7.3) — repaired: 7.2 cites §§2.1–2.3 and Proposition 1.1 (a), 7.3 cites Proposition 2.4, by the arXiv version's numbers; "no statement here rests on it" is gone. One wording point remains (C01 above).
- C04 (description placed 7.1 in Layer 8) — repaired: "Section 7.1 and Layer 8 at `R = ℝ` contain statements of NonnegativePolynomialsAndSumsOfSquares".
- N01 (binder name used twice) — repaired: the hypotheses are `hp₂`, `hp₄`.
- N02 (two statements without locator) — repaired: 7.1 "derived here, by the route below, and cites no source"; 8.2 "derived here from §4.1 of NonnegativePolynomialsAndSumsOfSquares".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 `Polynomial.exists_quartic_decomposition` (binders renamed, locator added) | `p = (t²+1, 2t, 1)`; formulas for `h₁, h₂` against the source | `4p₂p₄−p₃² = 4`, `η = −2`, `ξ = 0`: `h₁ = (2t²+2)/(2t²+2) = 1`, `h₂ = 0`; `η = +2` gives a non-polynomial, hence the sign change. Same `h₁, h₂` as PS10 line 285 | holds; elaborated type unchanged | C01 (wording of the locator) |
| 7.2 norm form (new prose bullet) | `q = t²+1`, `p₂ = t²+2` | `q − p₂/2 = t²/2`, so `q = (t/√2)² + p₂(1/√2)²`; source: Proposition 1.1 (a), printed p. 5 | holds | none |
| 7.3 `exists_eq_sum_three_sq_of_eval_eq_zero` (locator added) | `x²y²+y²z²+z²x²` at `(0,0,1)` | `p₂ = x²+y²`, `p₃ = 0`, `p₄ = x²y²`; three monomial squares; source: Proposition 2.4, printed p. 7, attributed to its reference [4] (PS10 lines 107–110, 1086) | holds | none |
| Supplier contract, §3.2 of MultivariateMomentProblemsAndPositivstellensatze (reworded) | text at its open head; `T(g)` | its §3.2: Archimedean quadratic module or preprime, positive under every character nonnegative on `Q` ⇒ in `Q`; `T(g)` is both | same statement | none |
| `IsArchimedeanCone` (docstring names the supplier) | body against the supplier's `Suggested.lean` | both: `∀ a : A, ∃ c : ℝ, algebraMap ℝ A c - a ∈ Q` | same object | none |
| Proved API, 10 + 4 + 1 (reclassified) | count of the two lists; the four "by unfolding" proofs | 10 and 4 names, 14 in all; one `simp` and three one-term proofs, as the text says | consistent | none |

The rows for the untouched statements stand as in the previous review, of `c1d51b4`.

- Source locators checked against the text: 5, all in Pfister–Scheiderer, arXiv:1009.3144v1 (Proposition 1.1 (a) on printed p. 5; Corollary 1.2 on p. 6; §2.1 on p. 6 and §§2.2–2.3 on p. 7; Proposition 2.4 on p. 7; the attribution to reference [4]). All agree. Locators into the four books: 0, as before.
- Library declarations opened at the pin: none new; the diff changes no library name.
- Cross-roadmap citations resolved: 4 (MultivariateMomentProblemsAndPositivstellensatze §1.1, §1.2, §3.2 at its open head, a new roadmap not on main; NonnegativePolynomialsAndSumsOfSquares §4.1 on main).
- Dependency check: `depcheck: 47 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no error. The elaborated type of the one declaration whose signature changed was compared with 7.2: only hypothesis names differ.
- Automatic checks: all passed at this head. No file changed outside the roadmap folder.
- Pull request text read against this head: it names the supplier, the arXiv locators, the 10 + 4 split and the corrected sentence on 7.1; no sentence is contradicted.

Overlap check: read MultivariateMomentProblemsAndPositivstellensatze (§1.1, §1.2, §3.2 again at its head); UniformQuantifierEliminationForRealClosedFields, NonnegativePolynomialsAndSumsOfSquares, RealSurfacePeriodIndex and QuadraticFormInvariantsPartII as in the previous review, the change not bearing on them; owners unchanged: Schmüdgen's theorem here, the Archimedean property and the representation theorem with the moment roadmap; no object has two owners.

Source independence: changed passages only: 4 passages compared with 1 source (Pfister–Scheiderer), none shared (the formulas for `h₁`, `h₂` are forced by the mathematics); largest share Bochnak–Coste–Roy, text and contents page not readable; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The Positivstellensatz and Schmüdgen's theorem are what the moment-problem literature builds on (Schmüdgen 2017, as the roadmap on multivariate moment problems states in its *Beyond this roadmap*); Pfister's bound and Cassels–Pfister belong to the algebraic theory of quadratic forms. Rests on the README and that roadmap's text.

## Not verifiable

- Bochnak–Coste–Roy 1998, Marshall 2008, Prestel–Delzell 2001, Prasolov 2004: no legal copy readable, as in the previous review; the change touches none of their locators.
- Pfister–Scheiderer: only the arXiv version was read; the README now cites that version and does not claim the published numbering.
- The description's sentence that every locator of the four books was checked against local copies.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bochnak–Coste–Roy carries 53 of the 82 source mentions; neither its text nor its contents page could be read, so wording and arrangement were compared only through the section numbers in the README's locators.
- **Licence.** The README says most of Layers 2–8 are formalized in the author's own repository lean-POLY (Apache-2.0 per its page); the Lean statements here were not compared with it name by name.
- **Not tested.** Marshall, Prestel–Delzell and Prasolov could not be read either; every page number and theorem number into them rests on the author's statement.
