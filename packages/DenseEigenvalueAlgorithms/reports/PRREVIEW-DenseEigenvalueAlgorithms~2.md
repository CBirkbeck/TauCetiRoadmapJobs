# Review of DenseEigenvalueAlgorithms (pull request #3258 at 8cdf39e)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 79 lines changed since `77ff50d`, and the changed passages (the route and supplier contract of the singular value decomposition in 2.1, the rank statement now proved, the singular Check of 4.3, the last negative control of 5.2, the module docstring) are mathematically correct and agree with the pinned libraries. The previous report had no findings; its four small corrections and two format notes are all repaired. One small correction remains (the scope list of inputs still names only the square decomposition), not blocking. The unreadable book sources and the stated reuse of the author's own formalisation remain for the human reviewers.

## C01 — The "Inputs, not restated" list of the scope still names only the square singular value decomposition

In "Scope and ownership", the Tau Ceti bullet (README lines 641–643) lists "the square singular value decomposition, the invariance of singular values under unitary factors and the two-sided unitary orbit classification, …". The overview, the guide, the route of 2.1 and "From Tau Ceti" now all say that 2.1 reads its matrix form off Tau Ceti's rectangular factorization of linear maps and that the rank comes from `Matrix.rank_eq_finrank_range_toEuclideanLin`; this one list was left as it was, so a reader of the scope alone is still told that less is consumed than is. Adding "the singular value factorization of linear maps, square or rectangular" and "the rank through `toEuclideanLin`" to the bullet brings it into line with the supplier contract.

## Previous findings

The previous report (of `77ff50d`) had no findings (R); its small corrections and format notes are accounted for here.

- C01 (rank follows from the libraries) — repaired: `rank_eq_card_support_singularValues` is proved by the two rewrites, listed as a proved Check in the README (line 215) and in the module docstring; the file elaborates.
- C02 (rectangular factorization in Tau Ceti) — repaired: the route of 2.1 and "From Tau Ceti" name `LinearMap.exists_linearIsometryEquiv_eq_comp_toLin_comp` and item MAJ-B17, and say 2.1 owns the matrix form; one scope bullet lags (C01 above).
- C03 (constant in the singular Check of 4.3) — repaired: "holds with `C = √2`, the value needed at `k = 0`", with `Σ₀ = diag(1, −1)` and both norms given; recomputed below.
- C04 (ConditioningAndPerturbation is on main) — repaired: the description reads "ConditioningAndPerturbation, Layers 3–4 (on main)", and the README scope links it.
- N01 (negative control of 5.2) — repaired: "for the factorizations with first column `e₀` the step has last row `(0, ±0.5, 1.5)`"; recomputed below.
- N02 (docstring on unstated headlines) — repaired: the docstring separates the flag convergence of 3.3 (no carrier at the pins) from three corollaries kept in prose, each with its one-clause reason.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1 rank, now proved | `[[1,2],[2,4],[0,0]]`; `[[1,0,1]]`; zero matrix | rank 1, singular values `5, 0`, support 1; rank 1, `σ₀ = √2`, support 1; `0 = 0`. Proof elaborates. | sound |
| 2.1 SVD, new route | `A` of shape `m × n`, `E = 𝕜ⁿ`, `F = 𝕜ᵐ`, standard bases | Tau Ceti's `D` has matrix `if j = i then σᵢ else 0`, rows over `Fin m`: equals `rectDiagonal` of the singular values; `A = U D V` gives `Uᴴ A Vᴴ = D` | sound |
| 4.3 singular Check | `A = [[1,1],[1,1]]`, `Q₀ = [[1,1],[1,−1]]/√2`, `Σ₀ = diag(1,−1)` | `Σ₀ − Q₀`: trace 0, det `−(2 − √2)`, norm `√(2 − √2) ≈ 0.765`; `[[−1,1],[1,1]]`: trace 0, det −2, norm `√2`; so `C = √2` at `k = 0` | sound |
| 5.2 negative control | `H − I = [[0,1,0],[0,1,1],[0,1,2]]`, `q₀ = e₀` | `q₁ = ±(0,1,1)/√2`, `r₁₁ = ±√2`, residual `(0,−0.5,0.5)`, `r₂₂ = ±1/√2`; last row of `R Q + I` is `(0, ±0.5, 1.5)` | sound |

The rows for the statements the change does not touch stand as in the previous review, of `77ff50d`.

- Source locators checked against the cited texts: 0 (the changed passages cite [HJ], [TB], [D] only, none legally readable; see Not verifiable).
- Library declarations opened at the pins: 3 (Tau Ceti `TauCeti/Analysis/InnerProductSpace/SingularValues.lean` line 689; `TauCeti/Analysis/Matrix/EuclideanLin.lean` line 69; Mathlib `LinearMap.card_support_singularValues` by `#check`).
- Cross-roadmap citations resolved: 2 (OperatorTheory/Majorization item MAJ-B17 on main, README line 629, with its *In Tau Ceti* line naming the same declaration; ConditioningAndPerturbation Layers 3 and 4 on main, lines 256 and 376).
- Automatic checks: all passed on this head, including the targeted build. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and no other warning or error; 50 declarations, 15 definitions, 31 admitted and 4 proved theorems, as the description says. The new import `TauCeti.Analysis.Matrix.EuclideanLin` exists at the pin and is used.
- Pull request text: title and description read against this head; the supplier list, the import list, the counts and the boundary paragraph agree with it.

Overlap check: read MatrixFactorizationsAndSparseElimination, KrylovMethodsAndOrthogonalPolynomials, MatrixFunctionsAndMatrixEquations, StiefelPolarRetraction, LowRankRandomizedAndTensorApproximation, EigenvalueIterations, EigenvalueAndSingularValueInequalities, ConditioningAndPerturbation (scopes as in the previous review; the change touches only the shared object below); shared objects: the rectangular singular value factorization, owner OperatorTheory/Majorization MAJ-B17 for the operator form and this roadmap for the matrix form, now stated so in 2.1; the three copied definitions, owner MatrixFactorizationsAndSparseElimination.

Source independence: changed passages only: 4 passages (the route of 2.1, the "From Tau Ceti" entry, the Check of 4.3, the module docstring) compared with the Tau Ceti docstring and the MAJ-B17 item they describe, none shared; the five cited books could not be read; largest share SB and TB, 10 each of about 35 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the exact-arithmetic theory under backward error analysis, Krylov eigenvalue methods and low-rank approximation (README, Downstream consumers); Wilkinson's global convergence theorem (Parlett 1998, Theorem 8.10.1, by the README's citation), whose rate for every unreduced matrix the README records as open. Rests on the README.

## Not verifiable

- [HJ] Horn–Johnson 1985, [TB] Trefethen–Bau 1997, [D] Demmel 1997, [P] Parlett 1998, [SB] Stoer–Bulirsch 2002: no legal copy readable (publisher hosts refuse or are paywalled); the locators of 2.1 in the changed passages (HJ Theorem 7.3.5, TB Theorems 4.1 and 5.1, D Theorem 3.2) are cited by locator only.
- The author's lean-NASC repository was not opened; the README's account of what it proves is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: none of the five cited books ([HJ], [TB], [D], [P], [SB]) could be read legally, so wording and table-of-contents comparison against them were not done; [SB] and [TB] carry the largest share of locators.
- Licence: the README ("Prior formalization") says `Suggested.lean` shares the recursive accumulated factors with the author's lean-NASC (Apache-2.0, commit 92a6dba, `NASC/EigenvalueMethods.lean`); the repository was not opened.
- Scope: the subject is the exact-arithmetic mathematics of numerical algorithms (QR iteration, shifts, deflation), stated as predicates and theorems; the files contain no executable procedure. All five sources are published textbooks.
