# Review of EllipticSystemsAndElasticity (pull request #4802 at f30630d)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: Kelvin's fundamental solution in dimension three is stated both here (§4.4) and in the open roadmap HalfSpaceElasticityAndHertzContact (§1.2), and neither text names the other. Every formula, constant and Check I recomputed is correct, the Lean file elaborates with `sorry` as its only warning, and the supplier citations all resolve. There are three small corrections and three format notes, none blocking. Most of the cited books could not be read, so their locators are unverified; that and two points about prior formalizations are left to the human reviewers.

## R01 (P2) — Kelvin's fundamental solution in dimension three has two owners: §4.4 here and §1.2 of the open roadmap HalfSpaceElasticityAndHertzContact

An implementer would formalise the same distributional identity twice, against two different operators and two different sets of hypotheses, and whichever roadmap merges second duplicates the first.

Pull request #4786 adds HalfSpaceElasticityAndHertzContact. Its README §1.2 (lines 90–99) defines `kelvin λ μ F x = (1/(8πμ(λ + 2μ))) ((λ + 3μ) F/‖x‖ + (λ + μ) ⟪F, x⟫ x/‖x‖³)` and proves `∫ Σᵢ kelvinᵢ (μ Δφᵢ + (λ + μ) ∂ᵢ div φ) = −⟪F, φ(0)⟫` for `μ ≠ 0`, `λ + 2μ ≠ 0`; its `Suggested.lean` declares `navierComponent`, `kelvin` and `kelvin_solution` (lines 48, 62, 70). At `d = 3` this README's `Γ e_j` is that field with `F = e_j`: `ω₃ = 4π` gives `2μ(λ + 2μ)ω₃ = 8πμ(λ + 2μ)` and `(λ + 3μ)/(d − 2) = λ + 3μ`, and `kelvin_fundamentalSolution` with `lameOperator` is the same identity. This README's scope section does not mention that roadmap, and that roadmap does not mention this one. Nothing else overlaps: its scope lists Korn's inequalities, Betti's theorem and the Lamé system on bounded domains as not treated.

The smallest change is a bullet in "Scope and ownership" for HalfSpaceElasticityAndHertzContact, and a clause in §4.4. Either §4.4 cites its §1.2 for `d = 3` and owns the other dimensions, or §4.4 keeps every `d ≥ 2` and says in one clause how it differs (the matrix form in every dimension, the smoothness, symmetry and homogeneity of `Γ`, and `u = Γ * f`). The description's list of boundaries should name that roadmap too.

## C01 — Two citations name papers that prove a special case of the statement they stand beside

A reader who opens the paper finds less than the sentence claims. In §3.3, Korn's second inequality is stated for `1 < p < ∞` with "(Ciarlet, §6.3; Nitsche (1981))". Nitsche's paper proves the inequality in `H¹`, that is `p = 2`, for smooth, polygonal and Lipschitz domains (its abstract and its closing paragraph on p. 248). In §9.2, Meyers' theorem for systems cites "Meyers (1963)"; Meyers' Theorem 2 (p. 200) is for one equation with a complex measurable coefficient matrix, the case `N = 1`.

The statements themselves are supported by the routes given. It would be enough to write "Nitsche (1981), for `p = 2`" and "Meyers (1963), Theorem 2, p. 200, for `N = 1`". For every `p`, the two-sided Nečas inequality that the route of §3.3 uses is Amrouche–Girault (1994), Theorem 2.3 with `m = 0`, a paper already in the references.

## C02 — `systemEnergyForm_comm` holds by unfolding the definition, so as a target it asks an implementer for nothing

With the major symmetry, `∇v · (C∇u) = ∇u · (C∇v)` pointwise. On a copy of the file the statement closes with `unfold systemEnergyForm`, `congr 1; ext x`, a `simp only` that removes the zero lower-order terms, and one `rw` with `Matrix.dotProduct_mulVec`, `Matrix.mulVec_transpose`, the hypothesis and `dotProduct_comm`. If it is kept as a sanity check on `systemEnergyForm`, its docstring could say so; Betti's identity `ℓ₁(u₂) = ℓ₂(u₁)` for two solutions is the statement §4.3 names, and it follows from this one in two lines.

## C03 — The positivity hypotheses of `kelvin_fundamentalSolution` and `stokeslet_fundamentalSolution` are stronger than the identities need

For a fixed test field both sides of `∫ Γe_j · Lφ = −φ_j(0)` are rational functions of `(λ, μ)` with denominator `μ(λ + 2μ)`; they agree on the open set `μ > 0`, `λ + 2μ > 0`, hence wherever `μ ≠ 0` and `λ + 2μ ≠ 0`. HalfSpaceElasticityAndHertzContact §1.2 states the `d = 3` case under exactly those weaker hypotheses. In the Stokeslet identity `ν` cancels in the velocity term, so `ν ≠ 0` suffices. The README could say that ellipticity is the natural setting and that the identities hold for `μ ≠ 0`, `λ + 2μ ≠ 0`; this also settles which hypotheses the shared `d = 3` statement of R01 carries.

## N01 — Two links in the README are pull-request addresses

The citations of ClassicalCalculusOfVariations in §1.2 (line 179) and in the scope section (line 1207) link to a pull request by number. Cite the roadmap by name and section (§2.2), without the link.

## N02 — `Suggested.lean` imports another roadmap's module

Line 5 imports `TauCetiRoadmap.PDE.Suggested` for `IsLipschitzDomain` and `w1pVanishingOnSubmodule`. The pinned Tau Ceti has `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`), which MixedAndNonconformingFiniteElements §7.1 uses; stating the domain hypotheses with it would remove the predicate's need for the import, though `W^{1,p}_Γ` would still come from PDE.

## N03 — Most locators are chapters, and three sections have none

"Giaquinta–Martinazzi, Chapter 4", "Ciarlet, Chapter 6", "Nečas, Chapter 3", "Muskhelishvili, Chapter 5" and the like do not let a reader find the statement; §1.4, §5.2 and the rigid-motion item of §3.3 cite no source. Where I could read the text: de Rham's theorem of §3.1 is Amrouche–Girault, Lemma 2.7 (p. 115, with `m = 1`), and Meyers' theorem is his Theorem 2 (p. 200).

## Questions for the author

- Do Ciarlet §6.3 and Oleinik–Shamaev–Yosifian, Chapter I, state Korn's first inequality in `Lᵖ` for `p ≠ 2`, as §3.2 cites them? I could not read either book; the Fourier-multiplier route of §3.2 does give every `1 < p < ∞`.
- The README of HalfSpaceElasticityAndHertzContact (lines 580–584) reports Korn's inequalities, the weak Lamé problem and Betti's and Clapeyron's theorems in the public repository `google-deepmind/formal-papers`. The prior-formalization bullet here lists only PDEAtlas. Is that development known, and does anything here derive from it? I did not open the repository.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.1 isotropic tensor, null Lagrangian Check | `ξ` general; `ζ⊗η` | `A − Ã = μ(ξ:ξᵀ − (tr ξ)²)`; `T^{βα} = −T^{αβ}`; rank-one value `(λ+μ)(ζ·η)² + μ‖ζ‖²‖η‖²` | agrees |
| §1.1 `Q_t` Check | `d = N = 2` | `det(ζ⊗η) = 0`; eigenvalues of `2 det`: `±1` twice, so `1 ± t` | agrees |
| §1.2 Hadamard, Lean | `φ = 0`; `F = det` | empty support gives `0 ≤ 0`; `D²det(ζ⊗η, ζ⊗η) = 2 det(ζ⊗η) = 0` | sound |
| §1.3 Gårding, constant (sampled) | `ζ = a + ib`; `d = 0`; `λ = −μ` | `Re(ζ̄·A(ξ)ζ) = a·Aa + b·Ab`; empty sums `0 ≤ 0`; `min(μ, λ+2μ) = μ` | sound |
| §1.3 failure on `H¹` Check | `v_k` on `(0,1)²` | `‖∇v_k‖² pointwise 2k e^{−2kx₂}`, `det = −k e^{−2kx₂}`, `Q_t = 2k(1−t)e^{−2kx₂}`; norms `1 − e^{−2k}`, `(1 − e^{−2k})/(2k²)` | agrees |
| §1.3 Legendre item | Young's inequality | `λ‖∇u‖² − ‖b‖‖∇u‖‖u‖ − ‖c‖‖u‖² ≥ (λ/2)‖∇u‖² − (‖b‖²/(2λ) + ‖c‖)‖u‖²` | agrees |
| §1.4 weak Dirichlet problem (sampled) | `−u″ − u = ζ₀` on `(0, π)` | kernel `sin x · ζ`, dimension `N`; `∫₀^π sin = 2`, so `ζ₀ = 0` | agrees; no source locator (N03) |
| §2.1 Bogovskiĭ formula (sampled) | `d = 1`; `d = 0`; substitution `r = s‖x−y‖` | `B_ω f = F(x)(∫_x^∞ω + ∫_{−∞}^x ω) = ∫_a^x f`; `d = 0`: `f = 0`; Jacobian `‖x−y‖^d` cancels | agrees with Galdi's form |
| §2.2 estimates | unnormalised `ω`, `d = 1` | `(B_ω f)′ = f∫ω − ω∫f`; `ω = (ω + (1−c)ω₁) − (1−c)ω₁` | sound |
| §2.3 Lipschitz domains (sampled) | two components; `d = 1` | `∫_{Ω₁} div v = 0` but `∫_{Ω₁} f = 1`; interval: `Bf = ∫_a^x f` | sound; Galdi not readable |
| §3.1 Nečas, de Rham | `d = 1`, `p = 2`; two balls | supremum equals `‖q − q_Ω‖₂`; `q_Ω = (|Ω₁| − |Ω₁|)/|Ω| = 0`, `∫q div v = 0` | agrees; Amrouche–Girault Lemma 2.7, Theorem 2.3 read |
| §3.2 Korn's first (sampled) | Fourier side; `p = 2`; `p = ∞` example | multiplier sum gives `ξ_k û_i`; `2‖e‖² = ‖∇u‖² + ‖div u‖²`; `|e(u)|² = r⁴/(2r⁴) = 1/2`, skew part `log r + 1/2` | agrees |
| §3.3 rigid motions, Korn's second | `d = 1`; `d = 3` line | `W = 0`, constants, `H⁰` counting; zero set of `a + Wx` has dimension `≤ d − 2`; tube volume `O(ε²)` | sound; Nitsche is `p = 2` (C01) |
| §4.1 tensors | `d = 3`, `λ = −μ`; cubic | `C I:I = 9λ + 6μ = −3μ`; eigenvalues `C₁₁+2C₁₂`, `C₁₁−C₁₂`; `1−2ν = μ/(λ+μ)`, `1−ν = (λ+2μ)/(2(λ+μ))` | agrees |
| §4.3 Betti (sampled) | the non-major-symmetric `C` | `C S₁:S₂ = 1`, `C S₂:S₁ = 0` | agrees; Lean closes by unfolding (C02) |
| §4.4 Kelvin (sampled) | `d = 3`, `d = 2`; `λ = 2, μ = 1` | `d = 3`: `(λ+μ)/(8πμ(λ+2μ))[(3−4ν)δ/r + xx/r³]`; traction component `−(1 + 9n₁²)/(16π)`, integral `−(4π + 12π)/(16π) = −1` | agrees; same as #4786 §1.2 at `d = 3` (R01) |
| §5.1 Cosserat | `(ω × x, ω)`; `φ = 0` | `γ = 0`, `χ = 0`; `μ_c‖[ω]‖² = 2μ_c‖ω‖²` | agrees |
| §5.2 plane strain and stress (sampled) | `λ*`; Airy factor; `Λ = −2μ`, `Φ = x₁⁴` | `λ*+μ = μ(3λ+2μ)/(λ+2μ)`, `λ*+2μ = 4μ(λ+μ)/(λ+2μ)`; factor `(Λ+2μ)/(4μ(Λ+μ))`; `σ = diag(0, 12x₁²)` both ways | agrees; no source locator (N03) |
| §5.3 Kolosov–Muskhelishvili | `G`; gauge; Kirsch | `(∂₁+i∂₂)G = (Lu)₁ + i(Lu)₂`; `a(κ−1)(λ+2μ) = μ = a(κ+1)μ`; change `(κ+1)iεz + κa − b̄`; `4 Re φ′ = T(1 − 2cos 2θ)` | agrees |
| §6.1 Caccioppoli (sampled) | `u = Mx` | `2^{−d}‖M‖²|B_R|` against `‖M‖²|B_R|/(d+2)`, so `C ≥ (d+2)2^{−d}` | agrees; Giaquinta–Martinazzi not readable |
| §7.1 Dirichlet `H²` (sampled) | `Q_t`, `t > 1`; mixed example | `A(e_d) = I`; `u = r^{1/2} sin(θ/2)`: `∂_θ u = 0` at `π`, `∫r^{−3} r dr = ∞` | sound; sources not readable |
| §8.1 constant coefficients (sampled) | `A = I`; isotropic; interpolation | `Σ‖∂_α∂_β u‖² = ‖Δu‖²`; inverse `(μ‖ξ‖²)^{−1}(I − (λ+μ)/(λ+2μ) ξξᵀ/‖ξ‖²)`; `𝓕(v − ε²Δv) = (1 + 4π²ε²‖ξ‖²)v̂` | agrees |
| §8.2 divergence form | `d = 1, 2, ≥ 3` | `∇Φ ∈ L²` at infinity iff `2(d−1) > d`; `∫h = 0` from testing with `ηe_i` | sound |
| §9.1 De Giorgi | `d = 2, 3, 4`; `γ = 1.1` | equation `γ(d−γ) = (d−1)²(d−2γ)²`; `γ ≈ 0.553, 1.1362, 1.6712`; `‖B‖² = d²(d−1)`; residual `0.47 · 14^{−1.55} x ≈ 0.00786 x` | agrees |
| §9.2 Meyers (sampled) | `d = 1`; De Giorgi bound | `u′ = A^{−1}c` bounded; `3/γ − 2 ≈ 0.640` | sound; Meyers' Theorem 2 is `N = 1` (C01) |
| §9.3 plane | Morrey exponent | `1 − 2/(2+δ) = δ/(2+δ)` | agrees |
| §10.1 Stokes (sampled) | Poiseuille; `d = 1` | `−Δu₁ + ∂₁p = 1 − 1 = 0`; mean-zero `p = L/2 − x₁` | sound; Galdi not readable |
| §10.2 Stokeslet (sampled) | `d = 3`; `λ → ∞` | `(δ/r + xx/r³)/(8πν)`, `x/(4πr³)`; `div Γe_j = −x_j r^{−d}/((λ+2μ)ω_d)`, so `−λ div Γe_j → P_j` | agrees |
| §10.3 interior regularity (sampled) | `d = 1`; `g = 0` | `u′ = g ∈ H¹`, `p′ = f + νg′ ∈ L²`; `Δp = div f`, `νΔω = −curl f` | sound |

- Source locators checked against the text: 3 (Amrouche–Girault Theorem 2.3 and Lemma 2.7; Meyers Theorem 2, p. 200; Nitsche, whole paper).
- Library declarations opened at the pins: 29 (13 Mathlib, 16 Tau Ceti), all present in the files the README names.
- Cross-roadmap citations resolved: PDE §1.4–§1.8, §2.3, §2.4, §3.4, §4.1, §4.3, §5.1, §9.1 with `IsLipschitzDomain`, `w1pVanishingOnSubmodule`, `CalderonZygmundOperator.eLpNorm_le`, `isCompactOperator_valueL_of_isLipschitzDomain`; MixedAndNonconformingFiniteElements §1.1, §1.2, §7.1; BanachSpaceTheory §5.6; PseudodifferentialOperators §6.2; RiemannianGeometry R5b, R5c; the scope sentences quoted from StokesReciprocity, SobolevDifferentialForms and PDE.
- Dependency check: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: the file elaborates with `sorry` as the only warning. `#check @name` for all 52 declarations on a copy of the file: no binder lost, every signature matches its README statement.
- Padding probe: `systemEnergyForm_comm` closes by unfolding (C02); no other declaration is definitional.
- Downstream use: Stokes well-posedness (§10.1), 7 clauses: bounded connected Lipschitz `Ω` → PDE §1.6; `H¹₀(Ω)^d` → Tau Ceti `W1p0`; `L²_0` → Mathlib `Lp` with mean zero; divergence → `w1pDiv` here; saddle-point theorem and bounds → MixedAndNonconformingFiniteElements §1.1, §1.2; inf-sup → §2.3; coercivity → Tau Ceti Poincaré inequality.
- Downstream use: traction problem (§4.2), 6 clauses: tensor with minor symmetries and positivity → inline, §4.1; `H¹(Ω)^d` → Tau Ceti `W1p`; form → `systemEnergyForm`; rigid motions → `strainLp` zero, §3.3; coercivity modulo rigid motions → §3.3; Lax–Milgram → Tau Ceti.
- Downstream use: Korn's second inequality (§3.3), 4 clauses: Lipschitz `Ω` → PDE §1.6; `W^{1,p}(Ω)^d` → Tau Ceti `W1p`; strain → `strainLp`; two-sided Nečas inequality → §3.1 from §2.3.

Overlap check: read HalfSpaceElasticityAndHertzContact, PDE, StokesReciprocity, IncompressibleFluids; Kelvin's solution at `d = 3` is shared with HalfSpaceElasticityAndHertzContact and has no single owner (R01); the `L²` right inverse of the divergence is owned by MixedAndNonconformingFiniteElements §7.1 and §2.3 states how it differs; nothing shared with PDE, StokesReciprocity or IncompressibleFluids.

Source independence: 5 passages compared with 3 sources (Amrouche–Girault, Meyers, Nitsche), none shared; largest share Giaquinta–Martinazzi and Galdi, 11 each of 45 locators; neither text nor table of contents could be read; by the chapter numbers the README cites (Giaquinta–Martinazzi 3, 4, 5, 6, 7, 9 against Layers 1, 6, 6, 9, 8, 9) the layers are not in the book's order: independent on that evidence.

Research link: Layers 2, 3 and 10 are the divergence, pressure and Stokes results that Galdi (2011) and Amrouche–Girault (1994) use for the steady Navier–Stokes theory; Layers 6–9 state the regularity theory of De Giorgi (1968), Meyers (1963) and Giaquinta–Martinazzi (2012). Rests on the README's references and on Amrouche–Girault and Meyers as read.

## Not verifiable

- Giaquinta–Martinazzi (Chapters 3–7, 9; sampled for §1.3, §6.1, §7.1, §8.1, §9.2): paywalled, no legal copy found.
- Galdi (§III.3, Lemma III.3.1, §III.5, §IV.1, §IV.2, §IV.4; sampled for §2.1, §2.3, §10.1–§10.3): paywalled.
- McLean (Theorems 4.6, 4.18, Chapter 10; sampled for §1.3, §4.4, §7.1): no legal copy found.
- Ciarlet (§6.3, Chapter 6; sampled for §3.2, §4.3), Oleinik–Shamaev–Yosifian, Love, Muskhelishvili, Nowacki, Nečas, Bogovskiĭ, Kirsch: no legal copy found.
- Durán (2012) and De Giorgi (1968): no legal copy found on a host I may read from.
- PDEAtlas and `google-deepmind/formal-papers`: not opened.

Automatic checks set aside as false positives: two names reported as found nowhere are another roadmap's, not this one's: the Calderón–Zygmund `Lᵖ` bound is declared in PDE's `Suggested.lean` on main, and the other is that file's module name.

## Source issues

- none

## For the human reviewers

- **Not tested.** Giaquinta–Martinazzi and Galdi carry the largest share of locators (11 each of 45). Neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Licence.** The scope section cites PDEAtlas (Apache-2.0, commit `bf55108`) as a prior formalization of §1.2 and says nothing is taken from it; `hadamard_legendreHadamard` was not compared with that repository.
- **Licence.** Another open roadmap's README reports Korn's inequalities and Betti's theorem in `google-deepmind/formal-papers`; this README does not mention it, and the Lean file was not compared with it.
- **Sources.** The pull request's description states that the cited theorem and section numbers were not checked against the sources.
