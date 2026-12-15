Verdict: design
Name: FluidInterfacesAndBoundaryLayersDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap for incompressible flow at walls and at interfaces: the settings that
IncompressibleFluids (main) names as outside its scope in its "Scope and ownership" ("domains with
boundary and every boundary condition (the Stokes operator on a domain, no-slip, boundary
layers); the periodic setting; … free boundaries and water waves; … vortex patches and vortex
sheets"). It states definitions, each at the generality the research papers that use it need, and
with each definition a few checks (a computed value, a degenerate case, agreement with an existing
roadmap's narrower notion, a non-example). It states no theorem of a paper: no existence,
bifurcation, well-posedness, stability, singularity formation, inviscid-limit or boundary-layer
justification result, and no theorem whose proof is a research result. Where a definition is
well defined only because of a theorem (the Stokes resolvent, Weyl's existence of the Blasius
function, the existence of a vorticity function without stagnation points), the definition is
phrased so that it does not presuppose the theorem, and the theorem is cited as a remark, not
stated.

**What it owns** (one numbered section each, with its own *Needs* line so a consumer can cite it
alone; the section list and its order are in Final targets):

- walls: the periodic channel; solenoidal fields with the no-penetration condition and the
  solenoidal spaces `Lᵖ_σ(Ω)`, `L^∞_σ(Ω)`, `C_{0,σ}(Ω)` on a domain; the no-slip condition; shear
  flows (plane, strip, periodic channel, flat torus);
- weak (distributional) solutions of the incompressible Euler equations on an open space–time set
  and on a domain with the no-penetration condition — a notion the filed text takes from
  IncompressibleFlows (open draft PR #237, Layer 12), which states it only on the torus and on
  Euclidean space in the energy class, and which no roadmap on main states (see Suppliers);
- Yudovich solutions on planar domains (widening IncompressibleFluids §6.5, which is `Ω = ℝ²`);
- the Stokes operator with no-slip condition on a domain, on `Lᵖ_σ`, `L^∞_σ` and `C_{0,σ}`
  (widening IncompressibleFluids §1.4 and IncompressibleFlows #237 Layer 4, which have no
  boundary);
- material interfaces: the kinematic boundary condition (smooth interfaces, and Lipschitz
  interfaces with corners), vortex sheets;
- active scalars: the generalized SQG family on the plane, the flat torus and the half-plane, and
  patch solutions, with Euler vortex patches as the `α = 0` member;
- free boundaries: the (gravity) water-wave equations with their variants, the Taylor coefficient
  and the Rayleigh–Taylor sign condition (classical, and degenerate at a corner);
- steady free-surface flows: vorticity functions, the Bernoulli (dynamic) boundary condition,
  steady periodic gravity water waves with vorticity, solitary waves and overhanging waves;
- boundary layers: the Prandtl equations (unsteady and stationary, with no-slip, matching and
  inflow data), the Prandtl scaling of the stationary Navier–Stokes equations near a wall, and the
  Blasius and Falkner–Skan similarity profiles.

**Boundaries with other roadmaps** (cited by section, never restated):

- IncompressibleFluids (main) owns, on the whole space `E`, the weak divergence and the solenoidal
  subspace (§1.1), the Leray projection (§1.2–§1.3), the solenoidal Sobolev spaces and the
  whole-space Stokes operator `−ℙΔ = −Δ` on `H²_σ` (§1.4), the vorticity with its planar
  identification and classical Euler solutions (§6.1), the Biot–Savart law (§6.2), the
  whole-plane Yudovich solution (§6.5) and the whole-space Stokes semigroup (§2.2). Tau Ceti
  implements much of it (`TauCeti.HasWeakDivergenceOn`, `TauCeti.IsSolenoidalOn`,
  `Orientation.IsYudovichSolution`, `Orientation.biotSavartKernel`,
  `Orientation.scalarVorticity`, `TauCeti.IsEulerHsSolution`, `TauCeti.stokesSemigroup`).
  Every section here that widens one of these says so and has a Check recovering it.
- PDE (main) owns the Sobolev classes on open sets and `W^{1,p}_0` (§1.2), the Lipschitz-domain
  predicate, trace and extension (§1.6), Hölder spaces on open sets (§1.7), the Green functions
  and Perron's method, including the planar half-plane Green kernel by reflection (§3.4), and the
  weak Dirichlet problem (§4.2). FunctionSpacesOnDomainsAndBoundaries (main) owns the traces on
  Lipschitz boundaries (Layer 3); GeometricMeasureTheory §6.2 owns the divergence theorem on
  bounded Lipschitz domains.
- EllipticSystemsAndElasticity (main) §10.1 owns the stationary Stokes system on bounded Lipschitz
  domains with Leray's formulation and the pressure; GeneralEllipticBoundaryProblems (main) §9.2
  owns the stationary Stokes system on smooth domains. GeneralEllipticBoundaryProblems names "the
  Stokes operator, its semigroup and the Navier–Stokes equations on domains" as outside its scope,
  EllipticSystemsAndElasticity's Scope and ownership says that its Layer 10 is stationary, and PDE
  plans no Stokes operator either (its scope: "every statement below is scalar"). So the Stokes
  operator on a domain is unowned, although IncompressibleFlows #237 ("Mathematical scope and conventions")
  assigns "Stokes-domain questions" to PDE. The design should say so in its Scope.
- OneParameterSemigroups (Completed) owns `C₀` semigroups, generators and resolvents (Part A);
  Tau Ceti carries `LinearPMap.resolventSet`. It owns neither analytic (non-`C₀`) semigroups nor
  sectorial operators nor pseudo-resolvents; GeneralEllipticBoundaryProblems §6.2 states
  sectoriality of its realizations and leaves analytic semigroups outside. The Stokes section here
  needs only what it can state with these (see Final targets, §2.4).
- PlanePotentialFlowAndLift (open PR #4677, not in the merge order) owns complex potentials,
  streamlines of potential flow, Bernoulli's pressure `C − ρ‖W‖²/2` for steady irrotational flow
  (§1.2) and the flow past a cylinder (§2.1–§2.2). The Bernoulli boundary condition here is the
  free-surface condition, a different notion. The filed no-penetration Check that cites §2.1
  states the flow past a disc in its own words here (§1.2 Check 4) and cites #4677 only for
  comparison, so nothing waits for #4677.
- IncompressibleFlows (open draft PR #237, not in the merge order) plans torus and whole-space
  theory: the torus Stokes operator (Layer 4), torus Yudovich theory (Layer 8), energy-class weak
  Euler solutions (Layer 12) and periodic shear flows as examples (Layer 13). On the torus this
  roadmap has only definitions with their Checks (the torus gSQG law, torus shears, EPP25's
  periodic vortex sheet). Its weak Euler solutions on open sets and its shear flows are the general
  forms, and the design must state how #237's narrower forms are recovered if #237 merges first
  (Risks).
- RieszPotentialTheory (main) owns the Riesz kernels `|x − y|^{α−n}` and their potentials. The
  gSQG velocity kernel on the plane is `∇^⊥` of a Riesz kernel, and its normalisation is taken
  from there. Tau Ceti's `TauCeti.rieszPotential` is the `ℝ≥0∞`-valued potential of `‖f‖` used
  for estimates, not a signed operator, so the velocity is stated by its kernel. The torus
  multiplier is stated directly.

**Generality decisions** (the filed wording is narrower or inconsistent in these places; the
general form is the target and the filed case becomes a Check):

1. *Order of construction.* The filed "Layer 1 … Layer 11" is the census order, not a dependency
   order, and two of its *Needs* lines run backwards: "Steady water wave" (filed Layer 3) uses a
   vorticity function, the Bernoulli condition, shear flows and the periodic channel (filed Layers
   6 and 11), while "Vorticity function" and "Bernoulli boundary condition" list "Steady water
   wave" in their *Needs* (a cycle); "Yudovich solution" lists "Patch solution" in its *Needs*,
   whereas an Euler vortex patch is a Yudovich solution (the dependence runs the other way). The
   design orders the sections by the mathematics; Final targets gives one order with no cycle.
2. *No-slip has no section.* The filed scope names "the no-penetration and no-slip conditions",
   and the Prandtl equations, the Prandtl scaling and the Stokes operator use no-slip, but no
   entry defines it. It gets its own section (trace sense on Lipschitz domains, pointwise for
   fields continuous up to the boundary, with moving-wall data).
3. *No-penetration on unbounded domains.* The filed definition takes `u ∈ Lᵖ(Ω)`, which makes its
   own Check 3 examples (a shear flow `(U(y), 0)` on the strip, the flow past a disc) non-examples,
   since neither is in `Lᵖ` of an unbounded domain unless it vanishes. The condition is stated
   for `u` locally integrable up to the boundary (`u ∈ L¹(Ω ∩ K)` for every compact `K ⊆ ℝ^d`),
   which is all `∫_Ω u·∇φ` needs for `φ ∈ C_c^∞(ℝ^d)`; the spaces `Lᵖ_σ(Ω)` are then defined from
   it.
4. *Weak Euler solutions.* The filed vortex-sheet and shear-flow entries call their fields
   "stationary weak Euler solutions" and cite IncompressibleFlows #237 Layer 12, which is an open
   draft, energy-class and torus/whole-space only. A vortex sheet `sign(x_d)e₁` is not in any
   global `L²`, so the notion needed is the distributional one on an open space–time set with
   `v ∈ L²_loc`, `p ∈ L¹_loc` (and the pressure-free form against solenoidal test fields), plus
   the version on a domain with no-penetration. It is stated here.
5. *The `∇^⊥` convention for gSQG.* The filed velocity `u = ∇^⊥(−Δ)^{−1+α}θ` does not fix `∇^⊥`.
   IncompressibleFluids §1.1 (Check) uses `∇^⊥ψ = (−∂₂ψ, ∂₁ψ)`, under which `curl ∇^⊥ψ = Δψ`; with
   that convention the filed formula at `α = 0` gives `curl u = −θ`, so its `α = 0` member is the
   Euler vorticity equation for `θ = −ω`, not `θ = ω`. Zlatoš (Zla25, (1.2)) writes
   `u = −∇^⊥(−Δ)^{−1+α}θ` with `∇^⊥ = (∂₂, −∂₁)`, and the paper's half-plane kernel (1.3) uses
   `y^⊥ = (y₂, −y₁)`, noting that the conventions differ by `θ ↦ −θ`. The dictionary fixes one
   convention, consistent with IncompressibleFluids §6.1–§6.2 and Tau Ceti's `biotSavartKernel`, so
   that the `α = 0` member with `θ = ω` is the Euler vorticity equation, and records every paper's
   sign as a conversion Check.
6. *Stream-function sign in steady water waves.* The water-wave papers write the velocity
   `(ψ_Y, −ψ_X)` (WW24, after (2.3d)), which is `−∇^⊥ψ` in IncompressibleFluids' convention, so
   `ω = −Δψ` there (the filed "Vorticity function" entry says so correctly). The design states the
   steady sections in the papers' convention and gives the conversion once.
7. *One normalization of the Bernoulli constant.* The filed "Steady water wave" writes
   `|∇ψ|² + 2gy = Q` (its Check 1 gets `Q = λ²`), the filed "Bernoulli boundary condition" and
   "Solitary water wave" write `½|∇ψ|² + gY = Q` (laminar `Q = c²/2`), and WW24 (2.3b) writes
   `½|∇ψ|² + g(Y − h) = Q` with `Q = λ²/2` at a laminar flow. DdPMW26 (1.3) writes
   `½|∇Ψ|² + g x₂ = C` with `x₂` measured from the asymptotic surface. The dictionary uses one
   form, `½|∇ψ|² + gY = Q` in the coordinates of the problem (DdPMW26's), and states the others as
   conversions: WW24's shifts `Q` by `gh`, and the filed `|∇ψ|² + 2gy = Q` doubles it.
8. *Stationary Prandtl inflow data.* "Inflow data at `x = 1` on `(1, 1 + L)`" is one paper's
   normalisation. The stationary problem is posed on `(x₀, x₀ + L) × (0, ∞)` (or `(x₀, ∞)`) with
   data `U(x₀, ·) = U₀`, for any `x₀`; Iyer–Masmoudi's global paper takes `x₀ = 0` (IM26, (1.13))
   and the Blasius shift `x₀ = 1` (IM26, (1.24)). The filed phrase comes from the reversal paper
   (IM26b, (1.1)), where the data are not inflow data at `x = 1` alone: with reversed flow, `U` is
   prescribed at `x = 1` where the flow is forward and at `x = 1 + L` where it is reversed (IM26b,
   (1.21)–(1.24)). Both kinds of data are predicates of the stationary section.
9. *The Stokes operator on `L^∞_σ`.* The filed text says the operator "generates the Stokes
   semigroup". On `L^∞_σ(Ω)` the Stokes operator is not densely defined, since its domain lies in
   `C_{0,σ}(Ω)` (GS26, p. 4), so the bounded analytic semigroup of GS26 Corollary 1.5 is not
   strongly continuous at `t = 0`. OneParameterSemigroups owns only `C₀` semigroups. The section
   defines the operator without presupposing any estimate (as the part of the `L²` form operator,
   §2.4) and states sectoriality and generation as remarks with citations, never as a generation
   statement on `L^∞_σ` through OneParameterSemigroups. The filed definition "through this
   injective pseudo-resolvent" on a sector presupposes GS26's Theorem 1.1; the definition here
   does not.
10. *Yudovich solutions on multiply connected domains.* With `ψ = 0` on every boundary component
    the velocity's circulations round the holes are fixed implicitly; the general velocity with
    vorticity `ω` and no-penetration is determined by `ω` together with the circulation round each
    bounded component of the complement. The general definition carries these circulations as data
    (constant in time for Euler); the simply connected case (the half-plane, the disc, `ℝ²`) needs
    none and is the papers' case. The papers' channel `𝕋 × [0, 1]` (DEJ24, MZ24) has one such
    datum, the circulation along the horizontal cycle.
11. *The gSQG parameter.* The filed "include the paper's torus range α ≥ 1/2" takes DEJ24's
    parameter for the filed one. DEJ24 (3.11) writes `u = ∇^⊥(−Δ)^{−α}ω` on `𝕋²` with
    `α ∈ [1/2, ∞)`, `α = 1/2` SQG and `α = 1` Euler, so its `α` is `1 − α` in the filed formula, and
    its range is `α ≤ 1/2` there (SQG, through Euler, to smoother laws). In the filed parameter,
    `α ≥ 1/2` would run from SQG towards more singular laws, which no listed paper uses. The torus
    definition allows every real `α`, so the correction loses nothing.
12. *Patches may be nested.* The filed "finite signed sum … with disjoint bounded patches" is
    narrower than KYZ17 Definition 1.2. There only the boundaries must be pairwise disjoint Jordan
    curves; `Ω₂ ⊆ Ω₁` with `θ₂ = −θ₁` (a patch with a hole) is allowed (KYZ17, p. 6), and
    half-plane patches may touch the wall (Zla25, p. 2).

## Final targets

Twenty-three sections in seven layers: the twenty-one filed definitions, plus no-slip (decision 2) and distributional Euler solutions (decision 4). Every section is a definition with its elementary facts and Checks; none states a theorem of a paper. The numbering is a proposal; the order is what the definitions need. Locators are to the versions read, recorded in `sources.toml` (printed page numbers equal PDF page numbers in every text cited). Every Check below was verified by hand in triage; "(filed)" marks a filed Check kept, "(filed, corrected)" one repaired, and the rest are new.

**Conventions, fixed for the whole roadmap** (the design records them in its Conventions with a conversion table):
- Planar rotation and vorticity are IncompressibleFluids' (§1.1 Check, §6.1, §6.2): x^⊥ = (−x₂, x₁), ∇^⊥ψ = (−∂₂ψ, ∂₁ψ), ω = ∂₁u₂ − ∂₂u₁. Then curl ∇^⊥ψ = Δψ, and the Biot–Savart kernel K₂(x) = x^⊥/(2π|x|²) (Tau Ceti `Orientation.biotSavartKernel`) is ∇^⊥ of the Newtonian potential.
- Time-dependent planar sections (§2.3, §4.1–§4.2) write u = ∇^⊥ψ with Δψ = ω.
- Steady free-surface sections (§6.1–§6.5) keep the papers' convention, velocity (ψ_Y, −ψ_X) = −∇^⊥ψ and ω = −Δψ (WW24 p. 6; DdPMW26 p. 1, which writes this field as "∇^⊥Ψ"). The conversion is ψ ↦ −ψ.
- Sign conventions of the papers, each a conversion Check in the section that uses it: Zla26 (1.1) and Zla25 (1.2) use ∇^⊥ = (∂₂, −∂₁), so their vorticity or active scalar is −ω; DEJ24 (3.11) at α = 1 gives curl u = −ω, while its own (3.3)–(3.4) and the proof of its Theorem 3.10 use the Euler sign; HHM25 (1.1) and MZ24 (1.1) use IncompressibleFluids' convention.
- Unit density, gravity −g e_d with g ≥ 0, outward unit normals n.

### Layer 1: walls and the regions they bound

**T1.1 (§1.1) Periodic slabs and the periodic channel** (DEJ24 Theorem 1.1, p. 3; MZ24 (1.1), p. 1).
- **Definition.** For d ≥ 2, a lattice Λ ⊆ ℝ^(d−1) and a closed interval J ⊆ ℝ with nonempty interior (bounded or not), the periodic slab is (ℝ^(d−1)/Λ) × J with the product of the flat metric and the standard metric. Its interior is (ℝ^(d−1)/Λ) × int J, and it has one distinguished boundary component for each finite endpoint of J. Functions and vector fields on it are identified with their Λ-periodic lifts to ℝ^(d−1) × J. Period lattice and J are parameters.
  - The *periodic channel* of period L > 0 and walls a < b is d = 2, Λ = Lℤ, J = [a, b], that is (ℝ/Lℤ) × [a, b] (Mathlib `AddCircle L`).
  - J = [0, ∞) is the periodic half-plane in which a periodic steady water wave lives after quotienting by its period (§6.3); J = ℝ with no boundary is the periodic plane of CEG26's periodic water waves (CEG26 Remark 2.1, p. 5).
- **Checks.**
  1. (filed) The boundary of the channel is the disjoint union of the circles y = a and y = b.
  2. (filed) Every horizontal translation descends to an isometry of the slab.
  3. Restriction to the fundamental domain [0, L) × J gives a bijection between continuous functions on the channel and continuous L-periodic functions on ℝ × J.
  4. y ↦ a + b − y is an isometry of the channel exchanging the two walls.
- **Needs.** Mathlib `AddCircle`, lattice quotients (`ZLattice`), product metrics.

**T1.2 (§1.2) The no-penetration condition and solenoidal spaces on a domain** (GS26 (1.9), p. 3, and p. 4; DEJ24 (3.2), p. 18; Zla26 pp. 1–2).
- **Definition.** Let Ω ⊆ ℝ^d be open (or open in a periodic slab of §1.1), and let u : Ω → ℝ^d be measurable and integrable on Ω ∩ K for every compact K ⊆ ℝ^d ("integrable up to the boundary"). Then u is *solenoidal with the no-penetration condition* (impermeable, no-flow) if ∫_Ω u·∇φ = 0 for every φ ∈ C_c^∞(ℝ^d). Equivalently, the extension of u by zero is weakly divergence-free on ℝ^d in the sense of IncompressibleFluids §1.1, which on the pins reads `TauCeti.IsSolenoidalOn volume ⊤ ((Ω : Set E).indicator u)`. Tangential slip is allowed.
  - The spaces, over ℝ, and over ℂ componentwise for §2.4:
    - L^p_σ(Ω), for 1 ≤ p < ∞, is the Lᵖ-closure of C^∞_(c,σ)(Ω), the smooth compactly supported divergence-free fields (Tau Ceti `TestFunction.solenoidalSubmodule`);
    - L^∞_σ(Ω) is the set of u ∈ L^∞(Ω) satisfying the no-penetration condition (GS26 (1.9));
    - C_(0,σ)(Ω) is the L^∞-closure of C^∞_(c,σ)(Ω) (GS26 p. 4).
  - That L^p_σ(Ω) is the set of Lᵖ fields with the no-penetration condition on bounded Lipschitz domains for 1 < p < ∞, and that C_(0,σ)(Ω) is the set of fields continuous on the closure, divergence-free and zero on the boundary (GS26 p. 4, citing Abe–Giga), are theorems; the design cites them as remarks.
- **Checks.**
  1. (filed, corrected) For u ∈ C¹(Ω̄) on a bounded Lipschitz domain (C¹ in the filed text), the condition holds exactly when div u = 0 in Ω and u·n = 0 on ∂Ω, by the divergence theorem (GeometricMeasureTheory §6.2).
  2. (filed) On the unit disc the rigid rotation (−x₂, x₁) satisfies the condition. The uniform flow (1, 0) does not, since u·n = cos θ; it is solenoidal on the disc, so the condition is strictly stronger than solenoidality on Ω.
  3. (filed, corrected) Every shear (U(x₂), 0) with U ∈ L¹(a, b) satisfies the condition on the strip ℝ × (a, b): integrate ∂₁φ in x₁ first. None of these is in Lᵖ of the strip unless U = 0, which is why the definition asks only integrability up to the boundary (decision 3).
  4. (filed, corrected) On {|x| > 1} the field u = ∇(x₁ + x₁/|x|²) is bounded, C¹ up to the circle, divergence-free, and its normal component on |x| = 1 is the radial derivative of the potential, cos θ − cos θ = 0. So it satisfies the condition (by Check 1 applied to the region between the circle and a large ball). It is the flow past a disc of PlanePotentialFlowAndLift §2.1 (open PR #4677), to which this Check refers only as a comparison.
  5. (filed) In the plane, for u = ∇^⊥ψ with ψ ∈ C¹(Ω̄) ∩ C²(Ω) on a C¹ domain, u·n is ± the tangential derivative of ψ along ∂Ω. So the condition holds exactly when ψ is constant on each connected component of ∂Ω; the papers' case is ψ = 0 on ∂Ω.
  6. L^∞_σ(Ω) ≠ C_(0,σ)(Ω). On the unit disc, u = 1_(|x|<1/2)(−x₂, x₁) is ∇^⊥Φ for the Lipschitz radial function Φ with Φ′(r) = r·1_(r<1/2), constant for r ≥ 1/2. Its zero extension is ∇^⊥ of a Lipschitz function on ℝ², so u ∈ L^∞_σ. Its jump of size 1/2 across r = 1/2 keeps it at L^∞-distance at least 1/4 from every continuous field.
- **Needs.** IncompressibleFluids §1.1 (`TauCeti.IsSolenoidalOn`); Tau Ceti `TestFunction.solenoidalSubmodule`; PDE §1.6 (Lipschitz domains); GeometricMeasureTheory §6.2 (divergence theorem, Checks 1 and 4); §1.1.

**T1.3 (§1.3) The no-slip condition** (IM26 (1.4), p. 2; GS26 (1.1), p. 1; IM26b (1.2), p. 3).
- **Definition.** Let Ω ⊆ ℝ^d be open and b a wall velocity on ∂Ω (b = 0 for fixed walls).
  - Sobolev form: u ∈ W^(1,1)_loc(Ω) satisfies the no-slip condition at fixed walls if χu ∈ W^(1,1)_0(Ω) for every χ ∈ C_c^∞(ℝ^d) (PDE §1.2). With wall velocity b, given as the restriction of a field B ∈ W^(1,1)_loc(ℝ^d), the condition is that u − B satisfies it at fixed walls. On a Lipschitz domain this is the statement that the trace of u is b (PDE §1.6, the trace operator with its kernel; FunctionSpacesOnDomainsAndBoundaries Layer 3).
  - Pointwise form, for u continuous on Ω̄: u = b on ∂Ω. A time-dependent field satisfies either form if it does for almost every t.
- **Checks.**
  1. A field satisfying the no-slip condition at fixed walls and weakly divergence-free on Ω satisfies the no-penetration condition of §1.2: ∫_Ω u·∇φ = −∫_Ω φ div u = 0, by approximating χu in W^(1,1)_0 with χ = 1 near supp φ.
  2. In the channel ℝ × (0, 1): plane Couette flow (x₂, 0) satisfies the condition at x₂ = 0 and, with wall velocity (1, 0), at x₂ = 1. Plane Poiseuille flow (x₂(1 − x₂), 0) satisfies it at both fixed walls. The uniform flow (1, 0) satisfies no-penetration but not no-slip.
  3. For a field continuous on Ω̄ and in W^(1,p) near the boundary of a bounded Lipschitz domain, the two forms agree. PDE §1.6 supplies both facts used: the trace agrees with restriction on functions continuous up to the boundary, and its kernel is W^(1,p)_0.
- **Needs.** PDE §1.2 (`W^(1,p)_0`), §1.6 (trace and its kernel); FunctionSpacesOnDomainsAndBoundaries Layer 3; §1.2.

### Layer 2: flows bounded by walls

**T2.1 (§2.1) Distributional Euler solutions on open sets and on domains** (DLSz09 (1)–(2), p. 1; EPP25 p. 3; DEJ24 (3.1)–(3.2), p. 18).
- **Definition.** Let U ⊆ ℝ_t × ℝ^d_x be open, and f ∈ L¹_loc(U; ℝ^d) a force.
  - (a) *Velocity–pressure form.* v ∈ L²_loc(U; ℝ^d) and p ∈ L¹_loc(U) such that div_x v = 0 in 𝒟′(U) and ∫_U (v·∂_tφ + (v ⊗ v):∇_xφ + p div_xφ + f·φ) = 0 for every φ ∈ C_c^∞(U; ℝ^d). Here (v ⊗ v):∇φ = Σ v_j v_k ∂_kφ_j, with IncompressibleFluids' index conventions.
  - (b) *Pressure-free form.* v ∈ L²_loc(U; ℝ^d) with div_x v = 0 in 𝒟′(U), and the identity of (a) without the pressure term for every φ ∈ C_c^∞(U; ℝ^d) with div_x φ = 0 (DLSz09 (2) on ℝⁿ × ℝ; EPP25 p. 3 on Ω × (0, T) with continuous v).
  - (c) *On a domain with walls.* U = I × Ω with Ω as in §1.2, and for almost every t ∈ I the field v(t) satisfies the no-penetration condition of §1.2. The walls enter only through (c), since the test fields of (a) and (b) are compactly supported in U.
  - A *stationary* solution has v and p independent of t on U = ℝ × Ω; equivalently the identities hold on Ω with spatial test fields.
- **Checks.**
  1. A classical solution in the sense of IncompressibleFluids' Conventions is a solution in form (a); conversely a solution in form (a) with v, p ∈ C¹ is classical. Both directions are integration by parts.
  2. (a) implies (b): divergence-free test fields annihilate the pressure term.
  3. Galilean invariance on U = ℝ × ℝ^d: for c ∈ ℝ^d, (t, x) ↦ (v(t, x − ct) + c, p(t, x − ct)) is again a solution of (a).
  4. Stationary shear flows (§2.2 Check 4) and flat vortex sheets (§3.2 Check 1) are solutions in form (a) with constant pressure. The flat sheet is in no global Lᵖ space with p < ∞, which is why the class is L²_loc (decision 4).
- **Needs.** IncompressibleFluids Conventions and §1.1; §1.2.

**T2.2 (§2.2) Shear flows** (MZ24 (1.1), p. 1, and Theorem 1.1 hypotheses 1–2, p. 2; DEJ24 Theorem 2.10, p. 15, Remark 2.12, p. 16, and Lemma 3.9, p. 25).
- **Definition.** A *horizontal shear* is u = (U(x₂), 0) with U ∈ L¹_loc(J) on ℝ², on a strip ℝ × J, or on a periodic slab (ℝ/Lℤ) × J of §1.1 (channel: J = [a, b]). On a rectangular flat torus (ℝ/Lℤ) × (ℝ/L′ℤ) the horizontal shears have L′-periodic profiles U, and the *vertical shears* (0, V(x₁)) have L-periodic profiles V. Derivatives are weak derivatives.
  - Properties, each a separate predicate: U strictly monotone on an interval I; *uniformly monotone* on I (U locally Lipschitz with |U′| ≥ c₀ > 0 almost everywhere on I; MZ24 hypothesis 1 is U′ ≥ c₀); *flat near the walls* (U″ = 0 on [a, a + δ] ∪ [b − δ, b] for some δ > 0; MZ24 hypothesis 2 is supp U″ ⊆ [4θ₀, 1 − 4θ₀]).
  - Hypotheses 3–4 of MZ24 (spectral stability of the Rayleigh operator, Gevrey regularity of U″) belong to its theorem, not to the definition.
- **Checks.**
  1. (filed) U(y) = y on [0, 1] is uniformly increasing and flat near both walls.
  2. (filed) The torus field (sin x₂, 0) is a horizontal shear whose profile is not globally strictly monotone; it is DEJ24's steady state in Lemma 3.9.
  3. (filed) For a C¹ horizontal profile, div u = 0, (u·∇)u = 0 and the scalar vorticity is −U′, which is IncompressibleFluids §6.1's shear Check.
  4. For every U ∈ L²_loc(J), the shear with constant pressure is a stationary distributional Euler solution (§2.1): v ⊗ v = U(x₂)² e₁ ⊗ e₁ and ∂₁ of an x₁-independent integrand integrates to zero. The filed "for every profile" needs this integrability.
  5. In the channel every horizontal shear with U ∈ L¹(a, b) satisfies no-penetration (§1.2 Check 3). A continuous profile satisfies the no-slip condition at fixed walls (§1.3) exactly when U(a) = U(b) = 0.
- **Needs.** §1.1, §1.2, §1.3, §2.1; IncompressibleFluids §6.1 (agreement); Mathlib `AddCircle`.

**T2.3 (§2.3) Yudovich solutions on planar domains** (Zla26 (1.1)–(1.2), p. 1; DEJ24 (3.3)–(3.4) and the Biot–Savart law K_M on p. 19; IncompressibleFluids §6.5).
- **Setting.** Ω is an open subset of ℝ² (bounded or not, including ℝ² and the half-plane) or of a periodic slab of §1.1 (the papers' channel 𝕋 × [0, 1]). The flat torus is IncompressibleFlows Layer 8 (open draft PR #237) if that merges, and is stated here otherwise (Risks).
- **Velocity of a vorticity.** For w ∈ L¹ ∩ L^∞(Ω), the velocity is the field with
  - div u = 0 and the no-penetration condition (§1.2),
  - curl u = w in 𝒟′(Ω),
  - prescribed circulations round a basis of the non-contractible cycles of Ω (for a bounded planar domain the inner boundary components; for the channel the horizontal cycle), and
  - decay at infinity when Ω is unbounded.
  The circulations are data of the definition, constant in time for Euler (decision 10). On a simply connected domain there are none, and u = ∇^⊥ψ with ψ the Dirichlet stream function (Δψ = w, ψ = 0 on ∂Ω).
  - That these conditions determine u is a theorem (the Hodge decomposition). The design either states it on the domains it needs or defines u by explicit formulas on them: on bounded domains through PDE §4.2's weak Dirichlet problem for ψ plus the harmonic fields ∇^⊥h_j (h_j harmonic, equal to 1 on the j-th inner boundary component and 0 on the others); on the half-plane through odd reflection and K₂ (Zla26 (1.2); PDE §3.4's half-plane kernel); on ℝ² through K₂ (IncompressibleFluids §6.2).
- **Definition.** Given data ω₀ ∈ L¹ ∩ L^∞(Ω) and circulations: ω ∈ L^∞(0, T; L¹ ∩ L^∞(Ω)) such that, with u(t) the velocity of ω(t), ∫₀^T ∫_Ω ω(∂_tφ + u·∇φ) dx dt + ∫_Ω ω₀ φ(0) dx = 0 for every φ ∈ C_c^∞([0, T) × Ω̄). Test functions need not vanish on ∂Ω (Check 3).
- **Checks.**
  1. (filed) For Ω = ℝ², with no boundary and no circulation data, this is IncompressibleFluids §6.5's Yudovich solution, `Orientation.IsYudovichSolution` with velocity ω ⋆ K₂.
  2. (filed) On the unit disc a radial ω₀ gives the stationary solution ω(t) = ω₀: the stream function is radial, so the velocity is tangent to circles and ωu = ∇^⊥F(|x|) with F′ = ωψ′ is divergence-free.
  3. (filed, corrected) For a classical solution continuous up to ∂Ω, the weak identity with test functions not vanishing on ∂Ω follows by integration by parts, because the boundary term ∫_∂Ω ωφ u·n vanishes by no-penetration.
  4. On the half-plane {x₂ > 0} the velocity K₂ ⋆ ω̃ of the odd reflection ω̃ has second component odd in x₂ (the second component of K₂ is even under (x₁, x₂) ↦ (x₁, −x₂)), so it vanishes on the boundary.
  5. The circulation data are needed: on the annulus {1 < |x| < 2}, u = x^⊥/|x|² is a nonzero field with zero vorticity satisfying no-penetration.
  6. Conversion: ω solves Zla26's (1.1) exactly when −ω solves this section's equation on the half-plane.
- **Needs.** §1.1, §1.2; IncompressibleFluids §§6.1, 6.2, 6.5 (`Orientation.IsYudovichSolution`, `Orientation.biotSavartKernel`); PDE §3.4 (half-plane Green kernel by reflection), §4.2 (weak Dirichlet problem).

**T2.4 (§2.4) The Stokes operator on a domain with no-slip condition** (GS26 (1.1)–(1.3), p. 1, (1.9), Theorem 1.1 and Remark 1.2, p. 3, the pseudo-resolvent construction and Corollary 1.5, p. 4; exterior domains, GS26 Remark 3.10, p. 18, and Remark 9.6, p. 34).
- **Definition.** Let Ω ⊆ ℝ^d be open, d ≥ 2.
  - *L² Stokes operator.* Let V(Ω) be the W^(1,2)-closure of C^∞_(c,σ)(Ω) and a(u, v) = ∫_Ω ∇u : ∇v. Then A₂ is the operator on L²_σ(Ω) with D(A₂) = {u ∈ V(Ω) : there is f ∈ L²_σ(Ω) with a(u, v) = −(f, v) for all v ∈ V(Ω)} and A₂u = f. For λ > 0 its resolvent R₂(λ)F is the unique u ∈ V(Ω) with λ(u, v) + a(u, v) = (F, v) for all v ∈ V(Ω), which is Lax–Milgram and needs no theorem about Ω. That u solves GS26's resolvent problem (1.1) with a pressure in L²_loc is de Rham's theorem, cited, not used in the definition.
  - *Other spaces.* For bounded Ω, the spaces L^p_σ(Ω) with p ≥ 2 and C_(0,σ)(Ω) lie in L²_σ(Ω); L^∞_σ(Ω) does on bounded Lipschitz domains by §1.2's remark, and is replaced by L^∞_σ(Ω) ∩ L²_σ(Ω) otherwise. For such a space X, A_X is the part of A₂ in X: D(A_X) = {u ∈ D(A₂) ∩ X : A₂u ∈ X}. Then (λ − A_X)⁻¹ = R₂(λ)|_X exactly when R₂(λ) maps X into X; GS26 p. 4 proves this for C_(0,σ) and L^∞_σ on its domains.
  - For p < 2, and for exterior domains, where X ⊄ L²_σ: A_X is defined from the solution map of the resolvent problem in X with a stated uniqueness class, on the set of λ > 0 where that problem is uniquely solvable. The definition names that set and does not assert that it contains a sector.
  - Sign: A is formally PΔ, negative, as in GS26. IncompressibleFluids §1.4's Stokes operator is −ℙΔ.
- **Remarks, cited, not stated:** sectoriality on L^∞_σ for bounded C¹ domains with d ≥ 3 and bounded Lipschitz domains with d = 2 (GS26 Theorem 1.1); its failure on general Lipschitz domains for d ≥ 3 (GS26 Remark 1.2); the bounded analytic semigroup on L^∞_σ (GS26 Corollary 1.5). Since D(A) ⊆ C_(0,σ)(Ω) on those domains (GS26 p. 4), the operator on L^∞_σ is not densely defined and the semigroup is not strongly continuous at t = 0 (decision 9).
- **Checks.**
  1. (filed, corrected) Agreement with EllipticSystemsAndElasticity §10.1: on a bounded Lipschitz domain, for λ > 0 and F ∈ L²_σ, u = R₂(λ)F is the velocity of §10.1's stationary Stokes problem with force F − λu.
  2. (filed, corrected) On Ω = ℝ^d, A₂ is the generator Δ, with domain H²_σ, of IncompressibleFluids §2.2's Stokes semigroup at ν = 1 (Tau Ceti `TauCeti.stokesSemigroup`), and A₂ = −(−ℙΔ) in §1.4's notation.
  3. (filed) For λ, μ > 0, the resolvents satisfy R(λ) − R(μ) = (μ − λ)R(λ)R(μ) and are injective, so λ − R(λ)⁻¹ does not depend on λ. This follows from uniqueness in the definition (Tau Ceti `LinearPMap.resolventSet` and its resolvent identities).
  4. (filed) Uniqueness in L²: if λ > 0, u ∈ V(Ω) and λ(u, v) + a(u, v) = 0 for all v ∈ V(Ω), then taking v = u gives λ‖u‖² + ‖∇u‖² = 0, so u = 0.
  5. A₂ is symmetric and nonpositive: (A₂u, v) = −a(u, v) = (u, A₂v) and (A₂u, u) = −‖∇u‖² ≤ 0.
  6. L^∞_σ ≠ C_(0,σ) (§1.2 Check 6); this is the elementary half of the non-density remark.
- **Needs.** §1.2, §1.3; IncompressibleFluids §§1.1–1.4 and §2.2; EllipticSystemsAndElasticity §10.1; OneParameterSemigroups Part A (generators, resolvents); PDE §1.2; Tau Ceti `LinearPMap.resolventSet`, `TauCeti.solenoidalLp`, `TauCeti.stokesSemigroup`; Mathlib Lax–Milgram (`IsCoercive`).

### Layer 3: material interfaces

**T3.1 (§3.1) The kinematic condition** (CEG26 (1.1c), p. 1, (2.3), p. 4, (2.4) and the corner assumption, pp. 5–6; KYZ17 (1.6) and Remark 2, p. 5; HHM25 (3.6), p. 17).
- **Definition.** An *interface* is a map z : I × P → ℝ^d, where P is an open subset of ℝ^(d−1), or the circle ℝ/2πℤ for closed curves in the plane, or ℝ with z(α + L, t) = z(α, t) + L e₁ for periodic curves. Each z(·, t) is an injective Lipschitz map, and z is differentiable in t. A point is *regular* if z(·, t) is differentiable there with injective derivative; the unit normal n is defined there.
  - Given a fluid velocity v with a trace on the interface (a one-sided limit from the fluid region, or the value of a continuous extension), the kinematic condition is (∂_t z − v(t, z))·n = 0 at almost every α, that is at regular points. In the plane it reads (∂_t z − v)·(∂_α z)^⊥ = 0 (CEG26 (2.3)).
  - Lagrangian parametrizations ∂_t z = v (CEG26 (2.4)) are a special case.
  - Interfaces with corners (CEG26 p. 5: Lipschitz, C^(1,λ) away from finitely many points) are included, since the condition is asked only at regular points.
  - Defining-function form: if Γ(t) = {F(t, ·) = 0} with F ∈ C¹ and ∇_x F ≠ 0 on Γ(t), the condition is ∂_t F + v·∇F = 0 on Γ(t).
- **Checks.**
  1. (filed, corrected) For a graph x_d = η(x′, t), the condition reads η_t + v′·∇′η = v_d. In the plane: η_t + v₁η_x = v₂, the filed "v_x" denoting the first component, not a derivative.
  2. (filed) A fixed smooth wall satisfies the condition exactly when v·n = 0.
  3. (filed) Replacing ∂_t z by ∂_t z + τ with τ tangent (a time-dependent reparametrization) leaves the condition unchanged.
  4. (filed) The circle z(α, t) = z₀ + ct + R(cos α, sin α) satisfies it for the constant velocity v = c.
  5. The two forms agree at regular points when Γ(t) = z(t, P): differentiating F(t, z(α, t)) = 0 in t gives ∂_t F + ∇F·∂_t z = 0, and ∇F is a nonzero multiple of n.
- **Needs.** Mathlib derivatives and curves; FunctionSpacesOnDomainsAndBoundaries Layer 3 (traces on Lipschitz boundaries); IncompressibleFluids Conventions.

**T3.2 (§3.2) Vortex sheets** (EPP25 p. 4 and Theorem 1.4, p. 5).
- **Definition.** Let U be an open subset of ℝ^d or of a flat torus, and Σ ⊆ U a relatively closed, embedded, two-sided C¹ hypersurface with continuous unit normal ν. A *vortex sheet* on (U, Σ) is v ∈ L^∞_loc(U; ℝ^d) such that:
  - v is C¹ on U ∖ Σ with one-sided limits v^± continuous on Σ;
  - div v = 0 in 𝒟′(U), which is equivalent to div v = 0 on U ∖ Σ together with v⁺·ν = v⁻·ν on Σ (Check 3).
  - Its *strength* [v] = v⁺ − v⁻ is then tangential.
  - Its distributional vorticity, the antisymmetric matrix ∂_k v_j − ∂_j v_k, is the pointwise vorticity on U ∖ Σ plus the measure (ν ⊗ [v] − [v] ⊗ ν) 𝓗^(d−1)⌞Σ, up to the orientation convention the design fixes.
  - A *vortex-sheet solution* on a space–time open set is a distributional Euler solution (§2.1) whose time slices are vortex sheets on (U, Σ(t)). EPP25's flat periodic sheet (e₁ for x₃ ∈ [0, 1/4] ∪ [3/4, 1], −e₁ otherwise, extended periodically) is a stationary one on the torus.
- **Checks.**
  1. (filed) The flat sheet v = e₁ on {x_d > 0}, v = −e₁ on {x_d < 0} has v ⊗ v = e₁ ⊗ e₁ on both sides, so div(v ⊗ v) = 0, and (v, constant pressure) is a stationary distributional Euler solution.
  2. (filed) In the plane the flat sheet has distributional vorticity ∂₁v₂ − ∂₂v₁ = −2δ_(x₂=0), the jump of the tangential component.
  3. (filed) A normal jump is excluded: v = sign(x₂) e₂ has distributional divergence 2δ_(x₂=0) ≠ 0. In general, Gauss–Green on each side gives ⟨div v, φ⟩ = ∫_Σ (v⁺ − v⁻)·ν φ for φ supported near Σ when div v = 0 off Σ.
  4. (filed) The smooth shears tanh(x₂/δ) e₁ (§2.2) converge to the flat sheet in L¹_loc as δ → 0.
- **Needs.** §2.1, §2.2; IncompressibleFluids §1.1 and §6.1; GeometricMeasureTheory §6.2 (Check 3).

### Layer 4: active scalars and patches

**T4.1 (§4.1) Generalized SQG velocity laws** (Zla25 (1.1)–(1.2), p. 1, and (1.3), p. 2; KYZ17 (1.2), p. 4; DEJ24 (3.10)–(3.11), p. 24, and Theorem 3.10, p. 25).
- **Definition.** For α ∈ ℝ and a real scalar θ, the velocity is u = −∇^⊥(−Δ)^(−1+α)θ, with this roadmap's ∇^⊥, so that α = 0 with θ = ω is IncompressibleFluids §6.2's Biot–Savart law. The active scalar equation is ∂_tθ + u·∇θ = 0, in the weak form of §2.3 for bounded θ. Settings:
  - *flat torus* ℝ²/Λ: θ a mean-zero distribution, or θ ∈ Hˢ, with (−Δ)^(−1+α) the Fourier multiplier |k|^(2(−1+α)) on nonzero dual-lattice frequencies (normalised to Mathlib's Fourier conventions), for every real α;
  - *plane* ℝ²: α = 0 through K₂ (IncompressibleFluids §6.2); 0 < α < 1 through convolution with the kernel c_α x^⊥/|x|^(2+2α), absolutely convergent for bounded compactly supported θ when α < 1/2 (Zla25 (1.3) drops c_α), and a principal value or a Fourier multiplier on a stated class for 1/2 ≤ α < 1; α ≥ 1 as a Fourier multiplier on Schwartz functions;
  - *half-plane* {x₂ ≥ 0}: the plane law applied to the odd reflection of θ, restricted (Zla25 (1.3); KYZ17 (1.2)).
- **Range of α.** The filed "torus range α ≥ 1/2" is DEJ24's parameter: DEJ24 writes u = ∇^⊥(−Δ)^(−α)ω with α ∈ [1/2, ∞), α = 1/2 SQG and α = 1 Euler, so α_DEJ24 = 1 − α here, and DEJ24's family is α ≤ 1/2 in this roadmap's parameter (SQG, through Euler, to smoother laws). The torus definition allows every real α, so nothing is lost; the plane range is as above. The usual family 0 ≤ α < 1 (α = 0 Euler, α = 1/2 SQG) is recorded in Checks.
- **Checks.**
  1. (filed, sign-adjusted) On (ℝ/2πℤ)², θ = e^(ik·x) with k ≠ 0 gives u = −i|k|^(−2+2α) k^⊥ e^(ik·x), so div u = 0 because k·k^⊥ = 0.
  2. (filed) Odd reflection makes the stream function (−Δ)^(−1+α)θ̃ odd in x₂, hence zero on {x₂ = 0}, so u₂ = 0 there whenever the traces exist.
  3. At α = 0 on ℝ² the law is u = K₂ ⋆ θ (IncompressibleFluids §6.2), and on the half-plane it is §2.3 Check 4's velocity.
  4. For radial θ on ℝ² and any α in the plane range, (−Δ)^(−1+α)θ is radial, so u is tangent to circles.
  5. Conversions: θ solves Zla25's (1.2), KYZ17's (1.2) (kernel written with v^⊥ = (v₂, −v₁)), or DEJ24's (3.11) with α_DEJ24 = 1 − α, exactly when −θ solves this section's equation, up to the positive constant KYZ17 and Zla25 drop.
- **Needs.** IncompressibleFluids §§6.1–6.2; PDE §3.4 (half-plane reflection); RieszPotentialTheory Layer 1 (Riesz kernels and their normalisation); Mathlib Fourier series on `AddCircle` and `UnitAddTorus`, the Fourier transform, `TemperedDistribution.fourierMultiplierCLM`.

**T4.2 (§4.2) Patch solutions** (KYZ17 Definition 1.1, p. 4, Definition 1.2 with (1.6), p. 5, Remarks 2–3, p. 5, Remark 4 and the note after it, p. 6; Zla25 Theorem 1.3, p. 5; HHM25 (1.5)–(1.6), p. 4, and (3.6), p. 17; DEJ24 §3.4, p. 26).
- **Definition.** Fix a velocity law of §4.1 on X ∈ {ℝ², closed half-plane, flat torus}; α = 0 is the Euler patch, with §2.3's law on the half-plane. A *patch solution* on I is θ(t) = Σ_(k=1..N) θ_k 1_(Ω_k(t)) with:
  - fixed θ_k ≠ 0;
  - each Ω_k(t) ⊆ X a bounded open set whose boundary is a Jordan curve (`TauCeti.IsJordanCurve`); on the torus the curve is contractible;
  - the boundaries ∂Ω_k(t) pairwise disjoint;
  - each ∂Ω_k(t) continuous in t for the Hausdorff distance;
  - each boundary moving with u in KYZ17's sense (1.6): the Hausdorff distance from ∂Ω_k(t + h) to the image of ∂Ω_k(t) under x ↦ x + h u(t, x) is o(h) as h → 0 (KYZ17 p. 4 defines this image).

  Nested patches are allowed (KYZ17 p. 6, after Remark 4: Ω₂ ⊆ Ω₁ with θ₂ = −θ₁), and on the half-plane a patch may touch the boundary (Zla25 p. 2). The filed "disjoint bounded patches" is the special case of pairwise disjoint closures (catch).
  - Regularity classes, separate predicates: C^(m,γ) or H^m boundaries, measured through a constant-speed parametrization (KYZ17 Definition 1.1).
  - Contour form, for C¹ boundaries with parametrizations w_k: ∂_t w_k·n_k = u(w_k)·n_k (HHM25 (3.6)). Its equivalence with the Hausdorff form (KYZ17 Remark 2), the weak form (KYZ17 Remark 3) and the fact that Yudovich solutions of patch form are patch solutions (KYZ17 Remark 4) are theorems, cited as remarks.
- **Checks.**
  1. (filed) A time-dependent reparametrization of a boundary curve changes its velocity by a tangential term only, so the contour form is unchanged (§3.1 Check 3).
  2. (filed, generalized) θ = a 1_(B_R(0)) on ℝ² is a stationary patch solution for every α in §4.1's plane range: u is tangent to the circle (§4.1 Check 4), so the transport maps the circle to itself.
  3. 1_(B₂(0)) − 1_(B₁(0)) is a two-patch configuration with nested domains and disjoint boundaries, allowed here and excluded by the filed wording.
  4. HHM25's four-patch configuration (1.5) has amplitudes ±ε⁻² on two domains and their reflections, a finite signed sum of this form.
- **Needs.** §4.1, §3.1, §2.3; Tau Ceti `TauCeti.IsJordanCurve`, `TauCeti.filledHull`; Mathlib `Metric.hausdorffDist`.

### Layer 5: free boundaries

**T5.1 (§5.1) The water-wave equations** (CEG26 (1.1a)–(1.1d), p. 1, (2.1)–(2.3), p. 4, (2.4) and Remark 2.1, p. 5; DdPMW26 (1.1), p. 1).
- **Definition.** Data: d ≥ 2, g ≥ 0, surface tension σ ≥ 0, a time interval I. A solution consists of:
  - open sets Ω(t) ⊆ ℝ^d (the fluid) with ∂Ω(t) the disjoint union of a free surface S(t) and a fixed bottom B, possibly empty, such that 𝒟 = {(t, x) : t ∈ I, x ∈ Ω(t)} is open;
  - v ∈ C¹(𝒟; ℝ^d) and P ∈ C¹(𝒟), continuous up to S(t) and B away from singular points;
  - in 𝒟: ∂_t v + (v·∇)v = −∇P − g e_d and div v = 0, and curl v = 0 in the irrotational variant;
  - on S(t): P = σH, where H is the sum of the principal curvatures with respect to the outward normal ((d − 1)/R on a sphere of radius R bounding a ball of fluid), so P = 0 without surface tension;
  - the kinematic condition (§3.1) on S(t), and the no-penetration condition (§1.2) on B.

  The geometric variants are separate predicates:
  - a bounded fluid region with a closed interface (CEG26);
  - horizontally periodic, a region in a periodic slab of §1.1, with infinite depth (v → 0 and P → +∞ as x_d → −∞, CEG26 Remark 2.1) or finite depth over a flat bottom;
  - horizontally unbounded over a flat bottom (DdPMW26 (1.1));
  - interfaces with finitely many corners (CEG26 p. 5).
  Solutions are classical on I.
- **Checks.**
  1. (filed) Still water: Ω = {x_d < 0}, v = 0, P = −g x_d, since P = 0 on {x_d = 0} and −∇P − g e_d = 0.
  2. (filed) For v = ∇φ the momentum equation says ∇(∂_tφ + |∇φ|²/2 + P + g x_d) = 0, so on connected Ω(t) the bracket is a function c(t). On S(t) with σ = 0 this is ∂_tφ + |∇φ|²/2 + g x_d = c(t).
  3. (filed, corrected) Galilean invariance: for a horizontal c, (Ω(t) + ct, v(t, x − ct) + c, P(t, x − ct)) is again a solution, provided the bottom B is invariant under horizontal translations (flat or absent).
  4. For a bounded fluid region with B = ∅, x ↦ x + (gt²/2) e_d, v ↦ v + g t e_d, P unchanged turns a solution with gravity g into one with g = 0 (CEG26 p. 5).
  5. With g = 0 and σ > 0, the resting ball of radius R with v = 0 and P ≡ σ(d − 1)/R is a solution. This fixes the sign of the surface-tension condition (the filed "P = −σκ" depends on the orientation of κ).
- **Needs.** §3.1, §1.2, §1.1; IncompressibleFluids Conventions (classical Euler).

**T5.2 (§5.2) The Taylor coefficient** (CEG26 the definition of σ after (2.15), p. 7, and (2.21), p. 8; (1.2), p. 1, and (1.3), p. 2).
- **Definition.** For a solution of §5.1 with σ = 0 and P C¹ up to S(t) near regular points, the Taylor coefficient is a = −∂_n P = −∇P·n at regular points of S(t), with n the outward normal. CEG26 write it σ.
  - The boundary-variable formula CEG26 (2.21), through the Dirichlet-to-Neumann operator, and the positivity a > 0 at regular points for irrotational bounded regions by Hopf's lemma (CEG26 p. 8, using −ΔP = |∇v|² from (1.3)), are propositions, cited, not stated.
- **Checks.**
  1. (filed) Still water: P = −g x_d and n = e_d, so a = g > 0.
  2. (filed) Upside-down still water, with fluid in {x_d > 0}, P = −g x_d and n = −e_d, has a = −g < 0, the Rayleigh–Taylor unstable configuration.
  3. (filed, corrected) Since P = 0 on S(t), its tangential derivatives vanish there, so ∇P = (∂_n P) n and |a| = |∇P| at regular points. The filed "independent of the extension of P" is empty, since P is given in Ω(t) and a is a one-sided derivative.
  4. (filed) a is unchanged by the Galilean change of §5.1 Check 3 and by horizontal translations, which do not change P up to translation. It is also unchanged by the change of frame of §5.1 Check 4.
- **Needs.** §5.1.

**T5.3 (§5.3) The Rayleigh–Taylor sign condition** (CEG26 (1.2), p. 1; the corner form "σ ≈ |z − z_*|", p. 8; (4.5), p. 25).
- **Definition.** A solution of §5.1 with σ = 0 satisfies on I:
  - the *classical* condition if there is c > 0 with a ≥ c on S(t) for all t ∈ I;
  - the *degenerate* condition at corners if, writing Z(t) for the finite set of corner points of S(t), there is c > 0 with a(z) ≥ c min{1, dist(z, Z(t))} at all regular points (CEG26 (4.5) with one corner: inf a/|z − z_*| > 1/A);
  - the *two-sided* corner condition if moreover a(z) ≤ C dist(z, Z(t)) (CEG26 p. 8).
- **Checks.**
  1. (filed) Still water satisfies the classical condition with c = g; upside-down still water violates it.
  2. (filed) a(z) = |z − z_*| near a corner satisfies the degenerate condition and not the classical one.
  3. With no corners (Z(t) = ∅, distance +∞) the degenerate condition is the classical one. On a bounded interface of diameter D it is equivalent to a ≥ c′ dist(z, Z(t)), with c′ = c/max{1, D}.
- **Needs.** §5.2.

### Layer 6: steady free-surface flows

**T6.1 (§6.1) Vorticity functions** (WW24 (2.3a), p. 5, and the hypothesis on γ, p. 6; DdPMW26 (1.4)–(1.5), p. 2).
- **Definition.** Let D ⊆ ℝ² be open and ψ ∈ C²(D) a steady stream function, in the papers' convention: velocity (ψ_Y, −ψ_X), vorticity ω = −Δψ. A *vorticity function* for ψ is a Borel γ : ℝ → ℝ with −Δψ = γ ∘ ψ on D. Its regularity class is a parameter of the definition; WW24 take γ ∈ C^(1,1)_loc with γ′ bounded and no sign condition, and DdPMW26 take γ constant.
  - That a vorticity function exists for a steady periodic wave without stagnation points is a theorem (remark); with critical layers its existence is an assumption (WW24).
- **Checks.**
  1. (filed) Constant vorticity: ψ = −cY − ω₀Y²/2 has velocity (−c − ω₀Y, 0), −Δψ = ω₀ and γ ≡ ω₀.
  2. (filed) For a shear (U(Y), 0) with U continuous and nowhere zero, ψ is strictly monotone in Y, and γ = −U′ ∘ Y(ψ) on the range of ψ is a vorticity function (§2.2).
  3. (filed) With Γ′ = γ, (u, p) with p = −|∇ψ|²/2 − Γ(ψ) + const solves the steady Euler equations, since (u·∇)u = ∇(|u|²/2) + ω∇ψ for u = (ψ_Y, −ψ_X).
  4. (filed) Couette flow (Y, 0) on −1 < Y < 1 has ψ = Y²/2, which takes each value twice, and vorticity −1; γ ≡ −1 is a vorticity function although ψ is not injective.
  5. (filed under Shear flow, moved here) The laminar stream functions of the water-wave problem solve ψ″ = −γ(ψ), ψ(0) = 0, ψ′(0) = λ; for γ ≡ c, ψ(y) = λy − cy²/2.
- **Needs.** §2.2; IncompressibleFluids §6.1 (vorticity, with the conversion ψ ↦ −ψ).

**T6.2 (§6.2) The Bernoulli boundary condition** (WW24 (2.3b), p. 5, and the hydraulic head on p. 6; DdPMW26 (1.3), p. 2).
- **Definition.** For a steady free-surface flow (D, S, ψ) with S ⊆ ∂D a C¹ curve (C² with surface tension), ψ ∈ C¹ up to S, gravity g > 0 and surface tension σ ≥ 0, the dynamic condition is |∇ψ|²/2 + gY + σH = Q on S for a constant Q. Here H is the curvature of S with respect to the outward normal of the fluid region, positive where the fluid region is locally convex, so that the pressure on S is σH as in §5.1. For a graph surface Y = η(X) with fluid below, H = −η″/(1 + η′²)^(3/2), and the condition becomes the filed |∇ψ|²/2 + gY − σκ = Q with κ the graph's curvature. The papers' normalisations are conversions: WW24's |∇ψ|²/2 + g(Y − h) = Q shifts Q by gh; the filed "Steady water wave" form |∇ψ|² + 2gy = Q, with surface level y = Y − h, doubles it; DdPMW26 measure Y from the asymptotic surface (decision 7).
- **Checks.**
  1. (filed) The laminar flow ψ = c(Y − h) under the flat surface Y = h has |∇ψ|² = c², and satisfies the condition with Q = c²/2 + gh, or Q = c²/2 in WW24's form (WW24 p. 8: Q = λ²/2).
  2. (filed) For a flow with a vorticity function, Bernoulli's law makes p + |∇ψ|²/2 + gY + Γ(ψ) constant on D (§6.1 Check 3 with gravity). On S, where ψ is constant by §3.1, the pressure equals a constant atmospheric pressure exactly when the condition holds with σ = 0.
  3. (filed, corrected) Adding a constant s to ψ (with γ replaced by γ(· − s)) leaves Q unchanged; translating the flow vertically by a changes Q by ga. The filed "changes only Q" is wrong for the first and imprecise for the second.
- **Needs.** §6.1, §3.1.

**T6.3 (§6.3) Steady water waves with vorticity** (WW24 (2.3a)–(2.3d), p. 5, Lemma 2.1, p. 6, (2.7)–(2.8b), p. 7, (2.9)–(2.11), p. 8; DdPMW26 (1.5), p. 2).
- **Definition.** Data: g > 0, a vorticity function class (§6.1), constants Q and m. A steady water wave (in the frame moving with it) consists of:
  - a strip-like domain Ω: an open connected subset of {Y > 0} whose boundary is the bed ℝ × {0} together with a simple C^(1,α) curve S = {(u(s), v(s)) : s ∈ ℝ} with v > 0 (bed clearance, WW24 (2.8b)); S need not be a graph (overhanging allowed, WW24 (2.8a));
  - ψ ∈ C²(Ω) ∩ C¹(Ω̄) and a vorticity function γ with Δψ = −γ(ψ) in Ω, ψ = 0 on S, ψ = −m on the bed, and the Bernoulli condition (§6.2, σ = 0) on S.

  Subclasses, each a predicate:
  - *L-periodic*: u(s + L) = u(s) + L, v(s + L) = v(s), ψ L-periodic in X, so the wave lives in the periodic half-plane of §1.1;
  - *symmetric*: S and ψ even in X (WW24 (2.11));
  - *with stagnation points* (∇ψ = 0 somewhere on Ω̄), and *with critical layers* (interior stagnation points);
  - surface regularity C^(k,α) (WW24 C^(1,α); filed C^(2,α)).

  The finite-depth-at-infinity variant of DdPMW26 is §6.4.
- **Checks.**
  1. (filed, normalised) The laminar flow: flat surface Y = h, γ ≡ 0, ψ = λ(Y − h), m = λh and Q = λ²/2 in WW24's normalisation, which is Q = λ² in the filed form.
  2. (filed) ψ is constant on S, so the velocity (ψ_Y, −ψ_X) is tangent to S: the steady kinematic condition of §3.1.
  3. (filed) Horizontal translations map steady waves to steady waves with the same period.
  4. For any γ in WW24's class, the laminar flows are ψ_λ(Y − h) with ψ_λ″ = −γ(ψ_λ), ψ_λ(0) = 0, ψ_λ′(0) = λ on [−h, 0], and m = −ψ_λ(−h) (WW24 (2.9)); they are horizontal shears (§2.2) under a flat surface.
- **Needs.** §6.1, §6.2, §3.1, §2.2, §1.1.

**T6.4 (§6.4) Solitary waves** (DdPMW26 (1.6)–(1.9), p. 2, and Theorem 1.1, p. 5).
- **Definition.** A *solitary wave* is a steady water wave as in §6.3, not periodic, whose domain and stream function converge as X → ±∞ to those of one laminar flow: Ω ∩ {|X| > R} approaches the strip ℝ × (0, d) in Hausdorff distance on vertical sections, and ψ(X, ·) → Ψ_S with first derivatives, uniformly on vertical sections. Here Ψ_S is a laminar stream function: Ψ_S″ = −γ(Ψ_S), Ψ_S = 0 at the surface and −m at the bed.
  - The mode of convergence is part of the definition; DdPMW26 (1.8) leaves it implicit, and the design states the one above, or a stronger one, as a parameter.
  - For constant vorticity ω, with the surface at height 0 and the bed at −d (DdPMW26 coordinates), Ψ_S(x₂) = −c x₂ − ω x₂²/2 (DdPMW26 (1.7)).
- **Checks.**
  1. (filed) The laminar flow with flat surface is a trivial solitary wave: −Ψ_S″ = ω, and Ψ_S(0) = 0 makes the surface a streamline.
  2. (filed) In DdPMW26's normalisation c = d = 1, the Bernoulli condition at the flat surface at infinity gives Q = |∇Ψ_S(0)|²/2 = c²/2 = 1/2, and the bed value is m = −Ψ_S(−1) = ω/2 − 1, that is β = 1 − ω/2 in DdPMW26 (1.9).
  3. (filed) A non-constant periodic steady wave is not solitary, since its surface has no limit as X → ∞.
- **Needs.** §6.3, §6.1, §6.2, §2.2.

**T6.5 (§6.5) Overhanging waves** (DdPMW26 p. 2, after (1.9); WW24 (2.8a), p. 7).
- **Definition.** A steady water wave (§6.3, periodic or solitary) is *overhanging* if its free surface S is not the graph of a function of X, that is the projection (X, Y) ↦ X is not injective on S.
- **Checks.**
  1. (filed) A surface that is a graph Y = η(X), such as a laminar flat surface, is not overhanging.
  2. (filed) Being overhanging is invariant under horizontal translations and under X ↦ −X, and not under rotations of the plane, since gravity fixes the vertical.
  3. (filed, made precise) A surface bounding the union of a strip, a disc above it and a neck joining them is overhanging: a vertical line through the disc that misses the neck meets the surface at the top and the bottom of the disc.
- **Needs.** §6.3, §6.4.

### Layer 7: boundary layers

**T7.1 (§7.1) The Prandtl equations** (IM26 (1.12)–(1.13), p. 3; IM26b (1.1)–(1.3), p. 3, and the data (1.21)–(1.24), pp. 12–13).
- **Definition.** Data: a tangential dimension m ≥ 1 and a tangential domain D ⊆ ℝ^m (open, or a torus), viscosity ν > 0, and outer Euler data (U_E, p_E) on the wall with the compatibility ∂_t U_E + (U_E·∇_x)U_E = −∇_x p_E (IM26b (1.3) in the stationary case). The unknowns U(t, x, y) ∈ ℝ^m and V(t, x, y) ∈ ℝ on D × (0, ∞) satisfy:
  - ∂_t U + (U·∇_x)U + V∂_y U − ν∂_y²U = −∇_x p_E and div_x U + ∂_y V = 0;
  - the no-slip condition U = 0, V = 0 at y = 0 (§1.3);
  - matching U → U_E as y → ∞.

  Variants:
  - The *stationary* system drops ∂_t and takes m = 1 with D = (x₀, x₀ + L) or (x₀, ∞), for any x₀ (decision 8).
  - Forward (inflow) data U(x₀, ·) = U₀ (IM26 (1.13), x₀ = 0) are a separate predicate.
  - For reversed flow, *mixed forward–backward data* prescribe U at x = x₀ where the flow is forward and at x = x₀ + L where it is reversed (IM26b (1.21)–(1.24), with x₀ = 1). The filed "inflow data at x = 1 on (1, 1 + L)" is the forward half of this.
  - The pressure-free uniform outer flow is U_E and p_E constant.

  Solutions are classical (C¹ in t and x, C² in y); the regularity class is a parameter.
- **Checks.**
  1. (filed) U = V = 0 with U_E = 0 and constant p_E solves the stationary and the unsteady systems.
  2. (filed) The constant profile U = U_E ≠ 0, V = 0 satisfies the pressure-free interior equations and fails no-slip.
  3. (filed) For m = 1, stationarity removes only ∂_t U, leaving UU_x + VU_y − νU_yy = −(p_E)_x.
  4. (filed) Y = y/√ν and Ṽ = V/√ν convert the system to viscosity one.
  5. For m = 1, the divergence equation and V(·, 0) = 0 give V(x, y) = −∫₀^y ∂_x U(x, s) ds (IM26 (1.13)).
- **Needs.** §1.3; IncompressibleFluids Conventions.

**T7.2 (§7.2) The Prandtl scaling** (IM26 (1.1)–(1.11), pp. 2–3).
- **Definition.** For the incompressible Navier–Stokes equations with viscosity ε > 0 near the wall {Y = 0}, on a tangential domain times (0, ∞) (the half-plane, or the quadrant (0, ∞)² of IM26), time-dependent or stationary, the Prandtl scaling is y = Y/√ε, U(t, x, y) = u(t, x, Y), V = v/√ε, P = p. For the stationary two-dimensional system it gives IM26 (1.9)–(1.11): UU_x + VU_y + P_x = Δ_ε U, UV_x + VV_y + P_y/ε = Δ_ε V, U_x + V_y = 0, with Δ_ε = ∂_y² + ε∂_x².
- **Checks.**
  1. (filed) For every ε > 0 the change of variables is a bijection on solutions, and U_x + V_y = u_x + v_Y.
  2. (filed) Multiplying the second equation by ε and setting ε = 0 gives P_y = 0; with the first equation at ε = 0 and the divergence equation, this is the stationary system of §7.1 with ν = 1 and p_E = P.
  3. (filed) The no-slip condition u = v = 0 at Y = 0 becomes U = V = 0 at y = 0.
- **Needs.** §7.1, §1.3; IncompressibleFluids Conventions.

**T7.3 (§7.3) The Blasius profile** (IM26 (1.21)–(1.24), p. 6, read with the correction below).
- **Definition.** For a uniform outer flow U_∞ > 0, viscosity ν > 0 and shift x₀ ∈ ℝ (on x > −x₀), a *Blasius function* is f ∈ C³([0, ∞)) with f‴ + ff″/2 = 0, f(0) = f′(0) = 0 and f′(z) → 1. The *Blasius profile* is U = U_∞ f′(z), V = (1/2)√(νU_∞/(x + x₀)) (z f′(z) − f(z)), with z = y√(U_∞/(ν(x + x₀))). The papers' case is U_∞ = ν = 1 and x₀ = 1 (IM26 (1.24)).
  - Existence and uniqueness of f (Weyl) are theorems, cited.
- **Source slip** (catch). IM26 (1.21)–(1.23) combine z = y/√(x + x₀), V = (zf′ − f)/√(x + x₀) and ff″ + f‴ = 0, and omit f(0) = 0. With those choices U_x + V_y = zf″/(2(x + x₀)) ≠ 0. The consistent pairs are the one above, or z = y/√(2(x + x₀)) and V = (zf′ − f)/√(2(x + x₀)) with f‴ + ff″ = 0 (Check 2). The filed text has the consistent form.
- **Checks.**
  1. (filed) For every C³ f, U_x + V_y = 0; with constant pressure, UU_x + VU_y = U_yy holds exactly when f‴ + ff″/2 = 0, since the two sides reduce to −ff″/(2(x + x₀)) and f‴/(x + x₀) (U_∞ = ν = 1).
  2. (filed) g(η) = f(√2 η)/√2 solves g‴ + gg″ = 0, and the profile reads U = g′(η), V = (ηg′ − g)/√(2(x + x₀)) with η = y/√(2(x + x₀)).
  3. (filed) After this rescaling it is the case β = 0 of §7.4.
- **Needs.** §7.1.

**T7.4 (§7.4) Falkner–Skan profiles** (IM26b (1.4)–(1.6), p. 6, and Lemma 1.1, p. 7, read with the correction below).
- **Definition.** For β ∈ ℝ, a *Falkner–Skan profile* is f ∈ C³([0, ∞)) with f‴ + ff″ + β(1 − f′²) = 0, f(0) = f′(0) = 0 and f′(η) → 1. For β < 2, with m = β/(2 − β), it gives the self-similar stationary Prandtl solution (§7.1, ν = 1) on x > 0 with outer flow U_E = x^m: U = x^m f′(η), η = √((m + 1)/2) y x^((m−1)/2), and V from the divergence equation with V(x, 0) = 0.
  - The *reversed branch* is the subclass with f″(0) < 0, f′ ≤ 0 on [0, η_*] and f′ > 0 on (η_*, ∞) (IM26b Lemma 1.1, after Stewartson, for β_* < β < 0; IM26b take −0.2 < β < 0).
- **Source slip** (catch). IM26b (1.5) takes η = y/x^((1−n)/2) without the factor √((n + 1)/2). With that variable the equation is (2 − β)f‴ + ff″ + β(1 − f′²) = 0, not (1.6); at β = 0 this is IM26's Blasius slip again. The filed text has the factor and is correct.
- **Checks.**
  1. (filed) β = 0 (m = 0, outer flow 1) is the Blasius profile in the normalisation g‴ + gg″ = 0 of §7.3 Check 2.
  2. (filed) β = 1 (m = 1, η = y) is Hiemenz's stagnation-point flow: U = x f′(y) with f‴ + ff″ + 1 − f′² = 0 and outer flow U_E = x.
  3. (filed) With η and U as above, the stationary Prandtl equation with pressure gradient −U_E U_E′ holds exactly when f solves the equation with β = 2m/(m + 1). After division by x^(2m−1) the direct computation gives ((m + 1)/2)(f‴ + ff″) + m(1 − f′²) = 0, and 2m/(m + 1) = β.
  4. (filed, with proof) The boundary conditions do not imply the reversed-branch signs: for β = 0, f″(η) = f″(0) exp(−∫₀^η f), so f″ has one sign; f″(0) ≤ 0 would make f′ nonincreasing from 0, contradicting f′ → 1; hence f″(0) > 0.
- **Needs.** §7.1, §7.3.

**Carriers for `Suggested.lean`** (guidance; the design decides).
- Statable on the pins as predicates with their Checks:
  - §1.1 on `AddCircle L × Set.Icc a b`;
  - §1.2 through `TauCeti.IsSolenoidalOn` on the zero extension (`Set.indicator`);
  - §1.3 in the pointwise form, and in the Sobolev form if PDE §1.2's `W^(1,p)_0` carrier is pinned;
  - §2.1–§2.2 as integral identities against `ContDiff`, `HasCompactSupport` test functions;
  - §2.3 on the half-plane and ℝ², with §2.3 Check 1 against `Orientation.IsYudovichSolution`;
  - §3.1 and §5.1–§5.3 as pointwise predicates on given data;
  - §4.1 on the torus through Fourier coefficients, and on ℝ² for 0 < α < 1/2 through the kernel;
  - §6.1–§6.5 and §7.1–§7.4 as pointwise PDE and ODE predicates.
- Needing carriers that are not pinned: §2.4, which needs W^(1,2)-closures of solenoidal test fields and the form operator (Tau Ceti has `LinearPMap.resolventSet` but no form-operator construction); §3.2's jump measure; §4.2's regularity classes, which need constant-speed parametrizations of Jordan curves. §4.2's Hausdorff-sense motion needs nothing new: it uses only Mathlib `Metric.hausdorffDist` and the image under x ↦ x + h u(t, x).
- No sorry'd data: §2.3's velocity on general domains and §2.4's operator are stated as predicates ("u is the velocity of w", "A is the Stokes operator") when their constructions are not available.

## Suppliers

All are on main (or Completed), so supply runs from them to this roadmap only. The two open pull requests at the end are not suppliers; they are listed because the filed text cites them.

- **IncompressibleFluids** (main):
  - Conventions (index conventions, solution concepts);
  - §1.1 (weak divergence, `TauCeti.IsSolenoidalOn`, and the ∇^⊥ convention of its Check);
  - §§1.2–1.4 (Leray projection, H¹_σ, the whole-space remark −ℙΔ = −Δ);
  - §2.2 (the whole-space Stokes semigroup, `TauCeti.stokesSemigroup`; §2.4 Check 2);
  - §6.1 (vorticity, classical Euler solutions, the shear Check);
  - §6.2 (Biot–Savart law, `Orientation.biotSavartKernel`);
  - §6.5 (Yudovich solutions on ℝ², `Orientation.IsYudovichSolution`).

  Its "Scope and ownership" names every setting of this roadmap as outside it.
- **PDE** (main):
  - §1.2 (`W^(1,p)_0`, restriction and zero extension);
  - §1.6 (Lipschitz domains, the trace operator agreeing with restriction, `ker T = W^(1,p)_0`);
  - §3.4 (Newtonian kernel; planar half-plane Green kernel by reflection);
  - §4.2 (weak Dirichlet problem, for the stream function on bounded domains).
- **FunctionSpacesOnDomainsAndBoundaries** (main): Layer 3 (traces on Lipschitz boundaries).
- **GeometricMeasureTheory** (main): §6.2 (divergence theorem on bounded Lipschitz domains for compactly supported C¹ fields; §1.2 Checks 1 and 4, §3.2 Check 3).
- **EllipticSystemsAndElasticity** (main): §10.1 (stationary Stokes system on bounded Lipschitz domains, Leray's formulation; §2.4 Check 1 only).
- **OneParameterSemigroups** (Completed): Part A (C₀ semigroups, generators, resolvents). It is used for vocabulary only; nothing here asserts generation on L^∞_σ.
- **RieszPotentialTheory** (main): Layer 1 (Riesz kernels and their Fourier transforms, for the normalisation of §4.1's plane kernel).
- **Tau Ceti** (pinned):
  - incompressible fields: `TauCeti.HasWeakDivergenceOn`, `TauCeti.IsSolenoidalOn`, `TestFunction.solenoidalSubmodule`, `TauCeti.solenoidalLp`, `TauCeti.stokesSemigroup`, `TauCeti.vorticity`, `Orientation.scalarVorticity`, `Orientation.biotSavartKernel`, `Orientation.IsYudovichSolution`;
  - curves: `TauCeti.IsJordanCurve`, `TauCeti.filledHull`, `TauCeti.IsJordanDomain`;
  - operators: `LinearPMap.resolventSet` and its resolvent identities.
  - `TauCeti.rieszPotential` is the ℝ≥0∞-valued potential of ‖f‖ and is not used as a velocity law.
- **Mathlib:**
  - `AddCircle`, `UnitAddTorus`, `ZLattice`;
  - Fourier coefficients and the Fourier transform, `TemperedDistribution.fourierMultiplierCLM`;
  - `Metric.hausdorffDist`;
  - `IsCoercive` (Lax–Milgram, real);
  - `ContDiff`, `HasCompactSupport`, `Set.indicator`.
- **Open pull requests, not in the merge order, not suppliers:**
  - **IncompressibleFlows (#237, draft).** Layer 4 (torus Stokes operator), Layer 8 (torus Yudovich theory), Layer 12 (energy-class distributional Euler solutions on the torus and ℝ^d), Layer 13 (periodic shear flows). The filed text cites Layers 4 and 12 in Needs lines. Here they are replaced by §2.4 and §2.1, which are general, and the torus case of §2.3 is deferred to #237 Layer 8 if it merges first (Risks 1).
  - **PlanePotentialFlowAndLift (#4677).** §2.1 (flow past a cylinder) is cited by the filed no-penetration Check. Here it is a comparison only (§1.2 Check 4 states the field itself).

## Consumers

No roadmap on main, in an open pull request or in a board package consumes these definitions yet. The searches are in the report. IncompressibleFluids, PDE, GeneralEllipticBoundaryProblems and EllipticSystemsAndElasticity each name parts of this scope as outside their own.

The intended consumers are later roadmaps on the census results:
- existence, bifurcation and singularity formation for water waves, steady (periodic, solitary, overhanging) and time-dependent (corners, Rayleigh–Taylor);
- the stationary Prandtl equations, separation and reversal, and the inviscid limit of stationary Navier–Stokes;
- local well-posedness and singularity formation for gSQG equations and patches on the half-plane;
- gradient growth and twisting for 2D Euler on domains and on the channel, and inviscid damping near monotone shears;
- weak solutions of 3D Euler (extension theorems, vortex-sheet data);
- the Stokes semigroup on Lᵖ_σ and L^∞_σ of nonsmooth domains, and Navier–Stokes on domains, which GeneralEllipticBoundaryProblems and EllipticSystemsAndElasticity leave out.

## Sources

Texts read through the sources service, all from arXiv (licence class open-repository, certified). Numbering and pages are those of the arXiv version recorded in `sources.toml`, whose printed page numbers equal the PDF page numbers. Published venues are recorded with their DOIs. Five extractions are OCR text (GS26, DEJ24, DdPMW26, Zla26, EPP25). Their displays used here were read on rendered pages (DEJ24 pp. 24–25, DdPMW26 pp. 1, 2 and 5, EPP25 pp. 3–4), or checked against the surrounding text.

- **CEG26.** Córdoba–Enciso–Grubic, Duke 175 (2026), arXiv v4. (1.1a)–(1.1d), (1.2) and (1.3), (2.1)–(2.4), Remark 2.1, the corner assumption (pp. 5–6), the definition of σ (p. 7), (2.21), the corner form (p. 8), (4.5).
- **WW24.** Wahlén–Weber, Duke 173 (2024), arXiv v4. (2.3a)–(2.3d), the hypothesis on γ (p. 6), Lemma 2.1, (2.7)–(2.11).
- **IM26.** Iyer–Masmoudi, Forum Math. Pi 14 (2026), arXiv v2. The arXiv title is "Global-in-x stability of steady Prandtl expansions for 2D Navier–Stokes flows". (1.1)–(1.13), (1.21)–(1.24); see the Blasius slip in §7.3.
- **DdPMW26.** Dávila–del Pino–Musso–Wheeler, Invent. Math. 244 (2026), arXiv v1 (OCR). (1.1)–(1.9), Theorem 1.1.
- **IM26b.** Iyer–Masmoudi, Publ. Math. IHÉS 144 (2026), arXiv v4. (1.1)–(1.6), Lemma 1.1, (1.21)–(1.24), Theorems 1.7–1.8; see the similarity-variable slip in §7.4.
- **Zla26.** Zlatoš, Invent. Math. 243 (2026), arXiv v2 (OCR). (1.1)–(1.2), Theorem 1.1.
- **Zla25.** Zlatoš, Duke 174 (2025), arXiv v2. (1.1)–(1.3), Theorems 1.1 and 1.3.
- **DEJ24.** Drivas–Elgindi–Jeong, Invent. Math. 238 (2024), arXiv v3 (OCR). Theorem 1.1, Theorem 2.10, Remark 2.12, (3.1)–(3.4), (3.10)–(3.11), Lemma 3.9, Theorem 3.10, §3.4.
- **MZ24.** Masmoudi–Zhao, Ann. of Math. 199 (2024), arXiv v1. (1.1), Theorem 1.1.
- **GS26.** Geng–Shen, Invent. Math. 243 (2026), arXiv v2 (OCR). (1.1)–(1.3), (1.9), Theorem 1.1, Remark 1.2, p. 4 (the pseudo-resolvent and C_(0,σ)), Corollary 1.5, Remarks 3.10 and 9.6.
- **EPP25.** Enciso–Peñafiel-Tomás–Peralta-Salas, Forum Math. Pi 13 (2025), arXiv v3 (OCR). The definition of weak solution (p. 3), the flat vortex sheet (p. 4), Theorem 1.4.
- **HHM25.** Hassainia–Hmidi–Masmoudi, Invent. Math. 242 (2025), arXiv v2. (1.1), (1.5)–(1.6), Theorem 1.1, (3.6).
- **KYZ17.** Kiselev–Yao–Zlatoš, *Local regularity for the modified SQG patch equation*, Comm. Pure Appl. Math. 70 (2017), arXiv v1. (1.1)–(1.2), Definitions 1.1–1.2, (1.6), Remarks 2–4. Added because it is the patch definition Zla25 and the filed text rest on.
- **DLSz09.** De Lellis–Székelyhidi, *The Euler equations as a differential inclusion*, Ann. of Math. 170 (2009), arXiv v3. (1)–(2). Added for the distributional Euler solution.
- **AG13.** Abe–Giga, Acta Math. 211 (2013): attribution only, as cited by GS26 p. 4 for the description of C_(0,σ) on bounded Lipschitz domains. It is recorded uncertified, without its text.

## Risks

1. **Open pull requests overlapping the scope.**
   - IncompressibleFlows (#237) plans torus versions of §2.1, §2.2, §2.3 and §2.4. If it merges first, its Layer 12 and Layer 13 notions are special cases here and become agreement Checks, and its Layer 8 owns torus Yudovich solutions; §2.3 then cites it instead of stating the torus case. If this roadmap merges first, #237 should cite §2.1–§2.2 here. The merge order decides; neither is in it now.
   - PlanePotentialFlowAndLift (#4677) is referred to only for comparison.
2. **Definitions that would presuppose theorems.** Each is phrased so that it does not, and the design must keep it so.
   - The velocity of a vorticity on a general planar domain (§2.3) is determined by its conditions only through the Hodge decomposition. The definition carries the conditions, and explicit formulas are given on the papers' domains.
   - The Stokes resolvent on L^∞_σ and on Lᵖ_σ for p < 2 (§2.4). The definition is the part of the L² form operator, or the solution map on the set where it exists.
   - The identification of L^p_σ with no-penetration fields (§1.2). It is a remark.
   - Existence of Blasius and Falkner–Skan functions, and of vorticity functions without stagnation points. These are remarks.
3. **Carriers.**
   - §2.4 needs the W^(1,2)-closure of solenoidal test fields, the form operator, and complex Lax–Milgram for sectors (Mathlib's `IsCoercive` is real; the definition uses only λ > 0).
   - §3.2 needs jump measures on C¹ hypersurfaces.
   - §4.1's plane law for 1/2 ≤ α < 1 needs principal values or a multiplier class beyond Schwartz functions with smooth symbols. Mathlib's `fourierMultiplierCLM` needs a symbol of temperate growth, which |ξ|^(−2+2α) is not at 0.
   - §4.2's regularity classes need constant-speed parametrizations.

   Zla25 also mentions the Dirichlet fractional Laplacian on general domains. That would need unbounded functional calculus, which neither library has. It is outside the filed settings and is not planned here.
4. **OCR texts.** GS26, DEJ24, DdPMW26, Zla26 and EPP25 have no text layer on most pages. Signs and exponents in their displays (DEJ24's (−Δ)^(−α), DdPMW26's ∇^⊥Ψ := (∂₂Ψ, −∂₁Ψ), GS26's sector) were read on rendered pages. The design should do the same for any further display it cites.
5. **Source slips found.**
   - IM26 (1.21)–(1.23): the Blasius profile with z = y/√(x + x₀), V = (zf′ − f)/√(x + x₀) and f‴ + ff″ = 0 is not divergence-free, and f(0) = 0 is missing.
   - IM26b (1.5)–(1.6): the similarity variable lacks the factor √((n + 1)/2).
   - DEJ24 (3.11): at α = 1 it is the Euler equation for −ω, while DEJ24 (3.3)–(3.4) and its proof of Theorem 3.10 use the Euler sign.
   - Filed text:
     - the gSQG range is in DEJ24's parameter (decision 11);
     - patches are restricted to disjoint ones (decision 12);
     - Bernoulli Check 3 is wrong as stated;
     - Taylor Check 3 is empty;
     - the kinematic Check writes "v_x" for a component;
     - no-penetration uses Lᵖ (decision 3);
     - "P = −σκ" needs an orientation (§5.1 Check 5, §6.2);
     - the Needs lines contain cycles (decision 1).
6. **Convention traps.** The design records each as a conversion Check.
   - ∇^⊥ is (−∂₂, ∂₁) in IncompressibleFluids, HHM25, MZ24 and DEJ24, and (∂₂, −∂₁) in Zla25, Zla26 and KYZ17.
   - The steady papers' velocity (ψ_Y, −ψ_X), which DdPMW26 call ∇^⊥Ψ.
   - Three normalisations of the Bernoulli constant.
   - GS26's Stokes operator is negative (PΔ), while IncompressibleFluids §1.4's −ℙΔ is positive.
   - The torus normalisation (ℝ/2πℤ in DEJ24 and MZ24) against Mathlib's unit circle.
7. **Size.** Twenty-three sections, of which §2.4 and §2.3 are the heaviest. If the design must stay small, §2.4 could become its own dictionary on the Stokes operator on domains; it has no consumer inside this roadmap. A later roadmap stating GS26's theorems would then build on that dictionary rather than on this one.
