# Review of RealRootCountingAndIsolation (pull request #5534 at 4a1df4c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `5c5bd4f`. The one finding of the previous review is repaired: the third paragraph of 2.4 is now a statement (the three indices are determined by `tr(H), …, tr(H^N)`), and its recurrence and the new Lean statement `inertia_eq_signVariations_charpoly` were recomputed and are true; the small correction and both format notes are repaired as well. Accepted, with no finding, no small correction and one format note, not blocking. The two Basu–Pollack–Roy locators the change adds could not be read and are left to the human reviewers.

## N01 — The Dependencies of Layer 2 do not name everything 2.4 rests on

The closing paragraph of Layer 2 (line 269) gained "ordered real closures" but not the three other inputs of 2.4's `*Needs:*` line: Mathlib's characteristic polynomial and signatures of quadratic forms, Tau Ceti's algebraic closedness of `R[i]`, and Tau Ceti's Newton identities. A clause naming them would make the paragraph agree with the section.

## Previous findings

- R01 — repaired: "The three indices are determined by `tr(H), …, tr(H^N)` in `K`. Indeed, the descending coefficients … satisfy `c₀ = 1` and `k c_k = −∑_{i=1}^k c_(k−i) tr(H^i)`"; the layer guide says "express", the scope "the formulas for matrix signatures".
- C01 — repaired: the route reads "Apply the split equality of §2.2 to the characteristic polynomial and its reflection", `*Needs:*` opens with "§2.2", and the "From Tau Ceti" entry for the absent declaration is gone.
- N01 — repaired, not confirmed against the text: "Basu–Pollack–Roy, Proposition 8.20, p. 300, and Algorithm 8.18, p. 301", in 2.4 and in the references.
- N02 — repaired: `inertia_eq_signVariations_charpoly` is stated in `Suggested.lean` under a docstring headed 2.4 and named in the first paragraph of 2.4 and in the module docstring.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `inertia_eq_signVariations_charpoly` (2.4, Lean) | `N = 0`; `[[0,1],[1,0]]`; `diag(2,−1,0,0)`; `[0]`; `[−3]` over `ℚ → ℝ` | `p = 1`: `(0,0,0)`, `finrank ker = 0`; `X²−1`: `(1,1,0)`, form `2xy`; `X⁴−X³−2X²`, `p(−X) = X⁴+X³−2X²`: `(1,1,2)`; `X`: `(0,0,1)`; `X+3`: `(0,1,0)` | true | none |
| same, hypotheses | `[[0,1],[−1,0]]`; a non-monotone `ι` | `X²+1`: `0 + 0 + 0 ≠ 2`, excluded by `hH : H.IsSymm`; `hι : StrictMono ι` is in the signature, so signs of coefficients in `K` are those in `R` | true as stated | none |
| same, README against Lean | elaborated type | `sigPos`, `sigNeg` of `(H.map ι).toQuadraticForm'`; `Var` of `H.charpoly` and of `H.charpoly.comp (−X)` over `K`; `finrank` of `ker (H.map ι).mulVecLin` (radical of the form, as `H` is symmetric) `= natTrailingDegree`; all binders explicit, none lost | agree | none |
| 2.4, trace form | `diag(2,−1,0,0)`; `[[0,1],[1,0]]`; `N = 0` | traces `1, 5, 7, 17` give `c = 1, −1, −2, 0, 0`: `Var = 1`, reflected list `1, 1, −2, 0, 0`: `Var = 1`, two trailing zeros; traces `0, 2` give `1, 0, −1`: `(1,1,0)`; list `[1]`: `(0,0,0)` | true | none |
| 2.4 recurrence against `Matrix.mul_coeff_charpolyRev_eq_neg_sum` | `r = 1, 2`; `k` invertible | `c₁ = −tr H`; `2c₂ = (tr H)² − tr H²`; the library's sum over `j < r` of `c_(r−(j+1)) tr(H^(j+1))` is the README's with `i = j + 1`; an ordered field has characteristic `0` | agrees | none |
| 2.2 split equality as 2.4 uses it | `p`, `p(−X)` for symmetric `H` over `R` | both have `N` roots after diagonalization; hypothesis `card roots = natDegree` over an ordered domain covers it; positive roots of `p(−X)` are the negative roots of `p` | covers the use | none |

The rows of the previous review for untouched statements stand as in that review, of `5c5bd4f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | no other roadmap (its own §2.2, Mathlib and Tau Ceti only) | — | — | §2.2 states the split equality with the hypothesis used |

- Source locators checked against the text: 0; the change adds two (Proposition 8.20, p. 300; Algorithm 8.18, p. 301), unreadable. Of the seeded sample, 2.4 is changed and 2.2 is newly cited by it; the other thirteen targets are untouched.
- Library declarations opened at the pins: `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean`, every commutative ring), `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`, `TauCeti.RealClosure.exists_realClosure`, `QuadraticForm.sigPos`, `QuadraticForm.sigNeg` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `Matrix.toQuadraticForm'` (`Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`): present. No directory `TauCeti/Algebra/Polynomial/RuleOfSigns/` at the pin, and the README no longer cites it.
- Cross-roadmap citations resolved: MultivariateSignDetermination §2.2's use of §2.4 (`Var(p(X)) − Var(p(−X))` over `K`, independence of the real closed extension) is what 2.4 states.
- Duplication by object: no roadmap on main or at an open head, and no file of the pinned Mathlib or Tau Ceti, states the inertia of a symmetric matrix through its characteristic polynomial; the new Lean name occurs nowhere else.
- Record: 7 layers at the merge base and at the head, none removed or retitled; one heading (2.4) and one Lean declaration added, none removed or restated.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 42 `sorry` warnings (41 before, plus the new theorem), no error, no other warning. One-tactic probe of the new theorem: `simp` makes no progress, `rfl`, `exact?` and `aesop` fail; it is not padding.
- The pull request's text: the paragraph on §2.4 ("states the matrix inertia identities through Descartes' rule and their trace-coefficient form … §2.2 supplies the split Descartes identity") and "grounded at the roadmap's existing Tau Ceti pin" agree with this head; nothing to correct. Outside the folder the pull request changes only its own GroebnerGeometry, MultivariateSignDetermination and ZeroDimensionalIdeals folders.

Overlap check: read PolynomialRemainderSequencesAndResultants (§6.2 owns the signature of the Bézout matrix, not of a general symmetric matrix), RealSurfacePeriodIndex (§0.4 owns the signature of a nondegenerate form at an ordering) and RealAlgebraicGeometry, and searched the open roadmaps by object; the matrix inertia through the characteristic polynomial is owned here alone; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because Basu–Pollack–Roy, the only source the change cites, could not be read; largest share Basu–Pollack–Roy, as before; the change adds, removes and reorders no layer, so the arrangement was not compared: not established as independent, no dependence seen.

Research link: 2.4 is the signature step of Basu–Pollack–Roy's (2006) sign determination, which the new MultivariateSignDetermination roadmap of this pull request consumes; Layers 4–7 state Hermite's root count and the correctness of Descartes and continued-fraction root isolation (Basu–Pollack–Roy 2006; Mignotte 1992). This rests on the README's references; the texts were not read.

## Not verifiable

- Basu–Pollack–Roy, Proposition 8.20, p. 300, and Algorithm 8.18, p. 301 (that they carry the signature through the characteristic polynomial, and their numbers and pages in the 2006 edition): the publisher's page is paywalled and the copy on M.-F. Roy's own page timed out twice.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy carries the largest share of the locators and the two the change adds (Proposition 8.20, p. 300; Algorithm 8.18, p. 301; README line 253). Its text could not be read; the description says the author checked the pages against the 2006 edition.
