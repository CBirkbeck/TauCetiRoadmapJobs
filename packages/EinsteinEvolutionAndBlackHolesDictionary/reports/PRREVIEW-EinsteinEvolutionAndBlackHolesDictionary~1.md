# Review of EinsteinEvolutionAndBlackHolesDictionary (pull request #6692 at 7c26380)

**Verdict:** accepted

**Summary.** Accepted with no findings: the Kerr–Newman–(anti-)de Sitter and Kerr-star field equations, recomputed numerically, and every sampled Check and the three headline statements, recomputed by hand, hold as stated. There are two small corrections and one format note, none blocking: 1.2 misdescribes Kommemi's neutral model, which keeps a scalar mass and so is not the (2, 0, 0) system; the pull-request description leaves two announced lists unwritten; and the supplier addition's layer does not list one of its new dependencies. Two slips found in sources are recorded below. The human reviewers are left two facts: by design the roadmap proves no research theorem, and four sources could be read only as OCR text.

## C01 — Kommemi's neutral model is (2, 0, ½m²s²), not (2, 0, 0): his scalar field keeps its mass

In 1.2 (lines 168–170) the README says that "the system of Kommemi with a neutral field is (2, 0, 0) after the rescaling of the Conventions". A reader matching Kommemi's equations, which 2.2 cites as (18)–(27) for the reduced system, to the system here then finds a term the README says is absent.

In Kommemi 2013 §1.1.2 the model is fixed for a given m² ∈ ℝ, with m² ≥ 0 required for dominant energy (§1.1.3). The scalar stress (4) contains the term m²φφ†, the Klein–Gordon equation (6) is massive, and φ is complex. Set the charge coupling to 0, take φ real and put ψ = (4π)^{1/2}φ as in the Conventions. Then (2)–(4) become G = 2(T^EM + T^SF_V(ψ)) with V(s) = ½m²s², and (6) becomes ∇^μ∇_μψ = m²ψ = V′(ψ). His (18) then matches (R3) with this V.

A repair: "the system of Kommemi with a neutral real field (e = 0, Im φ = 0) is (2, 0, V) with V(s) = ½m²s² after the rescaling of the Conventions, and (2, 0, 0) when m² = 0."

## C02 — The pull-request description announces two lists it never gives, and its validation line says nothing outside the folder changes

A reader of the description cannot tell what the roadmap defines or which roadmaps it needs:

- The first prose paragraph ends "The objects are:", and the folder line follows directly.
- The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, …)" names none.
- The validation line reports that no file outside this roadmap's folder changes. A reader relies on that line to know whether another roadmap is touched, and here one is: the same pull request changes `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md`, adding §10.4 in 39 lines.

Text that would be right:

- "The objects are those of Layers 1–6, listed in the README's summary."
- "Dependencies: LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations, PositiveMass and WaveEquationsOnLorentzianManifolds, all on main."
- "Outside this folder only the supplier addition §10.4 changes."

## N01 — The Dependencies of Layer 10 of WaveEquationsOnLorentzianManifolds do not list LorentzianGeometry §§1.1–1.2

The needs line of the new §10.4 cites LorentzianGeometry §§1.1–1.2, but the layer's Dependencies line (line 1273) lists only LorentzianGeometry §7.3 from that roadmap. Adding "LorentzianGeometry §§1.1–1.2" there would make the two agree.

## Verified sound

| target | tested | README / Lean says | computed | result |
|---|---|---|---|---|
| 1.1 trace form | metric equation ⇔ trace form | Ric = κ(dφ⊗dφ + 2V/(n−1)·g); R = κ(\|dφ\|² + 2(n+1)V/(n−1)) | trace in N = n+1: R(1−N/2) = κ((1−N/2)\|dφ\|² − NV); back-substitution gives same Ric | agrees |
| 1.1 Checks | constant field; scaling | V(s) = s², φ₀ = 1: V′ = 2; accepted with Λ = κ without wave equation; T_{V_c}(cφ) = c²T_V(φ) | T^SF(φ₀) = −V(φ₀)g, V(1) = 1 ⇒ Λ = κ; V_c′(cφ) = cV′(φ) | agrees |
| 1.2 (C01) | Kommemi's neutral model | (κ, Λ, V) = (2, 0, 0) | Kom13 §1.1.2 (4), (6) keep m²; ψ = √(4π)φ gives V(s) = ½m²s² | differs unless m² = 0: C01 |
| 1.2 spherical field | stress of charges (e, p) | T_uv = Ω²(e²+p²)/(4r⁴); F_αβF^αβ = 2(p²−e²)/r⁴; trace 0 at N = 4 | g^{uv} = −2/Ω², \|F_uv\| = Ω²\|e\|/(2r²), F_θφ = p sinθ: same three values | agrees |
| 2.1 Checks | ℝP² orbits excluded | r = \|x\|/√2, g⁻¹(dr, dr) = ½, m = r/4 | orbit area 2π\|x\|² = 4πr²; m = (r/2)(1 − ½) | agrees |
| 2.1 Checks | global de Sitter | r = cosh t sinχ; g⁻¹(dr, dr) = 1 − r²; m = r³/2 | −sinh²t sin²χ + cos²χ = 1 − cosh²t sin²χ; (r/2)·r² | agrees |
| 2.2 reduced equations | (R2), mass law | ∂_v(Ω⁻²∂_vr) = −(κ/2)rΩ⁻²(∂_vφ)²; ∂_vϖ_Λ = −κr²Ω⁻²∂_ur(∂_vφ)² + (κ/2)Vr²∂_vr | Ric_vv, Ric_uv, Ric_AB of −Ω²du dv + r²γ against T^SF_V + T^EM: same | agrees |
| 2.2 Checks | RNdS mass | ϖ_Λ ≡ M at κ = 2 | m = (r/2)(1 − D) = M − e²/(2r) + Λr³/6; add 2e²/(4r), subtract Λr³/6 | agrees |
| headline 2, `hasFDerivAt_renormalisedMass` | ϖ_Λ locally constant, φ = 0 | derivative 0 on U given Ric = Λg + κT^EM | mass law with φ = 0: ∂_uϖ_Λ = ∂_vϖ_Λ = 0, no angular dependence; no single tactic closes it | true; not padding |
| 3.1, `knadsMetric_einsteinMaxwell` | Ric = Λg + 2T^EM, div F = 0 | Δ_r with Ξ²e²; A = −(er/ρ²)α | numeric Ricci at 5 parameter sets incl. Λ = −3 (Ξ = ¾): residual ≤ 1e-13; e² for Ξ²e² gives ~1e-2 | agrees |
| 3.1, `det_knadsMetric`, `exists_lorentzianMetric_knadsMetric` | determinant; signature | −ρ⁴sin²θ/Ξ⁴; one negative coframe entry | coframe entries multiply to −sin²θ/Ξ⁴; α∧β = −ρ²dt∧dφ gives ρ⁴; numeric det agrees | agrees |
| 3.1 Axis | regularity at θ = 0 | (θ, φ)-part → ((r²+a²)/Ξ)(dθ² + θ²dφ²) | Δ_θ → Ξ, ρ² → r²+a², β ≈ −(r²+a²)dφ: both coefficients (r²+a²)/Ξ | agrees |
| 3.2, `kerrStarMetric_einsteinMaxwell`, `kerrStarMetric_inverse_dr_dr` | equations at zeros of Δ_r; g_*^{rr} | Ric = Λg_* + 2T^EM; g_*⁻¹(dr, dr) = Δ_r/ρ² | numeric at zeros r = 0.3124, 2.1805, 3.927: residual ≤ 1e-13; g_*^{rr} = Δ_r/ρ² | agrees |
| 3.2, `kerrStarChart_pullback` | potentials | pull-back is A − (Ξer/Δ_r)dr | α_* ↦ α + (T′ − a sin²θ P′)dr = α + (Ξρ²/Δ_r)dr, times −er/ρ² | agrees |
| 3.3 Kerr–Schild | Ψ*g_KS = g_*, Ψ*ℓ = α_*; Visser pairing | (r + ia) with +a; (r − ia) with −a gives parameter −a | (M, a) = (1, .6), (.8, 1.3), (1, 0): ~1e-15; Vis07 (3) from (34) only with −a (2.6e-10) | agrees; Vis07 slip |
| 3.4 tortoise | extremal, subextremal r_* | r + 2M log(r−M) − M²/(r−M); coefficients r₊²/(r₊−r₋), −r₋²/(r₊−r₋) | s = r − M: 1 + 2M/s + M²/s²; residues of r²/((r−r₊)(r−r₋)) | agrees |
| 3.5 RNdS | degenerate case; Klein–Gordon potential | 9ΛM² = 1: (r−3)²(r+6); V = D(ℓ(ℓ+1)/r² + D′/r + m₀²) | M = 1, Λ = 1/9: −27rD = r³ − 27r + 54; D′/r = (2Mr − 2e²)/r⁴ as SRVdM26 (1.4) | agrees |
| 4.1 RN Check | Hamiltonian constraint, κ = 2 | scalar curvature 4m′/r² = 2e²/r⁴ = κ\|E\|² | m = M − e²/(2r), m′ = e²/(2r²); \|E\|² = e²/r⁴ | agrees |
| 4.2 Checks | non-maximal development | Minkowski ∖ J⁺(0) is a GHD of flat data on {t = −1}, extends properly | each inextendible causal curve meets {t = −1} once; J⁺(0) ⊂ {t ≥ 0} | agrees |
| 4.3 characteristic | null constraint | spherical Raychaudhuri reduces to (R2) | θ = 2Ω⁻²∂_vr/r, σ = 0: θ′ = −θ²/2 − Ric(L, L) ⇔ ∂_v(Ω⁻²∂_vr) = −(r/2)Ω⁻²Ric_vv | agrees |
| 5.2, `schwarzschild_affineLength` | ℓ and ℓ_E | r₀²/(r₀ − 2M) and r₀; 8M, 4M at r₀ = 4M | Γ(∂_r, ∂_r) = 0; r = r₀ − D(r₀)s reaches 0 at r₀/D(r₀), 2M at (r₀−2M)/D(r₀) | agrees |
| 5.2, `minkowski_affineLength` | ℓ | (2r₀ − v₀)/2 = \|u₀\|/2 | r = r₀ − s meets v = 2r at s = r₀ − v₀/2, before r = 0 as v₀ > 0 | agrees |
| 5.4 Check | Penrose factor | field for 1/r = (1+q₀²)^{−(n−1)/4} × field for Ω_P | Ω_P ≈ 2/(v(1+q₀²)^{1/2}), v ≈ 2r; ratio to power (n−1)/2 | agrees |
| 6.1 Checks | negative mass, superextremal | \|Riem\|² = 48M²/r⁶; r_* = r − 2\|M\| log(r + 2\|M\|) finite at 0 | ∫ r/(r + 2\|M\|) dr; r²/(r² − 2Mr + e²) bounded at 0 for \|e\| > M | agrees |
| 6.2 Checks | gauge form; threshold | Γ^u_AB = 2r∂_vr γ_AB; L² iff α > ½; L¹ α > 0; bounded α ≥ 1 | g^{uv} = −2 for −du dv; ∫ \|u\|^{2α−2} on (−1, 0) finite iff α > ½ | agrees |
| WaveEquations §10.4 (N01) | trace, Coulomb, divergence | (1 − N/4)F²; ℝ^{1,2}: −½; T(∂_t, ∂_t) = q²/(2r⁴); ∇^μT_μν = −F_να j^α | F² = −2 ⇒ −½; q²/r⁴ − q²/(2r⁴); Bianchi gives F^{μα}∇_μF_να = ¼∇_νF² | agrees |

- Source locators checked against the text: about 45 passages at their locators in 18 sources, covering the 15 sampled targets. Four of the texts are OCR scans.
- Library declarations opened at the pins (Tau Ceti f98bd9c3c2), 11: `LorentzianMetric` (TauCeti/Geometry/Manifold/Lorentzian/Basic.lean:56), `IsLorentzian` (:35), `ContMDiffNondegenerateMetric` (…/VectorBundle/NondegenerateMetric/Basic.lean:87), `IsLeviCivitaConnection` (…/LeviCivita/Nondegenerate/Basic.lean:322), `ricciTensor` (…/Curvature/Ricci.lean:79), `derivBilinearTensor` (…/BilinearTensor/Basic.lean:155), `christoffelSecondKind` (…/Christoffel/Basic.lean:193), `restrictOpenTangentSpace` (…/NondegenerateMetric/Restriction.lean:75), `SmoothEmbedding.inducedMetric` (…/SmoothEmbedding/Riemannian.lean:48, Riemannian ambient only), `formHodgeStarCLE` (…/Riemannian/HodgeStar/Basic.lean:305), Mathlib `exteriorPower.hodgeStar` (Mathlib/LinearAlgebra/ExteriorPower/HodgeStar.lean:51).
- Cross-roadmap citations: 72 needs-line citations of 38 distinct sections in five supplier roadmaps. All 38 are present on main, except WaveEquationsOnLorentzianManifolds §10.4, which this pull request adds.
- Elaboration of the head's `Suggested.lean`: the only warnings are 10 `declaration uses 'sorry'`, one per theorem. There is no `set_option`, and all 19 definitions have bodies.
- One-tactic probe on a copy of the file: `rfl`, `simp`, `infer_instance`, `norm_num` and `simp [*]` were each tried on all 10 theorems, and none closes.
- Numeric checks: KNdS in Boyer–Lindquist and Kerr-star form at five parameter sets, residuals ≤ 1e-13, with four negative controls failing by 5e-3 to 1; Kerr–Schild pull-backs at three parameter sets, errors ~1e-15.
- Diff outside the folder: `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md` only, 39 added lines (§10.4), with no added list lines. The automatic overlap and citation checks report nothing.
- Docstring reasons for the statements that cannot be stated were checked at the pins: Gauss charge, the axis, the SO(3) action, and the asymptotically flat null hypersurface. No roadmap on main declares the missing carriers.

Downstream use: Kerr–Newman–(anti-)de Sitter solves Einstein–Maxwell–Λ (headline 1; consumers Hintz 2018, Hintz–Vasy, Chen–Klainerman), 9 clauses: Ξ > 0 → `knadsXi` (3.1); domain {0 < θ < π, ρ²Δ_r ≠ 0} → `knadsRhoSq`, `knadsDeltaR` (3.1); metric → `knadsMetric`, `ContMDiffNondegenerateMetric`; Lorentzian → `LorentzianMetric`; Levi-Civita → `IsLeviCivitaConnection`; Ric → `CovariantDerivative.ricciTensor`; F = dA, T^EM → `knadsPotential`, `fieldStrength`, `maxwellStress` (1.2, 3.1); div F → `metricDivergence` over `derivBilinearTensor`; Gauss charge e → not statable, named in the docstring (no Lorentzian Hodge star on manifolds at the pins).

Downstream use: the renormalised mass is locally constant in spherical symmetry (headline 2; consumer Angelopoulos–Kehle–Unger), 7 clauses: −Ω²du dv + r²γ → `sphericalDoubleNullMetric` (2.2); Ω² > 0, r > 0, 0 < θ < π → hypothesis on U; Levi-Civita and Ric → `IsLeviCivitaConnection`, `ricciTensor`; field of charges (e, p) → `sphericalMaxwellField` (1.2); Ric = Λg + κT^EM → `maxwellStress`; m and ϖ_Λ → `hawkingMass`, `renormalisedMass` (2.1); local constancy → Mathlib `HasFDerivAt` with derivative 0. The SO(3)-action definition is not statable and is named in the docstring (no manifold structure on the orbit space at the pins).

Downstream use: completeness of ℐ⁺ by affine lengths (headline 3; consumers Rodnianski–Shlapentokh-Rothman, An 2025), 6 clauses: Schwarzschild and Minkowski in the ingoing chart → `kerrStarMetric M 0 0 0` (3.2); geodesic equation → `IsCoordinateGeodesicOn` with `TauCeti.Manifold.christoffelSecondKind`; maximal geodesic in U → `forwardGeodesicTimes`, `IsLUB`; transversal field L̲ = −D(r₀)∂_r → the stated initial velocity (5.2); E = {r > 2M} → the second open set; asymptotically flat null hypersurface → not statable, named in the docstring (Tau Ceti's `inducedMetric` needs a Riemannian ambient).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LorentzianGeometry §2.1 | yes | yes | Lorentzian metric carrier |
| 1.1 | LorentzianGeometry §3.1 | yes | yes | spacetimes, time orientation |
| 1.1 | LorentzianGeometry §4.1 | yes | yes | spacelike hypersurfaces, unit normal (induced sources) |
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | contracted Bianchi identity, Ric and G conventions |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | δ on 1-forms and δd = □_g: sign of □_g |
| 1.1 | EinsteinConstraintEquations §1.1 | yes | yes | constraint map, signs of k and J |
| 1.1 | EinsteinConstraintEquations §11.1 | yes | yes | Einstein–scalar sources (Check) |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star α ∧ ⋆β = g⁻¹(α, β)vol, codifferential |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | Maxwell tensor and energy |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | yes (this pull request) | yes | dF = 0, δF = 0, trace, divergence-free without global hyperbolicity |
| 1.2 | SemiRiemannianFoundations §2.5 | yes | yes | curvature conventions |
| 1.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped product for the spherical field |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | E and B_m as vector fields, Maxwell sources (Check) |
| 2.1 | LorentzianGeometry §1.2 | yes | yes | time cones: timelike normal plane, isotropy |
| 2.1 | LorentzianGeometry §2.1–§2.2 | yes | yes | metric carrier; Minkowski, Schwarzschild, de Sitter (Checks) |
| 2.1 | LorentzianGeometry §3.1 | yes | yes | time orientation passed to Q |
| 2.1 | SemiRiemannianFoundations §2.4 | yes | yes | Levi-Civita connection |
| 2.1 | SemiRiemannianFoundations §2.6 | yes | yes | warped product g_Q + r²γ |
| 2.1 | SemiRiemannianFoundations §3.2–§3.4 | yes | yes | geodesics, exponential map, normal domains: fixed-point sets totally geodesic |
| 2.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurfaces {u = const}, optical functions |
| 2.2 | LorentzianGeometry §8.2 | yes | yes | θ′ = −θ²/(n−1) − \|σ\|² − Ric(L, L) |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped-product Ricci components |
| 3.1 | LorentzianGeometry §2.1–§2.2 | yes | yes | metric carrier, model spacetimes |
| 3.1 | LorentzianGeometry §3.1 | yes | yes | time orientation of blocks |
| 3.1 | SemiRiemannianFoundations §2.5 | yes | yes | Ricci conventions |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star for the Gauss charge |
| 3.2 | LorentzianGeometry §3.1 | yes | yes | time orientation across horizons |
| 3.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurfaces {r = r₀} |
| 3.3 | LorentzianGeometry §1.2 | yes | yes | null vectors of η for ℓ |
| 3.3 | LorentzianGeometry §2.2 | yes | yes | Minkowski and Schwarzschild models |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | Schwarzschild exterior |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Klein–Gordon operator □_g + m² |
| 4.1 | EinsteinConstraintEquations §1.1 | yes | yes | initial data sets, constraint map |
| 4.1 | EinsteinConstraintEquations §5.1 | yes | yes | asymptotically Euclidean data in weighted spaces (Check) |
| 4.1 | EinsteinConstraintEquations §11.1 | yes | yes | Einstein–scalar data |
| 4.1 | EinsteinConstraintEquations §11.3 | yes | yes | Einstein–Maxwell data |
| 4.1 | LorentzianGeometry §4.1 | yes | yes | spacelike hypersurfaces, second fundamental form |
| 4.1 | PositiveMass §0.1 | yes | yes | finitely many AE ends, order; two-ended Schwarzschild |
| 4.2 | LorentzianGeometry §3.1 | yes | yes | spacetimes |
| 4.2 | LorentzianGeometry §4.1 | yes | yes | embedded data |
| 4.2 | LorentzianGeometry §7.1–§7.3 | yes | yes | achronal sets, Cauchy surfaces, global hyperbolicity |
| 4.2 | LorentzianGeometry §7.6 | yes | yes | domains of dependence in subsets |
| 4.2 | SemiRiemannianFoundations §2.4 | yes | yes | Levi-Civita at low regularity |
| 4.2 | SemiRiemannianFoundations §2.7 | yes | yes | extensions, inextendibility |
| 4.2 | SemiRiemannianFoundations §3.2–§3.3 | yes | yes | geodesic flow and its regularity |
| 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | initial data sets |
| 4.3 | LorentzianGeometry §4.2 | yes | yes | null hypersurfaces with corners |
| 4.3 | LorentzianGeometry §4.4 | yes | yes | null expansion |
| 4.3 | LorentzianGeometry §7.6 | yes | yes | domains in subsets |
| 4.3 | SemiRiemannianFoundations §2.4 | yes | yes | connection |
| 4.3 | SemiRiemannianFoundations §3.2–§3.3 | yes | yes | geodesics |
| 5.1 | LorentzianGeometry §3.3–§3.4 | yes | yes | causal relations; conformal transport of cones and curves |
| 5.1 | LorentzianGeometry §5.4 | yes | yes | conformal null geodesics, affine parameters |
| 5.1 | LorentzianGeometry §7.6 | yes | yes | causal curves in the subset M̃ |
| 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | scalar curvature for the conformal law |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | Penrose compactification of Minkowski space |
| 5.2 | LorentzianGeometry §4.2–§4.3 | yes | yes | null hypersurfaces, generators |
| 5.2 | LorentzianGeometry §5.4 | yes | yes | affine parameters |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | maximal geodesic flow, uniqueness |
| 5.3 | LorentzianGeometry §3.3 | yes | yes | causal pasts |
| 5.3 | LorentzianGeometry §5.2 | yes | yes | push-up |
| 5.3 | LorentzianGeometry §7.1 | yes | yes | achronal boundaries |
| 5.3 | LorentzianGeometry §7.6 | yes | yes | causal sets in subsets |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | conformal covariance, Penrose factor, radiation field |
| 6.1 | LorentzianGeometry §3.2–§3.3 | yes | yes | causal curves, past limits, inextendibility |
| 6.1 | LorentzianGeometry §7.6 | yes | yes | causal curves in subsets |
| 6.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurface N |
| 6.2 | LorentzianGeometry §7.4 | yes | yes | continuous inextendibility, C⁰-extensions |
| 6.2 | SemiRiemannianFoundations §2.3 | yes | yes | Hölder classes C^{k,α}_loc |
| 6.2 | SemiRiemannianFoundations §2.7 | yes | yes | extensions |
| 6.2 | SemiRiemannianFoundations §3.2 | yes | yes | geodesics |
| WaveEquations §10.4 | LorentzianGeometry §§1.1–1.2 | yes | yes | Lorentzian forms and time cones for dominant energy (missing from Layer 10 Dependencies: N01) |

Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`

Overlap check: read LorentzianGeometry and SemiRiemannianFoundations (main and #5417), CompressibleEulerEquations and CompressibleEulerEquationsPartII (#5417), CosmologyFLRW (#6394), WaveEquationsOnLorentzianManifolds and EinsteinConstraintEquations (main); nothing shared. LorentzianGeometry (lines 1414–1417, also at #5417) and EinsteinConstraintEquations (lines 1277–1280) leave matter models, developments, null infinity and black-hole families to consumers. CosmologyFLRW's de Sitter horizon radius is not an object here.

Source independence: about 45 passages compared with 18 sources: every sampled locator, including the definitions of 4.2, 4.3, 6.1 and 6.2 and the routes of 2.2 and 5.2. None shares wording beyond formulas and standard names. The largest share is AKU26, about 14 of 85 source citations. Contents were compared with AKU26: its §§2.1–2.3 touch only README 2.2, 3.5 and 4.3, and its §§3–9 are the stability proof. The arrangement is independent.

Research link: Layers 1–6 are the vocabulary in which Angelopoulos–Kehle–Unger (2026) state extremal Reissner–Nordström stability, Hintz (2018) and Hintz–Vasy (2018) Kerr–(Newman–)de Sitter stability, Chen–Klainerman (2026) horizon regularity, Rodnianski–Shlapentokh-Rothman (2023) and An (2025) naked singularities, and Luk (2018) and Sbierski (2026) weak null singularities. This rests on the README's Downstream consumers and the sources read.

## Not verifiable

- AKU26 (2.3)–(2.4), §2.1.1: the sign of the field and the orientation for which (2.4) returns e. The OCR text drops the sign and garbles the integral, and README 1.2 (line 217) relies on both.
- SRVdM26 (1.4): the OCR text is garbled. The structure D(L(L+1)/r² + (2Mr − 2e²)/r⁴ + m²) matches README 3.5, but the exact signs could not be read.

## Source issues

- **Misprint** in Vis07 at §4, equations (32) and (34), pp. 10–11: the source says change (34), x + iy = (r − ia)e^{iφ}sinθ, carries Kerr's form (3) to (32), whose rotational term is +a(y dx − x dy); it should be −a(y dx − x dy) in (32) for (3) and (34) as printed (pull-back error 0.83 as printed, 3e-10 corrected); affects a stated result.
- **Gap** in RSR23 at Definition 1.1, p. 3: the source says the transversal null vector is unique once it is future-directed and pairs with L′ to −2; it should also be required normal to the spheres S_v, since otherwise a two-parameter family qualifies; affects nothing.

## For the human reviewers

- README lines 42–43 say the roadmap proves no existence, stability or censorship theorem and is the vocabulary in which those results are stated. Its three Lean headlines are verifications on explicit solutions: the KNdS field equations, a mass conservation law, and two affine lengths.
- AKU26 (the most-cited source), Hin26, SRVdM26 and Sbi26 were read from OCR text. AKU26's contents page was legible; the signs in AKU26 (2.3)–(2.4) and SRVdM26 (1.4) were not.
