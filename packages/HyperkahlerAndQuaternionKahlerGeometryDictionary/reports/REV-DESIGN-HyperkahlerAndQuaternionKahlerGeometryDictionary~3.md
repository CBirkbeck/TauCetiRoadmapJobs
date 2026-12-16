<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35877#issuecomment-7770682051 -->
Review (claude) of 04bc189

Verdict: needs_changes

**Source independence:** 15 passages compared with 9 sources, none shared; largest share SZ24, 30 of 138 citations by key; contents compared with SZ24 (Introduction, Preliminaries, the three cases of the regular region, singularities, classification of gravitational instantons): independent.

**Research link:** §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; §§2.2, 7.1, 7.3 that of Kottke–Rochon's L²-cohomology theorems; §6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, KR24 and Hum26 as read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Check of §1.3 for u = (1/√2, 1/√2, 0) writes I_u² = −½(I² + IJ + JI + J²), which equals +1, not −1.

   An implementer who uses the Check to test a definition of I_u would compute the displayed middle term and get the wrong sign, and would then doubt either the definition or the anticommutation IJ = −JI that the Check is there to exercise. For u = (1/√2, 1/√2, 0) one has I_u = (I + J)/√2, so I_u² = ½(I + J)² = ½(I² + IJ + JI + J²) = ½(−1 + 0 − 1) = −1. The text (second Check of §1.3, line 321) has the factor −½, and −½·(−2) = +1; the chain "= −1" that follows is therefore false at its first equality. The same roadmap computes the bracket correctly two layers earlier: the second Check of §0.1 gives (I + J)² = −2.

   The smallest change: replace "−½" by "½", so that the Check reads "I_u² = ½(I² + IJ + JI + J²) = −1". The test entry for this Check in `design/plan.json` carries the same expression and follows it.

**Summary.** The four remarks of the second round are all repaired, and the repaired passages (the monodromy of a conjugate pair in §5.2, the connection nθ₀ in §4.4, the symbol g_ℍ𝔹) survive recomputation. One Check that no earlier round sampled, in §1.3, contains an equality that is false as written (a sign slip in its middle term); it is the only finding, and its repair is one character. There is one small correction (a normalisation attributed to SZ24 in §4.6) and no format note.

## C01 — §4.6 says that SZ24's Definition 6.12 is the model here with L = 1; its potential is 2ν·log r, which is the model here at another scale.

The sentence that closes the definition of the ALG*_ν end (line 728–729) cites "SZ24, Definition 6.12, type I*_ν, which has L = 1". SZ24 takes the I*_ν end as a quotient of the I_(2ν) end, with V = 2ν·log r on S¹ × (ℝ² ∖ K) and no constant (SZ24 line 2057–2060), and does not give the length of the circle. Here the model with L = 1 has V = κ₀ + (ν/π)·log r over a circle of length 2π. Rescaling by L as in the Check of §4.8 (V′ = V/L² in the base coordinates x′ = L²x) gives the coefficient (ν/π)/L², which is 2ν for L² = 1/(2π); the circle factor then has length 2πL² = 1, exactly the length for which the flux 2ν·2π·ℓ of SZ24's potential is 2π·2ν, and the constant vanishes for κ₀ = −(ν/π)·log 2π. With a circle of length 2π instead, SZ24's potential would have flux 2π·(4πν), not an integer multiple of 2π. So a reader who sets L = 1 to compare with SZ24 gets the wrong coefficient of log r. Say instead that SZ24 fixes the scale and the constant (in the parameters here, L = (2π)^(−1/2) and κ₀ = −(ν/π)·log 2π, for a fibre of length 2π), or simply that SZ24 has no scale parameter.

## Questions for the author

None.

## Repairs of the second round, one by one

- F01 (monodromy in §5.2): repaired. "continuing a conjugate pair around a loop gives (z, w) ↦ P(z, w) + (a, b) with P ∈ SL(2, ℝ) and (a, b) ∈ ℂ² (SZ24, (3.5)); the real part of (a, b) is the translation part of the affine holonomy of ∇ along the loop". I read SZ24 (3.5) again (SZ24 lines 587–605): a general translation vector, as cited. The flat cylinder is now a Check of §5.2, and I recomputed it (table below).
- C01 (connection in §4.4): repaired. "the connection of the quotient bundle is nθ₀ (−nθ₀ for the reversed circle), of curvature ±n·∗d(1/(2|x|)) = ∗d((k − 2)/|x|)".
- C02 (two normalisations of g_𝔹): repaired. The quaternionic metric is g_ℍ𝔹 in §6.2 and in the planned unit, which now says "it is the quaternionic form of ½·g_𝔹 for the metric g_𝔹 of §5.7". I opened RealSemisimpleLieGroups §5.7 on main: g_𝔹(u, u) = 2(|u|²/(1 − |w|²) + |⟨u, w⟩|²/(1 − |w|²)²), so the restriction of g_ℍ𝔹 to ℂ^m is ½·g_𝔹, as the new sentence says.
- N01 ("not read" in the References): repaired; the five entries read "(…; uncertified)".

The repaired patterns elsewhere: no other statement attributes a monodromy group to a source; no other passage uses θ₀ on a quotient by roots of unity (the Check of §3.2 on ℍ/{±1} rescales fibre and base explicitly, recomputed below); the symbol g_𝔹 no longer occurs for the quaternionic ball.

## Review record

**Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm. This is a design: there is no `Suggested.lean`, so the Lean form, the one-tactic probe and the headline-statability check do not apply, and this lane does not elaborate. The dependency check reports

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 146 edges, 0 problem(s)

with no UPWARD or CYCLE line.

**The planned supplier addition** (quaternionic hyperbolic space, RealSemisimpleLieGroups, Layer 5). The supplier is on main, its Layer 5 still ends with §5.7 followed by its Examples, its README names no 5.8, and no board package or open pull request adds a unit to that layer; 5.8 is the next free id. The statement was recomputed in the second round; this round I rechecked what the repair added (the comparison with §5.7) and the Ricci value. It is written as a unit at the package stage; the design's plan records it as its one planned supplier statement.

**Supplier citations of the changed sections.** §4.4 and §5.2 cite no other roadmap. §6.2 and the planned unit do:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | RealSemisimpleLieGroups §5.6 | yes, main | yes | a free action, "for instance Λ torsion-free", gives the quotient of a free properly discontinuous action with a Riemannian covering |
| 6.2 | RealSemisimpleLieGroups §5.8 | planned addition | reviewed as part of this design | next free id of Layer 5 |
| 6.2 | RiemannianGeometry R4 item 7 | yes, main | yes | the passage on a free properly discontinuous group of smooth isometries of any Riemannian manifold |
| planned §5.8 | RealSemisimpleLieGroups §0.4 | yes, main | yes | matrix realizations, 𝔰𝔭(p, q) with θ(X) = −X* |
| planned §5.8 | RealSemisimpleLieGroups §5.3 | yes, main | yes | the invariant (Killing) metric |
| planned §5.8 | RealSemisimpleLieGroups §5.7 | yes, main | yes | g_𝔹 with the factor 2; n = 1 has curvature −2 |

The other supplier sections (HamiltonianReduction §R1.3, §R3.0; SmoothBundlesConnections B1.4, B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5; RiemannianGeometry §1.1, §1.3; LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 at its open head) were resolved again by heading this round and all exist; what each states was checked in the second round.

**Library names.** No backticked name is reported missing at the pins. Opened this round: `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` (`TauCeti/Geometry/Symplectic/Manifold/Kahler/Connection.lean`), `TauCeti.isCompact_unitary_quaternion` and `TauCeti.quaternionUnitaryIsometry` (`TauCeti/Analysis/Quaternion/UnitaryMatrix.lean`), `TauCeti.exists_almostComplexStructure_inner_eq_iff` (`TauCeti/Analysis/InnerProductSpace/HodgeStar/ComplexStructure.lean`), `CovariantDerivative.iteratedCovariantDerivative` (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/IteratedCovariantDerivative.lean`), `TauCeti.SmoothForm.descendedForm` (`TauCeti/Geometry/Manifold/DifferentialForm/Pullback/Descent.lean`).

**Adversarial table** (the sampled targets, the headlines, the repaired passages and the finding).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Kähler forms and σ | ℍ, basis 1, i, j, k | I(1, i, j, k) = (i, −1, k, −j); J(i) = −k, K(i) = j; ω_I = e⁰¹ + e²³, ω_J = e⁰² − e¹³, ω_K = e⁰³ + e¹²; ω_J ∧ ω_J = −2e⁰²¹³ = +2e⁰¹²³; σ(Iu, v) = −ω_K + iω_J = iσ(u, v) | true | none |
| 0.1 forms determine structure | general | (ω_K♭)⁻¹ω_J♭ = K⁻¹J = −KJ = I; I⁻¹K = −IK = J; J⁻¹I = −JI = K | true | none |
| 1.1 (headline 1) | unit S²; trace argument | ρ(e₁, Ie₁) = 1; Σ⟨R(e₁, e₂)e_l, Ie_l⟩ = −1 − 1 = −2, factor −½; tr(IA) = tr(J⁻¹IJA) = −tr(IA) | true | none |
| 1.3 twistor sphere | u = (1/√2, 1/√2, 0); A = diag(1, 1, −1) | I_u² = ½(I² + IJ + JI + J²) = ½(−1 + 0 − 1) = −1; the text's −½(…) = +1; (I, J, −K): IJ = K ≠ −K | Check false as written | R01 |
| 2.1 moment maps | right circle on ℍ at q = 1, v = j; adjoint action on 𝔤 ⊗ ℍ; left circle | dμ(j) = −½(ji − ij) = k; (⟨i·i, j⟩, ⟨j·i, j⟩, ⟨k·i, j⟩) = (0, 0, 1); I(A₀, A₁, A₂, A₃) = (−A₁, A₀, −A₃, A₂), d⟨μ₁, ξ⟩(v) term by term equals ω_I(ξ_X, v); [α, β] = [A₀, A₂] + [A₃, A₁] + i([A₀, A₃] + [A₁, A₂]); L_(e^(it))L_jL_(e^(−it)) = L_(je^(−2it)); g(Iξ, Jη) = g(Kξ, η) = −g(ξ, Kη) | true | none |
| 2.2 (headline 2) | diagonal circle on ℍ², ζ = 0 | jij = i, so (qju)i(qju)‾ = −qiq̄; e^(−it)j = je^(it) gives u ↦ ue^(2it); ⟨(v, vj), (qi, −qk)⟩ = ⟨v, qi⟩ − ⟨v, qi⟩ = 0; kernel argument: I_a v ∈ (T_xZ)^⊥ puts v in 𝔤·x + I_b𝔤·x + I_c𝔤·x | true | none |
| 3.1 (headline 3) | q = 1; F = −∗dV | dy(1, i, j, k) = (i, 0, −k, j), dy₁ ∧ dy₂ ∧ dy₃ ∧ θ = +e⁰¹²³, (ω₁, ω₂, ω₃) = (ω_I, ω_J, ω_K); dω_i = −dx_i ∧ F + ∂_iV dvol, zero for all i iff F = ∗dV; flux of ∗d(1/(2r)) = −½·4π = −2π; with F = −∗dV, dω_i = 2∂_iV dvol and the anti-self-dual triple is closed; ι_(∂_φ)ω_i = −dx_i | true | none |
| 3.2 multi-centre | V = 1/(2r) + h; N = 2; coefficient 1 | (1 + u)⁻¹ − (1 + u) = −(2u + u²)/(1 + u) with u = abs(q)²h, times P₀ gives −⟨qi, dq⟩²(2h + abs(q)²h²)/(1 + 2rh); (V − V₀)dx_j ∧ dx_k = h dx_j ∧ dx_k smooth; volume 2π·λ·(4π/3)ρ³; ℍ/{±1}: θ′ = 2θ, V′ = 4V, x′ = x/2, V′ = 2/(2abs(x′)); flux of 1/abs(x) is −4π | true | none |
| 4.1 instantons | scaling; ℝ⁴ ∖ 0 | abs(Rm)² ↦ c⁻⁴, dvol ↦ c⁴; Taub–NUT ∫r⁻⁶r² dr converges; unit S⁴: 2n(n − 1) = 24 against 6 for i < j, k < l | true | none |
| 4.2 asymptotic to a model end | the conformal test metric; composition; weights | abs(g_Euclid) = 2, 2(1 + abs(x)²)^(−1/2) ≥ 1/abs(x) iff 3abs(x)² ≥ 1; y ∉ φ({r ≥ R′}) has r(y) < cR′; X ∖ Φ({r > R′}) = U ∪ Φ({R ≤ r ≤ R′}); r^(−δ−k)/s^(−δ′−k) = r^(δ′−δ)V^((δ′+k)/2) → 0, s ≥ r | true | none |
| 4.3 ALE | Γ = ⟨L_i⟩; volume | iji⁻¹ = −j; (π²/2)(ρ⁴ − R⁴)/abs(Γ) | true | none |
| 4.4 ALF (repaired) | k = 3, 1, 0; R_j; two involutions | D_k potential c + (2k − 4)/(2abs(x)), Chern 4 − 2k; θ₀(qi/n) = 1/n; ±n·∗d(1/(2abs(x))): k = 3 gives ∗d(1/abs(x)), k = 1 gives ∗d(−1/abs(x)), k = 0 gives ∗d(−2/abs(x)); (qj)i(qj)‾ = −qiq̄; R_j*θ₀ = −θ₀; (R_αι)² = ι²; R_(α/2)ιR_(−α/2) = R_αι; CC21: order 4abs(e), k = 2 − e | true | none |
| 4.5 ALG | q = U + Vj; orders 1, 2, 3, 4, 6 | dU ∧ dV = (e⁰² − e¹³) + i(e⁰³ + e¹²); β ∈ {1; 1/2; 1/3, 2/3; 1/4, 3/4; 1/6, 5/6}; CVZ24 Table 2.1: τ = e^(2πi/3) for 1/6, 5/6, 1/3, 2/3 and i for 1/4, 3/4; sector area πβ(ρ² − R²) | true | none |
| 4.6 ALG* | σ's, ι, CVZ24 (2.7)–(2.9) | σ₂*Θ = Θ; dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV; σ₂σ₁ − σ₁σ₂: shift 4π² = 2ν·2π²/ν; ισ₂ι⁻¹ = (θ₁, θ₂ − 2π, θ₃ − 2πθ₁ + 2π²); ι² = σ₁; V(R) = 1; (ω_I, ω_J, ω_K) = (ω₃, −ω₂, ω₁), determinant +1; torus area (ν/π)·2π·(2π²/ν) = 4π²; volume (2π)³∫Vr dr/2 ≈ 2π³ρ²V | true | none |
| 4.6 against SZ24, Definition 6.12 | scale | coefficient of log r: ν/π here at L = 1, 2ν in SZ24; (ν/π)/L² = 2ν iff L² = 1/(2π); circle length 2πL² = 1; flux 2ν·2π·1 = 2π·2ν | "L = 1" does not hold | C01 |
| 4.8 ALH* | flux; growth; scaling | (2πb/A)·A = 2πb; (2/3)(2πb/A)^(1/2)z^(3/2); 2π·A·(2πb/A)ρ²/2 = 2π²bρ²; V′ = V/L², x′ = L²x, A′ = L⁴A, V′ = 2πbz′/A′; SZ24: area 2π, V = bz | true | none |
| 4.9 six types | exponents; ALF scaling | 4, 3, 2, 2, 1, 4/3; V′ = c/L² + (k + 1)/(2abs(x′)); N centres with c = 0: N/(2abs(x)), Chern −N, Γ = ℤ/N | true | none |
| 5.2 monodromy (repaired) | flat cylinder; C_β; sign of P | (z, w) ↦ (z + 1, w + i), Re(1, i) = (1, 0); P(1, i) has real part the first column of P; C_β: e^(2πiβ)z = cos·z + sin·w, e^(2πiβ)w = −sin·z + cos·w, no translation; with S = diag(1, −1), SJS = −J gives (SQS)ᵀJ(SQS) = J | true | none |
| 5.1, 5.2 Checks | F = z³/6; (x, x + y); P = (0, −1; 1, 0) | curvature of y(dx² + dy²) is 1/(2y³); w = (−1 + i)z has Re w = −x − y, τ = −1 + i; τ = (0·τ̃ + 1)/(−τ̃ + 0) = −1/τ̃ | true | none |
| 6.1 quaternion-Kähler | ℍP^m; rotating frame on ℍ² | (vi)u = (vu)(u⁻¹iu); diag(1, −1, …, −1) is −id on the horizontal space at [1 : 0 : …]; ½(L_i + R_i)(1, i, j, k) = (i, −1, 0, 0); [X, L_j] = L_k on the first factor only; ∇P_Q has 5 slots | true | none |
| 6.2 quaternionic hyperbolic space | differential; m = 1; Ricci; §5.7 | d = (A − yc)u(cx + d)⁻¹; R_s∘R_q∘R_s⁻¹ = R_(s⁻¹qs); m = 1: abs(dx)²/(1 − abs(x)²)², curvature 4·(−1) = −4; Ric = −(12 + 4m − 4) = −4(m + 2) = −½·8(m + 2); Re tr Y_v² = 2abs(v)²; restriction to ℂ^m equals ½·g_𝔹 of §5.7 | true | none |
| 7.1 ADHM | J²; moment maps against the convention; freeness; non-emptiness; level swap | J² = −1 on all four components; σ(u, v) = h(Ju, v) = tr(B₂B₁′ − B₁B₂′ + ji′ − ij′), and σ(ξ_X, v) = −tr(ξ·dμ_ℂ(v)); Im h(ξ_X, v) = −tr(ξ·dμ_ℝ(v)); Re and Im of −tr(ξμ_ℂ) give μ_J = ½(μ_ℂ − μ_ℂ*), iμ_K = ½(μ_ℂ + μ_ℂ*); compression to V′: 0 = t·dim V′; diagonal entries abs(c)² − abs(b₁)², abs(b_(m−1))² − abs(b_m)², abs(b_(n−1))² all t for abs(b_m)² = (n − m)t, abs(c)² = nt; swapped data: real part negated, μ_ℂ′ = μ_ℂ*; dimension 4n² + 4nr − 4n² | true | none |
| 7.2 Bogomolny equation | signs; scaling; normalisation | d* = (−1)^(3(p+1)+1)∗d∗: + on 2-forms, − on 1-forms; d_A*F = ∗[F, Φ] = [∇Φ, Φ]; ∗φ_λ*(dx_j ∧ dx_k) = λ²dx_i = λφ_λ*(dx_i); abs(t_a) = ½, iσ_a = −2t_a, profile 2coth 2r − 1/r; 4π = 12.566 = 12.409 + 0.157 | true | none |

**Duplication audit.** Searched main and the open heads by object again (hyperkähler quotient, moment map and triple; Gibbons–Hawking and Taub–NUT; gravitational instanton; quaternion-Kähler; special Kähler; ADHM and Bogomolny; quaternionic hyperbolic): the only hits are two physics roadmaps on horizon thermodynamics and cosmology for "Gibbons–Hawking" (a different object), LengthSpacesAndPointedLimitsDictionary naming gravitational-instanton roadmaps as consumers, and a reference key in YangMillsConnectionsAndCaloricGauge. The pinned Tau Ceti has no hyperkähler declaration. No open pull request changes this roadmap and none drops an id it cites; the only id found nowhere is the planned §5.8. No package under review on the board touches these objects.

Overlap check: read HamiltonianReduction, SeibergWittenTheory, PositiveMass, YangMillsConnectionsAndCaloricGauge; nothing shared (moment maps, levels and form descent stay with HamiltonianReduction and are cited; gauge identities and the pointwise Bogomol'nyi inequality in dimension four stay with YangMillsConnectionsAndCaloricGauge; SeibergWittenTheory owns the closed Spinᶜ theory and PositiveMass the asymptotically Euclidean ends and the ADM mass, neither a hyperkähler, instanton-end or monopole-moduli object).

**Completeness.** Every section has its hypotheses, locators and a `*Needs:*` line; every layer ends with Examples and Dependencies. Apart from R01 no Check is false, and none is passed by every candidate. The layers are worked back from the objects (linear algebra, structures, quotients, Gibbons–Hawking, ends, special Kähler, quaternion-Kähler, moduli) and follow no source.

**Headline theorems.** The three statements of the Summary agree with §1.1, §2.2 and §3.1, with the same hypotheses, and are true as stated (rows above). There is no Lean file at this stage.

**Copyright.** Compared this round, text beside text: §1.3 with Hit92 §2.1; §2.1 with Hit92 §3.3 and §3.6; §1.1 and §2.2 with Hit92 Theorems 2 and 3; §0.2 with SZ24 Definitions 2.9–2.10; §3.1 with SZ24 §3.1.1; §4.2 with CC21 Definition 2.1, CVZ24 Definitions 1.3 and 1.8 and Hei12 Definition 1.4; §4.4, §4.5, §4.6, §4.7, §4.8 with SZ24 Definitions 6.8, 6.11, 6.12, 6.15, 6.16 and CC21 §2; §4.5 and §4.6 with CVZ24 Definition 2.3 and §2.1; §4.8 with HSVZ22 §2.2; §5.2 with SZ24 Remark 3.10; §6.1 with Hum26 §2.3.2; §7.1 with Car11 §2 and KR24 §4. What is shared is formulas and definitional clauses of about a dozen words (the sentence on the metric of a definite triple is the closest); the routes, Checks and catches are the README's own. No table, figure or list is taken over: the README states the lattices of CVZ24's Table 2.1 in a sentence of its own.

Source independence: 15 passages compared with 9 sources, none shared; largest share SZ24, 30 of 138 citations by key; contents compared with SZ24 (Introduction, Preliminaries, the three cases of the regular region, singularities, classification of gravitational instantons): independent.

Research link: §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; §§2.2, 7.1, 7.3 that of Kottke–Rochon's L²-cohomology theorems; §6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, KR24 and Hum26 as read.

## Verified sound

- All four remarks of the second round repaired (list above); the changed lines of §4.4, §5.2, §6.2, the planned unit and the References read and recomputed.
- Dependency direction: 0 problems. Supplier citations of the changed sections resolved on main (6 rows); the remaining supplier sections resolved by heading.
- Sample of 15 targets (1.3, 2.1, 3.1, 3.2, 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.8, 4.9, 6.1, 6.2, 7.1): every locator into a readable source was opened and supports the statement, apart from the scale in C01. Read: Hit92 §2.1, Theorems 2 and 3, §3.3, §3.6; SZ24 abstract and Theorem 1.2, §2.4 with Definitions 2.9–2.10, §3.1.1, Definition 3.8, Remark 3.10, (3.5), Example 3.12, §6.4 with Definitions 6.8, 6.11, 6.12, 6.15, 6.16, the proof of Theorem 6.9, Remarks 6.10, 6.14; CVZ24 Definitions 1.1–1.3, the remark after (1.1), Definition 1.8, (2.1)–(2.10) with the rescaling after them, Definition 2.3, Table 2.1; CC21 §2 (models 1–6) and Definition 2.1; Hei12 Definition 1.4; HSVZ22 §2.2 with (2.18)–(2.20); Hum26 (2.24), §2.3.2, (2.27); Car11 §2 and §2.1; KR24 §4 with (4.1); NY03 §3.1 and the ADHM description in §3.3; Fre99 (1.4)–(1.5) and (2.2). All 17 cited works are in the manifest.
- 23 rows of computed values in the adversarial table; one Check false as written (R01), one attribution off (C01).
- Downstream use: an ALG* gravitational instanton of order n with parameters ν, κ₀, L (CVZ24, Definition 1.8; from the Downstream consumers), 6 clauses: complete hyperkähler 4-manifold with its triple → §1.1, §1.2; non-compact with curvature in L² → §4.1; non-flat → §4.1's separate hypothesis; model space with ν, κ₀ → §4.6; scale L → §4.6; diffeomorphism off a compact set with decay of metric and triple in s → §4.2 (closed-domain form, the variants with the triple and in a weight).
- Downstream use: the classification by ends (SZ24, Theorem 1.2), 4 clauses: non-flat gravitational instanton → §4.1; unique asymptotic cone → LengthSpacesAndPointedLimitsDictionary Layer 2; flat cone of dimension d → LengthSpacesAndPointedLimitsDictionary §3.5; one of the six types → §4.9.
- Downstream use: the L²-cohomology of the Nakajima metric (KR24, Theorem 4.5), 3 clauses: hyperkähler quotient → §2.2; the Nakajima metric g_n on the centred quotient → §7.1, with freeness proved there; the identification with the Hilbert scheme → outside this roadmap, cited (NY03 §3.1; Nak99).

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99 and AH88 are recorded as uncertified and were not read; each stands beside a readable witness or is cited for a statement the roadmap does not make.
- Outside the sample and not reopened this round: §7.3 with its KS15 locators, the remaining Fre99 locators of Layer 5, Hit92 §2.4, §3.8, §3.9 and §7, SZ24 Theorem 6.19, KR24 §6. For these I rely on the second round's table, whose rows carry computed values.
- The charge-one monopole of §7.2: normalisation, profile and action were recomputed; the residual of the full solution was not.
- No elaboration: the design has no Lean file.

## Source issues

- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy of a pair of conjugate special coordinates has purely imaginary translation part; it should allow complex translations whose real part is the affine translation, as its own (3.5) does; affects nothing.
- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of the ALG* end covers the standard involution of the plane and the rotation by π of the circle factor; it should be the reflection of the circle factor, as in CVZ24 §2.1, since a lift of the rotation preserves only one form of the triple; affects a stated result.
- **Gap** in SZ24 at Definition 6.12(1), printed page 38: the source gives the potential k·log r on the product of a circle and the plane without the length of the circle; it should say length 1 for a fibre of length 2π, so that the bundle has degree k; affects nothing.
- **Misprint** in Hum26 at §2.3.2, before (2.27), printed page 17: the source calls Z the unit ball of the bundle Q; it should be the unit sphere, the elements of square −1; affects nothing.
- **Misprint** in Car11 at §2, the real moment map, printed page 4: the source writes the last term as the row vector y times its adjoint, a scalar; it should be the adjoint times y, an n × n matrix; affects nothing.

## For the human reviewers

- Scope: §7.3 names the monopole moduli spaces M_k and M⁰_k, whose manifold and hyperkähler structure is cited (KS15 after (2.41); AH88, uncertified) and owned by no roadmap; whether a dictionary should name such objects is a scope decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04bc189c1db358bd481dd9e4b303c686a2367c4b", "job": "REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
