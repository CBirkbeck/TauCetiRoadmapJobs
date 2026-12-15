# Repair report: FIX-RT-FluidInterfacesAndBoundaryLayersDictionary~1

Reviews: `RT-FluidInterfacesAndBoundaryLayersDictionary~1a` (accepted, four small corrections,
three format notes) and `RT-FluidInterfacesAndBoundaryLayersDictionary~1b` (two P2 findings, five
small corrections, one format note), both of head c5036dc. Two items overlap: ~1a/C03 and ~1b/C05,
settled once below. Files changed: `packages/FluidInterfacesAndBoundaryLayersDictionary/README.md`
and `packages/FluidInterfacesAndBoundaryLayersDictionary/Suggested.lean`. `metadata.toml`,
`sources.toml`, `design/plan.json` (its `gaps` list is still empty) and `additions.json` (still
`{"additions": []}`) are unchanged. The package adds nothing to any supplier.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/F01 (P2) — applied

§1.2, the paragraph defining `solenoidalClosure`, and the docstring of `solenoidalClosure`: "with ν
Lebesgue measure on ℝ^d it is the image of L^p_σ(Ω) under extension by zero" → "… the image under
extension by zero of L^p_σ(Ω) for p < ∞ and of C_(0,σ)(Ω) for p = ∞".

Evidence: at p = ∞ the closure of the test fields in L^∞ is C_(0,σ)(Ω), not L^∞_σ(Ω). On the unit
disc, 1_(|x|<1/2) x^⊥ lies in L^∞_σ(Ω) and is at L^∞ distance at least 1/4 from every continuous
field (sixth Check of §1.2). Extension by zero is an isometry of Lᵖ(Ω)^d into Lᵖ(ℝ^d)^d, so the
closure of the image is the image of the closure, for every p.

Pattern: the Conventions (Tensors) and the first clause of the same sentence already split the
p = ∞ case. §2.4 uses only p = 2. No other place states the Lebesgue-measure form.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/F02 (P2) — applied

§2.3, first Check: the Liouville argument now goes through Weyl's lemma. The components of the
difference v are weakly harmonic (Δv₁ = ∂₁ div v − ∂₂ curl v, Δv₂ = ∂₂ div v + ∂₁ curl v). By
Weyl's lemma (PDE §3.1), v agrees almost everywhere with a harmonic field h. h is bounded and decays,
so h = 0.

PDE §3.1 is added to the §2.3 *Needs:* line, to the PDE item of the Layer 2 Dependencies and to
"From TauCetiRoadmap.PDE". Tau Ceti `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` is added
to the §2.3 *Needs:* line and to "From Tau Ceti".

Evidence: PDE §3.1 on main states "a locally integrable function that is weakly harmonic is almost
everywhere equal to a harmonic function". It also states Liouville's theorem in every dimension, the
planar case being Mathlib's `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`.

The pinned `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`
(`TauCeti/Analysis/InnerProductSpace/Harmonic/Weyl.lean:416`) is Weyl's lemma for values in a
finite-dimensional space, under `[BorelSpace E] [μ.IsAddHaarMeasure]`; Lebesgue measure on the plane
satisfies both. I chose it over the reviewer's ∂̄ form because it applies to v directly. PDE is on
main, so the new edge points down.

Pattern: the uniqueness remark of §2.3 ("Ψ harmonic in Ω") also passes from a weakly harmonic stream
function to a harmonic one. It now says "(Weyl's lemma, PDE §3.1)". No other section turns a
distributional identity into a classical harmonic function.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/C01 (small correction) — applied

§2.4, the route of the headline `exists_isSelfAdjoint_stokesOperator` gains a clause. The
closed-form lemmas need a Hilbert form domain. V(Ω) with the W^(1,2) inner product (ju, jv) + q(u, v)
is one, with a norm equivalent to that of `stokesFormSpace Ω`. The operator along j is unchanged by
this equivalence (`ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv`). The
declaration is added to the §2.4 *Needs:* line and to "From Tau Ceti".

Evidence, read at the pin:

- `ContinuousLinearMap.isSelfAdjoint_closedFormOperator` (`ClosedForm/Basic.lean:664`) and
  `ContinuousLinearMap.isResolventAt_closedFormOperator_neg_ofReal` (`:580`) lie in the section
  Representation, whose variables are `[InnerProductSpace 𝕜 V] [CompleteSpace V]` (`:490–492`).
- `TauCeti.SolenoidalW1p` carries no inner product.
- `closedFormOperator_comp_continuousLinearEquiv` (`ClosedForm/Transport.lean:77`) takes
  `e : V' ≃L[𝕜] V` and gives `closedFormOperator (j ∘ e) (q.bilinearComp e e) = closedFormOperator j q`.
- The two norms are equivalent because ‖A‖_op ≤ ‖A‖_HS ≤ √d ‖A‖_op on d × d matrices.

The headline statement is unchanged, since it does not mention the norm of V.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/C02 (small correction) — applied

§1.2, first fact after the *Needs:* line: "All four spaces are closed" → "The last three spaces of
the list are closed, L^p_σ(Ω) and the no-penetration subspace in Lᵖ(Ω)^d and C_(0,σ)(Ω) in
L^∞(Ω)^d".

Evidence:

- The no-penetration subspace is the intersection of the kernels of u ↦ ∫_Ω u·∇φ. These maps are
  continuous on Lᵖ(Ω)^d for every 1 ≤ p ≤ ∞, because ∇φ is bounded with compact support.
- The other two spaces are closures, so they are closed.
- The test fields are not closed. On the disc, ∇^⊥ψ_n with ψ_n → ψ in C¹ and ψ ∈ C¹_c ∖ C²
  converges uniformly to a field that is not smooth.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/C03, RT-FluidInterfacesAndBoundaryLayersDictionary~1b/C05 (small correction) — applied

§1.1, second Check: "Restriction to [0, L) × J is a bijection …" → "Composition with the quotient
map ℝ × [a, b] → (ℝ/Lℤ) × [a, b] is a bijection from the continuous functions on the channel onto
the continuous L-periodic functions on ℝ × [a, b], and such a function is determined by its
restriction to [0, L) × [a, b]."

Evidence: the quotient map is an open continuous surjection, so continuous periodic functions factor
through it. The old wording admitted x ↦ x on [0, L), which comes from no continuous function on the
channel.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/C04 (small correction) — applied

§2.2, the sentence on the rectangular torus: the trailing "(DEJ24, Lemma 3.9, p. 25)" is removed.
The sentence is a definition. The second Check of §2.2 keeps the citation for the steady state
sin(y) that the lemma does treat.

Evidence: DEJ24 line 940 (Lemma 3.9, p. 25) proves Lyapunov stability in L² of ω* = sin(y) on the
square torus, among solutions odd in y. It has no rectangular torus and no vertical shear.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/N01 (format note) — applied

The whole-space comparison of §2.4 is a theorem
(`isStokesPair_top_iff_mem_graph_generator_stokesSemigroup`). It is now named as one everywhere:

- Summary: "each with a Check here recovering it" → "each recovered here on the whole space, the
  Stokes semigroup by a theorem".
- Scope: "has a Check recovering it" → "§1.2 by its statement on ℝ^d, §2.3 by a Check on ℝ², §2.4
  by its theorem on ℝ^d".
- IncompressibleFluids contract: "for §2.4's Check" → "for §2.4's whole-space theorem".

The EllipticSystemsAndElasticity §10.1 contract keeps "§2.4's Check", because there it is the first
Check of §2.4.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/N02 (format note) — applied

Docstring of `blasiusProfile_spec`: "print the variable `y/√(x + x₀)` with the equation
`f‴ + f f″ = 0`" → "print the variable `z = y/√(x + x₀)` with `V = (z f′ − f)/√(x + x₀)`".

Evidence: with these choices U_x + V_y = −zf″/(2s) + zf″/s = zf″/(2s) ≠ 0, where s = x + x₀. This
matches the README remark in §7.3, which was already right.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1a/N03 (format note) — applied

The §6.4 *Needs:* line gains Mathlib `Metric.hausdorffDist`, which the solitary-wave definition uses
for vertical sections.

Pattern: the Layer 6 Dependencies list it too, as "Mathlib `Metric.hausdorffDist` (§6.4)". The
Mathlib contract already listed it for §6.4.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/C01 (small correction) — applied

`blasiusProfile_spec` loses its third conjunct (vanishing on the wall ⇔ f(0) = f′(0) = 0). It is
also removed from the theorem's docstring, the module docstring, the §7.3 headline bullet and
summary headline 4. The §7.3 headline bullet now says "Its values on the wall are the second Check
below", and that Check keeps the statement.

Evidence: at y = 0, `blasiusVariable` is 0 · √(…) = 0. The profile at (x, 0) is
(U_∞f′(0), −½√(νU_∞/(x + x₀)) f(0)). With U_∞, ν > 0 and x + x₀ > 0 it vanishes exactly when
f(0) = f′(0) = 0, which is unfolding two definitions. The conjunct mirrored a Check, so it was
padding. The two remaining conjuncts are the content.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/C02 (small correction) — applied

Last line of the References: "the arXiv versions listed in `sources.toml`" → "the arXiv versions
listed above". Every entry names its arXiv version. A published roadmap folder carries no
`sources.toml`.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/C03 (small correction) — applied

§4.2: "cited as remarks (also Zla25, Theorem 1.3, p. 5)" → "cited as remarks".

Evidence: Zla25 lines 200–204 (Theorem 1.3, p. 5) give finite-time singularity for the H³ gSQG patch
model on the half-plane for α ∈ (0, 1/4]. It says nothing about the equivalence of the patch
formulations. The theorem stays cited where it belongs, under Downstream consumers.

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/C04 (small correction) — applied

§5.3, degenerate condition: "(CEG26, (4.5), p. 25, with one corner z_*)" → "(CEG26, (4.5), p. 25,
asks a(z) ≥ c|z − z_*| for a closed interface with one corner z_*; the truncation by 1, which makes
the condition without corners the classical one, is this roadmap's, and the third Check below
compares the two)".

Evidence: CEG26 lines 1206–1211 (p. 25) state (4.5) as inf over α of σ/|z − z_*| > 1/A, with no
minimum. Section 4.1 parametrises a closed curve with one corner z_* (lines 1185–1190).

## RT-FluidInterfacesAndBoundaryLayersDictionary~1b/N01 (format note) — applied

Conventions table, row DEJ24 (3.11): "With their exponent α written a here" is added to the "As
written" column. §4.1 now reads "DEJ24 (3.11) has u = ∇^⊥(−Δ)^(−a)ω … (their exponent, which they
call α, is written a here); in this section's parameter a = 1 − α".

Evidence: DEJ24 line 922, (3.11), p. 24, writes the exponent as α.

Pattern: §4.1 also said "DEJ24 (3.11) writes … a", and it is repaired as above. The later uses of a
(§4.1 Check, Layer 4 Examples) follow the definition and are unchanged.

## Questions in ~1b's "Questions for the author"

These are not findings. I answer them here.

- **g = 0 in the infinite-depth periodic variant of §5.1.** The variant asks P → +∞ as x_d → −∞,
  following CEG26 Remark 2.1 (lines 220–227). There the source notes that gravity cannot be
  transformed away and that g > 0 matters. With g = 0, still water (P constant) does not belong to
  the variant. The variant is a predicate, and nothing in the roadmap asserts a solution with g = 0,
  so I made no change.
- **"C¹ of the closure" in the first Check of §1.2.** GeometricMeasureTheory §6.2 states the
  divergence theorem for compactly supported C¹ fields on the whole space. The Check now says "u the
  restriction to the closure of a bounded Lipschitz domain of a C¹ field on ℝ^d", which is what that
  section covers.
  The fifth Check of §1.2, which applies the first, now says "ψ the restriction … of a C² function
  on ℝ²" and "u is the restriction of a C¹ field". The exterior-disc Check needs no change: its field
  is smooth on ℝ² ∖ {0}.

## Checks run

- **Elaboration.** `lake env lean packages/FluidInterfacesAndBoundaryLayersDictionary/Suggested.lean`,
  run from the content checkout, after the edits: no errors. Its only output is five warnings
  `declaration uses 'sorry'`, at lines 88, 137, 150, 182 and 229. Free disk was 28 GB.
- **Signatures.** I put `#check @name` for all 14 declarations into one scratch copy of the file,
  with the pinned Weyl module imported, and elaborated it once. Every elaborated type matches its
  README statement:
  - `solenoidalClosure` keeps `[IsFiniteMeasureOnCompacts ν]` and `[Fact (1 ≤ p)]`.
  - The Lipschitz headline keeps `1 < p`, `p ≠ ∞`, bounded, `IsConnected` and `IsLipschitzDomain E'`.
  - The Stokes declarations carry E's instances only.
  - `inner_gsqgKernelVelocity_eq_fourierInv` keeps `Fact (finrank ℝ F = 2)`, `0 < α` and `α < 1 / 2`.
  - `blasiusProfile_spec` keeps `0 < Uinf`, `0 < ν` and `ContDiff ℝ 3 f`.

  The one change is intended: the type of `blasiusProfile_spec` now ends with the divergence
  conjunct ∧ the Prandtl iff, and no wall clause.
  `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` and `TauCeti.SolenoidalW1p.toLpL_injective`
  elaborate at the pin. `ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv` was read
  in source at `TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedForm/Transport.lean:77`. Its
  module has no object file at the pin, and `Suggested.lean` does not import it, so I did not build
  it.
- **Dependency check** (the brief's command), complete output:

      depcheck: 33 roadmaps, 127 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. PDE was already a supplier, so the new PDE §3.1 citation
  adds no roadmap edge.
- **Citation resolver** (`roadmaps resolve` on the README): it reports no cross-roadmap citation
  and no Lean name found nowhere.
- **Package gate.** I ran it on a scratch copy holding README, Suggested.lean and metadata.toml.
  Every counter is 0 except `git=1` ("not a git repository"), which comes from the scratch copy.
  There are no `latex`, `tex`, `readme-ids-missing`, `statement-hygiene` or `round-labels` hits.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.2 `solenoidalClosure`, Lebesgue measure on ℝ^d | p = ∞ on the unit disc; p = 2 on Ω = ℝ^d; Ω = ∅ | 1_(r<1/2)x^⊥: jump 1/2 across r = 1/2, so distance ≥ 1/4 from continuous fields, hence outside the closure, which is the image of C_(0,σ). Ω = ℝ^d: the closure is `TauCeti.solenoidalLp E 2 volume` by `TauCeti.topologicalClosure_map_solenoidalSubmodule`. Ω = ∅: {0} = L^p_σ(∅) = C_(0,σ)(∅) | true with the split at p = ∞ | sentence and docstring |
| §1.2 closedness | p = 1, p = ∞; d = 1 | ∇φ ∈ L^∞ with compact support pairs continuously with L¹ and L^∞. d = 1: the zero extension has u′ = 0 on ℝ, so u = 0, and all spaces are {0} | true | wording |
| §1.1 quotient-map Check | f = cos(2πx/L) on ℝ × [a, b]; x ↦ x on [0, L) × [a, b] | cos factors through the channel. x ↦ x has a jump of L at x = L, so no continuous lift (excluded by the new wording) | true | wording |
| §1.2 first Check (restriction form) | unit disc: u = x^⊥; u = (1, 0) with φ = x₁ near the disc | x^⊥: div 0, u·n = 0, condition holds. (1, 0): ∫_disc u·∇φ = ∫_circle cos θ · cos θ = π ≠ 0, and u·n = cos θ | true | hypothesis made explicit |
| §1.2 fifth Check | ψ = 1 − \|x\|²; ψ = x₁ on the unit disc | u = −2x^⊥ is tangent and ψ = 0 on the circle; u = (0, 1) has u·n = sin θ, and ψ is not constant on the circle | true | wording |
| §2.3 first Check (Weyl) | identities; v = c ≠ 0 constant; v = (x₁, −x₂) | ∂₁(∂₁v₁ + ∂₂v₂) − ∂₂(∂₁v₂ − ∂₂v₁) = Δv₁ and ∂₂(∂₁v₁ + ∂₂v₂) + ∂₁(∂₁v₂ − ∂₂v₁) = Δv₂. c: harmonic and bounded, but does not tend to 0, so it is excluded by decay. (x₁, −x₂): div 0, curl 0, unbounded, so it is excluded by the bound outside a ball | true; both hypotheses used | argument and citations |
| §2.3 uniqueness remark | annulus, v = x^⊥/\|x\|² with Ψ = log\|x\| | ΔΨ = 0 in Ω; Ψ is constant on each circle (0 and log 2), with circulation 2π ≠ 0, so the data distinguish it | true | citation added |
| §2.4 route (transport) | d × d identity matrix; d = 1 | ‖I‖_op = 1, ‖I‖_HS = √d, so the constants 1 and √d are sharp. d = 1: V = {0}, A = 0 on {0} | true | clause added |
| §4.1 DEJ24 parameter | their α = 1 (Euler); α = 1/2 (SQG); their range [1/2, ∞) | a = 1 gives α = 0; a = 1/2 gives α = 1/2; a ≥ 1/2 gives α ≤ 1/2 | true | wording |
| §5.3 CEG26 (4.5) | one corner, diameter D = 3, c = 1 | inf σ/\|z − z_*\| > 1/A gives a ≥ \|z − z_*\|/A ≥ min{1, \|z − z_*\|}/A. Conversely min{1, δ} ≥ δ/3 for δ ≤ 3 | the two conditions are equivalent on bounded interfaces | wording |
| §7.3 headline after deletion | f(z) = z²; f(z) = z | z²: f(0) = f′(0) = 0, so the profile vanishes on the wall, but f‴ + ff″/2 = z² ≠ 0, so it is not a Prandtl solution. z: f′ ≡ 1, so U = U_∞ ≠ 0 on the wall; f‴ + ff″/2 = 0, so it solves Prandtl (uniform flow, V = 0) | both clauses independent; the wall clause stays as the second Check | conjunct removed |
| §7.3 docstring of IM26's printed form | z = y/√s, V = (zf′ − f)/√s | U_x = −zf″/(2s); V_y = zf″/s; sum zf″/(2s) ≠ 0 | as now stated | docstring |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | IncompressibleFluids §1.1 | yes, main | yes | weak divergence, solenoidal test fields |
| §1.2 | PDE §1.6 | yes, main | yes | Lipschitz domains, extension operator |
| §1.2 | GeometricMeasureTheory §6.2 | yes, main | yes | divergence theorem for compactly supported C¹ fields on bounded Lipschitz domains; the first Check now assumes a C¹ field on ℝ^d |
| §1.2 | EllipticSystemsAndElasticity §2.3, §3.1 | yes, main | yes | Bogovskiĭ, de Rham |
| §2.2 | IncompressibleFluids §6.1 | yes, main | yes | shear Check |
| §2.3 | PDE §3.1 | yes, main | yes | Weyl's lemma for locally integrable weakly harmonic functions; Liouville in every dimension |
| §2.3 | PDE §1.6, §4.2 | yes, main | yes | trace; Lax–Milgram |
| §2.3 | IncompressibleFluids §6.1, §6.2, §6.5 | yes, main | yes | unchanged |
| §2.4 | IncompressibleFluids §1.4, §2.2 | yes, main | yes | unchanged |
| §2.4 | EllipticSystemsAndElasticity §3.1, §10.1; PDE §1.2 | yes, main | yes | unchanged |
| §4.1 | IncompressibleFluids §6.1, §6.2; RieszPotentialTheory §1.2 | yes, main | yes | unchanged |

All 15 cited sections were confirmed on main (4d6027c) by their headings. §4.2, §5.3, §6.4 and §7.3
cite no other roadmap.

## For the maintainer

- **Lean name change.** No declaration was added, removed or renamed. The statement of
  `blasiusProfile_spec` lost its third conjunct (the wall values), which is now only a README Check.
  No other roadmap cites this package, so nothing downstream changes.
- **New library names in the README.** `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` and
  `ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv` are pinned Tau Ceti
  declarations, read at the pin.
- **Ownership.** No new construction was introduced. Weyl's lemma is cited from PDE §3.1 (on main),
  so no ownership question arises. Ownership against open pull requests was therefore not rechecked
  in this round. The design and package rounds checked it.
- **Suspicious text.** None found in either review.
