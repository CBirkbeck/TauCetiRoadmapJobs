# Review of KrylovSubspaceMethodsAndOptimalRelaxation (pull request #3320 at a328cb9)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, missing a hypothesis or unsupported, and every numerical Check was recomputed (one third-digit value in the negative control of §4.3 is off). There are four small corrections (that value, two misprinted route formulas, two section pointers, and the numbering used for Saad's linear-systems book) and two format notes, none blocking. For the humans: eight of the ten cited books could not be read legally, among them the one cited most, and the author's own earlier formalization is named as a source.

## C01 — The negative control of §4.3 gives the minimum of ρ(L_ω) as 0.0565 near ω = 0.94; it is 9 − 4√5 ≈ 0.0557, at ω = 4√5 − 8 ≈ 0.9443

A reader who recomputes the Check for `A = [[1, 1/2], [−1/2, 1]]` (line 435) gets another number. With `μ² = −1/4` the relation of §4.2 reads `λ² + (2(ω − 1) + ω²/4) λ + (ω − 1)² = 0`; its roots are a conjugate pair of modulus `1 − ω` while `ω² + 16ω − 16 ≤ 0`, that is up to `ω = 4√5 − 8`, and real with a larger modulus beyond. Numerically `ρ(L_ω)` is `0.0600` at `ω = 0.94`, `0.0558` at `ω = 0.9442` and `0.0584` at `ω = 0.9443`. The other two values of the Check (`0.0718` and `0.418`) are right, and so is its point. Replace "0.0565 near ω = 0.94" by "0.0557 at ω = 4√5 − 8 ≈ 0.9443".

## C02 — Two route formulas are misprinted

In the route of §4.2 (line 405) the determinant is written `det(λ D + ω λ L + ω U − (1 − ω) λ D)`; the last term has a `λ` too many. `λ (D + ω L) − ((1 − ω) D − ω U)` gives `det(λ D + ω λ L + ω U − (1 − ω) D)`, and it is this one whose factorization with `z = √λ` yields `(λ + ω − 1)² = λ ω² μ²`.

In the route of §1.3 (line 187), "Q_mᴴ χ(A) b is the first column of `χ(H_m)`" lacks the factor `‖b‖`: `Q_mᴴ p(A) b = ‖b‖ p(H_m) e₀` for `deg p ≤ m` (in the Check of that section, `m = 1`, `b = e₀` hides it). The conclusion, that it vanishes, is unaffected.

## C03 — Two pointers to IterativeMethodsForLinearSystems name the wrong section

The `*Needs:*` line of §4.2 (line 415) cites IterativeMethodsForLinearSystems §2.3 for `jacobiMatrix` and `sorMatrix`; that roadmap defines them in §2.1 (§2.3 is Kahan's bound), as the supplier contracts of this README say. And the dependency paragraph of "How to read the build" (lines 72–73) says "§4.3 uses §4.2 and IterativeMethodsForLinearSystems §2.3; §4.4 uses §4.3", while the layers put Kahan's bound in the route and `*Needs:*` line of §4.4 and give §4.3 only §4.2. Write §2.1 in the first, and move "IterativeMethodsForLinearSystems §2.3" from §4.3 to §4.4 in the second.

## C04 — The citations of Saad's linear-systems book use a numbering that the SIAM edition, and the roadmap this one continues, do not share

A reader with the SIAM 2003 edition, which IterativeMethodsForLinearSystems and RegularSplittingsAndMMatrices cite by theorem and page, lands on other results: there Proposition 6.15 compares GMRES and FOM residuals, and the results cited here are Theorem 1.33, p. 31 (cited as Theorem 1.18, §3.2), Theorem 5.10, p. 145 (cited as Theorem 5.3, §5.3), Proposition 6.32, p. 216 (cited as Proposition 6.15, §5.2), and Proposition 6.5 with (6.6)–(6.8), p. 161 (cited with (6.4)–(6.6), §1.2). §9.2.1 and Algorithms 9.1–9.2 are at pp. 276–278 under the same numbers. I read each of these in the SIAM edition on the author's page, and each supports the statement it is cited for with the hypotheses the README reports.

The reference entry says the numbers are those of a "2nd ed., author's manuscript, January 2000"; the author's page lists the pre-2003 files as the first edition, and they could not be retrieved for this review. Adding the SIAM numbers and pages beside the manuscript's (or instead of them) would make the locators checkable and consistent with the suppliers.

## N01 — One formula of the route of §5.4 is outside a code span

Line 530, "g_j = √(f_j² − f_{j+1}²) and f_n = 0", has TeX-style braces in running text; put it in a code span like its neighbours.

## N02 — §§5.2–5.3 do not say that they are stated for complex matrices

The Conventions name the field for Layers 3 and 4 only, and `Suggested.lean` states the eigenvector-condition and field-of-values bounds over `ℂ`; a clause in the Conventions or in the two headlines would match the prose to the signatures.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 1.1 Arnoldi basis, Krylov QR | `diag(1,2,3,4)`, `b=(1,1,0,0)`; `b=0`; `ι` empty | grade 2, `q₂=q₃=0`, `Q₄ᴴQ₄=diag(1,1,0,0)`; grade 0, all `q_j=0` | true; hypothesis `dim K_m = m` needed |
| 1.2 Arnoldi relation | `A=[[1,2,3],[0,1,4],[5,6,0]]`, `b=e₀`; nilpotent 2×2; past grade | `H₃=[[1,3,2],[5,0,6],[0,4,1]]`, subdiagonal 5, 4; `A q₀=(1,0,5)=q₀+5q₁`; zero columns give `0=0` | true for every `m` |
| 1.2 Ritz values at invariant space | `m=0`; `𝕜=ℝ` | spectrum of the 0×0 matrix empty; `H s=θ s ⇒ A Q s=θ Q s`, `Q s≠0` | true |
| 1.3 Arnoldi polynomial | same 3×3, `m=1,2,3`; `m=0`; degenerate `m=3` | charpolys `X−1`, `X²−X−15`, `X³−2X²−38X−1`; minima 5, 20, 0; `χ(A)b=(0,20,0)`; two minimisers when `dim K₃=2` | true; C02 on the route |
| 1.4 Hessenberg reduction, uniqueness | 3×3 with `S=diag(1,−1,1)`; `A=I₂`; `n=0`; `b=0` | `S H₃ S=[[1,−3,2],[−5,0,−6],[0,−4,1]]`; grade 1 and `I` not unreduced; `b=0` contradicts `hcol` with `U` unitary | true |
| 1.5 smallest Ritz value | `diag(1,2,3,6)`; `diag(1,1,3,5)`; `a=c`; `a<c`; `w=0` | Ritz 3, 1.6647, 1.1169, 1 ≤ 16, 7.667, 2.2245, 1.1852; 2.5, 1.2011, 1 ≤ 5, 1.4444, 1.0138; junk `T_k(1)=1` still bounds | true; matches supplier §5.1 applied to `−A` |
| 2.1 bidiagonalization, spectral facts | 3×3 and 3×2 examples; `n=0,1`; `m=n` | diag −8.1240, −1.7705, −0.2086; super 15.3213, 0.2819; σ 17.4125, 0.8752, 0.1969 both sides; `JᵀJ` diag 66, 237.8770, 0.1230 | true; `Fin (n−2)` empty for `n≤2` |
| 2.2 Golub–Reinsch step | `J=[[1,2,0],[0,3,4],[0,0,5]]`, `k=0.3` and `k=0.550056`; order 1 | `BᵀB` and `R₀Q₀+kI`: diag 12.9376, 41.0460, 1.0164, off 11.5338, 3.7251 (up to signs); deflated last row `(0,0,k)`, `0.7417²=k` | true |
| 3.1 weak regular criterion | four Checks; `ι` empty | `A⁻¹=[[4/3,2],[2/3,2]]`, ρ=1/2; `A⁻¹=−[[1,3],[1,2]]`, ρ=√2; order-one `N=−2`: `A⁻¹=1/3`, ρ=2 | true; both directions derived |
| 3.2 deletion from an M-matrix | `4I−J` of order 3, entries (0,2),(2,0) deleted; diagonal changed | `M⁻¹=(1/21)[[8,3,1],[3,9,3],[1,3,8]]`, ρ=3/7; Jacobi 2/3, Gauss–Seidel 0.4523; `N=[[−1,1],[1,0]]` not ≥ 0 | true |
| 4.1 consistent ordering criterion | 4×4 example at `z=1,2,i,−3+i`; full 3×3 | charpoly `X⁴−(3/16)X²+1/256` at all four; constant term −0.03125 at `z=1`, −0.03906 at `z=2` | true |
| 4.2 Young's relation | 4×4, `ω=1.3`; full 3×3 at `ω=1` | SOR eigenvalues `−0.1617±0.2527i`, `−0.2798±0.1082i`; residual of the relation ≤ 7·10⁻¹⁷; ρ(L₁)=0.125 against β²=0.25 | true; C02 on the route |
| 4.3 Young's formula | Laplacian of order 5 at eight `ω`; `β=0`; non-real spectrum | formula and computed ρ agree to 10⁻¹³ (e.g. 0.953725, 0.614955, 0.359139); `β=0` gives `|1−ω|`; 0.0718 against 0.418 | true; C01 on one value |
| 4.4 optimal parameter | Laplacian; `[[2,1],[1,2]]`; 4×4; `ω≤0`, `ω≥2` | ρ(L₁)=0.75=β², ρ(L_{4/3})=1/3; 0.1636=β², ω_opt=1.04464, ρ=0.04464; Kahan gives ρ≥1 outside (0,2) | true; strict monotonicity derived |
| 5.1 GMRES through Arnoldi | `k=0`; `r₀=0`; past grade | `‖b−A(x₀+Q_k y)‖=‖βe₀−H̲_k y‖` since rows and columns past the grade vanish; `β=0` kills `e₀` at grade 0 | true with no hypothesis |
| 5.2 eigenvector-condition bound | `diag(1,2)`; `V=[[1,1],[0,1]]`, `b=(0,1)`, `(1,−1)`; `ι` empty | 0.4472 ≤ 0.4714; 0.4472 ≤ 0.8727; 1 ≤ 1.2342 but > 0.4714 | true; κ₂(V) needed |
| 5.3 field-of-values bound | `diag(1,i)`; `[[2,1],[0,2]]`; rotation; `ι` empty | ratio 1/√2 = bound; ν=3/2, `‖A‖=2.5616`, factor 0.8106 ≥ 0.4472, 0.1961, 0.3162; `‖A‖=0` gives `0≤0` | true |
| 5.4 Greenbaum–Pták–Strakoš | curves `[1,1,1,1]`, `[3,2,2,.5,.1]`, `[1,.5]`, `[2]`; `n=0`; eigenvalue 0 | construction returns the residual norms and spectra `{1,2,3,4}`, `{1,−1,±i,2}`, `{5,5}`, `{7}`, then 0; `A=0` never reaches 0 | true |
| 6.1 preconditioned iterates | `A=I`, `M=diag(1,2)`; singular `A`; non-Hermitian `A` | first iterate (1.2, 0.6), error 0.4472; both inverses 0 and both energy norms equal | true |
| 6.2 recurrence | `A=[[2,1],[1,2]]`, `M=diag(2,1)`, `b=(1,0)` | α₀=1, x₁=(1/2,0), error 0.4082; α₁=2/3, x₂=(2/3,−1/3); then α=0 | true; junk values agree on both sides |
| 6.3 pencil constants, bound | same example; `M=A`; `k=0` | eigenvalues (3±√3)/2; `A−(γ+10⁻³)M` has eigenvalue −0.0017; κ=3.7321, q=0.3178, 0.4082 ≤ 0.5190 | true |

- Source locators checked against the text: 9 (SaE Theorems 6.1, 6.3, 6.4 with (6.42), pp. 127, 148, 149; SaI in the SIAM 2003 edition: Proposition 6.5, Theorems 1.33 and 5.10, Proposition 6.32, §9.2.1, Algorithms 9.1–9.2).
- Library declarations opened at the pins: `Matrix.IsUpperHessenberg` (`Mathlib/LinearAlgebra/Matrix/Hessenberg/Defs.lean`, line 36), `TauCeti.conditionNumber` (`TauCeti/Analysis/Normed/Ring/StableSequence.lean`, line 55), and the 20 `#check` lines of `Suggested.lean`, all of which elaborate; no Arnoldi, Krylov, bidiagonal, SOR or GMRES declaration exists in either pinned library.
- Cross-roadmap citations resolved: 9 sections of IterativeMethodsForLinearSystems on main; §§2.1, 3.2, 5.1 of KrylovMethodsAndOrthogonalPolynomials, §§1.1, 1.3, 2.1, 2.3 of RegularSplittingsAndMMatrices, §§1.2, 5.1 of MatrixFactorizationsAndSparseElimination and §§5.1, 5.2, 6.1–6.3 of DenseEigenvalueAlgorithms at their open heads. The 17 copied definitions agree with their owners' Lean text.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: `sorry` the only warning (28 of them); the elaborated type of each of the 58 declarations was compared with its README statement and nothing was changed.
- One-tactic probe on a copy: none of the 28 admitted theorems closes with `simp`, `rfl`, unfolding the roadmap's definitions, or `aesop`. The five proved declarations are marked as Checks in their docstrings and in the README.
- Pull-request text: the counts (28 admitted statements, five proved Checks), the three Tau Ceti imports, the pins and the list of suppliers agree with the head.

Overlap check: read the scope sections of DenseEigenvalueAlgorithms, KrylovMethodsAndOrthogonalPolynomials, RegularSplittingsAndMMatrices, MatrixFactorizationsAndSparseElimination and IterativeMethodsForLinearSystems, and searched BackwardErrorAnalysisOfMatrixAlgorithms, EigenvalueIterations and ConditioningAndPerturbation for the objects; nothing shared: each of the first five places what this roadmap owns (the Arnoldi relation, bidiagonalization, weak regular splittings, Young's theory, the non-normal GMRES bounds, preconditioning) outside its scope.

Source independence: 10 passages compared with 2 sources (SaE, SaI), none shared beyond formulas the mathematics forces; largest share TB, 13 of 48 locators; the texts and contents pages of TB, V, Ha, SB, G, LS, P and QSS could not be read; by the lecture numbers the README cites, TB's Lectures 33, 34, 26, 31, 35 fall in §§1.1–1.2, 1.3, 1.4, 2.1, 5.1–5.2, not a run in order; contents compared with SaI: independent.

Research link: the README's sources place Layer 5 at the Greenbaum–Pták–Strakoš theorem and the field-of-values bound for GMRES (Liesen and Strakoš 2013; Greenbaum 1997), Layer 4 at Young's theory of SOR (Varga 2000; Hackbusch 2016) and §1.5 at the Kaniel–Paige–Saad bounds (Parlett 1998; Saad 2011); it rests on the README and on SaE.

## Not verifiable

- TB (Trefethen and Bau): no legal copy found; the locators of §§1.1–1.4, 2.1, 5.1, 5.2 into it were not checked.
- V (Varga) and Ha (Hackbusch): paywalled; the locators of §§3.1, 3.2, 4.1–4.4, 6.1–6.3 into them were not checked.
- SB (Stoer and Bulirsch): no legal copy found; the locators of §§2.1–2.2 were not checked.
- G (Greenbaum) and LS (Liesen and Strakoš): no legal copy found; the locators of §§5.2–5.4 into them were not checked.
- P (Parlett) and QSS (Quarteroni, Sacco, Saleri): no legal copy found; the locators of §1.5 into them were not checked.
- SaI in the numbering of the January 2000 manuscript: the files on the author's page could not be retrieved; the same results were read in the SIAM 2003 edition (C04).

Automatic checks set aside as false positives: four dotted theorem names of the README reported as declared nowhere are declared in `Suggested.lean` under the roadmap's namespace; six section binders reported as dropped are unused instance arguments (`DecidableEq`, `Fintype`) of copied definitions, and no hypothesis is lost.

## Source issues

- **Misprint** in SaE at the proof of Theorem 6.4, p. 149: the source says the largest Ritz value is a maximum over the Krylov space of index m − 1, described as polynomials of degree at most m − 1 applied to the start vector; it should be the space of index m; affects nothing.
- **Misprint** in SaI at §9.2.1, p. 278 of the SIAM 2003 edition: the source says, in the display rewriting the inner product of A p with p, two inner products side by side with nothing between them; it should be an equality sign between them; affects nothing.

## For the human reviewers

- **Licence.** The README's "Prior formalization" section (lines 772–786) names the author's own lean-NASC repository (Apache-2.0, commit 609a366) and seven of its declarations as counterparts of targets here; the repository was not opened in this review.
- **Not tested.** TB has the largest share of the locators (13 of 48) and neither its text nor its contents page could be read legally; the wording and arrangement checks were made against SaE and SaI only.
- **Not tested.** Eight of the ten references are paywalled books; their theorem numbers and pages stand on the author's word.
