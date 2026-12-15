# TARGET-FluidInterfacesAndBoundaryLayersDictionary — triage report

**Verdict: design.** Name `FluidInterfacesAndBoundaryLayersDictionary`, Base none, Owner none.
Deliverables: `packages/FluidInterfacesAndBoundaryLayersDictionary/target.md` (23 sections in 7
layers), `packages/FluidInterfacesAndBoundaryLayersDictionary/sources.toml` (15 works; 14
certified from arXiv, 1 uncertified attribution). No references request: every text needed was
read legally.

## Input

Issue #34604 in TauCetiProject/TauCetiRoadmapJobs, "[Target] Dictionary: free-boundary water
waves and Prandtl boundary layers". The copy in the job brief is truncated, so the full body was
read with `gh issue view`. The filed text has 21 definitions in 11 census layers and 12 papers.
Its Needs lines cite IncompressibleFluids, PDE, FunctionSpacesOnDomainsAndBoundaries,
IncompressibleFlows (open draft PR #237) Layers 4 and 12, and PlanePotentialFlowAndLift (open PR
#4677) §2.1. Nothing in the issue or in any fetched page or file asked for an action. No
suspicious instruction was found.

## What was searched

### Open targets and designs (consolidation)

The board lists 7 open targets and 2 open designs.
- Targets: TriangulatedGenerationAndDecompositionsDictionary (#34611),
  TensorTriangularGeometryDictionary (#34605), MotivicHomotopyAndCobordismDictionary (#34606),
  HyperkahlerAndQuaternionKahlerGeometryDictionary (#34610), HarmonicMapsDictionary (#34609),
  EinsteinEvolutionAndBlackHolesDictionary (#34607), DonaldsonThomasTheoryDictionary (#34608).
- Designs: WrappedFukayaCategoriesDictionary (#34946), MinimalModelProgramDictionary (#34939).

None defines a fluid, interface, wall or boundary-layer notion. I read the full bodies of the
three analytic or geometric siblings (#34607, #34609, #34610), because they are the only ones
near PDE. They have no overlap, so nothing is merged.

### Ownership: roadmaps on main, open roadmap pull requests, board packages

- `roadmaps list` (index of 320 open roadmap pull requests, 2026-12-15T12:07Z).
  - Fluid-related entries:
    - #237 IncompressibleFlows (draft);
    - #4677 PlanePotentialFlowAndLift;
    - #3397 PlanarDeformingSwimmers (draft);
    - #3455 EllipsoidalFiguresOfEquilibrium.
  - Also relevant: #1325, a revision of OneParameterSemigroups.
- `roadmaps grep -i` over main and the open pull requests, one pattern at a time:
  - Patterns: Prandtl, Blasius, Falkner, water.wave, vortex sheet, vortex patch,
    quasi-geostrophic, SQG, Rayleigh.Taylor, no-slip, no-penetration, impermeab, Yudovich,
    Couette, Stokes operator, Stokes resolvent, kinematic, Bernoulli, stream function,
    free.surface, shear flow, boundary layer.
  - Patterns with no relevant hit:
    - No hit at all: Falkner, quasi-geostrophic, Rayleigh.Taylor, no-penetration, Couette, Stokes
      resolvent.
    - Hits with another meaning:
      - "Prandtl" (ClassicalSolutionsOfLinearElasticity: Prandtl's stress function in torsion);
      - "Blasius" (Don Blasius in automorphic roadmaps; the Blasius force theorem in #4677);
      - "SQG", "kinematic" (integral geometry's kinematic formula), "Bernoulli" (numbers and
        polynomials);
      - "free.surface" (#3455's rotating self-gravitating masses; elasticity);
      - "boundary layer" (singular perturbation of ODEs, harmonic analysis).
  - IncompressibleFluids (main): its README matches "water wave", "vortex sheet", "vortex patch",
    "no-slip" and "boundary layer" only in its "Scope and ownership", which lists all of them as
    outside its scope. It also matches "Yudovich" (§6.5, `Ω = ℝ²`), "Stokes operator" (§1.4, whole
    space), "stream function" and "shear flow" (the §6.1 Check).
  - IncompressibleFlows (#237): "Yudovich" (Layer 8, torus) and "Stokes operator" (Layer 4,
    torus).
  - GeneralEllipticBoundaryProblems (main): "Stokes operator", in its exclusion (quoted below).
  - PlanarDeformingSwimmers (#3397): "Stokes operator" and "shear flow". It is about
    zero-Reynolds swimmers in a background shear, built on ExteriorStokesResistance. That is
    stationary exterior Stokes theory, with no overlap.
  - PlanePotentialFlowAndLift (#4677): "impermeab", "stream function", "Bernoulli". These are
    potential flow, Bernoulli's pressure for steady irrotational flow (§1.2) and flow past a
    cylinder (§§2.1–2.2). Its Bernoulli is not the free-surface condition.
  - EllipticProblemsOnNonsmoothDomains (main): "stream function", in its Moffatt-eddies section
    on corner singularities of the stationary Stokes system, which builds on
    EllipticSystemsAndElasticity §10.1. It consumes stationary Stokes theory and owns no notion
    here.
- Board packages named for fluids: CompressibleEulerEquations (on main; ℝⁿ and ℝ × torus, no
  walls or interfaces; no grep hit for walls, slip or vortex sheets), CompressibleEulerEquationsPartII,
  IncompressibleFlows and StokesReciprocity (review reports only). None owns a notion here.

### Suppliers read

- IncompressibleFluids: Conventions, §§1.1–1.4, §2.2, §6.1, §6.2, §6.5, "Scope and ownership".
- PDE: §1.2, §1.6, §3.4, §4.2, and its scope ("every statement below is scalar").
- FunctionSpacesOnDomainsAndBoundaries: Layer 3.
- GeometricMeasureTheory: §6.2.
- EllipticSystemsAndElasticity: Layer 10 / §10.1 and "Scope and ownership".
- GeneralEllipticBoundaryProblems: "Scope", §6.2, §9.2.
- OneParameterSemigroups: Part A.
- RieszPotentialTheory: Layer 1.
- Open PRs, read at their heads (comparison only):
  - #237: Layers 4, 8, 12, 13 and "Mathematical scope and conventions".
  - #4677: §1.2, §§2.1–2.2.
- Open PR #1325 restructures OneParameterSemigroups but keeps "Part A — Strongly continuous
  semigroups". This roadmap uses Part A only for vocabulary (generators, resolvents), so nothing
  here depends on #1325.

### Libraries

- Tau Ceti at the pin (names checked by hand, since the resolver skips library names):
  - incompressible fields: `TauCeti.HasWeakDivergenceOn`, `TauCeti.IsSolenoidalOn`,
    `TestFunction.solenoidalSubmodule`, `TauCeti.solenoidalLp`, `TauCeti.stokesSemigroup` (whole
    space), `TauCeti.vorticity`, `TauCeti.IsEulerHsSolution`;
  - planar fields: `Orientation.scalarVorticity`, `Orientation.biotSavartKernel`,
    `Orientation.IsYudovichSolution` (whole plane, velocity ω ⋆ K₂);
  - curves: `TauCeti.IsJordanCurve`, `TauCeti.filledHull`, `TauCeti.IsJordanDomain`;
  - other: `TauCeti.outerNormal`, `LinearPMap.resolventSet`, and `TauCeti.rieszPotential`, which
    is ℝ≥0∞-valued (the potential of ‖f‖) and so cannot carry a signed velocity law.
  - There are no water-wave, Prandtl, gSQG, patch, interface, no-slip or domain Stokes
    definitions.
- Mathlib: `AddCircle`, `UnitAddTorus`, `ZLattice`, `TemperedDistribution.fourierMultiplierCLM`,
  `Metric.hausdorffDist`, `IsCoercive`.

## What was found

1. **Every filed notion is unowned.** IncompressibleFluids' "Scope and ownership" names the
   whole filed scope as outside it: domains with boundary and every boundary condition (the
   Stokes operator on a domain, no-slip, boundary layers); the periodic setting; free boundaries
   and water waves; vortex patches and vortex sheets. No roadmap on main, open pull request or
   board package defines any of the 21 notions.
2. **The Stokes operator on a domain is unowned.**
   - GeneralEllipticBoundaryProblems' Scope excludes "the Stokes operator, its semigroup and the
     Navier–Stokes equations on domains".
   - EllipticSystemsAndElasticity says its Layer 10 is stationary.
   - PDE is scalar.
   - #237 assigns "Stokes-domain questions" to PDE, which does not plan them.
   - target.md says so in its Scope and states §2.4 without presupposing GS26's estimate.
3. **Distributional Euler solutions on open sets are unowned on main.** #237 Layer 12 is an open
   draft and covers only the torus and Euclidean space in the energy class. Vortex sheets
   (`sign(x_d)e₁`) and channel shears are in no global `L²`. §2.1 states the `L²_loc` notion, with
   a version on domains.
4. **Two notions the filed text uses have no section:** no-slip (now §1.3) and weak Euler
   solutions (now §2.1).

## Why the verdict is design

The target is a new dictionary with its own subject: incompressible flow at walls, free surfaces,
interfaces and boundary layers.
- **Not a duplicate, and nothing to merge into:** no open target, open design or existing
  roadmap covers it.
- **Not a Part II of IncompressibleFluids:**
  - IncompressibleFluids deliberately excludes this whole scope.
  - The dictionary imports IncompressibleFluids' sections by name and number, and replans none
    of them.
  - Where it widens one of its notions (Yudovich on planar domains, the Stokes operator on a
    domain), it does so in a new section, with a Check that recovers the whole-space notion.
  - It draws equally on PDE, GeometricMeasureTheory, EllipticSystemsAndElasticity and
    RieszPotentialTheory.
- **Supply direction is clean:** every supplier is on main or Completed, and nothing supplies
  back. The two open pull requests the filed text cites (#237, #4677) are not in the merge order.
  They are not suppliers; they are treated as comparisons (target.md, Suppliers and Risks 1).

## Catches (the filed text corrected or widened; details in target.md)

1. The census layer order is not a dependency order. The Needs lines contain a cycle (steady
   water wave ↔ vorticity function / Bernoulli condition) and a backwards edge (Yudovich →
   patch). Final targets gives an acyclic order.
2. No-slip is named in the scope and used by Prandtl, the scaling and the Stokes operator, but
   has no section. It is added (§1.3).
3. No-penetration with `u ∈ Lᵖ(Ω)` makes the filed Check's own examples (strip shears, flow past
   a disc) non-examples. It is restated for fields locally integrable up to the boundary (§1.2).
4. Weak Euler solutions are cited from an open draft that is torus/whole-space and energy-class.
   The distributional notion on open sets and domains is added (§2.1).
5. The gSQG `∇^⊥` convention is unfixed in the filed formula. With IncompressibleFluids'
   convention, its `α = 0` member is Euler for `−ω`. The roadmap fixes `u = −∇^⊥(−Δ)^(−1+α)θ`
   and adds paper conversions (§4.1).
6. The filed "torus range α ≥ 1/2" is DEJ24's parameter, which is `1 − α` in the filed one
   (§4.1, decision 11).
   - Witness: DEJ24 line 921–922, read on the rendered p. 24.
   - At α = 1, DEJ24 (3.11) is the Euler equation for −ω, while DEJ24 (3.3)–(3.4) use the
     Euler sign.
7. "Disjoint bounded patches" is narrower than the definition the papers rest on. KYZ17
   Definition 1.2 asks only for pairwise disjoint boundaries and allows nested patches (KYZ17
   line 146–163, line 203–206). See §4.2 and decision 12.
8. The Stokes operator on `L^∞_σ` is not densely defined (its domain lies in `C_(0,σ)`; GS26
   line 114–124), so "generates the Stokes semigroup" cannot be a `C₀` statement. The filed
   pseudo-resolvent definition on a sector presupposes GS26 Theorem 1.1. §2.4 defines the operator
   as the part of the `L²` form operator and cites sectoriality as a remark.
9. Yudovich solutions on multiply connected domains need circulation data. The annulus field
   `x^⊥/|x|²` is the witness (§2.3 Check 5).
10. Three normalisations of the Bernoulli constant appear: the filed steady-wave form is twice
    the filed Bernoulli form, and WW24 shifts by `gh` (WW24 line 233–237, 315–336; DdPMW26 line
    56, 79). The roadmap fixes one form (§6.2).
11. Filed Bernoulli Check 3 is wrong: adding a constant to ψ does not change `Q`.
12. Filed Taylor Check 3 is empty: `a` is a one-sided derivative of the given `P` (CEG26 line
    318).
13. The filed kinematic Check writes "v_x" for a component.
14. "P = −σκ" needs an orientation. The resting droplet `P = σ(d − 1)/R` fixes the sign (§5.1
    Check 5).
15. Stationary Prandtl data under reversal are mixed: forward at `x = 1`, backward at `x = 1 + L`
    (IM26b line 516–529). The filed "inflow data at x = 1" covers only the forward half (§7.1).
16. Source slip, IM26 (1.21)–(1.23) (IM26 line 229–231):
    - With `z = y/√(x + x₀)`, `V = (zf′ − f)/√(x + x₀)` and `f‴ + ff″ = 0`, the profile has
      `U_x + V_y = zf″/(2(x + x₀)) ≠ 0`.
    - `f(0) = 0` is missing.
    - The filed text uses a consistent form (§7.3).
17. Source slip, IM26b (1.5)–(1.6) (IM26b line 244–251):
    - The similarity variable lacks the factor `√((n + 1)/2)`.
    - With the printed variable, the equation would be `(2 − β)f‴ + ff″ + β(1 − f′²) = 0`.
    - The filed text has the factor (§7.4).
18. Filed Galilean invariance of the water-wave equations needs a translation-invariant bottom
    (§5.1 Check 3).

Every Check in target.md was verified by hand. The computations include:
- the Blasius and Falkner–Skan reductions (`((m + 1)/2)(f‴ + ff″) + m(1 − f′²) = 0`);
- `f″(0) > 0` at β = 0;
- the gravity-removal change of frame;
- the droplet;
- `L^∞_σ ≠ C_(0,σ)` through `1_(|x|<1/2)(−x₂, x₁)` on the disc;
- the half-plane reflection;
- the solitary-wave constants `Q = 1/2`, `β = 1 − ω/2` (DdPMW26 line 76–90).

## Open pull requests touching the scope (not in the merge order)

- **#237 IncompressibleFlows (draft):**
  - Plans the torus Stokes operator (Layer 4), torus Yudovich theory (Layer 8), energy-class
    weak Euler solutions (Layer 12) and periodic shears (Layer 13).
  - If it merges first, its Layers 12–13 become agreement Checks here and §2.3 cites its Layer 8
    for the torus. If this roadmap merges first, #237 should cite §§2.1–2.2.
- **#4677 PlanePotentialFlowAndLift:** comparison only. §1.2 Check 4 states the flow past a disc
  itself.
- **#1325 OneParameterSemigroups revision:** the cited Part A survives under the same title.
- **#3397 PlanarDeformingSwimmers (draft)** and **#3455 EllipsoidalFiguresOfEquilibrium:** no
  overlap.

## Sources

- All fourteen texts were fetched from arXiv through the sources service, into scratch manifests.
  They were merged into `sources.toml`, with provenance fields compared against the fetches (no
  differences).
- `sources check` reports 0 problems. Printed page numbers equal PDF page numbers in every text
  cited.
- Five extractions are OCR text: GS26, DEJ24, DdPMW26, Zla26 and EPP25. Their displays used here
  were read on rendered pages (DEJ24 pp. 24–25; DdPMW26 pp. 1, 2, 5; EPP25 pp. 3–4) or checked
  against the surrounding text.
- **IM26:** the arXiv v2 title ("Global-in-x stability of steady Prandtl expansions for 2D
  Navier–Stokes flows") differs from the Forum Math. Pi title the filed target gives. The two were
  matched by authors and content. The published text was not read, and `version_note` says so.
  A web search did not show the published title on arXiv; the design should confirm the match
  if it cites published numbering.
- **Added in triage:**
  - KYZ17 (the patch definition Zla25 rests on);
  - DLSz09 (distributional Euler solutions);
  - AG13: attribution only, cited through GS26 p. 4, recorded uncertified, text not read and not
    needed.
- **DOIs:** not recorded for KYZ17 and DLSz09, because they were not confirmed.
