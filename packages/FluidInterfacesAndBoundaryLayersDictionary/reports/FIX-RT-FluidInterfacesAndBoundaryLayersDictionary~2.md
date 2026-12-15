# Repair report: FIX-RT-FluidInterfacesAndBoundaryLayersDictionary~2

Reviews: `RT-FluidInterfacesAndBoundaryLayersDictionary~2a` (accepted; one small correction, three
format notes) and `RT-FluidInterfacesAndBoundaryLayersDictionary~2b` (accepted; three small
corrections, three format notes), both of head ad60d3f. Neither raises a numbered finding. Three
pairs of items overlap and are settled once each: ~2a/C01 = ~2b/N02, ~2a/N02 = ~2b/C02 and
~2a/N03 = ~2b/C01. Every item is applied; none is disputed.

Files changed: `packages/FluidInterfacesAndBoundaryLayersDictionary/README.md` and
`packages/FluidInterfacesAndBoundaryLayersDictionary/Suggested.lean`. Unchanged: `metadata.toml`,
`sources.toml`, `design/plan.json` (its `gaps` list is still empty) and `additions.json` (still
`{"additions": []}`). The package adds nothing to any supplier.

## RT-FluidInterfacesAndBoundaryLayersDictionary~2a/C01, RT-FluidInterfacesAndBoundaryLayersDictionary~2b/N02 (small correction) — applied

§2.1, invariance bullet: "map solutions on U to solutions on the image of U" → "… with the force
moved in the same way as the velocity (a rotation R sends v, p and f to R v(t, R⁻¹x), p(t, R⁻¹x)
and R f(t, R⁻¹x))". Galilean Check: "is again a solution" → "… with the force f(t, x − ct)", plus a
fixed-force counterexample.

Evidence: the substitution x ↦ x − ct sends ∂_t v + (v·∇)v at (t, x − ct) to ∂_t v′ + (v′·∇)v′
for v′ = v(t, x − ct) + c. The weak form transforms the same way: the c ⊗ c and c ⊗ v terms
integrate to 0 because div v = 0, and the v ⊗ c term cancels the transport term of ∂_t.
The review's witness f = x₁e₁ fails only for the pair with the old pressure. Its force
difference c₁t e₁ = ∇(c₁t x₁) is a gradient, so a changed pressure absorbs it. The Check therefore
uses a curl witness: v = (t x₂², 0), p = 0 solves with f = x₂²e₁. Its image for c = e₂ solves with
(x₂ − t)²e₁ (computed: (x₂ − t)² − 2t(x₂ − t) + 2t(x₂ − t)). The two forces differ by
t(t − 2x₂)e₁, whose curl is 2t, so no pressure helps.

Pattern: the same §2.1 omits the force in two more places, both repaired. The stationary
definition now asks f independent of t as well: otherwise v = 0, p = x₁ and f = (1 + t)e₁ meet
"v, p independent of t" without satisfying the spatial identities. The shear/sheet Check now says
"with f = 0". §5.1's Galilean Check and invariance bullet carry only constant gravity, which these
maps leave unchanged, so they need no change.

## RT-FluidInterfacesAndBoundaryLayersDictionary~2a/N01 (format note) — applied

§6.4, first Check: "The laminar flow with flat surface is a solitary wave: −Ψ_S″ = ω, and
Ψ_S(0) = 0 makes the surface a streamline" → "The laminar flow with flat surface is a solitary
wave. For constant vorticity ω, in DdPMW26's coordinates, −Ψ_S″ = ω, and Ψ_S(0) = 0 makes the
surface a streamline."

Evidence: the section puts the surface at d with Ψ_S(d) = 0, while Ψ_S(x₂) = −cx₂ − ωx₂²/2 is
written in DdPMW26's coordinates with the surface at 0. Recomputed: Ψ_S(0) = 0, −Ψ_S″ = ω. In the
section's coordinates Y = x₂ + d gives Ψ_S(d) = 0 and m = ωd²/2 − cd, which is ω/2 − 1 at
c = d = 1, as the second Check says.

## RT-FluidInterfacesAndBoundaryLayersDictionary~2a/N02, RT-FluidInterfacesAndBoundaryLayersDictionary~2b/C02 (small correction) — applied

§6.1, second Check: "For a shear (U(Y), 0) with U continuous and nowhere zero" → "For a shear
(U(Y), 0) with U of class C¹ and nowhere zero".

Evidence: the section's standing ψ ∈ C² with ψ_Y = U makes U of class C¹, and γ = −U′ ∘ Y(ψ)
needs U′. U = 1 + Y² on (−1, 1) gives ψ = Y + Y³/3, strictly increasing, with −Δψ = −2Y = γ(ψ).
U = 1 + |Y| is continuous and nowhere zero, but ψ = Y + Y|Y|/2 is not C², so the old wording
admitted it.

Pattern: no other Check of Layer 6 differentiates a profile assumed only continuous.

## RT-FluidInterfacesAndBoundaryLayersDictionary~2a/N03, RT-FluidInterfacesAndBoundaryLayersDictionary~2b/C01 (small correction) — applied

`solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain`: the hypothesis `hconn : IsConnected (Ω :
Set E)` is removed. README §1.2 headline, Summary item 1 and both docstrings now say "bounded
Lipschitz domain". The route first splits Ω into its components and then applies the connected
argument to each.

Evidence, checked against the pinned `Set.IsLipschitzChart` (TauCeti
`Analysis/Sobolev/LipschitzDomain/Basic.lean`, line 204): inside the chart cylinder, Ω is the
region above a Lipschitz graph. After `Set.IsLipschitzChartWith.exists_mono_radii_two_mul_lt`
shrinks the cylinder until the graph stays inside it, that region is connected. So each frontier
point lies in the closure of exactly one component. The frontier of a bounded Ω is compact and
every component's frontier lies in it, so there are finitely many components. Their closures are
pairwise disjoint, and each component is a Lipschitz domain with Ω's charts. With a cutoff equal to
1 near one closure and 0 near the others, ∫_(K_i) u·∇φ = ∫_Ω u·∇(χ_iφ), so the no-penetration
condition splits. The solenoidal test fields split as well, and both spaces are direct sums over
the components.

Pattern: §2.4's sentence "L^∞_σ(Ω) ∩ L²_σ(Ω) … on bounded connected Lipschitz domains is L^∞_σ(Ω)
by §1.2" now reads "bounded Lipschitz domains", since it rests on this headline. These statements
keep connectedness: §1.2's density bullet and §2.4's EllipticSystemsAndElasticity bullet (their
suppliers state the connected case) and §2.3's uniqueness remark (its setting is connected).

## RT-FluidInterfacesAndBoundaryLayersDictionary~2b/C03 (small correction) — applied

`inner_gsqgKernelVelocity_eq_fourierInv`: `(hα₀ : 0 < α)` → `(hα₀ : 0 ≤ α)`. README Summary item 3,
the §4.1 headline bullet, the module docstring and the theorem docstring now say 0 ≤ α < 1/2.
The route now covers α = 0, which RieszPotentialTheory §1.2 excludes (s = n), by letting α → 0⁺
under dominated convergence.

Evidence at α = 0: `gsqgConstant 0` = 4⁰Γ(1)/(2πΓ(1)) = 1/(2π), so the kernel law is K₂ ⋆ θ. The
transform of K₂ = J∇((2π)⁻¹log|x|) is J(2πiξ)(−1/(4π²|ξ|²)) = −iJξ/(2π|ξ|²), and the Lean symbol
at α = 0 is −2πi⟨Jξ, w⟩(2π|ξ|)^(−2), the same function. The Fourier integrand is integrable,
since |ξ|⁻¹ is integrable near 0 in the plane. Junk values: `‖0‖ ^ (-2 : ℝ) = 0` (Mathlib
`Real.zero_rpow`) on a null set. The limit route: for α ≤ 1/4 the integrands are dominated by
C|θ(y)|(1 + |x − y|^(−3/2)) and C(1 + |ξ|^(−1))|θ̂(ξ)|. Pointwise limits hold off x and off 0,
and C_α → C₀. `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` (Mathlib
`MeasureTheory/Integral/DominatedConvergence.lean`, line 68) is added to the §4.1 *Needs:* line
and to "From Mathlib".

## RT-FluidInterfacesAndBoundaryLayersDictionary~2b/N01 (format note) — applied

§2.3, the bullet "On ℝ², K₂ ⋆ w is a velocity of w, with no data" now carries its route.
IncompressibleFluids §6.2 gives a bounded solenoidal field with vorticity w. Decay follows from
|K₂ ⋆ w(x)| ≤ r‖w‖_∞ + (2πr)⁻¹∫_(B_R(x)) |w| + ‖w‖₁/(2πR) for 0 < r < R, with
∫_(B_R(x)) |w| → 0.

Evidence: |K₂(z)| = 1/(2π|z|), and the three pieces |z| < r, r ≤ |z| < R and |z| ≥ R give the
three terms (∫_(B_r) (2π|z|)⁻¹ dz = r). IncompressibleFluids §6.2 on main states boundedness,
solenoidality and vorticity for ω ∈ L¹ ∩ L^∞, not decay. Witness: w = 1_(B(0,1)) has
|K₂ ⋆ w(x)| = 1/(2|x|) for |x| ≥ 1; at |x| = 100 with R = 50 the bound is r + 0.01 against
0.005.

## RT-FluidInterfacesAndBoundaryLayersDictionary~2b/N03 (format note) — applied

§6.2, second Check: "For a flow with a vorticity function, p + |∇ψ|²/2 + gY + Γ(ψ) is constant on
D" → "For a flow with a vorticity function on a connected D, … is constant on D".

Evidence: for a given pressure the gradient of the bracket vanishes, so the bracket is constant on
each component. On D = ℝ × ((0, 1) ∪ (2, 3)), ψ = Y and p = −gY + c_i on the i-th strip solve the
equations, and the bracket is c_i + 1/2, different on the two strips when c₁ ≠ c₂.

Pattern: §5.1's Bernoulli Check already says "on connected Ω(t)". §6.1's third Check defines p
by the formula, so it needs no hypothesis.

## For the human reviewers (both reviews)

Those sections list questions for the humans who approve: scope, the uncertified AG13 and
sources read through OCR. No change was made because of them.

## Checks run

- Elaboration: `lake env lean packages/FluidInterfacesAndBoundaryLayersDictionary/Suggested.lean`
  from the content checkout. Output: five warnings `declaration uses 'sorry'` (lines 89, 138, 151,
  184, 231), no error.
- Signatures: a scratch copy of `Suggested.lean` with `#check @…` for all 14 declarations
  elaborates without error. Against the supplied elaborated types, only the two intended
  changes appear. `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` lost
  `IsConnected ↑Ω →` and keeps `1 < p`, `p ≠ ∞`, `Bornology.IsBounded ↑Ω`,
  `(↑Ω).IsLipschitzDomain E'` and `[Fact (1 ≤ p)]`. `inner_gsqgKernelVelocity_eq_fourierInv` now
  has `0 ≤ α →` and keeps `[Fact (Module.finrank ℝ F = 2)]` and the orientation. No section
  binder was lost.
- Dependency check, complete output:

  ```
  depcheck: 33 roadmaps, 127 edges, 0 problem(s)
  ```

  No UPWARD, no CYCLE line.
- Full gate on a scratch copy of the three package files: `set_option=0 blob=0 latex=0 tex=0
  prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0
  lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0
  git=1 source-material=0`. The `git` failure ("not a git repository") is an artefact of the
  scratch copy.
- No source was fetched; `needs-references.toml` was not written.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.1 invariance, rotation | R = rotation by π/2, v = (t x₂², 0), p = 0, f = x₂²e₁ | v′ = (0, t x₁²), div v′ = 0, ∂_tv′ + (v′·∇)v′ = (0, x₁²) = R f(R⁻¹x) | holds with the moved force | bullet names the force |
| §2.1 Galilean Check | same solution, c = e₂ | image force (x₂ − t)²e₁; difference t(t − 2x₂)e₁, curl 2t | fails for the fixed force; ~2a's x₁e₁ differs by a gradient | Check names f(t, x − ct) and the witness |
| §2.1 stationary definition | v = 0, p = x₁, f = (1 + t)e₁ | ∇p = e₁ ≠ (1 + t)e₁ for t ≠ 0 | needs f independent of t | f added |
| §2.1 shear/sheet Check | (U(x₂), 0), p = const | div(v ⊗ v) = (∂₁U², 0) = 0, ∂_tv = 0 | solves with f = 0 only | "with f = 0" |
| §1.2 headline without connectedness | B(0, 1) ∪ B(3e₁, 1); d = 1, (0, 1) ∪ (2, 3); Ω = ∅; tangent discs B(0, 1) ∪ B(2e₁, 1) | discs: closures 1 apart, cutoff 1 on B(0, 6/5), 0 off B(0, 9/5); d = 1: on each interval ∫uφ′ = 0 forces u = c with c(φ(b) − φ(a)) = 0, so both sides {0}; ∅: both trivial; tangent discs not Lipschitz at (1, 0) | true on every bounded Lipschitz domain | `hconn` dropped |
| §4.1 kernel headline at α = 0 | C₀; symbol; θ = 1_(B(0,1)) for the kernel side | C₀ = 1/(2π); −2πiJξ(2π\|ξ\|)^(−2) = −iJξ/(2π\|ξ\|²) = transform of K₂; kernel side \|u(x)\| = 1/(2\|x\|) outside the disc | true | `0 ≤ α` |
| §4.1 dominated convergence | α ∈ [0, 1/4] | \|x − y\|^(−1−2α) ≤ \|x − y\|^(−3/2) for \|x − y\| ≤ 1 and ≤ 1 beyond; \|ξ\|^(−1+2α) ≤ \|ξ\|^(−1) for \|ξ\| ≤ 1 and ≤ \|ξ\|^(−1/2) ≤ 1 beyond | dominating functions integrable | route added |
| §2.3 decay of K₂ ⋆ w | w = 1_(B(0,1)), \|x\| = 100, R = 50 | actual 1/200; bound r + 0 + 1/100 | bound holds, tends to 0 | route added |
| §6.1 shear Check | U = 1 + Y²; U = 1 + \|Y\| | ψ = Y + Y³/3, γ(ψ) = −2Y; second: ψ ∉ C² | C¹ needed | "of class C¹" |
| §6.2 Bernoulli Check | two strips, p = −gY + c_i | bracket c_i + 1/2 | constant on each component only | "on a connected D" |
| §6.4 first Check | Ψ_S(x₂) = −cx₂ − ωx₂²/2, c = d = 1 | Ψ_S(0) = 0, −Ψ_S″ = ω; section coordinates: Ψ_S(d) = 0, m = ω/2 − 1 | coordinates were DdPMW26's | named |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | PDE §1.6 | yes, main | yes | Lipschitz predicate `Set.IsLipschitzDomain` and extension operator; the component split uses only the chart |
| §1.2 | EllipticSystemsAndElasticity §2.3 | yes, main | yes | Bogovskiĭ's operator on bounded connected Lipschitz domains, now applied to each component |
| §1.2 | EllipticSystemsAndElasticity §3.1 | yes, main | yes | de Rham's theorem, connected case, applied to each component |
| §2.1 | IncompressibleFluids Conventions and §1.1 | yes, main | yes | the equations there carry a force f, so the first Check keeps the same force |
| §2.3 | IncompressibleFluids §6.2 | yes, main | yes | bounded, solenoidal, vorticity ω for ω ∈ L¹ ∩ L^∞; decay is derived in the bullet |
| §4.1 | RieszPotentialTheory §1.2 | yes, main | yes | 0 < α < n with Mathlib's transform; the case s = n (α = 0 here) is outside it and is reached by dominated convergence |

## For the maintainer

- No Lean name changed. `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` has one hypothesis
  fewer, and `inner_gsqgKernelVelocity_eq_fourierInv` has a weaker one (`0 ≤ α`). No roadmap on
  main cites either.
- No new object and no new supplier: ownership is unchanged, and against open pull requests it was
  not checked again.
- The README's section ids, layer ids and section tags are untouched.
