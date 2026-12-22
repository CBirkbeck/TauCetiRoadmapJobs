Verdict: design
Name: FluidMechanicsAndKineticTheoryDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap for five corners of fluid mechanics and kinetic theory that no roadmap on main
or in an open pull request defines: axisymmetric flows, point vortices and vortex rings; steady Euler
flows, planar ideal magnetohydrodynamics and the stability vocabulary of shear flows; passive
scalars, mixing and dissipation on flat tori, and Rayleigh–Bénard convection; the L² geometry of the
group of volume-preserving diffeomorphisms; and collisional kinetic equations beyond the hard-sphere
operator (general collision kernels, the Landau equation, linearization, fluctuations and tilting).
It states definitions, each at the generality the research papers that use them need, and with each
a few Checks (a computed value, a degenerate case, agreement with an existing roadmap's narrower
notion, a non-example). It states no theorem of a paper: no existence, stability,
desingularisation, classification, damping, mixing, Nusselt-bound, Shnirelman, Brenier, Cauchy,
H-theorem, fluctuation or large-deviation result, and no statement whose proof is a research result.
Where a notion is meaningful only through a theorem (an evolution family of the linearized
operator, a Gaussian process with a prescribed covariance), the definition takes the object as data
and does not presuppose the theorem.

IncompressibleFluids' "Scope and ownership" names as outside it: the periodic setting; coupled
systems (Boussinesq, magnetohydrodynamics); stochastic forcing; vortex patches and sheets; and "the
geometric formulation of the Euler equations on the group of volume-preserving diffeomorphisms".
FluidInterfacesAndBoundaryLayersDictionary (open PR #6530, in the merge order) took the walls,
interfaces and boundary layers. This roadmap takes the rest of what the filed text asks for.

**What it owns** (35 sections in six layers, one numbered section per notion with its own *Needs*
line, so that a consumer can cite it alone; the list and its order are under Final targets):

- axisymmetric fields in the plane and about an axis in space, the swirl velocity, axisymmetric
  flows without swirl, the Stokes stream function with the axisymmetric Biot–Savart kernel, the
  point-vortex system, vortex filaments, Reynolds numbers, and the Kelvin–Saffman speed;
- classical steady Euler flows on open sets of ℝⁿ and of periodic slabs, the incompressible ideal
  MHD equations with their planar flux-function form, Kelvin–Stuart vortices, locally radial flows,
  the Rayleigh operator of a shear profile, and inviscid damping;
- Sobolev norms of every real order on a flat torus, transport and advection–diffusion of passive
  scalars on a flat torus, Leray–Hopf solutions on a flat torus, exponential mixing, anomalous
  dissipation and the cumulative Batchelor law;
- the Rayleigh and Prandtl numbers, Rayleigh–Bénard convection (finite and infinite Prandtl
  number), long-time horizontal averages and the Nusselt number;
- the L² (Arnold) distance on the group of volume-preserving diffeomorphisms of a compact Riemannian
  manifold;
- Maxwellians of every mass, temperature and mean velocity; collision kernels in the
  σ-representation with Grad's cutoff, the non-cutoff integrability and the finite momentum-transfer
  condition; collision increments and collision measures; the bilinear Boltzmann collision operator
  for a general kernel; the space-homogeneous Boltzmann equation (classical and weak solutions); the
  linearized Boltzmann operator; the Boltzmann–Langevin and tilted Boltzmann equations; the Landau
  collision kernel and the Landau equation.

**Boundaries with other roadmaps** (cited by section, never restated):

- IncompressibleFluids (main) owns, on a whole Euclidean space `E`, weak divergence and solenoidal
  fields (§1.1), Leray–Hopf weak solutions (§4.1), the two-dimensional theory with the Lamb–Oseen
  vortex as a Check (§4.3), classical Euler solutions, vorticity with its planar identification, flow
  maps with `det ∇X = 1` (§6.1), the Biot–Savart law with the kernel `K₂(x) = x^⊥/(2π|x|²)` (§6.2)
  and planar Yudovich solutions (§6.5). Tau Ceti carries `Orientation.biotSavartKernel`,
  `Orientation.scalarVorticity`, `TauCeti.IsSolenoidalOn`, `TauCeti.IsEulerHsSolution`. §3.3 here
  widens §4.1 to flat tori and recovers it in a Check; no other section restates these notions.
- FluidInterfacesAndBoundaryLayersDictionary (open PR #6530, head 892af34, earlier in the merge
  order) owns periodic slabs and the periodic channel (§1.1), the no-penetration condition and the
  flow past a disc as a Check (§1.2), distributional Euler solutions on open sets, on domains with
  walls and on periodic slabs, with stationary solutions (§2.1), shear flows with their monotonicity
  predicates (§2.2), Yudovich solutions on planar domains and the channel (§2.3) and vorticity
  functions in the steady convention (§6.1). Its own Downstream consumers name "inviscid damping near
  monotone shears (MZ24, Theorem 1.1)" as a consumer of its §2.2; the Rayleigh operator and inviscid
  damping are stated here, on its shear flows.
- HardSphereDynamicsAndKineticLimits (main) owns elastic scattering and the pre/post-collisional
  change of variables (§2.1–§2.2), free transport (§3.4), Maxwellians `M_{β,u}` as probability
  densities (§9.1), the hard-sphere collision operator `Q(g, g)` in the ω-representation (§10.2) and
  mild solutions of the inhomogeneous hard-sphere Boltzmann equation (§10.3). Layer 6 here widens
  §9.1 (mass), §10.2 (general kernels, bilinear, non-cutoff) and recovers each in a Check; it does not
  restate §10.3, which stays the inhomogeneous solution concept of the hard-sphere sections §6.6–§6.8.
- QuasilinearHyperbolicSystems (main) §5.3 owns the compressible ideal MHD system for
  `(ρ, v, B, S)`. The incompressible ideal MHD system with total pressure (§2.2 here) is a different
  system, not a special case of it; §2.2 records the shared induction law as a Check.
- CompressibleEulerEquations (main) owns the barotropic and full Euler systems with their invariance
  under linear isometries (§1.2–§1.3) and integer-order Sobolev spaces `Hᵏ_Λ` on partially periodic
  carriers (§4.1). §1.1 here consumes the invariance; §3.1 here agrees with §4.1 at integer order on
  a full lattice (a Check) and adds every real order, negative ones included.
- ClassicalErgodicTheory (main) §3.6 owns correlations and exponential mixing of measure-preserving
  flows for Hölder observables (`IsExponentiallyMixing`). §3.4 here is the Sobolev-norm notion for
  scalars transported by a time-dependent, possibly random, velocity field, and compares the two in
  a Check.
- EllipticIntegrals (main) owns the complete Legendre integrals `TauCeti.Real.legendreK`,
  `TauCeti.Real.legendreEc` with the modulus convention; §1.4 expresses the axisymmetric Biot–Savart
  kernel through them.
- DifferentialGeometry (main) owns time-dependent flows (3.5), divergence (12.3) and the Riemannian
  volume (12.4); GeometricTopology (main) §3.1 owns the topological group `Diff(M)`. §5.1 consumes
  both. OptimalTransport (main) §5.9 and §7.4 own Brenier's and McCann's polar factorizations;
  Brenier's and Shnirelman's theorems on the L² distance are not stated here and are a consumer's.
- PDE (main) §4.2 (D17) owns the weak Dirichlet problem for coercive forms, used for `Δ_k⁻¹` on an
  interval in §2.5. ExponentialIntegrators (main) Layer 1 owns evolution families;
  WienerChaosAndMalliavinCalculus (main) Layer 1 owns isonormal Gaussian processes; §6.7 consumes
  both.
- Not suppliers, though the filed text names them: PlanePotentialFlowAndLift (PR #4677) was closed
  unmerged on 2026-12-17, so its point vortex and steady potential flows are replaced by
  IncompressibleFluids §6.2 and FluidInterfacesAndBoundaryLayersDictionary §1.2. IncompressibleFlows
  (draft PR #237) is not in the merge order; its Layers 3, 4, 7, 8 and 12 are replaced by
  FluidInterfacesAndBoundaryLayersDictionary §2.1 and §2.3, IncompressibleFluids §4.1 and §6.1,
  DifferentialGeometry 3.5 and the new §3.1–§3.3 here. HilbertTransformAndLittlewoodPaleyTheory §3.1
  states sharp projections onto dyadic rectangles of ℝᵈ, not the ball projections on a torus that
  §3.6 uses, which are finite Fourier sums (Mathlib `UnitAddTorus.mFourierCoeff`).

**Generality decisions** (the filed wording is narrower, inconsistent or points at notions that do not
exist; the design follows these):

1. *Three "planned" units exist nowhere.* The filed text cites "the Reynolds number unit planned after
   §4.3" of IncompressibleFluids, "the collision-increment unit after" HardSphereDynamicsAndKineticLimits
   §10.2 and "the widening after" its §9.1. None exists on main, in an open pull request (`roadmaps grep`
   finds "collision increment" nowhere) or on the board. Under the filed rule "No gaps", each becomes a
   section here: Reynolds numbers (§1.7), Maxwellians of every mass (§6.1), collision increments and
   collision measures (§6.3).
2. *Periodic and torus notions are unowned.* IncompressibleFluids excludes the periodic setting and
   IncompressibleFlows is not a supplier, so Layer 3 states on a flat torus `ℝᵈ/Λ` the three notions its
   definitions rest on: Sobolev norms of every real order by Fourier coefficients (§3.1; PDE owns `H⁻¹`
   only on bounded open sets and CompressibleEulerEquations §4.1 only integer orders), transport and
   advection–diffusion solutions (§3.2) and Leray–Hopf solutions (§3.3). The filed "𝕋^d or a compact
   manifold" is narrowed to flat tori: every listed paper works on a torus, and Sobolev spaces of a
   compact Riemannian manifold for passive scalars are owned by no supplier; the definition reads the
   same there and is left to a consumer.
3. *Steady Euler flows on periodic slabs.* Kelvin–Stuart vortices live on the periodic strip
   `(ℝ/2πℤ) × ℝ` and the filed Check 4 of that entry calls them steady Euler flows, so §2.1 is posed on
   an open subset of ℝⁿ or of the interior of a periodic slab (FluidInterfacesAndBoundaryLayersDictionary
   §1.1–§1.2), not only on Ω ⊆ ℝⁿ. The filed equivalence with `{ψ, Δψ} = 0` and ψ constant on each
   boundary component is correct where the boundary components carry every cycle of the domain (bounded
   planar domains with C¹ boundary, the channel): there the closed 1-form `Δψ dψ` has zero periods on the
   boundary components, hence is exact, and gives the pressure. On the periodic strip, which has a cycle
   and no boundary, it can fail; a vorticity function (a global `Δψ = F(ψ)`) suffices there, which is the
   Kelvin–Stuart case.
4. *Two stream-function conventions.* The time-dependent planar sections (§2.5, §2.6) use
   IncompressibleFluids' `u = ∇^⊥ψ = (−∂₂ψ, ∂₁ψ)`, `ω = Δψ`; the MHD and Kelvin–Stuart sections (§2.2,
   §2.3) keep the papers' `u = (∂_yψ, −∂_xψ)`, `ω = −Δψ`, which is
   FluidInterfacesAndBoundaryLayersDictionary's steady convention; the conversion is ψ ↦ −ψ and is a
   Check where used. The bracket is `{f, g} = ∂_x f ∂_y g − ∂_y f ∂_x g`.
5. *Incompressible ideal MHD is new, not compressible MHD.* §2.2 states it with the total pressure
   `p + |B|²/2` absorbed into p and B in Alfvén units, on open subsets of ℝ^d and of periodic slabs; the
   planar flux-function form and its weak solutions on the periodic strip are the papers' case.
6. *Rayleigh operator generality.* Any real wave number `k ≠ 0` and any interval `[a, b]` (the papers'
   case is `k ∈ ℤ ∖ {0}` on [0, 1] for the channel of period 2π, where the channel of period L has
   `k ∈ (2π/L)ℤ`); complex `L²(a, b)`, since Fourier modes are complex; `Δ_k⁻¹` through PDE §4.2 on
   (a, b) applied to real and imaginary parts, or through its explicit Green function.
7. *Inviscid damping rests on FluidInterfacesAndBoundaryLayersDictionary §2.1.* The filed text takes
   two-dimensional Euler from IncompressibleFlows Layer 8. Here the nonlinear notion is posed for
   velocity–pressure solutions of §2.1 there on `I × ((ℝ/Lℤ) × J)` with J = [a, b] (no-penetration) or
   J = ℝ, in a class of perturbations that is a parameter; the linear notion uses the mode equation of
   §2.5. Rates are parameters; the papers' rates are an example, not the definition.
8. *Passive-scalar solution concepts.* §3.2 fixes them: for κ = 0, the pullback of the datum by the
   inverse flow of a velocity field continuous in time and Lipschitz in space (complete on the compact
   torus, DifferentialGeometry 3.5); for κ > 0, weak solutions in `L^∞((0, T) × 𝕋) ∩ L²(0, T; H¹)` for a
   divergence-free `u ∈ L²((0, T) × 𝕋)` and a bounded datum (JS24's class, wider than the filed bounded u),
   which satisfy the energy identity. Random velocity fields enter pathwise.
   The stochastic Navier–Stokes equations that drive the papers' velocity fields are the papers' case,
   recorded in remarks, not defined.
9. *Anomalous dissipation, both forms.* For scalars, families indexed by κ → 0 with fixed velocity
   and datum (a family) and the property of a velocity field (some smooth datum); for Navier–Stokes,
   sequences `ν_q → 0` of Leray–Hopf solutions on 𝕋³ (§3.3), data and forces allowed to depend on q as
   in the forced constructions. The filed Checks hold as stated.
10. *The Batchelor law is a property of a law.* §3.6 states the cumulative law for any
    `L²(𝕋^d)`-valued process with finite second moments (or a probability measure on `L²`, the stationary
    form), for every d (papers: d = 2), and the shell-by-shell law beside it; the forced scalar equation
    of the papers is a remark. Frequencies are those of the torus's dual lattice, with the conversion
    between `(ℝ/ℤ)^d` and `(ℝ/2πℤ)^d` recorded once.
11. *Rayleigh–Bénard convection in dimension d ≥ 2.* Otto–Seis pose it in a container of ℝ^d, d ≥ 2;
    the filed text fixes d = 3 and the period cell [0, L]². §4.2 takes the periodic slab
    `(ℝ^(d−1)/Λ) × [0, H]` of FluidInterfacesAndBoundaryLayersDictionary §1.1, finite or infinite Prandtl
    number, classical solutions, no-slip velocity and fixed plate temperatures; the papers' case is
    d = 3, infinite Prandtl number, Λ = Hℤ², height-H convention.
12. *The L² distance on manifolds with boundary.* Arnold's setting is a bounded domain of a
    Riemannian manifold (fields tangent to the boundary), so §5.1 allows compact M with or without
    boundary; GeometricTopology §3.1's `Diff(M)` covers both. Paths are piecewise C¹ in s, jointly smooth
    in (s, x); the distance is +∞ between components.
13. *Collision kernels in every dimension, and the momentum-transfer condition.* §6.2 states kernels
    `B(|v − v_*|, cos θ)` on ℝ^d, d ≥ 2, Grad's cutoff, `Λ(r) = ∫ B sin²(θ/2) dσ < ∞` and the finite
    momentum-transfer condition (1.2) of ISV26; `Λ` is half of Villani25's cross-section for momentum
    transfer (4.12). The two integrability conditions differ only near θ = π:
    for a kernel supported in θ ≤ π/2 they are equivalent, with `2 ≤ sin²θ / sin²(θ/2) ≤ 4` there; and the
    quadratic operator `Q(f, f)` (not the bilinear one) is unchanged when b is replaced by its
    symmetrisation `(b(c) + b(−c))1_{c ≥ 0}`, because σ ↦ −σ exchanges v′ and v′_*.
14. *Corrections to Checks of the filed Layer 5 (Layer 6 here).* (i) "∫Q(f, f)φ = 0 for φ = 1, v_i, |v|²": v_i and |v|² are
    not in W^{2,∞}, so the Check is stated for cutoff kernels under
    `∫∫ |f||f_*| A(|v − v_*|)(1 + |v|² + |v_*|²) < ∞`, and for non-cutoff kernels with the test class
    widened to C² functions with bounded Hessian, where `|K_φ(v, v_*)| ≤ (|∇φ(v)||v − v_*| +
    ½‖∇²φ‖_∞|v − v_*|²)Λ(|v − v_*|)`. (ii) The hard-sphere σ-kernel is `|v − v_*| sin(θ/2)^(3−d)/2^(d−1)`
    relative to HardSphereDynamicsAndKineticLimits §10.2's normalisation (`|v − v_*|/4` in d = 3), from
    `dσ = 2^(d−1) cos^(d−2)α dω` on the hemisphere; ISV26 writes `sin(θ/2)^(−(d−3))` up to a constant. (iii)
    "Maxwellians are stationary weak solutions when Λ grows at most polynomially" also needs integrability
    of `(r + r²)Λ(r)r^(d−1)` near r = 0 (for instance `Λ(r) ≤ C(r^(−a) + r^m)` with `a < d + 1`), which
    is how it is stated. (iv) "The converse fails: a weak solution need not be Gaussian-bounded" asks for
    a solution that only an existence theorem supplies, and is dropped as a Check.
15. *Landau kernel in every dimension.* §6.9–§6.10 take ℝ^d, d ≥ 2 (papers: d = 3); then
    `tr a(z) = (d − 1)α(|z|)|z|²` and `b(z) = Σ_j ∂_j a_ij(z) = −(d − 1)α(|z|)z`, which is the filed
    `−2z/|z|³` for d = 3 and α(r) = r^(−3).
16. *Weak and classical homogeneous Boltzmann solutions.* ISV26 states its theorems for classical
    solutions of the space-homogeneous equation; the filed weak formulation is the standard one of the
    non-cutoff theory, read from Villani25 (§5 and §23.2). §6.5 defines both; the inhomogeneous
    hard-sphere equation stays HardSphereDynamicsAndKineticLimits §10.3's mild solutions, and a Check embeds x-independent mild
    solutions into the weak ones.
17. *Linearization, fluctuations and tilting for a general elastic kernel.* BGSS23 works with hard
    spheres; the formulas (1.3.4)–(1.3.7), (6.1.3) and (1.4.6) hold verbatim for any kernel B symmetric
    under the two changes of variables of HardSphereDynamicsAndKineticLimits §2.2, so §6.6–§6.8 take B as
    a parameter, with hard spheres and §10.3's mild solutions as the papers' case. The evolution family
    of the linearized operator is data (ExponentialIntegrators Layer 1), not a theorem stated here.

## Final targets

Thirty-five sections in six layers: the twenty-nine filed definitions, plus Reynolds numbers (§1.7),
Sobolev norms on a flat torus (§3.1), passive-scalar solutions on a flat torus (§3.2), Leray–Hopf
solutions on a flat torus (§3.3), Maxwellians of every mass (§6.1) and collision increments (§6.3), each
required by decision 1 or 2. Every section is a definition with its elementary facts and Checks; none
states a theorem of a paper. The numbering is a proposal; the order is what the definitions need (the
filed order is kept except in Layer 6, where kernels and increments come before the operator that uses
them). Locators are to the versions read, recorded in `sources.toml`. "(filed)" marks a filed Check kept,
"(filed, corrected)" one repaired, and the rest are new; every Check below was verified by hand in
triage.

**Conventions, fixed for the whole roadmap** (the design records them in its Conventions with a
conversion table):

- Planar rotation, vorticity and Biot–Savart kernel are IncompressibleFluids' (§6.1, §6.2):
  `x^⊥ = Jx = (−x₂, x₁)`, `∇^⊥ψ = (−∂₂ψ, ∂₁ψ)`, `ω = ∂₁u₂ − ∂₂u₁`, `K₂(x) = x^⊥/(2π|x|²)`. In space,
  `ω = curl u`.
- Time-dependent planar sections (§2.5, §2.6) write `u = ∇^⊥ψ`, `ω = Δψ` (MZ24 (1.1); HHM25 (1.1));
  §2.2–§2.3 keep the papers' `u = (∂_yψ, −∂_xψ)`, `ω = −Δψ` (LLZ26), the steady convention of
  FluidInterfacesAndBoundaryLayersDictionary; the conversion is ψ ↦ −ψ.
- Cylindrical coordinates about the x₃-axis: `x = (r cos θ, r sin θ, z)`, `e_r`, `e_θ = e₃ × e_r`, `e_z = e₃`;
  `u = u_r e_r + u_θ e_θ + u_z e_z`.
- Tori are `ℝ^d/Λ` with Lebesgue measure of the fundamental domain; Fourier modes are indexed by the
  dual lattice Λ*, `e_ξ(x) = e^(2πi⟨ξ, x⟩)`; on `(ℝ/2πℤ)^d` this is `k = 2πξ ∈ ℤ^d` with `e^(ik·x)` (CR26
  identifies 𝕋² with [−π, π]², JS24 with ℝ²/ℤ²).
- Kinetic sections use the σ-representation `v′ = (v + v_*)/2 + |v − v_*|σ/2`,
  `v′_* = (v + v_*)/2 − |v − v_*|σ/2`, `cos θ = ⟨(v − v_*)/|v − v_*|, σ⟩` (ISV26 p. 2), and the sphere measure of
  HardSphereDynamicsAndKineticLimits, `MeasureTheory.Measure.toSphere` (total mass `d ω_d`) for `dσ`.

### Layer 1: axisymmetric flows, point vortices and vortex rings

**T1.1 (§1.1) Axisymmetric fields** (CCSV26 §1.1, (1.4)–(1.5), pp. 2–3; GS24 (2.1), §2.1, pp. 7–8).
- **Definition.** A scalar field on ℝ² is axisymmetric if it is invariant under every rotation about the
  origin; on ℝ³, under every rotation about a fixed axis (the x₃-axis after a rigid motion). A vector
  field is axisymmetric if it is equivariant, `u(Rx) = R u(x)`, for those rotations; a time-dependent
  field is axisymmetric if it is so at each time. Away from the axis, `u = u_r e_r + u_θ e_θ (+ u_z e_z)`
  with components depending only on `(r, t)` (resp. `(r, z, t)`). A radial field is one with `u_θ = 0`.
  The axisymmetric data of the compressible Euler systems are the fixed points of the rotation action of
  CompressibleEulerEquations §1.2–§1.3.
- **Checks.**
  1. (filed) In ℝ², `x^⊥` and `x` are axisymmetric with `(u_r, u_θ) = (0, r)` and `(r, 0)`; a nonzero
     constant field is not.
  2. (filed) In ℝ³ about the x₃-axis, `e₃` and `(−x₂, x₁, 0)` are axisymmetric and `e₁` is not.
  3. (filed) A continuous axisymmetric planar field vanishes at the origin, since `u(0) = Ru(0)` for every
     rotation R and only 0 is fixed by all of them; hence `u_r, u_θ → 0` as `r → 0`.
  4. (filed) If `(ρ, v, s)` is a classical solution of the full Euler system (CompressibleEulerEquations
     §1.3) on ℝ², so is `(ρ ∘ R⁻¹, R v ∘ R⁻¹, s ∘ R⁻¹)` for every rotation R: the case `w = 0`, `a = 0` of the
     isometry invariance proved there.
  5. For an axisymmetric planar field `u_θ e_θ + u_r e_r`, the scalar vorticity is `r⁻¹∂_r(r u_θ)` and the
     divergence is `r⁻¹∂_r(r u_r)` (CCSV26, the display after (1.4)).
- **Needs.** Mathlib `LinearIsometryEquiv`, `Orientation.rotation`; CompressibleEulerEquations §1.2–§1.3;
  IncompressibleFluids §6.1.

**T1.2 (§1.2) The swirl velocity** (CCSV26 (1.4) and (1.7), pp. 2–3).
- **Definition.** For an axisymmetric velocity field, the swirl is its azimuthal part `u_θ e_θ`, with the
  scalar `u_θ = u·e_θ`, where `e_θ = x^⊥/|x|` in the plane and `e₃ × x_h/|x_h|` in space (`x_h` the
  component orthogonal to the axis). A field is swirl-free if `u_θ = 0`. The swirl velocity is a speed;
  the angular speed is `u_θ/r`.
- **Checks.**
  1. (filed) `x^⊥` has `u_θ = r` and angular speed 1.
  2. (filed) `Γ K₂` (IncompressibleFluids §6.2) has `u_θ = Γ/(2πr)`, `u_r = 0`; the Lamb–Oseen velocity of
     IncompressibleFluids §4.3's Check has `u_θ = (Γ/(2πr))(1 − e^(−r²/(4νt)))`.
  3. (filed) `u_θ` is an axisymmetric scalar, and the counterclockwise circulation round the circle of
     radius r is `2πr u_θ(r)`.
  4. In CCSV26's ansatz the swirl obeys `∂_t u_θ + u_R ∂_R u_θ + R⁻¹u_θ u_R = 0` (their (1.7b)), and the
     radial momentum gains the centripetal term `R⁻¹u_θ²` (their (1.7a)): the decomposition of
     `(u·∇)u` by the identities (1.5) there, checked directly.
- **Needs.** §1.1; IncompressibleFluids §4.3 and §6.2.

**T1.3 (§1.3) Axisymmetric flows without swirl** (GS24 (2.1), p. 8).
- **Definition.** A vector field on ℝ³ is axisymmetric without swirl if it is axisymmetric about a fixed
  axis with zero swirl, `u = u_r(r, z)e_r + u_z(r, z)e_z`; equivalently it is equivariant under the
  rotations about the axis and under the reflections in planes containing it. Its vorticity is
  azimuthal, `ω = ω_θ e_θ` with `ω_θ = ∂_z u_r − ∂_r u_z`.
- **Checks.**
  1. (filed) `e₃` and the strain `(x₁, x₂, −2x₃)` are axisymmetric without swirl and divergence-free;
     `(−x₂, x₁, 0)` is axisymmetric with swirl r, and the reflection in `{x₂ = 0}` reverses it
     (`u(Sx) = −S u(x)`).
  2. (filed) `u = (0, 0, x₁² + x₂²)` has `curl u = (2x₂, −2x₁, 0) = −2r e_θ`, so `ω_θ = −2r = ∂_z u_r − ∂_r u_z`.
  3. (filed) These fields form a linear space preserved by rotations about the axis, reflections in
     planes through it and translations along it.
  4. The equivalence: under a reflection S in a plane through the axis, `e_θ(Sx) = −S e_θ(x)` while
     `e_r`, `e_z` are equivariant, so equivariance under S forces `u_θ = 0`.
- **Needs.** §1.1, §1.2; IncompressibleFluids §6.1.

**T1.4 (§1.4) The Stokes stream function and the axisymmetric Biot–Savart law** (GS24 (2.2)–(2.7),
pp. 7–8).
- **Definition.** For a divergence-free axisymmetric field without swirl on `{r > 0}`, a Stokes stream
  function is a scalar `ψ(r, z)` with `u_r = −r⁻¹∂_zψ`, `u_z = r⁻¹∂_rψ`; it solves
  `−∂_r(r⁻¹∂_rψ) − r⁻¹∂_z²ψ = ω_θ`. The axisymmetric Biot–Savart operator sends a decaying `ω_θ` on the
  half-plane `{r > 0}` to `ψ(r, z) = (2π)⁻¹ ∫ √(r r′) F(((r − r′)² + (z − z′)²)/(r r′)) ω_θ(r′, z′) dr′ dz′`
  with `F(s) = ∫_0^(π/2) (1 − 2 sin²a)(sin²a + s/4)^(−1/2) da`, `s > 0`. Smoothness through the axis is the
  condition `ω_θ = rζ`, `ψ = r²Ψ` with ζ, Ψ smooth and even in r (GS24 p. 8). The sign convention is
  GS24's; the other common one is its negative.
- **Checks.**
  1. (filed) `U e_z` has `ψ = Ur²/2` and `−∂_r(r⁻¹∂_rψ) − r⁻¹∂_z²ψ = 0 = ω_θ`.
  2. (filed) For every C² ψ the field `(−r⁻¹∂_zψ)e_r + (r⁻¹∂_rψ)e_z` is divergence-free:
     `r⁻¹∂_r(r u_r) + ∂_z u_z = 0`.
  3. (filed) The flux of u through the disc of radius R at height z is `2π(ψ(R, z) − ψ(0, z))`, and
     `u·∇ψ = 0`, so ψ is constant along streamlines in the meridian half-plane.
  4. With `k = 2/√(4 + s) ∈ (0, 1)`, `F(s) = (2/k − k) legendreK k − (2/k) legendreEc k` (EllipticIntegrals,
     modulus convention), by `a ↦ π/2 − a` and `2 sin²a − 1 = (2/k²)(1 − (1 − k² sin²a)) − 1`; this is
     the classical vortex-ring stream function, with `k² = 4rr′/((r + r′)² + (z − z′)²)`.
  5. `F(s) = (π/2)s^(−3/2) + O(s^(−5/2))` as `s → ∞` (GS24 (2.7)): the leading term of the expansion of
     `(sin²a + s/4)^(−1/2)` integrates `cos 2a` to 0 and the next gives `−4s^(−3/2)∫ cos 2a sin²a da = (π/2)s^(−3/2)`.
- **Needs.** §1.3; IncompressibleFluids §6.2 (the Biot–Savart law of which this is the axisymmetric
  reduction); EllipticIntegrals Milestone 1 (`TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc`).

**T1.5 (§1.5) The point-vortex system** (HHM25 (1.1)–(1.4), pp. 2–3, and §2).
- **Definition.** For N ≥ 1 and circulations `Γ_j ∈ ℝ`, the point-vortex system is the ODE
  `ż_j = (i/2π) Σ_{l≠j} Γ_l / conj(z_j − z_l)` on the open set of configurations `z ∈ ℂ^N` with pairwise
  distinct entries; solutions are maximal up to the first collision. With
  `H = −(2π)⁻¹ Σ_{j<l} Γ_jΓ_l log|z_j − z_l|` it reads `Γ_j ẋ_j = ∂H/∂y_j`, `Γ_j ẏ_j = −∂H/∂x_j`.
- **Checks.**
  1. (filed, corrected) One vortex Γ at 0 induces `(i/2π)Γ/conj(z) = Γ K₂(z)`, the kernel of
     IncompressibleFluids §6.2 (Tau Ceti `Orientation.biotSavartKernel`), counterclockwise for Γ > 0; the
     filed comparison with PlanePotentialFlowAndLift is dropped (PR #4677 closed).
  2. (filed) Two vortices at distance d with `Γ₁ + Γ₂ ≠ 0` rotate rigidly about `ΣΓ_j z_j/ΣΓ_j` with angular
     velocity `(Γ₁ + Γ₂)/(2πd²)`; with `Γ₂ = −Γ₁` they translate with speed `|Γ₁|/(2πd)` perpendicular to
     their separation.
  3. (filed) Differentiating H gives the ODE; H and `Σ Γ_j z_j` are conserved (the second by antisymmetry
     of the double sum).
  4. For N = 4, `Γ = (π, π, −π, −π)` and `z₃ = conj(z₁)`, `z₄ = conj(z₂)`, the system reduces to HHM25 (1.2)
     (`(i/2π)·π = i/2`).
- **Needs.** IncompressibleFluids §6.2; Mathlib ODE (`IsPicardLindelof`), complex numbers.

**T1.6 (§1.6) Vortex filaments** (GS24 (1.3) and footnote 1, p. 1).
- **Definition.** For an oriented closed rectifiable curve C ⊂ ℝ³ (a closed Lipschitz loop up to
  orientation-preserving reparametrisation) and Γ ∈ ℝ, the vortex filament `Γδ_C` is the ℝ³-valued
  measure with `⟨Γδ_C, φ⟩ = Γ ∮_C φ·dx` for continuous φ, Γ times the integration current of C; for a
  circle it is a singular vortex ring.
- **Checks.**
  1. (filed) `⟨Γδ_C, ∇f⟩ = 0` for every C¹ f, since C is closed: the filament is divergence-free in the
     sense of distributions.
  2. (filed) Reversing orientation negates it; orientation-preserving reparametrisation leaves it
     unchanged; for a simple curve its total variation is |Γ| times the length.
  3. (filed) For the counterclockwise circle of radius r₀ in `{x₃ = 0}`, `½∫x × d(Γδ_C) = Γπr₀² e₃`.
  4. GS24's orientation: for this circle and Γ > 0 the ring moves in the +x₃ direction (GS24 p. 2), the
     direction of the impulse in Check 3.
- **Needs.** IncompressibleFluids §6.1; Mathlib `curveIntegral`, `MeasureTheory.VectorMeasure`.

**T1.7 (§1.7) Reynolds numbers** (GS24 p. 3, where the circulation Reynolds number Γ/ν is introduced; new, decision 1).
- **Definition.** For a flow with velocity scale U > 0, length scale L > 0 and kinematic viscosity ν > 0,
  the Reynolds number is `UL/ν`; for a vortex of circulation Γ, the circulation Reynolds number is `Γ/ν`.
- **Checks.**
  1. Both are dimensionless: `(m s⁻¹)(m)/(m² s⁻¹) = 1` and `(m² s⁻¹)/(m² s⁻¹) = 1`.
  2. Under IncompressibleFluids' Navier–Stokes scaling `u_λ(x, t) = λu(λx, λ²t)` (Conventions), `U ↦ λU`,
     `L ↦ L/λ`, so UL/ν is unchanged; the circulation of `u_λ` round the loop `γ/λ` equals that of u round
     γ, so Γ/ν is unchanged.
  3. For the Lamb–Oseen vortex (IncompressibleFluids §4.3) with `U = u_θ(√(νt))`, `L = √(νt)`, UL/ν is
     `(Γ/2πν)(1 − e^(−1/4))`, a fixed multiple of Γ/ν.
- **Needs.** IncompressibleFluids Conventions and §4.3.

**T1.8 (§1.8) The Kelvin–Saffman speed of a viscous vortex ring** (GS24 (1.4)–(1.6), pp. 2–3, and the
translation `a₃(t)` of Theorem 1.1, p. 3).
- **Definition.** For a ring of radius r₀ > 0 and circulation Γ in a fluid of viscosity ν > 0, the
  Kelvin–Saffman speed at time t > 0 is `V(t) = (Γ/(4πr₀))(log(8r₀/√(νt)) − (3/2)log 2 − (1 − γ_E)/2)`,
  γ_E the Euler–Mascheroni constant (Mathlib `Real.eulerMascheroniConstant`), and the translation is
  `a₃(t) = ∫_0^t V(s) ds`, an improper integral that converges at 0.
- **Checks.**
  1. (filed) `V(t) = (Γ/(4πr₀))(log(8r₀/√(4νt)) − ½(1 − γ_E + log 2))`, and `½(1 − γ_E + log 2) ≈ 0.558`
     (Saffman's constant).
  2. (filed) `V(t) = A − (Γ/(8πr₀)) log t` with A independent of t, so `V → +∞` as `t → 0⁺`, and
     `∫_0^t V = tV(t) + Γt/(8πr₀)`.
  3. (filed) With `τ = Γt/r₀²` and `Re = Γ/ν` (§1.7), `log(8r₀/√(νt)) = log 8 − ½ log(τ/Re)`, so
     `(4πr₀/Γ)V` depends only on τ and Re.
  4. Kelvin's thin-ring form `(Γ/(4πr₀))(log(8r₀/d) − C)` (GS24 (1.4)) at `d = √(νt)` with
     `C = (3/2)log 2 + (1 − γ_E)/2` (GS24 p. 2) is V(t).
- **Needs.** §1.6, §1.7; Mathlib `Real.eulerMascheroniConstant`, improper interval integrals.

### Layer 2: steady Euler flows, planar ideal MHD and shear-flow stability

**T2.1 (§2.1) Steady Euler flows** (EHSX26 §1.1–§1.2, (1.1)–(1.4), pp. 2–3).
- **Definition.** Let Ω be an open subset of ℝⁿ or of the interior of a periodic slab
  (FluidInterfacesAndBoundaryLayersDictionary §1.1). A steady Euler flow on Ω is a pair (u, p) with u of
  class C¹ up to the boundary and p of class C¹, `(u·∇)u + ∇p = 0` and `div u = 0` in Ω, and `u·ν = 0` on
  ∂Ω where ∂Ω is C¹ (the no-penetration condition of §1.2 there, in its classical form). Planar
  stream-function form (decision 3): on a connected planar Ω whose boundary components carry every cycle
  (a bounded domain with C¹ boundary, the channel), u = ∇^⊥ψ with ψ ∈ C³ gives a steady Euler flow,
  for some p, exactly when `∇^⊥ψ·∇Δψ = {ψ, Δψ} = 0` and ψ is constant on each boundary component; EHSX26
  normalise ψ = 0 on ∂Ω of a simply connected domain.
- **Checks.**
  1. (filed) Every C¹ shear `(U(y), 0)` in the channel (FluidInterfacesAndBoundaryLayersDictionary §2.2)
     with constant p, and every circular flow `v(r)e_θ` on a disc or annulus with `p′(r) = v(r)²/r` (v C¹,
     `v(0) = 0` on a disc), is a steady Euler flow: the shear and radial classes of EHSX26 p. 2.
  2. (filed, corrected) A stream function with a vorticity function
     (FluidInterfacesAndBoundaryLayersDictionary §6.1, after the conversion ψ ↦ −ψ) satisfies
     `{ψ, Δψ} = F′(ψ){ψ, ψ} = 0` (EHSX26 p. 3); on the periodic strip, which has a cycle and no boundary, a global vorticity function is what gives the
     pressure.
  3. (filed, corrected) The flow past a disc of FluidInterfacesAndBoundaryLayersDictionary §1.2's Check,
     `u = ∇(x₁ + x₁/|x|²)` on `{|x| > 1}`, with `p = −|u|²/2`, is a steady Euler flow on the exterior domain:
     u is irrotational and divergence-free, so `(u·∇)u = ∇(|u|²/2)`. The filed source,
     PlanePotentialFlowAndLift, is not a supplier.
  4. (filed) The uniform flow e₁ on the unit disc satisfies the equations inside but violates
     no-penetration (FluidInterfacesAndBoundaryLayersDictionary §1.2's Check), so it is not a steady Euler
     flow there.
  5. Steady Euler flows are stationary velocity–pressure solutions in the sense of
     FluidInterfacesAndBoundaryLayersDictionary §2.1 (integration by parts).
- **Needs.** FluidInterfacesAndBoundaryLayersDictionary §1.1, §1.2, §2.1, §2.2, §6.1; IncompressibleFluids
  §6.1.

**T2.2 (§2.2) The incompressible ideal MHD equations** (LLZ26 §1.1.2, (1.8), p. 5, and Theorem 1.6 (i), p. 7).
- **Definition.** On an open subset of ℝ^d or of the interior of a periodic slab, a classical solution
  of the incompressible ideal MHD equations is (u, B, p), C¹, with
  `∂_t u + (u·∇)u − (B·∇)B + ∇p = 0`, `∂_t B + (u·∇)B − (B·∇)u = 0`, `div u = div B = 0` (B in Alfvén units,
  p the total pressure). Planar form (decision 4): `u = (∂_yψ, −∂_xψ)`, `B = (∂_yφ, −∂_xφ)`, `ω = −Δψ`,
  `J = −Δφ`; then the equations read `∂_tφ = {ψ, φ}`, `∂_tω = {ψ, ω} + {J, φ}`. Weak solutions of the planar
  form are distributional solutions (ω, φ) in function spaces that are parameters (the papers': the
  periodic strip with perturbation spaces).
- **Checks.**
  1. (filed) B = 0 gives the incompressible Euler equations (IncompressibleFluids §6.1).
  2. (filed) `B = (b(y), 0)`, u = 0, p constant is a static equilibrium: `(B·∇)B = b(y)∂_x(b(y), 0) = 0`.
  3. (filed) In the planar form the induction equation is transport, `∂_tφ + u·∇φ = 0`, since
     `u·∇φ = −{ψ, φ}`; and `curl((B·∇)B) = (B·∇)J` for divergence-free planar B gives the vorticity form.
  4. (filed) The static planar equilibria (ψ = 0) are the flux functions with `{J, φ} = 0`, in particular
     every φ with `−Δφ = g(φ)`.
  5. For divergence-free u and B, `(u·∇)B − (B·∇)u = −curl(u × B)`, so the induction law is the one of
     QuasilinearHyperbolicSystems §5.3's compressible system, `∂_tB = curl(v × B)`, with `div v = 0`.
- **Needs.** IncompressibleFluids §6.1; FluidInterfacesAndBoundaryLayersDictionary §1.1; §2.1 here.

**T2.3 (§2.3) Kelvin–Stuart vortices** (LLZ26 §1.1.1, (1.1)–(1.6), pp. 3–4, and §1.1.2, (1.9), p. 5).
- **Definition.** For ε ∈ [0, 1), the Kelvin–Stuart function on the periodic strip `(ℝ/2πℤ) × ℝ` is
  `ψ_ε(x, y) = log((cosh y + ε cos x)/√(1 − ε²))`. As a stream function (steady convention) it gives the
  Kelvin–Stuart vortex `u_ε = (∂_yψ_ε, −∂_xψ_ε)`, a row of cat's-eye vortices; as a flux function with
  u = 0 it gives a chain of magnetic islands, a static equilibrium of §2.2.
- **Checks.**
  1. (filed) `−Δψ_ε = −(1 − ε²)/(cosh y + ε cos x)² = −e^(−2ψ_ε)`: with `F = cosh y + ε cos x`,
     `Δ log F = (FΔF − |∇F|²)/F² = (1 − ε²)/F²`.
  2. (filed) ε = 0: `ψ₀ = log cosh y`, velocity `(tanh y, 0)`, the hyperbolic-tangent shear layer.
  3. (filed) ψ_ε is 2π-periodic and even in x and in y; `ψ_ε(x, y) − |y| → log(1/(2√(1 − ε²)))` as
     `|y| → ∞`, so the velocity tends to `(±1, 0)`.
  4. (filed) The vorticity is `g(ψ_ε)` with `g(s) = −e^(−2s)`, so §2.1's Check 2 makes it a steady Euler flow
     on the strip, and with u = 0 §2.2's Check 4 makes it a static MHD equilibrium.
- **Needs.** §2.1, §2.2; FluidInterfacesAndBoundaryLayersDictionary §1.1, §6.1.

**T2.4 (§2.4) Locally radial flows** (EFRS25 §1, the paragraph after (1.4), p. 4, and Theorem 1.3,
p. 5).
- **Definition.** A planar field radial about c is `v(x) = a(|x − c|)(x − c)^⊥` with a measurable profile
  a; a stationary planar velocity field is locally radial if it is a locally finite sum `Σ_k v_k` of
  fields radial about centres c_k with pairwise disjoint supports (EFRS25 p. 4: radial solutions with
  disjoint supports put side by side). On the interior of the support of each v_k the stream function is
  radial about c_k, which is the filed "equivalently". The papers' case is compactly
  supported stationary weak solutions on ℝ² in the sense of FluidInterfacesAndBoundaryLayersDictionary
  §2.1 (decision: the filed "arbitrary connected open U_k" is replaced by the source's notion, since a
  field `a(r)x^⊥` cut off along a non-circular boundary has a normal jump and is not divergence-free).
- **Checks.**
  1. (filed) For `v = a(r)x^⊥`, `(v·∇)v = −a(r)²x`, a gradient, with pressure `p′(r) = a(r)²r`.
  2. (filed) Two discs with disjoint closures carrying `(1 − |x − c_k|²)_+(x − c_k)^⊥` give a compactly
     supported locally radial flow with two centres, a stationary weak solution with each pressure
     normalised to vanish on the boundary of its disc and outside.
  3. (filed) A shear `(U(y), 0)` is of the form `a(|x − c|)(x − c)^⊥` on no open set where U ≠ 0, since
     that form is orthogonal to x − c.
  4. A sum of disjointly supported stationary weak solutions is one, since `v ⊗ v` and the pressures
     add when the supports are disjoint.
- **Needs.** §2.1; FluidInterfacesAndBoundaryLayersDictionary §2.1; IncompressibleFluids §6.1.

**T2.5 (§2.5) The Rayleigh operator** (MZ24 (1.1), p. 1, Theorem 1.1 hypothesis 3, p. 2, and §2, the
paragraph before Proposition 2.1, p. 6).
- **Definition.** For a real profile `u ∈ C²([a, b])` and a real `k ≠ 0`, let `Δ_k = ∂_y² − k²` with
  Dirichlet conditions at a and b, and `Δ_k⁻¹` its inverse on `L²(a, b; ℂ)` (PDE §4.2 for the coercive form
  `∫ψ′φ′ + k²ψφ`, applied to real and imaginary parts). The Rayleigh operator is
  `R_{u,k} f = u f − u″Δ_k⁻¹f`. The linearised Euler vorticity equation about `(u(y), 0)` in the channel,
  in the mode `e^(ikx)`, is `∂_t ω_k + ik R_{u,k} ω_k = 0`; the eigenvalue equation `R_{u,k}f = cf` is
  Rayleigh's equation `(u − c)(ψ″ − k²ψ) − u″ψ = 0`, `ψ(a) = ψ(b) = 0`, for `ψ = Δ_k⁻¹f`.
- **Checks.**
  1. (filed) Couette `u(y) = y`: `R_{u,k}` is multiplication by y, independent of k, with spectrum [a, b]
     and no eigenvalues.
  2. (filed) `Δ_k⁻¹` is bounded and self-adjoint with `‖Δ_k⁻¹‖ ≤ 1/k²`, from
     `∫|ψ′|² + k²∫|ψ|² ≥ k²∫|ψ|²`; so `R_{u,k}` is bounded.
  3. (filed) Linearising `∂_tω + v·∇ω = 0` about `(u(y), 0)` (vorticity −u′) with `v = ∇^⊥ψ`, `ω = Δψ`,
     in the mode `e^(ikx)`, gives `∂_tω_k + ik(uω_k − u″ψ_k) = 0`, `ψ_k = Δ_k⁻¹ω_k`; no-penetration
     (`∂_xψ = 0` on the walls) is `ψ_k(a) = ψ_k(b) = 0` for k ≠ 0.
  4. MZ24's operator `u Id − u″Δ⁻¹` (hypothesis 3) is `R_{u,k}` mode by mode, and its sufficient condition
     `u″ ≥ 0` for the absence of eigenvalues (MZ24 p. 2) is a remark, not stated.
- **Needs.** FluidInterfacesAndBoundaryLayersDictionary §1.1, §1.2, §2.2; PDE §4.2; Mathlib `L²`
  (`MeasureTheory.Lp`), `AddCircle` Fourier coefficients.

**T2.6 (§2.6) Inviscid damping** (MZ24 Theorem 1.1, (1.2)–(1.6), pp. 1–2).
- **Definition.** Let `(u(y), 0)` be a shear on the channel `(ℝ/Lℤ) × [a, b]` or the periodic strip
  `(ℝ/Lℤ) × ℝ`. A velocity–pressure solution of FluidInterfacesAndBoundaryLayersDictionary §2.1 on
  `[0, ∞) × Ω` (with no-penetration on the walls), written `(u(y), 0) + U(t)`, exhibits inviscid damping if
  the nonzero horizontal Fourier modes of U, the whole vertical component `U^y` in particular, tend to 0
  in L² as t → ∞, while the horizontal mean `L⁻¹∫U^x dx` converges to a profile `u_∞(y)`; with rates, if
  the three quantities are bounded by prescribed functions of t. A solution of the linearised equation
  (§2.5, mode by mode) exhibits linear inviscid damping in the same sense. A shear exhibits inviscid
  damping on a class of perturbations (a parameter) if every solution starting in the class does. MZ24's
  rates `ε⟨t⟩⁻¹`, `ε⟨t⟩⁻²` and `ε²⟨t⟩⁻²` are an example.
- **Checks.**
  1. (filed) A shear perturbation `(u(y) + δ(y), 0)` is a steady solution with no nonzero modes: it
     damps trivially.
  2. (filed) Linearised Couette on `𝕋 × ℝ`: `ω_k(t, y) = ω_k(0, y)e^(−ikty)`; for `ω₁(0, y) = e^(−y²)`,
     `ψ̂₁(t, η) = −ω̂₁(0, η + t)/(1 + η²)`, so the vertical velocity in mode 1 tends to 0 in L² by dominated
     convergence.
  3. (filed) In that example `‖ω₁(t)‖_{L²}` is constant: velocity decays, vorticity does not.
  4. (filed) For small ε > 0 the Kelvin–Stuart vortices (§2.3, after the conversion ψ ↦ −ψ) are steady
     solutions near the tanh layer with a nonzero mode-1 component, O(ε) in L² away from it; so the tanh
     layer does not damp on any class containing them.
- **Needs.** §2.3, §2.5; FluidInterfacesAndBoundaryLayersDictionary §1.1, §1.2, §2.1, §2.2.

### Layer 3: passive scalars and Navier–Stokes on flat tori

**T3.1 (§3.1) Sobolev norms of every real order on a flat torus** (new, decision 2; the orders used are
CR26 (1.3)–(1.4), pp. 1–2).
- **Definition.** For a lattice Λ ⊂ ℝ^d, `𝕋 = ℝ^d/Λ` with dual lattice Λ* and Fourier coefficients
  `f̂(ξ) = ∫_𝕋 f e^(−2πi⟨ξ, x⟩) dx`, and s ∈ ℝ, `‖f‖²_{H^s} = |𝕋|⁻¹ Σ_{ξ∈Λ*} (1 + 4π²|ξ|²)^s |f̂(ξ)|²`, for
  trigonometric series (so for every L² function and, for s < 0, on the completion of L²); `H^s(𝕋)` is
  the space where it is finite. For mean-zero f the homogeneous norm uses `(4π²|ξ|²)^s` over ξ ≠ 0. On
  `(ℝ/2πℤ)^d` the weight is `(1 + |k|²)^s` with `k = 2πξ ∈ ℤ^d`.
- **Checks.**
  1. `H⁰ = L²` with equal norms (Parseval; Mathlib `UnitAddTorus` after rescaling).
  2. At integer `k ≥ 0` and a full lattice, the norm is equivalent to CompressibleEulerEquations §4.1's
     `Hᵏ_Λ` norm, since `Σ_{|α|≤k} |(2πξ)^α|²` and `(1 + 4π²|ξ|²)^k` are comparable with constants depending
     only on d and k.
  3. Duality: for f ∈ L², `‖f‖_{H^(−s)} = sup{|∫ f g| : ‖g‖_{H^s} ≤ 1}`, by Cauchy–Schwarz on the
     coefficients with weights `(1 + 4π²|ξ|²)^(±s/2)`.
  4. Log-convexity: `‖f‖_{H^(θs₀+(1−θ)s₁)} ≤ ‖f‖^θ_{H^(s₀)} ‖f‖^(1−θ)_{H^(s₁)}` (Hölder on the coefficients).
- **Needs.** Mathlib `UnitAddTorus.mFourierCoeff`, `AddCircle.fourierCoeff`, `IsZLattice`;
  CompressibleEulerEquations §4.1 (for Check 2).

**T3.2 (§3.2) Transport and advection–diffusion of passive scalars on a flat torus** (JS24 (ADV-DIFF)
and (E), p. 2; CR26 (1.2), p. 1; new, decision 8).
- **Definition.** Let `u : [0, T] × 𝕋 → ℝ^d` be divergence-free in the sense of distributions.
  (κ = 0) If u is continuous and Lipschitz in x uniformly in t, its flow `X(t, s, ·)` exists for all times
  (DifferentialGeometry 3.5 on the compact torus), preserves volume, and the solution of
  `∂_tφ + u·∇φ = 0` with datum φ₀ is the pullback `φ_t = φ₀ ∘ X(0, t, ·)`. (κ > 0) If
  `u ∈ L²((0, T) × 𝕋)` and `θ_in ∈ L^∞`, a weak solution of `∂_tθ + u·∇θ = κΔθ` is
  `θ ∈ L^∞((0, T) × 𝕋) ∩ L²(0, T; H¹)` satisfying the equation against `C^∞` test functions compactly
  supported in `[0, T) × 𝕋`, with the datum. A random velocity field gives these notions pathwise.
- **Checks.**
  1. For a shear `(U(y), 0)` on `(ℝ/Lℤ)²` the κ = 0 solution is `φ_t(x, y) = φ₀(x − tU(y), y)`.
  2. The κ = 0 pullback by a volume-preserving flow conserves every Lᵖ norm and is a distributional
     solution; the inverse-flow direction is the one of HardSphereDynamicsAndKineticLimits §3.4's transport
     sign Check (`W(t) = W⁰ ∘ T_{−t}`).
  3. For u = 0 and κ > 0, `θ̂(t, ξ) = e^(−4π²κ|ξ|²t) θ̂_in(ξ)`; for a constant field c, θ is that heat
     solution translated by ct.
  4. (from the filed anomalous-dissipation Check 1) For κ > 0 weak solutions satisfy the energy identity
     `½‖θ(t)‖² + κ∫_0^t ‖∇θ‖² = ½‖θ_in‖²` (JS24 (E)), by mollification in x.
- **Needs.** §3.1; DifferentialGeometry 3.5; IncompressibleFluids §1.1 (weak divergence) and §6.1 (flows
  of divergence-free fields preserve volume, on E; periodic lifts).

**T3.3 (§3.3) Leray–Hopf solutions on a flat torus** (JS24 (1.2), p. 5; new, decision 2, widening
IncompressibleFluids §4.1 from E to `ℝ^d/Λ`).
- **Definition.** For d ≥ 2, ν > 0, a force `f ∈ L²(0, T; L²(𝕋)^d)` and a datum `u₀ ∈ L²(𝕋)^d` divergence-free
  in distributions, a weak solution on `[0, T)` is `u ∈ L^∞(0, T′; L²) ∩ L²(0, T′; H¹)` for every `T′ < T`,
  divergence-free, satisfying IncompressibleFluids §4.1's identity against smooth divergence-free fields on
  `[0, T) × 𝕋` compactly supported in time; a Leray–Hopf solution moreover attains u₀ strongly in L² and
  satisfies `‖u(t)‖² + 2ν∫_0^t ‖∇u‖² ≤ ‖u₀‖² + 2∫_0^t ⟨f, u⟩` for almost every t.
- **Checks.**
  1. For `a ⊥ ξ`, `ξ ∈ Λ*`, `u(t, x) = e^(−4π²ν|ξ|²t) cos(2π⟨ξ, x⟩) a` with f = 0 and constant pressure is a
     classical Leray–Hopf solution with energy equality: `(u·∇)u = 0` because u is constant along the
     direction a ⊥ ξ in which it points.
  2. Testing with constant fields shows that the mean `∫_𝕋 u(t)` changes by `∫_0^t∫_𝕋 f`.
  3. (2+½)-dimensional fields: `v = (u₁, u₂, θ)(t, x₁, x₂)` on 𝕋³ solves the forced Navier–Stokes equations
     exactly when `(u₁, u₂)` solves the planar ones and θ solves §3.2's advection–diffusion with κ = ν
     and the third force component (JS24 p. 5).
  4. A nonzero Leray–Hopf solution on 𝕋 lifts to a periodic field on ℝ^d outside `L²(ℝ^d)`, so it is not
     an IncompressibleFluids §4.1 solution: the two notions share their identity, not their spaces.
- **Needs.** §3.1, §3.2; IncompressibleFluids Conventions and §4.1.

**T3.4 (§3.4) Exponential mixing of passive scalars** (CR26 Theorem 1.2 with (1.3), p. 1, the remark after
it, p. 2, and Corollary 1.3 with (1.4), p. 2).
- **Definition.** A divergence-free velocity field u on 𝕋 (§3.2, κ = 0), possibly random, mixes passive
  scalars exponentially with exponents s > 0, s′ ≥ 0 and deterministic rate γ > 0 if for every mean-zero
  `φ₀ ∈ H^(s′)` there is an almost surely finite random constant C, possibly depending on φ₀, with
  `‖φ_t‖_{H^(−s)} ≤ C e^(−γt) ‖φ₀‖_{H^(s′)}` for all t ≥ 0 almost surely; the mixing is universal if one C
  serves all φ₀ on one event of full probability. Moment bounds `E C^p < ∞` are further parameters.
  The papers' case is s = 1 with s′ = 0 (CR26 Theorem 1.2) and s′ = 1 universal (Corollary 1.3), u driven
  by the stochastic Navier–Stokes equations (a remark, decision 8).
- **Checks.**
  1. (filed) On `(ℝ/ℤ)²` a shear `(U(y), 0)` does not mix: `sin(2πy)` is stationary.
  2. (filed) `‖φ_t‖_{L²} = ‖φ₀‖_{L²}`, so a negative norm is necessary.
  3. (filed) For a time-independent field with flow Φ_t, `‖φ_t‖_{H^(−s)} = sup_{‖g‖_{H^s}≤1} ∫(φ₀ ∘ Φ_t⁻¹)g`
     (§3.1 Check 3), a decay of correlations for `H^(s′) × H^s` observables; ClassicalErgodicTheory §3.6's
     `IsExponentiallyMixing` is the Hölder counterpart for flows.
  4. Universal mixing with s′ = 0 is impossible for every field: the time-t solution map `S_t` is unitary on
     mean-zero L², so for a fixed mean-zero unit mode e the datum `φ₀ = S_t⁻¹e` has `‖φ₀‖_{L²} = 1` and
     `‖φ_t‖_{H^(−s)} = ‖e‖_{H^(−s)} > 0` at that t (CR26 p. 2).
  5. Exponential mixing with exponent s₁ implies it with every s > 0: for s > s₁ trivially, and for s < s₁
     with rate `γs/s₁`, by §3.1 Check 4 between `H^(−s₁)` and L² (CR26 p. 2).
- **Needs.** §3.1, §3.2; ClassicalErgodicTheory §3.6 (Check 3).

**T3.5 (§3.5) Anomalous dissipation** (JS24 (AD), p. 2, Remark 1.2, p. 2, and Theorem 1.5 (ii), p. 5).
- **Definition.** For a divergence-free u and a datum θ_in, the family of §3.2 weak solutions
  `{θ^κ}_{κ∈(0,1)}` on [0, T] exhibits anomalous dissipation if `limsup_{κ→0} κ∫_0^T∫|∇θ^κ|² > 0`; the
  field u exhibits it if some smooth datum does. For Navier–Stokes, a sequence `ν_q → 0` with Leray–Hopf
  solutions `v_q` on 𝕋³ (§3.3), whose data and forces may depend on q, exhibits it if
  `limsup_q ν_q ∫_0^T∫|∇v_q|² > 0`.
- **Checks.**
  1. (filed) By §3.2 Check 4, `κ∫_0^T‖∇θ^κ‖² ≤ ½‖θ_in‖²`: the dissipation stays bounded and the condition
     asks that it not tend to 0.
  2. (filed) u = 0, θ_in ∈ H¹: `κ∫_0^T‖∇θ^κ‖² ≤ κT‖∇θ_in‖² → 0`.
  3. (filed) Lipschitz u: `d/dt‖∇θ‖² ≤ 2‖∇u‖_∞‖∇θ‖²`, so `κ∫_0^T‖∇θ^κ‖² ≤ κTe^(2‖∇u‖_∞T)‖∇θ_in‖² → 0`;
     anomalous dissipation needs non-Lipschitz velocities.
  4. For an autonomous `u = ∇^⊥H` with `H ∈ W^(1,∞)`, the datum θ_in = H gives
     `κ∫_0^T‖∇θ^κ‖² ≤ κT‖∇H‖² → 0` (JS24 Remark 1.2): the field-level notion asks for some datum, not all.
  5. For a (2+½)-dimensional sequence (§3.3 Check 3), `ν_q∫∫|∇v_q|² ≥ ν_q∫∫|∇θ_q|²`, so anomalous
     dissipation of the scalar components gives that of the velocities (JS24 p. 5).
- **Needs.** §3.2, §3.3.

**T3.6 (§3.6) The Batchelor law** (CR26 Corollary 1.4 with (1.5), p. 3, and the discussion on p. 2).
- **Definition.** Let `(φ_t)_{t≥0}` be a process with values in mean-zero `L²(𝕋^d)` and finite second
  moments, and `Π_{≤N}` the orthogonal projection onto the modes of wavenumber at most N. It satisfies
  the cumulative Batchelor law if there are c, C > 0 and N₀ with
  `c log N ≤ liminf_t E‖Π_{≤N}φ_t‖² ≤ limsup_t E‖Π_{≤N}φ_t‖² ≤ C log N` for N ≥ N₀; for a stationary law μ on
  L², with `E_μ` in place of the time limits. The shell-by-shell law asks
  `Σ_{K≤|k|<K+1} E|φ̂(k)|² ≍ K⁻¹`. The forced scalar `dφ + u·∇φ dt = g dB_t` of CR26 is the papers' case
  (a remark, decision 10).
- **Checks.**
  1. (filed) A stationary centred field on `(ℝ/2πℤ)²` with `E|φ̂(k)|² = |k|^(−2)` (k ≠ 0) satisfies the
     cumulative law, since `Σ_{0<|k|≤N} |k|^(−2) = 2π log N + O(1)`; in dimension d, `|k|^(−d)` gives
     `|S^(d−1)| log N + O(1)`.
  2. (filed) Variance 1 on one pair ±k in each dyadic shell and 0 elsewhere gives `E‖Π_{≤N}φ‖² ≍ log N`
     but shell sums that are not `≍ K⁻¹`: the cumulative law does not imply the shell-by-shell law.
  3. The shell-by-shell law implies the cumulative one, since `Σ_{K≤N} K⁻¹ ≍ log N`.
- **Needs.** §3.1; Mathlib `UnitAddTorus.mFourierCoeff`, expectation.

### Layer 4: Rayleigh–Bénard convection

**T4.1 (§4.1) The Rayleigh and Prandtl numbers** (OttoSeis2011, the paragraph before (7) in its §1.2; CM25, the
paragraph before Corollary 1.3, p. 2).
- **Definition.** For a layer of depth d heated from below with temperature difference ΔT, gravity g,
  expansion coefficient α, kinematic viscosity ν and diffusivity κ: `Ra = gαΔT d³/(νκ)` and `Pr = ν/κ`. In the
  unit-height convention Ra is the buoyancy coefficient; in the height-H convention (OttoSeis2011, CM25) the
  coefficient is 1 and `Ra = H³`.
- **Checks.**
  1. (filed) Ra is dimensionless: `(m s⁻²)(K⁻¹)(K)(m³)/((m² s⁻¹)(m² s⁻¹)) = 1`.
  2. (filed) Lengths in units of d, times in `d²/κ`, temperatures in ΔT turn the dimensional Boussinesq
     momentum equation into `Pr⁻¹(∂_tu + u·∇u) + ∇p − Δu = Ra T e₃`.
  3. (filed) Doubling the depth multiplies Ra by 8.
- **Needs.** IncompressibleFluids Conventions.

**T4.2 (§4.2) Rayleigh–Bénard convection** (OttoSeis2011 (1)–(4), §1.1; CM25 (1)–(6), pp. 1–2).
- **Definition.** For d ≥ 2, H > 0 and a lattice Λ ⊂ ℝ^(d−1) (or none: the unbounded layer), on the slab
  `(ℝ^(d−1)/Λ) × [0, H]` (FluidInterfacesAndBoundaryLayersDictionary §1.1), a classical solution is
  `(u, T, p)` with `Pr⁻¹(∂_tu + u·∇u) + ∇p − Δu = Ra T e_d`, `div u = 0`, `∂_tT + u·∇T = ΔT`, the no-slip condition
  u = 0 on both plates (FluidInterfacesAndBoundaryLayersDictionary §1.3), T = 1 on `{x_d = 0}` and T = 0
  on `{x_d = H}`; at infinite Prandtl number the momentum equation is `−Δu + ∇p = Ra T e_d`. The unit-height
  convention has H = 1; the height-H convention has `Ra = 1` and the period cell `[0, H]^(d−1)` (CM25), the
  papers' case being d = 3 at infinite Prandtl number.
- **Checks.**
  1. (filed) The conduction state `u = 0`, `T = 1 − x_d`, `p = Ra(x_d − x_d²/2)` solves the unit-height system
     for every Ra and Pr.
  2. (filed) Height H to unit height: `u′(x′, t′) = Hu(Hx′, H²t′)`, `T′ = T(Hx′, H²t′)`,
     `p′ = H²p(Hx′, H²t′)` take a height-H infinite-Prandtl solution to a unit-height one with `Ra = H³`.
  3. At infinite Prandtl number, eliminating p gives `Δ²u_d = −Δ_h T` with `u_d = ∂_d u_d = 0` on the plates
     (CM25 (5)–(6)): `Δp = ∂_dT` from the divergence, and `∂_d u_d = −div_h u_h = 0` on the plates.
- **Needs.** §4.1; IncompressibleFluids Conventions; FluidInterfacesAndBoundaryLayersDictionary §1.1,
  §1.3; EllipticSystemsAndElasticity §10.1 (the stationary Stokes system, for the infinite-Prandtl
  balance).

**T4.3 (§4.3) Long-time horizontal averages** (OttoSeis2011 the bracket after (7); CM25 Definition 1.1, p. 2).
- **Definition.** For h on `[0, ∞) × (ℝ^(d−1)/Λ) × [0, H]` with period cell C, `⟨h⟩(x_d) =
  limsup_{t₀→∞} t₀⁻¹∫_0^(t₀) |C|⁻¹∫_C h(t, x′, x_d) dx′ dt`; variants average in x_d as well or take the
  limit where it exists.
- **Checks.**
  1. (filed) For h independent of t and x′, ⟨h⟩ = h.
  2. (filed) ⟨·⟩ is monotone and subadditive, additive when one of the two limits exists, and invariant
     under horizontal translations.
  3. (filed) For `h(t) = sin(log(1 + t))`, `∫_0^(t₀) h = (1 + t₀)(sin s₀ − cos s₀)/2 + ½` with `s₀ = log(1 + t₀)`,
     so the means have no limit; ⟨h⟩ = √2/2 while the liminf is −√2/2.
- **Needs.** Mathlib interval integrals, `Filter.limsup`.

**T4.4 (§4.4) The Nusselt number** (OttoSeis2011 (7), §1.2; CM25 Definition 1.1 and Corollary 1.3, p. 2).
- **Definition.** For a solution of §4.2 in the height-H convention, `Nu = H⁻¹∫_0^H ⟨u_dT − ∂_dT⟩ dx_d`; in the
  unit-height convention `Nu = ∫_0^1 ⟨u_dT − ∂_dT⟩ dx_d`. The physics normalisation is `Nu_phys = H·Nu` in the
  height-H convention, equal to 1 for conduction.
- **Checks.**
  1. (filed) Unit height: the conduction state has Nu = 1.
  2. (filed) Height H: `T = 1 − x_d/H` has `Nu = 1/H` and `Nu_phys = 1`.
  3. (filed) Under §4.2 Check 2, the height-H Nusselt number of (u, T) is H⁻¹ times the unit-height
     Nusselt number of (u′, T′): the long-time average is invariant under `t = H²t′`.
- **Needs.** §4.2, §4.3.

### Layer 5: the L² geometry of volume-preserving diffeomorphisms

**T5.1 (§5.1) The L² distance on the volume-preserving diffeomorphism group** (Arnold1966 §1 and §9,
(66)–(67), p. 340).
- **Definition.** For a compact Riemannian manifold M, with or without boundary, with Riemannian volume
  μ (DifferentialGeometry 12.4), `D_μ(M)` is the subgroup of `Diff(M)` (GeometricTopology §3.1)
  preserving μ. The L² length of a piecewise C¹ path `(γ_s)_{s∈[0,1]}` in `D_μ(M)`, jointly smooth in
  (s, x), is `∫_0^1 ‖∂_sγ_s‖_{L²(μ)} ds`, where `‖∂_sγ_s‖² = ∫_M |∂_sγ_s(x)|² dμ(x) = ∫_M |u_s|² dμ` for the
  Eulerian velocity `u_s = (∂_sγ_s) ∘ γ_s⁻¹`. The L² distance `d(φ₀, φ₁)` is the infimum of the lengths of such
  paths, +∞ if there is none: the path distance of the right-invariant metric whose inner product at the
  identity is Arnold's `∫⟨v₁, v₂⟩ dx` on divergence-free fields tangent to ∂M.
- **Checks.**
  1. (filed) Right invariance: `d(φ₀ ∘ ψ, φ₁ ∘ ψ) = d(φ₀, φ₁)` for ψ ∈ D_μ(M), since ψ preserves μ.
  2. (filed, completed) On the flat circle ℝ/2πℤ, `D_μ` is the rotations and reflections; the rotation path
     `θ ↦ θ + as` has length `|a|√(2π)`, so `d(id, R_a) = |a|√(2π)` for |a| ≤ π, and the distance from the
     identity to a reflection is +∞.
  3. (filed) The Eulerian velocity of a path in `D_μ(M)` is divergence-free (differentiate `γ_s^*μ = μ`,
     DifferentialGeometry 12.4's `d(ι_X dV) = (div X)dV`) and tangent to ∂M.
  4. For a compact domain M ⊂ ℝⁿ with the Euclidean metric, `d(φ₀, φ₁) ≥ ‖φ₁ − φ₀‖_{L²(μ)}` (Minkowski's
     inequality for the integral of `∂_sγ_s`), so the distance is not the L² norm of the difference but
     dominates it.
- **Needs.** GeometricTopology §3.1; DifferentialGeometry 3.5, 12.3, 12.4.

### Layer 6: collisional kinetic equations

**T6.1 (§6.1) Maxwellians of every mass, temperature and mean velocity** (new, decision 1, widening
HardSphereDynamicsAndKineticLimits §9.1; GuillenSilvestre2025 Theorem 1.2, p. 2, bounds data by
unnormalised ones).
- **Definition.** For d ≥ 1, ρ ≥ 0, T > 0 and u ∈ ℝ^d, `M_{ρ,u,T}(v) = ρ(2πT)^(−d/2) e^(−|v−u|²/(2T))`; a local
  Maxwellian lets ρ, u, T depend on (t, x).
- **Checks.**
  1. `M_{ρ,u,T} = ρ M_{1/T,u}` with HardSphereDynamicsAndKineticLimits §9.1's probability density.
  2. Mass ρ, momentum ρu, and `∫|v|²M_{ρ,u,T} = ρ(|u|² + dT)`.
  3. `log M_{ρ,u,T} ∈ span{1, v₁, …, v_d, |v|²}` for ρ > 0, so `M(v′)M(v′_*) = M(v)M(v_*)` in the
     σ-representation, as in §9.1 there for the ω-representation.
  4. Galilean shift: `M_{ρ,u,T}(v) = M_{ρ,0,T}(v − u)`.
- **Needs.** HardSphereDynamicsAndKineticLimits §2.1, §9.1.

**T6.2 (§6.2) Collision kernels and the finite momentum-transfer condition** (ISV26 p. 2, the product
kernels, hard spheres, inverse power laws and (1.2); Villani25 (4.11)–(4.12), pp. 30–31).
- **Definition.** A collision kernel on ℝ^d, d ≥ 2, is a measurable `B : [0, ∞) × [−1, 1] → [0, ∞)` used in
  the σ-representation (Conventions). It satisfies Grad's cutoff if `A(r) = ∫_{S^(d−1)} B(r, ⟨e, σ⟩) dσ < ∞`
  for every r, and the non-cutoff integrability if `Λ(r) = ∫_{S^(d−1)} B(r, ⟨e, σ⟩) sin²(θ/2) dσ < ∞`, where
  `sin²(θ/2) = (1 − ⟨e, σ⟩)/2`; both are independent of the unit vector e. An angular kernel
  `b : [−1, 1] → [0, ∞)` satisfies the finite momentum-transfer condition if
  `∫_{S^(d−1)} (1 − ⟨e, σ⟩²) b(⟨e, σ⟩) dσ < ∞`, that is `∫_0^π b(cos θ) sin²θ sin^(d−2)θ dθ < ∞`. Product kernels
  are `B(r, cos θ) = α(r/2) b(cos θ)` (ISV26 p. 2).
- **Checks.**
  1. (filed) Grad's cutoff implies the momentum-transfer condition, since `0 ≤ 1 − ⟨e, σ⟩² ≤ 1`.
  2. (filed) In d = 3, `b(cos θ) ∼ θ^(−2−2s)` near 0 with 0 < s < 1 violates the cutoff but satisfies the
     condition, the integrand behaving like `θ^(1−2s)`; ISV26's inverse power laws
     `b(c) ≈ (1 − c²)^(−(d−1+2s)/2)` do so in every dimension, the integrand being `(1 − c²)^(−s)` against `dc`.
  3. (filed) The Rutherford kernel `b(cos θ) ∼ θ^(−4)` in d = 3 violates it (integrand `θ^(−1)`), the borderline
     case excluded (ISV26 p. 2).
  4. (filed) Independence of e follows from rotation invariance of `dσ`.
  5. (decision 13) For b supported in `{c ≥ 0}`, `2 sin²(θ/2) ≤ sin²θ ≤ 4 sin²(θ/2)`, so the condition is
     equivalent to `Λ < ∞` for `B = α b`; the symmetrisation `(b(c) + b(−c))1_{c≥0}` preserves the condition.
  6. Villani25's cross-section for momentum transfer `M(r) = ∫ B(r, ⟨e, σ⟩)(1 − ⟨e, σ⟩) dσ` (its (4.12)) is
     `2Λ(r)`, so the non-cutoff integrability is the finiteness of Villani25's M, and ISV26's (1.2) is the
     variant with weight `1 − ⟨e, σ⟩²` (Check 5).
  7. Hard spheres: relative to HardSphereDynamicsAndKineticLimits §10.2's ω-kernel, the σ-kernel is
     `|v − v_*| sin(θ/2)^(3−d)/2^(d−1)`, `|v − v_*|/4` in d = 3 (decision 14 (ii)); ISV26's `α(r) = r`,
     `b = sin(θ/2)^(−(d−3))` and Villani25's `|z|/2` in d = 3 are constant multiples.
- **Needs.** HardSphereDynamicsAndKineticLimits §2.2 and §10.2; Mathlib `MeasureTheory.Measure.toSphere`,
  polar coordinates on spheres.

**T6.3 (§6.3) Collision increments and collision measures** (BGSS23 (1.2.2)–(1.2.3), p. 4, (1.3.6)–(1.3.7),
p. 6, and (6.0.4); new, decision 1).
- **Definition.** For a kernel B (§6.2) and a function ψ of the velocity (or of `z = (x, v)`), the collision
  increment is `Δψ(v, v_*, σ) = ψ(v′) + ψ(v′_*) − ψ(v) − ψ(v_*)` and the collision measure at v is
  `dμ_v(v_*, σ) = B(|v − v_*|, cos θ) dσ dv_*`; for hard spheres in BGSS23's ω-form,
  `dμ(z₁, z₂, ω) = δ_{x₁−x₂}((v₁ − v₂)·ω)_+ dω dv₁ dv₂ dx₁` with the scattering of
  HardSphereDynamicsAndKineticLimits §2.1.
- **Checks.**
  1. `Δψ = 0` for `ψ ∈ span{1, v₁, …, v_d, |v|²}`.
  2. Δψ is symmetric under the swap `(v, v_*, σ) ↦ (v_*, v, −σ)` and changes sign under the pre/post
     change of variables of HardSphereDynamicsAndKineticLimits §2.2.
  3. HardSphereDynamicsAndKineticLimits §10.2's weak form reads `∫Q(g, g)ψ = ½∫∫ g(v)g(v_*) Δψ dμ_v dv`.
  4. In dimension 1 the hard-sphere collision exchanges the velocities, so `Δψ ≡ 0` (§10.3 Checks there).
- **Needs.** §6.2; HardSphereDynamicsAndKineticLimits §2.1, §2.2, §10.2.

**T6.4 (§6.4) The Boltzmann collision operator** (ISV26 (1.1) and p. 2; HardSphereDynamicsAndKineticLimits
§10.2 for hard spheres; the weak form and its cancellation: Villani25 §5, (5.9)–(5.13), pp. 36–37, and
(4.12), p. 31).
- **Definition.** For a kernel B on ℝ^d, d ≥ 2, the bilinear operator is
  `Q(g, f)(v) = ∫∫ B (g′_* f′ − g_* f) dσ dv_*`, defined for almost every v with `Q(g, f) ∈ L¹` when B satisfies
  Grad's cutoff and `∫∫ A(|v − v_*|)|g(v_*)||f(v)| < ∞`. Under the non-cutoff integrability it is the
  distribution `⟨Q(g, f), φ⟩ = ∫∫ g(v_*)f(v) K_φ(v, v_*) dv_* dv` on `φ ∈ W^(2,∞)`, with
  `K_φ = ∫ B (φ(v′) − φ(v)) dσ` integrated first over each level set `{cos θ = c}`; averaging cancels the
  first-order term and gives `|K_φ| ≤ (|∇φ(v)||v − v_*| + ½‖∇²φ‖_∞|v − v_*|²)Λ(|v − v_*|)`, so the pairing
  converges when `∫∫ |g_*||f|(|v − v_*| + |v − v_*|²)Λ < ∞`.
- **Checks.**
  1. (filed) `Q(M, M) = 0` for every Maxwellian of §6.1, since `M′M′_* = MM_*`.
  2. (filed, corrected) For cutoff kernels and `∫∫|f||f_*|A(|v − v_*|)(1 + |v|² + |v_*|²) < ∞`,
     `∫Q(f, f)φ = 0` for `φ ∈ span{1, v_i, |v|²}`; for non-cutoff kernels the same holds with the pairing
     extended to C² functions with bounded Hessian under the corresponding weighted integrability
     (decision 14 (i)).
  3. (filed, corrected) For hard spheres the σ-form with the kernel of §6.2 Check 7 gives
     HardSphereDynamicsAndKineticLimits §10.2's `Q(g, g)`, by the change of variables `ω ↦ σ` on the
     hemisphere `⟨w − v, ω⟩ > 0`, whose Jacobian is `2^(d−1)cos^(d−2)α`.
  4. (filed) `v = (1, 0)`, `v_* = (−1, 0)`, `σ = (cos θ, ±sin θ)`, `φ(v) = v₁v₂`: `v′ = σ` and
     `φ(v′) − φ(v) = ±cos θ sin θ`, of order θ, but the two values on the level set cancel.
  5. Averaging over the level set: the mean of `v′ − v` over `{⟨k̂, σ⟩ = cos θ}` is `−sin²(θ/2)(v − v_*)`.
- **Needs.** §6.1, §6.2, §6.3; HardSphereDynamicsAndKineticLimits §2.2, §10.2; Mathlib sphere measure,
  Bochner integrals.

**T6.5 (§6.5) The space-homogeneous Boltzmann equation** (ISV26 (1.1), p. 1, and Theorem 1.1, p. 3;
weak solutions: Villani25 §23.2, pp. 111–112).
- **Definition.** For a kernel B, a classical solution on [0, T) is a nonnegative `f(t, v)`, C¹ in t, smooth
  and rapidly decaying in v, with `∂_t f = Q(f, f)`. Under the non-cutoff integrability, a weak solution with
  datum f₀ is a measurable `f ≥ 0` in `L^∞([0, T); L¹₂(ℝ^d))` with, for every t < T,
  `∫_0^t∫∫ f f_*(|v − v_*| + |v − v_*|²)Λ(|v − v_*|) < ∞` and `∫φ f(t) − ∫φ f₀ = ∫_0^t ⟨Q(f(s), f(s)), φ⟩ ds` for all
  `φ ∈ W^(2,∞)`. The spatially inhomogeneous hard-sphere equation keeps HardSphereDynamicsAndKineticLimits
  §10.3's mild solutions.
- **Checks.**
  1. (filed, corrected) Maxwellians are stationary weak solutions when `∫∫ MM_*(|k| + |k|²)Λ(|k|) < ∞`, for
     instance `Λ(r) ≤ C(r^(−a) + r^m)` with `a < d + 1`: `⟨Q(M, M), φ⟩ = 0` for the cutoffs `B 1_{θ≥ε}` and passes to
     the limit by dominated convergence with the bound of §6.4.
  2. (filed) φ ≡ 1 gives conservation of mass.
  3. (filed) A nonnegative x-independent mild solution of HardSphereDynamicsAndKineticLimits §10.3 is a weak
     solution for the σ-kernel of §6.2 Check 7: the Gaussian bound gives `L¹₂` and the integrability (Λ is a
     multiple of r), and integrating the mild identity against φ uses §10.2's weak form. The filed converse
     is dropped (decision 14 (iv)).
  4. A classical solution is a weak one (integration by parts in the pairing).
- **Needs.** §6.1, §6.4; HardSphereDynamicsAndKineticLimits §10.2, §10.3.

**T6.6 (§6.6) The linearized Boltzmann operator** (BGSS23 (1.3.4), p. 6, and (6.1.3), p. 58).
- **Definition.** Let `f_t` be a background solution: a mild solution of HardSphereDynamicsAndKineticLimits
  §10.3 (hard spheres) or a solution of §6.5 (a kernel B). The linearised kinetic generator is
  `L_t h = −v·∇_x h + Q(f_t, h) + Q(h, f_t)` (no transport term in the homogeneous case); its adjoint on test
  functions is `L_t^*ψ = v·∇_xψ + ∫ f_t(x, v_*) Δψ dμ_v`.
- **Checks.**
  1. (filed) For a global Maxwellian background, `L_t M = −v·∇M + 2Q(M, M) = 0`, and `L_t^*1 = 0` since `Δ1 = 0`.
  2. (filed) x-independent collision invariants ψ have `Δψ = 0`, so `L_t^*ψ = 0`.
  3. (filed) `∫(L_t h)ψ = ∫h(L_t^*ψ)` for h, ψ of Gaussian decay, by the weak form of §6.3 Check 3 and the
     swap symmetry of Δψ.
  4. (filed) In dimension 1, Q ≡ 0 (§6.3 Check 4) and `L_t = −v∂_x`.
- **Needs.** §6.3, §6.4, §6.5; HardSphereDynamicsAndKineticLimits §3.4, §10.2, §10.3.

**T6.7 (§6.7) The Boltzmann–Langevin equation** (BGSS23 (1.3.3)–(1.3.5), pp. 5–6, and Definition 6.1.1 with
(6.1.2)–(6.1.4), p. 58).
- **Definition.** Given a background with linearised generator `L_t` and an evolution family `U(t, s)` of it
  (ExponentialIntegrators Layer 1; data, decision 17), the noise η is a centred Gaussian field, white in time,
  with covariance rate `C_t(h, k) = ½∫ f_t(z₁) f_t(z₂) Δh Δk dμ` (WienerChaosAndMalliavinCalculus Layer 1). For a
  centred Gaussian initial field ζ₀ with covariance C₀, independent of η, a weak solution of
  `dζ_t = L_tζ_t dt + dη_t` is a centred Gaussian process with
  `E[ζ_t(h)ζ_s(k)] = C₀(U^*(t, 0)h, U^*(s, 0)k) + ∫_0^(min(t,s)) C_r(U^*(t, r)h, U^*(s, r)k) dr`; the papers' C₀ is the
  grand-canonical `C₀(h, k) = ∫ f₀hk`.
- **Checks.**
  1. (filed) With `C_r = 0` the covariance is that of the deterministic linear flow.
  2. (filed) The covariance is a positive semidefinite kernel, since `C_r(h, h) = ½∫ff(Δh)² dμ ≥ 0` and C₀ is.
  3. (filed) Collision invariants carry no noise: `C_r(h, ·) = 0` when `Δh = 0`.
  4. (filed) At t = s = 0 the covariance is C₀.
- **Needs.** §6.3, §6.6; ExponentialIntegrators Layer 1; WienerChaosAndMalliavinCalculus Layer 1.

**T6.8 (§6.8) The tilted Boltzmann equation** (BGSS23 (1.4.2)–(1.4.3), p. 8, and (1.4.6)–(1.4.7), p. 9).
- **Definition.** For a kernel B (hard spheres in the papers) and a bias `p(t, x, v)`, Lipschitz, the tilted
  Boltzmann equation is `(∂_t + v·∇_x)φ = ∫[φ(v′)φ(v′_*)e^(−Δp) − φ(v)φ(v_*)e^(Δp)] dμ_v`, with Δp the collision
  increment of p at fixed (t, x) (§6.3); solutions are mild with Gaussian decay as in
  HardSphereDynamicsAndKineticLimits §10.3, with prescribed initial density (the papers': `f₀e^(p(0))`).
- **Checks.**
  1. (filed) p = 0 gives the Boltzmann equation, and its mild solutions are those of §10.3.
  2. (filed) If p is a collision invariant in v at each (t, x), Δp = 0 and the equation is the Boltzmann
     equation for φ.
  3. (filed) In dimension 1, Δp = 0 and the collision term vanishes: free transport.
  4. Formally the right side is the derivative in p of BGSS23's `H(φ, p) = ½∫ dμ φ(z₁)φ(z₂)(e^(Δp) − 1)`, by the
     change of variables of §6.3 Check 2.
- **Needs.** §6.3, §6.4; HardSphereDynamicsAndKineticLimits §2.1, §3.4, §10.2, §10.3.

**T6.9 (§6.9) The Landau collision kernel** (GuillenSilvestre2025 (1.1)–(1.2), p. 1).
- **Definition.** For an interaction weight `α : (0, ∞) → [0, ∞)` on ℝ^d, d ≥ 2, the Landau kernel is
  `a(z) = α(|z|)(|z|²I − z ⊗ z)`, z ≠ 0, that is `α(|z|)|z|²` times the orthogonal projection onto `z^⊥`; the
  power laws `α(r) = r^γ`, γ ∈ [−3, 1] in d = 3, are hard (γ > 0), Maxwell (γ = 0) and soft (γ < 0), γ = −3 Coulomb.
- **Checks.**
  1. (filed) `a(z)z = 0` and `a(z)w = α(|z|)|z|²w` for `w ⊥ z`: positive semidefinite, of rank d − 1 when
     `α(|z|) > 0`.
  2. (filed) For `α(r) = r^γ`, `a(λz) = λ^(γ+2)a(z)`.
  3. (filed, generalised) `tr a(z) = (d − 1)α(|z|)|z|²`.
  4. (filed) `a(Rz) = R a(z) Rᵀ` for R ∈ O(d).
  5. `b(z) = Σ_j ∂_j a_ij(z) = −(d − 1)α(|z|)z` (the α′ term vanishes against `|z|²δ_ij − z_iz_j`), `−2z/|z|³`
     for d = 3 Coulomb.
- **Needs.** Mathlib matrices, `orthogonalProjection` on Euclidean space.

**T6.10 (§6.10) The Landau equation** (GuillenSilvestre2025 (1.1)–(1.2), p. 1, and Theorem 1.2, p. 2;
the weak form: Villani25 (23.5), p. 112).
- **Definition.** For `f(t, x, v) ≥ 0`, v ∈ ℝ^d, the Landau equation is `∂_t f + v·∇_x f = Q_L(f, f)` with
  `Q_L(g, h)(v) = Σ_ij ∂_{v_i}∫ a_ij(v − w)[g(w)∂_{v_j}h(v) − h(v)∂_{w_j}g(w)] dw`; the space-homogeneous
  equation has f = f(t, v) (GuillenSilvestre2025 (1.1)). For singular α the operator is taken in weak form,
  `∫Q_L(f, f)φ = ∫∫ f(v)f(w)[a(v − w) : ∇²φ(v) + 2b(v − w)·∇φ(v)] dv dw`, for test functions φ and f with the
  integrability that makes it converge; classical solutions are GuillenSilvestre2025's.
- **Checks.**
  1. (filed) Maxwellians of §6.1 have `Q_L(M, M) = 0`: `∇log M(v) − ∇log M(w) = −(v − w)/T`, killed by a(v − w).
  2. (filed) `∫(1, v, |v|²)Q_L(f, f) = 0` for smooth decaying f, by symmetrisation.
  3. (filed) Galilean invariance: `f(t, v − u)` solves the homogeneous equation when f does.
  4. (filed) `a(z)z = 0` and `a(z) ≥ 0` (§6.9 Check 1).
  5. The weak form follows from the strong one by two integrations by parts (in v_j and in w_j), each
     producing one `b·∇φ` term; GuillenSilvestre2025's `(∂_{v_j} − ∂_{w_j})[f(v)f(w)]` is the same bracket.
- **Needs.** §6.1, §6.9; HardSphereDynamicsAndKineticLimits §9.1; Mathlib integrals and derivatives.

**Carriers for `Suggested.lean`** (guidance; the design decides). Expressible now: the Kelvin–Stuart
function and its Liouville equation (Mathlib `Real.cosh`, `Real.log`, `AddCircle`); the axisymmetric
Biot–Savart kernel F and its elliptic-integral form (`TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc`);
the point-vortex vector field on the configuration space with the Hamiltonian identity; the Kelvin–Saffman
speed with `Real.eulerMascheroniConstant` and the translation identity; Reynolds, Rayleigh and Prandtl
numbers; the torus Sobolev norm by `UnitAddTorus.mFourierCoeff`; the long-time horizontal average with
`Filter.limsup`; Maxwellians (`HardSphere` Maxwellian of §9.1 scaled), the collision increment, the
finite momentum-transfer predicate with `MeasureTheory.Measure.toSphere`, and the Landau kernel matrix with
its trace and annihilation of z. Axisymmetry through `LinearIsometryEquiv` and `Orientation.rotation`; the
vortex filament through Mathlib `curveIntegral` and `VectorMeasure`. Steady Euler and MHD equations on
periodic slabs, mixing, anomalous dissipation, the L² distance on `D_μ(M)` (Tau Ceti `TauCeti.Diff`,
`TauCeti.riemannianVolume`) and the Boltzmann–Langevin process are README targets unless the design finds
their carriers sufficient. Headline candidates: Kelvin–Stuart solves `−Δψ = −e^(−2ψ)`; F equals the
elliptic-integral expression; the point-vortex field is the Hamiltonian field of H; the Kelvin–Saffman
translation formula; `Q(M, M) = 0` for every Maxwellian and cutoff kernel; the Landau kernel's trace and
kernel.

## Suppliers

All on main except FluidInterfacesAndBoundaryLayersDictionary, which is an open roadmap pull request
earlier in the merge order. Section ids were checked at main and at that pull request's head (892af34);
`roadmaps overlaps` finds no open pull request that drops or renumbers any of them.

- **IncompressibleFluids** (main): Conventions (Navier–Stokes scaling, solution concepts), §1.1 (weak
  divergence), §4.1 (weak and Leray–Hopf solutions on E, widened in §3.3), §4.3 (the Lamb–Oseen Check),
  §6.1 (vorticity, classical Euler, volume-preserving flow maps), §6.2 (Biot–Savart law and K₂).
- **FluidInterfacesAndBoundaryLayersDictionary** (open PR #6530, head 892af34): §1.1 (periodic slabs, the
  channel), §1.2 (no-penetration; flow past a disc and uniform-flow Checks), §1.3 (no-slip), §2.1
  (distributional Euler solutions on open sets and periodic slabs, stationary solutions), §2.2 (shear
  flows and monotonicity predicates), §6.1 (vorticity functions, steady convention).
- **HardSphereDynamicsAndKineticLimits** (main): §2.1–§2.2 (scattering, pre/post-collisional variables),
  §3.4 (free transport), §9.1 (Maxwellians), §10.2 (hard-sphere collision operator and weak form), §10.3
  (mild solutions).
- **CompressibleEulerEquations** (main): §1.2–§1.3 (Euler systems and their isometry invariance), §4.1
  (`Hᵏ_Λ`, a Check of §3.1).
- **QuasilinearHyperbolicSystems** (main): §5.3 (compressible ideal MHD; a Check of §2.2).
- **EllipticIntegrals** (main): Milestone 1 and Conventions (`TauCeti.Real.legendreK`,
  `TauCeti.Real.legendreEc`, modulus convention).
- **PDE** (main): §4.2 (D17, the coercive weak Dirichlet problem, for `Δ_k⁻¹`).
- **ClassicalErgodicTheory** (main): §3.6 (correlations, `IsExponentiallyMixing`; a Check of §3.4).
- **EllipticSystemsAndElasticity** (main): §10.1 (the stationary Stokes system; the infinite-Prandtl
  balance of §4.2).
- **DifferentialGeometry** (main): 3.5 (time-dependent flows), 12.3 (divergence), 12.4 (Riemannian volume,
  `d(ι_X dV) = (div X)dV`).
- **GeometricTopology** (main): §3.1 (the topological group `Diff(M)`).
- **ExponentialIntegrators** (main): Layer 1 (evolution families, for §6.7).
- **WienerChaosAndMalliavinCalculus** (main): Layer 1 (isonormal Gaussian processes, for §6.7).
- **Mathlib and Tau Ceti** at the pins: `LinearIsometryEquiv`, `Orientation.rotation`,
  `Orientation.rightAngleRotation`, `curveIntegral`, `MeasureTheory.VectorMeasure`,
  `Real.eulerMascheroniConstant`, `UnitAddTorus.mFourierCoeff`, `AddCircle.fourierCoeff`,
  `MeasureTheory.Measure.toSphere`, `IsPicardLindelof`; Tau Ceti `Orientation.biotSavartKernel`,
  `Orientation.scalarVorticity`, `TauCeti.IsSolenoidalOn`, `TauCeti.timeDependentFlowOf`, `TauCeti.Diff`,
  `TauCeti.riemannianVolume`, `TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc`.

Named by the filed text but not suppliers (see Scope): PlanePotentialFlowAndLift (PR #4677, closed
unmerged 2026-12-17), IncompressibleFlows (draft PR #237, not in the merge order),
HilbertTransformAndLittlewoodPaleyTheory §3.1 (dyadic rectangles, not torus balls), StochasticCalculus
(the stochastic Navier–Stokes forcing is a remark), OptimalTransport §5.9 and §7.4 (Brenier's theorems are
a consumer's).

## Consumers

Roadmaps on the theorems of the cited papers, each of which needs these sections to state its main
theorem: vortex rings in the vanishing-viscosity limit (GS24 Theorem 1.1: §§1.3–1.8); leapfrogging
(HHM25 Theorem 1.1: §1.5); vorticity blowup for compressible Euler (CCSV26 Theorem 1.1: §§1.1–1.2);
the classification of steady flows (EHSX26 Theorem 1.1: §2.1); compactly supported stationary flows that
are not locally radial (EFRS25 Theorem 1.3: §2.4); stability of Kelvin–Stuart vortices and magnetic
islands (LLZ26 Theorems 1.5–1.6: §§2.2–2.3); nonlinear inviscid damping (MZ24 Theorem 1.1: §§2.5–2.6);
exponential mixing and the Batchelor law (CR26 Theorem 1.2, Corollaries 1.3–1.4: §§3.1–3.4, §3.6); anomalous
dissipation (JS24 Theorems 1.1 and 1.5: §§3.2–3.3, §3.5); Nusselt-number bounds (CM25 Theorem 1.2 and
Corollary 1.3; OttoSeis2011: Layer 4); Shnirelman's and Brenier's theorems on the L² distance (§5.1);
monotonicity of the Fisher information and global smooth solutions (ISV26 Theorem 1.1;
GuillenSilvestre2025 Theorems 1.1–1.2: §§6.1–6.5, §§6.9–6.10); fluctuations and large deviations of the
hard-sphere gas (BGSS23 Theorems 2–3: §§6.3, 6.6–6.8). A later roadmap on HardSphereDynamicsAndKineticLimits'
"BBGKY and Boltzmann hierarchies" (its Downstream consumers) may also cite §6.3 and §6.6.

## Sources

All texts were read from legal places; each is recorded in `sources.toml` with its locators and
`cited_for`. Keys are the manifest's. Published numbering was not compared with the arXiv numbering
except where a `version_note` says so; locators are to the versions read, and printed page numbers are
read from the pages' own heads.

| Key | Work | Version read (licence class) | Used for |
| --- | --- | --- | --- |
| GS24 | T. Gallay, V. Šverák, Vanishing viscosity limit for axisymmetric vortex rings, Invent. Math. 237 (2024) | arXiv 2301.01092v3 (open-repository) | §1.1, §1.3–§1.4, §1.6–§1.8: (1.3)–(1.6), (2.1)–(2.7), Theorem 1.1 |
| CCSV26 | J. Chen, G. Cialdea, S. Shkoller, V. Vicol, Vorticity blowup in 2D compressible Euler equations, Duke Math. J. 175 (2026) | arXiv 2407.06455v1 (open-repository) | §1.1–§1.2: §1.1, (1.4)–(1.7) |
| HHM25 | Z. Hassainia, T. Hmidi, N. Masmoudi, Rigorous derivation of the leapfrogging motion for planar Euler equations, Invent. Math. 242 (2025) | arXiv 2311.15765v2 (open-repository) | §1.5: (1.1)–(1.4), §2 |
| EHSX26 | T. M. Elgindi, Y. Huang, A. R. Said, C. Xie, A classification theorem for steady Euler flows, Duke Math. J. 175 (2026) | arXiv 2408.14662v2 (open-repository) | §2.1: §1.1–§1.2, (1.1)–(1.4) |
| LLZ26 | S. Liao, Z. Lin, H. Zhu, On the stability and instability of Kelvin–Stuart cat's-eye flows, Invent. Math. 245 (2026) | arXiv 2304.00264v4 (open-repository; image-only, read by OCR) | §2.2–§2.3: (1.1)–(1.9), Theorem 1.6 |
| EFRS25 | A. Enciso, A. J. Fernández, D. Ruiz, P. Sicbaldi, A Schiffer-type problem for annuli with applications to stationary planar Euler flows, Duke Math. J. 174 (2025) | arXiv 2309.07977v2 (open-repository) | §2.4: (1.3)–(1.4) and the paragraph after, p. 4; Theorem 1.3 |
| MZ24 | N. Masmoudi, W. Zhao, Nonlinear inviscid damping for a class of monotone shear flows in a finite channel, Ann. of Math. 199 (2024) | arXiv 2001.08564v1 (open-repository) | §2.5–§2.6: (1.1)–(1.6), Theorem 1.1, §2 |
| CR26 | W. Cooperman, K. Rowan, Exponential scalar mixing for the 2D Navier–Stokes equations with degenerate stochastic forcing, Invent. Math. 243 (2026) | arXiv 2408.02459v1 (open-repository) | §3.1–§3.2, §3.4, §3.6: (1.1)–(1.5), Theorem 1.2, Corollaries 1.3–1.4 |
| JS24 | C. J. P. Johansson, M. Sorella, Anomalous dissipation via spontaneous stochasticity with a two-dimensional autonomous velocity field | arXiv 2409.03599v2 (open-repository; the v2 PDF carries a Duke University Press notice) | §3.2–§3.3, §3.5: (ADV-DIFF), (E), (AD), Remark 1.2, (1.2), Theorem 1.5 |
| OttoSeis2011 | F. Otto, C. Seis, Rayleigh–Bénard convection: improved bounds on the Nusselt number, J. Math. Phys. 52 (2011) | MiS preprint 6/2011 (institutional; answered request) | Layer 4: (1)–(4), (7), §1.1–§1.2 |
| CM25 | S. Chanillo, A. Malchiodi, Sharp bounds on the Nusselt number in Rayleigh–Bénard convection and a bilinear estimate by Coifman–Meyer, Invent. Math. 240 (2025) | arXiv 2001.01662v4 (open-repository; OCR; the arXiv title ends "via Carleson measures") | Layer 4: (1)–(6), Definition 1.1, Corollary 1.3 |
| Arnold1966 | V. Arnold, Sur la géométrie différentielle des groupes de Lie de dimension infinie…, Ann. Inst. Fourier 16 (1966) | Numdam scan (open-repository; answered request) | §5.1: §1, §9, (66)–(67), p. 340 |
| ISV26 | C. Imbert, L. Silvestre, C. Villani, On the monotonicity of the Fisher information for the Boltzmann equation, Invent. Math. 243 (2026) | arXiv 2409.01183v1 (open-repository) | §6.2, §6.4–§6.5: (1.1), (1.2), the kernels on p. 2, Theorem 1.1 |
| BGSS23 | T. Bodineau, I. Gallagher, L. Saint-Raymond, S. Simonella, Statistical dynamics of a hard sphere gas: fluctuating Boltzmann equation and large deviations, Ann. of Math. 198 (2023) | arXiv 2008.10403v2 (open-repository) | §6.3, §6.6–§6.8: (1.2.1)–(1.2.3), (1.3.3)–(1.3.7), (1.4.2)–(1.4.7), Definition 6.1.1 |
| GuillenSilvestre2025 | N. Guillen, L. Silvestre, The Landau equation does not blow up, Acta Math. 234 (2025) | arXiv 2311.09420v2 (open-repository; answered request) | §6.1, §6.9–§6.10: (1.1)–(1.2), Theorem 1.2 |
| Villani25 | C. Villani, Fisher information in kinetic theory (lecture notes, 2025) | arXiv 2501.00925v5 (open-repository; image-only, read by OCR) | §6.2, §6.4–§6.5, §6.10: (4.11)–(4.12), pp. 30–31 (hard-sphere σ-kernel, the momentum-transfer cross-section `∫B(1 − k·σ)dσ`, which is 2Λ); §5, (5.9)–(5.13), pp. 36–37 (weak form, level-set averaging); §23.2 with (23.5), pp. 111–112 (weak solutions; Landau weak form) |

Not used, by choice: Saffman's 1970 paper on viscous rings (paywalled; GS24 (1.5) states the formula with
its derivation's constant) and the classical texts on Rayleigh's equation and the Boussinesq system
(the papers above state everything the definitions need).

## Risks

1. **An open supplier.** FluidInterfacesAndBoundaryLayersDictionary is an open pull request (#6530, accepted
   in review, earlier in the merge order). A renumbering there moves the *Needs* lines of §§2.1–2.6 and
   §4.2; `roadmaps overlaps` currently finds none.
2. **A dormant competitor for the torus sections.** IncompressibleFlows (draft PR #237, review "needs
   changes", not in the merge order) plans periodic transport (Layer 3) and Leray–Hopf solutions on the
   unit torus (Layer 7). If it enters the merge order before this design, §3.2 and §3.3 should cite it and
   shrink to the differences (bounded data with `L²` velocities, forces, general lattices).
3. **Three OCR texts.** LLZ26, CM25 and Villani25 were read by OCR; their equation numbers, theorem numbers and page heads
   are legible, but formulas were checked by hand computation, not by the extraction. Published numbering
   was not compared for any arXiv version (version notes).
4. **The weak non-cutoff formulation.** ISV26 states its theorems for classical solutions; the weak
   formulation (smooth test functions, the cancellation by averaging over level sets, the Landau weak form) is read from Villani25, an OCR text of
   lecture notes, at the locators of the Sources table. The research articles that introduced the weak
   non-cutoff theory are paywalled and are not cited; if a reviewer asks for them, they are cited by locator
   only (`uncertified`).
5. **Unknown census papers.** Two filed definitions (the L² distance, anomalous dissipation) came without a
   listed paper; Arnold1966 and JS24 were chosen (JS24 treats exactly the two filed cases, scalars on 𝕋² and
   Navier–Stokes on 𝕋³).
6. **Lean carriers.** No real-order Sobolev space on a torus is pinned (§3.1 defines it by Fourier
   coefficients); `TauCeti.Diff` with boundary, vector measures along curves, σ-integrals over spheres and
   Gaussian processes indexed by test functions are available but heavy, so §§3.4–3.6, §5.1 and §§6.6–6.8
   are likely README targets only.
7. **Breadth.** Thirty-five sections across five subjects; each is short, but the design should keep the
   Checks to what is verified here rather than add theory, and keep every theorem of the papers out.
