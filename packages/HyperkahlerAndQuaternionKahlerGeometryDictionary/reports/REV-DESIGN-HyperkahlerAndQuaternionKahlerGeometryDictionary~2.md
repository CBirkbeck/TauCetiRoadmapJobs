<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35877#issuecomment-7768480358 -->
Review (claude) of d0801cb

Verdict: needs_changes

**Source independence:** 14 passages compared with 9 sources, none shared; largest share SZ24, 29 of 135 citations by key; contents compared with SZ24 (Introduction, Preliminaries, geometric structures on the regular region, singularities, Classification of gravitational instantons): independent.

**Research link:** §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; §§2.2, 7.1, 7.3 that of Kottke–Rochon's L²-cohomology theorems; §6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, Hum26 as read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The last sentence of "Change of conjugate pair" in §5.2 is false: the monodromy of a conjugate pair of special coordinates need not have purely imaginary translation part.

   An implementer of §5.2 is asked to prove, as part of the Prove list, that "in dimension one the affine monodromy lies in iℝ² ⋊ SL(2, ℝ) (SZ24, Remark 3.10)" (lines 911–912). Take the flat cylinder M = ℂ/ℤ with ω = dx ∧ dy and ∇ the trivial connection. It is special Kähler (∇I = 0, the first Check of §5.1). Locally (x, y) are flat Darboux coordinates, z = x + iy is special and adapted, and w = iz is conjugate (Re w = −y), with τ = i. Continuing once around the generator of π₁ gives (z, w) ↦ (z + 1, w + i): the linear part is the identity and the translation part is (1, i), which is not in iℝ². No other choice of conjugate pair helps: by the sentence just before (Fre99, Proposition 1.38(d)) another pair is P(z, w) + (a, b) with P real symplectic, its translation part is P(1, i) = (A + Bi, C + Di), and this is purely imaginary only if A = C = 0, impossible for an invertible P. So the statement contradicts the first half of the same bullet, which correctly allows a, b ∈ ℂⁿ.

   The source has the same slip. SZ24 says, a few lines before Definition 3.8 (SZ24 line 566), that the affine structure has monodromy in ℝ² ⋊ SL(2, ℝ), and its (3.5) (SZ24 lines 587–605) writes the monodromy of (z, w) with a general translation vector; Remark 3.10 (SZ24 line 581) then says √−1ℝ² ⋊ SL(2, ℝ). The real part of the translation of (z, w) is the translation of the flat affine structure in the coordinates (x, −y), so it vanishes only when the affine holonomy of ∇ is linear.

   The smallest change: "In dimension one the monodromy of a conjugate pair around a loop is (z, w) ↦ P(z, w) + (a, b) with P ∈ SL(2, ℝ) and (a, b) ∈ ℂ² (SZ24, (3.5)); the real part of (a, b) is the translation part of the affine holonomy of ∇ in the coordinates (x, −y), so (a, b) ∈ iℝ² exactly when that holonomy is linear, as for the cones C_β." On the cylinder this gives real part (1, 0), the holonomy x ↦ x + 1, as it should. The cylinder would make a good negative Check; the locator of §5.2 in `design/plan.json` ("SZ24 Remark 3.10") follows the sentence.

**Summary.** The ten remarks of the first round are all repaired, and the repaired passages (the closed-domain definition of "asymptotic to a model end", the scale parameters of the ALG* and ALH* families, the freeness of the ADHM action) survive recomputation. One statement that no repair touched is false: §5.2 asks for a proof that in dimension one the monodromy of a conjugate pair has purely imaginary translation part, which fails on the flat cylinder; the sentence reproduces a slip of its source. That is the only finding; there are two small corrections and one format note, none blocking.

## C01 — In §4.4 the form that descends to the connection of the D_k construction is nθ₀, not θ₀.

The route for the involution (lines 659–662) says that on the quotient of ℍ ∖ 0 by the n-th roots of unity "the connection θ₀ descended from ℍ has curvature ∗d((k − 2)/|x|)". On the quotient the circle of length 2π is q ↦ qe^(iφ/n), whose generator is ∂_φ/n, so θ₀ takes the value 1/n on it and has curvature ∗d(1/(2|x|)); the connection in the sense of the Conventions is nθ₀ (−nθ₀ when the circle acts in reverse), and its curvature is ±n·∗d(1/(2|x|)) = ∗d((k − 2)/|x|) in both cases (k > 2: n/2 = k − 2; k < 2: −n/2 = k − 2). The conclusion is unaffected, since R_j*θ₀ = −θ₀ gives the same for ±nθ₀. Write "the connection nθ₀ (−nθ₀ for the reversed circle)".

## C02 — The metric g_𝔹 planned for RealSemisimpleLieGroups §5.8 is normalised differently from the g_𝔹 of the section it follows.

RealSemisimpleLieGroups §5.7 defines g_𝔹 on the complex ball with a factor 2 (for n = 1 it is 2|dw|²/(1 − |w|²)², curvature −2, Killing metric 2(n + 1)g_𝔹). The statement under "From TauCetiRoadmap.RealSemisimpleLieGroups" defines g_𝔹 on the quaternionic ball without that factor (m = 1: |dx|²/(1 − |x|²)², curvature −4, Killing metric 8(m + 2)g_𝔹). Both are internally correct (I recomputed 8(m + 2) from the Killing form 4(m + 2) Re tr(XY) and Re tr(Y_v²) = 2|v|², and Ric = −4(m + 2) both from the plane count and from Ric = −½B), and the choice −4 is the one Hum26 (2.27) uses. But a reader of Layer 5 of the supplier meets one symbol with two normalisations in adjacent sections. When the unit is written, say in it that this g_𝔹 is the analogue of ½ of §5.7's (holomorphic curvature −4 instead of −2), or give it its own symbol.

## N01 — "not read" in five entries of the References is a note about the writing of the text.

"(HKLR87; not read, uncertified)" and the four like it: the introductory sentence of the References already says how the five works are used; "not read" can go.

## Repairs of the first round, one by one

- F01 (Summary, Gibbons–Hawking): repaired. "the triple dx_i ∧ θ + V dx_j ∧ dx_k is a hyperkähler triple for the metric V g + V⁻¹θ² exactly when dθ = ∗dV"; the instance F = −∗dV is the last Check of §3.1.
- F02 (composition in §4.2): repaired, with a stronger change than asked. The definition now uses "a diffeomorphism Φ from the manifold with boundary {r ≥ R} onto X ∖ U", U open with compact closure, and the composition statement carries "c⁻¹r ≤ r ∘ φ ≤ cr for some c ≥ 1" and R′ ≥ cR. I rechecked the fixer's objection to my predecessor's repair and it holds (table below).
- F03 (scale of ALG* and ALH*): repaired. §4.6: "the metric L²g_(κ₀) and the triple L²ω^(κ₀)"; §4.8: "with T² flat of area A … potential V = 2πbz/A"; §4.9 lists (ν, κ₀, L) and (b, A) and has the Check that every family is closed under scaling.
- F04 (freeness of the ADHM action): repaired. §7.1 has the item "Freeness. For t ≠ 0, U(n) acts freely on the level, and on the centred level", with the trace route, and a non-emptiness Check.
- C01 (quaternionic lines): repaired ("the quaternionic line through q ≠ 0 is ℍq. The right lines qℍ are not quaternionic in this sense").
- C02 (locator in §6.2): repaired ("sectional curvature −4 (Hum26 (2.27), citing Bes87 (14.44)), and every sectional curvature lies in [−4, −1] (RealSemisimpleLieGroups §5.8)").
- C03 (monopole consumers): repaired ("a statement about the Riemannian manifold M⁰_k also needs the smoothness and the hyperkähler property …, which §7.3 cites and which lie outside this roadmap").
- C04 (structure groups in §7.2): repaired ("a compact matrix structure group in the sense of YangMillsConnectionsAndCaloricGauge §1.1 (a closed subgroup of the unitary group U(N) …)").
- N01 (wording about the planned section): repaired as far as a design can be; the statement of §5.8 still stands in the supplier contracts and becomes the supplier unit at the package stage.
- N02 (CVZ24 Table 2.1): repaired ("CVZ24, Table 2.1, whose columns are the seven values β < 1"); the table at CVZ24 lines 340–345 has exactly those seven.

The repaired patterns were searched for elsewhere: no other "exactly when" about a metric rather than a triple; no other family of §4.3–§4.8 lacks its scale (ALE: q ↦ Lq; ALF: c′ = c/L²; ALG: LΛ; ALH: L²h); no other definition is conditional on an unowned fact (the monopole moduli spaces of §7.3 are named as sets, with the existence theorems cited as such).

## Review record

**Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm. This is a design: there is no `Suggested.lean`, so the Lean form, the one-tactic probe and elaboration do not apply (this lane does not elaborate). The dependency check reports

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 146 edges, 0 problem(s)

with no UPWARD or CYCLE line.

**The planned supplier addition** (quaternionic hyperbolic space, RealSemisimpleLieGroups, Layer 5). RealSemisimpleLieGroups is an active roadmap on main; its Layer 5 ends with §5.7 and the README names no 5.8, so 5.8 is the next free id; no board package and no open pull request adds a section to that layer. Recomputed: the chart action from g = [[d, c], [b, A]] is x ↦ (Ax + b)(cx + d)⁻¹; Y_v = [[0, v*], [v, 0]] satisfies Y*J + JY = 0 for J = diag(1, −1, …, −1); exp(tY_v)·0 = tv + O(t³); the form must be conjugate-linear in the first slot for right scalars, as written; Killing form 4(m + 2) Re tr (from (2n + 2) tr on 𝔰𝔭_(2n)(ℂ), n = m + 1, tr_ℂ = 2 Re tr_ℍ); B(Y_v, Y_v) = 8(m + 2)|v|²; m = 1: curvature −4/24 = −1/6 = −1/(2(n − 1)) for 𝔰𝔬(4, 1); Ric = −(3·4 + (4m − 4)) = −4(m + 2) = −½·8(m + 2). Sound as planned; C02 is the one remark.

**Supplier citations** (every cited section, resolved on main; LengthSpacesAndPointedLimitsDictionary at its open head).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1, 2.2 | HamiltonianReduction §R1.3, §R3.0 (not §R3.0a) | yes | yes | headings "Moment maps and their operations", "Shared level data"; §R3.0a is the single-moment-map reduction |
| 1.1, 5.1 | ComplexKahlerGeometry §1.3, §6.1 | yes | yes | |
| 4.5 | ComplexKahlerGeometry §7.6 | yes | yes | E/L for a full lattice, with `Submodule.instLieAddGroupOrbitRelQuotient` |
| 4.5, 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes, open head | yes | C_β "over a circle of length 2πβ" is a Check of §3.5; earlier in the merge order |
| 2.2 | SmoothBundlesConnections B1.4 | yes | yes | |
| 3.1, 3.2, 4.4, 4.6, 4.8 | SmoothBundlesConnections B6.2, B6.3, B6.5 | yes | yes | B6.5: equal-curvature gauge classes on a fixed bundle are a torsor for H¹_dR/(2π·H¹(ℤ)), which is "unique up to gauge and flat connections" |
| 3.1, 5.1, 7.2, 7.3 | SmoothBundlesConnections B2.2, B3.1, B4.1, B4.2, B5.2 | yes | yes (headings and opening statements) | |
| 1.1, 6.1 | RiemannianGeometry §1.1, §1.3 | yes | yes | §1.3 has the HP^d quotient metrics |
| 1.1, 4.3, 6.2 | RiemannianGeometry R4 item 7 | yes | yes | item 7 contains the passage on free properly discontinuous groups of isometries of any Riemannian manifold |
| 3.1, 4.1, 7.2 | DifferentialGeometry 12.3, 12.4, Layers 0–2 | yes | yes | |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes | yes | §1.1: closed subgroup of `Matrix.unitaryGroup (Fin N) ℂ` with an Ad(G)-invariant inner product; F = dA + ½[A ∧ A] in its Conventions |
| 6.2 | RealSemisimpleLieGroups §0.4, §5.6 | yes | yes | §5.6: free action (for instance torsion-free Λ) gives a complete locally symmetric quotient |
| 6.2 | RealSemisimpleLieGroups §5.8 | planned addition | reviewed above | written as a unit at the package stage |
| 1.1, 1.3 (Checks) | K3Surfaces §2.1, §5.2 | yes | yes | |

**Library names.** The 54 backticked names all resolve at the pins. Opened this round: `Bundle.ContMDiffRiemannianMetric.quotient` and `…isLocalRiemannianIsometry_quotient` (`TauCeti/Geometry/Manifold/Riemannian/Pullback/Descent.lean`); `TauCeti.SmoothForm.descend` with its additive form `addDescend` (`TauCeti/Geometry/Manifold/DifferentialForm/Quotient.lean`); `TauCeti.SmoothTwoForm.Compatible.metric` (`TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/CompatibleMetric.lean`, "the smooth Riemannian metric σ(·, J·)"); `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` (`TauCeti/Geometry/Manifold/Riemannian/AlmostComplex.lean`, ω_x(u, w) = ⟪J_x u, w⟫); `TauCeti.instIsManifoldAddQuotient`; `TauCeti.selfDualSubspace` and `TauCeti.SmoothForm.selfDualForms` (`TauCeti/Geometry/Manifold/Riemannian/SelfDual/Basic.lean`); `TauCeti.SmoothForm.hodgeStar` (`TauCeti/Geometry/Manifold/Riemannian/HodgeStar/Basic.lean`); `TauCeti.regularLevelChartedSpace` and its three companions (`TauCeti/Geometry/Manifold/RegularValue/Level/Basic.lean`); Mathlib `properlyDiscontinuousSMul_iff_properSMul` (`Mathlib/Topology/Algebra/ProperAction/CompactlyGenerated.lean`), `InnerProductSpace.HarmonicOnNhd`, `IsZLattice`.

**Adversarial table** (the sampled targets, the headlines, the repaired passages and the finding).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 stabilisers; forms determine structure | ℍ, m = 1; scaling by 2 | maps commuting with L_i, L_j, L_k are q ↦ qa; I(1, i, j, k) = (i, −1, k, −j); R_iR_j = R_(ji) = −R_k; scaling multiplies ω_a by 4 | true | none |
| 0.2 metric of a definite triple | cω; A ∈ GL(3); (ω_I, ω_J, ω_J + ω_K) | Q ↦ c²Q, volume × c², metric × c; det(AQAᵀ)^(1/3) = abs(det A)^(2/3) det(Q)^(1/3), metric × abs(det A)^(1/3); Q rows (1,0,0),(0,1,1),(0,1,2), det 1, norm² of ω_J + ω_K = 4 | true | none |
| 1.1 Ricci-form factor (headline 1) | unit S² | ρ(e₁, Ie₁) = 1; ⟨R(e₁,e₂)e₁, e₂⟩ + ⟨R(e₁,e₂)e₂, −e₁⟩ = −1 − 1 = −2; factor −½ | true | none |
| 2.1 moment maps | left circle on ℍ; σ(u, Iv) | ω_I(iq, v) = −⟨q, v⟩ = d(−½abs(q)²)(v); L_iL_jL_i⁻¹ = L_(−j); g(Iξ, Jη) = −g(ξ, Kη) | true | none |
| 2.2 quotient (headline 2) | diagonal circle on ℍ², ζ = 0 | (qju)i(qju)‾ = −q(jij)q̄ = −qiq̄; e^(−it)j = je^(it), so u ↦ ue^(2it); ⟨(v, vj), (qi, −qk)⟩ = ⟨v, qi⟩ − ⟨v, qi⟩ = 0; slice metric 2abs(dq)² | true | none |
| Conventions / 3.1 (headline 3) | q = 1 | dy(1, i, j, k) = (i, 0, −k, j); dy₁ ∧ dy₂ ∧ dy₃ ∧ θ = +dx₀₁₂₃; ω₁ = e⁰¹ + e²³; flux of ∗d(1/(2r)) = −2π; dω_i = −dx_i ∧ F + ∂_iV dvol | true | none |
| 3.2 smooth extension | V = 1/(2r) + h | V/V₀ = 1 + 2rh; (1 + 2rh)⁻¹ − (1 + 2rh) = −(4rh + 4r²h²)/(1 + 2rh); times P₀ = ⟨qi, dq⟩²/abs(q)² gives −⟨qi, dq⟩²(2h + abs(q)²h²)/(1 + 2rh); Taub–NUT volume 2π·λ·(4π/3)ρ³ = (8π²λ/3)ρ³; ℍ/{±1}: V′ = 4V = 2/(2abs(x′)), x′ = x/2 | true | none |
| 4.1 instantons | scaling | abs(Rm)² ↦ c⁻⁴, dvol ↦ c⁴; Taub–NUT ∫r⁻⁶r²dr converges | true | none |
| 4.2 closed-domain definition | T³ × ℝ with ψ; ℝ⁴ | open domain: Φ*g − g_E = (ψ′² − 1)dt² = 0 for t ≥ R + 2, complement of Φ({r > R′}) = T³ × (−∞, ψ(R′)], not compact; closed domain: X ∖ U ≅ T³ × [R, ∞) has one end, T³ × ℝ has two; X ∖ Φ({r > R′}) = U ∪ Φ({R ≤ r ≤ R′}) is closed (Φ is open on {r > R}) inside a compact set | repaired definition true | none |
| 4.2 composition | φ with c⁻¹r ≤ r∘φ ≤ cr; φ = (−t, −x), r = e^t | φ({r ≥ R′}) ⊆ {r ≥ R′/c} ⊆ {r ≥ R}; y outside the image has r(y) < cR′; bound C·r(φ(y))^(−δ−k) ≤ C c^(δ+k) r(y)^(−δ−k); second instance r∘φ = 1/r, excluded | true | none |
| 4.2 weights | s = rV^(1/2), V ≥ 1 | r^(−δ−k)/s^(−δ′−k) = r^(δ′−δ)V^((δ′+k)/2) → 0; s ≥ r | true | none |
| 4.3 ALE | Γ = ⟨L_i⟩; volume | iji⁻¹ = −j; (π²/2)(ρ⁴ − R⁴)/abs(Γ) | true | none |
| 4.4 ALF | k > 2, k < 2; R_j; two involutions | Chern 4 − 2k = ∓n; curvature of ±nθ₀ is ±n∗d(1/(2abs(x))) = ∗d((k − 2)/abs(x)); (qj)i(qj)‾ = −qiq̄; R_j*θ₀ = V⟨qjij⁻¹, ·⟩ = −θ₀; R_(α/2)ιR_(−α/2) = R_αι; order 2n = 4abs(k − 2) | true; θ₀ should read nθ₀ | C01 |
| 4.5 ALG | q = U + Vj; β = 2/5 | dU ∧ dV = (e⁰² − e¹³) + i(e⁰³ + e¹²); orders 1, 2, 3, 4, 6 give 1; 1/2; 1/3, 2/3; 1/4, 3/4; 1/6, 5/6; volume πβ(ρ² − R²)·Area | true | none |
| 4.6 ALG* | σ's, ι, scale L | σ₂*Θ = Θ; dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV (∗dr = r dθ₁ ∧ dθ₂); σ₂σ₁ − σ₁σ₂ shift 4π² = 2ν·2π²/ν; ισ₂ι⁻¹ = (θ₁, θ₂ − 2π, θ₃ − 2πθ₁ + 2π²); ι² = σ₁; V(R) = 1; torus area 4π², L: 4π²L²; volume 4π³∫Vr dr ≈ 2π³ρ²V | true | none |
| 4.6 against CVZ24 (2.7)–(2.9) | read at CVZ24 lines 262–270 | ω_I = V dx ∧ dy + dθ₂ ∧ Θ = ω₃; ω_J = −(dy ∧ Θ + V dθ₂ ∧ dx) = −ω₂; ω_K = ω₁; determinant of the matrix +1 | true | none |
| 4.6 Catch on SZ24, Definition 6.12(2) | lift of (−x, −y, θ₂ + π) | base map preserves orientation and V, hence ∗dV, so Θ ↦ Θ; ω₁ ↦ −ω₁, ω₂ ↦ −ω₂, ω₃ ↦ ω₃ | catch holds | none |
| 4.7 ALH | Gibbons–Hawking with V ≡ 1 | with y = (−x₂, x₁, φ), an oriented orthonormal frame, dt ∧ dy₁ + dy₂ ∧ dy₃ = dx₁ ∧ dφ + dx₂ ∧ dt = ω₁, and likewise ω₂, ω₃: the triple is exactly the ALH triple | true | none |
| 4.8 ALH* | flux; growth; scaling | (2πb/A)·A = 2πb; ∫(2πbz/A)^(1/2)dz = (2/3)(2πb/A)^(1/2)z^(3/2); 2π·A·(2πb/A)ρ²/2 = 2π²bρ²; V′ = V/L², x′ = L²x, A′ = L⁴A, V′ = 2πbz′/A′; (AV)(4π²/V) = 4π²A | true | none |
| 4.9 six types | exponents; scaling of each family | 4, 3, 2, 2, 1, 4/3; ALF: c/L² + (k + 1)/(2abs(x′)); ALG: LΛ; ALG and ALG* separated by virtually abelian against virtually Heisenberg ends | true | none |
| 5.2 monodromy of a conjugate pair | flat cylinder ℂ/ℤ; cone C_β | cylinder: (z, w) ↦ (z + 1, w + i), translation (1, i) ∉ iℝ²; P(1, i) = (A + Bi, C + Di) never purely imaginary; cone: (cos·z + sin·w, −sin·z + cos·w), no translation | false as stated | R01 |
| 5.2 prepotential and change of pair | flat ℂ; P = (0, −1, 1, 0) | i∂∂̄ of ½Im(w z̄) = (i/2)Im τ dz ∧ dz̄; τ = (C + Dτ̃)(A + Bτ̃)⁻¹ = −1/τ̃ | true | none |
| 5.1 Checks | F = z³/6; (x, y + x²) | curvature of y(dx² + dy²): −(1/2y)Δ log y = 1/(2y³); Δ(y + x²) = 2 | true | none |
| 6.1 quaternion-Kähler | rotating frame on ℍ²; tensor count | X(1, i, j, k) = (i, −1, 0, 0); [X, L_j] = ½[L_i, L_j] = L_k on the first factor only; P_Q has 4 slots, ∇P_Q 5, sign (−1)⁵ | true | none |
| 6.2 quaternionic hyperbolic space | differential; m = 1; Ricci | d(u) = (A − yc)u(cx + d)⁻¹; R_q ↦ R_(s⁻¹qs); ⟨x, uq⟩ = ⟨x, u⟩q so R_q is orthogonal for g_𝔹; m = 1: abs(dx)²/(1 − abs(x)²)², curvature −4; Ric = −4(m + 2) | true | C02 |
| 7.1 ADHM (repaired) | J²; freeness; non-emptiness; level swap | J² = −1 on each of the four components; compression: tr P[B, B*]P = 0, Pii*P = 0, Pj*jP = 0, so 0 = t·dim V′; diagonal entries abs(c)² − abs(b₁)², abs(b_(m−1))² − abs(b_m)², abs(b_(n−1))² all equal t for abs(b_m)² = (n − m)t, abs(c)² = nt; swapped data: μ_ℂ′ = −[B₁*, B₂*] + (ij)* = μ_ℂ*, real part negated; dimension 4n² + 4nr − 4n² | true | none |
| 7.2 Bogomolny equation | signs; scaling; charge one | d* = ∗d∗ on 2-forms and −∗d∗ on 1-forms in dimension 3; d_A*F = ∗[F, Φ] = [∇Φ, Φ]; ∗φ_λ*(dx_j ∧ dx_k) = λ²dx_i = λφ_λ*(dx_i); W ≈ 2r/3 and coth 2r − 1/(2r) ≈ 2r/3 at 0, 1 − 1/(2r) at infinity; action 2·2πk = 4π; tail 2π/40 = 0.157, 12.566 − 0.157 = 12.409 | true | none |
| 7.3 Catch on KS15 after (2.42) | t = π/m | exp(π iσ₃) = −1, central, so the action has effective period π/m | catch holds | none |

**Duplication audit.** Searched main and the open heads by object (hyperkähler quotient and moment map, Gibbons–Hawking, Taub–NUT, gravitational instanton, special Kähler, quaternion-Kähler, quaternionic hyperbolic, ADHM, Bogomolny): hyperkähler structures occur only as the K3 case in K3Surfaces (cited as Checks); "Gibbons–Hawking" otherwise only in two physics roadmaps on horizon thermodynamics, a different object; "Bogomolny" in YangMillsConnectionsAndCaloricGauge only as a reference key; quaternionic hyperbolic lattices only in a bibliography entry of GeometryOfNumbersAndQuadraticArithmetic; LengthSpacesAndPointedLimitsDictionary names gravitational-instanton roadmaps as consumers and owns the cones C_β, which this design cites. The pinned libraries have none of the objects defined here. No open pull request changes this roadmap and none drops an id it cites; the only id found nowhere is the planned §5.8.

Overlap check: read HamiltonianReduction, SeibergWittenTheory, PositiveMass, YangMillsConnectionsAndCaloricGauge; nothing shared (moment maps and descent stay with HamiltonianReduction, gauge identities with YangMillsConnectionsAndCaloricGauge; none states a hyperkähler, instanton-end or monopole-moduli object).

**Completeness.** Every section has hypotheses, locators and a `*Needs:*` line; every layer has Examples and Dependencies. No Check is false, and I found none that every candidate passes. The layers are worked back from the objects and follow no source's order.

**Headline theorems.** The three statements of the Summary agree with §1.1, §2.2 and §3.1 and are true as stated. There is no Lean file at this stage.

**Copyright.** Compared this round: §0.2 with SZ24 Definitions 2.9–2.10; §4.4–§4.8 with SZ24 Definitions 6.8, 6.11, 6.12, 6.15, 6.16 and with CC21 §2 (models 1–6) and Definition 2.1; §4.2 and §4.6 with CVZ24 Definitions 1.3, 1.8, §2.1 and Definition 2.3; §0.1, §1.1, §2.1, §2.2 with Hit92 §3.1, Theorems 2 and 3, §3.6, §3.8, §3.9; §4.8 with HSVZ22 §2.2; §6.1 with Hum26 §2.3.2; §7.2 with KS15 (1.1)–(1.3) and Definition 2.6; §5.2 with Fre99 Definition 1.37 and Proposition 1.38 and with SZ24 Remark 3.10. What is shared is formulas and definitional clauses of about a dozen words (the uniqueness clauses of Fre99 Proposition 1.38 and the sentence on the metric of a definite triple are the closest); routes, Checks and catches are the README's own. No table, figure or list is taken over.

Source independence: 14 passages compared with 9 sources, none shared; largest share SZ24, 29 of 135 citations by key; contents compared with SZ24 (Introduction, Preliminaries, geometric structures on the regular region, singularities, Classification of gravitational instantons): independent.

Research link: §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; §§2.2, 7.1, 7.3 that of Kottke–Rochon's L²-cohomology theorems; §6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, Hum26 as read.

## Verified sound

- All ten remarks of the first round repaired (list above); 187 changed lines of the README read and recomputed.
- Dependency direction: 0 problems. 15 groups of supplier citations resolved at the current heads; 54 library names resolved at the pins.
- Sample of 15 targets (0.1, 0.2, 2.1, 3.2, 4.1, 4.3, 4.4, 4.5, 4.6, 4.7, 4.8, 4.9, 6.1, 6.2, 7.2): every locator into a readable source was opened and supports the statement. Read: SZ24 §2.4 with Definitions 2.9–2.10, §3.1.1, Definition 3.8, Remark 3.10, (3.5), Example 3.12, §6.4 with Definitions 6.8, 6.11, 6.12, 6.15, 6.16, Theorem 6.9 with its proof, Remarks 6.10, 6.14; CVZ24 Definitions 1.1–1.3, 1.8, (2.6)–(2.10), Definition 2.3, Table 2.1; CC21 §2 and Definition 2.1; Hit92 §2.1, §2.4, §3.1–§3.3, §3.6, §3.8, §3.9, §7.1; HSVZ22 §2.2 with (2.18)–(2.20); Hei12 Definition 1.4; Hum26 (2.20), (2.24), §2.3.2, (2.27); KS15 (1.1)–(1.3), Definition 2.6 and the paragraph after it, (2.38), (2.42), (2.53); Fre99 Definition 1.37, Proposition 1.38, Remarks 1.17–1.20, 1.35. All 17 cited works are in the manifest.
- 28 rows of computed values in the adversarial table; one statement false (R01).
- Downstream use: an ALG* gravitational instanton of order n with parameters ν, κ₀, L (CVZ24, Definition 1.8; from the Downstream consumers), 6 clauses: complete hyperkähler 4-manifold with its triple → §1.1, §1.2; non-compact with curvature in L² → §4.1; non-flat → §4.1's separate hypothesis; model space with ν, κ₀ → §4.6; scale L → §4.6; diffeomorphism off a compact set with decay of metric and triple in s → §4.2 (closed-domain form, variants with the triple and in a weight).
- Downstream use: the classification by ends (SZ24, Theorem 1.2), 4 clauses: non-flat gravitational instanton → §4.1; unique asymptotic cone → LengthSpacesAndPointedLimitsDictionary Layer 2; flat cone of dimension d → LengthSpacesAndPointedLimitsDictionary §3.5; one of the six types → §4.9, closed under scaling.
- Downstream use: the L²-cohomology of the Nakajima metric (KR24, Theorem 4.5), 3 clauses: hyperkähler quotient → §2.2; the Nakajima metric g_n on the centred quotient → §7.1, with freeness proved there; the identification with the Hilbert scheme → outside this roadmap, cited (NY03 §3.1; Nak99).

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99, AH88 are recorded as uncertified and were not read; each stands beside a readable witness or is cited for a statement the roadmap does not make.
- Outside the sample and not opened this round: NY03 §3.1 and §3.3, Car11 §2, KR24 §4 and §6, KS15 Definitions 2.7, 2.9, 2.10 and (1.4)–(1.7), (2.54), (2.55), SZ24 Theorem 6.19. For these I rely on the first round, which read Car11 §2 and the KS15 places.
- The charge-one monopole of §7.2 was checked to leading order at the origin and at infinity and through its action; the residual of the full solution was not recomputed.
- The numerical agreement of the ADHM moment maps with the three Kähler forms is the first round's (its table carries the values); this round rechecked equivariance, J² = −1, freeness, non-emptiness and the level swap by hand.
- No elaboration: the design has no Lean file.

## Source issues

- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy of a pair of conjugate special coordinates lies in the semidirect product of purely imaginary translations with SL(2, ℝ); it should be complex translations whose real part is the affine translation, as its own (3.5) allows; affects nothing.
- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of the ALG* end covers the standard involution of the plane and the rotation by π of the circle factor; it should be the reflection of the circle factor, as in CVZ24 §2.1, since a lift of the rotation preserves only one form of the triple; affects a stated result.
- **Error** in KS15 after (2.42), printed page 18: the source says the circle action on framed monopoles of mass m is non-trivial for 0 < t < 2π/m; it should be for 0 < t < π/m, since at t = π/m the transformation is minus a framed one and −1 acts trivially; affects nothing.
- **Misprint** in Hum26 at §2.3.2, before (2.27), printed page 17: the source calls Z the unit ball of the bundle Q; it should be the unit sphere, the elements of square −1; affects nothing.

## For the human reviewers

- Scope: §7.3 names the monopole moduli spaces M_k and M⁰_k, whose manifold and hyperkähler structure is cited (KS15 after (2.41); AH88, not read) and owned by no roadmap; whether a dictionary should name such objects is a scope decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d0801cb1b5ca26770637a0628791176df7fac1ae", "job": "REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
