# PORT-FluidInterfacesAndBoundaryLayersDictionary

- Branch: `roadmap/fluid-interfaces-and-boundary-layers-dictionary`, from `77b4687` (main).
- Head commit: `47e21b7a4` — "FluidInterfacesAndBoundaryLayersDictionary: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/FluidInterfacesAndBoundaryLayersDictionary/{README.md,Suggested.lean,metadata.toml}`.
  The port edited nothing outside the folder. `additions.json` is `{"additions": []}`, and the
  accepted plan declares no supplier gaps, so no supplier addition was applied.

## Build

`lake build TauCetiRoadmap.FluidInterfacesAndBoundaryLayersDictionary.Suggested`:

    Build completed successfully (11092 jobs).

5 warnings, all "declaration uses `sorry`" (one per theorem: lines 89, 138, 151, 184, 231). No errors
and no other warnings.

## Gate

    gate FluidInterfacesAndBoundaryLayersDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check (`gate --depcheck … --movable --content …`) on the committed README:

    depcheck: 33 roadmaps, 127 edges, 0 problem(s)

The check printed no UPWARD, CYCLE or `moved:` line. All five supplier roadmaps are on main:
IncompressibleFluids, PDE, EllipticSystemsAndElasticity, GeometricMeasureTheory and
RieszPotentialTheory.

## Draft pull request body

This pull request adds FluidInterfacesAndBoundaryLayersDictionary, a dictionary of the objects that
current research on incompressible flow at walls and interfaces uses to state its theorems. Each
object is defined in the generality those theorems need, with the elementary facts and computed
Checks that fix its conventions. IncompressibleFluids covers only the whole space and leaves out
every setting this roadmap provides:

- walls: periodic slabs and the periodic channel, the no-penetration condition with the solenoidal
  spaces L^p_σ, L^∞_σ and C_(0,σ) of an arbitrary open set, and the no-slip condition;
- flows bounded by walls: distributional Euler solutions on domains, shear flows, and Yudovich
  solutions on finitely connected planar domains and the channel, which carry their circulations
  as data;
- the L² Stokes operator with no-slip condition on every open set, together with its parts in
  L^p_σ, L^∞_σ and C_(0,σ);
- material interfaces and vortex sheets;
- generalized SQG velocity laws on the torus, the plane and the half-plane, and patch solutions;
- the water-wave equations, the Taylor coefficient and the Rayleigh–Taylor sign conditions,
  including the version that degenerates at corners;
- steady free-surface flows: vorticity functions, the Bernoulli condition, and steady, solitary
  and overhanging water waves;
- the Prandtl equations, the Prandtl scaling, and the Blasius and Falkner–Skan profiles.

The roadmap states no theorem of the papers it serves (Córdoba–Enciso–Grubic, Wahlén–Weber,
Dávila–del Pino–Musso–Wheeler, Iyer–Masmoudi, Zlatoš, Drivas–Elgindi–Jeong, Masmoudi–Zhao,
Geng–Shen, Enciso–Peñafiel-Tomás–Peralta-Salas, Hassainia–Hmidi–Masmoudi, Kiselev–Yao–Zlatoš).
Their sign and normalisation conventions differ, and a conversion table pins each one to this
roadmap's convention with a witness. The four headline theorems are classical results that the
definitions make statable:

- on a bounded Lipschitz domain, for 1 < p < ∞, the Lᵖ closure of the solenoidal test fields
  equals the no-penetration subspace, and a slit disc shows that the Lipschitz hypothesis is
  needed;
- on every open set, the L² Stokes operator, defined as the operator of the Dirichlet form, is
  self-adjoint and nonpositive with every λ > 0 in its resolvent set, and on ℝ^d it is the
  generator of Tau Ceti's Stokes semigroup;
- for 0 ≤ α < 1/2, the generalized SQG Fourier law equals the kernel law with the constant
  C_α = 4^α Γ(1 + α)/(2π Γ(1 − α));
- the Blasius similarity field is divergence-free, and it solves the stationary Prandtl equations
  exactly when f‴ + ff″/2 = 0.

## Dependencies that are still pull requests

None. Every supplier the README cites in a `*Needs:*` line, a Dependencies block or the supplier
contracts is a roadmap on main: IncompressibleFluids, PDE, EllipticSystemsAndElasticity,
GeometricMeasureTheory and RieszPotentialTheory. "Scope and ownership" names two other roadmaps,
but only to draw a boundary, not to consume anything:

- GeneralEllipticBoundaryProblems is on main;
- PlanePotentialFlowAndLift is an open pull request, named only to say that the potential flow
  past a disc in a §1.2 Check is stated here in this roadmap's own words.

The depcheck counts neither as an edge.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form:

- it states the four headlines of the Summary, with the Stokes headline split into two theorems,
  and only the definitions they need: `solenoidalClosure`, `stokesFormSpace`, `dirichletForm`,
  `IsStokesPair`, `gsqgConstant`, `gsqgKernelVelocity`, `IsStationaryPrandtlSolution`,
  `blasiusVariable` and `blasiusProfile`;
- every definition has a real body on a native carrier; there is no sorry'd data, no `example`,
  no `set_option`, no padding, and `theorem` is used throughout;
- the module docstring names the one statement that is not statable at the pins: the complex
  Stokes operator. Tau Ceti's solenoidal spaces are real-linear and have no complexification at
  the pins.

The port left the file byte-identical to the package's.

Imports: I appended `#min_imports` in a temporary build. It reported "Imports are minimal, but can
be normalized" to a 7-module subset. I kept the package's 17-module header, because every module
in it is one the file uses directly (Gamma, sqrt, the Fourier transform, Schwartz space and
others). No module of another package and no roadmap module is imported, and all 17 exist at the
pins.

Section binders: I put `#check @name` for all 14 declarations in one temporary build and compared
each elaborated type with its README statement. Nothing changed, and no binder was lost:

- the Lipschitz headline carries `1 < p`, `p ≠ ∞`, `Bornology.IsBounded` and `IsLipschitzDomain E'`;
- the gSQG headline carries `0 ≤ α`, `α < 1/2` and `Fact (finrank ℝ F = 2)`;
- the Blasius headline carries `0 < Uinf`, `0 < ν` and `ContDiff ℝ 3 f`;
- the Stokes headlines carry only the standing instances on `E`, as the README says: no regularity
  of Ω.

The temporary lines were removed, and the file is identical to the package's again.

## Supplier replacements and duplication removals

None was needed. Each item below was checked again.

- **Library names.** In a temporary build (reverted afterwards) I elaborated `#check @` for every
  library name the README cites: 66 names, 34 from Tau Ceti and 32 from Mathlib, with their
  modules imported. All exist at the pins. The worker's resolver did not check library names on
  this host, so this build is the check.
- **Headlines already in the library.** I grepped the pinned Tau Ceti and Mathlib for each
  headline's object and found no match:
  - no domain Stokes operator: Tau Ceti's weak Stokes operator in
    `Analysis/PDE/Incompressible/LinearStokes.lean` is on the whole space;
  - no solenoidal closure on Lipschitz domains;
  - no Fourier transform of `|x|^(−s)` or gSQG kernel;
  - no Blasius, Prandtl, vortex-sheet, water-wave, Rayleigh–Taylor or patch material.
  The library-matches file had no hits either: Loogle found nothing, and LeanSearch timed out.
- **Duplication sweep by object.** I used `roadmaps grep` over main and 316 open heads, and read
  the sibling checkouts listed in the brief. I searched for Prandtl, Blasius, SQG, vortex sheet,
  water wave, Rayleigh–Taylor, no-slip, no-penetration, Stokes operator, Yudovich, kinematic
  condition, solitary wave, Falkner–Skan, Taylor coefficient, patch, shear flow, periodic channel,
  Bogovskiĭ, C_(0,σ), L^∞_σ and Bernoulli condition, then read the hits:
  - IncompressibleFluids (main) lists as outside it domains with boundary, the Stokes operator on
    a domain, no-slip, boundary layers, free boundaries and water waves, vortex patches and
    sheets, and the periodic setting.
  - GeneralEllipticBoundaryProblems (main) lists as outside it the Stokes operator, its semigroup
    and Navier–Stokes on domains.
  - PDE (main) is scalar and plans no Stokes operator.
  - EllipticProblemsOnNonsmoothDomains (main) covers stationary Stokes corner singularities, a
    different object.
  - SobolevDifferentialForms (main) names Bogovskiĭ operators only as outside it.
  - ClassicalSolutionsOfLinearElasticity (open) uses "Prandtl" for the Prandtl torsion problem.
  - PlanePotentialFlowAndLift (open) has the Blasius force theorem of potential flow, a different
    object.
  - SolitaryWavesAndBlowUp and its relatives (main) treat dispersive solitary waves, not water
    waves.
  - IncompressibleFlows (open, on the never-cite list) works on tori and ℝ^d and leaves bounded
    domains outside; see Unresolved for its torus Biot–Savart law.
  - MeanCurvatureFlowDictionary (open) defines the scalar mean curvature of a boundary, for the
    inward normal, as H = −⟨H⃗, ν_out⟩. This is the same as this roadmap's curvature convention:
    the sphere of radius R has H = (d − 1)/R in both. This roadmap uses it only as a convention
    for the dynamic boundary condition, not as a target, so no citation was added.
  No object has two owners.
- **Ownership against open pull requests.** I checked the 35 sibling checkouts and the 316 open
  heads indexed by the tool. Of the four roadmaps closest by vocabulary in `scratch/overlaps.md`,
  PlanePotentialFlowAndLift and IncompressibleFlows were read and own nothing stated here (see
  above). IncompressibleFluids, EllipticSystemsAndElasticity and PDE appear in the overlaps list
  only through bulk pull requests that touch many roadmaps. I cite them as they are on main, and
  no cited id is dropped (the overlaps tool lists none).

## Upstream-reviewer fixes made in the port

1. **Review remark C01: DEJ24's two sign conventions.** I added a row to the Conventions sign
   table: `DEJ24 (A.4), p. 42 | u = ∇^⊥ψ, ψ = −(−Δ)^(−1/2)ω … | α = 1/2, their ω is θ`. The
   locator is DEJ24 line 1585 of the extraction, on printed p. 42. I also extended the last
   Check of §4.1: the SQG system restated as (A.4) uses the convention here, and its steady
   state sin x₂ has stream function −sin x₂ and velocity (cos x₂, 0), opposite to the velocity
   (−cos x₂, 0) that (3.11) gives (§2.2).
2. **Review remark C02: GS26 p. 4 locator.** The §2.4 remark used to cite p. 4 for "the domain of
   A in L^∞_σ lies in C_(0,σ)", which the page shows only for F ∈ C_(0,σ). The remark now gives
   the argument: for bounded F, (λ − A)⁻¹F ∈ W^(1,p) with p > d. The source proves this on p. 4
   for F ∈ C_(0,σ)(Ω) using only that F is bounded (GS26 lines 118–124). So the function is
   continuous, divergence-free and zero on ∂Ω, and Abe–Giga's description (§1.2) applies.
3. **Two cycles among the roadmap's own `*Needs:*` lines.** These are new findings of the port.
   - §2.1 listed "§2.2 and §3.2, used by a Check only", while §2.2 and §3.2 both need §2.1.
   - §7.3 listed "§7.4, used by a Check only", while §7.4 needs §7.3.
   The repository's README forbids cycles among stated needs and remarks inside a `*Needs:*`
   paragraph. I removed the forward entries from both lines. The Checks that use those sections
   keep their prose pointers ("Stationary shears (§2.2) and flat vortex sheets (§3.2)", "the case
   β = 0 of §7.4"), so no mathematics was lost.
4. **§7.4 wording.** "at β = 0 this is the Blasius slip of §7.3 again" was colloquial and unclear.
   It now names the pair (the variable y/√x with f‴ + ff″ = 0), says it is the inconsistent
   combination of IM26's Blasius formulas recorded in §7.3, and gives the consistent equation
   2f‴ + ff″ = 0.
5. **Summary wording.** "existence, stability, … are for the roadmaps that consume it" read as a
   deferral to roadmaps that do not exist. It now reads "… lie outside it", a definite scope
   statement.

The README needed no reordering. The package already had the required shape: the `**Summary.**`
overview with the headline theorems, "How it sits in Tau Ceti" and the layer guide, then
Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts and
References.

## Unresolved

- **IncompressibleFlows.** This open pull request, by another author and not in the merge order,
  plans the torus Biot–Savart law. That law is the α = 0 case of this roadmap's torus gSQG law
  (§4.1). IncompressibleFlows is on the never-cite list, and this roadmap owns the general family,
  so no citation was added. If IncompressibleFlows merges, its torus law and §4.1 at α = 0 should
  be compared then.
- **Carried over from the accepted review for human reviewers.** None of these block:
  - the dictionary scope of the roadmap;
  - AG13 is uncertified and was not read; it backs only the C_(0,σ) remark of §1.2 and now the
    reasoning of the corrected §2.4 remark;
  - the published versions of the arXiv sources were not compared with the arXiv numbering.
- **Suspicious text.** None was found in the package, the reports, the sources or the other
  roadmaps read.

## Supplier citations

Every cross-roadmap citation was checked again on main. The port added none and changed none, apart
from removing §2.2 and §3.2 from §2.1's needs and §7.4 from §7.3's needs (all internal).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PDE §1.6 | yes | yes | local-graph Lipschitz predicate; C¹ case |
| 1.2 | IncompressibleFluids §1.1 | yes | yes | weak divergence, solenoidal subspace |
| 1.2 | PDE §1.6 | yes | yes | extension operator |
| 1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem on bounded Lipschitz domains |
| 1.2 | EllipticSystemsAndElasticity §2.3, §3.1 | yes | yes | Bogovskiĭ operator; de Rham in W^(−1,p) |
| 1.3 | PDE §1.2, §1.6 | yes | yes | W^(1,p)_0 as closure; kernel of the trace |
| 2.1 | IncompressibleFluids Conventions, §1.1 | yes | yes | |
| 2.2 | IncompressibleFluids §6.1 | yes | yes | shear Check |
| 2.3 | IncompressibleFluids §6.1, §6.2, §6.5; PDE §1.6, §3.1, §4.2 | yes | yes | Biot–Savart, Yudovich; trace; Weyl/Liouville; weak Dirichlet |
| 2.4 | IncompressibleFluids §1.4, §2.2; EllipticSystemsAndElasticity §3.1, §10.1; PDE §1.2 | yes | yes | −ℙΔ on H²_σ; semigroup generator νΔ; Leray formulation |
| 3.1 | IncompressibleFluids Conventions | yes | yes | |
| 3.2 | IncompressibleFluids §1.1, §6.1; GeometricMeasureTheory §6.2; PDE §1.6 | yes | yes | graph normal, Lipschitz-graph surface measure |
| 4.1 | IncompressibleFluids §6.1, §6.2; RieszPotentialTheory §1.2 | yes | yes | Fourier transform of Riesz kernels, 0 < α < n |
| 5.1, 7.1, 7.2 | IncompressibleFluids Conventions | yes | yes | |
| 6.1 | IncompressibleFluids §6.1 | yes | yes | |

## Adversarial pass

Each row lists the instances tried and the values computed on each side. A ✓ means the stated
value was recomputed and agrees.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: planar rotation | ψ = abs(x)²/2; matrix of ∇u − (∇u)ᵀ | ∇ψ = x, u = Jx = x^⊥, ω = Δψ = 2. (∇u − ∇uᵀ)₁₂ = ∂₂u₁ − ∂₁u₂ = −ω and ωJ has (1,2) entry −ω. ∇^⊥((2π)⁻¹log abs(x)) = x^⊥/(2π abs(x)²) = K₂ | true | none |
| Conventions: steady convention | ψ = −cY − Y²/2 | −J∇ψ = (ψ_Y, −ψ_X) = (−c − Y, 0); −Δψ = 1 | true | none |
| Conventions: gSQG at α = 0 | symbol of K₂ | Ĝ = −1/(4π²abs(ξ)²) for G = (2π)⁻¹log abs(x); ∇^⊥ has symbol 2πiJξ, so K̂₂ = −2πiJξ(2π abs(ξ))⁻², the symbol of the law at α = 0 | true | none |
| Conventions: sign table, Zla25/Zla26 | their ∇^⊥ = (∂₂, −∂₁) = −J∇ | u_Z(θ) = J∇(−Δ)^(−1+α)θ = u_here(−θ) | true | none |
| Conventions: sign table, DEJ24 (3.11) and (A.4) | ω = sin x₂ | (3.11): ∇^⊥ sin x₂ = (−cos x₂, 0). (A.4): ψ = −sin x₂, ∇^⊥ψ = (cos x₂, 0). Here at α = 1/2: −J∇(−Δ)^(−1/2) sin x₂ = (cos x₂, 0) | (3.11) −θ, (A.4) +θ | row added (C01) |
| Conventions: curvature | sphere of radius R; crest of η = −X²/2 | ∇_wN = w/R, trace over d − 1 tangent directions = (d − 1)/R; H = −η″/(1+η′²)^(3/2) = 1 | true | none |
| Conventions: Bernoulli normalisations | laminar flow, speed λ, height h | Q = λ²/2 + gh, Q′ = Q − gh = λ²/2, Q″ = 2Q′ = λ² | true | none |
| Conventions: d = 1 claim | Ω = (a, b), Ω = ℝ, p < ∞ | solenoidal test fields φ′ = 0, so φ = 0; zero extension with derivative 0 is constant, so 0 in Lᵖ, p < ∞ | true for §1.2 and §2.4 | none |
| §1.2 headline, Lean | Ω = ∅; dim E = 0; unit disc, p = 2; slit disc | ∅: both sides 0. dim 0: L²(E; E) = 0. Slit disc: ∫u·∇φ = 2π∫₀¹ρη′ ≠ 0, while every element of the closure gives 0 | holds; Lipschitz hypothesis needed | none |
| §1.2 headline, E′ | `IsLipschitzDomain E′` with E′ arbitrary | the chart is an affine isometry F ≃ ℝ × E′, so a nonempty frontier forces dim E′ = dim E − 1; an empty frontier (Ω = ∅) makes both sides 0 | not vacuous, not false | none |
| §1.2 Check: 1_(r<1/2) x^⊥ | jump at r = 1/2 | abs(x^⊥) = 1/2 at the jump, so the L^∞ distance to continuous fields is at least 1/4; it is ∇^⊥ of the Lipschitz F with F′ = r 1_(r<1/2) | true | none |
| §1.2 Check: flow past a disc | u = ∇(x₁ + x₁/r²) | u_r = (1 − r⁻²)cos θ = 0 at r = 1 | true | none |
| §1.3 Check: no-slip ⇒ no-penetration | χ = 1 near supp φ | ∫u·∇φ = −∫φ div(χu) = −∫φ div u = 0 | true | none |
| §2.1 Check: Galilean, fixed force | v = (t x₂², 0), c = e₂ | ∂_tv′ + (v′·∇)v′ = ((x₂ − t)² − 2t(x₂ − t) + 2t(x₂ − t), 0) = ((x₂ − t)², 0); difference of forces t(t − 2x₂)e₁ has scalar curl −∂₂ = 2t | true | none |
| §2.2 Check: abs(y) | U′ = ±1 | U(−1/2) = U(1/2) = 1/2 | not monotone | none |
| §2.3 circulation, annulus | u = x^⊥/r², radial χ | u·∇^⊥χ = χ′/r; Γ = −2π∫₁²χ′ dr = 2π | true | none |
| §2.3 far-field bound | split at r and R | r‖w‖_∞ + (2πr)⁻¹∫_(B_R(x)) abs(w) + ‖w‖₁/(2πR) | true | none |
| §2.3 slit disc non-uniqueness | Φ with −ΔΦ = 𝓗¹ on [1/4, 3/4] × {0} | ∫_Ω∇^⊥Φ·∇^⊥φ = ∫_(1/4)^(3/4) φ(s, 0) ds = 0 for φ ∈ C_c^∞(Ω); the zero extension of Φ is in W^(1,2)(ℝ²), so ∇^⊥ of it is divergence-free | true | none |
| §2.4 Stokes headline, Lean | Ω = ∅; dim E ≤ 1; sign | ∅: zero spaces, A = 0, `IsStokesPair ∅ 0 0` holds with w = 0. (Au, u) = −q(w, w) ≤ 0. λ(ju, ju) + q(u, u) ≥ min(1, λ)‖u‖²_(W^(1,2)), coercive. `LinearPMap.resolventSet` asks for a bounded two-sided inverse | holds | none |
| §2.4 whole space, Lean | ν = 1; sign | q(u, v) = −(Δu, v) for u ∈ H²_σ, so the pair (u, Δu) matches the generator νΔ = Δ | true | none |
| §2.4 Check: strip eigenfunctions | U = (G/λ)(1 − c), c = cosh(√λ(y − ½))/cosh(√λ/2), p = −Gx | −U″ = Gc; −U″ − G + λU = Gc − G + G − Gc = 0; U(0) = U(1) = 0 | true | none |
| §2.4 Check: ∇^⊥ψ | ψ ∈ C_c^∞ | Δ∇^⊥ψ = ∇^⊥Δψ, which is divergence-free; (Au, u) = ∫∇Δψ·∇ψ = −‖Δψ‖²; ‖∇u‖² = ‖D²ψ‖² = ‖Δψ‖² | true | none |
| §2.4 remark (C02) | bounded F, GS26 p. 4 | W^(1,p), p > d (C¹ with d ≥ 3; Lipschitz with d = 2), so continuous up to the boundary; zero trace, divergence-free, hence in C_(0,σ) | true | locator and argument added |
| §3.1 kinematic, graph | z = (α, η(t, α)) | (0 − v₁, η_t − v₂)·(−η_α, 1) = η_t + v₁η_α − v₂ | true | none |
| §3.2 jump formula | flat sheet, ν = e₂ | [v] = 2e₁, Jν = (−1, 0), [v]·Jν = −2; vorticity of tanh(x₂/δ)e₁ is −δ⁻¹sech²(x₂/δ), of mass −2 | true | none |
| §3.2 Check: gradient condition | v₁ = sign x₂ + x₂ sin(x₂⁻²) | ∂₂v₁ = sin(x₂⁻²) − 2x₂⁻²cos(x₂⁻²); ∫₀¹ t⁻² abs(cos t⁻²) dt = ½∫₁^∞ s^(−1/2) abs(cos s) ds = ∞ | true | none |
| §4.1 gSQG headline, constant | Riesz kernel n = 2, s = 2 − 2α; α = 0, 1/2 | c = Γ(α)/(π4^(1−α)Γ(1−α)); −J∇(c abs(x)^(−2α)) = 2αc x^⊥ abs(x)^(−2−2α); 2αc = 4^αΓ(1+α)/(2πΓ(1−α)); C₀ = 1/(2π); C_(1/2) = 2·(√π/2)/(2π√π) = 1/(2π) | true | none |
| §4.1 gSQG headline, Lean | θ = 0; junk values | both sides 0 for θ = 0. `Real.rpow 0 (negative) = 0` only at y = x and ξ = 0, null sets. Symbol times θ̂ is O(abs(ξ)^(−1+2α)), integrable in ℝ² for α > −1/2; abs(x)^(−1−2α) is integrable at 0 for α < 1/2 | holds | none |
| §4.1 torus mode | θ = e^(ik·x) on (ℝ/2πℤ)² | k = 2πξ; symbol −iJk abs(k)^(−2+2α); k·Jk = 0 | true | none |
| §4.1 half-plane, not vertically invariant | disc of radius 1/2 at (0, h), α = 0 | reflected mass π/4 at distance 2h: speed (π/4)/(2π·2h) = 1/(16h) | depends on h | none |
| §4.1 radial Check | u = a x/r + b x^⊥/r | div u = (ra)′/r = 0 ⇒ ra constant ⇒ a = 0 when bounded at 0 | true | none |
| §4.2 stationary disc patch | circle of radius R | abs(x + hu) = √(R² + h² abs(u)²) = R + O(h²) | true | none |
| §5.1 free-fall frame | B empty | D(v + gte_d)/Dt = −∇P − ge_d + ge_d = −∇P | true | none |
| §5.2 Taylor coefficient | still water; inverted | P = −gx_d: n = e_d gives a = g; n = −e_d gives a = −g; both have −∇P − ge_d = 0 | true | none |
| §5.3 degenerate vs scaled | dist ≤ 1; 1 < dist ≤ D | c·dist ≥ c·dist/max{1, D}; c ≥ c·dist/max{1, D}; with Z empty, `infEDist = ∞`, so min{1, ∞} = 1 | true | none |
| §6.1 Euler from γ | u = (ψ_Y, −ψ_X), Ju = ∇ψ | (u·∇)u = ∇(abs(u)²/2) + ωJu = ∇(abs(u)²/2 + Γ(ψ)), so p = −abs(∇ψ)²/2 − Γ(ψ) + const | true | none |
| §6.1 Couette | (Y, 0) on (−1, 1) | ψ = Y²/2, −Δψ = −1 | true | none |
| §6.4 DdPMW26 normalisation | c = d = 1 | Ψ_S(x₂) = −x₂ − ωx₂²/2; Ψ_S(−1) = 1 − ω/2; m = ω/2 − 1; Q = 1/2 | true | none |
| §7.1 viscosity scaling | Y = y/√ν, Ṽ = V/√ν | VU_y = ṼU_Y; νU_yy = U_YY; V_y = Ṽ_Y | true | none |
| §7.3 Blasius headline | s = x + x₀; f = 0, z, z² | U_x = −U_∞zf″/(2s) = −V_y; UU_x + VU_y = −U_∞²ff″/(2s); νU_yy = U_∞²f‴/s. f = 0: trivial solution. f = z: uniform flow, f‴ + ff″/2 = 0 holds and the predicate holds (no-slip is not part of it). f = z²: residual −U_∞²z²/s ≠ 0 and f‴ + ff″/2 = z² ≠ 0 | iff holds | none |
| §7.3 printed IM26 form | z = y/√s, V = (zf′ − f)/√s | U_x + V_y = zf″/(2s) ≠ 0 | inconsistent, as recorded | none |
| §7.3 Check: rescaling | g(η) = f(√2η)/√2 | g‴ + gg″ = 2f‴ + ff″ = 2(f‴ + ff″/2) | true | none |
| §7.4 Falkner–Skan | general m; β = 0, 1; IM26b's variable | ((m+1)/2)(f‴ + ff″) + m(1 − f′²) = 0 ⇔ f‴ + ff″ + β(1 − f′²) = 0 with β = 2m/(m+1). Without the factor: F‴ + ((m+1)/2)FF″ + m(1 − F′²) = 0, i.e. (2 − β)F‴ + FF″ + β(1 − F′²) = 0. At β = 0: 2F‴ + FF″ = 0 | true | wording of the β = 0 remark |
| Needs graph | §2.1 ↔ §2.2, §3.2; §7.3 ↔ §7.4 | §2.1 needed §2.2 and §3.2, which both need §2.1; §7.3 needed §7.4, which needs §7.3 | cycles | forward entries removed |


Pull request: #6530 (roadmap/fluid-interfaces-and-boundary-layers-dictionary at 47e21b7)
