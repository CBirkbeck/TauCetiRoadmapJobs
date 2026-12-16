# Design report: DonaldsonThomasTheoryDictionary

## Outcome

The design is in `design/README.md`, with the plan in `design/plan.json`. It has 12 layers (0–11),
39 targets, 147 tests and 5 gaps, and every gap is a supplier addition to a roadmap on main. The
manifest `sources.toml` keeps its 39 certified entries, with `cited_for` renumbered to the design.
`validate_plan` reports no problems. Its summary line is "design of DonaldsonThomasTheoryDictionary:
12 layers, 39 targets, 147 tests, 5 gaps (5 for suppliers)". The direction check reports 0 problems
(output at the end).

## Coverage

All 40 sections of the triaged target are covered except one, which became a supplier addition:

- Layers 0–4 keep the triage numbering: 0.1–0.3, 1.1, 2.1–2.5, 3.1–3.4 and 4.1–4.5.
- Triage 5.3, good moduli spaces, is not stated here. It is the planned addition
  `gap:good-moduli-space` to SchemeAndStackFoundations Layer 1, which owns cohomologically affine
  morphisms (§1.22a) and tame coarse spaces (§1.23). Triage 5.4 (Mukai vectors) becomes 5.3, and
  triage 5.5 (semistable moduli) becomes 5.4.
- Layers 6–11 keep the triage numbering: 6.1–6.4, 7.1–7.2, 8.1–8.2, 9.1–9.2, 10.1–10.4 and
  11.1–11.3.

Filed definitions, all present:

| Filed item | Section |
|---|---|
| Behrend function | 1.1 |
| d-critical locus | 2.2 |
| Virtual canonical bundle and orientations | 2.4 |
| Bussi's structure (filed scope) | 2.5 |
| DT perverse sheaf | 3.3 |
| Pseudo-perfect modules | 4.1 |
| Representation stacks (filed scope) | 4.2 |
| NHilb | 4.3 |
| Perfect-complex stack | 4.4 |
| Tilt stability | 5.2 |
| Semistable moduli | 5.4 |
| Motivic Hall algebra | 6.2 |
| ε | 6.3 |
| Joyce–Song invariants (filed scope) | 6.4 |
| CoHA | 7.1 |
| Categorical Hall product (filed scope) | 7.2 |
| BPS sheaf | 8.2 |
| Joyce's vertex algebra | 9.2 |
| Orientation data | 10.3 |
| Motivic DT invariant | 10.4 |
| Stable pairs | 11.1 |
| Support morphism | 11.2 |
| Descendents | 11.3 |

How the triage risks were settled:

- **Derived foundations.** 4.1 and 4.4 are definitions on prestacks over QuasicoherentSheavesOnPrestacks §§1.1–2.1. Geometricity is cited (TV07 Theorem 0.2).
- **Sheaves on analytic spaces.** This is `gap:analytic-constructible-complexes` on MixedHodgeModules Layer 1. The algebraic case uses §§1.2–1.4 directly.
- **Sheaves on stacks.** 3.4 states BBBJ15's naive perverse sheaves on Artin stacks: data on smooth atlases, glued by φ^*[d]. These need only MixedHodgeModules §1.2 smooth pullback.
- **Holomorphic symplectic geometry.** Closedness, nondegeneracy and complex Lagrangians are stated in 2.5 on ComplexManifolds §§7.1–7.5. K3Surfaces has only algebraic K3 surfaces, and ComplexKahlerGeometry has no holomorphic symplectic forms.
- **Bussi's characterisation.** The chart property was confirmed in the proof of BUS19 Theorem 3.1, §3.2, pp. 27–28. The theorem statement (p. 25) has no charts, so 2.5 cites both.
- **Monodromic mixed Hodge modules.** 7.1 and 8.2 use constructible-sheaf coefficients.
- **Motivic layer.** 10.2 cites Denef–Loeser rationality (DL01 Theorem 3.3.1). 10.4 states definitions only.

## Adversarial pass

Each row lists the instances tried, the values computed, and what changed. The kinds of check run
are degenerate cases, context, generality, conventions with witnesses, whether the definition
determines the object, vacuity, unused hypotheses, imported lemmas, duplication by object,
self-consistency and interfaces.

| § | Statement | Instances and computed values | Points checked; outcome |
|---|---|---|---|
| H1 | Fat-point and node Behrend values | ν(Spec K[x]/(x²)) = 2 from c_X = 2[0], and also from the Milnor fibre of x³: (−1)¹(1 − 3) = 2. Node V(xy): ν(0) = −2. | Consistency of the two formulas checked. The headline names its hypotheses (char 0, alg. closed). |
| H2 | S_X splits only in characteristic 0 | 𝔸¹ in char p: x^p ∈ ker d = S_X, S⁰ = 0. K[x]/(x²): S_X = K ⊕ Kx³. | JOY15's char ≠ 2 claim is false (catch 1). The headline is restricted to char 0 and the analytic case. |
| H3 | Twisted monodromy of quadratic forms | Σz_i² on ℂⁿ: PV = ℚ_0, M = (−1)ⁿ, τ = (−1)ⁿ·M = id. | Sign convention τ = (−1)^(dim U)·M checked against BBDJS15 Example 2.14. |
| H4 | Tilt slopes agree iff w = b²/2 + α²/6 | Both sides equal (ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³)). | The BMT14 misprint (catch 2) does not affect the slope. The iff holds because the ch₀ coefficient must match. |
| 0.1 | Constructible functions, naive χ, naive and stack pushforward | χ(ℙ¹) = 2, χ(𝔸¹) = 1, χ(𝔾_m) = 0. χ^na(B𝔾_m) = 1, and its stack pushforward is undefined (χ(𝔾_m) = 0). [Spec K/μ₂] → pt: m_φ = 1/2, giving CF^stk = 1/2 vs CF^na = 1. | **Determines the object:** naive χ needs a pseudo-isomorphic Y; the wording was fixed to JOY06 §3.4 / Prop 4.7. **Generality:** affine stabilisers are needed for m_φ. **Separating Check:** naive vs stack pushforward. |
| 0.2 | Euler obstruction via Nash blow-up and Segre classes | Smooth V: Eu = 1_V. Node: Eu(0) = 2. Cusp: μ⁻¹(0) = Spec K[t]/(t²), so Eu(0) = 2. P ∉ V: 0. | **Imported lemma:** Segre class of a closed subscheme is unowned, hence `gap:segre-class-of-cone`; SchemeAndStackFoundations has Segre classes of bundles only. **Properness of μ:** NashBlowups §2.2. **Wrong variant (indicator function):** separated by the node. |
| 0.3 | Critical loci, local constancy, Milnor fibre | Crit(x³) = K[x]/(x²) if char ≠ 3, 𝔸¹ in char 3. x^p is not locally constant. Crit(0) = U. Crit(Σx_i²) = reduced origin. MF(x^k) = k points. | **Context:** local constancy needs char 0 (witness x^p). **Interface:** analytic subspaces are `TauCeti.ComplexAnalyticSpace` local models. |
| 1.1 | Behrend function on schemes and stacks | Smooth: (−1)ⁿ. Fat point: 2. Node: −2. B𝔾_m: −1 (atlas of rel. dim 1). (K[x]/(x²))²: 4. | **Convention:** the sign (−1)^(rel dim) under smooth pullback matches BEH09 Prop 1.5. **Not a function of X_red:** fat point 2 vs reduced point 1. **Stacks:** JS12 Prop 4.4. **DM case:** VirtualFundamentalClass §5.3. |
| 2.1 | The sheaf S_X | K[x]/(x²) ⊂ 𝔸¹: S_X = K ⊕ Kx³ and S⁰ = Kx³; x² ∉ S_X. Smooth X: S_X = K_X. Char p: x^p. | **Catch 1:** splitting only in char 0 and the analytic case. **Determines the object:** the affine form ker(O_U/I² → Ω_U/IΩ_U) is independent of the embedding (JOY15 Thm 2.1). |
| 2.2 | d-critical loci, charts, embeddings | f = 1 on 𝔸¹ fails S⁰. Smooth with s = 0 works. (K[x]/(x²), x³/3) works. Spec K[x,y]/(x,y)² is not d-critical (needs dim U + 1 generators). Stabilisation by z² is an embedding. | **Vacuity:** a non-example (x,y)² shows the predicate is not always true. **Embeddings:** JOY15 Def 2.18. |
| 2.3 | d-critical stacks | Scheme case agrees with 2.2. [Crit(f)/G] for invariant f. B𝔾_m with s = 0. | **Interface:** the lisse-étale sheaf data come from SchemeAndStackFoundations §§1.18–1.21. |
| 2.4 | K_(X,s), orientations, Q_(R,U,f,i) | One chart: K_U^⊗2. f = 0: Q trivial. Stabilisation: J_Φ(ξ⊗ξ) = (ξ∧dz)^⊗2, while the full Hessian would give a factor 2. B𝔾_m: pullback 𝔤^⊗2 = κ (Λ¹𝔤)^⊗2. Fat point: κ_0 agrees with ι. | **Convention:** q_UV is half the Hessian (JOY15 (2.17)), separated by a Check. **Corrected:** the stack exponent is ⊗(−2), with κ carrying the isotropy factor (JOY15 (2.43)–(2.44)). **Catch 5:** Q is JOY15 Def 2.34. |
| 2.5 | Bussi's structure on L ∩ M | Zero section vs graph of df gives Crit(f). L = M gives s = 0. Transverse L, M give Morse f. Graph of d(x³/3) gives the fat point. | **Catch 7:** the chart property is in the proof (§3.2), not the theorem. **Generality:** complex manifolds only; analytic d-critical loci depend on the analytic gap. |
| 3.1 | Perverse sheaves with monodromy, ℤ/2-twists | Twisting twice is the identity. Twists commute with 𝔻. On ℂ^× the connected double cover gives a nontrivial twist: H^(−1) is 0 vs ℚ. | **Analytic case:** `gap:analytic-constructible-complexes`. **ℤ/2-bundles:** BBDJS15 Def 2.9 = μ₂-torsors (SchemeAndStackFoundations §2.11). |
| 3.2 | PV_(U,f) with τ | f = 0: ℚ_U[dim U], τ = (−1)^(dim U). Σz_i²: ℚ_0, τ = id. x³: stalk rank 2, M with primitive cube-root eigenvalues, χ = 2 = ν. | **Convention:** pφ_f = Rφ_f[−1] (MixedHodgeModules §1.4). **Consistency:** stalk χ equals ν (1.1). |
| 3.3 | DT perverse sheaf predicate | Smooth: ℚ[dim] ⊗ Q. Reduced point via x². Fat point: rank 2, χ = 2. | **Determines the object:** the predicate includes Σ_(X,s) and T_(X,s) (triage catch). Existence is cited (BBDJS15 Thm 6.9). |
| 3.4 | Perverse sheaves on Artin stacks; DT on stacks | Scheme case agrees with ordinary perverse sheaves. B𝔾_m: ℚ_(𝔾_m)[1] gluing. The shift [d] is needed. | **Determines the object:** BBBJ15 Def 4.6 data. The equivalence with Laszlo–Olsson is cited (Thm 4.2). |
| 4.1 | Pseudo-perfect modules, moduli prestack, heart substacks | T = k gives Perf. T = k[x]: k[x] is perfect but not pseudo-perfect, while k[x]/(x−a) is pseudo-perfect. Restriction along dg functors. | **Corrected:** k[x]/(x²) is not of finite type in TV07's sense (that would imply smooth), so the Check uses k[x]. **Heart openness:** LIE06 Lemma 2.1.4. |
| 4.2 | Representation and filtered stacks, potentials | One vertex: 𝔐_n = BGL_n, 𝔐_(1,1) = BB. For 1→2, q has relative dimension −χ_Q(e,d) = 1. Three-loop quiver: Crit(Tr Z[X,Y]) = commuting variety. | **Convention:** filtration order is subobject first (KS11, BRI12). **Interface:** cyclic derivatives are `TauCeti.PathAlgebra.cyclicDerivative`. |
| 4.3 | Framed reps, NHilb | H^(m)_(0,n) = pt. NHilb_(m,1) = 𝔸^m. dim = nd + (m−1)d². NHilb_(1,d) = 𝔸^d. m = 3 commuting locus is Hilb^d(𝔸³). | **Consistency:** dimension count checked at d = 1 and m = 1. |
| 4.4 | Perfect-complex stack with Σ, ρ, rigidification, Ext, pairs | Spec k: BGL_n. ρ is scalars. Curve: the Picard stack is open. Ext rank on a curve, E = F = O: 1 − g. | **Supplier:** rigidification is AlgebraicModuliForArithmeticGeometry §5.1. **Context:** smooth proper X. |
| 4.5 | Realisation, H_*, Chern classes, BM homology | B𝔾_m^top = ℂP^∞. H^*(BGL_n) is symmetric polynomials. H^BM_n(BG) = H^(−n−2dim G)(BG); 𝔾_m is nonzero in degrees −2, −4, …. c₁ of the universal line bundle generates. | **Imported lemma:** Čech descent for smooth atlases of schemes locally of finite type is unowned (EtaleHomotopyTypes §5.3a is quasi-projective smooth only), hence `gap:betti-descent-smooth-surjections`. **Supplier corrected:** rational H_c is MixedHodgeModules §1.2, not étale F.2.5. **Duplication by object:** BM homology of spaces is AffineMorseLefschetz A4.0 and MotivesAndAlgebraicCycles; 4.5 is the stack version. |
| 5.1 | Pure sheaves, Gieseker (Joyce order) | Agreement with MinimalModelProgramDictionary §7.3 up to the positive constant n!/Hⁿ. O_C ⊕ O_p is destabilised by O_p. Line bundles on integral curves are stable. O ⊕ O is semistable, not stable. | **Convention:** Joyce's reversed degree order (JOY07C Def 4.1). The agreement Check separates the normalisations. |
| 5.2 | Tilt (BMT ν_(ω,B), FT ν_(b,w)) | O_x: +∞. O(nH): (n²/2 − w)/(n − b). Denominator ≥ 0 on A_b. Reparametrisation identity H4. | **Catch 2:** BMT misprint. **Supplier:** tilt via BridgelandStability §7.1 / EtaleDualityAndPerverseSheaves §2.3. |
| 5.3 | Mukai vectors on K3 surfaces | v(O) = (1,0,1), v(k(x)) = (0,0,1). Pairings −2, −1, 0. Integrality from c₁² even. | **Restricted to K3:** no verified abelian-surface owner. **Convention:** the pairing is −χ (BM14 p. 18). |
| 5.4 | Universally gluable complexes, semistable loci | Curve with v = (1,d): Pic^d × B𝔾_m. K3 with v = (0,0,1): S × B𝔾_m. Shift [1] maps v to −v. | **Imported:** good moduli spaces are a gap; openness is cited (LIE06 Thm 4.2.1, AHLH23 Ex 7.25–7.29). |
| 6.1 | Stack functions, K(St/K) | [GL₂] = 𝕃(𝕃−1)²(𝕃+1). [B𝔾_m] = 1/(𝕃−1). Agreement with MotivesAndAlgebraicCycles §4.20. χ^na does not descend: [pt] = [𝔾_m × B𝔾_m], with χ^na 1 vs 0. | The separating Check was replaced (old one was muddled). Relations (a)–(c) are BRI12 Def 3.10. |
| 6.2 | Motivic Hall product (subobject first) | Unit. δ₁*δ₁ = (1+𝕃)δ₂. Quiver 1→2: δ_(S₂)*δ_(S₁) = 𝔐_(1,1), δ_(S₁)*δ_(S₂) = the split point. Associativity via 𝔐(3). | **Convention:** the order is separated by the 1→2 Check. |
| 6.3 | ε̄ | No decomposition: ε̄ = δ. α = 2β: δ − ½δ*δ. Vect: ε̄^(2) = ½(1−𝕃)δ₂, with (1−𝕃)[BGL₂] = −1/(𝕃(𝕃−1)(𝕃+1)) having one fewer pole. | **Catch 4:** JOY07C ε̄ is (112). Virtual indecomposability is cited (JOY07C Thm 8.7). |
| 6.4 | Joyce–Song Lie algebra, Ψ̃, DT̄ | Antisymmetry. Jacobi: a(b−c) + b(c−a) + c(a−b) = 0. Stable case gives Behrend-weighted χ. Point class: DT̄ = −χ(X). | **Sign:** (−1)^(χ̄) is symmetric since χ̄ is antisymmetric. **Supplier:** numerical K₀ is GrothendieckEulerForms §7.2. |
| 7.1 | CoHA with and without potential, relative CoHA | Unit. One vertex: 1·1 ∈ H^(−2)(BGL₂) = 0. Regrading removes the shift iff χ_Q is symmetric; 1→2 leaves +1. Jordan quiver: degree preserved. | **Triage catch** retained. **Catch 6:** critical CoHA is KS11 §7.6. **Relative CoHA:** needs `gap:good-moduli-space`. |
| 7.2 | Categorical Hall product | One vertex: O*O = O (RΓ(Gr, O) = K). Central 𝔾_m weights. W = 0 makes D_sg = 0. | **Supplier:** Verdier quotients are EnhancedDerivedSheaves E5:presentability.3 (triage correction). |
| 8.1 | Free Lie objects in Perv(M) | M = ℕ recovers ordinary free Lie algebras (agreement with Mathlib `FreeLieAlgebra`). Degree 2: Λ²V, dim n(n−1)/2. Serre relation with a = 0. | **Convention:** plain symmetry T, bracket m − m∘T (DHSMB §3.5.1). |
| 8.2 | BPS sheaves (QP, totally negative 2CY, K3) | Jordan d = 1: ℚ_(𝔸¹)[1]. One vertex: BPS_1 = ℚ_pt, BPS_(d≥2) = 0. K3: IC(M(v₀)), and BPS(2v₀) has an anti-invariant part. | **Scope:** the 2CY CoHA is out of scope (no virtual pullback on Artin stacks; VirtualFundamentalClassPartII excludes it). |
| 9.1 | Graded vertex algebras | Even case = formal VA (AffineLieAlgebras §A6.1). Commutative algebra with D. D1 = 0. u_(−1)1 = u. | **Convention:** deg z = −2 (JOY21 Def 4.1). |
| 9.2 | Joyce's VA | Y(1,z) = id. D1 = 0. vect_ℂ point class has degree 2n². Only i = 0 contributes on H₀. | **Triage catch** (needs vect_ℂ) retained. The leading-power Check was rephrased. |
| 10.1 | Ind-constructible categories, minimal potential | Modules over finitely generated algebras. W^min begins in degree 3. Ext¹ = 0 gives W^min = 0. | **Context:** char 0. |
| 10.2 | Monodromic rings, motivic Milnor fibre | x²: [μ₂], χ(S^φ) = 1. Smooth f: S^φ = 0. x^k: [μ_k], χ = k. | **Convention:** S^φ = (−1)^(d−1)(S_f − [X₀]) (DL01 Notation 3.5.4). χ agrees with 0.3. |
| 10.3 | Orientation data | Torsor description. Shift invariance. Spherical object: D_E trivial. | **Determines the object:** KS08 Def 15. HAI24 §5.1 is the comparison. |
| 10.4 | Quantum torus, motivic weight, DT invariant | ê_γ ê_(−γ) = 1. Commuting when ⟨·,·⟩ = 0. ê_(e1)ê_(e2) = 𝕃ê_(e2)ê_(e1). R = `TauCeti.twistedMonoidAlgebra`. w independent of the representative of h(E). | **Catch 3:** KS08's two Q_E. |
| 11.1 | Stable pairs, LW admissible and relative pairs | (O_C(D), s_D) is stable. O_C ⊕ O_p is not (not pure). (O_C, 0) is not (cokernel of dim 1). Sym^(n+g−1)C. | **Catch 8:** LW15 has no Defs 2.2/2.3. Determinant condition from NES25 Prop 6.4. |
| 11.2 | Fitting support | Reduced C: I_C. O_C^⊕2: (f²), giving 2C. ℙ²: M_(1,χ) ≅ ℙ²∨. Ann^r ⊆ Fitt₀ ⊆ Ann. | **Wrong variant:** support via the annihilator, separated by O_C^⊕2. **Interface:** `TauCeti.fittingIdeal`. |
| 11.3 | Descendent operators | τ₀(1) = 0 (lands in H^(−2)). τ₀(D) = D·β. Linear in γ. Independent of the choice of Z. | **Imported lemma:** flat BM pullback is unowned, hence `gap:flat-pullback-borel-moore`. **Generality:** π_M flat, representable, rel. dim 3, Z proper over M (MR24 §5.4). |

## Catches in the sources

1. **JOY15 Theorem 2.1 splitting.** JOY15 states the splitting S_X = K_X ⊕ S⁰_X for schemes over an algebraically closed field of characteristic ≠ 2: JOY15 line 252–254 says "this paper does not need char K = 0", and line 347–353 claims the analogue of (a) for K-schemes. This fails in characteristic p > 2. On 𝔸¹, S_X = ker d ∋ x^p while S⁰ = 0. The design states the splitting only in characteristic 0 and the analytic case.
2. **BMT14 Definition 3.2.3 misprint.** It prints ν_(ω,B)(F) < μ_(ω,B)(E/F); ν is meant (BMT14 line 417–419).
3. **KS08 uses Q_E for two different objects.** Proposition 7 (KS08 line 2060–2067) uses it for the quadratic summand of W_E. Definition 17 (line 3467) uses it for a representative of h(E).
4. **JOY07C ε̄ equation number.** ε̄ is (112) (JOY07C line 3102); (107) is δ̄_si (line 3070).
5. **JOY15 orientation torsor.** Q_(R,U,f,i) is JOY15 Definition 2.34 (line 959), not 2.31.
6. **KS11 critical CoHA.** It is §7.6 (KS11 line 3765), not §4.7, which is smooth algebras (line 1514).
7. **BUS19 Theorem 3.1.** The statement (BUS19 line 1388) has no chart property. The chart property is in the proof, §3.2.
8. **LW15 numbering.** LW15 has no Definitions 2.2 or 2.3: Definition 2.1 is at line 287, and 2.4 and 2.5 are at lines 389–399.

The triage supplier corrections were also applied:

- Determinants are AlgebraicVectorBundles §§3.1–3.2.
- Verdier quotients are EnhancedDerivedSheaves E5:presentability.3.
- K3Surfaces has no Mukai vectors.
- CharacteristicClasses C3.4 is not the Chern character (C6.2 is).
- QuiverRepresentations and GrothendieckEulerForms are now cited by section.

## Notions moved down

None. Every notion is either stated here or imported from a roadmap that precedes this one.

## Proposed Part IIs

None. If the reviewer finds 39 targets too many for one roadmap, Layers 9–11 split cleanly into a
Part II: they use Layers 4–6, and Layers 0–8 do not use them.

## Gaps (planned supplier additions)

| Slug | Supplier and layer | Needed by | Evidence it is unowned |
|---|---|---|---|
| segre-class-of-cone | SchemeAndStackFoundations, Layer 5: intersection theory and Riemann–Roch | 0.2 | SchemeAndStackFoundations defines Segre classes of vector bundles only (its Chern-class section). No README on main defines s(C) of a cone. |
| good-moduli-space | SchemeAndStackFoundations, Layer 1: descent, algebraic spaces and stacks | 5.4, 7.1, 8.2 | "good moduli space" occurs on main only in a proof sketch of AlgebraicModuliForArithmeticGeometry and in reference lists. |
| analytic-constructible-complexes | MixedHodgeModulesAndIrregularHodgeTheory, Layer 1 | 3.1, 3.3 (and 2.5 analytic) | MixedHodgeModules §1.2 is stated for separated complex varieties only. |
| betti-descent-smooth-surjections | EtaleHomotopyTypes, Layer 5 | 4.5 | §5.3a covers smooth surjections of smooth quasi-projective varieties only. |
| flat-pullback-borel-moore | MixedHodgeModulesAndIrregularHodgeTheory, Layer 1 | 11.3 | Borel–Moore homology on main is supplied with proper pushforward and open restriction only (AffineMorseLefschetz A4.0). No roadmap has flat pullback on BM homology. |

ALP13 is cited in the contract for `gap:good-moduli-space`:

- Definition 4.1 is on p. 2362.
- Remark 4.2 says tame coarse spaces are good moduli spaces.
- Examples 8.2 and 8.4 are on p. 2380. 8.2 gives [𝔸¹/𝔾_m] → Spec k, and 8.4 shows [ℙ¹/𝔾_m] is not one.

## Suppliers on open pull requests

Two suppliers are open pull requests that add new roadmap folders:

- **QuasicoherentSheavesOnPrestacks**: §§1.1, 1.2, 1.4 and 2.1, used by 4.1 and 4.5.
- **MinimalModelProgramDictionary**: §7.3, used only by the agreement Check of 5.1.

Both must merge before this roadmap. The direction check placed this roadmap after
MinimalModelProgramDictionary.

## Sources not readable

None. All 39 manifest entries are certified, and every locator in the README was read in the
recorded version.

## Gate output

Direction check (`gate --candidate … --only DonaldsonThomasTheoryDictionary`) on the final README:

```text
candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
depcheck: 36 roadmaps, 150 edges, 0 problem(s)
```

This output has no UPWARD or CYCLE line. The README declares 31 supplier roadmaps. None of them is
on the list of roadmaps never to cite.

Full gate on a scratch copy (the design README, a placeholder `Suggested.lean` and a
`metadata.toml`):

```text
gate DonaldsonThomasTheoryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: DonaldsonThomasTheoryDictionary (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures are expected for a scratch copy at the design stage. The roadmap is not yet in the
merge order, and the copy is not a git checkout.
