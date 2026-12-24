# Review of FluidMechanicsAndKineticTheoryDictionary (pull request #8428 at af8355a)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The folder is unchanged since the previous round; I recomputed the four Lean headline facts (elliptic form of the axisymmetric Biot–Savart kernel, Liouville equation for the Kelvin–Stuart function, bound on the pairing kernel, divergence of the Landau kernel), every computed Check of Layers 1–6, the fifteen sampled source locators and the three supplier sections it cites, and all hold. There are four small corrections (three carried over unrepaired from the previous round, one new on the wording of a Check) and one format note, none blocking. One fact about overlap with IncompressibleFlows is left to the human reviewers.

## C01 — HardSphereDynamicsAndKineticLimits §10.6 still cites BGSS2023 (1.2.2), a locator neither README gives

Raised in the previous round and unchanged at this head. The first paragraph of the added §10.6 ends "BGSS2023 (1.2.2) writes the disintegration in this sign", while a section added to a supplier cites a source only at locators that the supplier's or this roadmap's README already carries; the supplier has (1.1.10) and (1.2.4)–(1.2.6), this README has (1.3.4)–(1.3.7), (1.4.2), (1.4.6)–(1.4.7) and (6.1.2)–(6.1.4). The sentence itself is true (the previous round read (1.2.2) at printed p. 4), so nothing stated rests on it. Either add "(1.2.2)" where §6.5 here cites BGSS23 (1.3.4) and (6.1.3), or drop the locator from the sentence in §10.6.

## C02 — Two sentences of the description do not match the head

The summary block still says "The roadmap widens IncompressibleFluids, FluidInterfacesAndBoundaryLayersDictionary and HardSphereDynamicsAndKineticLimits", and then names two widenings only (periodic Leray–Hopf solutions, general collision kernels). Nothing of FluidInterfacesAndBoundaryLayersDictionary is widened: §§2.1–2.6 and 4.2 use its slabs, wall conditions, shears and Stokes resolvent problem as stated there. Text that would be right: "The roadmap widens IncompressibleFluids and HardSphereDynamicsAndKineticLimits, and builds on the slabs, wall conditions and shear flows of FluidInterfacesAndBoundaryLayersDictionary". The block is written from the README, so the repair is a new block.

"Nothing else changes in HardSphereDynamicsAndKineticLimits" is no longer true: besides §§9.7 and 10.6 the head adds one entry to that roadmap's `## Downstream consumers`, naming this roadmap and the sections it uses. Text that would be right: "Besides the two sections, HardSphereDynamicsAndKineticLimits gains one entry in its list of downstream consumers."

## C03 — The References say locators are to "the arXiv versions named", and no version is named

Raised in the previous round and unchanged (References, line 1780). Page numbers shift between arXiv versions, so a reader opening the current version may not find the pages cited. The texts I checked the locators against this round are GS24 2301.01092v3, MZ24 2001.08564v1, CR26 2408.02459v1, JS24 2409.03599v2, CM25 2001.01662v4, ISV26 2409.01183v1, Villani25 2501.00925v5 and GuillenSilvestre2025 2311.09420v2 (OttoSeis2011 is the MPI MIS preprint 6/2011). Appending the version to each arXiv id makes the sentence true.

## C04 — The hard-sphere Check of §6.1 does not say which two integrals equal 1.83743

In the third Check of §6.1 (line 1241), "both integrals are `≈ 1.83743`" follows a sentence about the operator Q, and the section's pairing kernel integrates `φ(v′) − φ(v)`. With that integrand both representations give `≈ 0.13501`, not 1.83743. The stated value is that of the kernel against `φ(v′)` alone: `∫ (r/4) φ(v′) dσ = 1.837436` and `∫ ⟨w − v, ω⟩₊ φ(v′) dω = 1.837435` (and `1.837436 − π r φ(v) = 1.837436 − 1.702420 = 0.135016`). The Check is true as intended and does test the factor `r/4`; it would read unambiguously as "the integrals of the two kernels against `φ(v′)`, over σ and over ω, are both `≈ 1.83743`".

## N01 — A parenthesis in the Dependencies of Layer 6 gives another roadmap's ids without its name

Carried from the previous round (line 1507): "(§§1.1–1.3 on position spaces, §9.7 on Maxwellians of every mass and §10.6 on collision increments)" are HardSphereDynamicsAndKineticLimits ids written bare, which by the README's own convention read as this roadmap's §§1.1–1.3. Naming the roadmap inside the parenthesis, or dropping it, removes the misreading; no edge is lost today.

## Verified sound

| statement | instances tried | values computed (README side / my side) | result | change |
| --- | --- | --- | --- | --- |
| §1.3 axisymmetric flows without swirl | strain `(x₁,x₂,−2x₃)`; `u = (0,0,x₁²+x₂²)`; reflection in `{x₂=0}` | div `r⁻¹∂_r(r²) − 2 = 0`; curl `(2x₂,−2x₁,0) = −2r e_θ`; `e_θ(Sx) = −S e_θ(x)` | holds | none |
| §1.4 Stokes stream function, kernel facts | `F′`; large and small s; weighted-integral example | `F′ = −⅛∫cos2a·w³`; `−4s^(−3/2)·(−π/8) = (π/2)s^(−3/2)`; `log 80 − 2 = 2.38203`; `⅓·5 = 5/3` | holds | none |
| §1.5 point-vortex system | two vortices; `N = 4` symmetric case; H | `ẇ = (i/2π)(Γ₁+Γ₂)w/\|w\|²`; `(i/2π)π = i/2`; `∂H/∂y_j = Γ_j Re ż_j` | holds | none |
| §1.6 vortex filaments | circle of radius r₀ | `½Γ∫x×x′dθ = Γπr₀²e₃`; GS24 p. 2: motion along `+x₃` for Γ > 0 | holds | none |
| §1.7 Kelvin–Saffman speed | `Γ = 4π`, `r₀ = 1`, `νt = 1`; core `√(4νt)`; `∫₀^t V` | 0.8283 / 0.828329; 0.557966 / 0.557966; `At − c(t log t − t) = tV + ct`, `c = Γ/(8πr₀)` | holds | none |
| §2.1 steady Euler flows | `u = (−2y,1)` on the strip; flow past a disc; identity `(u·∇)u = ∇\|u\|²/2 − Δψ∇ψ` | `(u·∇)u = (−2,0)`; period 4π; strip identity `4π(y₂−y₁)` both sides; `u_r = (1−r⁻²)cos θ` | holds | none |
| §2.2 planar MHD | `ψ = y`, `φ = f(x−t)`; `ψ = ty`; static `−Δφ = g(φ)` | `{ψ,φ} = −f′ = ∂_tφ`; wrong sign gives `2∫∫f′η`; `∮G₁ = 2π`; `(B·∇)B = ∇\|B\|²/2 + J∇φ` | holds | none |
| §2.4 locally radial flows | `(1−r²)₊`; `\|r−1\|⁻¹`; tangent discs; continuity argument | `P = −(1−r²)³/6`, `P′ = r(1−r²)²`; `∫\|P\|r dr ≤ ½∫a²s³`; zero set near `c_k` is `{c_k}` | holds | none |
| §2.5 Rayleigh operator | k = 1 on [0,1]; Couette; MZ24 hypothesis 3 | `1/(1+π²)` = 0.0920 / 0.091999; `u″ = 0` gives multiplication by y; source has `u Id − u″Δ⁻¹` | holds | none |
| §2.6 inviscid damping | Couette mode 1 with `e^(−y²)`; boosted tanh | `ω̂ = √π e^(−η²/4)`; `(π/2)^(1/4)` = 1.119515; `∂_tv₁ + v·∇v₁ = −cu′ + cu′` | holds | none |
| §3.1 Sobolev norms on a flat torus | `e^(2πix)`, s = 1; `2πξ = (1,1)`, k = 2; change of variables | 40.478 / `1+4π²`; library 2; weights `1+2+3 = 6` and `3² = 9`; `⟨ξ,Ay⟩ = ⟨Aᵀξ,y⟩` | holds | none |
| §3.2 transport and advection–diffusion | shear; constant field; weak form sign; JS24 (E) | `X(0,t,(x,y)) = (x−tU(y),y)`; `φ₀(·−tc)`; pinned flow has initial time first; source states (E) for `u ∈ L²` | holds | none |
| §3.3 Leray–Hopf on a flat torus | decaying mode `a ⊥ ξ`; scaling λ; (2+½) reduction | `Δu = −4π²\|ξ\|²u`; each term gains λ³; periodic p forces `∂₃p = 0` | holds | none |
| §3.4 exponential mixing | shear with `sin(2πy)`; unitarity; interpolation | stationary; `‖S_t⁻¹e‖ = 1`; rate `γs/s₁`; CR26 (1.3) has `H⁻¹` against `L²`, (1.4) against `H¹` | holds | none |
| §3.5 anomalous dissipation | `u = 0`; Lipschitz u; `θ_in = H` | `κT‖∇θ_in‖²`; `κTe^(2LT)‖∇θ_in‖²`; `2κ∫‖∇θ‖² ≤ 2κ(∫‖∇θ‖²)^½(T‖∇H‖²)^½` | holds | none |
| §3.6 Batchelor law | `\|k\|⁻²` spectrum; `U = sin y`, `φ₀ = sin x`, N = 1; cube cut-off | `2π log N + O(1)`; only `n = 0` has `\|k\| ≤ 1`, so `J₀(t)²‖φ₀‖²`; `log(√dN) ≤ 2 log N` | holds | none |
| §4.1 Rayleigh and Prandtl numbers | units a, b, c; nondimensionalisation; doubled depth | `(a/b²)(1/c)c·a³/(a⁴/b²) = 1`; division by `νκ/d³` gives `Pr⁻¹`, `Ra`; ×8 | holds | none |
| §4.3 long-time averages | `sin(log(1+t))` | primitive `(1+t₀)(sin s₀ − cos s₀)/2 + ½`; mean at 10⁵: −0.68186 / −0.681860 | holds | none |
| §4.4 Nusselt number | conduction at height H; rescaling of §4.2 | `H⁻¹∫₀^H H⁻¹ = 1/H`; `u′_dT′ − ∂′_dT′ = H(u_dT − ∂_dT)`, so `Nu′ = H·Nu` | holds | none |
| §5.1 L² distance | flat circle; unit disc half turn | `\|a\|√(2π)`; `π√(π/2)` = 3.937 / 3.937402; `√(2π)` = 2.507 / 2.506628 | holds | none |
| §6.1 collision kernels and operator | level-set mean; d = 2 witness; `θ⁻²` kernel; Jacobian | mean `−sin²(θ/2)(v−v_*)`; bracket `±sin θ(cos θ−1)`, bound `4sin²(θ/2)`; `dσ = 2^(d−1)cos^(d−2)α dω` | holds | none |
| §6.1 hard-sphere Check | the Check's v, v_*, φ in d = 3 | with `φ(v′)`: 1.837436 (σ) and 1.837435 (ω); with `φ(v′) − φ(v)`: 0.135011 and 0.135012 | holds, wording open | C04 |
| §6.3 finite momentum transfer | `(1+c)⁻¹`; `θ^(−2−2s)`; `θ⁻⁴`; inverse power law | `∫(1−c)dc < ∞`, `∫(1−c)/(2(1+c))dc = ∞`; `θ^(1−2s)`; `θ⁻¹`; `(1−c²)^(−s)` | holds | none |
| §6.5–6.7 linearised, Langevin, tilted | swap; time-reversed family; derivative of H in p | `K_ψ(v,v_*)+K_ψ(v_*,v) = ∫BΔψ`; `V(a,b)V(b,c) = V(a,c)`; involution sends `e^(Δp)` to `e^(−Δp)` | holds | none |
| §6.8 Landau equation | Maxwellian; `φ = \|v\|²`; Coulomb d = 3; weak form | `−(v−w)/T` killed by a; `2(d−1)α\|z\|² − 2(d−1)α\|z\|² = 0`; `div b = −8πδ`; two `b·∇φ` terms | holds | none |
| headline `axisymmetricBiotSavartKernel_eq_legendre` | s = 1, 100, 0.01; parameter misread; s = 0 | 0.3931751484 both; 0.0015250985 both; 2.3896130361 both; misread −0.1770256; at 0 the integral diverges | holds, `0 < s` needed | none |
| headline `neg_laplacian_kelvinStuart` | general ε; ε = ½ at 0; unnormalised log | `FΔF − \|∇F\|² = 1 − ε²`; `−1/3 = −e^(−2 log √3)`; unnormalised: 1/3 against 0.4444 | holds | none |
| headline `abs_pairingKernel_le` | Taylor bound; `B = ∞` on a set; d = 1 | `\|v′−v\|² = r²sin²(θ/2)`; remainder `≤ ½Mr²sin²(θ/2)`; first-order rest `−r sin²(θ/2)∇φ·k̂`; `toReal` only lowers the integrand | holds | none |
| headline `sum_fderiv_landauKernel` | `α = r^(−1.3)`, `z = (0.4,−0.7,0.9)`; d = 1 | `(−0.625548, 1.094709, −1.407483)`; with d: −0.938322; d = 1: `0 = 0` | holds | none |
| HardSphereDynamicsAndKineticLimits §9.7 (cited) | `M_{1,0}+M_{2,0}` at the witness | 0.213632 × 0.477465 against 0.317015²; `2(1+3/2) = 5` | holds | none |
| HardSphereDynamicsAndKineticLimits §10.6 (cited) | d = 2 witness; loss rate; locator (1.2.2) | `Δ\|v\|² = 0`, `Δv₁² = −½`; `∫⟨a,ω⟩₊dω = ω_{d−1}\|a\|`; locator in neither README | holds | C01 |
| IncompressibleFluids §4.5 (cited by §1.7) | signed Γ in `log(τ/Re)` | `τ/Re = νt/r₀² > 0` for either sign of Γ | holds | none |
| Layer 6 Dependencies paragraph | bare ids after the supplier list | §§1.1–1.3 here are Layer 1; §§9.7, 10.6 do not exist here | readable, misleading | N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CompressibleEulerEquations §§1.2 and 1.3 | yes | yes: invariance under `(t,x) ↦ (t+a₀, Rx+tw+a′)` | Check only |
| 1.1 | IncompressibleFluids §6.1 | yes | yes: `ω = ∂₁u₂ − ∂₂u₁`, J | |
| 1.2 | IncompressibleFluids §§4.3 and 6.2 | yes | yes: Lamb–Oseen vortex, `K₂` | |
| 1.2 | CompressibleEulerEquations §1.2 | yes | yes: barotropic system | Check only |
| 1.3 | IncompressibleFluids §6.1 | yes | yes: `ω = curl u` | |
| 1.4 | IncompressibleFluids §6.2 | yes | yes: 3D law for `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²` | §1.4 carries those hypotheses |
| 1.4 | EllipticIntegrals §1.1 | yes | yes: integrands for `k² < 1`, modulus convention | |
| 1.5 | IncompressibleFluids §6.2 | yes | yes: `K₂` | |
| 1.6 | IncompressibleFluids §6.1 | yes | yes | |
| 1.7 | IncompressibleFluids §4.5 | yes (added by this pull request) | yes: signed `Re_Γ = Γ/ν` | |
| 2.1 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2 and 6.1 | yes, at its open head | yes: slabs, no-penetration with the disc flow, velocity–pressure solutions, shears, vorticity functions | |
| 2.1 | IncompressibleFluids §6.1 | yes | yes | |
| 2.2 | IncompressibleFluids §6.1 | yes | yes | |
| 2.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes | yes: periodic plane | |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes | yes: `∂ₜB = curl(v × B)`, Lorentz force | Check only |
| 2.3 | FluidInterfacesAndBoundaryLayersDictionary §§1.1 and 6.1 | yes | yes: steady convention `(ψ_Y, −ψ_X)`, `−Δψ` | |
| 2.4 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes | yes: stationary distributional solutions | |
| 2.4 | IncompressibleFluids §6.1 | yes | yes | |
| 2.5 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2 and 2.2 | yes | yes: channel, walls, monotone profiles | |
| 2.5 | PDE §4.2 | yes | yes: coercive Dirichlet problem, `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet` | |
| 2.6 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1 and 2.2 | yes | yes | |
| 3.1 | HardSphereDynamicsAndKineticLimits §1.3 | yes | yes: flat tori | |
| 3.1 | CompressibleEulerEquations §4.1 | yes | yes: `Σ_{\|α\|≤k}∫_F\|∂^αu\|²` | Check only |
| 3.2 | IncompressibleFluids §1.1 | yes | yes: weak divergence on open sets | |
| 3.2 | DifferentialGeometry §§3.5, 12.3 and 12.4 | yes (bold items) | yes: time-dependent flows, divergence, volume | |
| 3.2 | HardSphereDynamicsAndKineticLimits §§3.4 and 8.1 | yes | yes: free transport, transported densities | Check only |
| 3.3 | IncompressibleFluids §4.1 | yes | yes: same weak identity and energy inequality | |
| 3.4 | ClassicalErgodicTheory §3.6 | yes | yes: correlations, `IsExponentiallyMixing` | Check only |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2 | yes | yes: sharp cube projections, cubic shells on the torus | Check only; the Check's inclusion argument stands alone |
| 3.6 | StochasticCalculus §1.1 | yes | yes: Brownian motion constructed | |
| 4.1 | IncompressibleFluids Conventions | yes | yes: Navier–Stokes equations | |
| 4.2 | IncompressibleFluids Conventions | yes | yes | |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3 and 2.4 | yes | yes: resolvent problem on open sets, `λ = 0` included | |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes | yes: Stokes on bounded connected Lipschitz domains | comparison, stated as such |
| 5.1 | GeometricTopology §3.1 | yes | yes: `TauCeti.Diff I M ∞` of a compact manifold | |
| 5.1 | DifferentialGeometry §§12.3 and 12.4 | yes | yes | |
| 5.1 | IncompressibleFluids §6.1 | yes | yes | |
| 5.1 | OptimalTransport §§5.9 and 7.4 | yes | yes: polar factorizations | Check only |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2, 9.7, 10.2 and 10.6 | yes | yes | §§9.7, 10.6 added by this pull request |
| 6.2 | HardSphereDynamicsAndKineticLimits §§9.7, 10.2 and 10.3 | yes | yes: mild solutions with Gaussian bounds | |
| 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes | yes: sphere measure | |
| 6.5 | HardSphereDynamicsAndKineticLimits §§3.4, 10.2, 10.3 and 10.6 | yes | yes | |
| 6.6 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: μ on pairs, Δ | |
| 6.6 | ExponentialIntegrators §1.1 | yes | yes: `IsEvolutionFamily` | |
| 6.6 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes: Gaussian processes, existence | |
| 6.7 | HardSphereDynamicsAndKineticLimits §§2.1, 3.4, 10.2, 10.3 and 10.6 | yes | yes | |
| 6.8 | HardSphereDynamicsAndKineticLimits §§9.1 and 9.7 | yes | yes | |

Downstream use: the weak non-cutoff operator `⟨Q(g, f), φ⟩` (§6.1, needed by ISV26 Theorem 1.1's roadmap), 7 clauses: measurable B → §6.1; σ-representation → Conventions; dσ → Mathlib `MeasureTheory.Measure.toSphere`; Λ → `halfAngleMoment`; `K_φ` → `pairingKernel`; `φ ∈ W^(2,∞)` → Mathlib `fderiv`, `LipschitzWith`; convergence → `abs_pairingKernel_le`. An 11-line trial definition of the pairing with its bound elaborates against the file with no further instance argument.

Downstream use: the Nusselt number of a global solution (§4.4, needed by CM25 Theorem 1.2's roadmap), 5 clauses: layer and equations → §4.2; no-slip → FluidInterfacesAndBoundaryLayersDictionary §1.3; long-time average → §4.3; height-H normalisation → §§4.1 and 4.4; `Nu_phys` → §4.4.

Downstream use: the Kelvin–Saffman translation `a₃(t)` of a ring with filament data (§§1.6–1.7, GS24 Theorem 1.1), 5 clauses: filament `Γδ_C` → §1.6; azimuthal vorticity → §1.3; Biot–Savart → §1.4 and IncompressibleFluids §6.2; `V(t)` → §1.7; Reynolds number → IncompressibleFluids §4.5. The mild solution with measure data is the consumer's, as Downstream consumers says.

Overlap check: read FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids, HardSphereDynamicsAndKineticLimits, QuasilinearHyperbolicSystems; nothing shared. The Rayleigh operator and inviscid damping are owned here (the first only names them among its consumers); hard-sphere objects and whole-space fluids stay with their roadmaps; compressible MHD with QuasilinearHyperbolicSystems. A search of all open and merged roadmaps for the Nusselt number, Kelvin–Stuart, point vortices, the Landau kernel, the Batchelor law and anomalous dissipation found no second statement.

- Earlier review (no findings): C01 not repaired (the locator "(1.2.2)" stands in §10.6); C02 partly (the description now lists the older passages changed in IncompressibleFluids; the "widens" sentence stands, and a new consumers entry contradicts another sentence); C03 and N01 not repaired, the folder being unchanged.
- Source locators checked against the text this round: the fifteen sampled targets, in GS24, MZ24, CR26, JS24, OttoSeis2011, CM25, ISV26, Villani25 and GuillenSilvestre2025, about 35 locators, all at the stated number and printed page; the README flags none as unverified.
- Library declarations opened at the pins: `TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc` (`Analysis/SpecialFunctions/EllipticIntegral/Legendre.lean`, modulus convention); `TauCeti.timeDependentFlowOf` (`Geometry/Manifold/Flow/TimeDependent.lean`, initial time first); 24 further cited names found by declaration, none missing.
- Cross-roadmap citations resolved: 47 on Needs lines into 16 roadmaps, 15 on main and FluidInterfacesAndBoundaryLayersDictionary at its open head.
- Automatic checks: the dependency check printed `depcheck: 110 roadmaps, 504 edges, 0 problem(s)`; the section check printed `sections: 0 finding(s)`; `lake env lean` on `Suggested.lean` gives four `sorry` warnings only; `rfl`, `simp`, `norm_num`, `positivity` and `exact?` close none of the four theorems; the elaborated types match the README statements with no binder lost.
- Supplier sections: IncompressibleFluids §4.5 and HardSphereDynamicsAndKineticLimits §§9.7 and 10.6 exist at this head at the ends of their layers and state what §§1.7, 6.1, 6.2 and 6.5–6.8 use; no gap is left in the README.
- Filed text: 29 sections compared; departures: none. The four corrected rows of earlier rounds (§2.4 twice, §3.6, §5.1) agree with the mathematics as recomputed here; the widening to `s′ ≥ 0` in §3.4 keeps the filed range; filed citations of two roadmaps that may not be cited are replaced by §§3.1–3.3 and by sections that state the same objects.
- `metadata.toml` has `topic = "math.AP"` and `core = true`; no path outside this folder, the two supplier folders and the fingerprint record changes.

Source independence: 35 passages compared with 9 sources, none shared beyond formulas and standard names (longest common run six words, the name of the Kelvin–Saffman formula, GS24 line 93); largest share GS24, 17 of 115 locators; contents compared with GS24 (§§1–4): independent, since only its §§1 and 2.1 are used, in another order.

Research link: §§1.3–1.7 are the notions of Gallay–Šverák 2024; §§2.2–2.3 of Liao–Lin–Zhu 2026; §§6.1–6.3 of Imbert–Silvestre–Villani 2026; §§6.4 and 6.8 of Guillen–Silvestre 2025; Layer 4 of Chanillo–Malchiodi 2025. Rests on the README's Downstream consumers and those sources read at their locators.

Scope: mainstream mathematics — PDE and kinetic definitions from refereed work: Gallay–Šverák, Invent. Math. 237 (2024); Liao–Lin–Zhu, Invent. Math. 245 (2026); Imbert–Silvestre–Villani, Invent. Math. 243 (2026); Guillen–Silvestre, Acta Math. 234 (2025); venues read from Crossref DOI records; no source by the pull request's author.

## Not verifiable

- The venues of the sources that carry no Lean headline fact (HHM25, EHSX26, EFRS25, MZ24, CR26, CM25, BGSS23, CCSV26, JS24) were not read at the publishers; JS24's own text carries a Duke University Press notice and no volume.
- CM25 and Villani25 are OCR extractions with garbled displays; their locators were checked on the equation numbers and the surrounding sentences, which are legible.
- CCSV26, HHM25, EHSX26, LLZ26, EFRS25, Arnold1966, BGSS23 and MW99 were outside this round's sample and were not reopened.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap's folder flagged a rewrapped line of IncompressibleFluids §4.2; that folder is this pull request's own and is reviewed separately, the rewrap changes no word (I compared the two versions), and the pull request records it as editorial.

## Source issues

- **Error** in Villani25 at Remarks 4.1, (4.11), printed p. 30: the source says the Jacobian of ω ↦ σ is `(2 sin(θ/2))^(d−2)` and the three-dimensional hard-sphere σ-kernel, with the hemisphere indicator, is `|z|/2`; it should be `2^(d−1) sin(θ/2)^(d−2)`, giving `|z|/4` (in d = 2 the map doubles angles); affects nothing.
- **Misprint** in OttoSeis2011 at §1.2, the definition after (7) (preprint p. 3): the source says the average is over a cell of side Λ and then calls the side L; it should use one letter; affects nothing.

## For the human reviewers

- IncompressibleFlows (open, on the list of roadmaps never to be cited) plans transport and periodic Navier–Stokes theory on the unit torus; README §§3.1–3.3 define Sobolev scales, transport and Leray–Hopf solutions on lattice tori without citing it. Who owns the periodic notions is yours to settle.
