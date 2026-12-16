<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35811#issuecomment-7763540290 -->
Review (claude) of b6da001

Verdict: accepted

**Source independence:** 15 passages compared with 9 sources, none shared beyond formulas and lists of hypotheses the mathematics forces (HWZ26 Definition 3.1 (i)–(iii), JLS25's V^T); largest share HWZ26, 27 of 126 citations; contents compared with HWZ26: independent (its §3.1 feeds 7.2, its §5.1 feeds 1.2 and 2.3, its §5.2–§5.3 feed 7.3, in another order and split across three layers).

**Research link:** The targets are the vocabulary of Karpukhin–Stern (2024) on harmonic maps and eigenvalue optimisation, Sagman–Smillie (2026) on unstable minimal surfaces, He–Wentworth–Zhang (2026) on ℤ/2 harmonic 1-forms, Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025); it rests on the README's consumer list and those texts.

**Summary.** The design is accepted: no finding. All five remarks of the second review and its question are repaired, and the repaired passages (the connectedness and interior hypotheses of 3.4 with their two new negative controls, the local factorisation of 7.3, the index comparison of 4.2) recompute correctly. The fifteen sampled targets were read again against their sources and their suppliers as they are on main. There are three small corrections and one format note, none blocking.

## Repairs of the second review

| id | state | the repaired passage |
|---|---|---|
| F01 | repaired | 3.4 opens "Let Σ be a connected Riemann surface, possibly with boundary"; "A nonconstant minimal map is a branched conformal immersion on the interior of Σ"; "At the boundary the statement fails (Checks)". 5.1 (c): "from a connected surface (3.4)". 5.2: "For (a) with u nonconstant on a connected closed surface, du vanishes only at isolated points". |
| F02 | repaired | 7.3: "every regular point p has a ball B_r(p), one whose image lies in a geodesic as in the definition, on which u = ι ∘ f … A larger ball inside R(u) need not have one (Checks)". Summary 3: "Near each regular point". |
| C01 | repaired | 7.3: "HWZ26 Remark 5.13, p. 19, and Theorem 5.15, p. 20" (HWZ26 lines 864 and 969; the running heads of pp. 19 and 20 are at lines 833 and 899). |
| C02 | repaired | Downstream consumers: "The least-area tori of DiffeomorphismGroupsOfThreeManifolds §5.2 are instances of 3.3; its least-area annuli … are a non-compact analogue outside 3.3's closed surfaces". |
| C03 | repaired | 3.4: "f_z is a holomorphic section … its zeros are isolated and f is immersive off them (SS26 Remark 2.5). Near a zero … f_z = z^k ψ … as in RiemannianGeometry/MinimalSurfaces §6.3b … Weak conformality then gives f*h = 2h(ψ, ψ̄)\|z\|^(2k)\|dz\|²". See C02 below for the *Needs* line of this route. |
| question (4.2) | answered | 4.2, last Check: v_k = P_u(F ∘ φ_k) with φ_k ∈ C_c^∞(Ω, ℝ^L); the sentence before the Checks now says "when E(u; Ω) is finite, as on KS24's closed M". |

The repaired patterns were looked for in the rest of the text: "nonconstant" used as if it gave a discrete critical set (Summary 4, 5.1 Check and 5.2 (b) already ask for a connected M; 3.1 and 3.3 use closed surfaces of genus at least 2), and a local statement written globally (the ι ∘ f Checks of 1.2 and 2.3 take the factorisation as a hypothesis; the tripod Check of 7.3 is local). No further instance.

## C01 — TW20's triple is defined on oriented 3-manifolds only, with a bound on the dimension of Z

7.2 (line 914) says that TW20's triple (Z, I, v), with |v| extending Hölder-continuously by 0, "is the same notion up to a regularity theorem that is cited". 7.2 is stated for a Riemannian n-manifold, so a reader takes the comparison for every n. TW20 p. 1 (TW20 lines 18–25) defines its triple on a smooth oriented Riemannian 3-manifold and asks in addition that Z have Hausdorff dimension at most 1; no theorem is named for either direction.

Would "On an oriented 3-manifold, TW20's triple (Z, I, v), with dim Z ≤ 1 and |v| extending Hölder-continuously by 0, is the same notion up to regularity theorems that are cited" do? One direction is elementary and could be said: Hölder continuity with exponent α and v = 0 on Z give ∫ over B_r(x) of |v|² ≤ C r^(3+2α), which is (iii).

## C02 — The route of 3.4 for surface targets uses two sections its *Needs* line does not list

3.4 proves that a nonconstant minimal map is a branched conformal immersion on the interior "as in RiemannianGeometry/MinimalSurfaces §6.3b, whose route does not use m ≥ 3". That is true of the route, but §6.3b states its result for m ≥ 3 only, so for m = 2 an implementer cannot quote §6.3b and must run its route: the similarity principle (PseudoholomorphicCurveAnalysis §3.5) for the isolated zeros and the factorisation f_z = z^k ψ, and regularity for ∂̄ (PseudoholomorphicCurveAnalysis §3.2, with the products of §1.2) for the smoothness of ψ. The *Needs* line of 3.4 (line 549), the Dependencies of Layer 3 and the PseudoholomorphicCurveAnalysis contract list only §2.4. All three sections exist on main under those numbers. Add "PseudoholomorphicCurveAnalysis §1.2, §3.2 and §3.5 (the m = 2 case)" in the three places.

## C03 — The nearest-point retraction onto a given N ⊂ ℝ^L is RiemannianGeometry R6's

The Conventions (line 76) say "π_N is the nearest-point retraction of SobolevMapsBetweenManifolds §9.2", and 2.2 and 4.1 cite §9.2 for it. §9.2 is about retractive embeddings; its compact instance is worded for the embedding given by Mathlib's `exists_embedding_euclidean_of_compact` and takes the retraction "from RiemannianGeometry R6's nearest-point retraction". This roadmap's N ⊂ ℝ^L is a submanifold fixed in advance with the induced metric, which is the generality of R6 (a closed-image embedded submanifold of a Euclidean space, smooth retraction on a tube), and R6 is nowhere in the contracts. Name it: "π_N is the nearest-point retraction of RiemannianGeometry R6, with the properties SobolevMapsBetweenManifolds §9.2 proves (dπ_y = P_y on N, the Lipschitz bound)", and add R6 to the *Needs* lines of 2.2 and 4.1 and to the RiemannianGeometry contract. No statement changes.

## N01 — KS24 (2.3) and V(u) are both on p. 11

4.1 (line 599) gives "KS24 (2.3) and V(u), pp. 11–12". Both stand on p. 11 (KS24 lines 505–519; the head of p. 12 is at line 520); p. 12 has ind_E, which 4.2 cites correctly.

## Verified sound

**Sources (the fifteen sampled targets; 11 texts read, KS93 and Str85 uncertified).** Each locator was opened and the hypotheses compared.

- 1.2: HWZ26 §5.1, pp. 16–17 (lines 713–750): Ω without boundary, possibly incomplete; locally L²; (16) with 1/(ω_(n−1)ε^(n−1)); KS93 Theorem 1.10 as HWZ26 quotes it; Lipschitz fields for directional energies.
- 1.3: SS26 §1.1, pp. 2–3 (lines 80–100) and §2.2.1, p. 11 (lines 514–517, the quotient by (p, n) ∼ (pγ, ρ(γ⁻¹)n)); HWZ26 pp. 22–23 (lines 1063–1065); Wen16 Definition 3.9, p. 27 (line 1137) and (3.5), p. 28 (lines 1153–1159, no factor ½); PW26 §3.3 and (3.4), pp. 18–19 (lines 823–867: target (T, 2d), E = 2‖Φ‖).
- 2.1: KS24 (2.1), p. 11 (lines 481–487, Δ = d*d positive); JLS25 §1, p. 2 (line 54); Wen16 (3.6), p. 28 (line 1162).
- 2.2: KS24 p. 11 (lines 512–516); SS26 Definition 2.3, p. 11 (line 487); Wen16 Definition 3.10, p. 28 (line 1166).
- 2.3: HWZ26 p. 17 (lines 751–754); PW26 §3.3, pp. 18–19; DDW98 Theorem 3.1, p. 6 (line 182). KS93 §2.2 not read.
- 3.1: PW26 §3.2, the display after (3.1), p. 18 (lines 799–806); SS26 §2.2, p. 11 (lines 488–489).
- 3.2: SS26 (6)–(7), p. 11 (lines 493–502); KS24b §2.6, p. 18 (lines 772–786, the Jacobian of a Sobolev map, independent of g after multiplication by dv_g).
- 4.1: KS24 (2.3) and V(u), p. 11 (N01).
- 4.3: KS24 (2.2), p. 11 (lines 491–498), with the stress–energy tensor ½|du|²g − du*du.
- 5.1: KS24 Definition 4.17, p. 48 (lines 2332–2333, with u⁻¹(S^k) = ∂M); KS24b §2.4, p. 15 (line 658, connected compact surface) and p. 16 (lines 687–692).
- 5.2: KS24 Definition 4.8, p. 41 (line 1978); Definition 4.17, pp. 48–49 (line 2349: ind_S(u) = m iff σ_(m−1) < σ_m = 1; σ_0 = 0 at line 326); KS24b §2.3, p. 14 (lines 628–632).
- 6.1: JLS25 (1.1)–(1.2), p. 1, and the tension, p. 2 (lines 33–36, 54); JL22 (1.2), p. 2 (lines 50–63).
- 6.2: JLS25 §2.2.1, p. 11 (lines 623–634, V^T_τ); Theorem 2.7 and Remark 2.8 (lines 635–658); the energy class, p. 2 (line 44).
- 7.2: HWZ26 Definition 3.1, p. 7 (lines 278–295), conditions (i)–(iii) as the README has them; p. 3 (lines 99–102); §3.1, p. 7 (lines 314–317); Example 3.2 (line 296); TW20 p. 1 (C01).
- 7.3: HWZ26 Definition 5.3, p. 17 (lines 772–779); Remark 5.13, p. 19; Theorem 5.15, p. 20, with the standing hypotheses of §5.3 (lines 961–964); Theorem 5.19 (3)–(4), p. 22 (lines 1027–1028); GS92 §6, printed p. 225 (lines 2147–2155).

The author flagged no locator as unverified beyond the two uncertified works.

**Adversarial table** (sampled targets, the four statements of the Summary, every passage the repairs changed).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary 1 / 2.1 | id of Sⁿ; u = x² on ℝ; φ = s² after a harmonic u | Δx = −nx, \|du\|² = n, τ = −nx + nx = 0; τ = 2, d*∇du = −2, Δ⁺u = −2; Δ(u²) = 2\|∇u\|² = φ″\|du\|² | agree | none |
| 2.1 conformal coordinate | g = λ\|dz\|² | Δ_g = (4/λ)∂_z∂_z̄, so D_z̄ u_z = (λ/4)τ | agrees | none |
| 2.2 | sphere; x/\|x\| on B³ | weak equation ∫⟨du, dφ⟩ = ∫\|du\|²⟨u, φ⟩; \|du\|² = 2/r², ∫ = 2·4π = 8π; Δ(x/r) = −2x/r³ = −\|du\|²u | agree | none |
| 2.3 interval Check | compact [s, t] in a geodesic space; arc of length > π on a sphere | minimizer has ∫\|u′\|² = d²/(t − s), hence constant speed and d(u(s), u(t)) = c\|s − t\| for all s, t; the arc has τ = 0 and a shorter competitor | agree | none |
| 2.3 ι ∘ f | I = [0, 1], competitor v | projection onto ι(I) is 1-Lipschitz and so is ℝ → I, so f minimizes among real competitors | agrees | none |
| planned CATZeroSpaces §6.4 | (z, m, x, y), m a midpoint, a ≥ b | d(z, m) ≤ max(a, b) − c/2; a − c/2 ≥ 0 since a ≥ (a + b)/2 ≥ c/2; (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⟺ (a − c)² ≤ b² | true; it is the class field `dist_sq_le_of_dist_eq_half` | none |
| Summary 3 / 1.2 | C¹ map; n = 1, 2, 3; L-Lipschitz; `toSphere` | c_n ω_(n−1)\|du\|²/n = \|du\|²; c_n = ½, 1/π, 3/(4π); e_ε ≤ c_n ω_(n−1) L² = nL²; total mass n·vol(Bⁿ) = ω_(n−1) | agree | none |
| 1.2 versus HWZ26 (16) | geodesic sphere of radius ε | area element ε^(n−1)(1 + O(ε²)) dσ, so HWZ26's density is e_ε/n up to 1 + O(ε²) | agrees | none |
| 1.3 | trivial ρ; flat torus; Φ = dw², p = 2 Im w; Γ in `IsQuotientCoveringMap` | u ∘ q; e = 1, E_ρ = 1, Korevaar–Schoen density 2 and ½·2·1 = 1; \|dp\|² = 4, E_ρ = 2‖Φ‖; the action is free (the `disjoint` field), fibres of q are discrete, so Γ is countable | agree | none |
| 1.3 conventions | γ·x = xγ⁻¹ | Wen16: u(xγ⁻¹) = u(x)ρ(γ⁻¹); SS26: f(pγ) = ρ(γ⁻¹)f(p); both give ũ(γ·x) = ρ(γ)ũ(x) | agree | none |
| 3.1 | (ax, by); z + ½z̄; h = ρ\|dw\|² | ¼(a² − b²); f_z = 1, f_z̄ = ½, Φ = ½; h(f_*∂_z, f_*∂_z) = 2·(ρ/2)·f_z·conj(f_z̄) | agree | none |
| Summary 2 / 3.2 | (a, b, c) general; (2x, y) on the square and on ℂ; SS26 (6) | e² − 4\|φ\|² = ¼((a + b)² − (a − b)²) − c² = ab − c²; e = 5/2, φ = ¾, J = 2; both ∞ on ℂ with Φ ≠ 0; 2√(e²/4 − \|φ\|²) = J | agree | none |
| 3.4 (repaired) | two discs; z^d; (z², z³); g′ = exp(−s^(1/2)) sin(s^(1/4)), s = 1/(1 − z) | df = 0 on an open set; d²\|z\|^(2(d−1)); \|z\|²(4 + 9\|z\|²); Re s ≥ ½, Re s^(1/2) ≥ \|s\|^(1/2)/√2, \|sin s^(1/4)\| ≤ exp(\|s\|^(1/4)); d/dz = s² d/ds keeps the form exp(−s^(1/2))·(sin, cos)·(powers of s^(1/4)); zeros at s = (nπ)⁴, z = 1 − (nπ)^(−4) (n = 1: 0.98973), accumulating at the critical point 1 | repaired text holds; both negative controls are right | none |
| 3.4 normal form | f_z = z^k ψ, h(f_z, f_z) = 0 | f*h = 2h(f_z, f_z̄)\|dz\|² = 2h(ψ, ψ̄)\|z\|^(2k)\|dz\|²; identity of ℂ gives 2·½ = 1 | agrees with §6.3b's λ = 2\|z\|^(2k)\|ψ\|² | C02 (the *Needs* line) |
| 4.1 | S^k; equator, v = e₃; Gauss equation | tr II(du, du) = −\|du\|²u, II(v, v) = −\|v\|²u, Q = ∫(\|dv\|² − \|du\|²\|v\|²); Q(e₃) = −2π; \|dv\|² = \|∇v\|² + Σ\|II(du e_i, v)\|² turns the extrinsic form into the intrinsic one; γ″^⊥ = II(v, v) gives D²π_N(v, v) | agree | C03 (the owner of π_N) |
| 4.2 last Check (repaired) | v ∈ V(u) ∩ W^(1,2)_0(Ω), F(0) = 0 | supp(F ∘ φ_k) ⊆ supp φ_k; d(P_u w) = (dP(du))w + P_u dw; ∫\|du\|²\|F ∘ φ_k − v\|² → 0 dominated by 4 sup\|F\|²\|du\|², integrable since E(u; Ω) < ∞ | holds with the stated hypothesis | none |
| 4.3 | u on an interval; x/\|x\| on B³; C² u | d/dt E(u ∘ Φ_t) = ½∫\|u′\|²X′, the definition's integral is −½∫\|u′\|²X′; S = x̂x̂ᵀ/r², ∂_j(x_i x_j/r⁴) = (1 + 3 − 4)x_i/r⁴ = 0, flux ε⁻²∫ x̂ dA = 0; div S = −⟨τ, du⟩ | agree | none |
| Summary 4 / 5.1 | constant in S^k; id of the disc; nonconstant u; (c) on two discs | u⁻¹(S^k) = M; ∂_ν x = x; Δ\|u\|² = 2\|du\|², λ = ⟨∂_ν u, u⟩ > 0, \|∂_ν u\| = λ; ∫\|du\|² = ∫_∂ λ; identity ⊔ constant is nonconstant with du = 0 on an open set, excluded by "connected" | agree | none |
| 5.2 | id of Sⁿ; disc; g_u = ½\|du\|²g; constant u | k(k + n − 1) − n = −n, 0, n + 2; Steklov 0, 1, 1, 2, 2; ∫\|df\|²/∫½\|du\|²f² < 2 ⟺ ∫(\|df\|² − \|du\|²f²) < 0, and Δ⁺u = 2·½\|du\|²u; g_u = 0 for constant u, excluded by "nonconstant" | agree | none |
| 6.1 | corotational ansatz; Q = 2 arctan(r^k) | rQ_r = 2kr^k/(1 + r^(2k)) = k sin Q; Q_rr + Q_r/r = k² sin Q cos Q/r²; E = 2πk∫₀^π sin Q dQ = 4πk | agree with JL22 (1.2) | none |
| 6.2 | Ψ with u = Q; u ∈ V^T | \|∇²Ψ\| ~ r^(−k−2), ∫ r^(−2k−4) r dr < ∞; ‖u(t) − u(s)‖ ≤ \|t − s\|^(1/2)(∫‖∂_t u‖²)^(1/2) | agree | none |
| 7.2 | ±d Re z^(3/2) on ℂ × ℝ; ±α on compact M; ±dy on the flat Klein bottle | \|v\|² = (9/4)\|z\|, ∫_(B_r) ≤ (9/4)r·(4/3)πr³ = 3πr⁴, \|∇v\|² ~ \|z\|⁻¹; ∫_(B_r)\|α\|² ≤ C r^(n+2); the glide z ↦ z̄ + 1 sends dy to −dy (`TauCeti.FlatKleinBottle` is ℂ modulo x + iy ↦ (x + m) + i((−1)^m y + n)) | agree | C01 (TW20) |
| 7.3 (repaired) | tripod; B_0.95(1); points 0.342·e^(±70°i) | 1 − 2·0.342·cos 70° + 0.342² = 0.88302 < 0.9025; 0.342^(3/2)·cos 105° = −0.0518, distance (2/3)·0.0518 = 0.0345; Re z^(3/2) = 0 on arg z ∈ {±π/3, π}; \|∇u\|² = \|z\| | repaired text holds; the disc is a correct negative control | none |

**Supplier citations of the sections the repairs changed** (each opened on main now).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | RiemannianGeometry/MinimalSurfaces §6.3b | yes | yes for m ≥ 3 | Σ connected without boundary, u_z = z^k ψ, B closed and discrete; for m = 2 only its route applies (C02) |
| 3.4 | Poincare3D §9.5 | yes | yes | branched minimal spheres in a surface, outside the range m ≥ 3 |
| 5.1 | DifferentialGeometry 12.5 | yes | yes | outward unit normal, divergence theorem on compact half-space manifolds |
| 5.1 | PDE §3.2 | yes | yes | maximum principles and the Hopf lemmas |
| 5.1, 5.2 | RiemannianGeometry R5e | yes | yes | relatively compact smooth domain, every component of D̄ meeting ∂D; σ_j(ρ), σ₀(ρ) = 0 |
| 4.2, 5.2 | RiemannianGeometry R5c | yes | yes | Schrödinger operators on compact manifolds |
| 7.3 | ContinuumRandomTrees §1.1 | yes | yes | real trees and segments |
| 7.3, through 2.3 | CATZeroSpaces §6.4 | no | stated in the contract | the planned addition; Layer 6 of the supplier ends at 6.3 and its README names no 6.4, so the id is free |

The citations of the other sampled sections were resolved again: SobolevMapsBetweenManifolds §4.1, §4.8, §5.1, §5.4, §9.2 (C03), §10.1 (tangency), §10.4; DifferentialGeometry Layer 3, 12.3, 12.4; Completed/HopfRinow Layers 1 and 2; RiemannianGeometry R3, R4 item 6 (injectivity radius), R5a; RiemannianGeometry/Surfaces §5.1; CATZeroSpaces §1.1 and §3.3; ContinuumRandomTrees §1.3 (the four-point condition, for geodesic spaces); PseudoholomorphicCurveAnalysis §2.4; TeichmullerGeometry §0.1 (its last sentences identify K_X and H⁰(X, K_X^⊗2)), §0.4, §1.2, §4.5; SingularRicciFlows §5.1. All eleven supplier roadmaps are on main (RiemannianGeometry with its MinimalSurfaces and Surfaces parts).

**Library declarations.** The 43 backticked names all exist at the pins. Opened for what the README says of them: `IsQuotientCoveringMap` (`Mathlib/Topology/Covering/Quotient.lean`: a quotient map whose fibres are the orbits, with a neighbourhood moved off itself by every g ≠ 1; it does not include connectedness or countability of the group, which 1.3 derives); `IsQuotientCoveringMap.deckIsometry` (`TauCeti/Geometry/Manifold/Riemannian/Covering/Deck.lean`); `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`: a geodesic pseudometric space with the CN inequality at every midpoint; completeness is not included, as 2.3 says); `TauCeti.Manifold.dirichletEnergy` (the integral of the squared gradient, no ½, real-valued); `TauCeti.mapDirichletEnergyDensity` (half the squared Frobenius norm); `TauCeti.SmoothForm.exists_local_harmonic_primitive` (asks for an orientation and gives a local primitive with vanishing Laplace–Beltrami); `TauCeti.FlatKleinBottle`; `CovariantDerivative.pullback` (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongMap/Pullback.lean`).

**Duplication and ownership.** Searched main and the open heads for the tension field, the Hopf differential, the Korevaar–Schoen energy, weakly harmonic and stationary harmonic maps, free-boundary harmonic maps, the harmonic map heat flow and ℤ/2 harmonic 1-forms. The only owner found is SingularRicciFlows §5.1 for the heat flow between families of metrics, which 6.1 cites; SobolevMapsBetweenManifolds names harmonic maps as outside its scope and as a possible later roadmap. The pinned Mathlib and Tau Ceti have none of these objects. No open pull request and no board package adds a unit to CATZeroSpaces Layer 6.

Overlap check: read MinimalSurfaces, Surfaces, RiemannianGeometry (main) and PositiveMass, Varifolds, Yamabe, ManifoldOptimization (open); shared object: branched minimal immersions, owner MinimalSurfaces §6.3b for m ≥ 3 and Poincare3D §9.5 for spheres in surfaces, both cited by 3.4, which owns the remaining cases; nothing else shared.

**Supplier order.** Output of the dependency check:

    candidate: HarmonicMapsDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 145 edges, 0 problem(s)

No UPWARD or CYCLE line. HigherTeichmullerTheoryDictionary and DiffeomorphismGroupsOfThreeManifolds are named only as possible consumers.

**Organisation, residue, plan.** The layers follow their dependency lines and none is named after a source's section. No machine path, pull-request number, gap token or LaTeX delimiter in the README. `design/plan.json` carries the repaired statements of 3.4, 4.2, 5.1, 5.2 and 7.3 and the three new tests; its one planned supplier statement is the CATZeroSpaces section. All thirteen cited works are in `sources.toml`, eleven certified from open repositories and two uncertified.

**Elaboration.** Not available in this lane, and a design has no `Suggested.lean`: the one-tactic probe and the `#check` comparison do not apply.

Downstream use: HWZ26 Theorem 5.15 (from the README's consumer list), 7 clauses: universal cover with its π₁-action → 1.3; complete ℝ-tree with an isometric action → ContinuumRandomTrees §1.1 and 1.3; equivariant harmonic map → 2.3; R(u) and ∇u → 7.3; ℤ/2 harmonic 1-form on M → 7.2; the pull-back π*v → 7.1 (two-valued sections pull back); v over the part of R(u) above Z → 7.2, extension by 0.

Downstream use: KS24 Theorem 1.1 (KS24 lines 80–88), 6 clauses: closed N ⊂ ℝ^L → Conventions; no stable minimal two-spheres → 3.4 with MinimalSurfaces §6.3c–d; π_ℓ(N) ≠ 0 → Mathlib `HomotopyGroup`; stationary harmonic map → 2.2 and 4.3; ind_E(u) ≤ ℓ + 1 → 4.2; dimension of the singular set → Mathlib `dimH`.

Downstream use: KS24 Definition 4.17's index statement, 4 clauses: free-boundary harmonic map to the ball → 5.1 (b); the weight |∂_ν u|, smooth and positive → 5.1, last Check; weighted Steklov eigenvalues from σ_0 = 0 → RiemannianGeometry R5e; ind_S(u) = m iff σ_(m−1) < σ_m = 1 → 5.2 (b).

Source independence: 15 passages compared with 9 sources, none shared beyond formulas and lists of hypotheses the mathematics forces (HWZ26 Definition 3.1 (i)–(iii), JLS25's V^T); largest share HWZ26, 27 of 126 citations; contents compared with HWZ26: independent (its §3.1 feeds 7.2, its §5.1 feeds 1.2 and 2.3, its §5.2–§5.3 feed 7.3, in another order and split across three layers).

Research link: The targets are the vocabulary of Karpukhin–Stern (2024) on harmonic maps and eigenvalue optimisation, Sagman–Smillie (2026) on unstable minimal surfaces, He–Wentworth–Zhang (2026) on ℤ/2 harmonic 1-forms, Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025); it rests on the README's consumer list and those texts.

## Not verifiable

- KS93 (Theorem 1.10, §2.2) and Str85 (Theorem 4.1): uncertified, no text; the README states their content from HWZ26 §5.1 and JLS25 Theorem 2.7, which were read.
- PW26: the text is an OCR reading; the display after (3.1) is garbled there and (3.4) reads as E = 2‖Φ‖, which is what the README's computation gives.
- 3.3 and 7.1 are outside this round's sample and no repair touched them; they rest on the second review's computed rows.
- The regularity theorems behind the comparison with TW20 in 7.2 are cited without a locator and were not opened (C01).

## Source issues

- **Error** in HWZ26 at (16), p. 16: the approximate density is normalised by the area of the unit sphere, which gives |df|²/n for u = ι ∘ f; it should carry the factor n for |∇u| to be the norm of ∇u = ±df used in §5.3; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 16: the supremum defining finite energy is over test functions on M; it should be over test functions on Ω; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17: harmonic maps are introduced for maps into ℝ; it should be maps into X; affects nothing.
- **Misprint** in KS24 at §2, p. 12: the display for the index on a domain is a set of dimensions; it should be the maximum of that set; affects nothing.
- **Misprint** in KS24 at §2, p. 11: sections of the pull-back bundle are asked to lie in the tangent space at du(x); it should be at u(x); affects nothing.
- **Misprint** in JLS25 at Remark 2.8 and Lemma 2.9, p. 11: the well-posedness statement is referred to as Lemma 2.7; it should be Theorem 2.7; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b6da00190f5610fb6576faeb174102fd4dc7c29e", "job": "REV-DESIGN-HarmonicMapsDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
