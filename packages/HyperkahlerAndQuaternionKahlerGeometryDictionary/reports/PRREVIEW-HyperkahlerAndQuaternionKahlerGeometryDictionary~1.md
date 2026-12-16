# Review of HyperkahlerAndQuaternionKahlerGeometryDictionary (pull request #6774 at 4c4ca03)

**Verdict:** accepted

**Summary.** In the sampled sections, the four Lean headlines and the supplier section RealSemisimpleLieGroups §5.8, nothing stated is false, vacuous or unowned, and none of it overclaims. `Suggested.lean` elaborates with `sorry` as its only warning, and the dependency check reports no problems. Two small corrections remain: a weak Hitchin locator in §1.1, and the host roadmap of §5.8 does not list the new section in its scope or ordering. Eight problems in the cited sources are recorded below. The README already flags and corrects the three that touch its definitions.

## C01 — §1.1 cites Hit92 §2.1 for the definition of a hyperkähler structure; Hitchin states the definition in §1.1

Hit92 gives the definition in §1.1 of its introduction: three covariant constant orthogonal automorphisms satisfying the quaternion relations. §2.1 only recalls it before introducing the structures I_u. §1.3 is right to cite §2.1 for I_u. In §1.1, write "Hit92 §1.1" next to CVZ24, Definition 1.1.

## C02 — RealSemisimpleLieGroups' Scope and Ordering do not mention the new §5.8

The supplier addition puts §5.8 (quaternionic hyperbolic space) at the end of Layer 5, but leaves three paragraphs of the host roadmap unchanged:

- **Scope and ownership.** The Layer 5 bullet still lists complex hyperbolic space as the last object owned. Add "quaternionic hyperbolic space, the symmetric space of Sp(m, 1), in its ball model with its invariant metric and curvature".
- **Ordering.** The Layer 5 sentence stops at "§5.7 needs §5.5". Add "§5.8 needs §5.3 and §5.7".
- **Downstream consumers.** Quaternion-Kähler geometry (this roadmap's §6.2) is not named; add it.

As written, a reader who checks the host roadmap's scope cannot tell that it owns ℍH^m, which this roadmap's "Cited, not redefined" list assigns to it.

## N01 — RealSemisimpleLieGroups §5.8 gives no source

Every other section of Layer 5 points to a reference; §5.7 cites Goldman, Ch. 3, for the complex ball model. §5.8 fixes several normalisations: the metric g_ℍ𝔹, the Killing factor 8(m + 2) and the curvature range [−4, −1]. Its Checks verify them, but the section gives no source a reader could compare against. Add a locator for the ball model and the curvature pinching, and list that work under References.

## Verified sound

| target | test | computed | verdict |
|---|---|---|---|
| 0.1 | standard triple on ℍ, I = left multiplication by i | ω_I = e01+e23, ω_J = e02−e13, ω_K = e03+e12; self-dual; ω_a∧ω_b = 2δ_ab vol | consistent |
| 0.1 | negative control: right multiplications | R_iR_j = −R_k, forms anti-self-dual; J(1,i) = (j,−k) ∉ (1,i)ℍ | consistent |
| 0.1 | σ = ω_J + iω_K | σ(Iu,v) = iσ(u,v); matches K3Surfaces §2.1 normalisation | consistent |
| 0.2 | Q for (ω_I, ω_J, ω_J+ω_K); scaling | det Q = 1 after normalising; scaling by c multiplies by \|c\|; det(A)^(1/3) normalisation | consistent |
| 1.1 | Lean `IsHyperkahler` against the text | three orthogonality fields, J₁J₂ = J₃, Levi-Civita parallelism through `CovariantDerivative.hom`; no unused binder | consistent |
| 1.1 | headline: closed-triple criterion | Hit92 Theorem 2 has the weaker stabiliser hypothesis; README's pointwise-standard case follows; (I, J, −K) control fails | consistent |
| 1.1 | headline: Ricci-flatness | tr(IA) = 0 for A commuting with J; Ricci-form factor −½ on S²; round S⁴ Ric = 3g | consistent |
| 1.2 | SZ24 Definition 2.10 against the README triple | SZ24 (ω1,ω2,ω3) = README (ω3,ω1,ω2), a cyclic relabelling, orientation kept | consistent |
| 3.1 | Gibbons–Hawking witness: circle action on ℍ at q = 1 | dy = (dx0, dx3, −dx2), θ = dx1, orientation e0123: triple (ω_I, ω_J, ω_K) | consistent |
| 3.1 | Lean: closedness iff dθ = π*∗dV | Orientation over Fin 3 forces dimension 3; the equivalence holds in any dimension; ℓ = 0 consistent | consistent |
| 3.1 | negative control dθ = −∗dV | forms not closed | consistent |
| 3.2 | smooth extension over a centre | P₀((1+2rh)⁻¹ − (1+2rh)) = −⟨qi,dq⟩²(2h+\|q\|²h²)/(1+2rh), smooth at 0 | consistent |
| 3.2 | Hopf normalisation and completeness | Chern number −1; ∫∗d(1/2\|x\|) = −2π; N = 2 is ℍ/{±1} rescaled; a = N/4 | consistent |
| 4.1 | energy scaling; Taub–NUT | \|Rm\|²dvol scales by c^(n−4); Taub–NUT ∫ r⁻⁶ r² dr finite | consistent |
| 4.5 | ALG model, q = U + Vj | standard triple; volume πβ(ρ²−R²)·Area; base C_β is LengthSpaces §3.5's flat cone | consistent |
| 4.6 | ALG* relations | ισ2ι⁻¹ = σ3^νσ2⁻¹, ισ3ι⁻¹ = σ3⁻¹, ι² = σ1; dΘ = ∗dV; Chern number 2ν | consistent |
| 4.6 | SZ24 Definition 6.12(2) involution | rotation by π negates dx∧Θ + V dy∧dθ₂; CVZ24's ι preserves all three; README's Catch is right | consistent |
| 4.7 | ALH decay | Hei12 Definition 1.4(ii) gives e^(−δt); CC21 models 5–6, split and non-split | consistent |
| 4.8 | ALH* growth and scaling | distance (2/3)(2πb/A)^(1/2) z^(3/2); volume 2π²bρ²; exponent 4/3; A' = L⁴A; 4π²A | consistent |
| 4.9 | growth exponents and ALF scaling | 4, 3, 2, 2, 1, 4/3 from ALE to ALH*; ALF constant c ↦ c/L² | consistent |
| 5.1 | examples and controls | y + x² not special; (x, x+y) gives τ = −1+i; cone monodromy is rotation; τ = −i sign | consistent |
| 5.2 | SZ24 Remark 3.10 translation part | Re(a, b) is the affine translation, so (a, b) ∈ ℂ²; README's correction is right | consistent |
| 6.1 | m = 1 excluded; non-parallel control | every oriented 4-manifold qualifies at m = 1; Q' with [X,J] = (L_k, 0) not parallel | consistent |
| 6.2 | m = 1 metric; Ricci; Hum26 sign | \|dx\|²/(1−\|x\|²)², curvature −4; Ric = −4(m+2)g; Hum26 (2.20) uses the opposite R | consistent |
| RSLG 5.8 | Killing form and curvature | B = 4(m+2) Re tr; Re tr(Y_v²) = 2\|v\|²; curvature −1−3\|v*w\|² ∈ [−4, −1] | consistent |
| RSLG 5.8 | chart, Ad action, controls | Möbius map (Ax+b)(cx+d)⁻¹ with kernel ±1; Y_v ↦ Y_{Ava⁻¹}; conformally flat metric is not invariant | consistent |
| 7.1 | headline: freeness of U(n) (Lean) | gx = x and μ_ℝ = t/(2i)·1: compress to im(g−1); trace gives t·dim = 0, so g = 1 | consistent |
| 7.1 | dimensions, moment-map signs | 4n² + 4nr − 4n² = 4nr; n = 2, r = 1 centred gives 4 = T*ℂP¹; μ_ℝ, μ_ℂ signs | consistent |
| 7.3 | charge-one monopole, numerically | ∗F = ∇Φ to 1e−11 at three points; ∗F + ∇Φ ≠ 0; energy 12.566371 ≈ 4π | consistent |
| 7.3 | circle period (KS15 after (2.42)) | −e^(πΦ) is framed and −1 is central, so period π at mass 1; README's Catch is right | consistent |

- 15 seeded sections, 4 Lean theorems and 4 Lean definitions were checked. Every theorem binder is used and none is contradictory.
- About 70 locators in the 12 certified sources were read at the cited place. All are found and support the claim; the one weak locator is C01.
- About 60 Checks were recomputed by hand, plus one numerical run of a Bogomolny equation solution; all agree.
- All four Lean statements are substantive; none is a definitional restatement.
- Shared 8-word runs with the source texts are bibliographic titles and formula fragments only.
- The outside-folder diff is empty apart from the RealSemisimpleLieGroups §5.8 addition.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 4.5, 4.9, 5.1, 5.2 | ComplexKahlerGeometry §1.3, §6.1, §7.6 | yes | yes | Nijenhuis tensor; Kähler iff ∇J = 0; flat complex tori |
| 2.1, 2.2 | HamiltonianReduction Conventions 2, §R1.3, §R3.0 | yes | yes | §R3.0a is named only as the one-level contrast |
| 2.2, 3.1, 3.2, 4.6, 4.8, 4.9, 5.1, 5.2, 7.2, 7.3 | SmoothBundlesConnections B1.4, B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5 | yes | yes | B6.2 fixes ∫F = 2π and the Hopf orientation used in 3.2 |
| 1.1, 1.3, 2.2, 4.3, 4.9, 6.1, 6.2 | RiemannianGeometry Conventions, §1.1, §1.3, R4 item 7 | yes | yes | curvature sign; ℍP^m curvature in [1, 4]; quotient completeness |
| 3.1, 3.2, 4.1, 4.9, 7.2, 7.3 | DifferentialGeometry Layers 0–2, 12.3, 12.4 | yes | yes | Laplacian and Riemannian volume form |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge Conventions, §1.1, §1.3 | yes | yes | compact matrix structure group; F = dA + ½[A∧A] |
| 6.2 | RealSemisimpleLieGroups §5.6, §5.8 | yes | yes | §5.8 is added by this pull request; see C02, N01 |
| 1.1, 1.3 | K3Surfaces §2.1, §5.2 | yes | yes | Checks only; σ = ω_J + iω_K normalisation agrees |
| 4.5, 4.9, 5.1, 5.2 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes (open #6314) | yes | §3.5 Check: C_β over a circle of length 2πβ, flat of dimension 2 |

Downstream use: SZ24, Theorem 1.2 (classification) → §4.1–§4.9, clause by clause: complete, finite energy, asymptotic to one of six model ends; Tau Ceti `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm`, `TauCeti.riemannianVolume`, Mathlib `IsRiemannianManifold`.
Downstream use: CVZ24, Theorems 1.5 and 1.10 (Torelli for ALG, ALG*) → §1.2 (triple normalisation), §4.2, §4.5, §4.6, §4.9.
Downstream use: KR24, Theorems 4.5 and 6.5 → §2.2 and §7.1 (ADHM quotient, Nakajima metric) and §7.3 (M⁰_k); smoothness of M_k is cited from KS15 and AH88.
Downstream use: Hum26 §2.3 → §6.1 and §6.2, with the curvature range of RealSemisimpleLieGroups §5.8.

Overlap check: the nearest roadmaps (HamiltonianReduction, SmoothBundlesConnections, ComplexKahlerGeometry) are all cited suppliers. None of them defines hyperkähler structures, definite triples, model ends, ADHM data or monopole moduli spaces. K3Surfaces builds only the K3 triple, used here for Checks. McKaySkewGroup excludes Nakajima varieties. Tau Ceti has no hyperkähler declaration.

Source independence: apart from titles and formula fragments, no 8-word run is shared with any of the 12 certified texts. Mentions spread over SZ24 (31), KS15 (25), Hit92 (17), CVZ24 (17), Fre99 (14) and seven others. The layer order follows no single source.

Research link: the vocabulary is that of four results: Sun–Zhang's classification of gravitational instantons (SZ24, Theorem 1.2); the Chen–Viaclovsky–Zhang Torelli theorems for ALG and ALG* (CVZ24, Theorems 1.5, 1.10); Kottke–Rochon's L²-cohomology of Nakajima and monopole metrics (KR24, Theorems 4.5, 6.5); and Humbert's entropy rigidity near quaternionic hyperbolic metrics (Hum26 §2.3).

`depcheck: 37 roadmaps, 146 edges, 0 problem(s)` (no UPWARD or CYCLE lines). `Suggested.lean` elaborates against the pins; the only warnings are four "declaration uses `sorry`".

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99 and AH88 were not read; the README says it did not consult their text either. For the quaternion-Kähler definition, Hit92 §9.2 was checked in place of Sal82 §1 and Bes87 Ch. 14. The AH88 results cited in §7.3 are the smoothness and the hyperkähler property of the monopole moduli spaces, which the roadmap cites and does not state.
- Whether any Lean theorem closes by a single tactic was judged by reading, not run. All four theorems need substantial proofs.

Automatic checks set aside as false positives: the citation check's three Lean names reported as found nowhere (`ADHMData.eq_one_of_unitaryAction_eq`, `ADHMData.realMoment`, `IsHyperkahler.ricciTensor_eq_zero`) are declared in this roadmap's `Suggested.lean`.

## Source issues

- **Error** in SZ24 at Remark 3.10, p. 12: the source says the monodromy in special holomorphic coordinates lies in √−1ℝ² ⋊ SL(2, ℝ); it should be ℂ² ⋊ SL(2, ℝ), the real translation part being the affine holonomy, as its own (3.5) allows; affects nothing.
- **Error** in SZ24 at Definition 6.12(2), p. 38: the source says the ℤ₂ acting on ALG*-I_2k covers the rotation by π on S¹; it should be the involution ι of CVZ24 §2.1, since the rotation reverses two of the three forms; affects nothing.
- **Error** in KS15 at the discussion after (2.42), p. 18: the source says the circle action has period 2π/m and acts non-trivially for 0 < t < 2π/m; it should be period π/m, because e^((π/m)Φ) differs from a framed transformation by the central −1; affects nothing.
- **Error** in KS15 at Definition 2.10, p. 20: the source says the centre is v/m; it should be v, since by (2.54) translating by c changes v to v + c whatever the mass; affects nothing.
- **Misprint** in KS15 at the discussion before (2.54), p. 20: the source says it pulls back by z ↦ z + c; it should be z ↦ z − c, which is what gives the displayed Φ(z − c); affects nothing.
- **Gap** in HSVZ22 at §2.2, p. 13: the source says taking b = 0 in (2.19) gives ℝ times a flat 3-torus, but then V = 2πbz/A vanishes; it should replace V by a positive constant, with a flat connection; affects nothing.
- **Misprint** in Hum26 at §2.3.2, p. 17: the source calls Z ⊂ Q the unit ball; it should be the unit sphere, since (2.27) applies J ∈ Z to v and needs J ≠ 0; affects nothing.
- **Misprint** in Hum26 at (2.27), p. 17: the source writes K_x(x, Jv); it should be K_x(v, Jv), the sectional curvature of span(v, Jv); affects nothing.

## For the human reviewers

- Five works (HKLR87, Sal82, Bes87, Nak99, AH88) are cited by locator without their text having been consulted. Each supports a result the roadmap does not state, or appears next to an open source that gives the same statement.
- C02 asks for changes to RealSemisimpleLieGroups paragraphs outside the added section. The pull request description says nothing else in that folder changes, so whether the supplier-addition step may touch them is a call for a human.
