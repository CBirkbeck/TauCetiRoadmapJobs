# Review of FluidMechanicsAndKineticTheoryDictionary (pull request #8428 at da80ac9)
**Verdict:** accepted

**Summary.** Accepted, with no findings. I checked the four Lean headline facts by hand and numerically: the elliptic form of the axisymmetric Biot–Savart kernel, the Liouville equation for the Kelvin–Stuart function, the bound on the pairing kernel, and the divergence of the Landau kernel. The same goes for every computed Check I recomputed, the fifteen sampled source locators and the three supplier additions; all hold. There are three small corrections (a source locator in the HardSphereDynamicsAndKineticLimits addition, two sentences of the description, and arXiv references with no version) and one format note, none blocking. One fact about overlap with IncompressibleFlows, a roadmap that may not be cited, is left to the human reviewers.

## C01 — The new HardSphereDynamicsAndKineticLimits §10.6 cites BGSS2023 (1.2.2), a locator that neither README gives

Supplier additions are meant to cite sources only at locators that the consumer's or the supplier's README already carries, so that nothing unchecked enters through the addition. The supplier cites BGSS2023 at (1.1.10) and (1.2.4)–(1.2.6). This README cites BGSS23 at (1.3.4)–(1.3.7), (1.4.2), (1.4.6)–(1.4.7) and (6.1.2)–(6.1.4). Neither cites (1.2.2), which the closing sentence of the first paragraph of §10.6 uses: "BGSS2023 (1.2.2) writes the disintegration in this sign".

I opened it. BGSS23 (1.2.2), printed p. 4, writes dμ_(x,v) with ((w − v)·ω)₊, and (1.3.6), p. 6, writes ((v₁ − v₂)·ω)₊, exactly as the sentence says. So the sentence is true and no statement rests on an unchecked locator, which is why this is not a finding. Either of these would close it:
- Add the locator where this README's §6.5 cites BGSS23 (1.3.4) and (6.1.3), since both are written with the dμ_z of (1.2.2).
- Drop "(1.2.2)" from the sentence in §10.6.

## C02 — Two sentences of the description do not match the head

1. **"The roadmap widens … FluidInterfacesAndBoundaryLayersDictionary".** The summary block says: "The roadmap widens IncompressibleFluids, FluidInterfacesAndBoundaryLayersDictionary and HardSphereDynamicsAndKineticLimits:". It then names only two widenings: the periodic Leray–Hopf solutions (IncompressibleFluids) and the general-kernel collision operator (HardSphereDynamicsAndKineticLimits). Nothing of FluidInterfacesAndBoundaryLayersDictionary is widened. §§2.1–2.6 and 4.2 use its slabs, wall conditions, shear flows and Stokes resolvent problem as stated there, and the README's Scope says the Rayleigh operator and inviscid damping are "stated here on its shear flows". Suggested replacement: "The roadmap widens IncompressibleFluids and HardSphereDynamicsAndKineticLimits, and builds on the slabs, wall conditions and shear flows of FluidInterfacesAndBoundaryLayersDictionary:". The block is written from the README, so the repair is a new block.
2. **The Validation paragraph says the change touches no file outside the roadmap's folder.** A pull request may change another roadmap's folder only to add the sections this roadmap needs from it as a supplier. A reader who trusts that sentence would not look at the other roadmaps it changes. The same description lists two supplier additions, and the change adds 41 lines to `TauCetiRoadmap/IncompressibleFluids/README.md` and 75 to `TauCetiRoadmap/HardSphereDynamicsAndKineticLimits/README.md`. Suggested replacement for the last clause of that paragraph: "besides the two supplier additions, the change touches no path outside the folder".

## C03 — The References say locators are to "the arXiv versions named", but no version is named

Page numbers and even titles change between arXiv versions. For example, the MZ24 text whose pages the README cites (v1) still has the preprint title "in finite channel". A reader who opens the current version may not find p. 2 or p. 6 where the README says.

The texts the locators were checked against are:

| Source | Version | Source | Version |
| --- | --- | --- | --- |
| GS24 | 2301.01092v3 | CR26 | 2408.02459v1 |
| CCSV26 | 2407.06455v1 | JS24 | 2409.03599v2 |
| HHM25 | 2311.15765v2 | CM25 | 2001.01662v4 |
| EHSX26 | 2408.14662v2 | ISV26 | 2409.01183v1 |
| LLZ26 | 2304.00264v4 | Villani25 | 2501.00925v5 |
| EFRS25 | 2309.07977v2 | BGSS23 | 2008.10403v2 |
| MZ24 | 2001.08564v1 | GuillenSilvestre2025 | 2311.09420v2 |

Appending the version to each arXiv id in the References would make the sentence true.

## N01 — A parenthesis in the Dependencies of Layer 6 restates another roadmap's ids without its name

In the Dependencies of Layer 6 (around line 1507), "(§§1.1–1.3 on position spaces, §9.7 on Maxwellians of every mass and §10.6 on collision increments)" glosses HardSphereDynamicsAndKineticLimits ids with bare signs. By the README's own convention, a bare id means one of this roadmap's sections, and here §§1.1–1.3 are the axisymmetric sections. Writing "HardSphereDynamicsAndKineticLimits §§1.1–1.3 …" inside the parenthesis, or dropping it, removes the misreading. The section check raised nothing, so no edge is lost today.

## Verified sound

| statement | instances tried | values computed (README side / my side) | result | change |
| --- | --- | --- | --- | --- |
| §1.3 axisymmetric flows without swirl | `u = (0,0,x₁²+x₂²)`; reflection S in `{x₂ = 0}` on `(−x₂,x₁,0)` | curl `(2x₂,−2x₁,0) = −2r e_θ`, `ω_θ = 0 − 2r`; `u(Sx) = (x₂,x₁,0) = −Su(x)` | holds | none |
| §1.6 vortex filaments | circle of radius r₀, Γ > 0; Biot–Savart at the centre | impulse `½Γ∫x×x′ = Γπr₀²e₃`; `e_θ × (−r₀e_r) = r₀e₃`, upward as GS24 p. 2 | holds | none |
| §1.7 Kelvin–Saffman speed | `Γ = 4π`, `r₀ = 1`, `νt = 1`; core width `√(4νt)` | V = 0.8283 / 0.828329; `½(1−γ_E+log 2)` = 0.557966 / 0.557966; `a₃ = tV + Γt/(8πr₀)` rederived | holds | none |
| §2.1 steady Euler flows | `u = (−2y,1)` on the strip; flow past a disc | `(u·∇)u = (−2,0)`; period 4π; strip identity `4π(y₂−y₁)` on both sides; `u_r = (1−r⁻²)cosθ = 0` at r = 1 | holds | none |
| §2.4 locally radial flows | tangent discs; `a = \|r−1\|⁻¹`; `P = −(1−r²)³/6` | `P′ = r(1−r²)² = r a²`; `∫ r²/\|r−1\| dr` diverges; zeros near c₁, c₂ only at the centres | holds | none |
| §2.5 Rayleigh operator | k = 1 on [0,1]; Couette | `‖Δ_k⁻¹‖ = 1/(1+π²)` ≈ 0.0920 / 0.0920; `u″ = 0` gives multiplication by y | holds | none |
| §2.6 inviscid damping | Couette mode 1 with `e^(−y²)`; boosted tanh shear | `ω̂ = √π e^(−η²/4)`; `‖ω₁(t)‖ = (π/2)^(1/4)` = 1.119515 by quadrature; `∂_tv₁ + v·∇v₁ = −cu′ + cu′ = 0` | holds | none |
| §3.1 Sobolev norms on a flat torus | `e^(2πix)` at s = 1; `2πξ = (1,1)`, k = 2 | 40.478 / `1+4π²` = 40.478, library 2; weights 6 / 6 and 9 / 9 against CompressibleEulerEquations §4.1 | holds | none |
| §3.3 Leray–Hopf solutions on a flat torus | decaying mode with `a ⊥ ξ`; scaling by λ | div `∝ ⟨ξ,a⟩ = 0`; `Δu = −4π²\|ξ\|²u = ∂_tu/ν`; every term gains λ³ | holds | none |
| §3.5 anomalous dissipation | `θ_in = H`; Lipschitz u | `‖θ−H‖² + 2κ∫‖∇θ‖² = 2κ∫∫∇θ·∇H` gives `κ∫‖∇θ‖² ≤ κT‖∇H‖²`, as in JS24 Remark 1.2 | holds | none |
| §3.6 Batchelor law | `U = sin y`, `φ₀ = sin x`, N = 1; `\|k\|⁻²` spectrum | Jacobi–Anger `ΣJ_n(t)sin(x−ny)`, projection `J₀(t)²‖φ₀‖²`; `Σ\|k\|⁻² = 2π log N + O(1)` | holds | none |
| §4.1 Rayleigh and Prandtl numbers | units scaled by a, b, c; doubled depth | Ra ↦ `(a/b²)(1/c)c a³/(a⁴/b²) = Ra`; ×8; H = 10 gives 1000 | holds | none |
| §4.3 long-time averages | `sin(log(1+t))` | `∫₀^t₀ = (1+t₀)(sin s₀−cos s₀)/2 + ½`; mean at 10⁵: −0.68186 / −0.681860 | holds | none |
| §4.4 Nusselt number | conduction state at height H; rescaling of §4.2 | Nu = 1/H, Nu_phys = 1; `u′_dT′ − ∂′_dT′ = H(u_dT − ∂_dT)` gives `Nu_H = H⁻¹Nu′` | holds | none |
| §6.3 finite momentum transfer | `b = (1+c)⁻¹` in d = 3; `θ^(−2−2s)`; `θ⁻⁴`; ISV26 power law | `∫(1−c)dc` finite, `∫(1−c)/(2(1+c))dc = ∞`; integrands `θ^(1−2s)`, `θ⁻¹`, `(1−c²)^(−s)` | holds | none |
| §6.8 Landau equation | Maxwellian; φ = \|v\|² symmetrised; Coulomb in d = 3 | `∇log M(v) − ∇log M(w) = −(v−w)/T`; `2(d−1)α\|z\|² − 2(d−1)α\|z\|² = 0`; Δ²\|x\| = −8πδ gives `(8π)⁻¹ a⋆f` | holds | none |
| headline `axisymmetricBiotSavartKernel_eq_legendre` | s = 1, 100, 0.01; parameter misread; s = 0 | 0.393175 / 0.3931751 both sides; 0.00152510 both; 2.389613 both; misread −0.177026 / −0.177026; s = 0 junk 0 vs −2 | holds, s > 0 needed | none |
| headline `neg_laplacian_kelvinStuart` | general ε; ε = 0; ε = ½ at 0 | `FΔF − \|∇F\|² = 1 − ε²`; `−Δ log cosh y = −sech²y`; −1/3 = `−e^(−2 log √3)` | holds | none |
| headline `abs_pairingKernel_le` | φ = v₁v₂ at `v = (1,0)`, `v_* = (−1,0)`; general Taylor bound | `\|v′−v\|² = r²sin²(θ/2)`; bracket `±sinθ(cosθ−1)`; bound `2(1−cosθ) ≥ \|sinθ\|(1−cosθ)` | holds | none |
| headline `sum_fderiv_landauKernel` | `α = r^(−1.3)`, `z = (0.4,−0.7,0.9)`; d = 1 | difference quotient (−0.625548, 1.094709, −1.407483) = formula; with d in place −0.938322; d = 1: 0 = 0 | holds | none |
| §6.1 hard-sphere σ-kernel (Check) | the Check's v, v_*, φ in d = 3 | σ-integral with r/4: 1.837432; ω-integral: 1.837431; r/2 would give 3.6749 | holds | none |
| HardSphereDynamicsAndKineticLimits §9.7 (addition) | `M_{1,0} + M_{2,0}` at the witness; second moment | 0.213632 × 0.477465 = 0.102002 vs 0.317015² = 0.100498; `2(1+3/2) = 5`, dβ gives 14 | holds | none |
| HardSphereDynamicsAndKineticLimits §10.6 (addition) | d = 2 witness; ½-weak form; loss rate | `Δ\|v\|² = 0`, `Δv₁² = −½`, +½ after Θ; ¼-form becomes ½-form under Θ; `∫⟨a,ω⟩₊ = ω_{d−1}\|a\|` | holds | C01 |
| IncompressibleFluids §4.5 (addition) | Lamb–Oseen; change of units a, b | `1−e^(−1/4)` = 0.221199; `UL/ν = 0.035205 Γ/ν`; every NS term gains a/b² | holds | none |
| §6.1 Dependencies paragraph | bare ids after the supplier list | §§1.1–1.3 here are Layer 1; §9.7 and §10.6 do not exist here | readable, misleading | N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CompressibleEulerEquations §§1.2–1.3 | yes | yes: invariance under `(t,x) ↦ (t+a₀, Rx+tw+a′)` | case w = 0, a = 0; Check only |
| 1.1 | IncompressibleFluids §6.1 | yes | yes: planar vorticity, J | |
| 1.2 | IncompressibleFluids §§4.3, 6.2 | yes | yes: Lamb–Oseen vortex, K₂ | |
| 1.2 | CompressibleEulerEquations §1.2 | yes | yes: barotropic system | Check only |
| 1.3 | IncompressibleFluids §6.1 | yes | yes: `ω = curl u` | |
| 1.4 | IncompressibleFluids §6.2 | yes | yes: 3D law for `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²` | §1.4 carries those hypotheses |
| 1.4 | EllipticIntegrals §1.1 | yes | yes: modulus convention, integrability | |
| 1.5 | IncompressibleFluids §6.2 | yes | yes: K₂ | |
| 1.6 | IncompressibleFluids §6.1 | yes | yes | |
| 1.7 | IncompressibleFluids §4.5 | yes (added here) | yes: `Re_Γ = Γ/ν` | |
| 2.1 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2, 6.1 | yes, at its open head | yes: slabs, no-penetration with disc Checks, velocity–pressure form, shears, vorticity functions | |
| 2.1 | IncompressibleFluids §6.1 | yes | yes | |
| 2.2 | IncompressibleFluids §6.1 | yes | yes | |
| 2.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes | yes: periodic plane | |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes | yes: `∂ₜB = curl(v × B)` | Check only |
| 2.3 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 6.1 | yes | yes: strip, steady convention | |
| 2.4 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes | yes: stationary velocity–pressure solutions | |
| 2.4 | IncompressibleFluids §6.1 | yes | yes | |
| 2.5 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.2 | yes | yes: channel, walls, monotone profiles | |
| 2.5 | PDE §4.2 | yes | yes: coercive Dirichlet problem, `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet` | |
| 2.6 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2 | yes | yes | |
| 3.1 | HardSphereDynamicsAndKineticLimits §1.3 | yes | yes: `FlatTorus L`, covolume | |
| 3.1 | CompressibleEulerEquations §4.1 | yes | yes: `Σ_{\|α\|≤k}∫_F\|∂^αu\|²` | Check only |
| 3.2 | IncompressibleFluids §1.1 | yes | yes: weak divergence | |
| 3.2 | DifferentialGeometry 3.5, 12.3, 12.4 | yes (bold items) | yes: `TauCeti.timeDependentFlowOf`, divergence, volume | |
| 3.2 | HardSphereDynamicsAndKineticLimits §§3.4, 8.1 | yes | yes: free flow, `W⁰ ∘ T_{−t}` | Check only |
| 3.3 | IncompressibleFluids §4.1 | yes | yes: weak identity, energy inequality | |
| 3.4 | ClassicalErgodicTheory §3.6 | yes | yes: correlations, Hölder rates | Check only |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1–3.2 | yes | yes: sharp projections, torus version | Check only |
| 3.6 | StochasticCalculus §1.1 | yes | yes: constructed Brownian motion | |
| 4.1 | IncompressibleFluids Conventions | yes | yes: Navier–Stokes, scaling | |
| 4.2 | IncompressibleFluids Conventions | yes | yes | |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3, 2.4 | yes | yes: resolvent problem for every λ, λ = 0 included, with no-slip | |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes | yes: stationary Stokes, bounded Lipschitz domains | comparison |
| 5.1 | GeometricTopology §3.1 | yes | yes: `Diff(M)` of a compact manifold | |
| 5.1 | DifferentialGeometry 12.3, 12.4 | yes | yes: `d(ι_X dV) = (div X) dV` | |
| 5.1 | IncompressibleFluids §6.1 | yes | yes | |
| 5.1 | OptimalTransport §§5.9, 7.4 | yes | yes: polar factorizations | Check only |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2, 9.7, 10.2, 10.6 | yes | yes | §§9.7, 10.6 added here |
| 6.2 | HardSphereDynamicsAndKineticLimits §§9.7, 10.2, 10.3 | yes | yes: initial-value property of mild solutions | |
| 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes | yes: sphere measure | |
| 6.5 | HardSphereDynamicsAndKineticLimits §§3.4, 10.2, 10.3, 10.6 | yes | yes | |
| 6.6 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: μ on pairs, Δ | |
| 6.6 | ExponentialIntegrators §1.1 | yes | yes: `IsEvolutionFamily` | time-reversed family checked |
| 6.6 | WienerChaosAndMalliavinCalculus §1.1 | yes | yes: Gaussian processes, existence | |
| 6.7 | HardSphereDynamicsAndKineticLimits §§2.1, 3.4, 10.2, 10.3, 10.6 | yes | yes | |
| 6.8 | HardSphereDynamicsAndKineticLimits §§9.1, 9.7 | yes | yes | |

- Downstream use: the weak non-cutoff operator ⟨Q(g,f), φ⟩ of §6.1, 7 clauses: measurable B → §6.1; σ-representation → Conventions; dσ → Mathlib `MeasureTheory.Measure.toSphere`; Λ → `halfAngleMoment`; K_φ → `pairingKernel`; φ ∈ W^(2,∞) → Mathlib `fderiv`, `LipschitzWith`; convergence → `abs_pairingKernel_le` with §6.1's integrability. A 13-line trial definition of the pairing and its integrability hypothesis elaborates against `Suggested.lean` with no extra instance argument.
- Downstream use: a weak solution of the space-homogeneous Boltzmann equation (§6.2), 5 clauses: f ≥ 0 measurable in `L^∞(L¹₂)` → Mathlib `MeasureTheory.Lp`; integrability → §6.1's Λ; pairing → §6.1; test class W^(2,∞) → Mathlib; datum f₀ → the statement.
- Downstream use: the Boltzmann–Langevin weak solution of §6.6 (BGSS23 Definition 6.1.1), 6 clauses: background → HardSphereDynamicsAndKineticLimits §10.3 or §6.2; L_t, L_t* → §6.5; U* → ExponentialIntegrators §1.1 (data); μ, Δ → HardSphereDynamicsAndKineticLimits §10.6 and §6.1; C_t → §6.6; Gaussian process → Mathlib `ProbabilityTheory.IsGaussianProcess`, WienerChaosAndMalliavinCalculus §1.1.
- Source locators checked against the text: all of the fifteen sampled targets (GS24, EHSX26, EFRS25, MZ24, CR26, JS24, OttoSeis2011, CM25, ISV26, GuillenSilvestre2025, Villani25), and further ones in Arnold1966 (Sections 9–10, (66)–(67), pp. 340, 344), MW99 (Theorem 1.1, p. 470), BGSS23, HHM25 and LLZ26. All are at the stated number and printed page. The README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.Real.legendreK` and `TauCeti.Real.legendreEc` (`Analysis/SpecialFunctions/EllipticIntegral/Legendre.lean`, modulus convention); `TauCeti.timeDependentFlowOf` (`Geometry/Manifold/Flow/TimeDependent.lean`, initial time first); `TauCeti.UnitAddTorus.MemSobolev` (`Analysis/Sobolev/Torus/Basic.lean`, weight `(1+‖n‖²)^(s/2)`). Searching by object (Kelvin–Stuart, Landau, collision, Nusselt, point vortex, Reynolds) found nothing in the pinned Mathlib or Tau Ceti that states any of the nine declarations.
- Cross-roadmap citations resolved: 47 Needs-line citations into 16 roadmaps (15 on main, FluidInterfacesAndBoundaryLayersDictionary at its open head); all found and covering their use.
- Automatic checks, all passed at this head. The dependency check printed `depcheck: 109 roadmaps, 501 edges, 0 problem(s)`. The section check printed `0 finding(s)`, reading FluidInterfacesAndBoundaryLayersDictionary at its open head. `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else. The one-tactic probe (`rfl`/`simp`/`norm_num`/`fun_prop`/`positivity`) closes none of the four theorems. The elaborated types (`#check @`) match the README statements, and no binder is lost.
- Supplier additions: IncompressibleFluids §4.5 and HardSphereDynamicsAndKineticLimits §§9.7 and 10.6 each sit at the end of their layer, at the supplier's generality, are stated nowhere else (no other open pull request adds those ids), and carry no record line. No list line was added.
- Filed text: 29 sections compared; departures: none. I checked the four `corrected:` rows (§2.4 twice, §3.6, §5.1) against their red-team findings and the mathematics. The citations of PlanePotentialFlowAndLift and IncompressibleFlows are refused by the supplier rules and replaced by sections that state the same objects. The filed rule asking `Suggested.lean` to declare every expressible definition yields to the binding principle on `Suggested.lean`.
- Overlap check: read FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids, HardSphereDynamicsAndKineticLimits, QuasilinearHyperbolicSystems, IncompressibleFlows, HyperbolicSystemsOfConservationLaws, RigidBodyAndTheEulerTop. Nothing is owned twice: the Rayleigh operator and inviscid damping belong to this roadmap, and FluidInterfacesAndBoundaryLayersDictionary only names MZ24 among its consumers. Hard-sphere objects belong to HardSphereDynamicsAndKineticLimits, which this roadmap widens and cites. Compressible MHD belongs to QuasilinearHyperbolicSystems. The periodic notions are shared with IncompressibleFlows, which is never cited (see the human reviewers).

Source independence: 46 passages compared with 16 sources (about 40 sampled locators plus prose in §§1.6, 1.7, 2.4, 3.4, 3.5 and 4.1). No wording is shared beyond forced formulas; the longest common run is five words, "radial solutions with disjoint supports" (EFRS25 line 153). The largest share of locators is GS24, 15 of 105. Contents compared with GS24 (§§1–4): independent, since GS24 supplies §§1.3–1.7 only and in another order.

Research link: §§1.3–1.7 are the notions of Gallay–Šverák 2024 (vortex rings); §§2.2–2.3 those of Liao–Lin–Zhu 2026; §§6.1–6.3 those of Imbert–Silvestre–Villani 2026; §§6.4 and 6.8 those of Guillen–Silvestre 2025; §§6.5–6.7 those of Bodineau–Gallagher–Saint-Raymond–Simonella 2023. This rests on the README's downstream consumers and those sources at their locators.

Scope: mainstream mathematics — PDE definitions stated in refereed work: Gallay–Šverák, Invent. Math. 237 (2024); Liao–Lin–Zhu, Invent. Math. 245 (2026); Imbert–Silvestre–Villani, Invent. Math. 243 (2026), beside Villani's arXiv notes (2025) for the pairing bound; Guillen–Silvestre, Acta Math. 234 (2025); venues from Crossref DOI records; no source by the author.

## Not verifiable

- The venues of HHM25, EHSX26, EFRS25, MZ24, CR26, CM25, BGSS23 and CCSV26 come from the DOIs of the filed text and were not checked at the publisher; only the four sources that carry headline facts were checked, through Crossref. JS24's text says it is published by Duke University Press, but its venue was not checked.
- Villani25 is an OCR extraction, and display (4.11) is garbled. The source issue below rests on the surrounding sentence (the Jacobian and the three-dimensional value), which is legible.

## Source issues

- **Error** in Villani25 at Remarks 4.1, (4.11), printed p. 30: the source says the Jacobian of ω ↦ σ is `(2 sin(θ/2))^(d−2)`, and that with the hemisphere kernel `|z·ω|1_{k·ω<0}` the three-dimensional σ-kernel is `|z|/2`; it should be `2^(d−1) sin(θ/2)^(d−2)` (in d = 2 the map doubles angles), giving `|z|/4`, while `|z|/2` belongs to the ω-kernel over the whole sphere; affects nothing.
- **Misprint** in OttoSeis2011 at §1.2, the definition after (7) (preprint p. 3): the source says the average is taken over a cell of side Λ while the text calls the side L; it should use one letter for the side; affects nothing.

## For the human reviewers

- IncompressibleFlows (open, draft, on the list never to be cited) plans transport and periodic Navier–Stokes theory on `UnitAddTorus d`. README §§3.1–3.3 define Sobolev scales, transport and Leray–Hopf solutions on lattice tori without citing it, as that list requires. The owner of the periodic notions is yours to settle.
