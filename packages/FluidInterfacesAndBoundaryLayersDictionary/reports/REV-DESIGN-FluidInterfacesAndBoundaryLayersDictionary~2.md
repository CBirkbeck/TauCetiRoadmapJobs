<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35230#issuecomment-7740625867 -->
Review (claude) of d0d3cb8

Verdict: accepted

**Source independence:** 9 passages compared with 8 sources this round (KYZ17 Definitions 1.1–1.2, CEG26 after (2.15) and p. 8, IM26 (1.21)–(1.23), WW24 pp. 6 and 8, DEJ24 Lemma 3.9, MZ24 hypothesis 2, EPP25 p. 4, SZ08 p. 4), beside the 26 of the first round, none shared beyond formulas and definitions that can be written one way; largest share CEG26, 17 of about 100 locators; contents compared with CEG26 (introduction, preliminaries, energy estimate, local existence, singularity formation, Dirichlet-to-Neumann map): independent.

**Research link:** The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers paragraph and the texts read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: all five findings of the first round are repaired, the repaired and added passages recompute correctly, and I found no false statement, missing hypothesis or unowned prerequisite in them or in the sampled targets. The suppliers are all on main and state what is used, and the dependency check shows no upward or cyclic edge. There are two small corrections (a citation of a theorem its own source retracts, and a resolvent bullet that is not well posed for one of its spaces) and three format notes, none blocking.

## C01 — Sections 1.1 and 2.2 cite DEJ24's Theorem 1.1 and Theorem 2.10 without saying that the source itself withdraws Theorem 1.1.

A reader sent to DEJ24 by the channel sentence of 1.1 (line 141) or the shear sentence of 2.2 (lines 329–330), and told by the Downstream consumers paragraph that later roadmaps will state "twisting for two-dimensional Euler flows on domains", would take Theorem 1.1 as a result to state. The version cited (arXiv v3) ends with an appendix headed as a correction (p. 37): it gives a counterexample to the bound on the first flow component claimed in Theorem 1.1 and in Theorem 2.5 (Theorem A.1, p. 37, DEJ24 lines 1360–1380) and replaces them by Theorem A.3 (p. 38, DEJ24 line 1423), which assumes the transported vorticity stays close to a monotone profile. The README uses these locators only for the setting (the channel, a shear on it), so nothing it states is affected; `sources.toml` already records the appendix in the entry's version note.

The smallest change: add to one of the two sentences a clause such as "cited for the setting only; DEJ24's Appendix A corrects Theorem 1.1, and Theorem A.3, p. 38, is the statement to consume", in the way 7.3 and 7.4 already record the misprints of IM26 and IM26b.

## C02 — The last API bullet of 2.4 speaks of (λ − A)⁻¹ mapping X into X for a space X that need not lie in the domain of that resolvent.

The bullet (lines 513–515) is stated for the part A_X on every bounded open Ω and every X of the list, which includes L^∞_σ(Ω). The resolvent (λ − A)⁻¹ acts on L²_σ(Ω), and the README's own slit-disc Check of 1.2 gives a bounded Ω with a field in L^∞_σ(Ω) and in no L^p_σ(Ω), p < ∞, so there X is not contained in L²_σ(Ω) and "maps X into X" has no meaning. Read as "maps X ∩ L²_σ(Ω) into X", the conclusion would fail on that Ω: the range of λ − A_X lies in X ∩ L²_σ(Ω), a proper subspace of X, so λ is not in the resolvent set of A_X. The definition paragraph just above (lines 482–483) already notes that the domain lies in L^∞_σ ∩ L²_σ and that this is L^∞_σ on bounded connected Lipschitz domains.

The smallest change: begin the second half of the bullet with "if X ⊆ L²_σ(Ω) (every case except L^∞_σ(Ω) on a non-Lipschitz Ω) and (λ − A)⁻¹ maps X into X, then …". On the slit disc the bullet then asserts nothing for L^∞_σ, and on Lipschitz domains it is unchanged. The first half (closedness of A_X) is correct as written: convergence in X implies convergence in L², and A is closed.

## N01 — In 3.1 (line 575) the kinematic condition is asked "at almost every α, that is at regular points". The two are not the same for a Lipschitz injective parametrization whose derivative vanishes on a set of positive measure (in one variable, α ↦ |[0, α] ∖ C| for a fat Cantor set C), and the normal exists only at regular points; "at regular points" alone says what is meant.

## N02 — The API bullet of 2.2 (line 347) writes "profiles U and U′" for two profiles, while U′ is the derivative everywhere else in the section; "U and W" would avoid the clash.

## N03 — The route of the jump formula in 3.2 takes the graph formulas for normal and surface measure from GeometricMeasureTheory §6.2, which states them inside a boundary chart of a bounded Lipschitz domain. PDE §1.6 states the surface measure of a Lipschitz graph over an arbitrary open set directly; naming it beside §6.2 on the *Needs:* line would give the chart computation its exact provider.

## Questions for the author

- DEJ24's correction appendix names Theorems 1.1, 2.5 and 2.2 and lists the results whose proofs are unaltered (Theorems 3.2, 3.6, 3.8, 3.10, 3.13); it does not mention Theorem 2.10, which the body derives from Theorem 2.5. I could not tell from the text whether Theorem 2.10 stands. Does the published correction settle it? (This bears only on what a consumer may state; 2.2 uses the locator for the setting.)

## Verified sound

**The first round's findings, one by one.**

| first-round remark | repaired passage (design README) | status |
| --- | --- | --- |
| R01, 2.2 "uniformly monotone" admitted non-monotone profiles | "U locally Lipschitz on I and, for some c₀ > 0, either U′ ≥ c₀ almost everywhere on I (uniformly increasing) or U′ ≤ −c₀ almost everywhere on I (uniformly decreasing)", with the Check on U = \|y\| | repaired |
| R02, 4.1 invariance bullet false off the plane | "The plane laws commute with translations and rotations …, the torus law with translations and with the rotations R that preserve Λ, and the half-plane law with horizontal translations only", with the witness 1/(16h) | repaired |
| R03, 4.2 regularity class pointwise in time | "A patch solution on I is of class C^(m,γ) (resp. H^m) if for each k the norm of Ω_k(t) is bounded on every compact subinterval of I, not only finite at each time", the norm being that of the constant-speed parametrization | repaired |
| R04, 5.3 last Check false without corners | "If every S(t), t ∈ I, has diameter at most D and at least one corner, … Without corners a ≥ c′ dist(z, ∅) = +∞ fails for every c′ > 0" | repaired |
| R05, 3.2 jump formula without integrable gradient | "its pointwise gradient on U ∖ Σ lies in L¹_loc(U), the restriction of v to each side has a limit v^± at every point of Σ", with a cut-off route and the negative Check | repaired |
| C01, DEJ24 labels in 2.2 | Theorem 2.10 and Remark 2.12 on the channel sentence, Lemma 3.9 on the torus; witness (−cos x₂, 0) with vorticity −sin x₂ | repaired |
| C02, range of IM26b Lemma 1.1 | "for β_* < β < 0 with some β_* < 0; IM26b fixes −0.2 < β < 0 in (1.4), p. 6" | repaired |
| C03, X_σ convention at p = ∞ | "for 1 ≤ p < ∞, L^p_σ(Ω) denotes the closure … The exception is p = ∞" | repaired |
| C04, remarks "cited" without citation | "a classical theorem, not used here" in 2.3, 6.1 and 7.3; 2.3 restricted to ℝ², the channel and bounded connected Lipschitz domains, with the slit-disc Check | repaired |
| C05, stream-function Check of 1.2 | "ψ ∈ C² of the closure of a bounded C¹ domain" | repaired |
| N01–N03 | Check-only uses marked on the *Needs:* lines of 2.1, 2.3, 5.3, 7.3; Dependencies of Layers 2–4 name this roadmap's sections; 7.4 remark in m; 2.4 "linear relation" | repaired |

The repaired patterns were searched for in the rest of the text: invariance claims (2.1, 4.2, 5.1, 6.3, 6.5: each now names the transformations that preserve the setting), classes pointwise against uniform in time (5.3 asks one constant for all t; 2.3 asks L^∞ in time), "cited" remarks without a locator (none left), and Checks using later sections (all marked).

**Dependency check.** Output:

```
candidate: FluidInterfacesAndBoundaryLayersDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 32 roadmaps, 121 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The five supplier roadmaps (IncompressibleFluids, PDE, EllipticSystemsAndElasticity, GeometricMeasureTheory, RieszPotentialTheory) are on main; none is on the list of roadmaps never to be cited; the design declares no supplier gap and no supplier addition, and I found no "must provide" wording.

**Supplier citations of the changed sections** (opened on main this round).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 (slit-disc Check, uniqueness remark) | PDE §1.6 | yes | yes | bounded trace W^(1,p)(Ω) → Lᵖ(∂Ω) for 1 ≤ p < ∞ on bounded Lipschitz domains with kernel W^(1,p)_0; the upper half-disc is such a domain |
| 2.3 (slit-disc Check, stream function) | PDE §4.2 | yes | yes | Lax–Milgram for ℓ ∈ H⁻¹(Ω) through `IsCoercive.solutionOfFunctional`; Poisson problem on every open set inside a ball |
| 3.2 (jump formula route) | GeometricMeasureTheory §6.2 | yes | yes | graph normal (−1, ∇γ)/√(1 + ‖∇γ‖²) and the classical graph formulas, in a boundary chart; see N03 |
| 1.2 (first and fifth Checks) | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem for compactly supported C¹ fields on bounded Lipschitz domains |
| 2.2, 3.2 | IncompressibleFluids §6.1 | yes | yes | vorticity tensor, planar identification, shear Check ω = −g′ (unchanged since the first round) |
| 2.3, 4.1 | IncompressibleFluids §6.2, §6.5 | yes | yes | K₂ ⋆ ω for ω ∈ L¹ ∩ L^∞; Yudovich weak form on ℝ² |
| 4.1 | RieszPotentialTheory §1.2 | yes | yes | 𝓕(A(n, s)\|x\|^(s−n)) = \|ξ\|^(−s), used with n = 2, s = 2 − 2α |
| 2.4 | PDE §1.2; EllipticSystemsAndElasticity §3.1, §10.1; IncompressibleFluids §1.4, §2.2 | yes | yes | as in the first round's table; sections unchanged on main |

IncompressibleFluids' Scope and ownership on main still lists domains with boundary and no-slip, the periodic setting, free boundaries and water waves, vortex patches and vortex sheets as outside it.

**Library names at the pins** (opened this round): Mathlib `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`; it asks integrability of the three products and differentiability on the supports, which a C¹ compactly supported product satisfies), `iteratedDeriv` (`Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean`), `HolderWith` (`Mathlib/Topology/MetricSpace/Holder.lean`), `AddCircle.fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`), `UnitAddTorus.mFourierCoeff` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`), `Metric.hausdorffDist` (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean`), `IsZLattice` (`Mathlib/Algebra/Module/ZLattice/Basic.lean`); Tau Ceti `TauCeti.solenoidalLp` (`Analysis/PDE/Incompressible/Solenoidal.lean`), `Orientation.IsYudovichSolution` (`Analysis/PDE/Incompressible/Yudovich.lean`), `TauCeti.stokesSemigroup` (`Analysis/PDE/Incompressible/StokesSemigroup.lean`), `IsCoercive.solutionOfFunctional` (`Analysis/Variational/QuadraticEnergy.lean`), `TauCeti.Semigroups.IsMDissipative.yosidaLimitSemigroup` (`Analysis/Semigroups/Generation/LumerPhillips.lean`), `TauCeti.IsJordanCurve`, `Set.IsLipschitzDomain`, `ContinuousLinearMap.closedFormOperator`, `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`. The other 20 names were opened in the first round and are untouched by the repair. The README attributes no backticked name to this roadmap.

**Adversarial table** (values recomputed this round: every changed or added passage, the four summary statements, the sampled targets).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2 uniformly monotone | U = y; U = \|y\| on (−1, 1); U = y³ | U′ = 1 ≥ 1; U′ = −1 then +1, neither one-signed bound holds, U(−½) = U(½); U′(0) = 0 so no c₀ | first passes, others fail, as they should | none |
| 2.2 strict monotonicity from uniform | x < y in I | U(y) − U(x) = ∫ₓʸ U′ ≥ c₀(y − x) > 0 | holds | none |
| 2.2 torus Check | ω = sin y under u = ∇^⊥(−Δ)^(−a)ω, ∇^⊥ = (−∂₂, ∂₁) | (−Δ)^(−a) sin y = sin y; u = (−cos y, 0); curl here = −∂₂(−cos x₂) = −sin x₂; extrema of −cos at 0 and π | holds | none |
| 4.1 invariance bullet | half-plane, α = 0, disc radius ½ at height h | own disc contributes 0 at its centre; image has circulation −π/4 at distance 2h: speed (π/4)/(2π·2h) = 1/(16h); h = 1, 2 give 1/16, 1/32 | holds | none |
| 4.1 constant (summary 2) | n = 2, s = 2 − 2α | c = (2π)^(−s)Γ(α)/(π^(1−s)Γ(1 − α)) = 4^(α−1)Γ(α)/(πΓ(1 − α)); −J∇(c\|x\|^(−2α)) = 2αc x^⊥\|x\|^(−2−2α); C_α = 4^αΓ(1 + α)/(2πΓ(1 − α)); C₀ = 1/(2π); C_(1/2) = 2·½/(2π) = 1/(2π) | holds | none |
| 4.1 symbols | plane; torus mode e^(ik·x) | \|ξ\|·\|ξ\|^(−2+2α) integrable at 0 in ℝ² iff α > −½; u = −i\|k\|^(−2+2α)k^⊥e^(ik·x), k·k^⊥ = 0; symbol bounded at infinity iff α ≤ ½ | holds | none |
| 4.1 sign Check | their law u′(θ) = −u(θ) = u(−θ) | ∂_t(−θ) + u(−θ)·∇(−θ) = −(∂_tθ + u′(θ)·∇θ) | holds | none |
| 4.2 norms | z and z(· + c); circle z = c + R(cos s, sin s) | sup\|z^(j)\|, Hölder constant and \|ẑ(n)\| unchanged by a shift; \|z′\| = R = 2πR/2π; all norms constant in t | class contains stationary discs; well defined | none |
| 4.2 class against KYZ17 | boundaries H³ at each time, norms unbounded on [0, T′] | excluded by "bounded on every compact subinterval", as in Definition 1.2 | classes agree | none |
| 5.3 last Check | δ = dist ≤ D; (D, δ) = (3, ½), (3, 2); Z = ∅ | min{1, ½} = ½ ≥ ½/3; min{1, 2} = 1 ≥ 2/3; conversely c′δ ≥ c′min{1, δ}; c′·(+∞) = +∞ | holds with a corner, correctly excluded without | none |
| 5.2 (summary 4) | still water; upside-down | a = −(−g e_d)·e_d = g; a = −(−g e_d)·(−e_d) = −g | holds | none |
| 3.2 jump formula | + side above a graph, ν up | outward normal of the + side is −ν: ∫_+ ∂_k(v_jφ) = −∫_Σ v⁺_jν_kφ; of the − side +ν; sum gives ⟨∂_kv_j, φ⟩ = ∫φ∂_kv_j + ∫_Σ [v]_jν_kφ; tensor [v] ⊗ ν − ν ⊗ [v]; planar [v]₂ν₁ − [v]₁ν₂ = [v]·Jν | holds | none |
| 3.2 route | χ_ε = ρ((x_d − h)/ε) | ∂_kχ_ε = ε⁻¹ρ′·N_k, N = (−∇h, 1); ∫ρ′ = 1; N dx′ = ν d𝓗^(d−1); limits by bounded v, ∇v ∈ L¹_loc and one-sided limits at every point | route closes with the stated inputs | N03 |
| 3.2 Checks | flat sheet; sign(x₂)e₂; tanh(x₂/δ)e₁ | [v]·Jν = 2e₁·(−1, 0) = −2; div = 2δ; −δ⁻¹sech² has integral −2 | holds | none |
| 3.2 negative Check | v₁ = sign x₂ + x₂ sin(x₂⁻²) | \|x₂ sin(x₂⁻²)\| ≤ min(\|x₂\|, 1/\|x₂\|) ≤ 1; ∂₂v₁ = sin − 2x₂⁻²cos; with s = t⁻²: ∫₀¹t⁻²\|cos t⁻²\|dt = ½∫₁^∞s^(−1/2)\|cos s\|ds = ∞ | excluded by the gradient condition | none |
| 2.3 curl and circulation signs | u = ∇^⊥ψ; annulus u = x^⊥/\|x\|² | ⟨curl u, φ⟩ = −∫u·∇^⊥φ; ∫∇^⊥ψ·∇^⊥φ = ∫∇ψ·∇φ = −∫wφ; Γ = −2π(χ(2) − χ(1)) = 2π | holds | none |
| 2.3 uniqueness remark | ℝ²; bounded Lipschitz; channel | ℝ²: K₂ ⋆ w → 0 at infinity (three-zone split), difference harmonic, bounded, vanishing; Lipschitz: ∫\|∇Ψ\|² = Σc_K∫∇Ψ·∇χ_K = −Σc_KΓ_K = 0; channel: flux of u₂ across a circle is 0 so u = ∇^⊥Ψ, mean of u₁ = −(c_b − c_a)/(b − a) = 0 | true where claimed | none |
| 2.3 slit-disc Check | Φ ∈ W^(1,2)_0(D) with segment source | complement of Ω connected through (1, 0): no data; ∫∇Φ·∇φ = 0 for φ ∈ C_c^∞(Ω); extension of ∇^⊥Φ is ∇^⊥ of the zero extension; Φ ≠ 0 | a nonzero velocity of w = 0 | none |
| 2.4 relation | (0, f) in the graph | iff f = −∇p with (0, p) ∈ 𝒞 and ∇p ∈ X; injectivity of λ − A reduces to F = 0 by linearity, f = λu − F ∈ X | holds | none |
| 2.4 part A_X | X = L^∞_σ on the slit disc | X ⊄ L²_σ (1.2's Check); range(λ − A_X) ⊆ X ∩ L²_σ ≠ X | bullet not well posed there | C02 |
| 2.4 (summary 1) | q(u, u) + ‖u‖²; ψ ∈ C_c^∞ | = ‖u‖²_(W^(1,2)); (Au, u) = −‖∇u‖²; λ‖u‖² + ‖∇u‖² = 0 forces u = 0 | holds | none |
| 1.2 Checks | disc; exterior of disc; slit disc; 1_(r<½)x^⊥ | (1, 0)·n = cos θ ≠ 0; ∂_r((r + 1/r)cos θ) = 0 at r = 1; u·∇φ = η′ρ/r, integral 2π∫ρη′; jump ½ gives distance ≥ ¼ | holds | none |
| 1.3 Checks | χ = 1 near supp φ; Couette; Poiseuille | ∫u·∇φ = −∫φ(χ div u + ∇χ·u) = 0; x₂ − B = 0 near each wall for B = 0, (1, 0); x₂(1 − x₂) = 0 at both walls | holds | none |
| 3.1 Checks | graph; translating circle; defining function | (η_t − v_d) + v′·∇′η = 0; ∂_tz − v = 0; ∂_tF + ∇F·∂_tz = 0 with ∇F ∥ n | holds | N01 for the wording |
| 6.1 Checks | ψ = −cY − ω₀Y²/2; Couette; Bernoulli identity | velocity (−c − ω₀Y, 0), −Δψ = ω₀; ψ = Y²/2, vorticity −1; (u·∇)u = ∇(\|u\|²/2) + ωJu, Ju = ∇ψ, ω = γ(ψ) | holds | none |
| 6.3 laminar Check | ψ = λ(Y − h) | ψ = 0 at Y = h, ψ = −λh at the bed so m = λh; Q = λ²/2 + gh | holds | none |
| 6.5 Checks | graph; strip with a disc on a neck | projection injective on a graph; a vertical line through the disc meets S twice | holds | none |
| 7.3 (summary 3) | general U_∞, ν, x₀ | z_x = −z/(2(x + x₀)); U_x = −U_∞zf″/(2(x + x₀)) = −V_y; UU_x + VU_y = −U_∞²ff″/(2(x + x₀)); νU_yy = U_∞²f‴/(x + x₀); V(x, 0) ∝ −f(0) | holds | none |
| 7.3 rescaling and IM26 remark | g(η) = f(√2η)/√2; IM26's printed choices | g‴ + gg″ = 2(f‴ + ff″/2); U_x + V_y = zf″/(2(x + x₀)) ≠ 0 | README's remark correct | source issue |

**Sources: the sample.** The author flagged no locator as unverified. For the fifteen sampled targets I opened the texts at these locators and found each to state what the README attributes to it: KYZ17 (1.2) and Definition 1.1 p. 4, Definition 1.2 and (1.6) p. 5, Remarks 2–4 pp. 5–6 (KYZ17 lines 114–134, 146–163, 191–200); DEJ24 Theorem 1.1 p. 3, Theorem 2.10 p. 15, Remark 2.12 p. 16, (3.1)–(3.2) p. 18, (3.3)–(3.4) with ∇^⊥ = (−∂₂, ∂₁) p. 19, (3.10)–(3.11) p. 24, Lemma 3.9 and Theorem 3.10 p. 25 (with C01); CEG26 (1.1c)–(1.1d), (1.2) p. 1, (1.3) p. 2, (2.3) p. 4, (2.4) and Remark 2.1 p. 5, the definition of minus the normal derivative of the pressure after (2.15) p. 7, (2.21) and the Hopf argument with the two-sided corner bound p. 8, (4.5) p. 25; MZ24 (1.1) p. 1, Theorem 1.1 hypotheses 1–2 p. 2; Zla25 (1.1)–(1.2) p. 1, (1.3) p. 2, Theorem 1.3 p. 5; Zla26 (1.1)–(1.2) p. 1; GS26 (1.1) p. 1, (1.9), Theorem 1.1, Remark 1.2 p. 3, Corollary 1.5 and the citation of Abe–Giga's Lemma 6.3 p. 4, Theorem 1.6 and Corollary 1.7 p. 7; WW24 (2.3a)–(2.3d) p. 5, the hypothesis γ ∈ C^(1,1)_loc with bounded derivative and Lemma 2.1 p. 6, (2.7)–(2.8a) p. 7, (2.9)–(2.11) p. 8; DdPMW26 (1.1) p. 1, (1.3)–(1.9) and the definition of overhanging p. 2; IM26 (1.4) p. 2, (1.12)–(1.13) p. 3, (1.21)–(1.24) p. 6; IM26b (1.2) p. 3, (1.4)–(1.5) p. 6, (1.6) and Lemma 1.1 p. 7, (1.21)–(1.24) p. 13; EPP25 the flat sheet p. 4 and Theorem 1.4 p. 5; HHM25 (1.5)–(1.6) p. 4, (3.6) p. 17; SZ08 (BC) p. 1 and the mean curvature as the trace of the second fundamental form p. 4; DLSz09 (1)–(2) p. 1. Every cited work has an entry in `sources.toml`, and no entry contains a local path.

**Principles and completeness.** No route-specific shortcut, re-planned roadmap, algorithm, supplier gap or machine path. The seven layers are named by their mathematics; their order is forced by the dependency lines only in part (Layer 2 on Layer 1, Layer 3 on 2.1–2.2, Layer 4 on 2.3 and 3.1, Layers 5–7 on Layers 1–3), and no run of layers follows a source's sections. No LaTeX delimiter, pull-request number, date or round label in the README. Every section has a *Needs:* line and every layer its Dependencies; every Check I evaluated is true and tests something. There is no `Suggested.lean` at the design stage, so nothing was elaborated (this lane does not elaborate) and the padding probe does not apply. The four summary statements are the design's headline statements; each is made by a layer with the same hypotheses (2.4; 4.1; 7.3; 5.1, 5.2 and 6.2). `design/plan.json` has 23 targets and 100 tests, declares no gap and no consumer, and its statements for 2.2, 2.3, 2.4, 3.2, 4.2 and 5.3 agree with the README's repaired text.

**Duplication audit.** Searched main and the open roadmaps at their heads by object: no-slip, Prandtl, Blasius, Falkner–Skan, water waves, vortex sheets and patches, Rayleigh–Taylor, SQG, Stokes operator, kinematic condition. On main only IncompressibleFluids (as items outside its scope) and GeneralEllipticBoundaryProblems (which leaves the Stokes operator on domains outside its scope) mention them. The open IncompressibleFlows defines the positive Stokes operator −PΔ on the torus; this design states the Stokes operator on open subsets of ℝ^d only and excludes the torus in 2.3, and does not cite that roadmap. The open PlanePotentialFlowAndLift uses Blasius's name for force and moment theorems of potential flow, not for the boundary-layer profile of 7.3. An open roadmap on planar swimmers and one on linear elasticity mention the Stokes operator and Prandtl once each in passing and own neither. StokesReciprocity on main owns the stress and reciprocity identities of steady Stokes flow, QuasilinearHyperbolicSystems the local theory on ℝⁿ and the incompressible limit; neither states an object of this design. The pinned libraries contain none of this roadmap's statements beyond the declarations it cites.

Overlap check: read PlanePotentialFlowAndLift, IncompressibleFluids, IncompressibleFlows, EllipticSystemsAndElasticity, GeneralEllipticBoundaryProblems, QuasilinearHyperbolicSystems, StokesReciprocity; nothing shared.

No other open pull request changes this roadmap, it cites no id that an open pull request drops or that only an open revision defines, and it is not a second copy of a roadmap on main.

**Downstream use.** The design names no consuming roadmap; the statements were taken from its Downstream consumers paragraph and the cited papers.

- Downstream use: GS26 Theorem 1.1 (L^∞ resolvent estimate), 6 clauses: bounded C¹ or Lipschitz domain → PDE §1.6; λ in a complex sector → 2.4 with 𝕜 = ℂ; F ∈ L^∞_σ(Ω) → 1.2; the solution of (1.1) in W^(1,2)_0 × L² → 2.4 resolvent problem and its Check on Lipschitz domains; no-slip → 1.3; sup norm → Mathlib.
- Downstream use: KYZ17 and Zla25 local well-posedness of H³ patch solutions on the half-plane, 5 clauses: half-plane law for 0 < α < ½ → 4.1; patch solution → 4.2; boundary touching the wall → 4.2; H³ patch solution on [0, T) → 4.2 (the class now carries the time-uniform norm); uniqueness in that class → 4.2.
- Downstream use: MZ24 Theorem 1.1 (inviscid damping), 5 clauses: channel 𝕋 × [0, 1] → 1.1; profile with U′ ≥ c₀ → 2.2 uniformly increasing; U″ supported away from the walls → 2.2 flat near the walls; Euler flow with ψ = 0 on both walls → 2.3 on the channel with mean zero; spectral and Gevrey hypotheses → the consumer's own, as 2.2 says.
- Downstream use: IM26 stability of the Blasius layer, 4 clauses: stationary Navier–Stokes on the quadrant with no-slip → 7.2 and 1.3; Prandtl scaling → 7.2; stationary Prandtl solution with forward data → 7.1; Blasius profile for a Blasius function f → 7.3.

Source independence: 9 passages compared with 8 sources this round (KYZ17 Definitions 1.1–1.2, CEG26 after (2.15) and p. 8, IM26 (1.21)–(1.23), WW24 pp. 6 and 8, DEJ24 Lemma 3.9, MZ24 hypothesis 2, EPP25 p. 4, SZ08 p. 4), beside the 26 of the first round, none shared beyond formulas and definitions that can be written one way; largest share CEG26, 17 of about 100 locators; contents compared with CEG26 (introduction, preliminaries, energy estimate, local existence, singularity formation, Dirichlet-to-Neumann map): independent.

Research link: The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers paragraph and the texts read.

## Not verifiable

- AG13 Lemma 6.3 is recorded as uncertified; only GS26's citation of it (p. 4) was read.
- DEJ24, Zla26, GS26, DdPMW26 and EPP25 were read in text recognised from page images. In DEJ24 (3.11), Zla26 (1.1)–(1.2), DdPMW26 (1.7) and (1.9) and EPP25's display on p. 4 the superscripts and fractions are damaged; I checked them for consistency with the surrounding text and with my own computation, and the manifest records that the author read DEJ24 pp. 24–25 and EPP25 pp. 3–4 on the rendered pages.
- Locators are to the arXiv versions; the numbering of the published versions was not compared.
- No Lean file exists at the design stage; nothing was elaborated.

## Source issues

- **Error** in DEJ24 at Theorem 1.1, p. 3 (and Theorem 2.5): the source says every divergence-free field staying L²-close to a strictly monotone shear on the channel has first flow component close to the shear's; it should be stated under the added hypothesis that a transported vorticity stays L²-close to a monotone profile; affects a stated result; corrected in print at Appendix A, Theorems A.1 and A.3, pp. 37–38.
- **Misprint** in IM26 at (1.21)–(1.23), p. 6: the source says the similarity variable is y/√(x + x₀) with vertical velocity (zf′ − f)/√(x + x₀), equation ff″ + f‴ = 0, and no condition on f(0); it should be the vertical velocity with a factor ½ and f‴ + ff″/2 = 0 (or the variable y/√(2(x + x₀))), with f(0) = 0; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), pp. 6–7: the source says η is y times a power of x with equation f‴ + ff″ + β(1 − f′²) = 0; it should be η = √((n + 1)/2) y x^((n−1)/2), since without the factor the equation is (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions, elementary facts and Checks only, and no theorem of the 16 works it cites; `design/plan.json` lists no consumer, and the README says no roadmap consumes it yet. Its sources are refereed journal articles.
- Licence: `sources.toml` records the DOIs of KYZ17 and DLSz09 as not confirmed, and AG13 as uncertified (cited through GS26, p. 4, only).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d0d3cb89f38a45731f467a1d5fd1ba6d7edd976d", "job": "REV-DESIGN-FluidInterfacesAndBoundaryLayersDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
