# Review of FluidInterfacesAndBoundaryLayersDictionary (pull request #6530 at 47e21b7)

**Verdict:** needs changes

**Summary.** Needs changes, with two findings. First, `dirichletForm` in §2.4 and `Suggested.lean` restates Tau Ceti's `TauCeti.SolenoidalW1p.gradientForm`, which already has the bound and the symmetry that §2.4 still lists as work. Second, a Check in §2.2 says that every continuous profile vanishing at the walls satisfies the no-slip condition of §1.3; this fails for continuous profiles outside W^(1,1). There are also two small corrections and one format note, none blocking. One scope fact is left for the human reviewers.

## R01 (P2) — `dirichletForm` restates Tau Ceti's `TauCeti.SolenoidalW1p.gradientForm volume`, so §2.4 asks for a form, with its bound and symmetry, that the pin already has

As written, §2.4 has an implementer build a second gradient form and prove it bounded before `ContinuousLinearMap.closedFormOperator` can use it. That operator takes a bounded form `V →L⋆[𝕜] V →L[𝕜] 𝕜` (`TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic.lean`, line 159), and §2.4 (line 502) defines `dirichletForm` as a bare integral, adding "It is bounded and Hermitian" as a claim still to prove.

Tau Ceti already has this form at the pin: `TauCeti.SolenoidalW1p.gradientForm μ : SolenoidalW1p E 2 μ →L[ℝ] StrongDual ℝ (SolenoidalW1p E 2 μ)` (`TauCeti/Analysis/PDE/Incompressible/LinearStokes.lean`, line 219). Its lemma `gradientForm_apply_apply` (line 224) is the integral of `Suggested.lean` line 118 word for word. The same file has `gradientForm_comm` (line 235), `gradientForm_self_nonneg` (line 240), `gradientForm_apply_self` (line 230), `norm_weakFDerivL_sq_le_gradientForm` (line 267) and `norm_gradientForm_apply_le` (line 278). I took a copy of `Suggested.lean`, added the import `TauCeti.Analysis.PDE.Incompressible.LinearStokes`, and this elaborated:

```lean
example (u v : TauCeti.SolenoidalW1p E 2 (volume : Measure E)) :
    dirichletForm u v = TauCeti.SolenoidalW1p.gradientForm volume u v := by
  simp [dirichletForm]
```

The smallest change:
- delete `dirichletForm`;
- in `IsStokesPair` (line 128), write `TauCeti.SolenoidalW1p.gradientForm volume w v` and import that module;
- in §2.4, cite `gradientForm` restricted to `stokesFormSpace Ω`, together with `gradientForm_comm` and `gradientForm_self_nonneg`, instead of defining q;
- list these names on the *Needs:* line of §2.4 and under From Tau Ceti.

## R02 (P2) — The Check in §2.2 that a continuous profile satisfies no-slip at fixed walls exactly when U(a) = U(b) = 0 is false for the condition §1.3 defines

A reader uses this Check to test §1.3 on shears, and here it accepts fields that the definition rejects. The Check (lines 388–389) reads "a continuous profile satisfies no-slip at fixed walls (§1.3) exactly when U(a) = U(b) = 0". §1.3 requires u ∈ W^(1,1)_loc and χu ∈ W^(1,1)_0(Ω)^d for every χ ∈ C_c^∞(ℝ^d).

Counterexample on [0, 1]: U(y) = y(1 − y) sin(1/y) with U(0) = 0. This U is continuous with U(0) = U(1) = 0. But U′ contains the term −(1 − y)cos(1/y)/y, and ∫₀^δ |cos(1/y)|/y dy = ∫_(1/δ)^∞ |cos t|/t dt = ∞. So χu ∉ W^(1,1)(Ω) for any χ equal to 1 near a point of the lower wall, and the condition fails.

The smallest change: "a profile in W^(1,1)(a, b) satisfies no-slip at fixed walls exactly when U(a) = U(b) = 0, and a continuous profile satisfies the pointwise form exactly then". Both directions hold with the trace of PDE §1.6.

## C01 — The whole-space route of §2.4 re-derives a pinned Tau Ceti lemma instead of citing it

The route (line 585) proves the forward direction of `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` by "testing Δu = f against the Leray decomposition of an arbitrary test field". That step is already the lemma `TauCeti.SolenoidalW1p.mem_graph_weakLaplacianLp_of_forall_gradientForm_eq` (`TauCeti/Analysis/PDE/Incompressible/LinearStokes.lean`, line 732). From ∫ ∇u : ∇v = −(g, v) for every v ∈ H¹_σ, it gives (u, ℙg) in the graph of `weakLaplacianLp`. Adding `TauCeti.lerayProjection_eq_self_iff` (ℙf = f on L²_σ) and `TauCeti.mem_graph_generator_stokesSemigroup_iff` gives the forward direction. Cite the three in the route and under From Tau Ceti. The converse remains the integration by parts.

## C02 — The description's dependency paragraph names no roadmap, although the README cites five suppliers on main

The paragraph "Dependencies (the roadmaps the README cites by name and section, …)" is followed by no list. The sentence before it ends in a colon with nothing after it. The claim that "everything else named in the README is a consumer" also misdescribes GeneralEllipticBoundaryProblems and PlanePotentialFlowAndLift: the README names them only as boundaries (lines 1288 and 1296). One version that would be right:

"Dependencies, all on main: IncompressibleFluids (Conventions, §§1.1, 1.4, 2.2, 6.1, 6.2, 6.5), PDE (§§1.2, 1.6, 3.1, 4.2), EllipticSystemsAndElasticity (§§2.3, 3.1, 10.1), GeometricMeasureTheory (§6.2) and RieszPotentialTheory (§1.2)."

## N01 — The docstring of `blasiusProfile_spec` (line 229) cites "Iyer–Masmoudi (2020), (1.21)–(1.23)" with no page

The README cites the same source as IM26, p. 6. Using that key and page in the docstring would let a reader match the two.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.1 periodic slabs (DEJ24 Thm 1.1 p. 3; MZ24 (1.1) p. 1) | lattice 2πℤ²; channel | DEJ24: M = T × [0,1], T = ℝ/2πℤ; MZ24: period 2π; dual lattice (2π)⁻¹ℤ², as README | agrees | none |
| §1.2 headline `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | Ω = ∅; d = 0; d = 1, Ω = (0,1) | both sides {0}; d = 1: u = c with c(φ(1) − φ(0)) = 0 forces c = 0 | true | none |
| §1.2 Checks: slit disc; L^∞_σ ≠ C_(0,σ) | u = ∇^⊥η(\|x\|), φ = ρ(r)θ; u = 1_(r<1/2)x^⊥ | ∫u·∇φ = 2π∫ρη′ ≠ 0, while test fields give 0; jump 1/2 gives L^∞ distance ≥ 1/4 | true | none |
| §2.2 Check, lines 388–389 | U(y) = y(1−y)sin(1/y) on [0,1] | U(0) = U(1) = 0, U continuous; ∫₀^δ\|U′\| = ∞, so χu ∉ W^(1,1) and §1.3 fails | false as written | R02 |
| §2.3 Yudovich on domains (Zla26 (1.1)–(1.2) p. 1; DEJ24 (3.3)–(3.4) p. 19) | annulus x^⊥/\|x\|²; channel | circulation 2π; Zla26 ∇^⊥ = (∂₂, −∂₁), DEJ24 (−∂₂, ∂₁), ψ = 0 on walls; sign table matches | agrees | none |
| §2.4 headline `exists_isSelfAdjoint_stokesOperator` | Ω = ∅; strip; u = ∇^⊥ψ | Ω = ∅: A = 0 on {0}; strip U solves −U″ − G + λU = 0, U(0) = U(1) = 0; (Au,u) = −‖Δψ‖² | true | R01 |
| §2.4 `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | probe against LinearStokes | `dirichletForm` = `gradientForm volume` by simp; (→) by `mem_graph_weakLaplacianLp_of_forall_gradientForm_eq` with ℙf = f | true | R01, C01 |
| §3.1 kinematic condition (CEG26 (1.1c) p. 1, (2.3) p. 4, (2.4) p. 5, pp. 5–6) | Lagrangian z_t = v; corners | (z_t − v)·(∂_αz)^⊥ = 0 as (1.1c), (2.3); zero tangential speed; C^(1,λ) away from finitely many corners | agrees | none |
| §3.2 vortex sheets (EPP25 pp. 3–5; DLSz09 (1), (2) p. 1) | u = sgn(x₂)e₁; u = sgn(x₂)e₂ | curl = −2δ(x₂); div = 2δ(x₂); weak solution p. 3, sheet p. 4, Thm 1.4 p. 5 as cited | agrees | none |
| §4.1 headline `inner_gsqgKernelVelocity_eq_fourierInv` | α = 0, 1/2; torus mode e^(ik·x) | C_α = 2αc, c = Γ(α)/(π4^(1−α)Γ(1−α)); C₀ = C_(1/2) = 1/(2π); u = −i\|k\|^(−2+2α)k^⊥e^(ik·x) | true | none |
| §4.1 conventions (Zla25 (1.2)–(1.3) pp. 1–2; KYZ17 p. 2, (1.2) p. 4; DEJ24 (3.11) p. 24) | disc of radius 1/2 at (0, h) | half-plane speed (π/4)/(4πh) = 1/(16h); KYZ17 factor negative; DEJ24 (3.11) at α = 1 is −(3.3) | agrees; source issues | none |
| §4.2 patch solutions (KYZ17 Def 1.1 p. 4, Def 1.2 and (1.6) p. 5, p. 6; Zla25 p. 2) | per-boundary vs union o(h); nested patches | per-boundary Hausdorff condition equals (1.6)'s union form for disjoint compact boundaries; hole with θ₂ = −θ₁ | agrees | none |
| §5.1 water waves (CEG26 (1.1a)–(1.3) pp. 1–2; SZ08 (BC) p. 1, p. 4) | still water; resting ball | −∂_nP = g at rest, −g upside down; SZ08 p = ε²κ, N outward, κ = tr Π; ball P = σ(d−1)/R | agrees | none |
| §5.2 Taylor coefficient (CEG26 after (2.15) p. 7, (2.21) p. 8, (4.5) p. 25) | corner; still water | σ = −∂_nP; σ ≈ \|z − z*\| near the corner by Hopf (p. 8); σ = g for still water | agrees | none |
| §6.1 vorticity functions (WW24 (2.3a) p. 5, p. 6; DdPMW26 (1.1)–(1.5) pp. 1–2) | ψ = −cY − ω₀Y²/2; Couette | velocity (−c − ω₀Y, 0), −Δψ = ω₀; Couette ψ = Y²/2, γ ≡ −1; DdPMW26's ∇^⊥Ψ is −∇^⊥Ψ here | agrees | none |
| §6.2 Bernoulli condition (WW24 (2.3b) p. 5, p. 6; DdPMW26 (1.3) p. 2) | laminar ψ = c(Y − h); graph η | Q = c²/2 + gh; H = div n = −η″/(1+η′²)^(3/2); WW24 Q = E − p_atm − gh | agrees | none |
| §6.4 solitary waves (DdPMW26 (1.3)–(1.9) p. 2; WW24 (2.7)–(2.11) pp. 7–8) | Ψ_S = −cx₂ − ωx₂²/2 | −Ψ_S″ = ω; C = c²/2; β = 1 − ω/2, m = ω/2 − 1; WW24 Q = λ²/2 | agrees | none |
| §7.2 Prandtl scaling (IM26 (1.1)–(1.13) pp. 2–3) | y = √ν Y, v = √ν V | order ν⁰: UU_x + VU_Y − U_YY = −p_x, ∂_Y p = 0; matches (1.12)–(1.13) with x₀ = 0 | agrees | none |
| §7.3 headline `blasiusProfile_spec` (IM26 (1.21)–(1.24) p. 6) | f(η) = η; s = x + x₀ | U_x = −U_∞zf″/(2s) = −V_y; UU_x + VU_y = −U_∞²ff″/(2s), νU_yy = U_∞²f‴/s; f = η: uniform flow | true; IM26 misprint | none |
| §7.4 Falkner–Skan (IM26b (1.4)–(1.6), Lemma 1.1 pp. 6–7) | β = 0; −0.2 < β < 0 | a²(f‴ + ff″) + m(1 − f′²) = 0, a² = (m+1)/2, m = β/(2−β); printed η gives (2−β)f‴ | agrees; IM26b misprint | none |

- Source locators checked against the text: 72, in all 15 sources of the sample (DEJ24 11, CEG26 13, GS26 9, KYZ17 7, WW24 5, and 3 or fewer in each of the rest). Printed pages equal PDF pages.
- Library declarations opened at the pin:
  - `TauCeti/Analysis/PDE/Incompressible/LinearStokes.lean`, lines 219, 224, 230, 235, 240, 267, 278, 732, 847
  - `ClosedForm/Basic.lean` 159; `Resolvent/Basic.lean` 141; `StokesSemigroup.lean` 103, 170
  - `Density.lean` 79; `LerayProjection/Basic.lean` 104; `LipschitzDomain/ContDiff.lean` 152
  - `Yudovich.lean` 80; `DirichletProblem.lean` 640
  - Mathlib `Liouville.lean` 52
- Cross-roadmap citations resolved: 33 citations of 16 sections in five roadmaps on main. All exist and state what is used.
- Automatic checks: all passed, none set aside. Outside-folder diff: empty.
- Elaboration of `Suggested.lean`: the only warnings are five `declaration uses 'sorry'`. `#check @` of all 14 declarations matches the README statements; no binder is lost.
- One-tactic probe (`first | rfl | simp | infer_instance | trivial | norm_num`) on the five theorems: none closes.
- Probes: `dirichletForm u v = gradientForm volume u v` closes by `simp`; `gsqgConstant 0 = 1/(2π)` closes by `simp`. The second is a README Check, not a Lean declaration.
- Wording: every README section and Lean docstring was compared with the 15 source texts. The longest shared run of words outside the References is 8 words.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence, `TauCeti.IsSolenoidalOn` |
| 1.2 | PDE §1.6 | yes, main | yes | Lipschitz domains, extension operator |
| 1.2 | GeometricMeasureTheory §6.2 | yes, main | yes | divergence theorem on bounded Lipschitz domains (first Check) |
| 1.2 | EllipticSystemsAndElasticity §2.3 | yes, main | yes | Bogovskiĭ on bounded connected Lipschitz domains, W^(1,p) bound |
| 1.2 | EllipticSystemsAndElasticity §3.1 | yes, main | yes | de Rham in W^(−1,p); used at p′, covered |
| 1.3 | PDE §1.2 | yes, main | yes | W^(1,p)_0 as closure, `TauCeti.W1p0` |
| 1.3 | PDE §1.6 | yes, main | yes | trace with kernel W^(1,p)_0 |
| 2.1 | IncompressibleFluids Conventions | yes, main | yes | index conventions |
| 2.1 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence |
| 2.2 | IncompressibleFluids §6.1 | yes, main | yes | shear Check, ω = −g′ |
| 2.3 | IncompressibleFluids §6.1 | yes, main | yes | vorticity |
| 2.3 | IncompressibleFluids §6.2 | yes, main | yes | Biot–Savart kernel |
| 2.3 | IncompressibleFluids §6.5 | yes, main | yes | Yudovich solution on ℝ² |
| 2.3 | PDE §1.6 | yes, main | yes | traces, for a Check |
| 2.3 | PDE §3.1 | yes, main | yes | Weyl's lemma, Liouville |
| 2.3 | PDE §4.2 | yes, main | yes | weak Dirichlet problem |
| 2.4 | IncompressibleFluids §1.4 | yes, main | yes | H¹_σ; −ℙΔ = −Δ on H²_σ |
| 2.4 | IncompressibleFluids §2.2 | yes, main | yes | Stokes semigroup, generator νΔ on H²_σ |
| 2.4 | EllipticSystemsAndElasticity §3.1 | yes, main | yes | de Rham, for a Check |
| 2.4 | EllipticSystemsAndElasticity §10.1 | yes, main | yes | Leray formulation with pressure, for a Check |
| 2.4 | PDE §1.2 | yes, main | yes | W^(1,2)_0 |
| 3.1 | IncompressibleFluids Conventions | yes, main | yes | classical solutions |
| 3.2 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence |
| 3.2 | IncompressibleFluids §6.1 | yes, main | yes | vorticity tensor |
| 3.2 | GeometricMeasureTheory §6.2 | yes, main | yes | divergence theorem, graph formulas |
| 3.2 | PDE §1.6 | yes, main | yes | Lipschitz-graph surface measure |
| 4.1 | IncompressibleFluids §6.1 | yes, main | yes | scalar vorticity |
| 4.1 | IncompressibleFluids §6.2 | yes, main | yes | Biot–Savart law, α = 0 |
| 4.1 | RieszPotentialTheory §1.2 | yes, main | yes | Riesz kernel transform for s < n; α = 0 by a limit, as stated |
| 5.1 | IncompressibleFluids Conventions | yes, main | yes | index conventions |
| 6.1 | IncompressibleFluids §6.1 | yes, main | yes | vorticity, with ψ ↦ −ψ |
| 7.1 | IncompressibleFluids Conventions | yes, main | yes | classical solutions |
| 7.2 | IncompressibleFluids Conventions | yes, main | yes | classical solutions |

Downstream use: GS26 Theorem 1.1 (README Downstream consumers; GS26 p. 3), 6 clauses:
- bounded Ω ⊆ ℝ^d → Mathlib `Bornology.IsBounded`;
- C¹ boundary for d ≥ 3, Lipschitz for d = 2 → Conventions, `Set.IsLipschitzDomain`, `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`;
- λ ∈ ℂ with |arg λ| < π − θ → §2.4 resolvent problem with 𝕜 = ℂ, `Complex.arg`;
- F ∈ L^∞_σ(Ω; ℂ^d) → §1.2, over ℂ componentwise;
- (u, p) ∈ W^(1,2)_0 × L² solving −Δu + ∇p + λu = F, div u = 0 → §2.4, §1.3, PDE §1.2;
- |λ|‖u‖_∞ ≤ C(d, θ, Ω)‖F‖_∞ → `eLpNorm`.

The operator form over ℂ is the complex Stokes operator, which the docstring names as not statable.

Downstream use: DEJ24 Theorem A.3 (README §2.2 names it; DEJ24 p. 38), 6 clauses:
- M = (ℝ/2πℤ) × [0,1] → §1.1;
- ω* = f(x₂) with |f′| ≥ C* → §2.2 profile predicates, or Mathlib `deriv` directly;
- u tangent to the walls → §1.2;
- ω transported by u → the weak transport identity of §2.3;
- ‖ω(t) − ω*‖_(L²) < ε for all t → `eLpNorm`;
- Lagrangian flow Φ and its lift to ℝ × [0,1] → a hypothesis ∂_tΦ = u(t, Φ) stated with `HasDerivAt`, and §1.1's periodic lifts.

Overlap check: read IncompressibleFluids, IncompressibleFlows, PlanePotentialFlowAndLift, EllipticSystemsAndElasticity, PDE, GeneralEllipticBoundaryProblems, StokesReciprocity, QuasilinearHyperbolicSystems.
- The whole-space solenoidal spaces, Biot–Savart law, Yudovich solution and Stokes semigroup belong to IncompressibleFluids and are cited.
- IncompressibleFlows (open, outside the merge order, never a supplier) also plans weak Euler solutions on the torus and the whole space. It plans nothing on domains; this roadmap owns the open-set form.
- Flow past a disc belongs to PlanePotentialFlowAndLift and appears here only in a Check.
- The stationary Stokes system on smooth domains belongs to GeneralEllipticBoundaryProblems, which excludes the Stokes operator on domains.
- Nothing else is shared.

Source independence: every README section and the Lean docstrings were compared with all 15 cached sources by longest shared run of words. Six passages were also read side by side: §3.1 with CEG26 p. 1, §4.2 with KYZ17 pp. 4–5, §6.1 with WW24 p. 5, §6.2 with WW24 pp. 5–6, §7.1 with IM26 p. 3, §7.3 with IM26 p. 6. The longest shared run outside the References is 8 words, a phrase the mathematics forces. Largest share: DEJ24, 20 of 154 source citations. Contents compared with DEJ24 (§§1–3, Appendix A): independent.

Research link: the layers fix the settings in which Córdoba–Enciso–Grubić 2026 (angled crests), Wahlén–Weber 2024 and Dávila–del Pino–Musso–Wheeler 2026 (steady and overhanging waves), Iyer–Masmoudi 2026 (Prandtl), Zlatoš 2025–26 (gSQG, Euler on domains), Masmoudi–Zhao 2024 and Geng–Shen 2026 (L^∞ Stokes) state their main theorems. Rests on README Downstream consumers and the theorems read in those sources.

depcheck: 33 roadmaps, 127 edges, 0 problem(s)

## Not verifiable

- AG13, Lemma 6.3 (§1.2 line 222, §2.4): the README cites it through GS26 p. 4, which I read and which says so. AG13 itself is not in the sources cache and was not opened.

## Source issues

- **Misprint** in KYZ17 at (1.2) and the sentence after it, printed p. 4: the source says its kernel integral is the operator law of p. 2 up to a positive factor; it should be a negative factor, since ∇^⊥ = (∂₂, −∂₁) gives −2αc times the integral; affects nothing.
- **Misprint** in IM26 at (1.21)–(1.23), printed p. 6: the source pairs z = y/√(x + x₀) and V = (zf′ − f)/√(x + x₀) with f‴ + ff″ = 0 and omits f(0) = 0, so U_x + V_y ≠ 0; it should be √(2(x + x₀)) in both places, with f(0) = 0; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), printed pp. 6–7: the source takes η = y/x^((1−n)/2) with f‴ + ff″ + β(1 − f′²) = 0, which then reads (2 − β)f‴ + ff″ + β(1 − f′²) = 0; it should be η = √((n+1)/2) y x^((n−1)/2); affects nothing.
- **Misprint** in DEJ24 at (3.11), printed p. 24: the source writes u = ∇^⊥(−Δ)^(−α)ω with its ∇^⊥ = (−∂₂, ∂₁), calling α = 1 Euler, but this is minus its Euler law (3.3) and opposite to (A.4); it should be u = −∇^⊥(−Δ)^(−α)ω; affects nothing.

## For the human reviewers

- Scope: the four headline theorems are classical (solenoidal spaces on Lipschitz domains, the form Stokes operator, the gSQG kernel constant, the Blasius equation). The README states no theorem of its 2024–2026 sources (lines 13–14, 1267).
