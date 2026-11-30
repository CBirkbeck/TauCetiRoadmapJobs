# Review of MatrixFunctionsAndMatrixEquations (pull request #3256 at 61b7ff9)

**Verdict:** needs changes

**Summary.** Needs changes, for three Checks that assert false mathematics: the orientation Check of the contour Sylvester solution (§5.2) gives 0 where the value is −c/(a − b), the sign Check of Keldysh's principal part (§7.2) has the wrong sign, and the divergence Check of §2.1 names a sum that is not the entry it computes. Every stated theorem and every Lean statement survived the adversarial pass, including the real-variable Fréchet derivative and the two strengthenings of the scaling-and-squaring statements. There are seven small corrections and one format note, none blocking. No cited source could be read legally, so no locator and no wording was checked against a text; that is left to the human reviewers.

## R01 (P2) — The orientation Check of §5.2 says the reversed configuration gives 0; it gives −c/(a − b)

The second Check of §5.2 (line 517) reads "With the roles reversed it gives 0, so the orientation of the separation matters." A reader takes from this that the contour integral vanishes when the spectrum of B is inside and that of A outside, and an implementer who tests the definition against it will find a mismatch.

For scalars with b inside the circle and a outside, `(2πi)⁻¹ ∮ c/((ζ − a)(ζ − b)) dζ` is the residue at b, which is `c/(b − a) = −c/(a − b)`, not 0. In general, the identity used in the route gives `A X − X B = (2πi)⁻¹ ∮ (ζ − A)⁻¹ dζ · C − C · (2πi)⁻¹ ∮ (ζ − B)⁻¹ dζ`, which is `C − 0` in the stated configuration and `0 − C` in the reversed one: the integral then solves the equation with right side −C. The value 0 occurs when both spectra are outside (or both inside).

Smallest change: "With the roles reversed it gives −c/(a − b), the solution for the right side −c; with both points outside it gives 0. So the orientation of the separation matters."

## R02 (P2) — The negative control of §7.2 has the wrong sign

The third Check of §7.2 (line 675) reads "replacing w by −w changes the principal part by −2(I/z + e₁e₂ᵀ/z²)". With the chains of §7.1 (v₀ = e₁, v₁ = e₂, w₀ = −e₂, w₁ = −e₁) the principal part is `v₀w₁ᴴ + v₁w₀ᴴ = −I` at `1/z` and `v₀w₀ᴴ = −e₁e₂ᵀ` at `1/z²`, that is `−(I/z + e₁e₂ᵀ/z²)`, as the second Check says. Replacing w by −w gives `+(I/z + e₁e₂ᵀ/z²)`, so the change is `+2(I/z + e₁e₂ᵀ/z²)`.

Smallest change: write "+2(I/z + e₁e₂ᵀ/z²)", or "replaces the principal part by its negative".

## R03 (P2) — The first Check of §2.1 identifies the (0, 1) entry with Σ 1/(k + 2); the entry is Σ k/(k + 1)²

The Check (line 241) says that for a_k = 1/(k + 1)² and A = J_2(1) "the (0, 1) entry of the partial sums is the harmonic-type sum Σ 1/(k + 2), which grows: 5.84 after 10³ terms and 10.45 after 10⁵". By the roadmap's own formula for polynomials at a Jordan block, the (0, 1) entry of `Σ_{k<K} a_k J_2(1)ᵏ` is `Σ_{k<K} k a_k = Σ_{k<K} k/(k + 1)² = H_K − Σ_{j≤K} 1/j²`. This is 5.8415 at K = 10³ and 10.4452 at K = 10⁵, which are the quoted values. The sum Σ_{k<K} 1/(k + 2) = H_{K+1} − 1 is 6.486 at K = 10³, so the formula and the numbers in the sentence disagree.

Smallest change: replace "the harmonic-type sum Σ 1/(k + 2)" by "Σ k/(k + 1)², which differs from the harmonic sum by a convergent series".

## C01 — The Gramian specification follows in one line from the two targets of §6.2

`reachabilityGramian A B` is by definition `lyapunovIntegral A (B * Bᴴ)`, so `reachabilityGramian_spec` asks an implementer for nothing beyond §6.2. On a copy of the file the term `⟨(posSemidef_lyapunovIntegral hA).1 (Matrix.posSemidef_self_mul_conjTranspose B), (lyapunovIntegral_spec hA _).2⟩` elaborates as its proof. Would you mark it as a sanity check, as the file already does for two others, or keep it in the README only as the bullet it is? The controllability equivalence is the real target of §6.3.

## C02 — Rice's formula is stated over ℂ only, while the README and its own Check use real spaces

The README states §3.2 for "a map F between normed spaces", its route says "over ℝ or ℂ", and its third Check takes F(x) = x − 1 on ℝ. `relativeCondition_eq` in `TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/Suggested.lean` (line 295) assumes `NormedSpace ℂ E`, `NormedSpace ℂ G` and a ℂ-linear derivative, so the Check is not an instance of it, and a consumer with a real map (the backward-error roadmap named in Scope) cannot apply it. The statement over ℝ contains the complex one, since a complex Fréchet derivative restricts to a real one of the same norm. Stating it for real normed spaces, or for `RCLike 𝕜`, would make the two agree.

## C03 — The global form of Keldysh's theorem is statable with the file's own definitions, and the docstring gives no missing carrier for it

The module docstring lists the global form of §7.2 among the headlines not stated, describing it as "the sum of the local statements over the finitely many eigenvalues in a compact set". Unlike the two other omissions, it needs nothing outside the file: `IsCompleteJordanSystem`, `IsLeftJordanChain` and the binders of `keldysh_simple` suffice (for each λ in Λ a complete system and left chains, R analytic on Ω, and F(z)⁻¹ equal to the sum of the principal parts plus R(z) off Λ). `keldysh_simple` would then be its special case. Either state it, or say in the docstring that it is omitted as a corollary of `keldysh_local` and not for want of a carrier.

## C04 — `isHermitian_of_lyapunov` produces a build warning other than `sorry`

The proved theorem at line 459 picks up the section variable `[DecidableEq n]` without using it, and the build reports it. Prefixing the declaration with `omit [DecidableEq n] in` leaves `sorry` as the only warning.

## C05 — Scope does not state the boundary with the general Padé theory

The open roadmap ChebyshevSeriesAndRationalApproximation (same author) states in its Layer 8 the Padé pair, the Padé approximant of a formal power series over any field, and uniqueness of the rational function by the cross-product argument (its §8.2). The route of the uniqueness headline of §4.1 here is that argument specialised to exp, followed by coprimality. Neither README names the other. One sentence under "Not owned" would settle it: the general Padé table belongs there, and §4.1 owns only the explicit approximants of the exponential with their order condition and normalised uniqueness. It is not a supplier here.

## C06 — The description lists two roadmaps on main as open pull requests

The description says "ConditioningAndPerturbation (#2807) and ExponentialIntegrators (#2780) are boundaries stated in Scope", under "Suppliers, open PRs". Both folders are on main at this pull request's base. Right text: move them to the list of boundaries on main, without numbers.

## C07 — The criterion of §2.1 is stated for unconditional summability only; the source's theorem is about ordinary convergence

§2.1 says it restates the cited theorem "with Mathlib's unconditional summability in place of Hensel's ordinary convergence". On the circle of convergence the two are different statements (the README's own negative control shows it), and neither implies the other as an equivalence, so the classical theorem with convergent partial sums is not a target anywhere. Would you add it as a second prose headline (convergence of the partial sums of `Σ a_k (A − αI)ᵏ` exactly when each eigenvalue is inside the disc, or on the circle with the (index − 1)-times differentiated series convergent there)? The route is the same, with Abel summation for the lower derivative series.

## N01 — "Triangularize A and Bᵀ simultaneously" (§5.1, line 474)

The two matrices have different sizes and are triangularized separately; "simultaneously" reads as simultaneous triangularization. "Triangularize A and Bᵀ; the Kronecker form is then triangular" says what is meant.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `aeval_jordanBlock`, `spectrum_jordanBlock` | k = 0, 1; N = J_3(μ) − μI | entry (i, j) of p(J) is p⁽ʲ⁻ⁱ⁾(μ)/(j − i)!; N² ≠ 0 = N³; minpoly (X − μ)ᵏ | holds | none |
| 1.1 `exists_jordanForm` | n empty; blocks J_2(1), J_1(1), J_1(−1/2) | empty: p = 0, minpoly 1, index 0 = empty sup; index at 1 is 2, multiplicity 3 | holds | none |
| 1.2 `primaryFunction_eq_aeval`, `_eq_iff` | two interpolants; n empty | difference divisible by ∏(X − μ)^index = minpoly; r(A) = 0 forces minpoly ∣ r; empty: both sides 0 | holds both directions | none |
| 1.2 `primaryFunction_eq_conj_blockDiagonal` | block of order 0; the 4 × 4 Check | Z J Z⁻¹ recomputed: rows (1,1,−1,1), (0,1,0,0), (0,0,1,−3/2), (0,0,0,−1/2) | holds; Check matrix correct | none |
| 1.3 six properties | f(z) = iz at A = 1; block triangular | f(A*) = i, f(A)* = −i; block indices ≤ whole index, spectra contained | hold; negative control true | none |
| 2.1 `summable_smul_sub_pow_iff`, `hasSum` | radius 0, ⊤; μ = α; a_k = 1/(k+1)² at J_2(1); n empty | entry d above diagonal is Σ a_k C(k,d)(μ−α)^(k−d); radius 0: equality branch, finite sum; (0,1) entry 5.8415, 10.4452 | theorem holds; Check mislabelled | R03 |
| 2.2 `matrixFunction_eq_circleIntegral` | R ≤ 0; A = 2I on unit circle | R ≤ 0 forces n empty, both sides 0; ∮ e^ζ/(ζ − 2) = 0 ≠ e² | holds | none |
| 2.3 three bounds | n empty; Z of the Check | sup over empty type 0; det Z = 3; ZᵀZ char. poly λ³ − 9λ² + 18λ − 9, κ₂ = √(6.412/0.773) = 2.880; e^0.5 − 1.625 = 0.0237213 | hold | none |
| 3.1 holomorphic and real cases | 1 × 1, A = a; f = abs at 0; N = 0 | L(E) = f′(a)E from block formula; within-set derivative via corner of f([[X, X−A],[0, A]]) and scaling of the corner; C^(2N−1) suffices on size 2N | holds | none |
| 3.2 `relativeCondition`, Rice | x = 0; F(x) = 0; E trivial | ball {0}: sup 0 = RHS 0; division by 0 gives 0 on both sides | holds over ℂ | C02 |
| 3.3 series derivative, value bound | ‖1‖ ≠ 1 (Frobenius, n = 3) | j = 0 term is E·xᵏ, no ‖1‖; ‖e⁰‖_F = 1.732 > 1; ‖A‖_F² = 9.25, e^3.0414 = 20.93 | holds | none |
| 4.1 `padeNum`, `padeDen`, order, uniqueness | (k,m) = (0,0), (1,0), (0,1), (1,1), (2,3), (3,3); pair (2p, 2q) | [1/1] = (2+z)/(2−z); next coefficients 1, 1/2, −1/2, −1/12, −1/7200, −1/100800; deg q_km = m exactly | holds | none |
| 4.2 `padeApprox_pow_eq_exp` | q(X) not invertible; zero algebra; m = 0 | r = 0, G = −1, ρ(G) = 1 excluded; r = e^X(1+G) always; 2ˢ·X = A | holds without ρ(X) < ν_m | none |
| 4.2 `norm_padeBackwardError_le` | A = 0; m = 0; ν₁, ν₂; c₃, c₇ | 0/0 = 0 both sides; ν₁ = 2, ν₂ = \|3 ± i√3\| = 2√3; c₃ = 1/12, c₇ = 1/100800; c₀ = 0 so 0⁰ harmless | holds; F < 1 forces θ < ν_m | none |
| 5.1 spectrum, bijectivity | m′ or n empty; the 3 × 3, 2 × 2 Check | empty: spectrum ∅ = ∅, bijective; differences 2, 3, 3, 4, 4, 5 | holds | none |
| 5.2 `sylvesterMap_circleIntegral` | scalars a in, b out; reversed; R ≤ 0 | c/(a − b), and (a − b)·that = c; reversed: residue at b = −c/(a − b); R ≤ 0: m′ empty | theorem holds; Check false | R01 |
| 5.3 `sylvesterMap_integral` | scalars a = 1, b = −1; a = b = 0 | ∫ e^(−ta) c e^(tb) = c/(a − b) = c/2; derivative of integrand −(AY − YB) | holds | none |
| 6.1 Lyapunov operator | A = diag(1, −1) | 1 + conj(−1) = 0, not bijective; spectrum of −Aᴴ is −conj spectrum A | holds | none |
| 6.2 `lyapunovIntegral_spec`, positivity | A = 0; C = M Mᴴ of the Check | integrand derivative AY + YAᴴ, integral −C; C = [[1,1,0],[1,2,1],[0,1,1]], eigenvalues 0, 1, 3 | holds | none |
| 6.3 Gramian, controllability | A = −I, B = e₁; A = [[−1,1],[0,−2]], B = e₂; n empty | diag(1/2, 0); P = [[1/12,1/12],[1/12,1/4]], eigenvalues 0.0488, 0.2845; empty: PosDef and ⊤ | holds; spec is a corollary | C01 |
| 7.1 chains, complete systems, existence | F = J_2(0) − zI; F ≡ 0; d = 0; n empty | F(0)v₀ = 0, F(0)v₁ + F′(0)v₀ = e₁ − e₁ = 0; left chain identities 0; det order ⊤ excluded | holds | none |
| 7.2 `keldysh_simple`, `keldysh_local` | F = J_2(0) − zI; ±w; the 2 × 2 Check; Λ empty | principal part −I/z − e₁e₂ᵀ/z² = F⁻¹; with −w: +(…); det = z³ − 6z + 4 = (z−2)(z²+2z−2) | theorems hold; Check sign wrong | R02, C03 |
| 7.3 pencil, determinant, kernels, left vectors | d = 0; ℓ = 2, 3; P = 3z² − 5z − 2; P = [[z²,1],[0,z²]]; D_ℓ = 0 | d = 0: L = P; det[[D₀, D₁+zD₂],[−z, I]] = det P; L(2) = [[−2,1],[−2,1]], kernel (1,2); left vector (0,1,0,0) | holds | none |

- Source locators checked against the text: 0 of 97 (no cited source could be read legally).
- Library declarations opened at the pins: `TauCeti.conditionNumber` (TauCeti/Analysis/Normed/Ring/StableSequence.lean:55), `Module.End.exists_jordanChainBasis` (TauCeti/LinearAlgebra/End/JordanChain/Basic.lean:454), `ContinuousLinearMap.sylvester` (TauCeti/Analysis/InnerProductSpace/Sylvester.lean:99), `TauCeti.companionPencil` and `TauCeti.det_companionPencil` (TauCeti/LinearAlgebra/Matrix/CompanionPencil.lean:68, 235), `FormalMultilinearSeries.ofScalars` (Mathlib/Analysis/Analytic/OfScalars.lean:38).
- Objects searched in the pinned libraries with no owner found: Jordan blocks of matrices, Padé approximants, the matrix Lyapunov equation, Gramians, controllability, Keldysh, the holomorphic calculus over ℂ.
- Cross-roadmap citations resolved on main: BanachAlgebras §§2.1, 2.2; LinearSystemsAndControl §§1.1, 4.1, 5.2 (the two copied definitions agree with its `Suggested.lean`); OperatorTheory/SpectralSubspacePerturbation B.1, B.2–B.19; OperatorMonotoneFunctionsAndMatrixMeans §3.1; ConditioningAndPerturbation Layers 1–4; ExponentialIntegrators Layer 2. At its open head: MatrixFactorizationsAndSparseElimination, Conventions and Layer 1.
- Dependency check output: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`.
- Automatic checks: the targeted build passes; its one reported hit, an unused section variable, is real (C04). No change outside the folder.
- Elaborated signatures: all 72 compared with the README; the nine flagged binders are instances the definitions do not use (`DecidableEq`, `Fintype`, `CompleteSpace`), none a lost hypothesis.
- One-tactic probe on a copy: none of the 44 `sorry` targets closes by `rfl`, `simp` or `infer_instance`; one closes by a single `exact` from §6.2 (C01).

Overlap check: read DenseEigenvalueAlgorithms, MatrixFactorizationsAndSparseElimination, LinearQuadraticControl, ChebyshevSeriesAndRationalApproximation (open), LinearSystemsAndControl, ConditioningAndPerturbation, BanachAlgebras §2.2, TopologicalKTheory (main). Finite jet calculus of an operator: BanachAlgebras, with the matrix primary function and the agreement here. Real Lyapunov equation and finite-time Gramian: LinearSystemsAndControl, which excludes complex systems. General Padé theory: ChebyshevSeriesAndRationalApproximation (C05). Companion pencil of a clutching polynomial: TopologicalKTheory, a different carrier and shape. Nothing has two owners.

Source independence: 0 passages compared with 0 sources (none readable); largest share H08, 40 of 97 locators; contents not compared with H08 (its text and contents page could not be read). By the page ranges of the locators, Layers 1, 3 and 4 draw on three non-adjacent parts of H08, Layer 2 on H08 and Hb, Layers 5–7 on other sources.

Research link: the headline targets are the theory behind scaling and squaring for the matrix exponential (Higham 2008; Higham and Al-Mohy 2010), Keldysh's theorem as used for contour-integral nonlinear eigensolvers (Güttel and Tisseur 2017), and the Gramians of balanced truncation (Benner, Gugercin and Willcox 2015); this rests on the README's sources and Downstream consumers.

## Not verifiable

- H08 (all sampled locators of §§1.2, 1.3, 2.2, 3.1, 4.1, 4.2 and the rest): SIAM book, publisher page refused; no open copy.
- Hb (§§2.2, 2.3, 5.1–5.3), H96 (§§5.1, 6.1, 6.2), SS (§§5.1, 6.1), HJ (§1.1), D (§7.3), BGM (§4.1): books with no legal open copy found by the sources service.
- GT (§§7.1–7.3) and HA (§4.2): the publisher's landing page is on a host the sources service does not classify; not fetched.
- BGW (§§6.2, 6.3): publisher page refused.
- The README's statement that [HA, Lemma 5.1] as printed puts A in Ω_m and omits the factor 2ˢ: not checked against the text. The corrected statement in the README is true as written (table, 4.2).
- Floating-point values of the Checks that need a numerical library (the SciPy comparisons, the quadrature residuals, the 4 × 4 scaling-and-squaring example, ν₃ and ν₇) were not recomputed; the exact and closed-form values were.

## Source issues

- none

## For the human reviewers

- Not tested: H08 carries 40 of the 97 locators; neither its text nor its contents page could be read, and no other cited source could be read either. Wording and arrangement were not compared with any source.
- Licence: the README's "Prior formalization" section credits lean-NASC (`NASC/MatrixFunctions.lean`, stated Apache-2.0, by the pull request's author) for §§1.1 and 2.1; that repository was not opened, so its licence and the resemblance of `jordanBlock` and `aeval_jordanBlock` were not checked.
