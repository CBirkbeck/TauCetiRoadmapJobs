# Review of EinsteinEvolutionAndBlackHolesDictionary (pull request #6692 at 7c26380)

**Verdict:** accepted

**Summary.** Accepted with no findings. The head is the one the previous review read, so its two small corrections and one format note stand unrepaired and are restated below; none blocks. A second, independent pass recomputed the Kerr–Newman–(anti-)de Sitter and Kerr-star field equations numerically, and by hand every identity and Check of the fifteen sampled sections, the three headline statements and the supplier addition; all hold as stated. The human reviewers are left two facts: the roadmap proves no research theorem by design, and four sources were read as OCR text.

## C01 — Kommemi's neutral model is (2, 0, ½m²s²), not (2, 0, 0): his scalar field keeps its mass

In 1.2 (lines 168–170) the README says "the system of Kommemi with a neutral field is (2, 0, 0) after the rescaling of the Conventions". A reader who matches Kommemi's equations, which 2.2 cites as (18)–(27), against the system here finds a mass term the README says is absent.

Kommemi 2013 §1.1.2 fixes the model for a given m² ∈ ℝ: the scalar stress (4) contains m²φφ† and the wave equation (6) is g^μν D_μD_νφ = m²φ; the massless real case is singled out separately as Christodoulou's model (§1.4). With the charge coupling 0, φ real and ψ = (4π)^(1/2)φ, his system is G = 2(T^EM + T^SF_V(ψ)) with V(s) = ½m²s² and ∇^μ∇_μψ = m²ψ = V′(ψ).

A repair: "the system of Kommemi with a neutral real field (e = 0, Im φ = 0) is (2, 0, V) with V(s) = ½m²s² after the rescaling of the Conventions, and (2, 0, 0) when m² = 0."

## C02 — The pull-request description leaves two announced lists unwritten, and its validation line says no path outside the folder changes

A reader of the description cannot tell which objects the roadmap defines or which roadmaps it depends on, and is told two different things about the other folder:

- The first prose paragraph ends "The objects are:" and the folder line follows directly.
- The paragraph opening "Dependencies (the roadmaps the README cites by name and section, …)" names no roadmap.
- The validation line ends by saying that the diff changes no path outside the roadmap folder ("0 path(s)"), while the diff against main changes `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md` (39 added lines, §10.4), as the description's own "Supplier additions" line says.

Text that would be right: "The objects are those of Layers 1–6, listed in the README's summary."; "Dependencies: LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations, PositiveMass and WaveEquationsOnLorentzianManifolds, all on main."; "outside the roadmap folder the diff changes only `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md`, where it adds §10.4."

## N01 — The Dependencies of Layer 10 of WaveEquationsOnLorentzianManifolds do not list LorentzianGeometry §§1.1–1.2

The needs line of the new §10.4 cites LorentzianGeometry §§1.1–1.2, while the layer's Dependencies paragraph names only LorentzianGeometry §7.3 from that roadmap. Adding "LorentzianGeometry §§1.1–1.2" there would make the two agree.

## Verified sound

Previous review (same head): it had no findings. Its C01 (1.2, lines 168–170: "the system of Kommemi with a neutral field is (2, 0, 0)"), C02 (description: "The objects are:", and the validation line counting "0 path(s)" changed outside the roadmap folder) and N01 (Layer 10 Dependencies: "LorentzianGeometry §7.3" only) are not repaired: the folder, the supplier addition and the description are unchanged.

| target | tested | README / Lean says | computed | result |
|---|---|---|---|---|
| Conventions | de Sitter witness; Hodge witness; gauge of Luk/An | Λ = n(n−1)/2; ⋆(dt∧dr) = −r²vol; v = 4u̲ | G = n g − ½n(n+1)g; g⁻¹(dt∧dr, dt∧dr) = −1; g(∂_u, 4∂_v) = −2Ω² | agrees |
| 1.1 trace form, divergence | N = n+1 | Ric = κ(dφ⊗dφ + 2V/(n−1) g); ∇^μT_μν = (∇^μ∇_μφ − V′)∂_νφ | tr T = −((n−1)/2)\|dφ\|² − (n+1)V; back-substitution; the two Hessian terms cancel | agrees |
| 1.1 Checks | scaling; constant field; induced sources | T_{V_c}(cφ) = c²T_V(φ); φ₀ = 1, V = s² rejected; μ = ½(π² + \|dΨ\|²) + V | V_c′(cφ) = cV′(φ); V′(1) = 2; π² + ½(−π² + \|dΨ\|²) + V | agrees |
| 1.2 stress, spherical field (C01) | `maxwellStress` on ℝ^(1,1); F = f du∧dv + q vol | T(∂_t, ∂_t) = ½E²; ⋆(du∧dv) = −(2r²/Ω²)vol; T_uv = Ω²(e²+p²)/(4r⁴) | tr F̂² = 2E²; g⁻¹(du∧dv, du∧dv) = −4/Ω⁴; Ω²e²/(2r⁴) + Ω²(p²−e²)/(4r⁴) | agrees; Kommemi triple differs unless m² = 0 |
| 2.2 (R3), (R4), (R5) | from Ric_AB, Ric_uv, wave operator | (R3) with κ(e²+p²)/(2r²) + (Λ+κV)r² − 2m/r; (R4) with −κΩ²(e²+p²)/(2r⁴) + Ω²m/r³ | 1 + 4Ω⁻²r_u r_v = 2m/r; the (Λ+κV) terms cancel in (R4); □φ = −(4/(rΩ²))(∂_u∂_v(rφ) − φ r_uv) | agrees |
| 2.2 Checks | Schwarzschild; RNdS | r_uv = −DM/(2r²); ∂_u∂_v log D = DM/r³; ϖ_Λ ≡ M | −DD′/4; −D″D/4 with D″ = −4M/r³; −DD′/4 with Λ equals (R3) for m = M − e²/(2r) + Λr³/6 | agrees |
| headline 2, `hasFDerivAt_renormalisedMass` | mass law, φ = 0 | derivative 0 on U | ∂_v m = r_vκ(e²+p²)/(4r²) + Λr²r_v/2, cancelled by the two renormalising terms; one-tactic probe leaves the goal | true, not padding |
| 3.1, `knadsMetric_einsteinMaxwell`, `det_knadsMetric` | Ric − Λg − 2T^EM, div F at 5 parameter sets (Λ = 0.2, −3, 0, 0.1, −0.5) | 0 with Ξ²e² in Δ_r; det = −ρ⁴sin²θ/Ξ⁴ | finite-difference residuals ≤ 2e-6 (Ricci scale up to 17); e² for Ξ²e²: 0.28; β² without 1/Ξ²: 0.32; α∧β = −ρ²dt∧dφ | agrees |
| 3.1 Checks | axis; time orientation; charge | ((r²+a²)/Ξ)(dθ² + θ²dφ²); length −Δ_rρ²/Ξ²; Q/Ξ = 4/3 | Δ_θ → Ξ, β → −(r²+a²)dφ; α(X) = ρ², β(X) = 0; 1/(¾) | agrees |
| 3.2, `kerrStarMetric_einsteinMaxwell`, `kerrStarMetric_inverse_dr_dr`, `kerrStarChart_pullback` | same 5 sets; double root M = e = 1, r = 1; r₊ of M = 1, a = .6, e = .5 | field equations across zeros of Δ_r; g_*^(rr) = Δ_r/ρ²; A_* ↦ A − (Ξer/Δ_r)dr | residuals ≤ 8e-8 at the zeros; g_*^(rr) − Δ_r/ρ² ≤ 5e-16; α = α_* − (Ξρ²/Δ_r)dr, β = β_* | agrees |
| 3.2 principal null direction | X, −∂_r | g_*(X, X) = −(ρ²/Ξ²)(Δ_r + 2(1 + Δ_r²)); g_*(X, −∂_r) = −ρ²/Ξ | α_*(X) = ρ², β_*(X) = 0, dr(X) = −(1+Δ_r²)/Ξ; 2x² + x + 2 > 0 | agrees |
| 3.3 Check | (v, r, θ, φ_*) = (0.3, 1, π/2, 0), a = 1 | Ψ*ℓ = dv − dφ_*; Visser's pairing gives dv − dr − dφ | ℓ = dt̄ + dx with dx = dr − dφ; Visser's pairing: ℓ = dt̄ − dy with dy = dφ | agrees |
| 3.4 | conventions; tortoise primitives | −4D du dv; r_* = r + 2M log(r − M) − M²/(r − M); r − 2\|M\| log(r + 2\|M\|) | du dv = ¼(dt² − dr_*²); 1 + 2M/s + M²/s², s = r − M; 1 − 2\|M\|/(r + 2\|M\|) | agrees |
| 3.5 | critical point; modes; degenerate case | (r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²); V = D(ℓ(ℓ+1)/r² + D′/r + m₀²); (r − 3)²(r + 6) | −2r⁻³ + 6Mr⁻⁴ − 4e²r⁻⁵; D(Dψ′)′ = rD·r⁻²(r²DR′)′ + DD′R; r³ − 27r + 54 | agrees |
| 4.1 | constraint with Λ; RN slice; de Sitter slice | Φ = (2κμ + 2Λ, κJ); scalar curvature 2e²/r⁴ = κ\|E\|²; Φ = (6, 0) | 2G(ν, ν) with G = κT − Λg; 2κ·½\|E\|², κ = 2; R(S³) = 6 = 2Λ | agrees |
| 4.2 | rigidity; punctured Minkowski | Ψ ∘ Φ = id; (1 + s, 0) never meets {t = 0} | both are extensions of M₁ into itself; the curve is past-inextendible at the removed point | agrees |
| 4.3 | spherical reduction of the null constraint; Minkowski data | ∂_u̲²r − 2∂_u̲ log Ω ∂_u̲r = −(κ/2)r(∂_u̲φ)²; r > 0 needs u₁ < 2 | 2r″/(Ω²r) − 4r′Ω′/(Ω³r) = −κΩ⁻²φ′²; r(u₁, 2) = (2 − u₁)/2 | agrees |
| 5.1 | conformal law; exterior of Minkowski; dimension 2 | R_g = Ω²R̃ + 2(N−1)Ω□̃Ω − N(N−1)\|dΩ\|²; □̃ρ = 2ρ, R̃ = 0; value 2 | f = −log Ω in the standard law; ∂_ρ(ρ²) = 2ρ, AdS₂ (−2) plus S² (+2); 2cos²T + 2sin²T | agrees |
| 5.2, `schwarzschild_affineLength`, `minkowski_affineLength` | ingoing line from r₀ | r₀²/(r₀ − 2M), r₀; (2r₀ − v₀)/2 | Γ(∂_r, ∂_r) = 0 as g_rr = 0, g_rv = 1; r₀/D(r₀), (r₀ − 2M)/D(r₀); v₀ = 2r at σ = r₀ − v₀/2 | agrees |
| 5.3 | Kruskal form; the three counterexamples | g_Q = −(32M³/r)e^(−r/2M)dU_K dV_K; (¼, 1) in (d) not (c); slit square; U = ∅ | substitution returns −D dv² + 2dv dr; future of (¼, 1) has r ≡ 1; slit blocks u = ½; sup r finite | agrees |
| 5.4 | Penrose factor; spherical wave | factor (1 + q₀²)^(−(n−1)/4); ψ(u) = 1/(1 + u²) | (Ω_P r)^((n−1)/2) with Ω_P r → (1 + q₀²)^(−1/2); F(t + r) → 0 | agrees |
| 6.1 | negative mass; M > 0 | r_*(0) = −2\|M\| log(2\|M\|) finite; r = 0 not locally naked | 1/D = r/(r + 2\|M\|) bounded; r increases to the past in r < 2M | agrees |
| 6.2 | gauge-form examples | Γ^u_AB = 2r∂_v r γ_AB; threshold α > ½ | ½g^(uv)(−∂_v g_AB), g^(uv) = −2; ∫\|u\|^(2α−2) finite iff 2α − 2 > −1 | agrees |
| WaveEquationsOnLorentzianManifolds §10.4 (N01) | trace; divergence; dominant energy N = 2; punctured Minkowski | (1 − N/4)F²; ∇^μT_μν = −F_να j^α; diamond not compact | F^(μα)∇_μF_να = ¼∇_νF²; T = −(E²/2)g for N = 2; the segment from (−2, ε) to (0, δ) misses the axis | agrees |

- Source locators checked against the text this round: 24 at their locators in 16 sources (An25, AKU26, CCH12, CK26, Daf05, DR08, Hin18, Hin26, Kom13, Luk12, Luk18, RSR23, Sbi16, Sbi26, SRVdM26, Vis07), including every locator of 5.1 and 5.3.
- Library declarations opened at the pin (Tau Ceti): `CovariantDerivative.derivBilinearTensor` (BilinearTensor/Basic.lean; argument order (σ, τ, v), so `metricDivergence` is ∇^μF_μw as its docstring says), `ContMDiffNondegenerateMetric.warpedProdTangentSpace`, `IsExtension`, `IsInextendible`, `IsLeviCivitaConnection`, `sphereRoundMetric`, `minkowskiForm`, `TimeOrientation.IsFutureCausal`, `IsGeodesicCurveOn` (Riemannian only). No Kerr, Schwarzschild spacetime or Hawking mass in either pinned library.
- Cross-roadmap citations: 43 sections of 8 roadmaps resolved by heading on main; all present except WaveEquationsOnLorentzianManifolds §10.4, which this pull request adds. Content checked per the table below.
- Elaboration of `Suggested.lean` at the head: 10 `declaration uses sorry` warnings, nothing else; no `set_option`; every definition has a body. Each declaration carries its binders explicitly; compared with the README statements, no hypothesis is lost.
- One-tactic probe on a copy: `rfl`, `simp`, `norm_num`, `infer_instance`, `simp [*]` leave all 10 theorems unsolved.
- Automatic checks: all passed. Diff outside the folder: the supplier README only, 39 added lines, all inside §10.4.
- Docstring "not statable" reasons re-checked at the pin: no Lorentzian Hodge star on a manifold, no orbit-space manifold, no induced metric on a spacelike submanifold of a Lorentzian manifold.

Downstream use: Kerr–Newman–(anti-)de Sitter solves Einstein–Maxwell–Λ (Summary statement 1; consumers named under Downstream consumers: Hintz 2018, Hintz–Vasy, Chen–Klainerman), 8 clauses: Ξ > 0 → `knadsXi`; domain → `knadsRhoSq`, `knadsDeltaR`; metric → `knadsMetric`, `kerrStarMetric` on Tau Ceti `ContMDiffNondegenerateMetric`; Lorentzian, analytic → `LorentzianMetric … ω`; Levi-Civita → `IsLeviCivitaConnection`; Ricci → `CovariantDerivative.ricciTensor`; F = dA, stress, divergence → `knadsPotential`, `fieldStrength`, `maxwellStress`, `metricDivergence`; Gauss charge e → README 3.1 only, named not statable in the docstring.

Downstream use: the Λ-renormalised mass is locally constant (Summary statement 2; consumer Angelopoulos–Kehle–Unger), 6 clauses: metric −Ω²du dv + r²γ → `sphericalDoubleNullMetric`; Ω² > 0, r > 0, 0 < θ < π → hypothesis on U; field of charges (e, p) → `sphericalMaxwellField`; Ric = Λg + κT^EM → `ricciTensor`, `maxwellStress`; m, ϖ_Λ → `hawkingMass`, `renormalisedMass`; constancy → Mathlib `HasFDerivAt`. The SO(3)-action definition (2.1) is README only, named not statable.

Downstream use: completeness of ℐ⁺ by affine lengths (Summary statement 3; consumers Rodnianski–Shlapentokh-Rothman, An 2025), 5 clauses: ingoing Schwarzschild and Minkowski charts → `kerrStarMetric M 0 0 0`; geodesic equation → `IsCoordinateGeodesicOn` over Tau Ceti `christoffelSecondKind`; maximal geodesic in a region → `forwardGeodesicTimes`, Mathlib `IsLUB`; transversal field → the stated initial velocity (5.2); asymptotically flat null hypersurface → README 5.2 only, named not statable.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | contracted Bianchi identity, vacuum with Λ |
| 1.1 | LorentzianGeometry §2.1 | yes | yes | Lorentzian metric carrier |
| 1.1 | LorentzianGeometry §3.1 | yes | yes | spacetimes, time orientation |
| 1.1 | LorentzianGeometry §4.1 | yes | yes | future unit normal of a spacelike hypersurface |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | sign of □_g |
| 1.1 | EinsteinConstraintEquations §1.1 | yes | yes | constraint map, signs (Check) |
| 1.1 | EinsteinConstraintEquations §11.1 | yes | yes | scalar sources (Check) |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star, codifferential |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | Maxwell tensor (globally hyperbolic setting) |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | yes, added here | yes | Maxwell's equations, trace, divergence without global hyperbolicity |
| 1.2 | SemiRiemannianFoundations §2.5 | yes | yes | curvature conventions |
| 1.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped product Q × S² |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | E, B_m and E × B_m sources (Check) |
| 2.1 | LorentzianGeometry §1.2 | yes | yes | open convex time cones; e^⊥ spacelike |
| 2.1 | LorentzianGeometry §2.1–§2.2 | yes | yes | carrier; Schwarzschild exterior, de Sitter (Checks) |
| 2.1 | LorentzianGeometry §3.1 | yes | yes | time orientation |
| 2.1 | SemiRiemannianFoundations §2.4 | yes | yes | Levi-Civita connection, local isometries |
| 2.1 | SemiRiemannianFoundations §2.6 | yes | yes | warped products |
| 2.1 | SemiRiemannianFoundations §3.2–§3.4 | yes | yes | geodesics, exponential map naturality, normal domains |
| 2.2 | LorentzianGeometry §4.2 | yes | yes | optical functions, double null foliation g⁻¹(du, du̲) < 0 |
| 2.2 | LorentzianGeometry §8.2 | yes | yes | Raychaudhuri equation (Check) |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped-product curvature |
| 3.1 | LorentzianGeometry §2.1–§2.2 | yes | yes | carrier; model spacetimes (Checks) |
| 3.1 | LorentzianGeometry §3.1 | yes | yes | time orientation of blocks |
| 3.1 | SemiRiemannianFoundations §2.5 | yes | yes | Ricci conventions |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star for the charge |
| 3.2 | LorentzianGeometry §3.1 | yes | yes | time orientation |
| 3.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurfaces |
| 3.3 | LorentzianGeometry §1.2 | yes | yes | time cones for orthochronous maps |
| 3.3 | LorentzianGeometry §2.2 | yes | yes | Minkowski, Schwarzschild models |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | Schwarzschild exterior |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Klein–Gordon operator □_g + m² |
| 4.1 | EinsteinConstraintEquations §1.1 | yes | yes | initial data sets, constraint map with Λ |
| 4.1 | EinsteinConstraintEquations §5.1 | yes | yes | weighted AE data (Check) |
| 4.1 | EinsteinConstraintEquations §11.1 | yes | yes | Einstein–scalar data |
| 4.1 | EinsteinConstraintEquations §11.3 | yes | yes | Einstein–Maxwell data, n = 3 |
| 4.1 | LorentzianGeometry §4.1 | yes | yes | induced (ḡ, k̄), k = g(∇ν, ·), contracted Gauss–Codazzi |
| 4.1 | PositiveMass §0.1 | yes | yes | `FiniteEndedAE n M t` |
| 4.2 | LorentzianGeometry §3.1 | yes | yes | spacetimes |
| 4.2 | LorentzianGeometry §4.1 | yes | yes | induced data |
| 4.2 | LorentzianGeometry §7.1–§7.3 | yes | yes | achronal sets, Cauchy surfaces, global hyperbolicity |
| 4.2 | LorentzianGeometry §7.6 | yes | yes | D⁺ in a subset with boundary |
| 4.2 | SemiRiemannianFoundations §2.4 | yes | yes | connection preserved by isometries |
| 4.2 | SemiRiemannianFoundations §2.7 | yes | yes | extensions |
| 4.2 | SemiRiemannianFoundations §3.2–§3.3 | yes | yes | geodesic uniqueness, naturality of exp |
| 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | initial data sets |
| 4.3 | LorentzianGeometry §4.2 | yes | yes | double null foliations with corners |
| 4.3 | LorentzianGeometry §4.4 | yes | yes | null expansion |
| 4.3 | LorentzianGeometry §7.6 | yes | yes | D⁺ in a manifold with corners |
| 4.3 | SemiRiemannianFoundations §2.4 | yes | yes | connection |
| 4.3 | SemiRiemannianFoundations §3.2–§3.3 | yes | yes | geodesics |
| 5.1 | LorentzianGeometry §3.3–§3.4 | yes | yes | causal relations; conformal transport |
| 5.1 | LorentzianGeometry §5.4 | yes | yes | conformal null geodesics |
| 5.1 | LorentzianGeometry §7.6 | yes | yes | causal curves in the subset M̃ |
| 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | scalar curvature, vacuum with Λ |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | Ω = cos T + cos R, ℐ^± = {T = ±(π − R)} |
| 5.2 | LorentzianGeometry §4.2–§4.3 | yes | yes | null hypersurfaces, generators |
| 5.2 | LorentzianGeometry §5.4 | yes | yes | affine parameters |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | maximal geodesics |
| 5.3 | LorentzianGeometry §3.3 | yes | yes | I^±, J^± |
| 5.3 | LorentzianGeometry §5.2 | yes | yes | push-up |
| 5.3 | LorentzianGeometry §7.1 | yes | yes | achronal boundaries are Lipschitz with empty edge |
| 5.3 | LorentzianGeometry §7.6 | yes | yes | causal sets in subsets |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | conformal covariance; Penrose factor; (1 + q₀²)^(−(n−1)/4) identity |
| 6.1 | LorentzianGeometry §3.2–§3.3 | yes | yes | inextendible causal curves, causal relations |
| 6.1 | LorentzianGeometry §7.6 | yes | yes | concatenation in subsets |
| 6.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurfaces for continuous metrics |
| 6.2 | LorentzianGeometry §7.4 | yes | yes | continuous inextendibility |
| 6.2 | SemiRiemannianFoundations §2.3 | yes | yes | Hölder classes C^{k,α}_loc |
| 6.2 | SemiRiemannianFoundations §2.7 | yes | yes | C^l-extensions |
| 6.2 | SemiRiemannianFoundations §3.2 | yes | yes | geodesics |
| WaveEquationsOnLorentzianManifolds §10.4 | LorentzianGeometry §§1.1–1.2 | yes | yes | Lorentzian forms, time cones (absent from Layer 10 Dependencies: N01) |

Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`

Overlap check: read LorentzianGeometry, WaveEquationsOnLorentzianManifolds and EinsteinConstraintEquations on main; nothing shared. LorentzianGeometry's scope hands matter models, maximal developments, null infinity, black-hole regions and families beyond Schwarzschild to consuming roadmaps; EinsteinConstraintEquations excludes the Cauchy problem and the Kerr family; WaveEquationsOnLorentzianManifolds §11.2 owns only the Minkowski compactification, which 5.1 cites. The open LorentzianGeometry, SemiRiemannianFoundations, CompressibleEulerEquations (both parts) and CosmologyFLRW heads named among the closest roadmaps were not among the checkouts provided this round, so ownership against them was not re-read; a search of main for Hawking mass, Kerr, Reissner–Nordström, event horizon, conformal completion, naked and weak null singularities finds no other owner.

Source independence: 24 passages compared with 16 sources (the definitions of 4.2, 5.1, 5.2, 5.3, 6.1, 6.2 against Sbi16, Daf05, RSR23, CCH12, CK26, DR08, Sbi26 among them); none shares wording beyond formulas and standard names. Largest share AKU26, 14 of about 81 source citations; contents compared with AKU26 (§1 introduction, §2 preliminaries, §§3–9 the stability proof): independent.

Research link: the README's Downstream consumers and the sources read: Layers 1–6 are the vocabulary in which Angelopoulos–Kehle–Unger (2026), Hintz (2018), Hintz–Vasy (2018), Chen–Klainerman (2026), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018) and Sbierski (2026) state stability, horizon-regularity, naked-singularity and weak-null-singularity theorems.

## Not verifiable

- AKU26 (2.3)–(2.4): the sign of the field and the orientation for which (2.4) returns e (README 1.2, Checks, "Charge signs"); the OCR text garbles both displays.
- SRVdM26 (1.4): the OCR text garbles the display; the terms L(L+1), 2Mr − 2e² and m² are legible, the exact arrangement is not.
- AKU26 (2.13)–(2.17): the equation numbers are at the cited place, but the OCR text of the displays is too damaged to compare coefficient by coefficient with (R1)–(R5); these were instead derived from the Ricci components.

## Source issues

- **Misprint** in Vis07 at §4, equations (32) and (34): the source says the change (34), x + iy = (r − ia)e^(iφ)sinθ, carries the form (3) to (32), whose rotational term is +a(y dx − x dy); it should be −a(y dx − x dy) in (32), since at θ = π/2, φ = 0, r = a = 1 the printed pair pulls the null form back to du − dr − dφ, not du + dφ; affects a stated result.
- **Gap** in RSR23 at Definition 1.1: the source says the transversal null vector is unique once future-directed with product −2 against the generator; it should also be required normal to the spheres S_v, since adding X + ¼\|X\|²L for X tangent to S_v gives others; affects nothing.

## For the human reviewers

- By its own statement (README lines 42–43) the roadmap proves no existence, stability or censorship theorem; its three Lean headlines are verifications on explicit solutions (field equations of the KNdS family, a mass conservation law, two affine lengths).
- AKU26 (the most-cited source), Hin26, SRVdM26 and Sbi26 were read as OCR text; AKU26's contents page was legible, the displays of AKU26 (2.3)–(2.4), (2.13)–(2.17) and SRVdM26 (1.4) were not.
