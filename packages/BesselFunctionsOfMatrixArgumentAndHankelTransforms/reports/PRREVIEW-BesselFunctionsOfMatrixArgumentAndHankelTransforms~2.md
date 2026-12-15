# Review of BesselFunctionsOfMatrixArgumentAndHankelTransforms (pull request #6102 at 4c6ec76)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and all five small corrections of the previous review, and a full second pass found no statement that is false, unsupported or unowned. Every theorem was recomputed, in the scalar case and at `m = 2` in both fields, and every supplier citation was resolved again at the suppliers' present heads. There is one small correction and two format notes, none blocking. None of the four sources could be read legally, so no locator was checked against its text; that is left to the human reviewers.

## C01 — The scalar case of `𝓘_b` (1.1) is stated for real `b` only, although Tau Ceti has the modified Bessel function of complex order

The scalar case reads "for real `b` not in `{0, −1, −2, …}`, `𝓘_b(x) = Γ(b) x^((1−b)/2) I_(b−1)(2√x)`" (line 119), while the companion statement for `𝒥_b` allows complex `b`; a reader concludes that the library limits the modified case to real order. At the pin, `Complex.besselI` in `TauCeti/Analysis/SpecialFunctions/Bessel/ComplexI.lean` is `(z/2)^ν` times `Complex.regularizedHGFun 0 {ν + 1}` at `(z/2)²`, the same shape as Mathlib's `Complex.besselJ` with the sign changed, so the computation of the route gives the identity for every complex `b` off the nonpositive integers. State the `𝓘` half for complex `b` with `Complex.besselI` (the route, the *Needs* line and the Tau Ceti contract then name it in place of the real-order function), or keep the real statement and say that it is the real-order case.

## N01 — Three Tau Ceti declarations are written without code font

Real.besselI, Complex.positiveAxisBesselK and Polynomial.laguerre (1.1, 3.1, 5.1 and the Tau Ceti contract) exist at the pin but are set as plain text, while every other library name is in backticks; in this README plain text otherwise marks a name that is not declared. Put them in code font.

## N02 — The Mathlib contract and the *Needs* lines disagree on three lemmas

The contract lists `MeasureTheory.integral_tsum_of_summable_integral_norm` for 2.1 and 5.1 and `MeasureTheory.integral_integral_swap` for 4.1, 5.1 and 5.5, but none of those *Needs* lines names them, and the 5.1 route uses Tau Ceti's Laguerre polynomial without listing it. Align the two lists.

## Previous findings

- R01 (Fischer norms route, 5.3): repaired. Lines 566–571 now read "the transpose of `X ↦ g X gᴴ` for the trace form is `Y ↦ gᴴ Y g` … the orthogonal projection `T : P_κ → P_μ` commutes with the congruence action of `GL(m, 𝕜)`", and vanish by the supplier's inequivalence statement; a negative control for the unitary group was added (lines 596–598).
- R02 (Sonine's integral absent from Lean): repaired. `sonine` is in `Suggested.lean` (lines 388–404) with the integrability conjunct for `𝒥` and `𝓘`, and §2.2 carries the name.
- C01 (script pointers): repaired; no pointer to `notes/` remains.
- C02 (convergence of the generating series): repaired. Lines 624–632 use `Φ_κ ≥ 0` on the cone, the Laplace integral of `Φ_κ` and the binomial series at `t I`; I recomputed the bound `[b]_κ (1 − ε)^(−mb−|κ|)` and the sum `(1 − t)^(−mb)`.
- C03 (docstring on prose headlines): repaired; the docstring names the eleven corollaries and scalar cases and says why the Fischer norms are not stated.
- C04 (description, "Fischer pairing"): repaired; the description now gives "the spaces `P_κ`, their decomposition, irreducibility and inequivalence, and the invariant line of `Φ_κ`".
- C05 (companion roadmaps): repaired; the consumer is named (MatrixVariateDistributionsAndLatentRoots, whose contract cites §§1.1, 2.1, 2.3, 4.1 of this roadmap) and the product formula is "outside this roadmap".
- N01 (where the Fischer norms belong): applied in 5.3, lines 550–553.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 definitions, rank one, scalar case | `m = 1` at `(1.7, 2.3)`, `(0.4, 5.1)`, `(3.25, 0.6)`; `m = 2` rank one and two; `b = 0, −1, 0.5` | `0.117401510779`, `3.06445482647`; `−0.0363694092`, `61.2747498154`; rank two `0.1092859342` (ℝ), `0.2183795831` (ℂ), product `0.0648057781`; junk `1`, `3.3`; `cos(2√2.3) = −0.99413` | holds |
| 1.2 Bessel system (`bessel_system`) | `m = 1` series; `m = 2`, `x = (1.3, 0.4)`, `b = 1.7`, central differences; confluence from the supplier's system | `x f″ + b f′ = ∓f`; residuals `9.4e−8`, `2.1e−7` (ℝ), `9.2e−8`, `−1.8e−7` (ℂ); `b` for `b − r`: `−0.132802`, `−0.245411` | holds |
| 2.1 Laplace (`laplace_besselJ`) | `m = 1` termwise and at `(0.7, 1.3, 2.0)`; supplier §4.1 with `A = ∅`, `B = {b}` | `Σ (−y)^k s^(−b−k)/k! = s^(−b) e^(−y/s)`; `e^(−1.722117) = 0.178688`; `Re b > r` gives `Re(b − θi) > 0`, admissible | holds |
| 2.2 Sonine (`sonine`) | `m = 1`, `(b, u, y) = (1.6, 1.4, 2.5)` by quadrature; `m = 2` right sides; supplier §4.2 | `0.3878949135` both sides; `𝒥_3(Y) = 0.2543651` (ℝ), `0.2640913` (ℂ), `𝓘_3(Y) = 3.1387558`, `3.1816381`; control `𝒥_1.6(Y) = 0.046756`, `0.200699` | holds |
| 2.3 frames and bound (`integral_exp_frame`, `norm_besselJ_le_one`) | `m = 2`, ℝ, `l = 2, 3` right sides; `m = 1`; Gaussian constant; negative controls | `0.5716946`, `1.7461062`; `0.5942777`, `1.6222268`; `₀F₁(; 1; −a²/4) = J_0(a)`; no `1/4`: `0.2897838`; order `l`: `0.7492692`, `0.7750380`; `b = 0.3`: amplitude `2.861` at `195.5` | holds |
| 3.1 `𝒦_ν` (`integrable_besselK`, `besselK_neg`) | `m = 1` substitution `t = √x u` against the pinned kernel; reflection substitution | `x^(ν/2) ∫ e^(−√x(u+1/u)) u^(ν−1) du = 2 x^(ν/2) K_ν(2√x)`; traces swap, `Δ(T)^(−ν) = Δ(X)^(−ν) Δ(T′)^ν` | holds |
| 3.2 two scales, Mellin (`integral_two_scales_besselK`, `mellin_besselK`) | `m = 1` substitution `t = t′/a`; constants at `m = 1, 2` | `a^(−ν) 𝒦_ν(ab)`; `Γ(1.3)Γ(2.1) = 0.93919`; `Γ_2(1.6)Γ_2(2.5) = 1.50668 · 2.35619 = 3.5500` (ℝ); `Γ_2(2.2)Γ_2(3.8) = 3.17816 · 24.7234 = 78.575` (ℂ) | holds |
| 4.1 Hankel (`exists_hankel`) | Gram of exponentials; `m = 1` termwise; `Γ_2(2.3)`; negative controls | `5.46^(−1.3) = 0.110065` both sides; `s^(−b) e^(−y/s)`; `1.92605` (ℝ), `3.28953` (ℂ); `2.4^(−1.3) = 0.32042` against `6.6667^(−1.3) = 0.08490`; `2.8·1.8·2.3 = 11.592`, `7.59·2.99 = 22.6941` | holds |
| 4.2 Fourier (`fourier_gram`) | `f = etr(−X) tr X`, `m = l = 2`, ℝ; `m = 1`, `l = 2` against the scalar radial transform | `π² e^(−0.3875) · 1.6125 = 10.802`; `2π ∫ f(ρ²) J_0(ρ\|b\|) ρ dρ`, the supplier's form at `n = 2`, `b = 2πξ` | holds |
| 5.1 expansion (`laguerre_eq_sum`) | binomial coefficients of `(3, 1)` solved exactly; `κ = (1,0), (2,0), (2,1)` at `m = 2`; Laplace transforms of both sides | `1,4,7/3,11/3,14/5,6/5,1` (ℝ), `1,4,2,4,8/3,4/3,1` (ℂ); `1.15`; `3.46375`, `3.343333`; `1.2895`, `1.6755`; `L(0) = 11.968`, `8.448` | holds |
| 5.2 Laplace image (`laplace_laguerre`) | `S = 1.6 I`, `κ = (2,1)`, `b = 1.9`, ℝ; `A = S(S − I)⁻¹` | `7.714 · 0.167627 · 0.052734 = 0.068190`; `A⁻¹ = I − S⁻¹`, `Δ(S − I)Δ(A) = Δ(S)` | holds |
| 5.3 orthogonality, Fischer norms, completeness (`laguerre_orthogonal`, `laguerre_complete`) | norms at `b = 2.4`, four partitions, both fields; Fischer values from `C_κ(I)`; adjoint relation; Cauchy–Schwarz range | `1.2,6.12,6.84,19.38` (ℝ), `1.2,5.44,6.72,17.136` (ℂ); `1/2,3/4,3/2,15/8,5/4` and `1/2,2/3,2,3/2,3/2`; `⟨T(p∘g),q⟩ = ⟨(Tp)∘g,q⟩`; `2T + I > 0` | holds |
| 5.4 generating function (`hasSum_laguerre_zonal`) | `m = 1` to 60 terms; `m = 2`, `b = 1.7`, exact coefficients to degree 12 | `1.2081128610` both sides; `1.14403167` against `1.1440316607` (ℝ), `1.14219201` against `1.1421920015` (ℂ); dominating sum `(1 − t)^(−mb)` | holds |
| 5.5 eigenfunctions (`hankel_laguerre`) | Laplace transforms after `X ↦ X/2`; `m = 1`, `b = 0.4`, `k = 2`, `y = 1.1` | `[b]_κ Δ(S + I)^(−b) Φ_κ(±(S − I)(S + I)⁻¹)`; `e^(−1.1) · (0.56 − 6.16 + 4.84) = −0.252982` | holds |
| 5.6 rectangles (`laguerre_rectangle`) | `m = 2`, `b = 1.9`, `X = diag(1.3, −0.4)`, expansion and `₁F₁` separately; Kummer form | `0.88`, `−3.5216` (ℝ), `0.38`, `−3.7766` (ℂ) both ways; `(2,0)`: `3.46375` against `−1.048095`, `3.343333` against `−2.208538`; Kummer `−0.0773364`, `−0.1629627` both sides | holds |
| C01, scalar `𝓘` | definitions opened at the pin | `Real.besselI` is the real part of `(x/2)^ν 𝐅(ν + 1; (x/2)²)`; `Complex.besselI` the same for complex `ν`, `z` | C01 |

Supplier citations of the sections (all added by this pull request), resolved at the present heads of the five open suppliers and on main:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | GammaBetaAndLaplaceIntegralsOnMatrixCones Conventions, §3.5 | yes | yes | 17 copied definitions identical to its file |
| Conventions | ZonalPolynomialsOfMatrixArgument Conventions | yes | yes | 13 copied definitions identical |
| Conventions | HypergeometricFunctionsOfMatrixArgument Conventions | yes | yes | 5 copied definitions identical |
| Conventions | RieszDistributionsAndFractionalIntegralsOnMatrixCones §2.1, §5.1 | yes | yes | `rieszDensity`, `gramH` identical |
| Conventions | GaussAndConfluentFunctionsOfMatrixArgument Conventions | yes | yes | `coordDeriv` identical |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes | yes | absolute convergence, admissible `B`, in the region |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §2.3 | yes | yes | rank one, no lower parameter a nonpositive integer, `p ≤ q` |
| 1.1 | GaussAndConfluentFunctionsOfMatrixArgument §4.1 | yes | yes | real-analytic on `ℝ^m` for `p ≤ q` |
| 1.2 | GaussAndConfluentFunctionsOfMatrixArgument §4.1 | yes | yes | |
| 1.2 | GaussAndConfluentFunctionsOfMatrixArgument §4.3 | yes | yes | all `a`, admissible `c`, injective `x` |
| 1.2 | HypergeometricFunctionsOfMatrixArgument §4.4 | yes | yes | upper confluence, real `c → ∞`, `p ≤ q` |
| 2.1 | HypergeometricFunctionsOfMatrixArgument §1.2 | yes | yes | cancellation is a prose corollary there |
| 2.1 | HypergeometricFunctionsOfMatrixArgument §2.2 | yes | yes | `₀F₀ = etr`, in prose there |
| 2.1 | HypergeometricFunctionsOfMatrixArgument §4.1 | yes | yes | case `p < q`, every self-adjoint `Y` |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | equality almost everywhere on the cone |
| 2.2 | HypergeometricFunctionsOfMatrixArgument §1.2 | yes | yes | |
| 2.2 | HypergeometricFunctionsOfMatrixArgument §4.2 | yes | yes | `Re a, Re b > r`, admissible `B`, absolute convergence |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 | yes | yes | constant `π^(dlm/2)/Γ_m(lθ)` |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 2.3 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1 | yes | yes | `gramH` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | invariance of `d_*X` under congruence and inversion |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | integrability exactly for `Re s > θ(j − 1)` |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | `Γ_m(s) Δ_s(S⁻¹)` at real points |
| 4.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 4.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes | yes | the growth bound is derived from its series |
| 4.1 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | `\|Φ_κ(X)\| ≤ c^\|κ\|` |
| 4.1 | ZonalPolynomialsOfMatrixArgument §4.4 | yes | yes | positive semidefinite `X`, `Y` |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 | yes | yes | |
| 4.2 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1 | yes | yes | |
| 5.1 | ZonalPolynomialsOfMatrixArgument §5.2 | yes | yes | uniqueness, `c₀ = 1`, top degree, degree sums |
| 5.1 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | every self-adjoint free argument |
| 5.1 | HypergeometricFunctionsOfMatrixArgument §4.1 | yes | yes | domination |
| 5.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.2 | ZonalPolynomialsOfMatrixArgument §5.2 | yes | yes | |
| 5.2 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | |
| 5.3 | ZonalPolynomialsOfMatrixArgument §3.1 | yes | yes | irreducibility and inequivalence for `GL(m, 𝕜)`, as the route now uses |
| 5.3 | ZonalPolynomialsOfMatrixArgument §4.2 | yes | yes | |
| 5.3 | HypergeometricFunctionsOfMatrixArgument §3.2 | yes | yes | orbital integral as the two-argument `₀F₀` |
| 5.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.4 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | |
| 5.4 | ZonalPolynomialsOfMatrixArgument §4.2 | yes | yes | `C_κ ≥ 0` on positive semidefinite matrices |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.1 | yes | yes | semidefinite `X`, self-adjoint `Y` |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | `I ± X` in the cone, absolute convergence |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | |
| 5.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.6 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | finite form, `\|κ\| ≤ mN` |
| 5.6 | HypergeometricFunctionsOfMatrixArgument §2.4 | yes | yes | |
| 5.6 | GaussAndConfluentFunctionsOfMatrixArgument §3.2 | yes | yes | all `a`, admissible `c` |
| 4.1, 5.5 Checks | SpecialFunctionsMotionGroupsBessel §5.2 | yes (main) | yes | unitary involution of `L²(r dr)`, `ν > −1`, Laguerre eigenfunctions |
| 4.2 Check | SpecialFunctionsMotionGroupsBessel §5.3 | yes (main) | yes | agrees at `n = 2` |
| contracts | SpecialFunctionsBessel §2.3 | yes (main) | yes | the `₀F₁` forms |
| 5.3 Check | LaguerreJacobi §2.3 | yes (main) | yes | `Γ(n + α + 1)/n!` gives `k!(b)_k` |
| Scope | StandardDistributions §6.4 | yes (main) | yes | density at covariance `I/2` is `etr(−A) Δ^(n/2−h)/Γ_p(n/2)` |
| Scope | JackIntegralTransforms §1.2 | yes (main) | yes | the kernel `J_k` |

- Source locators checked against the text: 0 of 43 (Faraut–Korányi 21, Herz 14, Muirhead 5, Terras 3; the repair changed no locator); none of the four texts could be read.
- Library declarations opened at the pins: 10 (`Complex.besselJ` in `Mathlib/Analysis/SpecialFunctions/Bessel.lean`; `Real.besselI` in `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`; `Complex.besselI` in `TauCeti/Analysis/SpecialFunctions/Bessel/ComplexI.lean`; `Complex.positiveAxisBesselK` in `TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`; `Polynomial.laguerre` in `TauCeti/RingTheory/Polynomial/Laguerre/Basic.lean`; `Polynomial.laguerreMeasure` in `TauCeti/Analysis/SpecialFunctions/Laguerre/Measure.lean`; `TauCeti.selfAdjointDiagonal` and `Matrix.UnitaryGroup.selfAdjointConj` in `TauCeti/Analysis/Matrix/SelfAdjoint.lean`; `TauCeti.haarProb` in `TauCeti/RepresentationTheory/Compact/Haar.lean`; `GaussianFourier.integral_cexp_neg_mul_sq_norm_add` by its elaborated type). No Fischer pairing on polynomial functions exists in either library.
- Cross-roadmap citations resolved: 59 rows above, all found; the 38 copied definitions agree with the suppliers' files at their present heads; the consumer's contract cites §§1.1, 2.1, 2.3, 4.1 and copies `besselI` and `rieszMeasure` unchanged.
- Automatic checks: all passed; nothing changes outside the folder. Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`.
- Elaboration: the file elaborates with 18 `sorry` warnings and nothing else. A probe copy with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | sorry` closed none of the 18 theorems (15 fell through, 3 timed out in `rfl`): no statement is padding. The elaborated types of `sonine`, `norm_besselJ_le_one`, `fourier_gram` and `exists_hankel` were compared with the README; every declaration carries its binders in its own signature.
- Headlines: 18 in the README with a Lean name, 18 in the file; twelve prose targets, of which the Fischer norms alone are a theorem of their own, named in the module docstring with the missing carrier.
- Downstream use: the Hankel transform of §4.1 (Summary; description), 6 clauses: `L²(R_b)` → `rieszMeasure` on the suppliers' `rieszDensity` and `coordVolume`, Mathlib `MeasureTheory.Lp`; `b > r` → hypothesis; isometric equivalence → Mathlib `LinearIsometryEquiv`; involution → conjunct; exponentials → suppliers' `pairing`, `detPow`, `hermInv`; agreement with the integral → `hankel` on `besselJ`, `sqrtConj`. In Lean as `exists_hankel`.
- Downstream use: the Laplace characterization of §2.1 and the frame integrals of §2.3 (*Downstream consumers*; the consumer's §§2.1, 2.2, 4.3), 5 and 4 clauses: `Re b > r`, `S > 0`, self-adjoint `Y` → hypotheses; integrand → `besselJ`, `besselI`, `sqrtConj`, `invMeasure`; value → HypergeometricFunctionsOfMatrixArgument §§4.1, 1.2, 2.2; `l ≥ m`, `A` → hypotheses; Haar average → `TauCeti.haarProb`, `frameEmbedding`; value → `besselJ`, `besselI`, `gramH`. In Lean as `laplace_besselJ` and `integral_exp_frame`.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, GaussAndConfluentFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument, MatrixVariateDistributionsAndLatentRoots, SpecialFunctionsBessel, SpecialFunctionsConfluent, SpecialFunctionsCoulomb; nothing shared (each of the first five names this roadmap as the owner of the Bessel functions, Hankel transform and Laguerre polynomials of matrix argument; the scalar Hankel transform stays with SpecialFunctionsMotionGroupsBessel and the type-A kernel with JackIntegralTransforms, both cited). Ownership against the other open pull requests was checked by search of their heads; the Fischer norms of products of minors in IntegralWeylModulesOfGeneralLinearGroups concern integral polynomials on rectangular matrices, another object.

Source independence: 0 passages compared with 0 sources, since none of the four texts could be read; largest share Faraut–Korányi, 21 of 43 locators; contents not compared with Faraut–Korányi, whose table of contents could not be read (by the README's own locators Layers 2 and 4 each draw on its chapters XV and XVI, and Layers 3, 4, 5 are Herz's §§5, 3, 4).

Research link: the layers state, for both fields, the Bessel functions, Hankel transform and Laguerre polynomials of Herz (1955) and Faraut–Korányi (1994), which Muirhead (1982) uses for noncentral Wishart laws and which Rösler's product formula builds on; this rests on the README's Summary, *Downstream consumers* and *Beyond this roadmap*, not on a text I read.

## Not verifiable

- All 43 locators into Herz (1955), Faraut–Korányi (1994), Muirhead (1982) and Terras (2016): the sources service found no legal copy (the Annals paper only on JSTOR, the Oxford book refused by the publisher's page, the other two books paywalled), and the sources cache holds none of them.
- That Herz's Theorem 3.1 covers all `b > r`, the relation `B_δ = 𝒦_(−δ)` to Herz's second kind, and the description's remark that the proof of Herz's Theorem 4.6 covers invariant functions only: the text could not be read. The statements were checked through their routes and by computation, not against the source.
- The Monte Carlo and nested-quadrature Checks at `m = 2` (2.1, 2.3 in the complex case, 3.1, 3.2, 5.2 at non-scalar `S`, 5.5) and the grid maxima of the bound Checks were not rerun; their closed-form sides and scalar cases were recomputed.
- The two earlier formalizations named in *Prior formalization* were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi has the largest share of the locators (21 of 43) and could not be read, nor could Herz, Muirhead or Terras: wording and arrangement were not compared with any source.
- **Licence.** *Prior formalization* (README lines 820–836) says the author's projects lean-SFMAT and lean-DLMF (Apache 2.0) state these targets for real symmetric matrices; whether `Suggested.lean` adapts them was not checked.
