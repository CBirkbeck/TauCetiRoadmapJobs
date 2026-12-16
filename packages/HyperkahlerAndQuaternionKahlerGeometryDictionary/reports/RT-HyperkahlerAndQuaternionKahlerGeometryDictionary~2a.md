<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36219#issuecomment-7777801341 -->
Red team round 2 pass a (claude) of b497874

Verdict: accepted

**Source independence:** 25 passages compared with 6 sources (SZ24, CVZ24, CC21, Hit92, KS15, Fre99), none shared beyond formulas, standard names and hypothesis lists that can be written one way; largest share SZ24, 31 of 155 citations by key; contents compared with SZ24 (its sections 1–7: introduction, preliminaries, regular region, two singularity sections, classification, questions): independent, Layers 0, 3, 5 and 4 draw on its §2.4, §3.1.1, §3.2 and §6.4, out of its order and with other sources between them.

**Research link:** Layer 4 is the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; Layer 7 that of Kottke–Rochon's L²-cohomology and Kottke–Singer 2015; Layer 6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, KS15 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding. Two small corrections and one format note, none blocking. Every finding and small
correction of the first round is repaired at this head, and no repair introduced an error. The new
Lean statement `gibbonsHawking_isClosed_iff` is true as typed: I checked it against the pinned
definitions of the wedge, the inner product of forms, the volume form and the Hodge star.

## Repairs of the first round, one by one

| earlier remark | state at this head | witness |
|---|---|---|
| Pass a F01 = pass b F02 (P2): the docstring said the pins have no smooth principal circle bundle with a connection form | repaired | `Suggested.lean` now states headline 3, `gibbonsHawking_isClosed_iff`, on `TauCeti.PrincipalBundle.IsConnectionForm`; the docstring leaves out only "the hyperkähler metric of the Gibbons–Hawking construction", with the reason that `V g + V⁻¹θ²` is "a construction rather than a simple definition". README §3.1 now says the equivalence "holds over every oriented Riemannian 3-manifold with closed 1-forms … for every smooth V, and for every non-zero constant multiple of a connection form". Truth recomputed below. |
| Pass b F01 (P2): the quotient theorem of §2.2 is false with boundary | repaired | §2.2: "with X without boundary and second countable (Conventions)"; Summary headline 2: "a hyperkähler 4n-manifold without boundary and second countable"; Conventions: "Every other statement about manifolds is made for manifolds without boundary that are second countable … except where a manifold with boundary is named as such". The closed ball of ℍ² is a Check of §2.2; I recomputed it (`|μ| ≤ ½|q|²`, equality only on the unit sphere of ℂ², so dim Z = 3 and Z/S¹ = S²). HamiltonianReduction Conventions 2 does assume "Hausdorff, second countable and without boundary". |
| Pass b F03 (P2): the docstring said the pins have no smooth subbundle of End(TM) | repaired | Docstring: "the pins have no quaternionic hyperbolic space as a Riemannian manifold … (Tau Ceti has the Lie algebra `TauCeti.quaternionicUnitaryLieAlgebra` of `Sp(p, q)`, not the group or its symmetric space)", and "The predicate of README §6.1 itself can be written at the pins". Both library names exist at the pin (`TauCeti/Algebra/Lie/Symplectic/QuaternionicUnitary.lean`, `TauCeti/Geometry/Manifold/VectorBundle/Subbundle.lean`). |
| C01 of both passes: the quotient theorem at the pins | repaired | Docstring: "the pins have the quotient manifold theorem for a free proper smooth action on a boundaryless manifold (`ProperSMul.orbitRelQuotientChartedSpace`) … the level of a triple of moment maps carries no smooth action of the group at the pins". At the pin `levelSubMulAction` is defined only for `SmoothTwoForm.IsEquivariantMomentMap` (`TauCeti/Geometry/Symplectic/Hamiltonian/EquivariantMomentMap/LevelAction.lean`), so the reason is true. |
| Pass a C02 = pass b C03: attributions to SZ24 and Hum26 | repaired | §4.6: "(the source fixes no length; 1 is the length for which the bundle has degree 2ν)"; SZ24 Definition 6.12(1) indeed fixes none (SZ24 line 2057). §6.2: "this description in the ball model is this roadmap's". §6.1: "Hit92 §9.2 describes these manifolds by holonomy in Sp(m)·Sp(1)"; Hit92 §9.2 says so (Hit92 line 722). |
| Pass a C03 = pass b C04: scaling needs a sign | repaired | §0.2 Check: "g_(cω) = \|c\| g_ω … for c = −1 the triple −ω has the metric of ω". |
| Pass a C04: redundant fields | repaired | §1.1: "The conditions on K follow from those on I and J and IJ = K … they are listed so that the three structures enter alike." |
| Pass b C02: completeness of the multi-centre metrics had no route | repaired | §3.2 "Route for completeness": recomputed, `1/(2\|x − p_j\|) ≥ 1/(4\|x\|)` for `\|x\| ≥ max\|p_j\|`, so `V ≥ (N/4)/\|x\|` and `∫(a/r)^(1/2) dr = ∞`; `complete_of_proper` is in `Mathlib/Topology/MetricSpace/ProperSpace.lean`. |
| Pass a N01: a line over 100 characters | repaired | no line of `Suggested.lean` exceeds 100 characters. |
| Pass b N01: the sign against SmoothBundlesConnections B6.2 | repaired | Conventions, "Sign witness". Recomputed: with `q = z₁ + jz₂`, `qiq̄ = i(\|z₁\|² − \|z₂\|²) − 2i z₁z̄₂ j`, so at `z = z₂/z₁ = u + iv` near 0 the image is `(½, −v, −u)` and `∂_u, ∂_v ↦ −e₃, −e₂`, with `det(e₁, −e₃, −e₂) = −1`. Against B6.2's map `(2z̄₁z₂, \|z₁\|² − \|z₂\|²)` the two spheres differ by `(X, Y, Z) ↦ (Z, −Y, −X)`, of determinant −1. So −1 here and +1 there agree. |

## C01 — The equivalence "parallel ⇔ closed Kähler form and vanishing Nijenhuis tensor" is attributed to a library theorem about a different metric

§1.1 (README lines 255–258), the docstrings of `IsHyperkahler` and of
`isHyperkahler_iff_isClosed_kahlerTwoForm`, and the Tau Ceti contract cite
`TauCeti.SmoothTwoForm.Compatible.isKahler_iff_leviCivita_hom_eq_zero` for the statement that an
orthogonal almost complex structure of `(M, g)` is Levi-Civita-parallel exactly when its Kähler form
is closed and its Nijenhuis tensor vanishes. That theorem is about the metric built from a compatible
pair (`hform.metric`, installed by `letI` in its statement), not about an ambient
`RiemannianBundle` instance, which is what `IsHyperkahler` and the two theorems use. An implementer
who follows the citation has to compare the two metrics first.

The pinned library has the statement in the form needed:
`TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`
(`TauCeti/Geometry/Symplectic/Manifold/Kahler/Connection.lean`), for an ambient metric, a torsion-free
metric-compatible connection and an orthogonal `J`: `(∀ x, cov.hom cov J.toEndomorphism x = 0) ↔
(J.kahlerTwoForm hJ).IsClosed ∧ J.nijenhuis = 0`. Cite it in §1.1, in the route of the closed-triple
criterion and in "From Tau Ceti", beside the one named now. It gives the direction "parallel ⇒
closed" of `isHyperkahler_iff_isClosed_kahlerTwoForm` at once; the converse still needs the vanishing
of the three Nijenhuis tensors from the closedness of the other two forms, so the theorem is not
padding.

## C02 — The last Check of the supplier addition tests a metric that is not the one its conclusion speaks of

In `additions/quaternionic-hyperbolic-space.md`, the third Check takes "the one-term metric
`|dx|²/(1 − |x|²)²`" and concludes "so the term `|⟨x, dx⟩|²/(1 − |x|²)²` is needed". Dropping that
term from `g_ℍ𝔹` leaves `|dx|²/(1 − |x|²)`, with the first power in the denominator, which is not the
metric tested. What the Check computes is true (the tested metric is a quarter of the real
hyperbolic one, of constant curvature −4, so for `m ≥ 2` it is no multiple of `g_ℍ𝔹`). Say that
instead: "so the conformally flat metric is not the invariant one for `m ≥ 2`"; or test
`|dx|²/(1 − |x|²)`, which at `x ≠ 0` gives a radial vector `u = xλ` the squared length
`|u|²/(1 − |x|²)` where `g_ℍ𝔹` gives `|u|²/(1 − |x|²)²`.

## N01 — A stray line break in a docstring

In the docstring of `isHyperkahler_iff_isClosed_kahlerTwoForm` (lines 113–115 of `Suggested.lean`)
the sentence breaks after "involutive and the"; rewrap it.

## Suggested.lean declarations

I compared the elaborated type of each of the eight declarations with its README statement. No
binder a statement needs is missing; nothing changed since the repair. I ran no Lean.

| declaration | section and context | instances and values computed | result |
|---|---|---|---|
| `IsHyperkahler` (structure, Prop) | `Hyperkahler`; `E H M I`, `IsManifold I ∞ M`; metric instances in its own binders | flat ℍ with (I, J, K): all seven fields hold; (I, J, −K): `apply_apply` fails, `IJ(1) = k ≠ −k`; `f·g_Euclid` on ℝ⁴: `parallel₁` fails (`d(fω_I) ≠ 0`) | the object of §1.1 |
| `isHyperkahler_iff_isClosed_kahlerTwoForm` | same; no `T2Space` | (⇒) is the pinned lemma of C01, three times; (⇐) needs `N_(J₁) = 0` from `d(ω₂ + iω₃) = 0`; round S⁴ minus a point: left side false (Ric = 3g), right side false | true; not one tactic |
| `IsHyperkahler.ricciTensor_eq_zero` | same; `[T2Space M]` in the signature | unit S²: `ρ(e₁, Ie₁) = 1 = −½·(−2)`; `tr(I∘A) = tr(J⁻¹IAJ) = −tr(I∘A)` for `A` commuting with `J` | true |
| `gibbonsHawking_isClosed_iff` | `GibbonsHawking`; every binder in its own signature | see the next paragraph; `V` constant: closed iff `d(ℓθ) = 0`; `F = −∗dV`: `dω_a = 2π*α_a ∧ π*∗dV ≠ 0`; `B = ∅`: both sides true | true as typed; hypotheses satisfiable (`dx₁, dx₂, dx₃` on ℝ³, trivial bundle) |
| `ADHMData` (structure) | `ADHM`; `n r` index types | `n` or `r` empty: empty matrices | fine |
| `ADHMData.unitaryAction` | own binders | `g = 1` gives `x`; `star g = g⁻¹` on `U(n)` | README §7.1 |
| `ADHMData.realMoment` | own binders | `n = r = 1`: `(2i)⁻¹(|i|² − |j|²)`; skew-Hermitian | README §7.1 |
| `ADHMData.eq_one_of_unitaryAction_eq` | own binders | compression to `V' = im(g − 1)` gives `0 = t·dim V'`; `t = 0`: commuting diagonal pair has a torus stabiliser, so `t ≠ 0` is needed; `r` empty, `n` non-empty: the level is empty (trace `0 ≠ nt`), statement vacuous there only | true |

The Gibbons–Hawking statement against the pinned definitions. `Manifold.Orientation IB B (Fin 3)`
carries `fact_finrank_tangentSpace`, so each tangent space of `B` has dimension 3.
`TauCeti.alternatingFormInner` is the Gram inner product, the wedge is in the determinant
normalisation (module docstring of `TauCeti/Analysis/InnerProductSpace/AlternatingForm.lean`), and
the Hodge star satisfies `α ∧ ⋆β = ⟨α, β⟩ vol` (`Orientation.wedge_formHodgeStar_apply`). With
`α_a` orthonormal and `α₀ ∧ α₁ ∧ α₂ = vol`: `α_b ∧ (α_(a+1) ∧ α_(a+2)) = δ_ab vol`, so
`⋆α_a = α_(a+1) ∧ α_(a+2)`. For `dV = Σ f_c α_c`: `dV ∧ α_(a+1) ∧ α_(a+2) = f_a vol = α_a ∧ ⋆dV`.
As the `α_a` are closed, `dω_a = π*α_a ∧ (π*⋆dV − d(ℓθ))`. `IsConnectionForm` gives
`θ(ξ♯) = ξ`, so `ℓθ(ξ♯) = ℓ(ξ) ≠ 0` for `ξ ≠ 0` (the Lie algebra is one-dimensional and `ℓ ≠ 0`),
and `π*α₀, π*α₁, π*α₂, ℓθ` are a coframe of the 4-dimensional total space. A 2-form
`η = Σ c_bc a_b ∧ a_c + Σ d_b a_b ∧ ℓθ` with `a_a ∧ η = 0` for the three `a` has every `c_bc` and
every `d_b` zero. Hence the equivalence, in both directions.

## Headline theorems and padding

Headlines of the README: closed triples and Ricci-flatness (§1.1, both stated); the hyperkähler
quotient (§2.2) and the ADHM quotient of dimension 4nr (§7.1), named in the docstring as not
statable, with the freeness of the ADHM action stated; Gibbons–Hawking (§3.1), its closedness
criterion stated and its metric half named as not stated; the quaternion-Kähler structure of ℍH^m
(§6.2), named as not statable. No declaration is padding: none follows from one library lemma, and
each of the two structures and two definitions is used by a stated theorem. No `example`, `#check`,
`set_option`, `lemma`, sorry'd data or `True` placeholder.

## Adversarial pass (values computed in this round)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, I, J, K and forms | basis 1, i, j, k | `ω_I = e⁰¹ + e²³`, `ω_J = e⁰² − e¹³`, `ω_K = e⁰³ + e¹²`; `J(1, i) = (j, −k)` against `(1, i)j = (j, k)` | as stated | none |
| Conventions, moment map | `q ↦ qe^(it)` | `dμ_a(v) = Re(iq̄e_a v) = ⟨e_a qi, v⟩`; `μ(1) = (−½, 0, 0)` | as stated | none |
| Conventions, Gibbons–Hawking witness | `q = 1` | `dy = (dx₀, dx₃, −dx₂)`, `θ = dx₁`, `dy₁₂₃ ∧ θ = +dx₀₁₂₃`, triple `= (ω_I, ω_J, ω_K)` | as stated | none |
| Conventions, sign witness (new) | `q = z₁ + jz₂`, `z = 0` | frame `(−e₃, −e₂)`, determinant −1; flux of `∗d(1/(2|x|))` is −2π | Chern number −1 | none |
| §0.1 forms determine the structure | `(ω_K♭)⁻¹ω_J♭` and cyclic | `K⁻¹J = −KJ = I`, `I⁻¹K = J`, `J⁻¹I = K` | as stated | none |
| §0.2 | `cω`; `Aω`; `(ω_I, ω_J, ω_J + ω_K)` | metric factor `|c|`; `|det A|^(1/3)`; `det Q = 1`, `Q₃₃ = 2` | as stated | none |
| §2.1 | `dμ_ℂ(Iv)`; left circle | `−dμ₃ + i dμ₂ = i dμ_ℂ(v)`; `μ = −½|q|²`, `J ↦ L_(je^(−2it))` | as stated | none |
| §2.2 ball Check (new) | closed and open unit ball of ℍ², `ζ = −½i` | dim Z = 3 against 5; Z/S¹ = S², dim 2 against 4; open ball Z = ∅ | Check true | none |
| §3.1 general closedness (new) | coframe argument above; `cθ` for `c ≠ 0` | `dω_i = dx_i ∧ (∗dV − d(cθ))` | as stated | none |
| §3.2 extension and completeness (new route) | near a centre; `c = 0` and `c > 0` | `P₀((1 + u)⁻¹ − (1 + u)) = −P₀(2u + u²)/(1 + u)`, `u = |q|²h`; `V ≥ (N/4)/|x|`; `N = 2`: `V' = 4V = 2/(2|x'|)` | as stated | none |
| §4.2 | test metric; composition; weights | `2(1 + |x|²)^(−1/2) ≥ |x|⁻¹` iff `3|x|² ≥ 1`; constant `c^(δ+k)`; `r^(−(δ−δ'))V^((δ'+k)/2) → 0`, `s ≥ r` | as stated | none |
| §4.2 complement compact | `X ∖ Φ({r > R'})` | closed (the image of `{r > R'}` is open by invariance of domain) and inside `Ū ∪ Φ({R ≤ r ≤ R'})` | as stated | none |
| §4.4 | `k > 2`, `k < 2`; `R_j` | curvature `±n ∗d(1/(2|x|)) = ∗d((k − 2)/|x|)` with `n = |4 − 2k|`; `R_j*θ₀ = −θ₀`; `R_β ι R_β⁻¹ = R_(2β) ι` | as stated | none |
| §4.5 | orders of `e^(2πiβ)`; β = 1, ½ | eight values; product, and its quotient by `(−1, −1)` | as stated | none |
| §4.6 | `σ₂*Θ`, `dΘ`, `ι*Θ`; SZ24 comparison; torus area; volume | `Θ`; `(ν/π)dθ₁ ∧ dθ₂ = ∗dV`; `−Θ`; `κ₀ = −(ν/π) log 2π` for `L² = 1/2π`; `4π²`; `2π³ρ²V` | as stated | none |
| §4.6 Catch | base map `(−x, −y, θ₂ + π)` with `Θ ↦ Θ` | `ω₁ ↦ −ω₁`, `ω₃ ↦ ω₃` | Catch holds | none |
| §4.7, §4.8 | `V ≡ 1`; flux, distance, volume, scaling | ALH triple in coordinates `(−x₂, x₁, φ)`; `2πb`; `(2/3)(2πb/A)^(1/2)z^(3/2)`; `2π²bρ²`; `A' = L⁴A` | as stated | none |
| §5.1 | `F = z³/6`; `(x, y + x²)`; `(x, x + y)` | curvature `1/(2y³)`; `Δ(y + x²) = 2`; `w = (−1 + i)z` | as stated | none |
| §5.2 | cone; cylinder; `P = (0, −1; 1, 0)` | `e^(2πiβ)z = cos·z + sin·w`, `e^(2πiβ)w = −sin·z + cos·w`; translation `(1, i)`; `τ = −1/τ̃` | as stated | none |
| §6.1 | flat ℍ² with `X = ½(L_i + R_i)` | `X: 1 ↦ i, i ↦ −1, j, k ↦ 0`; `[X, L_j] = L_k` on the first factor only | not in Q | none |
| §6.2 and the addition | `m = 1`; Killing form; bracket; Ricci | `|dx|²/(1 − |x|²)²`; `B = (2m + 4)·2 Re tr`; `Re tr([Y_v, Y_w]²) = −4|a|² − 2 − 2|a|²`, `a = v*w`; `−(12 + 4m − 4)` | curvature `−1 − 3|v*w|²`, `Ric = −4(m + 2)` | C02 (wording of one Check) |
| §7.1 | `J²`; level for `t > 0`; map for `t < 0`; dimensions | `−1`; diagonal `|c|² − |b₁|²`, `|b_(m−1)|² − |b_m|²`, `|b_(n−1)|²` all `t`; `μ_ℝ ↦ −μ_ℝ`, `μ_ℂ ↦ μ_ℂ*`; `4n² + 4nr − 4n² = 4nr` | as stated | none |
| §7.2 | second-order equations; scaling; action | `∗d_A∇_AΦ = [∗F_A, Φ]`; `∗φ_λ*F = λφ_λ*(∗F)`; `2·2π = 4π`, `12.41 + 2π/40 = 12.57` | as stated | none |
| §7.3 | translation; `e^(πΦ)` | `1/|z − c| = 1/|z| + c·z/|z|³ + …`, so `v ↦ v + c`; `e^(π·diag(i, −i)) = −1` | as stated; Catch holds | none |

## Citations of other roadmaps

The sections the repair changed cite other roadmaps in these places; each was opened at main (or at
the open head for LengthSpacesAndPointedLimitsDictionary). The remaining citations are unchanged
since the first round; I confirmed that every cited heading still exists.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | HamiltonianReduction Conventions (item 2) | yes, on main under SymplecticGeometry | yes | "Hausdorff, second countable and without boundary" |
| Conventions, 2.1 | HamiltonianReduction Conventions (item 1), §R1.3 | yes | yes | `d⟨μ, ξ⟩ = ι_(ξ_M)ω`, fundamental field of a left action |
| Conventions, 2.2 | SmoothBundlesConnections B1.4 | yes, on main | yes | free proper quotient theorem |
| Conventions | SmoothBundlesConnections B6.2, B6.3 | yes | yes | Hopf action `(z₁, z₂)·λ`, connection `Im(z̄₁dz₁ + z̄₂dz₂)`, `∫F = 2π` for the orientation in which `z ↦ [1 : z]` is positive |
| Conventions, 3.1, 7.2 | SmoothBundlesConnections B3.1, B4.1 | yes | yes | |
| 2.2 | HamiltonianReduction §R3.0; RiemannianGeometry §1.3 | yes | yes | level data and generic descent; submersion metric |
| 3.1, 3.2 | SmoothBundlesConnections B6.5; DifferentialGeometry 12.3 | yes | yes | |
| 4.5, 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes, open head | yes | `C_β` over a circle of length `2πβ`; earlier in the merge order |
| 6.1 | RiemannianGeometry §1.1, §1.3 | yes | yes | |
| 6.2 | RealSemisimpleLieGroups §0.4, §5.6 | yes, on main | yes | `𝔰𝔭(p, q)` with `θ(X) = −X*`; free action of a torsion-free discrete subgroup, complete quotient |
| 6.2 | RealSemisimpleLieGroups §5.8 | this package's addition | yes | 5.8 is the next id after `### 5.7` and occurs nowhere in the supplier on main |
| 5.8 (addition) | RealSemisimpleLieGroups §0.4, §5.2, §5.3, §5.7; LieGroups Layer 9 | yes, on main | yes | §5.3: curvature `B([Y, Z], [Y, Z])`, `Ric = −½B`, Check `SO₀(n, 1)`: `B = (n − 1) tr`, curvature `−1/(2(n − 1))`; §5.7: `g_𝔹` with complex lines of curvature −2 |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge §1.1, §1.3; SmoothBundlesConnections B2.2, B4.2 | yes | yes | |
| 1.1, 1.3 (Checks) | K3Surfaces §2.1, §5.2 | yes | yes | comparison only |
| 1.1 | ComplexKahlerGeometry §1.3 | yes, on main | yes | eigenbundles of J and the Nijenhuis tensor |
| 1.1 | ComplexKahlerGeometry §6.1 | yes, on main | yes | Kähler as closed, compatible, integrable; equivalent to `∇J = 0` for Levi-Civita |
| 1.1 | RiemannianGeometry §1.1 | yes, on main | yes | Bianchi identities and curvature symmetries, used for Ricci-flatness |
| 1.1 | RiemannianGeometry R4 item 7 | yes, on main | yes | quotient by a free properly discontinuous group of isometries of any Riemannian manifold, with the descended metric |
| 2.1 | HamiltonianReduction §R1.3 | yes, on main under SymplecticGeometry | yes | moment maps and their operations |
| 2.1 | HamiltonianReduction §R3.0 | yes | yes | shared level data |
| 2.2 | HamiltonianReduction §R3.0 | yes | yes | level data and the descended form (with §R3.0a under it) |
| 2.2 | SmoothBundlesConnections B1.4 | yes, on main | yes | slices, quotients and homogeneous spaces |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | Riemannian submersions, horizontal and vertical projections |
| 3.1 | SmoothBundlesConnections B3.1 | yes | yes | principal connection forms on the charted total space |
| 3.1 | SmoothBundlesConnections B4.1 | yes | yes | curvature and the exterior covariant derivative |
| 3.1 | SmoothBundlesConnections B6.2 | yes | yes | first Chern class and classification of circle bundles |
| 3.1 | SmoothBundlesConnections B6.3 | yes | yes | rank-one Chern–Weil |
| 3.1 | SmoothBundlesConnections B6.5 | yes | yes | connections of fixed curvature form a torsor; uniqueness up to gauge and flat connections |
| 3.1 | DifferentialGeometry 12.3 | yes, on main (bold label in Layer 12) | yes | Laplace–Beltrami operator and its agreement with the flat Laplacian |
| 3.2 | SmoothBundlesConnections B6.2 | yes | yes |  |
| 3.2 | SmoothBundlesConnections B6.5 | yes | yes |  |
| 4.1 | DifferentialGeometry 12.4 | yes, on main (bold label in Layer 12) | yes | Riemannian volume form, density and measure |
| 4.3 | RiemannianGeometry R4 item 7 | yes | yes | free properly discontinuous isometric quotient, for `(ℍ ∖ 0)/Γ` |
| 4.5 | ComplexKahlerGeometry §7.6 | yes, on main | yes | complex torus `E/L` of a full lattice with its flat Kähler structure |
| 4.5 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes, open head | yes | the cone metric |
| 4.5 | LengthSpacesAndPointedLimitsDictionary §3.5 | yes, open head | yes | flat cones `C_β` |
| 4.6 | SmoothBundlesConnections B6.2 | yes | yes | circle bundles by degree |
| 4.8 | SmoothBundlesConnections B6.2 | yes | yes |  |
| 4.8 | SmoothBundlesConnections B6.5 | yes | yes |  |
| 5.1 | ComplexKahlerGeometry §6.1 | yes | yes | the Kähler predicate |
| 5.1 | SmoothBundlesConnections B4.1 | yes | yes | exterior covariant derivative `d_∇` |
| 5.1 | SmoothBundlesConnections B5.2 | yes, on main | yes | zero curvature if and only if local parallel trivialisations exist |
| 6.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities |
| 6.1 | RiemannianGeometry §1.3 | yes | yes | Hopf-submersion metric of `HP^d` and its curvature range, stated inside §1.3 |
| 6.2 | RealSemisimpleLieGroups §5.6 | yes, on main | yes | quotients by discrete subgroups |
| 6.2 | RealSemisimpleLieGroups §5.8 | this package's addition | yes | id 5.8 free after `### 5.7` |
| 6.2 | RiemannianGeometry R4 item 7 | yes | yes | completeness of the quotient metric when the source is complete |
| 7.2 | YangMillsConnectionsAndCaloricGauge §1.1 | yes, on main | yes | compact matrix structure group: closed subgroup of `U(N)` with an Ad-invariant inner product |
| 7.2 | YangMillsConnectionsAndCaloricGauge §1.3 | yes, on main | yes | gauge identities for smooth data on open subsets of `ℝ^d` |
| 7.2 | SmoothBundlesConnections B3.1 | yes | yes |  |
| 7.2 | SmoothBundlesConnections B4.1 | yes | yes |  |
| 7.2 | SmoothBundlesConnections B4.2 | yes, on main | yes | the gauge group |
| 7.2 | DifferentialGeometry Layers 0–2 | yes, on main | yes | forms and wedge, exterior derivative, orientations |
| 7.3 | SmoothBundlesConnections B2.2 | yes, on main | yes | fibre metrics and the Hilbert space of square-integrable sections |
| 7.3 | SmoothBundlesConnections B4.2 | yes | yes |  |
| 7.3 | YangMillsConnectionsAndCaloricGauge §1.3 | yes | yes |  |

Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`. No
UPWARD or CYCLE line.

Ownership. I searched main and the open roadmap heads again by object (hyperkähler structure,
quotient, triple and moment map; Gibbons–Hawking; Taub–NUT; ADHM; quaternion-Kähler; special
Kähler; gravitational instanton; quaternionic hyperbolic space). K3Surfaces has the K3 case only,
HorizonThermodynamicsAndUnruh and CosmologyFLRW use "Gibbons–Hawking" for the boundary term,
LengthSpacesAndPointedLimitsDictionary names instantons among its consumers, and
GeometryOfNumbersAndQuadraticArithmetic has one reference on quaternionic hyperbolic lattices. No
other roadmap, no board package in the index and no pinned declaration defines any of the objects
owned here. No name of `Suggested.lean` clashes with another roadmap's.

## Verified sound

- Declarations read: 8 of 8, with the module docstring. README lines read: all 1531 (25 sections,
  Conventions, scope, contracts, references). The supplier addition read whole, with
  `additions.json`.
- The supplier addition: placed after the last unit of Layer 5 in the form of that unit, id 5.8
  free, layer name as the supplier writes it, a needs line and no record line, no source cited.
  Its statements follow from the sections it names: Killing form, `𝔭`, the action of
  `Sp(1) × Sp(m)`, the chart formula `x ↦ (Ax + b)(cx + d)⁻¹`, the Killing factor `8(m + 2)`, the
  curvature and the Ricci constant were recomputed. Layer 5's Dependencies already name every
  roadmap the unit needs.
- Locators opened in this round: about 40 (SZ24 12, CVZ24 4, CC21 1, Hit92 9, KS15 12, Fre99 2),
  all supporting the claims attached to them. KS15 §2.7 ("The centre of a monopole"), which the
  first round could not locate, is a section of the text (KS15 line 815).
- Checks recomputed: about 70 bullets, listed in the table above; none false, none vacuous.
- Citations of other roadmaps checked: the 14 rows above.
- Pinned names: every library name the repair added resolves at the pins
  (`ProperSMul.orbitRelQuotientChartedSpace`, `ProperSMul.instIsManifoldOrbitRelQuotient`,
  `TauCeti.PrincipalBundle.IsConnectionForm`, `TauCeti.PrincipalBundle.exists_isConnectionForm`,
  `TauCeti.gaugeCurvature`, `TauCeti.gaugeCovariantDeriv`, `TauCeti.HasLocalContMDiffSubbundleFrames`,
  `TauCeti.quaternionicUnitaryLieAlgebra`, `complete_of_proper`, `TauCeti.riemannianVolumeForm`,
  `TauCeti.alternatingFormInner`, `TauCeti.SmoothForm.hodgeStar`, `TauCeti.mextDerivₗ`,
  `TauCeti.SmoothForm.funSMulₗ`, `TauCeti.SmoothForm.ofFunction`).
- Policy: no pull-request number, process wording, `lemma`, `set_option`, gap, hidden comment or
  machine path in the README, the Lean file or the addition. The pull request changes only the
  package folder.

## Not verifiable

- That `Suggested.lean` elaborates: I ran no Lean; I read the elaborated signatures of
  the eight declarations.
- That the Leibniz rule and the naturality of `mextDerivₗ` under `mpullback` are available at the
  pin on models with corners, which a proof of `gibbonsHawking_isClosed_iff` at boundary points
  would use. The statement is a pointwise identity and I see no reason for it to fail there.
- Hei12, HSVZ22, Hum26, Car11, NY03 and KR24 were not reopened in this round; both passes of the
  first round read their locators and the passages are unchanged.
- HKLR87, Sal82, Bes87, Nak99 and AH88: cited by locator only, not read.
- `|Rm| = O(r⁻³)` for Taub–NUT (§4.1) and the last Check of §4.9: standard, not recomputed.

## Questions for the author

- The docstring does not state the metric half of Gibbons–Hawking because `V g + V⁻¹θ²` is a
  construction. Could it be stated with the metric as a hypothesis (a Riemannian structure on the
  total space with `⟨u, v⟩ = V⟨dπ u, dπ v⟩ + V⁻¹θ(u)θ(v)` and three orthogonal structures whose
  Kähler forms are the `ω_a`), concluding `IsHyperkahler` exactly when `dθ = ∗dV`? It would then
  follow from headlines 1 and 3 and the pointwise bullet of §3.1, so it may add nothing; I did not
  try to elaborate it.

## Source issues

- **Error** in SZ24 at Definition 6.12(2), printed page 38: the source says the involution of an I*_k end covers the standard involution of the plane and the rotation by π of the circle factor; it should be the reflection of the circle with the connection form negated, as in CVZ24 §2.1; affects nothing.
- **Error** in SZ24 at Remark 3.10, printed page 12: the source says the monodromy of a conjugate pair lies in purely imaginary translations times SL(2, ℝ); it should allow any complex translation, whose real part is the affine holonomy's translation (flat cylinder); affects nothing.
- **Error** in KS15 at the paragraph after (2.42): the source says the circle action is non-trivial for 0 < t < 2π/m and has period 2π/m; it should be effective period π/m, since at t = π/m the transformation is minus a framed one; affects nothing.

Source independence: 25 passages compared with 6 sources (SZ24, CVZ24, CC21, Hit92, KS15, Fre99), none shared beyond formulas, standard names and hypothesis lists that can be written one way; largest share SZ24, 31 of 155 citations by key; contents compared with SZ24 (its sections 1–7: introduction, preliminaries, regular region, two singularity sections, classification, questions): independent, Layers 0, 3, 5 and 4 draw on its §2.4, §3.1.1, §3.2 and §6.4, out of its order and with other sources between them.

Research link: Layer 4 is the vocabulary of the classification of gravitational instantons (Sun–Zhang 2024, Theorem 1.2) and of the Torelli theorems of Chen–Viaclovsky–Zhang 2024; Layer 7 that of Kottke–Rochon's L²-cohomology and Kottke–Singer 2015; Layer 6 that of Humbert 2026. Rests on the README's Downstream consumers and on SZ24, CVZ24, KS15 as read.

## For the human reviewers

- Five sources (HKLR87, Sal82, Bes87, Nak99, AH88) are cited by locator only and were not read; each stands beside an open source (README References, "The five works marked uncertified").
- HSVZ22, NY03, KR24 and KS15 are cited by arXiv version only (README References); whether to add their journal data is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b497874e5543c3316c9c90275069ea373b39bffe", "job": "RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
