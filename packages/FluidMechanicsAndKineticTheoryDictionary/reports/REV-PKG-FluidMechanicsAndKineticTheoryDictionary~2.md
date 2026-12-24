<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44264#issuecomment-8014295559 -->
Review (claude) of 89744e7

Verdict: accepted

**Source independence:** 18 passages compared with 12 sources, none shared beyond formulas and standard names (the longest run is five words, "radial solutions with disjoint supports", EFRS25 line 153); largest share GS24, 15 of 99 source citations in the layers; contents compared with GS24 (Sections 1–4 and two appendices, on the proof of one theorem): independent.

**Research link:** the sections are the definitions in which GS24 (Invent. Math. 2024), MZ24 (Ann. of Math. 2024), CR26, LLZ26 and ISV26 (Invent. Math. 2026), BGSS23 (Ann. of Math. 2023), Guillen–Silvestre (Acta Math. 2025) and the other cited papers state their main theorems; README "Downstream consumers" and the texts read.

**Scope:** mainstream mathematics — headline facts stand in LLZ26 (Invent. Math. 245, 2026), GS24 (Invent. Math. 237, 2024), Guillen–Silvestre (Acta Math. 234, 2025), and ISV26 (Invent. Math. 243, 2026) with Villani's arXiv notes; venues from the DOIs of the manifest and the filed text; arXiv texts read, publisher pages not opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. Both findings of the first round are repaired, and the repaired passages survive a fresh adversarial pass: the planar form of the MHD equations is now an implication with its exact converse, and the decomposition of a continuous locally radial field is by the sets where the pieces do not vanish. `Suggested.lean` elaborates with `sorry` as its only warning, no sorried theorem closes under a one-tactic probe, all fifteen sampled targets hold at their locators, and the filed text is carried without departure. There are two small corrections and two format notes, none blocking.

## C01 — Eight `*Needs:*` lines name the three added supplier sections by layer and title; at the port they should take the ids

The `*Needs:*` lines of §§1.7, 6.1 (twice), 6.2, 6.5, 6.6, 6.7 and 6.8 read "IncompressibleFluids Layer 4 (its section on Reynolds numbers)", "HardSphereDynamicsAndKineticLimits Layer 9 (its section on Maxwellians of every mass)" and "HardSphereDynamicsAndKineticLimits Layer 10 (its section on collision increments and the collision measure)", while the layer Dependencies, the scope section and the supplier contracts cite `IncompressibleFluids §4.5` and `HardSphereDynamicsAndKineticLimits §§9.7 and 10.6`. A scheduler that reads the `*Needs:*` line alone puts §1.7 behind all of Layer 4 (Leray's existence theorem included) when it needs one definition.

This is the first round's C01, which the repair applied differently, with a reason I accept: the suppliers on main do not have the three units until the port applies them, so an id on those lines does not resolve today. The titles on the lines are those of the three units of the package. Once the units are in the suppliers, replace the three phrases by `IncompressibleFluids §4.5`, `HardSphereDynamicsAndKineticLimits §9.7` and `HardSphereDynamicsAndKineticLimits §10.6`.

## C02 — §6.2 gives ISV26 Theorem 1.1 as the source of its class of classical solutions, and that theorem does not describe one

§6.2 (line 1211) defines a classical solution as a nonnegative f, `C¹` in t, smooth and rapidly decaying in v, "(ISV26 Theorem 1.1, p. 3)". The theorem at that locator (ISV26 line 118) speaks only of "a solution f to (1.1)"; the phrase "global classical solution" is in ISV26 Theorem 1.6 (ISV26 line 286), with no regularity class spelled out there either. A reader who opens the locator to find the class does not find it. The definition is sound as the roadmap's own choice; say so ("a classical solution, in this roadmap, is …; ISV26 Theorems 1.1 and 1.6 are stated for such solutions"), or move the locator to Theorem 1.6.

## N01 — The translation `a₃` is defined inside Theorem 1.1 of GS24, not after it

§1.7 (line 320) cites "the definition of `a(t)` after Theorem 1.1, p. 3". The formula `a₃(t) = ∫₀^t V` is the last sentence of the statement of Theorem 1.1 (GS24 lines 123–127). "GS24 Theorem 1.1, p. 3" is the locator.

## N02 — Two Check values are off in their last digit

§6.1, third Check (line 1190): "both integrals are ≈ 1.837435". A midpoint rule on 300 × 600 and 600 × 1200 points gives 1.8374397 and 1.8374326 for the σ-integral and 1.8374386 and 1.8374325 for the ω-integral, so the common value is 1.83743 (Richardson: 1.837430). §1.7, first Check (line 330): `½(1 − γ_E + log 2) = 0.55796576`, which rounds to 0.5579658, not 0.5579657. Quote 1.83743 and 0.557966.

## The first round's remarks, one by one

- **F01 (P2), the planar MHD form called equivalent to the system: repaired.** §2.2 now reads "for `C³` stream and flux functions the equations imply … after adding to φ a function of t alone … Conversely, a `C³` solution `(ψ, φ)` of the planar form comes from a solution `(u, B, p)` exactly when the field `G = ∂_tu + (u·∇)u − (B·∇)B`, whose curl vanishes by the second equation, is a gradient at each time", with the period condition on the strip and a new Check carrying the two instances of the finding. Recomputed below.
- **F02 (P2), disjoint supports in §2.4: repaired.** Both facts now speak of fields "whose sets `{w_k ≠ 0}` are pairwise disjoint", the second names `w_k = v 1_{U_k}` and says "Their supports need not be disjoint (the third Check)"; the third Check is the tangent discs. The repair also normalises the pressures so that their sum is locally finite; checked below.
- **C01, layer citations on eight `*Needs:*` lines: applied differently**, the parenthesis now a title and no longer a remark; carried as C01 above for the port.
- **C02, the carrier of the stationary Batchelor law: applied.** §3.6: "a probability measure μ on the mean-zero real distributions on 𝕋, with the σ-algebra generated by the Fourier coefficients, on which every `Π_{≤N}` is defined"; the first two Checks speak of random distributions.
- **C03, the kernel in §1.4: applied.** "`(4π)⁻¹ ω(y) × (x − y)/|x − y|³`, `ω(y) = ω_θ e_θ(y)`".
- **N01, the supplier's word for the strip: applied** at first use in §2.1 and in the supplier contract. **N02, two locators: applied** (MZ24 (1.2)–(1.6) on p. 2; GS24 (2.6) for the curl–curl equation).
- **The two questions on §3.4: answered.** `TauCeti.exists_squareChartPartition` is cited; I opened it at the pin (below).

The repaired patterns elsewhere: I read every "equivalent", "if and only if" and "exactly when" of the README (fifteen places) for a lost converse, and every statement about supports; none fails. The stream-function form of §2.1 has the hypotheses that exclude the strip instance (a single-valued ψ, bounded u), and its strip identity is rederived in the table.

## Adversarial table

Rows for the passages the repair changed, the seven sections the first round's table did not cover (§§1.1, 1.2, 1.3, 1.5, 3.4, 6.2, 6.7), the sampled targets, the four headline facts and the three added units. For the rest I rely on the first round's rows, all of which carry computed values; I recomputed those marked "again".

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2 system ⇒ planar form | general `C³` ψ, φ | `u₁B₂ − u₂B₁ = ψ_xφ_y − ψ_yφ_x = {ψ, φ}`, `B = curl(φ e_z)`, so the induction law is `curl((∂_tφ − {ψ, φ}) e_z) = 0`, a function of t on a connected domain; `u·∇ω = −{ψ, ω}`, `B·∇J = {J, φ}` | true; "connected" is needed and is there | none |
| §2.2 converse | `ψ = t y`, `φ = 0` on `(ℝ/2πℤ) × ℝ` and on ℝ²; `ψ = c(t) log r` on the annulus | planar form `0 = 0`; `G = (1, 0)`, `∮G₁ dx = 2π`; on ℝ² `p = −x`; `u = c(y, −x)/r² = −c∇θ`, `(u·∇)u = ∇(|u|²/2)` since `ω = 0`, circulation of G `−2πc′(t)`; `∂_y∮G₁ dx = ∮∂_xG₂ dx = 0` | condition exact in both directions; "one, equivalently every, circle" true | none |
| §2.2 fourth Check | general φ; Kelvin–Stuart | `(B·∇)B = ∇(|B|²/2) − B × (J e_z)`, `B × e_z = (−φ_x, −φ_y)`, so `(B·∇)B = ∇(|B|²/2) + J∇φ = ∇(|B|²/2 + G(φ))` when `J = g(φ)` | true on every planar domain | none |
| §2.1 strip identity (again) | general ψ | `Δψ ψ_x = ∂_x(ψ_x²/2 − ψ_y²/2) + ∂_y(ψ_xψ_y)`, `u₁u₂ = −ψ_xψ_y`, so `(y₂ − y₁)P = ∮u₁u₂(y₁) − ∮u₁u₂(y₂)` | true | none |
| §2.4 first fact | tangent discs; nested annuli about 0; a piece nonzero at 0 | `v ⊗ v = Σ w_k ⊗ w_k` pointwise; `∇P_k = a_k²(x − c_k) = 0` a.e. where `w_k = 0`, so `P_k` is constant on any disc about 0 where `w_k` vanishes (both cases `c_k` in or out of the disc); only finitely many `w_k` are nonzero on a ball, the others have `P_k = 0` there | true; for a piece nonzero near 0 the rule fixes nothing, harmlessly | none |
| §2.4 second fact | circle `S_r` about `c_k` with `a_k(r) ≠ 0` meeting `U_k` | a point y of `S_r ∩ ∂U_k` lies in no `U_j`, so `v(y) = 0`, against the limit `a_k(r)(y − c_k)^⊥ ≠ 0`; hence `S_r ⊂ U_k` and `v 1_{U_k}` is radial | true | none |
| §2.4 third Check | tangent unit discs about `(∓1, 0)` | pieces with disjoint closed locally finite supports have supports open and closed in `supp v`, which is connected: one piece; a field radial about c vanishing at `c₁ ≠ c` vanishes on a circle through `c₁`, where `v ≠ 0` | true | none |
| §3.6 carrier and Checks (again) | spectrum `|k|⁻²` on `ℤ²`; `u = 0`, `g = sin y` | `Σ_{0<|k|≤N}|k|⁻² − 2π log N = 2.585086 (N = 100), 2.584467 (N = 300)`; `Σ|k|⁻² = ∞` so the Gaussian field is a.s. outside `L²`; `‖Π_Nφ₀‖² + t‖g‖² → ∞` | true | none |
| §1.4 reduction sentence | vector potential of `ω_θ e_θ` | `∫₀^(2π) cos φ dφ/√(D + 2rr′(1 − cos φ)) = 2F(s)/√(rr′)` with `φ = 2a`, so `rA_θ = (2π)⁻¹∫√(rr′)F ω_θ`, GS24 (2.4) | true | none |
| §1.4 elliptic form, `axisymmetricBiotSavartKernel_eq_legendre` (again) | s = 1, 0.01, 100, 2.5; parameter reading | 0.39317515, 2.38961304, 0.0015251, 0.18210786 on both sides; parameter reading at s = 1: −0.17702565; `2/k − k = √(4+s) − 2/√(4+s)` | true; Lean form equals README form; `legendreK` is in the modulus | none |
| §2.3 `neg_laplacian_kelvinStuart` (again) | `(ε, x, y)` = (0.3, 0.7, −0.4), (0.5, 0, 0), (0.9, 3, 0.1), (0, 1, 2) | `−Δψ` by differences against `−e^(−2ψ)`: −0.529847, −0.333333, −14.617082, −0.070651, equal in each case | true | none |
| §6.1 `abs_pairingKernel_le` | `v = (1, 0)`, `v_* = (−1, 0)`, `φ = v₁v₂`; d = 1; d = 0; `B = ∞` at `σ = k̂` | `v′ − v = (r/2)(σ − k̂)`, `|v′ − v|² = r² sin²(θ/2)`, bracket = Taylor remainder `− r sin²(θ/2) ∇φ·k̂`; instance: `±sin θ(cos θ − 1)` against `4 sin²(θ/2)`; d = 1: bracket 0 at `σ = k̂`, `∞·0 = 0` in Λ; d = 0: `v ≠ w` impossible | true in every dimension | none |
| §6.1 hard spheres (again) | `v = (0.3, −0.2, 0.5)`, `v_* = (−0.4, 0.6, 0.1)` | `dσ = 2^(d−1)cos^(d−2)α dω`, `sin(θ/2) = cos α`; σ-integral 1.8374326, ω-integral 1.8374325 (600 × 1200) | true | N02 |
| §6.4 `sum_fderiv_landauKernel` (again) | `α = r^(−1.3)`, d = 3, 5, 2 | d = 3: (−0.62555, 1.09471, −1.40748) by differences and by the formula, factor d would give −0.93832; d = 5 and d = 2 agree to five places; d = 1: `a ≡ 0` | true | none |
| §1.1 | `x`, `x^⊥`, constant b; `R = −I`; the axis | `(1/r)∂_r(r·r) = 2`, 0; 0, 2; `Rb = −b ≠ b`; `u(c) = Ru(c)` for all R forces `u(c) = 0` for every field, so the circular-flow bullet holds at 0 | true | none |
| §1.2 | `x^⊥`; `ΓK₂`; Lamb–Oseen | `u_θ = r`; `2πr·Γ/(2πr) = Γ`; `Γ(1 − e^(−r²/4νt)) → Γ`; swirl equation and centripetal term as CCSV26 (1.7a)–(1.7b); `(x^⊥·∇)x^⊥ = −x` | true | none |
| §1.3 | reflection `x₂ ↦ −x₂` at `(1, 0, 0)`; strain; `(0, 0, r²)` | `e_θ(Sx) = (0, 1, 0) = −Se_θ(x)`; `1 + 1 − 2 = 0`; curl `(2x₂, −2x₁, 0) = −2r e_θ` | true | none |
| §1.5 | one vortex; two vortices; `Γ₂ = −Γ₁`; N = 4 | `(iΓ/2π)z/|z|²`; `ẇ = (i/2π)(Γ₁ + Γ₂)w/|w|²`; common velocity `−(iΓ₁/2π)w/d²`; `∂H/∂y_j = Γ_j Re ż_j`; `(i/2π)π = i/2`, the three terms of HHM25 (1.2); `z ↦ λz`, `t ↦ λ²t` scales both sides by `λ⁻¹` | true | none |
| §1.7 (sampled) | `Γ = 4π`, `r₀ = 1`, `νt = 1` | 0.55796576; V = 0.82832860; `∫₀^t(A − c log s) ds = tV + ct` | true | N01, N02 |
| §2.5 (sampled) | Couette; `k = 1` on `[0, 1]` | `u″ = 0`; `1/(1 + π²) = 0.0919997` | true | none |
| §3.1 (sampled) | basis matrix A; `e^(2πix)` at s = 1 | `⟨ξ, Ay⟩ = ⟨Aᵀξ, y⟩`, `dx = |det A| dy`; library weight `(1 + ‖n‖²)^(s/2)` on coefficients, so `(1 + |n|²)^s` in the square norm; `1 + 4π² = 40.478` against 2 | true | none |
| §3.4 | shear with `φ₀ = sin 2πy`; `φ₀ = S_t⁻¹e`; `s < s₁` | norm constant; `‖e‖_{H^(−s)} ≤ Ce^(−γt)` fails as `t → ∞`; `‖φ_t‖_{H^(−s)} ≤ (Ce^(−γt)‖φ₀‖)^(s/s₁)‖φ₀‖^(1−s/s₁)` | true | none |
| §4.1–4.2 (sampled) | rescaling; height H to height 1 | Ra invariant: `(a/b²)(1/c)(c)a³/(a⁴/b²) = 1`; momentum terms gain `H³`, transport terms `H²` | true | none |
| §6.2 | Maxwellian with `Λ ≤ C(r^(−a) + r^m)`; x-independent mild solution | `∫₀ r^(1−a) r^(d−1) dr < ∞` iff `a < d + 1`; hard-sphere `A(r)` and `Λ(r)` are multiples of r (angular integrands `θ¹` and `θ³` near 0) | true | C02 |
| §6.6 (sampled) | adjoint family | `V(a, b)V(b, c) = U^*(T − b, T − a)U^*(T − c, T − b) = U^*(T − c, T − a)`; `(6.1.2)` sign as BGSS23 | true | none |
| §6.7 (sampled) | `p = a + b·v + c|v|²`; d = 1; derivative of H | `Δp = 0`; exchange of velocities gives `Δp = 0` and a zero collision term; `δH = ½∫φφ e^(Δp)Δ(δp) dμ`, gain term by the involution | true | none |
| §6.8 (again) | weak form; Coulomb | two integrations by parts give `a : ∇²φ + 2b·∇φ`; `2 tr a + 2b·z = 0`; `div b = −8πδ₀`; `∂_ij|x|/(8π) = a_ij/(8π)` | true | none |
| IncompressibleFluids §4.5 (added) | Lamb–Oseen at `L = √(νt)`; `b = 1` | 0.03520495; all five terms gain `a/b²`; `a` against `a⁻¹` | true | none |
| HardSphereDynamicsAndKineticLimits §9.7 (added) | two Maxwellians in d = 2 | 0.213632 × 0.477465 = 0.102002 against 0.317014² = 0.100498; `2(1 + 3/2) = 5` | true | none |
| HardSphereDynamicsAndKineticLimits §10.6 (added) | `v = (1, 0)`, `w = 0`, `ω = (1, 1)/√2`; weak form | `σ_ω = ((½, −½), (½, ½))`, `Δ(v₁²) = −½`; `Δψ ∘ Θ = −Δψ`, so `−¼∫Kg′g′_*Δψ = +¼∫Kgg_*Δψ` and the weak form has ½ | true | none |

## Supplier citations

Every citation resolves in the supplier as it is now (on main, or at the head of the open pull request that adds FluidInterfacesAndBoundaryLayersDictionary). I opened the sections named in the note column this round; for the others I confirmed the heading and rely on the first round's reading of the content, which no change has touched.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2 | CompressibleEulerEquations §§1.2, 1.3 | yes | yes | opened §1.2: invariance under `(t, x) ↦ (t + a₀, Rx + tw + a′)` |
| 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes | yes | two-time flow, vorticity |
| 1.2 | IncompressibleFluids §§4.3, 6.2 | yes | yes | `K₂(x) = x^⊥/(2π‖x‖²)` opened |
| 1.4, 1.5 | IncompressibleFluids §6.2 | yes | yes | `d = 3` law for `u ∈ H¹_σ` |
| 1.4 | EllipticIntegrals §1.1 | yes | yes | modulus convention opened in the README and at the pin |
| 1.7 | IncompressibleFluids Layer 4 (§4.5, added) | unit in the package | yes | C01 |
| 2.1–2.6, 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 6.1 | yes, at its head | yes | §1.1 opened: "the periodic plane `(ℝ/Lℤ) × ℝ`" |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes | yes | `∂ₜB = curl(v × B)` opened |
| 2.5 | PDE §4.2 | yes | yes | "Existence and uniqueness in the coercive case" |
| 3.1 | CompressibleEulerEquations §4.1 | yes | yes | spaces `Hᵏ_Λ` |
| 3.2, 3.3 | IncompressibleFluids §§1.1, 4.1 | yes | yes | |
| 3.2, 5.1 | DifferentialGeometry Layers 3 and 12 | yes | yes | items 3.5, 12.3, 12.4 are bold labels there |
| 3.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §3.4 | yes | yes | |
| 3.4 | ClassicalErgodicTheory §3.6 | yes | yes | `IsExponentiallyMixing μ θ` opened |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1, 3.2 | yes | yes | comparison only |
| 3.6 | StochasticCalculus §1.1 | yes | yes | |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes | yes | |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes | yes | |
| 5.1 | GeometricTopology §3.1; OptimalTransport §§5.9, 7.4 | yes | yes | |
| 6.1, 6.3, 6.7 | HardSphereDynamicsAndKineticLimits §§2.1, 2.2 | yes | yes | opened: `σ_ν`, Θ, total cross-section `ω_{d−1}|k|` |
| 6.1, 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §§10.2, 10.3 | yes | yes | opened: kernel `⟨w − v, ω⟩₊`, weak form with ¼, mild solutions, `Q ≡ 0` in dimension 1 |
| 6.8 | HardSphereDynamicsAndKineticLimits §9.1 | yes | yes | opened |
| 6.1, 6.2, 6.8 | HardSphereDynamicsAndKineticLimits Layer 9 (§9.7, added) | unit in the package | yes | C01 |
| 6.1, 6.5, 6.6, 6.7 | HardSphereDynamicsAndKineticLimits Layer 10 (§10.6, added) | unit in the package | yes | C01 |
| 6.6 | ExponentialIntegrators §1.1 | yes | yes | `U t r ∘ U r s = U t s` opened |
| 6.6 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | |
| added §§4.5, 9.7, 10.6 | their suppliers' Conventions, §§4.3, 2.1, 2.2, 9.1, 10.2 | yes | yes | the layers end at 4.4, 9.6 and 10.5 on main; no sentence of either supplier cites §4.5, §9.7 or §10.6 |

## Checks run

Dependency check:

    depcheck: 105 roadmaps, 474 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Elaboration of `packages/FluidMechanicsAndKineticTheoryDictionary/Suggested.lean` with `lake env lean`: four warnings, each `declaration uses sorry` (the four theorems); no error.

One-tactic probe on a copy, every sorried theorem (4 of 4), with `rfl`, `simp`, `simp` with the five definitions unfolded, `infer_instance`, `positivity`, `norm_num` and `exact le_rfl`: none closes. No padding.

Overlap check: read FluidInterfacesAndBoundaryLayersDictionary (open), IncompressibleFluids, HardSphereDynamicsAndKineticLimits and QuasilinearHyperbolicSystems (main) and the layer list of IncompressibleFlows (open); slabs, the periodic plane, wall conditions, shears and vorticity functions: FluidInterfacesAndBoundaryLayersDictionary, which names inviscid damping only among its consumers; whole-space Navier–Stokes, Biot–Savart, Lamb–Oseen: IncompressibleFluids; hard-sphere operator, mild solutions, Maxwellians: HardSphereDynamicsAndKineticLimits; compressible MHD: QuasilinearHyperbolicSystems; transport and Leray–Hopf solutions on tori: stated here in §§3.2–3.3 and also planned by IncompressibleFlows, which may not be cited as a supplier (see the human reviewers' section). A search of main and of every open roadmap for eighteen of this roadmap's objects by name (Kelvin–Stuart, Nusselt, Landau kernel and equation, point vortex, Batchelor, inviscid damping, Rayleigh operator, Stokes stream function, Boltzmann–Langevin, anomalous dissipation, vortex filament, locally radial, momentum transfer, Saffman, Rayleigh–Bénard, non-cutoff, periodic Leray–Hopf, exponential mixing of scalars) found no other owner.

Source independence: 18 passages compared with 12 sources, none shared beyond formulas and standard names (the longest run is five words, "radial solutions with disjoint supports", EFRS25 line 153); largest share GS24, 15 of 99 source citations in the layers; contents compared with GS24 (Sections 1–4 and two appendices, on the proof of one theorem): independent.

Research link: the sections are the definitions in which GS24 (Invent. Math. 2024), MZ24 (Ann. of Math. 2024), CR26, LLZ26 and ISV26 (Invent. Math. 2026), BGSS23 (Ann. of Math. 2023), Guillen–Silvestre (Acta Math. 2025) and the other cited papers state their main theorems; README "Downstream consumers" and the texts read.

Scope: mainstream mathematics — headline facts stand in LLZ26 (Invent. Math. 245, 2026), GS24 (Invent. Math. 237, 2024), Guillen–Silvestre (Acta Math. 234, 2025), and ISV26 (Invent. Math. 243, 2026) with Villani's arXiv notes; venues from the DOIs of the manifest and the filed text; arXiv texts read, publisher pages not opened.

## Verified sound

- Elaboration, the probe and both mechanical checks, as above. `Suggested.lean`, `metadata.toml`, `additions.json` and the three units are unchanged since the first round; the README and one manifest locator changed.
- Headline theorems: the Summary names four facts; all four are in `Suggested.lean` with the README's hypotheses, and the module docstring's statement that every headline is statable is correct. The elaborated types of the nine declarations agree with the README statements (`0 < s`; `0 ≤ ε`, `ε < 1`; measurable B, differentiable φ with M-Lipschitz derivative, `v ≠ w`, finite Λ; `z ≠ 0`, α differentiable at `‖z‖`); none lost a binder.
- Names: the nine backticked names the README gives as its own are the nine declarations. Opened at the pin this round: `TauCeti.Real.legendreK` and `legendreEc` (`Analysis/SpecialFunctions/EllipticIntegral/Legendre.lean`, integrand `(1 − k² sin²θ)^(∓1/2)`, modulus), `TauCeti.UnitAddTorus.MemSobolev` (`Analysis/Sobolev/Torus/Basic.lean`, weight `(1 + ‖n‖²)^(s/2)`), `TauCeti.exists_squareChartPartition` (`Geometry/Manifold/VectorBundle/FiniteBundleAtlas/SquareChartPartition.lean`, under `[FiniteDimensional ℝ E] [I.Boundaryless] [CompactSpace M] [T2Space M] [IsManifold I ∞ M]`), `TauCeti.SquareChartPartition.sobolevSpace` and `exists_norm_ofMemSobolev_le` (`Geometry/Manifold/VectorBundle/Sobolev/BesselPotential.lean`; the space is of distributions on bundle test sections, for every real s, which is what the negative norms of §3.4 need). No declaration of the pinned libraries states one of the four headline facts or defines one of the five objects.
- Sources, the seeded sample of 15 targets, each opened at its locator: CCSV26 Section 1.1, (1.4) with the display after it, p. 2, (1.5) and (1.7a)–(1.7c), p. 3 (§§1.1, 1.2); GS24 (1.3) p. 1, (1.4)–(1.5) p. 2, Theorem 1.1 and (1.6) p. 3, Section 2.1 pp. 7–8, (2.1)–(2.7) p. 8 (§§1.1, 1.7 and the changed sentence of §1.4); EFRS25 the paragraph after (1.4), p. 4, Theorem 1.3, p. 5 (§2.4); MZ24 (1.1) p. 1, Theorem 1.1 with hypothesis 3 and (1.2)–(1.6), p. 2, the sentence before Proposition 2.1, p. 6 (§2.5 and the corrected locator of §2.6); CR26 (1.1)–(1.3) p. 1, the remarks and Corollary 1.3 with (1.4), p. 2, Corollary 1.4 with (1.5), p. 3 (§§3.1, 3.2, 3.4, 3.6); JS24 (ADV-DIFF), (E), (AD), Remark 1.2, p. 2, (1.2) and Theorem 1.5 (ii), p. 5 (§3.2); OttoSeis2011 (1)–(4), the paragraph on `H = Ra^(1/3)`, (7) and the average after it; CM25 (1)–(6), Definition 1.1, Corollary 1.3, pp. 1–2 (§§4.1, 4.2); ISV26 (1.1) p. 1, the product kernels and (1.2), p. 2, Theorem 1.1, p. 3; Villani25 Section 23.2, pp. 111–112, (23.5) p. 112, (5.9) p. 36, (4.12) p. 31 (§6.2); GuillenSilvestre2025 (1.1)–(1.2) and the range `γ ∈ [−3, 1]`, p. 1, Theorem 1.2, p. 2 (§6.4); BGSS23 (1.3.4)–(1.3.7) p. 6, (1.4.6)–(1.4.7) p. 9, (6.1.2)–(6.1.4) and Definition 6.1.1, p. 58 (§§6.6, 6.7). Also HHM25 (1.2), p. 3, and (2.1), outside the sample. Every locator holds, with the two imprecisions of C02 and N01. No locator was flagged as unverified by the author.
- Manifest: 16 works cited, 16 entries, no local path.
- Additions: three units, each with the next free id of its layer on main (the layers end at 4.4, 9.6 and 10.5), in the supplier's form, no record line, no gap; their statements recomputed in the table.
- No machine path, pull-request number, process word, LaTeX delimiter, `gap:` or "must provide" in the README, the Lean file, the manifest or the units.
- `metadata.toml`: `topic = "math.AP"`, `core = true`.
- Downstream use: GS24 Theorem 1.1, 6 clauses: filament datum → §1.6; axisymmetric without swirl → §1.3; stream function and Biot–Savart → §1.4; translation `a₃` → §1.7; `Re = Γ/ν` → IncompressibleFluids §4.5 (added); mild solution of the axisymmetric vorticity equation with measure datum → named by the README as the consumer's own.
- Downstream use: CR26 Theorem 1.2, 5 clauses: mean-zero `L²` datum and `H⁻¹` norm → §3.1; transported scalar → §3.2; mixing with `s = 1`, `s′ = 0` and a random constant depending on the datum → §3.4; moment bound → parameter of §3.4; velocity of the stochastic Navier–Stokes equations → data, named by the README as the consumer's own.
- Downstream use: BGSS23 Theorem 2, 5 clauses: background mild solution → HardSphereDynamicsAndKineticLimits §10.3; `L_t` and its adjoint → §6.5; noise covariance and collision measure → §6.6 with HardSphereDynamicsAndKineticLimits §10.6 (added); weak solution as a Gaussian process → §6.6; fluctuation field → HardSphereDynamicsAndKineticLimits §§9.3 and 10.1, the consumer's construction.
- The Summary says what the roadmap serves (the main theorems of the cited papers, each to be stated by a roadmap that cites these sections); no consumer roadmap exists yet, and the filed text names no single end goal, so none is missing.
- Filed text: 29 sections compared, with the "Builds on" and "Rules" paragraphs; departures: none. The passages the repair touched (the filed text of board issue 41462, Layer 2 "Ideal magnetohydrodynamics equations" with its Check 4, Layer 2 "Locally radial flow", Layer 3 "Batchelor spectrum") carry the filed statements: the filed "become" is "imply" with the converse added beside it, the filed definition and Checks of locally radial flows are unchanged, and the filed "a stationary law may replace the time limits" is stated on distributions. The filed citations of IncompressibleFlows and PlanePotentialFlowAndLift remain replaced by statements here or by FluidInterfacesAndBoundaryLayersDictionary, as the earlier reports record.

## Not verifiable

- The published versions of the journal articles: locators are to the arXiv or preprint versions the manifest names; their agreement with the printed numbering was not checked.
- EHSX26, LLZ26 and Arnold1966 were outside this round's sample and not reopened; the first round read them.
- CM25 and Villani25 are read by OCR; equation numbers and page heads are legible, formulas partly not, and I checked the formulas by computation.
- The statement of §3.4 that on a flat torus the square-chart space and §3.1's space agree with equivalent norms: I read the definition of the square-chart space at the pin and the route is the standard one, but I did not prove it.

Automatic checks set aside as false positives: the two citations reported as found nowhere, HardSphereDynamicsAndKineticLimits §9.7 and §10.6, are units this package adds.

## Source issues

- **Misprint** in CR26 at Corollary 1.4, p. 3 (arXiv version 1): the source says both bounds on the expected squared norm of the projected scalar are a constant times the L² norm of the forcing times log N; it should be the squared norm, since the left side is quadratic in the forcing; affects a stated result.

## For the human reviewers

- **Scope.** Transport and Leray–Hopf solutions on tori (README §§3.2–3.3) are also planned, on the unit torus, by the open roadmap IncompressibleFlows (its Layers 3 and 7), which this board excludes as a supplier. Which roadmap owns them is yours to settle.
- **Scope.** The four headline facts are short computations and the 29 targets are definitions; the theorems that use them are left to consumer roadmaps, none of which exists yet (README, "Downstream consumers").
- **Licence.** OttoSeis2011 was read from the preprint server of the authors' institute (manifest class `institutional`); JS24 and Villani25 are arXiv texts with no journal reference in the README.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "89744e755f1c02b39c86aabde25b16088dc3d7e5", "job": "REV-PKG-FluidMechanicsAndKineticTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
