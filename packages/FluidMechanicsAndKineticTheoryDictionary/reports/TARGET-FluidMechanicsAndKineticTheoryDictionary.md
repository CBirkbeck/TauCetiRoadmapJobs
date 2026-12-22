# TARGET-FluidMechanicsAndKineticTheoryDictionary: triage report

**Verdict: design.** Name `FluidMechanicsAndKineticTheoryDictionary` (the filed name, unused by any
roadmap, pull request or other package), base none, owner none. Thirty-five sections in six layers: the
twenty-nine filed definitions and six notions the filed definitions need that exist nowhere.

## Context of this run

- Board issue #41462. A first run on worker chris-x64 (2026-12-21) parked the job in
  `state:needs-references` for three keys (GuillenSilvestre2025, Arnold1966, OttoSeis2011). The operator
  answered all three (arXiv 2311.09420, Numdam, MiS preprint 6/2011), and intake recorded them in the
  package's `sources.toml` (commit c69e83d76). That run's triage output was never submitted and is not on
  this worker or on any fork branch, so this run triaged from scratch. The three answered entries are kept
  with their `status` and `resolution`; only `locator`, `locator_scheme` and `cited_for` were set.
- The full filed text is `packages/FluidMechanicsAndKineticTheoryDictionary/filed.md` (read whole).
- No `needs-references.toml` is written: every text this triage cites was read from a legal place.

## Consolidation (step 0)

Every open target and design in the brief was compared by object. None plans fluid mechanics or
kinetic theory. The only other dictionary targets are on quantum theory (#41469: polarons), toric and
tropical geometry, Ricci-flat manifolds, representation theory, nonpositive curvature (#41465: its
"exponential mixing" is Khalil's mixing of homogeneous flows, a different object), several complex
variables and the geometric calculus of variations; their full issue texts were read for the overlap
check (kinetic and fluid words appear in none). The open design
SymplecticContactAndFloerTopologyDictionary is unrelated. No merge.

## Ownership search (step 1)

- `roadmaps grep -i` over main and all 437–439 open roadmap pull requests, 47 patterns: axisymmetric,
  swirl, stream function, Stokes stream, point vortex/vortices, vortex filament, vortex ring, Saffman,
  steady Euler, magnetohydrodynamic, MHD, Kelvin–Stuart, cat's eye, locally radial, Rayleigh operator,
  Rayleigh's equation, inviscid damping, passive scalar, mixing of a passive scalar, anomalous
  dissipation, Batchelor, Rayleigh number, Rayleigh–Bénard, Nusselt, Boussinesq, Prandtl number,
  volume-preserving diffeomorphism, Arnold metric, Brenier, Shnirelman, collision kernel, Boltzmann,
  Landau equation, Landau kernel, linearized/linearised Boltzmann, Boltzmann–Langevin, tilted Boltzmann,
  momentum transfer, Grad's cutoff, angular cutoff, non-cutoff, Maxwellian, Reynolds number,
  Euler–Mascheroni, complete elliptic integral, collision increment. Results:
  - no roadmap defines any of the 29 filed notions;
  - QuasilinearHyperbolicSystems (main) §5.3 owns *compressible* ideal MHD `(ρ, v, B, S)`; the
    incompressible system with total pressure is a different system (boundary recorded, a Check links
    the induction laws);
  - IncompressibleFluids (main) names as outside its scope the periodic setting, coupled systems
    (Boussinesq, MHD), stochastic forcing and "the geometric formulation … on the group of
    volume-preserving diffeomorphisms";
  - HardSphereDynamicsAndKineticLimits (main) owns only the hard-sphere quadratic operator (§10.2), mild
    solutions (§10.3) and normalised Maxwellians (§9.1);
  - FluidInterfacesAndBoundaryLayersDictionary (PR #6530) names "inviscid damping near monotone shears"
    only as a downstream consumer of its shear flows;
  - "Boltzmann" hits beyond HardSphereDynamicsAndKineticLimits are Boltzmann distributions and constants
    (statistical roadmaps), "Landau equation" hits are Ginzburg–Landau (TaubesGromov), "momentum
    transfer" hits are RelativisticQuantumFieldTheory, "Reynolds number" hits are bibliography.
- Direct greps of main READMEs (faster) for Boltzmann equation, collision operator, Landau equation,
  linearized Boltzmann, Boltzmann–Langevin, Leray–Hopf, advection–diffusion, periodic Navier–Stokes,
  volume-preserving diffeomorphisms, Arnold metric and torus Sobolev spaces: only the owners above.
  PDE owns `H⁻¹(Ω)` only on bounded open sets; CompressibleEulerEquations §4.1 owns integer-order
  `Hᵏ_Λ` on periodic carriers; no real-order torus Sobolev space exists on main or in the pins
  (Mathlib's `MemSobolev` is Euclidean).
- Board packages: `ls packages` and `board-packages-index.txt` (empty). Packages with related names:
  BoltzmannGradLimitAndLanford (PR #2467, closed 2026-11-20), IncompressibleFlows (PR #237, draft),
  PlanePotentialFlowAndLift (PR #4677, closed unmerged 2026-12-17), CompressibleEulerEquationsPartII
  (shock theory), FluidInterfacesAndBoundaryLayersDictionary (PR #6530). None owns a filed notion.
- `gh search issues` on the board repository for "collision increment" and "Reynolds number": only this
  issue, so the three "planned" units the filed text cites (IncompressibleFluids' Reynolds unit after
  §4.3, HardSphereDynamicsAndKineticLimits' collision-increment unit after §10.2 and widening after §9.1)
  are planned nowhere. They become §1.7, §6.3 and §6.1 (decision 1 of target.md).

## Why design, not part-ii

The target continues no single roadmap in one direction: it widens IncompressibleFluids (periodic,
coupled, geometric settings that roadmap excludes), FluidInterfacesAndBoundaryLayersDictionary (stability
of its shears) and HardSphereDynamicsAndKineticLimits (general kernels, linearization, fluctuations,
Landau) at once, and it is a dictionary of definitions, not a continuation of any one theory. A Part II of
any of the three would take only a fraction of it and leave the rest unowned.

## Suppliers checked

- Section ids read at main (content checkout f1709ac6; the overlap and resolve tools report main
  7fc7a63 and 86d7429, later commits that changed none of the cited sections) and at PR #6530's head
  892af34 (`roadmaps show`). `roadmaps overlaps` for HardSphereDynamicsAndKineticLimits, IncompressibleFluids
  and FluidInterfacesAndBoundaryLayersDictionary: no open pull request drops or renumbers a cited id
  (#5447 changes IncompressibleFluids for a pin bump only).
- The merge order (`merge-order/ORDER.txt`) lists FluidInterfacesAndBoundaryLayersDictionary (line 518),
  HardSphereDynamicsAndKineticLimits (483), CompressibleEulerEquations (482) and StochasticCalculus (246);
  IncompressibleFlows and PlanePotentialFlowAndLift are not in it, so neither is a supplier (as in the
  FluidInterfacesAndBoundaryLayersDictionary triage). Their roles are taken by
  FluidInterfacesAndBoundaryLayersDictionary §1.2, §2.1, §2.3 (its §1.2 already has the flow past a disc
  and the uniform flow on the disc as Checks), IncompressibleFluids §4.1, §6.1, §6.2 and the new §3.1–§3.3.
- HilbertTransformAndLittlewoodPaleyTheory §3.1 was read: dyadic rectangle projections on ℝᵈ, not ball
  projections on a torus; not a supplier.
- Cited Lean names checked by grep at the pins (all found): Mathlib `LinearIsometryEquiv`,
  `Orientation.rotation`, `Orientation.rightAngleRotation`, `curveIntegral`, `MeasureTheory.VectorMeasure`,
  `Real.eulerMascheroniConstant`, `UnitAddTorus.mFourierCoeff`, `AddCircle.fourierCoeff`,
  `MeasureTheory.Measure.toSphere`, `IsPicardLindelof`, `IsZLattice`; Tau Ceti
  `Orientation.biotSavartKernel`, `Orientation.scalarVorticity`, `TauCeti.IsSolenoidalOn`,
  `TauCeti.IsEulerHsSolution`, `TauCeti.timeDependentFlowOf`, `TauCeti.Diff`, `TauCeti.riemannianVolume`,
  `TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc`.

## What the filed text gets wrong or leaves open (all in target.md, Generality decisions)

1. Three cited units do not exist (above).
2. Two cited suppliers are not suppliers (PR #4677 closed; PR #237 not in the merge order).
3. Steady Euler flows must be posed on periodic slabs too, since the filed Kelvin–Stuart Check calls the
   cat's eyes steady Euler flows on `(ℝ/2πℤ) × ℝ`; the stream-function equivalence holds only where the
   boundary components carry every cycle (the closed form `Δψ dψ` must be exact).
4. "Locally radial" follows EFRS25 p. 4 (radial solutions with disjoint supports), not the filed
   arbitrary connected open sets, on which a cut-off rotational field is not divergence-free.
5. Exponential mixing must allow s′ = 0: CR26's Theorem 1.2 has L² data (CR26 line 31–37), and universal
   mixing with s′ = 0 is impossible (unitarity; CR26 lines 46–53), now a Check.
6. Layer 5 (kinetic) Checks: the collision invariants v_i, |v|² are not W^{2,∞} test functions; the
   integrability condition for Maxwellians needs a hypothesis near r = 0; "the converse fails" needs an
   existence theorem and is dropped; the hard-sphere σ-kernel constant is `|v − v_*| sin(θ/2)^(3−d)/2^(d−1)`
   in HardSphereDynamicsAndKineticLimits' normalisation (computed from the Jacobian
   `dσ = 2^(d−1) cos^(d−2)α dω` of ω ↦ σ on the hemisphere).
7. The non-cutoff integrability Λ and ISV26's momentum-transfer condition (1.2) differ near θ = π; they
   agree for kernels supported in θ ≤ π/2, with `2 ≤ sin²θ/sin²(θ/2) ≤ 4` there.
8. Dimensions widened where free: Rayleigh–Bénard in d ≥ 2 (Otto–Seis), Landau kernel and Batchelor law
   in every d, collision kernels in d ≥ 2.

Every filed Check was recomputed by hand. Notable verifications: `Δ log(cosh y + ε cos x) = (1 − ε²)/(cosh y
+ ε cos x)²`; the point-vortex Hamiltonian equations reproduce `ż_j = (i/2π)ΣΓ_l/conj(z_j − z_l)`; the
filed kernel F equals `(2/k − k)K(k) − (2/k)E(k)` with `k = 2/√(4 + s)` and `F(s) ~ (π/2)s^(−3/2)`; the planar
MHD bracket form; the Rayleigh linearisation and `‖Δ_k⁻¹‖ ≤ k⁻²`; the averaged first-order term
`−sin²(θ/2)(v − v_*)` behind the K_φ bound; `b = Σ_j ∂_j a_ij = −(d − 1)α(|z|)z`; the Otto–Seis rescaling
with Ra = H³ and the factor H⁻¹ in the Nusselt number; the `sin(log(1 + t))` average.

## Sources

Fetched through the sources service into one scratch manifest each, then merged (16 entries, all
`certified`; the merge kept every recorded field and hash, checked by comparing the fetched and merged
`sha256`/`fetched_from`/`fetched_at` lines). New keys: GS24, CCSV26, HHM25, EHSX26, LLZ26, EFRS25, MZ24,
CR26, JS24, CM25, ISV26, BGSS23 (all arXiv, open-repository) and Villani25 (arXiv 2501.00925v5, Villani's
own lecture notes, for the weak non-cutoff formulation that ISV26 does not state). LLZ26, CM25 and
Villani25 are image-only PDFs read by OCR. Published DOIs are the filed ones; arXiv numbering was not
compared with published numbering (each `version_note` says so). JS24 was chosen for anomalous
dissipation (its Theorem 1.1 is on 𝕋², its Theorem 1.5 on 𝕋³, exactly the filed cases); the census
paper is not named in the filed text.

Witnesses (`<source id> line N` of the worker's extractions):

| Statement | Witness |
| --- | --- |
| Vortex filament (1.3) | GS24 lines 37–45 |
| Kelvin–Saffman (1.5), constant C | GS24 lines 88–93 |
| Circulation Reynolds number | GS24 line 104 |
| Stokes stream function, (2.2)–(2.7) | GS24 lines 361–407 |
| Planar axisymmetric ansatz (1.4), (1.7) | CCSV26 lines 89–121 |
| Four-vortex system (1.2) | HHM25 lines 112–117 |
| Steady Euler stream-function form (1.3)–(1.4) | EHSX26 lines 45–88 |
| Locally radial (definition in prose) | EFRS25 lines 138–154 |
| Rayleigh operator; rates (1.4)–(1.6) | MZ24 lines 16–25, 84, 284 |
| Kelvin–Stuart (1.3)–(1.6); MHD (1.8)–(1.9) | LLZ26 lines 102–132, 194–212 |
| Mixing Theorem 1.2, Corollaries 1.3–1.4 | CR26 lines 31–37, 66–71, 97–102 |
| (ADV-DIFF), (E), (AD), Remark 1.2, Theorem 1.5 | JS24 lines 50–102, 245–258 |
| Boussinesq at infinite Prandtl, (7), H = Ra^(1/3) | OttoSeis2011 lines 39–56, 117–140 |
| (1)–(6), Definition 1.1, Corollary 1.3 | CM25 lines 34–76 |
| Arnold's inner product (66)–(67) | Arnold1966 lines 639–656 |
| Collision operator, kernels, (1.2) | ISV26 lines 35–68 |
| (1.2.2)–(1.2.3), (1.3.4)–(1.3.7), (1.4.6) | BGSS23 lines 292–312, 409–440, 588–603 |
| Definition 6.1.1 with (6.1.2)–(6.1.4) | BGSS23 lines 3451–3507 |
| Landau operator (1.1)–(1.2), Theorem 1.2 | GuillenSilvestre2025 lines 17–33, 69–75 |
| Momentum-transfer cross-section (4.12); hard spheres | Villani25 lines 1020–1034 |
| Weak form and averaging (5.9)–(5.13) | Villani25 lines 1238–1265 |
| Weak solutions, Landau weak form (23.5) | Villani25 lines 3715–3732 |

## Checks run on the deliverables

- `lanes.target.triage_problems(target.md)`: none; `parse_triage`: verdict design, name as filed, base
  and owner empty.
- `gates.manifest_text_problems(sources.toml)`: none.
- `board.file_problems` on target.md and sources.toml with the three deliverable paths allowed: none.
- `roadmaps resolve packages/FluidMechanicsAndKineticTheoryDictionary/target.md`: no Lean name found
  nowhere; one lead, a source key followed by "§1.2" read as a roadmap name, reworded.
- Table rows checked for stray pipes (an `|z|` in the Sources table was rewritten).

## Notes for the design job

- Start from target.md's Generality decisions 1–17 and the per-section Checks; every Check there was
  verified by hand, and "(filed, corrected)" marks the repairs.
- FluidInterfacesAndBoundaryLayersDictionary is still a pull request; recheck its section ids before
  writing *Needs* lines.
- If IncompressibleFlows (#237) enters the merge order, §3.2–§3.3 should cite it and shrink.
- The suggested-Lean guidance at the end of Layer 6 lists what is expressible at the pins now.
