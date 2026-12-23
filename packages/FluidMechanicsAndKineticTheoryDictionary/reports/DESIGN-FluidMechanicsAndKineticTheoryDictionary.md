# DESIGN-FluidMechanicsAndKineticTheoryDictionary: design report

## What the design covers

`design/README.md` (TauCetiRoadmap form) and `design/plan.json` (6 layers, 32 targets, 138 Checks, 3 gaps, all
three planned supplier additions). Every target is a definition with its elementary facts and Checks; no
theorem of a paper is stated.

- Layer 1 (§§1.1–1.7): axisymmetric fields, swirl, axisymmetric flows without swirl, the Stokes stream function
  with the axisymmetric Biot–Savart operator, the point-vortex system, vortex filaments, the Kelvin–Saffman speed.
- Layer 2 (§§2.1–2.6): steady Euler flows (on open sets of ℝⁿ and of periodic slabs, with the planar
  stream-function form), incompressible ideal MHD (classical, planar flux form, weak planar solutions),
  Kelvin–Stuart vortices, locally radial flows, the Rayleigh operator, inviscid damping.
- Layer 3 (§§3.1–3.6): Sobolev norms of every real order on flat tori, transport and advection–diffusion (κ = 0
  also on compact boundaryless Riemannian manifolds), Leray–Hopf solutions on flat tori, exponential mixing (tori
  and compact boundaryless manifolds), anomalous dissipation, the cumulative and shell-by-shell Batchelor laws
  with the white-in-time forced scalar.
- Layer 4 (§§4.1–4.4): Rayleigh and Prandtl numbers, Rayleigh–Bénard convection (finite and infinite Prandtl),
  long-time horizontal averages, the Nusselt number.
- Layer 5 (§5.1): the L² distance on the volume-preserving diffeomorphism group.
- Layer 6 (§§6.1–6.8): collision kernels and the bilinear Boltzmann operator with and without cutoff, the
  space-homogeneous Boltzmann equation (classical and weak), the finite momentum-transfer condition, the Landau
  kernel, the linearized Boltzmann operator, the Boltzmann–Langevin equation, the tilted Boltzmann equation, the
  Landau equation.
- Three supplier additions, written out in full under "Exact supplier contracts": IncompressibleFluids Layer 4
  (Reynolds numbers), HardSphereDynamicsAndKineticLimits Layer 9 (Maxwellians of every mass) and
  HardSphereDynamicsAndKineticLimits Layer 10 (collision increments and the collision measure).

Changes from the triage's proposal (`target.md`, 35 sections): the three units the filed text names as planned
in suppliers ("the Reynolds number unit planned after §4.3" of IncompressibleFluids; "§9.1 Maxwellians and the
widening after it", "§10.2 the collision operator and the collision-increment unit after it" of
HardSphereDynamicsAndKineticLimits) are carried as supplier additions, not as sections of this roadmap, as the
filed text places them and as the gap rule asks for statements belonging to suppliers on main; Layer 6 keeps the
filed order of its definitions (operator, equation, momentum transfer, Landau kernel, linearized, Langevin,
tilted, Landau equation), with the kernels inside the operator section; §2.4 keeps the filed definition of
locally radial fields (the triage replaced it by EFRS25's description, which is now a characterisation of the
continuous case and the papers' case); §§3.2 and 3.4 carry the filed "or a compact manifold" through Tau Ceti's
Sobolev spaces of a square chart partition (the triage narrowed it to tori).

## End goal

The filed "Why it matters for the library" is a census statement and names no end goal; the Summary names none.

## Ownership and overlap

- `roadmaps overlaps FluidMechanicsAndKineticTheoryDictionary`: "No roadmap … on main or in an open roadmap pull
  request" (a new roadmap; nothing to compare).
- `roadmaps grep -i --readme-only` over main and the open pull requests for Kelvin–Stuart, Rayleigh–Bénard,
  Nusselt, point vortex, Stokes stream function, Landau equation/kernel, collision kernel, non-cutoff, inviscid
  damping, Rayleigh operator, Batchelor, anomalous dissipation, passive scalar, magnetohydrodynamic: no owner of
  any of these objects; "inviscid damping" occurs only in FluidInterfacesAndBoundaryLayersDictionary (open, its
  downstream consumers), "Landau" only in TaubesGromov (Ginzburg–Landau), "collision kernel" only in arithmetic
  roadmaps, "magnetohydrodynamic" in QuasilinearHyperbolicSystems §5.3 (compressible MHD, compared in §2.2) and in
  a pin-bump revision of IncompressibleFluids.
- Pinned Tau Ceti, searched by object: circular flows with their pressure (`Orientation.circularFlow`,
  `TauCeti.circularPressure`), the Lamb–Oseen vortex, the Bernoulli lemma for irrotational fields, the
  Biot–Savart kernel and real-order Sobolev spaces on compact manifolds are cited, not restated; no Boltzmann,
  Landau, Rayleigh–Bénard, point-vortex or torus Fourier–Sobolev declaration exists at the pin (hits for
  "Boltzmann"/"Rayleigh" are Boltzmann distributions and Rayleigh quotients). Mathlib's Bessel-potential spaces
  are Euclidean only (`Mathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean`).
- Board packages: `board-packages-index.txt` lists none under review; the related folders
  `BoltzmannGradLimitAndLanford`, `CompressibleEulerEquationsPartII` (board copy), `RigidBodyAndTheEulerTop`
  hold reports only. CompressibleEulerEquationsPartII on main (acoustical geometry, rarefaction waves) has no
  axisymmetric or swirl material.
- No Suggested.lean declaration name is proposed that is a declaration of another roadmap; plan names are under
  `TauCeti.` and `TauCeti.Kinetic.`.

## Notions moved down, proposed Part IIs

None moved down: every supplier is on main except FluidInterfacesAndBoundaryLayersDictionary, an open pull request
earlier in the merge order (line 520). No Part II is proposed. The periodic theory (§§3.1–3.3) is stated here
because IncompressibleFluids' Scope and ownership excludes the periodic setting ("It states nothing periodic"),
so it is no addition there; the roadmap the filed text names for it is not in the merge order and is on the
never-cite list.

## Gaps (planned supplier additions)

| slug | supplier and place | needed by | content |
| --- | --- | --- | --- |
| reynolds-numbers | IncompressibleFluids, end of Layer 4 | 1.7 | Re = UL/ν, Γ/ν; unit-change invariance, Navier–Stokes scaling, Lamb–Oseen value 0.035205 Γ/ν |
| maxwellians-of-every-mass | HardSphereDynamicsAndKineticLimits, end of Layer 9 | 6.1, 6.2, 6.8 | ρM_{β,u}, local Maxwellians, moments, collision invariance; mixture non-example |
| collision-increments | HardSphereDynamicsAndKineticLimits, end of Layer 10 | 6.1, 6.5, 6.6, 6.7 | Δψ for σ_ω, the collision measure of BGSS23 (1.3.6) and its disintegration; weak form of §10.2 |

On Needs lines they are cited in layer form ("HardSphereDynamicsAndKineticLimits Layer 10 (its section on
collision increments)"); the full units are in the README's supplier contracts and in `plan.json` `gaps[].detail`.

## Adversarial pass

Numerical values were computed by pure-Python quadrature and finite differences in the scratch directory.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: stream-function conversion | ψ = log cosh y in both conventions | steady (∂_yψ, −∂_xψ) = (tanh y, 0); time-dependent ∇^⊥(−ψ) = (tanh y, 0) | consistent | witness added |
| Conventions: σ ↔ ω representation | v = (1,0), v_* = (−1,0), σ = (0,1), ω = (1,−1)/√2 | v′ = (0,1) both ways; σ = k̂ − 2⟨k̂,ω⟩ω = (0,1) | consistent | witness added |
| 1.1 axisymmetric fields | x^⊥, x, constant b, e₁, e₃, (−x₂,x₁,0); continuity at centre; R = −I | (u_r,u_θ) = (0,r),(r,0); Rb = −b ≠ b; u(c) = Ru(c) ⇒ 0 | holds | general centre/axis; space axis Check added |
| 1.1 polar div/curl | u = x, u = x^⊥ | div 2, 0; ω 0, 2 | holds | — |
| 1.1 compressible Euler action | CompressibleEulerEquations §1.3 invariance with w = 0, a = 0 | φ(t,x) = (t, Rx) | holds | — |
| 1.2 swirl | x^⊥; ΓK₂; Lamb–Oseen | u_θ = r; Γ/(2πr); (Γ/2πr)(1 − e^(−r²/4νt)); circulation 2πru_θ → Γ | holds | — |
| 1.2 CCSV26 (1.7) | u = x^⊥ | centripetal r⁻¹u_θ² = r, acceleration −x | holds | — |
| 1.3 without swirl | strain (r, −2z); (0,0,r²); reflection S in {x₂ = 0} | r⁻¹∂_r(r²) − 2 = 0; curl = (2x₂,−2x₁,0) = −2re_θ; u(Sx) = −Su(x) | holds | — |
| 1.4 Stokes stream function | U e_z; ψ ↦ divergence | ψ = Ur²/2, operator 0; r⁻¹∂_r(ru_r) + ∂_zu_z = 0 | holds | integrability hypothesis made explicit |
| 1.4 elliptic form of F | s = 0.01, 1, 10, 100 | F = 2.3896130, 0.3931751, 0.0382887, 0.0015251; elliptic side equal to 10⁻¹³ | holds | value at s = 1 pinned |
| 1.4 asymptotics of F | s = 100; s = 0.01 | 1.5251e−3 vs (π/2)e−3 = 1.5708e−3; 2.38961 vs log(8/√s) − 2 = 2.38203 | consistent with O-terms | both ends stated |
| 1.4 F positive decreasing | 81 points s ∈ [10⁻⁴, 10⁴] | all positive, strictly decreasing; proof via cos 2a odd about π/4 | holds | API added |
| 1.5 point vortices | one vortex; pair Γ₁ + Γ₂ ≠ 0; pair Γ₂ = −Γ₁; Hamiltonian derivative | velocity (iΓ/2π)z/|z|² = ΓK₂; ω = (Γ₁+Γ₂)/(2πd²); speed |Γ₁|/(2πd); Γ_jẋ_j = ∂H/∂y_j | holds | — |
| 1.5 HHM25 reduction | Γ = (π,π,−π,−π), conjugate pairs | (i/2π)π = i/2 gives (1.2) | holds | — |
| 1.6 filament | closed C; reversal; circle radius r₀ | ⟨Γδ_C,∇f⟩ = 0; impulse ½Γ∫r₀²e₃dθ = Γπr₀²e₃ | holds | — |
| 1.7 Kelvin–Saffman | Saffman constant; Γ = 4π, r₀ = 1, νt = 1; ∫₀^t V | ½(1 − γ + log 2) = 0.5579658; V = 0.8283286; tV + Γt/(8πr₀) | holds | value Check added |
| 2.1 steady Euler | shear; circular (Tau Ceti identity); flow past disc; e₁ on disc | (u·∇)u = 0; balance by circularPressure; u·ν = (1 − 1/r²)cos θ = 0 at r = 1; u·ν = cos θ ≠ 0 | holds | — |
| 2.1 stream-function equivalence | periodic strip, u = (−2y, 1) (locally ∇^⊥(x − y²)) | {ψ,Δψ} = 0, ∮Δψ∂_xψ dx = −4π, (u·∇)u = (−2,0) not a periodic gradient | filed form needs single-valued ψ / boundary carrying cycles / bounded u on the strip | hypotheses stated (connected planar domain with C¹ boundary, channel, strip with bounded u); non-example Check |
| 2.1 strip lemma | (y₂ − y₁)P = ∮u₁u₂(y₁) − ∮u₁u₂(y₂) | bounded u ⇒ P = 0; example: P = −4π, R(y) = −4πy linear | holds | route stated |
| 2.2 MHD planar form | u = (ψ_y,−ψ_x), B = (φ_y,−φ_x) | u·∇φ = −{ψ,φ}; curl((B·∇)B) = {J,φ}; static: {g(φ),φ} = 0 | holds | weak form written out |
| 2.2 compressible induction | div u = div B = 0 | curl(u × B) = (B·∇)u − (u·∇)B | holds | — |
| 2.3 Kelvin–Stuart | ε = 0; ε = 1/2 at 0; |y| → ∞; velocity bound | FΔF − |∇F|² = 1 − ε²; ψ = log √3 = 0.549306, −Δψ = −1/3 = −e^(−2ψ); ψ − |y| → log(1/(2√(1−ε²))) | holds | "sup norm 1" rejected: |u|² > 1 at x = π for y > log(1/ε); stated bounded with denominator ≥ 1 − ε |
| 2.4 locally radial | two discs; shear; square cut-off; continuity | pressure −(1 − r²)³/6, P′ = r(1 − r²)²; (U,0)·(x − c) = U(x₁ − c₁) ≠ 0; normal jump ∓x₂ on square edge | filed definition kept; discontinuous fields need not be divergence-free | characterisation of the continuous case and non-example added |
| 2.4 radial weak solution | a = 1/r; ∫ r³a² finite | P = log r ∈ L¹_loc; ∫₀¹ r∫_r¹ s a² = ½∫ s³a² | holds | integrability hypothesis stated |
| 2.5 Rayleigh operator | Couette; k = 1 on [0,1]; linearisation | R = y·; ‖Δ_k⁻¹‖ = 1/(1 + π²) = 0.0920 ≤ 1; ∂_tω_k + ik(uω_k − u″ψ_k) = 0 | holds | exact norm Check added |
| 2.6 inviscid damping | ω₁(0,y) = e^(−y²) | ω̂₁(0,η) = √π e^(−η²/4); ‖ω₁(t)‖ = (π/2)^(1/4) constant; vertical velocity → 0 | holds | — |
| 2.6 Kelvin–Stuart obstruction | ε small | ψ_ε − ψ₀ = ε cos x/cosh y + O(ε²) | holds | — |
| 3.1 torus Sobolev | e^(2πix) on ℝ/ℤ; d = 2, k = 2, 2πξ = (1,1) | H¹ norm² 1 + 4π² = 40.478 vs 2 for Mathlib's Euclidean weight; multi-index weight 6 vs 9 | conventions pinned; equal to CompressibleEulerEquations §4.1 at k ≤ 1 only | Checks added |
| 3.2 transport | constant c; shear; u = 0 heat | φ₀(· − tc) vs wrong φ₀(· + tc); φ₀(x − tU(y), y); e^(−4π²κ|ξ|²t) | holds | manifold case added |
| 3.2 energy identity | θ ∈ L^∞ ∩ L²H¹, u ∈ L² | ∫u·∇(θ²) = 0 by density in H¹ | holds | route stated |
| 3.3 Leray–Hopf on torus | decaying mode a ⊥ ξ; constant test fields; 2½-dimensional | (u·∇)u = 0, Δu = −4π²|ξ|²u; d/dt∫u = ∫f; third component advection–diffusion with κ = ν | holds | force (F₁,F₂,0) stated |
| 3.4 mixing | shear; L² conservation; universal s′ = 0; interpolation | sin(2πy) stationary; unitarity ⇒ ‖φ_t‖_{H^(−s)} = ‖e‖_{H^(−s)} at each t; rate γs/s₁ | holds | s′ ≥ 0 (filed s′ > 0 included); manifold case through Tau Ceti |
| 3.5 anomalous dissipation | u = 0; Lipschitz u; u = ∇^⊥H, θ_in = H | κT‖∇θ_in‖²; κTe^(2LT)‖∇θ_in‖²; κT‖∇H‖² | all → 0 | H¹ datum stated in Checks |
| 3.6 Batchelor | |k|⁻² spectrum; dyadic field; cube vs ball; u = 0 forced | Σ|k|⁻² = 2π log N + O(1); shells empty; log(√dN) ≤ 2 log N; E‖Π_Nφ_t‖² = ‖Π_Nφ₀‖² + t‖g‖² → ∞ | holds | forced scalar defined; CR26's constant dependence not restated (OCR loses the exponent of ‖g‖) |
| 4.1 Ra, Pr | units; nondimensionalisation; d ↦ 2d | Ra invariant under (a,b,c); Pr⁻¹(∂u + u·∇u) + ∇p − Δu = Ra T e_d; ×8; H = 10 ↔ 1000 | holds | — |
| 4.2 RB convection | conduction; height-H rescaling | ∇p = Ra(1 − x_d)e_d; factors H³ and H² | holds | dimension d ≥ 2 |
| 4.3 long-time average | sin(log(1 + t)) at t₀ = 10³, 10⁵, 10⁷ | means −0.1121, −0.68186, 0.25917 vs (sin s₀ − cos s₀)/2; limsup √2/2 | holds | — |
| 4.4 Nusselt | conduction unit/H; rescaling | 1; 1/H, Nu_phys = 1; u′_dT′ − ∂′_dT′ = H(u_dT − ∂_dT) | holds | — |
| 5.1 L² distance | circle rotation; reflection; unit disc R_π; right invariance | |a|√(2π); +∞; √(2π) = 2.507 ≤ d ≤ π√(π/2) = 3.937 | holds | filed circle Check completed; disc Check and polar-factorization Check added |
| 6.1 σ-kernel of hard spheres | d = 3 and d = 2, v = (0.3,−0.2,0.5), v_* = (−0.4,0.6,0.1), φ = e^(−|·−a|²) | ω-integral 1.8374354 vs σ-integral 1.8374356 (d = 3); 1.3921807 both (d = 2) | constant r sin(θ/2)^(3−d)/2^(d−1) confirmed | filed "proportional to |v − v_*|" made exact |
| 6.1 level-set average | θ = 0.7, d = 3 | mean of v′ − v = (−0.082305, 0.094063, −0.047032) = −sin²(θ/2)(v − v_*) | holds | — |
| 6.1 conservation Check | φ = v_i, |v|² ∉ W^(2,∞) | weighted integrability needed | filed Check unprovable as stated | test class widened to C² with bounded Hessian, cutoff version with weights |
| 6.1 dimension 1 | S⁰ = {±k̂} | post-collisional pairs (v,v_*), (v_*,v) ⇒ Q(f,f) = 0; bilinear Q(g,f) ≠ 0 | quadratic only | Check states Q(f,f) |
| 6.2 Maxwellian stationary | Λ ≤ C(r^(−a) + r^m) | ∫₀(r + r²)r^(d−1−a) dr finite iff a < d + 1; log-divergent at a = d + 1 | filed "Λ polynomial" needs the condition at 0 | hypothesis added |
| 6.2 converse "weak need not be Gaussian-bounded" | — | needs an existence theorem | not a Check | dropped (see Filed text) |
| 6.3 momentum transfer | θ^(−2−2s), d = 3; Rutherford; b = (1 + c)⁻¹; inverse power laws | θ^(1−2s); θ^(−1); ∫(1 − c)dc < ∞ but ∫(1 − c)/(2(1 + c)) = ∞; (1 − c²)^(−s) | holds; condition strictly weaker than Λ < ∞ | relation to Λ and non-example added |
| 6.4 Landau kernel | α = r^(−1.3), z = (0.4,−0.7,0.9) | b = (−0.6255480, 1.0947090, −1.4074830) by differences = −2α(|z|)z | holds | d ≥ 2 general; d = 3 values kept |
| 6.5 linearized | M background; collision invariants; duality; d = 1 | 2Q(M,M) = 0; Δψ = 0; K_ψ(v,v_*) + K_ψ(v_*,v) = ∫BΔψ; polarisation of Q(f,f) ≡ 0 | holds | — |
| 6.6 Boltzmann–Langevin | C_r = 0; PSD; t = s = 0 | quadratic form C₀(Σ…) + ∫C_r(Σ_{t_i≥r}…) ≥ 0 | holds | evolution family as data, time-reversed adjoint family an ExponentialIntegrators §1.1 family |
| 6.7 tilted | p = 0; p invariant; d = 1 | Δp = 0 in the last two | holds | — |
| 6.8 Landau equation | Maxwellians; moments; Coulomb d = 3 | bracket ∝ (v − w) killed by a; 2 tr a + 2b·z = 0; div b = −8πδ ⇒ Q_L = (a⋆f):∇²f + 8πf² | holds; normalisation of GuillenSilvestre2025's "simple formula" pinned (time change 8π) | Check added |
| Addition: Reynolds numbers | unit change (a, b); λ-scaling; Lamb–Oseen | every NS term × a/b²; Re, Γ/ν invariant; (1 − e^(−1/4))/(2π) = 0.0352049 | holds | — |
| Addition: Maxwellians of every mass | d = 1, ρ = 2; mixture M_{1,0} + M_{2,0}, v = (1,0), w = 0, ω = (1,1)/√2 | 0.7978846; products 0.1020018 before, 0.1004983 after | holds; mixture not invariant | — |
| Addition: collision increments | invariants; Θ; d = 1; §10.2 weak form | ¼∫∫∫(g′g′_* − gg_*)(ψ + ψ_* − ψ′ − ψ′_*) = ½∫∫∫gg_*Δψ | holds | sign convention of BGSS23 (1.2.2) vs (1.3.6) reconciled (ω ↦ −ω) |

## Sources

All 16 entries of `sources.toml` were already recorded (certified, legal places); only their `cited_for` lists
changed, to the final numbering. Locators were checked against the worker's extractions:

| Locator | Witness |
| --- | --- |
| GS24 (1.3), (1.4)–(1.5), Theorem 1.1 and a(t), (2.1)–(2.7), Re = Γ/ν | GS24 lines 37–45, 57–93, 101–127, 355–407, 104 |
| CCSV26 §1.1, (1.4)–(1.7), footnote 4 | CCSV26 lines 70–121, 107 |
| HHM25 (1.2), §2 (2.1) | HHM25 lines 112–117, 516–520 |
| EHSX26 (1.1)–(1.4) | EHSX26 lines 45–92 |
| LLZ26 (1.2)–(1.6) | LLZ26 lines 95–132 |
| EFRS25 p. 4, locally radial | EFRS25 lines 136–154 |
| MZ24 (1.1), hypothesis 3, R_{u,k} | MZ24 lines 14–25, 60, 284 |
| CR26 Theorem 1.2, remark, Corollaries 1.3–1.4 | CR26 lines 31–37, 43–71, 97–102 |
| JS24 (ADV-DIFF), (E), (AD), Remark 1.2, (1.2), Theorem 1.5 | JS24 lines 48–110, 223–258 |
| OttoSeis2011 (1)–(4), (7), H = Ra^(1/3) | OttoSeis2011 lines 37–56, 117–140 |
| CM25 (1)–(6), Definition 1.1, Corollary 1.3 | CM25 lines 34–76 |
| ISV26 (1.1), kernels, (1.2) | ISV26 lines 35–68 |
| BGSS23 (1.2.1)–(1.2.3), (1.3.3)–(1.3.7), (1.4.6)–(1.4.7), Definition 6.1.1 | BGSS23 lines 291–312, 407–442, 588–609, 3451–3507 |
| GuillenSilvestre2025 (1.1)–(1.2), Theorems 1.1–1.2 | GuillenSilvestre2025 lines 13–33, 42–75 |
| Villani25 (4.12), (5.9)–(5.13), (23.5) | Villani25 lines 1020–1034, 1238–1265, 3715–3732 (triage witnesses) |
| Arnold1966 (66)–(67) | Arnold1966 lines 639–656 (triage witness) |

Classical works the papers cite for facts they did not originate, which the sources service could not fetch
from a legal place ("no legal source found"; no manifest entry was recorded, and none is cited): H. Lamb,
*Hydrodynamics*, 6th ed. (1932), §§161, 163 (GS24's citation for the axisymmetric Biot–Savart formula (2.4) and
Kelvin's ring constant); P. G. Saffman, *The velocity of viscous vortex rings*, Stud. Appl. Math. 49 (1970)
(GS24's citation for the constant of the Kelvin–Saffman formula); J. T. Stuart, *On finite amplitude
oscillations in laminar mixing layers*, J. Fluid Mech. 29 (1967) (LLZ26's citation for the cat's-eye
solutions); G. K. Batchelor, *Small-scale variation of convected quantities like temperature in turbulent
fluid, Part 1*, J. Fluid Mech. 5 (1959) (CR26's citation for Batchelor's law). These facts keep their paper
citations (GS24, LLZ26, CR26). The general N-vortex system is stated by HHM25 only in its four-vortex form and
cites no source for the general system; the README cites HHM25 (1.1)–(1.4) and §2. The Boltzmann and Landau
kernels, the σ-representation and the weak non-cutoff formulation are cited to Villani25, Villani's own lecture
notes. No `needs-references.toml` was written: no text the design needs is missing.

## Checks run

Dependency check (`gate --candidate`), section check (`gate --sections`) and `roadmaps resolve` on the final
README, recorded below. Worker scans (`gates.scan_dropped_names`, `scan_latex`, `scan_long_fences`,
`scan_pr_numbers`, `scan_private_paths`, `scan_process_residue`, `scan_tex_residue`, `scan_layer_ids`,
`scan_target_ids`, `readme_identifiers_missing`): 0 hits each. `lanes.design.validate_plan`: no problems;
`design_summary`: "6 layers, 32 targets, 138 tests, 3 gaps (3 for suppliers)". `gates.manifest_text_problems` on
`sources.toml`: none. Library names: this brief gives no Lean command, so every backticked Mathlib and Tau Ceti
name of the README was checked by grep for their declarations and namespaces in the pinned sources (all
found; `AddCircle.fourierCoeff` is in namespace `AddCircle`, `TauCeti.Diff` is an `abbrev` in namespace
`TauCeti`).

Dependency check output:

    candidate: FluidMechanicsAndKineticTheoryDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 87 roadmaps, 352 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against b2e227ffbbd8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere (an earlier lead, a source key read as
a roadmap before a section sign, was reworded to "Section"). Ownership against open pull requests was checked
with the brief's `roadmaps grep` tool over all open heads.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Layer 1: Axisymmetric flow | §1.1 | reworded: centre or axis arbitrary (filed: origin / fixed axis); Checks 1–4 carried, Check 4 cited: CompressibleEulerEquations §1.3 |
| Layer 1: Swirl velocity | §1.2 | same; Checks carried |
| Layer 1: Axisymmetric flow without swirl | §1.3 | same; Checks carried |
| Layer 1: Stokes stream function | §1.4 | reworded: "decaying vorticity" made a stated integrability condition; elliptic-integral form a Check; filed Needs EllipticIntegrals carried as EllipticIntegrals §1.1 |
| Layer 1: Point-vortex system | §1.5 | same; the filed citation of PlanePotentialFlowAndLift (pr 4677, the point vortex as a complex potential) is refused (the pull request is closed, the roadmap is in no merge order and not on main); the point-vortex velocity it was cited for is cited: IncompressibleFluids §6.2 and Tau Ceti `Orientation.biotSavartKernel` |
| Layer 1: Vortex filament | §1.6 | same |
| Layer 1: Kelvin–Saffman vortex-ring speed | §1.7 | same; the filed "Reynolds number (IncompressibleFluids, planned after §4.3)" is carried as the supplier addition IncompressibleFluids Layer 4 (Reynolds numbers) |
| Layer 2: Steady Euler flow | §2.1 | reworded: posed also on periodic slabs (the filed Kelvin–Stuart Check needs the strip); the stream-function equivalence carried for connected planar domains (C¹ boundary implicit in u·ν) and extended to the channel and the bounded strip; filed FluidInterfacesAndBoundaryLayers names cited: FluidInterfacesAndBoundaryLayersDictionary §§1.2, 6.1; the filed PlanePotentialFlowAndLift §§1.2, 2.1 refused (as above), the flow past a disc cited from FluidInterfacesAndBoundaryLayersDictionary §1.2 |
| Layer 2: Ideal magnetohydrodynamics equations | §2.2 | reworded: the weak form of the planar equations written out; class of solutions a parameter as filed |
| Layer 2: Kelvin–Stuart vortex | §2.3 | same |
| Layer 2: Locally radial flow | §2.4 | same (filed definition kept); EFRS25's patching description added as the papers' case and as the characterisation of continuous fields; the filed Layer 12 citation of the periodic-flows roadmap refused (that roadmap is on the never-cite list and not in the merge order), replaced by FluidInterfacesAndBoundaryLayersDictionary §2.1's distributional solutions, which the filed text's "Builds on" also names (via the proposed FluidInterfacesAndBoundaryLayers units) |
| Layer 2: Rayleigh operator | §2.5 | reworded: real k ≠ 0 and complex L² (filed: k ≠ 0 implicit); PDE (Dirichlet problem on an interval) cited: PDE §4.2 |
| Layer 2: Inviscid damping | §2.6 | reworded: posed for velocity–pressure solutions of FluidInterfacesAndBoundaryLayersDictionary §2.1 (the filed Layer 8 citation of the periodic-flows roadmap refused, as above); MZ24's rates an example as filed |
| Layer 3: Exponential mixing of a passive scalar | §3.4 (with §§3.1–3.2) | reworded: s′ ≥ 0 (the filed s′ > 0 included); "𝕋^d or a compact manifold" carried as flat tori and compact boundaryless Riemannian manifolds (Tau Ceti square-chart Sobolev spaces); the filed Layer 3 citation of the periodic-flows roadmap refused, transport stated in §3.2; "Mathlib Bessel-potential Sobolev spaces" are Euclidean, so §3.1 defines the torus scale and compares the weights |
| Layer 3: Anomalous dissipation | §3.5 (with §§3.2–3.3) | same; the filed Layers 3, 4 and 7 of the periodic-flows roadmap refused, the torus notions stated in §§3.2–3.3; IncompressibleFluids Layer 4 cited as IncompressibleFluids §4.1 |
| Layer 3: Batchelor spectrum | §3.6 | reworded: stated for any L²₀-valued process and every d; the papers' forced scalar defined; HilbertTransformAndLittlewoodPaleyTheory §3.1 and StochasticCalculus carried (§§3.1–3.2 and §1.1) and Exponential mixing (§3.4) on the Needs line |
| Layer 3: Rayleigh number | §4.1 | same (moved to Layer 4 with the other convection notions) |
| Layer 3: Rayleigh–Bénard convection | §4.2 | reworded: dimension d ≥ 2 (filed d = 3) and general lattice; filed case kept; EllipticSystemsAndElasticity Layer 10 cited as §10.1 |
| Layer 3: Long-time horizontal average | §4.3 | same |
| Layer 3: Nusselt number | §4.4 | same |
| Layer 4: L² distance on the volume-preserving diffeomorphism group | §5.1 | same; filed Check 2 completed (distance values); the filed Layer 3 item 2 of the periodic-flows roadmap refused, the divergence-free Check routed through DifferentialGeometry 12.4; OptimalTransport §5.9, §7.4 (filed "Builds on") carried as a Check |
| Layer 5: Boltzmann collision operator | §6.1 | same; Check 2 corrected (test class, weights); Check 3 made exact (σ-kernel constant); "10.2" read as HardSphereDynamicsAndKineticLimits §10.2 |
| Layer 5: Boltzmann equation | §6.2 | same; Check 1 corrected (integrability at r = 0); Check 3's last sentence ("The converse fails: a weak solution need not be Gaussian-bounded") not carried as a Check: it asks for a solution only an existence theorem supplies |
| Layer 5: Finite momentum-transfer condition | §6.3 | same |
| Layer 5: Landau collision kernel | §6.4 | reworded: ℝ^d, d ≥ 2, with the filed ℝ³ case and its values (rank 2, trace 2α|z|²) |
| Layer 5: Linearized Boltzmann operator | §6.5 | same; the filed "Collision increment" Need carried as the supplier addition HardSphereDynamicsAndKineticLimits Layer 10 |
| Layer 5: Boltzmann–Langevin equation | §6.6 | same; evolution family data (ExponentialIntegrators §1.1), Gaussian noise (WienerChaosAndMalliavinCalculus §1.1) |
| Layer 5: Tilted Boltzmann equation | §6.7 | same |
| Layer 5: Landau equation | §6.8 | reworded: ℝ^d, d ≥ 2, with the filed ℝ³ and Coulomb case; HardSphereDynamicsAndKineticLimits §9.1 carried, with its addition (Maxwellians of every mass) |
| Builds on: "§9.1 Maxwellians and the widening after it" | HardSphereDynamicsAndKineticLimits Layer 9 addition | carried as a supplier addition |
| Builds on: "§10.2 … the collision-increment unit after it" | HardSphereDynamicsAndKineticLimits Layer 10 addition | carried as a supplier addition |
| Builds on: GeometricTopology §3.1; DifferentialGeometry Layer 3, 12.4; CompressibleEulerEquations §1.2–§1.3; ClassicalErgodicTheory §3.6; ExponentialIntegrators; WienerChaosAndMalliavinCalculus; Mathlib (spheres, Bochner, matrices) | §§1.1, 3.2, 3.4, 5.1, 6.x | cited as filed |
| Rules for this roadmap | whole design | carried: one place per notion, no gaps (three units as supplier additions), one numbered section per definition with its Needs line; Suggested.lean is the package's |

## Beyond the filed text

- The torus Sobolev scale (§3.1), the transport/advection–diffusion and Leray–Hopf notions on tori (§§3.2–3.3), and
  the white-in-time forced scalar (§3.6): needed by the filed definitions, owned nowhere at the generality needed.
- The three supplier additions written out as units.
- Checks added beyond the filed ones (each marked as new in the adversarial table): the polar div/curl formulas,
  the elliptic form and asymptotics of F, the HHM25 reduction, the Kelvin–Saffman value, the strip non-example
  for the stream-function form, the square non-example and continuity characterisation for locally radial fields,
  the exact norm of Δ_k⁻¹, the torus Sobolev weight comparisons, the cube-projection and no-mixing Checks of the
  Batchelor law, the disc and polar-factorization Checks of §5.1, the level-set average, the dimension-1
  degeneracy, the Λ versus momentum-transfer comparison, the Landau divergence b and the Coulomb normalisation.
- Generality: centres and axes arbitrary (§1.1), Rayleigh–Bénard in every d ≥ 2, Landau kernel and equation and
  Batchelor law in every d, compact boundaryless manifolds for transport and mixing.
- No statement about the literature is made beyond the sources read.

## Doubts about the filed text

- Steady Euler flow, "for C³ ψ on a connected domain, the definition is equivalent to {ψ, Δψ} = 0 with ψ constant
  on each boundary component": true for connected planar domains whose boundary is a C¹ curve system (every
  cycle is then carried by boundary components) with single-valued ψ, which is how it is carried; it fails on the
  periodic strip for unbounded u, and for multivalued stream functions (non-example u = (−2y, 1)).
- Locally radial flow with arbitrary connected open U_k: a discontinuous field of this form need not be
  divergence-free (x^⊥ on a square), so it is not in general a stationary solution; the definition is carried as
  filed, the papers' case (stationary weak solutions) being stated beside it.
- Boltzmann collision operator Check 2: v_i and |v|² are not in W^(2,∞); carried with the test class widened
  (corrected wording in the Check).
- Boltzmann equation Check 1 ("when Λ grows at most polynomially") needs integrability of (r + r²)Λ(r)r^(d−1) at 0;
  Check 3's "converse fails" asks for an existence theorem and is not a Check here.
- Exponential mixing, "s, s′ > 0": CR26 Theorem 1.2 has L² data (s′ = 0), so the range is widened to s′ ≥ 0;
  universal mixing with s′ = 0 is impossible (Check).
- Kelvin–Stuart: nothing doubted; the velocity is bounded but its sup norm exceeds 1 for ε > 0.
- Batchelor spectrum: CR26 Corollary 1.4's constants are printed in the extraction as multiples of ‖g‖_{L²}; since
  E‖Π_Nφ_t‖² is quadratic in g the intended factor is presumably ‖g‖²; the README states no dependence on g.
- The filed "Builds on" names three units "planned" in IncompressibleFluids and HardSphereDynamicsAndKineticLimits
  that exist on no branch; they are carried as supplier additions.

## Suspicious text

None: no fetched text, issue or file asked for any action.
