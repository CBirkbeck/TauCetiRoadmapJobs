# Review of GammaBetaAndLaplaceIntegralsOnMatrixCones (pull request #5488 at 5d4632e)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the route for the holomorphy of the tube logarithm in 4.1 and the action of right multiplication in 3.5), and every statement, constant and Check that I recomputed is correct. There are one small correction and two format notes, none blocking, and one question for the author about a locator I could not read. Three points are left for the human reviewers: the prior formalizations by the pull request's author, the unread main source, and the sources that could not be opened.

## C01 — The route of 4.3 says the real case agrees with StandardDistributions §6.3 "up to the scale of the measure", but the measures are the same

The last sentence of the route of 4.3 (line 688) reads "the statement is StandardDistributions §6.3 up to the scale of the measure". A reader takes from it that a normalising factor separates the two statements, and 2.1 says the opposite: `coordVolume ℝ m` is `TauCeti.symmetricLebesgue m` (`coordVolume_real`, proved in `Suggested.lean`). The companion of §6.3, Tau Ceti's `Matrix.PosDef.integral_det_rpow_mul_exp_neg_trace_inv_mul` (`TauCeti/Analysis/SpecialFunctions/MultivariateGamma/Integral.lean`), is stated against `symmetricLebesgue` with the weight `exp(−tr(T⁻¹ A))` and the value `(det T)^a Γ_p(a)`; it differs from the statement here only by the parametrisation `S = T⁻¹`. Would "is StandardDistributions §6.3 with `S = T⁻¹`" say what is meant?

## N01 — In 1.1, "EuclideanJordanAlgebras Layer 6, whose §§2.4, 3.1, 6.1 and 6.2" attaches sections of Layers 2 and 3 to Layer 6

Line 124–125: §§2.4 and 3.1 are in Layers 2 and 3 of that roadmap. "extends EuclideanJordanAlgebras Layer 6; that roadmap's §§2.4, 3.1, 6.1 and 6.2 supply every input" reads correctly.

## N02 — Conventions calls the integrability in `integrable_vectorPower_iff` "a conjunct"

Line 101–102: `integral_vectorBeta` has integrability as a conjunct; `integrable_vectorPower_iff` is an equivalence. Also, the docstring of `etr` in `Suggested.lean` writes `etr(−X) = exp(−tr X)` for a definition whose value at `X` is `exp(−tr X)`; the README's wording ("`etr X` is `exp(−tr X)`; Muirhead writes `etr(−X)`") is the clear one.

## Questions for the author

- 1.1 cites Faraut–Korányi, Proposition III.4.2 (i), for both `det(P(x) y) = det(x)² det(y)` and `Det P(x) = (det x)^(2n/r)`. Are these the two separate items (i) and (ii) of that proposition? I could not read the book, so I could not check which item is which. (Asked in the previous round; the locators are unchanged.)

## Verified sound

Findings of the previous review, at this head:

- R01 (route for the holomorphy of `tubeLogDet`, 4.1): repaired. Lines 589–598 now say "The `τ` depend on `S` and `T` separately, not holomorphically on `Z`", build `F(Z) = Σ_μ Log μ` from the eigenvalues of `Z` with `Re μ = vᴴ S v > 0`, prove `tubeLogDet` continuous, and identify the two logarithms on the convex tube from their common value `0` at `Z = I`. Each step checked: `1 + iζ` meets `(−∞, 0]` only for `ζ = it`, `t ≥ 1`, so `Log(1 + iζ)` is holomorphic near the real axis.
- R02 (route of 3.5): repaired. Line 540: "Right multiplication `A ↦ A C` acts on `X = Aᴴ A` by `Cᴴ X C`, the congruence of 2.2 by `Cᴴ`".
- C01 (Conventions on `coneGammaVec`): repaired, line 83–85 ("meromorphic in each `sⱼ` with poles at `sⱼ = θ (j − 1) − k`").
- C02 (companion roadmaps): repaired. The four consumers are named and are open pull requests adding those roadmaps; Bessel, Hankel and matrix-variate work is "outside this roadmap" (line 804–805). The sections each of the four cites agree with *Downstream consumers* (Riesz: 2.2, 3.1, 3.2, 3.3, 3.5, 4.3, 4.4; Zonal: 1.2, 1.3, 2.2, 3.1, 3.2; Hypergeometric: 3.1, 3.2; Gauss and confluent: 1.2, 2.2, 3.1–3.3, 4.1, 4.3).
- C03 (placement of 1.1): settled by the added paragraph of 1.1 (N01 on its wording).
- C04 (two one-line statements): repaired; both are marked as sanity checks in Conventions, in 1.2, in 3.1 and in the docstrings.
- N01 (pull request cited by title): repaired; the sentence is gone from Scope and ownership.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `det_quadratic_frame` | `ℝ`; real and complex `2 × 2` Checks; zero ring | `x²y`; `43.75 = 5²·1.75`; `37.5 = 5²·1.5`; rank 0, `1 = 1` | holds | none |
| 1.1 `det_linearMap_quadratic` | `ℝ`; real `2 × 2`; complex `diag(2,1)`; spin factor; route | `x² = x²`; `(det X)⁶` both; `4·1·2·2 = 16 = 2⁴`; `2n/r = n`; `f^(2n) = g^(2n)` gives `f = ±g`, `+` at `e` | holds | N01 |
| 1.2 `charpoly_sqrtConj_swap` | `X = diag(1,0)`, `Y` all ones | `diag(1,0)` and `Y/2`, both `T² − T` | holds, proved | none |
| 1.3 decomposition, generalized powers | `[[4,2],[2,3]]`; `[[2,i],[−i,2]]`; `s = (0.8,−0.5)` lower, upper | `4^(s₁−s₂)8^(s₂) = 4^(s₁)2^(s₂)`; `T Tᴴ = X`; `0`, `0.92823` (ℝ); `0`, `0.67195` (ℂ) | holds | none |
| 2.1 coordinate measure | `m = 1, 2`; `invMeasure` at `m = 1` | factors `1`, `2^(−1/2)`, `1/2`; `log 4 = 2 log 2`; `3/2`, `3` | holds, proved | none |
| 2.2 congruence, inversion, invariance | Checks; `h`; control | `2h = m+1`, `2m`; `|−2|³ = 8`; `5⁻³`; `|2+1.5i|⁴ = 39.0625`; `5⁻⁴`; `Δ⁻² dX ↦ Δ⁻¹ dY` | holds | none |
| 2.3 triangular coordinates | `m = 1`; real `m = 2` by hand; Lean exponent | `2t`; `2t₁₁·t₁₁·2t₂₂ = 4t₁₁²t₂₂`; `6.1516`, `4.732`; `1 + d(m−1−i)` zero-based | holds | none |
| 2.4 spectral constant | derivation with Mehta at `c = θ`; `m = 1..5`; `exp(−tr X⁴)`, `m = 2` | `m! π^((n−m)/2) ∏Γ(1+θ)/Γ(1+jθ)`; `1, π, 19.7392, 194.818, 2563.70` (ℝ) `= π^(m²/2)/Γ_m(m/2)`; `1, π, 15.5031, 80.1158, 325.167` (ℂ); right sides `3.44776`, `3.48943` | holds | none |
| 2.5 logarithmic coordinates | `u = (0.9,−0.4)`, `(1.1,0.3,−0.8)`; exponent | `1.3934951`, `1.9418285`, `2.0888189`, `4.3631645` both sides; `θ(m−1)+1−h = 0` | holds | none |
| 3.1 gamma integral, convergence | exponent of `tᵢᵢ`; `m = 2`; `m = 0` | `2(sᵢ−θ(i−1))−1`; `1.8348110`, `1.6853866`, `4.7123890` (ℝ); `3.9168806`, `2.5506046`, `6.2831853` (ℂ); `1 = 1` | holds | none |
| 3.2 beta, both forms | scalar, vector `m = 2`; scaled at `[[2,1/2],[1/2,1]]`; route; `m = 0` | `0.0035259467`, `0.0082461406`, `0.017629136`, `0.21363626`; `Δ_(p+q−2h)(X)Δ(X)^h`; `1 = 1` | holds | none |
| 3.3 substitution, second kind | `m = 1`; exponents | `dt = (1−u)⁻²du`; `Δ(T)^(a−h)Δ(I+T)^(−(a−h)−(b−h)−2h)` | holds | none |
| 3.4 Dirichlet integral | `m = 1, k = 2`; `m = 2`; `k = 0` | `0.02109036`; `7.303515·10⁻⁶`; `1 = Γ/Γ` | holds | none |
| 3.5 polar coordinates | `m = l = 1`; `m = 1, l = 2`; moments; `l = m`, `ℂ` against Tau Ceti; scaling of route | `x^(−1/2)/2`; `πΓ(t+1)` both; `0.51802, 0.47069, 1.12967`; `0.90864, 1.40356, 3.22117`; `π^(m(m+1)/2)/∏ i!` both; `|det C|^(dl)` both | holds | none |
| 4.1 tube logarithm, holomorphy, uniqueness | `m = 1`; two `2 × 2` Checks by hand; control; `S`-part of `complexify b w` | `Log(s+it)`; `15.25 − 3i`; `−1.75 + 14i`; `3.94826 > π`; `Σ Re(wₖ) bₖ` | holds | none |
| 4.2 inversion constant | Gaussian, general `m`; `m = 2` | `(2π)^m π^(n−m) 2^(n−m)/(2π)^n = 1`; `2/(2π)³`, `4/(2π)⁴`; controls `1/2`, `1/4` | holds | none |
| 4.3 powers under the transform | `m = 1`; `X = L Y Lᴴ`; `m = 0`; real case against Tau Ceti | `Γ(a) z^(−a)`; `tr(SX) = tr Y`, `Δ_s(S⁻¹)Δ_s(Y)`; `1 = 1`; same measure, `S = T⁻¹` | holds | C01 |
| 4.4 convolution | powers `Δ^(a−h)/Γ_m(a)`; unmeasurable `f` | `Δ(Z)^(−a−b)` both; `Damped` gives a.e. measurability on the cone | holds | none |
| Lean signatures against the README | all 32 theorems; `theta`, `dimDivRank ℝ 2`, `coneDim ℂ 2`; instances | `1/2`, `1`, `3/2`, `4`; `MeasureSpace 𝕜` is the inner-product volume, Lebesgue at `ℝ`, `ℂ` | agree | N02 |

- Downstream use: gamma integral of the cone (3.1; Summary and the four consumers), 6 clauses: carrier `Herm 𝕜 m` → Conventions, Tau Ceti's self-adjoint scope; cone → `posCone`; `d_*X` → 2.1, 2.2; `Δ_s` → Conventions, 1.3; region `Re sⱼ > θ(j−1)` → `integrable_vectorPower_iff`; value → `coneGammaVec`. Written at `𝕜 = ℂ` in scratch: elaborates, no extra hypothesis.
- Downstream use: Laplace transform of `Δ^(a−h)` on the tube (4.3), 7 clauses: carrier, cone, `dX` → as above; tube point → `tubePoint`; power on the tube → `tubeLogDet`, 4.1; `Re a > θ(m−1)` → 3.1; constant → `coneGamma`. Written at `𝕜 = ℝ`: elaborates.
- Downstream use: uniqueness of the transform (4.1), 4 clauses: `Damped` at every real point → Conventions; agreement on the cone → `laplace` at `tubePoint S 0`; a.e. for `dX` on the cone → 2.1; Fourier uniqueness → Mathlib `MeasureTheory.Measure.ext_of_charFun`. Written at `𝕜 = ℂ`: elaborates.
- Source locators checked against the text: 4 of 52 (Gindikin 1964, Russian original: Theorem 2.1, its text line 1007; (2.30), line 1076; Theorem 2.2 and (2.35), lines 1115–1131; printed pages 25, 27, 28, three more than the English pages cited). The other 48 could not be read.
- Library declarations opened at the pins: Tau Ceti `Matrix.PosDef.exists_isUpperTriangular_conjTranspose_mul_self_eq` (`Analysis/Matrix/LDL.lean`), `Matrix.IsLowerTriangular.eq_of_mul_transpose_self_eq` (`LinearAlgebra/Matrix/Triangular.lean`), `TauCeti.map_symmetricInv_symmetricLebesgue` (`MeasureTheory/Measure/SymmetricMatrix/Inv.lean`), `TauCeti.exists_lintegral_selfAdjoint_spectral`, `Matrix.det_selfAdjointConjugate`, `TauCeti.exists_lintegral_hermitianGram_eq`, `Matrix.PosDef.integral_det_rpow_mul_exp_neg_trace_inv_mul`; Mathlib `MvPolynomial.funext_set`, `MeasureTheory.Integrable.fourierInv_fourier_eq`, `MeasureTheory.Measure.ext_of_charFun`. Tau Ceti has no complex Cholesky uniqueness, Hermitian inversion or triangular Jacobian, spectral constant, matrix beta integral or cone Laplace transform.
- The seven definitions copied from EuclideanJordanAlgebras agree with that roadmap's `Suggested.lean` on main.
- Automatic checks: all passed. Five declarations listed as possibly having lost `[MeasurableSpace 𝕜] [BorelSpace 𝕜]` use no measure (three carry a deliberate `omit`). Dependency check: `depcheck: 31 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 27 `sorry` warnings and no error. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 27 sorried theorems: none closes. `#check @name` types read against the README for all 32 theorems: nothing changed.
- Pull request text against the head: 29 headlines, 30 Lean statements, 27 `sorry`, three proved targets and two sanity checks, the pins (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c), the supplier sections and the sections the four later roadmaps cite all agree with the files.
- Prior formalization: the files named in lean-SFMAT at `2e824fb` and lean-DLMF at `a598bd8b` exist; the four lean-SFMAT statements credited are proved there (the two `sorry` of those files are in other theorems).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | StandardDistributions Layer 6 | yes | yes | measures, Cholesky, gamma, inversion |
| Summary | RandomMatrices Layer 5 | yes | yes | spectral change of variables |
| Summary | EuclideanJordanAlgebras | yes | yes | frames, rank, quadratic representation |
| Summary | JackIntegralTransforms | yes | yes | eigenvalue forms, not consumed |
| 1.1 | EuclideanJordanAlgebras §§1.2, 2.1, 2.3 | yes | yes | definitions; every frame has `rank J` members |
| 1.1 | EuclideanJordanAlgebras §2.4 | yes | yes | `det` a homogeneous polynomial, product of eigenvalues |
| 1.1 | EuclideanJordanAlgebras §3.1 | yes | yes | fundamental formula; `P(exp(u/2)) = exp(L_u)` |
| 1.1 | EuclideanJordanAlgebras §6.1 | yes | yes | simple decomposition; `det` and rank decompose |
| 1.1 | EuclideanJordanAlgebras §6.2 | yes | yes | `Tr L_c = dim J / rank J` |
| 1.3 | StandardDistributions §6.2 | yes | yes | real Cholesky existence and uniqueness |
| 2.1 | StandardDistributions §6.1 | yes | yes | carrier and `symmetricLebesgue` |
| 2.1 | RandomMatrices §5.1 | yes | yes | Hermitian product measure and trace-form volume |
| 2.2 | StandardDistributions §§6.1, 6.6 | yes | yes | congruence `(det C)^(p+1)`; inversion `|det A|^(−(p+1))` |
| 2.3 | StandardDistributions §6.2 | yes | yes | Cholesky Jacobian |
| 2.4 | RandomMatrices §5.2 | yes | yes | constants agree at `n = 2`, `β = 1, 2` (`4√π`, `π`) |
| 2.4 | SpecialFunctionsGamma §10.3 | yes | yes | Mehta's integral for `Re c > −1/n` |
| 3.1 | StandardDistributions §6.3 | yes | yes | real scalar gamma integral |
| 3.5 | StandardDistributions §6.4 | yes | yes | Gaussian Gram law, a special case |
| 4.3 | StandardDistributions §6.3 | yes | yes | scaled form at a real point (C01 on the wording) |
| Scope and ownership | StandardDistributions §§6.1–6.6 | yes | yes | deferrals |
| Scope and ownership | RandomMatrices §§5.1, 5.2 | yes | yes | deferrals |
| Scope and ownership | SpecialFunctionsGamma §10.3 | yes | yes | deferral |
| Scope and ownership | JackIntegralTransforms §§1.2a, 2.1a, 2.2 | yes | yes | eigenvalue forms |
| Scope and ownership | OperatorMonotoneFunctionsAndMatrixMeans Layer 7 | yes | yes | not used |
| Scope and ownership | the four later roadmaps of the family | yes (open pull requests adding them) | yes | consumers and owners of later subjects, not suppliers |

Overlap check: read RieszDistributionsAndFractionalIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument (open) and EuclideanJordanAlgebras (main); nothing shared. The four open roadmaps copy this roadmap's definitions into their own namespaces and cite its sections as a supplier; none restates a theorem of it. The determinant law is stated only here. On main, StandardDistributions, RandomMatrices and SiegelModularForms state no matrix beta, Dirichlet, polar or cone Laplace integral.

Source independence: 5 passages compared with 1 source (Gindikin 1964, Russian original), none shared; largest share Faraut–Korányi, 10 of 52 locators; contents not compared: neither its text nor its table of contents could be read. By the locators alone, its Chapters III, VI and VII are spread over Layers 1 to 4, and Layer 4 rests mostly on Herz and Gupta–Nagar.

Research link: The gamma, beta and Laplace integrals of Layers 3 and 4 are those of Gindikin (1964) and Faraut–Korányi (1994) on homogeneous and symmetric cones and of Herz (1955) for Bessel functions of matrix argument; README sources and Gindikin, Theorems 2.1 and 2.2.

## Not verifiable

- Faraut–Korányi, all 10 locators: no legal copy; the book is not in the sources cache.
- Muirhead (7 locators), Gupta–Nagar (9), Chikuse (3), Terras (6): paywalled books; no legal copy found.
- Herz 1955 (7 locators): the DOI resolves to JSTOR, which the sources service does not fetch.
- Mathai–Provost–Haubold (7 locators): the book is open access, but the sources service treats its Springer DOI and PDF link as paywalled and did not fetch it (tried by DOI, by title and by PDF link).
- Gindikin, English page numbers 22 and 24–25: only the Russian original could be read; theorem and equation numbers agree, and the pages differ by a constant three.
- That neither outside Lean project treats the complex Hermitian case: only the named files were opened.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` ("Prior formalization") credits lean-SFMAT and lean-DLMF (Apache 2.0, under the pull request author's account). `charpoly_sqrtConj_swap` has the same name and statement shape as in `SFMAT/Cone/Products.lean` at `2e824fb`.
- **Not tested.** Faraut–Korányi has the largest share of locators (10 of 52); its text and table of contents could not be read, so wording and arrangement were not checked against it.
- **Not tested.** Of 52 source locators, only the 4 into Gindikin's article were read; the other seven sources are paywalled or were not fetched.
