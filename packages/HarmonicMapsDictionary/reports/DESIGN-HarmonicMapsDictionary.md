# Design report: HarmonicMapsDictionary

## What the design covers

This is a dictionary for the objects that research on harmonic maps uses to state its theorems. It
has 7 layers, 20 targets (all definitions or constructions), 97 tests and 1 gap. Every target has a
locator into a certified open source, and Checks computed by hand. It states no existence,
regularity, uniqueness or compactness theorem of the field. Where a paper's wording rests on one
(the harmonic diffeomorphism behind Hopf(X, Y), the energy of the harmonic map on Teichmüller
space), the section states a predicate or an infimum that needs none, and names the cited theorem.

| Layer | Title | Targets |
|---|---|---|
| 1 | Energies of maps | 1.1 energy of maps between Riemannian manifolds; 1.2 Korevaar–Schoen energy, density, directional energies; 1.3 equivariant maps and the equivariant energy |
| 2 | Tension field and harmonic maps | 2.1 tension field; 2.2 harmonic and weakly harmonic maps; 2.3 harmonic maps into Hadamard spaces and ℝ-trees |
| 3 | Maps from surfaces | 3.1 Hopf differential and the Hopf-differential relation; 3.2 area of a map; 3.3 area-minimizing maps, E_ρ on Teichmüller space; 3.4 minimal maps, branched conformal immersions (m ≥ 2) |
| 4 | Second variation, stability and stationarity | 4.1 second variation; 4.2 energy index and stability; 4.3 stationary harmonic maps |
| 5 | Free boundary and spectral index | 5.1 free-boundary harmonic maps (a)–(c); 5.2 spectral index, closed and Steklov |
| 6 | The harmonic map heat flow | 6.1 classical solutions; 6.2 Struwe's class V^T_τ and maximal solutions |
| 7 | Two-valued forms and maps into ℝ-trees | 7.1 two-valued sections; 7.2 ℤ/2 harmonic 1-forms; 7.3 regular and singular points |

The suppliers are SobolevMapsBetweenManifolds, RiemannianGeometry (with its MinimalSurfaces and
Surfaces parts), Completed/HopfRinow, DifferentialGeometry, TeichmullerGeometry,
PseudoholomorphicCurveAnalysis, Poincare3D, PDE, SingularRicciFlows, ContinuumRandomTrees and
CATZeroSpaces, together with Mathlib and Tau Ceti at the pinned baselines (Mathlib 9a422c5b,
Tau Ceti f98bd9c3). All of them are on main. No roadmap consumes this one yet.

The deliverables are `packages/HarmonicMapsDictionary/design/README.md`,
`packages/HarmonicMapsDictionary/design/plan.json` and `packages/HarmonicMapsDictionary/sources.toml`.
Only the `locator` and `cited_for` fields of the manifest changed.

### How the triage brief was carried out

The triaged target lists 19 sections, the generality of each, the owners to cite, and eight
risks. The design follows its layer order and keeps all 19 sections. The filed heat-flow section
is split into 6.1 (classical) and 6.2 (Struwe's class), so there are 20.

- **Scope and generality.** Followed as filed:
  - Riemannian sources of any dimension, possibly noncompact, with compactly supported variations;
  - any Riemannian target for C² maps; compact N ⊂ ℝ^L, or SobolevMapsBetweenManifolds §5.4's
    intrinsic class, for Sobolev maps;
  - complete metric targets for the Korevaar–Schoen energy;
  - Riemann surfaces, possibly with boundary, in Layer 3;
  - Struwe's class on closed surfaces into compact N, and ℝ² → S².
- **Generality widened in three places.**
  - **1.3.** The carrier is any quotient covering map q : M̃ → M for a group Γ (Mathlib
    `IsQuotientCoveringMap q Γ`) that is a local Riemannian isometry. The universal cover with π₁
    acting is the main instance, so the flat torus with Γ = ℤ² is a Check.
  - **2.3.** "Energy minimizing for compactly supported perturbations" is defined for every complete
    metric target. The word "harmonic" is kept for Hadamard spaces and complete ℝ-trees, because
    on a sphere a great-circle arc longer than π has τ = 0 and is not minimizing (row 2.3). The
    interval Check holds for every complete geodesic space.
  - **3.4.** Targets of dimension m ≥ 2, as filed, with the agreement with MinimalSurfaces §6.3b
    for m ≥ 3 as a Check.
- **Risk 1 (Korevaar–Schoen normalisation).** Fixed once: c_n = n/ω_(n−1) = 1/vol(Bⁿ) in the
  Conventions and 1.2, with the energy E = ½ℰ. 7.3 states |∇u|² = |df|² with this constant and
  records that HWZ26's constant (16) gives |df|²/n (rows 1.2 and 7.3).
- **Risk 2 (thin Lean carriers).** The README backticks only library declarations, so no own Lean
  name is claimed. Carrier facts for the package are under "Notes for the package" below.
- **Risk 3 (manifolds with boundary).** 5.1 and 5.2 are stated for maps smooth up to the boundary,
  as KS24 Definition 4.17 does. Sobolev free-boundary maps are a proposed Part II.
- **Risk 4 (noncompact targets).** SobolevMapsBetweenManifolds §5.4 defines the local homogeneous
  class Ẇ^(1,p)_loc(M, N) of colocal maps with ‖Du‖ ∈ L^p_loc. Its differential is §4.8's. Its
  norm is the operator norm of §5.1, which is within the factor √m of the Hilbert–Schmidt norm, so
  the class with p = 2 is the local W^(1,2) notion 1.3 integrates. For compact N ⊂ ℝ^L, §10.4
  identifies it with the extrinsic class (Conventions).
- **Risk 5 (Lipschitz flows and geodesic spheres).** Directional energies are stated for C¹
  vector fields, whose flows are DifferentialGeometry Layer 3 (`TauCeti.flowOf`). No supplier
  constructs flows of Lipschitz fields on manifolds; the triage's suggestion of Picard–Lindelöf in
  charts is a construction no section owns, so Lipschitz fields are a proposed Part II.
  - e_ε integrates over the unit tangent sphere through `TauCeti.Manifold.riemannianExp`, with
    Mathlib's `MeasureTheory.Measure.toSphere`.
  - The comparison with HWZ26's geodesic-sphere form (16) is stated, up to the factor 1 + O(ε²).
- **Risk 6 (Hopf boundary lemma).** Owned by PDE §3.2 (strong maximum principle and Hopf lemma).
  5.1 cites it in boundary charts for the Check that a nonconstant u has u⁻¹(S^k) = ∂M and
  |∂_ν u| > 0.
- **Risk 7 (cited existence theorems).** Three places state predicates and infima instead:
  - the Hopf-differential relation (3.1);
  - the infimum E_ρ(S) (3.3), with its independence of the representative J proved through a lift of
    an isotopy commuting with π₁;
  - equivariant energy minimizers (2.3).
- **Risk 8 (catches in the filed text).** All kept (rows below, and "Further adversarial findings").
- **Suppliers the triage named that the design does not use.** Each was replaced by something
  more direct:
  - PDE §6.1 and §6.4: 6.1 states the regularity of classical solutions directly, and 6.2's
    integrals are explicit;
  - ComplexKahlerGeometry: Tau Ceti `TauCeti.SmoothForm.codifferential` and
    `TauCeti.SmoothForm.exists_local_harmonic_primitive` supply what 7.2 needs;
  - SmoothBundlesConnections B2.2: Mathlib `IsContinuousRiemannianBundle` is the fibre metric of
    7.1;
  - GeometricMeasureTheory: the area agreement Check uses Tau Ceti `TauCeti.parametricAreaOn`;
  - Poincare3D §9.2: the area of 3.2 is compared with Tau Ceti instead.

  RiemannianGeometry/Surfaces is cited at §5.1, the section that states conformal invariance.
- **The filed class (b′) of weak heat-flow solutions** (∇u ∈ L^∞(L²), ∂_t u ∈ L², energy
  nonincreasing) has no locator in a read source and no consumer. 6.2 names it as a different
  notion and does not state it.

## Adversarial-pass table

One row per statement: what was instantiated, the values computed on each side, the result and the
change made. "Negative control" marks an instance that fails a definition or separates two
conventions; each is a README Check.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: Hilbert–Schmidt vs operator norm | A = (x, y) ↦ (2x, y) on ℝ² | \|A\|² = 4 + 1 = 5; ‖A‖² = 4; ‖A‖ ≤ \|A\| ≤ √2‖A‖ reads 2 ≤ √5 ≤ 2.83 | holds | witness added; 1.1 Check: E = 5/2 (HS) vs 2 (operator norm) on the unit square |
| Conventions: energy and Tau Ceti `TauCeti.Manifold.dirichletEnergy` | id of unit S²; φ(x, y) = x on the unit square | id S²: \|du\|² = 2, e = 1, E = 4π; Wen16 (no ½) gives 8π. φ = x: E = ½, library value ∫\|∇φ\|² = 1 | factor 2 confirmed; library is ℝ-valued (junk 0 if not integrable) | Check states the factor 2 under the integrability hypothesis |
| Conventions: Laplacian and tension signs | u(x) = x² on ℝ; coordinate x_i on unit S² | τ(u) = u″ = 2; Wen16 d*∇du = −2; KS24 Δ⁺u = −u″ = −2. Δ_g x_i = −2x_i, Δ⁺x_i = 2x_i | three conventions separated | witness in Conventions and 2.1 |
| Conventions: curvature | unit sphere | ⟨R(X, Y)Y, X⟩ = \|X\|²\|Y\|² − ⟨X, Y⟩²; sec = 1 on orthonormal X, Y | matches RiemannianGeometry | — |
| Conventions: II and π for S^k | y ∈ S^k, X tangent | π(z) = z/\|z\|; π(y + tX) = y + tX − (t²/2)\|X\|²y + O(t³), so D²π(X, X) = −\|X\|²y = II(X, X) | holds | witness added |
| Conventions: complex coordinates | h on ℝ² | h(∂_z, ∂_z) = ¼(h(∂_x, ∂_x) − h(∂_y, ∂_y) − 2i h(∂_x, ∂_y)); for h = \|dz\|², 0 | holds | — |
| Conventions: c_n | n = 1, 2, 3 | ω_0 = 2, ω_1 = 2π, ω_2 = 4π; c_1 = 1/2, c_2 = 2/(2π) = 1/π = 1/vol(B²), c_3 = 3/(4π) = 1/vol(B³). HWZ26: 1/ω_(n−1) = ½, 1/(2π), 1/(4π) | agree only for n = 1 | factor n recorded in 1.2 and 7.3 |
| Conventions: group actions | universal cover ℝ → S¹, generator g | `TauCeti.UniversalCover.loopDeckHom` g = translation by which g acts; `TauCeti.UniversalCover.deckFundamentalGroupEquiv` sends it to op(g⁻¹) (`TauCeti.UniversalCover.deckFundamentalGroupEquiv_symm_op`) | the two identifications differ by inversion | 1.3 uses the left action; Check on the opposite group |
| 1.1 energy | id of round Sⁿ; scaling g ↦ λ²g; constant map; m = 1 | id Sⁿ: \|du\|² = n, e = n/2; n = 2: E = ½·2·4π = 4π. Scaling: λ⁻²·λ^m = λ^(m−2), so m = 2 invariant. Constant: E = 0. m = 1: E = ½∫\|γ′\|² | holds | φ = x Check added (½ vs 1), with integrability caveat |
| 1.2 Korevaar–Schoen energy | linear u = Ax; id ℝ²; n = 1; L-Lipschitz u; constant; HWZ26 constant | Ax: c_n∫\|Aθ\|²dσ = c_n·ω_(n−1)\|A\|²/n = \|A\|² for every ε; id ℝ²: 2 (HWZ26: 1). n = 1: S⁰ = {±1}, c_1 = ½, e_ε = (d₊² + d₋²)/(2ε²). Lipschitz: e_ε ≤ c_nω_(n−1)L² = nL², attained by id ℝⁿ (L = 1, e = n). Constant: 0. Pointwise: c_nσ_x has mass n = (vol Bⁿ)⁻¹·`toSphere` mass n·vol(Bⁿ) | holds with c_n; HWZ26's density is \|du\|²/n | constant fixed; directional energies restricted to C¹ fields |
| 1.2 null-set invariance | u changed on a µ-null set | for frame-constant θ and small ε, x ↦ exp_x(εθ(x)) is a local diffeomorphism, so the bad set is null | holds | stated as API |
| 1.3 equivariance | trivial ρ; flat torus ℝ²/ℤ² with translations; universal cover of a genus-2 surface; PW26 leaf-space map | trivial: E_ρ(u ∘ q) = E(u). Torus: e = ½·2 = 1, E_ρ = 1 = area; KS density 2, E_ρ = ½·2·1 = 1. Genus 2: ρ ∘ (g ↦ g⁻¹) is a homomorphism only on the opposite group (π₁ non-abelian). PW26: p locally 2 Re w, density 4, E_ρ = ½·4·∫\|Φ\| = 2‖Φ‖ | holds; wrong model (deckFundamentalGroupEquiv as the action) excluded by the opposite-group Check | carrier generalised to `IsQuotientCoveringMap`; Γ countable (fibres of q are discrete in a second countable M̃) |
| 2.1 tension | N = ℝ; id Sⁿ; φ(s) = s² after a harmonic u on ℝ²; conformal coordinate | N = ℝ: τ = Δ_g u. id Sⁿ: Δx = −nx, \|du\|²x = nx, τ = 0. φ ∘ u: τ = Δ(u²) = 2\|∇u\|² vs dφ(τ(u)) = 0 (negative control for "τ(φ ∘ u) = dφ(τ(u))"). Conformal: Δ_g = (4/λ)∂_z∂_z̄, so D_z̄u_z = (λ/4)τ | holds | composition Check added |
| 2.1 first variation sign | N = ℝ, u_t = u + tφ | d/dt ½∫\|∇(u + tφ)\|² = ∫∇u·∇φ = −∫Δu φ = −∫⟨τ, φ⟩ | sign holds | — |
| 2.2 harmonic / weakly harmonic | x/\|x\| on B³; equator; z ↦ z^d on S²; geodesics | x/\|x\|: \|du\|² = 2/r², ∫_(B³) 2/r² = 2·4π·1 = 8π; Δ(x_i/r) = 2∇x_i·∇(1/r) = −2x_i/r³; \|du\|²u = 2x/r³; sum 0. Not continuous at 0 | weakly harmonic, discontinuous: negative control for "weakly harmonic ⇒ continuous" | — |
| 2.2 sphere weak equation | N = S^k, first variation of E(π(u + tφ)) | derivative of P_yφ along X is −⟨φ, X⟩y − ⟨φ, y⟩X; gives ∫⟨du, dφ⟩ = ∫\|du\|²⟨u, φ⟩ | the two forms agree | — |
| 2.3 minimizing vs harmonic | unit circle arc of length 3π/2 on [0, 3π/2]; interval maps; ℝ; Hadamard manifold | arc: τ = 0, E = ½·(3π/2) = 3π/4; complementary arc at speed 1/3: E = ½·(1/9)·(3π/2) = π/12 < 3π/4. Interval: ∫\|u′\|² ≥ d²/(t − s) (Cauchy–Schwarz), equality iff constant speed | τ = 0 does not imply minimizing on spheres | "harmonic" reserved for Hadamard spaces and ℝ-trees; general X gets "energy minimizing for compactly supported perturbations" |
| 2.3 ℝ-trees are Hadamard (gap) | four-point condition at x, y, midpoint m, z | d(z, m) + c ≤ max(a, b) + c/2, so d(z, m) ≤ max(a, b) − c/2 ≥ 0 (2a ≥ a + b ≥ c). For a ≥ b: RHS − LHS of the CN inequality = (b² − (a − c)²)/2 ≥ 0 by \|a − c\| ≤ b | holds | gap four-point-cat-zero (CATZeroSpaces Layer 6) |
| 2.3 u = ι ∘ f | ι an interval in a tree; competitor v | projection onto the convex set ι(I) is 1-Lipschitz (CATZeroSpaces §3.3), so E(proj ∘ v) ≤ E(v); then compare with f in ℝ | holds | — |
| 3.1 Hopf differential | f = (ax, by); f = z̄; f = z + ½z̄; conformal target metric | (ax, by): ¼(a² − b²). z̄: f_z = 0, Φ = 0. z + ½z̄ = (3x/2, y/2): ¼(9/4 − 1/4) = ½; also f_z·conj(f_z̄) = 1·½ = ½. Target ρ\|dw\|²: h(∂_w, ∂_w) = 0, h(∂_w, ∂_w̄) = ρ/2 | holds; wrong factor (½ instead of ¼) excluded by the area identity | — |
| 3.2 area | general frame; (2x, y); reparametrization; z^d on S² | a = \|f_x\|², b = \|f_y\|², c = ⟨f_x, f_y⟩: e = (a + b)/2, 4\|φ\|² = ¼((a − b)² + 4c²), e² − 4\|φ\|² = ab − c². (2x, y): a = 4, b = 1, e = 5/2, φ = 3/4, J = √(25/4 − 9/4) = 2, Area 2, E 5/2. f ∘ ψ with ψ = (x/2, y) on [0, 2] × [0, 1]: inclusion, Area = E = 2. z^d: Area 4πd | holds; Area ≤ E with equality iff c = 0, a = b | reparametrization Check added; KS24b locator corrected to §2.6, p. 18 |
| 3.3 area-minimizing; E_ρ(S) | T² ⊂ T³; constant map; trivial ρ, N = ℝ; isotopy φ | T²: projection p is 1-Lipschitz on area and p ∘ h′ has degree 1, Area ≥ 1. Constant: minimal among null-homotopic maps (Area 0). Trivial ρ, ℝ: E_ρ(S) = 0. φ ∈ Diff₀: lift through the isotopy commutes with π₁, so f̃ ↦ f̃ ∘ φ̃ matches competitors with equal energy | holds | well-definedness argument added |
| 3.4 branched conformal immersion | z^d; (z², z³); fold (x, y²); z^d on S² | z^d: d²\|z\|^(2(d−1)), k = d − 1. (z², z³): \|2z\|² + \|3z²\|² = \|z\|²(4 + 9\|z\|²), k = 1, v = ½ log(4 + 9\|z\|²). Fold: critical set {y = 0} not discrete (negative control). z^d on S²: k = d − 1 at 0 and ∞ | holds | exponent renamed d (m is the target dimension) |
| 4.1 second variation | S^k; ℝ^L; equator; interval | S^k: π(u + tv) = u + tv − (t²/2)\|v\|²u + O(t³); ⟨du, d(\|v\|²u)⟩ = \|v\|²\|du\|² (⟨du, u⟩ = 0), so Q = ∫\|dv\|² − \|du\|²\|v\|². Equator, v = e₃: ∫₀^(2π)(0 − 1)dθ = −2π. ℝ^L: Q = ∫\|dv\|² ≥ 0. Intrinsic vs extrinsic on S^k: \|dv\|² = \|∇v\|² + Σ⟨du e_i, v⟩², curvature term \|du\|²\|v\|² − Σ⟨du e_i, v⟩² | forms agree | — |
| 4.2 energy index | id S²; equator; constants; nonpositive curvature; KS24's W^(1,2)_0 form | id S²: Q = ∫\|∇v\|² − \|v\|² = ∫\|dα\|² + \|δα\|² − 2\|α\|²; first Hodge eigenvalue on 1-forms is 2, so Q ≥ 0, kernel dimension 3 + 3 = 6. Equator: index ≥ 1. Constants: Q = ∫\|dv\|². Wrong model "index + nullity" gives 6 for id S², not 0 | holds | "sup in ℕ ∪ {∞}" made explicit; KS24's missing "max" recorded |
| 4.3 stationary | x/\|x\| on B³; interval; C² harmonic | du = (I − x̂x̂ᵀ)/r, u*h = (I − x̂x̂ᵀ)/r², ½\|du\|²g = I/r², S_u = x̂x̂ᵀ/r². Σ_j ∂_j(x_ix_j/r⁴) = x_i/r⁴ + 3x_i/r⁴ − 4x_i/r⁴ = 0. Flux through S_ε: ε⁻²∫x̂ dA = 0; \|S_u\| ~ r⁻² integrable. Interval: ∫\|u′\|²X′ = 0 ⇔ \|u′\|² constant | holds | S_u corrected (an earlier draft had (I − 2x̂x̂ᵀ)/r²) |
| 5.1 free boundary | id of disc; constant map into S^k; (x, y, 0); nonconstant u | id: ∂_νx = x. Constant: (b) holds, u⁻¹(S^k) = M ≠ ∂M (negative control between KS24b and KS24). Δ\|u\|² = 2\|du\|² ≥ 0, maximum principle and Hopf lemma give λ = ⟨∂_νu, u⟩ > 0. Green: disc E = ½·2·π = π = ½∫_(∂D)1 ds | holds; u⁻¹(S^k) = ∂M ⇔ nonconstant | — |
| 5.2 spectral index | id Sⁿ; constant; flat disc; (x, y, 0); indexing from 1; closed surface | id Sⁿ: Δ⁺ eigenvalues k(k + n − 1), L_u = Δ⁺ − n has −n (×1), 0 (×(n + 1)), n + 2: ind_S = 1; n = 2: ind_E = 0. Disc: Steklov 0, 1, 1, 2, 2: one σ_j < 1, ind_S = 1; indexing from 1 gives 0. Closed surface: ∫\|∇f\|² − ∫\|du\|²f² = ∫\|∇f\|² − 2∫f² dA_(g_u); id S²: g_u = g, eigenvalues 0, 2, …: one below 2 | holds | indexing from σ_0 = 0 fixed; g_u form added |
| 6.1 classical flow | N = ℝ^L; corotational Ψ; Q = 2 arctan r^k; energy decay; Wen16 sign | Ψ_r = u_r(cos u cos kθ, cos u sin kθ, −sin u), \|Ψ_r\|² = u_r²; \|Ψ_θ\|²/r² = k² sin²u/r². sin Q = 2r^k/(1 + r^(2k)), rQ_r = 2kr^k/(1 + r^(2k)) = k sin Q. E = 2πk∫₀^π sin Q dQ = 4πk. With Wen16's τ the flow would be ∂_tu = −Δu for N = ℝ, backward heat (negative control) | holds | — |
| 6.2 Struwe class | Ψ with u = Q; harmonic u₀; L² Hölder estimate | Ψ: E = 4πk, ∂_tΨ = 0, \|∇²Ψ\| ~ r^(−k−2) at ∞, ∫r^(−2k−4) r dr < ∞ for k ≥ 1; smooth at 0. ‖u(t) − u(s)‖ ≤ \|t − s\|^(1/2)(∫‖∂_tu‖²)^(1/2) by Cauchy–Schwarz | holds | ∇²u ∈ L² kept in the class; vague Check replaced by the estimate |
| 7.1 two-valued sections | section s; √z on ℂ∖{0}; rank 0 | [s]: trivial sign cover. √z: \|v\| = \|z\|^(1/2), holonomy −1. d([a], [c]) ≤ \|a − εb\| + \|b − δc\| for signs chosen, so d is a metric; d([a], [b]) ≤ \|a − b\|. Rank 0: E/±1 is the zero section | holds | — |
| 7.2 ℤ/2 harmonic 1-forms | ±d Re z^(3/2) on ℂ × ℝ; harmonic α on compact M; ±dy on the flat Klein bottle | \|v\| = (3/2)\|z\|^(1/2); ∫_(B_r)\|v\|² ≤ (9/4)r·(4/3)πr³ = 3πr⁴ = r^(3+1), ε = 1; \|∇v\|² ~ \|z\|⁻¹, ∫ρ⁻¹ρ dρ finite. Harmonic α: \|α\| ≤ C dist, ∫ ≤ C²r²·vol(B_r), ε = 2. Klein: glide (x, y) ↦ (x + 1, −y) sends dy to −dy, translation fixes it: Z = ∅, holonomy −1 | holds; Klein example is non-trivial and nowhere singular (negative control for the converse) | "singular if singular at some point" (HWZ26 p. 3) |
| 7.3 regular set | line; 1-dimensional Ω; tripod | tripod: Re z^(3/2) = 0 on arg z ∈ {π/3, π, 5π/3}; ∇u = ±Re(z^(1/2)dz), \|∇u\|² = \|z\|; HWZ26's constant would give \|z\|/2 for n = 2. 0 meets all three prongs: singular | holds with c_n | factor n recorded |

## Further adversarial findings

- **HWZ26's normalisation.** HWZ26 (16) divides by ω_(n−1)ε^(n−1), with ω_(n−1) the area of
  S^(n−1) (HWZ26 line 726 and line 731 of the extraction). Its density is then |du|²/n on smooth
  maps. Yet HWZ26 §5.3, p. 20, takes ∇u on the regular set to be locally ±v for a harmonic 1-form
  v (HWZ26 lines 965–967), which is |∇u| = |df| for u = ι ∘ f; (4) on p. 3 (line 91) states the
  same identity for the leaf-space map.
  The design takes c_n = n/ω_(n−1), for which both statements are exact, and records the factor.
- **HWZ26 typos on pp. 16–17.** The test functions are written C_0^∞(M) where Ω is meant (line
  734), and harmonic maps are defined for W^(1,2)_loc(Ω, ℝ) where X is meant (line 751). Both are
  recorded in 2.3.
- **Directional energies.** HWZ26 writes the directional quotient with x + εZ (line 748), which
  needs a linear structure. The design uses the flow of Z on a manifold.
- **Wen16.** τ(u) = d*∇du (Wen16 (3.6), line 1162) is −τ(u), and Wen16 (3.5) has no ½.
- **SS26.** Its (1,1)-form energy density matches e dA only when f dz dz̄ is integrated as
  2f dx dy. With that normalisation SS26 (6) is the identity J = √(e² − 4|φ|²).
- **KS24.** The display for ind_E(u; Ω) on p. 12 lacks "max". The design defines the index as a
  supremum in ℕ ∪ {∞} and checks that the W^(1,2)_0 and compact-support versions give the same
  number.
- **Struwe's class.** It contains ∇²u ∈ L²(L²) (JLS25 lines 627–634). Without it, the class is
  the larger notion (b′), for which the cited uniqueness is not stated.
- **Spectral-index weight.** No measure-valued Steklov theory is needed: the Hopf lemma gives a
  smooth positive weight (5.1), so RiemannianGeometry R5e applies as it stands.
- **Stationarity for curves.** Every weakly harmonic curve is a smooth geodesic, so the
  stationarity Check in one dimension is about domain variations of arbitrary W^(1,2) curves (du
  Bois-Reymond), not a property that separates weakly harmonic curves.

## Notions moved down

None. Every supplier is on main. No notion is needed from a roadmap later in the merge order.

## Proposed Part IIs

Each is an extension in this roadmap's direction, "HarmonicMapsDictionary, Part II", whose
introduction would say where this roadmap stops.

- **Directional energies along Lipschitz vector fields.** HWZ26's generality. It needs flows of
  Lipschitz vector fields on manifolds, which no supplier constructs.
- **Free-boundary harmonic maps of Sobolev class.** This needs boundary traces, which
  SobolevMapsBetweenManifolds excludes.
- **The Korevaar–Schoen pull-back tensor and the Hopf differential of maps into metric spaces.**
  This needs KS93's text, which is uncertified.
- **The weaker heat-flow class (b′).** To be stated only when a consumer needs it.
- **The Gromov–Schoen order function and regular points of maps into F-connected complexes**
  (GS92 §2 and §6, p. 225).

## Gaps

| Slug | Needed by | Supplier and section | Statement |
|---|---|---|---|
| four-point-cat-zero | 2.3, 7.3 | CATZeroSpaces, Layer 6: examples | Every geodesic pseudometric space satisfying Gromov's four-point condition is CAT(0) in the sense of `TauCeti.IsCATZeroSpace`. |

- **Supplier.** CATZeroSpaces is on main. Its Layer 6 is "examples" and
  holds 6.1, products and convex subsets.
- **Where the argument already appears.** The Examples of its Layer 1 give the argument as "a
  remark, not a target". The addition states it as a target in Layer 6.
- **Why it belongs there.** It is a general statement about CAT(0) spaces, and only that roadmap
  can own it. Its proof uses nothing beyond the CN inequality of §1.1 and the triangle inequality
  (row 2.3).
- **What it gives here.** With ContinuumRandomTrees §1.3 (real trees satisfy the four-point
  condition), it makes complete ℝ-trees Hadamard spaces.

## Suppliers and merge order

- **On main.** All suppliers are on main (active, or Completed/HopfRinow). None is an open pull
  request, so no supplier in an open pull request needs listing.
- **Placement.** HarmonicMapsDictionary is not in the merge order yet. The dependency check places
  it after FluidInterfacesAndBoundaryLayersDictionary.
- **Forbidden suppliers.** None of the never-cite roadmaps is named.

## Ownership and overlap

- **Ownership.** No roadmap on main, in the 38 open roadmap pull requests listed for this job, or
  among the board packages owns any of the 20 sections. The search was by object, not only by name.
- **Overlap.** The overlap listing says this roadmap is neither on main nor in an open pull
  request.
- **Neighbouring objects.** Each is cited, not restated:
  - MinimalSurfaces §§6.3b–6.3d (branched minimal immersions, m ≥ 3; the area index);
  - Poincare3D §9.5;
  - SingularRicciFlows §5.1 (heat flow between families of metrics): a comparison Check only;
  - RiemannianGeometry R5c and R5e;
  - PDE §3.2.
- **Not suppliers.** HigherTeichmullerTheoryDictionary cites SS26 without defining harmonic maps.
  The least-area surfaces of DiffeomorphismGroupsOfThreeManifolds §5.2 are instances of 3.3.
  Neither is a supplier, and an edge, if any, would run from this roadmap to them.

## Correction to the triage report

- **HWZ26 locator.** The equivariant-tree statement HWZ26 "p. 23" starts on p. 22. The design
  cites pp. 22–23 (1.3, 2.3).
- **Wen16 locator.** Definition 3.9 and (3.5) span pp. 27–28.
- **Suppliers.** PDE §6.1 and §6.4, ComplexKahlerGeometry, SmoothBundlesConnections B2.2,
  GeometricMeasureTheory and Poincare3D §9.2 are not needed (see "How the triage brief was carried
  out").
- **Lipschitz flows.** The triage's route to directional energies along Lipschitz fields
  (Picard–Lindelöf in charts) has no owner. The design states the C¹ case.
- **Class (b′).** Not stated (no locator, no consumer).
- **Real-tree carrier.** The triage says Tau Ceti has no real-tree carrier. Confirmed at the pin:
  no real-tree or four-point declaration in Tau Ceti or Mathlib. The CAT(0) property of trees is
  therefore the gap above.

## Sources that could not be read

- **KS93** (Korevaar–Schoen 1993) and **Str85** (Struwe 1985) are uncertified, as settled. They
  are cited only by the locators HWZ26, PW26 and JLS25 give:
  - KS93 Theorem 1.10 and §2.2;
  - Str85 Theorem 4.1.
- **Statements built on them.** Every statement that leans on them is restated from a certified
  source (HWZ26 §5.1, JLS25 §2.2.1).
- No reference request was filed.

## Suspicious instructions in fetched text

None found in the source extractions read (HWZ26, SS26, KS24, KS24b, PW26, JLS25, JL22, Wen16,
TW20, GS92, DDW98).

## Notes for the package

Carrier facts at the pins, for whoever packages the design:

- **Real trees.** Tau Ceti has no real-tree carrier, and ContinuumRandomTrees §1.1 is a roadmap
  target.
- **Metrics.** Mathlib's `RiemannianBundle` is pointwise, so tangent norms need an
  `IsContinuousRiemannianBundle` binder.
- **Norms of differentials.** No Hilbert–Schmidt norm of `mfderiv` exists between manifolds.
- **The pull-back Hessian.** ∇du is buildable from Mathlib's Levi-Civita connection and Tau
  Ceti's `CovariantDerivative.pullback`.
- **Two-valued sections.** No quotient bundle E/±1 exists.
- **Plan names.** The target names in plan.json are proposals. The README backticks none of them.

## Library declarations relied on, checked at the pins

| Declaration | File:line at the pin | What it says, and what it omits |
|---|---|---|
| `TauCeti.Manifold.dirichletEnergy` | TauCeti/Geometry/Manifold/Riemannian/DirichletEnergy/Basic.lean:58 | ℝ-valued ∫\|∇φ\|², no ½; junk 0 when not integrable |
| `TauCeti.mapDirichletEnergyDensity`, `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn` | TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean:46, :155, :126 | maps from a Euclidean domain only |
| `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`, `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn` | same file, :67, :180 | J ≤ e and Area ≤ E on Euclidean domains |
| `TauCeti.riemannianVolume` | TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean:109 | the Riemannian measure |
| `TauCeti.Manifold.mgradient`, `TauCeti.Manifold.divergence`, `TauCeti.Manifold.laplaceBeltrami` | TauCeti/Geometry/Manifold/Riemannian/Gradient/Basic.lean:94; Laplacian.lean:87, :401 | Δ_g = div grad, nonpositive |
| `CovariantDerivative.pullback` | TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongMap/Pullback.lean:73 | pull-back connection along a map |
| `CovariantDerivative.sectionalCurvature` | TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Sectional/Basic.lean:82 | needs metric compatibility |
| `TauCeti.Manifold.riemannianExp`, `TauCeti.Manifold.expDomain` | TauCeti/Geometry/Manifold/Riemannian/Geodesic/Exponential.lean:124, :118 | exp defined on expDomain |
| `TauCeti.Manifold.injectivityRadiusAt` | TauCeti/Geometry/Manifold/Riemannian/Geodesic/InjectivityRadius/Basic.lean:73 | valued in ℝ≥0∞ |
| `TauCeti.flowOf` | TauCeti/Geometry/Manifold/Flow/Basic.lean:126 | flow of a vector field |
| `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isQuotientCoveringMap` | TauCeti/AlgebraicTopology/UniversalCover/Basic.lean:70; Action.lean:177 | left π₁-action; needs locally path-connected, path-connected X |
| `TauCeti.UniversalCover.loopDeckHom` | TauCeti/AlgebraicTopology/UniversalCover/Deck/FundamentalGroup/UniversalCover.lean:94 | π₁ →* deck group |
| `TauCeti.UniversalCover.deckFundamentalGroupEquiv`, `TauCeti.UniversalCover.deckFundamentalGroupEquiv_symm_op` | TauCeti/AlgebraicTopology/UniversalCover/Deck/FundamentalGroup/Opposite.lean:62, :80 | deck group ≃ opposite of π₁, g ↦ op(g⁻¹) |
| `Bundle.ContMDiffRiemannianMetric.universalCover`, `TauCeti.UniversalCover.isLocalRiemannianIsometry_proj` | TauCeti/Geometry/Manifold/Riemannian/Covering/Universal.lean:67, :259 | lifted metric; projection a local isometry |
| `IsQuotientCoveringMap.deckIsometry` | TauCeti/Geometry/Manifold/Riemannian/Covering/Deck.lean:90 | deck maps are isometries |
| `TauCeti.IsLocalRiemannianIsometry` | TauCeti/Geometry/Manifold/Riemannian/Isometry/Local.lean:83 | structure, Prop |
| `TauCeti.Isom` | TauCeti/Geometry/Manifold/Riemannian/Isometry/Group.lean:49 | abbrev for the isometry group |
| `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace` | TauCeti/Topology/MetricSpace/CATZero.lean:70; Length.lean:392 | classes on pseudometric spaces; completeness not included |
| `TauCeti.SmoothForm.codifferential` | TauCeti/Geometry/Manifold/Riemannian/Codifferential/Basic.lean:98 | needs an orientation |
| `TauCeti.SmoothForm.exists_local_harmonic_primitive` | TauCeti/Geometry/Manifold/Riemannian/OneForm/Harmonic.lean:33 | needs an orientation |
| `TauCeti.FlatKleinBottle` | TauCeti/Geometry/Manifold/Riemannian/KleinBottle.lean:281 | ℂ modulo the glide and the translation |
| `IsQuotientCoveringMap`, `IsCoveringMap` | Mathlib/Topology/Covering/Quotient.lean:39; Basic.lean:290 | quotient map plus continuous action |
| `RiemannianBundle`, `IsContinuousRiemannianBundle` | Mathlib/Topology/VectorBundle/Riemannian.lean:421, :61 | pointwise inner products; continuity separate |
| `IsContMDiffRiemannianBundle` | Mathlib/Geometry/Manifold/VectorBundle/Riemannian.lean:68 | smooth metric |
| `CovariantDerivative.leviCivitaConnection` | Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean:359 | Levi-Civita connection |
| `MeasureTheory.Measure.toSphere`, `toSphere_apply_univ` | Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:52, :88 | total mass dim E · µ(ball 0 1) |
| `MeasureTheory.IsFundamentalDomain` | Mathlib/MeasureTheory/Group/FundamentalDomain.lean:69 | structure |
| `InnerProductSpace.HarmonicOnNhd` | Mathlib/Analysis/InnerProductSpace/Harmonic/Basic.lean:48 | Euclidean domains |
| `mfderiv` | Mathlib/Geometry/Manifold/MFDeriv/Defs.lean:337 | — |

## Checks run

All were run on the final files.

**Dependency check.** `gate --candidate packages/HarmonicMapsDictionary/design/README.md --only
HarmonicMapsDictionary --order merge-order/ORDER.txt --content <content main>`:

```
candidate: HarmonicMapsDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 36 roadmaps, 140 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Full gate on a scratch copy.** The design README, a placeholder `Suggested.lean` (`import
Mathlib`) and a `metadata.toml` were copied into a scratch tree:

```
gate HarmonicMapsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: HarmonicMapsDictionary (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures are artefacts of the scratch copy at the design stage: it is not a git checkout, and
the roadmap is not yet in the merge order. Every content check is 0.

**Plan validation.** `design.validate_plan(plan, "HarmonicMapsDictionary")` returns `[]`. The
summary is "7 layers, 20 targets, 97 tests, 1 gap (1 for suppliers)".

**Manifest.** `sources check packages/HarmonicMapsDictionary/sources.toml` reports "0 problem(s)".

**Citation resolution.** `roadmaps resolve packages/HarmonicMapsDictionary/design/README.md` was
checked against main and 318 open roadmap pull requests at their heads.

## Cross-roadmap citations found nowhere

None.

## Lean names found nowhere

None. The resolver does not check names outside TauCetiRoadmap ("no pinned Lake packages on this
host"). Every backticked Mathlib and Tau Ceti name was therefore checked by hand at the pins. The
table above gives the file and line of each.
