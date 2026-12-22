# Filed text of NonpositiveCurvatureAndDiscreteGroupsDictionary

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-NonpositiveCurvatureAndDiscreteGroupsDictionary (board issue #41465)

Read from the text of board issue #41465 as it stands.

### Statement or topic

> This is a DICTIONARY roadmap. It states definitions, each in the generality the research papers that use it need, and with each definition the few basic facts and examples that test that the formal definition is the intended one. It states nothing else: no theorem of a paper, no classification, nothing whose proof is a research result. A later roadmap on the same subject cites these sections for its definitions.
>
> Scope. Asymptotic and statistical invariants of discrete subgroups of semisimple Lie groups (critical exponents and ranks of parabolic points, proximal elements, Benoist's limit cone and Quint's growth indicator, invariant and stationary random subgroups, conjugate limits and confined subgroups); CAT(κ) spaces and the geometry at infinity of CAT(0) and CAT(−1) spaces (asymptotic rays, ideal boundaries, Busemann functions, convex hulls and cores, conformal densities and Bowen–Margulis–Sullivan measures); and Tits buildings as chamber complexes and as metric spaces (thickness and type functions, Euclidean Coxeter complexes, residues, strongly transitive actions, apartments and Weyl sectors, the Davis realization). The theorems of Patterson–Sullivan, Benoist, Quint, Stuck–Zimmer and Fraczyk–Gelander, the shadow lemma and the Hopf–Tsuji–Sullivan dichotomy, and the structure, rigidity and classification theorems for buildings are left out. Hyperbolic groups, limit sets and geometric finiteness stay in CoarseGeometryOfGroups, Anosov representations in HigherTeichmullerTheory, lattices in AdelicAlgebraicGroups, CAT(0) spaces in CATZeroSpaces and Bruhat–Tits buildings in ReductiveGroupsPartII.
>
> Builds on (cite by section, do not restate): RealSemisimpleLieGroups (§2.3–§2.4 with the Jordan projection planned after §2.4; §4.4 flag manifolds; §5.5's vector-valued distance as the Cartan projection; §5.6 quotients by discrete subgroups); AdelicAlgebraicGroups §3.4 (lattices in locally compact groups); CoarseGeometryOfGroups (proposed: limit sets and convergence actions); Mathlib: Haar measure, probability measures and their pushforwards, closed subgroups, summability; CoarseGeometryOfGroups (proposed; Gromov hyperbolic spaces, boundaries, conical limit points, geometrically finite actions); CATZeroSpaces (Busemann functions); HyperbolicDynamicsAndThermodynamicFormalism (§9.3 geodesic flows, §10.4 Bowen–Margulis measures of basic sets); RealSemisimpleLieGroups (rank-one symmetric spaces); KleinianGroups; Mathlib: measure theory, weak convergence of measures; CATZeroSpaces (CAT(0) spaces, geodesically convex sets); GeometricTopology 7.1 (hyperbolic space and its models); RealSemisimpleLieGroups Layer 5 (rank-one Riemannian symmetric spaces); FuchsianOrbifoldsPartII 0.2 (Nielsen cores of Fuchsian groups); CoarseGeometryOfGroups (proposed: Gromov hyperbolic spaces, convergence actions); Mathlib: geodesic metric spaces, isometries, compactifications; ReductiveGroupsPartII (RG2.1.4 affine Weyl group, RG2.2 Bruhat–Tits building: instances); ArithmeticKTheory (3.2: the Tits building of a vector space, an instance); DistanceRegularGraphsCodesAndPolygons (Conventions: thick generalized polygons, the rank-2 case); ReflectionInvariantTheory (finite reflection groups); RepresentationTheory/RootSystems (Weyl groups); CATZeroSpaces (geodesic segments and CAT(0) metrics); PolyhedralAndCubicalComplexes (proposed: complexes of simplices); Mathlib: Coxeter systems, simplicial complexes, metric spaces and affine isometries.
>
> Definitions, in order of construction. "papers" is the number of recent research papers that need the definition to state their main theorems. Each entry gives what is to be defined and the checks to state with it; a check is a sanity check (a computed value, a degenerate case, agreement with a familiar notion, a non-example), and a check that turns out false or empty is dropped, not kept for a count.
>
> Layer 1: Discrete subgroups of semisimple Lie groups: growth, limit cones and random subgroups
> - Critical exponent of a discrete group (papers 1). For a group Γ acting properly discontinuously by isometries on a proper metric space X (a rank one symmetric space in the applications) and o ∈ X, the Poincaré series is P_Γ(s,o) = Σ_{γ∈Γ} e^{−s·d(o,γo)}, and the critical exponent δ_Γ ∈ [0,∞] is the infimum of the s ≥ 0 at which it converges, equivalently limsup_{R→∞} R⁻¹ log #{γ : d(o,γo) ≤ R}; it does not depend on o.
>   Check 1. Finite groups have δ = 0, and so do ℤ acting on ℝ by translations and a cyclic group generated by a loxodromic isometry of ℍ², whose orbits grow linearly.
>   Check 2. The free group of rank two acting on its 4-regular Cayley tree has 4·3^{n−1} elements at distance n ≥ 1, so δ = log 3.
>   Check 3. Independence of o: d(o′,γo′) ≤ d(o,γo) + 2d(o,o′) gives P_Γ(s,o′) ≤ e^{2s·d(o,o′)} P_Γ(s,o).
>   Needs: RealSemisimpleLieGroups §5.6 (discrete subgroups acting on G/K); Mathlib: proper metric spaces, isometric actions, Summable, limsup.
> - Proximal element (papers 1). An element g ∈ GL_d(K), K a local field, with eigenvalue moduli |λ₁(g)| ≥ … ≥ |λ_d(g)| in an algebraic closure, is proximal if |λ₁(g)| > |λ₂(g)| (a unique, algebraically simple eigenvalue of maximal modulus) and i-proximal (1 ≤ i ≤ d−1) if |λ_i(g)| > |λ_{i+1}(g)|, equivalently if Λ^i g is proximal; a subgroup, or a representation through its image, is (i-)proximal if it contains an (i-)proximal element, and for a real reductive group the analogue for a parabolic subgroup P asks for an attracting fixed point on G/P.
>   Check 1. diag(2,1,1/2) ∈ SL₃(ℝ) is proximal and 2-proximal, diag(2,2,1/4) is 2-proximal but not proximal, and a rotation of ℝ² is not proximal.
>   Check 2. Λ²diag(2,2,1/4) has eigenvalues 4, 1/2, 1/2, hence is proximal, as the equivalence requires.
>   Check 3. For SL_d(ℝ), g is i-proximal iff the i-th coordinate of its Jordan projection exceeds the (i+1)-th; for diag(2,1), the line ℝe₁ attracts under gⁿ every line other than ℝe₂.
>   Needs: Jordan projection; RealSemisimpleLieGroups §4.4 (parabolic subgroups and G/P); Mathlib: eigenvalues, exterior powers, projective spaces.
> - Limit cone (papers 1). For a discrete subgroup Γ of a connected semisimple Lie group G with finite centre and Cartan projection μ(g) = d_𝔞(o, g·o) ∈ 𝔞̄⁺ (RealSemisimpleLieGroups §5.5), the limit cone L_Γ is the asymptotic cone of μ(Γ): the set of limits lim t_i μ(γ_i) with t_i → 0⁺ and γ_i ∈ Γ, a closed cone in 𝔞̄⁺.
>   Check 1. L_Γ = {0} for finite Γ, and in SL₂(ℝ), where 𝔞̄⁺ is a ray, L_Γ is that whole ray for every infinite discrete Γ.
>   Check 2. For Γ = ⟨diag(e,1,e⁻¹)⟩ ⊂ SL₃(ℝ), μ(γⁿ) = |n|(1,0,−1), so L_Γ is the ray through (1,0,−1).
>   Check 3. L_Γ is invariant under the opposition involution ι = −w₀, since μ(γ⁻¹) = ι(μ(γ)).
>   Needs: RealSemisimpleLieGroups §5.5 (vector-valued distance, the Cartan projection); Mathlib: limits along filters, closed cones.
> - Growth indicator function (papers 1). For a discrete subgroup Γ < G and a norm ‖·‖ on 𝔞, let τ_C be the abscissa of convergence of Σ_{γ∈Γ, μ(γ)∈C} e^{−s‖μ(γ)‖} for an open cone C ⊆ 𝔞; Quint's growth indicator is ψ_Γ(u) = ‖u‖·inf_{C∋u} τ_C (infimum over open cones containing u) with ψ_Γ(0) = 0, valued in [−∞,∞).
>   Check 1. ψ_Γ is positively homogeneous by construction, ψ_Γ(tu) = tψ_Γ(u) for t > 0, and ψ_Γ = −∞ off 0 for finite Γ.
>   Check 2. ψ_Γ = −∞ outside the limit cone: an open cone around u ∉ L_Γ whose closure meets L_Γ only at 0 contains finitely many μ(γ).
>   Needs: Limit cone; Critical exponent of a discrete group; RealSemisimpleLieGroups §5.5 (Cartan projection).
> - Invariant random subgroup (papers 1). For a locally compact group G, Sub(G) is the set of closed subgroups with the Chabauty topology (the Fell topology on closed subsets), a compact space on which G acts continuously by conjugation; an invariant random subgroup is a conjugation-invariant Borel probability measure on Sub(G), discrete if it gives full measure to the discrete subgroups.
>   Check 1. Dirac masses δ_N at closed normal subgroups N are invariant random subgroups, and for abelian G every Borel probability measure on Sub(G) is one.
>   Check 2. Sub(ℝ) = {0} ∪ {aℤ : a > 0} ∪ {ℝ} with aℤ → ℝ as a → 0 and aℤ → {0} as a → ∞, a compact interval.
>   Check 3. For a finite group the Chabauty topology is discrete and the invariant random subgroups are the probability measures on subgroups that are constant on conjugacy classes.
>   Needs: Mathlib: closed subgroups, Borel probability measures (ProbabilityMeasure), pushforward by conjugation; AdelicAlgebraicGroups §3.4 (lattices).
> - Lattice invariant random subgroup (papers 1). For a lattice Γ in a locally compact group H, its invariant random subgroup ν_Γ is the pushforward of the H-invariant probability measure on H/Γ under hΓ ↦ hΓh⁻¹ ∈ Sub(H); for H a closed subgroup of G (e.g. a normal semisimple factor) it is viewed as a law on Sub(G), invariant whenever the ambient conjugation preserves it.
>   Check 1. For Γ normal in H, e.g. ℤⁿ in ℝⁿ, ν_Γ = δ_Γ, and for the trivial factor H = {1} it is δ_{1}.
>   Check 2. ν_Γ is well defined and invariant: hΓh⁻¹ depends only on hΓ, and the measure on H/Γ is invariant under left translation.
>   Check 3. ν_{gΓg⁻¹} = ν_Γ for g ∈ H.
>   Needs: Invariant random subgroup; AdelicAlgebraicGroups §3.4 (lattices and the invariant measure on H/Γ); Mathlib: measures on quotients, Measure.map.
> - Discrete stationary random subgroup (papers 1). For a locally compact group G and a Borel probability measure μ on G, a μ-stationary random subgroup is a Borel probability measure ν on Sub(G) with ν = ∫_G g_*ν dμ(g) for the conjugation action, and it is discrete if it gives full measure to the discrete subgroups; invariance under every conjugation is not required.
>   Check 1. Every discrete invariant random subgroup is a discrete μ-stationary random subgroup for every μ.
>   Check 2. For μ = δ_g the stationary measures are those invariant under conjugation by g: in SL₂(ℝ) with g = diag(2,1/2), δ_{⟨g⟩} is a discrete δ_g-stationary random subgroup that is not invariant, ⟨g⟩ not being normal.
>   Check 3. The μ-stationary measures form a convex weak-* closed set, the fixed points of ν ↦ ∫ g_*ν dμ(g).
>   Needs: Invariant random subgroup; Mathlib: ProbabilityMeasure, pushforward and integrals of measures.
> - Conjugate limit of a subgroup (papers 1). A conjugate limit of a closed subgroup H of a locally compact group G is a member of the closure of {gHg⁻¹ : g ∈ G} in Sub(G) for the Chabauty topology; for second-countable G (e.g. a Lie group) it is a limit of a sequence of conjugates, and it is called discrete when the limit subgroup is discrete.
>   Check 1. In the affine group of ℝ the conjugates of ℤ (integer translations) by the dilations x ↦ tx are tℤ, whose conjugate limits are ℝ (t → 0) and the trivial group (t → ∞).
>   Check 2. A closed normal subgroup is its own only conjugate limit, Sub(G) being Hausdorff.
>   Check 3. For compact G every conjugate limit of H is conjugate to H, the conjugation orbit being compact.
>   Needs: Invariant random subgroup (the Chabauty space); Mathlib: closure, sequential closure in second-countable spaces.
> - Confined subgroup (papers 1). A closed subgroup H of a locally compact group G is confined if the trivial subgroup is not a conjugate limit of H, equivalently if there is a compact C ⊆ G ∖ {1} meeting every conjugate of H.
>   Check 1. A nontrivial closed normal subgroup N is confined, with C = {n} for some n ∈ N ∖ {1}; the centre {±I} of SL₂(ℝ) is an example.
>   Check 2. The trivial subgroup is not confined, and neither is ℤ in the affine group of ℝ, its conjugates tℤ tending to the trivial group.
>   Check 3. In a compact group every nontrivial closed subgroup is confined, its conjugation orbit being closed and not containing {1}.
>   Needs: Conjugate limit of a subgroup; Invariant random subgroup (the Chabauty space).
> - Rank of a parabolic fixed point (papers 1). For a discrete group Γ of isometries of a rank-one symmetric space X of noncompact type (real, complex, quaternionic or octonionic hyperbolic space) with its metric normalized to have maximal sectional curvature −1 (curvature −1 in the real case, pinched between −4 and −1 otherwise), and a parabolic limit point p of Γ with stabiliser Γ_p, the rank of p is k_p = 2δ_{Γ_p}, twice the critical exponent of Γ_p acting on X; k_max and k_min are its supremum and infimum over the parabolic points of Γ (a maximum and minimum over finitely many cusp classes when Γ is geometrically finite).
>   Check 1. In real hyperbolic space Hⁿ, if Γ_p contains ℤ^k with finite index acting by Euclidean translations of a horosphere, then d(o, γo) ≈ 2 log|γ| gives δ_{Γ_p} = k/2 and k_p = k, the usual rank of the cusp; for PSL₂(ℤ) on H² the cusp ∞ has rank 1.
>   Check 2. In complex hyperbolic space H²_ℂ, a lattice Γ_p of the three-dimensional Heisenberg group (homogeneous dimension 4) has δ_{Γ_p} = 2, so k_p = 4, while the Hirsch length of Γ_p is 3: the rank is weighted.
>   Check 3. k_p depends only on the Γ-orbit of p, since conjugate stabilisers have the same critical exponent.
>   Check 4. The normalization matters: multiplying the metric by c multiplies distances by c and divides every critical exponent by c, so with the metric scaled by c the cusp of PSL₂(ℤ) would get 2δ = 1/c instead of 1.
>   Needs: Critical exponent of a discrete group (planned in this roadmap by assignment 120); Parabolic limit point (planned in CoarseGeometryOfGroups by assignment 120); RealSemisimpleLieGroups §5.6–§5.7 (discrete subgroups acting on G/K; complex hyperbolic space).
>
> Layer 2: CAT(κ) spaces, ideal boundaries and Patterson–Sullivan measures
> - Conformal density (papers 1). For a discrete group Γ of isometries of a CAT(−1) space X (in the papers a rank-one symmetric space) and s ≥ 0, a Γ-invariant conformal density of dimension s is a family (ν_x)_(x∈X) of finite Borel measures on ∂X with γ_*ν_x = ν_(γx) for γ ∈ Γ and dν_y/dν_x(ξ) = e^(s·β_ξ(x, y)), β_ξ(x, y) = lim_{z→ξ}(d(x, z) − d(y, z)) the Busemann cocycle; a Patterson–Sullivan density is one of dimension δ_Γ, the critical exponent of the Poincaré series Σ_γ e^(−s d(x, γo)), obtained as a weak limit as s ↓ δ_Γ of the normalized orbit sums Σ_γ e^(−s d(x, γo))δ_(γo) (with Patterson's slowly varying correction when the series converges at δ_Γ), and supported on the limit set Λ_Γ.
>   Check 1. On real hyperbolic space ℍⁿ the visual (harmonic) measures ν_x form a conformal density of dimension n − 1 for every Γ: the Poisson kernels satisfy P(y, ξ)/P(x, ξ) = e^((n−1)β_ξ(x, y)).
>   Check 2. For the trivial group a conformal density of dimension 0 is a constant family ν_x = ν.
>   Check 3. Positive multiples and sums of conformal densities of dimension s are conformal densities of dimension s.
>   Needs: Busemann function (CATZeroSpaces); Gromov hyperbolic space, Gromov boundary (CoarseGeometryOfGroups, proposed); Limit set of a discrete group (FuchsianOrbifoldsPartII §0.1 for Fuchsian groups); Critical exponent of a discrete group (specified in the unit); Mathlib: weak convergence of finite measures.
> - Bowen–Margulis–Sullivan measure (papers 1). For a non-elementary discrete group Γ of isometries of a rank-one symmetric space (or pinched Hadamard manifold) H with Patterson–Sullivan density (μ_x) of dimension δ = δ_Γ, the Bowen–Margulis–Sullivan measure on T¹H is given in Hopf coordinates v ↦ (v⁺, v⁻, t) by dm(v) = e^(δβ_(v⁺)(o, π(v)) + δβ_(v⁻)(o, π(v)))dμ_o(v⁺)dμ_o(v⁻)dt; it is Γ-invariant and invariant under the geodesic flow, descends to T¹(H/Γ), and when finite (as for geometrically finite Γ) it is normalized to a probability measure.
>   Check 1. The formula does not depend on o: dμ_(o′) = e^(δβ_ξ(o, o′))dμ_o and the cocycle identity β_ξ(o′, p) = β_ξ(o′, o) + β_ξ(o, p) cancel the change.
>   Check 2. The geodesic flow acts in Hopf coordinates by t ↦ t + τ, which preserves the density, and the flip v ↦ −v exchanges v⁺ and v⁻ and also preserves m.
>   Needs: Conformal density; HyperbolicDynamicsAndThermodynamicFormalism §9.3 (geodesic flows); CoarseGeometryOfGroups (proposed; geometrically finite actions); Busemann function (CATZeroSpaces).
> - Asymptotic geodesic rays (papers 1). Two geodesic rays gamma_1, gamma_2: [0, infinity) -> X in a metric space are asymptotic when t -> d(gamma_1(t), gamma_2(t)) is bounded; this is an equivalence relation, and in a complete CAT(0) space each class has exactly one representative issuing from any given base point (a theorem).
>   Check 1. In R^n the unit-speed rays t -> p + t v and t -> q + t w are asymptotic iff v = w.
>   Check 2. In the upper half-plane the vertical rays t -> x + i e^t from different x are asymptotic, their distance tending to 0, while rays ending at different points of the boundary diverge.
>   Check 3. A ray and its shift t -> gamma(t + c), c >= 0, are asymptotic, at constant distance c.
>   Needs: CATZeroSpaces (complete CAT(0) spaces); Mathlib geodesics in metric spaces.
> - Asymptotic boundary (papers 1). For a complete proper CAT(0) space X, the visual (ideal) boundary is the set of classes of asymptotic rays, and X together with it carries the cone topology, a compactification. More generally, for a space X with a specified ideal compactification, the asymptotic boundary of a subset S is closure(S) intersected with the ideal boundary, the closure taken in the compactification; for a current or varifold one applies it to the support, and saying that S has asymptotic boundary Gamma excludes further ideal accumulation points. For the upper half-space model of H^{n+1} the ideal boundary is R^n together with the point at infinity.
>   Check 1. In the upper half-space, the totally geodesic H^n = {x_n = 0} has asymptotic boundary the hyperplane {x_n = 0} of R^n together with infinity.
>   Check 2. The horoball {y >= 1} has asymptotic boundary the single point infinity, and a bounded set has empty asymptotic boundary.
>   Check 3. The vertical geodesic t -> (x, e^t) is a ray representing infinity and t -> (x, e^{-t}) one representing x, matching the visual and the half-space descriptions of the boundary.
>   Needs: Asymptotic geodesic rays; GeometricTopology 7.1 (upper half-space model); Mathlib compactifications.
> - CAT(κ) space (papers 1). For kappa in R, with M_kappa^2 the model plane of constant curvature kappa and D_kappa its diameter (infinity for kappa <= 0, pi/sqrt(kappa) for kappa > 0), a metric space X is CAT(kappa) when any two points at distance less than D_kappa are joined by a geodesic segment and every geodesic triangle of perimeter less than 2 D_kappa satisfies the CAT(kappa) inequality: the distance between any two of its points is at most that between the corresponding points of a comparison triangle in M_kappa^2; complete CAT(0) spaces are Hadamard spaces. For kappa = 0 this is Tau Ceti's IsCATZeroSpace.
>   Check 1. For kappa = 0 the definition agrees with CATZeroSpaces 1.2's comparison-triangle characterization of Tau Ceti's predicate.
>   Check 2. The round unit S^2 is CAT(1) but not CAT(0): in the octant triangle with sides pi/2, the distance from a vertex to the midpoint of the opposite side is pi/2, more than the median (sqrt 3/2)(pi/2) of the Euclidean comparison triangle.
>   Check 3. A metric tree is CAT(kappa) for every kappa, its geodesic triangles being tripods; and (X, lambda d) is CAT(kappa/lambda^2) when X is CAT(kappa).
>   Needs: CATZeroSpaces 1.2; GeometricTopology 7.1 (hyperbolic plane); Mathlib spherical and Euclidean geometry.
> - Hyperbolic convex hull (papers 1). In a proper CAT(-1) space X, above all H^{n+1}, the convex hull of a closed set Lambda of ideal points with at least two points is the smallest closed convex subset of X whose closure in the compactification contains Lambda; equivalently the closed convex hull of the union of the geodesics joining pairs of distinct points of Lambda, and in H^{n+1} the intersection of the closed half-spaces whose ideal closures contain Lambda.
>   Check 1. For two ideal points the hull is the geodesic joining them.
>   Check 2. For a round circle Lambda in the sphere at infinity of H^3 the hull is the totally geodesic plane it bounds, and for Lambda the whole sphere it is H^3.
>   Check 3. Three ideal points of H^2 span the ideal triangle, and the hull is monotone: a larger Lambda gives a larger hull.
>   Needs: Asymptotic boundary; CAT(κ) space; CATZeroSpaces 3.1 (geodesically convex sets); GeometricTopology 7.1.
> - Convex core (papers 1). For a discrete group Gamma of isometries of a proper CAT(-1) space H (in the papers a rank-one symmetric space, real, complex or quaternionic hyperbolic space or the Cayley plane) whose limit set Lambda_Gamma, the set of accumulation points in the ideal boundary of an orbit Gamma x, has at least two points, Hull(Lambda_Gamma) is the convex hull of Lambda_Gamma; it is Gamma-invariant, and its image Hull(Lambda_Gamma)/Gamma in H/Gamma is the convex core. FuchsianOrbifoldsPartII 0.2's Nielsen core is the case H = H^2, Gamma in PSL(2, R).
>   Check 1. For a cocompact lattice Gamma in Isom(H^n), Lambda_Gamma is the whole sphere at infinity, so the convex core is the whole closed quotient.
>   Check 2. For the cyclic group generated by a hyperbolic isometry, Lambda_Gamma is its two fixed points, the hull is the axis and the convex core is the closed geodesic of length the translation length.
>   Check 3. The limit set does not depend on the orbit point x: orbits of x and y stay at the bounded distance d(x, y), so they have the same ideal accumulation points.
>   Check 4. For a nonelementary Fuchsian group of the second kind the definition gives FuchsianOrbifoldsPartII 0.2's Nielsen core.
>   Needs: Hyperbolic convex hull; Asymptotic boundary; RealSemisimpleLieGroups 5.1-5.7 (rank-one symmetric spaces, complex hyperbolic space); FuchsianOrbifoldsPartII 0.2.
> - Busemann function (papers 1). For a complete CAT(0) space X (in the papers a CAT(-1) space such as a rank-one symmetric space), points x, y and an ideal point xi, the Busemann cocycle is beta_xi(x, y) = lim_{t -> infinity} (d(x, c(t)) - d(y, c(t))) for a geodesic ray c in the class xi; the limit exists and does not depend on c, beta_xi(x, z) = beta_xi(x, y) + beta_xi(y, z), and the level sets of y -> beta_xi(x, y) are the horospheres centred at xi.
>   Check 1. In R^n, with xi the direction of a unit vector v, beta_xi(x, y) = <y - x, v>, and the horospheres are the hyperplanes orthogonal to v.
>   Check 2. In the upper half-plane with xi = infinity, beta(x, y) = log(Im y / Im x), and the horospheres are the horizontal lines.
>   Check 3. beta_xi(x, x) = 0, beta_xi(y, x) = -beta_xi(x, y), |beta_xi(x, y)| <= d(x, y), and beta_{g xi}(gx, gy) = beta_xi(x, y) for isometries g.
>   Needs: Asymptotic boundary; Asymptotic geodesic rays; CoarseGeometryOfGroups (proposed: Gromov hyperbolic spaces).
>
> Layer 3: Chamber complexes, Coxeter complexes and Tits buildings
> - Chamber complex (papers 1). A chamber complex is a finite-dimensional simplicial complex, possibly infinite, whose maximal simplices (chambers) all have the same dimension d and any two of which are joined by a gallery: a finite sequence of chambers in which consecutive chambers are distinct and share a codimension-one face (a panel). Equivalently it is pure of dimension d with connected chamber graph (chambers adjacent when they share a panel).
>   Check 1. The boundary of a triangle is a 1-dimensional chamber complex with three chambers (the edges) and three panels (the vertices).
>   Check 2. Two triangles sharing an edge form a chamber complex with a gallery of length 1, while two triangles sharing only a vertex, or two disjoint edges, are pure but not chamber complexes.
>   Check 3. The real line triangulated at the integers is an infinite 1-dimensional chamber complex in which [n, n+1] and [m, m+1] are joined by a gallery of length |n − m|.
>   Needs: Abstract simplicial complexes (Mathlib, Tau Ceti); Mathlib SimpleGraph connectivity.
> - Thickness of a chamber complex (papers 1). A chamber complex is thin if every panel is a face of exactly two chambers and thick if every panel is a face of at least three; it has uniform thickness q + 1 (q ≥ 1) if every panel lies in exactly q + 1 chambers, thin being q = 1. For d = 1 (a graph without isolated vertices, panels being vertices) thickness bounds the degrees, and DistanceRegularGraphsCodesAndPolygons' `IsThick` (all degrees at least 3) for the incidence graph of a generalized polygon is the case of thickness of that 1-dimensional chamber complex.
>   Check 1. A cycle graph Cₙ (n ≥ 3), as a 1-dimensional chamber complex, is thin.
>   Check 2. The (q+1)-regular tree has uniform thickness q + 1 and is thick for q ≥ 2.
>   Check 3. The Heawood graph, the incidence graph of the Fano plane, has uniform thickness 3, agreeing with `IsThick`.
>   Check 4. The boundary of a tetrahedron is a thin 2-dimensional chamber complex: each edge lies in exactly two triangles.
>   Needs: Chamber complex; DistanceRegularGraphsCodesAndPolygons (Conventions, IsThick).
> - Euclidean Coxeter complex (papers 1). A Euclidean Coxeter complex (model apartment) is a pair (E, W_aff) of a finite-dimensional Euclidean affine space E and a group W_aff = T ⋊ W of affine isometries of E whose rotational part W is a finite group generated by orthogonal reflections and whose translation part T is a W-invariant group of translations: a lattice in the discrete case, possibly all of E. The walls are the fixed hyperplanes of the affine reflections in W_aff, and the model Weyl chambers are the closures of the components of E minus the linear reflection hyperplanes of W.
>   Check 1. E = ℝ, W = {±1}, T = ℤ: W_aff is the infinite dihedral group generated by the reflections in 0 and 1/2, with walls (1/2)ℤ and model Weyl chambers [0, ∞) and (−∞, 0].
>   Check 2. E = ℝ, W = {±1}, T = ℝ: every point is a wall (x ↦ 2a − x lies in W_aff for every a), a non-discrete Euclidean Coxeter complex.
>   Check 3. For type Ã₂ (W = S₃ on {x ∈ ℝ³ : Σ xᵢ = 0}, T the coroot lattice) the walls cut E into equilateral triangles and there are 6 model Weyl chambers.
>   Needs: Finite reflection groups (ReflectionInvariantTheory); RepresentationTheory/RootSystems; ReductiveGroupsPartII RG2.1.4 (affine Weyl group).
> - Building (papers 1). A building is a thick chamber complex Δ with a family 𝒜 of subcomplexes, its apartments, which are thin chamber complexes of the same dimension as Δ, such that any two simplices lie in a common apartment and for any two apartments Σ, Σ′ sharing a chamber there is a simplicial isomorphism Σ → Σ′ fixing Σ ∩ Σ′ pointwise. Its type is a Coxeter system (W, S) together with an isomorphism of an apartment onto the Coxeter complex Σ(W, S) (that every apartment is one is a theorem of Tits, not part of the definition); the Weyl distance δ(C, D) ∈ W is read in any apartment containing C and D. The building is spherical if W is finite, affine (Euclidean) if (W, S) is the Coxeter system of a discrete Euclidean Coxeter complex, and of finite thickness if every panel lies in finitely many chambers.
>   Check 1. The (q+1)-regular tree, q ≥ 2, with its bi-infinite geodesic lines as apartments, is an affine building of type Ã₁ (infinite dihedral W).
>   Check 2. The Heawood graph (incidence graph of the Fano plane) with its 6-cycles as apartments is a spherical building of type A₂ (W = S₃).
>   Check 3. For V = F_q³, the flag complex of nonzero proper subspaces (ArithmeticKTheory 3.2) is a spherical building whose panels lie in q + 1 chambers.
>   Check 4. A single Coxeter complex Σ(W, S) with 𝒜 = {Σ} satisfies both apartment axioms but is thin, so it is not a building in this (thick) sense.
>   Needs: Chamber complex; Thickness of a chamber complex; Simplicial isomorphisms (Mathlib, Tau Ceti); Mathlib Coxeter systems.
> - Type function of a chamber complex (papers 1). A type function on a pure d-dimensional complex, such as a chamber complex or a building, is a map τ from its vertices to a set I of d + 1 types, e.g. {0, …, d}, that is injective (hence bijective) on the vertices of each chamber; the type of a simplex is the set of types of its vertices and its cotype the complement in I. A simplicial automorphism g is type-preserving if τ ∘ g = τ on vertices.
>   Check 1. The real line triangulated at ℤ has the type function n ↦ n mod 2; translation by 1 is not type-preserving and translation by 2 is.
>   Check 2. The boundary of a triangle admits no type function: its three pairwise adjacent vertices would need distinct types among two.
>   Check 3. On the Bruhat–Tits tree of SL₂ (ReductiveGroupsPartII RG2.2.4), ω(det Λ) mod 2 is a type function, and g ∈ GL₂ with ω(det g) odd is not type-preserving.
>   Needs: Chamber complex; Simplicial isomorphisms (Mathlib, Tau Ceti).
> - Residue of a building (papers 1). For a building of type (W, S) with Weyl distance δ and J ⊆ S, the J-residues are the classes of the equivalence relation C ∼_J D ⟺ δ(C, D) ∈ W_J on chambers, W_J the standard parabolic subgroup generated by J; in the simplicial picture they are the sets of chambers containing a given simplex of cotype J. A residue is spherical if W_J is finite, panels are the residues with |J| = 1, and spherical residues are ordered by inclusion.
>   Check 1. For J = ∅ the residues are the single chambers, and for J = S the whole chamber set is one residue.
>   Check 2. In the (q+1)-regular tree (type Ã₁, S = {s₀, s₁}) the {sᵢ}-residues are the stars of the vertices of one type, each of q + 1 chambers; they are spherical and the S-residue is not.
>   Check 3. In the Fano-plane building (type A₂) the residues of the two rank-one types correspond to the 7 points and the 7 lines, each with 3 chambers.
>   Needs: Building; Mathlib Coxeter systems (standard parabolic subgroups).
> - Strongly transitive action on a building (papers 1). An action of a group G on a building (Δ, 𝒜) by type-preserving simplicial automorphisms preserving 𝒜 is strongly transitive if G acts transitively on the pairs (Σ, C) with Σ ∈ 𝒜 and C a chamber of Σ; equivalently G is transitive on 𝒜 and the stabilizer of one apartment is transitive on its chambers. That such an action yields a BN-pair is a theorem, not part of the definition.
>   Check 1. GL₃(F_q) acting on the flag complex of F_q³, with the apartments given by frames, is strongly transitive: it is transitive on ordered bases up to scalars, and a chamber of a frame's apartment is an ordering of the frame.
>   Check 2. The type-preserving automorphisms of the (q+1)-regular tree act strongly transitively on (line, edge) pairs.
>   Check 3. The infinite cyclic group generated by one hyperbolic translation of the tree preserves a single line and is not strongly transitive.
>   Needs: Building; Type function of a chamber complex.
> - Apartment of a Euclidean building (papers 1). For a Euclidean Coxeter complex (E, W_aff), a Euclidean building modelled on it is a metric space X with an atlas 𝒜 of isometric embeddings E → X (charts), closed under precomposition with W_aff, satisfying Kleiner–Leeb's axioms for Euclidean buildings, among them that any two points lie in the image of one chart and that coordinate changes between overlapping charts are restrictions of elements of W_aff. Its apartments are the images of the charts, and its half-apartments are the images of the closed half-spaces of E bounded by walls.
>   Check 1. ℝ with W_aff = {x ↦ ±x + t : t ∈ ℝ} and the identity chart is a Euclidean building with one apartment, whose half-apartments are the closed half-lines.
>   Check 2. In the (q+1)-regular tree with unit edges (W_aff generated by the reflections in 0 and 1), the apartments are the bi-infinite geodesic lines and the half-apartments the geodesic rays starting at vertices.
>   Check 3. For a product X₁ × X₂ of Euclidean buildings, modelled on E₁ × E₂ with W_aff,1 × W_aff,2, the apartments are the products of apartments.
>   Needs: Euclidean Coxeter complex; CATZeroSpaces (Conventions: geodesic segments); Mathlib metric spaces and affine isometries.
> - Weyl sector (papers 1). In a Euclidean building X modelled on (E, W_aff), a Weyl sector with tip x is the image f(y + Δ) under a chart f of a translate of a closed model Weyl chamber Δ with f(y) = x; a subsector is a sector f(y′ + Δ) ⊆ f(y + Δ) of the same direction, i.e. with y′ ∈ y + Δ.
>   Check 1. In a metric tree (W = {±1}) the Weyl sectors are the geodesic rays and the subsectors their subrays.
>   Check 2. For E = ℝ² and W generated by the reflections in the two axes, the model Weyl chambers are the closed quadrants and a sector in the identity chart is a translated quadrant x + [0, ∞)².
>   Check 3. In type Ã₂ a model Weyl chamber is a closed cone of angle π/3, and y′ + Δ ⊆ y + Δ holds exactly when y′ − y ∈ Δ.
>   Needs: Euclidean Coxeter complex; Apartment of a Euclidean building.
> - Davis realization of a building (papers 1). For a building Δ of type (W, S) with S finite, the Davis realization is the geometric realization of the poset of spherical residues of Δ ordered by inclusion; for the Coxeter complex of W itself it is the Davis complex Σ(W, S), the realization of the poset of cosets wW_J with W_J finite. The description as Δ × K/∼ through the Davis chamber K and its CAT(0) metric are theorems, left out.
>   Check 1. For W the infinite dihedral group (the (q+1)-regular tree) the spherical residues are the chambers and the panels, and the Davis realization is the barycentric subdivision of the tree.
>   Check 2. For W = ℤ/2 (one panel, two chambers) the poset {C₁, C₂, whole} realizes to a segment of two edges; in general a spherical building has the whole chamber set as greatest spherical residue, so its Davis realization is a cone.
>   Check 3. For the free Coxeter group on three involutions the Davis complex is the barycentric subdivision of the 3-regular tree.
>   Needs: Building; Residue of a building; Order complexes of posets (AlgebraicTopology); CATZeroSpaces.
>
> Rules for this roadmap.
> - One place per notion: a notion that an existing roadmap or the library already defines is cited from there, with the section or declaration, and not defined again; where an existing section defines a narrower form, this roadmap states the general one and says so.
> - No gaps: if a definition here needs a notion that no roadmap and neither library states, the roadmap states that notion too, in a section of its own before the first use, with its own checks. Nothing is declared as missing.
> - Each definition is a numbered section with its own Needs line, so that a consumer can cite it alone.
> - Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short; a definition whose carriers are missing is a README target only.

### Why it matters for the library

> 10 research papers of the definitions census (872 papers of 2024 to 2026 in general and specialist journals) need these 28 definitions to state their main theorems, and no roadmap on main or in an open pull request states them (three independent readings of every roadmap). The most used: Asymptotic boundary (1 papers), Hyperbolic convex hull (1 papers), Convex core (1 papers), Chamber complex (1 papers), Thickness of a chamber complex (1 papers), Euclidean Coxeter complex (1 papers).

### Known sources

> https://doi.org/10.1090/jams/1076 — Osama Khalil, Exponential mixing via additive combinatorics, Journal of the American Mathematical Society 39 (2026), no. 3: uses Critical exponent of a discrete group, Rank of a parabolic fixed point, Conformal density, Bowen–Margulis–Sullivan measure, Convex core, Busemann function
> https://doi.org/10.4007/annals.2023.197.1.6 — Mikolaj Fraczyk, Tsachik Gelander, Infinite volume and infinite injectivity radius, Annals of Mathematics 197 (2023), no. 1: uses Invariant random subgroup, Lattice invariant random subgroup, Discrete stationary random subgroup, Conjugate limit of a subgroup, Confined subgroup
> https://doi.org/10.1090/jams/1019 — Shai Evra, Tali Kaufman, Bounded degree cosystolic expanders of every dimension, Journal of the American Mathematical Society 37 (2024), no. 1: uses Chamber complex, Thickness of a chamber complex, Building, Type function of a chamber complex, Strongly transitive action on a building
> https://doi.org/10.1007/s00222-023-01230-4 — Stephan Stadler, CAT(0) spaces of higher rank II, Inventiones mathematicae 235 (2024), no. 3: uses Euclidean Coxeter complex, Apartment of a Euclidean building, Weyl sector
> https://doi.org/10.1215/00127094-2026-0003 — Christopher Lutsko, Tobias Weich, Lasse L. Wolf, Polyhedral bounds on the joint spectrum and temperedness of locally symmetric spaces, Duke Mathematical Journal 175 (2026), no. 16: uses Limit cone, Growth indicator function
> https://doi.org/10.4007/annals.2025.202.1.2 — Christopher J. Bishop, Weil-Petersson curves, β-numbers, and minimal surfaces, Annals of Mathematics 202 (2025), no. 1: uses Asymptotic boundary, Hyperbolic convex hull
> https://doi.org/10.1007/s00222-025-01365-6 — Damian Osajda, Piotr Przytycki, Coxeter groups are biautomatic, Inventiones mathematicae 242 (2025), no. 3: uses Residue of a building, Davis realization of a building
> https://doi.org/10.1215/00127094-2025-0064 — Konstantinos Tsouvalas, ROBUST QUASI-ISOMETRIC EMBEDDINGS INAPPROXIMABLE BY ANOSOV REPRESENTATIONS, Duke Mathematical Journal 175 (2026), no. 11: uses Proximal element
> https://doi.org/10.1007/s00222-024-01266-0 — Ran Ji, Yunhui Wu, On ends of finite-volume noncompact manifolds of nonpositive curvature, Inventiones mathematicae 237 (2024), no. 2: uses Asymptotic geodesic rays
> https://doi.org/10.1007/s00222-024-01241-9 — Jean-François Lafont, Lorenzo Ruffoni, Special cubulation of strict hyperbolization, Inventiones mathematicae 236 (2024), no. 3: uses CAT(κ) space

### Suggested name

> NonpositiveCurvatureAndDiscreteGroupsDictionary

### Licence class of the sources

> Unknown
