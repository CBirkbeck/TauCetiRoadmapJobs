<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35772#issuecomment-7768118043 -->
Red team round 2 pass b (claude) of 1c1f99b

Verdict: needs_changes

**Source independence:** 12 passages compared with 8 sources (AKU26, Hin18, RSR23, Sbi26, CK26, Kom13, Daf05, DR08), none shared beyond formulas and standard names; largest share AKU26, 14 of 83 named citations; contents compared with AKU26 (its §2 is preliminaries on the spherically symmetric system, Reissner–Nordström and the characteristic problem, §§3–9 its stability proof): independent, no layer maps onto a run of its sections.

**Research link:** the README's Downstream consumers and sources: the vocabulary is that of Angelopoulos–Kehle–Unger (2026) on extremal Reissner–Nordström, Chen–Klainerman (2026) and Hintz (2026) on event horizons, Hintz (2018) and Hintz–Vasy (2018) on Kerr–(Newman–)de Sitter, Rodnianski–Shlapentokh-Rothman (2023) and An (2025) on naked singularities, Luk (2018) and Sbierski (2026) on weak null singularities.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of a spherically symmetric spacetime in 2.1 admits the trivial action of SO(3), and the structure of the centre that 5.1 and 5.3 then use is neither assumed nor proved

   A reader who takes the definition as written gets objects for which later sentences are false, and an
   implementer of 5.3 meets a step with no owner. The definition (lines 241–243) asks for "a smooth
   action of SO(3) by isometries such that every orbit is either a point or a spacelike embedded
   2-sphere". The trivial action on any 4-dimensional spacetime satisfies this: every orbit is a point.
   Computed on Minkowski space with the trivial action: Γ = M, r ≡ 0, M ∖ Γ = ∅, Q = ∅; then in 5.1
   U = ∅ and ℐ⁺_Q = ∅, so form (d) of 5.3 gives E = ∅ and B = M, a black-hole region equal to the whole
   of Minkowski space. The text relies on the opposite: 5.1 takes "the centre, if any, as a boundary
   curve" of Q (line 905), and the route of 5.3 says "The centre is a timelike curve of codimension 3"
   (lines 1076–1077) to move timelike curves off it; for the trivial action the centre has codimension 0.
   For a nontrivial action the statement is true but it is not among the targets of 2.1 (Orientation,
   Isotropy, Local warped product, Mass in the quotient), and no supplier section cited there states it.
   The checks of 2.1 exclude projective-plane orbits but have no control for this case.

   The smallest repair: in line 242 write "a smooth nontrivial action of SO(3) by isometries" (SO(3) is
   simple, so the action is then faithful), and add one item to the Prove list of 2.1: Γ is a closed
   embedded totally geodesic submanifold each of whose components is a timelike geodesic, and every
   orbit near Γ is a 2-sphere. Route: an isometry of a connected Hausdorff spacetime is determined by
   its value and differential at one point (SemiRiemannianFoundations §2.4, §3.3, already cited), so at
   p ∈ Γ the isotropy representation of SO(3) on T_pM is faithful; its image is a compact connected
   subgroup of the Lorentz group, so it fixes a timelike vector (average a future timelike vector) and
   is the full rotation group of its orthogonal complement; the fixed vectors are that timelike line,
   and Γ near p is its image under the exponential map. Tested on the instance that refuted the
   original: the trivial action is now excluded, and for the rotations of Minkowski space the item gives
   Γ = {x = 0}, the t-axis, as the first check of 2.1 says. A negative-control check would read: the
   trivial action on Minkowski space has only point orbits and Γ = M, so a definition without
   "nontrivial" would give it form (d) with B = M.

One finding (P2), no small correction, one format note. Every repair of round 1 is in place and none
introduced an error. The whole README (1508 lines), the whole `Suggested.lean` (312 lines) and the
supplier addition were read. No Lean was run; each declaration's type was compared with the README
by reading it, and the library conventions were read at the pins.

## Round 1 repairs, finding by finding

| earlier remark | state at this head | witness (README line) |
|---|---|---|
| 1a F01 (P2): §6.2 redefined the Hölder classes of SemiRiemannianFoundations §2.3 | repaired | "the classes C^(0,1)_loc and C^(1,1)_loc of Lorentzian metrics are the Hölder classes C^(k,α)_loc of SemiRiemannianFoundations §2.3 with α = 1 and k = 0, 1" (1216–1217); Conventions "§6.2 adds extensions whose metric lies in the Hölder classes … of its §2.3" (101–102); Scope "with Γ-extensions for the locally Lipschitz classes of SemiRiemannianFoundations §2.3" (1316); §2.3 in the needs line of 6.2 (1248), Layer 6 Dependencies (1275), supplier list (1429). The supplier's §2.3 defines `C^{k,α}_loc` for `0 < α ≤ 1` in every signature. |
| 1a F02 = 1b F01 (P2): naturality of geodesics cited to SemiRiemannianFoundations §3.2 | repaired | "isometries preserve the Levi-Civita connection and so map geodesics to geodesics (SemiRiemannianFoundations §2.4, §3.3)" (263–264); "Isometric immersions of the same dimension preserve the Levi-Civita connection and commute with the exponential map (SemiRiemannianFoundations §2.4, §3.3)" (754–756); needs lines of 2.1, 4.2, 4.3 carry §2.4 and §3.3. The supplier's §3.3 states naturality "under local affine diffeomorphisms and restriction". The added clause "of the same dimension" is right and needed (an isometric immersion of a line onto a circle is not totally geodesic). |
| 1a C01: Maxwell and scalar normalisations attributed to Dafermos 2005 | repaired | "Kommemi and Dafermos 2005 write G = 8πT, and Dafermos 2005 leaves T general. Kommemi divides the Maxwell stress by 4π …" (66–68); Daf05 line 93 has T_vv, as the text now says. |
| 1a C02 = 1b C01: locators for the conformal completion | repaired | "the standard notion (compare Dafermos–Rodnianski §2.5 and Hintz 2026, the paragraph after Theorem 3.4, which use the boundary it produces)" (889–890). |
| 1a C03: null hypersurface of a continuous metric defined again | repaired | "*null* for a continuous g̃ in the sense of LorentzianGeometry §4.2, which allows continuous metrics" (1221–1222); the supplier's §4.2 opens "for a continuous nondegenerate `g`". LorentzianGeometry §1.3 is no longer cited anywhere; §1.2 is cited for orthochronous maps only (1410). |
| 1b C02: consumers that do not exist | repaired | "Roadmaps on the following results would state their theorems in this vocabulary" (1280), each bullet "would use". |
| 1b C03: "Q_max = R" presupposed existence | repaired | "R is a reduced development, and Q_max = R whenever Q_max exists" (860–861, 870). |
| 1a N01 = 1b N02: two uncited references | repaired | Chruściel–Lopes Costa–Heusler §2.4 and (2.11) at form (b) of 5.3 (1044); Chruściel–Delay Appendix F, (F.1)–(F.2) at the boosted family (512). |
| 1a N02 = 1b N03: unused `[FiniteDimensional ℝ E]` in Layer 5 of `Suggested.lean` | repaired | the `variable` line of `section Layer5` is `{E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]`, and `IsCoordinateGeodesicOn` and `forwardGeodesicTimes` use nothing else. |
| 1b N01: forward references outside the needs lines | repaired (differently, soundly) | the four pointers are marked "below" (153, 212, 401, 976); listing them in the needs lines would have made cycles, as the repair says. |
| 1a N03: lines for the supplier's own lists at the port | settled in the repair report as not actionable in the package; the reason holds (a package's addition is the unit alone) | not raised again |

## N01 — The Minkowski check of 5.4 points to "Ω = 1/r on the exterior (§5.1)" for a general n

The check of 5.1 it refers to (line 936) calls the factor ρ and is written for N = 4 (γ is the
metric of S²), while the check of 5.4 uses it for every n ≥ 2 to match WaveEquationsOnLorentzianManifolds
§11.3. The computation is the same with the round metric of S^(n−1); a clause saying so, or "ρ = 1/r",
would let the pointer be followed.

## Review of the supplier addition (WaveEquationsOnLorentzianManifolds §10.4)

The unit is the same text as in round 1; it was read again in full against the supplier on main.
Placement: Layer 10 of the supplier ends at `### 10.3 The Proca equation`, followed by `### Examples`;
the supplier's README does not mention `10.4` anywhere, so the id is free and the heading level matches.
Subject and generality: the Maxwell equations with a current, in every dimension N ≥ 2, with no
reference to this roadmap; it restates for a spacetime that need not be globally hyperbolic what
§10.1–§10.2 state under the layer's standing hypothesis, and says so. Not stated elsewhere: no other
roadmap on main or open head states the Maxwell tensor's trace or its divergence identity without a
Cauchy surface. Source line: "Hawking and Ellis, Chapter 4", the locator the supplier's own §10.2
gives. No record line, no gap wording, no hidden text. Values recomputed:

| statement | instance | value | result |
|---|---|---|---|
| trace (1 − N/4)F_αβF^αβ | ℝ^(1,2), F = dt ∧ dx | F_αβF^αβ = −2, trace = ¼·(−2) = −½ | as stated |
| trace | ℝ^(1,1), F = E dt ∧ dx | T = −½E²g, trace −E² = (1 − 2/4)(−2E²) | holds for N = 2 |
| dominant energy | ℝ^(1,1), same F | T(X, Y) = −½E²g(X, Y) ≥ 0 for future causal X, Y | holds for N = 2 |
| T(X, X) = ½(\|E\|² + \|B\|²) | unit timelike X, any N | \|E\|² + ¼(−2\|E\|² + 2\|B\|²) | as stated |
| divergence | Coulomb field on ℝ^(1,3) minus the time axis | dF = 0, ⋆F = ±q sinθ dθ ∧ dφ closed, j = 0, T(∂_t, ∂_t) = q²/(2r⁴) | as stated |
| not globally hyperbolic | diamond between (−2, ε, 0, 0) and (2, ε, 0, 0), 0 < ε < 2 | contains (0, δ, 0, 0) for every small δ > 0, reached along segments with x > 0; the limit is off the manifold | not compact, as stated |

The Riemannian metric g + 2X^♭ ⊗ X^♭ it cites is in the supplier's §5.1 (its `h_X`). No finding.

## Citations of other roadmaps

Every section of the package is new, so every supplier citation of a needs line is listed. Each cited
section was opened on main (LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations,
PositiveMass, WaveEquationsOnLorentzianManifolds).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor, vacuum with Λ, contracted Bianchi identity |
| 1.1 | LorentzianGeometry §2.1, §3.1, §4.1 | yes | yes | metric carrier; spacetimes; spacelike hypersurfaces and induced data |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | `□_g + m²`; the sign `□_g = −∇^μ∇_μ` is in its Conventions, cited as such |
| 1.1 | EinsteinConstraintEquations §1.1, §11.1 | yes | yes | μ = T(ν, ν), J = T(ν, ·); μ = ½(π² + \|dΨ\|²) + V(Ψ), J = π dΨ |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3, §10.2 | yes | yes | Hodge star α ∧ ⋆β = g⁻¹(α, β)vol_g, codifferential; the Maxwell tensor |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | in the package's addition | yes | trace, divergence identity, no global hyperbolicity; the id is free on main |
| 10.4 | LorentzianGeometry §§1.1–1.2 | yes | yes | the citation of the unit the package adds to WaveEquationsOnLorentzianManifolds: causal characters of vectors (§1.1); time cones and their closures, positive definiteness on the orthogonal complement of a timelike vector (§1.2), used for future causal `X, Y` and for `\|B\|` on `X^⊥`; the spacetime and its time orientation come from the supplier's own Conventions |
| 1.2 | SemiRiemannianFoundations §2.5, §2.6 | yes | yes | Bianchi; warped products |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | μ = ½(\|E\|² + \|B_m\|²), J = (E × B_m)^♭, n = 3 |
| 2.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | Schwarzschild exterior and de Sitter models; time orientation |
| 2.1 | SemiRiemannianFoundations §2.4, §2.6, §3.2–§3.3 | yes | yes | Levi-Civita under local isometries; warped products; geodesics and naturality |
| 2.2 | LorentzianGeometry §4.2, §8.2 | yes | yes | double null foliation: two optical functions with g⁻¹(du, du̲) < 0; null Raychaudhuri |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped-product curvature |
| 3.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | models for the checks |
| 3.1 | SemiRiemannianFoundations §2.5; WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Ricci tensor; Hodge star for the charge |
| 3.2 | LorentzianGeometry §3.1, §4.2 | yes | yes | time orientation by a timelike field; null hypersurface from g⁻¹(du, du) = 0 |
| 3.3 | LorentzianGeometry §1.2, §2.2 | yes | yes | time cones; Minkowski space |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | Schwarzschild exterior |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star; Klein–Gordon operator |
| 4.1 | EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3 | yes | yes | Φ with μ = Φ₀/2, J = Φ₁; Λ gives (2Λ, 0); weighted spaces for the interface check |
| 4.1 | LorentzianGeometry §4.1; PositiveMass §0.1 | yes | yes | induced data; `FiniteEndedAE n M t` with decay for \|α\| ≤ 2 |
| 4.2 | LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6 | yes | yes | Cauchy surfaces, global hyperbolicity, `D^+_D(S)` in subsets with boundary |
| 4.2 | SemiRiemannianFoundations §2.4, §2.7, §3.2–§3.3; EinsteinConstraintEquations §1.1 | yes | yes | extensions into connected Hausdorff manifolds; uniqueness of geodesics |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6 | yes | yes | foliations with corners; null expansion; domains of dependence in subsets |
| 4.3 | SemiRiemannianFoundations §2.4, §3.2–§3.3 | yes | yes | through the argument of 4.2 |
| 5.1 | LorentzianGeometry §3.3–§3.4, §5.4, §7.6 | yes | yes | causal relations, conformal transport, causal curves in M̃ |
| 5.1 | SemiRiemannianFoundations §2.5; WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | Λ-vacuum; Ω = cos T + cos R, ℐ^± = {T = ±(π − R)} |
| 5.2 | LorentzianGeometry §4.2–§4.3, §5.4 | yes | yes | null hypersurfaces, generators, affine parameters |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | maximal geodesics and uniqueness |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | push-up and J⁺(p) ⊆ closure of I⁺(p); achronal boundaries with empty edge |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | the limit r^((n−1)/2)u → (1 + q₀²)^(−(n−1)/4)ũ |
| 6.1 | LorentzianGeometry §3.2–§3.3, §7.6 | yes | yes | causal curves and concatenation |
| 6.2 | LorentzianGeometry §4.2, §7.4 | yes | yes | null hypersurfaces of continuous metrics; continuous inextendibility |
| 6.2 | SemiRiemannianFoundations §2.3, §2.7, §3.2 | yes | yes | Hölder classes; `IsExtension`; geodesics |

Dependency check, as run on this head:

    depcheck: 37 roadmaps, 143 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. PositiveMass, the last supplier, is earlier in the merge order.

## Declarations of `Suggested.lean`

Context: `section Layer1` has `V` normed over ℝ, then `E` finite-dimensional, `I`, `M` with
`[IsManifold I ∞ M]`; `section Layer3` has no variables; `section Layer5` has `E` normed over ℝ.

| declaration | context kept | instances and values | result |
|---|---|---|---|
| `maxwellStress` | `V` normed | ℝ^(1,1), F = E dt ∧ dx: F̂∂_t = E∂_x, F̂∂_x = E∂_t, tr F̂² = 2E²; T(∂_t, ∂_t) = E² + ¼·2E²·(−1) = ½E². General: F(v, F̂w) = F_vαF_w^α, tr F̂² = −F_αβF^αβ | equals the README formula |
| `fieldStrength` | `V` normed | DA(v)(w) − DA(w)(v); A = x dy on ℝ²: F(∂_x, ∂_y) = 1 = dA | equals `extDeriv` on (v, w) |
| `metricDivergence` | `E` finite-dimensional, `M` smooth | `derivBilinearTensor F x` takes (σ, τ, v) to (∇_vF)(σ, τ) (read at the pin); `.flip w` is u ↦ (v ↦ (∇_vF)(u, w)); the trace after g⁻¹ is g^(μν)(∇_νF)(e_μ, w) = ∇^μF_μw | the docstring's index order is right; δF = −div F |
| `knadsXi`, `knadsRhoSq`, `knadsDeltaR`, `knadsDeltaTheta` | none | Λ = −3, a = ½, e = 1: Ξ = ¾, Δ_r = (r² + ¼)(1 + r²) − 2Mr + 9/16; Δ_θ = sin²θ + Ξcos²θ ≥ min(1, Ξ) | equal the README |
| `knadsAlpha`, `knadsBeta` | none | α ∧ β = −ρ² dt ∧ dφ | equal the README |
| `knadsMetric` | none | a = e = Λ = 0: −(1 − 2M/r)dt² + (1 − 2M/r)⁻¹dr² + r²γ; t = Ξ·(Carter's t) turns Carter's form into this one with charge term Ξ²e² | equals the README |
| `kerrStarMetric` | none | on a block α = α_* − (Ξρ²/Δ_r)dr, β = β_*; the dr² terms cancel; a = e = Λ = 0: −(1 − 2M/r)dv² + 2dv dr + r²γ | equals the README |
| `knadsPotential` | none | A − A_* = (Ξer/Δ_r)dr | equals the README |
| `kerrStarChart` | none | x + T(r)e₀ + P(r)e₃ | equals the README |
| `exists_lorentzianMetric_knadsMetric` | explicit | coframe entries −Δ_r/(Ξ²ρ²), ρ²/Δ_r, ρ²/Δ_θ, Δ_θ sin²θ/(Ξ²ρ²): one negative entry for either sign of Δ_r; analytic where ρ²Δ_r ≠ 0, sinθ ≠ 0 | true as typed |
| `det_knadsMetric` | explicit | (−sin²θ/Ξ⁴)·(ρ²)² ; at sinθ = 0 both sides are 0 (Δ_θ > 0 from Ξ > 0) | true as typed, also on the axis value of θ |
| `knadsMetric_einsteinMaxwell` | explicit, `cov` smooth and Levi-Civita | trace form in N = 4: R = 4Λ, Ric = 2T^EM + Λg; `ricciTensor` is tr(w ↦ R(w, u)v) at the pin; a = Λ = 0: Reissner–Nordström with D = 1 − 2M/r + e²/r² | README statement |
| `exists_lorentzianMetric_kerrStarMetric` | explicit | det g_* = −ρ⁴sin²θ/Ξ⁴ ≠ 0; Δ_r is never the zero polynomial (Λ = 0 leaves the coefficient 1 of r²), so every open set meets {Δ_r ≠ 0} and the signature is constant | true as typed |
| `kerrStarMetric_einsteinMaxwell` | explicit | holds on the dense set {Δ_r ≠ 0} by pull-back, extends by continuity; M = e = 1, a = Λ = 0: Δ_r = (r − 1)², smooth at r = 1 | README statement |
| `kerrStarChart_pullback` | explicit | α_*(DΨv) = α(v) + (T′ − a sin²θ P′)v₁ = α(v) + (Ξρ²/Δ_r)v₁; β_*(DΨv) = β(v) + (aT′ − (r² + a²)P′)v₁ = β(v) | both conjuncts hold |
| `kerrStarMetric_inverse_dr_dr` | explicit | Boyer–Lindquist g⁻¹(dr, dr) = Δ_r/ρ², r unchanged by the chart, rational identity where sinθ ≠ 0; Schwarzschild: 1 − 2M/r | true as typed |
| `IsCoordinateGeodesicOn` | `E` normed | `christoffelSecondKind` at the pin is g⁻¹(½(Dg(u)(v, ·) + Dg(v)(u, ·) − Dg(·)(u, v))); ingoing form: Γ(∂_r, ∂_r) = g^(ab)∂_r g_(br) = 0 | the geodesic equation of the README |
| `forwardGeodesicTimes` | `E` normed | line γ(σ) = p − σD(r₀)e₁ in U; ODE uniqueness for twice-differentiable solutions on the open set where g is smooth and nondegenerate | supremum is ℓ(p), resp. ℓ_E(p) |
| `schwarzschild_affineLength` | explicit | r₀ = 4M: exits {r > 0} at σ = r₀/D(r₀) = 8M and {r > 2M} at σ = (r₀ − 2M)/D(r₀) = 4M; both values lie in the set | both `IsLUB` hold |
| `minkowski_affineLength` | explicit | p = (v₀, r₀), 0 < v₀ < 2r₀: exits {v < 2r} at σ = r₀ − v₀/2 < r₀; with v₀ < 0 the exit would be at r = 0, σ = r₀, so `hv` is needed | true as typed |

Headline theorems of the README (its three summary statements): the Kerr–Newman–(anti-)de Sitter
statement is stated by seven theorems; the Gauss charge and the axis extension are named in the module
docstring as not statable (no Hodge star of a metric on a manifold, no metric on ℝ × I × S² in
polar-regular charts at the pins: no such declaration was found there). Mass in spherical symmetry is
named as not statable (quotient 2-manifold and orbit areas are absent at the pins). Completeness of
null infinity is stated by two theorems on the roadmap's own metrics, with the predicate of 5.2 named
as not statable. No declaration follows by one tactic or restates a definition; nothing is padding.
All 24 Lean names occur in the README and the README names no declaration of its own that the file
lacks.

## Bold README targets and the adversarial pass

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| Conventions, Λ witness | de Sitter radius 1, N = 4 | Ric = 3g, R = 12, Λ = 3 | holds | none |
| Conventions, Hodge witness | −D dt² + D⁻¹dr² + r²γ | ⋆(dt ∧ dr) = −r²vol; F = −(e/r²)dt ∧ dr has ⋆F = e vol | holds | none |
| Conventions, couplings | An25 (1.1); Kommemi (21) | G = T, κ = 1; −4πrΩ⁻²(∂_vφ)² = −(κ/2)… at κ = 8π | holds | none |
| 1.1 trace form | general n | tr T = −((n − 1)/2)\|dφ\|² − (n + 1)V; Ric = κ(dφ ⊗ dφ + (2V/(n − 1))g) | holds | none |
| 1.1 divergence; scaling | c = √2 | (□φ − V′)∂_νφ; T_(V_c)(cφ) = c²T, V_c′(cφ) = cV′(φ) | holds | none |
| 1.1 induced sources | unit normal ν | T(ν, ν) = π² + ½(−π² + \|dΨ\|²) + V | holds | none |
| 1.2 trace form N = 4 | (2, 0, 0); N = 3 control | R = κ\|dφ\|² + 4(κV + Λ); trace −½ for N = 3 | holds | none |
| 1.2 spherical fields | f du ∧ dv + q vol | ⋆(du ∧ dv) = −(2r²/Ω²)vol, ⋆vol = (Ω²/(2r²))du ∧ dv; T_uv = Ω²(e² + p²)/(4r⁴), T_AB = ((e² + p²)/(2r²))γ, F² = 2(p² − e²)/r⁴, trace 0 | holds | none |
| 1.2 charge signs | Kommemi (16) | Q_e = 2r²Ω⁻²F_uv = −e | holds | none |
| 2.1 definition | trivial action on Minkowski space | Γ = M, Q = ∅, form (d): B = M | admits a wrong model | S01 |
| 2.1 isotropy, warped product | O(2) isotropy; ℝP² orbits | area 2π\|x\|², r = \|x\|/√2, m = r/4 on a flat spacetime | excluded by "2-sphere" | none |
| 2.1 masses | Schwarzschild, de Sitter patch, Reissner–Nordström | m = M; m = r³/2, ϖ_Λ = 0; ϖ = M for κ = 2 | holds | none |
| 2.2 Ricci components | Schwarzschild, Ω² = D, ∂_v r = −∂_u r = D/2 | ∂_u∂_v r = −DM/(2r²), ∂_u∂_v log D = DM/r³; Ric_uv = 0, Ric_AB = 0 | holds | none |
| 2.2 (R3), (R4), (R5) | derived from the trace form | (R4): the two charge terms add to −κΩ²(e² + p²)/(2r⁴), the Λ + κV terms cancel; wave operator −(4/(rΩ²))(∂_u∂_v(rφ) − φ∂_u∂_v r) | holds | none |
| 2.2 mass equations | differentiate m, insert (R2), (R3) | ∂_vϖ_Λ = −κr²Ω⁻²∂_u r(∂_vφ)² + (κ/2)V r²∂_v r | holds | none |
| 2.2 gauge | (f(u), h(v)) | Ω̃² = Ω²/(f′h′), m unchanged | holds | none |
| 3.1 determinant, axis, time orientation | θ → 0; (r² + a²)∂_t + a∂_φ | −ρ⁴sin²θ/Ξ⁴; ((r² + a²)/Ξ)(dθ² + θ²dφ²); α = ρ², β = 0, length −Δ_rρ²/Ξ² | holds | none |
| 3.1 charges | r < 0, Δ_r < 0; Carter frame | ∫(r² − a²x²)(r² + a²)/(r² + a²x²)² dx over [−1, 1] = 2; charge Ξe/Ξ = e for either sign of r | holds | none |
| 3.1 checks | Λ = −3, a = ½; Λ = −3, a = 1 | Ξ = ¾, 9/16, 4/3; Ξ = 0 | hold | none |
| 3.2 principal null direction | any Δ_r | g_*(X, X) = −(ρ²/Ξ²)(Δ_r + 2 + 2Δ_r²) < 0; g_*(X, −∂_r) = −ρ²/Ξ; against the block field: −ρ²(Δ_r + 1 + Δ_r²)/Ξ² < 0 | holds | none |
| 3.2 outgoing charts; Chen–Klainerman (2.10) | β_* = aα_* − ρ²dφ_* | cross term −(2/Ξ)α_♯dr; −(1 − 2Mr/ρ²)α_*² + 2α_*(dr − a sin²θ dφ_*) + ρ²(dθ² + sin²θ dφ_*²) | holds | none |
| 3.3 Kerr–Schild | general point; (r − ia) variant | Ψ*ℓ = dv − a sin²θ dφ_* = α_*; with (r − ia) and +a(y dx − x dy) at (1, π/2), a = 1: dv − dr − dφ | holds | none |
| 3.3 rotations | â = e₁, R₁, R₂ = R₁T | cosθ pulls back to −ω₁ and to ω₂; with R⁻¹e₃ = â to ω₁ | holds | none |
| 3.4 tortoise | Schwarzschild, subextremal, extremal, negative mass, de Sitter | r + 2M log(r − 2M); partial fractions; r + 2M log(r − M) − M²/(r − M); finite at 0; artanh r | hold | none |
| 3.5 non-degeneracy | M = 1, e = 0, Λ = 1/10 and 1/9 | (r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²); r³ − 30r + 60 at 2.56: −0.02, at 3.73: 0.0; (r − 3)²(r + 6) | holds | none |
| 3.5 Klein–Gordon modes | ψ = rR | V = D(ℓ(ℓ + 1)/r² + D′/r + m₀²) | holds | none |
| 4.1 constraints | de Sitter slice; doubled Reissner–Nordström slice | Φ = (6, 0); scalar curvature 2e²/r⁴ = κ\|E\|² at κ = 2, div E = 0 | hold | none |
| 4.2 rigidity, uniqueness | Minkowski into itself; slab; punctured space | only the identity; proper extension; a past-inextendible curve missing {t = 0} | hold | none |
| 4.3 Raychaudhuri constraints | spherical reduction, v = 4u̲ | ∂²r − 2∂ log Ω ∂r = −(κ/2)r(∂φ)², scale-invariant, so (R2) | holds | none |
| 5.1 curvature law | N = 4 Minkowski exterior; N = 2 de Sitter | 12ρ² − 12ρ² = 0; 2cos²T + 2sin²T = 2 | holds | none |
| 5.1 causal type | Λ-vacuum | g̃⁻¹(dΩ, dΩ) = −2Λ/((N − 1)(N − 2)); −1 for N = 4, Λ = 3 | holds | none |
| 5.2 spherical case | −Ω²du dv + r²γ | g(Ω⁻²∂_v, 4∂_u) = −2 | holds | none |
| 5.2 spheres matter | s′ = r₁ + (r − r₁)/f | X^A = (2(r − r₁)/(f²r²))∇^Af | holds | none |
| 5.3 form (d) inside (c) | the three examples with χ | (¼, 1): future over [¼, ½) × [1, 2), r ≡ 1; slit square: future of (¼, ¼) stays in u < ½; r = 1 + v/(1 − u): U = ∅ | hold | none |
| 5.3 Schwarzschild, Reissner–Nordström | Kruskal; dr = g(∂_v + D∂_r, ·) | E = {r > 2M}; ∂_v future null at D = 0 | hold | none |
| 5.4 weight, Minkowski | Ω_P = 2cos p cos q | Ω_P·r → (1 + q₀²)^(−1/2) | holds | N01 |
| 6.1 checks | negative mass; Minkowski minus J⁺(0) | r_*(0) finite; {t = −1} is a Cauchy surface, extension proper | hold | none |
| 6.2 threshold | 1 + \|u\|^α | ∫\|u\|^(2α−2) finite exactly for α > ½ | holds | none |

## Verified sound

- Declarations read: 24 of 24, each against its README statement and against the pinned definitions
  it uses (`CovariantDerivative.derivBilinearTensor`, `CovariantDerivative.ricciTensor`,
  `TauCeti.Manifold.christoffelSecondKind`, `TauCeti.Manifold.LorentzianMetric`, Mathlib `extDeriv`).
- Targets read: 18 sections, 58 Prove items, every route.
- Checks tested: 101 read, 95 recomputed (not recomputed: Luk's (10)–(11) in the gauge Ω = 1, the two
  Killing-field remarks, the interface check with weighted spaces beyond the exponent count, the
  product-causality check, and the comparison with Angelopoulos–Kehle–Unger Remark 3.1).
- Locators verified in the texts this round: 22, in 11 sources (An25 (1.1) and §2.2; Vis07 (3), (32)–(34);
  Hin18 Definition 3.1, Proposition 3.2, (3.19), the potential and the charge integral; AKU26 §2.1.1,
  (2.1)–(2.5), Definition 2.1, (2.13)–(2.19), (2.26), Definition 2.4, Proposition 2.6; CK26 (2.10),
  Definitions 3.9–3.10; RSR23 Definition 1.1 and the paragraph after it; Sbi26 Definition 1.1, §2.1.2;
  Kom13 (16), Theorem 1.1 part III; Daf05 (2), §5, §5.4; DR08 Appendix F.2; Luk18 Theorem 1).
- Sibling citations checked: 33 rows above, all found and stating what is used.
- Ownership: no roadmap on main or at an open head states Kerr–Schild forms, the Reissner–Nordström
  family, tortoise coordinates, the Hawking mass, conformal completions, naked singularities or maximal
  developments; LorentzianGeometry's scope assigns them to its consumers. No name of `Suggested.lean` is
  declared by another roadmap's file.
- Policy: no pull-request number, process narrative, `lemma`, `set_option`, sorry'd data, machine path
  or algorithm in the README, the Lean file or the addition.

## Not verifiable

- That the file elaborates: no Lean was run in this pass; the repair report records a clean
  elaboration with nine `sorry` warnings.
- The field equations of 3.1 for a ≠ 0 were not recomputed in full; the cases a = 0 (all Λ, e) and the
  identification with Carter's form by t ↦ Ξt were.
- Luk 2012 (8)–(11), Hintz–Vasy (3.1) and §3.2, Chruściel–Delay (F.1)–(F.2), Hintz 2026 after
  Theorem 3.4, Sbierski 2016 Theorem 2.8 and Shlapentokh-Rothman–Van de Moortel (1.4) were not opened
  this round; round 1 records them as read.

## Source issues

- **Misprint** in Vis07 at equations (32) and (34), printed pages 10–11: the source says the Kerr–Schild null form has +a(y dx − x dy) with x + iy = (r − ia)e^(iφ)sinθ; it should be −a(y dx − x dy) with (34) as printed, which alone pulls back to du + a sin²θ dφ of (3); affects a stated result.
- **Gap** in RSR23 at Definition 1.1: the source says the future null vector transversal to H with product −2 against the generator is unique; it should add normality to the spheres S_v, since such vectors form a two-parameter family; affects nothing.
- **Misprint** in DR08 at Appendix F.2, printed page 105: the source says the metric is minus (1 − 2M/r) times (−dt² + dr*²) plus the sphere part; it should be (1 − 2M/r)(−dt² + dr*²) plus the sphere part; affects nothing.

Source independence: 12 passages compared with 8 sources (AKU26, Hin18, RSR23, Sbi26, CK26, Kom13, Daf05, DR08), none shared beyond formulas and standard names; largest share AKU26, 14 of 83 named citations; contents compared with AKU26 (its §2 is preliminaries on the spherically symmetric system, Reissner–Nordström and the characteristic problem, §§3–9 its stability proof): independent, no layer maps onto a run of its sections.

Research link: the README's Downstream consumers and sources: the vocabulary is that of Angelopoulos–Kehle–Unger (2026) on extremal Reissner–Nordström, Chen–Klainerman (2026) and Hintz (2026) on event horizons, Hintz (2018) and Hintz–Vasy (2018) on Kerr–(Newman–)de Sitter, Rodnianski–Shlapentokh-Rothman (2023) and An (2025) on naked singularities, Luk (2018) and Sbierski (2026) on weak null singularities.

## For the human reviewers

- **Scope.** The roadmap proves no theorem of the cited research papers; it states their definitions with elementary facts and worked examples. Whether a dictionary of this kind is a roadmap is a human's decision (README lines 41–42).
- **Licence.** `sources.toml` records all 20 sources as certified arXiv texts; three journal references carry the year 2026 with volume numbers only (README lines 1467–1481), which could not be checked against the published versions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1c1f99b840f02001c8d5f2efe60c9aa9b1466158", "job": "RT-EinsteinEvolutionAndBlackHolesDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
