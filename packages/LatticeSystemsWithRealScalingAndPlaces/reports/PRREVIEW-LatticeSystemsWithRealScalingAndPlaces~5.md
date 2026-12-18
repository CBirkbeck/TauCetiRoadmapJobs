# Review of LatticeSystemsWithRealScalingAndPlaces (pull request #7030 at 6b5aa90)
**Verdict:** accepted

**Summary.** Possibly out of scope: the finite-length headline (6.1, 6.2, 12.5) has no source, so the maintainers' decision on the Alpöge–Anonymous–Claude proofs does not cover it. Accepted: a full review found no false statement, Check or route; the fifteen sampled sections agree with the source files they cite, every supplier citation resolves, and the Lean file elaborates with `sorry` as its only warning and states every headline. There is one small correction (the Downstream consumers paragraph says no consumer is stated, and one now is) and one format note carried from the last two reviews; neither blocks. The scope, the closeness of the Lean structures to the source's, and the two theorems shared with ContinuousRankLatticesAndFiltrationsPartII are left to the human reviewers.

## C01 — Downstream consumers says that none of the consumers is stated; EntropyProfilesAndGaussianModelsPartII now is, and it cites this roadmap section by section.

The section opens "The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them" (line 1244), and the description's summary speaks of "the planned … EntropyProfilesAndGaussianModelsPartII". A reader concludes that the interface of Layers 3–5, 9 and 10 has no user yet to check it against. EntropyProfilesAndGaussianModelsPartII is an open roadmap whose README cites, in its *Needs:* lines, 3.1–3.3, 4.1–4.4, 5.1, 5.3, 9.1–9.3 and 10.1 of this roadmap, and 4.5 and 6.1 for a Check; I resolved these against this head and each cited section states what is used there (for instance its use of 10.1 asks for exactly the five compatibilities 10.1 lists, and its use of 9.1–9.3(b) for ρ commuting with sums and integer images with rank ρ(S) = lr(S), which is 9.2).

The smallest change: "The consumers named here are later roadmaps; nothing here rests on them", with the second bullet in the indicative ("uses … (9.1–9.3) …, the closed system around a lattice system (10.1), and 4.5 and 6.1 for a Check"). The first and third bullets, whose roadmaps are not stated anywhere I could read, can stay as they are. The description's "planned" would follow.

## N01 — The *Needs:* line of 5.4 does not list 3.2.

The purity step of 5.4(a) takes the directed distributive law in L(ι), which needs L(ι) to be a real-valued lattice, that is 3.2(c); the line (583) reads "4.3, 4.4, 5.1–5.3; ContinuousRankLatticesAndFiltrations §§1.2, 1.3" and the layer's Dependencies say "5.4 uses 4.3, 4.4 and 5.1–5.3". Add 3.2 to both.

## Previous findings

- none: the reviews of `f68dd28` and `2a3a659` had no finding (R). Their one open remark, for the record:
- N01 — not repaired: line 583 is unchanged; written again above.
- The change since `2a3a659` is of form only: a section sign before each section number cited from another roadmap, and in the Dependencies of Layer 1 "the rank distance of 1.2 there" became "the rank distance of ContinuousRankLatticesAndFiltrations §1.2". Every cited number is the one cited before.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2, 1.3 reflection, measure of a pair | ℝⁿ; F and shift_s F; flow in one direction on ℝ² | ρ_FG(r) = Σ max(F_i − G_i − r, 0); μ = rank·δ_s; integrands max(a − r, 0) + max(b, 0), integrable iff b = 0 | agrees | none |
| 1.4 `shiftDist`, `IsShiftLattice.exists_metricSpace` | shift formula; equality case of (e); L² points (a, 0) | ∫(a + s)² dμ = d² + 2s·Δval + s²·rank; μ = δ_(−2φ), d² = 4φ² = δ·rd; distance abs(a − a′) | agrees | none |
| 1.5(a) join inequality | three distinct lines of K², F ⊔ G = const_1, F ⊓ G = const_0 | 1/2 + 1/2 = 1 ≤ 2; both ρ-inequalities reduce to val(u⊓a) + val(u⊓b) ≤ val(u⊓(a⊔b)) + val(u⊓a⊓b) | agrees | none |
| 2.1(b), 2.2 `completeSpace_and_isCATZeroSpace`, `isLUB_range_inf_shift_of_isGeodesicSegment` (sampled) | H = γ(τ); three lines at τ = 1/2; ℝⁿ; rank 0 | τ(1 − τ)D²·0 = 0; 1/4 ≤ 3/4; M_τ affine; one point. AAC26 CG/IntegralIdentityIdentity.lean lines 21, 27; CG/IsLUBLeDist.lean line 81 | agrees | none |
| 2.3 rank along geodesics (sampled) | H = shift_s F in 2.1(b); rank 0 | s² cancels; slopes give val M_τ = (1 − τ)val F + τ·val G; empty level set. AAC26 CG/IntegralIdentityIdentity.lean lines 37, 51 | agrees | none |
| 2.4 filtrations as a shift lattice (sampled; no source) | const_0; two lines of K², s = ±1; integrals of the two integrands | val(const_0) = 0; join const_(1/2), distance 1/2 to each end; conditions (5), (6) of the supplier's 3.1 | agrees | none |
| 3.2 `IsLatticeSystem.isShiftLattice` (sampled) | E = K, ι = 2, lines ℓ ≠ ℓ′; s < 0; empty ι | ind 1, 1, 0, 2, rel(A, B) = 1; ind(shift_s o^ι) = s·card ι by inversion; rank 0. AAC26 LSD/LatticeSystem.lean lines 19–44, 63 | agrees | none |
| 4.3 truncation (sampled) | S = ℓ on (−∞, 0] in K²; A = shift_1(o); (C5) against rel(S + C, S′ + C) | ∞, truncated φ; trunc_φ A = A iff φ ≥ −1; equal by (iv), t = 1. AAC26 LSD/SIdentity2.lean lines 77–93, LSD/SMembership.lean line 117 | agrees | none |
| 4.4 scaling flow (sampled) | finite-length system: (C3); scale_1(o) | V_(ω+t) + E·1_(ω ≤ −φ) on both sides; ind(scale_1 o) = −1. AAC26 SRI/RangeGtRel.lean lines 25, 28, 40, 53–79, 121, 126 | agrees | none |
| 5.2 `rel_scale_eq_mul_scalingRate`, modularity, rank–nullity | S = K² on (−∞, −1], ℓ on (−1, 0]; t = 1/2; g with kernel ℓ | N_S = φ then 2φ − 1; rate 2; rel(S, scale_(1/2) S) = 1/2 + 0 + 1/2 = 1; 2 = 1 + 1 | agrees | none |
| 5.4 `IsClosedSystem.exists_saturation` (sampled) | same S; ℓ on (−∞, −1]; trunc_n(o^ι ∩ X) | o², lr 2; ℓ on (−∞, 0], lr 1; modular law, scale_n(o^ι) ⊆ o^ι. AAC26 SRI/DirectSumSubmodules.lean lines 100, 107, 113, 123, 133 | agrees | N01 |
| 6.1 `isClosedSystem_finiteLength` | levels of [V]; (L6); (L3) with ts = 1; (C6); (L4); E = ℤ/4; empty ι | level of [V] is V_ω; s·card ι; tE^ι = E^κ, ker s = 0; glue on (−n, ∞); integer tails vanish; length 2 | agrees | none |
| 7.1 injective integer matrices (sampled) | t = (1, 2)ᵀ; t = (1, −1); E = 𝔽₂ over ℤ, t = 2 | s = (1, 0), q = 1; diagonal copy of o in the kernel; o ∩ ker 2 = o. AAC26 GBE/RelEqPadicValInt.lean lines 25, 32 | agrees | none |
| 7.2 `IsClosedSystem.rel_coordPower_map_eq` | diag(2, 3); [[1, 1], [1, −1]]; v = 0; empty ι; multiplicity of 4 | v₂(6) = 1; v₂(−2) = 1, v₃(−2) = 0; p·o^ι = o^ι; det = 1, both sides 0; 1 ≠ 0 + 0 | agrees | none |
| 8.1, 8.2 actions (sampled) | automorphism h of E; shift_1 | [V] ↦ [hV_ω] fixes o^ι, preserves lengths; shift_1(o) ≠ o. AAC26 SRI/ClosedSubmoduleSystemAction.lean lines 23, 45–64, 73, 110, 112 (integer matrices) | agrees | none |
| 9.1 `IsClosedSystem.exists_reduction` (sampled) | E = K, one coordinate; ⊤ ∈ D′; mass | K on (−∞, a], rank a + 1; ⊤ = preimage of 0; rel(o, scale_1 o) = 1. AAC26 FMS/Lift.lean lines 44–47, 84, 121–130 | agrees | none |
| 9.3 change of coefficients | trivial condition: q on o/scale_1(o); E = ℤ/4 | qx = qy, x − y ∈ o ∩ ker q = 0; module killed by 4, not by a prime, 2 not bijective | agrees | none |
| 10.1 `IsLatticeSystem.exists_isClosedSystem` | tA + B; s⁻¹A with ts = 1; summary's "matrix operations" | tA + B = [t 1](A ⊕ B), right inverse (0, 1)ᵀ; s⁻¹A = lim shift_φ(o^κ) ∩ s⁻¹A by tails; both follow | agrees | none |
| 11.2 `IsClosedSystem.exists_isFiltrationLattice` | const_c; 1_ℓ; s ≡ ⊤; the two monotone limits | shift_c(o), ind c; ind 1/2; rel(shift_β o, o) = β unbounded; M ⊆ trunc_(−a)(U) for every a | agrees | none |
| 11.4 `IsClosedSystem.latticeDist_le_filtrationDist` (sampled) | exact and non-exact realisation; y′ = const_0 | 1 = 1; 0 < 1; r(y_a ⊔ ⊤) = o. AAC26 FH/CmpPure.lean lines 132, 146, 154, 158; project 14 DistIdentity.lean line 92 | agrees | none |
| 12.1 `exists_tendsto_sqBusemann` | ℝ; c = 0; max norm on ℝ²; (c) from the comparison inequality at s = 1/t | cn − n²/(2t) → cn; −d²/(2t) → 0; values 0, −1/2, 0 and 1 ≤ 0 false; (1 − 1/t)d(n, γ0)² + c² − 2f_t | agrees | none |
| 12.3 `IsClosedSystem.integral_centred_mul_le_sqBusemann` | y = z = 1_ℓ; distinct lines; Reshetnyak with x₁ = n′, x₂ = n, x₃ = γ(t), x₄ = γ′(t); y_(a/t + m) | M = 1/4; M = −1/4; bound 2·d(n, n′)·d(γt, γ′t); (t·y°)_a = y_(a/t + m(y)) as in the Lean | agrees | none |
| 13.1, 13.2 local height (sampled) | S = r(ℓ), n = ev(1_(ℓ′)), φ = 1/2, from the definition and from (a); (e) with S = 0, S′ = o | 1/4 − 0 and 0 − 1/4 both ways; difference φ, bound φ. AAC26 FH/BoundedDegree.lean lines 63, 67, 71, 87, 96, 104, 113 | agrees | none |
| 13.4 squeezed lattices (sampled) | x = scale_φ(o), x′ = scale_(−φ)(o); x = shift_c(o), x′ = o | d² = 4φ² = 2φ·2φ; rel = c = d. AAC26 FH/BoundedDegree.lean lines 166, 171, 174, 176 (constant 4φ there) | agrees | none |
| 13.5 local heights compute b (sampled) | y = 1_ℓ, n = ev(1_(ℓ′)); n = ev(ξ·1_ℓ); const_c; shift and dilation of y | ±1/4 on both sides; ξ/4 on both sides; 0 = 0; both sides invariant, resp. scale by ξ. AAC26 SRI/GeometryPlace.lean line 112, SRI/GrpOverStep.lean line 225 | agrees | none |
| 6.2, 12.5 `isRealisation_unitStep_and_unitBracket` | E = K; E = K², y = 1_ℓ | X a line, d = abs(c − e); ev(1_ℓ) at distance 1/2 from o, ind [1_ℓ] = 1/2 = m | agrees | none |

Downstream use: the Hadamard space of L² points (2.2; the summary's first headline), 5 clauses: shift lattice → 1.1 over ContinuousRankLatticesAndFiltrations §1.1; L² points → 1.2; d a metric → 1.4(b); complete and CAT(0) → 2.2(a) with CATZeroSpaces §1.1 and `TauCeti.IsCATZeroSpace`; geodesic point as a least upper bound → 2.1(a), 2.2(b) with `TauCeti.IsGeodesicSegment`. In the Lean file.

Downstream use: the closed system around a lattice system and the reduction to mass 1 (10.1, 9.1; Downstream consumers, and EntropyProfilesAndGaussianModelsPartII at its open head), 6 clauses: lattice system → 3.1 over ContinuousRankLatticesAndFiltrations §10.1; chain and tails → 3.1; closed system → 4.1; isomorphisms with their compatibilities → 10.1; finite-mass system of mass 1 with e → 9.1 over §§10.1, 12.3; ρ and its laws, over ℚ → 9.2, 9.3(b). Both in the Lean file.

Downstream use: the pairing bound M(y°, z°) ≤ b_y(ev z) (12.3(d); the summary's third headline), 7 clauses: continuous rank lattice of total rank 1 → ContinuousRankLatticesAndFiltrations §1.1; realisation → 11.1; L² filtrations and centring → §§3.1, 7.2(d) there; n(y) → 11.2; X → 3.4; b_y → 12.1, 12.3(a); mixed moment → §4.3 there. In the Lean file, which elaborates as written.

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at the head of its open pull request | yes | real-valued lattices, axioms (i)–(iv); modularity; rel(a, b) = 0 exactly when a ≤ b |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at the head of its open pull request | yes | real-valued lattices, axioms (i)–(iv); modularity; rel(a, b) = 0 exactly when a ≤ b |
| 1.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound |
| 1.4 | ContinuousRankLatticesAndFiltrations §1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound |
| 1.4 | ContinuousRankLatticesAndFiltrations §5.3 | yes, at the head of its open pull request | yes | d a metric by the two-weight inequality d(x,z)² ≤ d(x,y)²/s + d(y,z)²/t |
| 2.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at the head of its open pull request | yes | real-valued lattices, axioms (i)–(iv); modularity; rel(a, b) = 0 exactly when a ≤ b |
| 2.1 | ContinuousRankLatticesAndFiltrations §1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound |
| 2.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; rd complete; complete lattice and the directed distributive law |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; rd complete; complete lattice and the directed distributive law |
| 2.2 | CATZeroSpaces §1.1 | yes, on main | yes | on a complete pseudometric space, a CN point for every pair gives CAT(0), (ii) ⇒ (i) |
| 2.3 | CATZeroSpaces §3.1 | yes, on main | yes | geodesically convex sets; ranges of geodesic lines in its Checks |
| 2.4 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at the head of its open pull request | yes | real-valued lattices, axioms (i)–(iv); modularity; rel(a, b) = 0 exactly when a ≤ b |
| 2.4 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; rd complete; complete lattice and the directed distributive law |
| 2.4 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at the head of its open pull request | yes | L² filtrations, conditions (1)–(6) |
| 2.4 | ContinuousRankLatticesAndFiltrations §4.2 | yes, at the head of its open pull request | yes | joint rank measure, existence and uniqueness; rank measure μ_x |
| 2.4 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at the head of its open pull request | yes | mass and marginals, ν{s ≥ a > t} = rel(x_a, y_b); moments m and M |
| 2.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at the head of its open pull request | yes | I(x, y, r); d² = ∫ (s − t)² dν; second moment; d² = M(x,x) + M(y,y) − 2M(x,y) |
| 3.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes, at the head of its open pull request | yes | submodule systems over a commutative ring; W^ι distinguished |
| 3.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at the head of its open pull request | yes | A ⊕ B, products and powers are distinguished |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 3.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes, at the head of its open pull request | yes | A ⊕ B, products and powers are distinguished |
| 3.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 4.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 4.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 4.5 | ContinuousRankLatticesAndFiltrations §9.1 | yes, at the head of its open pull request | yes | submodule systems over a commutative ring; W^ι distinguished |
| 5.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 5.4 | ContinuousRankLatticesAndFiltrations §1.2 | yes, at the head of its open pull request | yes | triangle inequality and monotonicity of rel; rd a metric, val 1-Lipschitz; joint Lipschitz bound |
| 5.4 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; rd complete; complete lattice and the directed distributive law |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.4(a) | yes, at the head of its open pull request | yes | submodules of a finite-length module, val the length |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes, at the head of its open pull request | yes | submodule systems over a commutative ring; W^ι distinguished |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.4 | yes, at the head of its open pull request | yes | submodules of a finite-length module, val the length |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at the head of its open pull request | yes | L² filtrations, conditions (1)–(6) |
| 6.2 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at the head of its open pull request | yes | mass and marginals, ν{s ≥ a > t} = rel(x_a, y_b); moments m and M |
| 6.2 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at the head of its open pull request | yes | I(x, y, r); d² = ∫ (s − t)² dν; second moment; d² = M(x,x) + M(y,y) − 2M(x,y) |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 9.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 9.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes, at the head of its open pull request | yes | rank(W^ι) = card ι · mass; rank–nullity in [0, ∞] |
| 9.1 | ContinuousRankLatticesAndFiltrations §12.3 | yes, at the head of its open pull request | yes | sub-quotient A/B, mass rel(A, B), images tS + B^ι′ and preimages t⁻¹S′ ∩ A^ι; finite mass of M not assumed |
| 9.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 9.4 | ContinuousRankLatticesAndFiltrations §9.3 | yes, at the head of its open pull request | yes | morphisms and group actions of submodule systems |
| 9.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes, at the head of its open pull request | yes | rank-preserving morphisms and actions of finite-mass systems |
| 10.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes, at the head of its open pull request | yes | axioms (i)–(iv); complete, strict, finite mass; monotonicity, triangle inequality, contractions |
| 10.1 | ContinuousRankLatticesAndFiltrations §11.6 | yes, at the head of its open pull request | yes | completion to a strict complete system, rel-preserving with dense image |
| 11.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes, at the head of its open pull request | yes | directed joins with val the supremum; rd complete; complete lattice and the directed distributive law |
| 11.2 | ContinuousRankLatticesAndFiltrations §3.1 | yes, at the head of its open pull request | yes | L² filtrations, conditions (1)–(6) |
| 11.2 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at the head of its open pull request | yes | mass and marginals, ν{s ≥ a > t} = rel(x_a, y_b); moments m and M |
| 11.2 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at the head of its open pull request | yes | I(x, y, r); d² = ∫ (s − t)² dν; second moment; d² = M(x,x) + M(y,y) − 2M(x,y) |
| 11.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes, at the head of its open pull request | yes | Sub(ι) of a finite-mass system is a continuous rank lattice |
| 11.2 | ContinuousRankLatticesAndFiltrations §12.3 | yes, at the head of its open pull request | yes | sub-quotient A/B, mass rel(A, B), images tS + B^ι′ and preimages t⁻¹S′ ∩ A^ι; finite mass of M not assumed |
| 11.4 | ContinuousRankLatticesAndFiltrations §3.2 | yes, at the head of its open pull request | yes | const_c, one-step and finite-step filtrations, shift_c |
| 11.4 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at the head of its open pull request | yes | mass and marginals, ν{s ≥ a > t} = rel(x_a, y_b); moments m and M |
| 11.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at the head of its open pull request | yes | I(x, y, r); d² = ∫ (s − t)² dν; second moment; d² = M(x,x) + M(y,y) − 2M(x,y) |
| 11.4 | ContinuousRankLatticesAndFiltrations §6.4 | yes, at the head of its open pull request | yes | (a) finite-step filtrations are dense |
| 12.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes, at the head of its open pull request | yes | reparametrisation; dilation (t·x)_a = x_(a/t), 0·x = const_0 |
| 12.2 | ContinuousRankLatticesAndFiltrations §4.4 | yes, at the head of its open pull request | yes | joint measures of reparametrised filtrations as image measures |
| 12.2 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at the head of its open pull request | yes | I(x, y, r); d² = ∫ (s − t)² dν; second moment; d² = M(x,x) + M(y,y) − 2M(x,y) |
| 12.2 | ContinuousRankLatticesAndFiltrations §7.2 | yes, at the head of its open pull request | yes | (d) the shift by −m(y) is centred at total rank 1 |
| 12.2 | CATZeroSpaces §3.1 | yes, on main | yes | geodesically convex sets; ranges of geodesic lines in its Checks |
| 12.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes, at the head of its open pull request | yes | mass and marginals, ν{s ≥ a > t} = rel(x_a, y_b); moments m and M |
| 12.3 | ContinuousRankLatticesAndFiltrations §4.4 | yes, at the head of its open pull request | yes | joint measures of reparametrised filtrations as image measures |
| 12.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes, at the head of its open pull request | yes | I(x, y, r); d² = ∫ (s − t)² dν; second moment; d² = M(x,x) + M(y,y) − 2M(x,y) |
| 12.4 | ContinuousRankLatticesAndFiltrations §6.4 | yes, at the head of its open pull request | yes | (a) finite-step filtrations are dense |

- Source locators checked against the text: the 15 sampled sections (2.4 has none and was checked against the supplier's 3.1 and 5.1), in 18 files of AAC26; all hold with the hypotheses the README states, and each generalisation beyond the source (R for ℤ, the v-scalar condition, the sharp constant 2φ) is marked as the roadmap's own.
- Library declarations opened at the pin: 10 of Tau Ceti (`Topology/MetricSpace/CATZero.lean`, `CATZero/Geodesic.lean`, `Length.lean`, `Busemann.lean`, `Analysis/GradientFlow/GeodesicConvex.lean`) and 12 Mathlib lemmas named in *Needs:* lines, by name and file; none missing. `TauCeti.busemann` is the supremum of t − d(γ t, x), as the Conventions say.
- Cross-roadmap citations resolved: 66 (63 into ContinuousRankLatticesAndFiltrations at head 6bd1b31 of its open pull request, 3 into CATZeroSpaces on main); none missing. The 9 restated supplier definitions are identical to the supplier's Lean file.
- Elaboration: exit 0, `sorry` the only warning, 17 of them. The file has no `variable` line, so no declaration can lose a binder; each signature was read against its README statement.
- One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, `tauto`) on a copy: 0 of 17 theorems close.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder. The automatic checks all passed.
- Title and description read against the head and the folder's change (a new roadmap, 72 headings, 56 declarations): no sentence is contradicted; the one dated word is in C01.
- Duplication by object: no shift lattice, squared Busemann limit, lattice system or closed system in the pinned Mathlib or Tau Ceti, nor in another roadmap except as below.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModelsPartII and CATZeroSpaces. Shared: squared Busemann limits of constant-speed rays (12.1 here, 3.1 of Part II) and the Hadamard property of L² filtrations (2.2 with 2.4 here, 7.2(a) of Part II); owner this roadmap, earlier in the merge order, and Part II's README at its head now says so as well. Nothing shared with the other four.

Source independence: 21 passages compared with 1 source (the 14 sampled sections that have one, and 7 definitions or docstrings of the Lean file), none shared in prose, the source being Lean code without prose; largest share AAC26, all locators; contents compared with the folder layout of AAC26: independent (Layers 1–2 and 12.1 draw on one folder, Layers 4, 5, 8, 9, 11–13 on four, in another order, and the order of the layers is forced by their *Needs:* lines). The Lean structures follow the source's field by field: see the human reviewers.

Research link: none found in refereed literature. The README ties the targets to AAC26 (Alpöge, Anonymous and Claude, readable edition Sutherland, 2026, unrefereed); EntropyProfilesAndGaussianModelsPartII, an open roadmap, uses 9.1–9.3 and 10.1; the Hadamard layer rests on CATZeroSpaces (Sturm, Bruhat–Tits). This rests on the README and that roadmap's text.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for one headline. Field: order theory, CAT(0) geometry, modules over a commutative ring: mathematics. Decision 1 (the Alpöge–Anonymous–Claude proofs) meets the tests for what AAC26, an unrefereed GitHub repository, carries: shift lattices, lattice and closed systems, the reduction, places, local heights (files read). The finite-length headline (6.1, 6.2, 12.5) and 2.4, 4.5 are marked "No source"; no refereed source states them. AAC26's authors do not match the pull request's author.

## Not verifiable

- 10.1 over a commutative ring: the source proves it over ℤ; its statement and the conditions chain and tails were read, the tower files behind the route were not read again in this round.
- Refereed literature for the headline notions: the README gives none, and no literature search was made beyond the roadmaps and the pinned libraries.
- That AAC26 has no closed system of real filtrations of a finite-length module: taken from the README's "No source"; only the cited files of the repository were read.
- The description's account of how the package was produced: outside what the head shows.

## Source issues

- none

## For the human reviewers

- Scope: the headline on real filtrations of a finite-length module (README 6.1, 6.2, 12.5) and sections 2.4, 4.5 are marked "No source"; every other headline is located only in AAC26, which the maintainers' decision 1 covers. A maintainer has ruled the pull request in scope.
- Licence: `IsLatticeSystem`, `IsClosedSystem`, `IsPureSubspace` state the fields of AAC26's `LatticeSystem`, `ClosedSubmoduleSystem`, `IsPure` in the same order under other names (LSD/LatticeSystem.lean lines 19–44, LSD/ClosedSubmoduleSystem.lean lines 19–44); the manifest records Apache-2.0.
- Coordination: ContinuousRankLatticesAndFiltrationsPartII (open, same author, later in the merge order) still states 12.1 and the Hadamard property of L² filtrations as its 3.1 and 7.2(a), with routes of its own, while naming this roadmap as their owner.
