<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35373#issuecomment-7750537422 -->
Red team round 2 pass a (claude) of ad60d3f

Verdict: accepted

**Source independence:** 17 passages compared with 13 sources (§1.2 and §2.4 with GS26 pp. 1, 3–4, 7; §2.1 with DLSz09 p. 1; §2.2 with MZ24 Theorem 1.1 and DEJ24 Appendix A; §2.3 with Zla26 p. 1; §3.2 with EPP25 p. 4; §4.1 with Zla25 pp. 1–2; §4.2 with KYZ17 Definitions 1.1–1.2; §5.1–§5.3 with CEG26 pp. 5, 7, 8, 25; §6.1 and §6.3 with WW24 pp. 5–6, 8; §6.4 with DdPMW26 pp. 1–2; §7.4 with IM26b pp. 3, 6–7; the Curvature convention with SZ08 p. 4; two docstrings), none shared; largest share CEG26, 17 of 110 locators; contents compared with CEG26: independent.

**Research link:** The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020), Drivas–Elgindi–Jeong (2023) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and three format notes, none blocking. Every finding of the first
round is repaired at this head, and no repair introduced an error. The second full pass, computed
again from the README and the Lean file, found no false statement, no unowned prerequisite and no
upward dependency.

## Earlier findings at this head

| earlier remark | status | witness at this head |
| --- | --- | --- |
| 1b/F01 (P2), `solenoidalClosure` for Lebesgue measure at p = ∞ | repaired | §1.2, lines 185–187: "with ν Lebesgue measure on ℝ^d it is the image under extension by zero of L^p_σ(Ω) for p < ∞ and of C_(0,σ)(Ω) for p = ∞"; the docstring of `solenoidalClosure` says the same (lines 72–76 of `Suggested.lean`). Recomputed: on the disc, 1_(r<1/2) x^⊥ has a jump 1/2, so it is at L^∞ distance ≥ 1/4 from the closure of continuous fields. |
| 1b/F02 (P2), Liouville applied to a distributional field in §2.3 | repaired | First Check of §2.3, lines 443–447: the components are weakly harmonic (Δv₁ = ∂₁ div v − ∂₂ curl v, Δv₂ = ∂₂ div v + ∂₁ curl v, both identities recomputed), "by Weyl's lemma (PDE §3.1) v agrees almost everywhere with a harmonic field h", then Liouville. PDE §3.1 on main states both Weyl's lemma and Liouville; `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` exists at the pin (`TauCeti/Analysis/InnerProductSpace/Harmonic/Weyl.lean`) with conclusion `HarmonicOnNhd v Ω ∧ w =ᵐ[μ.restrict Ω] v`. The *Needs:* line, the Layer 2 Dependencies and the PDE contract list §3.1. |
| 1a/C01, Hilbert form domain in the Stokes route | repaired | Headline bullet of §2.4, lines 549–557: V(Ω) with the inner product (ju, jv) + q(u, v), "the operator along j is unchanged by this continuous linear equivalence (`ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv`)". The pinned lemma (`ClosedForm/Transport.lean`) takes `e : V' ≃L[𝕜] V` with `V'` only seminormed and gives equality of the two form operators. |
| 1a/C02, "All four spaces are closed" | repaired | §1.2, line 194: "The last three spaces of the list are closed". |
| 1a/C03 = 1b/C05, the bijection of the second Check of §1.1 | repaired | Lines 155–157: "Composition with the quotient map … is a bijection from the continuous functions on the channel onto the continuous L-periodic functions". |
| 1a/C04, DEJ24 Lemma 3.9 cited for rectangular tori | repaired | §2.2, lines 346–348: the sentence on the rectangular torus carries no citation; Lemma 3.9 remains only in the second Check, for sin(y) (DEJ24 line 940). |
| 1a/N01, whole-space comparison named a Check | repaired | Summary line 39 ("the Stokes semigroup by a theorem"), Scope line 1255, IncompressibleFluids contract line 1330. |
| 1a/N02, docstring of `blasiusProfile_spec` | repaired | `Suggested.lean` lines 227–228 name z = y/√(x + x₀) with V = (zf′ − f)/√(x + x₀); recomputed U_x + V_y = −zf″/(2s) + zf″/s = zf″/(2s). |
| 1a/N03, `Metric.hausdorffDist` in §6.4 | repaired | *Needs:* line of §6.4, line 1044. |
| 1b/C01, third conjunct of `blasiusProfile_spec` | repaired | The theorem (lines 229–236) has two conjuncts; the wall values are the second Check of §7.3. |
| 1b/C02, pointer to `sources.toml` | repaired | Line 1400: "the arXiv versions listed above". |
| 1b/C03, Zla25 Theorem 1.3 in §4.2 | repaired | Lines 813–816 cite only KYZ17's Remarks. |
| 1b/C04, CEG26 (4.5) without the truncation | repaired | §5.3, lines 918–921; CEG26 lines 1206–1210 state inf σ/|z − z_*| > 1/A, as now described. |
| 1b/N01, DEJ24's parameter | repaired | Conventions table, line 101, and §4.1, lines 751–753; DEJ24 line 923 writes the exponent α. |

No repair introduced a new error: each repaired passage was recomputed (rows of the adversarial
table below marked "repaired").

## C01 — The invariance statements of §2.1 leave out the force

§2.1 fixes a force f ∈ L¹_loc(U)^d at its head, and then says that translations and rotations
"map solutions on U to solutions on the image of U" (the bullet after the *Needs:* line, line 322)
and, in the third Check (line 333), that (v(t, x − ct) + c, p(t, x − ct)) "is again a solution".
Both hold with the force moved in the same way, and not for a fixed f: for f = x₁e₁ and a solution
(v, p), the Galilean image solves the equations with force (x₁ − c₁t)e₁. A reader who formalises
the Check as stated, with f a parameter of the predicate, gets a false lemma. Add "with the force
transported in the same way" to the bullet and "for the force f(t, x − ct)" to the Check (or state
both for f = 0); tested on f = x₁e₁.

## N01 — The first Check of §6.4 is in DdPMW26's coordinates

The definition of §6.4 puts the bed at 0 and the surface at d, with Ψ_S(d) = 0; its first Check
(line 1048) says "Ψ_S(0) = 0 makes the surface a streamline", which is the surface at height 0 of
DdPMW26's coordinates introduced two lines above the *Needs:* line. Say "in DdPMW26's coordinates"
in the Check, as the second Check does.

## N02 — The second Check of §6.1 differentiates a profile it calls continuous

"For a shear (U(Y), 0) with U continuous and nowhere zero … γ = −U′ ∘ Y(ψ)" (line 972): the
section's standing ψ ∈ C² makes U of class C¹; "U of class C¹" would say so.

## N03 — Connectedness in the first headline is used by the route only

`solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` assumes Ω connected because Bogovskiĭ's
operator and de Rham's theorem are stated on connected domains. The statement itself holds on every
bounded Lipschitz domain: the components have disjoint closures (near a frontier point the domain
is one epigraph), a cut-off equal to 1 near one closure and 0 near the others splits the
no-penetration condition, and both spaces are the direct sums over the components. The author may
wish to say in §1.2 that the hypothesis is the route's; no change is required.

## Declarations of Suggested.lean

Compared with the elaborated types supplied with this pass (no Lean was run here); none lost a
binder.

| declaration | section and context | compared with | values computed | result |
| --- | --- | --- | --- | --- |
| `solenoidalClosure` (abbrev) | Walls; E real inner product, finite-dimensional, Borel; ν finite on compacts, `Fact (1 ≤ p)` in its own signature | §1.2, lines 183–187 | Ω = ∅: {0}; Ω = ⊤, ν = volume, p = 2: `TauCeti.solenoidalLp E 2 volume` by `TauCeti.topologicalClosure_map_solenoidalSubmodule`; d = 1: {0} | agrees |
| `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | Walls; `1 < p`, `p ≠ ∞`, bounded, `IsConnected`, `IsLipschitzDomain E'` | headline 1, §1.2 | d = 1, Ω = (a, b): test fields 0, and ∫ u φ′ = 0 for all φ forces the zero extension to be constant, so both sides {0}; d = 0: both sides the whole (zero) space; slit disc: not Lipschitz (PDE §1.6 Check), and the sides differ by 2π∫ρη′ ≠ 0; p = 1, ∞ excluded by hypotheses; `TauCeti.solenoidalLp` tests against `𝓓(⊤, ℝ)` (pinned definition read), which is the no-penetration condition for `volume.restrict Ω` | true as typed, README generality |
| `stokesFormSpace` | Stokes; E as above | §2.4, lines 479–485 | Ω = ⊤: dense span, so ⊤ by `TauCeti.SolenoidalW1p.dense_setOf_exists_mem_solenoidalSubmodule`; d = 1: {0} | agrees |
| `dirichletForm` | Stokes | §2.4, line 488 | u = v a test field: ‖∇u‖²₂ with the Hilbert–Schmidt norm | agrees |
| `IsStokesPair` | Stokes | §2.4, lines 492–494 | Ω = ℝ², u = ∇^⊥ψ, ψ = e^(−\|x\|²/2): (u, Δu) is a pair and ⟨Δu, u⟩ = −‖Δψ‖²₂ < 0; the opposite sign convention fails this | agrees |
| `exists_isSelfAdjoint_stokesOperator` | Stokes | headline 2 | single-valuedness: two f for one u differ by an element of the closure orthogonal to the dense range of j, so 0; d = 1: A = 0 on {0}, every t > 0 in the resolvent set; nonpositivity ⟨Au, u⟩ = −q(w, w) ≤ 0; `LinearPMap.resolventSet` at the pin is "bijection with continuous inverse" | true as typed |
| `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | Stokes; u, f in `solenoidalLp E 2 volume` | §2.4 "The whole space" | (⇐) integration by parts; (⇒) Δw − f annihilates solenoidal test fields, so it is a gradient ∇π with π harmonic and ∇π ∈ H⁻¹ + L², hence 0, and Δw = f ∈ L²; the pinned `mem_graph_generator_stokesSemigroup_iff` gives the graph of 1 • `weakLaplacianLp` at ν = 1 | true as typed |
| `gsqgConstant` | GSQG | §4.1 | α = 0: 1/(2π); α = 1/2: 2·Γ(3/2)/(2π·Γ(1/2)) = 1/(2π) | agrees |
| `gsqgKernelVelocity` | GSQG; `Fact (finrank ℝ F = 2)`, orientation o | §4.1 kernel law | α = 0: (2π)⁻¹∫ θ(y) J(x − y)/\|x − y\|² dy = K₂ ⋆ θ, the pinned `Orientation.biotSavartKernel` | agrees |
| `inner_gsqgKernelVelocity_eq_fourierInv` | GSQG; `0 < α`, `α < 1/2`, θ Schwartz | headline 3 | symbol: ∂_j ↔ 2πiξ_j, so −J∇(−Δ)^(−1+α) ↔ −2πi Jξ (2π\|ξ\|)^(−2+2α); kernel: with A(2, s) = π^(s−1)Γ(1 − s/2)/Γ(s/2) of RieszPotentialTheory §1.2 and s = 2 − 2α, c = (2π)^(−s)A(2, s) = Γ(α)/(π4^(1−α)Γ(1 − α)), and −J∇(c\|x\|^(−2α)) = 2αc x^⊥\|x\|^(−2−2α), 2αc = 4^αΓ(1 + α)/(2πΓ(1 − α)); integrability \|ξ\|^(−1+2α) near 0 and \|x\|^(−1−2α) near 0 both hold for 0 < α < 1/2 | true as typed |
| `IsStationaryPrandtlSolution` | Prandtl | §7.1, lines 1103–1107 | U = V = 0: holds; U = 1, V = 0, dpE = 0: holds (no boundary condition in the predicate, as the README says) | agrees |
| `blasiusVariable`, `blasiusProfile` | Prandtl | §7.3 | f(z) = z: z f′ − f = 0, field (U_∞, 0) | agrees |
| `blasiusProfile_spec` | Prandtl; `0 < Uinf`, `0 < ν`, `ContDiff ℝ 3 f` | headline 4 | with s = x + x₀: z_x = −z/(2s), z_y = √(U_∞/(νs)); U_x = −U_∞zf″/(2s), V_y = +U_∞zf″/(2s); UU_x + VU_y = −U_∞²ff″/(2s); νU_yy = U_∞²f‴/s; so the equation is −(U_∞²/s)(f‴ + ff″/2) = 0. f = z²: divergence-free, f‴ + ff″/2 = z² ≠ 0, not a solution; f = z: solution | true as typed |

Headline theorems of the README: four (solenoidal fields on Lipschitz domains; the Stokes operator
on an open set, with its whole-space identification; the gSQG kernel; the Blasius profile). All
four are stated; the module docstring names the complex Stokes operator as not statable and says
why. One-tactic probe: no theorem follows from one library lemma or unfolds to its definition
(the wall clause removed in round 1 was the only one). No `set_option`, no `lemma`, no sorry'd
data, no `True` placeholder; imports are individual modules.

## Adversarial pass on the README

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, planar rotation | ψ = \|x\|²/2 | ∇^⊥ψ = x^⊥, ω = 2 = Δψ; ∇^⊥((2π)⁻¹log\|x\|) = x^⊥/(2π\|x\|²) | true | none |
| Conventions, sign table | Zla25 (1.2), Zla26 (1.1), KYZ17 (1.2), DEJ24 (3.11) | their ∇^⊥ = −J∇ (Zla25 line 22, Zla26 line 18), so their law on θ is this law on −θ; DEJ24's ∇^⊥ = (−∂₂, ∂₁) (line 697) with (−Δ)^(−a) gives J∇(−Δ)^(−a)ω, this law on −ω | true | none |
| Conventions, curvature | sphere; graph η = −X²/2 | N = x/R, H = (d − 1)/R; N = (−η′, 1)/√(1 + η′²), div N = −η″/(1 + η′²)^(3/2) = 1 at the crest | true | none |
| Conventions, Bernoulli | laminar flow, speed λ, depth h | Q = λ²/2 + gh, Q′ = λ²/2, Q″ = λ² | true | none |
| §1.2 slit-disc Check | u = ∇^⊥η(\|x\|), φ = ρ(\|x\|)θ | u = η′θ̂, ∇φ·θ̂ = ρ/r, ∫ = 2π∫ρη′; φ smooth on Ω, so test fields pair to 0 | true | none |
| §1.2 exterior-disc Check | r = 1 | ∂_r(r cos θ + cos θ/r) = (1 − r⁻²)cos θ = 0 | true | none |
| §1.2 density bullet and headline route | Bogovskiĭ, de Rham exponents | div φ_k mean-zero test function; w ∈ L^(p′) ⊆ W^(−1,p′) vanishing on the divergence-free part of W^(1,p)_0 gives q ∈ L^(p′)_0 with ∇q = −w (EllipticSystemsAndElasticity §3.1 with p and p′ exchanged) | true | none |
| §1.3 first Check | χ = 1 near supp φ | ∫u·∇φ = −∫φ div(χu) = −∫φ div u = 0 | true | none |
| §2.1 weak form | smooth (v, p, f) | integrating ∂_tv + div(v ⊗ v) + ∇p = f against φ gives the stated identity with all four signs | true | none |
| §2.1 Galilean Check | f = x₁e₁ | image solves with force (x₁ − c₁t)e₁, not f | needs the force named | C01 |
| §2.2 second Check | (−cos x₂, 0) on the torus | −U′ = −sin x₂; ψ = sin x₂ has Δψ = −sin x₂ and ∇^⊥ψ = (−cos x₂, 0) | true | none |
| §2.3 circulation | annulus, u = x^⊥/\|x\|², χ radial | u·∇^⊥χ = χ′/r, Γ = −2π(χ(2) − χ(1)) = 2π; in general Γ_K = ∮ u·τ counter-clockwise (integration by parts) | true | none |
| §2.3 first Check (repaired) | v = c ≠ 0; v = (x₁, −x₂); K₂ ⋆ ω for ω ∈ L¹ ∩ L^∞ | constants excluded by decay, (x₁, −x₂) by boundedness; K₂ = K₂1_(r<1) + K₂1_(r≥1) ∈ L^q + L^r with q < 2 < r, so K₂ ⋆ ω ∈ C₀ and is a velocity in the section's sense | true | none |
| §2.3 slit-disc Check | Φ with −ΔΦ = line measure on [1/4, 3/4] × {0} | curl ∇^⊥Φ = ΔΦ = 0 in 𝒟′(Ω); zero extension is ∇^⊥ of a W^(1,2)(ℝ²) function; complement of Ω connected | true | none |
| §2.3 channel Check | ψ = 0 on both walls | mean of u₁ = −∫(ψ(x, 1) − ψ(x, 0))dx = 0 | true | none |
| §2.4 strip Check | U = (G/λ)(1 − cosh(√λ(y − ½))/cosh(√λ/2)) | −U″ + λU = G, U(0) = U(1) = 0 | true | none |
| §2.4 second and third Checks | u = ∇^⊥ψ | (∇^⊥Δψ, ∇^⊥ψ) = −‖Δψ‖²₂, ‖∇∇ψ‖²₂ = ‖Δψ‖²₂ | true | none |
| §2.4 route (repaired) | identity matrix | ‖I‖_op = 1 ≤ ‖I‖_HS = √d, norms equivalent | true | none |
| §3.2 jump formula | v = sign(x₂)e₂; flat sheet; tanh(x₂/δ)e₁ | [v]₂ν₂ = 2 = ∂₂v₂; [v]·Jν = 2e₁·(−1, 0) = −2; −δ⁻¹sech² → −2δ | true | none |
| §3.2 last Check | v₁ = sign(x₂) + x₂ sin(x₂⁻²) | ∂₂v₁ = sin(x₂⁻²) − 2x₂⁻²cos(x₂⁻²); ∫₀¹t⁻²\|cos t⁻²\|dt = ½∫₁^∞s^(−1/2)\|cos s\|ds = ∞ | true | none |
| §4.1 torus Check and half-plane bullet | θ = e^(ik·x); disc of radius ½ at height h | −2πiJξ(2π\|ξ\|)^(−2+2α) at k = 2πξ is −i\|k\|^(−2+2α)k^⊥; speed (π/4)/(2π·2h) = 1/(16h) | true | none |
| §4.2 stationary disc | x ↦ x + hu(x), u tangent | \|x + hu\|² = R² + h²\|u\|² | true | none |
| §5.1 change of frame | v′ = v(t, x − gt²e_d/2) + gte_d | ∂_tv′ + v′·∇v′ = (∂_tv + v·∇v) + ge_d = −∇P | true | none |
| §5.2 | still water, upside-down | a = g; a = −(−ge_d)·(−e_d) = −g | true | none |
| §5.3 third Check (repaired) | D = 3 | min{1, δ} ≥ δ/max{1, D} for δ ≤ D | true | none |
| §6.1 third Check | u = (ψ_Y, −ψ_X) | (u·∇)u = ∇\|u\|²/2 + ωJu, Ju = ∇ψ, ω = γ(ψ) | true | none |
| §6.4 second Check | c = d = 1 | Ψ_S(−1) = 1 − ω/2 (DdPMW26 (1.9), line 90), Q = ½ (line 79) | true | none |
| §7.1 fourth Check, §7.2 | Y = y/√ν, Ṽ = V/√ν; y = Y/√ε, V = v/√ε | V∂_yU = Ṽ∂_YU, ν∂_y² = ∂_Y²; second equation divided by √ε gives P_y/ε | true | none |
| §7.3 third Check | g(η) = f(√2η)/√2 | g‴ + gg″ = 2(f‴ + ff″/2); (ηg′ − g)/√(2s) = (zf′ − f)/(2√s) | true | none |
| §7.4 | m = β/(2 − β); β = 0, 1 | 2m/(m + 1) = β; variable without √((m + 1)/2) gives f‴ + ((m + 1)/2)ff″ + m(1 − f′²) = 0, times 2 − β: (2 − β)f‴ + ff″ + β(1 − f′²) = 0; β = 1: η = y | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §1.2, §1.3, §2.3, §3.2 | PDE §1.6 | yes, main | yes | Lipschitz predicate, C¹ domains satisfy it, trace with kernel W^(1,p)_0 for 1 ≤ p < ∞, extension operator, graph surface measure |
| §1.3, §2.4 | PDE §1.2 | yes, main | yes | W^(1,p)_0 as closure of test functions |
| §2.3 | PDE §3.1 | yes, main | yes | Weyl's lemma for locally integrable weakly harmonic functions; Liouville in every dimension |
| §2.3 | PDE §4.2 | yes, main | yes | coercive Dirichlet problem |
| §1.2, §2.1, §3.2 | IncompressibleFluids Conventions and §1.1 | yes, main | yes | weak divergence, solenoidal subspace |
| §2.4 | IncompressibleFluids §1.4, §2.2 | yes, main | yes | solenoidal Sobolev spaces, Stokes semigroup |
| §2.2, §2.3, §3.2, §4.1, §6.1 | IncompressibleFluids §6.1, §6.2, §6.5 | yes, main | yes | vorticity and shear Check, Biot–Savart, planar Yudovich theory |
| §1.2 | EllipticSystemsAndElasticity §2.3 | yes, main | yes | Bogovskiĭ's operator from mean-zero test functions to test fields on bounded connected Lipschitz domains, W^(k+1,p) bounds |
| §1.2, §2.4 | EllipticSystemsAndElasticity §3.1 | yes, main | yes | de Rham's theorem in W^(−1,p), same hypotheses on Ω |
| §2.4 | EllipticSystemsAndElasticity §10.1 | yes, main | yes | Leray's formulation and the pressure |
| §1.2, §3.2 | GeometricMeasureTheory §6.2 | yes, main | yes | divergence theorem for compactly supported C¹ fields on bounded Lipschitz domains, graph normal |
| §4.1 | RieszPotentialTheory §1.2 | yes, main | yes | ∫\|x\|^(α−n)φ = A(n, α)⁻¹∫\|ξ\|^(−α)𝓕φ for 0 < α < n with Mathlib's transform; used at n = 2, exponent 2 − 2α ∈ (1, 2) |

Dependency check, complete output: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`. No UPWARD and
no CYCLE line. The pull request changes only the package folder; `additions.json` is
`{"additions": []}` and the README has no gap and no "must provide" line.

Ownership: searched the roadmaps on main and the open roadmaps for the Stokes operator on domains,
no-slip, vortex sheets, generalized SQG, the Rayleigh–Taylor condition, water waves, Prandtl,
Blasius and Falkner–Skan. On main only IncompressibleFluids and GeneralEllipticBoundaryProblems
mention the Stokes operator on a domain, both as outside their scope (IncompressibleFluids README
lines 967–973; GeneralEllipticBoundaryProblems lines 1294 and 1318). The other hits for "Blasius"
on main are the Blasius–Rogawski references of automorphic roadmaps. Among open roadmaps,
PlanePotentialFlowAndLift mentions Blasius (the force theorem of potential flow, a different
object) and is named in Scope as a boundary only, not as a supplier. No declaration of
`Suggested.lean` carries the fully qualified name of a declaration of another roadmap.

## Copyright, licences and scope

Wording: each passage was set beside the source at its locator; the README's sentences are its own,
and the only shared runs are standard names ("constant speed parametrization", "outward unit
normal") and formulas. Arrangement: the layers (walls, flows at walls, interfaces, active scalars,
free boundaries, steady waves, boundary layers) correspond to no source's sections; CEG26's
sections are introduction, preliminaries, a priori energy estimate, local existence, singularity
formation, Dirichlet-to-Neumann map. Reuse: no table, figure or list is taken over; EPP25's flat
sheet is restated as a formula with its locator.

Source independence: 17 passages compared with 13 sources (§1.2 and §2.4 with GS26 pp. 1, 3–4, 7; §2.1 with DLSz09 p. 1; §2.2 with MZ24 Theorem 1.1 and DEJ24 Appendix A; §2.3 with Zla26 p. 1; §3.2 with EPP25 p. 4; §4.1 with Zla25 pp. 1–2; §4.2 with KYZ17 Definitions 1.1–1.2; §5.1–§5.3 with CEG26 pp. 5, 7, 8, 25; §6.1 and §6.3 with WW24 pp. 5–6, 8; §6.4 with DdPMW26 pp. 1–2; §7.4 with IM26b pp. 3, 6–7; the Curvature convention with SZ08 p. 4; two docstrings), none shared; largest share CEG26, 17 of 110 locators; contents compared with CEG26: independent.

Research link: The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020), Drivas–Elgindi–Jeong (2023) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers and the sources read.

## Verified sound

- Declarations read: 14 of 14 (5 theorems, 9 definitions), each compared with its elaborated type
  and its README statement.
- README targets and conventions read: all 23 sections of Layers 1–7 and the 11 convention items;
  30 statements recomputed (table above).
- Checks: all 100 Checks of the 23 sections were read and evaluated; those with a sign, a constant
  or a counterexample are recomputed in the table above. One needs a clause (C01); none is false,
  vacuous or a restatement of its definition.
- Locators found at their printed place in the text: 67, in 15 sources: GS26 (1.1)–(1.3), (1.9), Theorem 1.1, Remarks
  1.2–1.3, p. 4, Corollary 1.5, Theorem 1.6, Corollary 1.7; CEG26 (1.1a)–(1.1d), (1.2), (1.3),
  (2.1)–(2.4), Remark 2.1, p. 5, the definition after (2.15), (2.21), p. 8, (4.5); WW24
  (2.3a)–(2.3d), p. 6, (2.7)–(2.8b), (2.9)–(2.11); DdPMW26 (1.2)–(1.9); IM26 (1.1), (1.4),
  (1.11)–(1.13), (1.21); IM26b (1.1)–(1.6), Lemma 1.1; DEJ24 Theorem 1.1, Theorem 2.10, Remark
  2.12, (3.1)–(3.4), (3.10)–(3.11), Lemma 3.9, Theorem 3.10, Theorems A.1 and A.3; EPP25 p. 4,
  Theorem 1.4; KYZ17 (1.2)–(1.6), Definitions 1.1–1.2, Remarks; Zla25 (1.1)–(1.3); Zla26
  (1.1)–(1.2); MZ24 (1.1), Theorem 1.1; HHM25 (1.1), (1.5)–(1.6), (3.6); DLSz09 (1)–(2); SZ08
  (BC), p. 4.
- Pinned declarations: the Tau Ceti names of the README (about 30) were each located at the pin; read in
  full and compared with the use made of them: `Set.IsLipschitzDomain`, `TauCeti.solenoidalLp`,
  `TauCeti.IsSolenoidalOn`, `TauCeti.HasWeakDivergenceOn`, `TauCeti.SolenoidalW1p.IsTestField`,
  `TauCeti.SolenoidalW1p.dense_setOf_exists_mem_solenoidalSubmodule`,
  `TauCeti.topologicalClosure_map_solenoidalSubmodule`, `TauCeti.stokesSemigroup` and its three
  generator lemmas, `Orientation.IsYudovichSolution`, `Orientation.biotSavartKernel`,
  `LinearPMap.resolventSet`, `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`,
  `ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv` and
  `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`.
- Library near-matches: none of the 14 declarations is stated at the pins.
- Sibling citations checked: 12 rows, 15 sections, all on main.

## Not verifiable

- AG13, Lemma 6.3: recorded as uncertified; only GS26's attribution of the description of
  C_(0,σ)(Ω) to it (GS26 line 118) was read.
- DEJ24, GS26, DdPMW26, EPP25 and Zla26 are read through OCR, which loses fractions and some
  symbols: the lower end ½ of DEJ24's range, the ⊥ in DEJ24 (3.11), the ½ in DdPMW26 (1.7) and
  (1.9), the kernel of Zla26 (1.2), the quarters in EPP25's sheet (confirmed indirectly at EPP25
  line 2907). The README's values agree with what is legible and with each other.
- The 2026 journal data of six reference entries were not checked; only the arXiv versions were
  read.
- No Lean was run in this pass; elaboration and the absence of lost binders rest on the elaborated
  types supplied.

## Source issues

- **Error** in DEJ24 at Theorem 1.1, printed page 3 (and Theorem 2.5): the source says flows L²-close to a monotone shear obey the stated twisting bounds; it should assume in addition a transported vorticity L²-close to a profile with derivative bounded below; affects a stated result; corrected in print at Appendix A, Theorem A.3, printed page 38.
- **Misprint** in IM26 at (1.21)–(1.23), printed page 6: the source says the Blasius field has variable y/√(x + x₀), normal velocity factor 1/√(x + x₀) and equation ff″ + f‴ = 0; it should be the factor 1/(2√(x + x₀)) with f‴ + ff″/2 = 0, or √(2(x + x₀)) in both places; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), printed pages 6–7: the source says the similarity variable is y x^((n−1)/2) with the equation f‴ + ff″ + β(1 − f′²) = 0; it should be the variable √((n + 1)/2) y x^((n−1)/2), or the equation (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.
- **Misprint** in KYZ17 at the sentence after (1.4), printed page 4: the source says the kernel integral (1.2) is a positive multiple of ∇^⊥(−Δ)^(−1+α)ω with ∇^⊥ = (∂₂, −∂₁); it should be a negative multiple, as Zla25 (1.2) writes; affects nothing.

## For the human reviewers

- **Scope.** The roadmap states no theorem of the 16 papers it cites; its four headline theorems are classical facts (Lipschitz-domain solenoidal spaces, the form Stokes operator, the gSQG kernel constant, the Blasius similarity reduction). Whether a dictionary of definitions is a roadmap is yours to decide.
- **Licence.** AG13 (Acta Math. 2013) is cited through GS26, p. 4, without its text (`sources.toml` records it as uncertified).
- **Not tested.** Five sources (DEJ24, GS26, DdPMW26, EPP25, Zla26) were read through OCR of image-only files; formulas with fractions there were checked for consistency, not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad60d3f77af4c2cdf8e8fb6d2b609128c69d7b61", "job": "RT-FluidInterfacesAndBoundaryLayersDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
