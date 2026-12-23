# Design report: GeometricCalculusOfVariationsDictionary

The design is `packages/GeometricCalculusOfVariationsDictionary/design/README.md` with its data in
`design/plan.json` (32 targets in 7 layers, 2 supplier gaps; `validate_plan` reports no problem)
and the manifest `sources.toml` (`sources check`: 0 problems).

## What the design covers

A dictionary of 32 numbered sections, each a definition (or, in 1.4, 2.2 and 3.3, a comparison
theorem that a definition needs) with its basic facts and Checks:

- Layer 1, Q-points and Q-valued maps (1.1–1.10): Q-points with G, |·|, η, ⊖ and the barycentre
  splitting; special Q-points with G_s and the isometry ι; Q-valued maps with measurable selection,
  ordered sheets, Lipschitz splitting, decomposition and Lipschitz extension; the comparison of
  HarmonicMapsDictionary §7.1's two-valued sections with 2-points; homogeneity; differentiability
  as filed beside De Lellis–Spadaro's strong differentiability, C¹, C^{1,α}, first-jet uniqueness and
  Rademacher; graphs and graph varifolds; graph currents with area formula and boundary; regular
  and singular points; Minter–Wickramasekera's generalised-C¹ classes.
- Layer 2 (2.1–2.4): Q-valued Sobolev maps (least bounds, Lipschitz test functions, approximate
  differentiability, the energy identity, the same-trace relation), special Sobolev maps with their
  agreement with the sources' definition through ι, Dir-minimizers (with the equivalence of the
  same-trace and compactly-differing competitor classes), the frequency function.
- Layer 3 (3.1–3.5): no concentration of mass; the 𝐅-metric on varifolds, currents and sets of
  finite perimeter (with its extrinsic form and metric independence); the boundary double cover
  ∂ : 𝐈_{n+1}(M; ℤ/2) → B_n(M; ℤ/2) and its class λ̄ = w₁; cohomological sweepouts in the general
  (Z, λ) form and for hypersurfaces; the volume spectrum.
- Layer 4 (4.1–4.4): Almgren–Pitts discrete and continuous homotopy classes, widths and critical
  sets; almost minimizing varifolds; double-well potentials, the Allen–Cahn energy, its energy
  varifold and Allen–Cahn limit varifolds; min-max varifolds and min-max minimal hypersurfaces.
- Layer 5 (5.1–5.6): integral functionals; (p, q)-growth; (p, q)-ellipticity and the ellipticity
  ratio; local minimizers relative to a competitor class; the Lebesgue–Serrin–Marcellini relaxation
  and relaxed minimizers; the Lavrentiev gap and the Lavrentiev phenomenon.
- Layer 6 (6.1–6.2): inner variations (convention u ∘ Ψ_t, variant u ∘ Ψ_t⁻¹); stationary and stable
  points; the energy–momentum tensor.
- Layer 7 (7.1): the Möbius energy.

No `Suggested.lean` is part of a design; the README backticks only library declarations
(Mathlib, Tau Ceti), and `roadmaps resolve` finds no Lean name missing.

**End goal.** The filed "Why it matters for the library" gives no end goal (it reports the
census); the Summary names none.

## Filed text

| Filed unit (filed layer) | Where in the design | Status |
|---|---|---|
| Homogeneous Q-valued map (L1) | 1.5 | same; Checks 1–4 carried; a bullet adds the polar form of DeLellisSpadaro2011 Corollary 3.16 |
| Differentiable Q-valued map (L1) | 1.6 | same: the filed notion (different linear parts allowed at coinciding values) is "differentiable", C¹/C^{1,α} as filed; Checks 1–4 carried. De Lellis–Spadaro's Definition 1.9 added beside it as "strongly differentiable" (Beyond) |
| Graph of a Q-valued map (L1) | 1.7 | reworded: Check 1 says v(Γ_u, 1) (Varifolds §2.2), which is Varifolds §2.3's varifold for C¹ u, since a Lipschitz graph is not a C¹ submanifold |
| Graph current of a Q-valued function (L1) | 1.8 | reworded: the push-forward of [[Ω]] ⌞ Ω_k is written through DeLellisSpadaro2015 (1.1) (Ω_k need not be normal); Check 3 is stated for the extension to [−1, 1] and its boundary read in ℝ² (in the open (−1, 1) × ℝ the boundary is 0) |
| Q-valued Sobolev map (L1) | 2.1 | reworded: p = ∞ admitted as in DeLellisSpadaro2011 Definition 0.5; the "equivalently φ ∘ u" clause and Check 1 stated for bounded Ω (see Doubts); W^{1,p}_loc added |
| Dir-minimizing Q-valued map (L1) | 2.3 | same; the "equivalently" clause proved through PDE §§1.2 and 1.6; locally Dir-minimizing named beside it |
| Almgren frequency function (L1) | 2.4 | same; Checks 1–4 carried |
| Two-valued section of a vector bundle (L1) | 1.4 | cited: HarmonicMapsDictionary §7.1 (same object, same census paper); the comparison with A₂(ℝⁿ) and the three Checks stated in 1.4. The filed citation "MultipleValuedFunctions 'Space of Q-points'" is this roadmap's own 1.1 |
| Space of Q-points (L1) | 1.1 and 1.2 | moved: the special Q-points of the same unit are 1.2; Checks 1–3 in 1.1, Check 4 in 1.2 |
| Q-valued function (L1) | 1.3 | same; the graph-current clause points to 1.8, where the filed citation GeometricCurrents G2 is carried |
| Cohomological sweepout (L2) | 3.3 and 3.4 | same; "Integral cycle space" is GeometricCurrents §G4h, "Z_n(M; ℤ/2)_0" read as its B_n(M; ℤ/2); the class of the double cover is defined in 3.3 (w₁, CharacteristicClasses §1.5) with the covering property as a stated theorem |
| Volume spectrum (L2) | 3.5 | same |
| Min-max minimal hypersurface (L2) | 4.4 (with 4.3 for the Allen–Cahn route) | same: the regularity clause is part of the definition (a hypothesis on V), not an existence claim; Checks 1–3 carried |
| Uniform nonconcentration of mass (L2) | 3.1 | same |
| F-metric in geometric min-max theory (L2) | 3.2 | same; the filed "Varifold associated with a rectifiable current (Varifolds, this plan; mod-two case)" is cited: GeometricCurrents §§G6.1 and G6.7 |
| Almgren–Pitts width (L2) | 4.1 | same; "PolyhedralAndCubicalComplexes (proposed): Cubical complex" followed to PolyhedralAndCubicalComplexesDictionary §§4.1–4.2, where the board placed it; "cycle spaces … (this roadmap's proposed scope)" is GeometricCurrents §G4h; Check 3 stated for continuous classes |
| Almost minimizing varifold (L2) | 4.2 | same (absolute cycles, as filed); Check 4 carried with the metric-independence argument that makes it true |
| (p,q)-growth condition (L3) | 5.2 | same |
| (p,q)-ellipticity condition (L3) | 5.3 | same; Check 3 adds n ≥ 2 (see Doubts) |
| Local minimizer of an integral functional (L3) | 5.4 | same |
| Lebesgue–Serrin–Marcellini relaxation (L3) | 5.5 | same; relaxed minimizers added (Beyond) |
| Lavrentiev gap (L3) | 5.6 | same |
| Inner variation (L3) | 6.1 | same: the filed primary convention u ∘ Ψ_t kept, u ∘ Ψ_t⁻¹ named variant; Checks as filed (Checks 1–2 in the variant convention, as filed) |
| Stationary point under inner variations (L3) | 6.2 | same; stability added (Beyond); "RiemannianGeometry/MinimalSurfaces 2.1 (the area integrand)" carried on the Needs line beside GeometricMeasureTheory §2.2 (every codimension) |
| Möbius energy of a curve (L4) | 7.1 | same; "TotalCurvatureAndFaryMilnor (pr 3336) Layer 4" is refused by the dependency check (not on main, not in the merge order, not in the open-pull-request list): the closed rectifiable curves and arclength it was cited for are GeometricMeasureTheory §§1.1–1.2, so no gap remains; "DifferentialGeometry (rectifiable curves)" cited as GeometricMeasureTheory §§1.1–1.2, which DifferentialGeometry's section on rectifiable curves names as owner; "Mathlib (lower Lebesgue integral)" carried |
| Builds-on list | Exact supplier contracts | carried as cited sections; "GeometricMeasureTheory Layer 5" carried on 3.2; "PhaseTransitionsAndFreeBoundaries" and "ClassicalCalculusOfVariations" are not roadmaps on main or in the merge order, so the Allen–Cahn and Alt–Caffarelli functionals enter only as explicit formulas (4.3, 6.1–6.2), and Scope names the phase-transition theory as outside |
| Rules for this roadmap | whole design | one place per notion (two-valued sections cited); no gaps (the two notions GeometricCurrents lacks are supplier additions); one numbered section per definition with its own Needs line |

## Beyond the filed text

- Strong differentiability and approximate strong differentiability (De Lellis–Spadaro), first-jet
  uniqueness and Rademacher's theorem (1.6); measurable selection, Lipschitz splitting,
  decomposition and Lipschitz extension (1.3), needed by 1.7, 1.8 and 2.1.
- Regular and singular points (1.9) and generalised-C¹ maps (1.10), used to state the census
  papers' main theorems (HirschSpolaor2026, MinterWickramasekera2024).
- The isometry ι of special Q-points and the agreement of the filed metric definition of special
  Sobolev maps with the sources' definition (1.2, 2.2).
- W^{1,p}_loc, locally Dir-minimizing maps, the same-trace relation (2.1, 2.3).
- The boundary double cover theorem and λ̄ = w₁ (3.3); the extrinsic form and metric independence
  of the 𝐅-metric (3.2); relative and continuous classes, critical sets (4.1).
- Double-well potentials, the Allen–Cahn energy, its energy varifold and Allen–Cahn limit varifolds
  (4.3).
- Integral functionals in general (5.1); the ellipticity-ratio bound (5.3); relaxed minimizers
  (5.5); stability under inner variations and the energy–momentum identity (6.2).
- Checks added: the Hausdorff-distance non-example and the splitting example (1.1); the
  sign-forgetting non-example (1.2); the special sign-change example (2.2); the infinite-measure
  non-example (2.1); the disconnected-manifold non-example (3.3); the transition-layer normalisation
  (4.3); the square's infinite Möbius energy (7.1); the HarmonicMapsDictionary §4.3 comparison (6.2).

## Doubts about the filed text

- **Q-valued Sobolev map, "equivalently φ ∘ u ∈ W^{1,p} … for every Lipschitz φ", and Check 1
  (Q = 1 is the classical W^{1,p}(Ω; ℝⁿ)).** For an open Ω of infinite measure and p < ∞ both fail:
  φ ≡ 1 is Lipschitz with φ ∘ u ∉ Lᵖ, and the class W^{1,p}(Ω, A_Q) is empty (|u| and G(u, Q[[e]])
  cannot both be in Lᵖ), while the classical W^{1,p}(ℝ^m; ℝⁿ) contains 0. De Lellis–Spadaro assume Ω
  bounded (DeLellisSpadaro2011 Introduction, Proposition 4.1). The design states the definition for
  every open Ω as filed and these two statements for bounded Ω, and records the instance as a Check.
  A reviewer may prefer to treat this as `corrected`.
- **(p,q)-ellipticity Check 3.** The eigenvalue ratio of Marcellini's integrand grows like t^{q−p}
  only when n ≥ 2 (for n = 1 the Hessian is a scalar and the ratio is 1); the design adds n ≥ 2.
- **Differentiable Q-valued map.** The filed definition is weaker than De Lellis–Spadaro's
  Definition 1.9 (which requires equal linear parts at coinciding values); the triage proposed
  replacing it. The filed definition is carried as filed (it is the classical C¹ notion of
  Minter–Wickramasekera, Remark (2) after their Definition 1.3, under which the filed Checks 2–3
  are true) and the source's notion is added beside it as "strongly differentiable".
- **Almost minimizing varifold.** The filed form takes T among absolute cycles with 𝐅(|T|, V) < ε on
  all of M; Marques–Neves 2017 Definition 2.9 take T among cycles relative to M ∖ U with 𝐅 localised
  to U. The two definitions differ (the filed one asks for a global approximation); the filed form is
  carried and the README cites Definition 2.9 for the source's form, which Scope names outside.
- **Almost minimizing Check 4** ("preserved by isometries of M, which preserve mass, supports and
  F"). For a fixed metric on G_n(M), an isometry of M need not preserve 𝐅; the Check is true because
  the property does not depend on the admissible metric (3.2), which the design states and uses.
- **Census attribution.** In LiWang2025 (arXiv v1, the version read) the min-max vocabulary appears
  only in §5; no almost-minimizing notion occurs (as the triage found).

## Adversarial-pass table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| G on A_Q (1.1) | Q = 1; Q = 2, n = 1 with a ≤ b, c ≤ d; [[0]]+[[1]] vs [[1]]+[[0]]; A₃(ℝ) supports | G = |P − S|; G² = (a−c)²+(b−d)², cross matching exceeds it by 2(b−a)(d−c) ≥ 0; 0 vs √2; Hausdorff 0, G = 1 | holds | Hausdorff non-example added |
| Barycentre splitting (1.1) | T = [[0]]+[[2]], S = 2[[1]] | G² = 1 + 1 = 2; centred [[−1]]+[[1]] vs 2[[0]]: 2; Q|Δη|² = 0 | holds | Check added |
| G_s (1.2) | S = [[a]]+[[−a]] opposite signs; (Q[[P]],1) vs (S,−1); collapsed point | 2a² + 2a² = 4a² so 2a; 0 + |S⊖η|² + Q|P−η(S)|² = G(Q[[P]],S)²; 0 | holds; triangle inequality checked by Minkowski | consistency Check added |
| Q-valued maps (1.3) | Σ[[f_i]] Lipschitz; √z map; ordered sheets of [[x]]+[[−x]] | Lip ≤ (Σ Lip f_i²)^{1/2}; monodromy swaps sheets; −|x|, |x| Lipschitz 1 | holds | — |
| Two-valued comparison (1.4) | v, w ∈ ℝⁿ; e^{iθ/2} on S¹; ±s | matchings 2|v−w|², 2|v+w|²; Möbius holonomy −1; trivial sign | holds; image = barycentre-0 points (injective since {a,−a} determines ±a) | — |
| Homogeneity (1.5) | √z map; Σ[[L_i x]]; constants; α > 0 at 0; special maps | t^{1/2} scaling of square roots; t¹; t⁰ = 1; max|P_i| = t^α max|P_i| ⇒ 0; (Q[[0]], ±1) one point | holds | polar form bullet; translation non-invariance noted |
| Differentiable / strongly (1.6) | Q = 1; [[x]]+[[−x]] at 0; slopes {a, b}; √z at 0 | Fréchet; G² = 0 with {1,−1}; common L: 2x²(1+L²); {a,b} ≠ {1,−1} gives h²((1−a)²+(1+b)²) > 0 terms; √2|h|^{1/2} | filed definition consistent with filed Checks; DS 1.9 rejects the crossing | strong notion added; jet uniqueness stated |
| Graph varifold (1.7) | Q = 1 Lipschitz; Q[[f]]; crossing; swap | v(Γ,1); multiplicity Q; θ(0,0) = 2 on an H¹-null set; Jacobian 1 | holds; Check 1 needed v(Γ,1) not §2.3 for Lipschitz | reworded |
| Graph current (1.8) | Q = 1; Q[[g]]; crossing over [−1,1]; mass | (id,f)_♯[[Ω]]; Q G_g; ∂ = δ(1,1)+δ(1,−1)−δ(−1,−1)−δ(−1,1); J = √2 per sheet, mass 4√2 = 2 diagonals of length 2√2 | holds; boundary is 0 in the open Ω × ℝ | Check 3 read on the closure |
| Regular points (1.9) | Q[[a]]; [[x]]+[[−x]]; √z | no singular point; analytic sheets ±x meet at 0 ⇒ singular; no continuous splitting ⇒ singular | holds | — |
| Generalised-C¹ (1.10) | [[x]]+[[−x]]; [[0]]+[[|x|]]; [[√|x|]]+[[−√|x|]] | four transversal half-lines, C_f = {0}; slopes {0,1} vs {0,−1}; four half-curves all tangent ⇒ 0 ∉ C_f, ±√|x| not differentiable | holds | Checks added |
| Sobolev maps (2.1) | Q = 1 bounded Ω; |Ω| = ∞, p < ∞; Lipschitz; n = 1 crossing; √z | classical; class empty (G(u,Q[[e]]) ≥ √Q/2 on a set of infinite measure); W^{1,∞}_loc; Dir = ∫(1+1) = 4; |Du|² = 2·1/(2|z|) = 1/|z|, ∫_{B₁} = 2π | filed Check 1 false for infinite measure | bounded Ω for the equivalence and Check 1; non-example added |
| Special Sobolev (2.2) | u = (w,1); ([[x]]+[[−x]], sign x) | u⁻ = Q[[η w]], Dir(w) by (3.1); Dir = 2 + 2 + 0 = 4; continuity at 0 via the collapsed point | agreement with DLHMS22 Def 3.1 holds (ι isometry, ℓ² product) | stated as theorem with route |
| Dir-minimizers (2.3) | Q = 1 harmonic; restriction; rescalings; constants | Dir(u+φ) = Dir u + Dir φ; ρ^{2−m}, λ², 1 factors; energy 0 | holds; competitor-class equivalence via PDE §1.6 kernel and §1.2 zero extension | — |
| Frequency (2.4) | √z; degree-d harmonic P; scaling; constants | D = 2πr, H = 2r·2πr = 4πr², I = ½; I = d; ρ^{2−m}/ρ^{1−m} gives I(ρr); D = 0 ⇒ 0 | holds (d ≥ 1 for P; d = 0 is the constant Check) | — |
| Nonconcentration (3.1) | δ_p family; atomless μ; circles r_s; subfamily | sup = 1; compactness argument gives μ({p}) ≥ ε contradiction; length ≤ 2πr | holds | — |
| 𝐅-metric (3.2) | V vs 0; δ_a vs δ_b; mass; MSHOR witness | ‖V‖(M) via f ≡ 1; min(2, d) with f = clamp(d(·,b) − min(1, d/2)); |M S − M T| via f ≡ 1; min(a, 2) on ℝ | holds | extrinsic form by McShane extension and truncation; metric independence |
| Boundary double cover (3.3) | round-sphere loop; constant loop; deck map; two disjoint spheres | lifts 0 → [[S^{n+1}]] (open) and back; trivial cover; [[M]] has mass vol M > 0; four sheets | holds with connectedness; needs mod-2 constancy and small fillings (gaps) | connectedness non-example added |
| Sweepouts (3.4) | slices of S^{n+1}; constants; j ≤ k | detected loop ⇒ Φ*λ̄ ≠ 0 on the circle; H¹(contractible) = 0; λᵏ = λʲ ∪ λ^{k−j} | holds | circle realised as a cubical complex |
| Volume spectrum (3.5) | k vs k+1; c²g; round sphere | 𝒫_{k+1} ⊆ 𝒫_k; mass ×cⁿ, balls B_r^{c²g} = B_{r/c}^g; |Sⁿ|(1−t²)^{n/2} max at t = 0 | holds | — |
| Widths (4.1) | zero class; sphere slices; class of p-sweepouts | 0; |Sⁿ|; Π ⊆ 𝒫_p | holds for continuous classes; the discrete case passes through the Almgren extension | Check 3 stated for continuous classes |
| Almost minimizing (4.2) | least-mass T; U′ ⊆ U; V = 0; isometry | M(T_N) ≥ M(T); fewer sequences; trivially; metric transported | holds; Check 4 needs metric independence | bullet added |
| Allen–Cahn (4.3) | W = (1−u²)²/4; constants; tanh profile | W′ = −u(1−u²), W″(±1) = 2, W″(0) = −1; σ_W = (1/√2)(4/3) = 2√2/3, Guaraco √2/3; E(±1) = 0, E(0) = vol/(4ε); εu′²/2 = W/ε, ∫σ_W⁻¹√(2W)|u′| = 1 | holds; Guaraco's σ with √(2W) weight gives 2 | normalisation fixed to σ_W |
| Min-max hypersurface (4.4) | critical set; multiplicity two; σ_W | compactness, mass continuity on compact M; area counted twice; 2√2/3 | holds | regularity kept as hypothesis |
| Integral functional (5.1) | ½|z|² for (2x₁, x₂); |z|^p for unit linear w | 5/2 = ½(4+1), matches mapDirichletEnergyOn; ℱ = |U| | holds | — |
| (p,q)-growth (5.2) | double phase; p = q; |z|^p log(e+|z|); q′ ≥ q | L = max(1,‖a‖); 2L; log(e+|z|) ≥ 1 and ≤ C_{q−p}(1 + |z|^{q−p}), unbounded ratio; |z|^q ≤ |z|^p + |z|^{q′} | holds (also for μ > 0) | remark added |
| (p,q)-ellipticity (5.3) | p = q = 2, μ = 1; |z|^p; Marcellini along te₁; F + A | ν, 2L; eigenvalues p|z|^{p−2} (×) and p(p−1)|z|^{p−2}, so ν = p, L = p(p−1); largest ~ q(q−1)t^{q−2}, smallest p(1+t²)^{(p−2)/2}; Hessian unchanged | holds for n ≥ 2 | n ≥ 2 added; ratio bound (L/ν)(H^{(q−p)/2}+1) |
| Local minimizers (5.4) | W^{1,1}_0 vs W^{1,p}_0; harmonic; restriction; translation | W^{1,p}_0(B) ⊆ W^{1,1}_0(B) on bounded B; cross term ∫Du·Dφ = 0; balls of Ω′ are balls of Ω | holds | — |
| LSM relaxation (5.5) | constant sequence; p = q, |z|^p; U′ ⊆ U; constants | ≤; weak lsc of the Lᵖ norm; restriction of sequences; constants in W^{1,q}(U) for bounded U | holds | relaxed minimizers added |
| Lavrentiev gap (5.6) | |z|^p; convex F; Maniá | 0; Fatou + Mazur/closed convex sublevels; x^{1/3}: u′ = x^{−2/3}/3 ∈ L¹, F = 0; Lipschitz u: b = min E > 0, u(b) = 0 ≠ b^{1/3} | holds | argument written out |
| Inner variation (6.1) | Dirichlet 1-D both conventions; C² u; constraints; constants | +∫u′²ξ′ (u ∘ Ψ_t, by y = x + tξ), −∫u′²ξ′ (variant); u ∘ Ψ_t⁻¹ = u − t⟨ξ,∇u⟩ + O(t²); values preserved; 0 | holds | sign convention pinned with witness |
| Stationarity (6.2) | harmonic; λx_n⁺; area integrand; restriction; ½|z|² | inner = outer along −⟨ξ,∇u⟩; λ²∫ξ_n − Q²∫ξ_n; ∂F = F P g⁻¹, T = √det g · g⁻¹; T = ½|Du|²I − DuᵀDu | holds; δE = −∫T_{ji}∂_iξ_j along u ∘ Ψ_t (+ along the variant) | HarmonicMapsDictionary §4.3 Check added |
| Möbius energy (7.1) | integrand sign; similarity; unit circle; square | |x−y| ≤ d_γ; c^{−2}·c²; 2[−½cot(θ/2)+1/θ]_0^π = 2/π, E = 2π·2/π = 4; (s²+t²)^{−1} − (s+t)^{−2} > 0 homogeneous of degree −2 ⇒ log-divergent | holds | square Check added |
| Conventions: inner-variation sign | 1-D Dirichlet | ±∫u′²ξ′ | pinned | — |
| Conventions: Allen–Cahn constant | W = (1−u²)²/4 | 2√2/3 vs √2/3 | pinned | — |
| Conventions: differentiability | [[x]]+[[−x]] at 0 | jet [[(0,1)]]+[[(0,−1)]]; 2x²(1+L²) | pinned | — |
| Conventions: 𝐅 witness | δ_a, δ_b | min(2, d(a,b)) | pinned | — |

## Notions moved down from later roadmaps

None. HarmonicMapsDictionary and PolyhedralAndCubicalComplexesDictionary are earlier in the merge
order (open pull requests that add those folders); the design is checked as if placed after the
latter.

## Proposed Part IIs

None. The phase-transition spectrum (Gaspar–Guaraco, with the Fadell–Rabinowitz index in
Alexander–Spanier cohomology) and the relative form of almost minimizing varifolds are named outside
the scope; a later roadmap on min-max for phase transitions would own them.

## Gaps (planned supplier additions)

Both go to GeometricCurrents (on main), Layer G4, as new sections after §G4k; 3.3 cites them on its
Needs line as "GeometricCurrents Layer G4", and the README lists them under "Exact supplier contracts":

1. `mod-p-top-dimensional-constancy` — constancy modulo p for top-dimensional locally integral
   currents modulo p on a connected open set, with the unoriented p = 2 case (0 or [[U]]).
2. `mod-p-small-fillings` — on a compact boundaryless Riemannian manifold, boundaries modulo p of
   small flat norm bound fillings of mass at most C times the flat norm (the mod-p form of
   GeometricCurrents §G4a's small-cycle filling).

GeometricCurrents' integral constancy (§G2), real constancy (§G1), twisted constancy (§G3) and
integral small-cycle filling (§G4a) were read; none is stated modulo p.

## Ownership

- By object, on main (`grep` of every README): no roadmap defines Q-valued functions,
  Dir-minimizers or the frequency function (the hits for "Almgren" in Varifolds and
  GaussianIsoperimetryAndClusters concern other objects), sweepouts or the volume spectrum, (p, q)-
  growth, the Lavrentiev gap or the Möbius energy; "almost minimizing" in Poincare3D is about
  families of curves; "inner/domain variation" and "energy–momentum" in GeometricWaveEquations,
  QuasilinearHyperbolicSystems and WaveEquationsOnLorentzianManifolds concern wave equations.
- At the open heads (`roadmaps grep`, mega-revision pull requests filtered): HarmonicMapsDictionary
  §7.1 owns two-valued sections (cited) and §4.3 stationary harmonic maps (a Check);
  PolyhedralAndCubicalComplexesDictionary §§4.1–4.2 owns I(m, j) and lists Almgren–Pitts sweepouts as
  outside its scope; AllenCahnPhaseTransitions (in the pull request that also revises
  GeometricCurrents, MinimalSurfaces and adds MinimalConesAndBernsteinProblem and
  FlatLevelSetsInPhaseTransitions) states double-well potentials, but it is not in the merge order or
  in the list of consumable open pull requests, so 4.3 states Guaraco's hypotheses in a section of its
  own and says it belongs with a phase-transitions roadmap; LengthSpacesAndPointedLimitsDictionary's
  "almost minimizing curves" are a different object.
- Characteristic class of a double cover: CharacteristicClasses §1.5 (w₁ of real line bundles) is
  cited rather than a monodromy cocycle being defined here.
- The open revision of GeometricCurrents keeps every id this design cites (§§G1, G2, G4c, G4e–G4h,
  G6.1, G6.7; headings compared at its head).
- `roadmaps overlaps` reports "no roadmap GeometricCalculusOfVariationsDictionary on main or in an
  open roadmap pull request": the tool has nothing to compare before the design is a pull request.

## Sources

All eighteen works of the manifest were read at their arXiv versions (Bishop2025: the published
version on the author's page), and every locator in the README was checked against the extraction:

- DeLellisSpadaro2011 Definitions 0.1–0.2, 0.5–0.7, 0.10, 1.9, 2.6, 3.13 (lines 102–223, 629–651,
  1075–1091, 2232–2246); Propositions 0.4, 1.6, 2.17, 4.1, 4.2, 4.4 (lines 144–151, 440–444,
  1286–1291, 2741–2797, 2843); Theorems 1.7, 1.13, 3.15 (lines 495–502, 780–781, 2249–2251);
  Corollaries 2.7, 3.16 (lines 1078, 2256–2262); Remark 3.17 (line 2263).
- DeLellisSpadaro2015 Lemma 1.1, Definitions 1.2–1.3, 1.6, 1.10, Proposition 1.4, Lemma 1.9,
  Corollary 1.11, Theorem 2.1 (lines 131–151, 164–225, 234–313, 318–320).
- DeLellisHirschMarcheseStuvard2022 Definitions 2.1–2.4, 2.7, 3.1, Remark 2.3, Proposition 2.6,
  Corollary 2.8, (2.1)–(2.6), (3.1), Proposition 3.2 (lines 189–400); Definitions 6.2, 9.1, 10.1 and
  §7.2 (lines 855, 954, 1206, 1371).
- DeLellisHirschMarcheseSpolaorStuvard2026 §3 (lines 410–545).
- MinterWickramasekera2024 §1.4 and Definitions 1.1–1.4 with their remarks (lines 471–667).
- HirschSpolaor2026 Definition 1.1 and Remark 1.5 (lines 52–155).
- MarquesNeves2014 §4 (lines 939–990); MarquesNeves2017 §§2.1–2.10, 3.2–3.7, 4.1–4.4 (lines
  185–330, 440–520, 600–650); MarquesNeves2016 §§2–3 (lines 255–345); Zhou2020 Notations, §1.1,
  Definition 1.10, §5 and Definition 5.1 (lines 202–300, 388–392, 1379–1420).
- Guaraco2018 §§3.1 and 3.4 (lines 340–405); GasparGuaraco2018 §§1, 3 and Definition 3.1 (lines
  140–195, 620–720).
- DeFilippisMingione2025 (1.9)–(1.16) and Definitions 1–3 (lines 124–195).
- ChanFernandezRealFigalliSerra2026 (1.1), §3.1, (3.2)–(3.3), Definitions 3.1 and 10.1 (lines 78–96,
  609–642, 3025–3039; OCR text).
- Bishop2025 (1.1), Theorem 1.2, Definition 8 (lines 93–106, 621–622; OCR text). The page marker of
  Definition 8 is not the printed page of the Annals article, so the README cites the definition
  number only.

Classical originals, fetched through the sources service without `--missing-out` (the rule on
classical citations):

- O'Hara, *Energy of a knot*, Topology 30 (1991), which Bishop2025 §1 cites for the Möbius energy:
  the DOI resolves only to a paywalled page; recorded as `OHara1991`, `uncertified`, and cited in 7.1
  as Bishop2025 cites it, without a locator.
- Hutchinson–Tonegawa, Calc. Var. 10 (2000), which Guaraco2018 §3.4 cites for the associated
  varifolds: paywalled; recorded as `HutchinsonTonegawa2000`, `uncertified`, and cited in 4.3 the same
  way.
- Pitts, *Existence and regularity of minimal surfaces on Riemannian manifolds* (1981), which
  MarquesNeves2014 §4 and MarquesNeves2017 §2.1 cite for the 𝐅-metric on varifolds (page 66) and
  for nearest-vertex maps (page 141): the service found no legal source and recorded nothing. The
  𝐅-metric keeps its citation of MarquesNeves2014 §4 and MarquesNeves2017 §2.1; the work is named
  here as the rule asks.
- Almgren's multiple-valued functions are cited to DeLellisSpadaro2011, the standard modern text
  reproving them; Almgren's own memoir was not sought, no statement resting on it alone.

Sources that could not be read: none needed by a statement of the design. No
`needs-references.toml` was written.

## Dependency-check output

Sections gate (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253); PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)
sections: 0 finding(s) against a91cc7493dd7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Direction gate (`gate --candidate`):

```
candidate: GeometricCalculusOfVariationsDictionary is not in the merge order yet; checked as if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 345 edges, 0 problem(s)
```

No UPWARD or CYCLE line. `roadmaps resolve` listed source identifiers followed by "§" as unknown
roadmaps; those source locators were rewritten as "Section N", and no Lean name was found missing.

## Suspicious text

None found in the filed text, the triage or the sources read.
