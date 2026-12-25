# Review of FiniteJacobiMatricesAndInverseSpectralProblems (pull request #3349 at f2e015b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the last review adds credits to four outside Lean repositories and the `core = true` key and alters no statement; each credited declaration was opened in its repository and says what the README says of it. Five small corrections and two format notes, none blocking: three corrections and both notes are carried from the last review, which this head does not take up. De Boor–Golub remains unread, and the outside proofs of targets are reported to the human reviewers.

## C01 — For 1.2, Gesztesy–Simon's statement that the spectral measure determines the matrix is Theorem 3.5 (= Theorem A.6), not Corollary 2.5.

Carried from the previous review; the passage is unchanged (the route of 1.2, README line 122–123, "Gesztesy–Simon, Corollary 2.5 and §2"). A reader who opens the paper there finds the two-spectra statement, the source of 2.1: Corollary 2.5 (GesztesySimon1997 line 220) says that the eigenvalues of `H` and of `H[2,N]` determine `H`. The statement of 1.2, with the existence of 1.3, is Theorem 3.5 (= Theorem A.6), line 431.

Cite Theorem 3.5 (= Theorem A.6) in 1.2; it would also serve 1.3.

## C02 — Two Mathlib files named in the supplier contracts are not where the declarations are.

Carried; unchanged. At the pin `MvPolynomial.mul_esymm_eq_sum` is in `Mathlib/RingTheory/MvPolynomial/Symmetric/NewtonIdentities.lean`, not `Mathlib/RingTheory/MvPolynomial/NewtonIdentities.lean` (README line 572), which does not exist; `hasDerivAt_pi` is in `Mathlib/Analysis/Calculus/Deriv/Prod.lean`, not `Mathlib/Analysis/Calculus/Deriv/Pi.lean` (README line 574). Correct the two paths.

## C03 — The route of 4.1 uses, without a supplier, that the roots of `χ_(J^k)` are the `k`-th powers of the roots of `χ_J`.

Carried; unchanged (README lines 350–351, "applied to `J^k`, whose roots are the `k`-th powers"). `Matrix.trace_eq_sum_roots_charpoly` gives only `A.trace = A.charpoly.roots.sum`, and the pinned Mathlib has no statement about the roots of the characteristic polynomial of a power. The pinned Tau Ceti has the spectral mapping for determinants, `Matrix.det_aeval_eq_prod_roots_charpoly` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Roots.lean`), from which the step follows with `p = z − X^k`.

Name that declaration in the route and in the *Needs:* line of 4.1 (with a "From Tau Ceti" entry in the supplier contracts), or say in a clause how the step is proved.

## C04 — The *Needs:* lines of 1.2 and 1.3 list KrylovMethodsAndOrthogonalPolynomials' section 2.1 as a bare `2.1`, which is also the number of a section of this roadmap.

In 1.2 (README lines 126–128) and 1.3 (lines 160–161) the line reads "KrylovMethodsAndOrthogonalPolynomials 1.1 (…), 2.1 (…)". The second id carries no roadmap name and no sign, and this roadmap has its own 2.1 (the two-spectra theorem, which itself needs 1.2 and 1.3). A mechanical reader of these lines can take it for this roadmap's 2.1, so the supplier edge to the Lanczos theorem is lost, or a backward edge 1.2 → 2.1 appears; the section check reports no cycle at this head, but nothing protects the citation. The intended section exists: KrylovMethodsAndOrthogonalPolynomials 2.1 on main states `lanczos_spec` with the parts (c) and (d) the routes use.

Write `KrylovMethodsAndOrthogonalPolynomials §§1.1 and 2.1` on both lines (the declaration names can follow in the parenthesis), and likewise in the Dependencies paragraph of Layer 1 (line 178).

## C05 — "Outside Lean developments prove … 3.2" says more than the credits below it support: existence in 3.2 is proved outside only for eigenvalues in `(−1, 1)`.

The new sentence under "Owned here" (README line 458) lists 3.2 among the targets proved outside in full, and the closing "New here" list (lines 550–552) accordingly counts nothing of 3.2 as new except its carrier. The credits themselves say otherwise, and correctly: PaperLib's `hochstadt_uniqueness_of_charpoly` is the uniqueness half for any persymmetric Jacobi matrices, and PolynomialRealizationsProgram's `exists_unique_persymmetric` is stated for `Nodes`, whose field `interval` requires every node in `Set.Ioo (-1) 1` (`jacobi/Finite/Fiber.lean`). Existence for arbitrary distinct reals is obtained from it by `J ↦ αJ + β` (for `λ = (0, 2, 4)`: `(J − 2)/4` has eigenvalues `−1/2, 0, 1/2`), a step neither repository states.

Write "the uniqueness of 3.2 and its existence for eigenvalues in `(−1, 1)`" in the sentence under "Owned here"; the paragraphs below already say it.

## N01 — `h_j` in the route of 1.3 (README line 151) is not defined in this README.

Carried; unchanged. Say that it is the squared norm of the monic orthogonal polynomial of degree `j`, or write "`‖monic μ j‖² > 0` below the grade".

## N02 — The Example of Layer 4 (README line 446) gives the limit `diag(√2, 0, −√2)` without its direction.

Carried; unchanged. It is the limit as `t → ∞`; as `t → −∞` the limit is `diag(−√2, 0, √2)`.

## Previous findings

The previous review, of `95d6ac1`, had no finding (P1 or P2). Its small corrections and format notes at this head:

- C01 — not repaired: "(Gesztesy–Simon, Corollary 2.5 and §2; Tomei, Theorem 2.2.)" in 1.2. Written again as C01.
- C02 — not repaired: `Mathlib/RingTheory/MvPolynomial/NewtonIdentities.lean` and `Mathlib/Analysis/Calculus/Deriv/Pi.lean` still named. Written again as C02.
- C03 — not repaired: "`Matrix.trace_eq_sum_roots_charpoly` applied to `J^k`, whose roots are the `k`-th powers". Written again as C03.
- C04 — repaired: the description now reads "KrylovMethodsAndOrthogonalPolynomials …, on main".
- N01 — not repaired: "of norm `1` because `h_j > 0` below the grade". Written again as N01.
- N02 — not repaired: "by 4.4 `J t → diag(√2, 0, −√2)`". Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Credit at 1.1/3.1: PaperLib endpoint formula `u_k(0) u_k(n) = a_1⋯a_n/χ′(λ_k)` | `jac(0,0)(1)`; `jac(0,0,0)(1,1)` | size 2: `±1/2 = 1/(±2)`; size 3 at `√2`: `(1/2)(1/2)=1/4`, `χ′=3·2−2=4`; at `0`: `−1/2`, `χ′(0)=−2` | formula as README states it; sign carried by `χ′` | none |
| Credit at 3.1: weight `∏_(i≠k)|λ_k−λ_i|⁻¹ = |χ′(λ_k)|⁻¹` | `λ=(0,2,4)` | products `8,4,8`; `χ′=3x²−12x+8` gives `8,−4,8` | equal | none |
| Credit at 2.1: last-deleted form turned into first-deleted by reversal | `J=jac(2,2,2)(√3,1)` | `RJR=jac(2,2,2)(1,√3)`; its first-deleted block `jac(2,2)(√3)` = last-deleted block of `J`, eigenvalues `2±√3` | reversal claim holds; positive signs are one sign pattern | none |
| Credit at 3.2: `(−1,1)` case gives the general one by an affine map | `λ=(0,2,4)`, `J=jac(2,2,2)(√2,√2)` | `(J−2)/4=jac(0,0,0)(√2/4,√2/4)`, eigenvalues `0, ±1/2`; persymmetric, off-diagonal positive (`α=1/4>0`) | holds; step not in either repository | C05 |
| 4.1 "for all real square matrices" against the Hermitian credit | `J=[[0,1],[−1,0]]` (not symmetric) | `todaB J=[[0,1],[1,0]]`; `BJ−JB=[[−2,0],[0,2]]`; trace `0`; `tr(adj J · J′)=tr[[0,−2],[−2,0]]=0` | isospectral to first order; outside the Hermitian theorem | none |
| 1.2 against `finite_favard_unique` / `eq_deBoorGolubMatrix_of_weights` | hypotheses read | outside: eigenvalue list and weight list of a chosen eigenbasis, simple spectrum; here: equality of `Measure ℝ` | same theorem on another carrier, as README says | none |

The rows of the previous review for the eleven statements and the three definitions stand as in the previous review, of `95d6ac1`: the change touches no statement, Check or Lean declaration.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | KrylovMethodsAndOrthogonalPolynomials 1.1 | yes, on main | yes: `spectralMeasure_spec` (moments, support, grade) | |
| 1.2 | KrylovMethodsAndOrthogonalPolynomials 2.1 | yes, on main | yes: `lanczos_spec` part (d) for `k ≤ g` | written as a bare `2.1`: C04 |
| 1.3 | KrylovMethodsAndOrthogonalPolynomials 1.1 | yes, on main | yes: moment bullet of `spectralMeasure_spec` | |
| 1.3 | KrylovMethodsAndOrthogonalPolynomials 2.1 | yes, on main | yes: `lanczos_spec` parts (c), (d) | written as a bare `2.1`: C04 |
| 3.1 | SpecialFunctionsOrthogonalPolynomialsGeneral 1.3 | yes, on main | yes: `charpoly_jacobiMatrix` over a commutative ring | |

- Outside declarations opened (default branches of the four repositories, the day of this review): 13 of 13 named in the changed text exist with the stated content: `Matrix.IsJacobiMatrix`, `IsJacobiMatrix.eigenvector_endpoint_prod`, `IsJacobiMatrix.eq_deBoorGolubMatrix_of_weights`, `IsPersymmetricJacobiMatrix.orderedEigenvector_sq_zero_eq_div`, `hochstadt_uniqueness_of_charpoly`, `IsJacobiMatrix.realizesPST_iff_isPersymmetric_and_gaps`; `finite_favard_exists`, `finite_favard_unique`, `JacobiData.persymmetric_iff_spectral_weights`, `exists_unique_persymmetric`; `symTridiag_eq_of_topTwo_eigenvaluesInc_eq_of_signInd_eq`, `hasDerivAt_toda_trace_pow_eq_zero`; `isospectral_of_isHermitian_isLaxPair`. No `sorry`, `admit` or `axiom` in the eight files read. Licences as the hosting service reports them: Apache-2.0 for the three google-deepmind repositories, none for PolynomialRealizationsProgram.
- Source venues verified from the publishers' registry records (Crossref): Linear Algebra Appl. 21 (1978) 245–260; J. Anal. Math. 73 (1997) 267–297; Tomei, J. Geom. Mech. 5 (2013) 511–530.
- Cross-roadmap citations resolved on main: 5 (table above); KrylovMethodsAndOrthogonalPolynomials' scope still names the inverse problem from two interlacing spectra as left out.
- Elaboration: `Suggested.lean` (unchanged since `95d6ac1`) elaborates with 11 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 138 roadmaps, 677 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Automatic checks: all passed at this head. No file outside the roadmap folder differs from the base.
- `metadata.toml`: `topic = "math.SP"`, `core = true`; the roadmap is analysis and linear algebra, so the key is right.
- Overlap check: read KrylovMethodsAndOrthogonalPolynomials, KrylovSubspaceMethodsAndOptimalRelaxation, ZerosOfOrthogonalPolynomials (main), OscillationMatricesAndSmallVibrations, ZerosWithVaryingRecurrenceCoefficients (open); nothing shared. The change adds no object; the scopes stand as the previous review read them.
- Filed text: none found.

Source independence: changed passages only: 9 passages compared with the 8 outside Lean files they describe, none shared (declaration names and file paths aside); largest share deBoorGolub1978, 9 of 23 locators, whose text and table of contents could not be read; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–3 are the finite inverse spectral theory of Jacobi matrices as in Gesztesy–Simon 1997 (extending Hochstadt) and de Boor–Golub 1978; Layer 4 is Moser's solution of the finite Toda lattice as presented by Tomei 2015; rests on the README's references and the two texts read.

Scope: mainstream mathematics — headline targets are stated in de Boor–Golub, Linear Algebra Appl. 21 (1978), Gesztesy–Simon, J. Anal. Math. 73 (1997), and Tomei, J. Geom. Mech. 5 (2013); venues verified in Crossref records. No cited author or repository owner is the pull request's author. Rests on two roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- De Boor–Golub 1978 (§1 Problems A and C, Lemma 1, Lemma 2, §3, (3)–(5), (11); the attributions to Hochstadt, Hald and Gray–Wilson "as recorded there"): the publisher's page is paywalled and the linked copy is on a host that could not be accepted as an author's page; not read.
- The outside repositories were read at their default branches, not at the commits the description names (`6fbdced1` and `07aeb630` are no longer the heads of formal-papers and formal-papers-2023); the declarations cited are present at the heads read.
- "A different flow from Toda's" (PolynomialRealizationsProgram, `jacobi/Finite/ResolventLax.lean`, `FlowSorting.lean`): only the header of the first file was read (a resolvent flow built from a spectral basis); the sorting file was not compared with 4.4.
- The sign of the bracket in `Matrix.IsLaxPairAt` (formal-papers-2023), which the README writes as `L′ = [M, L]`: the definition was not located; isospectrality does not depend on it.
- The descriptions of lean-NASC, lean-CKMA and atlas-lean: unchanged and not opened, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** deBoorGolub1978 has the largest share of the locators (9 of 23) and could not be read legally: wording and arrangement were not compared with it, and its locators (in 1.1, 1.3, 2.1, 3.1, 3.2) are unverified.
- **Licence.** The README links de Boor–Golub at an ftp archive under cs.wisc.edu, labelled "author's scan" (README line 607); the host could not be classified as an author's page.
- **Licence.** The README now records that outside Lean developments prove 1.2, 1.3, 3.1, most of 3.2 and parts of 2.1 and 4.1; one, PolynomialRealizationsProgram, has no licence. The README says nothing is taken; the names, carriers and statements of `Suggested.lean` differ from all of them.
