<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36219#issuecomment-7778049051 -->
Red team round 2 pass b (claude) of b497874

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources (SZ24 Definitions 3.8, 6.8, 6.11, 6.12, the convention of §6.4 and Remark 3.10; Hit92 §9.2; KS15 after (2.42); Fre99 Definition 1.37), none shared beyond definitions that can be written one way (Fre99 Definition 1.37 is the closest, three short clauses); largest share SZ24, 30 of 137 citations by key; contents compared with SZ24 (introduction, preliminaries, structures over the regular region, two singularity sections, classification, questions): independent, Layers 0, 3, 4 and 5 draw on its §2.4, §3.1, §6.4 and §3.2 in another order with other sources between them.

**Research link:** Layers 1–5 are the vocabulary of Sun–Zhang (2024, classification and collapsing of gravitational instantons) and Chen–Viaclovsky–Zhang (2024, Torelli theorems for ALG and ALG*); Layer 7 that of Kottke–Rochon (L²-cohomology of the Nakajima metric and monopole moduli) and Kottke–Singer (2015); Layer 6 that of Humbert (2026). Rests on the README's Downstream consumers and on SZ24 and KS15 as read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

No finding (P1 or P2). Four small corrections and no format note, none blocking. Every finding of
round 1 is repaired at this head and no repair introduced an error. The new Lean statement
`gibbonsHawking_isClosed_iff` is true as typed and its hypotheses can be met (C01 says that two of
them are not needed).

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a F01 = pass b F02 (P2): the docstring said the pins have no smooth principal circle bundle with a connection form | repaired | The module docstring of `packages/HyperkahlerAndQuaternionKahlerGeometryDictionary/Suggested.lean` now lists as headline 3 "**Gibbons–Hawking closedness** (README §3.1) … closed exactly when `dθ = ∗dV` (`gibbonsHawking_isClosed_iff`)" and the theorem is stated on `TauCeti.PrincipalBundle.IsConnectionForm` over `TauCeti.ManifoldTotalSpace Circle P`. The false sentence is gone; the metric half is named as not stated, with a reason that makes no claim about the library beyond "the pins have no metric determined by a definite triple". README §3.1 (Closedness bullet and `*Needs:*`), the Conventions and "From Tau Ceti" name the declarations. Truth of the new statement: table below. |
| pass b F01 (P2): the quotient theorem of §2.2 fails with boundary | repaired | §2.2: "Let (X⁴ⁿ, g, I, J, K) be hyperkähler, with X without boundary and second countable (Conventions)"; Summary headline 2: "on a hyperkähler 4n-manifold without boundary and second countable"; Conventions: "Every other statement about manifolds is made for manifolds without boundary that are second countable … except where a manifold with boundary is named as such (the closed domain {r ≥ R} of §4.2)". The closed ball of ℍ² is the last Check of §2.2; recomputed: \|μ\| ≤ ½\|q\|² with equality iff q₁, q₂ ∈ ℂ and \|q\| = 1, so Z = S³ (3 ≠ 5) and Z/S¹ = S² (2 ≠ 4); the open ball has Z = ∅. |
| pass b F03 (P2): the docstring said the pins have no smooth subbundle of End(TM) | repaired | Docstring: "the pins have no quaternionic hyperbolic space as a Riemannian manifold … (Tau Ceti has the Lie algebra `TauCeti.quaternionicUnitaryLieAlgebra` of `Sp(p, q)`, not the group or its symmetric space) … The predicate of README §6.1 itself can be written at the pins, with `TauCeti.HasLocalContMDiffSubbundleFrames`". Both names exist at the pin (`TauCeti/Algebra/Lie/Symplectic/QuaternionicUnitary.lean`, `TauCeti/Geometry/Manifold/VectorBundle/Subbundle.lean`); a search of the pinned Mathlib and Tau Ceti for a quaternionic hyperbolic space finds none. |
| C01 (both passes): the docstring's account of the pinned quotient theorem | repaired | Docstring: "the pins have the quotient manifold theorem for a free proper smooth action on a boundaryless manifold (`ProperSMul.orbitRelQuotientChartedSpace`) and apply it to the level of a single equivariant moment map … the level of a triple of moment maps carries no smooth action of the group at the pins". `ProperSMul.orbitRelQuotientChartedSpace` and `ProperSMul.instIsManifoldOrbitRelQuotient` are in `TauCeti/Geometry/Manifold/GroupAction/Quotient.lean` (with `[I'.Boundaryless]`); §2.2 cites them. |
| pass a C02 = pass b C03: attributions to SZ24 and Hum26 | repaired | §4.6: "taken over a circle factor of length 1 (the source fixes no length; 1 is the length for which the bundle has degree 2ν)"; §6.2: "this description in the ball model is this roadmap's, and Q is the bundle of Hum26 §2.3.2"; §6.1 credits the parallel condition to Sal82, Bes87 and Hit92 §9.2. Hit92 §9.2 does describe these manifolds by holonomy Sp(n)·Sp(1) (Hit92 line 722–723). |
| pass a C03 = pass b C04: scaling Check of §0.2 | repaired | "for c ≠ 0, cω has matrix c²Q … g_(cω) = \|c\| g_ω … for c = −1 the triple −ω has the metric of ω"; agrees with \|det(c·1)\|^(1/3) = \|c\|. |
| pass a C04: redundant conditions on K | repaired | §1.1: "The conditions on K follow from those on I and J and IJ = K (g(IJu, IJv) = g(Ju, Jv) = g(u, v), and ∇K = (∇I)J + I(∇J)); they are listed so that the three structures enter alike." |
| pass b C02: completeness of the multi-centre metrics had no route | repaired | §3.2 "Route for completeness": recomputed, \|x − p_j\| ≤ 2\|x\| for \|x\| ≥ max\|p_j\| gives V ≥ N/(4\|x\|); ∫(a/r)^(1/2) dr diverges; bounded sets then lie over bounded sets of ℝ³ and the extended projection is proper. `complete_of_proper` is an instance in `Mathlib/Topology/MetricSpace/ProperSpace.lean`. |
| pass a N01: a docstring line over 100 characters | repaired | no line of `Suggested.lean` exceeds 100 characters (counted). |
| pass b N01: the sign against SmoothBundlesConnections B6.2 | repaired, and correct | Conventions, "Sign witness". Recomputed with q = z₁ + jz₂: qiq̄ = i(\|z₁\|² − \|z₂\|²) − 2b·j − 2a·k for z̄₁z₂ = a + ib, so near z = z₂/z₁ = 0 the map is (½, −v, −u): ∂_u ↦ −e₃, ∂_v ↦ −e₂, determinant −1 in the frame (e₂, e₃). Against B6.2's own identification (2z̄₁z₂, \|z₁\|² − \|z₂\|²) ↦ S², stated there to preserve orientation, the README's map is the linear map (X, Y, Z) ↦ ½(Z, −Y, −X) of determinant −1. B6.2 has ∫F = 2π for the connection Im(z̄₁dz₁ + z̄₂dz₂), and ⟨qi, dq⟩ = Im(Σ z̄_a dz_a). So −1 here. |

## C01 — The Gibbons–Hawking criterion in Lean holds for every real 1-form on the total space; the connection hypothesis and ℓ ≠ 0 play no part

An implementer reading `gibbonsHawking_isClosed_iff` and the Closedness bullet of §3.1 (README line
506–509, "for every non-zero constant multiple of a connection form, since … π*dx₁, π*dx₂, π*dx₃, θ
form a coframe of P (θ does not vanish on ∂_φ)") will think the proof uses that θ is non-zero on
the fibres. It does not. With β = π*(∗dV) − d(ℓθ), the hypothesis is π*α_a ∧ β = 0 for a = 0, 1, 2.
The three π*α_a are independent because dπ is onto; complete them to any coframe a₀, a₁, a₂, t of
the 4-dimensional tangent space and write β = Σ b_ij a_i ∧ a_j + Σ c_i a_i ∧ t: then
a₀ ∧ β = b₁₂ a₀a₁a₂ + c₁ a₀a₁t + c₂ a₀a₂t, so b₁₂ = c₁ = c₂ = 0, and likewise for a₁, a₂. Instance:
ℓ = 0 (excluded by `hℓ`) gives on the left "π*(V α_(a+1) ∧ α_(a+2)) closed for all a", that is
dV = 0, and on the right 0 = π*(∗dV), also dV = 0. So neither `hθ` nor `hℓ` is needed for the
truth of the statement. The statement stays true and names the roadmap's objects, so nothing has to
change; it would be more accurate to say in §3.1 and in the docstring that the equivalence holds
for every 1-form on the total space and that the connection is what §3.1's other bullets use
(or to drop `hℓ`, keeping `hθ` as the object of the layer).

## C02 — The last Check of §4.9 is true of every pair of model ends, of the same type as well

"A model end of one type is asymptotic to no model end of another type" (README line 898–900).
By §4.2 a manifold X asymptotic to a model end has X ∖ U diffeomorphic to {r ≥ R} with U of
compact closure. If X is itself a model end E' with r' : E' → (R₀', ∞) proper, the closure of U
lies in some {a ≤ r' ≤ b} with a > R₀', so E' ∖ U contains both {r' < a} and {r' > b}, two
non-compact pieces separated by a compact set, while {r ≥ R} has one end. So no model end is
asymptotic to any model end, itself included (the same argument as the Check of §4.2 that excludes
T³ × ℝ), and the Check cannot distinguish types. The statement the argument given there proves
(volume growth exponents, then the topology of the cross-sections) is: a complete manifold
asymptotic to a model end of one type is asymptotic to no model end of another type. Say that.

## C03 — In the route of §6.2 the differential is called "left-linear"; what the argument uses is right ℍ-linearity

README line 1072–1075: the differential u ↦ (A − yc)u(cx + d)⁻¹ is described as "a left-linear map
composed with right multiplication by s". In the Conventions a left ℍ-submodule is one invariant
under left multiplication by quaternions; in that sense u ↦ Mu is not left-linear (M(qu) ≠ q(Mu)
for a quaternionic matrix M). It is right ℍ-linear, M(uq) = (Mu)q, and that is what makes it
commute with the right multiplications R_q, so that D = R_s ∘ M gives D R_q D⁻¹ = R_(s⁻¹qs)
(checked: D⁻¹w = M⁻¹ws⁻¹, then ·q, then D gives w s⁻¹qs). Write "left multiplication by the matrix
A − yc, which is right ℍ-linear, composed with …".

## C04 — Two theorems named in the scope section are stated without "non-flat", and the roadmap's own examples contradict them as written

"The positivity k ≥ 0 for ALF ends and the non-existence of ALG₁ and of I_k ends (SZ24, Remarks 6.10
and 6.14)" (README line 1342–1343). §4.4's Checks give A_(−1) as the end of ℝ³ × S¹, which §4.1
lists as a (flat) gravitational instanton, so k = −1 occurs; and §4.9 has "ℂ × T² is ALG with
β = 1". SZ24 proves both for non-flat instantons (it restricts to that case before Definition 6.8,
SZ24 line 2013–2014), and the body of §4.4 says "non-flat". Add "for non-flat instantons" in the
scope sentence.

## Suggested.lean: declarations

| declaration | section and context | README | instances and values computed | result |
|---|---|---|---|---|
| `IsHyperkahler` (structure, `Prop`) | `Hyperkahler`; section variables E, H, M, I with `IsManifold I ∞ M`; metric instances in its own binders | §1.1 | flat ℍ with left multiplications: I(1, i, j, k) = (i, −1, k, −j), IJ(1) = k = K(1), all fields hold; (I, J, −K): `apply_apply` fails; M = ∅ or dim 0: fields trivial | agrees; all binders in the elaborated type |
| `isHyperkahler_iff_isClosed_kahlerTwoForm` | same; no `T2Space` | §1.1 Closed triples | route recomputed: σ = g((1 + iI)J·, ·), kernel = {u : Ju ∈ T^(1,0)} = T^(0,1); dσ(X, Y, Z) = −σ([X, Y], Z) on the kernel. f·g_Euclid on ℝ⁴: d(fω_I) = df ∧ ω_I ≠ 0 and Ric = 3g, both sides false. `leviCivitaConnection` is defined by the Koszul formula with no existence hypothesis | true as typed |
| `IsHyperkahler.ricciTensor_eq_zero` | same; `[T2Space M]` in its signature | §1.1 | S²: ρ(e₁, Ie₁) = 1 = −½·(−2); tr(IA) = tr(J⁻¹IAJ) = −tr(IA) for A commuting with J | true |
| `gibbonsHawking_isClosed_iff` | `GibbonsHawking`; every binder its own | §3.1 Closedness | d(π*α_a ∧ ℓθ) = −π*α_a ∧ d(ℓθ); dV ∧ α_(a+1) ∧ α_(a+2) = (∂_aV) vol = α_a ∧ ∗dV, from the pinned `α ∧ ⋆β = ⟨α, β⟩ vol` (`TauCeti.RoughForm.wedge_hodgeStar_apply`) and α_b ∧ α_(a+1) ∧ α_(a+2) = δ_ab vol; so dω_a = π*α_a ∧ (π*∗dV − d(ℓθ)), and three independent covectors annihilate a 2-form in dimension 4 only if it is 0. Satisfiable: the pinned wedge is the determinant convention (`wedge_apply_one_one`) and `alternatingFormInner` the Gram inner product, so dx₁, dx₂, dx₃ on ℝ³ meet `horth` and `hvol`. V constant: closed iff d(ℓθ) = 0. F = −∗dV: dω_a = 2π*α_a ∧ π*∗dV ≠ 0. ℓ = 0: both sides are dV = 0 | true as typed; C01 |
| `ADHMData` (structure) | `ADHM`; n, r index types | §7.1 | four matrices of shapes n×n, n×n, n×r, r×n | agrees |
| `ADHMData.unitaryAction` | own binders | §7.1 | g = 1 gives x; `star g = g⁻¹` on U(n) | agrees |
| `ADHMData.realMoment` | own binders | §7.1 | n = r = 1: (2i)⁻¹(\|i\|² − \|j\|²); J² = −1 on (B₂*, −B₁*, j*, −i*) | agrees |
| `ADHMData.eq_one_of_unitaryAction_eq` | own binders | §7.1 Freeness | with P the projection on V' = im(g − 1) = ker(g − 1)^⊥: tr P[B, B*]P = 0, i*P = 0, jP = 0, so 0 = t·dim V'; t = 0: commuting diagonal pair has torus stabiliser; n = ∅: trivial | true |

The elaborated types supplied with the package were compared with the README statements, one by
one: no declaration lost a binder and nothing changed. No Lean was run in this pass.

Headline theorems of the README: closed triples and Ricci-flatness (stated), the hyperkähler
quotient and the ADHM quotient (named as not statable; the freeness half is stated), the
Gibbons–Hawking criterion (closedness stated, the metric half named as not stated), the
quaternion-Kähler structure of ℍH^m (named as not statable). No declaration is padding: none
follows from one library lemma, there is no `example`, `#check`, `set_option`, `lemma` or sorry'd
data, and the two `def`s and two structures are used by a stated theorem.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, moment map | q ↦ qe^(it) | dμ_a(v) = Re(iq̄e_a v) = ω_a(qi, v); μ(1) = (−½, 0, 0) | holds |
| Conventions, Gibbons–Hawking witness | q = 1 | dy(v) = Im(vi) = (x₀, x₃, −x₂); θ = dx₁ | holds |
| Conventions, sign witness (new) | q = z₁ + jz₂ | see the table of round 1 remarks: determinant −1, Chern number −1; flux of ∗d(1/(2r)) is −2π | holds |
| Conventions, boundary sentence (new) | closed half-space of ℝ⁴; closed ball of ℍ² | flat, complete, non-compact, energy 0; Z = S³ | the sentence excludes both |
| §0.2 | cω; (ω_I, ω_J, ω_J + ω_K) | Q ↦ c²Q, metric ×\|c\|; det Q = 1·(2 − 1) = 1, \|ω_J + ω_K\|² = 4 | holds |
| §1.3 | A ∈ SO(3), diag(1, 1, −1) | rows r₁ × r₂ = r₃ iff det = 1; (I, J, −K) has IJ ≠ −K | holds |
| §2.1 | dμ_ℂ(Iv) | −dμ₃(v) + i dμ₂(v) = i dμ_ℂ(v); left circle: ω_I(iq, v) = −⟨q, v⟩ | holds |
| §2.2 | diagonal circle on ℍ², ζ = 0 | (qju)i(qju)‾ = −qiq̄; e^(−it)jue^(it) = jue^(2it); residual ±1 | holds |
| §3.1 Check | V = 1/(2\|x\|) | horizontal v: Re(viq̄) = −⟨qi, v⟩ = 0, \|dy(v)\| = \|q\|\|v\|, V\|q\|²\|v\|² = \|v\|² | flat |
| §3.2 extension | u = \|q\|²h | (1 + u)⁻¹ − (1 + u) = −(2u + u²)/(1 + u); V₀⁻¹θ₀ = ⟨qi, dq⟩ | smooth |
| §3.2 completeness (new) | c = 0 and c > 0 | V ≥ N/(4\|x\|); ∫ r^(−1/2) dr = ∞ | holds |
| §4.2 composition | isometry φ with c⁻¹r ≤ r∘φ ≤ cr | φ surjective, so {r > cR'} ⊂ φ({r ≥ R'}); constant c^(δ+k) | holds |
| §4.2 weights | s = rV^(1/2) | r^(−δ−k)/s^(−δ'−k) = r^(−(δ−δ'))V^((δ'+k)/2) → 0; s ≥ r | holds |
| §4.2 test metric | k = 0 | 2(1 + \|x\|²)^(−1/2) ≥ \|x\|⁻¹ iff 3\|x\|² ≥ 1 | order 1, not 2 |
| §4.4 | n = \|4 − 2k\|; ι' = R_αι | ±n·∗d(1/(2\|x\|)) = ∗d((k − 2)/\|x\|) in both signs of k − 2; R_βιR_β⁻¹ = R_(2β)ι | holds |
| §4.6 | σ₂σ₁ against σ₁σ₂; Θ; ι; SZ24's rotation | shift 4π² = 2ν·2π²/ν; σ₂*Θ = Θ; ∗dV = (ν/π)dθ₁ ∧ dθ₂; ι*Θ = −Θ, ι² = σ₁; the map θ₂ ↦ θ₂ + π forces ε = +1 and then sends dx ∧ Θ + V dy ∧ dθ₂ to its negative | holds; Catch holds |
| §4.6 scale Check | L = 1 | volume ½·(2π)²·2π∫Vr dr = 2π³ρ²V(1 + o(1)) | holds |
| §4.7 | Gibbons–Hawking with V ≡ 1 | with y = (−x₂, x₁, φ): dt ∧ dy_i + dy_j ∧ dy_k = ω_i for i = 1, 2, 3 | holds |
| §4.8 | flux, distance, volume, scaling | 2πb; (2/3)(2πb/A)^(1/2)z^(3/2); 2π·A·(2πb/A)ρ²/2 = 2π²bρ²; V' = 2πbz'/(L⁴A) | holds |
| §4.9 last Check | a model end as X | two ends against one | vacuous: C02 |
| §5.1 | F = z³/6; (x, y + x²); (x, x + y) | K = −y⁻¹Δ(½ log y) = 1/(2y³); Δ(y + x²) = 2; Re((−1 + i)z) = −(x + y) | holds |
| §5.2 | blocks (0, −1, 1, 0); cone; signs | τ = (C + Dτ̃)(A + Bτ̃)⁻¹ = −1/τ̃; e^(2πiβ)z = cos·z + sin·w with w = iz; K = ½\|z\|² for w = iz | holds |
| §6.1 non-parallel Q' | X = ½(L_i + R_i) | X(1, i, j, k) = (i, −1, 0, 0); [X, L_j] = ½[L_i, L_j] = L_k on the first factor only | not in Q |
| §6.2 route | D = R_s ∘ M | D R_q D⁻¹ = R_(s⁻¹qs); d[(Ax + b)(cx + d)⁻¹] = (A − yc)u(cx + d)⁻¹ | holds; C03 on the wording |
| §7.1 non-empty level | B₁e_m = b_m e_(m+1) | diagonal \|c\|² − \|b₁\|², \|b_(m−1)\|² − \|b_m\|², \|b_(n−1)\|², all t for \|b_m\|² = (n − m)t, \|c\|² = nt; t < 0 map: μ_ℝ ↦ −μ_ℝ, μ_ℂ ↦ μ_ℂ*, equivariant | holds |
| §7.1 dimension | n, r ≥ 0 | 4n² + 4nr − 4n² = 4nr; centred r = 1: 4(n² − 1) + 4n − 4n² = 4n − 4 | holds |
| §7.2 | signs of d* on ℝ³; scaling | (−1)^(3(k+1)+1): + for k = 2, − for k = 1; ∗φ_λ*F = λφ_λ*(∗F); 12.41 + 2π/40 = 4π | holds |
| §7.3 Catch | t = π/m | e^(tΦ) → −1; −e^(tΦ) → 1; −1 acts trivially | holds |
| Addition §5.8 | 𝔭, Killing form, bracket, m = 1, restriction to ℂ^m | X*J + JX = 0 gives Y_v; B = (2m + 4)·2 Re tr; Re tr(Y_v²) = 2\|v\|²; Re tr([Y_v, Y_w]²) = −4\|s\|² − 2 − 2\|s\|² with s = v*w; curvature −1 − 3\|s\|²; 24·g has −1/6; g_ℍ𝔹 = ½ g_𝔹 on ℂ^m | holds |

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §1.1, §5.1 | ComplexKahlerGeometry §1.3, §6.1 | yes, main ("1.3 Type calculus, the Nijenhuis tensor and the eigenbundles", "6.1 Local Kähler and curvature identities") | yes | |
| §4.5 | ComplexKahlerGeometry §7.6 | yes, main ("7.6 Complex tori") | yes | |
| Conventions, §2.1, §2.2 | HamiltonianReduction Conventions, §R1.3, §R3.0 | yes, main, under SymplecticGeometry ("R1.3 Moment maps and their operations", "R3.0 Shared level data") | yes; its Conventions 2 assume Hausdorff, second countable, no boundary, now matched by §2.2 | §R3.0a exists and is not used, as the README says |
| §2.2 | SmoothBundlesConnections B1.4 | yes, main ("B1.4 Slices, quotients and homogeneous spaces") | yes | |
| Conventions, §3.1, §3.2, §4.4, §4.6, §4.8, §5.1, §7.2, §7.3 | SmoothBundlesConnections B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5 | yes, main, each a heading | yes; B6.2's orientation and ∫F = 2π are what the sign witness uses | |
| Conventions, §1.1, §2.2, §6.1 | RiemannianGeometry Conventions, §1.1, §1.3 | yes, main ("1.1 Curvature identities", "1.3 Metric changes, Lie groups and submersions") | yes; §1.3 builds the metric of ℍP^d from the Hopf submersion | |
| §1.1, §4.3, §6.2 | RiemannianGeometry R4 item 7 | yes, main | yes: inside item 7, "For a free properly discontinuous group of smooth isometries of any Riemannian manifold …", with completeness of the quotient | |
| §3.1, §4.1, §7.2 | DifferentialGeometry Layers 0–2, 12.3, 12.4 | yes, main | yes | |
| §7.2, §7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes, main ("1.1 The structure group", "1.3 Gauge identities for smooth data") | yes | |
| §6.2 | RealSemisimpleLieGroups §0.4, §5.6 | yes, main ("0.4 Matrix realizations", "5.6 Quotients by discrete subgroups") | yes | |
| §6.2 | RealSemisimpleLieGroups §5.8 | the supplier addition of this package | yes | Layer 5 on main ends with §5.7 before its Examples; 5.8 is free and nowhere mentioned there |
| addition §5.8 | RealSemisimpleLieGroups §0.4, §5.2, §5.3, §5.7 | yes, main | yes: §5.3 gives the curvature B([Y, Z], [Y, Z]) and Ric = −½B; §5.7 the metric g_𝔹 = 2(…) | |
| addition §5.8 | LieGroups Layer 9 | yes, main, under RepresentationTheory ("Layer 9: the Cartan, Iwasawa, and KAK decompositions") | yes; §5.7 cites it in the same words | |
| §1.1, §1.3 (Checks) | K3Surfaces §2.1, §5.2 | yes, main | yes | |
| §4.5, §5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes, at the head of its open pull request ("3.1 The cone metric", "3.5 Locally Euclidean points and flat cones") | yes | directly before this roadmap in the merge order |

Dependency check (the command of the brief): `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`. No
UPWARD or CYCLE line.

Ownership: searched main and the open heads by object (hyperkähler quotient, Gibbons–Hawking,
quaternion-Kähler, quaternionic hyperbolic, gravitational instanton, special Kähler, ADHM). Only
LengthSpacesAndPointedLimitsDictionary (names these roadmaps as consumers), two roadmaps on horizon
thermodynamics and cosmology (a different Gibbons–Hawking) and a bibliography entry mention them;
none defines any object of the 25 sections. No `Suggested.lean` name clashes.

## Verified sound

- Declarations read: 8 of 8, with the module docstring. README: all 1531 lines; the 25 sections,
  Conventions, scope, contracts and references. The addition unit (51 lines) and `additions.json`.
- The supplier addition: placed after §5.7 at the end of Layer 5, id 5.8 free, form of §5.7 (a
  `###` heading, Checks, `*Needs:*`), no record line, no source line, no gap; its statements follow
  from §0.4, §5.3 and §5.7 as recomputed above. The supplier's `Suggested.lean` states nothing for
  §5.7 (it says the pins have no smooth structure on `G ⧸ K`), so no declaration is due.
- Library names: all 101 backticked names of the README and the Lean file resolve at the pins or
  are this roadmap's own (`TauCeti.SmoothForm.addDescend` and `TauCeti.instIsManifoldAddQuotient`
  are generated by `to_additive`). Opened for their statements: `riemannianVolumeForm`,
  `SmoothForm.hodgeStar` and its wedge characterisation, `ContinuousAlternatingMap.wedge`,
  `alternatingFormInner`, `PrincipalBundle.IsConnectionForm`, `ProperSMul.orbitRelQuotientChartedSpace`,
  `CovariantDerivative.leviCivitaConnection`, `CovariantDerivative.ricciTensor`, `complete_of_proper`.
- Locators opened in this pass: 11 (SZ24 Definition 3.8, Remark 3.10, §6.4 convention, Definitions
  6.8, 6.11, 6.12, Remarks 6.10 and 6.14, the proof of Theorem 6.9; Hit92 §9.2; KS15 (2.42) and the
  text after it; Fre99 Definition 1.37 and Remark 1.17). All support the claims attached to them.
  The other locators were verified in round 1 (about 86) and their sentences are unchanged.
- Checks recomputed: those of the table above (about 45 bullets), none false; one vacuous (C02).
- Sibling citations checked: 15 rows, 30 cited sections, each opened.
- Policy: no pull-request number, process wording, `lemma`, `set_option`, gap, HTML comment,
  extraction line number or machine path in the README, the Lean file or the addition.

## Not verifiable

- That `Suggested.lean` elaborates: no Lean was run in this pass; the elaborated signatures
  supplied with the package were read.
- HKLR87, Sal82, Bes87, Nak99, AH88: uncertified, not read.
- \|Rm\| = O(r⁻³) for Taub–NUT (§4.1) and the ALE asymptotics of the multi-centre metrics with
  c = 0 (§4.9): standard, not recomputed.
- The printed page numbers of the source passages (the extractions give positions, not pages).

## Questions for the author

- The docstring gives as the reason for not stating the metric half of Gibbons–Hawking that the
  metric V g + V⁻¹θ² would have to be constructed. Could the metric instead be a hypothesis: a
  `RiemannianBundle` instance on the tangent bundle of `ManifoldTotalSpace Circle P` with
  ⟨u, v⟩ = V·⟨dπ u, dπ v⟩ + V⁻¹·ℓθ(u)·ℓθ(v), and the conclusion that three almost complex structures
  with Kähler forms ω_a exist and satisfy `IsHyperkahler` exactly when d(ℓθ) = π*(∗dV)? I could not
  elaborate it, so I do not know whether it is short enough to be a statement rather than an
  encoding.

Source independence: 9 passages compared with 4 sources (SZ24 Definitions 3.8, 6.8, 6.11, 6.12, the convention of §6.4 and Remark 3.10; Hit92 §9.2; KS15 after (2.42); Fre99 Definition 1.37), none shared beyond definitions that can be written one way (Fre99 Definition 1.37 is the closest, three short clauses); largest share SZ24, 30 of 137 citations by key; contents compared with SZ24 (introduction, preliminaries, structures over the regular region, two singularity sections, classification, questions): independent, Layers 0, 3, 4 and 5 draw on its §2.4, §3.1, §6.4 and §3.2 in another order with other sources between them.

Research link: Layers 1–5 are the vocabulary of Sun–Zhang (2024, classification and collapsing of gravitational instantons) and Chen–Viaclovsky–Zhang (2024, Torelli theorems for ALG and ALG*); Layer 7 that of Kottke–Rochon (L²-cohomology of the Nakajima metric and monopole moduli) and Kottke–Singer (2015); Layer 6 that of Humbert (2026). Rests on the README's Downstream consumers and on SZ24 and KS15 as read.

## Source issues

- **Error** in SZ24 at Definition 6.12(2): the source says the ℤ₂ action on an I_2k end covers the standard involution of the plane and the rotation by π of the circle; it should be the reflection of the circle with the connection form negated, since the rotation preserves one form of the triple only; affects a stated result.
- **Error** in SZ24 at Remark 3.10: the source says the monodromy of a conjugate pair lies in purely imaginary translations times SL(2, ℝ); it should allow any complex translation, whose real part is the translation of the affine holonomy, as its own (3.5) does; affects nothing.
- **Error** in KS15 at the paragraph after (2.42): the source says the circle action is non-trivial for 0 < t < 2π/m and has period 2π/m; it should be period π/m, since at t = π/m the transformation is minus a framed one and −1 acts trivially; affects nothing.

## For the human reviewers

- Five sources (HKLR87, Sal82, Bes87, Nak99, AH88) are uncertified and unread; the parallel condition of §6.1 rests on Sal82, Bes87 and one sentence of Hit92 §9.2 on holonomy Sp(n)·Sp(1) (README §6.1).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b497874e5543c3316c9c90275069ea373b39bffe", "job": "RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
