# Review of RealRootCountingAndIsolation (pull request #5534 at 5c5bd4f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 69 changed lines since `4bff01e`. The new section 2.4 (matrix signatures through Descartes), its lines in the layer guide, the scope, the supplier contracts and the references were checked; the formulas for the three indices and the three Checks were recomputed and are true, and the proof route is sound. Changes are needed for one finding: the third paragraph of 2.4 plans an executable procedure rather than a statement. There are one small correction (a Tau Ceti declaration cited that the pinned Tau Ceti does not have) and two format notes; the one new source locator could not be read and is left to the human reviewers.

## R01 (P2) — The third paragraph of 2.4 asks for an executable implementation, which a roadmap does not plan

Section 2.4, lines 247–254, reads "Give an executable implementation over `K` using exact field operations and decidable comparisons. Compute the descending list of coefficients …" and closes with "This is the ordered-field implementation of Basu–Pollack–Roy, Algorithm 8.18". A roadmap states mathematics; the mathematical background of an algorithm is welcome, a procedure to implement is not, and an implementer cannot tell from this paragraph which theorem is the target.

The mathematics in the paragraph is correct and is one statement. With `p = ∑ c_k X^(N−k)`: `c₀ = 1` and `k c_k = −∑_{i=1}^k c_(k−i) tr(H^i)` for `1 ≤ k ≤ N`; this is `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean`, for every commutative ring and every `r`), since the coefficient of `X^r` in `det(1 − X H)` is `c_r`. I recomputed it on `diag(2, −1, 0, 0)`: traces `1, 5, 7, 17` give `c = 1, −1, −2, 0, 0`. As `k` is invertible in `K`, the indices are functions of `tr(H), …, tr(H^N)`.

The smallest change keeps all of this as a statement, for example: "Prove the trace form: the coefficients `c₀, …, c_N` of `p` in descending order satisfy `c₀ = 1` and `k c_k = −∑_{i=1}^k c_(k−i) tr(H^i)` for `1 ≤ k ≤ N` (Tau Ceti's `Matrix.mul_coeff_charpolyRev_eq_neg_sum`; `k` is invertible in `K`), so the three indices are `Var(c₀, …, c_N)`, `Var` of the list with the entry of degree `j` multiplied by `(−1)^j`, and the number of trailing zeros of `c₀, …, c_N`, all determined by `tr(H), …, tr(H^N)` in `K`. Basu–Pollack–Roy's Algorithm 8.18 computes the signature this way." The layer guide ("uses it to compute matrix signatures"), the scope sentence ("computation of matrix signatures") and the description's "specifies executable matrix signatures" then say "expresses" or "determines" instead.

## C01 — 2.4 cites the exact Descartes count as a Tau Ceti declaration, but the pinned Tau Ceti does not have it; it is this roadmap's own target of 2.2

The proof route (line 243), the `*Needs:*` line (line 261) and the new entry under "From Tau Ceti" (lines 1062–1064) name `Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree` in `TauCeti/Algebra/Polynomial/RuleOfSigns/Reflection.lean`. At the pin of this branch and of `main` (Tau Ceti `f98bd9c`) there is no directory `TauCeti/Algebra/Polynomial/RuleOfSigns/` and the name occurs nowhere; the file entered Tau Ceti's main branch on 2026-12-11, after the pin. A reader who opens the pinned library finds nothing, while section 2.2 of this README states the same theorem as its own target and `Suggested.lean` carries it with `sorry` (line 176).

The smallest change: cite "2.2 (equality for split polynomials)" in the route and in `*Needs:*`, and leave the "From Tau Ceti" entry out until the pin has the file. When the pin moves, 2.2 names the declaration on a line `*In Tau Ceti:*` and 2.4 keeps citing 2.2. The other library names of 2.4 are at the pin (listed under the collapsed checks).

## N01 — The printed page of Algorithm 8.18 is missing

Every other Basu–Pollack–Roy locator in the references carries its printed page; the new one (line 1154, and line 254) gives the algorithm number alone. Adding the page of the 2006 edition would let a reader confirm that the number is that edition's and not the posted version's.

## N02 — 2.4 has no statement in `Suggested.lean`, although its formula is statable at the pins

The formula of the first paragraph elaborates against the pinned Mathlib alone (a strictly monotone `φ : K →+* R`, `H.IsSymm`, `sigPos (H.map φ).toQuadraticForm' = H.charpoly.signVariations`, the same with `sigNeg` and `H.charpoly.comp (-X)`, and `finrank` of the kernel equal to `H.charpoly.natTrailingDegree`). It is the statement the new consumer cites, so the author may wish to add it; the README does not list it among its headline theorems, so this is a suggestion only.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 indices `(Var p(X), Var p(−X), ord₀ p)` | `N = 0`; `[0]`; `[−3]`; `[[1,2],[2,1]]`; `[[2,1],[1,2]]` | `p = 1`: `(0,0,0)`; `X`: `(0,0,1)`; `X+3`, `−X+3`: `(0,1,0)`; `X²−2X−3`: `(1,1,0)`, eigenvalues `3, −1`; `X²−4X+3`: `(2,0,0)`, eigenvalues `3, 1` | true | none |
| 2.4, symmetry is needed | `[[0,1],[−1,0]]` | `p = X² + 1`: `Var = 0, 0`, `ord₀ = 0`, sum `0 ≠ 2`; the statement assumes `H` symmetric | true as stated | none |
| 2.4 Check `[[0,1],[1,0]]` | charpoly, traces | `X² − 1` (also proved by `simp` and `ring` at the pin); `tr H = 0`, `tr H² = 2`, `c = 1, 0, −1`; `(1,1,0)` | true | none |
| 2.4 Check `diag(2, −1, 0, 0)` | charpoly, traces | `(X−2)(X+1)X² = X⁴ − X³ − 2X²`; traces `1, 5, 7, 17` give `c = 1, −1, −2, 0, 0`; `p(−X) = X⁴ + X³ − 2X²`; `(1,1,2)` | true | none |
| 2.4 Check, empty matrix | `N = 0` | list `[1]`, `Var = 0`, no trailing zero; `(0,0,0)` | true | none |
| 2.4 recurrence against `Matrix.mul_coeff_charpolyRev_eq_neg_sum` | `r = 1, 2`; index shift | `c₁ = −tr H`; `2c₂ = (tr H)² − tr H²`; library sum over `j < r` of `c_(r−(j+1)) tr(H^(j+1))` is the README's sum over `i = j + 1` | agrees | R01 (form only) |
| 2.4 reflection of the list | entry of degree `j` times `(−1)^j` | coefficients of `p(−X)`; indexing by `k = N − j` instead changes all signs by `(−1)^N`, `Var` unchanged | true | none |
| 2.4 route: real eigenvalue, real eigenvector | `v* H v = λ v* v` over `R[i]` | left side fixed by conjugation, `v* v = ∑ (aᵢ² + bᵢ²) > 0` in a real closed field; `H Re v = λ Re v`, `H Im v = λ Im v`, one nonzero | sound | none |
| 2.4 independence of the real closed extension | sign of coefficients under a strictly monotone embedding | `Var` and `ord₀` are computed from signs in `K`; zeros stay zeros | true | none |
| 2.2 equality for split polynomials, as 2.4 uses it | `p` and `p(−X)` for symmetric `H` over `R` | both have `N` roots; positive roots of `p(−X)` are the negative roots of `p` | covers the use | C01 (citation) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | no other roadmap (Mathlib and Tau Ceti only) | — | — | the library names are checked below |

- Source locators checked against the text: 0; the change adds one (Algorithm 8.18), unreadable. Of the seeded sample only 2.4 lies in changed or affected text; 2.3 and the other thirteen targets are untouched.
- Library declarations opened at the pins: `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean`), `TauCeti.RealClosure.exists_realClosure` (`TauCeti/FieldTheory/RealClosure/Basic.lean`), `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra` (`TauCeti/FieldTheory/RealClosure/AlgebraicClosed.lean`), `QuadraticForm.sigPos_of_equiv_weightedSumSquares` and `QuadraticForm.sigNeg_of_equiv_weightedSumSquares` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `sigPos`, `sigNeg`, `Matrix.toQuadraticForm'`, `Matrix.charpoly`: all present. `Polynomial.signVariations_eq_countP_pos_of_card_roots_eq_natDegree`: absent at the pin (C01); read on Tau Ceti's main branch, where it is stated for `f.roots.card = f.natDegree` over an ordered domain.
- Duplication by object: no file of the pinned Mathlib or Tau Ceti mentions both `sigPos` and `charpoly`; Mathlib's spectral theorem is for `RCLike` fields only; no roadmap on main or at an open head states the signature of a symmetric matrix from its characteristic polynomial or orthogonal diagonalization over a real closed field.
- Record: 7 layers at the merge base and at the head, none removed or retitled; one heading added (2.4, the next free id of Layer 2, before its Dependencies); no Lean declaration removed, added or restated.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 41 `sorry` warnings, no error, no other warning. The file is unchanged since the merge base, so the one-tactic probe and the `#check` comparison of the previous review stand. A trial statement of 2.4 (N02) elaborates with `sorry` as its only warning.
- The pull request's text: the description names §2.4 as a supplier edit and says the survey read Tau Ceti's main at a commit later than the pin; the two sentences the repairs touch are named in R01 and C01. Outside the folder the pull request changes only its own GroebnerGeometry and MultivariateSignDetermination folders.
- Previous review (of the pull request that added the roadmap): accepted with no finding, so nothing was owed.

Overlap check: read PolynomialRemainderSequencesAndResultants (§6.2 owns the signature of the Bézout matrix, not of a general symmetric matrix), RealSurfacePeriodIndex (§0.4 owns the signature of a nondegenerate form at an ordering and its agreement with every real closure; 2.4 only draws the same invariance as a corollary of its formula, degenerate matrices included), and searched UniformQuantifierEliminationForRealClosedFields, PositivstellensatzAndHilbertSeventeenth, PositiveOperatorsAndMuntzTheorems and RealAlgebraicGeometry by object through the roadmaps search; the matrix signature through the characteristic polynomial is owned here alone; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because Basu–Pollack–Roy, the only source the change cites, could not be read; largest share Basu–Pollack–Roy, as before; the change adds, removes and reorders no layer, so the arrangement was not compared: not established as independent, no dependence seen.

Research link: 2.4 is the signature step of Basu–Pollack–Roy's (2006) sign determination, which the new MultivariateSignDetermination roadmap of this pull request consumes; Layers 4–7 state Hermite's root count and the correctness of Descartes and continued-fraction root isolation (Basu–Pollack–Roy 2006; Mignotte 1992). This rests on the README's references; the texts were not read.

## Not verifiable

- Basu–Pollack–Roy, Algorithm 8.18 (that it is the signature through Descartes, and its number in the 2006 edition): the copy on M.-F. Roy's own page timed out twice, and no other legal copy is cached.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy carries the largest share of the locators and the only one the change adds (Algorithm 8.18, README line 254); its text could not be read, so wording and the algorithm's number were not compared.
- **Scope.** Section 2.4 and the description ask for an executable computation of signatures (README lines 247–254), on behalf of MultivariateSignDetermination in the same pull request; R01 asks for a statement instead. Whether roadmaps may plan executable procedures is a project decision.
