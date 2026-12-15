# PKG-FluidInterfacesAndBoundaryLayersDictionary

This packages the accepted design. The review was REV-DESIGN-FluidInterfacesAndBoundaryLayersDictionary~2:
accepted, 0 findings, 0 blocking, with notes C01, C02, N01, N02, N03 and one question.

Files written under `packages/FluidInterfacesAndBoundaryLayersDictionary/`:

- `README.md`;
- `Suggested.lean`;
- `metadata.toml` (`topic = "math.AP"`, the topic of IncompressibleFluids and PDE on main);
- `additions.json` (`{"additions": []}`: the plan has `gaps: []`);
- `sources.toml` (one entry changed: DEJ24).

`design/plan.json` is unchanged.

The README keeps the design's text and order: Summary, Conventions, Layers 1–7 with 23 units,
Downstream consumers, Scope and ownership, Exact supplier contracts and References. All 23
targets keep their ids (1.1–1.3, 2.1–2.4, 3.1–3.2, 4.1–4.2, 5.1–5.3, 6.1–6.5, 7.1–7.4). Every
worked example and every Check of the design is kept. The one exception is the design's §2.4
Check "On Ω = ℝ^d, A is the generator of … Stokes semigroup": it is now the theorem bullet
`isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` of §2.4, with its route written out.
One Check is new (§2.4, the sign of the Stokes operator).

## Headline theorems

I fixed the list before writing the Lean file. The design's Summary had four statements. Three of
them are kept as headlines. The fourth, the free-surface normalisations, is replaced by the §1.2
identification of L^p_σ on Lipschitz domains. That identification is a theorem about this
roadmap's definitions and is statable at the pins. The normalisations are computations about
particular solutions and remain Checks.

| # | README | statement | Lean name | status |
|---|---|---|---|---|
| 1 | §1.2 | Ω bounded, connected, Lipschitz, 1 < p < ∞: closure of solenoidal test fields in Lᵖ(Ω) = no-penetration subspace | `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | stated |
| 2 | §2.4 | every open Ω: the operator with graph `IsStokesPair Ω` on L²_σ(Ω) exists, is self-adjoint, ⟪Au, u⟫ ≤ 0, every t > 0 in the resolvent set | `exists_isSelfAdjoint_stokesOperator` | stated (over ℝ) |
| 2′ | §2.4 | Ω = ℝ^d, u, f ∈ L²_σ: Stokes pair ⇔ graph of the generator of Tau Ceti's Stokes semigroup at ν = 1 | `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | stated |
| 2″ | §2.4 | the same operator over ℂ | — | not statable |
| 3 | §4.1 | 0 < α < 1/2, real Schwartz θ on an oriented Euclidean plane: kernel law with C_α = Fourier law | `inner_gsqgKernelVelocity_eq_fourierInv` | stated |
| 4 | §7.3 | U_∞, ν > 0, f ∈ C³(ℝ): the similarity field is divergence-free; it is a stationary Prandtl solution with constant pressure ⇔ f‴ + ff″/2 = 0 on (0, ∞); it vanishes on the wall ⇔ f(0) = f′(0) = 0 | `blasiusProfile_spec` | stated |
| — | §5.2, §5.1, §6.2 | design Summary 4: still water a = g, upside-down a = −g, resting ball P = σ(d − 1)/R, laminar flow Q = c²/2 + gh | — | Checks, not a headline |

Why 2″ is not statable: Tau Ceti's solenoidal test fields (`TestFunction.solenoidalSubmodule`),
`TauCeti.solenoidalLp` and `TauCeti.SolenoidalW1p` are real-linear only. The pins have no
complexification of them, and over ℂ the closed form `ContinuousLinearMap.closedFormOperator`
would need complex Hilbert spaces built from these. The README defines the complex operator as
the complexification of the real one. The docstring of `Suggested.lean` names this statement as
not statable and says what it lacks.

`Suggested.lean` declares 14 names: 5 theorems, each `sorry`, and 9 definitions with real bodies.

- Layer 1: `solenoidalClosure` (an `abbrev`).
- Layer 2: `stokesFormSpace`, `dirichletForm`, `IsStokesPair`.
- Layer 4: `gsqgConstant`, `gsqgKernelVelocity`.
- Layer 7: `IsStationaryPrandtlSolution`, `blasiusVariable`, `blasiusProfile`.

Layers 3, 5 and 6 have no headline. The module docstring says so and lists the Checks that carry
their normalisations.

## Review notes applied

### REV-DESIGN~2/C01 (small correction) — applied

DEJ24's Appendix A corrects Theorems 1.1 and 2.5. Theorem A.1 (p. 37) is a counterexample to
both, and Theorem A.3 (p. 38) is the corrected statement, which assumes the transported vorticity
stays L²-close to a profile f(x₂) with |f′| ≥ C* (DEJ24 lines 1359–1440 of the extraction).

- §1.1 now cites "the setting of Theorem 1.1 … cited for the setting only, since the source's
  Appendix A corrects that theorem, as §2.2 records".
- §2.2 has the full sentence: DEJ24 is cited for the setting only; Theorem 2.10 rests on
  Theorem 2.5; Appendix A gives the counterexample Theorem A.1, p. 37, and the replacement
  Theorem A.3, p. 38, with its extra hypothesis; that theorem is the one a consumer states.
- The DEJ24 entry of `sources.toml` gains the locator "Appendix A, Theorem A.1 (p. 37) and
  Theorem A.3 (p. 38)", a `cited_for` item, and a `version_note` sentence on the correction.

### REV-DESIGN~2/C02 (small correction) — applied

The last API bullet of §2.4 now reads: "If moreover X ⊆ L²_σ(Ω), which holds for every X of the
list except L^∞_σ(Ω) on some non-Lipschitz Ω, and (λ − A)⁻¹ maps X into X, then …". It names the
slit disc of §1.2 as the case where L^∞_σ(Ω) ⊄ L²_σ(Ω).

### REV-DESIGN~2/N01 (format note) — applied

§3.1 now asks for the kinematic condition "at every regular point α", replacing "at almost every
α, that is at regular points".

### REV-DESIGN~2/N02 (format note) — applied

In the §2.2 API bullet, "profiles U and U′ … U + U′" is now "profiles U and W … U + W".

### REV-DESIGN~2/N03 (format note) — applied

§3.2 now names PDE §1.6, the surface measure of a Lipschitz graph over an open set, in three
places: the *Needs:* line, the route of the jump formula and the Dependencies. GeometricMeasureTheory
§6.2 stays for the graph normal. The PDE entry of Exact supplier contracts gains "the surface
measure of a Lipschitz graph over an open set for §3.2". I checked on main that PDE §1.6 states
the graph surface measure over an arbitrary open U.

### Question (DEJ24 Theorem 2.10) — answered by the text

The proof of Theorem 2.10 uses Theorem 2.5 (DEJ24 line 578), and the appendix does not list it
among the unaltered results. The README cites Theorems 1.1 and 2.10 for the setting only, as
recorded under C01.

## Corrections made at the package stage

1. **Summary.** Rewritten to the required shape. It says what the roadmap builds and gives the
   four headlines with their hypotheses. It names IncompressibleFluids, PDE,
   EllipticSystemsAndElasticity and RieszPotentialTheory as neighbours. Its layer guide says
   "below". It contains no Lean identifiers and no locators.
2. **Conventions, space.** ℝ^d is any d-dimensional real inner product space with Lebesgue
   measure. This matches the Lean statements, which are over such an `E`, and every statement is
   invariant under linear isometries. The Conventions now note that §1.2 and §2.4 hold for every
   d ≥ 1, trivially for d = 1, where the solenoidal test fields vanish (see the adversarial pass).
   The Hilbert–Schmidt inner product is named as A : B, and the Fourier transform as `𝓕`/`𝓕⁻`
   with its 2π convention.
3. **§1.2.** Defines `solenoidalClosure ν p Ω`, so that the same space serves both as L^p_σ(Ω),
   with ν = Lebesgue measure on Ω, and as its extension by zero, with ν = Lebesgue measure on
   ℝ^d; §2.4 needs the second form. The identification on Lipschitz domains is now marked as the
   Headline.
4. **§2.4, the space V(Ω).** V(Ω) is realised inside the whole-space H¹_σ(ℝ^d) (Tau Ceti
   `TauCeti.SolenoidalW1p` at p = 2) as the closure of the extended solenoidal test fields of Ω.
   The README notes two facts. Extension by zero preserves the W^(1,2) norm of a test field.
   Tau Ceti's norm measures gradients in operator norm, which is equivalent to the
   Hilbert–Schmidt norm and so gives the same closure. L²_σ(Ω) is read in L²(ℝ^d) through
   `solenoidalClosure volume 2 Ω`.
5. **§2.4, the operator.** `IsStokesPair Ω u f` is the condition "u = jw for some w ∈ V(Ω) with
   ∫ ∇w : ∇v = −(f, jv) for every v ∈ V(Ω)". The design's sentence "Au = f exactly when u ∈ V(Ω)
   and …" identified V(Ω) with its image. The new form keeps the embedding j explicit, which is
   what Tau Ceti's `closedFormOperator` represents.
6. **§2.4, the scalar field.** The headline is stated over ℝ. Over ℂ, the README defines the
   complex operator as the complexification of the real one. The design let 𝕜 ∈ {ℝ, ℂ} enter the
   definition itself.
7. **§2.4, whole-space Check promoted.** The design's whole-space Check is now a theorem bullet.
   Its route is the density of solenoidal test fields in H¹_σ(ℝ^d), then testing Δu = f against
   the Leray decomposition.
8. **§7.1.** The design's "Solutions are classical, C¹ in t and x and C² in y; the regularity
   class is a parameter" left the class open. For the stationary system with m = 1 it is now
   definite: `IsStationaryPrandtlSolution ν dpE D w` requires D open, w = (U, V) C¹ on D, ∂_y²U
   existing and continuous on D, and both equations at every point. The partial derivatives are
   derivatives of the restrictions to lines. Other classes remain parameters of the consumers.
9. **§7.3, the class of f.** The design had f ∈ C³([0, ∞)) with the ODE on [0, ∞). The package
   has f ∈ C³(ℝ) with the ODE on (0, ∞) and only the values on [0, ∞) entering the profile.
   Reason: the profile lives on y > 0, so the ODE is tested on z ∈ (0, ∞). f(0) and f′(0) are
   values of a C³ function on ℝ, and every C³ function on [0, ∞) extends to one on ℝ. The
   `blasiusProfile` of any function is defined, and the Blasius profile is the case of a Blasius
   function.
10. **Timeless text.** Downstream consumers no longer says "No roadmap consumes these definitions
    yet". Scope and ownership no longer calls PlanePotentialFlowAndLift "a planned roadmap".
11. **Exact supplier contracts.** These now list every library name the README and the Lean file
    use.
    - Mathlib: `MeasureTheory.volume`, `TestFunction.monoCLM`, `Submodule.topologicalClosure`,
      `Bornology.IsBounded`, `IsConnected`, `LinearPMap.adjoint`, `IsSelfAdjoint`,
      `LinearPMap.graph`, `FourierTransform.fourier`, `FourierTransformInv.fourierInv`, `deriv`,
      `iteratedDeriv`, `ContDiff`, `ContDiffOn`, `Real.sqrt`.
    - Tau Ceti: `TestFunction.ambientToLp`, `TauCeti.SolenoidalW1p.IsTestField`,
      `TauCeti.SolenoidalW1p.toLpL`, `TauCeti.SolenoidalW1p.toLpL_injective`,
      `TauCeti.SolenoidalW1p.weakFDerivL`, `ContinuousLinearMap.hilbertSchmidtInner`.
12. **Code spans.** In the Conventions, the formula `𝓕 f (ξ) = …` is now plain text, and
    `o.rightAngleRotation` is written `Orientation.rightAngleRotation`. Every code span is now an
    identifier or an identifier applied to variables.

## What the README could not support

- **The complex Stokes operator** (2″ above). The README defines it as the complexification;
  Lean states only the real operator.
- **§1.2, density of the solenoidal test fields in the divergence-free part of W^(1,p)_0(Ω)^d.**
  This is an API bullet, not a headline. Tau Ceti's `TauCeti.W1p0` is scalar-valued and the pins
  have no vector-valued W^(1,p)_0(Ω), so the README keeps it in words. It is the route of
  headline 1, through EllipticSystemsAndElasticity §2.3.
- **§2.4, the resolvent formula and the bound ‖(λ − A)⁻¹‖ ≤ 1/λ.** These remain API bullets. They
  follow from the graph description and the form, and the Lean headline states only membership
  in the resolvent set.
- **§4.1, the other laws.** The L¹ ∩ L^∞ kernel law, the half-plane law and the torus law are
  definitions of the README and are not headlines. The torus law is through
  `UnitAddTorus.mFourierCoeff`, and the half-plane law is through odd reflection.
- **Layers 3, 5 and 6.** No headline: vortex sheets, the water-wave equations, the Taylor
  coefficient and steady waves are definitions tested by Checks.

No statement needed a supplier addition (`additions.json` is empty), and no notion was moved down
from a later roadmap.

## Duplication sweep

I searched the pinned Mathlib and Tau Ceti trees, and with `roadmaps grep` main and the heads of
the open roadmap pull requests (index of 2026-12-15).

- **Mathlib and Tau Ceti.** There is no Prandtl system, Blasius or Falkner–Skan profile, vortex
  sheet, water wave, Taylor coefficient, Rayleigh–Taylor condition, SQG or gSQG law, patch,
  no-slip condition, or Stokes operator on a domain. Tau Ceti has the whole-space Stokes operator
  and semigroup (`TauCeti.stokesSemigroup`, used here, not redefined), the whole-space solenoidal
  spaces (used) and the operator of a closed form (used).
- **Roadmaps.**
  - "Blasius" appears only in #4677 PlanePotentialFlowAndLift, as the Blasius force theorem for
    complex potentials. That is a different object, and Scope and ownership records the
    boundary.
  - "No-penetration" and "impermeability" also appear only in #4677, pointwise for complex
    potentials.
  - "Stokes operator" appears in four places:
    - #237, a roadmap on the never-cite list, on the torus only;
    - #3397 PlanarDeformingSwimmers, in passing;
    - GeneralEllipticBoundaryProblems and IncompressibleFluids, both on main, which name the
      operator on domains as outside their scope.
  - "Solitary wave" appears in the NLS roadmaps, a different object.
  - Nothing matched Falkner, Rayleigh–Taylor, gSQG, periodic channel, Bernoulli condition or
    kinematic condition.

Removals: none. The scratch overlap report (main ad325d5, 313 open pull requests) lists no open
pull request changing this roadmap, no cited id dropped by an open pull request, and no cited id
defined only in an open revision.

## Ownership against open pull requests

- **Suppliers.** The suppliers are IncompressibleFluids, PDE, EllipticSystemsAndElasticity,
  GeometricMeasureTheory and RieszPotentialTheory. All are on main, and the depcheck places them
  all before this roadmap. Two open pull requests touch suppliers, and I compared the cited
  sections:
  - #6212 changes GeometricMeasureTheory, but its §6.2 is identical to main's (23 lines,
    compared).
  - #5417 (core-roadmap metadata) leaves IncompressibleFluids, EllipticSystemsAndElasticity and
    GeometricMeasureTheory unchanged. In PDE it changes one *Needs:* line in Layer 9, not the
    cited §1.2, §1.6 and §4.2. It does not touch RieszPotentialTheory.

  No open pull request changes a cited supplier section.
- **The Stokes operator on a domain.** It is owned here at the level of definitions:
  - IncompressibleFluids and GeneralEllipticBoundaryProblems exclude it;
  - EllipticSystemsAndElasticity Layer 10 is stationary;
  - PDE is scalar;
  - the only other roadmap with a Stokes operator (#237) is on the never-cite list and is on the
    torus.
- **PlanePotentialFlowAndLift (#4677)** is open, not in `ORDER.txt`, and not a supplier. Scope
  and ownership names it as a boundary for complex potentials and the flow past a cylinder; the
  depcheck accepts the mention.

## Adversarial pass

One row per declaration of `Suggested.lean`, with the instances tried and the values computed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `solenoidalClosure` | Ω = ∅; d = 1; p = ∞; ν = volume vs `volume.restrict Ω` | ∅: no test fields, closure {0}; d = 1: a divergence-free test field is a constant with compact support, so 0; p = ∞: closure in sup norm is C_(0,σ)(Ω) | as documented in the docstring | `abbrev` (the `CompleteSpace` instance of `topologicalClosure` is found only reducibly) |
| `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | slit disc (not Lipschitz); p = ∞; d = 1 interval; connectedness dropped | slit disc, u = ∇^⊥η(\|x\|), φ = ρ(\|x\|)θ: ∫ u·∇φ = 2π∫₀¹ ρη′ dr ≠ 0 while every solenoidal test field gives 0; p = ∞ on the unit disc: u = 1_(\|x\|<1/2) x^⊥ ∈ L^∞_σ has a jump of 1/2, distance ≥ 1/4 from continuous fields, so ∉ C_(0,σ); interval (a, b): ∫ u φ′ = 0 for all φ ∈ C_c^∞(ℝ) makes the zero extension constant, hence 0 = left side | Lipschitz and p ≠ ∞ needed; holds for d = 1; connectedness is not needed mathematically (bounded Lipschitz domains have finitely many components at positive distance, and both sides split), kept to match EllipticSystemsAndElasticity §2.3 | headline bullet; both counterexamples are Checks of §1.2 |
| `stokesFormSpace` | Ω = ∅; Ω = ⊤; norm of `SolenoidalW1p` | ∅: closure of the span of ∅ = {0}; ⊤: all of `SolenoidalW1p` by `dense_setOf_exists_mem_solenoidalSubmodule`; operator norm ≤ HS norm ≤ √d · operator norm on gradients | equivalent norm, same closure | README sentence on the norm |
| `dirichletForm` | u = v; ψ = e^(−\|x\|²/2), u = ∇^⊥ψ in the plane | q(u, u) = ∫ ‖∇u‖²_HS ≥ 0; ‖∇u‖² = ‖Δψ‖² = π∫₀^∞ (t − 2)² e^(−t) dt = π(2 − 4 + 4) = 2π | symmetric, nonnegative | none |
| `IsStokesPair` | Ω = ∅; f a gradient; sign | ∅: only (0, 0); (0, ∇g) is a Stokes pair for every gradient ∇g ∈ L², since ⟨∇g, jv⟩ = 0 for solenoidal v; on ℝ^d, (u, Δu) is a pair and (u, −Δu) is not unless u = 0 | not a graph on all of L², so both theorems quantify over L²_σ | none (theorems already restrict u, f) |
| `exists_isSelfAdjoint_stokesOperator` | Ω = ∅; d = 1; t = 0 on ℝ^d; sign | ∅ and d = 1: zero operator on the zero space, all conjuncts hold; 0 is in the spectrum of Δ on L²_σ(ℝ^d), so `0 < t` is needed; ψ above: ⟪Au, u⟫ = −2π < 0 | holds; `0 < t` needed; sign of the Laplacian | sign Check added to §2.4 |
| `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | ν; f not solenoidal | `stokesSemigroup E hp ν` has generator νΔ on H²_σ, so ν = 1; (0, ∇g) above is a pair, not in the generator's graph on L²_σ unless ∇g = 0, hence u, f ∈ L²_σ | holds as stated | promoted from the design's Check |
| `gsqgConstant` | α = 0, 1/2, 1/4, 1 | C₀ = 1/(2π) and C_(1/2) = 1/(2π), both proved in Lean (scratch `example`s); C_(1/4) = √2 Γ(5/4)/(2πΓ(3/4)) ≈ 0.166484 (vs 1/(2π) ≈ 0.159155); α = 1: Γ(0) = 0 in Mathlib, constant 0, outside 0 ≤ α < 1/2 | matches Biot–Savart K(x) = x^⊥/(2π\|x\|²) at α = 0 and the SQG kernel (1/2π) x^⊥/\|x\|³ at α = 1/2 | none |
| `gsqgKernelVelocity` | y = x; orientation −o; θ not integrable | integrand 0 at y = x (rotation of 0); −o gives −J, velocity negated, which is Zla25's convention row in the Conventions; non-integrable θ: Bochner integral 0, a junk value outside L¹ ∩ L^∞ | as defined | none |
| `inner_gsqgKernelVelocity_eq_fourierInv` | α = 0; α = 1/2; integrability; sign at α = 0 | Riesz route needs 0 < s = 2 − 2α < 2, so α > 0 (at α = 0 the identity is IncompressibleFluids §6.2's Biot–Savart law); kernel \|x\|^(−1−2α) locally integrable iff α < 1/2; symbol times θ̂ ~ \|ξ\|^(−1+2α) near 0, integrable in ℝ²; J∇Δ⁻¹ has symbol J(2πiξ)/(−4π²\|ξ\|²) = −iJξ/(2π\|ξ\|²) = −2πiJξ(2π\|ξ\|)^(−2) | holds on 0 < α < 1/2; the inverse transform is of an integrable function | none |
| `IsStationaryPrandtlSolution` | w = 0; uniform flow (U_∞, 0); D not open | both solve with dpE = 0 on every open D; at a boundary point of a non-open D, `deriv` sees values of w outside D | `IsOpen D` needed for the definition to depend only on w on D | `IsOpen D` conjunct added |
| `blasiusVariable` | x + x₀ ≤ 0 | `Real.sqrt` of a nonpositive number is 0, z = 0: junk outside x > −x₀ | the theorems use only x > −x₀ | none |
| `blasiusProfile` | y = 0; f(z) = z | (U_∞ f′(0), −½√(νU_∞/(x + x₀)) f(0)), proved by `simp` in Lean (scratch `example`); f(z) = z gives the uniform flow (U_∞, 0) | as defined | none |
| `blasiusProfile_spec` | f = z; f = z²; f = 0; U_∞ < 0; IM26's printed forms | s = x + x₀: U_x = −U_∞zf″/(2s) = −V_y, UU_x + VU_y = −U_∞²ff″/(2s), νU_yy = U_∞²f‴/s; f = z: ODE holds, uniform flow solves, no-slip fails (f′(0) = 1); f = z²: residual −(U_∞²/s)(f‴ + ff″/2) = −U_∞²z²/s, direct computation −2U_∞²z²/s + U_∞²z²/s agrees; f = 0: zero field, all three hold; U_∞ = −1: z ≡ 0, the field (−f′(0), 0) is constant and solves for every f, while f = z² violates the ODE, so `0 < Uinf` is needed; IM26 (1.21)–(1.23) as printed: U_x + V_y = zf″/(2s) ≠ 0 | holds; both positivity hypotheses needed | headline bullet; IM26 remark kept |

## Elaboration

I ran `lake env lean` on `packages/FluidInterfacesAndBoundaryLayersDictionary/Suggested.lean` from
the content checkout, after the last edit. Output: exactly **5** warnings
`declaration uses 'sorry'`, at lines 87, 136, 149, 181 and 229, one per theorem. There was no other
message and no error; the exit status was 0.

The header:

- first line `module`;
- 8 Mathlib modules: `Analysis.Calculus.IteratedDeriv.Defs`,
  `Analysis.Distribution.SchwartzSpace.Basic`, `Analysis.Fourier.FourierTransform`,
  `Analysis.InnerProductSpace.LinearPMap`, `Analysis.InnerProductSpace.TwoDim`,
  `Analysis.SpecialFunctions.Gamma.Basic`, `Analysis.SpecialFunctions.Pow.Real`,
  `Analysis.SpecialFunctions.Sqrt`;
- 9 Tau Ceti modules: `Analysis.Distribution.TestFunction.Divergence`,
  `Analysis.Distribution.TestFunction.Lp`, `Analysis.InnerProductSpace.HilbertSchmidt.Inner`,
  `Analysis.PDE.Incompressible.Density`, `Analysis.PDE.Incompressible.Sobolev`,
  `Analysis.PDE.Incompressible.Solenoidal`, `Analysis.PDE.Incompressible.StokesSemigroup`,
  `Analysis.Sobolev.LipschitzDomain.Basic`,
  `Topology.Algebra.Module.LinearPMap.Resolvent.Basic`.

No module of another roadmap or package is imported. `import Mathlib` is not used, because it
clashes with the transitive imports of `TauCeti.Analysis.PDE.Incompressible.Density` (a duplicate
declaration `IsNonarchimedean.apply_le_one_of_isIntegral`).

The `.olean` files of `TauCeti.Analysis.PDE.Incompressible.{Density,Sobolev,StokesSemigroup}` were
missing at first. I built them with a targeted
`lake build TauCeti.Analysis.PDE.Incompressible.StokesSemigroup TauCeti.Analysis.PDE.Incompressible.Density`,
which ended "Build completed successfully (11078 jobs)". There was no bare `lake build`, no
`lake update` and no cache fetch.

Rules checked by hand and by the gate:

- no `set_option`, no `lemma`, no `#eval`, `#print` or `#synth`, no `True` placeholder;
- no `.choose`, no `letI` in signatures, no sorry'd data;
- every declaration has a docstring;
- section comments `/-! ## Layer k: … -/` for Layers 1, 2, 4 and 7.

## `#check @name` binder check

Done. A scratch copy of `Suggested.lean` with `#check @name` for all 14 declarations, plus three
`example`s (C₀ = 1/(2π), C_(1/2) = 1/(2π), the Blasius profile at y = 0, all proved), elaborated
with no error.

- Every theorem carries exactly the hypotheses of its README bullet:
  - headline 1: `1 < p`, `p ≠ ∞`, `Bornology.IsBounded`, `IsConnected` and
    `IsLipschitzDomain E'`;
  - headline 3: `0 < α`, `α < 1 / 2` and Schwartz θ;
  - headline 4: `0 < Uinf`, `0 < ν` and `ContDiff ℝ 3 f`.
- Instance binders are the section variables (inner product space, finite dimension,
  measurable/Borel; `Fact (finrank = 2)` for the gSQG section). No hypothesis was lost to an unused
  variable.
- Changed after the check: `IsStationaryPrandtlSolution` gained `IsOpen D` (adversarial row
  above). The check was rerun on the final file.

## Checks run

- **Dependency check.** I ran:

  ```
  tauceti-roadmap … gate --depcheck packages/FluidInterfacesAndBoundaryLayersDictionary/README.md --name FluidInterfacesAndBoundaryLayersDictionary --order merge-order/ORDER.txt --movable --content <content>
  ```

  Output: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`. There is no UPWARD and no CYCLE line.
  The roadmap is in `ORDER.txt` after EmbeddedContactHomologyDictionary.
- **Full gate on a scratch copy.** I ran the gate on `<scratch>/gatewt/TauCetiRoadmap/<Name>/`,
  holding `README.md`, `Suggested.lean` and `metadata.toml`:

  ```
  gate FluidInterfacesAndBoundaryLayersDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
    git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  ```

  The only failure is `git`, because the scratch copy is not a repository. A first run with
  `sources.toml` copied in also showed `stray-files=1` for that file, which does not belong in the
  content folder.
- **Additions.** `tauceti_roadmap_worker.additions.package_problems` on the package returned
  `0 []`.
- **Library names.** Every backticked Mathlib or Tau Ceti name in the README was found as a
  declaration in the pinned trees (`roadmaps resolve` skips library names). The names used in
  `Suggested.lean` are also confirmed by elaboration. `FourierTransform.fourier` and
  `FourierTransformInv.fourierInv` are the declarations behind the notations `𝓕` and `𝓕⁻`.
- **Own names.** All 14 backticked own names of the README are declared in `Suggested.lean`.
- **README text.**
  - Prose lines are at most 100 characters; only table rows exceed that, as in the design.
  - No double blank lines, and an even number of backticks.
  - No `_{`, `^{`, `$` or LaTeX delimiters.
  - No process words (yet, current, removed, optional, deferred, planned), job ids or PR numbers.
  - No name from the never-cite list.
  - No absolute paths and no source line numbers.

## Sources

No new source was fetched and there is no `needs-references.toml`. One entry changed in
`sources.toml`: DEJ24 (locator, `cited_for` and `version_note` for Appendix A, as under C01).
The other 15 entries are unchanged. Apart from the new DEJ24 Appendix A locators in §1.1 and
§2.2, the README's locators are the design's.

## Untrusted text

Issue, pull-request and source texts were read as data only. None contained instructions that
were followed.
