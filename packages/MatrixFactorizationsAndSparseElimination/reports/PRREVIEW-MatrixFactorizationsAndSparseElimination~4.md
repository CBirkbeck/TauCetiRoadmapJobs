# Review of MatrixFactorizationsAndSparseElimination (pull request #10470 at 1e5d635)
**Verdict:** accepted

**Summary.** Accepted: both previous findings are repaired, and no blocking finding remains. The restored statements agree with the pinned QR and least-squares results; elaboration, the targeted build and the dependency and section checks succeed. There is one small correction and one format note, neither blocking. Textbook locators and wording independence remain unverified for the human reviewers.

## C01 — Untouched text: Suggested.lean line 575 checks a deprecated characteristic-polynomial alias.

The check of `Matrix.charpoly_toLin'` in `TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/Suggested.lean`, line 575, still produces a deprecation warning. `Mathlib/LinearAlgebra/Charpoly/ToMatrix.lean`, lines 92–97, gives the replacement `Matrix.charpoly_mulVecLin`; elaboration and the build nevertheless exit successfully. This is the previous C02, unchanged and unaffected by this PR. Update the alias and corresponding README references in a separate maintenance change.

## N01 — The retained local names should be distinguished from existing declarations.

In `TauCetiRoadmap/MatrixFactorizationsAndSparseElimination/README.md`, §§5.2–6.2, retained spellings such as `isLeastSquaresSolution_tfae` and `isLeastSquaresSolution_iff_isLeastSquares` no longer name declarations of `Suggested.lean`; the latter remains at lines 462 and 478. A short note identifying these as the record's former local names would distinguish them from the native declarations on the new `In Tau Ceti` lines.

## Previous findings

- R01 — repaired: §5.2, lines 425–428, again states full QR for every matrix shape and rank; lines 444–447 name the pinned provider.
- R02 — repaired: §6.1, lines 465–469, again equates minimization, normal equations, residual orthogonality and orthogonal projection without a rank hypothesis.

Previous C01 is also repaired: the description now identifies all eleven removed declarations, and GaussianLinearModels remains a supplier. Previous C02 is carried as C01 above.

## Verified sound

The rechecked headlines are full and reduced QR, positive-real-diagonal uniqueness, the Gram identity and full-rank range equality, the Cholesky comparison, the four least-squares characterizations, existence/common fitted values/full-rank uniqueness, and solution by QR. The following computations concern the restored statements and the two prose targets named in the changed module docstring.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.2 full QR, every shape | Wide `[5,12]`; tall `(5,12)` | Wide `Q=1,R=[5,12]`; tall `Q=[[5,−12],[12,5]]/13,R=(13,0)`; `QᴴQ=I,QR=A` | Both shapes covered | R01 repaired |
| 5.2 reduced-QR predicate | `A=(5,12),Q=A/13,R=13`; wrong `Q=A,R=1` | Correct `QᴴQ=1,QR=A`; wrong `QᴴQ=169≠1` | Orthonormality distinguishes models | None |
| 5.2 reduced existence | Zero `2×1` matrix; `m=n=0` | `Q=(1,0),R=0`: `QᴴQ=1,QR=0`; empty factors satisfy all three equations | No rank assumption needed | None |
| 5.2 normalized uniqueness | `A=(5,12)`; phase `(3+4i)/5` | Normalized `R=13`; phase gives `R'=39/5−52i/5`, same product, positive real part but nonreal diagonal | Real positivity is necessary | None |
| 5.2 Gram identity | `A=(5,12),R=13`; zero design | `RᴴR=169=AᴴA`; zero case `0=0` | Matches native theorem | None |
| 5.2 invertibility and range | Same nonzero column; zero design with `Q=(1,0)` | First `det R=13`, both ranges span `(5,12)`; second ranges are `{0}` and span `(1,0)` | Full-rank qualification matters | None |
| 5.2 real Cholesky comparison | `A=(5,12)`; zero columns | Gram `169`, positive Cholesky factor `13=Rᵀ`; empty determinant `1`, empty factors equal | Rank/positive-definite hypotheses agree | None |
| 6.1 least-squares predicate and real supplier comparison | `A=(1,2),b=(0,5)`; `x=2,0` | Residual squares `5,25`; both predicates minimize the same function `5(x−2)²+5` | Definitional agreement | None |
| 6.1 four-way equivalence | Same data at `x=2`, then `x=0` | At 2: normal `10=10`, orthogonality `0`, fit/projection `(2,4)`; at 0: `0≠10`, inner product `10`, unequal fits | Both directions distinguished | R02 repaired |
| 6.1 complex normal equations | `A=(1,i),b=(2,0),x=1` | Hermitian equation `2=2`, residual `(1,−i)`, inner product `0`; ordinary transpose gives `0≠2` | Conjugation essential | None |
| 6.1 existence and common fitted value | `A=[[1,2],[1,2]],b=(1,3)` | Solutions `(2,0),(0,1)` both fit `(2,2)`; squared residual `2`; rank `1<2` | Existence without uniqueness | None |
| 6.1 uniqueness iff full column rank | Zero design with `n=1`, then `n=0` | First has distinct solutions `0,1`, rank `0≠1`; second has one empty solution, rank `0=0` | Degenerate cases agree | None |
| 6.2 solution by QR | `A=(5,12),b=(1,0)`; zero design | Formula `x=5/169`, normal equation `5=5`; singular `R=0` gives formula `0` but all scalars minimize | Invertibility hypothesis essential | None |
| 2.1 conjugate-transpose transport named in docstring | `A=[[3,2],[6,5]]` | Transposed normalized factors `[[1,0],[2/3,1]]`, `[[3,6],[0,1]]` multiply to `[[3,6],[2,5]]=Aᵀ` | Prose target preserved | None |
| 7.3 matrix relabelling and fill counts named in docstring | Path `01,12` plus isolated 3; relabel `(0,1,2,3)↦(1,2,3,0)` | Filled edges `{01,12}↦{12,23}`; parents `0→1→2↦1→2→3`; `4I−Adj(G)` has zero fill before/after | Order and counts agree | None |
| Distinct norm bounds flagged automatically | `[[1,1],[0,0]]` | Spectral radius `1`; spectral norm `√2`; row-sum norm `2` | Statements are different | False positive |

Untouched adversarial rows stand as in the previous review of `9cd1201`.

- Source locators certified against published text: 0; the changed seeded sample is §5.2 and the changed least-squares passages are §§6.1–6.2, citing TB, B, GVL and SB.
- Native providers opened: ten definitions/theorems in `TauCeti/Analysis/Matrix/QR.lean:70,96,131,180,220,250`, `TauCeti/Analysis/InnerProductSpace/LeastSquares/Basic.lean:92`, `Matrix.lean:52,72` and `QR.lean:79` in that least-squares directory; the Mathlib alias and replacement were also opened.
- Signature audit: all 65 declarations checked with `#check @name` in an independently elaborated copy; no declaration signature changed since `9cd1201`. The suspected dropped `[Field K]` on `leadingBlock` is unnecessary for its submatrix body.
- Automatic checks: dependency and section checks pass; no supplier-gap failure is reported. Independent elaboration and targeted build exit 0, with 36 admitted-proof warnings and the inherited deprecation warning in C01.
- Record and fingerprints: seven layer ids and eighteen numbered section headings survive; comparison against the merge base and receiving branch confirms all 27 editorial classifications preserve obligations.
- PR prose and scope: the description accurately records the eleven removals and native replacements; no supplier is added or dropped against the base, no outside edit exists except the PR's own fingerprint record, and `core = true` is present.
- Filed text: none found.

No changed section has a `Needs` line citing another roadmap. The restored supplier citation and boundary, together with the supplier references in the restored overview, resolve as follows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1; supplier contracts | GaussianLinearModels §1.1 | Main, lines 96–117 | Yes: arbitrary-rank real least squares, normal equations, projection, existence and uniqueness | Native predicate has the same residual-minimization body |
| Scope | RegularizationOfLinearIllPosedProblems §2.1 | Main, lines 207–237 | Yes: bounded-operator normal equations and partial generalized inverse | Boundary, not a new prerequisite |
| Overview; supplier contracts | PerfectAndChordalGraphs §§1.1, 1.4 | Main, lines 89–120, 182–205 | Yes: chordality and perfect elimination orderings | Sparse interface unchanged |
| Overview; conventions | IterativeMethodsForLinearSystems, Conventions | Main, lines 59–63 | Yes: spectral radius through complexification | Normalization unchanged |
| Overview; scope | EigenvalueAndSingularValueInequalities, Conventions and Layer 7 | Main, lines 92–95, 615–651 | Yes: spectral enumeration and positive-definite completions | Completions remain outside this roadmap |

Dependency-check output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.

Overlap check: read DenseEigenvalueAlgorithms (main, #10469 and #6810), BackwardErrorAnalysisOfMatrixAlgorithms (main and #6810), KrylovSubspaceMethodsAndOptimalRelaxation (main and #6810), RegularSplittingsAndMMatrices (main and #6810), GaussianLinearModels and RegularizationOfLinearIllPosedProblems. Exact QR and matrix least squares remain this roadmap's completed record; real-design least squares belongs to GaussianLinearModels and bounded-operator generalized inverses to RegularizationOfLinearIllPosedProblems. The other four roadmaps own eigenvalue iterations, rounding analysis, Krylov methods and regular splittings respectively. No changed ownership collision or dropped cited id was found.

Source independence: changed passages only; 0 passages compared with 0 published source texts because those texts were unavailable. TB has the largest share, 17 of 71 source entries in bracketed locator groups. The changed completion claims were compared with the pinned implementations. No layer was added, removed or reordered, so the arrangement audit is not repeated; wording comparison with TB, B, GVL and SB remains unverified.

Research link: the README's downstream consumers use exact QR and Cholesky comparisons for backward-error analysis and dense eigenvalue methods, and use least squares for regularization. Its cited Trefethen–Bau (1997), Björck (2024) and Higham (1996) supply that numerical-linear-algebra setting. This link rests on the README, not on certified source locators.

Scope: mainstream mathematics — This revision adds no target, section or source; it adopts existing numerical-linear-algebra results. Trefethen–Bau (SIAM, 1997) and Björck (SIAM, 2024) are verified through publisher front matter. No new personal mathematics is introduced, and the changed targets already have pinned library proofs.

## Not verifiable

- TB, Theorems 7.1–7.2, pp. 51–52; Theorem 11.1, p. 80; Algorithm 11.2, p. 83: legal-source fetch from the publisher DOI returned HTTP 403.
- B, Theorem 1.1.8, p. 7; equation (1.2.9), p. 10; Theorems 2.2.2 and 2.2.5, pp. 52 and 56: publisher DOI fetch returned HTTP 403.
- GVL, §5.2.1, p. 224, and Theorems 5.2.1–5.2.2, pp. 229–230: bibliographic resolver supplied no legally readable book text.
- SB, equation (4.7.7), p. 228, and Theorem (4.8.1.3), p. 233: publisher DOI classified as paywalled; citation remains uncertified.
- Untouched source and historical lean-NASC provenance limitations remain as recorded in the previous review; no new external Lean adaptation is introduced.

Automatic checks set aside as false positives: the duplicate-theorem report overlooks the different spectral and row-sum norm instances; the empty-section report flags the supplier section containing library `#check` commands; the targeted build reports the inherited deprecation warning as a failure although both the targeted build and independent elaboration exit 0—the warning is retained as C01, not an elaboration failure.

## Source issues

- none

## For the human reviewers

- **Not tested.** The changed prose could not be compared with TB, B, GVL or SB. TB has the largest locator share (17 of 71 entries); its text remains unavailable. Library comparison does not certify textbook locators or wording independence.

