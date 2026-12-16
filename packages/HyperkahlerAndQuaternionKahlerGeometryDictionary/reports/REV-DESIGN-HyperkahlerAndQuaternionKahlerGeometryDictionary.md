<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35877#issuecomment-7765840341 -->
Review (claude) of 18fcf4c

Verdict: needs_changes

**Source independence:** 14 passages compared with 9 sources, none shared; largest share SZ24, 22 of 112 locators; contents compared with SZ24 (Introduction, Preliminaries, Geometric structures over the regular region, two singularity sections, Classification, Discussions): independent.

**Research link:** §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems (Chen–Viaclovsky–Zhang 2024); §§2.2, 7.1, 7.3 of Kottke–Rochon's L²-cohomology theorems; §6 of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, Hum26 as read.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The third headline statement of the Summary is false: a Gibbons–Hawking metric can carry a hyperkähler triple when dθ ≠ ∗dV.

   A reader of the Summary takes away an equivalence about the metric, and an implementer who states it as a headline would state something false. The Summary (item 3, lines 29–31) says that the metric `V g + V⁻¹θ²` "carries a hyperkähler triple exactly when dθ = ∗dV". Take `V = 1/(2|x|)` on `ℝ³ ∖ 0`, the bundle `q ↦ ½qiq̄` of `ℍ ∖ 0` with the circle acting in reverse (`q ↦ qe^(−it)`), and `θ = −θ₀`, where `θ₀` is the connection of the Conventions. Then `θ(∂_φ) = 1`, θ is invariant, and `dθ = −π*(∗dV) ≠ π*(∗dV)`. The metric is `V|dx|² + V⁻¹θ₀²`, the flat metric of `ℍ ∖ 0`, and for the total-space orientation `dx₁ ∧ dx₂ ∧ dx₃ ∧ θ` (the opposite of `dx₀ ∧ dx₁ ∧ dx₂ ∧ dx₃`) it carries the closed oriented triple of `(R_j, R_i, R_k)`, since `R_jR_i = R_(ij) = R_k`; this is the triple that the Examples of Layer 0 call standard for the opposite orientation. So the "only if" fails. For non-flat data with `dθ = −∗dV` the triple `dx_i ∧ θ − V dx_j ∧ dx_k` is closed (`−dx_i ∧ dθ − dV ∧ dx_j ∧ dx_k = 0`), so the metric is again hyperkähler, for the other orientation.

   What §3.1 proves (lines 452–453) is the correct statement: the particular triple `ω_i = dx_i ∧ θ + V dx_j ∧ dx_k` is closed exactly when `F = ∗dV`. The smallest change is to say that in the Summary: "the triple `dx_i ∧ θ + V dx_j ∧ dx_k` is a hyperkähler triple for the metric `V g + V⁻¹θ²` exactly when dθ = ∗dV". On the instance above this triple has `dω_i = 2 dx_i ∧ π*(∗dV) ≠ 0`, so the repaired sentence is true there.

2. **F02** (P2) The composition statement of §4.2 is false for a model end as §4.2 defines one.

   §4.2 defines a model end as any hyperkähler 4-manifold with a proper function `r : E → (R₀, ∞)` and then asks for a proof that being asymptotic of order δ "is preserved by composing Φ with an isometry of the model end, and by shrinking K or enlarging R" (lines 578–579). Take `E = T³ × ℝ` with the flat metric and triple of §4.7 and `r = e^t : E → (0, ∞)`, which is proper. The map `φ(t, x) = (−t, −x)` is an isometry that preserves each `ω_i = dt ∧ dx_i + dx_j ∧ dx_k`, and `r ∘ φ = 1/r`. Then `Φ ∘ φ` is defined on `{r < 1/R}`, which is no set `{r > R'}`, so it is not a chart at infinity, and no decay in r can be transported. The second half has the same problem in the other direction: shrinking K asks Φ to extend to a larger set `{r > R'}`, `R' < R`, which need not exist; what is preserved is enlarging R, with K replaced by the complement of `Φ({r > R})` (compact because `{R ≤ r ≤ R'}` is compact by properness).

   For the six families the statement is true, because an isometry of one of those ends preserves r up to a bounded factor. The smallest change is the hypothesis: "by composing Φ with an isometry φ of the model end with `c⁻¹r ≤ r ∘ φ ≤ cr` for some c ≥ 1 (after enlarging R), and by enlarging R together with K". The instance above has `r ∘ φ / r = r⁻²`, unbounded, and is excluded.

3. **F03** (P2) The ALG* and ALH* families of §4.6 and §4.8 are not closed under rescaling, so a rescaled ALG* or ALH* instanton has none of the six types of §4.9.

   §4.1 proves that gravitational instantons are invariant under `g ↦ c²g`, and the roadmap's stated consumers (the classification of SZ24, Theorem 1.2, and the Torelli theorems of CVZ24) say that every instanton of non-maximal growth has one of the types. With the families as written this fails. In the ALG*_ν model the fibre torus spanned by `θ₂, θ₃` has area `(2πV^(1/2))(2πV^(−1/2)) = 4π²` for every r, every ν and every κ₀ (equivalently `∫ dθ₂ ∧ Θ = (ν/π)·2π·(2π²/ν) = 4π²`); for the metric `L²g` it is `4π²L²`. A metric asymptotic to a model of §4.6 has fibre area tending to `4π²`, so `L²·(model)` with `L ≠ 1` is asymptotic to no ALG* model, and ν is fixed by the topology of the cross-section. In the ALH*_b model with `T²` of area 2π the product (area of the torus section) × (fibre length)² is `(2πV)(4π²/V) = 8π³`, and `8π³L⁴` after rescaling. The other four families do absorb the scale: ALE cones are scale-invariant; for ALF, `x' = L²x` gives `V' = c/L² + (k + 1)/(2|x'|)`; for ALG the lattice Λ scales; for ALH the flat `T³` is arbitrary.

   The sources carry the missing parameter: CVZ24, Definition 1.8 (CVZ24 line 142) has the scale `L > 0` with `g_(κ₀,L) = L²g_(κ₀)` (CVZ24 lines 276–278), and HSVZ22 (2.19) (HSVZ22 line 601) has a torus of arbitrary area A with `V = 2πbz/A`; the README itself records the second in the last Check of §4.8 and then fixes `A = 2π`. So the clause "with parameters ν, κ₀ and L" of CVZ24's definition, which the Downstream consumers paragraph says §4.6 and §4.9 serve, has no provider.

   The smallest change: in §4.6 let the model be `(L²g, L²ω)` for a parameter `L > 0`; in §4.8 let `T²` have area `A > 0` and `V = 2πbz/A` (flux `2πb`, Chern number b, unchanged); list `(ν, κ₀, L)` and `(b, A)` among the parameters in §4.9; and add the Check that the rescaled model is again a model, with `A' = L⁴A` for ALH* (from `x' = L²x`, `V' = V/L²`). On the witnesses above the fibre area becomes `4π²L²` and the product `4π²A`, as they should.

4. **F04** (P2) The Nakajima metric of §7.1 exists only on condition of a freeness statement that the roadmap puts outside its scope and no roadmap owns.

   §7.1 defines the ADHM quotient at a level `t ≠ 0` "whenever U(n) acts freely on that level" (line 993), names the centred `r = 1` quotient the Nakajima metric, and lists the freeness under "Cited, not stated" (line 1007) and under "Outside this roadmap". The Downstream consumers paragraph says that KR24, Theorem 4.5 is stated with §7.1; but the clause "the Nakajima metric `g_n`" of that theorem then has no unconditional provider, and an implementer of §7.1 cannot define `g_n` for a single n ≥ 2.

   The fact is elementary and is the roadmap's own subject. If `g ∈ U(n)` fixes `(B₁, B₂, i, j)`, let `V' = ker(g − 1)^⊥`. Both `V'` and its complement are sums of eigenspaces of g, so they are invariant under `B₁, B₂` and hence under `B₁*, B₂*`; `gi = i` gives `im i ⊥ V'`; `jg⁻¹ = j` gives `j|_(V') = 0`. Compressing `[B₁, B₁*] + [B₂, B₂*] + ii* − j*j = t·1` to `V'` and taking the trace gives `0 = t·dim V'`, so `V' = 0` when `t ≠ 0`. The same argument works in the centred case. The smallest change is to move freeness for `t ≠ 0` from "Cited, not stated" into the Prove list of §7.1 with this route (the identification with framed sheaves and Hilbert schemes stays cited), and to drop "whenever U(n) acts freely on that level" from the definition. The Check at `t = 0` (diagonal commuting `B₁, B₂` with `i = j = 0`) is the instance the hypothesis `t ≠ 0` excludes: there `V' ≠ 0` and the trace identity reads `0 = 0`.

**Summary.** The design is careful and almost all of it survives recomputation: conventions, signs, the sampled locators and every cited supplier section and library name check out. Four points need a change before acceptance: the third headline statement of the Summary is a false equivalence, the composition statement of §4.2 fails at the generality in which a model end is defined, the ALG* and ALH* families are not closed under rescaling (so a rescaled instanton has no type and the scale parameter of the Torelli papers has no counterpart), and the Nakajima metric is defined only on condition of a freeness fact that nobody owns although it has a six-line proof. There are four small corrections and two format notes, none blocking.

## C01 — In the Conventions, the "quaternionic lines" qℍ are not invariant under the I, J, K of this roadmap.

The Quaternions paragraph (lines 57–59) says that `ℍ^m` is a right ℍ-module "and quaternionic lines are the sets qℍ". The complex structures are left multiplications, so the subspaces they preserve are the left lines `ℍq`: for `q = (1, i)` in `ℍ²`, `J(1, i) = (j, −k)` while the element of `qℍ` with first entry j is `(j, k)`. §2.2 then calls `H_x` a "quaternionic subspace" meaning invariant under I, J and K, and §6.1–§6.2 use the lines `qℍ` with Q spanned by right multiplications, the mirror convention. Both uses are consistent in themselves; the sentence in the Conventions should say which lines are invariant under I, J, K (`ℍq`) and that `qℍ` is the convention of the projective and hyperbolic spaces of Layer 6.

## C02 — The locator in the curvature item of §6.2 supports only its first clause.

Hum26 (2.27) (Hum26 line 646) states the value −4 on the planes `span(v, Jv)`, `J ∈ Z`; the range `[−4, −1]` is not at that place (I read Hum26 lines 636–650). The README already says that the values are those of the supplier section; put the citation after "have sectional curvature −4" so that the range is attributed to RealSemisimpleLieGroups §5.8 alone.

## C03 — The Downstream consumers line on monopole moduli spaces promises more than §7.3 gives.

The line "KR24, Theorems 4.5 and 6.5, uses §2.2, §7.1 and §7.3" reads as if Theorem 6.5 could be stated with §7.3. §7.3 defines `M_k`, `N_k`, `M_k^c` and `M⁰_k` as sets with an inner product on deformation spaces, and their manifold and hyperkähler structure is "cited, not stated" and owned by no roadmap. Say in that line that a statement about the Riemannian manifold `M⁰_k` also needs the smoothness theorem (KS15 after (2.41); AH88), which is outside this roadmap and unowned.

## C04 — §7.2 attributes to YangMillsConnectionsAndCaloricGauge §1.1 a generality it does not have.

§7.2 opens with "a compact Lie group with an Ad-invariant inner product on 𝔤, as in YangMillsConnectionsAndCaloricGauge §1.1". That section defines a compact matrix structure group, a closed subgroup of `Matrix.unitaryGroup (Fin N) ℂ` with an invariant inner product. Either state §7.2 for those groups (SU(2) is one) or say that the supplier's identities are used for matrix groups only.

## N01 — Wording to settle when the supplier addition is written.

"the planned §5.8" (Scope), "the next section of Layer 5 after §5.7, modelled on it" and the full statement under `### From TauCetiRoadmap.RealSemisimpleLieGroups` describe an addition that is not yet a section; once the unit exists the README cites §5.8 like any other section and the contract lists what is used. "No roadmap consumes these definitions yet" is likewise dated wording.

## N02 — CVZ24, Table 2.1 has no column β = 1.

In §4.5 the sentence "for β ∈ {1/2, 1} every lattice occurs (CVZ24, Table 2.1)" cites the table for β = 1, which it omits (its columns are 1/2, 1/6, 5/6, 1/4, 3/4, 1/3, 2/3); the case β = 1 is SZ24, Definition 6.11, as the README says two lines earlier.

## Review record

**Principles.** No route-specific shortcut, no re-planned roadmap, no copied passage, no algorithm. Supply is one-directional: the dependency check reports

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 146 edges, 0 problem(s)

with no UPWARD or CYCLE line. This is a design: there is no `Suggested.lean`, so the Lean form, the one-tactic probe and elaboration do not apply (this lane does not elaborate).

**The planned supplier addition** (quaternionic hyperbolic space, RealSemisimpleLieGroups Layer 5). The supplier on main ends Layer 5 with §5.7 (complex hyperbolic space) and names no §5.8 anywhere, so 5.8 is the next free id; SpecialFunctionsRankOneSymmetricSpaces says in its scope that the geometry of `Sp(n, 1)/(Sp(n) × Sp(1))` belongs to RealSemisimpleLieGroups, which confirms the owner. No roadmap on main or open states the ball model of `ℍH^m`. I recomputed its statements: the chart action `x ↦ (Ax + b)(cx + d)⁻¹` from `g = [[d, c], [b, A]]`; the Killing form `4(m + 2) Re tr(XY)` (from `(2n + 2) tr` on `𝔰𝔭_(2n)(ℂ)`, `n = m + 1`, and `tr_ℂ = 2 Re tr_ℍ`), `Re tr(Y_v²) = 2|v|²`, hence `8(m + 2)|v|²`; for m = 1, `g_𝔹 = |dx|²/(1 − |x|²)²`, curvature −4, Killing curvature `−4/24 = −1/6`, equal to the value `−1/(2(n − 1))` of `𝔰𝔬(4, 1)` with form `3 tr`; `Ric = −(3·4 + (4m − 4)) = −4(m + 2)`. The Killing form of `𝔰𝔭(p, q)` is not among those §0.4 records, so the addition must prove it itself. It is sound as planned; at the package stage it is written as a unit with its needs line (§0.4, §5.2, §5.3) and no source line.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 5.1 | ComplexKahlerGeometry §1.3, §6.1 | yes | yes | §6.1 proves Kähler ⇔ `∇J = 0`; §1.3 has the Nijenhuis tensor and eigenbundles |
| 4.5 | ComplexKahlerGeometry §7.6 | yes | yes | flat Kähler torus `E/L` |
| 2.1, 2.2 | HamiltonianReduction §R1.3, §R3.0 | yes | yes | `ι_(ξ_M)ω = dμ_ξ`; differential identity; generic form descent with kernel condition |
| 2.2 | SmoothBundlesConnections B1.4 | yes | yes | free proper quotient, as HamiltonianReduction §R3.0a also uses it |
| 3.1, 3.2, 4.4, 4.6, 4.8 | SmoothBundlesConnections B6.2, B6.3, B6.5 | yes | yes | sign recomputed below |
| 3.1, 5.1, 7.2, 7.3 | SmoothBundlesConnections B2.2, B3.1, B4.1, B4.2, B5.2 | yes | headings and opening statements read | |
| 1.1, 6.1 | RiemannianGeometry §1.1 | yes | yes | first Bianchi identity (item 1) |
| 2.2, 6.1 | RiemannianGeometry §1.3 | yes | yes | Riemannian submersions; `HP^d` with curvature in [1, 4] |
| 1.1, 4.3, 6.2 | RiemannianGeometry R4 item 7 | yes | yes | quotient by a free properly discontinuous group of isometries, with completeness |
| 3.1, 4.1, 7.2 | DifferentialGeometry 12.3, 12.4, Layers 0–2 | yes | yes | |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3 | yes | partly | C04; `F = dA + ½[A ∧ A]` agrees |
| 6.2 | RealSemisimpleLieGroups §0.4, §5.6 | yes | yes | §5.6: free action for torsion-free Λ, complete quotient |
| 6.2 | RealSemisimpleLieGroups §5.8 | planned addition | reviewed above | |
| 1.1, 1.3 (Checks) | K3Surfaces §2.1, §5.2 | yes | yes | `σ = ω_J + iω_K`, `IJ = K`; sphere `aI + bJ + cK` |
| 4.5, 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes, at its open head | yes | new roadmap, earlier in the merge order; `C_β` is a Check of §3.5 |

**Library names.** All 54 backticked library names resolve at the pins; among those opened: `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` (`TauCeti/Geometry/Manifold/Riemannian/AlmostComplex.lean`, docstring `ω_x(u, w) = ⟪J_x u, w⟫`, the README's convention); `TauCeti.exists_almostComplexStructure_inner_eq_iff` (`TauCeti/Analysis/InnerProductSpace/HodgeStar/ComplexStructure.lean`: `g(u, v) = ω(u, Jv)` iff self-dual or anti-self-dual and `‖F‖² = 2`); `Bundle.ContMDiffRiemannianMetric.riemannCurvatureNorm` (`TauCeti/Geometry/Manifold/Riemannian/Curvature/Norm/Basic.lean`, the Hilbert–Schmidt norm, with `riemannCurvatureNorm_sq_eq_sum` the full orthonormal sum, so `|Rm|² = 2n(n − 1) = 24` on `S⁴`); `TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero`; `TauCeti.SmoothAlmostComplexStructure.isInvolutiveComplexDistribution_eigenspace_neg_I_iff`; `TauCeti.regularLevelChartedSpace`; `Bundle.ContMDiffRiemannianMetric.quotient` (`TauCeti/Geometry/Manifold/Riemannian/Pullback/Descent.lean`); `TauCeti.SmoothForm.descend` (`TauCeti/Geometry/Manifold/DifferentialForm/Quotient.lean`); `TauCeti.instIsManifoldQuotient` with its additive form; `TauCeti.isCompact_unitary_quaternion` and `TauCeti.quaternionUnitaryIsometry` (`TauCeti/Analysis/Quaternion/UnitaryMatrix.lean`); Mathlib `CovariantDerivative.leviCivitaConnection` and `IsLeviCivitaConnection` (`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean`), `isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul` (`Mathlib/Topology/Covering/Quotient.lean`), `IsZLattice`, `InnerProductSpace.HarmonicOnNhd`.

**Adversarial table** (sampled targets, headlines, and the targets the findings touch).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: Kähler forms, orientation, σ | `I = L_i` on ℍ; `σ(Iu, v)` | `I(1, i, j, k) = (i, −1, k, −j)`; `ω_I = e⁰¹ + e²³`, `ω_J = e⁰² − e¹³` (`J(i) = −k`), `ω_K = e⁰³ + e¹²` (`K(i) = j`); `σ(Iu, v) = −ω_K + iω_J = iσ` | true | none |
| Conventions: moment map of `q ↦ qe^(it)` | q = 1, v = j | `dμ_a(v) = Re(iq̄e_a v)` from `ω_a(qi, v)`; `μ = −½qiq̄`, `μ(1) = −i/2`; `dμ(j) = −½(ji − ij) = k`; `(g(I_a i, j))_a = (0, 0, 1)` | true | none |
| Conventions: Gibbons–Hawking witness | q = 1 | `dy(1) = i`, `dy(i) = 0`, `dy(j) = −k`, `dy(k) = j`; `dy₁ ∧ dy₂ ∧ dy₃ ∧ θ = dx₀₁₂₃`; `(ω₁, ω₂, ω₃) = (e⁰¹ + e²³, e⁰² − e¹³, e⁰³ + e¹²)`; SZ24's `ω₁ = ω₃` here; CVZ24's triple `(ω₃, −ω₂, ω₁)`, determinant +1 | true | none |
| Chern sign against SmoothBundlesConnections B6.2 | Hopf bundle `q ↦ ½qiq̄` | flux of `∗d(1/(2r))` is −2π on outward spheres; B6.2 has +2π on complex-oriented `ℂP¹`; the map reverses orientation (`(j, R_i j) = (∂_(x₂), −∂_(x₃)) ↦ (−∂_(y₃), −∂_(y₂))`) | consistent | none |
| 0.1 forms determine structure; stabilisers | ℍ; right triple; `x ↦ 2x` | `(ω_K♭)⁻¹ω_J♭ = K⁻¹J = I`, `I⁻¹K = J`, `J⁻¹I = K`; right triple `e⁰¹ − e²³, e⁰² + e¹³, e⁰³ − e¹²`; scaling multiplies `ω_a` by 4 | true | C01 |
| 0.2 metric of a definite triple | cω; `A ∈ GL(3)`; `(ω_I, ω_J, ω_J + ω_K)`; `diag(1, 1, −1)` | `Q ↦ c²Q`, volume `× c²`, metric `× c`; `A = c·1`: `\|det A\|^(1/3) = c`; Q rows (1,0,0),(0,1,1),(0,1,2), det 1, `\|ω_J + ω_K\|² = 4`; `J₁J₂ = −J₃` | true | none |
| 1.1 closed triples, Ricci-flatness (headline 1) | conformal `S⁴`; unit `S²` | `dσ(X, Y, Z) = −σ([X, Y], Z)` on the kernel; `d(fω_I) = df ∧ ω_I ≠ 0`; `ρ(e₁, Ie₁) = 1` and `Σ⟨R(e₁, Ie₁)e_l, Ie_l⟩ = −2`; `tr(IA) = −tr(IA)` when `[A, J] = 0` | true | none |
| 1.2 triples on 4-manifolds | `A ∈ O(3)`, det −1 | closed, same metric, `J₁J₂ = −J₃` | true | none |
| 2.1 hyperkähler moment maps | adjoint action on `𝔤 ⊗ ℍ`; left circle | `I(v) = (−v₁, v₀, −v₃, v₂)`, `J(v) = (−v₂, v₃, v₀, −v₁)`; `d⟨μ₁, ξ⟩ = ω_I(ξ_X, ·)`, `d⟨μ₂, ξ⟩ = ω_J(ξ_X, ·)` term by term; `μ₂ + iμ₃ = [α, β]`; `L_(e^(it))L_jL_(e^(−it)) = L_(je^(−2it))` | true | none |
| 2.2 the quotient (headline 2) | circle on ℍ; diagonal circle on ℍ², ζ = 0 | transpose of `dμ_x` is `(ξ_a) ↦ g(Σ I_a ξ_a·x, ·)`, injective by orthogonality; `(qju)i(qju)‾ = −qiq̄` (`jij = i`); action `u ↦ ue^(2it)`; quotient `ℍ/{±1}`; `⟨(v, vj), (qi, −qk)⟩ = 0`; dimensions `4n − 3 dim G`, `4n − 4 dim G` | true | none |
| 3.1 Gibbons–Hawking (headline 3) | `V = 1/(2r)` with reversed circle and `θ = −θ₀` | `dω_i = −dx_i ∧ π*F + dV ∧ dx_j ∧ dx_k`; with `F = −∗dV` the metric is flat `ℍ ∖ 0` and carries the triple of `(R_j, R_i, R_k)` | layer statement true; Summary sentence false | R01 |
| 3.2 smooth extension, Taub–NUT | N = 1; N = 2, c = 0 | `V/V₀ = 1 + 2rh`, `P₀((1 + 2rh)⁻¹ − (1 + 2rh)) = −⟨qi, dq⟩²(2h + \|q\|²h²)/(1 + 2rh)`; volume `(8π²λ/3)ρ³`; `ℍ/{±1}`: `V' = 4V = 1/\|y'\|`, `y' = y/2` | true | none |
| 4.1 instantons | scaling; `S⁴` norm | `\|Rm\|² ↦ c⁻⁴`, `dvol ↦ c⁴`; `2n(n − 1) = 24` | true | none |
| 4.2 asymptotic to a model end | `(1 + \|x\|⁻¹)g`; weights; `E = T³ × ℝ`, `r = e^t`, `φ = (−t, −x)` | `\|g_Euclid\| = 2`; `r^(−δ−k)/s^(−δ'−k) = r^(δ'−δ)V^((δ'+k)/2) → 0`, `s ≥ r` when `V ≥ 1`; `r ∘ φ = 1/r` | composition false as stated | R02 |
| 4.3 ALE | `Γ = ⟨L_i⟩` | `iji⁻¹ = −j`; volume `(π²/2)(ρ⁴ − R⁴)/\|Γ\|` | true | none |
| 4.4 ALF | `A_(2k−5)`; `R_j` | Chern `4 − 2k`; curvature `±n ∗d(1/(2\|x\|)) = ∗d((k − 2)/\|x\|)` in both cases; `(qj)i(qj)‾ = −qiq̄`; `R_j*θ₀ = −θ₀`; `R_βιR_(−β) = R_(2β)ι`; order `2n = 4\|k − 2\|`, CC21's `4\|e\|` with `k = 2 − e` | true | none |
| 4.5 ALG | `q = U + Vj`; β = 2/5; wrong gluing | `dU ∧ dV = (e⁰² − e¹³) + i(e⁰³ + e¹²)`; orders 1, 2, 3, 4, 6 give the eight β; factor `e^(4πiβ)` | true | N02 |
| 4.6 ALG* | `σ₂σ₁`; `ισ₂ι⁻¹`; rescaling by L | `σ₂σ₁ = σ₃^(2ν)σ₁σ₂` (difference `4π²`); `dΘ = (ν/π)dθ₁ ∧ dθ₂ = ∗dV` (`∗dr = r dθ₁ ∧ dθ₂`); Chern 2ν; `ισ₂ι⁻¹ = (θ₁, θ₂ − 2π, θ₃ − 2πθ₁ + 2π²)`; `V(R) = 1`; fibre area `4π²` against `4π²L²` | model true; family not scale-closed | R03 |
| 4.6 Catch on SZ24, Definition 6.12(2) | lift of `(−x, −y, θ₂ + π)` | base map preserves orientation and V, so the lift has `Θ ↦ Θ`; `dx ∧ Θ + V dy ∧ dθ₂ ↦` its negative; only `dθ₂ ∧ Θ + V dx ∧ dy` is fixed | catch holds | none |
| 4.7 ALH | Gibbons–Hawking with `V ≡ 1` | `(ω₁, ω₂, ω₃) = (−ω'₃, ω'₂, ω'₁)` for `y = (φ, x₁, x₂)`, determinant +1 | true up to a rotation | none |
| 4.8 ALH* | flux; growth; rescaling | `∫∗dV = 2πb`; distance `(2/3)√b z^(3/2)`; volume `2π²bρ²`; (area)(length)² `= 8π³` against `8π³L⁴` | model true; family not scale-closed | R03 |
| 4.9 six types | exponents | 4, 3, 2, 2, 1, 4/3; ALG* volume `ρ² log ρ` against distance `ρ(log ρ)^(1/2)` | true once R03 is repaired | R03 |
| 5.1 special Kähler | `(x, y + x²)`; `(x, x + y)`; `F = z³/6` | `d^∇I = −2 dx ∧ dy' ⊗ e₂ ≠ 0` in the parallel frame `e₁ = ∂_x − 2x∂_y`, `e₂ = ∂_y`; `w = (−1 + i)z`, `τ = −1 + i`; Gauss curvature `1/(2y³)` | true | none |
| 5.2 coordinates and period matrix | P with blocks (0, −1, 1, 0); cone monodromy | `τ = −1/τ̃`; `e^(2πiβ)(z, w) = (cos·z + sin·w, −sin·z + cos·w)` with `w = iz` | true | none |
| 6.1 quaternion-Kähler | rotating frame on `ℍ²`; `ℍP^m` | `X = ½(L_i + R_i)`: `1 ↦ i`, `i ↦ −1`, `j, k ↦ 0`; `[X, J] = L_k ⊕ 0`, `[X, K] = −L_j ⊕ 0`, `[X, I] = 0`; `(vi)u = (vu)(u⁻¹iu)`; `∇P_Q` has five slots | true | none |
| 6.2 quaternionic hyperbolic space | m = 1; differential; Ricci | `d(x ↦ (Ax + b)(cx + d)⁻¹)(u) = (A − yc)u(cx + d)⁻¹`; `R_q ↦ R_(s⁻¹qs)`; `⟨x, uq⟩ = ⟨x, u⟩q`; `g_𝔹 = \|dx\|²/(1 − \|x\|²)²`; `Ric = −4(m + 2)` | true | C02 |
| 7.1 ADHM moment maps | n = r = 1 by hand; n = 3, r = 2 numerically | `ω_J(ξ, v) + iω_K(ξ, v) = −iθ d(ij)(v)`; random data: `d⟨μ, ξ⟩(v)` against `g(I_a ξ_X, v)`: 65.632644 and 65.632644 (real), 13.851531 and 13.851531 (J), 6.073937 and 6.073937 (K); dimension `4n² + 4nr − 4n² = 4nr`; freeness: `0 = t·dim V'` | true; freeness unowned | R04 |
| 7.2 Bogomolny equation | charge-one solution near r = 0; scaling | `A_m ≈ (2/3)ε_(amn)x_n t_a`, `(∗F)_k = −(4/3)t_k`, `∇Φ = −(4/3)t_k dx_k` for `Φ = −(H/r)x̂_a t_a`, so `∗F = ∇Φ` with the README's sign; `d_A^* = (−1)^k ∗d_A∗` in dimension 3; `∗φ_λ*F = λφ_λ*(∗F)`; `−½tr((iσ_a)²) = 1` | true | C04 |
| 7.3 Catch on KS15 (2.42) | `t = π/m` | `e^(tΦ) = diag(e^(itm), e^(−itm)) = −1` at infinity; `−e^(tΦ)` is framed; the constant −1 acts trivially | catch holds | C03 |

**Duplication audit.** Searched main and the open heads by object: hyperkähler structures and triples occur only in K3Surfaces (§2.1, §5.2, the K3 case, cited as Checks) and in passing in MotivesAndAlgebraicCycles; Gibbons–Hawking appears only as an author name in two physics roadmaps; no roadmap states special Kähler, quaternion-Kähler, ADHM or Taub–NUT objects; "Bogomolny" occurs in YangMillsConnectionsAndCaloricGauge only as a reference for a stability bound; quaternionic hyperbolic space is named in the scope of SpecialFunctionsRankOneSymmetricSpaces as belonging to RealSemisimpleLieGroups. LengthSpacesAndPointedLimitsDictionary names gravitational-instanton roadmaps as consumers of its Layers 1–2 and owns the cones `C_β`, which this design cites. The pinned libraries have none of the objects defined here. No open pull request changes this roadmap, none drops an id it cites, and the only id found nowhere is the planned §5.8.

Overlap check: read HamiltonianReduction, SeibergWittenTheory, YangMillsConnectionsAndCaloricGauge; nothing shared: moment maps and descent stay with HamiltonianReduction, gauge identities with YangMillsConnectionsAndCaloricGauge, and none of them states a hyperkähler, instanton-end or monopole-moduli object.

**Completeness.** Every section has its hypotheses, locators and a `*Needs:*` line; every layer has Examples and Dependencies; I found no Check that is false and none that every candidate passes. The layers are worked back from the objects (linear algebra, structures, quotients, the ansatz, ends, special Kähler, quaternion-Kähler, moduli) and follow no source.

**Headline theorems.** The three statements of the Summary: closed triples with Ricci-flatness (§1.1, true), the quotient (§2.2, true), Gibbons–Hawking (§3.1 true, Summary wording R01). There is no Lean file at this stage.

**Copyright.** Compared the README's wording with the sources at: SZ24 Definitions 2.9–2.10 and §6.4 with Definitions 6.8, 6.11, 6.12, 6.15, 6.16; CVZ24 Definitions 1.1–1.3, 1.8, §2.1 and Definition 2.3; CC21 §2 and Definition 2.1; Fre99 Definition 1.1, (1.3)–(1.16), Remarks 1.17–1.20, Definition 1.37, Proposition 1.38; Hit92 §3.1, Theorems 2 and 3, §§3.6–3.9; KS15 (1.1)–(1.3), Definition 2.6, (2.38)–(2.42), (2.53); Car11 §2; HSVZ22 §2.2; Hum26 §2.3.2. The shared material is formulas and definitional clauses of a dozen words (the three clauses of Fre99, Definition 1.37 are the closest); the routes, Checks and catches are the README's own. No table, figure or list of examples is taken over.

Source independence: 14 passages compared with 9 sources, none shared; largest share SZ24, 22 of 112 locators; contents compared with SZ24 (Introduction, Preliminaries, Geometric structures over the regular region, two singularity sections, Classification, Discussions): independent.

Research link: §§1.2, 3–5 are the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems (Chen–Viaclovsky–Zhang 2024); §§2.2, 7.1, 7.3 of Kottke–Rochon's L²-cohomology theorems; §6 of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, Hum26 as read.

## Verified sound

- Dependency direction: 0 problems; 15 groups of supplier citations resolved (table above); 54 library names resolved at the pins.
- Sample of 15 targets (0.1, 0.2, 1.2, 2.1, 2.2, 3.1, 4.2, 4.3, 4.5, 4.6, 4.8, 4.9, 5.1, 6.2, 7.2): every locator to a readable source was opened and supports the statement, with the two exceptions C02 and N02. Read in addition: Car11 §2 (the formulas of §7.1), KS15 Definition 2.7, (2.39)–(2.42), (2.53), Definition 2.10 (for §7.3), KR24 after (4.1), HSVZ22 (2.19), Fre99 Proposition 1.38(d) and (1.40).
- The three source catches the README records (SZ24 Definition 6.12(2), KS15 after (2.42), the sign of Fre99 (2.2)) and the sign of Hum26 (2.20) were recomputed and hold.
- 28 rows of computed values in the adversarial table; 24 statements unchanged.
- Downstream use: an ALG* gravitational instanton of order n with parameters ν, κ₀, L (CVZ24, Definition 1.8; from the README's Downstream consumers), 6 clauses: complete hyperkähler 4-manifold with its triple → §1.1, §1.2; non-compact with `|Rm| ∈ L²` → §4.1; non-flat → §4.1's separate hypothesis with the library's curvature; model space of parameters ν, κ₀ → §4.6; scale L → no provider (R03); diffeomorphism with decay of metric and triple in s → §4.2 (the variants with the triple and in a weight).
- Downstream use: the classification by ends (SZ24, Theorem 1.2), 4 clauses: non-flat gravitational instanton → §4.1; unique asymptotic cone → LengthSpacesAndPointedLimitsDictionary Layer 2; flat metric cone of dimension d → LengthSpacesAndPointedLimitsDictionary §3.5; ALE, ALF, ALG, ALG*, ALH, ALH* → §4.9, which fails for rescaled ALG* and ALH* instantons (R03).
- Downstream use: the L²-cohomology of the Nakajima metric (KR24, Theorem 4.5), 3 clauses: hyperkähler quotient → §2.2; the Nakajima metric `g_n` on the centred quotient → §7.1 on condition of freeness, unowned (R04); the identification with the Hilbert scheme and its L²-cohomology → outside this roadmap, as the README says.

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99, AH88 are recorded as uncertified and were not read; each stands beside a readable witness (Hit92 Theorem 3, Hum26 §2.3.2, Hum26 (2.27), Car11 §2 and NY03, KS15) or is cited for a statement the roadmap does not make.
- Outside the sample and not opened: NY03 §3.1 and §3.3 (§7.1), KR24 §6 and (6.2), KS15 Definition 2.9, (1.4)–(1.7), (2.54), (2.55) (§7.3), SZ24 Theorem 6.19 and the proof of Theorem 6.9.
- The charge-one monopole of §7.2 was checked to leading order at the origin and at infinity, and its action against KS15 (2.38); I did not recompute the residual of the full solution.
- No elaboration: the design has no Lean file.

## Source issues

- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of the ALG* end covers the standard involution of the plane and the rotation by π of the circle factor; it should be the reflection of the circle factor, as in CVZ24 before Remark 2.1, since a lift of the rotation preserves only one form of the triple; affects a stated result.
- **Error** in KS15 after (2.42), printed page 18: the source says the circle action on framed monopoles of mass m is non-trivial for 0 < t < 2π/m; it should be for 0 < t < π/m, since at t = π/m the transformation is minus a framed one and −1 acts trivially; affects nothing.
- **Misprint** in Hum26 at §2.3.2, before (2.27): the source calls Z the unit ball of the bundle Q; it should be the unit sphere, the elements of square −1; affects nothing.

## For the human reviewers

- Scope: §7.3 names the monopole moduli spaces `M_k`, `M⁰_k`, whose manifold and hyperkähler structure is cited (KS15 after (2.41); AH88, not read) and owned by no roadmap; whether a dictionary should name objects whose existence theorem is unowned is a scope decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "18fcf4ccc9e2eb4ffb5c820e64cff75bce540e57", "job": "REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
