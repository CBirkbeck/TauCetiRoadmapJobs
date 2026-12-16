<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35772#issuecomment-7764391395 -->
Red team round 1 pass b (claude) of acab4b3

Verdict: needs_changes

**Source independence:** 14 passages compared with 14 sources, none shared beyond formulas and standard names; largest share AKU26, 12 of 63 locators; contents compared with AKU26 (its §2 is the system in spherical symmetry, Reissner–Nordström, the characteristic problem; §3 on is its proof): independent, no layer maps onto a run of its sections.

**Research link:** The vocabulary is that of Angelopoulos–Kehle–Unger 2026 (extremal Reissner–Nordström stability), Hintz–Vasy 2018 and Hintz 2018 (Kerr–(Newman–)de Sitter stability), Chen–Klainerman 2026 and Hintz 2026 (event horizons), Rodnianski–Shlapentokh-Rothman 2023 and An 2025 (naked singularities), Luk 2018 and Sbierski 2026 (weak null singularities); rests on the README's sources, read at the cited locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two proof routes take the naturality of geodesics under isometries from SemiRiemannianFoundations §3.2, which does not state it; §3.3 does

   An implementer who opens the cited section to prove the local warped-product theorem of 2.1 or the
   rigidity of extensions of 4.2 (and, through it, of 4.3) finds no statement to apply. The route of
   2.1 (line 262) says "isometries map geodesics to geodesics (SemiRiemannianFoundations §3.2)", and
   the route of 4.2 (lines 747–750) uses "isometric immersions commute with the exponential map" with
   only §3.2 in its `*Needs:*` line (lines 268–269 and 754–755). On main, `TauCetiRoadmap/SemiRiemannianFoundations/README.md`
   §3.2 defines the geodesic predicate, the spray, the unique maximal geodesics on a Hausdorff manifold,
   the flow and the exponential map, with the rescaling law and `d(exp_p)_0 = id`; it has no naturality
   statement. The statement used is in §3.3 of the same roadmap ("naturality under local affine
   diffeomorphisms and restriction" of the flow and the exponential map). The uniqueness half of both
   routes (the Hausdorff remark of 4.2) is correctly cited to §3.2. Smallest repair: in the route of
   2.1 cite "§3.2–§3.3", and add `SemiRiemannianFoundations §3.3` to the `*Needs:*` lines of 2.1 and
   4.2, to the Dependencies of Layers 2 and 4, and as a line "§3.3 (naturality of the geodesic flow and
   exponential map under local affine diffeomorphisms): 2.1, 4.2, 4.3" under
   `### From TauCetiRoadmap.SemiRiemannianFoundations`. The supplier is on main and earlier in the
   merge order, so no dependency edge changes.

One finding (P2, a one-line repair), three small corrections and three format notes. No stated
result was found false: every formula, Check and Lean statement that could be computed was
computed, and the values are in the tables below.

## C01 — The two locators given for the definition of a conformal completion use the notion but do not define it

In 5.1 (lines 876–877) the five-clause definition is followed by "(Dafermos–Rodnianski §2.5;
Hintz 2026 Theorem 3.4 and the paragraph after it)". A reader who looks there for the clauses finds
none: DR08 §2.5 (DR08 lines 594–660) introduces ℐ± as boundary components of the image of a bounded
conformal map of the two-dimensional quotient and then defines the black-hole region; Hin26 line
369 speaks of "the conformal boundary" of the de Sitter and anti-de Sitter cases without defining a
completion. The definition in the README is the standard one and is correct as written. Would
"(the notion that Dafermos–Rodnianski §2.5 and Hintz 2026, the paragraph after Theorem 3.4, use)"
do, or a textbook locator for the definition itself?

## C02 — "Downstream consumers" speaks of roadmaps that state their theorems in this vocabulary; none exists

Lines 1264–1278 say "Roadmaps on the following results state their theorems in this vocabulary" and
then "uses" for each of eight items. A search of the roadmaps on main and of the open roadmap pull
requests for Kerr–Newman, Hawking mass, Kerr–Schild, tortoise coordinates, weak null singularities,
black-hole regions and maximal globally hyperbolic developments finds only the scope sentences of
LorentzianGeometry that assign these notions to later roadmaps. The list is a list of results, not
of roadmaps. "Roadmaps on the following results would state their theorems in this vocabulary",
with "would use", says what is true.

## C03 — The two Checks "Q_max = R" in 4.3 presuppose that Q_max exists, which the scope section places outside the roadmap

The Minkowski Check (line 851) and the Reissner–Nordström Check (line 860) conclude "Q_max = R"
from the fact that the explicit functions solve (R1)–(R5) on all of R. By the definition at lines
821–822 that inference is valid once a maximal reduced domain exists: it then contains the reduced
development with domain R. Existence is "Outside this roadmap" (line 1333), and without it the
Checks show only that R is a reduced development. Writing "so R is a reduced development, and
Q_max = R whenever Q_max exists" keeps both Checks inside what the roadmap proves.

## N01 — Three forward references are not in the `*Needs:*` lines

3.1 time-orients the blocks with Δ_r < 0 "as in §3.2" (line 396); 5.2 identifies E-completeness for
"E of form (d) of §5.3" (line 963); the Checks of 1.1 and 1.2 quote (R1), (R2) of §2.2 (lines 150,
209). None creates a cycle (each is a remark or a Check); list them as "§3.2 (time orientation of
the remaining blocks)", "§5.3 (comparison only)" and "§2.2 (Checks)".

## N02 — Two entries of the References are cited nowhere in the text

Chruściel–Lopes Costa–Heusler (CCH12) and Chruściel–Delay (CD03) appear only in the reference list
(lines 1469–1470, 1479–1481). Cite them where they are used or drop them.

## N03 — The section variable `[FiniteDimensional ℝ E]` of Layer 5 in `Suggested.lean` is used by no declaration

`IsCoordinateGeodesicOn` and `forwardGeodesicTimes` (lines 272, 281) do not need it and their
elaborated types do not carry it; the two theorems are stated on `EuclideanSpace ℝ (Fin 4)`. The
line can lose the instance.

## The declarations of `Suggested.lean`

24 declarations (15 definitions with real bodies, 9 theorems with `sorry`). The type of each, with
the section variables it keeps, was compared with its README statement; nothing differs. No Lean
was run in this pass, which is read-only.

| declaration | section and context | values computed | result |
|---|---|---|---|
| `maxwellStress` | Layer 1; `V` normed space | on ℝ^(1,1), F = E dt∧dx: F̂^x_t = F̂^t_x = E, tr F̂² = 2E², T(∂_t,∂_t) = E² − ½E² = ½E²; wrong-sign variant 3E²/2 | equals F_vαF_w^α − ¼G F² |
| `fieldStrength` | Layer 1 | `extDeriv_apply` at n = 1: D(A(w))(v) − D(A(v))(w) | agrees with `extDeriv` |
| `metricDivergence` | Layer 1; manifold `M`, `[FiniteDimensional ℝ E]` kept | `derivBilinearTensor F x` has argument order (σ, τ, v) ↦ (∇_v F)(σ, τ); `.flip w` gives σ ↦ (v ↦ (∇_vF)(σ, w)); trace after g⁻¹ is ∇^μF_μw | matches docstring and README |
| `knadsXi`, `knadsRhoSq`, `knadsDeltaR`, `knadsDeltaTheta`, `knadsAlpha`, `knadsBeta` | Layer 3, no variables | Λ = −3, a = ½, e = 1: Ξ = ¾, Δ_r = (r² + ¼)(1 + r²) − 2Mr + 9/16 | as README 3.1 |
| `knadsMetric`, `kerrStarMetric`, `knadsPotential`, `kerrStarChart` | Layer 3 | a = e = Λ = 0: −(1 − 2M/r)dt² + … and −(1 − 2M/r)dv² + 2dv dr + r²γ; cross term (1/Ξ)(α⊗dr + dr⊗α) is the symmetric product (2/Ξ)α dr | as README 3.1, 3.2 |
| `exists_lorentzianMetric_knadsMetric` | Ξ > 0, U open in {0 < θ < π, ρ²Δ_r ≠ 0} | coframe (α, dr, dθ, β) diagonal, one negative entry for either sign of Δ_r; Δ_θ ≥ min(1, Ξ) | true |
| `det_knadsMetric` | Ξ > 0, ρ² ≠ 0, Δ_r ≠ 0, no condition on θ | five parameter points (Λ = 0.3, −1.5, 0, 0, 0.2; r = 1.7, 1.3, −1.3, 2.3, 0.8): det g + ρ⁴sin²θ/Ξ⁴ ≤ 4·10⁻¹⁵; at sinθ = 0 both sides 0 | true |
| `knadsMetric_einsteinMaxwell` | as above, `g`, Levi-Civita `cov` | same five points, Δ_r of both signs, r < 0 included: max over components of Ric − Λg − 2T^EM is ≤ 1.5·10⁻¹⁴ with Ricci entries up to 4.96; ∇^μF_μν ≤ 1.3·10⁻¹⁵ | true; Ξ²e² and coupling 2 confirmed (Λ ≠ 0 points have Ξ ≠ 1) |
| `exists_lorentzianMetric_kerrStarMetric` | Ξ > 0, ρ² ≠ 0, no condition on Δ_r | det g_* + ρ⁴sin²θ/Ξ⁴ ≤ 4·10⁻¹⁵ at the five points | true |
| `kerrStarMetric_einsteinMaxwell` | same | Ric − Λg_* − 2T^EM ≤ 1.8·10⁻¹⁵, div F_* ≤ 8.4·10⁻¹⁶ | true |
| `kerrStarChart_pullback` | Ξ > 0, ρ²Δ_r ≠ 0, `HasDerivAt` for T, P | α_* pulls back to α + (Ξρ²/Δ_r)dr; −(Δ_r/Ξ²ρ²)(α + Ξρ²dr/Δ_r)² + (2/Ξ)(α + Ξρ²dr/Δ_r)dr = −(Δ_r/Ξ²ρ²)α² + (ρ²/Δ_r)dr²; A_* ↦ A − (Ξer/Δ_r)dr | true; at Ξ = 0 the Lean junk values make it false, so `hΞ` is needed |
| `kerrStarMetric_inverse_dr_dr` | Ξ > 0, ρ² ≠ 0, sinθ ≠ 0 | g_*^(rr) − Δ_r/ρ² ≤ 4.4·10⁻¹⁶ at the five points | true |
| `IsCoordinateGeodesicOn`, `forwardGeodesicTimes` | Layer 5 | `christoffelSecondKind` is G⁻¹(½(D_u g(v,·) + D_v g(u,·) − D_· g(u,v))), so ∇_uV = DV(u) + Γ(u,V) | the standard equation; the pinned geodesic predicate `TauCeti.Manifold.IsGeodesicCurveOn` is Riemannian only, so no duplication |
| `schwarzschild_affineLength` | M > 0, r₀ > 2M | g_rr = 0, g_vr = 1 give Γ(∂_r, ∂_r) = 0; line r = r₀ − D(r₀)σ leaves {r > 0} at r₀²/(r₀ − 2M) and {r > 2M} at r₀; r₀ = 4M: 8M and 4M | true; the set of times is (0, σ*] by uniqueness on the open set |
| `minkowski_affineLength` | 0 < v₀ < 2r₀ | r = r₀ − σ meets v = 2r at σ = r₀ − v₀/2; for v₀ ≤ 0 the line would reach r = 0 first, so `hv` is needed | true |

Padding probe: no declaration follows from one library lemma or restates a definition. Headline
theorems: 1 (Kerr–Newman–(anti-)de Sitter) is stated by seven theorems; 3 (completeness of null
infinity) by two; 2 (mass in spherical symmetry) is named in the module docstring as not statable,
with the missing carriers (the quotient 2-manifold, the area of orbit spheres). The Gauss charge and
the axis extension are named there as well.

## The adversarial pass on the README targets

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions: de Sitter witness | N = n + 1 | Ric = ng, R = n(n+1), G = −(n(n−1)/2)g; N = 4: Λ = 3 | holds |
| Conventions: couplings | Kommemi (20)–(21), AKU (2.9), An (1.1) | −4πr = −(κ/2)r gives κ = 8π; AKU κ = 2; An κ = 1; 8πφ_K² = 2φ₂² | holds |
| Conventions: Hodge witness | −D dt² + D⁻¹dr² + r²γ | g⁻¹(dt∧dr, dt∧dr) = −1, vol = r²dt∧dr∧vol_(S²): ⋆(dt∧dr) = −r²vol_(S²) | holds |
| Conventions: double-null | An/Luk normalisation | −2Ω²(du⊗du̲ + du̲⊗du) = −4Ω²du du̲ = −Ω²du dv for v = 4u̲ | holds |
| 1.1 trace form, divergence | general n ≥ 2; V = 0; constant φ; scaling c = √2 | tr T = −((n−1)/2)\|dφ\|² − (n+1)V; Ric = κ(dφ⊗dφ + 2V/(n−1) g); V_c′(cφ) = cV′(φ) | holds |
| 1.1 induced sources | κ = 1 | T(ν,ν) = π² + ½(−π² + \|dΨ\|²) + V | equals EinsteinConstraintEquations §11.1 |
| 1.2 trace form in dimension 4 | N = 4; N = 3 control | R = κ\|dφ\|² + 4(κV + Λ); on ℝ^(1,2), tr T = −½ | holds; control fails as stated |
| 1.2 spherical fields | f du∧dv + q vol | ⋆(du∧dv) = −(2r²/Ω²)vol, ⋆vol = (Ω²/2r²)du∧dv; T_uv = Ω²(e²+p²)/(4r⁴), T_AB = ((e²+p²)/2r²)γ, F² = 2(p²−e²)/r⁴; on Reissner–Nordström F = −(e/r²)dt∧dr | holds |
| 1.2 induced sources | N = 4 | T(ν,X) = ε(E, B_m, X) | equals EinsteinConstraintEquations §11.3 |
| 2.1 isotropy, warped product | SO(3)/SO(2) versus SO(3)/O(2) | fixed set of H in an orbit is two points, so Fix(H) → W is a double cover, trivial over contractible W; ℝP² control: r = \|x\|/√2, m = r/4 | holds |
| 2.1 Checks | Minkowski, Schwarzschild, de Sitter, Reissner–Nordström | m = 0; M; r³/2 with ϖ_Λ = 0; M − e²/2r with ϖ = M | hold |
| 2.2 Ricci components | random double-null metric (Ω² = exp(0.3uv + 0.2u − 0.1v²), r = 2 + 0.5v − 0.3u + 0.1uv² + 0.05u²) | Ric_uu −0.167260 both sides; Ric_vv −0.076430; Ric_uv −0.422850; Ric_θθ 1.740359 | hold |
| 2.2 (R1)–(R5), mass equations | Schwarzschild; Reissner–Nordström–de Sitter; derivation by hand | (R3) −DM/2r²; (R4) DM/r³; ∂_vϖ_Λ = −κr²Ω⁻²∂_ur(∂_vφ)² + (κ/2)Vr²∂_vr after cancellation of the charge and Λ terms | hold |
| 2.2 gauge | (f(u), h(v)) | Ω̃⁻² gains f′h′, ∂_ur∂_vr loses it | m invariant |
| 3.1 Lorentzian, determinant, field equations, radial gradient | five parameter points | see the Lean table | hold |
| 3.1 charges | (r, M, a, e, Λ) = (1.7, 1.1, 0.7, 0.5, 0.3), (3, 0.9, 0.5, 0.5, −1.5), (−1.3, 0.9, 1.2, 0.5, 0), (0.2, 1, 0.6, 0.5, 0.2) | (1/4π)∫⋆F = 0.50000004, 0.50000005, 0.50000000, 0.49999996 | Gauss charge e for both signs of r and Δ_r |
| 3.1 axis, time orientation | θ → 0 | (r²+a²)/Ξ (dθ² + θ²dφ²); with 1/ρ²: cone angle 2πΞ; α(X) = ρ², β(X) = 0, g(X,X) = −Δ_rρ²/Ξ² | hold |
| 3.1 Checks | M = e = Λ = 0; Λ = 3 | g_tt = −1, g_tφ = 0, g_φφ = (r²+a²)sin²θ; −X₀² + X₄² = 1 − r² | hold |
| 3.2 principal null direction | general | g_*(X,X) = −(ρ²/Ξ²)(Δ_r + 2 + 2Δ_r²) < 0; g_*(X, −∂_r) = −ρ²/Ξ; g_*(X, (r²+a²)∂_v + a∂_φ*) = −ρ²(1 + Δ_r + Δ_r²)/Ξ² < 0 | holds |
| 3.2 Check, Chen–Klainerman (2.10) | e = Λ = 0 | β_* = aα_* − ρ²dφ_*; (−Δ + a²sin²θ)/ρ² = −(1 − 2mr/ρ²) | holds |
| 3.3 Kerr–Schild | (v, r, θ, φ_*) = (0.3, 1, π/2, 0), a = 1; (0.3, 1.4, 0.8, 0.5), a = 0.7, M = 1.1 | Ψ*ℓ = (1, 0, 0, −1) and (1, 0, 0, −0.36022) = α_*; Ψ*g_KS − g_* ≤ 2.2·10⁻¹⁶; with (r − ia) and +a(y dx − x dy): (1, −1, 0, −1) | holds; the Visser variant fails as the Check says |
| 3.3 rotations | R₁, T, R₂ = R₁T | R₁⁻¹e₃ = −e₁, R₂⁻¹e₃ = e₂; R₁e₃ = e₁ = R₁T⁻¹e₃ | holds |
| 3.4 tortoise | Schwarzschild, subextremal and extremal Reissner–Nordström, de Sitter, negative mass | partial fractions r²/((r−r₊)(r−r₋)), r²/(r−M)²; r/(r+2\|M\|) | hold |
| 3.5 non-degeneracy | M = 1, e = 0, Λ = 1/10 and 1/9 | r³ − 30r + 60 at 2.56: −0.02, at 3.73: 0.0; (r−3)²(r+6) = r³ − 27r + 54; (r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²), positive at r₊, negative at r_c | holds |
| 3.5 Klein–Gordon modes | ψ = rR | V = D(ℓ(ℓ+1)/r² + D′/r + m₀²) | holds; equals SRVdM26 (1.4) for Λ = 0 |
| 4.1 constraints | G + Λg = κT in EinsteinConstraintEquations §1.1 with T′ = κT − Λg | Φ₀ = 2κμ + 2Λ, Φ₁ = κJ; Reissner–Nordström slice 4m′/r² = 2e²/r⁴ = κ\|E\|²; S³: 6 = 2Λ | holds |
| 4.2 rigidity, uniqueness | Minkowski, slab, punctured Minkowski, half-space | first-order agreement on ι(Σ); Ψ∘Φ = id | holds |
| 4.3 Raychaudhuri constraints | spherical reduction; Luk's gauge | (2/Ω²r)(r″ − 2(log Ω)′r′) = −κ(φ′)²/Ω²; with v = 4u̲ this is (R2) | holds |
| 5.1 scalar-curvature law | N general; Minkowski with ρ = 1/r; de Sitter N = 4 and N = 2 | R̃ of −ρ²du² + 2du dρ + γ is −2·10⁻¹⁶; 2·3·ρ·2ρ − 12ρ² = 0; −sin²T = −1 = −12/12; 2cos²T + 2sin²T = 2 | holds |
| 5.1 spherical null infinity | Minkowski, Schwarzschild | ũ = q, ṽ = p of WaveEquationsOnLorentzianManifolds §11.2, so ℐ⁺_Q is T = π − R | holds |
| 5.2 definitions | "complete" versus "inf ℓ → ∞" | negation of the sequence condition | equivalent |
| 5.2 spherical case, rescaling | −Ω²du dv + r²γ | g(Ω⁻²∂_v, 4∂_u) = −2; Γ^a_uv = 0 | holds |
| 5.2 Schwarzschild, Minkowski minus J⁺(0) | outgoing chart | L̲ = 2∂_u − D∂_r = −D∂_r in the ingoing chart; g(L, L̲) = −2, g(L̲, L̲) = −4D + 4D = 0; lengths as in the Lean table | hold |
| 5.2 Check "spheres matter" | f on S² | tangent X_A = ∂_A + τ∂_Af ∂_r; r²Y_A = (2τ/f)∂_Af gives Y = (2(r−r₁)/(f²r²))∇f | holds |
| 5.3 form (d) inside form (c) | the three counterexamples | (¼, 1) with future over [¼,½)×[1,2), r ≡ 1; slit square from (¼,¼); Q = (0,1)², r = 1 + v/(1−u) with sup_v r = 1 + 1/(1−u) | hypotheses (i), (ii) each needed; inclusion strict |
| 5.3 Checks | Reissner–Nordström, Kruskal | grad r = ∂_v + D∂_r, null and future at D = 0; −U_KV_K = (r/2M − 1)e^(r/2M), U = (−π/2, 0) | hold |
| 5.4 weight, Checks | n = 3; Penrose factor | Ω_P r → (1 + q₀²)^(−1/2); (F(t−r) − F(t+r))/r | hold; agree with WaveEquationsOnLorentzianManifolds §11.3 |
| 6.1 | negative-mass Schwarzschild, superextremal Reissner–Nordström, Minkowski minus J⁺(0) | r_* finite at 0; M ∖ J⁺(0) globally hyperbolic with Cauchy surface {t = −1}, not maximal | hold |
| 6.2 | r = 1 + u(v₀−v)^(1/2); 1 + \|u\|^α | Γ^u_AB = 2r∂_vrγ_AB, ∫(v₀−v)⁻¹ = ∞; ∫\|u\|^(2α−2) finite iff α > ½ | hold |
| supplier addition 10.4 | N = 2, 3, 4, 5, 6, 8, 4000 random 2-forms and causal pairs each; ℝ^(1,2); Coulomb field | min T(X,Y) = 0.0, 2·10⁻⁷, 0.008, 0.16, 1.35, 7.1 (never negative); tr T = −½; T(∂_t,∂_t) = q²/2r⁴ | holds in every dimension tried |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor, contracted Bianchi identity, vacuum with Λ |
| 1.1 | LorentzianGeometry §2.1, §3.1, §4.1 | yes | yes | metric carrier, spacetimes, induced data |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Klein–Gordon operator; the sign of □_g is in its Conventions, which the contracts name |
| 1.1 | EinsteinConstraintEquations §1.1, §11.1 | yes | yes | μ = T(ν,ν), J = T(ν,·); scalar sources |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3, §10.2 | yes | yes | Hodge star, codifferential; Maxwell tensor |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | the package's addition | yes | id 10.4 is free after §10.3; the supplier names no §10.4 |
| 1.2 | SemiRiemannianFoundations §2.5, §2.6 | yes | yes | |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | (E, B_m), μ, J in dimension three |
| 2.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | Schwarzschild exterior with mass m |
| 2.1 | SemiRiemannianFoundations §2.6 | yes | yes | warped products of any signature |
| 2.1 | SemiRiemannianFoundations §3.2 | yes | no | naturality under isometries is §3.3: R01 |
| 2.2 | LorentzianGeometry §4.2, §8.2 | yes | yes | g⁻¹(du, du̲) < 0; θ′ = −θ²/(n−1) − \|σ\|² − Ric(L,L) |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | |
| 3.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | |
| 3.1 | SemiRiemannianFoundations §2.5 | yes | yes | |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star |
| 3.2 | LorentzianGeometry §3.1, §4.2 | yes | yes | null hypersurface from g⁻¹(du,du) = 0 |
| 3.3 | LorentzianGeometry §1.2, §2.2 | yes | yes | time cones |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | |
| 4.1 | EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3 | yes | yes | Bartnik's weights in its Conventions |
| 4.1 | LorentzianGeometry §4.1 | yes | yes | |
| 4.1 | PositiveMass §0.1 | yes | yes | `FiniteEndedAE`, decay for \|α\| ≤ 2; two-ended Schwarzschild of order n − 2 |
| 4.2 | LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6 | yes | yes | D⁺_D(S) in subsets of manifolds with boundary |
| 4.2 | SemiRiemannianFoundations §2.7 | yes | yes | |
| 4.2 | SemiRiemannianFoundations §3.2 | yes | in part | uniqueness yes; commutation with the exponential map is §3.3: R01 |
| 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6 | yes | yes | corners; null second fundamental form |
| 5.1 | LorentzianGeometry §3.3–§3.4, §5.4, §7.6 | yes | yes | |
| 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | conformal-change laws |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | p, q, T, R and Ω = cos T + cos R |
| 5.2 | LorentzianGeometry §4.2–§4.3, §5.4 | yes | yes | |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | maximal geodesics and uniqueness |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | J⁺(p) ⊆ closure I⁺(p); ∂I⁺(S) |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | weight −(n−1)/2; (1 + q₀²)^(−(n−1)/4) |
| 6.1 | LorentzianGeometry §3.2–§3.3, §7.6 | yes | yes | |
| 6.2 | LorentzianGeometry §1.3, §4.2, §7.4 | yes | yes | |
| 6.2 | SemiRiemannianFoundations §2.7, §3.2 | yes | yes | |
| 10.4 | LorentzianGeometry §§1.1–1.2 | yes | yes | the unit the package adds to WaveEquationsOnLorentzianManifolds: §1.1 gives the Lorentzian form and causal characters, §1.2 the time cones, `b(v, w) ≤ 0` on a closed cone and positive definiteness on `X^⊥`, which the dominant-energy clause and `g + 2X^♭ ⊗ X^♭` use; "spacetime" and "future" are §2.1 and §3.1, which that roadmap's Conventions already name |

Comparison-only citations (LocalVariationalFieldTheory §6.1, CompressibleEulerEquations §8.1–§8.2,
CompressibleEulerEquationsPartII §3.3) exist on main under those numbers.

Dependency check, as printed: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`. No UPWARD or CYCLE
line. Every supplier is on main; PositiveMass immediately precedes this roadmap in the merge order.

The supplier addition (WaveEquationsOnLorentzianManifolds §10.4) was reviewed as part of the
package: it belongs to Layer 10, goes after §10.3 and before the layer's Examples, takes the form of
the layer's units, states its results for a current j and every N ≥ 2 rather than for this roadmap's
case, cites only a source the supplier already cites with that locator, carries no record line and
no gap, and its statements and both Checks are true (table above). The sentences it repeats from
§10.2 are those §10.2 states under the layer's standing global hyperbolicity.

## Verified sound

- Declarations read: 24 of 24, with their types. Imports are individual Mathlib and
  Tau Ceti modules; no `set_option`, no `lemma`, no sorry'd data, no `#check` or `#eval`.
- Targets read: all 18 sections and the Conventions, 63 bold-labelled items (conventions, targets
  and instances); every one that asserts a formula was recomputed.
- Checks tested: 96 of 101 recomputed (the other five, read and found consistent: the order-1 decay
  of the doubled Schwarzschild slice in 4.1, the Reissner–Nordström reduced data of 4.3, the
  identity and translation Check of 3.3, the product Check of 5.3, the Kretschmann value of 6.1).
  None is false or vacuous; the negative controls (wrong stress sign, ℝP² orbits, the 1/ρ² axis
  normalisation, the Q² charge reading, R e₃ = a⃗/\|a⃗\|, missing maximality) each fail as claimed.
- Locators verified: 42, in 16 sources (AKU26 9, Kom13 5, Daf05 3, An25 4, Hin18 4, HV18 2, CK26 2,
  DR08 3, Sbi16 2, Sbi26 2, and one each in Vis07, SRVdM26, Hin26, RSR23, Luk18, Luk12).
- Sibling citations checked: 38 rows above, each opened on main.
- Library names: every pinned declaration the README names was found at the pins;
  `CovariantDerivative.derivBilinearTensor`, `CovariantDerivative.ricciTensor`,
  `TauCeti.Manifold.christoffelSecondKind`, `TauCeti.Manifold.LorentzianMetric` and
  `extDeriv_apply` were opened and their conventions compared with the docstrings.
- Ownership: no roadmap on main or open pull request defines any of the eighteen sections'
  objects; the pinned libraries have Schwarzschild only as a spatial metric in the asymptotically
  Euclidean flux file, as the README says.
- Policy: no pull-request number, process word, machine path or extraction line number in the
  README, the Lean file or the addition; the pull request changes only the package folder.

## Not verifiable

- Elaboration: no Lean was run in this pass, so that the file elaborates is taken from the build
  of the package, not rechecked here.
- Hintz–Vasy §3.2 (the rotation of the family): the heading and (3.1) were read, not the rotation
  construction itself.
- Kommemi Theorem 1.1, part VI: its existence was confirmed, its text is garbled in the extraction.
- Dafermos–Luk and Aretakis–Czimek–Rodnianski are cited as consumers only; nothing to check.
- The journal volumes and page ranges of the reference list, several dated 2026, were not compared
  with the publishers.
- The search for near-matches in the libraries covered 22 of the 24 declarations by constants only.

## Source issues

- **Misprint** in Vis07 at equation (32), printed page 10: the source says the Cartesian Kerr–Schild
  null form has the term +a(y dx − x dy), reached from (3) by x + iy = (r − ia)e^(iφ)sinθ of (34); it
  should be a(x dy − y dx) with (34) as printed (computed: only then the form pulls back to
  du + a sin²θ dφ of (3)); affects a stated result.
- **Gap** in RSR23 at Definition 1.1: the source says the future null vector transversal to H with
  product −2 against the generator is unique; it should add that it is normal to the spheres S_v, as
  such vectors form a two-parameter family; affects nothing.
- **Misprint** in DR08 at Appendix F.2, printed page 105 (as the text extraction reads, DR08 line
  4200): the source says the metric is minus (1 − 2M/r) times (−dt² + dr*²) plus the spheres; it
  should be (1 − 2M/r)(−dt² + dr*²) + r²dσ; affects nothing.

Source independence: 14 passages compared with 14 sources, none shared beyond formulas and standard names; largest share AKU26, 12 of 63 locators; contents compared with AKU26 (its §2 is the system in spherical symmetry, Reissner–Nordström, the characteristic problem; §3 on is its proof): independent, no layer maps onto a run of its sections.

Research link: The vocabulary is that of Angelopoulos–Kehle–Unger 2026 (extremal Reissner–Nordström stability), Hintz–Vasy 2018 and Hintz 2018 (Kerr–(Newman–)de Sitter stability), Chen–Klainerman 2026 and Hintz 2026 (event horizons), Rodnianski–Shlapentokh-Rothman 2023 and An 2025 (naked singularities), Luk 2018 and Sbierski 2026 (weak null singularities); rests on the README's sources, read at the cited locators.

## For the human reviewers

- **Scope.** The roadmap is a dictionary: its targets are definitions, elementary facts and explicit
  computations; it proves no existence, stability or censorship theorem (README line 41). Its
  sources are refereed research articles.
- **Scope.** The `Suggested.lean` headline theorems are identities for explicit metrics on open
  subsets of ℝ⁴; the mass and null-infinity headlines are declared not statable at the pins.
- **Licence.** The reference list gives 2026 journal volumes for AKU26, CK26, Hin26, SRVdM26 and
  Sbi26; the texts read were the arXiv versions named there, and the journal data were not checked.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "acab4b3a2029693dda61c6e8b9e60f43d7f8c10e", "job": "RT-EinsteinEvolutionAndBlackHolesDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
