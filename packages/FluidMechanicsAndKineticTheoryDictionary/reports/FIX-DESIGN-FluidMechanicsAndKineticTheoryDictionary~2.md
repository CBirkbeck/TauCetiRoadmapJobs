# FIX-DESIGN-FluidMechanicsAndKineticTheoryDictionary~2

Repair of the design (`design/README.md`, `design/plan.json`, `sources.toml`) after the review
REV-DESIGN-FluidMechanicsAndKineticTheoryDictionary of 753f180: five findings (F01 P1, F02–F05 P2), seven small
corrections and two format notes. All five findings were verified true and repaired; every small correction and
both format notes were applied. A design has no `Suggested.lean`, so there was no elaboration or `#check` step.

## F01 (P1) — applied

Verified: `∂_tφ = div(φ∇^⊥ψ)` tested against η gives `∫∫ φ(∂_tη − ∇^⊥ψ·∇η) + ∫ φ₀η(0) = 0`. §2.2 identities
`+∇^⊥ψ·∇η`, `− ∫∫ J∇^⊥φ·∇η` → `−∇^⊥ψ·∇η`, `+ ∫∫ J∇^⊥φ·∇η`, with a sentence that the transport terms are
`∂_tη + u·∇η`. New §2.2 Check (travelling flux function `ψ = y`, `φ = f(x − t)`): corrected form gives 0, old
sign `2∫∫ f′η`. Plan 2.2 statement and test synced.

## F02 (P2) — applied

Verified with `∇^⊥ψ = (−∂₂ψ, ∂₁ψ)`: `(−2y, 1) = ∇^⊥(x + y²)`, `ω = 2`, period `+4π`. §2.1's last Check:
"locally `∇^⊥(x − y²)`, vorticity `−2`, `∮ Δψ ∂_xψ dx = −4π`" → "locally `∇^⊥(x + y²)`, vorticity `2 = Δψ`,
`∮ = 4π`", plus the agreement with the route's strip identity, `(y₂ − y₁)·4π = ∮u₁u₂(y₁) − ∮u₁u₂(y₂)` for
`u₁u₂ = −2y`.

## F03 (P2) — applied

Verified at the pin: `TauCeti.UnitAddTorus.MemSobolev s p c` (`TauCeti/Analysis/Sobolev/Torus/Basic.lean`),
weight `(1 + ‖n‖²)^(s/2)`. §3.1 now names it as the unit-torus space and says in one clause how §3.1 differs
(lattice tori, Hilbert norm normalised by the derivative); `e^(2πix)` Check → comparison Check (same set; constants
`(2π)^(±s)`; 40.478 vs 2). Cited on the Needs lines of §§3.1 and 3.4, under "From Tau Ceti", in Scope.

## F04 (P2) — applied

Verified against IncompressibleFluids §6.2 on main (`u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²`) and the instance
`ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}`. §1.4's third bullet now asserts the identification only when
`∫_H (|ω_θ| + |ω_θ|²) r′ dr′ dz′ < ∞` and `curl(r⁻¹ψ e_θ) ∈ H¹(ℝ³)`, with the reason (div and curl are L², the
axis null). The instance is a new negative-control Check.

## F05 (P2) — applied

Verified: `α ≡ 0` gives `Λ ≡ 0` while the Rutherford b violates the condition. §6.3's bullet: "for a product
kernel `α(r/2) b`" → "with `α(r₀) > 0` for some `r₀ ≥ 0`", with the inequality
`α(r₀) ∫(1 − ⟨e, σ⟩²) b dσ ≤ 4Λ(2r₀)` (constant 4, not the review's 8); the equivalence clause is restricted the
same way. New negative-control Check (`α ≡ 0`). Plan 6.3 synced.

## Small corrections and format notes

All applied (no dispute):

- C01 (i) §2.2: the planar system is LLZ26 (1.8), p. 5 (was "(1.9)"); the d-dimensional system no longer carries
  the locator (1.8) and is called the classical incompressible ideal MHD system, of which LLZ26 write only the
  planar form; §2.3's magnetic islands now cite LLZ26 (1.9), the flux function. (ii) §5.1: Arnold1966 Section 10,
  p. 344 for the geodesics. (iii) §6.7: BGSS23's Hamiltonian is (1.4.2), p. 8 (was (1.4.4)). (iv) §1.5: HHM25 is
  cited for the papers' symmetric case only ((1.2), p. 3, and (2.1)); the general system is the classical one,
  attributed to Helmholtz as HHM25 recall (Section 1, p. 2), its Hamiltonian form checked by the section's third
  Check. (v) §3.3: the Leray–Hopf conditions are IncompressibleFluids §4.1's read on the torus; JS24 (1.2) is cited
  for the forced system only.
- C02 §2.5: added the whole-line case (the strip): `Δ_k⁻¹` is the Fourier multiplier `−(k² + η²)⁻¹` on
  `L²(ℝ; ℂ)` (Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`, symbol `−(k² + 4π²ξ²)⁻¹` in its convention), `R_{u,k}`
  by the same formula; the compactness/essential-spectrum bullet is restricted to `[a, b]` (it fails on the line
  for nonzero constant `u″`); Check: `‖Δ_k⁻¹‖ = 1/k²` on the line.
- C03 §6.1: defines the collision measure on pairs of phase-space points
  `dμ(z₁, z₂, σ) = δ_{x₁−x₂} B dσ dv₁ dv₂ dx₁` and the phase-space increment for a general kernel, agreeing for hard
  spheres with the planned HardSphereDynamicsAndKineticLimits Layer 10 section on functions of the post-collisional
  velocities; §6.6 now says μ and Δ are §6.1's.
- C04 §4.2: the unbounded layer `ℝ^(d−1) × [0, H]` is stated directly (FluidInterfacesAndBoundaryLayersDictionary
  §1.1 for a lattice only); the infinite-Prandtl balance is "the equation of" EllipticSystemsAndElasticity §10.1's
  system, posed there on bounded Lipschitz domains with `u ∈ H¹₀` (checked on main).
- C05: §1.2's Needs gains CompressibleEulerEquations §1.2 (a Check); §1.1's is marked "(a Check)"; Layer 1's
  Dependencies rewritten to match (§1.3 does not use CompressibleEulerEquations). §5.1 drops DifferentialGeometry
  Layer 3 from its Needs and Dependencies (the paths are data); the DifferentialGeometry contract and Scope say §3.2
  uses item 3.5.
- C06 Downstream consumers: added that the named sections are needed, not sufficient, with GS24's mild solutions
  with Dirac datum (GS24 (2.3), (2.8), Theorem 2.1, pp. 8–9) and MZ24's Gevrey norms and embedded eigenvalues. The
  review's clause "nobody owns those yet" was not written: the README rules forbid claims about the whole project.
- C07: `Orientation.rotation` is now listed with `Mathlib/Geometry/Euclidean/Angle/Oriented/Rotation.lean`.
- N01: the planned Layer 10 collision measure is written in the supplier's sign `⟨v₂ − v₁, ω⟩₊` (its §10.2 kernel
  `⟨w − v, ω⟩₊`), noting that BGSS23 (1.3.6) writes its image under `ω ↦ −ω`; the supplier's source key
  (`BGSS2023`) is for the package to use when it writes the unit.
- N02: both Checks added (F01, F03).

## Checks run

Dependency check (final README):

    candidate: FluidMechanicsAndKineticTheoryDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 93 roadmaps, 391 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (final README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 22cc98ff47ae (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks: the worker's `validate_plan` on the edited plan returns `[]` (design summary: 6 layers, 32 targets,
142 tests, 3 gaps, 3 for suppliers); `roadmaps resolve` on the README lists no cross-roadmap citation and no Lean
name found nowhere (it did not check names outside TauCetiRoadmap; `TauCeti.UnitAddTorus.MemSobolev`,
`TauCeti.UnitAddTorus.memSobolev_zero_iff`, `MeasureTheory.Lp.fourierTransformₗᵢ` and `Orientation.rotation` were
opened at the pins by hand). No `Suggested.lean` exists at the design stage, so nothing was elaborated.

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | CompressibleEulerEquations §1.2 | yes (main) | yes | the barotropic system, for the third Check |
| 1.4 | IncompressibleFluids §6.2 | yes (main) | yes, under the added hypotheses | `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²` |
| 3.3 | IncompressibleFluids §4.1 | yes (main) | yes | Leray–Hopf conditions, read on the torus |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1 | yes (head of its open PR) | yes, for a lattice | `Λ = 0` now stated here |
| 4.2 | EllipticSystemsAndElasticity §10.1 | yes (main) | the equation only | posed there on bounded Lipschitz domains |
| 5.1 | DifferentialGeometry Layer 12 | yes (main) | yes | items 12.3, 12.4; Layer 3 dropped |
| 6.6 | HardSphereDynamicsAndKineticLimits Layer 10 (planned section) | planned addition | the plan's entry | hard-sphere μ |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2 weak form, first identity | `ψ = y`, `φ = sin(x − t)`, `η = e^(−t²)(cos x + 0.3 sin 2x)e^(−y²)` | corrected: `−3.5·10⁻¹⁴`; old sign: `7.68646` = `2∫∫f′η = 7.68646` | corrected form holds | F01 |
| §2.2 weak form, second identity | same, `ω = 0`, `J = −f″` | `{J, φ} = 0`; `∫ −f″f′ ∂_yη dy = 0` | holds | F01 |
| §2.2 divergence forms | `{J, φ}` vs `∇^⊥φ·∇J` | `{J, φ} = −div(J∇^⊥φ)`, `{ψ, φ} = div(φ∇^⊥ψ)` | consistent with the corrected identities | none |
| §2.1 non-example | `u = (−2y, 1)` | `∇^⊥(x + y²) = (−2y, 1)`; `ω = 0 − (−2) = 2`; `(u·∇)u = (−2, 0)`; `p = 2x₁`; `∮ 2·1 dx = 4π`; strip identity `4π(y₂ − y₁)` both sides | Check corrected | F02 |
| §3.1 vs `MemSobolev s 2` | `e^(2πix)`, s = 1; s = 0; s < 0 | 40.478 vs 2 (≤ `8π² = 78.96`); equal at s = 0; constants `(2π)^s ≤ 1` for s ≤ 0 | same set, equivalent norms | F03 |
| §1.4 identification | `ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}` | weighted integral 1.1567 up to `z′ = 2·10⁴` (bound 5/3); `∫ r′ = ∫ z′^1.2/2 = ∞`; `∫|ω|/|y|² ≥ (π/2)∫z′^(−0.8) = ∞` | needs the added hypotheses | F04 |
| §1.4 identification, positive side | compactly supported bounded ω_θ | `ω_θ e_θ ∈ L¹ ∩ L²`; `div u = 0`, `curl u = ω_θ e_θ` a.e. off the axis, L² functions | covered | none |
| §6.3 product kernel | `α ≡ 0`, Rutherford b; d = 3, `b = 1`; `b = (2 − c)⁻¹` | `Λ ≡ 0` but condition fails; `∫(1 − c²)b dσ = 8.3776 ≤ 25.1327 = 4∫b sin²(θ/2)`; `4.4244 ≤ 11.3272` | hypothesis `α(r₀) > 0` needed and sufficient | F05 |
| §2.5 whole line | `k = 1`; Couette on the strip | `‖Δ₁⁻¹‖ = sup (1 + η²)⁻¹ = 1`; `ψ̂₁ = −ω̂₁(0, η + t)/(1 + η²)` as in §2.6 | consistent with §2.6's Check | C02 |
| §2.5 compactness on the line | `u″ ≡ 1` (`u = y²/2` locally; bounded `u″`) | `−Δ_k⁻¹` has continuous spectrum `(0, 1/k²]`, not compact | bullet restricted to `[a, b]` | C02 |
| §6.1 pair measure, hard spheres | change of variables of the third Check, ω-even integrands | `⟨v₂ − v₁, ω⟩₊dω ↦ B dσ`, B = `r sin(θ/2)^(3−d)/2^(d−1)` | agrees on functions of post-collisional velocities | C03 |
| planned Layer 10 measure sign | `ω ↦ −ω` | `⟨v₂ − v₁, −ω⟩₊ = ⟨v₁ − v₂, ω⟩₊`; Δψ even in ω | same integrals of ω-even functions | N01 |
| §4.2 layers | lattice Λ; `Λ = 0` | periodic slab with `J = [0, H]`; `ℝ^(d−1) × [0, H]` | stated | C04 |
| §1.5 Hamiltonian form | `∂H/∂y_j` | `−(2π)⁻¹ Σ_{l≠j} Γ_jΓ_l (y_j − y_l)/|z_j − z_l|² = Γ_j Re ż_j` (third Check) | holds | C01 (iv) |

## Ownership

The additions of this round are the whole-line case of `Δ_k⁻¹` inside §2.5 (part of this roadmap's Rayleigh operator,
consumed by §2.6 on the strip) and the general-kernel collision measure on pairs inside §6.1 (this roadmap widens
HardSphereDynamicsAndKineticLimits §10.2 to general kernels; the hard-sphere measure stays the planned supplier
section). Neither is a separate carrier another roadmap owns: `roadmaps grep -i --readme-only` for
"collision measure" and for "Rayleigh operator" finds no match on main or at any open head (the tool does
match, for instance, "collision kernel" elsewhere). The unit-torus Sobolev space is now cited from Tau Ceti
instead of being owned here.

## Sources

The manifest's locators were updated (Arnold1966 Section 10, p. 344; GS24 (2.8) and Theorem 2.1, p. 9; HHM25
Section 1, p. 2, (1.2), p. 3, (2.1); BGSS23 (1.4.2), p. 8, and (1.4.6)–(1.4.7), p. 9). Locators were checked in the
cache: LLZ26 line 197–205 ((1.8) planar system, (1.9) flux function), Arnold1966 lines 782–787, BGSS23 lines 555 and
591, HHM25 lines 68, 117 and 520, JS24 line 232, GS24 lines 376 and 408–422. Under the rule on classical
mathematics, two facts written in the changed sentences have no classical citation: the general point-vortex
system (Helmholtz 1858, J. Reine Angew. Math. 55, DOI 10.1515/crll.1858.55.25: the sources service found no legal
copy) and the d-dimensional incompressible ideal MHD system (Holm–Marsden–Ratiu–Weinstein 1985, Phys. Rep. 123, the
work LLZ26 cite for the planar form: paywalled; it was recorded as uncertified and taken out of the manifest again,
since no locator could be read for it). Both stay with the attributions the papers give; no `needs-references.toml`
was written.

## Maintainer notes

- No name another roadmap cites was changed. The planned HardSphereDynamicsAndKineticLimits Layer 10 section now
  uses the supplier's sign; the package should also use the supplier's key `BGSS2023` there.
- The review's three questions for the author (end goal; a refereed source beside JS24 for anomalous dissipation;
  `TauCeti.exists_squareChartPartition`) were not findings and were not acted on.

## Beyond the filed text

New Checks (the travelling-flux sign Check of §2.2, the non-integrable weighted vorticity of §1.4, the `α ≡ 0`
kernel of §6.3, the comparison with `TauCeti.UnitAddTorus.MemSobolev` in §3.1, the whole-line norm in §2.5); the
whole-line `Δ_k⁻¹` (§2.5); the general-kernel collision measure on phase-space pairs (§6.1); the consumers sentence.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Layer 1: Axisymmetric flow | §1.1 | same; Needs entry marked "(a Check)" |
| Layer 1: Swirl velocity | §1.2 | same; Needs gains CompressibleEulerEquations §1.2 for the design's barotropic Check |
| Layer 1: Stokes stream function | §1.4 | reworded as before; the filed Biot–Savart formula unchanged; the design's added identification with the 3D law now carries the hypotheses of IncompressibleFluids §6.2 (F04) |
| Layer 1: Point-vortex system | §1.5 | same; locator corrected to HHM25's symmetric case (C01 iv) |
| Layer 2: Steady Euler flow | §2.1 | same; the design's non-example Check corrected (F02) |
| Layer 2: Ideal magnetohydrodynamics equations | §2.2 | reworded: the filed "distributional solutions" written out with the correct sign (F01); the filed planar equations at LLZ26 (1.8) (C01 i) |
| Layer 2: Kelvin–Stuart vortex | §2.3 | same; locator LLZ26 (1.9) added |
| Layer 2: Rayleigh operator | §2.5 | reworded: the whole-line operator added for the strip (C02); the filed interval statement unchanged |
| Layer 3: Exponential mixing of a passive scalar | §3.4 (with §3.1) | the filed "Mathlib Bessel-potential Sobolev spaces" on tori cited: Tau Ceti `TauCeti.UnitAddTorus.MemSobolev` (the periodic Bessel-potential space on the unit torus; Mathlib's are Euclidean); §3.1 is its lattice-torus variant (F03) |
| Layer 3: Anomalous dissipation | §3.5 (with §3.3) | same; §3.3's locator split (C01 v) |
| Layer 3: Rayleigh–Bénard convection | §4.2 | reworded as before; the filed "or unbounded" layer stated directly; Stokes system cited for its equation (C04) |
| Layer 4: L² distance | §5.1 | same; Arnold locator Section 10 (C01 ii); DifferentialGeometry Layer 3 (filed "Builds on") stays cited in §3.2 |
| Layer 5: Boltzmann collision operator | §6.1 | same; collision measure on pairs added (C03) |
| Layer 5: Finite momentum-transfer condition | §6.3 | same; the design's product-kernel bullet corrected (F05) |
| Layer 5: Boltzmann–Langevin equation | §6.6 | same; μ and Δ pointed to §6.1 (C03) |
| Layer 5: Tilted Boltzmann equation | §6.7 | same; Check locator (C01 iii) |
| Builds on: "§10.2 … the collision-increment unit after it" | HardSphereDynamicsAndKineticLimits Layer 10 addition | carried as a supplier addition; written in the supplier's sign (N01) |
