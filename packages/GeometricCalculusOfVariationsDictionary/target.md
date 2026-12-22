Verdict: design
Name: GeometricCalculusOfVariationsDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap: it states definitions in the generality the census papers need, each with a
few checks (a computed value, a degenerate case, agreement with a familiar notion, a non-example)
that show the formal definition is the intended one. It proves no theorem of a paper. Four subjects,
whose layers are forced by what the later definitions use:

1. **Multiple-valued functions** (Almgren, in the form of De Lellis–Spadaro): Q-points and the
   special Q-points of the modulo-2Q theory; Q-valued maps (measurable, continuous, Lipschitz,
   Hölder); regular and singular points; differentiability, C¹ and C^{1,α}, with the
   generalised-C¹ and generalised-C^{1,α} classes of Minter–Wickramasekera as a named variant;
   homogeneous maps; the graph with its integral varifold; the graph current; Q-valued Sobolev maps,
   their Dirichlet energy and trace; special Q-valued Sobolev maps and their energy; Dir-minimizers;
   the frequency function.
2. **Almgren–Pitts min-max** for hypersurfaces of a closed Riemannian manifold: the 𝐅-metric on
   varifolds and on cycles; no concentration of mass; relative cycles in an open set; fineness,
   discrete homotopies, homotopy sequences and classes (also relative ones), width, critical
   sequences and critical sets; continuous homotopy classes and their widths; the Almgren map on
   loops, the class λ̄ and p-sweepouts (with the general cohomological form for a space with a
   chosen class in H¹(·; ℤ/2)); the volume spectrum; almost minimizing varifolds in an open set and
   in annuli; min-max varifolds and min-max minimal hypersurfaces; the Allen–Cahn variant (the
   ε-energy on a closed manifold, its energy varifold normalised by the surface tension, and the
   phase-transition spectrum).
3. **Integral functionals with nonstandard growth**: integral functionals of Carathéodory
   integrands; (p,q)-growth; (p,q)-ellipticity and the ellipticity ratio; local minimizers relative
   to a stated competitor class; the Lebesgue–Serrin–Marcellini relaxation and relaxed minimizers;
   the Lavrentiev gap functional and the Lavrentiev phenomenon; first and second inner variations
   of an energy, stationary and stable points under inner variations (energy–momentum tensor).
4. **The Möbius energy** of a rectifiable Jordan curve in ℝⁿ (the knot energy introduced by O'Hara and
   named by Freedman–He–Wang).

**Boundaries.** Left out, as the filed text asks: Almgren's embedding and every regularity theorem
for Dir-minimizers; existence and regularity in min-max theory and the Weyl law; lower
semicontinuity, existence and regularity of minimizers; the Freedman–He–Wang theorems and minimizing
knots. Owned elsewhere and cited, not restated:

- integral currents, flat norm, currents and flat chains modulo p, supports modulo p, **cycle spaces
  Z_k(M; G) and B_k(M; G) with their flat and mass topologies** (GeometricCurrents G4h), varifolds of
  currents modulo p (G6.7): GeometricCurrents. The filed "Integral cycle space" need is G4h and is
  not defined here.
- varifolds, their convergence, push-forward, first variation, stationarity, regular and singular
  sets: Varifolds.
- **two-valued sections of a vector bundle: HarmonicMapsDictionary §7.1** (open pull request,
  earlier in the merge order). The filed unit "Two-valued section of a vector bundle" is that
  section, from the same census paper (He–Wentworth–Zhang); it is dropped here, and its one new
  fact, the comparison with A₂(ℝⁿ), becomes a check of the Q-points section.
- **stationary harmonic maps (domain variations of the Dirichlet energy of maps into a manifold):
  HarmonicMapsDictionary §4.3**. The inner-variation sections here are the general form for an
  arbitrary energy; HarmonicMapsDictionary §4.3 is recorded as their Dirichlet case in a check.
- cube complexes, the grid complexes I(m, j), refinements X(j) and nearest-vertex maps n(i, j):
  PolyhedralAndCubicalComplexesDictionary §§4.1–4.2 (open pull request, earlier in the merge order),
  which names Almgren–Pitts sweepouts as outside its scope.
- double-well potentials and their surface tension: AllenCahnPhaseTransitions §1.1 (open pull
  request #7207, not in the board's merge order; see Risks).
- the direct method and weak lower semicontinuity of convex energies: VariationalMethods; Sobolev
  functions, zero-boundary spaces and traces: PDE Layer 1; local vector-valued Sobolev classes and
  change of variables: SobolevMapsBetweenManifolds Layers 1–2; the Legendre and Legendre–Hadamard
  conditions: EllipticSystemsAndElasticity §1.1; arclength and rectifiable curves:
  GeometricMeasureTheory Layer 1; graph area in every codimension: GeometricMeasureTheory §2.2.

Distinguished from neighbours (not the same objects): the multi-valued graphs of Colding–Minicozzi
(RiemannianGeometry/MinimalSurfaces §2.6: graphs over the universal cover of the punctured plane)
are not Q-valued functions; the Simon–Smith width of saturated families of surfaces
(MinimalSurfacesInThreeManifolds §10.1, open pull request #7158, which states that Almgren–Pitts
theory in higher dimensions is in no roadmap) is a different min-max class from the Almgren–Pitts
classes here.

Corrections the design must make to the filed text (each checked against the source):

- **Differentiability.** De Lellis–Spadaro Definition 1.9 requires, in (ii), equal linear parts at
  coinciding values (Almgren's "strongly affine approximable", their Remark 1.10). Under it,
  [[x]] + [[−x]] is **not** differentiable at 0: a common slope L gives
  G(f(x), 2[[Lx]])² = 2x²(1 + L²). The filed unit allows different linear parts at coinciding values
  and claims this map is differentiable at 0; that is a weaker notion (affine approximability
  without (ii)). The design states Definition 1.9 as "differentiable" and, if a census paper needs
  the weaker notion, names it separately; the filed Checks 2–3 are rewritten accordingly.
- **Special Q-valued Sobolev maps.** The filed unit says the metric-space Sobolev definition applies
  "with G_s". The sources define the class differently: u ∈ W^{1,2}(Ω, 𝒜_Q(ℝⁿ)) when η∘u ∈ W^{1,2}
  and u^± ⊖ η∘u ∈ W^{1,2}(Ω, A_Q(ℝⁿ)), with
  Dir(u) = Dir(u⁺ ⊖ η∘u) + Dir(u⁻ ⊖ η∘u) + Q·Dir(η∘u) (De Lellis–Hirsch–Marchese–Spolaor–Stuvard,
  "DLHMSS" below, §3, (3.1) and the two displays after it; equivalently De Lellis–Hirsch–Marchese–
  Stuvard 2022 Definition 3.1 through their embedding ι of Definition 2.7). The
  design states the sources' definition; any agreement with a G_s-metric definition is a check to
  prove or to drop, not an assumption.
- **Q-valued Sobolev exponent.** De Lellis–Spadaro Definition 0.5 allows 1 ≤ p ≤ ∞, not only p < ∞.
- **Min-max minimal hypersurface.** The filed unit puts the regularity theorem (smooth off a set of
  codimension ≥ 7) into the definition. The design defines the min-max varifolds of a class (the
  stationary integral elements of a critical set) and calls V a min-max minimal hypersurface when
  it is, in addition, of the form Σ m_i|Σ_i| with the Σ_i closed embedded minimal hypersurfaces with
  singular sets of codimension ≥ 7; that such V exist is the Almgren–Pitts theorem, left out.
- **Almost minimizing.** The source definition (Marques–Neves 2017, Definition 2.9) takes T among
  cycles relative to M ∖ U with the 𝐅-metric localised to U; the filed form uses absolute cycles.
  The design follows a source exactly and records the other form as a named variant.
- **The 𝐅-metric.** The sources (Marques–Neves 2014 §4; Marques–Neves 2017 §2.1, both referring to
  Pitts' book for the varifold 𝐅-metric) embed M in ℝ^L and take f on the Grassmann bundle of ℝ^L;
  the filed form uses a metric on G_n(M). The
  design states the sources' form (through Varifolds §5.2 for M ⊆ ℝ^L) and gives the intrinsic one,
  if kept, as a variant inducing the same topology on bounded-mass sets.
- **Suppliers.** TotalCurvatureAndFaryMilnor (#3336), GeometricTopology's knots and
  DifferentialGeometry's rectifiable curves are not needed by the Möbius energy:
  GeometricMeasureTheory §§1.1–1.2 supply rectifiable curves and the arclength integral.
  "PhaseTransitionsAndFreeBoundaries" and "ClassicalCalculusOfVariations" are not roadmaps on main or
  in the merge order; the Alt–Caffarelli energy enters only as an explicit formula in checks.

## Final targets

Section numbers are proposals; the order is forced by the Needs. Every target is a definition with
checks (the census unit's checks, corrected as above, plus those named here). Locators are to the
versions read (arXiv versions noted in `sources.toml`).

**Layer 1: multiple-valued functions**

1. *Q-points.* For Q ≥ 1, n ≥ 1, A_Q(ℝⁿ) = (ℝⁿ)^Q modulo permutations (Mathlib `Sym`), written
   Σ[[P_i]]; the metric G(T, S) = min over permutations σ of (Σ|P_i − S_σ(i)|²)^{1/2};
   |T| = G(T, Q[[0]]); barycentre η(T) = Q⁻¹ΣP_i; translation T ⊖ a = Σ[[P_i − a]]; support.
   De Lellis–Spadaro Definitions 0.1–0.2; DLHMSS §3. Checks: the filed ones; for n = 1 the ordered
   values give an isometric embedding A_Q(ℝ) → ℝ^Q (Minter–Wickramasekera §1.4); the orthogonal
   splitting G(T, S)² = G(T ⊖ η(T), S ⊖ η(S))² + Q|η(T) − η(S)|² (for each matching σ the sum
   Σ|P_i − S_σ(i)|² splits so, the last term not depending on σ); and, citing HarmonicMapsDictionary
   §7.1, ±v ↦ [[v]] + [[−v]] multiplies the fibre distance min(|v − w|, |v + w|) by √2.
2. *Special Q-points of the modulo-2Q theory.* 𝒜_Q(ℝⁿ) = (A_Q(ℝⁿ) × {1, −1})/∼ with (Q[[P]], 1) ∼
   (Q[[P]], −1); G_s equal to G on one sign and, across signs, G_s² = |T ⊖ η(T)|² + |S ⊖ η(S)|² +
   Q|η(T) − η(S)|², with the metric generated on the quotient as the sources say; the maps u^± and η∘u
   attached to a map into 𝒜_Q. DLHMSS §3 (display before (3.1) and (3.1)); De
   Lellis–Hirsch–Marchese–Stuvard 2022 Definition 2.2, (2.3)–(2.6), Remark 2.3 (G_s is a pseudometric
   on the disjoint union, and the quotient is the metric space), Definition 2.4 and the embedding ι of
   Definition 2.7. Checks: the filed Check 4; G_s((Q[[P]], 1), (S, −1)) = G(Q[[P]], S), so the
   identification of the two copies of a collapsed point is consistent (by the orthogonal splitting).
3. *Q-valued maps.* Maps from a measurable set or open Ω ⊆ ℝ^m into A_Q(ℝⁿ) or 𝒜_Q(ℝⁿ), measurable,
   continuous, Lipschitz or α-Hölder for G (G_s); measurable selections f = Σ[[f_i]] (De
   Lellis–Spadaro Proposition 0.4, a basic fact with its locator); the canonical ordered selection for
   n = 1. Checks: the filed ones.
4. *Regular and singular points.* x is regular when near x the map is a.e. Σ[[f_i]] for analytic f_i
   that are pairwise everywhere distinct or identical; Sing(f) is the complement; for special maps
   the sources' variant. De Lellis–Spadaro Definition 0.10; Hirsch–Spolaor Definition 1.1; De Lellis–
   Hirsch–Marchese–Stuvard 2022 Definition 10.1; DLHMSS §3.
   Checks: a constant Q[[a]] has no singular point; for [[x]] + [[−x]] the point 0 is singular
   (crossing smooth sheets are singular); the square-root map is singular at 0.
5. *Differentiability, C¹, C^{1,α}.* De Lellis–Spadaro Definition 1.9 (first-order approximation,
   differential Df(x₀) ∈ A_Q(ℝ^{n×m}), condition (ii)); C¹ and C^{1,α} through continuity or Hölder
   continuity of the first jet for G on A_Q(ℝⁿ × ℝ^{n×m}). Named variant: Minter–Wickramasekera's
   generalised-C¹ and generalised-C^{1,α} for A_Q(ℝ) (Definitions 1.2–1.4, with the classical
   singularities of their Definition 1.1), which their main theorem uses. Checks: Q = 1 is ordinary
   differentiability; [[x]] + [[−x]] is not differentiable at 0 (computation above), and whether it is
   generalised-C¹ (0 a classical singularity) is for the design to settle from Minter–Wickramasekera's
   definition; the square-root map is not differentiable at 0, G(u(h), 2[[0]]) being of order
   |h|^{1/2}.
6. *Homogeneous maps.* α-homogeneity about x on a star-shaped domain, for A_Q and 𝒜_Q (sign kept).
   De Lellis–Spadaro Corollary 3.16 (the form f(y) = |y|^α f(y/|y|)); DLHMSS §3. Checks: the filed
   ones.
7. *Graph and graph varifold.* Γ_u with multiplicity θ(x, y) = #{j : u_j(x) = y}; for Lipschitz u the
   integral varifold v(Γ_u, θ) of Varifolds §2.2; the order of factors as a convention, related by
   push-forward (Varifolds §3.1). Minter–Wickramasekera §1.4 (graph f ⊆ ℝ × A, v(g)). Checks: filed.
8. *Graph current.* For Lipschitz f on open Ω, G_f defined by decomposing Ω into measurable pieces on
   which f splits into Lipschitz branches and pushing forward (GeometricCurrents G2), independent of
   the decomposition. De Lellis–Spadaro 2015 Definitions 1.3, 1.6 and 1.10 (Q-valued push-forward and
   Q-graphs), Lemma 1.9 (Q-valued area formula) and Theorem 2.1 (boundary), cited as facts; Hirsch–
   Spolaor §1. Checks: filed, with the boundary of Check 3 computed from G2's push-forward; the mass
   through GeometricMeasureTheory §2.2's graph Jacobian √det(I + Df_i*Df_i).
9. *Q-valued Sobolev maps.* W^{1,p}(Ω, A_Q(ℝⁿ)), 1 ≤ p ≤ ∞, through x ↦ G(f(x), T) ∈ W^{1,p}(Ω)
   (Tau Ceti `TauCeti.W1p`) with a common bound ψ_j; |∂_j f| the least bound; |Df|²; Dir(f, U); the
   trace on the boundary of a bounded Lipschitz domain as a defining property (existence is a theorem
   of the source, cited). De Lellis–Spadaro Definitions 0.5–0.7 and (0.2)–(0.3). Checks: filed
   (Q = 1 is W^{1,p}(Ω; ℝⁿ), with Dir the Dirichlet integral, agreeing with Tau Ceti
   `TauCeti.mapDirichletEnergyOn` for smooth maps; Dir of [[x]] + [[−x]] on (−1, 1) is 4; the
   square-root map on the unit disc has Dir = 2π).
10. *Special Q-valued Sobolev maps and their energy.* As corrected above (DLHMSS §3; De Lellis–Hirsch–
   Marchese–Stuvard 2022 Definition 3.1 through ι(u) = (v, w, z), with |Du|² = |Dv|² + |Dw|² + Q|Dz|²,
   and (3.1)). Checks: for u = (w, 1) with w ∈ W^{1,2}(Ω, A_Q) the energy is Dir(w)
   (orthogonal splitting of the energy into the mean and the centred parts).
11. *Dir-minimizers.* Classical (De Lellis–Spadaro, the definition after Definition 0.7) and special
   (De Lellis–Hirsch–Marchese–Stuvard 2022 Definition 6.2: competitors with the same trace).
   Checks: filed.
12. *Frequency function.* D_x(r), H_x(r), I_x(r) and the frequency I_x(0) as the limit where it exists
   (its existence for Dir-minimizers is De Lellis–Spadaro Theorem 3.15, not part of the definition).
   De Lellis–Spadaro Definition 3.13; De Lellis–Hirsch–Marchese–Stuvard 2022 Definition 9.1; DLHMSS
   §3. Checks: filed (I ≡ 1/2 for the square-root map, I ≡ d for a degree-d homogeneous harmonic
   polynomial, scaling, 0 for a nonzero constant).

**Layer 2: Almgren–Pitts min-max** (M closed Riemannian (n+1)-manifold, n ≥ 1, isometrically
embedded in ℝ^L where the sources do so; coefficients G ∈ {ℤ, ℤ/2} unless a source fixes ℤ/2)

13. *𝐅-metric* on n-varifolds (sup over |f| ≤ 1, Lip f ≤ 1 on the Grassmann bundle) and on cycles,
   𝐅(S, T) = F(S − T) + 𝐅(|S|, |T|), with |T| the associated varifold (GeometricCurrents G6.1, G6.7);
   on sets of finite perimeter through their boundaries. Marques–Neves 2014 §4; Marques–Neves 2017
   §2.1; Marques–Neves 2016 §2; Zhou §1 (Notations). Checks: filed, with F(δ_a, δ_b) = min(2, d(a,
   b)), and 𝐅 on varifolds equal to MathematicalStatisticsHigherOrderAndResampling §1.2's
   `boundedLipschitzDist` for the chosen metric.
14. *No concentration of mass* for a family of measures, and for a flat-continuous map into a cycle
   space through the mass measures (GeometricCurrents G1, G4e). Marques–Neves 2017 §3.7; Zhou
   Definition 1.10. Checks: filed.
15. *Relative cycles in an open set* Z_n(M, M ∖ U; G), if GeometricCurrents does not state them by
   design time (G4h states absolute cycles only).
16. *Discrete min-max data*: fineness of a map from X(j)₀ (PolyhedralAndCubicalComplexesDictionary
   §4.2) into a cycle space; X-homotopy with fineness δ; (X, 𝐌)-homotopy sequences and classes
   [X, Z_n(M; 𝐌; G)]^#, relative classes with prescribed values on a subcomplex; L(S), the width L(Π),
   critical sequences, K(S) and the critical set C(S). Marques–Neves 2017 §§2.2–2.6 (Definitions 2.3,
   2.4, 2.6); relative (X, Z)-homotopy classes as in Zhou §1.1. Checks: the class of the constant
   sequence 0 has width 0; the filed Check 3 (ω_p ≤ L(Π) for a class of p-sweepouts) passes through
   the Almgren extension (Marques–Neves 2017 Theorem 3.10 and Lemma 3.8) and is kept only with that
   citation, or dropped.
17. *Continuous min-max data*: homotopy classes of maps X → Z_n(M; 𝐅; G), their widths, min-max
   sequences, image sets and critical sets. Marques–Neves 2016 §3 (Definitions 3.1, 3.3–3.5).
18. *Sweepouts.* The Almgren map F_M on flat-continuous loops (Marques–Neves 2017 §3.3), a sweepout
   of M (Definition 3.4), the class λ̄ ∈ H¹(Z_n(M; ℤ/2); ℤ/2) and p-sweepouts Φ*(λ̄ᵖ) ≠ 0
   (Definition 4.1), classes of discrete p-sweepouts (Definition 4.4); the general form: for a space
   Z with a chosen λ ∈ H¹(Z; ℤ/2), a k-sweepout is Φ with Φ*(λᵏ) ≠ 0 (AlgebraicTopology §6.2 cup
   products). See Risks for what fixing λ̄ needs. Checks: filed.
19. *Volume spectrum* ω_p(M) = inf over 𝒫_p of the largest mass (Marques–Neves 2017 Definition 4.3;
   Zhou Definition 5.1). Checks: filed (monotone in p, scaling cⁿ, ω_1(S^{n+1}) ≤ |Sⁿ|).
20. *Almost minimizing varifolds* in an open set and in annuli, for G-coefficients. Marques–Neves 2017
   Definitions 2.9–2.10; Marques–Neves 2016 (its G-almost minimizing in annuli). Checks: filed.
21. *Min-max varifolds and min-max minimal hypersurfaces* of a class with positive width, as corrected
   above (Marques–Neves 2017 Definition 2.6 and Proposition 2.7 for the vocabulary; Zhou §5 for
   multiplicities realising ω_p). Checks: filed Checks 1–2.
22. *Allen–Cahn variant*: on a closed Riemannian manifold, the energy E_ε(u) = ∫(ε|∇u|²/2 + W(u)/ε)
   for W ∈ C³ nonnegative with exactly three critical points, nondegenerate minima at ±1 with
   W(±1) = 0 and a local maximum in (−1, 1) (Guaraco §3.1, assumption A; Gaspar–Guaraco §2); the
   associated varifold V = σ⁻¹∫V_{w = t} dt of w = Ψ∘u, Ψ(t) = ∫_0^t √(W/2), with
   σ = ∫_{−1}^{1} √(W/2) (Guaraco §3.4); the min-max values c_ε(p) over symmetric compact subsets of
   H¹(M) of Fadell–Rabinowitz cohomological ℤ/2-index ≥ p + 1 (Gaspar–Guaraco §1 and Definition 3.1,
   the index being a case of the general (Z, λ) form of target 18) and the phase-transition spectrum
   l_p(M) = 2σ⁻¹ liminf_{ε→0} c_ε(p). **Normalisation:** Guaraco's σ is half the filed ∫√(2W) (the
   surface tension c_W of AllenCahnPhaseTransitions §1.1); the design fixes one and records the other.
   Checks: for W = (1 − u²)²/4, ∫_{−1}^{1}√(2W) = 2√2/3 and Guaraco's σ = √2/3, and W satisfies
   assumption A (critical points −1, 0, 1); the constants ±1 have energy 0; the coarea identity
   ‖V‖(A) = σ⁻¹∫_A √(W(u)/2)|∇u|.

**Layer 3: integral functionals with nonstandard growth**

23. *Integral functional* ℱ(w, U) = ∫_U F(x, w, Dw) dx ∈ [0, ∞] of a Carathéodory integrand on
   W^{1,1}_loc maps (scalar and vector), with F(x, z) as the main case. De Filippis–Mingione (1.10).
24. *(p,q)-growth* with constants (μ, ν, L) and the named loose variant. De Filippis–Mingione
   (1.11)₂ (scalar, ν = 1). Checks: filed.
25. *(p,q)-ellipticity* and the ellipticity ratio. De Filippis–Mingione (1.11)₃,₄ and (1.12); the
   vector case's lower bound is EllipticSystemsAndElasticity §1.1's Legendre condition with a
   z-dependent constant. Checks: filed.
26. *Local minimizers* relative to a stated competitor class, and *relaxed minimizers*. De Filippis–
   Mingione Definitions 1 and 3. Checks: filed.
27. *Lebesgue–Serrin–Marcellini relaxation* ℱ̄(w, U). De Filippis–Mingione Definition 2, (1.14).
   Checks: filed.
28. *Lavrentiev gap functional* ℒ(w, B) and the Lavrentiev phenomenon (the strict inequality between
   infima over u₀ + W^{1,p}_0 and u₀ + W^{1,p}_0 ∩ W^{1,q}). De Filippis–Mingione (1.13) and the
   display after Definition 3. Checks: filed (ℒ ≡ 0 for |z|^p, ℒ ≥ 0 for integrands convex in z
   through VariationalMethods §1.2).
29. *Inner variations* δE(u)[ξ], δ²E(u)[ξ] along Ψ_t = id + tξ, with the convention fixed and the
   other named. Chan–Fernández-Real–Figalli–Serra §3.1, (3.2)–(3.3) (convention u∘Ψ_t), with the
   free-boundary Allen–Cahn energy of their (1.1) and Definition 10.1; for Q-valued maps De Lellis–
   Hirsch–Marchese–Stuvard 2022 §7.2. Checks: filed, plus:
   for the Dirichlet energy of maps into a manifold, stationarity is HarmonicMapsDictionary §4.3.
30. *Stationary and stable points under inner variations*: stationary when the first inner variation
   vanishes along every ξ ∈ C_c^∞; stable when, in addition, the second inner variation is nonnegative
   (Chan–Fernández-Real–Figalli–Serra Definition 3.1 with (3.2)–(3.3); their main theorem is about
   stable solutions, a notion the filed list lacks); the energy–momentum tensor F(Du)I − Duᵀ∂F(Du).
   Checks: filed (Alt–Caffarelli half-plane solution stationary exactly when λ = Q; for the graph-area
   integrand √det(I + PᵀP) of GeometricMeasureTheory §2.2 the tensor is √(det g)·g⁻¹ with g = I + PᵀP,
   in every dimension of the domain).

**Layer 4: the Möbius energy**

31. *Möbius energy* E(γ) ∈ [0, ∞] of a rectifiable Jordan curve in ℝⁿ: the lower Lebesgue integral of
   |x − y|⁻² − d_γ(x, y)⁻² for arclength measure (GeometricMeasureTheory §1.2), d_γ the shorter
   arclength distance. Bishop 2025 (its section on the Möbius energy), read from the author's page;
   O'Hara (Topology 30, 1991) and Freedman–He–Wang (Ann. of Math. 139, 1994), the originals, are
   behind paywalls and are named in prose only. Checks: filed (nonnegative integrand, similarity
   invariance, E(round circle) = 4 by the antiderivative −½cot(θ/2) + 1/θ).

**Suggested.lean** declares what the pinned libraries express: Layer 1 on Mathlib `Sym` with G as a
function (the metric axioms as `sorry`'d theorems, no `sorry`'d instance), Q-valued Lipschitz and
Sobolev predicates through `TauCeti.W1p`; Layer 3's predicates and the relaxation; no concentration of
mass for families of measures; the Möbius energy through Mathlib's `naturalParameterization` and
`eVariationOn`. Cycle spaces, sweepouts, widths and the 𝐅-metric on cycles have no Lean carrier
(GeometricCurrents G4h is a README target) and are README targets only.

## Suppliers

On main:

- **GeometricCurrents**: G1 (mass, mass measure), G2 (integer-rectifiable currents, Lipschitz
  push-forward), G4a (flat norm; small-cycle filling on compact regions), G4c, G4e–G4g (flat chains,
  mass and support modulo p), **G4h (cycle spaces Z_k(M; G), B_k(M; G), flat and mass topologies)**,
  G6.1 and G6.7 (associated varifolds, also modulo p).
- **Varifolds**: §1.2 (Grassmann bundle), §§1.3–1.4 (varifolds, convergence, compactness), §§2.2–2.3
  (integral varifolds, varifolds of C¹ submanifolds), §3.1 (push-forward), §§4.1, 4.3 (first
  variation, stationarity), §5.2 (varifolds on M ⊆ ℝ^L), §9.1 (regular and singular sets).
- **GeometricMeasureTheory**: §§1.1–1.2 (rectifiable curves, arclength integral), §2.2 (graph area in
  every codimension), Layer 5 and §§7.1–7.3 (finite perimeter, reduced boundary, Riemannian form).
- **PDE**: §§1.1–1.2 (`TauCeti.W1p`, `TauCeti.Wkp0`), §1.6 (traces on Lipschitz domains).
- **SobolevMapsBetweenManifolds**: §§1.1–1.2 (local vector-valued Sobolev classes), §2.2 (change of
  variables, for inner variations).
- **VariationalMethods**: §§1.1–1.2 (energies, convex energies, weak lower semicontinuity), §2.1.
- **EllipticSystemsAndElasticity** §1.1; **MathematicalStatisticsHigherOrderAndResampling** §1.2;
  **AlgebraicTopology** Layers 2 and 5 and §6.2 (singular (co)homology, covers, cup products);
  **RiemannianGeometry/MinimalSurfaces** §2.1 (minimal-surface equation, for checks).

Earlier in the merge order (open pull requests): **HarmonicMapsDictionary** §§1.1, 4.3, 7.1;
**PolyhedralAndCubicalComplexesDictionary** §§4.1–4.2.

Libraries: Mathlib `Sym`, `Equiv.Perm`, `LipschitzWith`, `HolderWith`, `IsCoveringMap`,
`MeasureTheory.Measure.toSphere`, `eVariationOn`, `naturalParameterization`, `fderiv`, `lintegral`;
Tau Ceti `TauCeti.W1p`, `TauCeti.Wkp0`, `TauCeti.HasWeakFDerivOn`, `TauCeti.mapDirichletEnergyOn`,
`TauCeti.parametricAreaOn`, the currents of `Geometry/Manifold/Current` and the varifolds of
`Geometry/MeasureTheory/Varifold`.

## Consumers

Roadmaps on the census papers' theorems: the fine structure of area-minimizing hypersurfaces modulo
p and Dir-minimizing special Q-valued maps (DLHMSS); stable codimension-one varifolds and area
minimizers modulo p (Minter–Wickramasekera; Bellettini's Schoen–Simon–Yau extensions); singular sets
of stationary 2-valued graphs (Hirsch–Spolaor); multiplicity one and generic regularity in min-max
(Zhou; Li–Wang), the Weyl law and the existence theory of Almgren–Pitts; nonuniformly elliptic
Schauder theory (De Filippis–Mingione); stable solutions of the free-boundary Allen–Cahn and
Bernoulli problems (Chan–Fernández-Real–Figalli–Serra); knot energies and Weil–Petersson curves
(Freedman–He–Wang; Bishop). Peers that may compare, not consume: MinimalSurfacesInThreeManifolds
Layer 10 (Simon–Smith), GeometricCurrents G4k (flat singular points modulo p).

## Sources

All eighteen in `sources.toml` with their locators (the service's check reports no problem); arXiv
versions read, licence class open-repository unless noted.

- De Lellis–Spadaro, *Q-valued functions revisited*, Mem. AMS 211 (2011), arXiv 0803.0060:
  Definitions 0.1–0.2, 0.5–0.7, 0.10, 1.9, 3.13; Proposition 0.4; Theorem 3.15; Corollary 3.16.
- De Lellis–Spadaro, *Multiple valued functions and integral currents*, Ann. Sc. Norm. Super. Pisa
  14 (2015), arXiv 1306.1188: Definitions 1.2, 1.3, 1.6, 1.10, Lemma 1.9, Theorem 2.1.
- De Lellis–Hirsch–Marchese–Stuvard, *Area minimizing currents mod 2Q: linear regularity theory*,
  CPAM 75 (2022), arXiv 1909.03305: Definitions 2.2, 2.4, 2.7, 3.1, 6.2, 9.1, 10.1, Remark 2.3,
  (3.1), §7.2 (inner variations).
- De Lellis–Hirsch–Marchese–Spolaor–Stuvard, *Fine structure of the singular set of area-minimizing
  hypersurfaces modulo p*, Acta Math. 237 (2026), arXiv 2201.10204: §3.
- Minter–Wickramasekera, JAMS 37 (2024), arXiv 2111.11202: §1.4, Definitions 1.1–1.4.
- Hirsch–Spolaor, Duke 175 (2026), arXiv 2401.00279: §1, Definition 1.1.
- Marques–Neves, *Min-max theory and the Willmore conjecture*, Ann. of Math. 179 (2014), arXiv
  1202.6036: §4 (mass, flat and 𝐅-metrics).
- Marques–Neves, *Existence of infinitely many minimal hypersurfaces in positive Ricci curvature*,
  Invent. Math. 209 (2017), arXiv 1311.6501: §§2.1–2.6, Definitions 2.3, 2.4, 2.6, 2.9, 2.10, §§3.3,
  3.7, Definitions 3.4, 4.1, 4.3, 4.4.
- Marques–Neves, *Morse index and multiplicity of min-max minimal hypersurfaces*, Camb. J. Math. 4
  (2016), arXiv 1512.06460: §§2–3, Definitions 3.1, 3.3–3.5.
- Zhou, *On the multiplicity one conjecture in min-max theory*, Ann. of Math. 192 (2020), arXiv
  1901.01173: Notations of §1, Definitions 1.10, 5.1.
- Li–Wang, *Minimal hypersurfaces for generic metrics in dimension 8*, Invent. Math. 240 (2025),
  arXiv 2205.01047 v1 (numbering of the published version not checked).
- Guaraco, *Min-max for phase transitions and the existence of embedded minimal hypersurfaces*,
  J. Differential Geom. 108 (2018), arXiv 1505.06698: §3.1 (assumption A), §3.4; Gaspar–Guaraco,
  *The Allen–Cahn equation on closed manifolds*, Calc. Var. 57 (2018), arXiv 1608.06575 v1: §§1–2,
  Definition 3.1, §6.
- De Filippis–Mingione, *The sharp growth rate in nonuniformly elliptic Schauder theory*, Duke 174
  (2025), arXiv 2401.07160: (1.10)–(1.15), Definitions 1–3.
- Chan–Fernández-Real–Figalli–Serra, JAMS 39 (2026), arXiv 2503.21245: (1.1), §3.1, (3.2)–(3.3),
  Definitions 3.1 and 10.1.
- Bishop, *Weil–Petersson curves, β-numbers, and minimal surfaces*, Ann. of Math. 202 (2025), the
  published version on the author's page (licence class author-page): (1.1), Theorem 1.2,
  Definition 8 (p. 17).
- Census papers cited only for the units they use: He–Wentworth–Zhang, Invent. Math. 245 (2026),
  arXiv 2409.04956, §3.1, Definition 3.1 (its two-valued sections are HarmonicMapsDictionary §7.1);
  Bellettini, Invent. Math. 240 (2025), arXiv 2310.01340, Theorem 5 (a q-valued graph description,
  using target 3).

## Risks

- **The class λ̄ rests on a theorem.** Marques–Neves fix λ̄ as the generator of H¹(Z_n(M; ℤ/2); ℤ/2) ≅
  ℤ/2 through the Almgren isomorphism, and the Almgren map F_M on loops is built with a filling
  constant (their Lemma 3.2). A dictionary cannot prove Almgren's isomorphism. The design either
  defines λ̄ as the class of the boundary double cover ∂ : I_{n+1}(M; ℤ/2) → B_n(M; ℤ/2), stating the
  covering property as a basic fact routed through GeometricCurrents G4a's small-cycle filling and
  constancy (and checking it against Zhou §5's "double cover" remark), or states the general (Z, λ)
  definition and records the hypersurface case with λ̄ as a cited fact with its locator. Either way
  the dependence must be explicit. Likewise a class of discrete p-sweepouts (Definition 4.4 there) is
  defined through the Almgren extension of a discrete map (their Theorem 3.10), a construction the
  design must cite as such.
- **No Lean cycle spaces.** GeometricCurrents G4h is a README target; Layer 2 is README-only and its
  `Suggested.lean` share is empty. Relative cycles (target 15) may be missing from GeometricCurrents.
- **Open-PR suppliers.** HarmonicMapsDictionary and PolyhedralAndCubicalComplexesDictionary are open
  pull requests; their section ids may move before merge. AllenCahnPhaseTransitions (#7207) is in no
  merge order: if it is not on main when the design runs, target 22 states the source's double-well
  hypotheses itself and cites #7207 only in prose; its `IsDoubleWell` (C², nondegenerate wells) is not
  the hypothesis set of Guaraco, so agreement is a check, not an identity.
- **Paywalled originals.** Pitts' book (the 𝐅-metric, the discrete theory), Almgren's homotopy-groups
  paper, Hutchinson–Tonegawa (the energy varifold), Esposito–Leonetti–Mingione 2004, O'Hara 1991 and
  Freedman–He–Wang 1994 are not read here: the sources service found the Elsevier DOIs of
  Esposito–Leonetti–Mingione and O'Hara paywalled, and the others were not sought, since every
  definition above is stated in an open paper; the design cites those and names the originals
  in prose only, or asks for them through `needs-references.toml` if it must cite them.
- **Version numbering.** Li–Wang's arXiv v1 (2022) may not match the Inventiones numbering; the
  design cites the version read. In v1 the min-max vocabulary appears only in its applications (§5:
  min-max minimal hypersurfaces, the volume spectrum and the Weyl law); the census's attribution of
  the Almgren–Pitts width and almost minimizing varifolds to this paper is not borne out by v1.
- **Census counts** ("papers" per definition) come from the filer's census and were not re-derived.
