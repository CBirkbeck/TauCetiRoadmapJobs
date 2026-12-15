<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35230#issuecomment-7739198195 -->
Review (claude) of 40468f1

Verdict: needs_changes

**Source independence:** 26 passages compared with 14 sources, none shared beyond formulas and forced definitions; largest share CEG26, 17 of 97 locators; contents compared with CEG26 (introduction, preliminaries, energy estimate, well-posedness, singularity, harmonic estimates): independent.

**Research link:** The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's sources and Downstream consumers paragraph and on the texts read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The predicate "uniformly monotone" of 2.2 is satisfied by profiles that are not monotone.

   A consumer who states an inviscid-damping theorem "for a uniformly monotone shear" with this predicate states it for a strictly larger class than the source's, and the theorem becomes false. In the list of profile properties of 2.2 (line 332 of `packages/FluidInterfacesAndBoundaryLayersDictionary/design/README.md`) the property is "U locally Lipschitz on I with |U′| ≥ c₀ > 0 almost everywhere". The profile U(y) = |y| on I = (−1, 1) is Lipschitz with |U′| = 1 almost everywhere, so it passes with c₀ = 1; but U(−1/2) = U(1/2) = 1/2, so it is not monotone. The same sentence records that MZ24 (Theorem 1.1, hypothesis 1; MZ24 line 58) asks U′ ≥ c₀, which is the one-signed condition.

   The smallest change: "U′ ≥ c₀ almost everywhere on I, or U′ ≤ −c₀ almost everywhere on I". On U = |y| this now fails (U′ = −1 on (−1, 0), +1 on (0, 1)), and U(y) = y still passes. The non-example would make a good Check.

2. **F02** (P2) The first bullet of 4.1 says each velocity law commutes with translations and rotations; the half-plane law does not, and on a torus a general rotation is not defined.

   The bullet (line 646) is stated for "each law", and 4.1 has four: torus, plane Fourier, plane kernel, half-plane. For the half-plane law at α = 0, take θ the indicator of the disc of radius 1/2 centred at (0, 1), with circulation π/4. The velocity at the centre is that of the reflected vortex at distance 2, of size (π/4)/(2π·2) = 1/16. Translate θ by (0, 1): the reflected vortex is now at distance 4 and the velocity at the centre is 1/32. So the law does not commute with vertical translations; nor with a rotation, which does not preserve the half-plane. On ℝ²/Λ, θ ∘ R⁻¹ is defined only when RΛ = Λ.

   The smallest change: state the bullet as "each law is linear and divergence-free; the plane laws commute with translations and rotations, the torus law with translations and with the rotations preserving Λ, and the half-plane law with horizontal translations". The radial Check of 4.1 uses only the plane case and is unaffected; 4.2's closing bullet already restricts to horizontal translations on the half-plane.

3. **F03** (P2) The regularity classes of patch solutions in 4.2 are pointwise in time, while the class of the cited definition is a norm bounded uniformly on compact time intervals.

   The local well-posedness theorems this section is written for (KYZ17, and Zla25 Theorem 1.3, which 4.2 names) are existence and uniqueness in the class of H³ (or C^(m,γ)) patch solutions, so the class is a clause of the downstream statement. KYZ17 Definition 1.1 defines the norms ‖Ω‖_(C^(m,γ)) and ‖Ω‖_(H^m) as the norms of the constant-speed parametrization, and Definition 1.2 calls ω a C^(m,γ) (resp. H^m) patch solution on [0, T) when sup over t ∈ [0, T′] of these norms is finite for each k and each T′ < T (KYZ17 lines 131–134 and 162–163). The README (lines 683–685) only says when "a boundary is of class C^(m,γ) or H^m": a predicate at one time, with no norm. The two readings give different classes: a family whose boundaries are H³ at every time with norms unbounded as t → T′ < T is in the pointwise class and not in the source's, and uniqueness is asserted only in the latter.

   The smallest change: after the sentence on constant-speed parametrizations, define the norm of Ω_k(t) as the norm of that parametrization (unique up to translation of the parameter once the orientation is fixed, as KYZ17 note), and say that a patch solution is of class C^(m,γ) or H^m on I when these norms are bounded on every compact subinterval of I. The H^m norm on ℝ/2πℤ needs a provider on the *Needs:* line (Fourier coefficients on `AddCircle` suffice).

4. **F04** (P2) The last Check of 5.3 is false for an interface without corners.

   The Check (lines 800–801) says that on a bounded interface the degenerate condition is equivalent to a ≥ c′ dist(z, Z(t)). The bullet just above it fixes dist(z, ∅) = +∞. For a bounded interface with Z(t) empty that satisfies the classical condition a ≥ c, the degenerate condition holds (c·min{1, +∞} = c), while a ≥ c′·(+∞) fails for every c′ > 0. With Z(t) nonempty the Check is correct: dist ≤ D gives min{1, dist} ≥ dist/max{1, D} one way, and dist ≥ min{1, dist} the other.

   The smallest change: "On a bounded interface of diameter D with at least one corner, …".

5. **F05** (P2) The vorticity and divergence formulas of 3.2 fail for fields the definition admits, because nothing makes the gradient integrable near the sheet.

   A vortex sheet is defined (lines 579–583) as v ∈ L^∞_loc, C¹ off Σ, with continuous one-sided limits and div v = 0, and the section then asserts that the distributional vorticity is "the pointwise one on U ∖ Σ plus the measure" carried by Σ. Take U = ℝ², Σ = {x₂ = 0} and v = (sign(x₂) + x₂ sin(x₂⁻²)) e₁. It is bounded near Σ, C¹ off Σ, has one-sided limits ±e₁, and is divergence-free, so it is a vortex sheet in the sense of 3.2 with strength 2e₁. But ∂₂v₁ = sin(x₂⁻²) − 2x₂⁻² cos(x₂⁻²) off Σ, and ∫₀¹ t⁻²|cos(t⁻²)| dt = +∞, so the pointwise vorticity is not locally integrable and "pointwise part plus measure" is not a distribution. The route also needs more than the definition gives: GeometricMeasureTheory §6.1, cited for the jump formulas, is stated for C¹ fields, not for fields that are C¹ only off Σ.

   The smallest change: add "∇v ∈ L¹_loc(U)" (pointwise gradient off Σ) to the definition, or ask v to be C¹ up to Σ from each side. On the instance above the definition then excludes the field, and the flat sheet, EPP25's periodic sheet and the tanh limit all remain.

**Summary.** The design is in good shape: its conventions, constants and worked Checks recompute correctly, its suppliers are all on main and state what is used, and every sampled locator was found in the source. Changes are needed for five statements that are false or incomplete as written, each repaired by one sentence: a monotonicity predicate that admits non-monotone profiles (2.2), an invariance claim that fails off the plane (4.1), a patch regularity class without the time-uniform norm of its source (4.2), a Check that is false for corner-free interfaces (5.3), and a jump formula that needs an integrable gradient (3.2). There are also five small corrections and three format notes, none blocking.

## C01 — Two attributions to DEJ24 in 2.2 name the wrong object.

The second Check of 2.2 (lines 347–348) calls the torus velocity field (sin x₂, 0) "the steady state of DEJ24, Lemma 3.9". That lemma's steady state is the vorticity ω* = sin(y) (DEJ24 line 940), whose velocity is ∓(cos x₂, 0); the field (sin x₂, 0) has vorticity −cos x₂, which is even in x₂ and so outside the lemma's odd symmetry class. Say "whose vorticity −cos x₂ is a vertical translate of DEJ24's steady state sin(y)", or use (cos x₂, 0) with the non-monotonicity at 0 and π.

In the same section (lines 326–328) Theorem 2.10 and Remark 2.12 are cited for shears on the rectangular torus; both are stated on the channel 𝕋 × [0, 1] (DEJ24 lines 563 and 588). Move those two locators to the channel sentence and keep Lemma 3.9 for the torus.

## C02 — The range attached to IM26b Lemma 1.1 in 7.4 is that of another display.

Line 1026 gives the reversed branch "after Stewartson, for −0.2 < β < 0". Lemma 1.1 is stated for β_* < β < 0 with an unspecified β_* < 0 (IM26b line 258); −0.2 < β < 0 is the standing choice of (1.4) (IM26b line 244). Cite the lemma with its own range and (1.4) for −0.2.

## C03 — The Conventions sentence on X_σ(Ω) contradicts 1.2 for X = L^∞.

Lines 82–83 say that on a domain X_σ(Ω) is the closure of the solenoidal test fields in X. Section 1.2 defines L^∞_σ(Ω) as the no-penetration subspace and gives the closure in L^∞ the separate name C_(0,σ)(Ω), with a Check that the two differ on the disc. Restrict the Conventions sentence to L^p_σ with p < ∞ and name the exception.

## C04 — Three remarks are described as cited and carry no citation.

"Existence and uniqueness of f (Weyl) are theorems, cited" in 7.3 (lines 998–999) has no reference, and Weyl is not in the References or the manifest. The same holds for the determination of the velocity by vorticity and data in 2.3 (lines 387–388, "Hodge theory on finitely connected domains") and for the existence of a vorticity function without stagnation points in 6.1 (lines 821–822). The Scope paragraph calls all of these "remarks with citations". Give each a source with a locator and a manifest entry, or say "a classical theorem, not used here" without "cited".

## C05 — The stream-function Check of 1.2 asks less regularity than the Check it rests on.

The fifth Check of 1.2 (lines 220–222) takes ψ ∈ C¹ of the closure, so u = ∇^⊥ψ is only continuous up to the boundary, while the first Check, on which it rests, is stated for u ∈ C¹ of the closure of a bounded Lipschitz domain; the domain here is also not assumed bounded. The conclusion is true; say "bounded C¹ domain" and ask ψ ∈ C² of the closure, or give the route for ψ ∈ C¹ (integrate ∇^⊥ψ·∇φ by parts onto φ, which leaves a boundary term in ψ and the tangential derivative of φ).

## N01 — Checks that use later sections are not marked on the *Needs:* lines: the last Check of 2.1 uses §2.2 and §3.2, and the channel Check of 2.3 uses §2.2. Mark them "used by the Check only".

## N02 — The closing Dependencies of Layers 2, 3 and 4 list only external suppliers; Layers 5–7 also list the sections of this roadmap they rest on. A line each (Layer 2 on §1.1–§1.3; Layer 3 on §2.1–§2.2; Layer 4 on §2.3 and §3.1) would make the build order readable.

## N03 — The remark of 7.4 on IM26b (1.5) writes the exponent with the source's n where the section uses m (line 1028); and in 2.4 the "Stokes operator in a class" is defined by a graph that may be multivalued for a general class, so "relation" or a hypothesis that the class is a linear space with unique f would be clearer.

## Questions for the author

- In 2.3, the last API bullet says velocities of w with the same data differ by a *bounded* field. The class is only square integrable near the boundary; on domains where uniqueness holds the difference is zero, so boundedness is vacuous there, and elsewhere I could neither prove nor refute it. Is "bounded" intended, or "square integrable up to the boundary"?
- In 5.1 the bottom condition is "the no-penetration condition (§1.2) on B", but §1.2 is a global weak condition on a domain and has no localisation to a boundary part. Is the pointwise v·n = 0 on B meant?
- DEJ24 (3.11) could be read only in a damaged text extraction; the sign conversion "their ω is −θ" in the Conventions table depends on the sign printed there, which at a = 1 would differ from DEJ24's own (3.3)–(3.4). Was the display checked on the rendered page?

## Verified sound

**Dependency check.** Output: `candidate: FluidInterfacesAndBoundaryLayersDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary` and `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`. No UPWARD or CYCLE line. All five supplier roadmaps (IncompressibleFluids, PDE, EllipticSystemsAndElasticity, GeometricMeasureTheory, RieszPotentialTheory) are on main; none is on the excluded list; no supplier gap or addition.

**Supplier citations** (16 sections opened on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2, 2.1, 3.2 | IncompressibleFluids §1.1 | yes | yes | weak divergence, L^p_σ(E) closed for 1 ≤ p ≤ ∞, density for 1 < p < ∞ |
| 2.1, 3.1, 5.1, 7.1, 7.2 | IncompressibleFluids Conventions | yes | yes | index conventions; classical solution defined there |
| 2.4 | IncompressibleFluids §1.4 | yes | yes | −ℙΔ = −Δ on H²_σ |
| 2.4 | IncompressibleFluids §2.2 | yes | yes | generator νΔ on H²_σ |
| 2.2, 3.2, 6.1 | IncompressibleFluids §6.1 | yes | yes | Ω = ωJ; shear Check ω = −g′ |
| 2.3, 4.1 | IncompressibleFluids §6.2 | yes | yes | K₂ ⋆ ω for ω ∈ L¹ ∩ L^∞ |
| 2.3 | IncompressibleFluids §6.5 | yes | yes | Yudovich weak form on ℝ² |
| 1.3, 2.4 | PDE §1.2 | yes | yes | W^(k,p)_0 as closure, 1 ≤ p ≤ ∞ |
| 1.2, 1.3 | PDE §1.6 | yes | yes | trace for 1 ≤ p < ∞ with kernel W^(1,p)_0; extension for 1 ≤ p ≤ ∞ |
| 2.3 | PDE §4.2 | yes | yes | Poisson problem on every open set inside a ball |
| 1.2 | EllipticSystemsAndElasticity §2.3 | yes | yes | mean-zero test functions to test fields, 1 < p < ∞, bounded connected Lipschitz |
| 1.2, 2.4 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham in W^(−1,p) |
| 2.4 | EllipticSystemsAndElasticity §10.1 | yes | yes | Leray formulation and pressure |
| 3.2 | GeometricMeasureTheory §6.1 | yes | partly | stated for C¹ fields; see R05 |
| 1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem, bounded Lipschitz, compactly supported C¹ fields |
| 4.1 | RieszPotentialTheory §1.2 | yes | yes | 𝓕(A(n, s)|x|^(s−n)) = |ξ|^(−s), 0 < s < n; used with n = 2, s = 2 − 2α |

**Library names at the pins** (31 opened, all present): Tau Ceti `TauCeti.IsSolenoidalOn` and `TauCeti.HasWeakDivergenceOn` (`Analysis/Sobolev/WeakDeriv/Divergence/Basic.lean`), `TestFunction.solenoidalSubmodule` (`Analysis/Distribution/TestFunction/Divergence.lean`), `TauCeti.solenoidalLp` (`Analysis/PDE/Incompressible/Solenoidal.lean`; it takes a measure finite on compacts and tests against gradients of test functions of the whole space, so with Lebesgue measure restricted to Ω it is the no-penetration subspace, as 1.2 says; real scalars only), `TauCeti.topologicalClosure_map_solenoidalSubmodule` and `TauCeti.SolenoidalW1p.dense_setOf_exists_mem_solenoidalSubmodule` (`…/Incompressible/Density.lean`, both for 1 < p < ∞), `TauCeti.W1p0`, `Set.IsLipschitzDomain`, `Orientation.IsYudovichSolution` (`…/Incompressible/Yudovich.lean`: vorticity in L^∞(a, b; L¹ ∩ L^∞), velocity ω ⋆ K, test functions supported in t < b; it does not carry the velocity), `Orientation.biotSavartKernel`, `Orientation.scalarVorticity`, `Orientation.isSolenoidalOn_convolution_biotSavartKernel`, `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`, `ContinuousLinearMap.closedFormOperator` with `mem_graph_closedFormOperator_iff`, `isSelfAdjoint_closedFormOperator`, `isResolventAt_closedFormOperator_neg_ofReal` (`Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic.lean`; convention q u v = ⟪h, j v⟫, matching the sign A = −(operator of q)), `LinearPMap.resolventSet`, `TauCeti.Semigroups.IsMDissipative.yosidaLimitSemigroup` (real spaces), `TauCeti.stokesSemigroup` with its two generator lemmas, `TauCeti.IsJordanCurve`; Mathlib `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`, `AddCircle.fourierCoeff`, `UnitAddTorus.mFourierCoeff`, `Metric.hausdorffDist`, `Orientation.rightAngleRotation`, `IsZLattice`, `IsCoercive`.

**Adversarial table** (values recomputed; sampled targets, the four summary statements, and every target a finding touches).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, planar rotation | ψ = \|x\|²/2 | u = x^⊥, ω = 2 = Δψ; (∇u − ∇uᵀ)₁₂ = −ω = (ωJ)₁₂ | holds | none |
| Conventions, steady convention | ψ = −cY − Y²/2 | velocity (−c − Y, 0), vorticity −∂_Y u = 1 = −Δψ | holds | none |
| Conventions, curvature | sphere radius R; graph η = −X²/2 | H = (d − 1)/R; div N = −η″/(1 + η′²)^(3/2) = 1 at the crest | holds | none |
| Sign table, Zla25/Zla26/KYZ17 | their law on θ against the law here on −θ | Zla25 (1.2): −(−J∇)(−Δ)^(−1+α)θ = +J∇(−Δ)^(−1+α)θ, the law here applied to −θ; kernels with y^⊥ = −Jy agree | holds | none |
| 1.2 Lipschitz identification, route | exponents | w ∈ L^(p′); de Rham at exponent p′ gives q ∈ W^(1,p′); p′ < ∞ since p > 1, so extension and mollification apply | holds | none |
| 1.2 Check, L^∞_σ ≠ C_(0,σ) | u = 1_(r<1/2) x^⊥ | = ∇^⊥ of radial Ψ with Ψ′ = r·1_(r<1/2); jump 1/2, distance ≥ 1/4 | holds | none |
| 1.2 Check, slit disc | u = ∇^⊥η(\|x\|), φ = ρ(r)θ | u·∇φ = η′ρ/r; integral 2π∫ρη′ ≠ 0; pairing vanishes on solenoidal test fields; ∇φ bounded so it works for p = 1 too | holds | none |
| 1.3 no-slip, first Check | χ = 1 near supp φ | ∫u·∇φ = −∫φ(χ div u + ∇χ·u) = 0 | holds | none |
| 2.1 weak form | sign of each term | from ∂_t v + div(v ⊗ v) + ∇p = f: ∫(v·∂_tφ + v⊗v : ∇φ + p div φ + f·φ) = 0 | holds | none |
| 2.2 uniformly monotone | U = \|y\| on (−1, 1); U = y | \|U′\| = 1 a.e., U(−1/2) = U(1/2); U′ = 1 | predicate too wide | R01 |
| 2.2 Checks | C¹ shear; continuous U in the channel | ω = −U′; no-slip iff U(a) = U(b) = 0 | holds | C01 for the DEJ24 labels |
| 2.3 circulation | u = x^⊥/\|x\|² on 1 < \|x\| < 2 | Γ = −2π(χ(2) − χ(1)) = 2π; general: −∫(u·∇^⊥χ + χw) = ∮u·τ counter-clockwise; two cut-offs differ by a test function of Ω | holds | none |
| 2.3 channel Check | shear with Lipschitz U; ψ = 0 on walls | curl −U′, mean ∫₀¹U; mean of −∂₂ψ is 0 | holds | none |
| 2.4 form and sign | q(u, u) + ‖ju‖²; ψ ∈ C_c^∞ | = ‖u‖²_(W^(1,2)); A∇^⊥ψ = ∇^⊥Δψ, (Au, u) = −‖Δψ‖² = −‖∇u‖² | holds | none |
| 2.4 strip Check | U = (G/λ)(1 − cosh(√λ(y − ½))/cosh(√λ/2)), p = −Gx | −U″ = G·cosh/cosh, λU = G − G·cosh/cosh, sum with −G is 0; U(0) = U(1) = 0 | holds | none |
| 3.2 jump formulas | flat sheet ν = e₂; v = sign(x₂)e₂; tanh | [v] = 2e₁, [v]·Jν = −2; div = 2δ; −δ⁻¹sech² → −2δ | holds for these | none |
| 3.2 definition | v = (sign x₂ + x₂ sin(x₂⁻²))e₁ | admitted; ∂₂v₁ ∉ L¹_loc | formula fails | R05 |
| 4.1 constant (summary statement 2) | RieszPotentialTheory §1.2 with n = 2, s = 2 − 2α | c = (2π)^(−s)A(2, s) = Γ(α)/(π4^(1−α)Γ(1 − α)); −J∇(c\|x\|^(−2α)) = 2αc x^⊥\|x\|^(−2−2α); C_α = 4^αΓ(1 + α)/(2πΓ(1 − α)); C₀ = C_(1/2) = 1/(2π) | holds | none |
| 4.1 Fourier symbol | plane; torus mode e^(ik·x) | −2πiJξ(2π\|ξ\|)^(−2+2α); \|ξ\|^(−1+2α) integrable at 0 iff α > −1/2; u = −i\|k\|^(−2+2α)k^⊥e^(ik·x) | holds | none |
| 4.1 invariance bullet | half-plane, α = 0, disc of radius ½ at height 1 and at height 2 | centre speed 1/16 against 1/32 | fails off the plane | R02 |
| 4.2 stationary disc | x ↦ x + hu, u tangent | \|x + hu\|² = R² + h²\|u\|², displacement O(h²) | holds | none |
| 4.2 regularity classes | boundaries H³ at each time, norms unbounded on [0, T′] | in the README's class, not in KYZ17 Definition 1.2's | classes differ | R03 |
| 5.1 Checks | still water; ball; change of frame | P = −g x_d; P = σ(d − 1)/R with ∇P = 0; D_t(v + gt e_d) = −∇P | holds | none |
| 5.2 Taylor coefficient (summary statement 4) | still water; upside-down | a = −(−g e_d)·e_d = g; a = −(−g e_d)·(−e_d) = −g | holds | none |
| 5.3 last Check | Z ≠ ∅; Z = ∅ with a ≥ c | both directions with c′ = c/max{1, D}; left side true, right side a ≥ +∞ false | false without corners | R04 |
| 6.1 Checks | ψ = −cY − ω₀Y²/2; Couette ψ = Y²/2; identity | γ ≡ ω₀; γ ≡ −1; (u·∇)u = ∇(\|u\|²/2) + ωJu with Ju = ∇ψ | holds | none |
| 6.2 Bernoulli | laminar ψ = c(Y − h) | Q = c²/2 + gh, Q′ = c²/2, Q″ = c² | holds | none |
| 6.3, 6.4 Checks | laminar flow; DdPMW26 normalisation | m = λh; Ψ_S(−1) = 1 − ω/2, Q = 1/2 | holds | none |
| 7.1 Checks | Y = y/√ν, Ṽ = V/√ν | V∂_yU = Ṽ∂_YU, ν∂_y² = ∂_Y², divergence preserved | holds | none |
| 7.2 scaling | y = Y/√ε, V = v/√ε | vu_Y = VU_y; εΔu = U_yy + εU_xx; second equation divided by √ε gives P_y/ε | holds | none |
| 7.3 Blasius (summary statement 3) | general U_∞, ν, x₀ | U_x = −U_∞zf″/(2(x + x₀)) = −V_y; UU_x + VU_y = −U_∞²ff″/(2(x + x₀)); νU_yy = U_∞²f‴/(x + x₀); V(x, 0) = −½√(νU_∞/(x + x₀))f(0) | holds | none |
| 7.3 rescaling Check | g(η) = f(√2η)/√2 | g‴ + gg″ = 2(f‴ + ff″/2) | holds | none |
| 7.3 remark on IM26 | z = y/√(x + x₀), V = (zf′ − f)/√(x + x₀) | U_x + V_y = zf″/(2(x + x₀)) | README's remark correct | source issue |
| 7.4 Falkner–Skan | stream function x^((m+1)/2)f/√((m+1)/2) | UU_x + VU_y = x^(2m−1)(mf′² − ((m+1)/2)ff″); equation ((m+1)/2)(f‴ + ff″) + m(1 − f′²) = 0; β = 2m/(m+1); m > −1 for β < 2 | holds | none |
| 7.4 remark on IM26b | η without √((n+1)/2) | f‴ + ((m+1)/2)ff″ + m(1 − f′²) = 0, times (2 − β): (2 − β)f‴ + ff″ + β(1 − f′²) = 0 | README's remark correct | source issue |
| 7.4 last Check | β = 0 | f″ = f″(0)exp(−∫f); f″(0) ≤ 0 contradicts f′ → 1 | holds | none |

**Sources: the sample.** All 15 sampled targets were checked at their locators, and nothing was flagged as unverified by the author. Read and matching: GS26 (1.1)–(1.3) p. 1, (1.9), Theorem 1.1, Remarks 1.2–1.3 p. 3, the definitions and Corollary 1.5 p. 4, Theorem 1.6 and Corollary 1.7 p. 7; DLSz09 (1)–(2) p. 1; MZ24 (1.1) p. 1 and hypotheses 1–4 p. 2; DEJ24 Theorem 1.1 p. 3, (3.1)–(3.4) pp. 18–19, (3.10)–(3.11) p. 24, Lemma 3.9 and Theorem 3.10 p. 25 (with C01); Zla25 (1.1)–(1.3) pp. 1–2; Zla26 (1.1)–(1.2) p. 1; KYZ17 (1.2), Definition 1.1 p. 4, Definition 1.2, (1.6), Remarks 2–4 pp. 5–6 (with R03); HHM25 (1.1) p. 2, (1.5)–(1.6) p. 4, (3.6) p. 17; CEG26 (1.1a)–(1.2) p. 1, (1.3) p. 2, (2.1)–(2.4) and Remark 2.1 pp. 4–5, the corner assumption pp. 5–6, σ after (2.15) p. 7, (2.21) and Hopf p. 8, (4.5) p. 25; SZ08 (BC) p. 1 and the curvature p. 4; WW24 (2.3a)–(2.3d) p. 5, the hypothesis on γ and Lemma 2.1 p. 6, (2.7)–(2.8b) p. 7, (2.9)–(2.11) p. 8; DdPMW26 (1.1)–(1.9) pp. 1–2; IM26 (1.1)–(1.13) pp. 2–3, (1.21)–(1.24) p. 6; IM26b (1.1)–(1.3) p. 3, (1.4)–(1.6) and Lemma 1.1 pp. 6–7 (with C02), (1.21)–(1.24) pp. 12–13; EPP25 the weak solution p. 3, the flat sheet p. 4, Theorem 1.4 p. 5.

**Principles and completeness.** No route-specific shortcut, re-planned roadmap, algorithm or copied passage; the seven layers are named by their mathematics and ordered by their dependency lines. No machine path, pull-request number or LaTeX delimiter in the README. Every backticked name in the README is a library declaration; the README attributes none to this roadmap. There is no `Suggested.lean` at the design stage, so the padding probe and the headline check in Lean do not apply; the plan's 23 targets match the README's 23 sections.

**Duplication audit.** Searched main and the open roadmaps by object (no-slip, no-penetration, Stokes operator, Prandtl, Blasius, water waves, vortex sheets and patches, SQG, Yudovich, kinematic and Bernoulli conditions, periodic channel). IncompressibleFluids on main lists domains with boundary, the periodic setting, free boundaries, water waves, vortex patches and sheets as outside its scope. GeneralEllipticBoundaryProblems on main places the Stokes operator and its semigroup on domains outside its scope. The open IncompressibleFlows plans the torus Stokes operator and torus Yudovich theory; this design states neither (2.3 excludes the torus) and does not cite it. The open PlanePotentialFlowAndLift owns complex potentials, the flow past a cylinder and Blasius's force and moment theorems, which are different objects from the Blasius profile of 7.3. Nothing of this roadmap's statements is in the pinned libraries beyond the declarations it cites.

Overlap check: read IncompressibleFluids, GeneralEllipticBoundaryProblems, EllipticSystemsAndElasticity, StokesReciprocity, IncompressibleFlows, PlanePotentialFlowAndLift; nothing shared.

**Downstream use.** The README names no consumer; the statements were taken from its "Downstream consumers" paragraph and the cited papers.

- Downstream use: GS26 Theorem 1.1 (L^∞ resolvent estimate), 6 clauses: bounded C¹ or Lipschitz domain → PDE §1.6; λ in a complex sector → 2.4 with 𝕜 = ℂ; F ∈ L^∞_σ(Ω) → 1.2; solution of the Dirichlet problem in W^(1,2)_0 × L² → 2.4 resolvent problem; no-slip → 1.3; sup norm → Mathlib.
- Downstream use: KYZ17/Zla25 local well-posedness of H³ patch solutions on the half-plane, 5 clauses: half-plane law for 0 < α < 1/2 → 4.1; patch solution → 4.2; boundary touching the wall → 4.2; H³ patch solution on [0, T) → no provider (R03); uniqueness in that class → same.
- Downstream use: IM26 stability of the Blasius layer, 5 clauses: stationary Navier–Stokes on the quadrant with no-slip → 7.2 and 1.3; Prandtl scaling → 7.2; stationary Prandtl solution with forward data → 7.1; Blasius profile with x₀ = 1 → 7.3; existence of the Blasius function → remark without citation (C04).

Source independence: 26 passages compared with 14 sources, none shared beyond formulas and forced definitions; largest share CEG26, 17 of 97 locators; contents compared with CEG26 (introduction, preliminaries, energy estimate, well-posedness, singularity, harmonic estimates): independent.

Research link: The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's sources and Downstream consumers paragraph and on the texts read.

## Not verifiable

- AG13 Lemma 6.3 is recorded as uncertified; only GS26's citation of it (p. 4) was read.
- DEJ24 (3.11), Zla26 (1.2), DdPMW26 (1.7) and (1.9), and the display of EPP25's sheet on p. 4 are damaged in the text extraction; signs and fractions there were checked for consistency with the surrounding text and with my own computation, not read from the display.
- The locators are to the arXiv versions; the numbering of the published versions was not compared.
- No Lean file exists at the design stage; nothing was elaborated.

## Source issues

- **Misprint** in IM26 at (1.21)–(1.23), p. 6: the source says the similarity variable is y/√(x + x₀) with V = (zf′ − f)/√(x + x₀), equation ff″ + f‴ = 0, and no condition f(0) = 0; it should be V with a factor ½ and f‴ + ff″/2 = 0 (or the variable y/√(2(x + x₀))), with f(0) = 0; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), pp. 6–7: the source says η = y x^((n−1)/2) with equation f‴ + ff″ + β(1 − f′²) = 0; it should be η = √((n + 1)/2) y x^((n−1)/2), since without the factor the equation is (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions, elementary facts and Checks only, and no theorem of the 15 papers it cites; its plan lists no consumer (README "Downstream consumers"). The sources are refereed journal articles.
- Licence: the manifest records the DOIs of KYZ17 and DLSz09 as not confirmed, and AG13 as uncertified (cited through GS26 only).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40468f1852a30bbfd8a6965f5dfb0603158b6ca4", "job": "REV-DESIGN-FluidInterfacesAndBoundaryLayersDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
