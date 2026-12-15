# DESIGN-FluidInterfacesAndBoundaryLayersDictionary

Design of the dictionary roadmap FluidInterfacesAndBoundaryLayersDictionary from the triaged target
(`packages/FluidInterfacesAndBoundaryLayersDictionary/target.md`).

Deliverables:

- `packages/FluidInterfacesAndBoundaryLayersDictionary/design/README.md`: 7 layers, 23 sections, each
  with prose definition, `*Needs:*` line, API bullets and Checks; Conventions with a sign-conversion
  table; Downstream consumers; Scope and ownership; Exact supplier contracts; References.
- `packages/FluidInterfacesAndBoundaryLayersDictionary/design/plan.json`: design of
  FluidInterfacesAndBoundaryLayersDictionary: 7 layers, 23 targets, 97 tests, 0 gaps
  (`design.validate_plan` returns no problems).
- `packages/FluidInterfacesAndBoundaryLayersDictionary/sources.toml`: SZ08 added, locators of IM26b,
  DdPMW26, GS26 and KYZ17 corrected, DEJ24 version note extended (`sources check`: 0 problems).

Pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti
`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Content repository main at `2d267d46c`.

## What the design covers

Every one of the 23 triaged sections is planned, in the triage's order and numbering (§1.1–§7.4);
no target was merged into this one. The changes against the triaged text, each a decision of the
design:

- **§1.2 no-penetration and solenoidal spaces.** The no-penetration Lᵖ subspace is identified with
  Tau Ceti `TauCeti.solenoidalLp E p (volume.restrict Ω)` (its elements annihilate gradients of
  `𝓓(⊤, ℝ)`, which is exactly ∫_Ω u·∇φ = 0 for φ ∈ C_c^∞(ℝ^d)). The two identifications on bounded
  connected Lipschitz domains (C^∞_(c,σ) dense in the divergence-free part of W^(1,p)_0; L^p_σ =
  no-penetration subspace, 1 < p < ∞) are now planned API with routes, not remarks: Bogovskiĭ's
  operator on test functions (EllipticSystemsAndElasticity §2.3) gives the first in three lines, and
  de Rham (§3.1 there) with PDE §1.6's extension gives the second. They are needed to make the
  triage's §2.4 Check 1 (agreement with Leray's formulation, which uses the divergence-free part of
  H¹₀) true. A slit-disc non-example shows the Lipschitz hypothesis is needed and that
  L^∞_σ(Ω) ⊄ L²_σ(Ω) on bounded non-Lipschitz Ω.
- **§2.3 Yudovich solutions.** Setting: connected planar Ω with finitely many complement components,
  and the channel. Velocities are square integrable up to the boundary, not bounded (catch below).
  Circulation data defined weakly, Γ_K(u) = −∫_Ω(u·∇^⊥χ + χw); the channel datum is the mean
  horizontal velocity. A Yudovich solution is a pair (ω, u), so no uniqueness theorem is presupposed.
  The flat torus is not a setting (no source uses it; IncompressibleFlows plans torus Yudovich
  theory). PDE §3.4's half-plane Green kernel is not cited: the half-plane velocity is K₂ applied to
  the odd reflection, with Tau Ceti's K₂.
- **§2.4 the Stokes operator.** Tau Ceti already carries the first representation theorem over
  `RCLike` scalars (`ContinuousLinearMap.closedFormOperator`, `isSelfAdjoint_closedFormOperator`,
  `isResolventAt_closedFormOperator_neg_ofReal`, `existsUnique_selfAdjoint_of_closed_form`; this is
  UnboundedOperators UO-D06's headline, implemented), so the L² Stokes operator is minus the operator
  of q(u, v) = ∫∇u:∇v on V(Ω) along the inclusion into L²_σ(Ω), for every open Ω; the triaged
  "Tau Ceti has no form-operator construction" is outdated at the pin. The triaged "solution map on
  the set of λ where uniquely solvable" for p < 2 and exterior domains is replaced by a graph
  definition, the Stokes operator in a space X for a class 𝒞 of velocity–pressure pairs, which needs
  no λ; GS26 Theorem 1.6's class is named for exterior domains. The part of A in X on bounded Ω is as
  triaged. OneParameterSemigroups (Completed) and FunctionSpacesOnDomainsAndBoundaries are no longer
  suppliers: the semigroup and resolvent vocabulary is Tau Ceti's
  (`TauCeti.Semigroups.IsMDissipative.yosidaLimitSemigroup`, `LinearPMap.resolventSet`), and PDE §1.6
  owns trace and kernel.
- **§4.1 gSQG laws.** The plane law is the inverse Fourier transform of an integrable function on
  Schwartz θ for every α > −1/2, and the kernel law for 0 ≤ α < 1/2 on L¹ ∩ L^∞ with the constant
  computed, C_α = 4^α Γ(1 + α)/(2πΓ(1 − α)). The triaged "principal value for 1/2 ≤ α < 1" and
  "Fourier multiplier for α ≥ 1" are dropped: Mathlib's `fourierMultiplierCLM` needs temperate-growth
  symbols, and no cited source needs a plane law beyond these. The torus weak equation is for
  α ≤ 1/2 (DEJ24's range), the torus law for every α.
- **§4.2 patches.** Settings ℝ² and the half-plane with 0 ≤ α < 1/2, where the velocity is continuous
  and the Hausdorff-sense motion is defined; torus patches dropped (no source uses them).
- **§5.1/§6.2 curvature.** The sign of P = σH is fixed by a read source, SZ08 (added): N outward,
  Π(w) = ∇_w N, κ = tr Π, so a sphere bounding a ball has H = (d − 1)/R.
- **§6.4 solitary waves.** The mode of convergence is fixed (uniform on vertical sections, with
  first derivatives), in bed coordinates.
- **§7.3** gains the Check "no-slip iff f(0) = f′(0) = 0".

## Adversarial pass

One row per definition, convention or planned API statement; every value below was computed by hand.

| Statement | Instances tried | Computed values and outcome |
| --- | --- | --- |
| Conventions: planar rotation | ψ = \|x\|²/2 | u = x^⊥, ω = 2 = Δψ; ∇u − (∇u)ᵀ = ωJ since J₂₁ = 1. Consistent with IncompressibleFluids §6.1 and `Orientation.scalarVorticity`. |
| Conventions: gSQG sign | α = 0 | ψ = (−Δ)⁻¹θ has Δψ = −θ; u = −∇^⊥ψ has curl u = θ, so u = K₂ ⋆ θ. |
| Conventions: source table | Zla25, KYZ17, DEJ24, HHM25, MZ24 | Zla25's ∇^⊥ = −J∇: their law on θ = ours on −θ. KYZ17: u = ∇^⊥(−Δ)^(−1+α)ω = ours on −ω; kernel (v₂, −v₁) = −v^⊥ agrees. DEJ24 (3.11) at a = 1: curl u = −ω; a = 1 − α. HHM25/MZ24/DEJ24 (3.3)–(3.4): curl ∇^⊥Δ⁻¹ω = ω. |
| Conventions: steady stream function | ψ = −cY − Y²/2 | velocity (ψ_Y, −ψ_X) = (−c − Y, 0), vorticity −Δψ = 1. |
| Conventions: Fourier on (ℝ/2πℤ)² | ξ = (1/2π, 0) | k = (1, 0); −Δ cos x₁ = cos x₁ = 4π²\|ξ\|² cos x₁. |
| Conventions: curvature | sphere radius R; graph η = −X²/2 | H = (d − 1)/R > 0; H = −η″/(1 + η′²)^(3/2) = 1 at the crest; region below a concave graph is convex. |
| Conventions: Bernoulli normalisations | laminar speed λ, surface height h | Q = λ²/2 + gh, WW24 Q′ = λ²/2, doubled form Q″ = λ². |
| 1.1 periodic slab | channel, J = [0, ∞), J = ℝ | boundary = two circles / one / none; y ↦ a + b − y swaps walls. |
| 1.2 no-penetration, C¹ case | divergence theorem on φu | ∫(u·∇φ + φ div u) = ∫_∂Ω φ u·n: iff div u = 0 and u·n = 0. |
| 1.2 unit disc | x^⊥; (1, 0) | x^⊥·n = 0 ✓; (1, 0)·n = cos θ ✗ although divergence-free. |
| 1.2 unbounded domains | shear on a strip; flow past disc | shear: ∫∂₁φ dx₁ = 0, in no Lᵖ; Φ = (r + 1/r)cos θ, ∂_rΦ = (1 − r⁻²)cos θ = 0 at r = 1, bounded. |
| 1.2 L^∞_σ ≠ C_(0,σ) | 1_(\|x\|<1/2) x^⊥ | ∇^⊥ of Lipschitz radial Φ (Φ′ = r·1_(r<1/2)); jump 1/2 ⇒ distance ≥ 1/4 to continuous fields. |
| 1.2 Lipschitz needed (slit disc) | u = ∇^⊥η(\|x\|), φ = ρ(\|x\|)θ | zero extension = ∇^⊥η a.e. ⇒ no-penetration; ∫_Ω u·∇φ = boundary term on lower side of slit = 2π∫ρ(r)η′(r)dr ≠ 0 for ρ concentrated where η′ ≠ 0; test fields give 0 ⇒ u ∉ L^p_σ, every p < ∞. |
| 1.2 density in div-free W^(1,p)_0 | φ_k − B div φ_k | div φ_k mean zero test function, → 0 in Lᵖ; ‖B div φ_k‖_(W^(1,p)) ≤ C‖div φ_k‖_p → 0 (ESE §2.3, k = 0). Connectedness needed by ESE §2.3 (its own two-component Check). |
| 1.2 L^p_σ = no-penetration | w ∈ L^(p′) ⊥ test fields | w ⊥ div-free W^(1,p)_0 ⇒ de Rham (ESE §3.1 at exponent p′): w = −∇q, q ∈ W^(1,p′); extension (PDE §1.6) + mollification ⇒ ∫u·∇q = 0. |
| 1.3 no-slip | Couette, Poiseuille, uniform | (x₂, 0): 0 at x₂ = 0, wall velocity (1, 0) at x₂ = 1; x₂(1 − x₂) vanishes at both; (1, 0) fails no-slip, passes no-penetration. |
| 1.3 no-slip ⇒ no-penetration | χ = 1 near supp φ | ∫u·∇φ = −∫φ div(χu) = −∫φ(χ div u + u·∇χ) = 0. |
| 2.1 weak Euler sign | integrate ∂_tv + div(v⊗v) + ∇p = f against φ | ∫(v·∂_tφ + (v⊗v):∇φ + p div φ + f·φ) = 0 ✓ ((div F)_j = ∂_kF_jk). |
| 2.1 vacuity / class | flat sheet sign(x_d)e₁ | v ⊗ v = e₁ ⊗ e₁ constant ⇒ solution; not in Lᵖ(ℝ^d), p < ∞ ⇒ L²_loc class needed. |
| 2.2 shears | U = y; sin x₂; C¹ U | flat near walls ✓; not monotone at π/2; vorticity −U′, (u·∇)u = U ∂₁(U, 0) = 0. |
| 2.3 velocity class | reentrant corner of an L-shaped domain | stream function of a bounded vorticity has ∇ψ ~ r^(π/ω − 1), unbounded for ω = 3π/2: the triaged L^∞-type class would exclude these domains; L²_loc kept (catch). |
| 2.3 circulation | annulus 1 < \|x\| < 2, u = x^⊥/\|x\|² | u·∇^⊥χ = χ′(r)/r; Γ = −∫χ′/r dx = −2π(χ(2) − χ(1)) = 2π = ∮u·dl. |
| 2.3 half-plane velocity | parity of K₂ ⋆ w̃ | K₂ = (−x₂, x₁)/(2π\|x\|²): u₁ even, u₂ odd ⇒ u₂ = 0 on wall; zero extension div-free (even part by symmetry, odd test part vanishes at x₂ = 0 and is O(x₂)). |
| 2.3 plane agreement | difference of two velocities | div-free, curl-free ⇒ harmonic components; bounded (L²_loc + bounded outside a ball + smooth) and → 0 ⇒ 0 by Liouville. |
| 2.3 channel datum | ∇^⊥ψ, ψ = 0 on both walls | mean of u₁ = −∫∫∂₂ψ = −∫(ψ(x,1) − ψ(x,0))dx = 0 (DEJ24 K_M, MZ24). |
| 2.4 form | q(u,u) + ‖u‖²₂ | = ‖u‖²_(W^(1,2)): shift 1, c = 1; j injective, dense range by definition of L²_σ. |
| 2.4 sign | Au = f iff q(u, v) = ⟨−f, v⟩ | A = −closedFormOperator; (Au, u) = −‖∇u‖² ≤ 0; (λ − A) = 𝒜 + λ, resolvent at −λ of 𝒜 is Tau Ceti's S_λ. Matches GS26 (1.1) with R(λ) = (λ − A)⁻¹. |
| 2.4 computation | d = 2, u = ∇^⊥ψ, ψ ∈ C_c^∞(Ω) | Δu = ∇^⊥Δψ ∈ C^∞_(c,σ); Au = ∇^⊥Δψ; (Au, u) = ∫∇Δψ·∇ψ = −‖Δψ‖² = −‖D²ψ‖² = −‖∇u‖². |
| 2.4 whole space | Ω = ℝ^d | L²_σ(ℝ^d) = `solenoidalLp` (Tau Ceti density theorem), V = H¹_σ (Tau Ceti density); A = generator νΔ of `TauCeti.stokesSemigroup` at ν = 1, p = 2. |
| 2.4 Leray agreement | bounded connected Lipschitz Ω | needs V(Ω) = div-free H¹₀: supplied by §1.2's density (without it the triaged Check was unprovable); pressure by ESE §3.1. |
| 2.4 class operator | strip ℝ × (0, 1), F = 0 | U = (G/λ)(1 − cosh(√λ(y − ½))/cosh(√λ/2)): −U″ − G + λU = Gc cosh − G + G − Gc cosh = 0, U(0) = U(1) = 0; p = −Gx. Eigenvalue for every λ > 0 unless p is required to have a limit. |
| 2.4 part in X | X ⊆ L² on bounded Ω | graph closed in X × X (‖·‖₂ ≤ \|Ω\|^(1/2)‖·‖_∞ and A closed); L^∞_σ part lies in L^∞_σ ∩ L²_σ (slit disc shows the intersection can be smaller). |
| 3.1 kinematic | graph; circle z₀ + ct + R(cos α, sin α) | η_t + v₁η_x = v₂; (∂_tz − c)·n = 0. Defining function: ∂_tF + ∇F·∂_tz = 0. |
| 3.2 vortex sheet orientation | 1-D Heaviside; planar flat sheet | (H)′ = δ = [v]ν δ; ∂_kv_j singular part [v]_jν_k ⇒ Ω_sing = [v]⊗ν − ν⊗[v]; planar: ([v]·Jν)J; flat sheet ν = e₂, [v] = 2e₁, Jν = (−1, 0) ⇒ −2δ. |
| 3.2 normal jump | sign(x₂)e₂ | divergence 2δ_(x₂=0) ≠ 0. |
| 4.1 kernel constant | RieszPotentialTheory §1.2, n = 2, s = 2 − 2α | symbol (2π\|ξ\|)^(−2+2α) ⇒ kernel (2π)^(2α−2)A(2, s)\|x\|^(−2α) = Γ(α)/(π4^(1−α)Γ(1−α))\|x\|^(−2α); −J∇ ⇒ C_α = 2αc = 4^αΓ(1+α)/(2πΓ(1−α)); C₀ = 1/(2π) = K₂'s constant; C_(1/2) = 2(√π/2)/(2π√π) = 1/(2π). |
| 4.1 ranges | Fourier law; kernel law | \|ξ\|·\|ξ\|^(−2+2α) integrable at 0 in ℝ² iff α > −1/2; \|x\|^(−1−2α) locally integrable iff α < 1/2. |
| 4.1 torus mode | e^(ik·x) on (ℝ/2πℤ)² | ξ = k/2π: −2πiJξ(2π\|ξ\|)^(−2+2α) = −i\|k\|^(−2+2α)k^⊥; k·k^⊥ = 0. |
| 4.1 radial θ | u = a(r)x/r + b(r)x^⊥/r | div u = (ra)′/r = 0 ⇒ a = C/r, bounded at 0 ⇒ a = 0. |
| 4.2 patch definition | disc a1_(B_R) | image of circle under x + hu: radius √(R² + h²b²) = R + O(h²) ⇒ o(h) ✓; nested 1_(B₂) − 1_(B₁) allowed (KYZ17 p. 6). |
| 5.1 water waves | still water; resting ball; gravity removal | P = −gx_d: −∇P − ge_d = 0; ball: ∇P = 0 needs g = 0, P = σ(d−1)/R = σH; x + gt²e_d/2: ∂_t(v + gte_d) gains ge_d, cancelling gravity. |
| 5.2 Taylor coefficient | still / upside-down | a = −∇P·n = g·(e_d·e_d) = g; with n = −e_d, a = −g. |
| 5.3 Rayleigh–Taylor | a = \|z − z_*\|; D-bounded interface | degenerate ✓ classical ✗; c min{1, t} ≥ (c/max{1, D}) t for 0 ≤ t ≤ D. |
| 6.1 vorticity functions | Couette (Y, 0) on (−1, 1) | ψ = Y²/2 (velocity ψ_Y = Y ✓), −Δψ = −1, γ ≡ −1 though ψ not injective. |
| 6.1 steady Euler | u = (ψ_Y, −ψ_X) | (u·∇)u = ∇\|u\|²/2 + ω∇ψ with ω = γ(ψ), so p = −\|∇ψ\|²/2 − Γ(ψ). |
| 6.2 Bernoulli | ψ = c(Y − h); shifts | Q = c²/2 + gh; ψ ↦ ψ + s: Q unchanged; Y ↦ Y + a: Q ↦ Q + ga. |
| 6.3 laminar | γ ≡ 0, ψ = λ(Y − h) | ψ(0) = −λh = −m ⇒ m = λh; Q′ = λ²/2 (WW24 p. 8). |
| 6.4 DdPMW26 normalisation | c = d = 1, Ψ_S = −x₂ − ωx₂²/2 | Ψ_S(−1) = 1 − ω/2 = β; Q = 1/2 in their coordinates; m = ω/2 − 1. |
| 6.5 overhanging | graph; strip + neck + disc | graph injective projection ✗; vertical line through the disc meets S twice ✓. |
| 7.1 Prandtl | zero; uniform; m = 1 | U = U_E ≠ 0 fails no-slip; V = −∫₀^y ∂_xU. |
| 7.2 scaling | ε·(second eq.), ε → 0 | P_y = 0; first equation becomes UU_x + VU_y + P_x = U_yy. |
| 7.3 Blasius (correct form) | U_∞ = ν = 1, s = x + x₀ | U_x = −zf″/(2s), V_y = zf″/(2s) ⇒ div 0; UU_x + VU_y = −ff″/(2s), U_yy = f‴/s ⇒ f‴ + ff″/2 = 0. |
| 7.3 IM26 printed form | z = y/√s, V = (zf′ − f)/√s | U_x = −zf″/(2s), V_y = zf″/s ⇒ U_x + V_y = zf″/(2s) ≠ 0 (catch, as triaged). |
| 7.3 rescaling | g(η) = f(√2η)/√2 | g′ = f′, g″ = √2 f″, g‴ = 2f‴ (at √2η), gg″ = ff″ ⇒ g‴ + gg″ = 2(f‴ + ff″/2) = 0. |
| 7.3 no-slip | y = 0 | z = 0: U = U_∞f′(0), V = −½√(νU_∞/s) f(0) ⇒ no-slip iff f(0) = f′(0) = 0. |
| 7.4 Falkner–Skan | stream function x^((m+1)/2)f(η)/c, c = √((m+1)/2) | ((m+1)/2)(f‴ + ff″) + m(1 − f′²) = 0, β = 2m/(m+1), m = β/(2−β); with c = 1 (IM26b (1.5)): (2 − β)f‴ + ff″ + β(1 − f′²) = 0 (catch, as triaged). |
| 7.4 reversed branch | β = 0 | f″ = f″(0)exp(−∫f); f″(0) ≤ 0 contradicts f′ → 1 ⇒ f″(0) > 0. |

Duplication by object: Prandtl, Blasius, Falkner–Skan, water waves, vortex sheets, vortex patches,
no-slip, Rayleigh–Taylor, gSQG and the Stokes operator on domains have no owner on main or at the
open heads indexed by `roadmaps grep` (hits were ClassicalSolutionsOfLinearElasticity's scalar
Prandtl stress problem and Blasius number theory, unrelated; IncompressibleFluids' scope exclusions;
the planned IncompressibleFlows, torus only). The closed-form construction is Tau Ceti's and is
cited, not restated.

## Catches

- IM26 (1.21)–(1.23): Blasius profile not divergence-free and f(0) = 0 missing (triage; confirmed).
- IM26b (1.5)–(1.6): similarity variable lacks √((n + 1)/2) (triage; confirmed).
- DEJ24 (3.11) at a = 1 is the Euler equation for −ω (triage; confirmed). DEJ24 arXiv v3 ends with an
  appendix headed "A Correction" (p. 37) on Theorems 1.1 and 2.5; the roadmap cites Theorem 1.1 only
  for its setting (the periodic channel), recorded in the manifest's version note.
- New in design: the velocity of a bounded vorticity is not bounded at reentrant corners, so §2.3
  asks square integrability; the triaged §2.4 Check 1 needed the identification of V(Ω) with the
  divergence-free part of H¹₀, now planned in §1.2; L^∞_σ ⊄ L²_σ on the slit disc, so the part of A in
  L^∞_σ lives in L^∞_σ ∩ L²_σ; the triaged plane gSQG law for α ≥ 1 through `fourierMultiplierCLM`
  is not available (symbol not of temperate growth at 0).

## Notions moved down

None.

## Proposed Part IIs

None needed by this design. Not planned here, for later roadmaps: the determination of the velocity
by vorticity and circulations on finitely connected planar domains (Hodge theory), the
characterisation of C_(0,σ) on Lipschitz domains (Abe–Giga), and GS26's resolvent estimates; all are
cited remarks.

## Gaps

None. All suppliers (IncompressibleFluids, PDE, EllipticSystemsAndElasticity,
GeometricMeasureTheory, RieszPotentialTheory) are on main; the Tau Ceti declarations cited were
grepped at the pin (the resolver does not check library names): every backticked name in the README
exists with that qualification, including `UnitAddTorus.mFourierCoeff` and
`AddCircle.fourierCoeff` (namespaced at the pin).

## Ownership and open pull requests

Searched by object on main and in the board packages (none in progress besides this one), and at the
open roadmap heads through `roadmaps grep` and `roadmaps resolve`. The 34 sibling checkouts listed in
the brief contain none of this roadmap's suppliers or overlapping roadmaps.

- IncompressibleFlows (open draft) plans a torus Stokes operator, torus Yudovich theory,
  energy-class weak Euler solutions and periodic shears. It is on the never-cite list and is not a
  supplier; the gate's `dropped` check also refuses its name in the README, so the README does not
  mention it. If it merges, its weak solutions and shears are the torus cases of §2.1–§2.2 and its
  torus Yudovich solutions are its own (the torus is not a setting of §2.3).
- PlanePotentialFlowAndLift (open) owns the flow past a cylinder; §1.2 states the flow past a disc
  itself and the README names the roadmap only in Scope, not as a supplier.
- Open revisions of the suppliers: #5417 (IncompressibleFluids, PDE, EllipticSystemsAndElasticity,
  GeometricMeasureTheory), #3027 (PDE), #6212 (GeometricMeasureTheory). At their heads every cited
  section heading is unchanged (IncompressibleFluids §1.1, §1.4, §2.2, §6.1, §6.2, §6.5; PDE §1.2,
  §1.6, §4.2; EllipticSystemsAndElasticity §2.3, §3.1, §10.1; GeometricMeasureTheory §6.1, §6.2), so
  nothing is "only an open revision defines".

## Sources

All texts were read through the sources service from arXiv (open-repository, certified): CEG26,
WW24, IM26, DdPMW26, IM26b, Zla26, Zla25, DEJ24, MZ24, GS26, EPP25, HHM25, KYZ17, DLSz09, and SZ08
(added in design for the curvature sign: (E) and (BC) on p. 1, the notation N, Π(w) = ∇_wN, κ = tr Π
on p. 4; SZ08 line 176). AG13 stays uncertified, attribution only through GS26 p. 4. No
needs-references request was filed; no source was unreadable.

Locator checks made in design: GS26 Theorem 1.6 and Corollary 1.7 on p. 7 (GS26 line 233, line 240),
Remark 1.3 on p. 3 (GS26 line 99), the pseudo-resolvent and C_(0,σ) on p. 4 (GS26 line 114 to
line 124); IM26b (1.6) and Lemma 1.1 on p. 7; DdPMW26 (1.2) on p. 1 (DdPMW26 line 39); CEG26
(1.1a)–(1.1d) on p. 1, (1.1b) being the irrotational variant (CEG26 line 26 to line 29); Zla25's
α-ranges (0, 1/4] and patches below 1/6, all inside 0 ≤ α < 1/2 (Zla25 line 9, line 148). The
manifest's IM26b, DdPMW26, GS26 and KYZ17 locators were corrected accordingly.

## Checks run

- `design.validate_plan`: `[]`; summary "7 layers, 23 targets, 97 tests, 0 gaps".
- `roadmaps resolve` on the README: no cross-roadmap citations and no Lean names found nowhere.
- `sources check` on the manifest: 0 problems.
- Full gate on a scratch copy (README with a placeholder `Suggested.lean` and metadata): every check
  0 except `git=1`, an artefact of the scratch copy (not a git repository). An earlier run flagged
  `dropped=1` for a Scope bullet naming IncompressibleFlows; the bullet was removed.

Dependency check, as the brief gives it:

```
candidate: FluidInterfacesAndBoundaryLayersDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 32 roadmaps, 121 edges, 0 problem(s)
```

No UPWARD or CYCLE line.
