# Review of TotalNonnegativityAndBidiagonalFactorization (pull request #3337 at bfb0370)

**Verdict:** accepted

**Summary.** Accepted: the two findings of the previous review are repaired (Lindström's lemma now rests on NonintersectingPathsAndLGV §1.2, and the triangular test is target 2.7 with its own route), and no stated theorem, Check, example or route step was found false after all fourteen statements and every Check were recomputed. There are four small corrections (a source attribution in 1.3, a parameter count in the route of 2.1, a Cauchy–Binet statement Tau Ceti already has in the form the routes use, and an ambiguous formula in a Check of 2.4) and one format note, none blocking. Two points on outside Lean developments are left to the human reviewers.

## C01 — The source of 1.3 states the Desnanot–Jacobi identity for arbitrary pairs of rows and columns, not only for `i, n` and `j, n`

The source line of 1.3 (README line 141) says the identity "is displayed in the proof of Fomin–Zelevinsky, Lemma 15, for rows and columns `i, n` and `j, n`; the general form and the route are the roadmap's own". Fomin–Zelevinsky display it as their identity (5) for any `1 ≤ i < i' ≤ n` and `1 ≤ j < j' ≤ n` (FZ lines 606–608) and only then specialise to `i' = j' = n` (FZ line 615). What is the roadmap's own is the statement over any commutative ring and the route through Tau Ceti's complementary minor theorem and the generic matrix. Suggested wording: "Source: Fomin–Zelevinsky, identity (5) in the proof of Lemma 15, for real matrices and any `i < i'`, `j < j'`; the statement over a commutative ring and the route are the roadmap's own."

## C02 — In the route of 2.1 the matrix has order `n + 1`, so there are `(n+1)²` parameters and initial minors, not `n²`

2.1 is stated for `Matrix (Fin (n+1)) (Fin (n+1)) ℝ` and the route counts its factors with that `n` (`N = n(n+1) + 1`, line 192), but lines 213–214 then speak of "the map from the `n²` parameters to the `n²` initial minors". With the `n` of 2.1 the count is `2 · n(n+1)/2 + (n+1) = (n+1)²` (4, 9 and 16 parameters and initial minors for orders 2, 3, 4, computed from the definitions). Replace `n²` by `(n+1)²` there; the Summary and the Examples of Layer 2, where `n` is the order, are consistent as they stand.

## C03 — Tau Ceti already has Cauchy–Binet as a sum over subsets, the form the routes of 2.3, 2.6 and 2.7 use

The scope section and the supplier contracts give `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` as the supplier, "from which Cauchy–Binet follows": that lemma sums over all maps `f : ι → m`, and an implementer would have to regroup it by image and permutation to obtain the sum of products of minors that the routes use. The pinned Tau Ceti has that form already: `TauCeti.det_mul_transpose_eq_sum_plucker_mul` (`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`, line 194), `det (X Yᵀ) = ∑ₛ plucker x s * plucker y s` over the `p`-element subsets `s`, where `plucker x s` is the minor of `x` on the columns of `s` in increasing order (line 104). Adding it to "From Tau Ceti" and to the *Needs:* lines that say "Cauchy–Binet" would point the implementer at the statement actually needed; the closure of total nonnegativity under products is still to be proved from it.

## C04 — "Symmetrically for `u`" in the third Check of 2.4 does not determine `u`, and the literal transposed formula is wrong

The Check gives `s = (L₃₁/L₂₁, L₂₁, L₃₂ − L₃₁/L₂₁)` and says "symmetrically for `u`" (line 282). The upper factors along `[1, 0, 1]` multiply to `U₁₂ = u₂`, `U₁₃ = u₂ u₃`, `U₂₃ = u₁ + u₃` (parameters numbered from 1), so `u = (U₂₃ − U₁₃/U₁₂, U₁₂, U₁₃/U₁₂)`: the order is reversed with respect to `s`. With that `u` all 5945 matrices factor as the Check says; with the transposed copy of the formula for `s`, `u = (U₁₃/U₁₂, U₁₂, U₂₃ − U₁₃/U₁₂)`, only 3216 of them do. Writing the formula for `u` out (and `u = (U₂₃, 0, 0)` when `U₁₂ = 0`) removes the ambiguity.

## N01 — The *Needs:* line of 2.6 does not name the `LU` step of its route

The route starts from `A = L U` with `L` unit lower triangular and `U` upper triangular with positive diagonal, obtained from the positive leading principal minors; neither pinned library states this factorization, and the *Needs:* line is silent on it. A clause would do: "the `LU` factorization for nonzero leading principal minors, proved in the route by induction (Mathlib `Matrix.fromBlocks_eq_of_invertible₁₁`)".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: `imaxWord`, `intervalIndex`, `imaxProduct` | `n = 0..4` from the Lean bodies; `decide` in Lean for `n = 0, 3`, length at `n = 4` | `[]`, `[0]`, `[1,0,1]`, `[2,1,2,0,1,2]`, length 10; FZ line 591 gives `(3,2,3,1,2,3)` for order 4 | agrees |
| 1.1 Fekete–Schoenberg | all `4⁹` matrices, entries 1..4, `k = 1,2,3`; `k = 0`; three-term identity on 90 random `(m+1) × m`, `m = 2,3,4` | 909 with minors of order ≤ 2 positive, 597 totally positive, 0 disagreements between the two sides; identity holds | true; C line 278 |
| 1.2 Cryer | invertible TN `3×3`, entries 0..3; `[[0,0],[0,1]]`; `m = 0`, `n = 0` | 5945 matrices, 0 with a nonpositive leading (or principal) minor; control minor 0; empty minor 1 | true; FZ line 602 |
| 1.3 Desnanot–Jacobi | README example; 4452 instances on random integer matrices, orders 2–6; index map in Lean (`decide`, order 4); route signs | `1·2 = 3·1 − 1·1`; all hold; map avoids `i, i'`; Jacobi gives `det A · (… − det A · Δ) = 0` | true; FZ line 608 (C01) |
| 2.1 parametrization | Check values; 49 random positive parameter sets, orders 2–5; initial minors, orders 2–4 | `[[d₀,d₀u],[sd₀,sd₀u+d₁]]` at `(3;5,7;11)` = `[[5,55],[15,172]]`; Vandermonde; Pascal 19 minors in `{1,2,3,5,6}`; all TP; monomials, exponent determinant `−1` | true; FZ lines 328–373, 593 (C02) |
| 2.2 uniqueness | exponent matrix of parameters → initial minors, orders 2, 3, 4; `n = 0` | square `4, 9, 16`, determinant `−1` each, so positive parameters are recovered | true; FZ line 335 |
| 2.3 Whitney density | two `2×2` limits at `ε = 1/7`; the route's iteration on four singular TN `3×3` (ranks 0, 1, 1, 2), `δ = 1/10` | minors `1,1,1,8/7,1/7` and `1/7,1,1/49,2/7,1/49`; `B₃` totally positive in all four | route sound; C line 797, FZ line 419 |
| 2.4 Loewner–Whitney | `[[1,1],[1,1]]`, `[[2,0],[1,3]]`; all 5945; parameter-sum formula on 49 random products and Vandermonde; random zero parameters | det 0 vs `d₀d₁>0`; `s=(1/2), d=(2,3), u=(0)` ✓; 5945 factor (3216 with the transposed `u`); formula = 11; products TN | true; FZ lines 597–642 (C04) |
| 2.5 initial minors | all `4⁹` matrices; `[[1,−1],[0,1]]`; Vandermonde; `n = 0` | initial-minor test selects exactly the 597; control `a₁₂ = −1`; minors `1×5; 1,2,1; 2` | true; FZ line 399 |
| 2.6 test for TN | order 3, entries `{−1,0,1,2}` and `{1,2,3,4}`; the `0/1` control; `P_ε` at `ε = 1/3`, orders 2–4 | 488 and 2562 satisfy the hypotheses, all TN; control: leading minors `0,0,0`, minor `−1`; `P_ε` TN with positive flag minors | true; FZ line 1409 |
| 2.7 triangular test | orders 1–3 entries −2..3; order 4 entries 0..2; the 150 matrices; two controls; `T`, orders 1–6 | `3/6`, `27/216`, `297/46656`, `4/59049`, all TN; 150 of 150 satisfy `L = D T diag(1,M)`, the minor formula and the hypothesis for `M`; `T` minors in `{0,1}` | true; route checked |
| 3.1 duality | all 19530 vectors of length 1–6, entries −2..2 | `S⁺ + S⁻(x̄) = length − 1` always; `S⁺(1,0,1) = 2`, `S⁺(0,0,0) = 2`; C sets `S⁺(0) = n` (line 602) | true for all `x` |
| 3.2 `S⁺(Ax) ≤ S⁻(x)` | Vandermonde, 124 nonzero `x`; 800 random TP pairs, orders 2–5; `x = 0`; `A = 1` | 0 violations; `x = 0`: `n−1 > 0`; identity with `(1,0,1)`: `2 > 0` | true; C line 606 |
| 3.3 `S⁻(Ax) ≤ S⁻(x)` | two `3×3` matrices, all 125 `x`; 800 random TN pairs with zero parameters; `diag(1,−1)`, `(1,1)` | 0 violations; control `1 > 0` | true; C line 614 |
| 4.1 partial Laplace sums | Check matrix; all TN `3×3` with entries 0..2, `l = 0..4`; 800 random TN, orders 2–5; control; reversal symmetry and both signs `ε` of the route by hand | sums `3,1,1 / −2,2,1 / 0,−1,1`, values `2,0,0 / 2,1,0 / 0,1,0`; 2210 matrices, 0 violations; control `−12`, det 13 | true; FV Theorem A(1), lines 185–189 |
| Examples (Layers 1, 2, 4) | principal minors of the 5945; `n = 2` Laplace example | 0 nonpositive principal minors; bracket `a₁₂a₂₁` | true |

- Earlier findings: R01 repaired (*Needs:* lines of 2.1, 2.2, 2.4, 2.5, a supplier subsection and a scope paragraph cite NonintersectingPathsAndLGV §1.2; `det_pathMatrix`, `pathMatrix`, `disjointWeight` read at that roadmap's open head and agree with the contract); R02 repaired (2.7 is a target with a route, cited by 2.6); C01, C02, N01 of that review repaired (Choudhury numbers now those of arXiv v4; 1.3 added; journal added).
- Source locators checked against the text: 20 (FZ: Corollaries 3, 4, Theorems 5, 9, 11, 13, 14, 29, Lemmas 6, 7, 15, identity (5), the formula in the proof of Theorem 14; C: Theorem 2.3, Definition 4.1, Theorems 4.2, 4.3, 5.4, Lemma 5.5; FV: Theorem 2.4, Theorem A, its proof).
- Library declarations opened at the pins: `Matrix.IsTotallyNonneg` and its lemmas (`Determinant/TotallyNonneg.lean:48–109`), `List.signVariations` lemmas (`Data/List/SignVariations.lean:47–79`), `Matrix.adjugate_fin_succ_eq_det_submatrix` (`Adjugate.lean:366`), `Matrix.mvPolynomialX`, `Matrix.det_mvPolynomialX_ne_zero` (`MvPolynomial.lean:33, 70`), `Continuous.matrix_submatrix`, `Continuous.matrix_det` (`Topology/Instances/Matrix.lean:189, 213`), `Matrix.fromBlocks_eq_of_invertible₁₁` (`SchurComplement.lean:49`); Tau Ceti `Matrix.det_mul_det_submatrix_adjugate` (`Determinant/Jacobi.lean:54`), `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` (`Divisibility.lean:183`), `TauCeti.det_mul_transpose_eq_sum_plucker_mul` (`ExteriorPower/Plucker.lean:194`).
- Duplication by object: no total positivity, bidiagonal factorization, `S⁺`, Desnanot–Jacobi, `LU` or Lindström statement in Mathlib or Tau Ceti at the pins (Tau Ceti's `Condensation.lean`, `CornerMinor.lean`, `ComplementaryMinor.lean`, `Data/List/SignVariations.lean`, `PermanencesMinusVariations.lean` opened: different statements).
- Cross-roadmap statements resolved: NonintersectingPathsAndLGV §§1.1–1.2 and scope (open head), ClusterAlgebras Layer 6, EigenvalueAndSingularValueInequalities (Hadamard, Fischer, Koteljanskii), StochasticOrders (variation diminishing outside its scope), all as the README says.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with fourteen `sorry` warnings and nothing else. One-tactic probe (`simp`, `simp` with the definitions unfolded, `rfl`, `aesop`) on a copy: all fourteen stay open. Each elaborated signature was read against its README statement: same generality, no lost binder.
- Automatic checks: all passed at this head; none set aside. Description read against the head: 14 theorems, 8 definitions, supplier and sections as stated.

Overlap check: read OscillationMatricesAndSmallVibrations, NonintersectingPathsAndLGV, FiniteJacobiMatricesAndInverseSpectralProblems, L1MetricsAndTheCutCone; the Lindström–Gessel–Viennot lemma is owned by NonintersectingPathsAndLGV §1.2 and cited here; OscillationMatricesAndSmallVibrations consumes 1.1, 1.2, 2.4, 3.1, 3.2 of this roadmap and owns oscillatory matrices, which this roadmap excludes; nothing else shared. The open heads and main were searched for total nonnegativity, Desnanot–Jacobi, bidiagonal factorization, variation diminishing, Fekete, Gasca–Peña, Loewner–Whitney: no second owner.

Source independence: 20 passages compared with 3 sources (FZ, C, FV), none shared beyond formulas and statements of a dozen words; largest share FZ, 13 of 23 source mentions in the layers; contents compared with FZ (planar networks; theorems of Whitney and Loewner; double wiring diagrams; factorization schemes; double Bruhat cells; oscillatory matrices): independent, Layer 2 takes Theorems 13, 11, 14, 9, 29 in another order with its own routes for 2.3, 2.6, 2.7, and Layers 1, 3, 4 rest on other sources.

Research link: Layer 2 is the parametrization of Fomin–Zelevinsky (2000, Theorems 13, 14) behind double Bruhat cells and cluster algebras; Layer 3 is used by Choudhury (2022) for single-vector tests; 4.1 is Theorem A(1) of Fallat–Vishwakarma (2024). Rests on the sources read.

## Not verifiable

- Pinkus, *Totally Positive Matrices*, Theorems 3.3 and 3.4: not read; cited through Choudhury, whose text attributes them as the README says (C lines 606, 614).
- The outside repositories of the prior-formalization paragraph were not cloned. `Lemma/Matrix/DesnanotJacobi.lean` of math-proof/lemma exists at commit eb705e1; only its first part was read, which does not reach `desnanot_jacobi_general`, so the description of that theorem and the count of `sorry` are unchecked.
- The count "74200 instances" in the third Check of 1.3 depends on an unrecorded random sample; 4452 instances on my own sample all hold.
- FV was read in an OCR extraction of arXiv v4; formulas there are partly garbled, and Theorem A(1) was read with its sign from lines 185–189 together with Remark 2.10.

## Source issues

- **Misprint** in FV at the proof of Theorem A, §5, printed page 15 (arXiv v4): the source says the two displayed sums after the index-row operation run over `i = 1..l` while their summands depend on `k`; it should be a sum over `k = 1..l`; affects nothing.

## For the human reviewers

- Licence: the README (lines 607–610) says implementers "may reuse or adapt" atlas-lean, Apache-2.0 with a notice against use for machine-learning development, and solved-conjectures (MIT), whose proof of 2.7 the README says has the same shape as its route (lines 642–644).
- Licence: `Lemma/Matrix/DesnanotJacobi.lean` of math-proof/lemma, credited for 1.3 (README lines 662–667), carries no licence header in the part read; the repository's licence was not established.
- Reuse: `IsTotallyPos` (`TauCetiRoadmap/TotalNonnegativityAndBidiagonalFactorization/Suggested.lean` line 29) coincides, by the README's account (line 631–632), with `IsStrictlyTotallyPos` of solved-conjectures; both are Mathlib's `Matrix.IsTotallyNonneg` with `<`.
