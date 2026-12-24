# PORT-FluidMechanicsAndKineticTheoryDictionary: port report

## Result

- Branch: `roadmap/fluid-mechanics-and-kinetic-theory-dictionary`.
- Head commit: `da80ac981` ("FluidMechanicsAndKineticTheoryDictionary: roadmap (README, Suggested.lean, metadata)"),
  on top of `aec5bd7a3`, the worker's commit that applies the three supplier units.
- Files: `TauCetiRoadmap/FluidMechanicsAndKineticTheoryDictionary/README.md`, `Suggested.lean`, `metadata.toml`.
  Nothing else changed by this port.
- Build (`lake build TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary.Suggested`), last lines:

      ⚠ [8287/8288] Built TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary.Suggested (7.9s)
      Build completed successfully (8288 jobs).

  Warnings: 4, each `declaration uses 'sorry'` (lines 51, 69, 109, 128: the four headline theorems). No
  other message.
- Gate, on the committed tree:

      gate FluidMechanicsAndKineticTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
        note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)

  (A first run before the commit differed only in `dirty=1`, the uncommitted folder.)

## Draft pull request body

Add a dictionary of the definitions in which recent research on fluid mechanics and collisional kinetic
theory states its main theorems, each at the generality those theorems need and with the elementary facts
and computed Checks that pin it to the intended object. Layer 1 treats axisymmetric fields, the swirl,
axisymmetric flows without swirl, the Stokes stream function with the axisymmetric Biot–Savart law, the
point-vortex system, vortex filaments and the Kelvin–Saffman speed of a viscous ring; Layer 2 steady Euler
flows, incompressible ideal MHD with its planar flux-function form, Kelvin–Stuart vortices, locally radial
flows, the Rayleigh operator and inviscid damping; Layer 3 Sobolev norms of every real order, transport,
advection–diffusion and Leray–Hopf solutions on flat tori, exponential mixing, anomalous dissipation and
the Batchelor laws; Layer 4 Rayleigh–Bénard convection, long-time averages and the Nusselt number; Layer 5
the L² distance on volume-preserving diffeomorphisms; and Layer 6 Boltzmann collision kernels with and
without Grad's cutoff, the finite momentum-transfer condition, the space-homogeneous Boltzmann equation,
the Landau kernel and equation, and the linearized, Boltzmann–Langevin and tilted Boltzmann equations.
The acceptance test states four headline facts: the elliptic-integral form of the axisymmetric
Biot–Savart kernel, the Liouville equation for the Kelvin–Stuart function, the bound on the pairing kernel
that defines the collision operator without cutoff, and the divergence of the Landau kernel. The roadmap
builds on IncompressibleFluids, FluidInterfacesAndBoundaryLayersDictionary and
HardSphereDynamicsAndKineticLimits, and adds three sections to its suppliers: Reynolds numbers
(IncompressibleFluids §4.5), Maxwellians of every mass (HardSphereDynamicsAndKineticLimits §9.7), and
collision increments with the collision measure (HardSphereDynamicsAndKineticLimits §10.6). It serves the
roadmaps that will state the papers' theorems (vanishing viscosity for vortex rings, nonlinear inviscid
damping, scalar mixing, Nusselt bounds, Fisher-information monotonicity, fluctuations of the hard-sphere
gas), which cite its sections for their definitions; no such roadmap exists yet, and the filed target
names no single end goal.

## Dependencies still in pull requests

- FluidInterfacesAndBoundaryLayersDictionary (its §§1.1, 1.2, 1.3, 2.1, 2.2, 2.4 and 6.1). It is earlier in
  the merge order (line 522 of `ORDER.txt`; this roadmap is line 523).

No citation uses an id that only an open revision defines (`roadmaps overlaps`: none).

## End goal

The filed "Why it matters for the library" is a census statement (14 papers need these 29 definitions)
and opens with no end goal; the downstream consumers are roadmaps not yet written, and no supplier
statement names one. The Summary therefore names no end goal; it says that a roadmap on one of the
papers' theorems cites these sections for its definitions. The pull-request paragraph above says the same.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the form the brief asks for: four headline theorems,
each with `sorry`, and the five definitions with real bodies they need (`axisymmetricBiotSavartKernel`,
`kelvinStuart`, `halfAngleMoment`, `pairingKernel`, `landauKernel`); no API lemma, boundary case, mirrored
Check or example; no `set_option`, no sorry'd data. Its imports (`Mathlib.Analysis.InnerProductSpace.Laplacian`,
`Mathlib.Analysis.Normed.Lp.MeasurableSpace`, `Mathlib.MeasureTheory.Constructions.HaarToSphere`,
`TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Legendre`) exist at the pins and the gate's import
count is 0. The file is byte-identical to the package's. Every headline of the Summary is stated; the
module docstring says correctly that no headline is unstatable.

`#check @` of the nine declarations, appended to a scratch copy of the file and elaborated once
(`lake env lean`): the elaborated types carry `0 < s`; `0 ≤ ε`, `ε < 1`; `Measurable (Function.uncurry B)`,
`Differentiable ℝ φ`, `LipschitzWith M (fderiv ℝ φ)`, `v ≠ w`, finite half-angle moment; `z ≠ 0`,
`DifferentiableAt ℝ α ‖z‖`. The only section variable is the implicit dimension `{d : ℕ}`, which each
Layer 6 declaration mentions. Each type equals the README statement (§1.4, §2.3, §6.1, §6.4); nothing
changed. (A separate file that imports the module cannot see its declarations, since the file is a
`module` without `public`; hence the scratch copy.)

## Supplier replacements and duplication removals

- Supplier replacements: none needed. The three units of `additions/` stand in the suppliers on this branch
  (IncompressibleFluids §4.5 at line 584, HardSphereDynamicsAndKineticLimits §9.7 at line 824 and §10.6 at
  line 954) under the ids the package gave them. Current main (`cd6d21a`, read through `roadmaps grep`)
  still ends HardSphereDynamicsAndKineticLimits Layer 9 at §9.6 and has no IncompressibleFluids §4.5, so the
  ids are free there. The eight *Needs* lines that named the units by layer and title now cite the ids
  (the review's C01, below).
- Duplication removals: none. Sweep by object (`roadmaps grep -i --readme-only`, main and the 480 open
  heads) for: Kelvin–Stuart, Nusselt, Rayleigh–Bénard, point vortex, Landau kernel/equation/operator,
  Batchelor, inviscid damping, Rayleigh operator or equation, Stokes stream function, Boltzmann–Langevin,
  tilted Boltzmann, anomalous dissipation, vortex filament or ring, locally radial, momentum transfer,
  Saffman, non-cutoff or Grad's cutoff, exponential mixing, swirl, MHD, linearized Boltzmann,
  volume-preserving diffeomorphism, Arnold metric or L² distance, Prandtl or Rayleigh number, Reynolds
  number, steady or stationary Euler, Leray–Hopf, axisymmetric. Findings:
  - no match at all for Kelvin–Stuart, Nusselt, Rayleigh–Bénard, point vortex, Batchelor, Rayleigh
    operator, Boltzmann–Langevin, tilted Boltzmann, anomalous dissipation, vortex filament or ring, locally
    radial, Saffman, cutoff, swirl, linearized Boltzmann, Prandtl or Rayleigh number;
  - "Landau equation" on main only in a Ginzburg–Landau reference title (TaubesGromov); "momentum transfer"
    only as a "finite momentum set" (RelativisticQuantumFieldTheory); the hits of open #7627 are copies of
    those lines and of STATUS/PROGRESS files (a progress pull request on other roadmaps, never a
    dependency);
  - MHD on main: QuasilinearHyperbolicSystems §5.3 (compressible; cited and distinguished in §2.2) and
    IncompressibleFluids' scope list, which puts magnetohydrodynamics, Boussinesq, the periodic setting and
    the geometric Euler formulation on volume-preserving diffeomorphisms outside that roadmap;
  - steady Euler: IncompressibleFluids §6.1 (classical solutions on the whole space, cited by §2.1) and
    FluidInterfacesAndBoundaryLayersDictionary §2.1 (distributional stationary solutions, cited and
    compared in a Check of §2.1);
  - inviscid damping: FluidInterfacesAndBoundaryLayersDictionary names it only among its consumers;
  - Reynolds number: StokesReciprocity (a book title) and the open PlanarDeformingSwimmers (zero Reynolds
    number, no definition);
  - exponential mixing: ClassicalErgodicTheory §3.6 (Hölder observables, compared in §3.4) and unrelated
    ergodic roadmaps;
  - axisymmetric: two open roadmaps on rigid bodies and planar swimmers, about axisymmetric bodies, not
    fields.
- Pinned libraries, by object: no axisymmetric-field, swirl, Kelvin–Stuart, Nusselt, Reynolds,
  collision-kernel, Landau-kernel or Boltzmann declaration in the pinned Mathlib (`9a422c5`) or Tau Ceti
  (`f98bd9c`). The Tau Ceti declarations the README cites are used, not restated.

## Ownership against open work

The open roadmaps' files were searched through `roadmaps grep` as above, and `roadmaps overlaps` lists no
pull request that changes this roadmap, no dropped id and no second adder of the three supplier ids. The
closest open roadmap, FluidInterfacesAndBoundaryLayersDictionary, owns periodic slabs, wall conditions,
distributional Euler solutions, the Stokes problem on open sets, shear flows and vorticity functions; this
roadmap cites them and owns none of them. The open IncompressibleFlows (#237, draft) also plans transport and
Leray–Hopf solutions on the unit torus; it is on the brief's list of roadmaps never to be cited and in no
merge order, so §§3.2–3.3 are stated here, as the accepted review recorded for the human reviewers. No
declaration of `Suggested.lean` reuses the name of a declaration in another roadmap.

## Corrections applied in the port

From the accepted review (REV-PKG~2), whose remarks no later repair had applied:

- **C01** (*Needs* lines name the added units by title): the eight lines of §§1.7, 6.1, 6.2, 6.5, 6.6, 6.7
  and 6.8 now read `IncompressibleFluids §4.5`, `HardSphereDynamicsAndKineticLimits §§…, 9.7, …` and
  `… 10.6` (merged into the existing `§§` lists of the same roadmap). Dependencies, Scope and contracts
  already used the ids. The section check resolves them (0 findings).
- **C02** (§6.2's locator for its class of classical solutions): opened ISV26 at the pin's extraction.
  Theorem 1.1 (p. 3, `ISV26` line 118) speaks of "a solution f to (1.1)"; Theorem 1.6 (p. 5, lines
  283–286) of a "global classical solution"; Section 2.2 (p. 8, lines 447–453) uses smooth solutions with
  `⟨v⟩^q f ∈ L^∞` and calls them "the only notion of solution we need". §6.2 now says that the class is
  the roadmap's own choice and that ISV26 speaks of global classical solutions (Theorem 1.6, p. 5) and
  works with smooth solutions under weighted bounds (Section 2.2, p. 8), without naming a class; the
  locator "ISV26 Theorem 1.1, p. 3" is gone from that sentence.
- **N01** (§1.7's locator for `a₃`): GS24's extraction, lines 114–127, has `a₃(t) = ∫₀^t V(s) ds` as the
  last sentence of Theorem 1.1, p. 3. The locator now reads "GS24 (1.4)–(1.5), p. 2, and Theorem 1.1, p. 3,
  whose statement defines `a(t)`".
- **N02** (two last digits): §1.7's `½(1 − γ_E + log 2)` is quoted as `≈ 0.557966` (computed 0.5579657578);
  §6.1's hard-sphere integrals as `≈ 1.83743`.

From my own reading as an upstream reviewer:

- **Summary, third fact**: "averaging over the circles `{cos θ = c}`" → "over the level sets
  `{cos θ = c}`". The level sets of `σ ↦ ⟨k̂, σ⟩` on `S^(d−1)` are `(d−2)`-spheres (two points in `d = 2`),
  circles only in `d = 3`, and the fact is stated in every dimension (§6.1 says "level set").

Nothing else in the README was wrong, vacuous or unsourced on my reading; the checks below support that.

## Adversarial pass (port round)

The package's rounds (PKG, two package reviews, four red-team passes and their repairs) carry computed rows
for every section; I recomputed the four headline facts, the changed passages and the values a reader can
check by hand, with the results below (pure-Python quadrature and finite differences in the scratch
directory).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.4 elliptic form (`axisymmetricBiotSavartKernel_eq_legendre`) | s = 1, 2.5, 0.3; modulus read as parameter at s = 1 | F: 0.39317515, 0.18210786, 0.81141815; elliptic side equal to 10⁻¹³; parameter reading −0.17702565 | true; the negative control separates | none |
| §2.3 Liouville (`neg_laplacian_kelvinStuart`) | (ε, x, y) = (0.3, 0.7, −0.4), (0.5, 0, 0), (0.9, 3, 0.1) | −Δψ by differences −0.5298473, −0.3333333, −14.617082; −e^(−2ψ) −0.5298473, −0.3333333, −14.617082 | true | none |
| §6.4 divergence (`sum_fderiv_landauKernel`) | d = 3, α = r^(−1.3), z = (0.4, −0.7, 0.9) | differences (−0.6255480, 1.0947090, −1.4074830); formula the same to 10⁻¹⁰ | true | none |
| §6.1 bound (`abs_pairingKernel_le`) and subtracted form | d = 2, B = θ^(−3/2), v = (0.3, −0.2), w = (−0.4, 0.6), φ = e^(−|x − (0.2, 0.1)|²), M = 2 | subtracted K = −0.51979178, level-set iterated K = −0.51979178; Λ = 1.32257; bound 2.29906 ≥ 0.51979 | true; forms agree | none |
| §6.1 hypotheses `v ≠ w`, finite Λ | `v = w`; Λ = ∞ | k̂ undefined (Lean: `‖0‖⁻¹ = 0`); `toReal ∞ = 0` makes the right side 0 | both needed | none |
| §1.7 constants (N02) | γ_E = 0.5772156649 | ½(1 − γ_E + log 2) = 0.5579657578; V at Γ = 4π, r₀ = 1, νt = 1: 0.8283286 | values as quoted | N02 |
| §1.7 translation | V = A − c log s | ∫₀^t V = At − c(t log t − t) = tV(t) + ct, c = Γ/(8πr₀) | true | none |
| §1.7 locator (N01) | GS24 lines 114–127 | `a(t) = (0, 0, a₃(t))`, `a₃(t) = ∫₀^t V(s) ds`, inside Theorem 1.1 | locator corrected | N01 |
| §6.2 classical class (C02) | ISV26 lines 118–120, 283–286, 447–453 | Thm 1.1: "a solution f to (1.1)"; Thm 1.6: "global classical solution"; §2.2: `⟨v⟩^q f ∈ L^∞`, `D²f ∈ L^∞` | no class named in the source | reworded |
| Summary, level sets | d = 2, 3, 4 | `{⟨k̂, σ⟩ = c}` is two points, a circle, a 2-sphere | "circles" true only for d = 3 | reworded |
| §1.5 vortex pair | Γ₁, Γ₂ with Γ₁ + Γ₂ ≠ 0; Γ₂ = −Γ₁ | ż₁ = (iΓ₂/2π)w/|w|², ż₂ = −(iΓ₁/2π)w/|w|², ẇ = (i/2π)(Γ₁ + Γ₂)w/|w|²; common velocity −(iΓ₁/2π)w/d² | true | none |
| §2.1 pressure of the stream-function form | u = ∇^⊥ψ | (u·∇)u = ∇(|u|²/2) + ω u^⊥ = ∇(|u|²/2) − Δψ∇ψ, so p = −|u|²/2 + P, dP = Δψ dψ | true | none |
| §2.2 planar induction | general ψ, φ | u·∇φ = ψ_yφ_x − ψ_xφ_y = −{ψ, φ} | true | none |
| §2.3 bounds and limit | cosh y ≥ 1 | cosh y + ε cos x ≥ (1 − ε) cosh y; |u_ε| ≤ (1 + ε)/(1 − ε); ψ_ε − |y| → log(1/2) − ½ log(1 − ε²) | true | none |
| §2.6 Couette example | ω₁(0, y) = e^(−y²) | FT of ω₁(0)e^(−ity) at η is ω̂₁(0, η + t); ω̂₁(0, η) = √π e^(−η²/4); ‖ω₁‖ = (π/2)^(1/4) = 1.1195151 | true | none |
| §2.5 norm of Δ_k⁻¹ | k = 1 on [0, 1] | 1/(1 + π²) = 0.0919997 | true | none |
| §3.2 flow direction | constant field c | `timeDependentFlowOf c t 0 x` = curve through x at time t, read at 0: x − tc | true | none |
| §3.5 Remark 1.2 Check | u = ∇^⊥H, θ_in = H | ½‖θ − H‖² + κ∫‖∇θ‖² = κ∫⟨∇θ, ∇H⟩, Young: κ∫‖∇θ‖² ≤ κT‖∇H‖² | true | none |
| §3.6 shear Check | U = sin y, φ₀ = sin x | sin(x − t sin y) = Σ J_n(t) sin(x − ny); |k| ≤ 1 keeps n = 0 only: J₀(t)²‖φ₀‖² | true | none |
| §4.2 height-H rescaling | x = Hx′, t = H²t′ | −Δ′u′, ∇′p′, Ra T′ e_d gain H³ with Ra = H³; transport terms gain H² | true | none |
| §4.3 oscillating mean | t₀ = 10⁵ | ∫₀^{t₀} = (1 + t₀)(sin s₀ − cos s₀)/2 + ½; mean −0.6818597; limsup √2/2 | true | none |
| §4.4 conventions | rescaled pair | u′_dT′ − ∂′_dT′ = H(u_dT − ∂_dT), so Nu′ = H·Nu_H = Nu_phys | true | none |
| §5.1 disc Check | rotation path to R_π | ∫_disc |x|² = π/2; length π√(π/2) = 3.9374025; ‖R_π − id‖ = √(2π) = 2.5066283 | true | none |
| §6.1 hard-sphere σ-kernel | d = 3 | dσ = 4 cos α dω, cos α = sin(θ/2): r cos α dω = (r/4) dσ; ISV26's (r/2) b is 2^(d−2) = 2 times it | true | none |
| §6.2 Maxwellian integrability | Λ ≤ C(r^(−a) + r^m) | ∫₀ (r + r²) r^(−a) r^(d−1) dr < ∞ iff a < d + 1; log divergence at a = d + 1 | true | none |
| §6.8 Coulomb normalisation | d = 3, α = r⁻³ | b = −2z/|z|³, div b = −8πδ₀; Q_L = (a⋆f):∇²f − (div b ⋆ f) f = (a⋆f):∇²f + 8πf²; ∂_ij|x| = a_ij | true | none |
| Conventions, Maxwellian | d = 1, ρ = 2, T = 1 | 2/√(2π) = 0.7978846; ρ(2πT)^(−d/2)e^(−|v−u|²/2T) = ρM_{β,u} with β = 1/T (HardSphereDynamicsAndKineticLimits §9.1 has `(β/2π)^(d/2) exp(−β|v − u|²/2)`) | true | none |
| IncompressibleFluids §4.5 (added unit) | Lamb–Oseen at L = √(νt) | (1 − e^(−1/4))/(2π) = 0.0352049 | true | none |

## Checks run

Dependency check:

    depcheck: 109 roadmaps, 501 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citations (`roadmaps resolve` on the ported README, main `cd6d21a`): two leads,
HardSphereDynamicsAndKineticLimits §9.7 and §10.6 "found nowhere (checked main)". Both are the supplier
sections on this branch (lines 824 and 954 of that README), not yet on main. No Lean name found missing.

Library declarations, checked at the pins in `.lake/packages` (TauCeti `f98bd9c`, mathlib `9a422c5`, the
manifest's revisions), each with its namespace: the Tau Ceti names of the contracts
(`Orientation.biotSavartKernel`, `Orientation.scalarVorticity`, `Orientation.circularFlow`,
`Orientation.lambOseenVelocity`, `Orientation.fderiv_circularFlow_apply_self_add_gradient_circularPressure`,
`TauCeti.circularPressure`, `TauCeti.fderiv_apply_self_add_gradient_neg_norm_sq_div_two_eq_zero`,
`TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc`, `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`,
`TauCeti.UnitAddTorus.MemSobolev`, `TauCeti.UnitAddTorus.memSobolev_zero_iff`, `TauCeti.timeDependentFlowOf`,
`TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`, `TauCeti.SquareChartPartition.sobolevSpace`,
`TauCeti.SquareChartPartition.exists_norm_ofMemSobolev_le`, `TauCeti.exists_squareChartPartition`,
`TauCeti.instIsManifoldAddQuotient`, `Submodule.instCompactSpaceOrbitRelQuotient`,
`Submodule.orbitRelQuotientMetric`, `Submodule.FlatQuotient`, `Submodule.flatQuotientHomeomorph`,
`Submodule.map_riemannianVolume_flatQuotient`, `ZLattice.quotientHaar`, `TauCeti.FlatTorus`, `TauCeti.Diff`,
`TauCeti.riemannianVolume`) and the Mathlib names (`crossProduct`, `curveIntegral`,
`MeasureTheory.VectorMeasure`, `Real.eulerMascheroniConstant`, `IsPicardLindelof`, `AddCircle.fourierCoeff`,
`UnitAddTorus.mFourierCoeff`, `IsZLattice`, `MeasureTheory.Lp.fourierTransformₗᵢ`,
`MeasureTheory.Measure.toSphere`, `Matrix.vecMulVec`, `Submodule.starProjection`, `Laplacian.laplacian`,
`InnerProductSpace.instLaplacian`, `ProbabilityTheory.IsGaussianProcess`, `TemperedDistribution.MemSobolev`,
`Orientation.rotation`, `Orientation.rightAngleRotation`, `Filter.limsup`) all exist at the files the
contracts give.

Supplier sections, each heading found (main, or FluidInterfacesAndBoundaryLayersDictionary at its open head
`892af34`):

| section of this roadmap | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes (line 774) | yes | classical solutions, vorticity, flow maps |
| 1.2, 1.4, 1.5 | IncompressibleFluids §§4.3, 6.2 | yes (527, 826) | yes | Lamb–Oseen, `K₂` |
| 1.7 | IncompressibleFluids §4.5 | yes, on this branch (584) | yes: `Re_Γ = Γ/ν` | added unit; C01 |
| 3.2, 3.3 | IncompressibleFluids §§1.1, 4.1 | yes (120, 455) | yes | |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes (42) | yes | |
| 1.1, 1.2 | CompressibleEulerEquations §§1.2, 1.3 | yes (208, 242) | yes | |
| 3.1 | CompressibleEulerEquations §4.1 | yes (725) | yes | a Check |
| 1.4 | EllipticIntegrals §1.1 | yes (133) | yes | |
| 2.1–2.6, 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 6.1 | yes, open head (133, 162, 253, 306, 350, 493, 1003) | yes; §2.4 read this round: `−Δu + ∇p + λu = F`, `div u = 0` on open sets | |
| 2.2 | QuasilinearHyperbolicSystems §5.3 | yes (806) | yes | a Check |
| 2.5 | PDE §4.2 | yes (1969) | yes | |
| 3.1, 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3 | yes (41, 62, 75) | yes: `FlatTorus L`, quotient Haar measure of mass the covolume | read this round |
| 3.2 | HardSphereDynamicsAndKineticLimits §§3.4, 8.1, Conventions "Transport sign" | yes (222, 629, 33) | yes: `W(t) = W⁰ ∘ T_{−t}` | |
| 6.1, 6.3, 6.7 | HardSphereDynamicsAndKineticLimits §§2.1, 2.2 | yes (118, 142) | yes | |
| 6.8 | HardSphereDynamicsAndKineticLimits §9.1 | yes (713) | yes: `M_{β,u} = (β/2π)^(d/2) exp(−β|v − u|²/2)` | read this round |
| 6.1, 6.2, 6.8 | HardSphereDynamicsAndKineticLimits §9.7 | yes, on this branch (824) | yes | added unit; C01 |
| 6.1, 6.2, 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §§10.2, 10.3 | yes (881, 902) | yes: kernel `⟨w − v, ω⟩₊`, weak form with ¼, mild solutions | read this round |
| 6.1, 6.5, 6.6, 6.7 | HardSphereDynamicsAndKineticLimits §10.6 | yes, on this branch (954) | yes | added unit; C01 |
| 3.4 | ClassicalErgodicTheory §3.6 | yes (1362) | yes | a Check |
| 3.2, 5.1 | DifferentialGeometry §§3.5, 12.3, 12.4 | yes, bold item labels (1326, 2895, 2920) | yes | |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes (1082) | yes | |
| 5.1 | GeometricTopology §3.1; OptimalTransport §§5.9, 7.4 | yes (1255; 1425, 2164) | yes | |
| 6.6 | ExponentialIntegrators §1.1; WienerChaosAndMalliavinCalculus §1.1 | yes (74; 110) | yes | |
| 3.6 | StochasticCalculus §1.1; HilbertTransformAndLittlewoodPaleyTheory §§3.1, 3.2 | yes (658; 63, 71) | yes | |

## metadata.toml

`topic = "math.AP"`, `core = true`, as in the package. The roadmap builds definitions of partial differential
equations of fluid mechanics and of collisional kinetic equations (analysis), the area of
IncompressibleFluids, CompressibleEulerEquations and QuasilinearHyperbolicSystems on main, which carry the
same two lines. Its kinetic sections are definitions of PDE (collision operators, weak and mild solutions),
not lattice models of statistical mechanics.

## Unresolved

- Nothing blocking. Points for a human, carried from the accepted review: who owns transport and Leray–Hopf
  solutions on tori, should the never-cite IncompressibleFlows ever reach main (§§3.2–3.3 here); and the
  licence class of OttoSeis2011 (institutional preprint server) and of JS24 and Villani25 (arXiv only).
- Main moved from `5006ff2` to `cd6d21a` after the branch point. The checkout here has no `cd6d21a`, and I
  did not fetch. `roadmaps grep` on that main shows the supplier layers still ending at
  HardSphereDynamicsAndKineticLimits §9.6 and with no IncompressibleFluids §4.5, so the added ids are free.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Layer 1: Axisymmetric flow | §1.1 | reworded: centre or axis arbitrary (filed: origin, fixed axis); Checks 1–4 carried, Check 4 cited: CompressibleEulerEquations §1.3 (isometry invariance, case `w = 0`, `a = 0`) |
| Layer 1: Swirl velocity | §1.2 | same |
| Layer 1: Axisymmetric flow without swirl | §1.3 | same |
| Layer 1: Stokes stream function | §1.4 | reworded: "decaying vorticity" is a stated integrability condition; "a combination of complete elliptic integrals" is the headline `axisymmetricBiotSavartKernel_eq_legendre` |
| Layer 1: Point-vortex system | §1.5 | same; the filed citation "PlanePotentialFlowAndLift (pr 4677) point vortex" is refused by the dependency check (that roadmap is not on main, not open and in no merge order) and the point-vortex velocity is cited: IncompressibleFluids §6.2 and Tau Ceti `Orientation.biotSavartKernel` |
| Layer 1: Vortex filament | §1.6 | same |
| Layer 1: Kelvin–Saffman vortex-ring speed | §1.7 | same; the filed "Reynolds number (IncompressibleFluids, planned after §4.3)" is cited: IncompressibleFluids §4.5, the section this roadmap adds at the end of that roadmap's Layer 4; *Needs* now by id (C01), locator of `a₃` corrected to GS24 Theorem 1.1 (N01) |
| Layer 2: Steady Euler flow | §2.1 | reworded: also on periodic slabs; the stream-function equivalence carried with its hypotheses; the filed "FluidInterfacesAndBoundaryLayers" units cited: FluidInterfacesAndBoundaryLayersDictionary §§1.2, 6.1 (the name the board gave that text); the filed PlanePotentialFlowAndLift §§1.2, 2.1 refused as above, the flow past a disc cited from FluidInterfacesAndBoundaryLayersDictionary §1.2 |
| Layer 2: Ideal magnetohydrodynamics equations | §2.2 | reworded: "become" carried as "imply", with the exact converse beside it; the weak form written out; Check 4 made explicit for static solutions of the planar form |
| Layer 2: Kelvin–Stuart vortex | §2.3 | same; Check 1 is the headline `neg_laplacian_kelvinStuart` with its route |
| Layer 2: Locally radial flow | §2.4 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~1b/C05 (filed "Equivalently, on each U_k the stream function is radial about c_k" → the equivalence under local integrability of `r a_k(r)`) and RT-FluidMechanicsAndKineticTheoryDictionary~2b/C03 (filed "the support of v is the union of the closures of the U_k" → "is then contained in the union of the closures of the `U_k`"); the filed IncompressibleFlows Layer 12 citation refused (never-cite list) and replaced by FluidInterfacesAndBoundaryLayersDictionary §2.1 |
| Layer 2: Rayleigh operator | §2.5 | reworded: real `k ≠ 0`, complex `L²`, and the whole line for the strip; "PDE (Dirichlet problem on an interval)" cited: PDE §4.2 |
| Layer 2: Inviscid damping | §2.6 | reworded: for velocity–pressure solutions of FluidInterfacesAndBoundaryLayersDictionary §2.1 (the IncompressibleFlows Layer 8 citation refused, never-cite list); definition and Checks 1–4 as filed |
| Layer 3: Exponential mixing of a passive scalar | §3.4 (with §§3.1–3.2) | reworded: `s′ ≥ 0` (the filed `s′ > 0` included); tori and compact boundaryless manifolds; "Mathlib Bessel-potential Sobolev spaces" on tori cited: Tau Ceti `TauCeti.UnitAddTorus.MemSobolev`, §3.1 being its lattice-torus Hilbert variant; the filed IncompressibleFlows Layer 3 refused, transport stated in §3.2 |
| Layer 3: Anomalous dissipation | §3.5 (with §§3.2–3.3) | same; the IncompressibleFlows Layers 3, 4, 7 citations refused, the torus notions stated in §§3.2–3.3 |
| Layer 3: Batchelor spectrum | §3.6 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~2b/C01 (filed "The cumulative law is weaker than the shell-by-shell Batchelor spectrum" → "For a measure with `E|φ̂(ξ)|² < ∞` for every ξ, the shell-by-shell law implies the cumulative one"); "a stationary law may replace the time limits" carried as a measure on mean-zero distributions; Checks 1–2 as filed |
| Layer 3: Rayleigh number | §4.1 | same (in Layer 4 with the other convection notions) |
| Layer 3: Rayleigh–Bénard convection | §4.2 | reworded: `d ≥ 2`, any lattice or none, time interval `[0, t₁)`; the period cell `[0, H]²` attributed to CM25; EllipticSystemsAndElasticity Layer 10 cited as §10.1, and the Stokes balance also cited to FluidInterfacesAndBoundaryLayersDictionary §2.4 |
| Layer 3: Long-time horizontal average | §4.3 | reworded: "the papers' case is C = [0, H]²" carried as CM25's case beside OttoSeis2011's arbitrary square |
| Layer 3: Nusselt number | §4.4 | reworded: "for a solution" stated as a global solution on a horizontally periodic layer, the domain of the filed long-time average |
| Layer 4: L² distance on the volume-preserving diffeomorphism group | §5.1 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~1a/C04 (filed "piecewise C¹ path …, jointly smooth in (s, x)" → "continuous in `(s, x)` and smooth in `(s, x)` on each piece of a finite subdivision"); the IncompressibleFlows Layer 3 citation refused, the divergence-free Check routed through DifferentialGeometry §12.4 |
| Layer 5: Boltzmann collision operator | §6.1 | same; the `K_φ` bound is the headline `abs_pairingKernel_le` (the filed `C‖φ‖_{W^{2,∞}}` made explicit); ISV26 (1.1) cited for the quadratic case; *Needs* by id (C01); Check value quoted as 1.83743 (N02) |
| Layer 5: Boltzmann equation | §6.2 | same: filed weak solutions and Checks 1–3 as filed (Check 3's converse carried with a witness and the Cauchy theory recalled from MW99); the README's own classical class reworded (C02); *Needs* by id (C01) |
| Layer 5: Finite momentum-transfer condition | §6.3 | same |
| Layer 5: Landau collision kernel | §6.4 | reworded: ℝ^d, `d ≥ 2`, with the filed ℝ³ values; the divergence `b` of the filed Landau-equation entry is the headline `sum_fderiv_landauKernel` |
| Layer 5: Linearized Boltzmann operator | §6.5 | same; the filed need "Collision increment" is cited: HardSphereDynamicsAndKineticLimits §10.6 (added unit), *Needs* by id (C01) |
| Layer 5: Boltzmann–Langevin equation | §6.6 | same; *Needs* by id (C01) |
| Layer 5: Tilted Boltzmann equation | §6.7 | same; *Needs* by id (C01) |
| Layer 5: Landau equation | §6.8 | reworded: ℝ^d, `d ≥ 2`, with the filed ℝ³ Coulomb case; Maxwellians of every mass cited: HardSphereDynamicsAndKineticLimits §9.7, *Needs* by id (C01) |
| Builds on: "§9.1 Maxwellians and the widening after it" | HardSphereDynamicsAndKineticLimits §9.7 | cited: the section this roadmap adds at the end of that roadmap's Layer 9 |
| Builds on: "§10.2 … the collision-increment unit after it" | HardSphereDynamicsAndKineticLimits §10.6 | cited: the section this roadmap adds at the end of that roadmap's Layer 10 |
| Builds on: IncompressibleFlows (pr 237) and PlanePotentialFlowAndLift (pr 4677) | §§1.5, 2.1, 2.4, 2.6, 3.2–3.5, 5.1 | refused by the dependency check (IncompressibleFlows is on the never-cite list and in no merge order; PlanePotentialFlowAndLift is not on main, not open, in no merge order); recorded as this brief records a supplier gap under `--supplier-gaps add`, by writing the statement: what they would have supplied is stated here (§§3.2–3.3) or cited from FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids and Tau Ceti |
| Builds on: FluidInterfacesAndBoundaryLayers (proposed units) | §§2.1–2.6, 4.2 | cited: FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 1.3, 2.1, 2.2, 2.4, 6.1, the name the board gave that text |
| Builds on: the other roadmaps and Mathlib areas | §§1.1–6.8 | same: cited as filed, with section ids |
| Rules for this roadmap | whole README | same for one place per notion, no gaps (three supplier sections) and one numbered section per definition with its *Needs* line. The rule on Suggested.lean (declare every expressible definition and the short checks) is not followed: the binding principle makes `Suggested.lean` the acceptance test of the headline theorems with only the definitions they need, and keeps definitions, API facts and Checks in the README |

## Beyond the filed text

Unchanged from the package and its repairs (their reports list each item): the four Lean headline statements
and their definitions; the subtracted form of `K_φ` and the half-angle moment Λ as named objects; the
Checks and negative controls the rounds added; the three supplier sections; §§3.1–3.3 (Sobolev norms,
transport and advection–diffusion, Leray–Hopf solutions on flat tori), which the filed IncompressibleFlows
citations would have supplied. The port adds only:

- §6.2: the sentence that its classical class is the roadmap's choice, with the ISV26 locators Theorem 1.6,
  p. 5, and Section 2.2, p. 8 (both opened in the extraction).

## Doubts about the filed text

No new doubt. The package's doubts stand as its reports list them: the filed stream-function equivalence
needs its hypotheses (§2.1); "the support of v is the union of the closures" is false (corrected, see the
table); the filed "piecewise C¹ … jointly smooth" regularity of §5.1 is inconsistent (corrected); "the
cumulative law is weaker" needs finite low-mode moments (corrected); "the whole vertical velocity" in
inviscid damping identifies with the nonzero modes only when `⟨U^y⟩ = 0`, which holds on the channel and on
the strip when `U^y(t) ∈ L²` (carried as filed, the README's fact under it stating the hypothesis).

## Suspicious text

None. No fetched text, file, report or pull request asked for an action.


Pull request: #8428 (roadmap/fluid-mechanics-and-kinetic-theory-dictionary at da80ac9)
