# Review of MatrixFactorizationsAndSparseElimination (pull request #10470 at 9cd1201)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 235 changed lines since `93b9b6d`. Changes are needed because §§5.2 and 6.1 replace two completed mathematical statements with abbreviated API descriptions; the pinned library does cover the removed Lean targets. The review checked the changed statements and signatures, affected examples, supplier interfaces, fingerprints, overlap reports and automatic checks; elaboration succeeds. There are two small corrections and no format notes, and the unavailable source texts remain for human verification.

## R01 (P1) — Section 5.2 no longer states the full QR theorem it records.

A reader cannot recover the dimensions or unrestricted shape and rank of the full factorization from the revised statement. In `TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/README.md`, §5.2, line 417, “`Matrix.exists_unitary_mul_upperTrapezoidal` gives full QR” replaces the base's assertion that every matrix of any shape and rank is a unitary matrix times an upper trapezoidal matrix. The following sentences describe reduced QR, which has different dimensions and requires `n ≤ m`. The missing unrestricted statement is proved at the pin in `TauCeti/Analysis/Matrix/QR.lean`, lines 70–72, including wide matrices: `[3,4] = [1] · [3,4]` is the `m = 1, n = 2` case.

Restore it under §5.2 with its statement: every `m × n` matrix over the standing scalar field has `A = Q R`, with `Q` unitary of order `m` and `R` upper trapezoidal of size `m × n`, without a rank or shape restriction. Name `Matrix.exists_unitary_mul_upperTrapezoidal` on an `*In Tau Ceti:*` line. Keep the import and the removal of its admitted Lean duplicate; completion changes how the result is recorded, not whether its mathematical statement remains.

## R02 (P1) — Section 6.1 no longer records the four-way least-squares equivalence explicitly.

The completed characterization has become a list of topics, so its necessary-and-sufficient assertions and the normal equation itself have disappeared. In `TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/README.md`, §6.1, lines 443–445, the new bullet says the declaration “gives the normal equations, orthogonality of the residual to the range and the fitted value as the orthogonal projection”. The base explicitly equated all four conditions. The pinned `TauCeti/Analysis/InnerProductSpace/LeastSquares/Matrix.lean`, lines 52–60, still proves exactly that `List.TFAE`, with no full-rank hypothesis.

Restore it under §6.1 with its statement: for every `A`, `b` and `x` over `ℝ` or `ℂ`, minimization of the residual, `Aᴴ A x = Aᴴ b`, orthogonality of `b − A x` to the range, and `A x = P b` are equivalent, where `P` projects onto the range of `A`. Name `Matrix.isLeastSquares_toEuclideanLin_tfae` on an `*In Tau Ceti:*` line. Its admitted duplicate should remain removed from `Suggested.lean`.

## C01 — The description omits the removed supplier and the extent of the Lean replacement.

The sentence “Suggested.lean imports and checks the corresponding APIs, and the examples remain in the roadmap” does not mention that eleven local declarations disappear or that GaussianLinearModels is dropped from the supplier contracts. Add: “This revises the existing roadmap's §§5.2, 6.1 and 6.2, replacing eleven local declarations—seven admitted theorems, three definitions and one proved comparison—with pinned imports and checks, and dropping GaussianLinearModels as a direct supplier.” No layer or section is renumbered.

## C02 — Untouched text: Suggested.lean line 572 checks a deprecated characteristic-polynomial alias.

`TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/Suggested.lean`, line 572, produces a warning for `Matrix.charpoly_toLin'`. The alias still exists and elaboration exits successfully; `Mathlib/LinearAlgebra/Charpoly/ToMatrix.lean`, lines 92–97, supplies `Matrix.charpoly_mulVecLin` and identifies the old theorem with it. In a separate maintenance change, update this check and the corresponding README references to the `mulVecLin` spelling. This line is unchanged and unaffected by the QR import replacement.

## Verified sound

The previous report had no R-numbered findings. Its repairs remain present where relevant: §1.2 still calls the Hermitian-enumeration theorem “a proved Check”; §1.1 retains the singular-condition-number and norm-separation examples; §4.1 retains the qualified zero-growth convention; and the eigenvalue supplier boundary remains. The changed least-squares boundary still leaves the bounded-operator generalized inverse to RegularizationOfLinearIllPosedProblems §2.1. No earlier finding is being reopened.

The changed headline statements are full QR, reduced QR, positive-diagonal uniqueness, the Gram and range identities, the Cholesky comparison, the least-squares equivalences, existence/common fitted values/full-rank uniqueness, and the QR solution formula. All have pinned providers. The remaining headline families—spectral conventions, LU and pivoting, growth bounds, reflectors, fill and elimination trees—retain their statements and signatures. The table includes the changed statements and affected Checks, with additional small computations for the seeded sections; those additional rows do not reopen untouched targets.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 norms and condition number | `[[3,0],[4,0]]`; `diag(1,1/2)` | Spectral/Frobenius norms `5`, row norm `4`; condition number `2 = 1/(1/2)` | Consistent | None |
| 1.1 two scoped radius bounds | `[[1,1],[0,0]]` | Radius `1`; spectral bound `√2`; row-sum bound `2` | Different statements | Scanner false positive |
| 1.2 enumeration | `[[2,i],[−i,2]]`; empty matrix | Roots `3,1`; product `3 = det A`, sum `4 = trace A`; empty product `1`, sum `0` | Consistent | None |
| 2.1 unique LU and leading minors | `[[2,1],[4,5]]`; singular all-ones matrix | `L` multiplier `2`, `U` diagonal `2,3`, minors `2,6`; all-ones case has proper minor `1`, final determinant `0` | Singular case retained | None |
| 2.1 conjugate-transpose transport | Real `A=[[2,1],[4,5]]` | Transformed factors `[[1,0],[1/2,1]]`, `[[2,4],[0,3]]`; product `[[2,4],[1,5]]=Aᵀ` | Consistent | Unchanged prose target |
| 2.2 pivot and Schur complement | `[[1,2],[3,4]]` | Second pivot `−2 = 4−3·2`; leading determinant `−2 = 1·(−2)` | Consistent | None |
| 2.3 positive definite factorization | `[[4,2],[2,3]]` | `L=[[1,0],[1/2,1]]`, `D=diag(4,2)`; Cholesky `[[2,0],[1,√2]]`; both reconstruct `A` | Consistent | None |
| 3.1 pivoted factorization | `[[1,2],[3,4]]`; `diag(0,1)` | Swap first rows; multiplier `1/3`, `U=[[3,4],[0,2/3]]`; singular diagonal example remains unchanged | Consistent | None |
| 4.1 maximum over stages | `[[1,1,1],[1,0,0],[1,0,−1]]` | Stage maxima `1,2,1,1`; growth `2`; endpoints alone give `1` | Check distinguishes definitions | None |
| 4.2 exponential and row bounds | Wilkinson matrix of order `4` | Stage maxima `1,2,4,8,8`; last-column row values `1,2,4,8 = 2^i·1` | Equality attained | None |
| 4.3 smallest-index tie rule | Wilkinson matrix of order `4` | Pivot indices `0,1,2,3`; last column `1,2,4,8`; growth `8 = 2³` | Consistent | None |
| 4.4 dominance and growth | `[[1,1],[−1,1]]`; row-dominant `[[1,0],[2,3]]` | First growth `2=2`; second multiplier `2>1`, so column-dominance condition matters | Consistent | None |
| 4.5 positive definite growth | `[[4,2],[2,3]]`; indefinite `[[1,2],[2,1]]`; order `0` | Positive case maxima `4,4,4`, growth `1`; indefinite pivot `−3`, growth `3/2`; empty growth `0` | Hypotheses separate cases | None |
| 5.1 Householder | `v=(8,4)`, `x=(3,4)`; `v=0` | `H=[[-3/5,−4/5],[−4/5,3/5]]`; `H²=I`, `Hx=(−5,0)`; zero vector gives `I` | Consistent | None |
| 5.2 full QR | Wide `[3,4]`; tall `(3,4)`; empty row type | Wide: `Q=[1], R=[3,4]`; tall: `Q=[[3/5,−4/5],[4/5,3/5]], R=(5,0)`; empty products empty | Any shape supported | R01 restores statement |
| 5.2 reduced-QR predicate | `A=(3,4), Q=(3/5,4/5), R=5`; wrong `Q=A,R=1` | Correct: `QᴴQ=1`, `QR=A`; wrong: `QᴴQ=25≠1` | Native predicate matches | None |
| 5.2 reduced existence | `A=0` of size `2×1`; `m=n=0` | Choose `Q=(1,0), R=0`; `QᴴQ=1`; empty case has unique empty factors | Rank restriction unnecessary | None |
| 5.2 positive-real-diagonal uniqueness | `A=(3,4)`; rotate factors by `e^(iπ/3)` | `R=5` qualifies; `R'=5/2−5√3 i/2` has positive real part but nonzero imaginary part | Real diagonal matters | None |
| 5.2 Gram identity | `A=(3,4), R=5`; zero matrix | `RᴴR=25=AᴴA`; zero factors give `0=0` | Native statement matches | None |
| 5.2 invertibility and range | `A=(3,4)`; `A=0,Q=(1,0),R=0` | Full rank: determinant `5`, both ranges span `(3,4)`; zero case: ranges `{0}` and span `(1,0)` differ | Rank condition matters | None |
| 5.2 Cholesky comparison | `A=(3,4)`; empty column type | `AᵀA=25`; Cholesky `5=Rᵀ`; empty Gram and factors all empty | Equivalent hypotheses retained | None |
| 6.1 least-squares predicate | `A=(1,1), b=(1,3)` | At `x=2`, squared residual `2`; at `x=0`, squared residual `10` | Minimization, not exact solving | None |
| 6.1 four-way equivalence | Same data, `x=2` and `x=0` | `x=2`: normal `4=4`, residual inner product `0`, fit/projection `(2,2)`; `x=0`: `0≠4`, inner product `4` | Both directions tested | R02 restores statement |
| 6.1 complex normal equations | `A=(1,i), b=(1,0), x=1/2` | Hermitian equation `1=1`; residual `(1/2,−i/2)` orthogonal; plain-transpose equation `0=1` fails | Conjugation necessary | None |
| 6.1 existence and common fit | `A=[[1,1],[1,1]], b=(1,3)` | Solutions `(2,0),(0,2)` both fit `(2,2)`; rank `1<2`, distinct solutions | Native statement matches | None |
| 6.1 uniqueness and empty dimensions | Zero map with `n=1`; zero map with `n=0` | First: `x=0,1` distinct, rank `0≠1`; second: one empty solution, rank `0=0` | Iff includes boundary cases | None |
| 6.2 QR solution | `A=(3,4), b=(1,0)`; singular `R=0` | Formula `x=(1/5)(3/5)=3/25`; normal equation `3=3`; singular zero design has all solutions despite inverse formula `0` | Determinant hypothesis retained | None |
| 7.1 fill-path, perfect order, minimality and chordality | Star edges `01,02`; path `01,12` | Star fill `{01,02,12}`; path fill `{01,12}`; path `1–0–2` forces star's added edge | Definitions and targets agree | None |
| 7.2 LU/Cholesky pattern and attainment | `3I−Adj(star)`; cancellation matrix `[[1,1,1],[1,2,1],[1,1,2]]` | Star Schur off-diagonal `−1/3`, pivots `3,8/3,21/8`; cancellation matrix has multiplier `l₂₁=0` despite complete filled graph | Inclusion versus attainment separated | None |
| 7.3 parents, ancestors, row subtree, reordering | Star `01,02`; path `01,12` | Star parents `0→1→2`, row `2={0,1,2}`; swapping path vertices `0,1` adds edge `12` and violates parent order | Ordering hypothesis matters | None |

- Source locators certified against source text: 0; the changed §§5.2, 6.1 and 6.2 cite four unavailable texts. All seven bibliography works were requested through the legal-source service.
- Pinned library declarations opened: ten adopted definitions/theorems in `TauCeti/Analysis/Matrix/QR.lean:70,96,131,180,220,250`, `TauCeti/Analysis/InnerProductSpace/LeastSquares/Basic.lean:92`, `Matrix.lean:52,72`, and `QR.lean:79` in that least-squares directory; the characteristic-polynomial alias and replacement were also opened in Mathlib.
- Lean compatibility: all seven removed admitted statements were recovered in an elaborating probe, six by one `exact` and one by `simpa only` unfolding the equivalent least-squares predicates and `Fintype.card_fin`; no new mathematical assumption was needed.
- Signature audit: all 65 supplied elaborated declarations were read; the sole suspected dropped binder is `[Field K]` on `leadingBlock`, whose submatrix definition uses no field operations. No signature is added or altered by this diff; seven admitted declarations, three definitions and one proved comparison are removed.
- Automatic checks: dependency and section checks pass; no supplier-gap failure is reported. The targeted-build report's extra warning is real and inherited (C02); independent `lake env lean` exits 0 with 36 `sorry` warnings and that deprecation warning.
- Record and scope audit: all seven layer ids and all eighteen numbered section headings survive; no outside change exists apart from the PR's own fingerprint record; `metadata.toml` correctly has `core = true`.
- Fingerprints: all 27 recorded transitions are read as editorial. The adopted APIs preserve the mathematical propositions, including full rank versus positive definiteness of the Gram matrix; no strengthened obligation was found. R01–R02 concern retaining the readable record.
- Filed text: none found.

No changed section contains a `*Needs:*` citation to another roadmap. The removed GaussianLinearModels contract and the retained cross-roadmap boundaries were resolved as follows; scope boundaries are not prerequisites.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Former 6.1 supplier | GaussianLinearModels §1.1 | Yes, main lines 96–117 | Yes: real least-squares predicate, normal equations, projection, existence, uniqueness | Replaced by the native `LinearMap` and matrix APIs |
| 7.1 and supplier contracts | PerfectAndChordalGraphs §§1.1, 1.4 | Yes, main lines 89–120 and 182–205 | Yes: chordality, perfect ordering, finite-graph equivalence | No changed use |
| Conventions | IterativeMethodsForLinearSystems, Conventions | Yes, main lines 59–63 | Yes: real spectral radius via complexification | Same normalization |
| Conventions and scope | EigenvalueAndSingularValueInequalities, Conventions and Layer 7 | Yes, main lines 92–95 and 614–651 | Enumeration matches; positive definite completions are outside this roadmap | Completion results are a boundary |
| Scope | RegularizationOfLinearIllPosedProblems §2.1 | Yes, main lines 207–237 | Yes: bounded-operator least squares and partial generalized inverse | Boundary retained in changed paragraph |
| Scope | GaussianLinearModels §1.1 | Yes, main lines 98–110 | Yes: unique minimum-norm solution | Boundary retained |
| Scope | ConditioningAndPerturbation Layers 1–3 | Yes | Linear-system perturbation, backward errors and eigenvalue inclusion | Unchanged boundary |
| Scope | RegularSplittingsAndMMatrices Layers 2–3 | Yes | Regular splittings, nonsingular M-matrices and irreducible dominance | Unchanged boundary |

Dependency-check output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.

Downstream use: reduced QR with positive diagonal, 4 clauses: real/complex finite matrices → Mathlib `Matrix` and `RCLike`; rank `n` → `Matrix.rank`; orthonormality/triangularity/product → `Matrix.IsReducedQR`; existence and uniqueness → `Matrix.existsUnique_isReducedQR`.

Downstream use: least-squares characterization and uniqueness, 5 clauses: residual minimization → `LinearMap.IsLeastSquares`; normal equations → `Matrix.isLeastSquares_toEuclideanLin_tfae`; orthogonality/projection → the same theorem; existence/common fit → `Matrix.exists_isLeastSquares_toEuclideanLin`; uniqueness iff rank `n` → its final conjunct.

Downstream use: least-squares solution by QR, 4 clauses: reduced factors → §5.2 and `Matrix.IsReducedQR`; nonsingular `R` → `R.det ≠ 0`; arbitrary right-hand side → `EuclideanSpace`; the equivalence with `x=R⁻¹Qᴴb` → `Matrix.isLeastSquares_toEuclideanLin_iff_of_isReducedQR`. The compatibility probe recovered the old signature directly.

Overlap check: read DenseEigenvalueAlgorithms (main and #10469, #6810), BackwardErrorAnalysisOfMatrixAlgorithms, KrylovSubspaceMethodsAndOptimalRelaxation and RegularSplittingsAndMMatrices (main and #6810), plus GaussianLinearModels, PerfectAndChordalGraphs, IterativeMethodsForLinearSystems, RegularizationOfLinearIllPosedProblems and EigenvalueAndSingularValueInequalities on main. Exact QR and matrix least squares remain this roadmap's completed record, implemented by the pinned Tau Ceti APIs; the first two consumers explicitly defer to it. Dense eigenvalue iteration, rounding-error analysis, Krylov methods and regular splittings have their respective separate owners. Real design least squares belongs to GaussianLinearModels; chordality to PerfectAndChordalGraphs; operator generalized inverses to RegularizationOfLinearIllPosedProblems. No new competing owner was found. The reported #6810 and #10191 overlap is clean, with no dropped cited id; no merge-order correction follows from it.

Source independence: changed passages only; 0 passages compared with 0 published source texts, because none could be read. The largest share is TB, 17 of 69 bracketed source-locator groups counted in the README. No layer was added, removed or reordered, so this review does not repeat the arrangement audit; comparison of the changed wording against TB, B, GVL and SB remains unverified. The adopted signatures were compared against their pinned library implementations.

Research link: the README's downstream consumers use exact QR and Cholesky comparisons for backward-error analysis and dense eigenvalue methods, and use least squares for regularization. Its cited Trefethen–Bau (1997), Björck (2024) and Higham (1996) supply that numerical-linear-algebra setting. This link rests on the README, not on certified source locators.

Scope: mainstream mathematics — This revision adds no target, section or source; it adopts existing numerical-linear-algebra results. Trefethen–Bau (SIAM, 1997) and Björck (SIAM, 2024) are verified through publisher front matter. No new personal mathematics is introduced, and the changed targets already have pinned library proofs.

Venue evidence: [Trefethen–Bau publisher front matter](https://epubs.siam.org/doi/10.1137/1.9780898719574.fm), [Björck publisher front matter](https://epubs.siam.org/doi/10.1137/1.9781611977950.fm), and [Stoer–Bulirsch publisher catalogue](https://link.springer.com/book/10.1007/978-0-387-21738-3?detailsPage=toc). These verify publication metadata, not the theorem locators. The no-new-target scope test applies to this revision.

## Not verifiable

- TB, Theorems 7.1–7.2, pp. 51–52; Theorem 11.1, p. 80; Algorithm 11.2, p. 83: the publisher DOI fetch returned HTTP 403; statements, qualifications and changed wording could not be compared.
- B, Theorem 1.1.8, p. 7; equation (1.2.9), p. 10; Theorems 2.2.2 and 2.2.5, pp. 52 and 56: publisher DOI fetch returned HTTP 403.
- GVL, §5.2.1, p. 224, and Theorems 5.2.1–5.2.2, pp. 229–230; SB, equation (4.7.7), p. 228, and Theorem (4.8.1.3), p. 233: the legal-source resolver found no readable text.
- Untouched sample context: H's 1996 edition, including Theorem 9.8, p. 181, and HJ, Theorem 5.6.9, p. 297, were unavailable through the legal-source service; the old claim about Higham's omitted hypothesis was not certified.
- Untouched sparse-elimination sample: DRS §4, pp. 395–399, was not obtained because the bibliographic resolver returned HTTP 429; the old attribution of Liu's original-graph formulation remains unverified.
- The historical lean-NASC provenance is unchanged and was not re-audited; no adaptation of newly added Lean declarations occurs in this diff.

Automatic checks set aside as false positives: the duplicate-theorem report compares identical pretty-printed norm notation but overlooks the distinct spectral and row-sum norm instances; the empty-section report flags the closing supplier section, which intentionally contains library `#check` commands rather than new declarations.

## Source issues

- none

## For the human reviewers

- **Not tested.** The changed prose could not be compared with TB, B, GVL or SB. TB has the largest locator share (17 of 69 groups); its source text was unavailable. The library comparison does not certify textbook locators or wording independence.
