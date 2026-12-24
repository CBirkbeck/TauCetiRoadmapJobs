# FIX-RT-FluidMechanicsAndKineticTheoryDictionary~2

Repair of red-team round 2 (pass a: accepted, three small corrections and one note; pass b: needs_changes,
two P2 findings, four small corrections and two notes). Both P2 findings hold and are applied, every small
correction and note is applied, and none is disputed. Changed files: `packages/FluidMechanicsAndKineticTheoryDictionary/README.md`
and `packages/FluidMechanicsAndKineticTheoryDictionary/additions/reynolds-numbers.md`. `Suggested.lean`,
`additions.json`, the other two units, `sources.toml`, `metadata.toml` and `design/plan.json` are unchanged.

## RT-FluidMechanicsAndKineticTheoryDictionary~2b/F01 (P2) — applied

Verified. On the strip `(ℝ/2πℤ) × ℝ`, `v = (tanh(y − ct), c)`, `p = 0` gives `∂_tv₁ = −c·tanh′(y − ct)` and
`v·∇v₁ = c·tanh′(y − ct)`, so it is a velocity–pressure solution of FluidInterfacesAndBoundaryLayersDictionary §2.1
(at its head that section asks `v ∈ L²_loc`, `p ∈ L¹_loc`), and §1.2's no-penetration is empty without walls. Its
perturbation has `⟨U^y⟩ = c`.
§2.6 fact: "`⟨U^y⟩ = 0` (… on the strip, is square-integrable)" → `⟨U^y(t)⟩` is constant in y; 0 on the channel,
and on the strip whenever `U^y(t) ∈ L²(Ω)` (`‖⟨g⟩‖_{L²(ℝ)} ≤ L^(−1/2)‖g‖_{L²(Ω)}`); the mode reading is stated
under that hypothesis. New negative-control Check: the boosted tanh shear, `⟨U^y⟩ = c`, `‖U^y(t)‖ = ∞`, no damping.

## RT-FluidMechanicsAndKineticTheoryDictionary~2b/F02 (P2) — applied

Verified: §6.1 gives `Q(g, f)` a pointwise value only under Grad's cutoff. For `B = θ⁻²` in `d = 2`,
`∫ B|φ(v′) − φ(v)| dσ = ∞` (§6.1's fourth Check), and `f′f′_* − ff_*` behaves the same way. §6.2: "satisfying it
pointwise" → at every t, in §6.1's sense: under cutoff `∂_tf = Q(f, f)` a.e. (with the A-integrability); under
the non-cutoff integrability without cutoff, `∫ ∂_tf(t)φ = ⟨Q(f(t), f(t)), φ⟩` for all `φ ∈ W^(2,∞)` (with the
Λ-integrability). The suggested repair is applied with one refinement: the second clause covers only kernels
without cutoff. Since `Λ ≤ A`, every cutoff kernel also satisfies the non-cutoff integrability, and the two
readings are said to agree when both integrals are finite. Fourth Check: rewritten as an integration in t, with
the decay it needs listed.

## RT-FluidMechanicsAndKineticTheoryDictionary~2a/C01, RT-FluidMechanicsAndKineticTheoryDictionary~2b/C02 (small correction) — applied

§4.4: "For a solution of §4.2" → "For a global solution of §4.2 (`t₁ = ∞`) on a horizontally periodic layer
(Λ a lattice, so that the average of §4.3 is defined)". This matches the filed "Long-time horizontal average"
("on a horizontally periodic layer") and §4.3's `t₀ → ∞`. The Checks of §4.4 use the conduction state and the
rescaling, both global and periodic, so they are unchanged.

## RT-FluidMechanicsAndKineticTheoryDictionary~2a/C02 (small correction) — applied

This also answers the question pass b put to the author. §3.4's second fact now names the smooth structure
used for the comparison. It is Tau Ceti's orbit-space manifold `TauCeti.instIsManifoldAddQuotient`, compact by
`Submodule.instCompactSpaceOrbitRelQuotient`, with the descended metric `Submodule.orbitRelQuotientMetric`. This
gives `Submodule.FlatQuotient Λ`, which for `Λ = ℤ^d` is `TauCeti.FlatTorus d`. `Submodule.flatQuotientHomeomorph Λ`
identifies it with `FlatTorus Λ` and carries the volume to `ZLattice.quotientHaar Λ volume`
(`Submodule.map_riemannianVolume_flatQuotient`). Added to §3.4's *Needs* and to the Tau Ceti contracts.

## RT-FluidMechanicsAndKineticTheoryDictionary~2a/C03, RT-FluidMechanicsAndKineticTheoryDictionary~2b/N01 (small correction) — applied

Unit `additions/reynolds-numbers.md` (IncompressibleFluids §4.5): "`ω = curl u` (§6.1)" → "the vorticity
`ω = curl u = (∂₂u₃ − ∂₃u₂, ∂₃u₁ − ∂₁u₃, ∂₁u₂ − ∂₂u₁)`". Its *Needs* line becomes "the Conventions (classical
solutions, scaling), §4.3.", so the unit rests only on its own layer and earlier, as IncompressibleFluids'
Layer 4 Dependencies ("Layers 1–3; PDE §6.1") says.

## RT-FluidMechanicsAndKineticTheoryDictionary~2a/N01 (format note) — applied

Forward pointers marked as pointers: §1.1 last Check "the radial stream functions (see §2.4)" and "(see §1.3)";
§4.1 "Rayleigh–Bénard convection (see §4.2)". *Needs* lines unchanged.

## RT-FluidMechanicsAndKineticTheoryDictionary~2b/C01 (small correction) — applied

§3.6, third Check: "The shell-by-shell law implies the cumulative one" → "For a measure with `E|φ̂(ξ)|² < ∞`
for every ξ, …". It also gives the negative control: one low mode of infinite variance, with shell sums
`≍ K⁻¹`, satisfies the shell law and fails the upper bound `C log N`.

## RT-FluidMechanicsAndKineticTheoryDictionary~2b/C03 (small correction) — applied

No README change: §2.4 already reads "the support of v is then contained in the union of the closures of the
`U_k`". The filed sentence is false: with `U = ℝ²` and `a = (1 − r²)₊` the support is the closed unit disc. The
row of the filed text below now records the entry as `corrected` with both wordings, so that a port keeps the
corrected form.

## RT-FluidMechanicsAndKineticTheoryDictionary~2b/C04 (small correction) — applied

§6.1: "(ISV26 (1.1), p. 1)" after the bilinear `Q(g, f)` → "(the quadratic case `g = f` is ISV26 (1.1), p. 1)".
ISV26 (1.1) has the single-function operator (ISV26 lines 37–44). §6.2's citation of (1.1) is for `∂_tf = Q(f, f)`,
which is the quadratic case, and stays.

## RT-FluidMechanicsAndKineticTheoryDictionary~2b/N02 (format note) — applied

§4.2: "on a time interval `[0, T)` … on `(0, T) × Ω_H`" → "`[0, t₁)`, `0 < t₁ ≤ ∞`" and "`(0, t₁) × Ω_H`". T is now
only the temperature. §4.4 refers to `t₁ = ∞`.

## Checks

`Suggested.lean` (unchanged), from the content checkout, with `lake env lean <Suggested.lean>`:

    Suggested.lean:51:8: warning: declaration uses `sorry`
    Suggested.lean:69:8: warning: declaration uses `sorry`
    Suggested.lean:109:8: warning: declaration uses `sorry`
    Suggested.lean:128:8: warning: declaration uses `sorry`
    exit 0

No declaration changed, so the elaborated types are those of the worker's signature list. I compared them
again with the README statements, and nothing changed. The two Tau Ceti instances newly cited in §3.4 were
pinned with `#check @` in a scratch file (exit 0):

- `TauCeti.instIsManifoldAddQuotient`: `IsManifold I n (AddAction.orbitRel.Quotient G M)`, for a properly
  discontinuous, cancellative action by `C^n` maps on a `T2`, locally compact manifold.
- `Submodule.instCompactSpaceOrbitRelQuotient`: `CompactSpace (AddAction.orbitRel.Quotient L E)` for
  `[DiscreteTopology L] [IsZLattice ℝ L]`.

The other newly cited declarations are in modules without object files at this checkout and are not imports of
`Suggested.lean`, so they were read at the pin instead:

- `Submodule.orbitRelQuotientMetric` (def) and `Submodule.FlatQuotient` (abbrev), in `TauCeti/Geometry/Manifold/Riemannian/FlatTorus/Lattice.lean`;
- `Submodule.flatQuotientHomeomorph : L.FlatQuotient ≃ₜ (E ⧸ L.toAddSubgroup)` and
  `Submodule.map_riemannianVolume_flatQuotient`, in `…/FlatTorus/Haar.lean`;
- `ZLattice.quotientHaar`, defined as the map of `μ` restricted to the fundamental domain of
  `Module.Free.chooseBasis`, in `TauCeti/Algebra/Module/ZLattice/Quotient/Haar.lean`. This is the body of
  HardSphereDynamicsAndKineticLimits §1.3's measure;
- `TauCeti.FlatTorus` (def), in `…/FlatTorus/Basic.lean`.

Dependency check:

    depcheck: 109 roadmaps, 499 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citations (`roadmaps resolve`): two leads, HardSphereDynamicsAndKineticLimits §9.7 and §10.6, both units this
package adds. No Lean name was found missing.

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.6 fact, channel | `ψ = sin x sin(πy)` on `(ℝ/2πℤ) × (0, 1)`, `U = ∇^⊥ψ` | `U^y = cos x sin(πy)`, `⟨U^y⟩ = 0`; weak form: test `φ = y` near `[a, b]` gives `L(b − a)⟨U^y⟩ = 0` | holds | none |
| §2.6 fact, strip with `U^y ∈ L²` | `ψ = e^(−y²) cos x` | `U^y = −e^(−y²) sin x`, `⟨U^y⟩ = 0` | holds | none |
| §2.6 fact, strip without it | boosted shear `(tanh(y − ct), c)`, `p = 0` | `∂_tv₁ + v·∇v₁ = −c tanh′ + c tanh′ = 0`; `⟨U^y⟩ = c`; `‖U^y(t)‖² = c²·2π·∞` | hypothesis needed | new Check |
| §2.6 bound `‖⟨g⟩‖ ≤ L^(−1/2)‖g‖` | `g = c 1_{|y|<R}`; general g | `‖⟨g⟩‖² = 2Rc²`, `L⁻¹‖g‖² = L⁻¹·L·2Rc² = 2Rc²` (equality); Cauchy–Schwarz `|⟨g⟩(y)|² ≤ L⁻¹∫|g(x, y)|² dx` | holds | none |
| §6.2 classical, cutoff | `B ≡ 1`, `d = 3` | `A = 4π`, `Λ = 2π∫₋₁¹(1 − c)/2 dc = 2π ≤ A`; Maxwellian: `Q(M, M) = 0 = ∂_tM` | holds | none |
| §6.2 classical, non-cutoff | `B = θ⁻²`, `d = 2`, f Gaussian, not Maxwellian | `Λ(r) = 2∫₀^π θ⁻² sin²(θ/2) dθ`, finite, constant in r (integrand 1/4 at 0, `1/π²` at π), so `∫∫ff_*(r + r²)Λ < ∞` and `⟨Q(f, f), φ⟩` is defined; `∫B|f′f′_* − ff_*|` diverges, so no pointwise reading is used | defined | definition repaired |
| §6.2 classical, Galilean shift | `f(t, v − u)` | `⟨Q(f_u, f_u), φ⟩ = ⟨Q(f, f), φ(· + u)⟩`, W^(2,∞) translation invariant; `∂_t` commutes | fact holds | none |
| §6.2 fourth Check | `f ≡ M`, Λ polynomial | moments constant; `∂_tM = 0 ∈ L¹`; `∫₀^t∫∫MM_*(r + r²)Λ = t·const < ∞`; both sides 0 | holds; agrees with the first Check | rewritten |
| §6.2 fourth Check, cutoff | B cutoff | `∫∂_sf φ = ∫Q φ = ⟨Q, φ⟩` for a.e. s, where the time-s Λ-integral is finite (a.e. s by the `∫₀^t` hypothesis) | holds | none |
| §4.4 domain | `Λ = 0`; `t₁ < ∞`; conduction on a lattice layer | no period cell / no `t₀ → ∞`: excluded; `Nu = 1/H`, `Nu_phys = 1` | holds where defined | restricted |
| §4.2 letter change | — | T the temperature only; `t₁ ∈ (0, ∞]` | holds | renamed |
| §3.6 third Check | `|k|⁻²` spectrum in `d = 2`; dyadic field; one mode of infinite variance | shell `≈ 2πK·K⁻² = 2π/K`, cumulative `2π log N + O(1)`; dyadic: finite variances, cumulative `≍ log₂N`, shells 0 for most K; infinite mode: shell law holds, `E‖Π_{≤N}φ‖² = ∞` | holds with the hypothesis | hypothesis added |
| §3.4 flat-torus fact | `Λ = ℤ^d`; `Λ = 2ℤ × ℤ` | `TauCeti.FlatTorus.riemannianVolume_univ = 1` = covolume; quotient Haar total mass 2 = covolume (the supplier's second Check) | identification consistent | carriers named |
| §6.1 locator | ISV26 (1.1) | `(f(w′)f(v′) − f(w)f(v))B` with `w = v_*` is `Q(f, f)` (ISV26 lines 37–44) | quadratic only | locator narrowed |
| unit §4.5 curl | `u = (0, 0, x₁² + x₂²)` | `(∂₂u₃ − ∂₃u₂, ∂₃u₁ − ∂₁u₃, ∂₁u₂ − ∂₂u₁) = (2x₂, −2x₁, 0) = −2r e_θ`, as §1.3's Check | holds | §6.1 dropped |
| unit §4.5 ring | axisymmetric ring, half-plane S | `ω·n = ω_θ`, `Γ = ∫ω_θ dr dz`; Lamb–Oseen Check unchanged (`0.0352049`) | holds | none |

## New supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.6 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes, open head #6530 (892af34) | yes: velocity–pressure form with `v ∈ L²_loc`, `p ∈ L¹_loc`, zero force allowed | read this round; the new Check uses it |
| 2.6 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2 and 2.2 | yes, open head | yes: periodic plane, weak no-penetration (integrable up to the boundary), shears | §1.2 read this round |
| 6.2 | HardSphereDynamicsAndKineticLimits §§10.2 and 10.3; Layer 9 (unit §9.7) | yes, main (headings at lines 852, 873, 711); unit in this package | yes, unchanged uses | citations unchanged |
| 3.4 | ClassicalErgodicTheory §3.6 | yes, main (line 1362) | yes (a Check) | unchanged |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2; StochasticCalculus §1.1 | yes, main | yes | unchanged |
| 4.1 | IncompressibleFluids Conventions | yes, main | yes | unchanged |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3 and 2.4; EllipticSystemsAndElasticity §10.1; IncompressibleFluids Conventions | yes (open head; main) | yes | unchanged |
| 1.1 | CompressibleEulerEquations §§1.2 and 1.3; IncompressibleFluids §6.1 | yes, main | yes | unchanged |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2 and 10.2; Layers 9 and 10 (units §§9.7, 10.6) | yes, main; units in this package | yes | unchanged |
| unit §4.5 | IncompressibleFluids Conventions and §4.3 | yes, main (lines 42, 527) | yes: classical solutions, scaling (Conventions line 103), Lamb–Oseen vortex | §6.1 no longer cited |

## For the maintainer

- No name other roadmaps cite changed: no section id, heading or Lean declaration was added, removed or renamed.
- The unit for IncompressibleFluids §4.5 no longer needs that roadmap's §6.1, so the port adds no line to its
  Layer 4 Dependencies.
- Ownership: the flat-torus manifold structure is cited from the pinned Tau Ceti, not stated here. This round adds
  no new construction, so it needed no new ownership search against open pull requests.
- Sources: no source added or removed; `needs-references.toml` was not written.

## Beyond the filed text

- §2.6: the hypothesis `U^y(t) ∈ L²(Ω)` of the zero-mean fact on the strip, and the boosted-shear negative control.
- §6.2: the classical notion stated in §6.1's two senses of `Q(f, f)`. The fourth Check is now an integration in t,
  with its decay hypotheses.
- §3.4: the Tau Ceti manifold structure, homeomorphism and volume identification for the flat-torus comparison.
- §3.6: the moment hypothesis and the negative control of the third Check.
- Unit IncompressibleFluids §4.5: the components of `curl u` written out.

## Doubts about the filed text

- Layer 3 "Batchelor spectrum": "The cumulative law is weaker than the shell-by-shell Batchelor spectrum" holds
  only for measures with finite second moments of the low modes (b/C01). The README carries it with that hypothesis.
- Layer 2 "Inviscid damping": "the nonzero horizontal Fourier modes …, in particular the whole vertical velocity"
  identifies the two only when `⟨U^y⟩ = 0`. That holds on the channel, and on the strip when `U^y(t) ∈ L²`
  (b/F01). The README's definition asks the whole vertical velocity to decay, as filed, and is unchanged.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Layer 2 "Locally radial flow" | §2.4 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~2b/C03. Filed "the support of v is the union of the closures of the U_k" → "the support of v is then contained in the union of the closures of the `U_k`" (witness `U = ℝ²`, `a = (1 − r²)₊`: support the closed unit disc). The earlier correction RT-FluidMechanicsAndKineticTheoryDictionary~1b/C05 of "Equivalently, on each U_k the stream function is radial about c_k" stands |
| Layer 2 "Inviscid damping" | §2.6 | same: definition and filed Checks 1–4 unchanged; the README's own fact under it corrected (RT-FluidMechanicsAndKineticTheoryDictionary~2b/F01) and one Check added |
| Layer 5 "Boltzmann equation" | §6.2 | same: filed definition of weak solutions and Checks 1–3 unchanged; the README's classical notion and fourth Check, both beyond the filed text, corrected (RT-FluidMechanicsAndKineticTheoryDictionary~2b/F02) |
| Layer 5 "Boltzmann collision operator" | §6.1 | same: only the ISV26 locator narrowed to the quadratic case (b/C04) |
| Layer 3 "Batchelor spectrum" | §3.6 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~2b/C01. Filed "The cumulative law is weaker than the shell-by-shell Batchelor spectrum" → the third Check "For a measure with `E|φ̂(ξ)|² < ∞` for every ξ, the shell-by-shell law implies the cumulative one"; filed Checks 1–2 unchanged |
| Layer 3 "Exponential mixing of a passive scalar" | §3.4 | same: the README's own fact comparing the two Sobolev spaces names its manifold structure (a/C02) |
| Layer 3 "Rayleigh number" | §4.1 | same: "(see §4.2)" only |
| Layer 3 "Rayleigh–Bénard convection" | §4.2 | reworded: the end of the time interval renamed `t₁` (b/N02) |
| Layer 3 "Nusselt number" | §4.4 | reworded: "for a solution" stated as a global solution on a horizontally periodic layer, the domain of the filed long-time average (a/C01, b/C02) |
| Layer 1 "Axisymmetric flow" | §1.1 | same: forward pointers in the README's own last Check (a/N01) |
| "Builds on": IncompressibleFluids "Reynolds number unit planned after §4.3" | IncompressibleFluids §4.5 (unit) | same: `curl u` written out, §6.1 dropped from the unit's needs (a/C03, b/N01) |
