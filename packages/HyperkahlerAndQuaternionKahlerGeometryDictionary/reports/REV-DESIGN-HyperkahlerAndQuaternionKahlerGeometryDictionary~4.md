<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35877#issuecomment-7771424626 -->
Review (claude) of 73cb876

Verdict: accepted

**Source independence:** 15 passages compared with 9 sources, none shared; largest share SZ24, 31 of 155 citations by key; contents compared with SZ24 (Introduction, Preliminaries, the regular region, singularity structure in two cases, classification of gravitational instantons, discussions): independent.

**Research link:** §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; §§2.2, 7.1, 7.3 that of Kottke–Rochon's L²-cohomology theorems; §6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, KR24 and Hum26 as read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted. Both remarks of the third round are repaired, and the two repaired sentences (the square of I_u in §1.3 and the comparison of the ALG* model of §4.6 with SZ24) hold when recomputed. The fifteen sampled targets were recomputed and their locators opened in the sources; nothing false or unsupported was found. There is no finding and no small correction; there are two format notes, neither blocking.

## N01 — The locator sentence of §4.6 points forward to "§4.8, Checks" for the rescaling, and §4.8 is not among the needs of §4.6.

The sentence already writes the rescaling out (V' = V/L², x' = L²x), so the pointer is only a courtesy (definition of the ALG* model end, line 731). Either drop "of §4.8, Checks" or say "(as in the Checks of §4.8)", so that no reader takes §4.8 for a prerequisite of §4.6.

## N02 — "No roadmap on main or in an open pull request defines any of these" describes a moment, not the roadmap.

In "Owned here" of the Scope section (line 1239). A reader a year on cannot evaluate it; "No other roadmap defines any of these" says the same and stays true or false on its own terms.

## Repairs of the third round, one by one

- F01 (the Check of §1.3): repaired. The Check now reads "u = (1/√2, 1/√2, 0): I_u² = ½(I² + IJ + JI + J²) = −1". Recomputed: I_u = (I + J)/√2, so I_u² = ½(−1 + K − K − 1) = −1. The plan's test entry carries the same expression. The pattern elsewhere: the second Check of §0.1 has (I + J)² = −2, consistent; §0.1's general formula gives (aI + bJ + cK)² = −(a² + b² + c²) = −1 at this u.
- C01 (§4.6 against SZ24, Definition 6.12): repaired. The sentence now reads "type I*_ν, which has no scale parameter and no constant: its potential 2ν·log r, over a circle factor of length 1 so that the bundle has degree 2ν, is the model here with L = (2π)^(−1/2) and κ₀ = −(ν/π)·log 2π". Recomputed: with L² = 1/(2π), V' = V/L² = 2πκ₀ + 2ν·log r and r = 2πr', so V' = 2ν·log r' + (2πκ₀ + 2ν·log 2π); the constant vanishes exactly for κ₀ = −(ν/π)·log 2π. The circle θ₂ of period 2π becomes one of length 2πL² = 1, and the flux of ∗d(2ν·log r') over the torus is 2ν·2π·1 = 2π·2ν, degree 2ν, the same as (ν/π)(2π)² = 2π·2ν before rescaling. SZ24 (lines 2056–2061) gives V = k·log r on S¹ × ℝ² ∖ K, with I*_k a quotient of I_(2k), and states neither a scale nor the length of the circle, as the sentence says; its other models (Definition 6.8, V = (k + 1)/(2r) + c; Definition 6.16, area 2π and V = bz) have flux 2π times the degree, so the fibre has length 2π there too and the length 1 is forced. The pattern elsewhere: §4.4 and §4.8 attribute to SZ24 exactly the normalisations it states.

## Review record

**Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm, no gap token and no "must provide" line in the README. This is a design: there is no `Suggested.lean`, so the Lean form, the one-tactic probe and the statability of the headlines do not apply; elaboration is not available in this lane (it does not elaborate). The dependency check reports

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 38 roadmaps, 147 edges, 0 problem(s)

with no UPWARD or CYCLE line.

**The planned supplier addition** (quaternionic hyperbolic space, RealSemisimpleLieGroups, Layer 5). On main that layer still ends with §5.7 followed by its Examples, the README names no 5.8, and no open pull request or board package adds a unit there, so 5.8 is the next free id. The unit is unchanged since the third round. Rechecked this round: the Killing form of 𝔰𝔭(m, 1) is 4(m + 2)·Re tr(XY) and Re tr(Y_v²) = 2|v|², so B(Y_v, Y_v) = 8(m + 2)|v|²; Ric = −½B on 𝔭 gives −4(m + 2)·g_ℍ𝔹, which equals −(3·4 + (4m − 4)·1); for m = 1 the Killing metric 24·g_ℍ𝔹 has curvature −4/24 = −1/6, and real hyperbolic 4-space with the Killing metric of 𝔰𝔬(4, 1), 3·tr(Y_v²) = 6|v|², has −1/6 as well. The restriction to ℂ^m is ½ of the g_𝔹 of §5.7 (I opened §5.7 on main: g_𝔹(u, u) = 2(|u|²/(1 − |w|²) + |⟨u, w⟩|²/(1 − |w|²)²)). It cites one source locator, Hum26 (2.27), which this README gives.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.6 | SmoothBundlesConnections B6.2 | yes, main | yes | the first Chern class and the classification of circle bundles; used for the Chern number 2ν over the torus |
| 1.3 | K3Surfaces §5.2 | yes, main | yes | the sphere of parallel complex structures aI + bJ + cK on a K3 surface; used by a Check only |

The other supplier sections were resolved again by heading: RealSemisimpleLieGroups §0.4, §5.3, §5.6, §5.7; RiemannianGeometry §1.1, §1.3 and R4; ComplexKahlerGeometry §1.3, §6.1, §7.6; SmoothBundlesConnections B1.4, B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5; DifferentialGeometry 12.3, 12.4; YangMillsConnectionsAndCaloricGauge §1.1, §1.3; HamiltonianReduction §R1.3, §R3.0; K3Surfaces §2.1 (it normalises σ = ω_J + iω_K, as cited); LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 at its open head (§3.5 defines flat metric cones, citing SZ24 Example 3.12). All exist.

**Library names.** Opened at the pins this round: `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` (`TauCeti/Geometry/Symplectic/Manifold/Kahler/Connection.lean`); `TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff` (`TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Eigenbundle/Involutive.lean`); `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` (`TauCeti/Geometry/Manifold/Riemannian/AlmostComplex.lean`; its docstring has ω_x(u, w) = ⟪J_x u, w⟫, the convention of the README); `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm` (`TauCeti/Geometry/Manifold/Riemannian/Curvature/Norm/Basic.lean`, the full norm of the Levi-Civita curvature tensor); `TauCeti.exists_almostComplexStructure_inner_eq_iff` and `TauCeti.AlmostComplexStructure.ofSelfDual` (`TauCeti/Analysis/InnerProductSpace/HodgeStar/ComplexStructure.lean`; the latter takes a self-dual or anti-self-dual form with ‖F‖² = 2, as §0.2 says); `TauCeti.regularLevelChartedSpace`, `TauCeti.isManifold_regularLevel`, `TauCeti.range_mfderiv_coe_regularLevel`, `TauCeti.isSmoothEmbedding_coe_regularLevel` (`TauCeti/Geometry/Manifold/RegularValue/Level/Basic.lean`); `TauCeti.SmoothForm.descendedForm` (`TauCeti/Geometry/Manifold/DifferentialForm/Pullback/Descent.lean`); `TauCeti.SmoothForm.descend` (`TauCeti/Geometry/Manifold/DifferentialForm/Quotient.lean`); `Bundle.ContMDiffRiemannianMetric.quotient` and `isLocalRiemannianIsometry_quotient` (`TauCeti/Geometry/Manifold/Riemannian/Pullback/Descent.lean`); `TauCeti.riemannianVolume` (`TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean`); `TauCeti.isCompact_unitary_quaternion`, `TauCeti.quaternionUnitaryIsometry` (`TauCeti/Analysis/Quaternion/UnitaryMatrix.lean`); `Quaternion.toComplexMatrix` (`TauCeti/Algebra/Quaternion/ComplexMatrix.lean`); `isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul` (`Mathlib/Topology/Covering/Quotient.lean`). No cited name is missing at the pins.

**Adversarial table** (the sampled targets, the headlines and the repaired passages).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, moment map of the right circle | general q; component a | ⟨e_a, −½qiq̄⟩ = ½Re(e_a q i q̄) = ½Re(iq̄e_a q); dμ_a(v) = Re(iq̄e_a v) = ⟨e_a qi, v⟩ = ω_a(ξ_M, v) | true | none |
| 0.1 quaternionic Hermitian structures | ℍ; q = (1, i); right triple | ω_J♭(1) = e², ω_K♭(i) = e², so I(1) = i; J(1, i) = (j, −k) against (1, i)j = (j, k); R_i(1, i, j, k) = (i, −1, −k, j) gives e⁰¹ − e²³, R_j gives e⁰² + e¹³, R_k gives e⁰³ − e¹²; pullback by 2 multiplies ω_a by 4 | true | none |
| 0.2 definite triples | (ω_I, ω_J, ω_J + ω_K); cω; Aω; μ ↦ fμ | Q = (1,0,0; 0,1,1; 0,1,2), det = 2 − 1 = 1, ‖ω_J + ω_K‖² = 4 ≠ 2; det(c²Q)^(1/3) = c²det(Q)^(1/3), volume × c², metric × c; det(AQAᵀ)^(1/3) = abs(det A)^(2/3)det(Q)^(1/3), metric × abs(det A)^(1/3); Q/f with fμ leaves det(Q)^(1/3)μ fixed; right triple has Q = −Id | true | none |
| 1.1 (headline 1) | unit S²; S⁴ minus a point | Σ_l⟨R(e₁, e₂)e_l, Ie_l⟩ = ⟨−e₂, e₂⟩ + ⟨e₁, −e₁⟩ = −2, ρ(e₁, Ie₁) = 1 = −½(−2); tr(IA) = tr(J⁻¹IJA) = −tr(IA); f·ω_I has d = df ∧ ω_I ≠ 0 and Ric = 3g | true | none |
| 1.2 triples on 4-manifolds | A = diag(1, 1, −1); f·(standard) | J₁J₂ = −J₃ after the reflection, same Q and metric; f·ω self-dual for f·g, not closed | true | none |
| 1.3 twistor sphere (repaired) | u = (1/√2, 1/√2, 0) | ½(I² + IJ + JI + J²) = ½(−1 + K − K − 1) = −1; the earlier −½(…) was +1 | true | none |
| 2.1 moment maps | q = 1, v = j; Iv; left circle; central level | dμ(j) = −½(ji − ij) = k against (⟨i·i, j⟩, ⟨j·i, j⟩, ⟨k·i, j⟩) = (0, 0, 1); dμ_ℂ(Iv) = −dμ₃(v) + i dμ₂(v) = i·dμ_ℂ(v); L_(e^(it))L_jL_(e^(−it)) = L_(je^(−2it)); ω_I(iq, v) = −⟨q, v⟩ = d(−½abs(q)²); g(Iξ, Jη) = −g(ξ, Kη) = g(Kξ, η) = ⟨dμ₃(η_X), ξ⟩ = 0 | true | none |
| 2.2 (headline 2) | diagonal circle on ℍ², ζ = 0 | jij = i, so (qju)i(qju)‾ = −qiq̄ and the level is {(q, qju)}; e^(−it)j = je^(it) gives u ↦ ue^(2it), residual ±1; dim Z = 4n − 3·dim G, T_xZ = 𝔤·x ⊕ H_x of dimension dim G + 4n − 4·dim G | true | none |
| 3.1 (headline 3) | F = ∗dV; F = −∗dV; V = 1/(2r) | dx_i ∧ F = F_i·dvol against ∂_iV·dvol; with F = −∗dV, dω_i = 2∂_iV·dvol; flux of ∗d(1/(2r)) = −½·4π = −2π; at q = 1, v = j: dx(v) = ½(ji − ij) = −k, norm 1 = abs(q)abs(v); θ(qi) = V·abs(q)² = 1 | true | none |
| 3.2 multi-centre | V = 1/(2r) + h; Taub–NUT volume; N = 2 | with u = abs(q)²h: (1 + u)⁻¹ − (1 + u) = −(2u + u²)/(1 + u), times P₀ gives −⟨qi, dq⟩²(2h + abs(q)²h²)/(1 + 2rh); V⁻¹θ² = (1 + 2rh)⁻¹(P₀ + 2⟨qi, dq⟩α + abs(q)²α²); 2π·λ·(4π/3)ρ³ = (8π²λ/3)ρ³; 1/abs(x) has flux −4π, Chern −2 | true | none |
| 4.1 gravitational instantons | scaling; Taub–NUT; S⁴ | abs(Rm)² ↦ c⁻⁴, dvol ↦ c⁴; ∫r⁻⁶r² dr converges; 2n(n − 1) = 24 at n = 4 | true | none |
| 4.2 asymptotic to a model end | conformal test metric; composition; weights; φ = (−t, −x) | 2(1 + x²)^(−1/2) ≥ 1/x iff 3x² ≥ 1; r(y) > cR' gives r(φ⁻¹y) ≥ r(y)/c > R'; r^(−δ−k)/s^(−δ'−k) = r^(δ'−δ)V^((δ'+k)/2) → 0 and s ≥ r for V ≥ 1; dt ∧ dx_i and dx_j ∧ dx_k both fixed, r∘φ = 1/r | true | none |
| 4.4 ALF | k = 3, 2, 1, 0; D_k potential | A_(2k−5): V = c + (2k − 4)/(2abs(x)), Chern 4 − 2k; n = abs(4 − 2k) = 2, 0, 2, 4; ±n·∗d(1/(2abs(x))) = ∗d((k − 2)/abs(x)) in both signs; (qj)i(qj)‾ = −qiq̄; group order 2n = 4abs(k − 2), CC21's 4abs(e) with k = 2 − e (CC21 line 173–177); 2π·c·(4π/3)ρ³ = (8π²c/3)ρ³ | true | none |
| 4.5 ALG | orders 1, 2, 3, 4, 6; q = U + Vj; β = 2/5 | β ∈ {1; 1/2; 1/3, 2/3; 1/4, 3/4; 1/6, 5/6}; dU ∧ dV ↦ e^(2πiβ)e^(−2πiβ)dU ∧ dV; dU ∧ dV = (e⁰² − e¹³) + i(e⁰³ + e¹²); sector area πβ(ρ² − R²); CVZ24 Table 2.1 (line 340–345): any τ for 1/2, e^(2πi/3) for 1/6, 5/6, 1/3, 2/3, i for 1/4, 3/4, seven columns | true | none |
| 4.6 ALG* (repaired sentence) | L² = 1/(2π); L = 1, ν = 1 | V' = 2ν·log r' + 2πκ₀ + 2ν·log 2π; circle length 2πL² = 1; flux 2ν·2π·1 = 2π·2ν = (ν/π)(2π)²; at L = 1 the coefficient is ν/π = 0.318 against 2; σ₂*Θ = Θ, dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV, ι*Θ = −Θ, ι² = σ₁; volume (2π)³∫Vr dr/2 ≈ 2π³ρ²V | true | none |
| 4.7 ALH | (t, x₁, x₂, x₃) = (x₀, …, x₃); Gibbons–Hawking with V ≡ 1 | dt ∧ dx₁ + dx₂ ∧ dx₃ = e⁰¹ + e²³, dt ∧ dx₂ + dx₃ ∧ dx₁ = e⁰² − e¹³, dt ∧ dx₃ + dx₁ ∧ dx₂ = e⁰³ + e¹²; with t = x₃ and torus coordinates (y₁, y₂, y₃) = (−x₂, x₁, φ): ω₁ = dt ∧ dy₁ + dy₂ ∧ dy₃, ω₂ = dt ∧ dy₂ + dy₃ ∧ dy₁, ω₃ = dt ∧ dy₃ + dy₁ ∧ dy₂, and dt ∧ dy₁ ∧ dy₂ ∧ dy₃ = dx₁ ∧ dx₂ ∧ dx₃ ∧ θ | true | none |
| 4.9 six types | exponents; ALF scaling; ALH* (§4.8) | 4, 3, 2, 2, 1, 4/3; V' = c/L² + (k + 1)/(2abs(x')); N centres with c = 0: N/(2abs(x)), Chern −N; distance (2/3)(2πb/A)^(1/2)z^(3/2), volume 2π·A·(2πb/A)ρ²/2 = 2π²bρ², exponent 2/(3/2) = 4/3 | true | none |
| 5.2 special coordinates | P = (0, −1; 1, 0); C_β; cylinder; F + (i/2)z²; §5.1's F = z³/6 and (x, x + y) | τ = (Dτ̃ + C)(Bτ̃ + A)⁻¹ = 1/(−τ̃), Im = Im τ̃/abs(τ̃)²; e^(2πiβ)(z, iz) = (cos·z + sin·w, −sin·z + cos·w); (z + 1, w + i), real part (1, 0); τ ↦ τ + i adds (i/2)dz ∧ dz̄ = dx ∧ dy; curvature of y·abs(dz)² is −(1/y)·Δ(½log y) = 1/(2y³); w = (−1 + i)z has Re w = −x − y | true | none |
| 6.1 quaternion-Kähler | ℍP^m; m = 1; rotating frame | (vi)u = (vu)(u⁻¹iu); diag(1, −1, …, −1) is −id on the horizontal space at [1 : 0 : …]; ∇P_Q has 5 slots, negated by −id; in dimension 4 the bundle of Λ⁺ is parallel for every oriented metric | true | none |
| 6.2 quaternionic hyperbolic space | differential; m = 1; Ricci | d((Ax + b)(cx + d)⁻¹) = (A − yc)u(cx + d)⁻¹; abs(⟨x, dx⟩)² = abs(x)²abs(dx)² gives abs(dx)²/(1 − abs(x)²)², ¼ of the curvature −1 metric, curvature −4; Ric = −(12 + 4m − 4) = −4(m + 2), −12 = 3·(−4) at m = 1 | true | none |
| 7.1 ADHM | J²; freeness; non-emptiness; t < 0; dimension | J²(B₁, B₂, i, j) = (−B₁, −B₂, −i, −j); compression to V' gives 0 = t·dim V'; diagonal entries abs(c)² − abs(b₁)² = nt − (n − 1)t, abs(b_(m−1))² − abs(b_m)² = (n − m + 1)t − (n − m)t, abs(b_(n−1))² = t; the swap negates the real equation and gives μ_ℂ' = μ_ℂ*, with (jg⁻¹)* = gj*, (gi)* = i*g⁻¹; 4n² + 4nr − 4n² = 4nr, centred r = 1: 4(n² − 1) + 4n − 4n² = 4n − 4 | true | none |

**Duplication audit.** Searched the roadmaps on main and the open heads by object (hyperkähler quotient, Gibbons–Hawking, Taub–NUT, gravitational instanton, quaternion-Kähler, quaternionic hyperbolic, special Kähler, ADHM): the only hits are a layer heading of HorizonThermodynamicsAndUnruh on the Gibbons–Hawking temperature (another object) and a reference title in GeometryOfNumbersAndQuadraticArithmetic. The pinned Tau Ceti and Mathlib have no declaration on any of these objects. No open pull request changes this roadmap or drops an id it cites; the only id found nowhere is the planned RealSemisimpleLieGroups §5.8. The index of packages under review on the board lists no other package, so nothing there shares these objects.

Overlap check: read HamiltonianReduction, SeibergWittenTheory, PositiveMass, YangMillsConnectionsAndCaloricGauge; nothing shared (moment maps, regular levels and form descent stay with HamiltonianReduction and are cited; structure groups and gauge identities stay with YangMillsConnectionsAndCaloricGauge; SeibergWittenTheory and PositiveMass own no hyperkähler, model-end or monopole-moduli object).

**Completeness.** Every section has its hypotheses, locators and a needs line; every layer has its Examples and Dependencies. Every Check I evaluated is true and can fail for a wrong variant (the sign Checks of §0.1, §2.1, §3.1 and §5.2 each name the variant they exclude). The layers are worked back from the objects and follow no source.

**Headline theorems.** The three statements of the Summary agree with §1.1, §2.2 and §3.1, with the same hypotheses, and are true as stated (rows above). There is no Lean file at this stage.

**Copyright.** Compared this round, text beside text: §0.2 with SZ24 §2.4 and Definitions 2.9–2.10; §1.1 and §4.1 with CVZ24 Definitions 1.1–1.2; §0.1, §2.1 and §2.2 with Hit92 §3.1, §3.3, §3.6 and Theorems 2–3; §4.2 with CC21 Definition 2.1 and SZ24 §6.4; §4.4 with SZ24 Definition 6.8 and CC21 §2; §4.5 with CVZ24 Definition 2.3; §4.6 (the new sentence) with SZ24 Definition 6.12; §4.7 with SZ24 Definition 6.15 and Hei12 Definition 1.4; §5.2 with Fre99 Definition 1.37 and Proposition 1.38; §6.1 with Hum26 §2.3.2; §7.1 with Car11 §2 and KR24 §4. What is shared is formulas and definitional clauses of about a dozen words (the sentence on the metric of a definite triple and the freedoms of Fre99's Proposition 1.38 are the closest, both forced by the mathematics). No table, figure or list is taken over.

Source independence: 15 passages compared with 9 sources, none shared; largest share SZ24, 31 of 155 citations by key; contents compared with SZ24 (Introduction, Preliminaries, the regular region, singularity structure in two cases, classification of gravitational instantons, discussions): independent.

Research link: §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; §§2.2, 7.1, 7.3 that of Kottke–Rochon's L²-cohomology theorems; §6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, KR24 and Hum26 as read.

## Verified sound

- Both remarks of the third round repaired (above); the two changed sentences and the plan's test entry read and recomputed.
- Dependency direction: 0 problems. Supplier citations of the changed sections resolved on main (2 rows); the remaining supplier sections resolved by heading on main or at the open head.
- Sample of 15 targets (0.1, 0.2, 1.1, 1.2, 2.1, 3.2, 4.1, 4.4, 4.5, 4.7, 4.9, 5.2, 6.1, 6.2, 7.1): every locator into a readable source was opened and supports the statement. Read: Hit92 §2.1, §2.4, §3.1, Theorems 2 and 3, §3.3, §3.6, §3.8, §3.9; SZ24 §1 with Theorem 1.2, §2.4 with Definitions 2.9–2.10, Definition 3.8, Remark 3.10 with (3.5), §6.4 with Definitions 6.8, 6.11, 6.12, 6.15, 6.16, Theorem 6.9 with its proof, Remarks 6.10 and 6.14; CVZ24 Definitions 1.1–1.2 with the remark after (1.1), Definition 2.3, Table 2.1; CC21 §2 (models 1–6) and Definition 2.1; Hei12 Definition 1.4; Fre99 (1.11)–(1.16), Remarks 1.17–1.20 and 1.35, Definition 1.37, Proposition 1.38 with (1.39)–(1.40); Hum26 (2.24), §2.3.2, (2.27); Car11 §2 and §2.1; KR24 §4 with (4.1); NY03 §3.3. All 17 cited works are in the manifest, which holds no path.
- 21 rows of computed values in the adversarial table; no statement false.
- Downstream use: an ALG* gravitational instanton with parameters ν, κ₀, L (CVZ24, Definition 1.8; from the Downstream consumers), 6 clauses: complete hyperkähler 4-manifold with its triple → §1.1, §1.2; non-compact with curvature in L² → §4.1; non-flat → the separate hypothesis of §4.1; model space with ν, κ₀ → §4.6; scale L → §4.6; diffeomorphism off a compact set with decay of metric and triple in s → §4.2 (the variants with the triple and in a weight).
- Downstream use: the classification by ends (SZ24, Theorem 1.2), 4 clauses: non-flat gravitational instanton → §4.1; unique asymptotic cone → LengthSpacesAndPointedLimitsDictionary §2.4; flat cone of dimension d → LengthSpacesAndPointedLimitsDictionary §3.5; one of the six types → §4.9.
- Downstream use: the L²-cohomology of the Nakajima metric (KR24, Theorem 4.5), 3 clauses: hyperkähler quotient → §2.2; the Nakajima metric on the centred quotient → §7.1, with freeness proved there; the identification with the Hilbert scheme → outside this roadmap, cited (NY03 §3.1; Nak99).

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99 and AH88 are recorded as uncertified and were not read; each stands beside a readable witness or is cited for a statement the roadmap does not make.
- Outside the sample and not reopened this round: §7.2 and §7.3 with their KS15 locators, HSVZ22 §2.1–§2.2, the Fre99 locators (1.3)–(1.7), SZ24 Example 3.12 and Theorem 6.19, KR24 §6. For these I rely on the rows of the second and third rounds, which carry computed values; the mathematics of §7.2 (second-order equations, scaling, orientation) I did recompute and found correct.
- The extraction of Hit92 drops its displayed formulas, so the moment maps of §3.9 were checked by computation against the conventions and not against the print.
- No elaboration: the design has no Lean file.

## Source issues

- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy of a pair of conjugate special coordinates has purely imaginary translation part; it should allow complex translations whose real part is the affine translation, as its own (3.5) does; affects nothing.
- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of the ALG* end covers the standard involution of the plane and the rotation by π of the circle factor; it should be the reflection of the circle factor, as in CVZ24 §2.1, since a lift of the rotation preserves only one form of the triple; affects a stated result.
- **Gap** in SZ24 at Definition 6.12(1), printed page 38: the source gives the potential k·log r on the product of a circle and the plane without the length of the circle; it should say length 1 for a fibre of length 2π, so that the bundle has degree k; affects nothing.
- **Misprint** in Hum26 at §2.3.2, before (2.27), printed page 17: the source calls Z the unit ball of the bundle Q; it should be the unit sphere, the elements of square −1; affects nothing.
- **Misprint** in Car11 at §2, the real moment map, printed page 4: the source writes the last term as the row vector y times its adjoint, a scalar; it should be the adjoint times y, an n × n matrix; affects nothing.

## For the human reviewers

- Scope: §7.3 names the monopole moduli spaces M_k and M⁰_k, whose manifold and hyperkähler structure is cited (KS15 after (2.41); AH88, uncertified) and owned by no roadmap; whether a dictionary should name such objects is a scope decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "73cb8761917e44a4170fb0e4d554fd9c8b5b209f", "job": "REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
