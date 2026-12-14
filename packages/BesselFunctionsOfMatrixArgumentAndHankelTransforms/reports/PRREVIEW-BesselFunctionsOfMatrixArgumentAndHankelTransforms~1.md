# Review of BesselFunctionsOfMatrixArgumentAndHankelTransforms (pull request #6102 at 8463e73)

**Verdict:** needs changes

**Summary.** Needs changes, for two points. The route for the Fischer norms in §5.3 derives the orthogonality of the spaces `P_κ` from Schur's lemma for the unitary group, under which they are neither irreducible nor disjoint, so the step proves nothing. Sonine's integral, which the Summary names as a result and §2.2 states, is statable with the definitions already in `Suggested.lean` and is absent from it. Every stated theorem I recomputed held, in the scalar case, at `m = 2` in both fields and against the suppliers' sections. There are five small corrections and one format note. None of the four sources could be read legally, so no locator was checked; that is left to the human reviewers.

## R01 (P2) — In the route for the Fischer norms (§5.3), unitarity of the Fischer pairing under `U(m, 𝕜)` does not give the orthogonality of the `P_κ`

The route (lines 566–568) says: "the congruence action of `U(m, 𝕜)` is unitary for the Fischer pairing, so the inequivalent irreducible spaces `P_κ` … are orthogonal by Schur's lemma". The Fischer norms are the one target of this roadmap that no supplier states and that the orthogonality theorem rests on, and an implementer who follows this step is stuck: ZonalPolynomialsOfMatrixArgument §3.1 states irreducibility and inequivalence for the congruence action of `GL(m, 𝕜)`, not of the unitary group. Under `U(m, 𝕜)` every `P_κ` contains the invariant line of `Φ_κ`, so the `P_κ` are reducible and share the trivial constituent.

A witness at `m = 2`: the map `P_(2) → P_(1,1)`, `p ↦ p(I) · det`, is nonzero (`Φ_(2)(I) = 1`) and commutes with `U(2, 𝕜)`. Accordingly `B(p, q) = ⟨p, q⟩ + p(I) q(I)` on degree 2 is a positive definite form invariant under `U(2, 𝕜)` with `B(Φ_(2), Φ_(1,1)) = 1`, while `⟨Φ_(2), Φ_(1,1)⟩ = 0` (the README's own Check). So invariance under the unitary group does not force orthogonality.

The smallest change is to use the adjoint relation for the whole group: the transpose of `X ↦ g X gᴴ` for the trace form is `Y ↦ gᴴ Y g`, so `⟨p(g · gᴴ), q⟩ = ⟨p, q(gᴴ · g)⟩` for `g ∈ GL(m, 𝕜)`. Then the orthogonal projection `T` of `P_κ` to `P_μ` satisfies `⟨T(p ∘ g), q⟩ = ⟨p, q ∘ gᴴ⟩ = ⟨(Tp) ∘ g, q⟩` for `q ∈ P_μ`, commutes with the congruence action, and vanishes by the inequivalence statement of ZonalPolynomialsOfMatrixArgument §3.1. The value `|κ|!/C_κ(I)` and the rest of the route stand (I recomputed `⟨Φ_(1), Φ_(1)⟩ = 1/m` and `⟨det, det⟩ = 3/2` at `m = 2`, `𝕜 = ℝ` by hand).

## R02 (P2) — Sonine's integral is named in the Summary, is statable at the pins, and is not in `Suggested.lean`

The Summary lists it among the results ("they satisfy Sonine's integral, which raises the index by a beta average"), §2.2 is devoted to it, and the bound of §2.3 for non-integer `b` rests on it. Lines 196–199 explain that it "stays in prose" because it composes supplier statements, but the Laplace characterization of §2.1 is a composition of the same kind and is stated. A headline that can be written with the file's definitions belongs in the acceptance test. The following elaborates when appended to the file, with no new definition:

```lean
theorem sonine {b u : ℂ} (hb : theta 𝕜 * ((m : ℝ) - 1) < b.re)
    (hu : theta 𝕜 * ((m : ℝ) - 1) < u.re) (Y : Herm 𝕜 m) :
    IntegrableOn (fun U => detPow U (b - dimDivRank 𝕜 m) *
        detPow (idH 𝕜 m - U) (u - dimDivRank 𝕜 m) * besselJ 𝕜 b (sqrtConj U Y))
        {U | U ∈ posCone 𝕜 m ∧ idH 𝕜 m - U ∈ posCone 𝕜 m} (coordVolume 𝕜 m) ∧
      besselJ 𝕜 (b + u) Y = coneGamma 𝕜 m (b + u) / (coneGamma 𝕜 m b * coneGamma 𝕜 m u) *
        ∫ U in {U | U ∈ posCone 𝕜 m ∧ idH 𝕜 m - U ∈ posCone 𝕜 m},
          detPow U (b - dimDivRank 𝕜 m) * detPow (idH 𝕜 m - U) (u - dimDivRank 𝕜 m) *
            besselJ 𝕜 b (sqrtConj U Y) ∂coordVolume 𝕜 m := by
  sorry
```

State it (with the `𝓘` form as a second conjunct if wanted), or remove it from the Summary's list of results and say in the module docstring that it is a corollary kept in prose.

## C01 — The Checks point to eight scripts under `notes/` that are not in the folder

Twenty-six pointers such as `notes/check_transforms.py` (eight distinct files) end the Checks. The folder holds `README.md`, `Suggested.lean` and `metadata.toml`, so a reader who wants to rerun a Check finds nothing. Drop the pointers (each Check already says what is computed), or say once where the scripts are published.

## C02 — The absolute convergence of the generating series (§5.4) does not follow from the two inputs the route names

Lines 619–621 derive it "from the bound `|C_κ(Z)| ≤ C_κ(I) ρ^|κ|` … and the finite expansion 5.1". The finite expansion bounds `|L^b_κ(X)|` only through the binomial coefficients `c_σ`, and no cited section bounds them: ZonalPolynomialsOfMatrixArgument §5.2 gives their sums over each degree, not their signs. A route that uses only cited statements: from the integral of §5.1, `Φ_κ ≥ 0` on the cone and the growth bound of the kernel used in §4.1, `|L^b_κ(X)| ≤ C_ε etr(X) ∫ etr(−(1−ε)Y) Φ_κ(Y) R_b(dY) = C_ε etr(X) [b]_κ (1−ε)^(−mb−|κ|)` (ZonalPolynomialsOfMatrixArgument §5.4), and `Σ_κ [b]_κ C_κ(I) t^|κ|/|κ|! = (1 − t)^(−mb)` at `t = ρ/(1−ε) < 1` (its §5.3). Either cite the nonnegativity of the `c_σ` with a locator, or use this bound.

## C03 — The module docstring calls the thirteen prose targets "headlines" without naming them or saying why they are not stated

The docstring (lines 10–13 of `Suggested.lean`) and the Coverage convention say that "the other headlines of the README are targets of the same standing, stated in prose". Twelve of the thirteen are corollaries, scalar cases or comparisons (continuity, rank one, the three `m = 1` cases, uniqueness of the kernel, symmetry of the kernel, values, mean zero, basis, Kummer form) and are rightly prose; the thirteenth, the Fischer norms of §5.3, is a theorem of its own that lacks a carrier (a Fischer pairing on polynomial functions of `Herm 𝕜 m`). Say so in the docstring: name the Fischer norms as not stated and what is missing, and call the rest corollaries.

## C04 — The description labels ZonalPolynomialsOfMatrixArgument §3.1 "Fischer pairing", which that section does not state

The description's list of consumed sections of ZonalPolynomialsOfMatrixArgument opens its parenthesis with "Fischer pairing" for §3.1. At that roadmap's head §3.1 states the spaces `P_κ`, their decomposition, the mean value, irreducibility and inequivalence; the Fischer inner product appears only inside its proof route. The README's own contract has it right ("the spaces `P_κ`, their decomposition, irreducibility and inequivalence, and the invariant line of `Φ_κ`"). Replace "Fischer pairing" by that wording.

## C05 — "Companion roadmaps" are given ownership but exist nowhere

*Downstream consumers* (lines 704–709) describes two companion roadmaps, and *Scope and ownership* (lines 736–737) says that distributions of latent roots and the matrix Bessel product formula "belong to companion roadmaps". No roadmap on main and no open pull request plans either subject (I searched both for latent roots, Wishart expansions and hypergroups). Say that they are outside this roadmap and planned; *Beyond this roadmap* already says what the product formula would still need.

## N01 — The Fischer norms are a statement about the supplier's objects

The orthogonality of the `P_κ` and `⟨Φ_κ, Φ_κ⟩ = |κ|!/C_κ(I)` (§5.3) concern the spherical polynomials of ZonalPolynomialsOfMatrixArgument and belong with its Layer 3, whose §3.1 route already uses the Fischer inner product. One sentence saying so would tell a later reader where to look.

## Verified sound

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1 scalar case, rank one | `m = 1`, `b = 1.7`, `x = 2.3`; `b = 0, −1`; `m = 2` rank two | series `0.117401`; `J_(b−1)(2√x) = x^((b−1)/2) ₀F₁/Γ(b)`; junk `1`, `3.3`; rank two `0.1092859342` (ℝ), `0.2183795831` (ℂ, also by determinants); product `0.0648057781` | holds |
| 1.2 Bessel system (`bessel_system`) | `m = 1`; `m = 2`, `x = (1.3, 0.4)`, `b = 1.7`, exact derivatives to degree 45; confluence from the supplier's system | `x f″ + b f′ = ∓f`; residual `5.6e−17` (ℝ), `−2.2e−16` (ℂ); `b` for `b − r`: `−0.132802`, `−0.245411`; rescaled Kummer system matches | holds |
| 2.1 Laplace (`laplace_besselJ`) | termwise; `m = 1` at `(0.7, 1.3, 2)`, `(2.5, 0.8, 5)`; `m = 2` right sides | `Σ (−1)^k C_κ(S⁻¹Y)/k! = etr(−S⁻¹Y)`; `0.178688`, `0.0033724`; `etr(−S⁻¹Y) = 1.98962` (ℝ), `1.75117` (ℂ); `etr(−SY) = 0.80252`; `Re b > r` implies admissible | holds |
| 2.2 Sonine | supplier §4.2 with `A = ∅`, `B = {b}` | gives `pFq(b; b + u, b; Y)`, common `b` cancels; `b` admissible since `Re b > r` | holds; not in Lean (R02) |
| 2.3 frames and bound | `m = 1`, `l = 2` (ℝ), `l = 1` (ℂ); `m = l = 2` (ℝ) through `O(2)`; Jacobian; below range | `J_0(\|a\|)` both; `(J_0(2.1190) + J_0(0.2236))/2 = 0.5718` vs `0.57169`; `Δ(S)^(−lθ)`; `𝒥_0.7(22.25 I) = 5.031964` (ℝ), `𝒥_1.2(25.25 I) = 3.667260` (ℂ) | holds |
| 3.1 `𝒦_ν`, reflection (`integrable_besselK`, `besselK_neg`) | `m = 1`; substitution `T = X^(1/2) T′⁻¹ X^(1/2)`; pinned kernel at `c = 2√x` | `∫ e^(−t−x/t) t^(ν−1) dt = 2x^(ν/2) K_ν(2√x)`; traces swap, `Δ(T)^(−ν) = Δ(X)^(−ν) Δ(T′)^ν`; `t = √x u` gives `2 x^(ν/2)` times the pinned integral | holds |
| 3.2 two scales, Mellin | substitution `T = A^(−1/2) T′ A^(−1/2)`; Tonelli; `m = 1`, `m = 2` constants | `Δ(A)^(−ν) 𝒦_ν(A^(1/2) B A^(1/2))`; `Γ_m(s) Δ(T)^s` then `Γ_m(s + ν)`; `Γ(1.3)Γ(2.1) = 0.93919`; `Γ_2(1.6)Γ_2(2.5) = 3.5500` (ℝ), `Γ_2(2.2)Γ_2(3.8) = 78.575` (ℂ) | holds |
| 4.1 Hankel (`exists_hankel`) | Gram of exponentials; `U²`; `m = 1`; negative controls | `Δ(S)Δ(T)Δ(S⁻¹ + T⁻¹) = Δ(S + T)`: `5.46^(−1.3) = 0.110065` both sides; `Δ(S)^(−b)Δ(S⁻¹)^(−b) = 1`; `2ρ^(2b−1)dρ/Γ(b)`; `0.32042` vs `0.08490`; `Γ_2(3.8)/Γ_2(2.3) = 11.592`, `22.694` | holds |
| 4.2 Fourier (`fourier_gram`) | Gaussian `f`; `f = etr(−X) tr X` | both sides `π^(θlm) etr(−BᴴB/4)`; `π² e^(−0.3875)(1.6125) = 10.802` (ℝ), `π⁴ e^(−0.4)(3.6) = 235.06` (ℂ) | holds |
| 5.1 expansion (`laguerre_eq_sum`) | Laplace transforms of both sides; `m = 1`; `m = 2` exact | both `[b]_κ Δ(S)^(−b) Φ_κ(I − S⁻¹)`; `−1.0910`; `c_(3,1)` as in the README, both fields, exactly; `1.2895`, `1.6755`; `L(0) = 11.968`, `8.448` | holds |
| 5.2 Laplace image | `A = S(S − I)⁻¹`; scalar `S` | `A⁻¹ = I − S⁻¹`, `Δ(S − I)Δ(A) = Δ(S)`; `[b]_κ s^(−2b)(1 − 1/s)³` at `m = 2`, `κ = (2,1)` | holds |
| 5.3 orthogonality, completeness, Fischer norms | norms at `b = 2.4`; Fischer values; Muirhead normalization; `m = 1` | `1.2, 6.12, 6.84, 19.38` (ℝ), `1.2, 5.44, 6.72, 17.136` (ℂ); `1/2, 3/4, 3/2, 15/8, 5/4` and `1/2, 2/3, 2, 3/2, 3/2`; `k! Γ_m(b)[b]_κ C_κ(I)/C_κ(I)²`; `k!(b)_k` | theorems hold; route step invalid (R01) |
| 5.4 generating function | `m = 1`; `m = 2`, `b = 1.7`, exact coefficients to degree 16; convergence | `(1 − z)^(−b) e^(−xz/(1−z))`; `1.1440316607` both sides (ℝ), `1.1421920015` (ℂ); `\|L_κ(X)\| ≤ C_ε etr(X)[b]_κ(1−ε)^(−mb−\|κ\|)` | holds; route sentence incomplete (C02) |
| 5.5 eigenfunctions (`hankel_laguerre`) | Laplace transforms; `m = 1`, `b = 0.4`, `k = 2`, `y = 1.1` | `[b]_κ Δ(S + I)^(−b) Φ_κ(±(S − I)(S + I)⁻¹)`, ratio `(−1)^\|κ\|`; `ℓ(1.1) = 0.56 · (−1.357143) e^(−1.1) = −0.252982` | holds |
| 5.6 rectangles (`laguerre_rectangle`) | `c_σ` from `Δ(I + X)^N`; `m = 2`, `b = 1.9`, `X = diag(1.3, −0.4)` | `c_σ = (−1)^\|σ\| [−N]_σ C_σ(I)/\|σ\|!`; `0.88`, `−3.5216` (ℝ), `0.38`, `−3.7766` (ℂ) both ways; `(2,0)`: `3.46375` vs `−1.048095`, `3.343333` vs `−2.208538` | holds |

Supplier citations of the sections (all added by this pull request), resolved at the open heads of the five suppliers and on main:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | GammaBetaAndLaplaceIntegralsOnMatrixCones Conventions, §3.5 | yes | yes | 17 definitions identical to its file |
| Conventions | ZonalPolynomialsOfMatrixArgument Conventions | yes | yes | 13 definitions identical |
| Conventions | HypergeometricFunctionsOfMatrixArgument Conventions | yes | yes | 5 definitions identical |
| Conventions | RieszDistributionsAndFractionalIntegralsOnMatrixCones §2.1, §5.1 | yes | yes | `rieszDensity`, `gramH` identical |
| Conventions | GaussAndConfluentFunctionsOfMatrixArgument Conventions | yes | yes | `coordDeriv` identical |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes | yes | absolute convergence, admissible `B`, `p ≤ q` |
| 1.1 | HypergeometricFunctionsOfMatrixArgument §2.3 | yes | yes | rank one, no lower parameter a nonpositive integer |
| 1.1 | GaussAndConfluentFunctionsOfMatrixArgument §4.1 | yes | yes | analyticity of eigenvalue functions, `p ≤ q` |
| 1.2 | GaussAndConfluentFunctionsOfMatrixArgument §4.1 | yes | yes | domination on polydiscs is in its route |
| 1.2 | GaussAndConfluentFunctionsOfMatrixArgument §4.3 | yes | yes | all `a`, admissible `c`, injective `x` |
| 1.2 | HypergeometricFunctionsOfMatrixArgument §4.4 | yes | yes | upper confluence, real `c → ∞` |
| 2.1 | HypergeometricFunctionsOfMatrixArgument §1.2 | yes | yes | cancellation is a prose corollary there |
| 2.1 | HypergeometricFunctionsOfMatrixArgument §2.2 | yes | yes | `₀F₀ = etr`, consumed in prose there |
| 2.1 | HypergeometricFunctionsOfMatrixArgument §4.1 | yes | yes | case `p < q`, every self-adjoint `Y` |
| 2.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | uniqueness almost everywhere on the cone |
| 2.2 | HypergeometricFunctionsOfMatrixArgument §1.2 | yes | yes | |
| 2.2 | HypergeometricFunctionsOfMatrixArgument §4.2 | yes | yes | `Re a, Re b > r`, admissible `B` |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 | yes | yes | constant `π^(dlm/2)/Γ_m(lθ)` |
| 2.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 2.3 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1 | yes | yes | `gramH` |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | invariance under congruence and inversion |
| 3.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | integrability range |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1 | yes | yes | |
| 3.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | `Γ_m(s) Δ_s(S⁻¹)` at real points |
| 4.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§4.1, 4.3 | yes | yes | |
| 4.1 | HypergeometricFunctionsOfMatrixArgument §2.1 | yes | yes | the growth bound is derived from its route |
| 4.1 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | `\|Φ_κ(X)\| ≤ c^\|κ\|` |
| 4.1 | ZonalPolynomialsOfMatrixArgument §4.4 | yes | yes | positive semidefinite `X`, `Y` |
| 4.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5 | yes | yes | |
| 4.2 | RieszDistributionsAndFractionalIntegralsOnMatrixCones §5.1 | yes | yes | |
| 5.1 | ZonalPolynomialsOfMatrixArgument §5.2 | yes | yes | uniqueness, `c₀ = 1`, top degree |
| 5.1 | ZonalPolynomialsOfMatrixArgument §5.4 | yes | yes | every self-adjoint `Y` |
| 5.1 | HypergeometricFunctionsOfMatrixArgument §4.1 | yes | yes | domination |
| 5.1 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.2 | ZonalPolynomialsOfMatrixArgument §§5.2, 5.4 | yes | yes | |
| 5.3 | ZonalPolynomialsOfMatrixArgument §3.1 | yes | yes, for `GL(m, 𝕜)` | not for the unitary group (R01) |
| 5.3 | ZonalPolynomialsOfMatrixArgument §4.2 | yes | yes | |
| 5.3 | HypergeometricFunctionsOfMatrixArgument §3.2 | yes | yes | orbital integral as the two-argument `₀F₀` |
| 5.3 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.4 | ZonalPolynomialsOfMatrixArgument §3.3 | yes | yes | not enough alone for convergence (C02) |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.1 | yes | yes | semidefinite `X`, self-adjoint `Y` |
| 5.4 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | `I ± X` in the cone |
| 5.4 | GammaBetaAndLaplaceIntegralsOnMatrixCones §§4.1, 4.3 | yes | yes | |
| 5.5 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 | yes | yes | |
| 5.6 | ZonalPolynomialsOfMatrixArgument §5.3 | yes | yes | finite form |
| 5.6 | HypergeometricFunctionsOfMatrixArgument §2.4 | yes | yes | |
| 5.6 | GaussAndConfluentFunctionsOfMatrixArgument §3.2 | yes | yes | admissible `c` |
| 4.1, 5.5 Checks | SpecialFunctionsMotionGroupsBessel §5.2 | yes (main) | yes | unitary involution of `L²(r dr)`, `ν > −1` |
| 4.2 Check | SpecialFunctionsMotionGroupsBessel §5.3 | yes (main) | yes | agrees at `n = 2` with `b = 2πξ` |
| contracts | SpecialFunctionsBessel §2.3 | yes (main) | yes | the `₀F₁` forms |
| 5.3 Check | LaguerreJacobi §2.3 | yes (main) | yes | `Γ(n + α + 1)/n!` gives `k!(b)_k` |
| Scope | StandardDistributions §6.4 | yes (main) | yes | density at covariance `I/2` is `etr(−A) Δ^(n/2−h)/Γ_p(n/2)` |
| Scope | JackIntegralTransforms §1.2 | yes (main) | yes | the kernel `J_k` |

- Source locators checked against the text: 0 of 43 (Faraut–Korányi 21, Herz 14, Muirhead 5, Terras 3); none of the four texts could be read.
- Library declarations opened at the pins: 9 (`Complex.besselJ` in `Mathlib/Analysis/SpecialFunctions/Bessel.lean`; `Complex.regularizedHGFun` in `Mathlib/Analysis/SpecialFunctions/RegularizedHypergeometric.lean`; `Real.besselI` in `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`; `Complex.positiveAxisBesselK` in `TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`; `Polynomial.laguerre` in `TauCeti/RingTheory/Polynomial/Laguerre/Basic.lean`; `Polynomial.laguerreMeasure` in `TauCeti/Analysis/SpecialFunctions/Laguerre/Measure.lean`; `TauCeti.selfAdjointDiagonal` and `Matrix.UnitaryGroup.selfAdjointConj` in `TauCeti/Analysis/Matrix/SelfAdjoint.lean`; `TauCeti.haarProb` in `TauCeti/RepresentationTheory/Compact/Haar.lean`); each says what the README says of it.
- Cross-roadmap citations resolved: 53 rows above, all found; the 38 copied definitions agree with the suppliers' files at their heads.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`.
- Elaboration: a probe copy of the file with each `sorry` replaced by `first | rfl | (simp; done) | infer_instance | sorry` left all 17 theorems open (no statement is padding); the Sonine statement of R02 elaborated; the elaborated types of `fourier_gram`, `exists_hankel`, `laguerre_complete` and `hasSum_laguerre_zonal` match the README (the matrix integral of `fourier_gram` is against product Lebesgue measure).
- Headlines: 17 in the README with a Lean name, 17 in the file; Sonine's integral statable and absent (R02); Fischer norms lack a carrier (C03).
- Downstream use: the Hankel transform of §4.1 (Summary; description), 6 clauses: `L²(R_b)` → `rieszMeasure` on the suppliers' `rieszDensity` and `coordVolume`, Mathlib `Lp`; `b > r` → hypothesis; isometric equivalence → Mathlib `LinearIsometryEquiv`; involution → conjunct; exponentials → suppliers' `pairing`, `detPow`, `hermInv`; agreement with the integral → `hankel` on `besselJ`, `sqrtConj`. In Lean as `exists_hankel`.
- Downstream use: the Laplace characterization of §2.1 (named by *Downstream consumers* for the noncentral Wishart law), 5 clauses: `Re b > r`, `S > 0`, self-adjoint `Y` → hypotheses; integrand → `besselJ`, `sqrtConj`, `invMeasure`; value → HypergeometricFunctionsOfMatrixArgument §§4.1, 1.2, 2.2. In Lean as `laplace_besselJ`. Laguerre orthogonality of §5.3, 4 clauses: weight → `laguerreWeight`; polynomials → `laguerre` (§5.1); norms → `shiftedFactorial`, `zonalAtOne`; Fischer norms → §5.3 prose target (R01 on its route). In Lean as `laguerre_orthogonal`.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, GaussAndConfluentFunctionsOfMatrixArgument, ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument, RieszDistributionsAndFractionalIntegralsOnMatrixCones, SpecialFunctionsBessel, SpecialFunctionsConfluent, SpecialFunctionsCoulomb; nothing shared (the open FourierCosineSineAndHankelTransforms excludes matrix arguments; the scalar Hankel transform stays with SpecialFunctionsMotionGroupsBessel, the type-A kernel with JackIntegralTransforms, both cited). Ownership against the other open pull requests was checked by search of their heads.

Source independence: 0 passages compared with 0 sources, since none of the four texts could be read; largest share Faraut–Korányi, 21 of 43 locators; contents not compared with Faraut–Korányi: its table of contents could not be read.

Research link: the layers state, for both fields, the Bessel functions, Hankel transform and Laguerre polynomials of Herz (1955) and Faraut–Korányi (1994), which Muirhead (1982) uses for noncentral Wishart laws and which Rösler's product formula builds on; this rests on the README's Summary, *Downstream consumers* and *Beyond this roadmap*, not on a text I read.

## Not verifiable

- All 43 locators into Herz (1955), Faraut–Korányi (1994), Muirhead (1982) and Terras (2016): the sources service found no legal copy (the Annals paper only on JSTOR, the three books only on publisher pages that refuse or are paywalled).
- That Herz's Theorem 3.1 covers all `b > r`, and the description's remark that the proof of Herz's Theorem 4.6 covers invariant functions only: the text could not be read. The statement for `b > r` was checked through the route (isometry on exponentials, density, Laplace uniqueness), not against the source.
- The Monte Carlo and quadrature Checks of 2.1, 2.2, 2.3 (complex case and `l = 3`), 3.1, 3.2, 5.2 and 5.5 at `m = 2` were not rerun; their right sides and scalar cases were recomputed.
- The two earlier formalizations named in *Prior formalization* were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi has the largest share of the locators (21 of 43) and could not be read, nor could Herz, Muirhead or Terras: wording and arrangement were not compared with any source.
- **Licence.** *Prior formalization* (README lines 815–829) says the author's projects lean-SFMAT and lean-DLMF (Apache 2.0) state these targets for real symmetric matrices; whether `Suggested.lean` adapts them was not checked.
