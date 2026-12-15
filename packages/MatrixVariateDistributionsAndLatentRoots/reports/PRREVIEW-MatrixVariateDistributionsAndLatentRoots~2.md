# Review of MatrixVariateDistributionsAndLatentRoots (pull request #6166 at 34d48a8)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 96 lines changed since `45712ff`; the previous review had no finding, and its five small corrections and two format notes are all repaired, with no new problem introduced: the density argument now given in 2.2 and 2.3 is correct and rests on sections that state it, and the Poisson-mixture identity behind 2.3 was recomputed. There are two format notes, none blocking. As before, none of the cited books and articles could be read legally, so no source locator was checked against its text; that is left to the human reviewers.

## N01 — The Laguerre weight of BesselFunctionsOfMatrixArgumentAndHankelTransforms §5.3 is named in *Conventions* but not in the supplier contracts

*Conventions* (lines 81–82) now ties the gamma law at `C = I` to that roadmap's §5.3, while the paragraph "From BesselFunctionsOfMatrixArgumentAndHankelTransforms" (line 688 onwards) and the description list §§1.1, 2.1, 2.3, 4.1 only. Nothing is consumed from §5.3; a clause there ("§5.3 names the same measure at `C = I`; nothing is consumed from it") would make the list agree with the text.

## N02 — Two list items still open with a doubled space after the dash

The Checks at lines 488 (4.1, "`m = 2`, `c_2/2! = π/2`") and 567 (4.3, "`l = 2`, `m = 1`") begin `-  `, where the four other such items were normalised to `- ` in this change.

## Previous findings

The previous report, of `45712ff`, had no finding (R). Its small corrections and format notes, for the record:

- C01 — repaired: "Both laws have densities against `dX` … the image of Lebesgue measure under `A ↦ Aᴴ A` has one on the cone (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5)"; §3.5 is in the `*Needs:*` line of 2.2; 2.3 gives the Poisson mixture.
- C02 — repaired: no script file name remains in any Check.
- C03 — repaired: the last item of "It does not own" names WilksLambdaAndMANOVA, NoncentralQuadraticFormsAndGeneralizedCochran, QuadraticFormsAndMultivariateTests and CircularDataInference with their layers.
- C04 — repaired: the description lists the four under "Suppliers on main … Not consumed, named in the README's scope section".
- C05 — repaired: "at `C = I` it is the Laguerre weight of BesselFunctionsOfMatrixArgumentAndHankelTransforms §5.3" (see N01 for the contracts list).
- N01 — repaired: *Conventions* names the two suppliers that write `exp(tr X)` for `etr(X)`.
- N02 — repaired: "The targets marked as prose are corollaries and variants of these headlines", in the README and the module docstring.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 2.3 route, the right side as a Poisson mixture with a density | `Σₙ e^(−H) Hⁿ/n! (1−2t)^(−(a+n))` against `(1−2t)^(−a) e^(2Ht/(1−2t))`, `t = −s/2`, at `(a,H,s) = (1.7,0.9,0.6)`, `(0.6,2.5,1.3)` | `0.3209383695` both; `0.1476679729` both; components have `2a + 2n > 0` degrees, so each has a density | agrees with Tau Ceti's definition (mixture over Poisson `l/2 = H`, degree `2a + 2n`) |
| 2.2 route, density of the law of `(A+B)ᴴ(A+B)`, `l ≥ m` | pushforward of `dA` under `A ↦ AᴴA` by GammaBeta §3.5 | density `π^(dlm/2)/Γ_m(lθ) · Δ(X)^(lθ−h)` against `dX`; a `dX`-null set has `dA`-null preimage; `m = l = 1`: `x^(−1/2)` | absolutely continuous; §4.1 applies |
| Conventions, gamma law at `C = I` | unfold `gammaLaw 𝕜 m a (idH)`; `m = 1` | `Δ(I)^(−a) = 1`, density `exp(−tr X)` against `R_a`: the supplier's `laguerreWeight` body; `m = 1`: `e^(−x) x^(a−1)/Γ(a)` both | same measure |
| Conventions, sign of `etr` | conventions lines of the five suppliers | `exp(−tr X)`: GammaBeta, Riesz, Zonal; `exp(tr X)`: GaussAndConfluent ("Exponential of the trace"), Bessel (Conventions) | as the README now says |
| 1.1 route, sum law | convolution of two densities on the cone | density `(f∗g)`, supported in the cone since the cone is closed under sums; transforms multiply | §4.1 applies |

The rows for the untouched statements stand as in the previous review, of `45712ff`: the diff changes no statement and no Lean declaration.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GammaBetaAndLaplaceIntegralsOnMatrixCones *Conventions*, §3.5 | yes, on main | yes | the carriers and `frameEmbedding`, "the first `m` columns of the identity" |
| Conventions | ZonalPolynomialsOfMatrixArgument *Conventions* | yes, at its open head | yes | `shiftedFactorial`, `zonalAtOne`, `zonal`; `C_κ = C_κ(I) Φ_κ` |
| Conventions | HypergeometricFunctionsOfMatrixArgument *Conventions*, §2.1, §3.2 | yes, at its open head | yes | `hgWeight`, `pfqTerm`, `pfqTwo`; absolute convergence for admissible parameters; the Vandermonde of the determinant form |
| Conventions | RieszDistributionsAndFractionalIntegralsOnMatrixCones §2.1, §5.1 | yes, at its open head | yes | `rieszDensity a = Δ^(a−h)/Γ_m(a)`; the Gram measure `π^(−θjm) (A ↦ AᴴA)_* dA` |
| Conventions | BesselFunctionsOfMatrixArgumentAndHankelTransforms §1.1, §4.1, §5.3 | yes, at its open head | yes | `besselI 𝕜 b = 𝓘_b`; §5.3 "`laguerreWeight 𝕜 m b` is a probability measure" for `b > r`; N01 |
| Conventions | GaussAndConfluentFunctionsOfMatrixArgument, BesselFunctionsOfMatrixArgumentAndHankelTransforms (convention of `etr`) | yes, at their open heads | yes | both write `etr(X) = exp(tr X)` |
| Conventions | RandomMatrices §5.4 | yes, on main | yes | the HCIZ integral for Hermitian `A`, `B`, whose Vandermonde convention is used |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.1 | yes, on main | yes | `coordVolume ℝ m` is Tau Ceti's symmetric Lebesgue measure |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes, on main | yes | congruence by invertible `C` multiplies `dX` by `|det C|^(2h)`; at `C^(1/2)`: `Δ(C)^h` |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes, on main | yes | the gamma integral; `coneGamma ℝ m a` is Tau Ceti's multivariate gamma |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes, on main | yes | uniqueness for functions with absolutely convergent transforms; both sides densities |
| 1.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes, on main | yes | `𝓛(Δ^(a−h))(S + iT) = Γ_m(a) Δ(S + iT)^(−a)` for `Re a > θ(m−1)`, power by the tube logarithm |
| 1.1 | StandardDistributions §6.4 | yes, on main | yes | names the Laplace transform and the convolution theorem of the nonsingular Wishart law, real `n > p − 1` |
| 1.2 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1 | yes, at its open head | yes | the Gram measure represents `R_(θj)` for every `j`; rank `min(j, m)` a.e.; support of rank at most `j` |
| 1.2 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.2 | yes, at its open head | yes | a locally finite measure representing `R_a` has transform `Δ(S)^(−a)` on the cone |
| 1.2 | StandardDistributions §6.4 | yes, on main | yes | the Gram law's Laplace transform, its equality with the nonsingular law, and the exact rank `min ν (rank S)` |
| 1.3 | ZonalPolynomialsOfMatrixArgument §3.3 | yes, at its open head | yes | `|Φ_κ(X)| ≤ c^|κ|` for `−cI ≤ X ≤ cI` |
| 1.3 | ZonalPolynomialsOfMatrixArgument §5.4 | yes, at its open head | yes | Laplace integral with free self-adjoint `Y`, `S` in the cone, `Re a > θ(m−1)` |
| 1.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes, on main | yes | the gamma integral at `a + s`, `Re(a + s) > r` |
| 1.3 | StandardDistributions §§6.4, 6.5 | yes, on main | yes | the mean (§6.4) and the determinant moment (§6.5) of the nonsingular Wishart law |
| 2.1 | BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.1 | yes, at its open head | yes | for real `b > r`, `S > 0`, self-adjoint `Y`: the `𝓘_b` transform against `R_b` is `Δ(S)^(−b) etr(S⁻¹Y)` in its sign convention |
| 2.1 | ZonalPolynomialsOfMatrixArgument §4.2 | yes, at its open head | yes | `C_κ(X) ≥ 0` for positive semidefinite `X` |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 | yes, on main | yes | polar integration formula for `l ≥ m`, every measurable `g ≥ 0` |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes, on main | yes | both sides now densities |
| 2.2 | BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.3 | yes, at its open head | yes | `∫ exp(Re tr(Aᴴ U E)) dU = 𝓘_(lθ)(AᴴA/4)` for `l ≥ m`; the alternative route only |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes, on main | yes | at `m = 1`, both sides densities on `(0, ∞)` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes, on main | yes | the congruence `U ↦ T^(1/2) U T^(1/2)`, Jacobian `Δ(T)^h` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2 | yes, on main | yes | beta integral `Γ_m(p)Γ_m(q)/Γ_m(p+q)` for `Re p, Re q > θ(m−1)` |
| 3.1 | ZonalPolynomialsOfMatrixArgument §5.5 | yes, at its open head | yes | beta integral with free `Y`: factor `[a]_κ/[a+b]_κ C_κ(Y)` |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes, on main | yes | congruence and inversion Jacobians |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes, on main | yes | the gamma integral at `a + b` and the point `I + V` |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§3.2, 3.3 | yes, on main | yes | beta integrals of both kinds; §3.3: `∫ Δ(T)^(a−h) Δ(I+T)^(−(a+b)) dT = Γ_m(a)Γ_m(b)/Γ_m(a+b)` |
| 4.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.4 | yes, on main | yes | spectral coordinates with `spectralConstant`, decreasing chamber, `|V(x)|^d`, Haar probability |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §2.2 | yes, at its open head | yes | `₀F₀(X) = exp(tr X)` for every self-adjoint `X` |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §3.2 | yes, at its open head | yes | orbital integral `= ₀F₀(X, Y)` for all self-adjoint `X`, `Y`; the determinant form and `J_θ` in prose |
| 4.1 | RandomMatrices §5.3 | yes, on main | named, not consumed | Laguerre and Jacobi laws for `β = 1, 2` from Gram matrices with sample sizes at least the dimension |
| 4.1 | RandomMatrices §5.4 | yes, on main | yes | the HCIZ integral for Hermitian `A`, `B` and real `t` |
| 4.1 | JackIntegralTransforms §2.2 | yes, on main | yes | at `λ = 0`: `∫ J_k(−z,x) Δ(x)^(μ−μ₀−1) ω_k = Γ_n(k; μ·1) Δ(z)^(−μ)` for `Re μ > μ₀`, `Re zᵢ > 0`: total mass `1` |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes, on main | yes | `dX = Δ(T)^h dU` under `X = T^(1/2) U T^(1/2)` |
| 4.2 | HypergeometricFunctionsOfMatrixArgument §4.2 | yes, at its open head | yes | beta recurrence at `A = B = ∅`, `b = h`; needs `Re b > θ(m−1)`, and `h = 1 + θ(m−1)` |
| 4.2 | GaussAndConfluentFunctionsOfMatrixArgument §3.2 | yes, at its open head | yes | `₁F₁(a; c; X) = etr(X) ₁F₁(c − a; c; −X)` in its sign convention |
| 4.2 | GaussAndConfluentFunctionsOfMatrixArgument §6.1 | yes, at its open head | yes | tail bound for real `a, c − a > r`; at `(h, a + h)`: `h > r`, `a > r` |
| 4.2 | RandomMatrices §8.2 | yes, on main | yes | Andréief's identity |
| 4.3 | HypergeometricFunctionsOfMatrixArgument §2.3 | yes, at its open head | yes | `C_κ(diag(X, 0))` is `C_κ(X)` or `0` by the number of parts |
| 4.3 | HypergeometricFunctionsOfMatrixArgument §3.2 | yes, at its open head | yes | the orbital integral in rank `l` |
| 4.3 | BesselFunctionsOfMatrixArgumentAndHankelTransforms §2.3 | yes, at its open head | yes | the frame integral for `l ≥ m` |
| Scope and ownership | WilksLambdaAndMANOVA Layers 2–3 | yes, on main | named, not consumed | Wilks' law as a product of independent betas |
| Scope and ownership | NoncentralQuadraticFormsAndGeneralizedCochran Layers 2–3 | yes, on main | named, not consumed | |
| Scope and ownership | QuadraticFormsAndMultivariateTests §§3.2–3.3 | yes, on main | named, not consumed | Hotelling's theorem is §3.3 |
| Scope and ownership | CircularDataInference Layer 1 | yes, on main | named, not consumed | the von Mises–Fisher model |

- Source locators checked against the text: 0; the diff adds or changes no source locator, and no cited source could be read (as in the previous review).
- Library declarations opened at the pin: `noncentralChiSquaredMeasure` (Tau Ceti, `Probability/Distributions/NoncentralChiSquared/Basic.lean`), a Poisson mixture of chi-squared laws of degree `k + 2n` for `k ≥ 0`.
- Cross-roadmap citations resolved: the 50 rows above (every supplier citation of the sections the diff touches, each opened on main or at the supplier's open head); the 40 copied definitions of `Suggested.lean` compared again with the owners' Lean files (four at their open heads, GammaBetaAndLaplaceIntegralsOnMatrixCones on main): all identical.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`. The worker's automatic checks all passed. No file outside the folder differs from the base.
- Elaboration: `lake env lean` on `Suggested.lean`, 13 `sorry` warnings, no error, no other warning, no `set_option`; the diff changes the module docstring only.
- The pull request's text was read against this head: the suppliers on main and open, the pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`), the counts (13 `sorry`, 8 owned definitions) and the four roadmaps named in the scope section agree with it.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, QuadraticFormsAndMultivariateTests, WilksLambdaAndMANOVA (main) and BesselFunctionsOfMatrixArgumentAndHankelTransforms, HypergeometricFunctionsOfMatrixArgument, RieszDistributionsAndFractionalIntegralsOnMatrixCones, GaussAndConfluentFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument (open); the unit-scale gamma law is the Bessel roadmap's `laguerreWeight` (owner of the law at every scale: this roadmap; now tied in *Conventions*); the Laguerre and Jacobi eigenvalue laws at natural parameters are RandomMatrices §5.3 (owner: RandomMatrices, cited); the statistics roadmaps share nothing and are now named in the scope section.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed passages cite no source and none of the seven cited texts could be read; largest share Muirhead, 12 of 25 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–4 state the Wishart, noncentral Wishart, matrix beta and latent-root laws of Constantine (1963), James (1964) and Muirhead (1982) for real and complex fields; the Laguerre and Jacobi ensembles of Forrester (2010) and the Bingham laws of Chikuse (2003) are their special cases. Rests on the README's sources and its downstream section.

## Not verifiable

- Muirhead 1982, Constantine 1963, James 1964, Gupta–Nagar 1999, Forrester 2010, Chikuse 2003, Mathai–Provost–Haubold 2022: no legal copy was reached in the previous review; this change touches none of their locators and the search was not repeated.

## Source issues

- none

## For the human reviewers

- Not tested: Muirhead 1982 carries 12 of the 25 source locators and could not be read, nor could any other cited source; neither the wording nor the arrangement was compared with a source text.
- Licence: the README credits lean-SFMAT (the pull request author's project, Apache 2.0, commit `5b4696c`); its `SFMAT/Distributions/Transforms.lean` uses the names `detPow`, `dimDivRank`, `sqrtConj` that `Suggested.lean` also uses; theorem names and statements differ.
