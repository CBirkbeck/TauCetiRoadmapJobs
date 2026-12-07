# Review of PDE (pull request #4678 at 3b07d0e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 26 changed lines since `88bb96e`. Changes are needed for two findings, both P2. First, the corrected §4.1 symmetry bullet says that a constant antisymmetric part of `a` changes nothing, without restricting this to `H¹₀(Ω)`, and it fails on `H¹(Ω)`. Second, §5.7 says Krylov's whole-space estimate removes the `n ≥ 3` restriction from the global Dirichlet theorem, but that estimate gives no boundary estimate, and the change calls the `n = 2` boundary route "not needed". I checked the four rewritten passages, Krylov's Theorem 2.6, the pinned symmetry lemma, the dependency check and the elaboration; the new §4.3 and §5.7 Checks were recomputed and are correct. There are three small corrections (two on untouched text) and no format note; nothing is left for a human to decide.

## R01 (P2) — The new §4.1 bullet says a constant antisymmetric part of `a` changes nothing, which is true on `H¹₀(Ω)` but false on `H¹(Ω)`, the space §4.5 and §4.6 use

The bullet (line 1786) ends with "a constant antisymmetric part changes nothing (see the checks)" and names no space. Yet the section defines the form on both `H¹(Ω)` and `H¹₀(Ω)`, and the bullet just before it is about `H¹(Ω) × H¹(Ω)`. The mixed and Neumann problems of §4.5–§4.6 use this `B` on `H¹(Ω)` and `H¹_Γ(Ω)`, so a reader there would conclude that `a = I + J` gives the Neumann form of `−Δ`, and it does not. Take `Ω = (0,1)²` and `a = [[1, −1], [1, 1]] = I + J`. Then `u = x₁` and `v = x₂` lie in `H¹(Ω)`, with `B(u, v) = ∫ e₂ · (I + J)e₁ = 1` and `B(v, u) = ∫ e₁ · (I + J)e₂ = −1`. The Check the bullet points to computes only for `u, v ∈ H¹₀`, and so do the Conventions (line 186, "integrates to zero against `H¹₀`").

The bullet's other two claims hold on both spaces. "For `a` almost everywhere symmetric, `B` is symmetric exactly when `b = 0`" holds on `H¹(Ω)` as well as on `H¹₀(Ω)`. "Does not force symmetry of `a`" also holds on `H¹(Ω)`: in `n = 3`, take `a = I + A` with `Aζ = ∇φ × ζ` and a small `φ ∈ C_c^∞(Ω)`. Then `∫ ∇v · (∇φ × ∇u) = 0` for all `u, v ∈ H¹(Ω)`, so `B` is symmetric although `a` is not. Only the gloss needs a scope. One way to word it: "on `H¹₀(Ω)` a constant antisymmetric part changes nothing (see the checks); on `H¹(Ω)` it adds a boundary term".

## R02 (P2) — §5.7 says Krylov's whole-space estimate removes the `n ≥ 3` restriction from the global Dirichlet theorem and calls the `n = 2` route "not needed", but that estimate gives nothing at the boundary

The rewritten sentence (lines 2442–2448) states the global `W^{2,p}` theorem on bounded `C^{1,1}` domains in every dimension. For dimensions below 3 it relies on "Krylov's whole-space estimate above removes both restrictions", followed by "The lower dimensions also have direct routes, not needed for the theorem". So an implementer at `n = 2` with VMO coefficients is given no route to the boundary estimate that the global theorem needs.

Krylov's Theorem 2.6 is an estimate on all of `ℝⁿ`, and his introduction says the paper does not consider boundary-value problems (krylov-vmo lines 20–22 and 58–60). A solution that vanishes on `∂Ω` does not extend by zero to a `W^{2,p}(ℝⁿ)` function. Odd reflection across a flattened boundary changes the sign of the mixed coefficients `a^{in}`, `i < n`, so the reflected coefficients leave VMO unless those coefficients vanish on the boundary. The README's own `n = 2` VMO route, now marked "not needed", is exactly the missing boundary step: "the boundary representation formula on the half-plane by reflection". The unchanged *Needs:* line (line 2498) also still lists `TauCeti.planarNewtonianKernel` at `n = 2` for the global theorems.

The smallest change would limit the Krylov clause to the interior estimate and keep the `n = 2` VMO route as the route of the global theorem at `n = 2`, dropping "not needed for the theorem" there. Alternatively, the README could give a dimension-free route that works. For example, apply the `n ≥ 3` theorem to `u(x)φ(t)`, `t ∈ ℝ^{3−n}`, on a bounded `C^{1,1}` domain that coincides with `Ω × B(0, 2)` where `|t| < 2`, with coefficient `diag(a, I)`. This gives the estimate up to a `‖u‖_p` term, which the uniqueness argument then removes. The symmetry restriction needs no source either way: the Conventions (lines 186–188) already reduce non-divergence operators to `(a + aᵀ)/2` with the same `λ`.

## C01 — The description cites five Tau Ceti declarations that the pinned Tau Ceti does not contain

The description says Tau Ceti proves the corrected statements, naming `TauCeti.PDE.forall_energyFormH1_comm_iff`, `exists_forall_energyFormH1_comm_and_not_ae_isSymm`, `exists_lipschitzWith_gradient_integral_laplacian_smul_eq_setIntegral_ball`, `not_exists_lipschitzOnWith_fderiv_integral_laplacian_smul_eq_indicator` and `existsUnique_firstOrder_mem_w1p0Submodule_and_traceCLM_comp_add_inner_add_mul_eq_of_memVMO`. None of them exists in the Tau Ceti this repository pins (`2fd255d`); of the names it mentions, only `energyFormH1_comm_of_isSymm_ae` is there. A reader who checks the description against the pin finds nothing. Would you say which Tau Ceti commit holds them, or drop the names? Given R02, the §5.7 paragraph's "which is how TauCeti proves it" would also be clearer if it named the route.

## C02 — Untouched text: README §7.2, the Dilation Check (line 3059), does not separate the two norms at `s = 0`

This remark is carried over, unrepaired, from the previous review of this roadmap. The Check concludes "`‖f(2·)‖_{B^s_{∞,q}} = ‖P_0 f(2·)‖_∞ = ‖f‖_∞`, not `2^s‖f‖_∞`", after "for every `s`" in the clause before. At `s = 0` the two values coincide, so the example shows non-homogeneity only for `s ≠ 0`. Would you write "not `2^s‖f‖_∞` when `s ≠ 0`"? This is for a separate pull request.

## C03 — Untouched text: `Suggested.lean`'s module docstring does not list §5.7 as stated or as not statable

The overview counts the non-divergence `W^{2,p}` estimates among the roadmap's regularity results, but the module docstring lists §5.7 neither among the theorems stated nor among those not statable. Neither the pinned Mathlib nor the pinned Tau Ceti defines BMO or VMO, so the VMO statements cannot be stated without a new definition. Adding "§5.7 (the VMO `W^{2,p}` theorems): VMO has no carrier at the pins" to the not-statable list would complete the docstring. This is for a separate pull request.

## Questions for the author

- Untouched text, §7.3 (carried over): with §7.1's cutoffs, `P_j` (for `j ≥ 1`) has spectrum in `2^{j−1} ≤ |ξ| ≤ 2^{j+1}`, and `S_{j−1} = Σ_{k≤j−2} P_k` has spectrum in `|ξ| ≤ 2^{j−1}`. The two touch, so `S_{j−1}f · P_j g` has spectrum in a ball, not an annulus. The paraproduct bound "for every `β ∈ ℝ`" via Bahouri–Chemin–Danchin, Theorem 2.82, needs an annulus when `β ≤ 0`. Is `S_{j−2}` or a cutoff ratio below `2` intended? I could not open the book to compare its cutoffs.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1: for a.e.-symmetric `a`, `B` symmetric iff `b = 0` (sample 4.1) | `a = I`, `b = e₁`; general `b` with test pairs `(ψ̃, ψ)`, `(x_kψ̃, ψ)`, `ψ̃ = 1` on `supp ψ` | `B(u,v) − B(v,u) = 2∫∂₁u·v = 2∫φ'²ρ² > 0` for `u = φρ`, `v = φ'ρ`; pairs give `∫b·∇ψ = 0`, `2∫b_kψ = 0` | holds on `H¹₀` and `H¹` | none |
| Pinned `energyFormH1_comm_of_isSymm_ae` as "the reverse direction" | signature at the pin | hypotheses: `a` a.e. `IsSymm` on `Ω`, drift `0`, any `c`; conclusion: commutes on `W1p mu Ω 2` | `b = 0` ⇒ symmetric: correct label | none |
| §4.1: constant antisymmetric part "changes nothing" | `a = I + J`, `Ω = (0,1)²`; `u = x₁`, `v = x₂ ∈ H¹(Ω)`; `H¹₀` pairs | `H¹`: `B(u,v) = 1`, `B(v,u) = −1`; `H¹₀`: `∫∇v·J∇u = 0` | true on `H¹₀` only | R01 |
| §4.1: symmetry of `B` does not force symmetry of `a`, on `H¹(Ω)` | `n = 3`, `a = I + [∇φ]×`, `φ ∈ C_c^∞(Ω)` small | `∫∇v·(∇φ×∇u) = −∫curl∇v·(u∇φ) = 0`; `a` non-symmetric where `∇φ ≠ 0` | true on both spaces | none |
| §4.3 Check, `L = [[1,1],[0,0]]` | `f = (1,0)`, `(0,1)`, `(1,1)` | `⟨(1,0),(0,1)⟩ = 0`, `u = (1,0)`; `⟨(0,1),(0,1)⟩ = 1`; `⟨(1,1),(−1,1)⟩ = 0`, `Lu = (x+y, 0) ≠ (1,1)` | holds (the old witness gave `1`) | none |
| §5.7 Check, `Δu = 1_B` in `ℝ²` | radial solution | inside `r²/4`, outside `½log r + ¼`, `C¹` at `r = 1`; `D²u = I/2` inside, `(I − 2x̂x̂)/(2r²)` outside; radial entry jumps `½ → −½` | `D²u ∈ L^∞_loc`, not `C²` | none |
| §5.7 Check, `Δu = 1_S`, `S = {|x₂| < x₁}` | `u = r²(g(θ) + C log r cos 2θ)` | resonance `∫_{−π/4}^{π/4} cos 2θ dθ = 1` forces `C = 1/(4π)`; `D²u ∋ (log r/4π)·diag(2, −2)`, unbounded; harmonic corrections are smooth | holds | none |
| §5.7 global theorem in every `n` (sample 5.7) | `n = 1` Check; `n = 2`, VMO `a`: sources and route | `n = 1`: `‖u''‖₂² = ½ + ⅛ = 5/8`; `n = 2`: CFL (A) needs `n ≥ 3`; Krylov treats no boundary problems | statement true; cited route misses the boundary step | R02 |
| §5.7 "not necessarily symmetric" | `a = I + J` | `aⁱʲ∂ᵢⱼu = Δu` because `J : D²u = 0`; same `λ` | harmless | none |
| Krylov, Theorem 2.6 (locator, sample 5.7) | dimension, hypotheses, constants | any `d`; non-symmetric `a`, `|a| ≤ K`, ellipticity `δ`; `λ₀(d, K, δ, p, ω)`; estimate (2.4) | matches the README | none |
| Headline theorems (`Suggested.lean`, unchanged) | elaboration at the head | 26 warnings, all `declaration uses sorry`, no error | unchanged | none |
| §7.2 Dilation Check (previous C01) | `s = 0`, `s = 1` | predicted `2^s‖f‖_∞`: `‖f‖_∞` at `s = 0`, `2‖f‖_∞` at `s = 1`; computed value `‖f‖_∞` | no separation at `s = 0` | C02 |

- Source locators checked against the text: 1 (Krylov 2007, Theorem 2.6, with the introduction's exclusion of boundary-value problems); Chiarenza–Frasca–Longo 1993, Theorem 4.4, could not be read.
- Library declarations opened at the pin: `TauCeti.PDE.energyFormH1` and `TauCeti.PDE.energyFormH1_comm_of_isSymm_ae` (`TauCeti/Analysis/PDE/EnergyForm/Sobolev.lean`); none of the five names in the description is in the pinned Tau Ceti; neither pinned library defines BMO or VMO.
- Cross-roadmap citations: the change adds none. GeometricCurrents (PDE §5.7, constant-coefficient case), BoundaryIntegralEquationsAndBoundaryElements, GalerkinMethodsAndLagrangeFiniteElements, ParabolicAndSpectralGalerkinMethods and SecondKindIntegralEquations (PDE §4.1, §4.3) cite statements the change leaves as they were.
- Record of the README at the merge base: no layer or heading removed, retitled or added; four in-place edits in §4.1, §4.3 and §5.7; the `n = 1` and `n = 2` statements of §5.7 are kept in the text.
- Dependency check: `depcheck: 49 roadmaps, 211 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the folder is changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` gives 26 warnings, all `declaration uses sorry`, and no error. The pull request does not change the file, so the `#check @name` comparison and the one-tactic probe were not rerun.
- The three other open pull requests that change PDE keep `main`'s text in all four changed passages and merge cleanly with this one.
- Previous review (of an earlier revision of §§7.1–7.3): it had no findings. Its C01 is not repaired and lies in untouched text (C02 here); its §7.3 question is carried over with the supports computed.

Overlap check: read DispersiveHarmonicAnalysis, ComplexHessianEquations and IncompressibleFluids (main) and searched WeylsLawForDirichletEigenvalues, FirstDirichletEigenvalueAndFaberKrahn, NewtonianPotentialAndKelvinTransform, CriticalDispersiveScattering and GeometricWaveEquations (open). The change adds no object; the two eigenvalue roadmaps consume the pinned `energyFormH1_comm_of_isSymm_ae`, not this bullet; nothing shared.

Source independence: changed passages only; 4 passages compared (the §4.1 bullet, the §4.3 and §5.7 Checks, the §5.7 theorem paragraph) with 1 source (krylov-vmo), none shared; Chiarenza–Frasca–Longo 1993 could not be read; largest share of the README's locators is Gilbarg–Trudinger, about 31 of some 115 numbered locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 5's non-divergence `W^{2,p}` theory with VMO coefficients is the line of Chiarenza–Frasca–Longo (1991, 1993) and Krylov (2007), beside Meyers (1963) and De Giorgi–Nash–Moser in divergence form; GeometricCurrents and OptimalTransport on `main` consume §5.7 and §2.4. Rests on the README's §5.2, §5.7 and References and on krylov-vmo §1–2.

## Not verifiable

- Chiarenza–Frasca–Longo, *Trans. Amer. Math. Soc.* 336 (1993), Theorem 4.4 and its assumption (A): the publisher's page refused access and no other legal copy was found. That (A) fixes `n ≥ 3` and symmetric `a` is the README's statement, not checked.
- The Tau Ceti declarations named in the description: not in the pinned Tau Ceti, so their statements could not be compared.
- The seeded sample targets other than 4.1 and 5.7 (1.1, 3.1, 3.3, 4.2, 4.5, 5.2, 5.6, 6.2, 6.3, 6.5, 6.7, 7.2, 8.3) lie in text the change neither touches nor affects; §4.1's Evans locator is untouched and was not re-read.

## Source issues

- none

## For the human reviewers

- none
