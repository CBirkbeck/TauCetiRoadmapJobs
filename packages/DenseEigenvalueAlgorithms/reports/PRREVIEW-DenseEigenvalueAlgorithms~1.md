# Review of DenseEigenvalueAlgorithms (pull request #3258 at 77ff50d)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, missing a hypothesis or unowned, and every Check that could be recomputed agrees with its stated value. There are four small corrections (one target that the pinned libraries close in two rewrites, one understated supplier contract, one loose constant in a Check, one out-of-date sentence of the description) and two format notes, none blocking. None of the five cited books could be read legally, so every book locator is unverified; that, and the stated reuse of the author's own formalisation, are left to the human reviewers.

## C01 — The rank headline of 2.1 follows from the pinned libraries in two rewrites

As a target, `rank_eq_card_support_singularValues` asks an implementer for nothing. Mathlib's `LinearMap.card_support_singularValues` (`Mathlib/Analysis/InnerProductSpace/SingularValues.lean`, line 174) gives the number of nonzero singular values as the dimension of the range, and the pinned Tau Ceti already has `Matrix.rank_eq_finrank_range_toEuclideanLin` (`TauCeti/Analysis/Matrix/EuclideanLin.lean`, line 69), which is the "equality of `A.rank` with the dimension of the range" that the route of 2.1 (README line 211) presents as a step to prove. On a scratch copy the statement closes by rewriting with these two lemmas, and also by `simp` with the second alone.

The smallest repair: keep the sentence in the README as a remark that cites both declarations (and add the Tau Ceti one to "From Tau Ceti"), and take the `sorry` statement out of `Suggested.lean`, or prove it there in one line and list it with the three proved Checks.

## C02 — The pinned Tau Ceti has the rectangular singular value factorization, not only the square one

The overview (line 33), the guide (line 56) and "From Tau Ceti" (line 681) say that Tau Ceti supplies the square singular value decomposition and the orbit classification, and that the rectangular decomposition of 2.1 is built from them. At the pin, `LinearMap.exists_linearIsometryEquiv_eq_comp_toLin_comp` (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean`, line 689) already factors every map between finite-dimensional inner product spaces as `U ∘ D ∘ V` with `D` the rectangular diagonal of the singular values, written with the same `if i.val = j.val` matrix as `rectDiagonal`; it is item MAJ-B17 of OperatorTheory/Majorization on main. A reader is told that less exists than does, and an implementer would rebuild it through the orbit theorem.

The headline of 2.1 is the matrix form of that theorem (unitary matrices, `Uᴴ A V`), which the pin does not have, so the target stays. Name the declaration in the route of 2.1 and in "From Tau Ceti", and say in one clause that 2.1 owns the matrix form.

## C03 — In the singular Check of 4.3, `C = 2` is not the value needed at `k = 0`

The second Check of 4.3 (lines 424–427) says the bound holds "with `C = 2`, the value needed at `k = 0`". With `Q₀ = [[1, 1], [1, −1]]/√2` and `P₀ = I`, `‖I − Q₀‖₂ = 2` only for the sign matrix `Σ₀ = I`; the headline lets the signs be chosen, and `Σ₀ = diag(1, −1)` gives `‖Σ₀ − Q₀‖₂ = √(2 − √2) ≈ 0.765`, while `‖B 0 − diag(2, 0)‖₂ = ‖[[−1, 1], [1, 1]]‖₂ = √2`. So `C = √2` suffices at `k = 0`. The bound with `C = 2` is true; only the clause is off. Write "with `C = 2`" or "with `C = √2`, the value needed at `k = 0`".

## C04 — The description lists ConditioningAndPerturbation as an open pull request; it is on main

The description says "the open PRs KrylovMethodsAndOrthogonalPolynomials (#3019; …) and ConditioningAndPerturbation (#2807; Layers 3–4)". ConditioningAndPerturbation is on main (its Layer 3 has the Bauer–Fike theorem and Layer 4 the simple eigenvalues, as the README's scope says). The text that would be right: "ConditioningAndPerturbation, Layers 3–4 (on main), and the open PR KrylovMethodsAndOrthogonalPolynomials (#3019; Lanczos §2.1, Kaniel–Paige–Saad §5.1)". The README's scope list could then link ConditioningAndPerturbation as it links the other roadmaps on main.

## N01 — The last negative control of 5.2 depends on the factorization chosen

For `[[1, 1, 0], [0, 2, 1], [0, 1, 3]]` and the shift `1` the first column of `H − I` is zero, so `Q` is not determined up to phases. With first column `e₀` the last row of the step is `(0, 0.5, 1.5)` for `R` of nonnegative diagonal and `(0, −0.5, 1.5)` for the other sign of the second column. Say "for the factorization with first column `e₀`" and write the entry as `±0.5`, as the first Check of 5.2 does.

## N02 — The module docstring lists four prose headlines as not stated without saying what each lacks

Of the four, only the convergence of the column flags (3.3) lacks a carrier at the pins (the dominant and subdominant subspaces of EigenvalueIterations §1.1 are not in the pinned Tau Ceti). The other three are corollaries that the author chose to keep in prose; one clause each in the docstring would let a reader tell the two cases apart.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 real triangularization | rotation; `n = 0` | rotation: eigenvalues `±i`, no real enumeration, hypothesis fails; `n = 0` empty | sound |
| 1.1 discriminant criterion | `[[1,2],[3,4]]`, `[[1,−2],[3,4]]`, `[[1,1],[0,1]]`, 81 sign matrices | 33; −15; 0 with eigenvalue 1; count: `bc = −1` (2) × `|a − d| ≤ 1` (7) = 14 | sound |
| 1.2 real Schur form | `n = 0`; rotation ⊕ [3]; `{i}`, `{−i}` | `n = 0` forces `k = 0`; blocks of ≤ 2 indices give zero at `(i, j)`, `i > j + 1`; single `{i}` excluded by `hs` | sound; restated by Arbenz Thm 2.10 |
| 2.1 SVD, uniqueness, diagonal | `diag(1, 2)`, `diag(−1, 0)`, `m ≠ n` | singular values `2, 1` and `1, 0`; hypotheses on `d` restricted to `i < min m n` | sound |
| 2.1 Gram, rank, Frobenius, Hermitian | `[[1,2],[2,4],[0,0]]`; `[[1,0,1]]`; `diag(1, −3)` | `σ = 5, 0`; `AᴴA`: 25, 0; `‖A‖_F² = 25`; `σ₀ = √2`; multiset `{3, 1}` both sides | sound; rank is C01 |
| 2.2 dilation charpoly | `[[1,2],[0,0]]`, `x = 1` | `det(I − H) = (1 − 5)(1 − 0) = −4`; Tau Ceti dilation is `(x, y) ↦ (A†y, Ax)` | sound |
| 2.3 interlacing | `diag(3,4)`; `[[1,1,0],[0,1,1]]`; `n = 0`; `i ≥ n` | 3 ≤ 3 ≤ 4; `σ = (√3, 1)`, deleted: 1.618, 0.618 and 1, 1; zeros past dimension on both sides | sound |
| 3.1 accumulation | `[[1,1],[1,1]]` | `B 1 = diag(2, 0)`; `Q 0 R 1 R 0 = [[2,2],[2,2]] = A²` | sound |
| 3.2 phases, normalized iteration, simultaneous iteration | `[[2,1],[1,2]]`; sign flip | `R 0 = [[5,4],[0,3]]/√5`, `B 1 = [[14,3],[3,6]]/5`; `Rh k ⋯ Rh 1` matches `accumulatedR` of the shifted sequence | sound |
| 3.3 column flags; flag convergence | `diag(3,2,1)`; `diag(0,1)`, `j = 1`; `k = 0` | invariant spans, gap 0; `A e₀ = 0` against a line; EigenvalueIterations §1.3 hypotheses match with `W` the coordinate span | sound |
| 4.1 convergence up to phases | `[[1,2],[3,0]]` | `X⁻¹ = [[3,2],[1,−1]]/5`; `UᴴAU = [[3,1],[0,−2]]`; `B 40 = [[3,−1],[0,−2]]`; ratios 4.18998, 4.16708, 4.16667 | sound; index shift against the sources' numbering consistent |
| 4.2 diagonal and subdiagonal | `[[−2,1],[0,3]]`; order 1, `X = 0` | `(X⁻¹) 0 0 = 0`, diagonal stays `−2, 3`; `A = 0` through the junk inverse | sound |
| 4.3 symmetric rate | `[[2,1],[1,2]]`; `[[1,1],[1,1]]`; order 1; `λₙ = 0` | `‖B k − D‖ = 2/√(9ᵏ + 1)`: 0.632, 0.221, 0.00823; empty supremum 0; singular case: first `n` columns of `Aᵏ` independent, flags determined | sound; C03 on the constant |
| 5.1 Hessenberg reduction | `n ≤ 2`; `[[1,3,4],[3,1,0],[4,0,1]]` | `Fin (n − 2)` empty; `v = (8, 4)`, reflector `[[−0.6,−0.8],[−0.8,0.6]]`, result `[[1,−5,0],[−5,1,0],[0,0,1]]` | sound |
| 5.2 shifted step, rank bound, deflation | 4 × 4 `H`, shifts 1 and 0; singular 3 × 3 control; order 1 | subdiagonals `(1.5, 1.1331, 0)`, last row `(0,0,0,1)`; `(1.3416, 0.6740, 3.4999)`; `R Q` entry `(2,0) = 1`; last column of `Q` free but unconstrained by Hessenberg | sound; restated by Arbenz Thm 4.2, Lemma 4.4; N01 |
| 5.3 shifted accumulation | `[[2,1],[1,2]]`, shifts `1/2, 2` | `(A − 2I)(A − I/2) = [[1, 3/2], [3/2, 1]]` | sound |
| 5.4 Wilkinson's shift | `(1,2,1)`, `(3,1,0)`, `(2,0,2)`, `b = δ = 0` | −1; −0.3028; 2; `0/0 = 0` gives `c`; tie only when `δ = 0`, then `c − |b|` | sound |
| 5.4 Wilkinson's theorem | order 3, zero diagonal; `[[0,1],[1,0]]` with Rayleigh shift; after deflation | 0.7071, 0.0304, 4.48·10⁻⁷, 4.35·10⁻²² (80-digit arithmetic); fixed point; distinct eigenvalues keep `M − cI` nonsingular, entry stays 0 | sound |
| 6.1 Krylov matrices | `[[1,2,0],[3,4,5],[0,6,7]]`; non-Hessenberg control | columns `e₀, (1,3,0), (7,15,18)`; diagonal `1, 3, 18`; control column `(1,0,1)` | sound |
| 6.2 implicit Q | 4 × 4 with `h₂₁ = 0`, rotation 0.3; last entry zero; order 1 | block `[[3.652, 1.108], [1.108, 3.348]]`; induction needs `h_{j+1,j} ≠ 0` only for `j + 1 ≤ n − 1`, as `hsub` states | sound; restated by Arbenz Thm 4.5 |
| 6.3 implicit shift | eigenvalue shift on the 4 × 4 `H` | subdiagonal `(1.5, 1.133, 0)`, inside the range of 6.2 | sound |

- Source locators checked against the cited texts: 0 of about 35 (none of the five books is legally readable); 5 statements checked against restatements in Arbenz's lecture notes on large-scale eigenvalue problems (cached from the author's ETH page): Theorem 2.10, Theorem 4.2, Lemma 4.4, (4.9), Theorem 4.5.
- Library declarations opened at the pins: 9 (Tau Ceti `SingularValues.lean` lines 72, 95, 109; `InnerProductSpace/SingularValues.lean` lines 189, 689; `EuclideanLin.lean` line 69; `HermitianDilation/Basic.lean` line 40; `Projection/Gap.lean` line 73; Mathlib `SingularValues.lean` line 174).
- Cross-roadmap citations resolved: 12 (MatrixFactorizationsAndSparseElimination Conventions, §§1.1, 1.2, 2.1, 5.1, 5.2 at its open head, the three copied definitions identical; EigenvalueIterations §§1.1, 1.3; RandomMatrices §1.2; EigenvalueAndSingularValueInequalities §2.2; SpectralSteepestDescent §2.1; LieGroups §9.5; ConditioningAndPerturbation Layers 3–4; KrylovMethodsAndOrthogonalPolynomials §§2.1, 5.1 at its open head).
- Automatic checks: all passed on this head, including the targeted build; the dependency check reports `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`.
- Elaboration: a scratch file importing the built module elaborated the one-tactic probes; the rank target closed (C01), the discriminant and Wilkinson targets did not close by `simp`. The one signature flagged as losing a binder is `leadingBlock`, whose body needs no field structure.
- Numerical Checks recomputed: 4.1, 4.3, 5.2 (three), 5.4 (two), 6.2, by a pure-Python QR step.

Overlap check: read MatrixFactorizationsAndSparseElimination, KrylovMethodsAndOrthogonalPolynomials, MatrixFunctionsAndMatrixEquations, StiefelPolarRetraction, LowRankRandomizedAndTensorApproximation, EigenvalueIterations, EigenvalueAndSingularValueInequalities, ConditioningAndPerturbation; shared objects: the rectangular singular value factorization, owner OperatorTheory/Majorization MAJ-B17 for the operator form and this roadmap for the matrix form (C02); the three copied definitions, owner MatrixFactorizationsAndSparseElimination. No other roadmap states the real Schur form, the QR iteration, Hessenberg reduction, Wilkinson's shift, Krylov matrices or the implicit Q theorem.

Source independence: 5 passages compared with 1 restating text (Arbenz), none shared; the five cited books could not be read; largest share SB and TB, 10 each of about 35 locators; contents compared by the section numbers of the locators only: Layers 3–6 do not follow the order of SB §§6.5–6.6 (reduction precedes the QR method there, implicit Q precedes deflation) nor of TB Lectures 26–33: independent as far as tested.

Research link: the exact-arithmetic theory under backward error analysis, Krylov eigenvalue methods and low-rank approximation (README, Downstream consumers); Wilkinson's global convergence theorem (Parlett 1998, Theorem 8.10.1, by the README's citation), whose rate for every unreduced matrix the README records as open. Rests on the README.

## Not verifiable

- [HJ] Horn–Johnson 1985 (Theorems 2.3.1, 2.3.4, 2.3.6, 7.3.5, 7.3.9 with pages): the publisher's host is in no licence class; no legal copy found.
- [TB] Trefethen–Bau 1997, [D] Demmel 1997, [P] Parlett 1998: the SIAM pages refuse access; no legal copy found.
- [SB] Stoer–Bulirsch 2002: paywalled publisher; cited by locator only.
- The tie rule of Wilkinson's shift ("the smaller eigenvalue when both are equally near") is attributed to [P] §8.9 and [SB] (6.6.5.7b); neither could be opened, and Arbenz (4.9) states no tie rule.
- The author's lean-NASC repository was not opened; the README's account of what it proves is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: none of the five cited books ([HJ], [TB], [D], [P], [SB]) could be read legally, so wording and table-of-contents comparison against them were not done; [SB] and [TB] carry the largest share of locators.
- Licence: the README (lines 738–751) says `Suggested.lean` shares the recursive accumulated factors with the author's lean-NASC (Apache-2.0, commit 92a6dba, `NASC/EigenvalueMethods.lean`); the repository was not opened.
- Scope: the subject is the exact-arithmetic mathematics of numerical algorithms (QR iteration, shifts, deflation), stated as predicates and theorems; the files contain no executable procedure. All five sources are published textbooks.
