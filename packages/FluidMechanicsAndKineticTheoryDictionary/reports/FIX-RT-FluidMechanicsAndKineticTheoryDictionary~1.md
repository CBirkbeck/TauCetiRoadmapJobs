# FIX-RT-FluidMechanicsAndKineticTheoryDictionary~1: repair of red-team round 1 (passes a and b)

Six findings from two reviews; a/F01 and b/F03 are the same finding and are settled once. All five
settled findings are applied. Of the small corrections and format notes, sixteen are applied, one
pair (a/N01, b/N03) is not actionable in this package, and two (a/N02, b/N04) are disputed.
`Suggested.lean`, `metadata.toml`, `design/plan.json` and `additions.json` are unchanged. The README,
the unit `additions/reynolds-numbers.md` and `sources.toml` (new entry MW99) changed.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/F01, RT-FluidMechanicsAndKineticTheoryDictionary~1b/F03 (P2) — applied

Old: the third Check of §6.2 stopped after "mild ⇒ weak". New: it ends with the filed sentence "The
converse fails: a weak solution need not be Gaussian-bounded". The witness is the datum
`f₀ = e^(−norm v)` in `d = 3`: it lies in `L¹₂` with all moments finite, and §10.3's initial-value
property rules it out as a mild datum. Existence of a weak solution with this datum is recalled, not stated
here: MW99 Theorem 1.1 and Elmroth's moment bound, which MW99 recalls in Section 1.

Evidence. The sentence is true, so the filed rule that drops only false or empty Checks keeps it.
- MW99 Theorem 1.1, p. 470 (MW99 line 112): for every datum in `L¹₂(ℝ³)` there is a unique solution in
  `C([0, ∞); L¹₂)` that conserves mass, momentum and energy. The paper's hypotheses are hard potentials
  with Grad's cutoff, which "obviously holds for the elastic spheres" (MW99 lines 84–91).
- MW99 Section 1, p. 470 (lines 104–105) recalls Elmroth: moments that are bounded initially stay bounded
  uniformly in time.
- With `Λ(r) = πr/2` for the σ-kernel `r/4`, bounded third moments give the integrability of the
  definition.
- `∫(1 + norm(v)²) e^(−norm v) dv = 4π(2 + 24) = 104π` and the third moment is `4π·120`, both finite.
- `e^(−norm v) e^(β norm(v)²/2) → ∞` for every `β > 0`, so no mild solution has this datum
  (HardSphereDynamicsAndKineticLimits §10.3, "Initial value").

MW99 was fetched from Numdam, the published version, and recorded in `sources.toml` and the References.
The Scope section now says that this Cauchy theory is recalled and not stated, as it already said of
Arnold's theorem.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/F02 (P2) — applied

Old (`additions/reynolds-numbers.md`): Γ was "the line integral `∮_γ u·dx` round a closed curve γ
encircling its core". New: Γ is the total circulation of the vortex, the flux of its vorticity through a
cross-section of the whole vortex:
- planar: `∫_{ℝ²} ω dx`, equal to the limit of the circle integrals as `R → ∞`;
- in ℝ³: `∫_S ω·n dS` over a surface that every vortex line crosses once, such as a half-plane bounded
  by the axis of a ring;
- point vortex: the mass of `Γδ_c`.

The Lamb–Oseen Check now also tells the right definition from the wrong one.

Evidence: the unit's own Check gives `Γ(1 − e^(−r²/(4νt)))` round the circle of radius r, which is
`0.2212Γ` at `r = √(νt)` and `0.9817Γ` at `4√(νt)`, so the old definition does not fix a number. The new
definition gives `∫ (Γ/(4πνt)) e^(−norm(x)²/(4νt)) dx = Γ` at every time. Units: `Γ′ = (a²/b)Γ` holds in
both dimensions, because `curl u′ = b⁻¹ (curl u)(x/a, t/b)` and areas scale by `a²`. So the invariance
fact and the multiple `0.035205` are unchanged.

The three-dimensional clause uses `curl u`, so the unit's *Needs* line adds IncompressibleFluids §6.1.
That is a later section of the same supplier and closes no cycle: §6.1 does not need §4.5.

Pattern: §1.2 of this roadmap already computes the circle integral `Γ(1 − e^(−r²/(4νt)))`, "which tends
to Γ as r → ∞", and §1.7 uses Γ as the ring's total circulation. Both agree with the new definition. No
other place defines Γ by a fixed curve.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/F03 (P2) — applied

Old: last Check of §3.6, "for `u = 0` (or a shear, §3.4) … `φ_t = φ₀ + g B_t`". New: the formula is
stated for `u = 0` only. For a shear `(U(y), 0)` the Check gives `φ_t = φ₀ ∘ X(0, t, ·) + g B_t` and
`E‖Π_{≤N} φ_t‖² = ‖Π_{≤N}(φ₀ ∘ X(0, t, ·))‖² + t‖g‖² ≥ t‖g‖²`. The witness `U = sin y`, `φ₀ = sin x`
shows that the first term is not `‖φ₀‖²`.

Evidence: `X(0, t, (x, y)) = (x − t sin y, y)` gives `φ₀ ∘ X = sin(x − t sin y)`. By Jacobi–Anger this is
`Σ_n J_n(t) sin(x − ny)`, and the mode `(1, −n)` has norm at most 1 only for `n = 0`. So the projection
at `N = 1` has squared norm `J₀(t)²‖φ₀‖²`. At `t = 2.405`, the first zero of `J₀`, that value is 0, not
`‖φ₀‖²`. `g = sin y` is invariant under the shear flow. The first term is deterministic, so the cross term
has mean 0 and the Itô isometry of the section gives the identity. The conclusion of the Check is
unchanged: the expectation still tends to ∞.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/F01 (P2) — applied

Old: "Restriction to an open subset (keeping the boundary condition where the boundaries meet) … preserve
steady Euler flows". New: restriction to an open `Ω′ ⊆ Ω` preserves steady Euler flows when `∂Ω′` is
empty or `C¹` and `u·ν′ = 0` on all of `∂Ω′`. The examples are a union of components, and a region
bounded by streamlines such as a disc for a circular flow. On an arbitrary open subset the condition on
`∂Ω′ ∩ Ω` can fail (fourth Check). The isometries and the scaling stay in their own bullet.

Evidence: the reviewer's witness holds. `(e₁, 0)` on ℝ² has empty boundary. Its restriction to the
unit disc has `u·ν = cos θ`, and the fourth Check of §2.1 says it is not a steady Euler flow there; that
Check now names the restriction explicitly. Positive instance: `x^⊥` with `p = norm(x)²/2` on ℝ²
restricts to the disc with `u·ν′ = x^⊥·x = 0`. A shear restricted to a sub-channel has
`u·ν′ = U·0 + 0·(±1) = 0`.

Pattern: the other "restriction" facts are §3.3 (to a shorter time interval) and §6.2 (to `[0, T′)`).
Both restrict in time only, so no boundary appears.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/F02 (P2) — applied

Old (Conventions): "A flat torus is `𝕋 = ℝ^d/Λ` … with the Lebesgue measure of a fundamental domain", with
no owner cited. New: 𝕋 is `FlatTorus Λ` of HardSphereDynamicsAndKineticLimits §1.3, with its quotient
norm, Borel σ-algebra and measure of total mass the covolume (witness: 2 for `2ℤ × ℤ`, that section's own
Check). HardSphereDynamicsAndKineticLimits §1.3 is cited on the *Needs* line of §3.1. §§1.1–1.3 are cited
for the position spaces of §6.1, in its text and on its *Needs* line. The citations are also added to the
Dependencies of Layers 3 and 6, the HardSphereDynamicsAndKineticLimits boundary in Scope, the supplier
contract, and the Summary.

Evidence: `TauCetiRoadmap/HardSphereDynamicsAndKineticLimits/README.md` §1.3 on main defines `FlatTorus L`
for `L : Submodule ℤ E` with `[IsZLattice ℝ L]`, the quotient norm, the quotient Borel σ-algebra and the
image of Lebesgue measure on a fundamental domain. It proves that the total mass is
`ZLattice.covolume L`. Its `Suggested.lean` declares `FlatTorus` (line 101). This is the object of our
Conventions on the same `E = EuclideanSpace ℝ (Fin d)`, so no formula of §3.1 changes: `ℤ^d` gives mass 1,
and `|𝕋|⁻¹ Σ abs(f̂(ξ))² = ‖f‖²_{L²}` still holds. §3.2–3.6 reach the torus through §3.1. The section check
resolves both new citations.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/C01 (small correction) — applied

§1.1, last Check: "a radial field here" → "a planar radial field here". A sentence is added: in space, a
radial field need not be a gradient; `(0, 0, x₁² + x₂²)` has curl `−2r e_θ` (§1.3).

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/C02, RT-FluidMechanicsAndKineticTheoryDictionary~1b/C02 (small correction) — applied

§3.2 Check: "HardSphereDynamicsAndKineticLimits §3.4's transport sign" → the item "Transport sign" of its
Conventions and its §8.1 (`W(t) = W⁰ ∘ T_{−t}`), for the free flow of its §3.4. The *Needs* line,
the Dependencies paragraph and the supplier contract now cite §§3.4 and 8.1.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/C03 (small correction) — applied

§2.3: "the denominator being at least `1 − ε`" → `cosh y + ε cos x ≥ cosh y − ε ≥ (1 − ε) cosh y`, so
`abs(u_ε) ≤ (1 + ε)/(1 − ε)`. At `ε = 1/2` the bound is 3. At `(π/2, 0)`, `abs(u) = 1/2`, and
`abs(u) → 1` as `abs(y) → ∞`.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/C04 (small correction) — applied

§5.1: "jointly smooth in (s, x) and piecewise C¹ in s" → continuous in `(s, x)` and smooth in `(s, x)` on
each `[s_{i−1}, s_i] × M` of a finite subdivision, so that the concatenation of two paths, used for the
triangle inequality, is a path. This corrects the filed wording (see `## Filed text`).

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/N01, RT-FluidMechanicsAndKineticTheoryDictionary~1b/N03 (format note) — not actionable in this package: the *Needs* lines must keep the title form of the three added units until the port

The package's section check never applies the package's own supplier additions; it writes only the
README onto main. A *Needs* line that cites `IncompressibleFluids §4.5` or
`HardSphereDynamicsAndKineticLimits §§9.7 and 10.6` therefore comes out UNRESOLVED and blocks. The title
form `<Supplier> Layer N (its section on …)` clears that check, and the Dependencies paragraphs, the Scope
and the contracts keep the ids that the additions check requires. The port applies the units and can
switch the *Needs* lines to the ids. The DifferentialGeometry half of a/N01 is applied under
b/C06 below.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/N02 (format note) — disputed

A label would come from the running sequence S1–E24, and IncompressibleFluids' Conventions paragraph
"Labels" lists W12–W15 for Layer 4. A label "W16" would clash with the sequence, since 16 is M16 in
Layer 5. That paragraph is an old line, which an addition may not change. The same paragraph says
consumers cite "either form", so the section number alone is enough. The unit keeps its unlabelled
heading.

## RT-FluidMechanicsAndKineticTheoryDictionary~1a/N03, RT-FluidMechanicsAndKineticTheoryDictionary~1b/N02 (format note) — applied

"gains with this roadmap" (Summary, twice) and "written with this roadmap" (Scope, twice; contracts,
twice) are removed. The sentences now say what the supplier sections are and where they stand, for
example "§4.5 stands at the end of IncompressibleFluids Layer 4".

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C01 (small correction) — applied

§4.2: "the reflections of the horizontal variables" → "… that preserve Λ". Witness: for
`Λ = ℤ(1, 0) + ℤ(0.3, 1)`, the reflection `x₁ ↦ −x₁` maps `(0.3, 1)` to `(−0.3, 1) = −0.6·(1, 0) + (0.3, 1)`,
which is not in Λ.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C03 (small correction) — applied

§4.2: the period cell `[0, H]^(d−1)` is now attributed to CM25 (CM25 line 47). OttoSeis2011 takes a cell
of arbitrary size (OttoSeis2011 lines 60 and 138–140). §4.3's "the papers' case is `C = [0, H]²`" →
"CM25's case is …, OttoSeis2011's a square of arbitrary side".

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C04 (small correction) — applied

§2.1: the locator "EHSX26, Sections 1.1–1.2, (1.1)–(1.4), pp. 2–3" moved from the velocity–pressure
definition to the planar stream-function paragraph. EHSX26 lines 45–82 contain the vorticity
equation, `{ψ, Δψ} = 0` and `Δψ = F(ψ)`, and no pair `(u, p)`. The velocity–pressure definition now rests
on IncompressibleFluids §6.1 (classical Euler solutions with no time dependence) and
FluidInterfacesAndBoundaryLayersDictionary §1.2, both already on its *Needs* line.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C05 (small correction) — applied

§2.4: the equivalent stream-function form now carries its hypothesis: `r a_k(r)` must be locally
integrable on the radii met by `U_k`. The non-example `a(r) = abs(r − 1)⁻¹` on `1/2 < norm(x) < 2` has
no stream function in `W^(1,1)_loc`. A sentence is added saying that the section's notion contains the
source's and is strictly wider (third Check). Check of the form: for `a = (1 − r²)₊`, `A(r) = r²/2 − r⁴/4`
and `∇^⊥A(norm x) = A′(r) x^⊥/r = (1 − r²)x^⊥`.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C06 (small correction) — applied

The *Needs* lines and Dependencies of §3.2 ("DifferentialGeometry Layers 3 and 12") and §5.1
("DifferentialGeometry Layer 12") now cite `DifferentialGeometry §§3.5, 12.3 and 12.4` and
`DifferentialGeometry §§12.3 and 12.4`, the bold item labels of that README. The section check resolves
them (0 findings).

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C07 (small correction) — applied

§3.2, second Check: one sentence added. `TauCeti.timeDependentFlowOf u s t x` takes the initial time
first, so `X(s, t, x)` is `TauCeti.timeDependentFlowOf u t s x`. Witness:
`TauCeti.timeDependentFlowOf c t 0 x = x − tc` for a constant field c on ℝ^d. The definition at the pin is
`Geometry/Manifold/Flow/TimeDependent.lean:182`, "the value at time `t` of the maximal integral curve of
`X` passing through `x` at time `s`". The same order is noted in the Tau Ceti contract.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C08 (small correction) — applied

§3.2, fourth Check: "the Gelfand-triple identity behind IncompressibleFluids §4.1" →
`TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`
(`Analysis/Sobolev/WeakDeriv/GelfandTriple.lean:366`, in namespace `TauCeti`), applied with
`H¹ ⊂ L² ⊂ H⁻¹`. The Check adds the reason the theorem applies: `uθ ∈ L²` gives `∂_tθ ∈ L²(0, T; H⁻¹)`.

The declaration is added to the *Needs* line and to the Tau Ceti contracts. IncompressibleFluids §4.1
leaves §3.2's *Needs* line and Dependencies, because nothing else in §3.2 uses it. §3.3 still cites it.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/C09 (small correction) — applied

§3.3: the scaling now carries the force. With `f_λ(x, t) = λ³f(λx, λ²t)`, solutions on `[0, T) × ℝ^d/Λ`
map to solutions on `[0, λ⁻²T) × ℝ^d/(λ⁻¹Λ)`, and each term of the momentum equation gains `λ³`. The
energy inequality is preserved too: each of its terms gains `λ^(2−d)`.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/N01 (format note) — applied

One sentence now heads the References: locators, pages included, are to the arXiv versions named. The
exceptions are Arnold1966 and MW99, cited by journal pages, and OttoSeis2011, cited by section and
equation. JS24 keeps no venue. Its arXiv v2 PDF carries a Duke University Press notice, but the
published version was not consulted, so no venue is asserted.

## RT-FluidMechanicsAndKineticTheoryDictionary~1b/N04 (format note) — disputed

The note itself says the hypothesis "may stay". `0 ≤ ε` is the filed range `ε ∈ [0, 1)` of the
Kelvin–Stuart function and the README's range, and README and Lean agree. The statement is also true for
`−1 < ε < 0` (`ε = −1/2` at the origin: both sides −3). Widening it would widen the filed
definition, which no finding asks for. `Suggested.lean` is unchanged.

## Checks

- **Elaboration** (`lake env lean packages/FluidMechanicsAndKineticTheoryDictionary/Suggested.lean`, from
  the content checkout; the file is unchanged): exit 0, 4.7 s. The output has exactly four warnings,
  "declaration uses `sorry`", at lines 51, 69, 109 and 128 (the four headline theorems), and no error.
- **Signatures**: a scratch copy with `#check @name` for all nine declarations was elaborated. Each
  elaborated type equals its README statement:
  - `axisymmetricBiotSavartKernel_eq_legendre` has `√(4 + s) − 2/√(4 + s) = 2/k − k` for `k = 2/√(4 + s)`;
  - `neg_laplacian_kelvinStuart` carries `0 ≤ ε`, `ε < 1`, every point;
  - `abs_pairingKernel_le` carries a measurable B, a differentiable φ, `LipschitzWith M (fderiv ℝ φ)`,
    `v ≠ w` and Λ finite;
  - `sum_fderiv_landauKernel` carries `z ≠ 0` and α differentiable at `‖z‖`.

  No binder is lost, and nothing changed.
- **Dependency check**: `depcheck: 108 roadmaps, 494 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:`
  line.
- **Section check**:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
      sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Worker checks**, run locally with the worker's python: `depgraph.sign_problems` gives 0, and
  `additions.package_problems` gives 0.
- **Full gate on a scratch copy** of README, `Suggested.lean` and `metadata.toml`: every check is 0
  except `git=1` ("not a git repository"), which comes from the scratch copy. The note says the section
  check is unavailable in a scratch tree; it was run separately above.

No gate failures were listed in the brief.

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.1 restriction fact | `(e₁, 0)` from ℝ² to the unit disc; `x^⊥`, `p = norm(x)²/2`, to the disc; shear to `{1/4 < y < 3/4}`; union of components | `u·ν′ = cos θ` (hypothesis fails, excluded); `u·ν′ = 0`, `(u·∇)u = −x = −∇p`; `u·ν′ = 0`; `∂Ω′` open and closed in `∂Ω`, same normal | true | b/F01 |
| §1.1 radial Check | `(0, 0, r²)` | curl `(2x₂, −2x₁, 0) = −2r e_θ ≠ 0` | true | a/C01 |
| §2.3 bound | `ε = 1/2` at `(π, 0)`, `(π/2, 0)`, `y → ∞` | denominator `1/2 = (1 − ε)cosh 0`; `abs(u) = 0`, `1/2`, `→ 1`; bound 3 | true | a/C03 |
| §2.4 equivalent form | `a = (1 − r²)₊`; `a = abs(r − 1)⁻¹` on `1/2 < r < 2` | `A = r²/2 − r⁴/4`, `∇^⊥A = (1 − r²)x^⊥`; `∫ r/abs(r − 1) dr = ∞` | true with the hypothesis | b/C05 |
| §3.2 flow order | constant c | `timeDependentFlowOf c t 0 x = x + (0 − t)c = x − tc`; wrong order gives `x + tc` | true | b/C07 |
| §3.2 energy identity | `θ ∈ L^∞ ∩ L²H¹`, `u ∈ L²` | `uθ ∈ L²L²`, `div(uθ), κΔθ ∈ L²H⁻¹` | hypotheses of the Tau Ceti theorem met | b/C08 |
| §3.3 forced scaling | `λ = 2` | `∂_t u_λ`, `(u_λ·∇)u_λ`, `∇p_λ`, `νΔu_λ`, `f_λ` each ×8; energy terms each `×λ^(2−d)` | true | b/C09 |
| §3.6 last Check | `u = 0`; `U = sin y`, `φ₀ = sin x` at `t = 0`, `2.405` | `‖φ₀‖² + t‖g‖²`; `J₀(0)² = 1`, `J₀(2.405)² ≈ 0`; lower bound `t‖g‖²` | true | a/F03 |
| §4.2 reflections | `Λ = ℤ(1,0) + ℤ(0.3,1)`; `Λ = ℤ²` | `(−0.3, 1)` has coefficient −0.6 (not in Λ); `ℤ²` preserved | true | b/C01 |
| §5.1 paths | concatenation of two rotation paths of the circle | continuous at the junction, smooth on each half; length additive | true | a/C04 |
| §6.2 converse | `d = 3`, `f₀ = e^(−norm v)` | `∫(1 + norm(v)²)f₀ = 104π`; third moment `480π`; `f₀ e^(β norm(v)²/2) → ∞`; `Λ = πr/2` | true (existence recalled) | a/F01, b/F03 |
| IncompressibleFluids §4.5 Γ | Lamb–Oseen; point vortex `ΓK₂`; change of units | `∫ω = Γ`; circle `√(νt)`: `0.2212Γ`; circle integral Γ; `Γ′ = (a²/b)Γ` in 2D and 3D | true | a/F02 |
| Conventions, flat torus | `2ℤ × ℤ`; `ℤ^d` | covolume 2; 1; Parseval unchanged | true | b/F02 |

## New supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 3.1 | HardSphereDynamicsAndKineticLimits §1.3 | yes, main | yes: `FlatTorus L`, quotient norm, Borel σ-algebra, measure, total mass the covolume | b/F02 |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3 | yes, main | yes: flat position spaces ℝ^d and flat tori with their measures | b/F02 |
| 3.2 | HardSphereDynamicsAndKineticLimits §8.1 (and Conventions "Transport sign") | yes, main | yes: `W(t) = W⁰ ∘ T_{−t}`, witness `W⁰(x − tv, v)` | a/C02, b/C02 |
| 3.2 | DifferentialGeometry §§3.5, 12.3 and 12.4 | yes, main (bold items) | yes: time-dependent flows, divergence, volume | b/C06 |
| 5.1 | DifferentialGeometry §§12.3 and 12.4 | yes, main | yes: divergence, volume and `d(ι_X dV) = (div X) dV` | b/C06 |
| IncompressibleFluids §4.5 (unit) | IncompressibleFluids §6.1 | yes, main | yes: vorticity `curl u` in ℝ³ | a/F02 |

## For the maintainer

- No name that other roadmaps cite changed. No Lean declaration changed.
- The unit `additions/reynolds-numbers.md` now needs IncompressibleFluids §6.1 as well as §4.3. This is a
  forward need inside that supplier, with no cycle.
- The first "question for the author" of pass b asks whether §10.6 needs a declaration in
  HardSphereDynamicsAndKineticLimits' `Suggested.lean`. That file declares only the objects of its
  headline theorems: §§9.1, 2.2 and 8.1, for instance, have no declaration. A unit with no Lean file
  follows that practice.
- The second question asks whether a flat torus carries the manifold structure that
  `TauCeti.SquareChartPartition` needs. This review round did not settle it. The second fact of §3.4 is
  unchanged.
- Ownership: no new construction is stated. The flat torus is now cited to its owner on main. Open pull
  requests were searched only through the brief's tools, for the flat torus and the transport sign; no
  second owner was found.
- New source MW99 (Numdam, open repository, certified), recorded in `sources.toml` with
  `cited_for = ["6.2"]`.

## Beyond the filed text

- §6.2: the witness `e^(−norm v)` and the recalled Cauchy theory (MW99 Theorem 1.1, Elmroth's bound)
  that make the filed converse sentence a checked statement.
- §2.1: the restriction fact with its corrected hypothesis.
- §2.4: the integrability hypothesis of the equivalent form, with a non-example, and the comparison
  with the source's notion.
- §3.2:
  - the order of the arguments of `TauCeti.timeDependentFlowOf`;
  - the Gelfand-triple declaration;
  - HardSphereDynamicsAndKineticLimits §8.1 cited for the transport sign.
- §3.3: the forced scaling.
- §3.6: the shear clause with its Bessel witness.
- §4.2: reflections restricted to those that preserve Λ.
- Conventions, §3.1, §6.1: HardSphereDynamicsAndKineticLimits §§1.1–1.3 cited for flat tori and
  position spaces. These are additions to the filed "Builds on" list, which named that roadmap's §§2.1,
  2.2, 3.4, 9.1, 10.2 and 10.3.
- References: one sentence on locators, and the entry MW99.

## Doubts about the filed text

- Layer 4, "L² distance": the filed "piecewise C¹ path …, jointly smooth in (s, x)" names two incompatible
  regularities. It is corrected after a/C04 (see the table).
- Layer 5, "Boltzmann equation", Check 3: the filed converse sentence needs an existence theorem. It is
  carried with that theorem recalled from MW99, not stated.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Layer 5 "Boltzmann equation", Check 3 | §6.2, third Check | same: carried whole, its last sentence ("The converse fails: a weak solution need not be Gaussian-bounded") now included with a witness (a/F01, b/F03) |
| Layer 2 "Steady Euler flow" | §2.1 | same: definition and filed Checks unchanged; the restriction fact (beyond the filed text) corrected (b/F01); the locator moved to the stream-function form (b/C04) |
| Layer 2 "Locally radial flow" | §2.4 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~1b/C05. Filed "Equivalently, on each U_k the stream function is radial about c_k" → "When each `r a_k(r)` is locally integrable on the radii met by `U_k`, … equivalently … a stream function radial about `c_k`" |
| Layer 4 "L² distance on the volume-preserving diffeomorphism group" | §5.1 | corrected: RT-FluidMechanicsAndKineticTheoryDictionary~1a/C04. Filed "piecewise C¹ path …, jointly smooth in (s, x)" → "continuous in `(s, x)` and smooth in `(s, x)` on each piece of a finite subdivision" |
| Layer 3 "Rayleigh–Bénard convection" | §4.2 | reworded: the papers' case keeps the period cell `[0, H]²`, now attributed to CM25, OttoSeis2011's cell being arbitrary (b/C03) |
| Layer 3 "Long-time horizontal average" | §4.3 | reworded: "The papers' case is C = [0, H]²" carried as CM25's case, beside OttoSeis2011's arbitrary square (b/C03) |
| Layer 3 "Batchelor spectrum" | §3.6 | same: filed Checks 1–2 unchanged; the package's own last Check corrected for shears (a/F03) |
| "Builds on": IncompressibleFluids "Reynolds number unit planned after §4.3"; Layer 1 "Kelvin–Saffman vortex-ring speed", Check 3 | IncompressibleFluids §4.5 (unit), §1.7 | same: the unit's Γ is now the total circulation (a/F02); `Re = Γ/ν` of §1.7 unchanged |
| Layer 1 "Axisymmetric flow" | §1.1 | same: only the package's own last Check is restricted to the plane (a/C01) |
| Layer 2 "Kelvin–Stuart vortex" | §2.3 | same: only the reason for boundedness, beyond the filed text, is corrected (a/C03) |
