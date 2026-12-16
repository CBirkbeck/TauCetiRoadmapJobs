<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35772#issuecomment-7767871505 -->
Red team round 2 pass a (claude) of 1c1f99b

Verdict: needs_changes

**Source independence:** 8 passages compared with 7 sources, none shared; largest share AKU26, 12 of 65 locators; contents compared with AKU26: independent.

**Research link:** the vocabulary is that of Angelopoulos–Kehle–Unger 2026 (extremal Reissner–Nordström), Chen–Klainerman 2026 and Hintz 2026 (event horizons), Hintz 2018 and Hintz–Vasy 2018 (Kerr–(Newman–)de Sitter stability), Rodnianski–Shlapentokh-Rothman 2023 and An 2025 (naked singularities), Luk 2018 and Sbierski 2026 (weak null singularities); rests on the README's Downstream consumers and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of a spherically symmetric spacetime in §2.1 admits the trivial action, and the structure of the centre that §5.1 and §5.3 use is stated nowhere

   An implementer of the Past-sets bullet of §5.3 for form (d), and of the spherical null infinity of
   §5.1, must use that the centre Γ is a timelike curve that bounds the quotient, and finds no target
   that says so; for one spacetime the definition admits, the sentence is false. The route of §5.3
   (line 1076) says "The centre is a timelike curve of codimension 3, so a timelike curve can be moved
   off it", §5.1 takes "a double-null chart on the whole quotient Q (with the centre, if any, as a
   boundary curve)" (line 905), and form (c) "for the area radius" (line 1070) needs r continuous on M
   with r = 0 on Γ. The Prove list of §2.1 (Orientation, Isotropy, Local warped product, Mass in the
   quotient) treats only M ∖ Γ. And the definition at lines 241–243 asks only that "every orbit is
   either a point or a spacelike embedded 2-sphere": the trivial action of SO(3) on any 4-dimensional
   spacetime satisfies it, with Γ = M, of codimension 0, so the sentence of line 1076 fails there.

   The statement is true once the action is not trivial, and the argument is short. At a fixed point p
   the isotropy representation SO(3) → O(T_pM, g_p) is non-trivial (if it were trivial the action
   would be trivial near p by the exponential map, hence on the connected M by the rigidity argument
   of §4.2). A faithful 4-dimensional real representation of SO(3) is 3 ⊕ 1; the two summands are
   g-orthogonal, g is a multiple of the invariant form on the 3, and signature (1, 3) makes that
   multiple positive and the fixed line timelike. So near p the centre is exp_p of a timelike line:
   each component of Γ is an embedded timelike geodesic, the nearby orbits are the spheres of the
   3-dimensional summand, r is continuous on M and tends to 0 at Γ, and M/SO(3) is near Γ a
   half-plane with Γ as its boundary.

   Smallest repair: in the definition of §2.1 ask that the action be non-trivial (equivalently
   effective, SO(3) being simple); add to its Prove list a bullet "Centre" with the four facts above
   and this route (it rests on SemiRiemannianFoundations §3.2–§3.3, already in the `*Needs:*`); in
   §5.3 replace "The centre is a timelike curve of codimension 3" by a reference to that bullet, and
   list §2.1 and §2.2 in the `*Needs:*` of §5.3 without the restriction "(Checks)", since form (d) and
   its route use them. Tested on the refuting instance: the trivial action is then no longer a
   spherically symmetric spacetime; Minkowski space has Γ = {x = 0}, a timelike geodesic, r = |x|
   continuous, and quotient {r ≥ 0} with boundary Γ; the product Q × S² has Γ = ∅ and nothing changes.

One finding (P2) and two format notes. Every round-1 finding and correction is repaired at this
head, and no repair introduced an error. The whole README (1508 lines), the whole `Suggested.lean`
(312 lines) and the supplier addition were read again. No Lean was run in this pass.

## Round-1 findings at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| 1a/F01 (P2): §6.2 redefined the Lipschitz classes of SemiRiemannianFoundations §2.3 | repaired | §6.2 opens "the classes C^(0,1)_loc and C^(1,1)_loc of Lorentzian metrics are the Hölder classes C^(k,α)_loc of SemiRiemannianFoundations §2.3 with α = 1 and k = 0, 1" (README line 1216); the Conventions bullet reads "§6.2 adds extensions whose metric lies in the Hölder classes … of its §2.3" (line 101); the Scope bullet owns only "Γ-extensions for the locally Lipschitz classes of SemiRiemannianFoundations §2.3" (line 1316); §2.3 is in the `*Needs:*` of §6.2, in Layer 6's Dependencies and in the supplier list (lines 1248, 1275, 1429). The supplier's §2.3 on main does define `C^{k,α}_loc` for `0 < α ≤ 1` and states `C^{k+1} ⇒ C^{k,α} ⇒ C^k`, which is what the Strengths bullet uses. |
| 1a/F02 = 1b/F01 (P2): naturality of geodesics cited to SemiRiemannianFoundations §3.2 | repaired | route of §2.1: "isometries preserve the Levi-Civita connection and so map geodesics to geodesics (SemiRiemannianFoundations §2.4, §3.3)" (line 263); route of §4.2: "Isometric immersions of the same dimension preserve the Levi-Civita connection and commute with the exponential map (SemiRiemannianFoundations §2.4, §3.3)" (line 754), with §3.2 kept for uniqueness; §2.4 and §3.3 are in the `*Needs:*` of §2.1, §4.2 and §4.3, in the Dependencies of Layers 2 and 4 and in the supplier list. On main, §2.4 ends its list of compatibilities with "local isometries" and §3.3 states "naturality under local affine diffeomorphisms and restriction". The added clause "of the same dimension" is correct and needed (a line wound onto a circle). |
| 1a/C01: couplings attributed to Dafermos 2005 | repaired | "Kommemi and Dafermos 2005 write G = 8πT, and Dafermos 2005 leaves T general. Kommemi divides the Maxwell stress by 4π …" (lines 66–68). Recomputed: 8π/(4π) = 2; 8πφ_K² = 2φ₂² gives φ_K = (4π)^(−1/2)φ₂. |
| 1a/C02 = 1b/C01: locators of the conformal completion | repaired | "the standard notion (compare Dafermos–Rodnianski §2.5 and Hintz 2026, the paragraph after Theorem 3.4, which use the boundary it produces)" (lines 888–890). |
| 1a/C03: null hypersurfaces of continuous metrics | repaired | "null for a continuous g̃ in the sense of LorentzianGeometry §4.2, which allows continuous metrics" (line 1221). The supplier's §4.2 on main begins "for a continuous nondegenerate `g` … `F : Σ → M` a `C¹` immersion … a null hypersurface when `g` restricted to `dF_y(T_yΣ)` is degenerate". §1.3 is no longer cited, and nothing else used it. |
| 1b/C02: "Downstream consumers" spoke of existing roadmaps | repaired | "would state their theorems in this vocabulary", and "would use" in all eight bullets (lines 1280–1295). |
| 1b/C03: Checks "Q_max = R" | repaired | "so R is a reduced development, and Q_max = R whenever Q_max exists" (line 860) and "Q_max = R whenever Q_max exists" (line 870). |
| 1a/N01 = 1b/N02: two references cited nowhere | repaired | Chruściel–Lopes Costa–Heusler §2.4 and (2.11) at form (b) of §5.3 (line 1044); Chruściel–Delay Appendix F, (F.1)–(F.2) at the boosted family of §3.3 (line 512). Both opened: CCH12 lines 198–213 define the exterior as the orbit of the asymptotic end under the Killing flow and the black-hole region as the complement of its chronological past, which is form (b); CD03 lines 3574–3600 apply Poincaré maps of the identity component to Kerr in coordinates built from Boyer–Lindquist ones, as the README says. |
| 1a/N02 = 1b/N03: unused `[FiniteDimensional ℝ E]` in Layer 5 | repaired | `Suggested.lean` line 267 is `variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]`. |
| 1b/N01: forward references | repaired (applied differently) | "in §3.2 below", "(R2) of §2.2 below", "(R1), (R2) of §2.2 below", "form (d) of §5.3 below" (lines 401, 153, 212, 976). Listing them in `*Needs:*` would have made cycles, so marking them is the right form. |
| 1a/N03: list lines of the supplier for §10.4 | settled | marked not actionable in this package (the unit alone is the addition); the reason holds and it is not raised again. |

## N01 — The three classes of Reissner–Nordström parameters in §3.5 leave out M = e = 0

Lines 603–605: subextremal asks 0 ≤ |e| < M, extremal |e| = M > 0, superextremal |e| > M; Minkowski
space (M = e = 0) is in none, while the next line says negative masses are included (they fall
under |e| > M). A word such as "and M = e = 0 is Minkowski space" would close the list.

## N02 — "of its §2.3" in the Extensions bullet of the Conventions can be read as §6.2's

Line 101–102: "§6.2 adds extensions whose metric lies in the Hölder classes C^(0,1)_loc and
C^(1,1)_loc of its §2.3". "of SemiRiemannianFoundations §2.3" removes the doubt.

## Citations of other roadmaps

Every supplier is on main; PositiveMass is the entry before this roadmap in the merge order. Each
row was opened in the supplier's README on main in this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | curvature contractions, `ricciTensor`, Einstein tensor |
| 1.1 | LorentzianGeometry §2.1, §3.1, §4.1 | yes | yes | carrier, spacetimes for any class k, spacelike hypersurfaces with k(X, Y) = g(∇_Xν, Y) |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | δd = □_g on functions, □ = ∂ₜ² − Δ on Minkowski space; the displayed formula for □_g is in its Conventions |
| 1.1 | EinsteinConstraintEquations §1.1, §11.1 | yes | yes | Φ₀ = Scal + (tr k)² − \|k\|², μ = Φ₀/2, J = Φ₁, units G = T; μ = ½(π² + \|dΨ\|²) + V, J = π dΨ |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3, §10.2 | yes | yes | α ∧ ⋆β = g⁻¹(α, β)vol_g; the tensor F_{μα}F_ν^α − ¼gF²; (δF)_ν = −∇^μF_{μν} is in the opening of Layer 10, as the README says |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | the package's addition | yes | Layer 10 on main ends at §10.3; no sentence of the supplier names §10.4 |
| 1.2 | SemiRiemannianFoundations §2.5, §2.6 | yes | yes | warped products of any signature |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | (E, B_m) divergence-free, μ = ½(\|E\|² + \|B_m\|²), J = (E × B_m)^♭, n = 3 |
| 2.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | Schwarzschild exterior ℝ × (2m, ∞) × S², m > 0; de Sitter ℝ ×_cosh Sⁿ |
| 2.1 | SemiRiemannianFoundations §2.4, §2.6, §3.2–§3.3 | yes | yes | Levi-Civita compatible with local isometries; naturality of the flow and exponential map |
| 2.2 | LorentzianGeometry §4.2, §8.2 | yes | yes | double null foliation: two optical functions with g⁻¹(du, du̲) < 0; null Raychaudhuri |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | |
| 3.1 | LorentzianGeometry §2.1–§2.2, §3.1; SemiRiemannianFoundations §2.5; WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | |
| 3.2 | LorentzianGeometry §3.1, §4.2 | yes | yes | level set of u with du ≠ 0, g⁻¹(du, du) = 0 is null |
| 3.3 | LorentzianGeometry §1.2, §2.2 | yes | yes | time cones C(v), C(−v) |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Klein–Gordon operator □_g + m² |
| 4.1 | EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3 | yes | yes | applied to κT − Λg: Φ = (2κμ + 2Λ, κJ) |
| 4.1 | LorentzianGeometry §4.1; PositiveMass §0.1 | yes | yes | `FiniteEndedAE n M t`, decay for \|α\| ≤ 2 |
| 4.2 | LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6 | yes | yes | `D^+_D(S)` for subsets of manifolds with boundary or corners |
| 4.2 | SemiRiemannianFoundations §2.4, §2.7, §3.2–§3.3; EinsteinConstraintEquations §1.1 | yes | yes | |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6; SemiRiemannianFoundations §2.4, §3.2–§3.3 | yes | yes | corners in §4.2; null second fundamental form in §4.4 |
| 5.1 | LorentzianGeometry §3.3–§3.4, §5.4, §7.6; SemiRiemannianFoundations §2.5 | yes | yes | |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | p, q, T = p + q, R = p − q, Ω = cos T + cos R, ℐ^± = {T = ±(π − R), 0 < R < π} |
| 5.2 | LorentzianGeometry §4.2–§4.3, §5.4; SemiRiemannianFoundations §3.2 | yes | yes | |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | J⁺(p) ⊆ closure I⁺(p); ∂I⁺(S) closed achronal Lipschitz with empty edge |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | limit r^{(n−1)/2}u = (1 + q₀²)^{−(n−1)/4}ũ |
| 6.1 | LorentzianGeometry §3.2–§3.3, §7.6 | yes | yes | |
| 6.2 | LorentzianGeometry §4.2, §7.4; SemiRiemannianFoundations §2.3, §2.7, §3.2 | yes | yes | |
| 10.4 (the addition) | WaveEquationsOnLorentzianManifolds §§1.3, 5.1, 10.1–10.2; LorentzianGeometry §§1.1–1.2 | yes | yes | §5.1 has h_X = g + 2X^♭ ⊗ X^♭; LorentzianGeometry §1.2 (c) gives positive definiteness on v^⊥ |
| Scope | LocalVariationalFieldTheory §6.1; CompressibleEulerEquations §8.1–§8.2; CompressibleEulerEquationsPartII §3.3 | yes | comparison only | headings exist; nothing is consumed |

Dependency check, as printed:

    depcheck: 37 roadmaps, 143 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

The supplier addition (WaveEquationsOnLorentzianManifolds §10.4) was read again as part of the
package. It stands after §10.3, the layer's last unit, in the form of that unit; it cites Hawking
and Ellis, Chapter 4, a locator the supplier's §10.2 gives; it has no record line and no gap. Its
four statements were recomputed: δj = δδF = 0; trace F_{μα}F^{μα} − (N/4)F² = (1 − N/4)F²;
T(X, X) = |E|² + ¼(−2|E|² + 2|B|²) = ½(|E|² + |B|²) with |B|² = Σ_{i<j}B_ij²; for N = 2 and
F = E dt ∧ dx, T = −½E²g, so T(X, Y) ≥ 0 on future causal pairs; the divergence is −F_{να}j^α after
F^{μα}∇_μF_{να} = ¼∇_ν(F²). Its second Check is right: the origin lies in the Minkowski diamond of
(∓2, ε, 0, 0) for ε < 2, and points (0, δ, 0, 0) of the punctured space converge to it. No remark.

## Declarations of Suggested.lean

Context: `open scoped Manifold ContDiff`, `open Set Real`, one `noncomputable section`, namespace
`TauCetiRoadmap.EinsteinEvolutionAndBlackHolesDictionary`. `section Layer1`: `V` normed, then `E`
with `[FiniteDimensional ℝ E]`, `H`, `I`, `M` with `[IsManifold I ∞ M]`. `section Layer3`: no
variables. `section Layer5`: `E` normed only. ℝ⁴ is `EuclideanSpace ℝ (Fin 4)`. The elaborated
type of each declaration was compared with its README statement; none lost a binder.

| declaration | kind, section | values computed | result |
|---|---|---|---|
| `maxwellStress` | def, Layer1 | u = G⁻¹(F w) has u^α = F_w^α, so F v u = F_{vα}F_w^α; tr(F̂²) = F_w^αF_α^w = −F_{αβ}F^{αβ}; ℝ^(1,1), F = E dt∧dx: ½E² | equals §1.2 |
| `fieldStrength` | def, Layer1 | (DA)(v)(w) − (DA)(w)(v) = ∂_vA_w − ∂_wA_v | equals dA |
| `metricDivergence` | def, Layer1 | pinned `derivBilinearTensor b x` is (σ, τ, v) ↦ (∇_v b)(σ, τ), under `[FiniteDimensional ℝ F]`; `.flip w` is σ ↦ (v ↦ (∇_vF)(σ, w)); g⁻¹ then trace: g^{μv}∇_vF_{μw} | ∇^μF_{μw}, as §1.2 |
| `knadsXi`, `knadsRhoSq`, `knadsDeltaR`, `knadsDeltaTheta` | defs, Layer3 | a = 0: Ξ = 1, ρ² = r², Δ_r = r² − 2Mr + e² − Λr⁴/3 = r²D, Δ_θ = 1 | equal §3.1, §3.5 |
| `knadsAlpha`, `knadsBeta` | defs, Layer3 | α ∧ β = (−(r² + a²) + a²sin²θ)dt∧dφ = −ρ²dt∧dφ | equal §3.1 |
| `knadsMetric` | def, Layer3 | a = e = Λ = 0: −(1 − 2M/r)dt² + (1 − 2M/r)⁻¹dr² + r²dθ² + (sin²θ/r²)r⁴dφ² | equals §3.1 |
| `kerrStarMetric` | def, Layer3 | M, 0, 0, 0: −(1 − 2M/r)dv² + (dv⊗dr + dr⊗dv) + r²γ | equals §3.2; (1/Ξ)(α⊗dr + dr⊗α) is (2/Ξ)α dr |
| `knadsPotential` | def, Layer3 | a = 0: −(e/r)dt, dA = −(e/r²)dt∧dr | equals §3.1, §3.5 |
| `kerrStarChart` | def, Layer3 | derivative v ↦ v + T′v₁e₀ + P′v₁e₃ | equals §3.2 |
| `exists_lorentzianMetric_knadsMetric` | theorem | diagonal in (α, dr, dθ, β): signs (−, +, +, +) for Δ_r > 0 and (+, −, +, +) for Δ_r < 0; Δ_θ ≥ min(1, Ξ) | true |
| `det_knadsMetric` | theorem | product of the four entries times (ρ²)² from α∧β: −ρ⁴sin²θ/Ξ⁴; sinθ = 0: both sides 0; Ξ < 0 with Δ_θ = 0 and sinθ ≠ 0: left 0, right ≠ 0, so `hΞ` is used | true |
| `knadsMetric_einsteinMaxwell` | theorem | not recomputed in full; a = 0: Ric of −D dt² + D⁻¹dr² + r²γ against Λg + 2T^EM through (R3), (R4): −(D/4)D′ and −(D/4)D″ match with m = M − e²/(2r) + Λr³/6 | true at a = 0; general case as checked numerically in round 1 |
| `exists_lorentzianMetric_kerrStarMetric` | theorem | triangular change of coframe from the Boyer–Lindquist one, det −ρ⁴sin²θ/Ξ⁴ ≠ 0, with no use of Δ_r | true |
| `kerrStarMetric_einsteinMaxwell` | theorem | pull-back identity below on the dense set Δ_r ≠ 0, then continuity | true |
| `kerrStarChart_pullback` | theorem | α_*(dΨv) = α(v) + (Ξ(r² + a²) − Ξa²sin²θ)v₁/Δ_r = α(v) + (Ξρ²/Δ_r)v₁; β_*(dΨv) = β(v); −(Δ_r/Ξ²ρ²)(α + Ξρ²dr/Δ_r)² + (2/Ξ)(α + Ξρ²dr/Δ_r)dr = −(Δ_r/Ξ²ρ²)α² + (ρ²/Δ_r)dr²; A_* ↦ A − (Ξer/Δ_r)dr | true |
| `kerrStarMetric_inverse_dr_dr` | theorem | a = 0: inverse of [[−D, 1], [1, 0]] is [[0, 1], [1, D]], g^{rr} = D = Δ_r/ρ² | true |
| `IsCoordinateGeodesicOn` | def, Layer5 | pinned `christoffelSecondKind g x` is built from (g x, fderiv g x) and is zero where g x is not invertible; γ″ = −Γ(γ′, γ′) | the geodesic equation on the domain of the metric |
| `forwardGeodesicTimes` | def, Layer5 | straight line leaving U at σ*: the set is (0, σ*] | least upper bound σ* |
| `schwarzschild_affineLength` | theorem | g_rr = 0, g_vr = 1 constant: Γ(∂_r, ∂_r) = 0; r(σ) = r₀ − σ(1 − 2M/r₀); r = 0 at r₀²/(r₀ − 2M), r = 2M at σ = r₀; r₀ = 4M: 8M and 4M; a longer geodesic would be at r = 0 inside {r > 0} by uniqueness and continuity | true |
| `minkowski_affineLength` | theorem | r = p₁ − σ, v = p₀ fixed; v = 2r at σ = (2p₁ − p₀)/2 > 0, before r = 0 exactly when p₀ > 0 | true; `hv` is used |

Lean against README: the 24 names occur in the README with the same statements and generality; 15
definitions with real bodies, 9 theorems with `sorry`; no `set_option`, no `lemma`, no sorry'd
data; imports are single Mathlib and Tau Ceti modules.

Headline theorems (README Summary): (1) Kerr–Newman–(anti-)de Sitter, stated by seven theorems, with
the Gauss charge and the axis extension named in the module docstring as not statable; (2) mass in
spherical symmetry, named as not statable (no quotient 2-manifold, no area of orbit spheres at the
pins); (3) completeness of null infinity, the two affine lengths stated and the predicate of §5.2
named as not statable. No statable headline is absent. One-tactic probe: no declaration restates a
definition or follows from one library lemma.

## Bold README targets and the adversarial pass

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions: de Sitter, Hodge, double-null witnesses | N = n + 1; −D dt² + D⁻¹dr² + r²γ; v = 4u̲ | G = (n − n(n+1)/2)g = −(n(n−1)/2)g; g⁻¹(dt∧dr, dt∧dr) = −1 so ⋆(dt∧dr) = −r²vol; −2Ω²·2 du du̲ = −Ω²du dv | hold |
| 1.1 Trace form | general n ≥ 2 | tr T = −((n−1)/2)\|dφ\|² − (n+1)V; R = κ(\|dφ\|² + 2(n+1)V/(n−1)); Ric = κ(dφ² + (−1 + (n+1)/(n−1))V g) | holds |
| 1.1 Scaling Check | c ≠ 0 | T_{V_c}(cφ) = c²T_V(φ); V_c′(cφ) = cV′(φ) | holds |
| 1.2 Trace form, N = 4 | n = 3, potential V + Λ/κ | Ric = κ(T^EM + dφ²) + (Λ + κV)g; R = κ\|dφ\|² + 4(κV + Λ) | holds |
| 1.2 Spherical fields | f du∧dv + q vol | g⁻¹(du∧dv, du∧dv) = −4/Ω⁴, vol_g = (Ω²r²/2)du∧dv∧vol: ⋆(du∧dv) = −(2r²/Ω²)vol; d⋆F = 0 iff r²f/Ω² constant; Reissner–Nordström: du∧dv = (2/D)dt∧dr, F = −(e/r²)dt∧dr | holds |
| 1.2 Check, Kommemi's charge | F_uv = −Ω²e/(2r²) | 2r²Ω⁻²F_uv = −e | holds |
| 2.1 Isotropy, warped product, Checks | SO(3)/H ≅ S²; ℝP² orbits; de Sitter patch; Reissner–Nordström | H connected of dimension 1; area 2π\|x\|², r = \|x\|/√2, m = r/4; m = r³/2, ϖ_Λ = 0; m = M − e²/(2r), ϖ = M | hold |
| 2.1 definition | trivial action of SO(3) | every orbit a point, Γ = M | admitted: S01 |
| 2.2 Hawking mass, gauge | (f(u), h(v)) | g⁻¹(dr, dr) = −4Ω⁻²∂_u r∂_v r; Ω̃² = Ω²/(f′h′) | invariant |
| 2.2 (R3), (R4) | Reissner–Nordström–de Sitter, κ = 2 | −(D/4)D′ = (D/4)(2e²/r³ − 2M/r² + …) on both sides; −(D/4)D″ = D(M/r³ − 3e²/(2r⁴) + Λ/6) on both sides, the Λ term entering through m | hold |
| 2.2 (R3), (R4) from the Ricci components | AB and uv components against the trace form | 4rΩ⁻²∂_u∂_v r = κ(e²+p²)/(2r²) + (Λ+κV)r² − 2m/r; ∂_u∂_v log Ω² = −κ∂_uφ∂_vφ − κΩ²(e²+p²)/(2r⁴) + Ω²m/r³ | hold |
| 2.2 (R5), Raychaudhuri Check | — | −(4/(rΩ²))(∂_u∂_v(rφ) − φ∂_u∂_v r) = V′; L(θ) = (2/r)Ω⁻²∂_v(Ω⁻²∂_v r) − θ²/2 | hold |
| 3.1 Time orientation | X = (r²+a²)∂_t + a∂_φ | α(X) = ρ², β(X) = 0, g(X, X) = −Δ_rρ²/Ξ² | holds |
| 3.2 Principal null direction | all Δ_r | g_*(X, X) = −(ρ²/Ξ²)(Δ_r + 2(1 + Δ_r²)); against the block field: −Δ_rρ²/Ξ² − ρ²(1 + Δ_r²)/Ξ² < 0 | holds |
| 3.3 Kerr–Schild | general point, by hand | x dx + y dy = r sin²θ dr + (r²+a²)sinθcosθ dθ; y dx − x dy = a sin²θ dr − (r²+a²)sin²θ dφ_*; Ψ*ℓ = dv − a sin²θ dφ_* | holds |
| 3.3 Rotations | a⃗ = ae₃, a < 0 | (θ, φ) ↦ (π − θ, −φ) turns parameter \|a\| into a | holds |
| 3.4 Tortoise | D < 0; Angelopoulos–Kehle–Unger's u, v; negative mass | g(∂_u, ∂_v) = −D/2 > 0; −4D du dv, −4D dv² + 4dv dr; 1/D = 1 − 2\|M\|/(r + 2\|M\|) | hold |
| 3.5 Non-degeneracy remark | general M, e | (r⁻²D)′ = −2r⁻³ + 6Mr⁻⁴ − 4e²r⁻⁵ = −2r⁻⁵(r² − 3Mr + 2e²); positive at r₊, negative at r_c | holds; agrees with Hin18 Definition 3.1 as read |
| 3.5 Klein–Gordon Check | — | ω²R/D + r⁻²(r²DR′)′ − ℓ(ℓ+1)R/r² − m₀²R = 0 | holds |
| 3.5 classes of parameters | M = e = 0; M < 0, e = 0 | in none of the three; in "superextremal" | N01 |
| 4.1 constraints | κT − Λg in the units G = T | μ′ = κμ + Λ, J′ = κJ; Reissner–Nordström slice: 4m′/r² = 2e²/r⁴ = κ\|E\|² for κ = 2 | hold |
| 4.2 Checks | punctured Minkowski space; unit ball | s ↦ (1 + s, 0) misses {t = 0}; double cone | hold |
| 4.3 Raychaudhuri constraint | spherical reduction | (2/(Ω²r))(r″ − 2(log Ω)′r′) = −κΩ⁻²(φ′)², homogeneous under v = 4u̲ | (R2) |
| 4.3 Checks | Minkowski rectangle; violated constraint | r(u₁, 2) = (2 − u₁)/2 > 0 iff u₁ < 2; ∂_v²r = 2 | hold |
| 5.1 Causal type from curvature | Minkowski exterior, ρ = 1/r; de Sitter N = 4, N = 2 | g̃^{ρρ} = ρ², □̃ρ = ∂_ρ(ρ²) = 2ρ, 12ρ² − 12ρ² = 0; −12·(−1) = 12; 2cos²T + 2sin²T = 2 | holds |
| 5.1 Choice of conformal factor | on Ω = 0 | f⁻²g̃⁻¹(f dΩ, f dΩ) = g̃⁻¹(dΩ, dΩ) | holds |
| 5.2 Spherical case, Schwarzschild, Minkowski minus J⁺(0) | outgoing chart | g(Ω⁻²∂_v, 4∂_u) = −2; L̲ = c∂_r with 2c/D = −2; g(L̲, L̲) = −4D + 4D = 0; σ = −u₀/2 with v₀ = u₀ + 2r₀ > 0 | hold |
| 5.2 definitions | negation of incompleteness | for every A, eventually inf over S_s of ℓ ≥ A | equivalent to the limit form |
| 5.3 Checks: Kruskal; form (c) larger; (i), (ii) needed | U_K < 0, = 0, > 0; Q = (0,1)²; L-shaped Q; slit square | r → ∞, r = 2M, sup v = arctan(1/U_K) with r → 0; sup_v r = 1 + 1/(1−u); future of (¼, 1) inside [¼, ½) × [1, 2); the slit blocks (¼, ¼) | hold |
| 5.3 Reissner–Nordström Check | horizon | grad r = ∂_v + D∂_r; g(∂_v, −∂_r) = −1 so ∂_v is future null at D = 0 | holds |
| 5.3 route for form (d) | trivial action | "the centre is a timelike curve" fails | S01 |
| 5.4 Checks | Penrose factor | Ω_P r → (1 + q₀²)^(−1/2) from Ω_P = 2/((1+v²)(1+u²))^(1/2) | holds |
| 6.1 Check | Minkowski minus J⁺(0) | past-directed curves from p ∉ J⁺(0) stay outside J⁺(0) and reach {t = −1} | holds |
| 6.2 Strengths, Checks | C² ⊂ C^(1,1) ⊂ C^(0,1); r = 1 + u(v₀−v)^(1/2); 1 + \|u\|^α | §2.3 with k = 1 and k = 0; Γ^u_AB = 2r∂_v rγ_AB, ∫(v₀−v)⁻¹ = ∞; Γ^v_xx = ½∂_u(1 + \|u\|^α), ∫\|u\|^(2α−2) finite iff α > ½ | hold |
| addition 10.4 | N = 2; ℝ^(1,2) | T = −½E²g; trace ¼·(−2) = −½ | holds |

## Verified sound

- Declarations read: 24 of 24, with their elaborated types.
- Targets read: all 18 sections and the Conventions; the rows above were recomputed in this round,
  and the remaining Checks were read against the formulas of their sections with no disagreement.
- Checks tested by computation in this round: 41.
- Locators verified in the texts in this round: 9 (CCH12 §2.4 and (2.11); CD03 Appendix F, (F.1),
  (F.2); An25 (1.1) and the metric form of its §1.1; Hin18 Definition 3.1 and Proposition 3.2;
  Sbi26 Definition 1.1 and §2.1.2; CK26 Definitions 3.9–3.10; Luk18 Theorem 1).
- Sibling citations checked: the 31 rows above, each opened on main.
- Pinned declarations opened: `CovariantDerivative.derivBilinearTensor`,
  `CovariantDerivative.ricciTensor`, `TauCeti.Manifold.christoffelSecondKind`,
  `TauCeti.Manifold.LorentzianMetric`, `TauCeti.sphereRoundMetric`, `TauCeti.minkowskiForm`,
  `TauCeti.Manifold.LorentzianMetric.TimeOrientation.IsFutureCausal`; found by name:
  `Matrix.specialOrthogonalGroup`, `intervalIntegral.integral_eq_sub_of_hasDerivAt`,
  `Manifold.IsSmoothEmbedding`, `modelWithCornersEuclideanHalfSpace`, `LocallyLipschitzOn`,
  `extDeriv_apply`, `IsExtension`, `IsInextendible`, `warpedProdTangentSpace`.
- Ownership: the roadmaps on main and the open roadmap pull requests were searched for Hawking
  mass, area radius, Kerr–Newman, Kerr–Schild, tortoise, Reissner–Nordström, maximal globally
  hyperbolic development, conformal completion, null infinity, event horizon, black-hole region,
  weak null singularity, Einstein–scalar and Einstein–Maxwell. The only hits are
  LorentzianGeometry's scope sentence handing these to later roadmaps, the Minkowski null infinity
  of WaveEquationsOnLorentzianManifolds §11.2 (cited), and EinsteinConstraintEquations §11.1 and
  §11.3, which state the sources (μ, J) of the data and not the spacetime systems (cited for them).
  No second owner.
- Policy: no pull-request number, process narrative, machine path, extraction line number, `lemma`
  or `set_option` in the README, the Lean file or the addition; the change is the package folder
  with its one supplier addition.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass; the elaborated types were read.
- The Kerr–Newman–(anti-)de Sitter field equations for a ≠ 0 were not recomputed in this round
  (the a = 0 case was); round 1 checked them numerically in both passes.
- The three source issues that round 1 recorded (Vis07 (32)–(34), RSR23 Definition 1.1, DR08
  Appendix F.2) were not reopened in this round.
- Journal volumes and pages in the reference list were not compared with the publishers.

## Source issues

- none

## Copyright, licences and scope

Wording: the README's text was set beside CCH12 §2.4 (lines 198–216), CD03 Appendix F (lines
3574–3600), An25 §1 and §1.1 (lines 20–24, 61–75), Hin18 Definition 3.1 and Proposition 3.2 (lines
1238–1256), Sbi26 Definition 1.1 and §2.1.2 (lines 122–128, 189–199), CK26 Definitions 3.9–3.10
(lines 747–752) and Luk18 Theorem 1 (lines 165–173). No sentence is shared; the longest common runs
are formulas and standard names. Arrangement: Angelopoulos–Kehle–Unger has the largest share; its
contents run introduction and overview of the proof (§1), double-null gauge, the system,
Reissner–Nordström and the characteristic problem (§2), the main theorems (§3), the bootstrap (§4
on), while the README's layers run matter systems in every dimension, spherical symmetry, the
stationary families up to Kerr–Newman–de Sitter, Cauchy and characteristic developments, null
infinity, singular boundaries: no layer maps onto a run of its sections. Reuse: no table, figure or
list is taken over.

Source independence: 8 passages compared with 7 sources, none shared; largest share AKU26, 12 of 65 locators; contents compared with AKU26: independent.

Research link: the vocabulary is that of Angelopoulos–Kehle–Unger 2026 (extremal Reissner–Nordström), Chen–Klainerman 2026 and Hintz 2026 (event horizons), Hintz 2018 and Hintz–Vasy 2018 (Kerr–(Newman–)de Sitter stability), Rodnianski–Shlapentokh-Rothman 2023 and An 2025 (naked singularities), Luk 2018 and Sbierski 2026 (weak null singularities); rests on the README's Downstream consumers and the sources read.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: definitions, elementary facts and explicit computations; it proves no existence, stability or censorship theorem (README lines 41–42). Its sources are research articles and two surveys.
- **Scope.** The headline theorems of `Suggested.lean` are identities for explicit metrics on open subsets of ℝ⁴ and two affine lengths; the mass and null-infinity headlines are declared not statable at the pins.
- **Licence.** The reference list gives 2026 journal volumes for AKU26, CK26, Hin26, SRVdM26 and Sbi26; the texts read are the arXiv versions named there.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1c1f99b840f02001c8d5f2efe60c9aa9b1466158", "job": "RT-EinsteinEvolutionAndBlackHolesDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
