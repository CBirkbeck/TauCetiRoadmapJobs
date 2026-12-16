Verdict: design
Name: HarmonicMapsDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap for harmonic maps. It states the definitions that harmonic-map papers use to state their main theorems, each with a few Checks that test the definition. It states no theorem of a paper. In particular it states no existence, regularity, uniqueness or compactness theorem: Eells–Sampson, Hartman, Al'ber, Schoen–Uhlenbeck, Sacks–Uhlenbeck, Korevaar–Schoen existence and density, Gromov–Schoen regularity, Struwe's well-posedness and bubbling, and Donaldson–Corlette are cited by name where a definition leans on them. Where a definition needs an object whose existence is such a theorem (the harmonic diffeomorphism behind Hopf(X, Y), the energy functional on Teichmüller space), the section states a predicate or an infimum that needs no existence theorem, and names the cited theorem that identifies it with the papers' wording.

**What no roadmap owns today.** No roadmap on main, in an open pull request or among the board packages owns any of the following, so this roadmap owns them:

- the Dirichlet energy of maps between Riemannian manifolds (Tau Ceti has it only for real functions and for maps from a Euclidean domain);
- ρ-equivariant maps on universal covers and their equivariant energy;
- the Korevaar–Schoen energy of maps into metric spaces, its density measure and directional energies;
- the tension field at fixed metrics, harmonic and weakly harmonic maps, and harmonic maps into NPC spaces and ℝ-trees;
- the Hopf differential, the parametric area of maps from a Riemannian surface, area-minimizing maps and the energy functional on Teichmüller space;
- the second variation of the energy, the energy index, stable and stationary harmonic maps;
- free-boundary harmonic maps and the spectral index;
- the harmonic map heat flow at fixed metrics, with its classical and Struwe solution classes;
- two-valued sections of a vector bundle, ℤ/2 harmonic 1-forms, and the regular and singular sets of harmonic maps to ℝ-trees.

`roadmaps grep` over main and every open roadmap pull request gives:

- no match for "Hopf differential", "free boundary harmonic", "stationary harmonic" or "area-minimizing map";
- "Korevaar" only as the Tauberian-theory author;
- "tension field" only inside "extension field";
- "spectral index" only in other senses (MaassForms, EllAdicHomotopyTypesAndWeights);
- "harmonic 1-form" only for single-valued forms;
- "two-valued" only in other senses.

SobolevMapsBetweenManifolds names harmonic maps as outside its scope and as a downstream roadmap that "would start from Layers 5, 9 and 10".

**Owners that exist and are cited, not restated.**

- RiemannianGeometry/MinimalSurfaces §6.3b owns branched minimal immersions of Riemann surfaces into targets of dimension m ≥ 3, with branch orders and the ρ-equivariant form. §§6.3c–6.3d own the second variation of area, the area index and area stability of branched and equivariant minimal surfaces. This roadmap widens §6.3b to m = 2 in 3.4 and says so; it does not restate the area index.
- Poincare3D §9.2 owns the area of Lipschitz spanning disks through the metric two-Jacobian; §9.5 widens branched minimal spheres to surface targets. Tau Ceti `TauCeti.parametricAreaOn` and `TauCeti.mapDirichletEnergyDensity` give area and energy for maps from a Euclidean domain. 1.1 and 3.2 state the general forms and keep these as agreement Checks.
- SingularRicciFlows §5.1 owns the harmonic map heat flow between families of metrics and on spacetimes (Bamler–Kleiner). 6.1 is the fixed-metric flow, and a Check compares the two.
- RiemannianGeometry R5c owns Schrödinger operators and their eigenvalue counts on closed manifolds. R5e owns weighted Steklov eigenvalues σ_j(ρ) for smooth weights ρ > 0. 5.2 uses both unchanged (see the catch on the weight below).

**Owners named in the filed text that do not exist or are misnamed.**

- "MultipleValuedFunctions, unit 'Two-valued section of a vector bundle'" exists nowhere. 7.1 states two-valued sections.
- "GeometricWaveEquations, unit 'k-equivariant map'" does not exist. GeometricWaveEquations §3.1 states wave maps into compact N ⊂ ℝ^m and leaves equivariant and corotational maps outside. The corotational ansatz is written out in the Check of 6.1 that uses it.
- "Variational eigenvalue of a measure (RiemannianGeometry, this plan)" does not exist, and the definition does not need it. 5.1 Check 4 shows that the weight |∂_ν u| of a nonconstant smooth free-boundary harmonic map is smooth and positive, so R5e applies as it stands.
- Holomorphic quadratic differentials H⁰(X, K_X^⊗2) are identified in TeichmullerGeometry §0.1. §7.5, named in the filed text, uses them for Teichmüller's theorem. Teichmüller space itself is TeichmullerGeometry §1.2, markings are §0.4, and uniformization is §4.5.
- SmoothBundlesConnections B2.1 (associated bundles) has vector fibres only. The flat N-bundle S̃ ×_ρ N of SS26 §2.2.1 is a fibre bundle with fibre N. 1.3 therefore takes equivariant maps on the universal cover as the carrier and states the flat-bundle form as a Check.

**Generality.** Each section states the widest setting that its sources need.

- **Riemannian sources.** Riemannian manifolds of any dimension, possibly noncompact, with compactly supported variations. Manifolds with boundary appear only in 5.1–5.2, in R5e's setting.
- **Riemannian targets.** For C² maps, any Riemannian manifold. For Sobolev maps, either a compact N isometrically embedded in ℝ^L (SobolevMapsBetweenManifolds §10.1, as in KS24 and JLS25), or the intrinsic classes of SobolevMapsBetweenManifolds §5.4 for noncompact targets such as the symmetric spaces of SS26.
- **Metric targets.** Complete metric spaces for the Korevaar–Schoen energy (HWZ26 §5.1). For harmonic maps, NPC spaces (complete CAT(0), CATZeroSpaces §1.1) and complete ℝ-trees (ContinuumRandomTrees §1.1).
- **Equivariance.** A homomorphism ρ from the deck group of the universal cover to the isometry group of the target. The deck group is identified with π₁ only through Tau Ceti `TauCeti.UniversalCover.deckFundamentalGroupEquiv`, which is the opposite group (the trap MinimalSurfaces §6.3b records). Wen16 Definition 3.9 writes the same condition with a right action, u(xγ) = u(x)ρ(γ).
- **Surfaces.** Riemann surfaces, possibly noncompact or with boundary, for the Hopf differential, area and minimal maps. Closed surfaces of genus ≥ 2 for the energy on Teichmüller space.
- **Heat flow.** Classical solutions for any (M, N). Struwe's class for two-dimensional M: closed surfaces into compact N (Str85, cited), and ℝ² → S² (JLS25).

**Out of scope.** These are excluded from statement. Some appear as cited remarks:

- existence, uniqueness and regularity of harmonic maps, and of equivariant harmonic maps to trees and to symmetric spaces (KS93, Mes02, Donaldson, Corlette);
- the theorem that a harmonic map homotopic to a diffeomorphism between hyperbolic surfaces is a diffeomorphism (Sampson; Schoen–Yau);
- Korevaar–Schoen's existence of the energy density measure and of directional energies (KS93 Theorem 1.10, cited);
- the equivalence of the local and the global minimising definitions of harmonic maps into NPC spaces;
- continuity of |∇u| and the Hausdorff dimension and rectifiability of singular sets (HWZ26 Remark 5.13, Theorems 5.4–5.9; GS92 Theorem 6.4);
- the bubbling, energy identity and continuous-in-time decomposition theorems for the heat flow;
- eigenvalue optimisation, and the admissible measures and L^(n−1) weights of KS24 §4.2 that it uses;
- Morgan–Shalen compactification;
- harmonic map rays on Teichmüller space;
- minimal submanifolds as such (MinimalSurfaces, MinMaxMinimalHypersurfaces);
- wave maps (GeometricWaveEquations).

**Layers.** Seven layers, 1–7, in the order of construction:

- Layer 1: energies of maps.
- Layer 2: tension field and harmonic maps.
- Layer 3: maps from surfaces.
- Layer 4: second variation, stability and stationarity.
- Layer 5: free boundary and spectral index.
- Layer 6: the harmonic map heat flow.
- Layer 7: two-valued forms and maps to ℝ-trees.

The filed order defines "Harmonic map" (its Layer 2) through the tension field, which it defines only in its Layer 5. The tension field therefore moves to 2.1. Stationarity (filed Layer 7) uses the Hopf differential in its Check 3, so maps from surfaces (Layer 3) come before Layer 4.

**Section numbering and Lean.** Each definition below is one numbered section with its own Needs line, so that a consumer can cite it alone. The numbering is a proposal; the design fixes it. Suggested.lean declares only what the pinned libraries can express. What is statable is listed under Risks.

## Final targets

The 15 filed definitions are marked *(filed)*. The filed "Harmonic map" is split into 2.2 (Riemannian targets) and 2.3 (metric targets). The rest are supporting definitions that no roadmap or library states. The rule "no gaps" makes them part of this roadmap, each in its own section before its first use.

Locators use the numbering of the versions recorded in `sources.toml`. Page numbers are printed pages of those versions. KS93 and Str85 are uncertified and are cited by locator only.

### Layer 1: energies of maps

**1.1 Dirichlet energy of maps** (supporting).

- **Setting.** (M, g) and (N, h) are Riemannian manifolds, M of dimension m, possibly noncompact or with boundary. The map u : M → N is C¹, or lies in W^(1,2)_loc(M, N) in the sense of SobolevMapsBetweenManifolds §10.1 (compact N ⊂ ℝ^L) or §5.4 (intrinsic classes).
- **Definition.**
  - |du|² is the Hilbert–Schmidt norm squared, Σ_i h(du(e_i), du(e_i)) over a g-orthonormal frame, which is the trace tr_g(u*h).
  - The energy density is e(u) = ½|du|².
  - The energy on a measurable K ⊆ M is E(u; K) = ∫_K e(u) dv_g ∈ [0, ∞], and E(u) = E(u; M).
- **Conventions.** These are traps the section must record:
  - SobolevMapsBetweenManifolds §5.1's ‖Df‖ is the operator norm, not the Hilbert–Schmidt norm.
  - Tau Ceti `TauCeti.Manifold.dirichletEnergy` is ∫‖grad φ‖² for real functions, without the factor ½.
  - Tau Ceti `TauCeti.mapDirichletEnergyDensity` is ½ the squared Frobenius norm for maps from a Euclidean domain.
  - Wen16 (3.5) integrates |du|² without ½.
- **Locator.** KS24 §2, p. 11; SS26 §2.2, p. 11 (energy density and E(S, h)); JLS25 (1.1), p. 1.
- **Checks.**
  - For N = ℝ, E(u) = ½ `TauCeti.Manifold.dirichletEnergy` u.
  - On a Euclidean domain, e(u) is `TauCeti.mapDirichletEnergyDensity` u.
  - The identity of the round Sⁿ has e = n/2. For n = 2, E(id) = 4π.
  - If dim M = 2, E(u) is unchanged under g ↦ e^(2φ) g. The scalar case is RiemannianGeometry/Surfaces Layer 5 (§§5.1–5.2).
  - E is invariant under isometries of M and of N.
- *Needs:* SobolevMapsBetweenManifolds §5.4, §10.1; DifferentialGeometry 12.4 (Riemannian measure); Mathlib `Bundle.RiemannianMetric`.

**1.2 Korevaar–Schoen energy** *(filed)*.

- **Setting.** (Ω, g) is a Riemannian n-manifold without boundary, possibly noncompact or incomplete. (X, d) is a complete metric space. The map u : Ω → X is locally L²: ∫_K d(u(x), p)² dµ < ∞ for every compact K ⊆ Ω and p ∈ X.
- **Definition.**
  - Ω_ε is the set of x at which exp_x is defined on the open ε-ball.
  - For x ∈ Ω_ε, e_ε(x) = (c_n / ε^(n−1)) ∫ over ∂B_ε(x) of d(u(x), u(y))²/ε² dσ(y). Set e_ε = 0 off Ω_ε.
  - The energy is E(u) = sup over φ ∈ C_c(Ω) with 0 ≤ φ ≤ 1 of limsup as ε → 0 of ∫ φ e_ε dµ.
  - W^(1,2)(Ω, X) is the set of maps of finite energy; W^(1,2)_loc(Ω, X) asks this on relatively compact open subsets.
  - The energy density measure is the weak limit e dµ of e_ε dµ (KS93 Theorem 1.10, cited). Set |∇u| = e^(1/2).
  - For a Lipschitz vector field Z, let x + εZ be the time-ε flow of Z. The directional energy |u_*(Z)|² dµ is the weak limit of d(u(x), u(x + εZ))²/ε² dµ (KS93, cited).
- **Normalisation.** The design fixes c_n once.
  - HWZ26 (16) takes c_n = 1/ω_(n−1), with ω_(n−1) the area of S^(n−1). For a C¹ map into a Riemannian target, e is then |du|²/n, the average of |du(θ)|² over unit vectors θ. So E^KS = (2/n)·E (1.1).
  - Recommended: c_n = n/ω_(n−1). Then e = |du|², E^KS = 2E, and the regular-set identity of 7.3 reads |∇u| = |df|.
  - Whichever is chosen, Check 1 records the comparison.
  - KS93's own normalisation is not checked here (no text was read).
- **Locator.** HWZ26 §5.1, (16), pp. 16–17; KS93 Theorem 1.10 (uncertified).
- **Checks** (the filed Checks, with the normalisation made explicit).
  1. For a C¹ map into ℝ^L, or into a Riemannian N with its distance: e_ε(x) → c_n ω_(n−1) |du(x)|²/n, and |u_*(Z)|² = |du(Z)|². With HWZ26's c_n this is |du|²/n, so E^KS = (2/n)·E.
  2. E(φ ∘ u) = E(u) for isometries φ of X, and the density measure is unchanged. So the density of a ρ-equivariant map is deck-invariant (used in 1.3).
  3. If u = ι ∘ f with ι : ℝ ⊇ I → X an isometric embedding of an interval, then e(u) = e(f). The energy is the normalised Dirichlet energy of the real function f.
  4. On a Euclidean domain Ω of finite volume, constants have e_ε = 0. An L-Lipschitz u has e_ε ≤ c_n ω_(n−1) L² (= L² with HWZ26's c_n), so E(u) ≤ c_n ω_(n−1) L² vol(Ω).
- *Needs:* 1.1 (for Check 1); Completed/HopfRinow (exponential map, geodesic spheres); DifferentialGeometry Layer 3 (flows); Mathlib weak convergence of measures, L^p spaces.

**1.3 Equivariant maps and equivariant energy** (supporting).

- **Setting.** M is a connected Riemannian manifold and p : M̃ → M its universal cover with the pulled-back metric. Γ is the deck group, acting by isometries. Y is a Riemannian manifold N or a complete metric space X, and ρ : Γ → Isom(Y) is a homomorphism.
- **Definition.**
  - ũ : M̃ → Y is ρ-equivariant if ũ(γx) = ρ(γ)(ũ(x)) for all γ ∈ Γ and x ∈ M̃.
  - For ũ that is C¹ or locally W^(1,2) (1.1 or 1.2), the energy density is Γ-invariant and descends to a function ē on M.
  - The equivariant energy is E_ρ(ũ) = ∫_M ē dv_g = ∫_F e(ũ) dv for any measurable fundamental domain F.
- **Locator.** SS26 §1.1, pp. 2–3, and §2.2.1, p. 11; HWZ26 p. 23; Wen16 Definition 3.9 and (3.5), p. 27; PW26 §3.3, (3.4), p. 19.
- **Checks.**
  - The equivariant energy does not depend on the fundamental domain.
  - For trivial ρ, the ρ-equivariant maps are the lifts of maps M → Y, with the same energy.
  - On the flat torus ℝ²/ℤ² with ρ(γ) the translation by γ, ũ = id is ρ-equivariant with E_ρ = 1.
  - Flat-bundle form: ρ-equivariant maps correspond to sections of (M̃ × N)/Γ → M, with Γ acting diagonally (SS26 §2.2.1). Under Tau Ceti's deck-group identification, a representation of π₁ is a representation of Γ only through the opposite group.
- *Needs:* 1.1, 1.2; Tau Ceti's universal cover and deck group (`TauCeti.UniversalCover.deckFundamentalGroupEquiv`); Mathlib covering spaces.

### Layer 2: tension field and harmonic maps

**2.1 Tension field** *(filed)*.

- **Setting.** (M, g), (N, h) Riemannian manifolds, u : M → N of class C².
- **Definition.**
  - ∇du is the covariant derivative of du ∈ Γ(T*M ⊗ u*TN), for the Levi-Civita connection of g and the pull-back along u of that of h.
  - The tension field is τ(u) = tr_g ∇du ∈ Γ(u*TN).
  - Extrinsic form, for N ⊂ ℝ^L isometric with II_N(X, Y) = (D_X Y)^⊥: τ(u) = Δ_g u − tr_g II_N(du, du) = (Δ_g u)^⊤, with Δ_g = div grad componentwise.
  - For the unit sphere S^k ⊂ ℝ^(k+1): τ(u) = Δ_g u + |du|² u.
  - Distributional form: for u ∈ W^(1,2)_loc(M, N) with N compact, τ(u) is the ℝ^L-valued distribution Δ_g u − tr_g II_N(u)(du, du). The second term is L¹_loc.
- **Sign conventions** (all recorded in the section):
  - KS24 (2.1) and KS24b use the positive Laplacian d*d, so the sphere equation reads Δ_g u = |du|² u there.
  - Wen16 (3.6) defines τ(u) = d*∇du, the negative of tr_g ∇du. Its harmonic maps are the same.
  - JLS25's T(u) = Δu + u|∇u|² uses div grad and agrees with τ.
  - Tau Ceti `TauCeti.Manifold.laplaceBeltrami` is the metric trace of the Hessian (div grad).
- **Locator.** KS24 (2.1), p. 11; JLS25 §1, p. 2; Wen16 (3.6) and Definition 3.10, pp. 27–28.
- **Checks** (filed).
  1. For N = ℝ, τ(u) = Δ_g u. For a curve γ, τ(γ) = ∇_(γ′)γ′.
  2. For u : ℝ² → S², τ(u) = Δu + |∇u|²u = (Δu)^⊤. The identity of S² (Δx_i = −2x_i, |d id|² = 2) has τ = 0.
  3. First variation: d/dt E(u_t) at t = 0 is −∫⟨τ(u), ∂_t u_t⟩ dv_g for compactly supported variations.
  4. For time-independent metrics, SingularRicciFlows §5.1's operator Δ_(g′,g)χ of χ : (M′, g′) → (M, g) is τ(χ). The design confirms the order of the metrics against Bamler–Kleiner Definition 6.11.
- *Needs:* 1.1; Completed/HopfRinow Layer 1 (Levi-Civita connection); Tau Ceti `CovariantDerivative.pullback`; RiemannianGeometry R5a (second fundamental form); DifferentialGeometry 12.3; SobolevMapsBetweenManifolds §10.1.

**2.2 Harmonic and weakly harmonic maps** *(filed, Riemannian targets)*.

- **Setting.** As in 2.1. For weak maps, N is compact and isometrically embedded in ℝ^L.
- **Definition.**
  - A C² map u is harmonic if τ(u) = 0.
  - u ∈ W^(1,2)_loc(M, N) is weakly harmonic if ∫⟨du, dφ⟩ dv_g + ∫⟨tr_g II_N(u)(du, du), φ⟩ dv_g = 0 for all φ ∈ C_c^∞(M, ℝ^L). Equivalently, d/dt E(π_N(u + tφ)) = 0 at t = 0, with π_N the nearest-point retraction (SobolevMapsBetweenManifolds §9.2).
  - A ρ-equivariant ũ (1.3) is harmonic if τ(ũ) = 0.
- **Locator.** KS24 §2, p. 11; SS26 Definition 2.3, p. 11; Wen16 Definition 3.10, p. 28.
- **Checks** (filed, plus agreement Checks).
  1. Constant maps, local isometries and totally geodesic maps are harmonic. The harmonic maps from an interval or a circle are the constant-speed geodesics.
  2. For N = ℝ these are harmonic functions. Holomorphic maps between Riemann surfaces with conformal metrics are harmonic, e.g. z ↦ z^d on the round S².
  3. The equator S¹ → S² and id : S² → S² are harmonic. x ↦ x/|x| is weakly harmonic in W^(1,2)(B³, S²) (|d(x/|x|)|² = 2/|x|² is integrable) and is not continuous.
  4. A C² map is harmonic iff it is critical for E under compactly supported variations (2.1 Check 3). A ρ-equivariant C² map is harmonic iff it is critical for E_ρ under equivariant variations.
- *Needs:* 1.1, 1.3, 2.1; SobolevMapsBetweenManifolds §9.2, §10.1.

**2.3 Harmonic maps into metric spaces** *(filed, metric targets)*.

- **Setting.** (Ω, g) as in 1.2. X is an NPC space (Tau Ceti `TauCeti.IsCATZeroSpace` with `CompleteSpace`, CATZeroSpaces §1.1) or a complete ℝ-tree (ContinuumRandomTrees §1.1).
- **Definition.**
  - u ∈ W^(1,2)_loc(Ω, X) is harmonic if E(u; U) ≤ E(v; U) for every relatively compact open U and every v ∈ W^(1,2)_loc(Ω, X) that agrees with u off a compact subset of U.
  - For M closed and ρ : Γ → Isom(X), a ρ-equivariant locally W^(1,2) map ũ is an equivariant energy minimiser if E_ρ(ũ) ≤ E_ρ(ṽ) for every ρ-equivariant locally W^(1,2) map ṽ.
  - HWZ26 p. 23 records that for trees the two notions agree on equivariant maps. That is a cited theorem, as is the agreement of local and global minimising for NPC targets (KS93 §2.2).
- **Locator.** HWZ26 §5.1, p. 17, and p. 23; KS93 §2.2 and pp. 643, 656 (uncertified, as cited in HWZ26 and PW26 §3.3); PW26 §3.3, pp. 18–19; DDW98 Theorem 3.1.
- **Checks.**
  1. *(filed)* From an interval into an ℝ-tree, or any NPC space, the harmonic maps are the constant-speed geodesics.
  2. For X = ℝ, the harmonic maps are the harmonic functions.
  3. If u = ι ∘ f with ι an isometric embedding of an interval I, then u is harmonic iff f is a harmonic function. The nearest-point projection onto the convex set ι(I) is 1-Lipschitz, so competitors may be taken in ι(I).
  4. For X a complete simply connected Riemannian manifold of nonpositive curvature and u of class C², u is harmonic here iff τ(u) = 0. The proof is convexity of E along the geodesic homotopy.
- *Needs:* 1.2, 1.3, 2.2; CATZeroSpaces §1.1; ContinuumRandomTrees §§1.1, 1.4; Tau Ceti `TauCeti.IsGeodesicSpace`.

### Layer 3: maps from surfaces

**3.1 Hopf differential** *(filed)*.

- **Setting.** X is a Riemann surface and (N, h) a Riemannian manifold. f : X → N is C¹, or W^(1,2)_loc (then Φ(f) has L¹_loc coefficients).
- **Definition.**
  - Φ(f) is the (2,0)-part of f*h. In a local holomorphic coordinate z = x + iy, Φ(f) = h(f_z, f_z) dz², with f_z = ½(f_x − i f_y) and h extended complex-bilinearly. So Φ(f) = ¼(|f_x|² − |f_y|² − 2i h(f_x, f_y)) dz².
  - For a conformal target metric ρ(w)|dw|² on a surface, Φ(f) = ρ(f) f_z conj(f_(z̄)) dz².
  - For a ρ-equivariant f̃ : X̃ → N, Φ(f̃) is deck-invariant and descends to X.
  - For marked closed hyperbolic surfaces X, Y (TeichmullerGeometry §0.4, §4.5), the predicate "Φ is the Hopf differential of a harmonic map X → Y in the marked class" is stated here. The function Hopf(X, Y) is defined from it once existence, uniqueness and the diffeomorphism property are cited (Eells–Sampson, Hartman, Sampson, Schoen–Yau, as listed in PW26 §3.1).
- **Locator.** PW26 §3.2, (3.1), p. 18; SS26 §2.2, p. 11 (⟨∂h, ∂h⟩).
- **Metric targets.** For maps to ℝ-trees the Hopf differential is (∂f)² on the regular set (7.3). The Korevaar–Schoen pull-back tensor that would define it everywhere needs KS93, which is uncertified. PW26 uses it only in §3.3's discussion of minimal suspensions, so it is left to the design as an optional widening.
- **Checks** (filed, with one locator corrected).
  1. Φ(f) = 0 exactly when f is weakly conformal. Holomorphic maps between Riemann surfaces with conformal metrics have Φ = 0.
  2. For f(x + iy) = (ax, by) from ℂ to flat ℝ², Φ(f) = ¼(a² − b²) dz².
  3. If f is harmonic, Φ(f) is holomorphic. When X is closed it lies in H⁰(X, K_X^⊗2), which is TeichmullerGeometry §0.1 (the filed text says §7.5).
  4. Φ(f ∘ φ) = φ*Φ(f) for a biholomorphism φ, so Φ does not depend on the coordinate.
  5. The two formulas agree, since h(∂_w, ∂_w) = 0 and h(∂_w, ∂_(w̄)) = ρ/2.
- *Needs:* 1.3, 2.2; TeichmullerGeometry §0.1, §0.4, §4.5; ComplexKahlerGeometry 7.7 and Layer 4 (K4); PseudoholomorphicCurveAnalysis §2.4 (isothermal coordinates).

**3.2 Area of a map** *(filed)*.

- **Setting.** Σ is a surface with a Riemannian metric or a conformal structure, and (N, ν) a Riemannian manifold. h ∈ W^(1,2)_loc(Σ, N); C¹ and Lipschitz maps are cases.
- **Definition.**
  - J h = √det_g(h*ν) is the two-dimensional Jacobian.
  - Area(h; K) = ∫_K J h dA_g. It does not depend on g, and the image is counted with multiplicity.
  - For a ρ-equivariant map from the universal cover of a closed surface S, the descended density is integrated over S.
- **Narrower forms kept as agreement Checks.** Tau Ceti `TauCeti.parametricAreaOn` (maps from a Euclidean domain), Poincare3D §9.2 (Lipschitz spanning disks), and GeometricMeasureTheory Conventions item 9 (the area Jacobian as normDet).
- **Locator.** SS26 (6)–(7), p. 11; KS24b §2.6, p. 18.
- **Checks** (filed, plus three).
  1. The branched cover z ↦ z^d of the round S² has Area 4πd.
  2. h(x, y) = (2x, y) on the flat unit square has Area 2 and E = ½(4 + 1) = 5/2.
  3. Area(h ∘ ψ) = Area(h) for every diffeomorphism ψ of Σ, while E depends on the conformal structure.
  4. Pointwise √det ≤ ½ tr, so Area ≤ E, with equality iff h is weakly conformal. On Euclidean domains this is Tau Ceti `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`.
  5. In a conformal coordinate with g = |dz|², write e = ½|dh|² and Φ(h) = φ dz². Then J h = √(e² − 4|φ|²); in Check 2, e = 5/2, φ = 3/4 and J h = 2. SS26 (6) is this identity in its own normalisation.
  6. On a Euclidean domain, Area agrees with `TauCeti.parametricAreaOn`.
- *Needs:* 1.1, 1.3, 3.1; SobolevMapsBetweenManifolds §10.1; DifferentialGeometry 12.4; Poincare3D §9.2; GeometricMeasureTheory (Conventions item 9, §2.3).

**3.3 Area-minimizing maps and the energy on Teichmüller space** *(filed, with a supporting part)*.

- **Setting.** Σ is a closed surface. The competitor class 𝒞 is fixed in advance: either all maps homotopic to h (C¹, or Lipschitz, or continuous W^(1,2)), or, for fixed ρ and marking, all ρ-equivariant locally W^(1,2) maps.
- **Definition.**
  - h is area minimizing in 𝒞 if Area(h) ≤ Area(h′) for every h′ ∈ 𝒞. The conformal structure is free, since area does not depend on it. Minimizers are counted up to reparametrization.
  - *(supporting)* For Σ_g of genus g ≥ 2, ρ : π₁(Σ_g) → Isom(N), and S in Teichmüller space (TeichmullerGeometry §1.2), set E_ρ(S) = inf of E_ρ(f̃) (1.3) over ρ-equivariant locally W^(1,2) maps f̃ : S̃ → N.
  - SS26 §1.1 writes E_ρ(S) as the energy of the harmonic map, which needs Donaldson–Corlette existence (cited). The infimum needs none, and the two agree when the harmonic map exists.
- **Locator.** SS26 §1.1, pp. 2–3.
- **Instances, not suppliers.** Poincare3D §9.2 (disks with fixed boundary loop) and DiffeomorphismGroupsOfThreeManifolds §5.2 (open pull request #4019; least-area annuli and tori).
- **Checks** (filed, plus one).
  1. The inclusion T² × {pt} ⊂ T³ = T² × S¹ (flat) is area minimizing in its homotopy class. The projection p onto T² does not increase area, and p ∘ h′ is homotopic to the identity, so it has degree 1 and area at least area(T²).
  2. Reparametrizations have the same area, so minimizers are never unique as maps.
  3. A constant map is area minimizing among null-homotopic maps, so the class must be specified.
  4. Area(f̃) ≤ E_ρ(f̃) for each competitor (3.2 Check 4), so the infimum of Area is at most inf over S of E_ρ(S).
- *Needs:* 1.3, 3.2; TeichmullerGeometry §0.4, §1.2.

**3.4 Minimal maps and branched minimal immersions** *(filed as "Branched immersion")*.

- **Setting.** Σ is a Riemann surface, possibly with boundary, and (N, h) a Riemannian manifold of dimension m ≥ 2.
- **Definition.**
  - f is weakly conformal if Φ(f) = 0 (3.1).
  - A minimal map is a harmonic, weakly conformal map. Constants are allowed (SS26 Definition 2.4, Remark 2.5).
  - A branched minimal immersion is a nonconstant minimal map.
  - For m ≥ 3 this is MinimalSurfaces §6.3b's notion, with its branch order k (u_z = z^k ψ, ψ(0) ≠ 0) and ρ-equivariant form. This section widens it to m = 2. KS24b's ̄λ₁-maximal maps M → Sⁿ include n = 2 (the identity of the round S²). Poincare3D §9.5 did the same for spheres.
  - The filed general branched immersion (smooth, immersive off a discrete set B, with f*h = |z|^(2k) e^(2v)|dz|² near each point of B in a conformal coordinate, k ≥ 1, v smooth) is stated as well. That a nonconstant minimal map is one is cited (SS26 Remark 2.5).
- **Locator.** SS26 Definition 2.4 and Remark 2.5, p. 11; KS24b §2.3, p. 15; KS24 §1, pp. 2–3 (stable minimal two-spheres in the sense of branched minimal immersions).
- **Area index and stability.** These stay in MinimalSurfaces §§6.3c–6.3d, which match SS26's index (p. 9) and Proposition 3.1.
- **Checks** (filed, plus two).
  1. z ↦ z^m pulls back |dw|² to m²|z|^(2(m−1))|dz|²: branch order m − 1 at 0.
  2. z ↦ (z², z³) into ℂ² pulls back to |z|²(4 + 9|z|²)|dz|²: branch order 1.
  3. The fold (x, y) ↦ (x, y²) has a non-discrete critical set, so it is not a branched immersion.
  4. For m ≥ 3 the definition agrees with MinimalSurfaces §6.3b, where §6.3b's k is the filed m.
  5. z ↦ z^d on the round S² is a branched minimal immersion into S² (m = 2), with branch order d − 1 at 0 and at ∞.
- *Needs:* 2.2, 3.1; RiemannianGeometry/MinimalSurfaces §§6.3b–6.3d; Poincare3D §9.5; ComplexKahlerGeometry 7.7.

### Layer 4: second variation, stability and stationarity

**4.1 Second variation of the Dirichlet energy** *(filed)*.

- **Setting.** (M, g) is a Riemannian manifold; when M is noncompact, variations are compactly supported. N ⊂ ℝ^L is compact. u ∈ W^(1,2)(M, N) is weakly harmonic.
- **Definition.**
  - V(u) = {v ∈ W^(1,2) ∩ L^∞(M, ℝ^L) : v(x) ∈ T_(u(x))N a.e.}.
  - Q_u(v) = ∫(|dv|² − ⟨tr_g II_N(u)(du, du), II_N(u)(v, v)⟩) dv_g. This equals d²/dt² E(π_N(u + tv)) at t = 0.
  - For smooth u, the intrinsic form is ∫(|∇v|² − Σ_i ⟨R^N(v, du(e_i))du(e_i), v⟩) dv_g on Γ(u*TN). The curvature convention is ⟨R(v, X)X, v⟩ = sec(v, X)|v ∧ X|².
- **Locator.** KS24 (2.3) and V(u), pp. 11–12.
- **Checks** (filed, plus one).
  1. For N = S^k, II(X, Y) = −⟨X, Y⟩u, so Q_u(v) = ∫(|dv|² − |du|²|v|²).
  2. For N = ℝ^L, Q_u(v) = ∫|dv|² ≥ 0.
  3. For the equator of S² on a circle of length 2π, v = e₃ gives Q_u(e₃) = −2π.
  4. On an interval, the intrinsic form along a geodesic is RiemannianGeometry R3's index form.
  5. For smooth u the extrinsic and intrinsic forms agree, by the Gauss equation.
- *Needs:* 2.2; RiemannianGeometry R3, R5a; SobolevMapsBetweenManifolds §9.2, §10.1; Tau Ceti `CovariantDerivative.sectionalCurvature`.

**4.2 Energy index and stable harmonic maps** *(filed as "Stable harmonic map")*.

- **Definition.**
  - ind_E(u) is the supremum, in ℕ ∪ {∞}, of dim V over subspaces V ⊆ V(u) on which Q_u is negative definite.
  - ind_E(u; Ω) uses V(u) ∩ W^(1,2)_0(Ω, ℝ^L).
  - u is stable if ind_E(u) = 0, i.e. Q_u ≥ 0 on V(u). It is stable in Ω if ind_E(u; Ω) = 0, and locally stable if every point has a neighbourhood where u is stable.
  - For smooth u on closed M, ind_E(u) is the number of negative eigenvalues of the Jacobi operator, a Schrödinger operator on u*TN in RiemannianGeometry R5c's sense.
- **Locator.** KS24 §2, p. 12. KS24 omits the "max" in its display for ind_E(u; Ω); this is a typo there.
- **Checks** (filed, plus one).
  1. Every smooth harmonic map into a manifold of nonpositive sectional curvature is stable.
  2. A map minimising E among compactly supported variations is stable.
  3. The equator S¹ → S² is unstable.
  4. Constant maps are stable.
  5. id : S² → S² is stable. E ≥ Area ≥ 4π on degree-one maps (3.2 Check 4), with equality at id.
- *Needs:* 4.1, 3.2; RiemannianGeometry R5c.

**4.3 Stationary harmonic maps** *(filed)*.

- **Definition.** A weakly harmonic u ∈ W^(1,2)(M, N) is stationary if ∫(½|du|² div X − Σ_(i,j)⟨du(e_i), du(e_j)⟩⟨∇_(e_i)X, e_j⟩) dv_g = 0 for every compactly supported smooth vector field X. Equivalently, u is critical for the domain variations u ∘ Φ_t, with Φ_t the flow of X. Equivalently again, the stress–energy tensor ½|du|²g − u*h is weakly divergence-free.
- **Locator.** KS24 (2.2), p. 11.
- **Checks** (filed, with Check 2 corrected).
  1. C² harmonic maps are stationary: the divergence of ½|du|²g − u*h is −⟨τ(u), du⟩.
  2. *(corrected)* For M an interval and any u ∈ W^(1,2)(I, N), criticality for domain variations holds iff |u′|² is constant a.e. (du Bois-Reymond). Weakly harmonic curves are smooth geodesics, so every one of them is stationary. The filed "exactly when it has constant speed" is vacuous for them.
  3. For two-dimensional M, stationarity is equivalent to the Hopf differential being weakly holomorphic (3.1).
- *Needs:* 2.1, 2.2, 3.1; DifferentialGeometry Layer 3, 12.3.

### Layer 5: free boundary and spectral index

**5.1 Free-boundary harmonic maps** *(filed)*.

- **Setting.**
  - (M, g) is a compact Riemannian manifold with nonempty boundary, every component of which meets ∂M. This is R5e's setting.
  - ν is the outward unit normal (DifferentialGeometry 12.5).
  - Γ ⊂ N is a closed embedded submanifold of a Riemannian manifold N.
  - Maps are smooth up to the boundary (KS24 Definition 4.17). Sobolev maps on manifolds with boundary are not owned (see Risks).
- **Definition.**
  - (a) u : M → N is free-boundary harmonic with respect to Γ if u is harmonic, u(∂M) ⊆ Γ, and ∂_ν u(p) ⊥ T_(u(p))Γ for p ∈ ∂M.
  - (b) For N = ℝ^(k+1) and Γ = S^k: u : M → B^(k+1) has harmonic components, u(∂M) ⊆ S^k, and ∂_ν u ∥ u on ∂M (KS24b §2.4). KS24 Definition 4.17 adds u⁻¹(S^k) = ∂M.
  - (c) A free-boundary minimal map is a weakly conformal map as in (b) from a surface (3.4). The nonconstant ones are KS24b's branched free-boundary minimal immersions.
- **Locator.** KS24 Definition 4.17, p. 48; KS24b §2.4, p. 16.
- **Checks** (filed, plus three).
  1. The identity of the closed unit disc is free-boundary harmonic into B²: ∂_ν x = x.
  2. A constant map to a point of S^k satisfies (b) but not u⁻¹(S^k) = ∂M.
  3. If |∂_ν u| ≡ σ is constant, every nonzero component of u is a Steklov eigenfunction with eigenvalue σ. For example, (x, y, 0) : D² → B³ has σ = 1.
  4. *(new; replaces the filed missing owner)* Let M be connected and u as in (b). Then u⁻¹(S^k) = ∂M iff u is nonconstant: |u|² is subharmonic (Δ|u|² = 2|du|²), so apply the strong maximum principle. In that case ∂_ν u = λu with λ = ⟨∂_ν u, u⟩ > 0 on ∂M by the Hopf boundary lemma. So |∂_ν u| = λ is smooth and positive, and ∂_ν u = |∂_ν u| u, which is the filed formulation.
  5. E(u) = ½∫_(∂M) |∂_ν u| ds, by Green's formula (KS24b §2.4).
  6. (a) holds iff u is critical for E among smooth maps with u(∂M) ⊆ Γ.
- *Needs:* 2.2, 3.4; DifferentialGeometry 12.5; RiemannianGeometry R5c, R5e.

**5.2 Spectral index** *(filed)*.

- **Definition.**
  - (a) For a harmonic u : (M, g) → S^k on a closed M, ind_S(u) is the number, with multiplicity, of negative eigenvalues of L_u = Δ⁺ − |du|² on functions. This is R5c's scalar Schrödinger operator with q = −|du|².
  - (b) For a nonconstant free-boundary harmonic u : M → B^(k+1) (5.1 (b)) on a compact connected M, the weight ρ_u = |∂_ν u| is smooth and positive (5.1 Check 4). Set ind_S(u) = #{j ≥ 0 : σ_j(ρ_u) < 1}, with R5e's σ_j indexed from σ₀ = 0. The components of u are eigenfunctions for 1, so this is KS24 Definition 4.17's "σ_(m−1) < σ_m = 1". On surfaces it is KS24b's λ₁(N, [g], µ_u) = 1 for spectral index 1.
  - KS24 §4.2's admissible measures and L^(n−1) weights serve the papers' optimisation theorems, not this definition, and stay out.
- **Locator.** KS24 Definition 4.8, p. 41, and Definition 4.17, p. 48; KS24b §§2.3–2.4, pp. 14–16.
- **Checks** (filed, plus one).
  1. A constant map from a closed manifold has ind_S = 0.
  2. id of the round Sⁿ has |du|² = n and ind_S = 1. For n = 2, ind_E(id) = 0 (4.2 Check 5), so the two indices differ.
  3. The identity of the flat unit disc has ρ_u = 1 and Steklov eigenvalues 0, 1, 1, 2, 2, …, so ind_S = 1.
  4. ind_S is unchanged under isometries of S^k or B^(k+1).
  5. For nonconstant u in (a), 0 is an eigenvalue of L_u, with the components of u as eigenfunctions.
- *Needs:* 2.2, 4.2, 5.1; RiemannianGeometry R5c, R5e.

### Layer 6: the harmonic map heat flow

**6.1 Harmonic map heat flow** *(filed)*.

- **Setting.** (M, g) is a Riemannian manifold and N a Riemannian manifold, compact and isometrically embedded in ℝ^L when weak solutions are meant. T ∈ (0, ∞] and u₀ : M → N.
- **Definition.**
  - (a) A classical solution is u ∈ C^(2,1)(M × (0, T)) (PDE §6.4) with values in N and ∂_t u = τ(u(t)), continuous up to t = 0 with u(0) = u₀.
  - (b) Struwe's class, for two-dimensional M: V^T_τ is the set of measurable u : [τ, T] × M → N with sup_t E(u(t)) + ∫_τ^T (‖∂_t u‖²_(L²) + ‖∇²u‖²_(L²)) dt < ∞, and V^T = V^T_0. A Struwe solution lies in V^T and satisfies the equation in the sense of distributions.
    - On ℝ² the energy class is H¹(ℝ²; S²) = {u ∈ Ḣ¹(ℝ²; ℝ³) : |u| = 1 a.e.}, with the homogeneous norm.
    - The filed text omits the condition ∇²u ∈ L²(L²). It is part of the class in which Str85 Theorem 4.1 (as restated in JLS25 Theorem 2.7) gives existence and uniqueness.
  - (b′) The filed class is weak solutions with ∇u ∈ L^∞(L²), ∂_t u ∈ L²(M × (0, T)), values in N a.e., the equation in the sense of distributions and energy nonincreasing. It is a different, larger notion. The design states it separately if a consumer needs it, and does not call it Struwe's class.
  - (c) A maximal solution lives on [0, T₊) and lies in V^T for every T < T₊.
- **Locator.** JLS25 (1.1)–(1.3), pp. 1–2; JLS25 §2.2.1, Theorem 2.7 and Remark 2.8, p. 11; Str85 Theorem 4.1 (uncertified); JL22 (1.2), p. 2.
- **Checks** (filed, with Check 4 made self-contained, plus two).
  1. For smooth solutions on closed M, d/dt E(u(t)) = −∫|∂_t u|² dv_g.
  2. The time-independent solutions are the harmonic maps.
  3. For N = ℝ^L this is the heat equation componentwise.
  4. The k-equivariant ansatz Ψ(t, re^(iθ)) = (sin u cos kθ, sin u sin kθ, cos u) reduces the flow to u_t = u_rr + u_r/r − k² sin(2u)/(2r²). It reduces the energy to 2π∫₀^∞ ½(u_r² + k² sin²u / r²) r dr (JL22 (1.2)). This is stated here because no "k-equivariant map" unit exists.
  5. Q(r) = 2 arctan(r^k) is a stationary solution with energy 4πk: Q_r = k sin Q / r, and the energy integral becomes 2πk∫₀^π sin Q dQ.
  6. For time-independent metrics, SingularRicciFlows §5.1's flow is this flow (2.1 Check 4).
- *Needs:* 1.1, 2.1, 2.2; SobolevMapsBetweenManifolds §10.1; PDE §6.1, §6.4; SingularRicciFlows §5.1.

### Layer 7: two-valued forms and maps to ℝ-trees

**7.1 Two-valued sections of a vector bundle** (supporting).

- **Setting.** E → M is a real vector bundle with a fibre metric (e.g. T*M) and U ⊆ M is open.
- **Definition.**
  - A two-valued section of E over U is a continuous section of the fibrewise quotient E/{±1}, metrised by d([a], [b]) = min(|a − b|, |a + b|).
  - It is C^k where it has C^k local lifts ±s.
  - A nowhere-zero two-valued section v determines its sign double cover (a ℤ/2 local system) and a real line bundle I_v. Then v is an I_v-twisted section of E ⊗ I_v, which is TW20's description of the same object.
- **Locator.** HWZ26 (5) and §3, p. 7; TW20 p. 1.
- **Checks.**
  - A section s gives the two-valued section [s], with trivial sign cover.
  - On ℂ* with E trivial of rank 2, z ↦ ±(Re √z, Im √z) is nowhere zero, with holonomy −1 around 0.
  - |v| is a well-defined continuous function.
- *Needs:* SmoothBundlesConnections B2.2 (fibre metrics); Mathlib vector bundles and covering spaces.

**7.2 ℤ/2 harmonic 1-forms** *(filed)*.

- **Setting.** M is a Riemannian n-manifold without boundary, possibly noncompact.
- **Definition** (HWZ26 Definition 3.1). A ℤ/2 harmonic 1-form is a pair (Z, v) with Z ⊊ M closed and v a two-valued section of T*M over M ∖ Z (7.1), such that:
  - (i) near each point of M ∖ Z, v = ±α with α nowhere zero, dα = 0 and d*α = 0;
  - (ii) ∫ over U ∖ Z of |v|² and of |∇v|² is finite for every open U with compact closure;
  - (iii) there are C and ε > 0 with ∫ over B_r(x) of |v|² < C r^(n+ε) for all x ∈ Z and r < min(1, inj(x)).
  - Z is the zero locus.
  - The filed predicates "non-trivial" (the sign cover of M ∖ Z is nontrivial) and "singular" (near some point there is no single-valued harmonic lift) are kept. The design checks which consumer needs them.
  - TW20's triple (Z, I, v), with |v| extending Hölder-continuously by 0, is recorded. Its agreement with HWZ26's definition is a regularity theorem, cited.
- **Locator.** HWZ26 Definition 3.1 and Example 3.2, p. 7; TW20 p. 1.
- **Checks** (filed, with the Klein bottle in Tau Ceti's normalisation, plus one).
  1. On ℝ³ = ℂ × ℝ with Z = {0} × ℝ, v = ±Re((3/2)z^(1/2) dz) = ±d Re(z^(3/2)) satisfies the definition:
     - |v| = (3/2)|z|^(1/2), so ∫ over B_r of |v|² = O(r⁴);
     - the monodromy around Z is −1;
     - |∇v|² ~ |z|⁻¹ is locally integrable.
  2. A nonzero harmonic 1-form α gives (Z, ±α), with Z its zero set. When M is compact, condition (iii) holds with ε = 2, since |α(y)| ≤ C dist(y, x) near a zero x with C uniform.
  3. On Tau Ceti `TauCeti.FlatKleinBottle` (deck group generated by the glide z ↦ conj z + 1 and the translation z ↦ z + i), ±dy descends, with Z = ∅ and holonomy −1 along the glide. The filed text uses the glide by ½. Either works; Tau Ceti's carrier fixes 1.
  4. On a Riemann surface, ±Re √q for a holomorphic quadratic differential q is a ℤ/2 harmonic 1-form vanishing at the zeros of q (HWZ26 Example 3.2). Check 1 is the product of q = (9/4)z dz² with ℝ.
- *Needs:* 7.1; ComplexKahlerGeometry 5.7; Tau Ceti `TauCeti.SmoothForm.exists_local_harmonic_primitive` and the codifferential; Completed/HopfRinow (injectivity radius).

**7.3 Regular and singular points of harmonic maps to ℝ-trees** *(filed)*.

- **Setting.** (Ω, g) is a Riemannian n-manifold without boundary, T a complete ℝ-tree, and u : Ω → T harmonic (2.3).
- **Definition.**
  - p is regular if u(B_r(p)) lies in a geodesic of T for some r > 0. R(u) is open and S(u) = Ω ∖ R(u) is closed.
  - On a ball in R(u), u = ι ∘ f with ι an isometric embedding of an interval and f harmonic (2.3 Check 3). So ∇u = ±df is a two-valued harmonic 1-form on R(u) (7.1).
  - With the normalisation of 1.2, |∇u|² = c_n ω_(n−1)|df|²/n on R(u). HWZ26 writes |∇u| = |df| there while using (16), where the factor is 1/n. The filed text copies this. Only c_n = n/ω_(n−1) makes it exact.
  - Continuity of |∇u| with |∇u| = 0 on S(u), dim_H S(u) ≤ n − 2, and the ℤ/2 harmonic 1-form attached to an equivariant harmonic map are cited (HWZ26 Remark 5.13, Theorems 5.4 and 5.15; GS92 Theorem 6.4).
  - Gromov–Schoen's order function (GS92 §2, pp. 194–195; HWZ26 Definition 5.5) is an optional supporting section if a consumer needs it.
- **Locator.** HWZ26 Definition 5.3, p. 17, and §5.3, p. 20; GS92 §6, p. 225 (regular points of maps into F-connected complexes, with k-flats in place of geodesics).
- **Checks** (filed, plus one).
  1. If T is a line, every point is regular and u is a harmonic function.
  2. For one-dimensional Ω, every point is regular.
  3. The map from ℂ to the tripod T₃ sending z to the leaf of the vertical foliation of z dz², at distance (2/3)|Re z^(3/2)| from the vertex along the prong of its sector, has every z ≠ 0 regular. Near a point of a critical leaf the image lies in two prongs, which form a geodesic. The point 0 is singular, since every neighbourhood of 0 meets all three prongs.
  4. In Check 3, ∇u = ±Re(z^(1/2) dz) on R(u): the planar form of 7.2 Check 1, scaled by 2/3.
- *Needs:* 1.2, 2.3, 7.1, 7.2; ContinuumRandomTrees §1.1; Tau Ceti `TauCeti.IsGeodesicSpace`.

## Suppliers

All the following are on main. No supplier is an open pull request.

- **SobolevMapsBetweenManifolds.** §5.1 (‖Df‖, operator norm: a convention trap); §5.4 (intrinsic energy classes); §9.2 (smooth retractive embeddings, nearest-point retraction); §10.1 (W^(1,p)_ι(M, N)); §10.4 (comparison with intrinsic classes).
- **RiemannianGeometry.**
  - R3: index forms.
  - R5a: immersion geometry and the second fundamental form.
  - R5c: Schrödinger operators on compact manifolds and their eigenvalue counts.
  - R5e: weighted Steklov eigenvalues, the outward normal setting, and compact manifolds with boundary as closures of domains.
- **RiemannianGeometry/MinimalSurfaces.** §6.3b (branched minimal immersions, m ≥ 3, equivariant form); §§6.3c–6.3d (area second variation, index, stability).
- **RiemannianGeometry/Surfaces.** Layer 5 (conformal invariance of the surface Dirichlet energy).
- **Poincare3D.** §9.2 (disk filling area, metric two-Jacobian); §9.5 (branched minimal spheres in surface targets).
- **Completed/HopfRinow.** Layer 1 (Levi-Civita connection, covariant differentiation, exponential map, injectivity radius).
- **DifferentialGeometry.** Layer 3 (flows); 12.3 (divergence, Hessian, Laplace–Beltrami); 12.4 (Riemannian measure); 12.5 (outward normal, divergence theorem).
- **TeichmullerGeometry.** §0.1 (K_X and H⁰(X, K_X^⊗2)); §0.4 (markings); §1.2 (the marked quotient, Teichmüller space); §4.5 (uniformization and holonomy).
- **ComplexKahlerGeometry.** Layer 4 (K4, holomorphic bundles); 5.7 (real Hodge theorem, codifferential); 7.7 (compact Riemann surfaces).
- **PseudoholomorphicCurveAnalysis §2.4.** Isothermal coordinates and bordered Riemann surfaces.
- **CATZeroSpaces §1.1.** CAT(0) via midpoints with the CN inequality (Tau Ceti `TauCeti.IsCATZeroSpace`).
- **ContinuumRandomTrees.** §1.1 (real trees); §1.4 (the bridge with FreeGroupsAndLimitGroups §9.2's Λ-trees).
- **SmoothBundlesConnections B2.2.** Fibre metrics. B2.1 is not used (vector fibres only).
- **PDE.** §6.1 (Bochner spaces); §6.4 (parabolic Hölder spaces).
- **SingularRicciFlows §5.1.** Comparison Checks only.
- **GeometricMeasureTheory.** Conventions item 9 and §2.3, for the area agreement Check.
- **Libraries.**
  - Tau Ceti: `TauCeti.Manifold.dirichletEnergy`, `TauCeti.mapDirichletEnergyDensity`, `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn`, `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`, `TauCeti.Manifold.laplaceBeltrami`, `TauCeti.Manifold.divergence`, `TauCeti.Manifold.hessian`, `CovariantDerivative.pullback`, `CovariantDerivative.sectionalCurvature`, `TauCeti.UniversalCover.deckFundamentalGroupEquiv`, `TauCeti.FlatKleinBottle`, `TauCeti.SmoothForm.exists_local_harmonic_primitive`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`.
  - Mathlib: Riemannian bundles, `InnerProductSpace.HarmonicOnNhd`, covering spaces (`Topology/Covering`), weak convergence of measures, L^p spaces.
- **Single direction of supply.** None of these suppliers depends on this roadmap.

## Consumers

- **Research roadmaps on the six filed papers.** KS24 and KS24b (eigenvalue optimisation through harmonic maps to spheres and balls), SS26 (unstable minimal surfaces and the Labourie conjecture), PW26 (ray structures on Teichmüller space), HWZ26 (ℤ/2 harmonic 1-forms and the Morgan–Shalen compactification), and JLS25 (bubble decomposition for the heat flow). Each would cite these sections for its definitions.
- **HigherTeichmullerTheoryDictionary** (open pull request #6376). It cites SS26 for twisted pairs and does not define harmonic maps. A later revision could cite 1.3, 2.2 and 3.3 for equivariant harmonic and minimal maps. That would be a new edge from this roadmap to it, not the reverse.
- **MappingClassGroupsAndCanonicalRepresentations §5.8.** It uses harmonic bundles. Equivariant harmonic maps (1.3, 2.2) are the natural citation if it needs them.
- **DiffeomorphismGroupsOfThreeManifolds §5.2** (open pull request #4019). Its least-area annuli and tori are instances of 3.3. It is earlier in the merge order, so it is not an edge now.

## Sources

All texts are recorded in `packages/HarmonicMapsDictionary/sources.toml`.

**Certified.**

| Keys | Licence | Notes |
|---|---|---|
| KS24, SS26, HWZ26, PW26, KS24b, JLS25, JL22, Wen16, TW20, DDW98 | arXiv (open-repository) | Numbering and pages are those of the recorded arXiv versions. PW26 is partly OCRed; §3.2 was read from the rendered page. |
| GS92 | Numdam (open-repository) | Published version. Printed page = PDF page + 163. |

**Uncertified.**

- **KS93** (Korevaar–Schoen, Comm. Anal. Geom. 1993). No legal copy was found: the publisher page refused the fetch. Its definitions are stated from HWZ26 §5.1, which restates them. It is cited only for Theorem 1.10, §2.2 and pp. 643, 656, the locators HWZ26 and PW26 give.
- **Str85** (Struwe, Comment. Math. Helv. 1985). The EuDML record carries no full text, and e-periodica served no copy of the article. The solution class is stated from JLS25 §2.2.1, which restates Theorem 4.1.

No reference request is filed. If the design wants KS93's own normalisation of the energy density or its pull-back tensor (the optional metric-target Hopf differential), it can request KS93 then.

## Risks

- **Normalisation of the Korevaar–Schoen density.** HWZ26 (16) divides by the area of S^(n−1). This gives e = |du|²/n, yet HWZ26 §5.3 and the filed text identify |∇u| with |df| on the regular set. The design must fix c_n once (1.2) and keep the factor in 7.3.
- **Lean carriers are thin.**
  - Tau Ceti has no `IsRealTree`; ContinuumRandomTrees §1.1 is a roadmap target.
  - Mathlib's Riemannian bundle is pointwise, so a continuity binder is needed for norms on tangent spaces.
  - There is no Hilbert–Schmidt norm of mfderiv between Riemannian manifolds, and no pull-back connection Hessian ∇du.
  - Two-valued sections and quotient bundles E/{±1} are absent.
  - Suggested.lean may state:
    - the Hopf differential of maps from an open subset of ℂ into a real inner product space, with 3.1 Check 2;
    - area and energy on Euclidean domains through `TauCeti.parametricAreaOn` and `TauCeti.mapDirichletEnergyOn`, with 3.2 Checks 2, 4 and 5;
    - the tension field of maps from an open set of ℝ^m into the unit sphere of `EuclideanSpace ℝ (Fin (k+1))` in extrinsic form;
    - the corotational reduction and Q(r) = 2 arctan(r^k), E = 4πk (6.1 Checks 4–5) as real-variable statements;
    - the equator computation Q_u(e₃) = −2π (4.1 Check 3).
- **Sobolev maps on manifolds with boundary.** SobolevMapsBetweenManifolds excludes boundaries and traces. 5.1–5.2 are therefore stated for maps smooth up to the boundary, as KS24 Definition 4.17 does. Weak free-boundary formulations are left out.
- **Noncompact targets.** Equivariant maps into symmetric spaces (SS26) need SobolevMapsBetweenManifolds §5.4's intrinsic classes, since §10.1 needs compact N. The design must check that §5.4 gives the local W^(1,2) notion that 1.3 integrates.
- **Lipschitz flows and geodesic spheres.** 1.2's directional energies use flows of Lipschitz vector fields, and e_ε uses geodesic spheres. DifferentialGeometry Layer 3 has smooth flows; Lipschitz flows come from Mathlib's Picard–Lindelöf in charts.
- **The Hopf boundary lemma.** It is used only in 5.1 Check 4. The design should find its owner (PDE or RiemannianGeometry R5c) or prove it in that Check.
- **Cited existence theorems.** Hopf(X, Y), the papers' form of E_ρ, and the equivalence of local and equivariant minimisers all rest on cited theorems. The sections state predicates and infima that need none of them.
- **Catches in the filed text, all corrected above.**
  - The tension field is used (Harmonic map, Layer 2) before it is defined (Layer 5).
  - Struwe's class needs ∇²u ∈ L²(L²).
  - "|∇u| is |df| on R(u)" is off by √n under the stated normalisation.
  - Stationary Check 2 is vacuous for weakly harmonic curves.
  - The spectral-index weight needs no measure-valued Steklov theory (Hopf lemma).
  - The free-boundary formulations of KS24 and KS24b differ by u⁻¹(S^k) = ∂M, which is equivalent to nonconstancy.
  - Quadratic differentials are TeichmullerGeometry §0.1, not §7.5.
  - Three named units do not exist.
  - Associated flat N-bundles are not B2.1.
  - Wen16's τ has the opposite sign and its energy has no ½.
  - HWZ26 §5.1 writes W^(1,2)_loc(Ω, ℝ) and C_0^∞(M) where X and Ω are meant.
  - KS24's ind_E(u; Ω) display omits "max".
- **Open-pull-request suppliers.** None.
