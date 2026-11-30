# Review of FiniteJacobiMatricesAndInverseSpectralProblems (pull request #3349 at 95d6ac1)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and worked example was recomputed by hand (weights, the two-spectra and persymmetric reconstructions, the mixed-data numbering against Gesztesy–Simon (1.3), the sign and the factor `2` of the Toda equations against Tomei), and the eleven Lean statements agree with the README. There are four small corrections and two format notes, none blocking. De Boor–Golub, the source cited most, could not be read from a legal place, so its locators are unverified; that and the status of the linked copy are left to the human reviewers.

## C01 — For 1.2, Gesztesy–Simon's statement that the spectral measure determines the matrix is Theorem 3.5 (= Theorem A.6), not Corollary 2.5.

A reader who opens the paper at the locator given in 1.2 (README line 122, "Gesztesy–Simon, Corollary 2.5 and §2") finds the two-spectra statement, which is the source of 2.1, not of 1.2. Corollary 2.5 (GesztesySimon1997 line 220) says that the eigenvalues of `H` and of `H[2,N]` determine `H`, and its proof takes the step from the measure to the entries from Theorem A.6 (line 224). The statement of 1.2, with the existence of 1.3, is Theorem 3.5 (= Theorem A.6), line 431: every `N`-point probability measure is the spectral measure of a unique `N × N` Jacobi matrix.

Cite Theorem 3.5 (= Theorem A.6) in 1.2; it would also serve 1.3 next to de Boor–Golub and Tomei.

## C02 — Two Mathlib files named in the supplier contracts are not where the declarations are.

An implementer who opens the files named under "From Mathlib" does not find the declarations. At the pin, `MvPolynomial.mul_esymm_eq_sum` is in `Mathlib/RingTheory/MvPolynomial/Symmetric/NewtonIdentities.lean` (line 221), not `Mathlib/RingTheory/MvPolynomial/NewtonIdentities.lean` (README line 517), which does not exist; and `hasDerivAt_pi` is in `Mathlib/Analysis/Calculus/Deriv/Prod.lean` (line 79), not `Mathlib/Analysis/Calculus/Deriv/Pi.lean` (README line 519). The ten other names are in the files given, and all twelve elaborate with `#check`.

Correct the two paths.

## C03 — The route of 4.1 uses, without a supplier, that the roots of `χ_(J^k)` are the `k`-th powers of the roots of `χ_J`.

The route (README lines 348–349) applies `Matrix.trace_eq_sum_roots_charpoly` to `J^k` and says in a parenthesis that its roots are the `k`-th powers. That is the one step of the route with no named input: `Matrix.trace_eq_sum_roots_charpoly` gives only `A.trace = A.charpoly.roots.sum`, and Mathlib at the pin has no statement about the roots of the characteristic polynomial of a power (the only `charpoly_pow` and `trace_pow` lemmas are the finite-field ones in `Mathlib/LinearAlgebra/Matrix/Charpoly/FiniteField.lean`). The pinned Tau Ceti has the spectral mapping for determinants, `Matrix.det_aeval_eq_prod_roots_charpoly` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Roots.lean`, line 100: `(aeval A p).det = (A.charpoly.roots.map p.eval).prod` over an algebraically closed field), from which the step follows by taking `p = z − X^k`.

Name that declaration in the route and in the *Needs:* line of 4.1 (with a "From Tau Ceti" entry in the supplier contracts), or say in a clause how the step is proved.

## C04 — The description still calls KrylovMethodsAndOrthogonalPolynomials an open pull request; it is on main.

The description says "KrylovMethodsAndOrthogonalPolynomials (#3019, open)" and lists it under "suppliers still open; they merge first". The roadmap is on the main branch now (its folder is there, added by the commit of #3019), with `spectralMeasure`, `spectralMeasure_spec` (1.1) and `lanczos_spec` (2.1) as this README cites them, so nothing is waited for. The right text is "KrylovMethodsAndOrthogonalPolynomials, on main", as for SpecialFunctionsOrthogonalPolynomialsGeneral; the README itself needs no change.

## N01 — `h_j` in the route of 1.3 (README line 150) is not defined in this README.

It is presumably the squared norm of the monic orthogonal polynomial of degree `j` in SpecialFunctionsOrthogonalPolynomialsGeneral; say so, or write "`‖monic μ j‖² > 0` below the grade".

## N02 — The Example of Layer 4 (README line 438) gives the limit `diag(√2, 0, −√2)` without its direction.

It is the limit as `t → ∞`; as `t → −∞` the limit is `diag(−√2, 0, √2)`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weights `χ₁(λ)/χ′(λ)` | `jac(0,0,0)(1,1)`; `jac(0,0)(1)`; `n = 0` | `χ=X³−2X`, `χ₁=X²−1`: `1/4, 1/2, 1/4` = eigenvector squares; size 2: `1/2, 1/2`; size 1: `1/1`, `δ_(b₀)` | holds | none |
| 1.1 convention first- vs last-deleted | `jac(2,2,2)(√3,1)` | `J₁=jac(2,2)(1)`: `1, 3`; last-deleted `jac(2,2)(√3)`: `2±√3`; Lean `jac` has `a 2` at `(1,2)`, `(2,1)` | distinguishes | none |
| 1.2 uniqueness | `jac(1,0)(1)` vs `jac(0,1)(1)`; `jac(0,0)(−1)` | same `χ=X²−X−1`, `χ₁=X` vs `X−1`: different masses; `a=−1` gives `(δ₋₁+δ₁)/2` again, excluded by positivity | holds; hypothesis needed | C01 (locator) |
| 1.3 existence | `t=(0,2,4)`, `w=(3/8,1/4,3/8)`; `w=(1,0)` | mean `2`, variance `3=a₁²`, `tr J²=20` gives `a₂²=1`; one atom vs two atoms of any size-2 Jacobi matrix | holds | N01 |
| 2.1 two spectra | `λ=(0,2,4)`, `μ=(1,3)`; `μ=(3,3.5)`; `n=0` | `w=(3/8,1/4,3/8)`, `J−2` has `X³−4X`, `J₁` eigenvalues `1,3`; second: weight at `2` is `1.5/(−4)<0`; `n=0`: empty product `1` | holds; interlacing needed | none |
| 2.2 mixed data, numbering `i+k+1` | size 2, `|S|=1` and `2`; size 3, `S={0}`, `{±√2}`; `n=0` | `b₀=λ−a₁²/(λ−b₁)=0`; `jac(1/2,0)(1/√2)`: `χ=(X−1)(X+1/2)`, shares `1`; `b₀'=0`; `(1−a₁'²)X−b₀'=0`; `b_n` is number `2n+1=c_(2N−1)` | holds; matches Gesztesy–Simon Thm 4.2 with (1.3) | none |
| 2.2 cut formula and both parities | `D_(r+1)=D_r` expanded; `W` in odd and even case | `D_n=P_n(X−b_n)−a_n²P_(n−1)=χ_J`; odd: `W·Q_m=0`, `deg W≤2m−2`, `2m−1` zeros; even: top coefficient `a_m²−a'_m²` | route correct | none |
| 3.1 persymmetric iff `∝1/|χ′|` | `jac(0,0,0)(1,1)`; `jac(2,2,2)(√3,1)`; `n=0,1` | `|χ′|=4,2,4` gives `1/4,1/2,1/4` = masses; second: masses `3/8,1/4,3/8 ≠ 1/4,1/2,1/4`; `C₂=−a₁²`; `χ_(J₁)(0)χ_Ĵ(0)=3·1=(√3)²` | both directions hold | none |
| 3.2 persymmetric inverse problem | `λ=(0,2,4)` | `|p′|=8,4,8`, `c=(1/4,1/2,1/4)`, variance `2=a₁²`, `jac(2,2,2)(√2,√2)`, `J−2`: `X³−4X` | holds | none |
| 4.1 isospectrality, any square matrix | `2×2` symmetric; trace identity | `BJ−JB=[[2a²,a(b₁−b₀)],[a(b₁−b₀),−2a²]]`, trace `0`; `k·tr(J^(k−1)[B,J])=0` by cyclicity; `m=0` trivial | holds | C03 (route input) |
| 4.2 tilt `e^(2tx)` and sign of `B` | `J 0=jac(0,0)(1)`; Tomei's `Π_sk` | `b₀′=2a₁²`: `(tanh 2t)′=2sech²2t`; mean of tilted measure `tanh 2t` (tilt `e^(tx)` would give `tanh t`); `Π_sk J=−todaB J`, same equation | holds | none |
| 4.3 global existence | curve `K=QᵀJ₀Q` | `QᵀQ′+R′R⁻¹=K`, `QᵀQ′=−todaB K`, `K′=todaB K·K−K·todaB K`, `K(0)=J₀` | holds | none |
| 4.4 sorting, index `n−i` | `jac(0,0)(1)`; `s_k′` | `b₀=tanh 2t→1`, `b₁→−1`: `diag(1,−1)` decreasing at `+∞`, `diag(−1,1)` at `−∞`; `s_k′=2a_k²≥0`; `getD (n−↑i)`: `i=0` largest | holds | N02 |
| `IsPersymmetric`, `todaB`, `jac` (Lean) | `2×2` and `3×3` numerals; `example`s for the first two proved on a probe copy, `jac` unfolded entry by entry | `[[1,2],[3,1]]` persymmetric, `[[1,2],[3,4]]` not; `todaB [[1,2],[3,4]]=[[0,2],[−3,0]]`; `jac` entries as the Conventions say | definitions are the intended objects | none |

- Source locators checked against the text: 12 (GesztesySimon1997: (1.3) line 50, Theorem 2.4 line 209, Corollary 2.5 line 220, Theorem 3.5 line 431, Theorems 4.1 and 4.2 lines 493–499, proof lines 525–549; Tomei2015: equations line 98–111, Proposition 1 line 126, Proposition 2 line 138, Lemma 2.1 line 182, Theorem 2.2 line 190 and Moser's evolution line 206–209, §4.2 line 542–566). De Boor–Golub: 0 of 9.
- Library declarations opened at the pin: 12 Mathlib names of the supplier contracts (all exist; two file paths wrong, C02); Tau Ceti `Matrix.spectralMeasure` (`TauCeti/Analysis/Matrix/SpectralMeasure.lean`, line 115: the empirical measure `n⁻¹ Σ δ_(λ_i)`, a different object from the measure at a vector) and `Matrix.det_aeval_eq_prod_roots_charpoly`. No tridiagonal, persymmetric or Toda declaration in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: SpecialFunctionsOrthogonalPolynomialsGeneral 1.2 (Casoratian), 1.3 (`jacobiMatrix`, `charpoly_jacobiMatrix`); KrylovMethodsAndOrthogonalPolynomials 1.1 (`spectralMeasure`, `spectralMeasure_spec`), 2.1 (`lanczosVec`, `lanczosMatrix`, `lanczos_spec` parts (c), (d)); HankelFormsAndRealMomentProblems. Both copied definitions agree character for character with their owners.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; no `set_option`, a single `import Mathlib`, no sorry'd data. `#check @name` of all 17 declarations compared with the README: no binder lost, generality equal. One-tactic probe (`simp`, `rfl`, `simp_all`, `infer_instance`) on a copy: none of the 11 theorems closes.
- Headline theorems: 1.1, 1.2–1.3, 2.1, 2.2, 3.1, 3.2, 4.1–4.4; all eleven are stated in `Suggested.lean`; none is padding.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. All three roadmaps named are on main.
- Automatic checks: all passed at this head.
- Overlap check: read KrylovMethodsAndOrthogonalPolynomials, SpecialFunctionsOrthogonalPolynomialsGeneral, IterativeMethodsForLinearSystems (main), OscillationMatricesAndSmallVibrations, ZerosOfOrthogonalPolynomials, KrylovSubspaceMethodsAndOptimalRelaxation, DenseEigenvalueAlgorithms (open), and RandomMatrices; nothing shared. The first and the fourth each leave the inverse problem (and the fourth the Toda flow) out of scope by name; the implicit Q theorem of DenseEigenvalueAlgorithms 6.2 is a statement about unitary conjugations, not about spectral data.

Source independence: 8 passages compared with 2 sources (GesztesySimon1997, Tomei2015), none shared (longest common run 3 words); largest share deBoorGolub1978, 9 of 23 locators, whose text and table of contents could not be read; contents compared with Tomei2015 and GesztesySimon1997: independent (Layer 4 splits Tomei §2.1–§2.2 and §4.2 differently; Layers 1–2 draw on Gesztesy–Simon §§2–4 out of order).

Research link: Layers 1–3 are the finite inverse spectral theory of Jacobi matrices as in Gesztesy–Simon 1997 (extending Hochstadt) and de Boor–Golub 1978; Layer 4 is Moser's solution of the finite Toda lattice as presented by Tomei 2015; rests on the README's references and the two texts read.

## Not verifiable

- De Boor–Golub 1978 (§1 Problems A and C, Lemma 1, Lemma 2, §3, (3)–(5), (11); the attributions to Hochstadt, Hald and Gray–Wilson "as recorded there"): the publisher's page is paywalled, and the copy the README links is on a host that could not be accepted as an author's page; not read.
- The descriptions of lean-NASC, lean-CKMA and atlas-lean in the prior-formalization paragraph: not opened. For spectral-eclipse-frontier, `lean/SpectralEclipse/Defs.lean` was read on its default branch and agrees with the README's description; its definitions differ from those of `Suggested.lean`.
- Gesztesy–Simon was read in the published version on B. Simon's page, not in the preprint the README names; the theorem numbers cited agree.

## Source issues

- none

## For the human reviewers

- **Not tested.** deBoorGolub1978 has the largest share of the locators (9 of 23) and could not be read legally: wording and arrangement were not compared with it, and its locators (README lines 91, 155, 198, 300, 321) are unverified.
- **Licence.** The README links de Boor–Golub at an ftp archive under cs.wisc.edu, labelled "author's scan" (README line 552); the host could not be classified as an author's page.
