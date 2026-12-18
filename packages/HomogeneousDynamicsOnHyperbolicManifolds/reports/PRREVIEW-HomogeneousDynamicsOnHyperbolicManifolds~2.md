# Review of HomogeneousDynamicsOnHyperbolicManifolds (pull request #7159 at 905443c)
**Verdict:** needs changes

**Summary.** Changes are needed. All four findings of the previous review are repaired. Two new P2 findings remain, both in Layer 7: the `n = 3` clause of §7.3 claims equidistribution of the pushed unit normal bundle of a closed geodesic uniformly over all closed geodesics, which fails for geodesics that spend most of their length in a cusp; and the route of the Connection Lemma in §7.2 gives the limit of the unfolded sum as `1` where the section's own formula gives `vol(Γ\G)⁻¹`. There are three small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — In §7.3, the `n = 3` statement is false as written: the pushed unit normal bundle of a closed geodesic does not equidistribute at a rate uniform over all closed geodesics of a cusped manifold, even for test functions supported low.

An implementer is asked to prove a uniform bound that does not hold, and §7.5 rests on this clause. §7.3 (lines 951–954) says that `N¹(γ)` pushed by the frame flow "equidistributes in `F(M)` at an exponential rate, uniformly over `γ` provided the test functions are supported below height `q t`". No inequality is written, and the only restriction is on the test functions.

Counterexample. Let `M = Γ\ℍ³` have a cusp, `p ∈ Γ` parabolic fixing `∞` and `g ∈ Γ` not fixing `∞`. For large `k`, `γ_k`, the closed geodesic of `p^k g`, has length `2 log k + O(1)`, and its axis rises to height `log k − O(1)` above the height-`0` horosphere, so the part of `γ_k` below height `H` has length `O(H + 1)`. A frame at height `h` pushed for time `t` stays above height `h − t`. Fix `t` and a `C¹` function `f ≥ 0` supported below height `1`, with `∫ f dμ_Γ = m > 0`. The normalized average of `f` over `N¹(γ_k)` pushed for time `t` is at most `sup f · O((t + 1)/log k)`, which tends to `0` as `k → ∞`, while the claimed limit is `m`. So no bound `C e^{−δt} ‖f‖_{C¹}` holds uniformly in `γ`.

Kahn–Wright's Theorem 3.2, which this clause is said to feed, restricts the heights of the feet on `γ₀, γ₁` to at most `qR⁻`, not the test functions; §7.5 states it that way. Repair: state the `n = 3` clause as an inequality for a weighted piece of the normal bundle, for example: for a `C¹` density `ψ` on `N¹(γ)` supported over points of `γ` of height at most `q t`, and bounded `C¹` `f` on `F(M)`, `|∫ ψ(ν) f(ν a_t) dν − ∫ψ · ∫ f dμ_Γ| ≤ C e^{−q t} ‖ψ‖_{C¹} ‖f‖_{C¹}`, with `C` depending only on `M`. This is the form the route (thickening with bumps below the injectivity radius `c_Γ e^{−ht}`, then the cusped form of §6.2) gives, and the form §7.5 uses.

## R02 (P2) — In §7.2, the route of the Connection Lemma says the unfolded sum "tends to `1`"; by the formula of the same section it tends to `vol(Γ\G)⁻¹`.

The sentence (lines 938–940) reads: the `γ`-terms of §7.1 each contribute "at most `K(ε) e^{−L}` …, while the sum tends to `1`". The bumps have `∫ f dm_G = 1`, so by §7.1 the sum of the `γ`-terms is `vol(Γ\G) ⟨π_Γ(a_t) f_{F₁}, f_{F₂}⟩`, and the displayed asymptotic of §7.2 (line 931) gives the limit `vol(Γ\G)⁻¹`; for a closed surface that is `1/(2π|χ(S)|)`, not `1`. The Connection Lemma itself is unaffected: the number of nonzero terms is at least `e^{L}/(K(ε) vol(Γ\G))`. Repair: replace "tends to `1`" by "tends to `vol(Γ\G)⁻¹`".

## C01 — The module docstring of `Suggested.lean` neither states nor names the equidistribution headlines.

The Summary's mixing bullet lists the equidistribution of expanding horospheres and of large spheres as headline results, and the description adds totally geodesic orbits; §6.3 has their effective forms. `Suggested.lean` states none of them, and the docstring's list "Headline theorems not statable at the pins" (lines 14–25) names only the matrix-coefficient decay and the Layer 7 counts. A reader cannot tell whether these were left out because they cannot be stated. They need Haar measure on `N⁺` and on `K` as subgroups of `lorentzGroup n` (an explicit parametrization `u⁺(v)` with its membership proof, or the topological-group and compactness instances), which the file does not have. Repair: add a bullet saying so, or state the sphere case.

## C02 — ProbabilisticAndMetricNumberTheory §4.9b is cited for the covolume `π/3`, which it does not state.

The Check of §1.5 (lines 286–287) says FuchsianOrbifolds §2.1 "and ProbabilisticAndMetricNumberTheory §4.9b give covolume `π/3`", and the supplier contracts (line 1142) say "§4.9b: `SL(2, ℤ)` has covolume `π/3`". On main, §4.9b proves that the modular group is a lattice (`modularQuotient_existsUnique_invariant`, by the finite Haar mass of a Siegel set); the value `π/3` appears only in FuchsianOrbifolds §2.1. Repair: cite §4.9b for "is a lattice" and FuchsianOrbifolds §2.1 for the value.

## C03 — §§7.3–7.4 cite two theorems of the Ehrenpreis paper in forms that differ from the printed ones without saying so.

§7.3 gives Theorem 11.1 with the error `C e^{−qt/5}(1 + a⁻¹) ‖f‖_{C¹}`; the paper prints `C₂ e^{−qt/5}(1/a + ‖f‖_{C¹})`. §7.4 gives Theorems 3.2 and 11.3 with `|χ(S)|`; the paper prints `χ(S)`. The README's forms are the right ones (the first follows from the printed inequality applied to `f/‖f‖_{C¹}`; the second makes the count positive), but a reader comparing with the source finds a mismatch. Repair: one clause in each place, for example "in the homogeneous form obtained by applying it to `f/‖f‖_{C¹}`" and "with `|χ(S)|` for the paper's `χ(S)`".

## Verified sound

Previous findings at this head:
- R01 of the previous review (§2.6, `SO₀(k, 1)` not symmetric): repaired. §2.6 now takes "`H = H_k = SO₀(k, 1) × SO(n − k)` … the identity component of the stabilizer of the totally geodesic `ℍᵏ`", proves the wavefront analogue for it, and adds the `PSL(2, ℤ[i])` negative control.
- R02 (missing headlines): repaired. `frameFlow_mixing_allOrders`, `horosphericalFlow_uniquelyErgodic`, `exists_pos_mul_integral_sq_sub_average_le` and the `n = 2, 3` branch of `card_dist_le_sub_ballVolume_isBigO` are stated; the docstring names the Layer 7 counts. The equidistribution headlines remain unnamed (C01).
- R03 (§4.5 scaling): repaired. "pullback along the projection `p : Γ'\G → Γ\G` embeds `L²₀(Γ\G)` isometrically … (`p_*μ_{Γ'}` is a `G`-invariant probability on `Γ\G`, hence `μ_Γ`)".
- R04 (§3.3 supplier parameters): repaired. The real-`λ` bound cites `norm_jacobiFunction_le` (`α ≥ β ≥ −1/2`, which holds at `(n/2 − 1, −1/2)`); the asymptotics are used only at `Im λ = −σ₀ < 0`; monotonicity and the bound on `Ξ` come from the supplier's §§3.1–3.2.
- C01 (nonexistent roadmaps): repaired; the text says "outside this roadmap". C02 (§7.5): repaired, "they omit the proof of the second part". C03 (§2.7 Check): the Check is gone. N01 (import): repaired by local copies, each identical to the supplier's definition (compared by checksum). N02: repaired, the README names every declaration. N03: repaired.
- The previous question on §7.3, `n = 3`, is now R01.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.3, `n = 3` (uniform over `γ`) | `γ_k` = axis of `p^k g`, `t` fixed, `f` below height 1 | length `2 log k + O(1)`; below height `1 + t`: `O(t + 1)`; average `≤ sup f·O(t/log k) → 0` vs `∫f = m > 0` | false | R01 |
| 7.3, `n = 2` (Theorem 11.1) | scaling `f ↦ f/‖f‖` | source `C(1/a + ‖f‖)` at norm 1 gives `C(1 + 1/a)`; rescale: `C(1 + 1/a)‖f‖` | true | C03 |
| 7.2 normalisation | `∫ f dm_G = 1` | `∫ f_F dμ_Γ = vol⁻¹`; `vol·⟨π f₁, f₂⟩ → vol·vol⁻² = vol⁻¹`; README route says `1` | misstated | R02 |
| 7.1 unfolding | Kahn–Markovic §4.4 | `a(F₁,F₂) = Σ_γ a_γ(F₁,F₂)` (KM2012 line 2184); Lemma 4.4: `Λ(F(M))⁻¹(1 + O(e^{−qr/2}))` | true | none |
| 7.4 constant | `a = b = h = δ²` | `δ⁶ cosh L/(4π²|χ|) = δ⁶e^L/(8π²|χ|)(1 + e^{−2L})`; source prints `χ(S)` | true | C03 |
| 7.5 (Kahn–Wright 3.2) | source lines 662–698 | `e^{2t}dt`; `(1−η)|N_{−η}| ≤ 32π² n(A) vol ≤ (1+η)|N_η|`; heights of feet `≤ qR⁻`; `32π² = 4·8π²` | true | none |
| 7.6 (ii) | `n = 3`, `T = 2R` | `e^{2(2R−2h)}·e^{2h} = e^{4R−2h}` (KW2021 line 660); general: `e^{(n−1)(T−2h)} e^{(n−1)h}` | true | none |
| 7.7 | fraction at height `h` | `e^{4R−2h}/(e^{4R}/R) = R e^{−2h}`; `h = 2 log T/(n−1)` gives `C T e^{−(n−1)h} = C/T` | true | none |
| 1.1 | Killing form; `diag(−1,−1,1)` | `(n+1−2) tr = (n−1) tr`; preserves `[·,·]`, `det = 1`, sends `x₀ ↦ −x₀` | true | none |
| 1.2 signs | `ad X₁` on `X_j ∓ Y_{1j}` | `[X₁,X_j] = Y_{1j}`, `[X₁,Y_{1j}] = X_j`; eigenvalue `∓1`; `(X_j − Y_{1j})(e₀ − e₁) = 0` | true | none |
| 1.4 Check | `diag(e^{t/2}, e^{−t/2})`, `z ↦ z + s` | conjugate `z ↦ z + e^t s`; fixed point `∞` is the forward endpoint, matching `N⁻` fixing `e₀ + e₁` | true | none |
| 2.1 / `frameFlow_mixing` | `n = 1`; constant `1` | `SO₀(1,1) ≅ ℝ`, quotient a circle rotation; `⟨π(a_t)1,1⟩ = 1` | true with `n ≥ 2`, `L²₀` | none |
| `frameFlow_mixing_allOrders` | `k = 0` | filter is `⊤`; `μ(g_t⁻¹A) = μ(A)` for all `t` by invariance | true | none |
| 2.5 route | ball of radius `e^t` | `a_t u⁺(v) a_{−t} = u⁺(e^{−t}v)`, so `x B_{e^t} = (x a_{−t}) B_1 a_t` | true | none |
| 2.6 (`H_k`) | `n = 3`, `k = 1, 2`; `n = 2`, `k = 1` | `H₁ = AM`, `H₂ = SO₀(2,1)`; `𝔤 = 𝔥 + 𝔤₀ + 𝔤₁` since `Y = (Y + σY) − σY`; `Ad(c_{−t})` scales eigenvalue `λ` by `e^{−tλ}` | true | none |
| 2.6 Check (side of `V`) | `n = 2`, rotation by `ε` | `sinh d = sinh s · sin ε → ∞` | true | none |
| 2.7 / `card_dist_le_div_ballVolume_tendsto` | `n = 2`, `PSL(2,ℤ)` | `ω₁ = 2π`; `2π(cosh R − 1)/(π/3) = 6(cosh R − 1) ~ 3e^R` | true | none |
| 3.1–3.2 | `λ = iσ`; `c = ρ²` | `ρ² − σ² ≥ c ⟺ σ ≤ σ₀`; `c = ρ²` gives `ℝ_{≥0}`; `iρ` excluded when `c > 0` | true | none |
| 3.3 | `n = 3`; `b̃ = (1, b)` | `[a_t o, b̃] = cosh t − sinh t cos θ = e^{−t} + 2 sinh t sin²(θ/2)`; `t/sinh t ≤ 2(1+t)e^{−t} ⟺ (1+t)e^{−2t} ≤ 1` | true | none |
| 3.4 | `g = 1` | `Ξ(1) = 1`: Cauchy–Schwarz | true | none |
| 4.2 | closed connected `M` | RiemannianGeometry R5c: `∫(f − a)² ≤ λ₁⁻¹∫|∇f|²` on `C^∞` | supported | none |
| 4.3 (i), `hardy_cusp` | `u = e^{ρr}w`; `ρ = 0` | `∫u'²e^{−2ρr} = ∫w'² + ρ²∫w² + ρ[w²]₀^∞`; `ρ = 0`: `0 ≤ ∫u'²` | true | none |
| 4.3 (iii) | Cauchy–Schwarz on `[1,R]` | `|u(R) − u(1)|² ≤ (e^{2ρR}/2ρ)∫|u'|²e^{−2ρr}`, so `|u(R)|²e^{−2ρR} ≤ 2|u(1)|²e^{−2ρR} + ρ⁻¹∫` | true | none |
| 4.4 / `exists_pos_mul_integral_sq_sub_average_le` | incomplete metric; empty `M`; non-orientable | `HyperbolicMetric.complete` is a field; empty: vacuous; double cover `λ₁(M̃) ≤ λ₁(M)` | true | none |
| 4.5 | index `d`; `λ ≥ 21/100` | `p_*μ_{Γ'} = μ_Γ`, `‖f∘p‖ = ‖f‖`; `√(1/4 − 21/100) = 1/5` | true | none |
| 5.1 | `n = 2, 3` | `Σ(1+|ℓ|)(1+ℓ²)^{−4} < ∞`; `Σ(2ℓ+1)(1+ℓ)²(1+ℓ(ℓ+1))^{−4} ~ Σℓ^{−5}` | true | none |
| 5.4 | `n = 2`, `ℓ = 1` | `Γ(3/2−σ)Γ(1/2+σ)/(Γ(3/2+σ)Γ(1/2−σ)) = (1/2−σ)/(1/2+σ)` | true | none |
| 6.1 | `L²₀` of `π_Γ` | §5.7 with gap `ρ² − σ₀²` from §4.5 | true | none |
| 6.2 / `exponential_mixing_holder` | balance `ε^θ` vs `e^{−a|t|}ε^{−8}` | `ε = e^{−a|t|/(8+θ)}`: both `e^{−aθ|t|/(8+θ)}`; `w a_t w⁻¹ = a_{−t}` | true | none |
| 6.3 | cocompact `Γ` | `ht = 0`, factor `e^{k·ht}` is `1` | consistent with §1.5 | none |
| 6.4 / `card_dist_le_sub_ballVolume_isBigO` | `PSL(2,ℤ)`; compact branch | `e^{(1−δ)R} = e^{2R/3} ⟺ δ = 1/3`; compact `closure D ∩ ℍⁿ` forces cocompact and finite measure | true | none |
| `horosphericalFlow_uniquelyErgodic` | `PSL(2,ℤ)` | closed horocycles give other invariant measures; excluded by `CompactSpace` | true | none |
| `boost`, `boost_add` | `t = 0`; determinant | `cosh² − sinh² = 1`; `[o, a_t o] = cosh t`, `arcosh cosh t = |t|` | true | none |

Downstream use: exponential mixing of the frame flow (6.2; Kahn–Markovic Theorem 4.2; consumed by the open SurfaceSubgroupsOfHyperbolicThreeManifolds), 6 clauses: lattice `Γ < G_n`, `n = 2, 3` → `IsLattice`, §1.5; invariant probability → ProbabilisticAndMetricNumberTheory §4.9a `lattice_invariant_probability_unique`; frame flow → §1.3, `frameFlow`; Hölder norm → Conventions, `relDist`; spectral gap → §4.5 (§§4.2, 4.4, BallQuotientsAndComplexHyperbolicLattices §6.3); decay → §5.7 (NoncompactQuantumSymmetry M2.TypeIDisintegration, M2.DerivedDI, M4). In Lean: `exponential_mixing_holder`, elaborates.

Downstream use: Kahn–Wright count of connections (7.5), 6 clauses: `M = Γ\ℍ³` complete of finite volume → §1.5, GeometricTopology §7.1; closed geodesics → §1.5; `I(γ₀, γ₁)` with measure and metric → §7.5; heights of the feet → §4.4; `N_{±η}` → §7.5; equidistribution input → §7.3 `n = 3`, whose statement lacks the height restriction on `γ` (R01). Not in Lean; named in the docstring.

Downstream use: Eskin–McMullen counting (2.7; used by the open GeometricallyFiniteKleinianGroups §11.1), 5 clauses: lattice → fundamental domain of finite `hyperbolicMeasure`; `d` → `hyperbolicDist`; `vol(B_R)` → `ballVolume`; `vol(Γ\ℍⁿ)` → `hyperbolicMeasure n D`; count of elements → `Set.ncard`. In Lean: `card_dist_le_div_ballVolume_tendsto`, elaborates.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 2.7 | SpecialFunctionsRankOneSymmetricSpaces §§2.1–2.2 | yes | yes | definitions identical to the local copies |
| 1.1 | RealSemisimpleLieGroups §0.4 | yes | yes | matrix realizations |
| 1.1, 2.1 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | `howe_moore`: connected, finite centre, simple `LeftInvariantDerivation` |
| 1.3 | RiemannianGeometry R4 (R4.7) | yes | yes | hyperboloid model |
| 1.3, 1.5 | GeometricTopology §7.1 | yes | yes | volume by fundamental domains |
| 1.4, 5.1, 5.7 | NoncompactQuantumSymmetry Layer 3 | yes | yes | `M0.RealLorentzExport` |
| 1.4 | KleinianGroups §§0.1, 0.2, 1.3 | yes | yes | |
| 1.4, 1.5, 4.4 | FuchsianOrbifolds §§2.1, 3.3, 4.1 | yes | yes | `π/3` in §2.1 |
| 1.5, 1.6 | ProbabilisticAndMetricNumberTheory §4.9a | yes | yes | `lattice_invariant_probability_unique` |
| 1.5 Check | ProbabilisticAndMetricNumberTheory §4.9b | yes | no | lattice only, no `π/3` (C02) |
| 1.5, 4.4 | GeometricTopology §7.3 | yes | yes | Margulis lemma for `ℍⁿ`; cusps `F × [0,∞)`, tori when orientable |
| 1.5 | BallQuotientsAndComplexHyperbolicLattices §6.2 | yes | yes | finite generation |
| 2.1, 2.2 | ClassicalErgodicTheory §§1.2–1.3 | yes | yes | configuration filter, factor inheritance, `MixingVAdd` |
| 2.2 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes | `ratner_measure_classification` (4.2.5) |
| 2.5 | ClassicalErgodicTheory §5.1 | yes | for maps | adapted to `ℝ^{n−1}`, as the text says |
| 3.1 | SpecialFunctionsRankOneSymmetricSpaces §§2.5, 3.2–3.4 | yes | yes | |
| 3.1 | SpecialFunctionsGroupModels §§5.1–5.3 | yes | yes | |
| 3.2 | SpecialFunctionsRankOneSymmetricSpaces §2.3 | yes | yes | |
| 3.3 | SpecialFunctionsRankOneSymmetricSpaces §§0.3–0.4 | yes | yes | `norm_jacobiFunction_le` at `α ≥ β ≥ −1/2`; asymptotics at `Im λ < 0` |
| 3.3 | SpecialFunctionsRankOneSymmetricSpaces §§3.1–3.3 | yes | yes | integrand `[x, b̃]^{−(iλ+ρ)}`; `μ = ±λ` |
| 3.4 | SpecialFunctionsRankOneSymmetricSpaces §4.1 | yes | yes | `sphericalTransform_plancherel` |
| 4.2, 4.3, 4.4 | RiemannianGeometry R5c | yes | yes | Poincaré–Wirtinger on closed connected `M` |
| 4.4 | PDE §1.6 | yes | yes | trace, Rellich |
| 4.4 Check | MaassForms `levelOne_eigenvalue_ge` | yes | yes | |
| 4.5 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | torsion-free in characteristic 0 |
| 4.5 Check | CongruenceSpectralGap §5.3 | yes | yes | `congruence_eigenvalue_bound` |
| 5.3, 5.4 | SpecialFunctionsRankOneSymmetricSpaces §3.4 | yes | yes | |
| 5.3, 5.5, 5.6 | NoncompactQuantumSymmetry Layer 7 | yes | yes | `M4.SL2R`, `M4.Lorentz`, `M4.Endpoints` |
| 5.4 | RiemannianGeometry Layer 8; SpecialFunctionsGamma | yes | yes | spherical harmonics; Gautschi (§7.2) |
| 5.7 | NoncompactQuantumSymmetry Layers 3, 5 | yes | yes | `M2.TypeIDisintegration`, `M2.DerivedDI` |

- Source locators checked against the text this round: 12 (Kahn–Markovic 2012 §4.4, Theorem 4.2 and its Remark, Lemma 4.4; Kahn–Markovic 2015 Lemma 3.1, Theorems 3.2, 11.1, 11.2, 11.3; Kahn–Wright 2021 (3.1.1), Lemma 3.1 with its proof, Theorem 3.2 and the sentence after it).
- Library declarations opened at the pin: Tau Ceti `TauCeti.HyperbolicMetric` (field `complete`), `HyperbolicMetric.HasFiniteVolume`, `IsFiniteVolumeHyperbolic` (Geometry/Manifold/Riemannian/Hyperbolic.lean and Hyperbolic/FiniteVolume.lean).
- Cross-roadmap citations resolved on main: 30 rows above; the two consumers' citations of this roadmap (the open SurfaceSubgroupsOfHyperbolicThreeManifolds and GeometricallyFiniteKleinianGroups) read.
- Dependency check: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`; no upward or cyclic line. No change outside the folder.
- Automatic checks: all passed at this head.
- Elaboration: `Suggested.lean` elaborates at the pins with 9 `sorry` warnings and nothing else. One-tactic probes on a copy of the file (`simp`, `rfl` on `boost_add`; `positivity` on `hardy_cusp`) fail. `#check @…` of the spectral-gap, unique-ergodicity and all-orders statements matches the README; every theorem carries its hypotheses in its own signature.
- Padding: none found.

Overlap check: read SurfaceSubgroupsOfHyperbolicThreeManifolds, GeometricallyFiniteKleinianGroups, GeometricConvergenceOfHyperbolicManifolds (open) and SpecialFunctionsRankOneSymmetricSpaces, BallQuotientsAndComplexHyperbolicLattices, SpecialFunctionsGroupModels (main). Shared objects and owners: exponential mixing and the counts of Layer 7 → this roadmap (SurfaceSubgroupsOfHyperbolicThreeManifolds lists them as not owned and consumes §§6.2, 7.1–7.7); Patterson–Sullivan theory → GeometricallyFiniteKleinianGroups Layer 11 (excluded here; it consumes §2.7); `ℍⁿ`, `SO₀(n,1)`, spherical functions → SpecialFunctionsRankOneSymmetricSpaces (cited); Selberg's lemma → BallQuotientsAndComplexHyperbolicLattices §6.3 (cited); Gel'fand pairs → SpecialFunctionsGroupModels (cited).

Source independence: 16 passages compared with 3 sources (Kahn–Markovic 2012 and 2015, Kahn–Wright 2021), none shared beyond definitions the mathematics forces (connection, `I(α)`, `Conn_{A,B}`); largest share Kahn–Wright 2021, 7 of about 20 theorem-level locators; contents compared with its table of contents: independent (only its §3 is used, inside Layer 7).

Research link: Layers 6 and 7 are the exponential-mixing and counting inputs of Kahn–Markovic's surface subgroup theorem (2012, Theorem 4.2, Lemma 4.4), of their proof of the Ehrenpreis conjecture (2015, Theorem 3.2, Appendix 2) and of Kahn–Wright's cusped theorem (2021, Lemma 3.1, Theorem 3.2); this rests on the sources read.

Scope: mainstream mathematics — the headline targets are stated in Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), Kahn–Wright, Duke Math. J. 170 (2021), and Eskin–McMullen, Duke Math. J. 71 (1993); venues as verified in the previous round on the journal pages and arXiv journal references. The cited works' authors do not include the pull request's author.

## Not verifiable

- Eskin–McMullen 1993 (Theorems 1.2, 1.4, 3.1, Proposition 1.3; §§2.6–2.7): no legal copy was found in the previous round; outside this round's sample.
- Kahn–Wright, *Counting connections in a locally symmetric space*, Theorem 3.11 (§7.5): the sources service found no legal source. The statement was checked against its quotation as Theorem 3.2 of the Duke paper.
- Moore 1987, Mozes 1992, Margulis 2004, Lax–Phillips 1982, Einsiedler–Ward 2011: recorded as uncertified; cited by name only in the sampled sections.

## Source issues

- **Misprint** in KM2015 at Theorem 3.2 (arXiv v4, p. 16) and Theorem 11.3 (p. 76): the source says the count is `δ⁶e^L/(8π²χ(S))`, which is negative since `χ(S) < 0`; it should be `δ⁶e^L/(8π²|χ(S)|)`; affects nothing.
- **Error** in KM2015 at Theorem 11.1 (arXiv v4, p. 72): the source says the error is `C₂e^{−qt/5}(1/a + ‖f‖_{C¹})`, which is not homogeneous in `f` and by scaling would give a bound with no `1/a` term; it should be `C₂e^{−qt/5}(1 + 1/a)‖f‖_{C¹}`; affects a stated result.
- **Error** in KW2021 at §3.2, before Theorem 3.2 (arXiv v2, pp. 17–18): the source says the Lebesgue measure on the first three coordinates of `I(γ₀, γ₁)` is normalised to total mass 1; it should be the unnormalised arc length and angle, since only then does the count scale with `ℓ(γ₀)ℓ(γ₁)` as `32π²` requires; affects a stated result.

## For the human reviewers

- none
