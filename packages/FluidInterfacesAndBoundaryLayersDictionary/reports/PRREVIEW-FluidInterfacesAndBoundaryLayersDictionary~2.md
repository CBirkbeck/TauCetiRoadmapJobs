# Review of FluidInterfacesAndBoundaryLayersDictionary (pull request #6530 at ab99687)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and all three lesser remarks of the previous review, and a full second pass found no false statement, no unowned prerequisite and no duplication. The four headline theorems were recomputed (the Lipschitz identification with its degenerate cases, the form Stokes operator, the constant C_α and its sign, the Blasius reduction) and every locator of the seeded sample was read in its source. There is one small correction and one format note, neither blocking. One scope fact is left for the human reviewers.

## C01 — In §6.4 the limiting stream function Ψ_S is defined on [0, d] but is evaluated above Y = d

The definition of a solitary wave (lines 1085–1088) asks `|ψ(X, Y) − Ψ_S(Y)| < ε` on the vertical section of Ω at X, which is only required to be within ε of (0, d) in Hausdorff distance, so it may be (0, d + ε/2); there Ψ_S, "a laminar stream function on [0, d]", has no value. An implementer has to guess the extension, and for a merely Borel vorticity function (§6.1 allows one) the solution of `Ψ_S″ = −γ(Ψ_S)` past d is not unique.

The smallest change: take Ψ_S defined on a neighbourhood of [0, d] (for γ in the class of WW24, on all of ℝ, where the solution with the data at Y = d is unique), or ask the two inequalities only for Y in the section with Y ≤ d.

## N01 — In the second Check of §2.2 the page given after "DEJ24, Lemma 3.9, under their law (3.11), p. 24" is that of (3.11); Lemma 3.9 is on p. 25

§4.1 already separates the two ("(3.10)–(3.11), p. 24, and Theorem 3.10, p. 25"). Writing "Lemma 3.9, p. 25, under their law (3.11), p. 24" would match it.

## Earlier findings

- R01 (`dirichletForm` restated Tau Ceti's gradient form): repaired. `Suggested.lean` no longer declares it; `IsStokesPair` reads "`TauCeti.SolenoidalW1p.gradientForm volume w v = -⟪f, …⟫_ℝ`", and §2.4 says "the form q(u, v) = ∫ ∇u : ∇v is Tau Ceti's gradient form", with the lemmas on its *Needs:* line and under From Tau Ceti.
- R02 (the §2.2 Check on continuous profiles and no-slip): repaired. It now reads "a profile U ∈ W^(1,1)(a, b) satisfies no-slip at fixed walls (§1.3) exactly when its continuous representative has U(a) = U(b) = 0", and keeps U(y) = y(1 − y) sin(1/y) as the counterexample for continuity alone.
- C01 (whole-space route re-derived a pinned lemma): repaired. The route cites `TauCeti.SolenoidalW1p.mem_graph_weakLaplacianLp_of_forall_gradientForm_eq`, `TauCeti.lerayProjection_eq_self_iff` and `TauCeti.mem_graph_generator_stokesSemigroup_iff`.
- C02 (description named no supplier): repaired. The description lists the five suppliers with their sections and says the two other roadmaps appear only as boundaries of scope.
- N01 (docstring locator without key or page): repaired. It reads "Iyer–Masmoudi [IM26], (1.21)–(1.23), p. 6".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.1 periodic slabs (DEJ24 Thm 1.1 p. 3; MZ24 (1.1) p. 1; CEG26 Rem. 2.1 p. 5) | channel, half-plane, plane | DEJ24: M = 𝕋 × [0,1]; MZ24: 𝕋 × [0,1], period 2π; CEG26: z(α+2π) = z(α)+2π, v → 0, P → +∞ below | agrees | none |
| §1.2 headline `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` (GS26 (1.9) p. 3, p. 4) | Ω = ∅; dim E = 0; d = 1, Ω = (0,1) | both sides {0} in each; d = 1: ∫₀¹uφ′ = 0 for all φ forces u = 0; `solenoidalLp` at the pin tests against 𝓓(⊤) | true | none |
| §1.2 Checks: slit disc; L^∞_σ ≠ C_(0,σ); flow past disc | u = ∇^⊥η(r), φ = ρ(r)θ; 1_(r<1/2)x^⊥; ∇(x₁ + x₁/r²) | ∫u·∇φ = 2π∫ρη′ ≠ 0, test fields give 0, ∇φ bounded; jump 1/2, distance ≥ 1/4; u_r = (1 − r⁻²)cos θ | true | none |
| §1.3 no-slip (GS26 (1.1) p. 1; IM26 (1.4) p. 2; IM26b (1.2) p. 3) | Couette, Poiseuille, uniform flow | first Check: ∫u·∇φ = −∫φ div(χu) = 0; uniform flow: χu ∉ W^(1,1)_0 | agrees | none |
| §2.1 distributional Euler (DLSz09 (1), (2) p. 1; EPP25 p. 3; DEJ24 (3.1)–(3.2) p. 18) | v = (t x₂², 0), c = e₂ | f = x₂²e₁; image force (x₂ − t)²e₁; difference t(t − 2x₂)e₁, curl 2t ≠ 0 | true | none |
| §2.2 Check on no-slip (repaired) | U = y(1−y)sin(1/y) | U′ ∋ −(1−y)cos(1/y)/y, ∫₀|cos(1/y)|/y = ∞; W^(1,1) profile: χu ∈ W^(1,1)_0 iff U(a) = U(b) = 0 | true | none |
| §2.2 torus Check (DEJ24 Lemma 3.9 p. 25, (3.11) p. 24) | ω = sin y, ∇^⊥ = (−∂₂, ∂₁) | u = (−cos y, 0); scalar vorticity here −sin y | true | N01 |
| §2.3 Yudovich on domains (Zla26 (1.1)–(1.2) p. 1; DEJ24 (3.3)–(3.4) p. 19) | annulus x^⊥/r²; channel; slit disc | Γ = −2π(χ(2) − χ(1)) = 2π; mean of ∇^⊥ψ is 0; ∇^⊥Φ nonzero velocity of w = 0; Zla26 ∇^⊥ = −J∇ | agrees | none |
| §2.4 headline `exists_isSelfAdjoint_stokesOperator` (GS26 (1.1)–(1.3) p. 1) | Ω = ∅; u = ∇^⊥ψ; strip | A = 0 on {0}; (Au,u) = −‖Δψ‖² = −‖∇u‖²; −U″ − G + λU = Gc − G + G − Gc = 0 | true | none |
| §2.4 whole space `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | lemma at the pin | hypothesis ∀v, gradientForm u v = −⟪g, v⟫ gives (u, ℙg) ∈ graph(Δ); ℙf = f iff f ∈ solenoidalLp; generator graph = ν·Δ graph | true | none |
| §2.4 remarks (GS26 Thm 1.1, Rem. 1.2–1.3 p. 3; p. 4; Cor. 1.5 p. 4; Thm 1.6, Cor. 1.7 p. 7) | hypotheses read | C¹ for d ≥ 3, Lipschitz for d = 2; angle π/2; exterior: W^(1,2)_loc ∩ L^∞, p → β, large |λ| | agrees | none |
| §3.1 kinematic condition (CEG26 (1.1c) p. 1, (2.3) p. 4, (2.4) p. 5, pp. 5–6) | translating circle; graph | (c − c)·n = 0; η_t + v₁η_x = v₂; ∂_tF + ∇F·∂_tz = 0 | agrees | none |
| §3.2 vortex sheets (EPP25 p. 4, Thm 1.4 p. 5) | sign(x₂)e₁; sign(x₂)e₂; x₂ sin(x₂⁻²) | ∂₂v₁ = 2δ = [v]₁ν₂; ω = [v]·Jν = −2δ; div = 2δ; ∫₀¹t⁻²|cos t⁻²| = ½∫₁^∞ s^(−1/2)|cos s| = ∞ | true | none |
| §4.1 headline `inner_gsqgKernelVelocity_eq_fourierInv` (Zla25 (1.2)–(1.3) pp. 1–2) | α = 0, 1/2; mode e^(ik·x) | c = (2π)^(−s)A(2,s), s = 2−2α, gives Γ(α)/(π4^(1−α)Γ(1−α)); C_α = 2αc; C₀ = C_(1/2) = 1/(2π); u = −i|k|^(−2+2α)k^⊥e^(ik·x) | true | none |
| §4.1 conventions (KYZ17 p. 2, (1.2) p. 4; DEJ24 (3.11) p. 24, (A.4) p. 42) | disc radius 1/2 at (0,h); sin x₂ | speed (π/4)/(2π·2h) = 1/(16h); KYZ17 integral = −C_α⁻¹ × operator law; (A.4): ψ = −sin x₂, u = (cos x₂, 0) | agrees; source issues | none |
| §4.2 patches (KYZ17 Def. 1.1 p. 4, Def. 1.2, (1.6) p. 5, p. 6; HHM25 (1.5)–(1.6) p. 4, (3.6) p. 17) | disjoint boundaries; disc | per-boundary o(h) equals the union form once h‖u‖ < separation/4; tangential u moves circle by O(h²) | agrees | none |
| §5.1–§5.3 (CEG26 (1.1)–(1.3) pp. 1–2, (2.15) p. 7, (2.21) p. 8, (4.5) p. 25; SZ08 (BC) p. 1, p. 4) | still water both ways; ball; accelerating frame | a = g and −g; P = σ(d−1)/R; Dṽ/Dt = −∇P − ge_d + ge_d; min{1,dist} ≥ dist/max{1,D} | agrees | none |
| §6.1 vorticity functions (WW24 (2.3a) p. 5, p. 6; DdPMW26 (1.4)–(1.5) p. 2) | ψ = −cY − ω₀Y²/2; Couette | velocity (−c − ω₀Y, 0), −Δψ = ω₀; ψ = Y²/2, γ ≡ −1; (u·∇)u = ∇|u|²/2 + γ∇ψ | agrees | none |
| §6.2 Bernoulli (WW24 (2.3b) p. 5, p. 6, p. 8; DdPMW26 (1.3) p. 2) | laminar ψ = c(Y − h); graph crest | Q = c²/2 + gh, Q′ = c²/2; H = −η″/(1+η′²)^(3/2) = 1 at crest of −X²/2; WW24 Q = E − p_atm − gh | agrees | none |
| §6.3 steady waves (WW24 Lemma 2.1 p. 6, (2.7)–(2.8b) p. 7, (2.3a)–(2.3d) p. 5, (2.9)–(2.11) p. 8) | γ ≡ 0 laminar | ψ = λ(Y − h), m = λh, Q = λ²/2 + gh; WW24: m(λ) = −ψ^λ(−h), Q = λ²/2 | agrees | none |
| §6.4 solitary waves (DdPMW26 (1.6)–(1.9) p. 2) | c = d = 1, constant ω | Ψ_S = −x₂ − ωx₂²/2, −Ψ_S″ = ω, C = 1/2, Ψ_S(−1) = 1 − ω/2 = β, m = ω/2 − 1; section (0, d+ε/2) leaves Ψ_S undefined | agrees; domain of Ψ_S | C01 |
| §7.2 Prandtl scaling (IM26 (1.1)–(1.13) pp. 2–3) | v = √εV, ∂_Y = ε^(−1/2)∂_y | second equation ÷ √ε: UV_x + VV_y + P_y/ε = Δ_εV; ε = 0 gives P_y = 0 | agrees | none |
| §7.3 headline `blasiusProfile_spec` (IM26 (1.21)–(1.24) p. 6) | s = x + x₀; g(η) = f(√2η)/√2 | U_x = −U_∞zf″/(2s) = −V_y; UU_x + VU_y = −U_∞²ff″/(2s); νU_yy = U_∞²f‴/s; g‴ + gg″ = 2(f‴ + ff″/2); printed form: U_x + V_y = zf″/(2s) | true; IM26 misprint | none |
| §7.4 Falkner–Skan (IM26b (1.4)–(1.5) p. 6, (1.6), Lemma 1.1 p. 7) | β = 0, 1; F = f(aη̃)/a, a² = (m+1)/2 = 1/(2−β) | m = β/(2−β) iff β = 2m/(m+1); β = 1: η = y, Hiemenz; printed variable: (2−β)F‴ + FF″ + β(1−F′²) = 0 | agrees; IM26b misprint | none |

- Source locators checked against the text: 87, in 15 sources (all but AG13), covering every target of the seeded sample; printed page numbers equal the page markers in each.
- Library declarations opened at the pin: `TauCeti/Analysis/PDE/Incompressible/LinearStokes.lean` (`gradientForm` and six lemmas, `mem_graph_weakLaplacianLp_of_forall_gradientForm_eq`), `StokesSemigroup.lean` (three), `LerayProjection/Basic.lean`, `Solenoidal.lean` (`solenoidalLp`), `Density.lean`, `Sobolev/WeakDeriv/Divergence/Basic.lean`, `Sobolev/LipschitzDomain/Basic.lean`; all 71 library names in the README's code spans exist at the pins.
- Cross-roadmap citations resolved on main: 33 citations of 16 sections in five roadmaps, table below; dependency check output: `depcheck: 34 roadmaps, 132 edges, 0 problem(s)`.
- Automatic checks: all passed, none set aside; outside-folder diff empty.
- Elaboration of `Suggested.lean`: five `declaration uses sorry` warnings and nothing else. The elaborated types of all 13 declarations were compared with the README statements; no binder is lost.
- One-tactic probe (`first | rfl | trivial | simp | infer_instance | norm_num | decide`) on the five theorems: none closes. `gsqgConstant 0 = 1/(2π)` closes by `simp`; it is a README Check, not a declaration.
- Downstream probe: a real-λ form of the L^∞ resolvent estimate, written with `IsStokesPair Ω u (t • u − F)`, `solenoidalClosure volume 2 Ω`, `Set.IsLipschitzDomain` and `eLpNorm`, elaborates with no further instance argument.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence on an open set, solenoidal test fields |
| 1.2 | PDE §1.6 | yes, main | yes | Lipschitz domains, bounded extension operator |
| 1.2 | GeometricMeasureTheory §6.2 | yes, main | yes | divergence theorem for compactly supported C¹ fields on Lipschitz domains |
| 1.2 | EllipticSystemsAndElasticity §2.3 | yes, main | yes | Bogovskiĭ on bounded connected Lipschitz domains, test functions to test fields, k = 0 bound |
| 1.2 | EllipticSystemsAndElasticity §3.1 | yes, main | yes | de Rham in W^(−1,p) for 1 < p < ∞; used with p and p′ exchanged |
| 1.3 | PDE §1.2 | yes, main | yes | W^(k,p)_0 as closure of test functions |
| 1.3 | PDE §1.6 | yes, main | yes | trace on bounded Lipschitz domains |
| 2.1 | IncompressibleFluids Conventions | yes, main | yes | index conventions, classical solutions |
| 2.1 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence |
| 2.2 | IncompressibleFluids §6.1 | yes, main | yes | shear Check, ω = −g′ |
| 2.3 | IncompressibleFluids §6.1 | yes, main | yes | vorticity, Ω = ωJ |
| 2.3 | IncompressibleFluids §6.2 | yes, main | yes | K₂ ⋆ ω bounded, solenoidal, vorticity ω for ω ∈ L¹ ∩ L^∞ |
| 2.3 | IncompressibleFluids §6.5 | yes, main | yes | Yudovich on ℝ² with the same weak identity |
| 2.3 | PDE §1.6 | yes, main | yes | trace, for a Check |
| 2.3 | PDE §3.1 | yes, main | yes | Weyl's lemma, Liouville |
| 2.3 | PDE §4.2 | yes, main | yes | Lax–Milgram for ℓ ∈ H⁻¹(Ω) |
| 2.4 | IncompressibleFluids §1.4 | yes, main | yes | H¹_σ; −ℙΔ = −Δ on H²_σ |
| 2.4 | IncompressibleFluids §2.2 | yes, main | yes | Stokes semigroup, generator νΔ on H²_σ |
| 2.4 | EllipticSystemsAndElasticity §3.1 | yes, main | yes | de Rham, for a Check |
| 2.4 | EllipticSystemsAndElasticity §10.1 | yes, main | yes | Leray's formulation and the pressure |
| 2.4 | PDE §1.2 | yes, main | yes | W^(1,2)_0 |
| 3.1 | IncompressibleFluids Conventions | yes, main | yes | classical solutions |
| 3.2 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence |
| 3.2 | IncompressibleFluids §6.1 | yes, main | yes | vorticity tensor |
| 3.2 | GeometricMeasureTheory §6.2 | yes, main | yes | graph formulas for the normal |
| 3.2 | PDE §1.6 | yes, main | yes | Lipschitz-graph surface measure |
| 4.1 | IncompressibleFluids §6.1 | yes, main | yes | scalar vorticity |
| 4.1 | IncompressibleFluids §6.2 | yes, main | yes | Biot–Savart kernel K₂ |
| 4.1 | RieszPotentialTheory §1.2 | yes, main | yes | transform of \|x\|^(α−n) for 0 < α < n; α = 0 here by a limit, as stated |
| 5.1 | IncompressibleFluids Conventions | yes, main | yes | index conventions |
| 6.1 | IncompressibleFluids §6.1 | yes, main | yes | vorticity, with ψ ↦ −ψ |
| 7.1 | IncompressibleFluids Conventions | yes, main | yes | classical solutions |
| 7.2 | IncompressibleFluids Conventions | yes, main | yes | classical solutions |

Downstream use: GS26 Theorem 1.1 (README Downstream consumers; GS26 p. 3), 6 clauses: bounded Ω → Mathlib `Bornology.IsBounded`; C¹ for d ≥ 3 or Lipschitz for d = 2 → Conventions, `Set.IsLipschitzDomain`, `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`; λ in the sector → §2.4 resolvent problem over ℂ; F ∈ L^∞_σ(Ω; ℂ^d) → §1.2 over ℂ; (u, p) ∈ W^(1,2)_0 × L² solving (1.1) → §2.4, §1.3, PDE §1.2; |λ|‖u‖_∞ ≤ C‖F‖_∞ → `eLpNorm`. The complex operator is named in the module docstring as not statable; the real-λ form elaborates (probe above).

Downstream use: DEJ24 Theorem A.3 (README §2.2 and Downstream consumers; DEJ24 p. 38), 6 clauses: M = 𝕋 × [0,1] → §1.1; ω* = f(x₂), |f′| ≥ C* → §2.2 profile predicates; u tangent to the walls → §1.2; ω transported by u → weak identity of §2.3; ‖ω(t) − ω*‖₂ < ε → `eLpNorm`; flow Φ and its lift → Mathlib `HasDerivAt` with §1.1's periodic lifts.

Downstream use: DdPMW26 problem (1.8) with Theorem 1.1 (README Downstream consumers; DdPMW26 p. 2), 6 clauses: constant vorticity ω → §6.1; domain with bed and free surface → §6.3; −ΔΨ = ω, Ψ = 0 on S, Ψ = β on B → §6.3 with m = −β; Bernoulli condition → §6.2; limit Ψ_S at infinity → §6.4 (see C01); S not a graph → §6.5.

Overlap check: read IncompressibleFluids (main and its open revision), IncompressibleFlows, PlanePotentialFlowAndLift, EllipticSystemsAndElasticity, PDE, GeneralEllipticBoundaryProblems, StokesReciprocity, QuasilinearHyperbolicSystems. The whole-space solenoidal spaces, Biot–Savart law, Yudovich solution and Stokes semigroup are IncompressibleFluids', cited; that roadmap's scope names domains with boundary, no-slip, boundary layers, water waves, patches and sheets as outside it. IncompressibleFlows (open, never a supplier) excludes domains. Flow past a cylinder is PlanePotentialFlowAndLift's and appears here only in a Check. GeneralEllipticBoundaryProblems excludes the Stokes operator on domains. None of the 36 open roadmap heads provided mentions Prandtl, Blasius, water waves, gSQG, vortex sheets, no-slip or solenoidal spaces. Nothing else shared.

Source independence: 12 passages compared side by side with 10 sources (§1.2 and §2.4 with GS26 pp. 3–4, 7; §2.2 with MZ24 p. 2 and DEJ24 p. 38; §3.1 with CEG26 pp. 1, 4–5; §4.2 with KYZ17 p. 5; §6.1 and §6.3 with WW24 pp. 5–8; §6.4 with DdPMW26 p. 2; §7.3 with IM26 p. 6; §7.4 with IM26b pp. 6–7; §2.1 with DLSz09 p. 1), none shared beyond formulas and hypothesis lists the mathematics forces; largest share DEJ24, 20 of 154 locators; contents compared with DEJ24 (§§1–3, Appendix A): independent.

Research link: the layers fix the settings in which Córdoba–Enciso–Grubić (2026), Wahlén–Weber (2024), Dávila–del Pino–Musso–Wheeler (2026), Iyer–Masmoudi (2026), Zlatoš (2025, 2026), Drivas–Elgindi–Jeong (2024), Masmoudi–Zhao (2024) and Geng–Shen (2026) state their main theorems; rests on the README's Downstream consumers and the theorem statements read in those sources.

## Not verifiable

- AG13, Lemma 6.3 (§1.2 and §2.4): cited through GS26, p. 4, which was read and attributes the description of C_(0,σ)(Ω) on bounded Lipschitz domains to it; AG13 itself is recorded as uncertified and was not opened.

## Source issues

- **Misprint** in KYZ17 at the sentence after (1.2), printed p. 4: the source says its kernel integral equals the operator law of p. 2 up to a positive factor; it should be a negative factor, since its ∇^⊥ = (∂₂, −∂₁) and v^⊥ = (v₂, −v₁); affects nothing.
- **Misprint** in IM26 at (1.21)–(1.23), printed p. 6: the source pairs z = y/√(x + x₀) and V = (zf′ − f)/√(x + x₀) with f‴ + ff″ = 0, which is not divergence-free; it should be √(2(x + x₀)) in both places; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), printed pp. 6–7: the source takes the variable y x^((n−1)/2) with f‴ + ff″ + β(1 − f′²) = 0; it should be η = √((n+1)/2) y x^((n−1)/2), or the equation (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.
- **Misprint** in DEJ24 at (3.11), printed p. 24: the source writes u = ∇^⊥(−Δ)^(−α)ω with ∇^⊥ = (−∂₂, ∂₁), which at α = 1 is minus its Euler law (3.3) and opposite to (A.4); it should be u = −∇^⊥(−Δ)^(−α)ω; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary. Its four headline theorems are classical, and it states no theorem of its fifteen research sources of 2008–2026 (README lines 13–14 and 1290–1298); the planned consumers it names are not yet roadmaps.
