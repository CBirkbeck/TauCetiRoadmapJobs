<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35772#issuecomment-7764353475 -->
Red team round 1 pass a (claude) of acab4b3

Verdict: needs_changes

**Source independence:** 10 passages compared with 10 sources, none shared; largest share AKU26, 14 of 73 locators; contents compared with AKU26: independent.

**Research link:** the README's Downstream consumers and its sources: the vocabulary states Angelopoulos–Kehle–Unger (2026) on extremal Reissner–Nordström, Chen–Klainerman (2026) and Hintz (2026) on event horizons, Hintz (2018) and Hintz–Vasy (2018) on Kerr–(Newman–)de Sitter stability, Rodnianski–Shlapentokh-Rothman (2023) and An (2025) on naked singularities, Luk (2018) and Sbierski (2026) on weak null singularities.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The classes C^(0,1)_loc and C^(1,1)_loc that §6.2 defines and the Scope section claims as owned here are SemiRiemannianFoundations §2.3's Hölder classes with α = 1

   An implementer of §6.2 would build a second predicate for locally Lipschitz metrics beside the one
   the supplier already plans, and the Scope sentence "No other roadmap defines any of these" is false
   for this item. SemiRiemannianFoundations §2.3 ("Hölder classes") defines `C^{k,α}_loc` for metrics
   of any signature for every `0 < α ≤ 1`, proves that the class does not depend on the chart, and
   says that `C^{1,1}_loc` supplies its own §2.4 and §3.4; its Conventions fix "C^{1,1} means C¹ with
   locally Lipschitz first chart derivatives". The two definitions at the head of §6.2 (lines
   1201–1203) are the cases (k, α) = (0, 1) and (1, 1) of that class, stated again; the Conventions
   bullet on extensions (line 100, "§6.2 adds the locally Lipschitz classes") and the last "Owned
   here" bullet (lines 1298–1299, "with the locally Lipschitz extension classes") claim them. What is
   new in §6.2 is only the extension notion for these classes: SemiRiemannianFoundations §2.7 defines
   `IsExtension` for `C^l` alone. Smallest repair: in §6.2 write "of class C^(0,1)_loc or C^(1,1)_loc
   in the sense of SemiRiemannianFoundations §2.3 (k = 0, 1 and α = 1)" in place of the two
   definitions; change line 100 to "§6.2 adds extensions whose metric lies in the Hölder classes of
   its §2.3"; change the Scope bullet to own "Γ-extensions for the locally Lipschitz classes"; add
   §2.3 to the `*Needs:*` of §6.2, to the Dependencies of Layer 6 and to the list under "From
   TauCetiRoadmap.SemiRiemannianFoundations". The Mathlib line for `LocallyLipschitzOn` then serves
   only the Check on Lipschitz metrics.

2. **F02** (P2) Naturality of geodesics under isometries, used in the routes of §2.1 and §4.2, is cited to SemiRiemannianFoundations §3.2, which does not state it

   The two routes rest on a statement the cited section does not make, so an implementer who opens
   §3.2 finds the geodesic predicate, the maximal flow, uniqueness on Hausdorff manifolds and the
   exponential map, and nothing about maps. The route of §2.1 (line 262) says "isometries map
   geodesics to geodesics (SemiRiemannianFoundations §3.2)" to get that the fixed-point component is
   totally geodesic; the route of §4.2 (lines 747–750) says "Isometric immersions commute with the
   exponential map" with §3.2 as the only SemiRiemannianFoundations citation near it, and §4.3 reuses
   that argument. In the supplier, naturality of the flow and of the exponential "under local affine
   diffeomorphisms and restriction" is §3.3 ("Regularity and naturality of the common flow"), and that
   a local isometry carries the Levi-Civita connection to the Levi-Civita connection is §2.4
   ("compatibility with restriction, local isometries, …"). Smallest repair: cite
   "SemiRiemannianFoundations §2.4, §3.3" at line 262 and in the second sentence of the route of §4.2,
   keep §3.2 for uniqueness, and add §2.4 and §3.3 to the `*Needs:*` of §2.1 and §4.2 (and through
   "§4.2's argument" of §4.3), to the Dependencies of Layers 2 and 4 and to the supplier list.

Two findings (both P2, both about ownership and supplier citations; no stated result was found
false), three small corrections and three format notes. The whole README (1483 lines), the whole
`Suggested.lean` (312 lines) and the supplier addition were read. No Lean was run.

## C01 — The Couplings convention attributes a Maxwell stress and a scalar field to Dafermos 2005, which has neither

The sentence "Kommemi and Dafermos 2005 write G = 8πT with the Maxwell stress divided by 4π …;
their scalar field is (4π)^(−1/2) times the κ = 2 field. Witness: their Raychaudhuri equation
∂_v(Ω⁻²∂_v r) = −4πrΩ⁻²(∂_vφ)²" (lines 66–69) is right for Kommemi (Kom13 lines 202–204 and (21),
line 1553). Dafermos 2005 postulates the structure equations for a general tensor T with
T = (1/8π)G (Daf05 lines 92–99) and names no matter model; its Raychaudhuri equation is
∂_v(Ω⁻²∂_v r) = −4πrΩ⁻²T_vv. A reader looking for the 4π normalisation there finds nothing. Say
that both write G = 8πT, and give the Maxwell and scalar normalisations and the witness for Kommemi
alone.

## C02 — The definition of a conformal completion in §5.1 cites two places that use null infinity without defining a completion

"(Dafermos–Rodnianski §2.5; Hintz 2026 Theorem 3.4 and the paragraph after it)" stands after the
defined term (line 877). DR08 §2.5 defines the black-hole region from a Penrose diagram and, in
§2.5.4, lists what a general definition would need (DR08 lines 721–728); Hin26 Theorem 3.4 assumes
that points can be joined to future null infinity and the paragraph after it speaks of "the causal
past of the conformal boundary" (Hin26 lines 353–369). Neither gives the tuple (M̃, g̃, Ω, j). The
citations do support the escape regions of §5.3, where they are used again. Would "compare" before
the citation do, or a sentence that the definition is the standard one and the two sources use the
boundary it produces?

## C03 — §6.2 states again the definition of a null hypersurface of a continuous metric, which LorentzianGeometry §4.2 already gives at that regularity

Lines 1205–1207 define "null for a continuous g̃" and attribute the decision to
LorentzianGeometry §1.3. LorentzianGeometry §4.2 defines null hypersurfaces "for a continuous
nondegenerate g" (a C¹ immersion whose tangent spaces are degenerate), which is this definition;
§4.2 is already in the `*Needs:*` line. Write "null in the sense of LorentzianGeometry §4.2, which
allows continuous metrics" and correct the supplier-list entry that gives §1.2–§1.3 as the source
of "null hypersurfaces of continuous metrics (6.2)".

## N01 — Two references are cited nowhere in the text

Chruściel–Lopes Costa–Heusler (CCH12) and Chruściel–Delay (CD03) appear only in the References;
Dafermos–Luk and Aretakis–Czimek–Rodnianski only under Downstream consumers. Cite the first two
where they are used or drop them.

## N02 — The section variable `[FiniteDimensional ℝ E]` of the Layer 5 section of `Suggested.lean` is used by neither definition

`IsCoordinateGeodesicOn` and `forwardGeodesicTimes` elaborate without it
(`TauCeti.Manifold.christoffelSecondKind` does not need it), so nothing is lost; the binder can go.

## N03 — When the new unit 10.4 is applied to WaveEquationsOnLorentzianManifolds, Layer 10's Dependencies does not yet name what it needs

The unit's needs line cites LorentzianGeometry §§1.1–1.2, while the layer's Dependencies paragraph
names only LorentzianGeometry §7.3; the supplier's Downstream consumers has no entry for this
roadmap. Both are list lines of the port, not of the unit.

## Review of the supplier addition (WaveEquationsOnLorentzianManifolds §10.4)

The unit `additions/maxwell-without-global-hyperbolicity.md` was read as part of the package.
Placement: Layer 10 of the supplier on main ends with `### 10.3 The Proca equation`; `### 10.4` is
the next free id, no sentence of the supplier cites "§10.4", and the unit has the form of 10.3 (a
`###` heading, backticked mathematics, `*Needs:*`, `**Checks.**`). Not already stated: §10.1–§10.2
state Maxwell's equations and the tensor under the layer's standing hypothesis of global
hyperbolicity, and the trace is stated nowhere in the supplier. Source: "Hawking and Ellis,
Chapter 4" is a locator the supplier's own §10.2 gives. No record line, no gap wording, no HTML.
Mathematics recomputed: δj = δδF = 0; trace F_{μα}F^{μα} − (N/4)F² = (1 − N/4)F²; divergence
−j_αF_ν^α + F^{μα}∇_μF_{να} − ¼∇_ν(F²) with F^{μα}∇_μF_{να} = ½F^{μα}∇_νF_{μα} = ¼∇_ν(F²), so
∇^μT_{μν} = −F_{να}j^α; T(X, X) = |E|² + ¼(−2|E|² + 2|B|²) = ½(|E|² + |B|²) in every dimension;
N = 2, F = E dt ∧ dx: T = −½E²g, so T(X, Y) ≥ 0 on future causal pairs. Checks: on ℝ^{1,2},
F² = −2 and the trace is −½; Minkowski space minus the time axis is not globally hyperbolic (the
origin lies in the Minkowski diamond of (∓2, ε, 0, 0) for ε < 2) and the Coulomb field has
T(∂ₜ, ∂ₜ) = q²/(2r⁴). No finding. `additions.json` names the layer heading as the supplier writes
it.

## Citations of other roadmaps

All suppliers are on main; none is later in the merge order (PositiveMass is the entry before this
roadmap). Each row was opened in the supplier's README on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor, contracted Bianchi, G + Λg = 0 ⇔ Ric = (2Λ/(d−2))g |
| 1.1 | LorentzianGeometry §2.1, §3.1, §4.1 | yes | yes | metric carrier, time orientation, spacelike hypersurfaces and induced data |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | δd = □_g on functions, □ = ∂ₜ² − Δ on Minkowski space |
| 1.1 | EinsteinConstraintEquations §1.1, §11.1 | yes | yes | μ = T(ν, ν), J = T(ν, ·); μ = ½(π² + |dΨ|²) + V, J = π dΨ |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | α ∧ ⋆β = g⁻¹(α, β)vol_g, δ = (−1)^{N(k+1)}⋆d⋆ |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | the tensor F_{μα}F_ν^α − ¼gF² |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | the package's addition | yes | trace and divergence without global hyperbolicity |
| 1.2 | SemiRiemannianFoundations §2.5, §2.6 | yes | yes | curvature contractions; warped products |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | μ = ½(|E|² + |B_m|²), J = (E × B_m)^♭, n = 3 |
| 2.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | Schwarzschild exterior with `m > 0`, de Sitter models |
| 2.1 | SemiRiemannianFoundations §2.6 | yes | yes | warped products |
| 2.1 | SemiRiemannianFoundations §3.2 | yes | no | naturality under isometries is §3.3 with §2.4: R02 |
| 2.2 | LorentzianGeometry §4.2 | yes | yes | double null foliation: two optical functions with g⁻¹(du, du̲) < 0 |
| 2.2 | LorentzianGeometry §8.2 | yes | yes | θ′ = −θ²/(n−1) − |σ|² − Ric(L, L), n = 3 |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | curvature of warped products |
| 3.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | models of the Checks |
| 3.1 | SemiRiemannianFoundations §2.5 | yes | yes | Ricci tensor |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star for the charge |
| 3.2 | LorentzianGeometry §3.1, §4.2 | yes | yes | time orientation; null hypersurface from g⁻¹(du, du) = 0 |
| 3.3 | LorentzianGeometry §1.2, §2.2 | yes | yes | orthochronous isometries; Minkowski space |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | Schwarzschild exterior |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star, Klein–Gordon operator □_g + m² |
| 4.1 | EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3 | yes | yes | Φ₀ = 2μ, Φ₁ = J, Φ = (2Λ, 0); AE seeds in W^{2,p}_δ with Bartnik's convention |
| 4.1 | LorentzianGeometry §4.1 | yes | yes | induced data |
| 4.1 | PositiveMass §0.1 | yes | yes | `FiniteEndedAE n M t` |
| 4.2 | LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6 | yes | yes | Cauchy surfaces, global hyperbolicity, D⁺_D(S) in subsets of manifolds with boundary |
| 4.2 | SemiRiemannianFoundations §2.7 | yes | yes | `IsExtension`, connected Hausdorff target |
| 4.2 | SemiRiemannianFoundations §3.2 | yes | in part | uniqueness on Hausdorff manifolds yes; naturality no: R02 |
| 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | initial data sets |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6 | yes | yes | double null foliations with corners, null expansion, D⁺ in subsets |
| 5.1 | LorentzianGeometry §3.3–§3.4, §5.4, §7.6 | yes | yes | conformal transport, conformal null geodesics, causal curves in subsets |
| 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | scalar curvature, Λ-vacuum |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | Ω = cos T + cos R, ℐ^± = {T = ±(π − R), 0 < R < π} |
| 5.2 | LorentzianGeometry §4.2–§4.3, §5.4 | yes | yes | null hypersurfaces, generators |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | maximal geodesics and uniqueness |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | push-up; ∂I⁺(S) closed achronal Lipschitz with empty edge |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | limit r^{(n−1)/2}u = (1 + q₀²)^{−(n−1)/4}ũ |
| 6.1 | LorentzianGeometry §3.2–§3.3, §7.6 | yes | yes | causal curves and relations |
| 6.2 | LorentzianGeometry §1.3, §4.2, §7.4 | yes | yes | §4.2 already covers continuous metrics: C03 |
| 6.2 | SemiRiemannianFoundations §2.7, §3.2 | yes | yes | C^l-extensions; the Lipschitz classes are its §2.3, not cited: R01 |
| 10.4 | LorentzianGeometry §§1.1–1.2 | yes | yes | the addition to WaveEquationsOnLorentzianManifolds: §1.1 gives timelike, null and causal vectors of a Lorentzian form; §1.2 the time cones (future causal `X, Y`), positive definiteness on `X^⊥` with `V = ℝX ⊕ X^⊥`, and `b(v, w) ≤ 0` on a closed cone; "spacetime" is the supplier's own convention |
| Scope | LocalVariationalFieldTheory §6.1; CompressibleEulerEquations §8.1–§8.2; CompressibleEulerEquationsPartII §3.3 | yes | comparison only | headings exist; nothing is consumed |

Dependency check (the brief's command, on the package README):

    depcheck: 37 roadmaps, 143 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Declarations of Suggested.lean

Context: `open scoped Manifold ContDiff`, `open Set Real`, one `noncomputable section`, namespace
`TauCetiRoadmap.EinsteinEvolutionAndBlackHolesDictionary`. Sections `Layer1` (variables V; then E,
H, I, M with `[FiniteDimensional ℝ E]`, `[IsManifold I ∞ M]`), `Layer3` (no variables), `Layer5`
(E with `[FiniteDimensional ℝ E]`, unused: N02). ℝ⁴ is `EuclideanSpace ℝ (Fin 4)`.

| declaration | kind, section | what was computed | result |
|---|---|---|---|
| `maxwellStress` | def, Layer1 | `G.inverse (F w)` is F_w^α; tr(F̂²) = −F_{αβ}F^{αβ}; on ℝ^{1,1}, F = E dt∧dx: tr(F̂²) = 2E², T_tt = E² − ½E² = ½E² | equals README §1.2 |
| `fieldStrength` | def, Layer1 | DA(v)(w) − DA(w)(v) = ∂_μA_ν − ∂_νA_μ; `extDeriv_apply` exists at the pin | equals dA |
| `metricDivergence` | def, Layer1 | `derivBilinearTensor F x σ τ v = (∇_vF)(σ, τ)` at the pin; `.flip w` is σ ↦ (v ↦ (∇_vF)(σ, w)); the trace is g^{σv}(∇_vF)_{σw} = ∇^μF_{μw} | equals README §1.2 and the docstring |
| `knadsXi`, `knadsRhoSq`, `knadsDeltaR`, `knadsDeltaTheta` | defs, Layer3 | Λ = −3, a = ½, e = 1: Ξ = ¾, Δ_r = (r² + ¼)(1 + r²) − 2Mr + 9/16 | equal README §3.1 |
| `knadsAlpha`, `knadsBeta` | defs, Layer3 | α ∧ β = −(r² + a² − a²sin²θ)dt∧dφ = −ρ²dt∧dφ | equal README |
| `knadsMetric` | def, Layer3 | a = e = Λ = 0: −(1 − 2M/r)dt² + (1 − 2M/r)⁻¹dr² + r²γ | equals README; Hin18 (3.19) after g ↦ −g |
| `kerrStarMetric` | def, Layer3 | α = α_* − (Ξρ²/Δ_r)dr, β = β_*: the dr² terms cancel, cross term (1/Ξ)(α⊗dr + dr⊗α) | equals README §3.2 |
| `knadsPotential` | def, Layer3 | a = 0: −(e/r)dt | equals README |
| `kerrStarChart` | def, Layer3 | x + T(r)e₀ + P(r)e₃ | equals README |
| `exists_lorentzianMetric_knadsMetric` | theorem | coframe entries −Δ_r/(Ξ²ρ²), ρ²/Δ_r, ρ²/Δ_θ, Δ_θsin²θ/(Ξ²ρ²): one negative for either sign of Δ_r; Δ_θ ≥ min(1, Ξ) > 0; analytic since no denominator vanishes on U | true as typed |
| `det_knadsMetric` | theorem | (−1/Ξ²)(sin²θ/Ξ²)(ρ²)² = −ρ⁴sin²θ/Ξ⁴; numerically det/formula = 1 to 15 digits at five parameter points; at sin θ = 0 both sides are 0 | true; `hΞ` is needed for Δ_θ ≠ 0 |
| `knadsMetric_einsteinMaxwell` | theorem | numerical curvature at (M, a, e, Λ) = (1.4, 0.6, 0.8, −3/7), (r, θ) = (1.3, 0.9) (Δ_r < 0) and (−0.7, 2.1) (r < 0), and at (1, 0.5, 0.3, 0.2), (2.9, 1.1): max |Ric − Λg − 2T| ≤ 8·10⁻⁸ against |Ric| ≈ 2 to 15; |div F| ≤ 3·10⁻⁹ | true; `ricciTensor` is tr(w ↦ R(w, u)v) with R(X, Y)Z = ∇_X∇_YZ − … at the pin |
| `exists_lorentzianMetric_kerrStarMetric` | theorem | det = −ρ⁴sin²θ/Ξ⁴ (triangular change of coframe); at M = e = 1, a = Λ = 0, r = 1: det/formula = 1 | true with no condition on Δ_r |
| `kerrStarMetric_einsteinMaxwell` | theorem | same numerical check at (1.4, 0.6, 0.8, −3/7), r = 0.5 and at the double root r = 1 of extremal Reissner–Nordström: error ≤ 2·10⁻⁷ and 2·10⁻⁹ | true |
| `kerrStarChart_pullback` | theorem | dv = dt + T′dr, dφ_* = dφ + P′dr give α_* = α + (Ξρ²/Δ_r)dr, β_* = β; A_* ↦ A − (Ξer/Δ_r)dr; with Ξ = 0 the two sides differ in dr², so `hΞ` is used | true |
| `kerrStarMetric_inverse_dr_dr` | theorem | numerically g_*⁻¹(dr, dr) − Δ_r/ρ² = 0 to 10⁻¹⁵ at three points, one with Δ_r = 0; invertibility from det ≠ 0 | true |
| `IsCoordinateGeodesicOn` | def, Layer5 | `christoffelSecondKind g x` has g(Γ(u, v), w) = (D_u g(v, w) + D_v g(u, w) − D_w g(u, v))/2 at the pin | the geodesic equation |
| `forwardGeodesicTimes` | def, Layer5 | for a line leaving U at σ = ℓ the set is (0, ℓ] | least upper bound ℓ |
| `schwarzschild_affineLength` | theorem | g_rr = 0, g_vr = 1: Γ(∂_r, ∂_r) = 0; r(σ) = r₀ − σ(1 − 2M/r₀); r = 0 at σ = r₀²/(r₀ − 2M), r = 2M at σ = r₀; r₀ = 4M: 8M and 4M; uniqueness by the Lipschitz ODE on U | true |
| `minkowski_affineLength` | theorem | r = r₀ − σ, v = v₀: v = 2r at σ = r₀ − v₀/2 = (2r₀ − v₀)/2, before r = 0 exactly when v₀ > 0; for v₀ ≤ 0 the bound would be r₀, so `hv` is needed | true |

Lean against README: all 24 names occur in the README with the same statements and generality;
every `def` has a real body; no `sorry` in data, no `set_option`, no `lemma`; imports are
individual Mathlib and Tau Ceti modules. The elaborated type of each declaration was compared with
its README statement; nothing was re-elaborated here, since the file was not changed.

Headline theorems (README Summary): (1) Kerr–Newman–(anti-)de Sitter: stated, seven theorems; the
Gauss charge and the axis extension are named in the module docstring as not statable (no Hodge
star of a metric on a manifold, no metric on ℝ × I × S² at the pins; the only Hodge star at the
pins is `Orientation.complexHodgeStar` on the exterior powers of an oriented inner product space,
in Tau Ceti's Clifford-algebra files, which is neither Lorentzian nor on a manifold). (2) Mass in spherical symmetry: named as not statable (no quotient by SO(3), no
area of orbit spheres). (3) Completeness of null infinity: the two affine lengths are stated; the
predicate of §5.2 is named as not statable. No statable headline is absent, and no declaration is
one tactic from the library or a restated definition.

## Bold README targets and the adversarial pass

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, de Sitter witness | N = n + 1 | G = n(1 − (n+1)/2)g = −(n(n−1)/2)g; N = 4: Λ = 3 | holds |
| Conventions, Hodge witness | −D dt² + D⁻¹dr² + r²γ | ⟨dt∧dr, dt∧dr⟩ = −1, vol = r² dt∧dr∧vol_S²: ⋆(dt∧dr) = −r²vol_S²; charge e | holds |
| Conventions, double null | v = 4u̲ | g(∂_u, ∂_u̲) = 4(−Ω²/2) = −2Ω² | holds |
| 1.1 Trace form | general n ≥ 2; V = 0 | tr T = −((n−1)/2)|dφ|² − (n+1)V; R = κ(|dφ|² + 2(n+1)V/(n−1)); Ric = κ(dφ² + 2V/(n−1) g) | holds; n = 1 excluded by n + 1 ≥ 3 |
| 1.1 Divergence | — | (□φ)∂_νφ + ∂^μφ∇_μ∂_νφ − ∂^μφ∇_ν∂_μφ − V′∂_νφ | holds |
| 1.1 Checks (scaling, constants, induced sources) | c ≠ 0; V = s², φ₀ = 1 | T_{V_c}(cφ) = c²T_V(φ); V′(1) = 2; T(ν, ν) = π² + ½(−π² + |dΨ|²) + V | hold |
| 1.2 Trace form, N = 4 | (2, 0, 0) | −R + 4Λ = −κ|dφ|² − 4κV; Ric = κ(T^EM + dφ²) + (Λ + κV)g | holds |
| 1.2 Spherical fields | F = f du∧dv + q vol | ⋆(du∧dv) = −(2r²/Ω²)vol, ⋆vol = (Ω²/(2r²))du∧dv; ⋆F = e vol + (pΩ²/(2r²))du∧dv | holds (constants on connected Q) |
| 1.2 Checks (stress sign, N = 3, spherical stress) | E dt∧dx; dt∧dx on ℝ^{1,2} | ½E², 3E²/2, E²; trace −½; T_uv = Ω²e²/(2r⁴) + Ω²(p² − e²)/(4r⁴), T_AB = (e² + p²)/(2r²)γ, trace 0 | hold |
| 1.2 Check, Kommemi's charge | F_uv = −Ω²e/(2r²) | Q_e = 2r²Ω⁻²F_uv = −e (Kom13 (16)) | holds |
| 2.1 Isotropy, warped product | orbit ℝP² | SO(3)/H simply connected ⇒ H connected; Fix(H) meets each orbit in 2 points, a double cover of W, trivial for W simply connected | holds |
| 2.1 Checks | Minkowski; Schwarzschild; de Sitter; RN; ℝP² orbits | m = 0; M; r³/2 and ϖ_Λ = 0; M − e²/(2r) and ϖ = M; r = |x|/√2, m = r/4 | hold |
| 2.2 Gauge | (f(u), h(v)) and the swap | Ω̃² = Ω²/(f′h′); m unchanged | holds |
| 2.2 Reduced equations | Ricci of −Ω²du dv + r²γ recomputed | Ric_uv = −∂_u∂_v log Ω² − (2/r)∂_u∂_v r; Ric_AB = (1 + 4rΩ⁻²∂_u∂_v r + 4Ω⁻²∂_u r∂_v r)γ; (R3), (R4), (R5) follow; (R3) agrees with Kom13 (18) for κ = 8π | holds |
| 2.2 Mass equations | — | ∂_v m = −κr²Ω⁻²∂_u r(∂_vφ)² + ∂_v r(κ(e² + p²)/(4r²) + (Λ + κV)r²/2); the charge and Λ terms cancel in ϖ_Λ | holds |
| 2.2 Checks | Schwarzschild; Raychaudhuri; RN–dS | ∂_u∂_v r = −DM/(2r²), ∂_u∂_v log D = DM/r³; L(θ) = −θ²/2 − κΩ⁻⁴(∂_vφ)²; m = M − e²/(2r) + Λr³/6 | hold |
| 3.1 Lorentzian, Axis, Time orientation, Rotation | θ → 0; φ ↦ −φ | ((r² + a²)/Ξ)(dθ² + θ²dφ²); α(X) = ρ², β(X) = 0, g(X, X) = −Δ_rρ²/Ξ²; α(a) ↦ α(−a), β(a) ↦ −β(−a) | hold |
| 3.1 Field equations, Radial gradient | numerical, Λ < 0 and Λ > 0, Δ_r of both signs, r < 0 | see the table above | hold |
| 3.1 Charges | Simpson rule in θ, four parameter sets | (1/4π)∫⋆F = 0.8000000005 for e = 0.8 (three cases, one with r < 0), 0.3000000002 for e = 0.3 | holds, sign included |
| 3.1 Checks | Λ = −3, a = ½; a = 1; wrong factor 1/ρ² | Ξ = ¾, 9/16; Ξ = 0; cone of angle 2πΞ | hold |
| 3.2 Principal null direction | all Δ_r | g_*(X, X) = −(ρ²/Ξ²)(2Δ_r² + Δ_r + 2) < 0; g_*(X, −∂_r) = −ρ²/Ξ | holds |
| 3.2 Outgoing charts; Checks | extremal RN; de Sitter; e = Λ = 0 | cross term −(2/Ξ)α_♯dr; −(1 − 1/r)²dv² + 2dv dr; coefficient of α_*² is −(1 − 2Mr/ρ²), rest 2α_*(dr − a sin²θ dφ_*) + ρ²(dθ² + sin²θdφ_*²) = CK26 (2.10) | hold |
| 3.3 Kerr–Schild | general point; (0.3, 1, π/2, 0), a = 1 | Ψ*ℓ = dv − a sin²θ dφ_*; with (r − ia): dv − dr − dφ at the point | holds; see Source issues |
| 3.3 Rotations and its Check | a⃗ = ae₃, a < 0; a⃗ ∥ e₁ | (θ, φ) ↦ (π − θ, −φ) gives parameter a; R₁⁻¹e₃ = −e₁, R₂⁻¹e₃ = e₂ | hold |
| 3.4 Tortoise | D < 0; Schwarzschild; RN; extremal; negative mass | residues r_±²/(r₊ − r₋); r + 2M log(r − M) − M²/(r − M) (AKU26 (2.26)); −2|M| log(2|M|) at 0 | hold |
| 3.5 Non-degeneracy remark | Λ = 1/10, 1/9 | (r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²); 2.56³ − 76.8 + 60 ≈ 0, 3.73³ − 111.9 + 60 ≈ 0; (r − 3)²(r + 6) | holds |
| 3.5 Check, Klein–Gordon modes | — | V = D(ℓ(ℓ+1)/r² + D′/r + m₀²), D′/r = 2M/r³ − 2e²/r⁴ | holds; SRVdM26 (1.4) |
| 4.1 constraints | de Sitter slice; RN slice | Φ = (6, 0) = (2Λ, 0); scalar curvature 4m′/r² = 2e²/r⁴ = κ|E|² for κ = 2 | hold |
| 4.2 Rigidity, uniqueness; Checks | slab; punctured Minkowski; double cone | first-order agreement on ι(Σ); the curve s ↦ (1 + s, 0) misses {t = 0} | hold |
| 4.3 constraints and Checks | spherical reduction; Minkowski; violated constraint | (2/(Ω²r))(∂²r − 2∂ log Ω ∂r) = −κΩ⁻²(∂φ)²; r > 0 needs u₁ < 2; ∂_v²r = 2 | hold |
| 5.1 Causal type from curvature | N = 2, 4; exterior of Minkowski space | R_g = Ω²R̃ + 2(N−1)Ω□̃Ω − N(N−1)|dΩ|²; R̃ = −2 + 2 = 0, □̃ρ = 2ρ; N = 2: 2cos²T + 2sin²T = 2 | holds |
| 5.2 Spherical case; Spheres matter | Schwarzschild, Minkowski; s′ = r₁ + (r − r₁)/f | g(Ω⁻²∂_v, 4∂_u) = −2, Γ^a_uv = 0; X^A = 2(r − r₁)∇^Af/(f²r²) | hold |
| 5.3 Spherical escape regions and the three counterexample Checks | Q = (0, 1)²; the L-shaped Q; the slit square | U = ∅; (¼, 1) in (d), future over [¼, ½) × [1, 2) where r ≡ 1; (¼, ¼) cannot cross the slit | hold; (i) and (ii) each needed |
| 5.3 Check, Kruskal | U_K < 0, = 0, > 0 | r → ∞, r = 2M, r → 0; order-convexity of {V_K > 0, U_KV_K < 1} | holds |
| 5.4 Weight; Checks | Ω ↦ 2Ω, n = 3 | factor ½; Ω_P r → (1 + q₀²)^{−1/2} | hold; agrees with the supplier's §11.3 |
| 6.1 Checks | negative mass; superextremal; Minkowski minus J⁺(0) | r_* finite at 0; globally hyperbolic with Cauchy surface {t = −1}, properly extendible | hold |
| 6.2 Checks | r = 1 + u(v₀ − v)^{1/2}; 1 + |u|^α | Γ^u_AB = 2r∂_v r γ_AB, ∫(v₀ − v)⁻¹dv = ∞; ∫|u|^{2α−2} finite iff α > ½ | hold |

## Verified sound

- Declarations read: 24 of 24. Bold README targets and Checks recomputed: all eighteen sections;
  about 60 Checks, none false or vacuous, and the negative controls (ℝP² orbits, N = 3 trace,
  Ξ ≤ 0, the Visser pairing, hypotheses (i) and (ii) of §5.3, the L² threshold) each separate the
  intended object from the named wrong one.
- The Kerr–Newman–(anti-)de Sitter field equations, determinant, radial gradient and Gauss charge
  were checked numerically (fourth-order finite differences, pure Python) for both signs of Λ,
  both signs of Δ_r, r < 0, and at a double root of Δ_r in Kerr-star form.
- Pinned declarations opened: `CovariantDerivative.derivBilinearTensor`,
  `CovariantDerivative.ricciTensor`, `TauCeti.Manifold.LorentzianMetric`,
  `TauCeti.Manifold.ContMDiffNondegenerateMetric` (and `IsLeviCivitaConnection`, `IsExtension`,
  `IsInextendible`, `warpedProdTangentSpace`), `TauCeti.Manifold.christoffelSecondKind`,
  `TauCeti.sphereRoundMetric`, `TauCeti.minkowskiForm`, Mathlib `extDeriv_apply`,
  `Manifold.IsSmoothEmbedding`, `CovariantDerivative.ContMDiffCovariantDerivative`.
- Sibling citations checked: 41 rows above; ownership searched by object (Hawking mass, Kerr,
  Reissner–Nordström, tortoise, maximal development, null infinity, event horizon, naked and weak
  null singularities, Einstein–scalar) in every roadmap on main and in the open CosmologyFLRW
  text: no second owner other than R01 and C03. No fully qualified name of `Suggested.lean` occurs
  in another roadmap or in the pinned libraries.
- Source locators verified in the texts: 38, in 16 sources (AKU26 (2.1)–(2.4), (2.13)–(2.19),
  (2.26), §2.1.1, §2.2, Proposition 2.6, Remark 3.1; An25 (1.1), §2.2, §2.3, Remark 4; Daf05 §1.2
  (1)–(4), §3, §5.4; Kom13 (15), (16), (18)–(27), §2.1, Theorem 1.1 III and VI; Hin18 §3.2, (3.19),
  Definition 3.1, Proposition 3.2; HV18 (3.1), §3.2; CK26 (2.10), Definitions 3.9–3.10; Vis07
  (32)–(34); DR08 §2.5, §2.5.1, Appendix F.2; SRVdM26 (1.4); RSR23 Definition 1.1; Sbi16 §2,
  Theorem 2.8; Luk12 (10), (11); Hin26 Theorem 3.4; Sbi26 Definition 1.1, §2.1.2; Luk18
  Theorem 1).
- Policy: no pull-request number, process narrative, machine path, `lemma` or `set_option`; the
  change is the package folder alone, with the one supplier addition.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass; the elaborated types were read, not regenerated.
- AKU26 (2.13)–(2.17) are damaged in the text extraction; the README's (R1)–(R5) were matched to
  them by the surviving terms and to Kom13 (18)–(21) in full.
- SRVdM26 (1.4) is damaged in the extraction; the surviving terms agree with the README's V.
- Hin18's coupling (κ = 2) was taken from the form of (3.19) and the numerical check, not from a
  displayed field equation.
- Ownership against open pull requests whose files were not available to this pass was not checked
  beyond a search of their READMEs for the objects named above.

## Source issues

- **Error** in Vis07 at equations (32)–(34), printed pages 10–11: the source pairs the term +a(y dx − x dy) of the Kerr–Schild form with x + iy = (r − ia)e^{iφ}sinθ; it should pair (r − ia) with −a(y dx − x dy), or (r + ia) with +a, to reproduce its equation (3); affects a stated result.
- **Gap** in RSR23 at Definition 1.1: the source says the future null vector transversal to H with g(L, L̲) = −2 is unique; it should also require L̲ normal to the spheres S_v, without which a two-parameter family exists; affects nothing.

## Copyright, licences and scope

Wording: the README's definitions were set beside AKU26 §2.1.1 (lines 710–731), RSR23
Definition 1.1 (lines 118–127), Sbi26 Definition 1.1 and §2.1.2 (lines 122–127, 190–199), CK26
Definitions 3.9–3.10 (lines 747–752), Hin18 Definition 3.1 (lines 1238–1242), Daf05 §5.4 (lines
410–420), Kom13 Theorem 1.1 III (lines 295–320), DR08 §2.5.1 (lines 634–663), Sbi16
Definitions 2.1–2.2 (lines 419–427) and Luk12 §2.3 (lines 255–262). No sentence is shared; the
longest common run is a formula or a standard name. Arrangement: AKU26 has the largest share; its
§2 runs double-null gauge, the system, Reissner–Nordström geometry, the characteristic problem,
while the README's layers run matter systems in all dimensions, spherical symmetry, the stationary
families up to Kerr–Newman–de Sitter, Cauchy and characteristic developments, null infinity,
singular boundaries: no one-to-one run. Reuse: no table, figure or list is taken over; no
declaration of `Suggested.lean` matches a public formalisation known to me.

Source independence: 10 passages compared with 10 sources, none shared; largest share AKU26, 14 of 73 locators; contents compared with AKU26: independent.

Research link: the README's Downstream consumers and its sources: the vocabulary states Angelopoulos–Kehle–Unger (2026) on extremal Reissner–Nordström, Chen–Klainerman (2026) and Hintz (2026) on event horizons, Hintz (2018) and Hintz–Vasy (2018) on Kerr–(Newman–)de Sitter stability, Rodnianski–Shlapentokh-Rothman (2023) and An (2025) on naked singularities, Luk (2018) and Sbierski (2026) on weak null singularities.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: it proves no existence, stability or censorship theorem (README lines 41–42), and its headline statements are explicit-metric identities and two affine lengths. Whether a vocabulary roadmap is in scope is yours to decide.
- **Licence.** None open: all 20 sources are arXiv texts recorded as certified in `sources.toml`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "acab4b3a2029693dda61c6e8b9e60f43d7f8c10e", "job": "RT-EinsteinEvolutionAndBlackHolesDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
