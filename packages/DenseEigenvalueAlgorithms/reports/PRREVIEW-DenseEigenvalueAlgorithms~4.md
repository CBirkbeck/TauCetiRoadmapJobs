# Review of DenseEigenvalueAlgorithms (pull request #3258 at bc3b432)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the previous review of `bc3b432`, which had no findings, and this round read the pull request's title and description against the head. The description agrees with the head except in one sentence: it still calls KrylovMethodsAndOrthogonalPolynomials an open pull request, and that roadmap is now on main. There are no findings, one small correction and one format note, neither blocking. The unreadable book sources and the stated reuse of the author's own formalisation remain for the human reviewers.

## C01 — The description calls KrylovMethodsAndOrthogonalPolynomials an open pull request, and it is on main

A reader of the boundary paragraph is told that one of the roadmaps this one hands material to is not yet merged, and would look for it among the open pull requests. The description says "and the open PR KrylovMethodsAndOrthogonalPolynomials (#3019; Lanczos §2.1, Kaniel–Paige–Saad §5.1)". The roadmap is on main (`TauCetiRoadmap/KrylovMethodsAndOrthogonalPolynomials/README.md`, added by the commit "Add KrylovMethodsAndOrthogonalPolynomials roadmap … (#3019)" of 2026-11-30), and the two sections cited are there: "2.1 Lanczos is the Stieltjes procedure of the spectral measure" (line 225) and "5.1 The Kaniel–Paige–Saad bound for the largest Ritz value" (line 825).

The text that would be right: "…ConditioningAndPerturbation, Layers 3–4, and KrylovMethodsAndOrthogonalPolynomials (Lanczos §2.1, Kaniel–Paige–Saad §5.1), all on main."

## N01 — The scope cites KrylovMethodsAndOrthogonalPolynomials without a link

In "Left to other roadmaps" (README line 663) every other roadmap on main is a link and this one is plain text; it could now be `[KrylovMethodsAndOrthogonalPolynomials](../KrylovMethodsAndOrthogonalPolynomials/README.md)`.

## Previous findings

The previous report (of `bc3b432`) had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 5.2 shifted step is a unitary similarity, `R Q + k I = Qᴴ H Q` (the description's "shifted QR steps with deflation") | `H = [[0,1],[1,0]]`, `k = 0`; same `H`, `k = 1` (an eigenvalue) | `k = 0`: `Q = H`, `R = I`, both sides `H`. `k = 1`: `Q = [[-1,1],[1,1]]/√2`, `R = [[√2,-√2],[0,0]]`, both sides `diag(-1, 1)` | sound |
| 5.2 deflation at an eigenvalue shift (same instance) | `H = [[0,1],[1,0]]`, `k = 1` | new subdiagonal entry `0`, new last diagonal entry `1 = k`; remaining block `(-1)`, the other eigenvalue | sound |

The rows for the statements the change does not touch stand as in the previous review, of `bc3b432`.

- Source locators checked against the cited texts: 0 (no passage changed; the five books are unreadable, see below).
- Cross-roadmap citations of the description resolved on main: 9 (EigenvalueIterations §§1.1, 1.3; RandomMatrices §1.2; MatrixFactorizationsAndSparseElimination §§1.2, 2.1, 5.1, 5.2; EigenvalueAndSingularValueInequalities §2.2; SpectralSteepestDescent §2.1; RepresentationTheory/LieGroups §9.5; ConditioningAndPerturbation Layers 3 and 4; KrylovMethodsAndOrthogonalPolynomials §§2.1, 5.1; OperatorTheory/Majorization MAJ-B17).
- Description's counts checked against the head: 31 admitted theorems, 4 proved Checks, 15 definitions, 50 declarations; five `TauCeti.*` imports as listed; pins Mathlib `1b1ccf4` and Tau Ceti `2fd255d` as in `lake-manifest.json`.
- Description's supplier list and Tau Ceti list compared with "Exact supplier contracts": the same suppliers and the same declarations; the "Prior formalization" paragraph agrees with the README's section of that name.
- Automatic checks: all passed on this head, including the targeted build. Dependency check output: `depcheck: 41 roadmaps, 333 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and no other warning or error.

Overlap check: scopes as read in the previous reviews (MatrixFactorizationsAndSparseElimination, KrylovMethodsAndOrthogonalPolynomials, MatrixFunctionsAndMatrixEquations, EigenvalueIterations, EigenvalueAndSingularValueInequalities, ConditioningAndPerturbation); no passage changed, so nothing was read again; shared objects as before: the rectangular singular value factorization, owner OperatorTheory/Majorization MAJ-B17 for the operator form and this roadmap for the matrix form; the three copied definitions, owner MatrixFactorizationsAndSparseElimination. KrylovSubspaceMethodsAndOptimalRelaxation and BackwardErrorAnalysisOfMatrixAlgorithms, in the closest lists, were not read.

Source independence: changed passages only: 0 passages changed, none compared; the five cited books could not be read; largest share SB and TB, 10 each of about 35 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the exact-arithmetic theory under backward error analysis, Krylov eigenvalue methods and low-rank approximation (README, Downstream consumers); Wilkinson's global convergence theorem (Parlett 1998, Theorem 8.10.1, by the README's citation), whose rate for every unreduced matrix the README records as open. Rests on the README.

## Not verifiable

- [HJ] Horn–Johnson 1985, [TB] Trefethen–Bau 1997, [D] Demmel 1997, [P] Parlett 1998, [SB] Stoer–Bulirsch 2002: no legal copy readable, as in the previous reviews; the seeded sample's locators into them were not checked against the text.
- The author's lean-NASC repository was not opened; the account in the README and the description of what it proves is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: none of the five cited books ([HJ], [TB], [D], [P], [SB]) could be read legally, so wording and table-of-contents comparison against them were not done; [SB] and [TB] carry the largest share of locators.
- Licence: the README ("Prior formalization") says `Suggested.lean` shares the recursive accumulated factors with the author's lean-NASC (Apache-2.0, commit 92a6dba, `NASC/EigenvalueMethods.lean`); the repository was not opened.
- Scope: the subject is the exact-arithmetic mathematics of numerical algorithms (QR iteration, shifts, deflation), stated as predicates and theorems; the files contain no executable procedure. All five sources are published textbooks.
