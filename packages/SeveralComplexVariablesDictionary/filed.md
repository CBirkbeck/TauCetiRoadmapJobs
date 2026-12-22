# Filed text of SeveralComplexVariablesDictionary

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-SeveralComplexVariablesDictionary (board issue #41464)

Read from the text of board issue #41464 as it stands.

### Statement or topic

> This is a DICTIONARY roadmap. It states definitions, each in the generality the research papers that use it need, and with each definition the few basic facts and examples that test that the formal definition is the intended one. It states nothing else: no theorem of a paper, no classification, nothing whose proof is a research result. A later roadmap on the same subject cites these sections for its definitions.
>
> Scope. Microdifferential operators and microlocal modules on complex manifolds (the projectivized cotangent bundle, formal and analytic microdifferential and WKB operators, microdifferential algebroids, regular holonomic and simple modules, de Rham microlocalization along a Legendrian); holomorphic flexibility (complete holomorphic vector fields, the density property, dominating sprays and elliptic manifolds, Oka manifolds and Oka submersions, non-autonomous basins of attraction); bounded domains in ℂⁿ (the Kobayashi pseudodistance, bounded symmetric domains and tube type, Shilov boundaries, the complex tangent space and Kohn finite type); and isolated hypersurface singularities with their Milnor fibres and fibrations, links, embedded topological type and the geometric genus of normal surface singularities. Quantized contact transformations, the structure of regular holonomic modules and microlocal Riemann–Hilbert, the Andersén–Lempert theorem and the Oka principles, the classification of bounded symmetric domains with the theorems of Catlin and D'Angelo, and Milnor's fibration and bouquet theorems are left out. Algebraic D-modules stay in SpringerResolutionAndCharacteristicCycles, microsupport in WrappedFukayaCategories, Stein theory in RealAnalyticGeometry and SteinFunctionAlgebras, Bergman kernels in SingularHermitianMetricsAndL2Methods, the ball in BallQuotientsAndComplexHyperbolicLattices, Hermitian symmetric domains of Shimura data in ShimuraVarieties and algebraic nearby cycles in LefschetzPencilsAndVanishingCycles.
>
> Builds on (cite by section, do not restate): SpringerResolutionAndCharacteristicCycles Layers 8–9 (D-modules, good filtrations, characteristic varieties); MixedHodgeModulesAndIrregularHodgeTheory §4.2 (Kashiwara–Malgrange filtration); ComplexManifolds Milestone 7 (holomorphic cotangent and canonical bundles); SymplecticGeometry/ContactGeometry and SymplecticGeometry/CotangentLagrangian (contact forms, Legendrians, Liouville form); SchemeAndStackFoundations §5.4 (projective bundles); ComplexComparisonPartII C0 (coherent analytic sheaves); SymplecticGeometry/ContactGeometry §4.1 (symplectization, with its holomorphic case); ComplexKahlerGeometry (complex manifolds, holomorphic bundles and sheaves); Hyperfunctions Layer 3a (conic sheaves on cotangent bundles); SpringerResolutionAndCharacteristicCycles Layer 8 (differential operators and good filtrations); EnhancedDerivedSheaves (stacks of categories); ComplexComparisonPartII (reduced complex spaces; its new units Holomorphic submersion and Holomorphic vector field); ComplexManifolds Milestone 7 (holomorphic vector bundles); RealAnalyticGeometry R3 (Stein manifolds, Oka–Weil approximation); SteinFunctionAlgebras; ComplexKahlerGeometry K1; Mathlib: local flows of ODEs, compact-open topology, Lie groups; ComplexKahlerGeometry K1 (complex structures, holomorphic maps); Completed/ConformalMapping Layer 2 (Poincaré distance, Schwarz–Pick); BallQuotientsAndComplexHyperbolicLattices Layers 1–2 (the ball); RealSemisimpleLieGroups (Riemannian symmetric spaces); DifferentialGeometry (distributions, Lie brackets); Mathlib: maximum modulus principle, convex cones; ComplexKahlerGeometry K3 (analytic germs, singular loci, local parametrization); ComplexComparisonPartII C-1, C0–C1 (complex analytic spaces, coherent sheaves); ResolutionOfSingularitiesCharacteristicZero (resolutions); SymplecticGeometry/ContactGeometry (contact structures); AffineMorseLefschetz (complex Morse theory); AlgebraicTopologyPartII Layer 4 (Milnor numbers of tame polynomials); LefschetzPencilsAndVanishingCycles §0.5 (algebraic Milnor fibres); AlgebraicTopology (Euler characteristic of finite CW complexes); Mathlib: fibre bundles.
>
> Definitions, in order of construction. "papers" is the number of recent research papers that need the definition to state their main theorems. Each entry gives what is to be defined and the checks to state with it; a check is a sanity check (a computed value, a degenerate case, agreement with a familiar notion, a non-example), and a check that turns out false or empty is dropped, not kept for a count.
>
> Layer 1: Microdifferential operators, quantized contact manifolds and microlocal modules
> - Projectivized cotangent bundle (papers 1). For a complex manifold X of dimension n, P*X = (T*X ∖ 0_X)/ℂ^× is the bundle of lines of nonzero covectors (the projectivization of T*X in the lines convention), a holomorphic ℙ^{n−1}-bundle over X; the tautological 1-form descends to an O(1)-valued holomorphic contact form, making P*X a complex contact manifold of dimension 2n − 1 with symplectization T*X ∖ 0_X, and J¹X = T*X × ℂ with dt − λ embeds as an open contact submanifold of P*(X × ℂ).
>   Check 1. For X = ℂ² with covectors ξ dx + η dy, the chart η = 1, ξ = −p of P*X has coordinates (x, y, p) and contact form dy − p dx.
>   Check 2. The contact condition α ∧ (dα)^{n−1} ≠ 0 holds in such charts: (dy − p dx) ∧ (dx ∧ dp) ≠ 0 for n = 2.
>   Check 3. For a smooth complex variety X, the analytification of SchemeAndStackFoundations §5.4's projective bundle of lines in T*X (Proj of Sym TX) is P*X.
>   Needs: ComplexManifolds 7.5 (holomorphic cotangent bundle); SymplecticGeometry/ContactGeometry 5.3 (one-jet spaces, Legendrians); SchemeAndStackFoundations §5.4.
> - Formal microdifferential operator (papers 1). On P*X (equivalently as conic sheaves on T*X ∖ 0), Ê_X(m) is the sheaf of formal total symbols P = Σ_{j≤m} p_j(x, ξ), p_j holomorphic and homogeneous of degree j in ξ, with arbitrarily many negative-degree terms and no growth condition; Ê_X = ∪_m Ê_X(m) is a sheaf of ℂ-algebras under the Leibniz product P∘Q = Σ_α (1/α!) ∂_ξ^αP ∂_x^αQ (finite in each degree), filtered by order, with gr Ê_X the sheaf of homogeneous holomorphic functions, π⁻¹D_X ⊂ Ê_X and Ê_X(0) the operators of order at most 0.
>   Check 1. On X = ℂ, ∂_x has the inverse ∂_x⁻¹ with symbol ξ⁻¹: ξ∘ξ⁻¹ = 1, since the higher Leibniz terms differentiate constants in x.
>   Check 2. [∂_x, x] = 1 in Ê_ℂ by the Leibniz rule, recovering the Weyl relation of D_ℂ.
>   Check 3. Principal symbols multiply, σ_{m+m′}(P∘Q) = σ_m(P)σ_{m′}(Q), and σ_{m+m′−1}([P, Q]) is the Poisson bracket of the principal symbols.
>   Needs: Projectivized cotangent bundle; SpringerResolutionAndCharacteristicCycles §8.1 (differential operators).
> - Microdifferential operator (papers 1). E_X ⊂ Ê_X is the subsheaf of formal microdifferential operators Σ_{j≤m} p_j satisfying the growth condition: for every compact set K there is C_K > 0 with sup_K |p_{−j}| ≤ C_K^{j+1} j! for all j ≥ 0 (Sato–Kawai–Kashiwara); it is a filtered subsheaf of rings containing π⁻¹D_X, and Ê_X is its formal completion in negative order.
>   Check 1. Differential operators, which have finitely many terms, and ∂_x⁻¹ on ℂ lie in E_X.
>   Check 2. Σ_j (j!)² ξ^{−j} lies in Ê_ℂ but not in E_ℂ, since (j!)² is not bounded by C^{j+1} j!.
>   Check 3. The operators of order at most 0 form a subring E_X(0) = E_X ∩ Ê_X(0).
>   Needs: Formal microdifferential operator.
> - Microdifferential algebroid (papers 1). On a complex contact manifold Y, Kashiwara's microdifferential algebroid E_Y (and its formal version Ê_Y) is a ℂ-algebroid stack (a stack of ℂ-linear categories locally equivalent to one-object categories) locally equivalent, through local contact embeddings U ↪ P*X, to the sheaf of microdifferential operators twisted by K_X^{1/2}, with transition data quantized contact transformations (filtered algebra isomorphisms lifting the contact map on principal symbols and commuting with the canonical anti-involution) and inner conjugations on triple overlaps; its existence and uniqueness up to equivalence are Kashiwara's theorem, stated as a target.
>   Check 1. For Y = P*X it is equivalent to the algebroid of the half-twisted sheaf of microdifferential operators itself, no gluing being needed.
>   Check 2. The anti-involution reverses products, (P∘Q)* = Q*∘P*, and on X = ℂ sends ∂_x to −∂_x and x to x.
>   Check 3. The principal-symbol functor identifies the graded algebroid with the sheaves of homogeneous functions on the symplectization, independently of the local embeddings.
>   Needs: Microdifferential operator; Formal microdifferential operator; Projectivized cotangent bundle.
> - Regular holonomic microdifferential module (papers 1). A coherent module M over E_X (or Ê_X) on an open subset of P*X is holonomic if its support is a Legendrian analytic subvariety Λ (of dimension dim X − 1, tangent to the contact distribution at its smooth points), and regular holonomic if locally it is generated by a coherent E_X(0)-submodule M₀ stable under every operator of order at most 1 whose principal symbol vanishes on Λ (Kashiwara–Kawai); both notions are invariant under quantized contact transformations and so make sense over E_Y and Ê_Y on a contact manifold.
>   Check 1. On X = ℂ, M = E/E·x (the microlocalization of δ₀) is supported on Λ = {x = 0} and regular holonomic with M₀ = E(0)·u, u the class of 1.
>   Check 2. On X = ℂ, E/E(x∂_x − λ) is regular holonomic along {x = 0}: x∂_x has order 1 with principal symbol xξ vanishing on Λ and preserves E(0)·u.
>   Needs: Microdifferential operator; Formal microdifferential operator; Microdifferential algebroid; ComplexComparisonPartII C0 (coherent sheaves).
> - de Rham microlocalization along a Legendrian (papers 1). For a smooth Legendrian Λ ⊂ P*X with homogeneous lift γ : Λ̃ → Λ (the conic Lagrangian in T*X ∖ 0) and a coherent Ê_X-module M regular along Λ, take the associated graded gr_Λ M of its canonical V-filtration along Λ (a gr_Λ Ê_X-module) and set μ_Λ^{dR}M = D_{Λ̃}^{K^{1/2}} ⊗_{γ⁻¹gr_Λ Ê_X} γ⁻¹gr_Λ M, where K_{Λ̃|X} = K_{Λ̃} ⊗ π*K_X⁻¹ and D_{Λ̃}^{K^{1/2}} is the sheaf of differential operators on Λ̃ twisted by K_{Λ̃|X}^{1/2}; for half-twisted modules it globalizes to a D_{Λ̃}^{half}-module, lisse when M is regular along Λ.
>   Check 1. For X = ℂⁿ and Λ = P*_0X ≅ ℙ^{n−1}, Λ̃ = T*_0X ∖ 0 ≅ ℂⁿ ∖ 0 and K_{Λ̃|X} = K_{Λ̃} ⊗ π*K_X⁻¹ is trivialized by dξ₁∧⋯∧dξ_n ⊗ (dx₁∧⋯∧dx_n)⁻¹, which has weight n under ξ ↦ cξ; so a square root exists as a line bundle but has ℂ^×-weight n/2, half-integral for odd n.
>   Needs: Regular holonomic microdifferential module; Formal microdifferential operator; MixedHodgeModulesAndIrregularHodgeTheory §4.2 (Kashiwara–Malgrange filtration); SymplecticGeometry/CotangentLagrangian (conic Lagrangians).
> - Simple microdifferential module (papers 1). A coherent E_X- or Ê_X-module M supported on a smooth Legendrian Λ is simple along Λ if it is locally generated by a section u whose annihilator ideal has principal symbols generating the reduced ideal of Λ; equivalently M is regular along Λ and μ_Λ^{dR}M has rank one. Its order along Λ is the class modulo ℤ of the eigenvalue of an Euler-type operator on a simple generator.
>   Check 1. E/E·x on X = ℂ is simple along the conormal of 0, with simple generator the class of 1: the symbol x generates the ideal of Λ.
>   Check 2. E/E·x² is not simple: it has the proper submodule generated by x·u, length two, and μ^{dR} of rank two.
>   Needs: Regular holonomic microdifferential module; de Rham microlocalization along a Legendrian.
> - WKB-differential operator (papers 1). For a complex manifold X, let Ê_{X×ℂ} be the sheaf of formal microdifferential operators on P*(X × ℂ) and J¹X = T*X × ℂ ⊂ P*(X × ℂ) the open set where the covector dual to t is nonzero; Ŵ_{T*X} is the push-forward along J¹X → T*X of the sections of Ê_{X×ℂ} over J¹X that commute with ∂_t, with ℏ = ∂_t⁻¹. It is a filtered ℂ((ℏ))-algebra whose order-zero lattice Ŵ(0) satisfies Ŵ(0)/ℏŴ(0) ≅ O_{T*X}; on a holomorphic symplectic manifold these local algebras glue to a ℂ((ℏ))-algebroid, and the half-twisted version has an anti-involution sending ℏ to −ℏ.
>   Check 1. On X = ℂ, x and ℏ∂_x lie in Ŵ(0) with [ℏ∂_x, x] = ℏ, and their symbols are the coordinates of T*ℂ.
>   Check 2. ℏ = ∂_t⁻¹ commutes with ∂_t and has order −1, so multiplication by ℏ maps Ŵ(k) into Ŵ(k − 1).
>   Check 3. The principal symbol of an order-zero operator is homogeneous of degree 0 on J¹X, hence a holomorphic function on T*X.
>   Needs: SymplecticGeometry/ContactGeometry §4.1 (symplectization, holomorphic case); ComplexKahlerGeometry §4.1 (holomorphic bundles and sheaves); SpringerResolutionAndCharacteristicCycles §8.1–§8.3 (differential operators and filtrations).
>
> Layer 2: Oka manifolds, holomorphic sprays, the density property and non-autonomous basins
> - Complete holomorphic vector field (papers 1). A holomorphic vector field V on a complex manifold or reduced complex space Y is ℂ-complete if it has a global holomorphic flow Φ : ℂ × Y → Y with Φ(0, y) = y, Φ(s + t, y) = Φ(s, Φ(t, y)) and ∂_tΦ(t, y) = V(Φ(t, y)); equivalently V is the generator of a holomorphic action of (ℂ, +) on Y by automorphisms.
>   Check 1. On ℂⁿ the linear field z ↦ Az is complete with flow e^{tA}z, and a shear f(z₂)∂/∂z₁ on ℂ² is complete with flow (z₁ + t f(z₂), z₂).
>   Check 2. z²∂/∂z on ℂ is not complete: its flow z/(1 − tz) is undefined at t = 1/z.
>   Check 3. On a compact complex manifold every holomorphic vector field is complete, the local flow extending by compactness.
>   Needs: Holomorphic vector field; Mathlib: local flows and integral curves of vector fields.
> - Density property (papers 1). A complex manifold Y has the density property if the Lie subalgebra generated by the ℂ-complete holomorphic vector fields is dense, in the compact-open topology, in the Lie algebra of all holomorphic vector fields on Y; for a holomorphic submersion π : Y → B, Y has the fibred density property (over B, or locally over B) if the same holds for vertical fields, those annihilating π^*O_B, the absolute notion being the case of a point base. The volume density property is a separate variant, not defined here.
>   Check 1. A compact complex manifold has the density property trivially, all its holomorphic vector fields being complete.
>   Check 2. ℂ does not have it: the flow maps of a complete field are automorphisms of ℂ, hence affine, so the complete fields are (az + b)∂/∂z and span a closed two-dimensional Lie algebra.
>   Check 3. For B a point the fibred density property of Y → B is the density property of Y.
>   Needs: Complete holomorphic vector field; Holomorphic vector field; Holomorphic submersion.
> - Dominating spray (papers 1). A holomorphic spray on a complex manifold Y is a holomorphic vector bundle p : E → Y of finite rank with a holomorphic map s : E → Y such that s(0_y) = y for every y; it is dominating if for every y the differential at 0_y of s restricted to the fibre E_y maps E_y onto T_yY.
>   Check 1. On ℂⁿ, E = ℂⁿ × ℂⁿ with s(z, v) = z + v is a dominating spray.
>   Check 2. On a complex Lie group G, E = G × 𝔤 with s(g, v) = exp(v)g is dominating, since the differential of exp at 0 is the identity.
>   Check 3. E = Y × {0} with s the projection is a spray, dominating only when dim Y = 0.
>   Needs: ComplexManifolds 7.1 (holomorphic vector bundles); Mathlib: Lie groups and the exponential map.
> - Elliptic manifold (papers 1). A complex manifold Y is (Gromov) elliptic if it admits a dominating holomorphic spray defined on some holomorphic vector bundle of finite rank over Y; Y is nonelliptic when no such bundle and spray exist.
>   Check 1. ℂⁿ and every complex Lie group are elliptic, by the sprays of the previous unit.
>   Check 2. Ellipticity is invariant under biholomorphisms, and a product of two elliptic manifolds is elliptic (product spray on E₁ ⊞ E₂).
>   Check 3. A bounded domain D ⊂ ℂⁿ of positive dimension is not elliptic: for any spray, v ↦ s(v) on a fibre E_y ≅ ℂ^r is a bounded entire map, hence constant, so its differential at 0_y vanishes.
>   Needs: Dominating spray.
> - Oka manifold (papers 1). A complex manifold Y is an Oka manifold if it has the convex approximation property: for every m ≥ 1, every compact convex K ⊂ ℂ^m and every holomorphic map from a neighbourhood of K to Y, there are holomorphic maps ℂ^m → Y converging to it uniformly on K (for a metric inducing the topology of Y).
>   Check 1. ℂⁿ is Oka: a holomorphic map near a compact convex K is a uniform limit on K of polynomial maps (Oka–Weil, compact convex sets being polynomially convex).
>   Check 2. The unit disc is not Oka: entire maps ℂ → Δ are constant (Liouville), so the inclusion of a neighbourhood of the closed disc of radius 1/2 is not a uniform limit of entire maps into Δ.
>   Check 3. A holomorphic retract of an Oka manifold is Oka: compose the approximating maps with the retraction.
>   Needs: RealAnalyticGeometry R3.1 (Oka–Weil approximation).
> - Oka property of a holomorphic submersion (papers 1). A holomorphic submersion π : Y → B of reduced complex spaces has the Oka property, in the lifting–approximation form, if for every bounded convex domain Ω ⊂ ℂ^m, every compact convex K ⊂ Ω × ℂⁿ, every holomorphic F : Ω → B and every continuous f : Ω × ℂⁿ → Y holomorphic near K with π ∘ f(z, w) = F(z), f is a uniform limit on K of holomorphic f̃ : Ω × ℂⁿ → Y with π ∘ f̃(z, w) = F(z). An Oka map additionally requires π to be a Serre fibration, which is not imposed here.
>   Check 1. The identity B → B has it: the lifts are f = F ∘ pr, already holomorphic.
>   Check 2. A trivial projection ℂ^k × B → B has it: approximate the ℂ^k-component of a lift by polynomials on the convex set K (Oka–Weil).
>   Needs: Holomorphic submersion; Oka manifold.
> - Non-autonomous basin of attraction (papers 1). For a sequence (f_n)_{n≥1} of holomorphic automorphisms of ℂ^k (more generally of self-maps of a space) fixing a point p, its non-autonomous basin of attraction is {z : f_n ∘ f_{n−1} ∘ ⋯ ∘ f_1(z) → p as n → ∞}, f_1 being applied first.
>   Check 1. For a constant sequence f_n = f with p an attracting fixed point it is the basin of attraction of f; for f(z) = z/2 it is all of ℂ^k.
>   Check 2. For f_n = id it is {p}.
>   Check 3. The basin of (f_n) is f_1⁻¹ of the basin of the shifted sequence (f_{n+1}).
>   Needs: Mathlib: Filter.Tendsto, iterated composition.
> - Uniformly attracting sequence of automorphisms (papers 1). A sequence (f_n)_{n≥1} of holomorphic automorphisms of ℂ^k fixing 0 is uniformly attracting if there are r > 0 and 0 < A < B < 1 with A‖z‖ ≤ ‖f_n(z)‖ ≤ B‖z‖ for all n ≥ 1 and all ‖z‖ < r; its non-autonomous basin is then called a uniform non-autonomous basin.
>   Check 1. A constant sequence f_n(z) = Lz with L linear and all singular values in [A, B] ⊂ (0, 1) is uniformly attracting.
>   Check 2. f_n(z) = (1 − 1/(n + 1))z is not uniformly attracting (no B < 1 works for all n), although its basin is ℂ^k since ∏_{j≤N} j/(j + 1) = 1/(N + 1) → 0.
>   Check 3. A uniform basin contains B(0, r) and is the increasing union of the sets (f_n ∘ ⋯ ∘ f_1)⁻¹(B(0, r)), hence open and connected.
>   Needs: Non-autonomous basin of attraction.
>
> Layer 3: Bounded domains: symmetric domains, Shilov boundaries, the Kobayashi distance and boundary type
> - Kobayashi pseudodistance (papers 1). On a complex manifold X the Kobayashi pseudodistance d_X(x, y) is the infimum of Σ ρ(a_i, b_i) over chains of holomorphic discs f_i : Δ → X with f_1(a_1) = x, f_i(b_i) = f_{i+1}(a_{i+1}) and f_k(b_k) = y, ρ the Poincaré distance of the unit disc; it is the largest pseudodistance for which every holomorphic map (Δ, ρ) → X is distance-decreasing, and X is Kobayashi hyperbolic when d_X is a distance.
>   Check 1. d_Δ = ρ by Schwarz–Pick, and d_ℂ ≡ 0 (rescaled discs), so ℂ is not hyperbolic.
>   Check 2. Holomorphic maps f : X → Y satisfy d_Y(f(x), f(y)) ≤ d_X(x, y); biholomorphisms are isometries.
>   Check 3. On the bidisc, d = max(ρ(z₁, w₁), ρ(z₂, w₂)): ≥ by the two projections, ≤ by one disc ζ ↦ (ζ, φ(ζ)) with φ : Δ → Δ interpolating the second coordinates (two-point Schwarz–Pick).
>   Needs: Completed/ConformalMapping Layer 2 (Poincaré distance, Schwarz–Pick); ComplexKahlerGeometry K1.
> - Bounded symmetric domain (papers 1). A bounded symmetric domain is a bounded connected open set D in a finite-dimensional complex vector space such that every a ∈ D is an isolated fixed point of an involutive biholomorphism s_a of D; finite products of bounded symmetric domains are bounded symmetric, and the zero-dimensional domain is allowed as a trivial factor.
>   Check 1. The unit disc (s_0(z) = −z, conjugated by Möbius maps) and the unit ball of ℂⁿ are bounded symmetric.
>   Check 2. The polydisc Δⁿ is bounded symmetric with s_a = (s_{a_1}, …, s_{a_n}).
>   Check 3. The type-I domain D_{p,q} = {Z ∈ M_{p×q}(ℂ) : 1 − ZZ* > 0} is bounded symmetric, with symmetry Z ↦ −Z at 0 transported by its automorphisms.
>   Needs: ComplexKahlerGeometry K1 (biholomorphisms); BallQuotientsAndComplexHyperbolicLattices §2.1.
> - Irreducible bounded symmetric domain (papers 1). A bounded symmetric domain of positive dimension is irreducible if it is not biholomorphic to a product of two bounded symmetric domains of positive dimension, and reducible otherwise.
>   Check 1. The unit disc is irreducible, having dimension one.
>   Check 2. The bidisc Δ × Δ is reducible.
>   Check 3. The ball 𝔹² is irreducible: it is not biholomorphic to Δ × Δ, their isotropy groups at a point (U(2), versus a torus extended by the swap) not being isomorphic (Poincaré).
>   Needs: Bounded symmetric domain.
> - Hermitian symmetric domain of tube type (papers 1). A bounded (equivalently Hermitian) symmetric domain is of tube type if it is biholomorphic to a tube domain V + iC ⊂ V ⊗_ℝ ℂ over a finite-dimensional real vector space V and an open convex cone C ⊂ V containing no affine line; tube domains over arbitrary such cones need not be symmetric.
>   Check 1. The disc is of tube type: the Cayley transform maps it onto ℝ + i(0, ∞).
>   Check 2. D_{n,n} is of tube type: Z ↦ i(1 + Z)(1 − Z)⁻¹ maps it onto the tube over the cone of positive definite Hermitian n × n matrices.
>   Check 3. Products of tube-type domains are of tube type (V₁ ⊕ V₂, C₁ × C₂), so the polydisc is.
>   Needs: Bounded symmetric domain; Mathlib: convex cones.
> - Shilov boundary (papers 1). For a bounded domain D ⊂ ℂⁿ and the uniform algebra A(D) of functions continuous on D̄ and holomorphic on D, a closed boundary is a closed S ⊂ D̄ on which every f ∈ A(D) attains max|f|; the Shilov boundary is the smallest closed boundary, the intersection of all closed boundaries, which is itself one by Shilov's theorem and lies in ∂D.
>   Check 1. For the polydisc Δⁿ it is the torus Tⁿ: Tⁿ is a boundary by the one-variable maximum principle in each variable, and each a ∈ Tⁿ is a peak point of ∏_j (1 + ā_j z_j)/2.
>   Check 2. For the unit ball it is the whole sphere: each p ∈ S^{2n−1} is a peak point of (1 + ⟨z, p⟩)/2.
>   Check 3. A biholomorphism of D extending to a homeomorphism of D̄ maps the Shilov boundary onto the Shilov boundary.
>   Needs: Mathlib: maximum modulus principle, uniform algebras of continuous functions; BanachAlgebras (Shilov boundary of a commutative Banach algebra).
> - Complex tangent space (papers 1). For a real C¹ hypersurface X ⊂ ℂⁿ with local defining function ρ (dρ ≠ 0 on X), the complex tangent space at x is H_xX = T_xX ∩ J(T_xX), the largest complex subspace of T_xX, of real dimension 2n − 2; its (1,0) part is T^{1,0}_xX = {v ∈ ℂⁿ : Σ_j ∂ρ/∂z_j(x) v_j = 0}, its complexification is T^{1,0}_xX ⊕ T^{0,1}_xX, and x ↦ H_xX is the Levi (CR) distribution HX.
>   Check 1. For S³ ⊂ ℂ² at (1, 0), ρ = |z₁|² + |z₂|² − 1 gives T^{1,0} = {v : v₁ = 0}.
>   Check 2. T^{1,0}_xX does not depend on ρ: another defining function hρ, h > 0, has ∂(hρ) = h∂ρ on X.
>   Check 3. A biholomorphism F with F(X) = X′ maps H_xX onto H_{F(x)}X′, since dF is complex linear.
>   Needs: ComplexKahlerGeometry 1.3 (eigenbundles of the complexified tangent bundle); DifferentialGeometry (submanifolds, distributions).
> - Kohn finite type (papers 1). For a smooth real hypersurface X ⊂ ℂⁿ, n ≥ 2, such as the boundary of a smooth domain, the Kohn (commutator) type at x is the least r such that smooth sections of T^{1,0}X ⊕ T^{0,1}X and their iterated Lie brackets of length at most r span ℂ ⊗ T_xX, and ∞ if there is none; x is of finite type when r is finite, and a domain is of finite type when the maximum over its boundary is finite.
>   Check 1. Strongly pseudoconvex points, such as every point of S³, have type 2: [L, L̄] has a nonzero component transverse to HX.
>   Check 2. For X = {Re z₂ + |z₁|^{2k} = 0} the point 0 has type 2k.
>   Check 3. The Levi-flat hypersurface {Im z₂ = 0} has infinite type everywhere: T^{1,0}X is spanned by ∂/∂z₁ and all brackets vanish.
>   Needs: Complex tangent space; DifferentialGeometry (Lie bracket of vector fields).
>
> Layer 4: Isolated hypersurface singularities, Milnor fibrations and links
> - Isolated hypersurface singularity (papers 1). For a holomorphic germ f : (ℂ^{n+1}, 0) → (ℂ, 0) with f(0) = 0, df(0) = 0 and df ≠ 0 on a punctured neighbourhood of 0, the germ at 0 of V = f⁻¹(0) is an isolated hypersurface singularity: an n-dimensional analytic germ that is smooth away from 0.
>   Check 1. f = z₀² + ⋯ + z_n² (the A₁ singularity) and the cusp f = x² + y³ have isolated critical points at 0.
>   Check 2. f = x²y does not: df = (2xy, x²) vanishes along the y-axis.
>   Check 3. Multiplying f by a unit or composing with a biholomorphism of (ℂ^{n+1}, 0) preserves the property.
>   Needs: ComplexKahlerGeometry §3.4 (analytic germs, singular loci).
> - Link of an isolated singularity (papers 1). For a complex analytic germ (V, 0) ⊂ (ℂ^N, 0) of pure dimension n with at most an isolated singular point at 0, the link is L = V ∩ S_ε for small ε > 0, a closed smooth (2n − 1)-manifold oriented as the boundary of V ∩ B_ε, carrying the contact structure ξ = TL ∩ i·TL of complex tangencies; the independence of the oriented diffeomorphism type and of the contactomorphism type of (L, ξ) from ε and the embedding (Milnor, Varchenko) are theorems stated as targets.
>   Check 1. At a smooth point (V = ℂⁿ) the link is the standard contact sphere S^{2n−1}.
>   Check 2. For x² + y³ = 0 the link is the (2,3) torus knot: with the parametrization (t³, −t²), L = {(r³e^{3iθ}, −r²e^{2iθ})} for the r with r⁶ + r⁴ = ε².
>   Check 3. For x² + y² + z² = 0 the link {a + ib : |a| = |b| = 1/√2, a ⊥ b} is the unit tangent bundle of S², i.e. ℝP³.
>   Needs: ComplexComparisonPartII C-1.1 (complex analytic germs); SymplecticGeometry/ContactGeometry (contact structures); DifferentialGeometry (transversality, submanifolds).
> - Milnor fiber (papers 1). For a holomorphic germ f at a point x of a complex manifold of dimension n + 1, the Milnor fibre is MF_x(f) = B_ε(x) ∩ f⁻¹(f(x) + δ) for 0 < |δ| ≪ ε ≪ 1 (balls in a chart); the independence of its diffeomorphism type from ε, δ and the chart, and its finite CW homotopy type, are Milnor's theorems stated as targets, so that χ(MF_x(f)) is defined.
>   Check 1. At a regular point (df(x) ≠ 0) the Milnor fibre is a ball, with χ = 1.
>   Check 2. For f(z) = z^k on ℂ it is k points, with χ = k.
>   Check 3. For f = z₀² + ⋯ + z_n² it is diffeomorphic to the open unit disc bundle of TSⁿ, with χ = 1 + (−1)ⁿ.
>   Needs: ComplexKahlerGeometry §3.4; AlgebraicTopology (Euler characteristic).
> - Milnor fibration (papers 1). For f : (ℂ^{n+1}, 0) → (ℂ, 0) with an isolated critical point and 0 < δ ≪ ε small, the restriction of f to B̄_ε ∩ f⁻¹(D_δ ∖ {0}) is a smooth locally trivial fibration over the punctured disc, canonically trivial near ∂B_ε, whose fibre F = f⁻¹(t) ∩ B̄_ε is the closed Milnor fibre, a compact 2n-manifold with boundary carrying the geometric monodromy; Milnor's equivalent form is f/|f| : S_ε ∖ f⁻¹(0) → S¹, and existence and independence of ε, δ are theorems stated as targets.
>   Check 1. For f(z) = z^k on ℂ it is the k-fold covering of the punctured disc, with monodromy a cyclic permutation of the k points.
>   Check 2. For f = x² + y² on ℂ² the fibre is an annulus: in the coordinates u = x + iy, v = x − iy it is {uv = t} ∩ B̄_ε.
>   Check 3. The interior of its fibre is the Milnor fibre MF_0(f) of the previous unit.
>   Needs: Isolated hypersurface singularity; Milnor fiber; Mathlib: fibre bundles (Bundle.Trivialization).
> - Embedded topological type (papers 1). Two germs of analytic subsets (V, 0), (W, 0) ⊂ (ℂⁿ, 0) have the same embedded topological type if a homeomorphism Φ between neighbourhoods of 0 in ℂⁿ with Φ(0) = 0 maps V onto W as germs; this is weaker than topological right-equivalence f = g ∘ Φ of defining functions.
>   Check 1. It is an equivalence relation, and biholomorphically equivalent germs have the same type.
>   Check 2. Any two smooth hypersurface germs have the same type, both being straightened to a hyperplane.
>   Check 3. The cusp x² + y³ = 0 and the node xy = 0 have different types: the link of the node has two components and that of the cusp one.
>   Needs: Link of an isolated singularity; ComplexKahlerGeometry §3.4.
> - Geometric genus of a normal surface singularity (papers 1). For a normal complex surface singularity (V, 0) and a resolution π : Ṽ → V of a sufficiently small Stein representative, the geometric genus is p_g = dim_ℂ (R¹π_*O_Ṽ)_0 = dim_ℂ H¹(Ṽ, O_Ṽ); its finiteness and independence of the representative and the resolution are theorems stated as targets, and the singularity is rational when p_g = 0.
>   Check 1. A smooth point has p_g = 0 (take π = id).
>   Check 2. The A₁ singularity x² + y² + z² = 0 has p_g = 0: one blow-up resolves it with exceptional curve E ≅ ℙ¹ of self-intersection −2, and H¹(Ṽ, O) = 0.
>   Check 3. The cone x³ + y³ + z³ = 0 has p_g = 1: blowing up the vertex gives an exceptional elliptic curve E, and H¹(Ṽ, O) ≅ H¹(E, O_E) ≅ ℂ.
>   Needs: ResolutionOfSingularitiesCharacteristicZero (resolutions); ComplexComparisonPartII C0–C1 (coherent analytic sheaves, higher direct images).
>
> Rules for this roadmap.
> - One place per notion: a notion that an existing roadmap or the library already defines is cited from there, with the section or declaration, and not defined again; where an existing section defines a narrower form, this roadmap states the general one and says so.
> - No gaps: if a definition here needs a notion that no roadmap and neither library states, the roadmap states that notion too, in a section of its own before the first use, with its own checks. Nothing is declared as missing.
> - Each definition is a numbered section with its own Needs line, so that a consumer can cite it alone.
> - Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short; a definition whose carriers are missing is a README target only.

### Why it matters for the library

> 9 research papers of the definitions census (872 papers of 2024 to 2026 in general and specialist journals) need these 29 definitions to state their main theorems, and no roadmap on main or in an open pull request states them (three independent readings of every roadmap). The most used: Isolated hypersurface singularity (1 papers), Link of an isolated singularity (1 papers), Projectivized cotangent bundle (1 papers), Formal microdifferential operator (1 papers), Microdifferential operator (1 papers), Microdifferential algebroid (1 papers).

### Known sources

> https://doi.org/10.1215/00127094-2025-0041 — Sam Gunningham, Pavel Safronov, DEFORMATION QUANTIZATION AND PERVERSE SHEAVES, Duke Mathematical Journal 175 (2026), no. 6: uses Projectivized cotangent bundle, Formal microdifferential operator, Microdifferential operator, Microdifferential algebroid, Regular holonomic microdifferential module, de Rham microlocalization along a Legendrian
> https://doi.org/10.4007/annals.2024.199.2.7 — Yuta Kusakabe, Oka properties of complements of holomorphically convex sets, Annals of Mathematics 199 (2024), no. 2: uses Complete holomorphic vector field, Density property, Dominating spray, Elliptic manifold, Oka manifold, Oka property of a holomorphic submersion
> https://doi.org/10.1215/00127094-2024-0060 — Sung-Yeon Kim, Rationality of proper holomorphic maps between bounded symmetric domains of type one, Duke Mathematical Journal 174 (2025), no. 8: uses Kobayashi pseudodistance, Bounded symmetric domain, Irreducible bounded symmetric domain, Shilov boundary
> https://doi.org/10.1215/00127094-2026-0006 — Hokuto Konno, Jianfeng Lin, Anubhav Mukherjee, Juan Muñoz-Echániz, On 4-dimensional Dehn twists and Milnor fibrations, Duke Mathematical Journal 175 (2026), no. 17: uses Isolated hypersurface singularity, Link of an isolated singularity, Milnor fibration, Geometric genus of a normal surface singularity
> https://doi.org/10.1007/s00222-024-01295-9 — Sayani Bera, Kaushal Verma, Uniform non-autonomous basins of attraction, Inventiones mathematicae 238 (2024), no. 3: uses Non-autonomous basin of attraction, Uniformly attracting sequence of automorphisms
> https://doi.org/10.1215/00127094-2024-0071 — Nikhil Savale, Ming Xiao, Kähler–Einstein Bergman metrics on pseudoconvex domains of dimension two, Duke Mathematical Journal 174 (2025), no. 9: uses Complex tangent space, Kohn finite type
> https://people.math.harvard.edu/~kisin/preprints.html — Benson Farb, Mark Kisin and Jesse Wolfson, Essential dimension via prismatic cohomology, Duke Mathematical Journal (2024): uses Hermitian symmetric domain of tube type
> https://doi.org/10.1215/00127094-2023-0050 — S. Feyzbakhsh, R. P. Thomas, Rank r DT theory from rank 0, Duke Mathematical Journal 173 (2024), no. 11: uses Milnor fiber
> https://doi.org/10.4007/annals.2024.200.1.4 — Javier Fernández de Bobadilla, Tomasz Pełka, Symplectic monodromy at radius zero and equimultiplicity of $\mu $-constant families, Annals of Mathematics 200 (2024), no. 1: uses Embedded topological type

### Suggested name

> SeveralComplexVariablesDictionary

### Licence class of the sources

> Unknown
