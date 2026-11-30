# Review of DenseEigenvalueAlgorithms (pull request #3258 at bc3b432)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 8 lines changed since `8cdf39e`, all in the Tau Ceti bullet of "Inputs, not restated" in the scope. The bullet now names the singular value factorization of linear maps, square or rectangular, and the rank through `toEuclideanLin`, which is what 2.1 and "From Tau Ceti" consume, and each item it lists exists at the pinned Tau Ceti. The previous report had no findings and one small correction, now repaired; there are no small corrections and no format notes. The unreadable book sources and the stated reuse of the author's own formalisation remain for the human reviewers.

## Previous findings

The previous report (of `8cdf39e`) had no findings (R); its one small correction is accounted for here.

- C01 (the scope's list of inputs named only the square decomposition) — repaired: "Tau Ceti: the singular value factorization of linear maps, square or rectangular, the square singular value decomposition, … the rank through `toEuclideanLin`, …" (README lines 641–645), in line with "From Tau Ceti".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1 rank through `toEuclideanLin` (cited by the changed bullet) | `[[3,0],[0,4],[0,0]]`; `[[1,2],[2,4],[0,0]]`; zero `3 × 2` | range `span(e₀,e₁)`, finrank 2, `AᴴA = diag(9,16)`, singular values `4, 3`, support 2; rank 1, `AᴴA` eigenvalues `25, 0`, support 1; `0 = 0` | sound |
| 2.1 factorization of linear maps, "square or rectangular" (cited by the changed bullet) | `A = [[1,0,1]]`, shape `1 × 3`; `[[3,0],[0,4],[0,0]]`, shape `3 × 2` | `σ₀ = √2`, `D = (√2, 0, 0)`, `U = 1`, first row of `V` is `(1,0,1)/√2`; `D = [[4,0],[0,3],[0,0]]` with `U`, `V` the swap of the first two coordinates | sound |

The rows for the statements the change does not touch stand as in the previous review, of `8cdf39e`.

- Source locators checked against the cited texts: 0 (the changed passage cites no source; no target of the seeded sample falls in it).
- Library declarations opened at the pin: 5, all in Tau Ceti (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean` lines 689 and 189; `TauCeti/Analysis/Matrix/EuclideanLin.lean` line 69; `TauCeti/Analysis/Matrix/SingularValues.lean` lines 72 and 95).
- Cross-roadmap citations resolved: 1 (OperatorTheory/Majorization item MAJ-B17 on main, README line 629).
- Automatic checks: all passed on this head, including the targeted build. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration: `Suggested.lean` (unchanged since `8cdf39e`) elaborates with 31 `sorry` warnings and no other warning or error.
- Pull request text: title and description read against this head; the supplier list, the import list, the counts (31 admitted, four proved Checks) and the boundary paragraph agree with it, and the change needs no new sentence there.

Overlap check: read MatrixFactorizationsAndSparseElimination, KrylovMethodsAndOrthogonalPolynomials, MatrixFunctionsAndMatrixEquations, EigenvalueIterations, EigenvalueAndSingularValueInequalities, ConditioningAndPerturbation (scopes as in the previous review; KrylovSubspaceMethodsAndOptimalRelaxation and BackwardErrorAnalysisOfMatrixAlgorithms, new in the closest lists, were not read again, since the change touches only the shared object below); shared objects: the rectangular singular value factorization, owner OperatorTheory/Majorization MAJ-B17 for the operator form and this roadmap for the matrix form, as 2.1 and now the scope say; the three copied definitions, owner MatrixFactorizationsAndSparseElimination.

Source independence: changed passages only: 1 passage (the Tau Ceti bullet of the scope) compared with the Tau Ceti module docstring and the MAJ-B17 item it describes, none shared; the five cited books could not be read; largest share SB and TB, 10 each of about 35 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the exact-arithmetic theory under backward error analysis, Krylov eigenvalue methods and low-rank approximation (README, Downstream consumers); Wilkinson's global convergence theorem (Parlett 1998, Theorem 8.10.1, by the README's citation), whose rate for every unreduced matrix the README records as open. Rests on the README.

## Not verifiable

- [HJ] Horn–Johnson 1985, [TB] Trefethen–Bau 1997, [D] Demmel 1997, [P] Parlett 1998, [SB] Stoer–Bulirsch 2002: no legal copy readable, as in the previous reviews; the changed passage cites none of them.
- The author's lean-NASC repository was not opened; the README's account of what it proves is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: none of the five cited books ([HJ], [TB], [D], [P], [SB]) could be read legally, so wording and table-of-contents comparison against them were not done; [SB] and [TB] carry the largest share of locators.
- Licence: the README ("Prior formalization") says `Suggested.lean` shares the recursive accumulated factors with the author's lean-NASC (Apache-2.0, commit 92a6dba, `NASC/EigenvalueMethods.lean`); the repository was not opened.
- Scope: the subject is the exact-arithmetic mathematics of numerical algorithms (QR iteration, shifts, deflation), stated as predicates and theorems; the files contain no executable procedure. All five sources are published textbooks.
