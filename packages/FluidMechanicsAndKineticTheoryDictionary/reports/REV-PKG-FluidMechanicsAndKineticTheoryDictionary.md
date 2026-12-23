<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44264#issuecomment-8012157758 -->
Review (claude) of 3133324

Verdict: needs_changes

**Source independence:** 24 passages compared with 12 sources, none shared beyond formulas and standard names; largest share GS24, 15 of 93 locators; contents compared with GS24 (Sections 1–4 and appendices, on one theorem's proof): independent.

**Research link:** the sections are the definitions in which GS24 (Invent. Math. 2024), MZ24 (Ann. of Math. 2024), CR26, LLZ26, ISV26 (Invent. Math. 2026), BGSS23 (Ann. of Math. 2023) and Guillen–Silvestre (Acta Math. 2025) state their main theorems; README "Downstream consumers" and the texts read.

**Scope:** mainstream mathematics — headline facts stand in LLZ26 (Invent. Math. 245, 2026), GS24 (Invent. Math. 237, 2024), ISV26 (Invent. Math. 243, 2026) with Villani's notes, Guillen–Silvestre (Acta Math. 234, 2025); venues from the DOIs of the manifest and the filed text, Arnold's from the Numdam text; publisher pages not opened.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The planar form of §2.2 is not equivalent to the MHD system on a planar domain that is not simply connected, the periodic strip included

   In §2.2 (line 433) the README says that for `C³` stream and flux functions on a planar domain the equations "are equivalent to" `∂_tφ = {ψ, φ}`, `∂_tω = {ψ, ω} + {J, φ}`, up to a function of t added to φ. A consumer who states a theorem for the system `(u, B, p)` on the periodic strip, the papers' case, and proves it for the planar form would be relying on a converse that does not hold: the planar form is the curl of the momentum equation, and it loses the condition that the curl-free field `∂_tu + (u·∇)u − (B·∇)B` be the gradient of a single-valued pressure.

   The instance: on `(ℝ/2πℤ) × ℝ` take `ψ(t, x, y) = t y`, `φ = 0`. Then `u = (∂_yψ, −∂_xψ) = (t, 0)`, `B = 0`, `ω = J = 0`, and both planar equations read `0 = 0`. The momentum equation asks `∇p = −∂_tu = (−1, 0)`, so `p = −x + f(t, y)`, which is not 2π-periodic; no pressure exists on the strip (§2.1 says functions on a slab are periodic lifts). On the annulus `{1 < |x| < 2}` the same happens for `ψ = c(t) log r`, `φ = 0`: `ω = 0`, while `∂_tu = −c′(t)∇θ` has circulation `−2πc′(t)` round the hole. The README knows the phenomenon: the last Check of §2.1 treats it for steady flows, and the stream-function form of §2.1 carries the hypotheses that exclude it. The filed text (board issue 41462, Layer 2, "Ideal magnetohydrodynamics equations") says only that the equations "become" the planar ones.

   The smallest change: "the equations imply … up to adding to φ a function of t alone; conversely a `C³` solution of the planar form comes from a solution `(u, B, p)` exactly when the curl-free field `∂_tu + (u·∇)u − (B·∇)B` is a gradient, which always holds on a simply connected domain and on the periodic strip means that its integral over the circles `{y = const}` vanishes". On `ψ = t y` the corrected sentence gives the right answer: the integral is `2π ≠ 0`. A Check with this instance would pin the point.

2. **F02** (P2) A continuous locally radial field need not be a sum of radial fields with pairwise disjoint supports: two tangent discs

   The second bullet of §2.4 (line 534) says that a continuous locally radial field is a locally finite sum of radial fields with pairwise disjoint supports, and the first bullet (line 530) proves that such sums are stationary weak solutions. Together they are the route by which a continuous locally radial field is a weak solution, so the route does not cover every field of the definition.

   The instance: `c₁ = (−1, 0)`, `c₂ = (1, 0)`, `v = Σ_k (1 − |x − c_k|²)₊ (x − c_k)^⊥`. It is continuous and locally radial with `U_k` the two open unit discs, which are disjoint. Its support is the union of the two closed discs, a connected set. If `v = Σ w_j` with the `w_j` radial and their supports pairwise disjoint and locally finite, each support meets `supp v` in a relatively open and closed set, so one `w_j` equals `v` on all of `supp v`; but `|v|` is constant on circles about `c₁` near `c₁` and on circles about `c₂` near `c₂`, and not on circles about any single centre. So no such decomposition exists. The argument in the bullet shows something else, which is true: the open sets where the pieces do not vanish are pairwise disjoint.

   The smallest change: in both bullets replace "with pairwise disjoint supports" by "whose sets `{w_k ≠ 0}` are pairwise disjoint" (and "when the supports are disjoint" by "when at most one of them is nonzero at each point"). The reason given in the first bullet, that `v ⊗ v` and the pressures add, uses exactly that, and the tangent discs then satisfy both bullets; the second Check of §2.4, which asks for disjoint closures, is unaffected.

**Summary.** The package is close: `Suggested.lean` elaborates with `sorry` as its only warning, every sampled locator holds, every computed value I recomputed agrees, and the filed text is carried without departure. Two sentences assert false mathematics and need a fix round: the planar form of the MHD equations is called equivalent to the system on every planar domain, which fails on the periodic strip and on an annulus, and a continuous locally radial field is said to split into radial fields with pairwise disjoint supports, which fails for two tangent discs. There are three small corrections and two format notes, none blocking.

## C01 — Eight `*Needs:*` lines cite a whole layer of a supplier, with a remark, where the package's own sections 4.5, 9.7 and 10.6 are meant

The `*Needs:*` lines of §§1.7, 6.1 (twice), 6.2, 6.5, 6.6, 6.7 and 6.8 read "IncompressibleFluids Layer 4 (its section on Reynolds numbers, which this roadmap adds)" and the like, while the layer Dependencies, the scope section and the supplier contracts cite `IncompressibleFluids §4.5` and `HardSphereDynamicsAndKineticLimits §§9.7 and 10.6`. A reader of the line alone is sent to a whole layer (Leray's existence theorem, Lanford's theorem as a proposition), and the parenthesis is a remark inside a paragraph that holds prerequisites only. The units exist in the package under those ids. Cite `IncompressibleFluids §4.5`, `HardSphereDynamicsAndKineticLimits §9.7` and `HardSphereDynamicsAndKineticLimits §10.6` on those lines, as the Dependencies paragraphs already do.

## C02 — The stationary form of the Batchelor law in §3.6 is posed for measures on `L²`, where the fields of its own Checks do not live

§3.6 (line 856) lets "a probability measure μ on the mean-zero part of `L²`" satisfy the cumulative law when `E_μ` replaces the time limits. For such a μ with finite second moment the law is impossible, since `c log N ≤ E_μ‖Π_{≤N}φ‖² ≤ E_μ‖φ‖²` for every N. The fields of the first two Checks have `Σ_k E|φ̂(k)|² = Σ |k|⁻² = ∞` and `Σ_j 2 = ∞`; as Gaussian fields they are almost surely outside `L²`, and so is the long-time limit of the forced scalar, whose `L²` variance is `t‖g‖²` when `u = 0`. The Checks are true for the fields that are in the carrier (a random single mode `p_K^(−1/2)|K|⁻¹ e_K` has the spectrum `|k|⁻²` and lies in `L²`), so no stated fact is false, but the natural instances are excluded. Pose the stationary form for a probability measure on mean-zero distributions (or on `H^(−ε)`), on which `Π_{≤N}` is defined, and say in the Checks that the fields are random distributions with the stated spectrum.

## C03 — The kernel written in the last bullet of §1.4 is not the Biot–Savart kernel

Line 222 says the axisymmetric operator is obtained by integrating "the kernel `(4π)⁻¹ y × (x − y)/|x − y|³`" over circles. As written this is the cross product of the point y with `x − y`. IncompressibleFluids §6.2 has `u(x) = (1/4π) ∫ ω(y) × (x − y)/|x − y|³ dy`. Write `(4π)⁻¹ ω(y) × (x − y)/|x − y|³` with `ω(y) = ω_θ e_θ(y)`.

## N01 — "Periodic strip" is not the supplier's word

FluidInterfacesAndBoundaryLayersDictionary §1.1 calls `(ℝ/Lℤ) × ℝ` the periodic plane; the README and its supplier contract call it the periodic strip (LLZ26's setting). One clause at first use ("the periodic plane of that section") would let a reader find it.

## N02 — Two locators are a little off

MZ24 (1.2)–(1.6) stand on p. 2, not pp. 1–2 (§2.6 and the manifest). In §1.4 "the sentence after (2.5)" of GS24 is the sentence that introduces (2.6); the reduction over the circles of the rotation group is the README's own derivation, and the locator would be better placed at the equation.

## Questions for the author

- §3.4 says that on a flat torus the square-chart Sobolev space and §3.1's space agree with equivalent norms, "both spaces consisting of the distributions that are locally in Mathlib's Bessel-potential `H^s`". I did not verify this against the definition of `TauCeti.SquareChartPartition.sobolevSpace` (the Tau Ceti module was not built here). Is it a fact to prove (then it is an API bullet with a route), or a remark?
- §3.4 says a square chart partition exists on every compact boundaryless manifold. Which Tau Ceti declaration gives that?

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.4 elliptic form, and `axisymmetricBiotSavartKernel_eq_legendre` | s = 1, 0.01, 0.3, 7, 100; wrong model: parameter `m = k²` | Simpson quadrature: s = 1: 0.3931751484 both sides; s = 0.01: 2.3896130361 both; s = 0.3: 0.8114181454 both; s = 7: 0.0595696607 both; s = 100: 1.5250985e−3 both. Parameter reading at s = 1: −0.1770256. Algebra: `cos²a + s/4 = k⁻²(1 − k² sin²a)`, `2/k = √(4+s)` | true; Lean form equals README form | none |
| §1.4 asymptotics and the weighted condition | s = 100, s = 0.01; `ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}` | `(π/2)10⁻³ = 1.5708e−3` against 1.5251e−3; `log 80 − 2 = 2.38203` against 2.38961; weighted integral `≤ (1/3)(1/0.2) = 5/3`; `∫ z′^1.2/2 = ∞`; `(π/2)∫ z′^(−0.8) = ∞` | true | C03 (notation) |
| §1.4 Stokes equation, flux, divergence | `ψ = Ur²/2`; general `C²` ψ | `−∂_r(U) = 0`; `curl(r⁻¹ψe_θ) = (−r⁻¹∂_zψ, r⁻¹∂_rψ)`; `∂_zu_r − ∂_ru_z` gives the operator of GS24 (2.6) | true, sign as GS24 (2.2) | none |
| §1.6 filament | circle of radius r₀; reversal; gradient field | `½∫x × x′ dθ = πr₀² e₃`; `∮∇f·dx = 0`; reversal gives `−Γδ_C` | true; direction agrees with GS24 p. 2 | none |
| §1.7 Kelvin–Saffman speed | `Γ = 4π, r₀ = 1, νt = 1`; `t → 0⁺`; core width `√(4νt)` | `½(1 − γ_E + log 2) = 0.5579658`; `V = (3/2)log 2 − 0.2113922 = 0.8283286`; `∫₀^t V = tV + Γt/(8πr₀)` from `V = A − c log t`; `log(8r₀/√(νt)) = log 8 − ½log(τ/Re)` | true; constant is GS24 (1.5) | none |
| §2.1 stream-function form | `u = (−2y, 1)` on the strip; `ψ = |x|²/2`; shear; flow past a disc | `(u·∇)u = (−2, 0)`, `∮Δψ∂_xψ = 4π`, strip identity `4π(y₂ − y₁)` both sides; `(u·∇)u = ∇(|u|²/2) − Δψ∇ψ` for `u = ∇^⊥ψ`; `u·ν = (1 − 1/r²)cos θ = 0` at `r = 1` | true with the stated hypotheses (bounded u on the strip, ψ constant on boundary components) | none |
| §2.2 planar form "equivalent" | `ψ = t y, φ = 0` on the strip; `ψ = c(t) log r` on an annulus; `ψ = y, φ = f(x − t)` | planar form `0 = 0`; `∇p = (−1, 0)` has no periodic solution; circulation `−2πc′`; weak form of the travelling wave: `∫∫f′η − ∫∫f′η = 0` | converse false | R01 |
| §2.2 identities | planar `u, B` | `u·∇φ = −{ψ, φ}`; `B·∇J = {J, φ}`; `curl(u × B) = (B·∇)u − (u·∇)B` for divergence-free fields; scaling gives `λ²` on each term | true | none |
| §2.3 Liouville equation, and `neg_laplacian_kelvinStuart` | `ε = 0`; `ε = 1/2` at 0; wrong model `log(cosh y + ε cos x)`; `ε < 0` | `FΔF − |∇F|² = cosh² − ε²cos² − sinh² − ε²sin² = 1 − ε²`; at `ε = 1/2`: `ψ = log√3 = 0.5493061`, `−Δψ = −1/3 = −e^(−2ψ)`; unnormalised: Laplacian 1/3 against `e^(−2ψ) = 0.4444`; `F ≥ 1 − ε > 0` | true; hypothesis `0 ≤ ε` is the README's range (the identity also holds for `−1 < ε < 0`) | none |
| §2.4 second bullet | two tangent unit discs | support connected, `|v|` radial about two centres | false | R02 |
| §2.4 pressure | `(1 − r²)₊x^⊥`; `a = r^(−1.9)` | `P = −(1 − r²)³/6`, `P(1) = 0`; `∫₀^R|P|r dr = ½∫s³a² < ∞`, boundary term `ε²P(ε) → 0` | first bullet true | none |
| §2.5 Rayleigh operator | Couette; `k = 1` on `[0, 1]`; whole line | `u″ = 0`; `1/(1 + π²) = 0.0919997`; multiplier `−(k² + η²)⁻¹`; linearisation `∂_tω_k + ik(uω_k − u″ψ_k) = 0` with vorticity `−u′`, as MZ24 (1.1) | true | none |
| §2.6 inviscid damping | linearised Couette, `ω₁(0) = e^(−y²)`; Kelvin–Stuart near tanh | `ω̂ = √π e^(−η²/4)`; `‖ω₁‖ = (π/2)^(1/4) = 1.1195151`; `ψ_ε − ψ₀ = ε cos x / cosh y + O(ε²)` | true; rates as MZ24 (1.4)–(1.6) | N02 |
| §3.1 norms | `e^(2πix)` at `s = 1`; `d = 2, k = 2, 2πξ = (1, 1)` | `1 + 4π² = 40.478` against 2; weights `1 + 2 + 3 = 6` against 9; `(1 + 4π²n²)^s ≤ (2π)^(2s)(1 + n²)^s` | true; library weight is `(1 + ‖n‖²)^(s/2)` on coefficients | none |
| §3.2 transport and advection–diffusion | constant field c; shear; `u = 0` | `X(0, t, x) = x − tc`; wrong direction solves `∂_tφ − c·∇φ = 0`; weak form sign from `∂_tθ + div(uθ) = κΔθ`; `uθ ∈ L²` gives `∂_tθ ∈ L²H⁻¹` | true | none |
| §3.3 Leray–Hopf on a torus | mode `cos(2π⟨ξ, x⟩)a`, `a ⊥ ξ`; constant test field; (2 + ½)-dimensional fields | `(u·∇)u = 0`, `Δu = −4π²|ξ|²u`; mean changes by `∫∫f`; third component has `κ = ν` | true; identity is IncompressibleFluids §4.1's | none |
| §3.5 anomalous dissipation | `u = 0`; Lipschitz u; `θ_in = H` | `κ∫‖∇θ‖² ≤ κT‖∇θ_in‖²`; Grönwall factor `e^(2‖∇u‖_∞T)`; `‖w(T)‖² + 2κ∫‖∇θ‖² = 2κ∫∫∇θ·∇H` rederived with `w = θ − H` | true; as JS24 Remark 1.2 | none |
| §3.6 Batchelor law | spectrum `|k|⁻²` on `ℤ²`; dyadic field; `u = 0, g = sin y` | `Σ_{0<|k|≤N}|k|⁻² − 2π log N = 2.5851 (N = 100), 2.5845 (N = 300)`; `E‖φ‖² = ∞` in both examples; `‖Π_Nφ₀‖² + t‖g‖² → ∞` | Checks true; carrier of the stationary form too small | C02 |
| §4.1 Rayleigh and Prandtl numbers | rescaling `(a, b, c)`; depth doubled | `(a/b²)(1/c)(c)(a³)/(a⁴/b²) = 1`; factor 8; nondimensionalisation: divide by `νκ/d³` | true | none |
| §4.2–4.4 | conduction state; height-H rescaling; `sin(log(1 + t))` at `t₀ = 10⁵` | `∇p = Ra(1 − x_d)e_d`; factors `H³` and `H²`; `Δ²u_d = −RaΔ′T`; mean `−0.6818597`; `Nu′ = H·Nu` | true | none |
| §5.1 L² distance | flat circle; unit disc half turn; right translation | `|a|√(2π)`; `π√(π/2) = 3.9374025`, `√(2π) = 2.5066283`; `∂_s(γ_s ∘ ψ) = (∂_sγ_s) ∘ ψ` | true; inner product is Arnold (67) | none |
| §6.1 bound, and `abs_pairingKernel_le` | `v = (1, 0), v_* = (−1, 0), φ = v₁v₂`; `B = θ⁻²` in `d = 2`; `d = 1`; `d = 0`; `B = ∞` at `σ = k̂` | bracket = Taylor remainder `− r sin²(θ/2)∇φ·k̂`, `|v′ − v|² = r² sin²(θ/2)`; `±sin θ(cos θ − 1)` against `4 sin²(θ/2)`; `d = 1`: two points, bound holds termwise; `d = 0`: `v ≠ w` impossible; `∞·0 = 0` in Λ and `toReal ∞ = 0` with zero bracket | true in every dimension; Lean equals README | none |
| §6.1 hard spheres | `v = (0.3, −0.2, 0.5)`, `v_* = (−0.4, 0.6, 0.1)`, Gaussian φ | σ-integral 1.837440, ω-integral 1.837439 (300 × 600 midpoint grid); total masses 3.56818 against `πr = 3.56816`; ratio to ISV26's kernel `2^(d−2)` | true | none |
| §6.3 | `b = (1 + c)⁻¹`, Rutherford, `θ^(−2−2s)`, `α ≡ 0` | `(1 − c²)/(1 + c) = 1 − c`; `θ³θ^(−4) = θ⁻¹`; `θ^(1−2s)`; `Λ ≡ 0` | true | none |
| §6.4 divergence, and `sum_fderiv_landauKernel` | `α = r^(−1.3)`, `z = (0.4, −0.7, 0.9)`; `d = 1`; `d = 0`; factor d in place of `d − 1` | centred differences `(−0.6255480, 1.0947090, −1.4074830)`, formula the same to 1e−10; wrong factor gives −0.9383220; `d = 1`: `a ≡ 0` and `d − 1 = 0`; `d = 0`: empty | true | none |
| §6.5 linearised operator | Maxwellian background; swap | `K_ψ(v, v_*) + K_ψ(v_*, v) = ∫BΔψ dσ`; `L_t^*` is BGSS23 (6.1.3) | true | none |
| §6.6 Boltzmann–Langevin | `C_r = 0`; `t = s = 0`; composition of the adjoint family | `V(a, b)V(b, c) = U^*(T − b, T − a)U^*(T − c, T − b) = U^*(T − c, T − a) = V(a, c)`; quadratic form is `C₀(·) + ∫C_r(·) ≥ 0`; covariance is BGSS23 (6.1.4) | true | none |
| §6.8 Landau equation | Coulomb; `φ = |v|²`; Maxwellian | `div b = −8πδ₀`; `∂_ij|x|/(8π) = a_ij/(8π)`; `2 tr a + 2b·z = 0`; weak form by two integrations by parts | true | none |
| IncompressibleFluids §4.5 (addition) | Lamb–Oseen at `L = √(νt)`; `b = 1` | `(1 − e^(−1/4))/(2π) = 0.0352049`; factors `a/b²` on all five terms; `a` against `a⁻¹` | true | none |
| HardSphereDynamicsAndKineticLimits §9.7 (addition) | `d = 1, ρ = 2`; sum of two Maxwellians | 0.7978846; `0.2136320 × 0.4774648 = 0.1020018` against `0.3170147² = 0.1004983`; `2(1 + 3/2) = 5` | true | none |
| HardSphereDynamicsAndKineticLimits §10.6 (addition) | `v = (1, 0), w = 0, ω = (1, 1)/√2`; weak form | `σ_ω = ((½, −½), (½, ½))`; `Δ(v₁²) = −½`; `−¼ + (−¼)(−1) → ½` under Θ; signs as BGSS23 (1.2.2) and (1.3.6) | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CompressibleEulerEquations §§1.2, 1.3 | yes | yes | invariance under `(t, x) ↦ (t + a₀, Rx + tw + a′)` in §1.2, carried to the full system in §1.3 |
| 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes | yes | vorticity identifications in `d = 2, 3`, two-time flow |
| 1.2 | IncompressibleFluids §§4.3, 6.2 | yes | yes | Lamb–Oseen is a Check of §4.3; `K₂` in §6.2 |
| 1.2 | CompressibleEulerEquations §1.2 | yes | yes | barotropic system |
| 1.4, 1.5 | IncompressibleFluids §6.2 | yes | yes | `d = 3` law for `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²`, the hypotheses §1.4 repeats |
| 1.4 | EllipticIntegrals §1.1 | yes | yes | integrands for `k² < 1`; modulus convention |
| 1.7 | IncompressibleFluids Layer 4 (§4.5, added) | unit in the package | yes | C01 |
| 2.1, 2.2, 2.3, 2.5, 2.6, 4.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes, at the head of its open pull request | yes | slab `(ℝ^(d−1)/Λ) × J`; N01 |
| 2.1, 2.5, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §1.2 | yes | yes | flow past a disc and uniform flow on the disc are Checks there |
| 2.1, 2.4, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes | yes | velocity–pressure form with force, stationary solutions |
| 2.1, 2.5, 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.2 | yes | yes | shears, uniformly monotone profiles |
| 2.1, 2.3 | FluidInterfacesAndBoundaryLayersDictionary §6.1 | yes | yes | steady convention, velocity `(ψ_Y, −ψ_X)`, vorticity `−Δψ` |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.3, 2.4 | yes | yes | pointwise no-slip; resolvent problem on open sets |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes | yes | `∂_tB = curl(v × B)`, `n = 3` |
| 2.5 | PDE §4.2 | yes | yes | coercive real forms; names the pinned theorem |
| 3.1 | CompressibleEulerEquations §4.1 | yes | yes | norm `Σ_{|α|≤k}∫_F|∂^αu|²` |
| 3.2 | IncompressibleFluids §§1.1, 4.1 | yes | yes | weak divergence; Gelfand-triple identity |
| 3.2, 5.1 | DifferentialGeometry Layers 3 and 12 | yes | yes | items 3.5, 12.3, 12.4 are bold labels of those layers |
| 3.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §3.4 | yes | yes | free flow `(X + π(tV), V)` |
| 3.3 | IncompressibleFluids §4.1 | yes | yes | the identity and the two Leray–Hopf conditions, verbatim in content |
| 3.4 | ClassicalErgodicTheory §3.6 | yes | yes | `IsExponentiallyMixing μ θ` |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1, 3.2 | yes | yes | cubes and cubic shells; comparison only |
| 3.6 | StochasticCalculus §1.1 | yes | yes | constructed Brownian motion |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes | yes | Navier–Stokes equations, classical solutions |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes | yes | bounded Lipschitz domains, as the README says |
| 5.1 | GeometricTopology §3.1 | yes | yes | compact manifolds, any model with corners |
| 5.1 | OptimalTransport §§5.9, 7.4 | yes | yes | comparison only |
| 6.1, 6.7 | HardSphereDynamicsAndKineticLimits §2.1 | yes | yes | `σ_ν(v, w)` |
| 6.1, 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes | yes | Θ, total cross-section, sphere measure of mass `dω_d` |
| 6.1, 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §10.2 | yes | yes | kernel `⟨w − v, ω⟩₊`, weak form with ¼ |
| 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §10.3 | yes | yes | mild solutions with Gaussian bound; `Q ≡ 0` in dimension 1 is a Check there |
| 6.8 | HardSphereDynamicsAndKineticLimits §9.1 | yes | yes | `M_{β,u}` |
| 6.1, 6.2, 6.8 | HardSphereDynamicsAndKineticLimits Layer 9 (§9.7, added) | unit in the package | yes | C01 |
| 6.1, 6.5, 6.6, 6.7 | HardSphereDynamicsAndKineticLimits Layer 10 (§10.6, added) | unit in the package | yes | C01 |
| 6.6 | ExponentialIntegrators §1.1 | yes | yes | `U t r ∘ U r s = U t s` for `s ≤ r ≤ t`; checked for `V` above |
| 6.6 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes | isonormal processes through `IsGaussianProcess` |
| additions 4.5, 9.7, 10.6 | their own suppliers' §§4.3, 2.1, 2.2, 9.1, 10.2 and Conventions | yes | yes | ids 4.5, 9.7, 10.6 are the next free ones; none is mentioned in the suppliers |

## Checks run

Dependency check:

    depcheck: 103 roadmaps, 449 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Elaboration of `packages/FluidMechanicsAndKineticTheoryDictionary/Suggested.lean` with `lake env lean`: four warnings, each `declaration uses sorry` (the four theorems); no error, no `set_option`, no sorried data.

One-tactic probe on a copy, every sorried theorem (4 of 4) with `rfl`, `simp`, `infer_instance` and `positivity`: none closes. No padding.

Overlap check: read FluidInterfacesAndBoundaryLayersDictionary (open), IncompressibleFluids, HardSphereDynamicsAndKineticLimits and QuasilinearHyperbolicSystems (main), and the scope of IncompressibleFlows (open); slabs, wall conditions, shears and vorticity functions: FluidInterfacesAndBoundaryLayersDictionary; whole-space Navier–Stokes, Biot–Savart, Lamb–Oseen: IncompressibleFluids; hard-sphere operator, mild solutions, Maxwellians: HardSphereDynamicsAndKineticLimits; compressible MHD: QuasilinearHyperbolicSystems; transport and Leray–Hopf solutions on tori: stated here in §§3.2–3.3 and also planned on the unit torus by IncompressibleFlows, which this board does not allow as a supplier (see the human reviewers' section). The conservation-law and rigid-body roadmaps of the lists were not read; a search of all open roadmaps for the fifteen objects of this roadmap by name found no other owner.

Source independence: 24 passages compared with 12 sources, none shared beyond formulas and standard names; largest share GS24, 15 of 93 locators; contents compared with GS24 (Sections 1–4 and appendices, on one theorem's proof): independent.

Research link: the sections are the definitions in which GS24 (Invent. Math. 2024), MZ24 (Ann. of Math. 2024), CR26, LLZ26, ISV26 (Invent. Math. 2026), BGSS23 (Ann. of Math. 2023) and Guillen–Silvestre (Acta Math. 2025) state their main theorems; README "Downstream consumers" and the texts read.

Scope: mainstream mathematics — headline facts stand in LLZ26 (Invent. Math. 245, 2026), GS24 (Invent. Math. 237, 2024), ISV26 (Invent. Math. 243, 2026) with Villani's notes, Guillen–Silvestre (Acta Math. 234, 2025); venues from the DOIs of the manifest and the filed text, Arnold's from the Numdam text; publisher pages not opened.

## Verified sound

- Elaboration, the probe and both mechanical checks, as above.
- Headline theorems: the Summary names four; all four are in `Suggested.lean` with the README's hypotheses (`0 < s`; `0 ≤ ε < 1`; measurable B, differentiable φ with M-Lipschitz derivative, `v ≠ w`, finite Λ; `z ≠ 0`, α differentiable at `|z|`), each in every dimension the README claims. The module docstring's statement that every headline is statable is correct.
- Names: the nine backticked names the README gives as its own are the nine declarations of the file. The Mathlib and Tau Ceti names cited were located at the pins by file and enclosing namespace, 17 Tau Ceti and 17 Mathlib declarations (the generic `intervalIntegral`, `Filter.limsup`, `LipschitzWith`, `Matrix.trace`, `MeasureTheory.integral` and `MeasureTheory.lintegral` by name only), and all stand in the namespaces written (for instance `Orientation.circularFlow` and `TauCeti.circularPressure` in `Analysis/PDE/Incompressible/CircularFlow.lean`, `TauCeti.Real.legendreK` in `Analysis/SpecialFunctions/EllipticIntegral/Legendre.lean` with the modulus convention, `TauCeti.UnitAddTorus.MemSobolev` with weight `(1 + ‖n‖²)^(s/2)`, `ProbabilityTheory.IsGaussianProcess`, `MeasureTheory.Lp.fourierTransformₗᵢ`, `TemperedDistribution.MemSobolev`).
- Sources, the seeded sample of 15 targets: every locator opened holds. GS24 (1.3) with its footnote p. 1, (1.4)–(1.5) p. 2, `a₃` after Theorem 1.1 p. 3, (2.1)–(2.7) p. 8, Theorem 2.1 p. 9; EHSX26 (1.1)–(1.4) pp. 2–3; LLZ26 (1.3)–(1.6) p. 3, (1.8)–(1.9) p. 5, Theorem 1.6 p. 7; MZ24 (1.1) p. 1, hypothesis 3 p. 2, the sentence before Proposition 2.1 p. 6; CR26 (1.2)–(1.3) p. 1, Corollary 1.3 p. 2, Corollary 1.4 p. 3; JS24 (ADV-DIFF), (E), (AD), Remark 1.2 p. 2, (1.2) and Theorem 1.5 (ii) p. 5; OttoSeis2011 (1)–(4), (7) and the remark on `H = Ra^(1/3)`; CM25 (1)–(6), Definition 1.1, Corollary 1.3 pp. 1–2; Arnold1966 (66)–(67) p. 340, Section 10 p. 344; ISV26 (1.1) p. 1, product kernels and (1.2) p. 2; Villani25 (4.12) p. 31, (5.9) p. 36, (5.10)–(5.13) p. 37, (23.5) p. 112; BGSS23 (1.2.2) p. 4, (1.3.4)–(1.3.7) p. 6, (1.4.6)–(1.4.7) p. 9, (6.1.2)–(6.1.4) and Definition 6.1.1 p. 58. No locator was flagged as unverified by the author.
- Manifest: 16 works cited, 16 entries, no local path; the CM25 entry records the two titles of the arXiv and published versions.
- Additions: three units, each at the end of its layer with the next free id, in the supplier's form (bullets and Checks in IncompressibleFluids, `API:` in HardSphereDynamicsAndKineticLimits), no record line, no gap; the two source citations of §10.6 are within locators the supplier's README (its (1.2.1)–(1.2.3)) and this README ((1.3.5)–(1.3.7)) give; neither supplier nor any roadmap searched states them already.
- No machine path, pull-request number, process word, LaTeX delimiter, `gap:` or "must provide" in the README, the Lean file or the units.
- `metadata.toml`: `topic = "math.AP"`, `core = true`, as IncompressibleFluids and CompressibleEulerEquations.
- Downstream use: GS24 Theorem 1.1, 6 clauses: filament datum → §1.6; axisymmetric without swirl → §1.3; stream function and Biot–Savart → §1.4; translation `a₃` → §1.7; `Re = Γ/ν` → IncompressibleFluids §4.5 (added); mild solution of the axisymmetric vorticity equation with measure datum → no provider here, named by the README as the consumer's own.
- Downstream use: CR26 Theorem 1.2, 5 clauses: mean-zero `L²` datum and `H⁻¹` norm → §3.1; transported scalar → §3.2; mixing with `s = 1, s′ = 0`, random constant → §3.4; moment bound → parameter of §3.4; velocity of the stochastic Navier–Stokes equations → data, named by the README as the consumer's own.
- Downstream use: BGSS23 Theorem 2, 5 clauses: background mild solution → HardSphereDynamicsAndKineticLimits §10.3; `L_t` and its adjoint → §6.5; noise covariance and collision measure → §6.6 with HardSphereDynamicsAndKineticLimits §10.6 (added); weak solution as Gaussian process → §6.6; fluctuation field of the empirical measure → HardSphereDynamicsAndKineticLimits §§9.3 and 10.1, the consumer's construction.
- Filed text: 29 sections compared, with the "Builds on" and "Rules" paragraphs; departures: none. The citations of PlanePotentialFlowAndLift and IncompressibleFlows are recorded as refused and replaced by statements here or by FluidInterfacesAndBoundaryLayersDictionary, the name under which the board placed the filed FluidInterfacesAndBoundaryLayers; the "converse fails" sentence of the filed Boltzmann-equation Check 3 is dropped as the filed rule on Checks allows; R01 concerns a word ("equivalent") the package added to the filed "become".

## Not verifiable

- The published versions of the fourteen journal articles: locators are to the arXiv or preprint versions the manifest names; their agreement with the printed numbering was not checked.
- CCSV26, HHM25 and EFRS25 were outside the sample and were not opened.
- The two claims of §3.4 about `TauCeti.SquareChartPartition` (see the questions): the Tau Ceti modules were not built here, and I read only the declarations' names and files.
- LLZ26 and Villani25 are read by OCR; equation numbers and page heads are legible, formulas partly not, and I checked the formulas by computation instead.

Automatic checks set aside as false positives: the two citations reported as found nowhere, HardSphereDynamicsAndKineticLimits §9.7 and §10.6, are the units this package adds.

## Source issues

- none

## For the human reviewers

- **Scope.** Transport and Leray–Hopf solutions on tori (§§3.2–3.3) are also planned, on the unit torus, by the open roadmap IncompressibleFlows, which this board excludes as a supplier; IncompressibleFluids on main says IncompressibleFlows plans the periodic theory. Which owns them is yours to settle.
- **Scope.** The four headline facts are short computations and the 29 targets are definitions; the theorems that use them are left to consumer roadmaps none of which exists yet (README, "Downstream consumers").
- **Licence.** OttoSeis2011 was read from the preprint server of the authors' institute (manifest class `institutional`); JS24 and Villani25 are arXiv texts with no journal reference in the README.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3133324feb72948f622116d71491c9760d405e1b", "job": "REV-PKG-FluidMechanicsAndKineticTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
