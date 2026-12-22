# Filed text of MathematicalQuantumTheoryDictionary

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-MathematicalQuantumTheoryDictionary (board issue #41469)

Read from the text of board issue #41469 as it stands.

### Statement or topic

> This is a DICTIONARY roadmap. It states definitions, each in the generality the research papers that use it need, and with each definition the few basic facts and examples that test that the formal definition is the intended one. It states nothing else: no theorem of a paper, no classification, nothing whose proof is a research result. A later roadmap on the same subject cites these sections for its definitions.
>
> Scope. The Pekar and Fröhlich models of the polaron (the Pekar functional and its minimizers, the Fröhlich Hamiltonian and its Lee–Low–Pines fibres, the retarded Coulomb interaction and polaron path measure, effective diffusion and effective masses); conformal nets on the circle with their representations, representation categories, split property, strong additivity, μ-index and complete rationality, and the nets of strongly local vertex operator algebras; SU(N) coherent states, Husimi functions and generalised Wehrl entropies; and Grassmann algebras with functions of even elements and the Berezin integral. Existence and uniqueness of Pekar minimizers, strong-coupling and effective-mass theorems, the Kawahigashi–Longo–Müger and Carpi–Kawahigashi–Longo–Weiner theorems and classifications, Lieb's Wehrl-entropy conjecture and majorisation theorems, and supersymmetric localization are left out. General momentum and effective-mass notions stay in QuantumFoundations, Haag–Kastler nets in RelativisticQuantumFieldTheory, Glauber coherent states in SegalBargmannSpaceAndCoherentStates and Majorana Clifford algebras in QuadraticMajoranaHamiltonians.
>
> Builds on (cite by section, do not restate): QuantumFoundations (main), §§6.3–6.4 and 8.2, plus planned momentum and dispersion units; SchrodingerOperatorsAndSpectralTypes (main), Layers 2 and 4; OperatorTheory/UnboundedOperators (main), §4.7; PDE (main), Layer 1; Mathlib: Hilbert spaces, Sobolev spaces and integrals; VonNeumannAlgebras (von Neumann algebras, type I factors, tensor products, normal representations); Subfactors (Layer 1 Connes fusion; §2.4 statistical dimension; §2.5 index of a conditional expectation and minimal index); RelativisticQuantumFieldTheory (§4.2 Haag–Kastler nets; §4.6 DHR categories); VertexOperatorAlgebrasAndTensorCategories (Layer 0 conformal VOAs and Virasoro modes); BraidedFusionAndModularData (braided and modular tensor categories); QuantumFoundations (§7.2 projective unitary representations); OperatorTheory/UnboundedOperators (closures of unbounded operators); Mathlib (the circle, diffeomorphism groups, PSU(1,1)); SegalBargmannSpaceAndCoherentStates (pr 3282: Glauber coherent states, resolution of the identity, the Husimi Example of Layer 3); QuantumFoundations (§3.3 density operators; §6.1–6.2 tensor products and permutation sectors); RepresentationTheory/CompactGroups (Haar measure, Schur's lemma); GeometricQuantization (§5.2: ℂP^{N−1}, O(M) and symmetric powers); Mathlib (unitary groups, tensor powers, Haar measure); Mathlib ExteriorAlgebra, Taylor polynomials, smooth functions; QuadraticMajoranaHamiltonians Layer 1 (Pfaffians); SymplecticFieldTheory §0.3 (free supercommutative algebra).
>
> Definitions, in order of construction. "papers" is the number of recent research papers that need the definition to state their main theorems. Each entry gives what is to be defined and the checks to state with it; a check is a sanity check (a computed value, a degenerate case, agreement with a familiar notion, a non-example), and a check that turns out false or empty is dropped, not kept for a count.
>
> Layer 1: Pekar and Fröhlich polaron models
> - Pekar functional (papers 2). Define the joint Pekar energy E_Pek(ψ,φ)=‖∇ψ‖²+‖φ‖²−2Re⟨φ,v*|ψ|²⟩ for normalized ψ∈H¹(ℝ³), φ∈L²(ℝ³) and v(x)=π^(−3/2)|x|^(−2), its field reduction F_Pek(φ)=inf_ψ E_Pek(ψ,φ), and e_Pek=inf_φ F_Pek(φ). Define the particle reduction and the minimizer predicate, including a centered nonnegative radial representative when supplied, with no normalization constraint on φ.
>   Check 1. Completing the square in φ gives the minimizing field φ=v*|ψ|² for each admissible fixed ψ.
>   Check 2. The particle reduction is ‖∇ψ‖²−‖v*|ψ|²‖², agreeing with the Coulomb double integral under v*v=|·|^(−1).
>   Check 3. Translating ψ and φ together leaves E_Pek invariant, as does multiplying ψ by a constant phase.
>   Check 4. For φ=0 the infimum F_Pek(0) is zero, approached by dilations of a normalized smooth compactly supported ψ.
>   Needs: QuantumFoundations (main), §8.2: kinetic energy; SchrodingerOperatorsAndSpectralTypes (main), Layers 2 and 4: form energies; PDE (main), Layer 1: H¹; Mathlib: convolutions and infima.
> - Fröhlich Hamiltonian (papers 2). Define the strong-coupling Fröhlich Hamiltonian on L²(ℝ³)⊗F_s(L²(ℝ³)) through the closed semibounded quadratic-form limit of ultraviolet-regularized expressions −Δ+α^(−2)dΓ(1)−a_α*(v_x)−a_α(v_x), with a_α=α^(−1)a and v_x(y)=π^(−3/2)|y−x|^(−2). Define its Lee–Low–Pines fiber forms H_p=(p−P_f)²+α^(−2)dΓ(1)−a_α*(v)−a_α(v), retaining the common form-domain and cutoff-limit realization rather than evaluating singular creators as ordinary L² smears.
>   Check 1. For an L² cutoff v^Λ, creation and annihilation are adjoints on the finite-particle core.
>   Check 2. On a product ψ⊗vacuum, the cutoff interaction has zero expectation and the number term vanishes.
>   Check 3. With the interaction coefficient set to zero, the p-fiber expression reduces to (p−P_f)²+α^(−2)dΓ(1).
>   Check 4. Replacing a_α by α^(−1)a gives [a_α(f),a_α*(g)]=α^(−2)⟨f,g⟩.
>   Needs: Total momentum operator; QuantumFoundations (main), §§6.3–6.4: bosonic operators and number operator; OperatorTheory/UnboundedOperators (main), §4.7: closed forms and their associated operators; Mathlib: Hilbert spaces and quadratic forms.
> - Landau–Pekar effective mass (papers 2). For a chosen H¹ field minimizer φ_Pek of the Pekar functional, define the Landau–Pekar mass constant m_LP=(2/3)∫ℝ³|∇φ_Pek|², retaining the field and coupling normalization as data. Use a radial representative when available without making its existence or uniqueness part of the definition.
>   Check 1. Translations of φ_Pek leave m_LP unchanged.
>   Check 2. Rotations of φ_Pek leave m_LP unchanged.
>   Check 3. For an H¹ radial field φ(x)=f(|x|), the expression is (8π/3)∫₀∞r²|f′(r)|²dr whenever the radial derivative formula applies.
>   Needs: Pekar functional; Effective mass; Mathlib: Sobolev gradients and polar integration.
> - Retarded Coulomb interaction (papers 1). For a continuous path B : [0, T] → ℝ³, I_T(B) = ∫₀ᵀ∫₀ᵀ e^{−|t−s|}/|B_t − B_s| ds dt ∈ [0, ∞], the Coulomb potential integrated against the exponentially retarded kernel over both time orders (no factor 1/2), defined as a nonnegative extended integral.
>   Check 1. For a smooth path, for instance B_t = vt, the integrand is of order 1/|t − s| near the diagonal and I_T(B) = ∞; I_T is finite only for rough paths.
>   Check 2. Under Wiener measure, E|B_t − B_s|⁻¹ = √(2/(π|t − s|)) in ℝ³, so E I_T = 2 ∫₀ᵀ ∫₀ᵗ e^{−r} √(2/(πr)) dr dt ≤ 2√2 T < ∞.
>   Check 3. I_T depends only on the increments of B and is invariant under rotations of ℝ³.
>   Needs: Mathlib: lintegral, Brownian motion (Wiener measure); StochasticCalculus §1.2 (Wiener space).
> - Fröhlich polaron path measure (papers 1). For a coupling α ≥ 0 and T > 0, the Fröhlich polaron path measure is the tilt dP̂_{α,T} = Z_{α,T}⁻¹ exp(α I_T(B)) dP(B) of three-dimensional Wiener measure P on C([0, T]; ℝ³) started at 0, with partition function Z_{α,T} = E exp(α I_T) (finite, by the exponential integrability of I_T, a target).
>   Check 1. α = 0 gives Wiener measure.
>   Check 2. Z_{α,T} ≥ 1, since I_T ≥ 0.
>   Check 3. P̂_{α,T} is invariant under rotations and reflections of ℝ³, because I_T is.
>   Needs: Retarded Coulomb interaction; StochasticCalculus §1.2.
> - Effective diffusion coefficient (papers 1). For a family of path measures P̂_T on C([0, T]; ℝ^d), such as the Fröhlich polaron measures, the effective diffusion coefficient is σ² = lim_{T→∞} (dT)⁻¹ E_{P̂_T} |B_T|² when the limit exists; it is not the second moment of a single process, since the measure changes with T.
>   Check 1. Brownian motion (P̂_T = Wiener measure for every T) has σ² = 1, and so does the polaron measure at α = 0.
>   Check 2. If P̂_T is the law of √c times Brownian motion, σ² = c.
>   Check 3. If P̂_T is the Brownian bridge from 0 to 0 on [0, T], then B_T = 0 and σ² = 0: the notion depends on the family, not on local path properties.
>   Needs: Fröhlich polaron path measure.
> - Pekar minimizer (papers 1). A Pekar minimiser is an L²-normalised ψ ∈ H¹(ℝ³) attaining the infimum of the Pekar functional; its field is the minimiser of the field form of the functional, determined by |ψ|². By Lieb's theorem, recorded and not assumed, minimisers are unique up to translation and a constant phase. φ_Pek denotes the real, radial field of the positive radial minimiser centred at the origin.
>   Check 1. If ψ is a minimiser, so are ψ(· − a) and e^{iθ}ψ, for a ∈ ℝ³ and θ ∈ ℝ.
>   Check 2. |ψ| is a minimiser whenever ψ is, by the diamagnetic inequality ∫|∇|ψ||² ≤ ∫|∇ψ|²; the interaction term depends on |ψ|² only.
>   Check 3. Scaling: if ψ₁ minimises at coupling 1, then ψ_α(x) = α^{3/2}ψ₁(αx) minimises at coupling α, and the minimum is α² times that at coupling 1.
>   Needs: Pekar functional (PolaronModels); Mathlib: Sobolev space H¹(ℝ³).
> - Effective mass of the Fröhlich polaron (papers 1). For the Fröhlich polaron at coupling α ≥ 0, the effective mass is m_eff(α) = 1/σ²(α). Here σ²(α) = lim_{T→∞}(3T)⁻¹E_{α,T}|X_T − X₀|² is the effective diffusion coefficient of the polaron path measure: Brownian motion in ℝ³ reweighted on [0,T] by exp(α∫∫_{0≤s<t≤T}e^{−(t−s)}/|X_t − X_s| ds dt), normalised so that free Brownian motion has σ² = 1, when the limit exists. The equivalent energy–momentum definition, E_α(P) = E_α(0) + P²/(2m_eff(α)) + o(P²) for the Lee–Low–Pines fibre energies, is recorded; its agreement with the path-integral definition is Spohn's theorem.
>   Check 1. At α = 0 the path measure is Brownian motion with E|X_T − X₀|² = 3T, so σ² = 1 and m_eff = 1.
>   Check 2. At α = 0 the fibre energy is E₀(P) = P²/2, so the energy–momentum definition also gives m_eff = 1.
>   Check 3. The reweighting is invariant under X ↦ X + a, so the law of X_T − X₀ does not depend on X₀.
>   Needs: Fröhlich Hamiltonian (PolaronModels); StochasticCalculus (Brownian motion).
>
> Layer 2: Conformal nets on the circle, their representations and complete rationality
> - Conformal net (papers 1). A diffeomorphism-covariant local conformal net on S¹ assigns to every nonempty, non-dense open interval I ⊂ S¹ a von Neumann algebra A(I) on a fixed separable Hilbert space H₀, such that: isotony holds; locality holds (A(I₁) and A(I₂) commute when I₁ ∩ I₂ = ∅); there is a strongly continuous projective unitary representation U of Diff₊(S¹), restricting to a unitary representation of PSU(1,1), with U(g)A(I)U(g)* = A(gI), and U(g) ∈ A(I) when g is supported in I; energy is positive (the generator of rotations is positive); and there is a U-invariant unit vector Ω, unique up to phase and cyclic for the algebra generated by all A(I). A Möbius-covariant net is the same with covariance only under PSU(1,1).
>   Check 1. The trivial net A(I) = ℂ1 on H₀ = ℂ, with U ≡ 1, is a diffeomorphism-covariant conformal net.
>   Check 2. Ω is fixed by every rotation, so L₀Ω = 0 for the rotation generator L₀ ≥ 0.
>   Check 3. PSU(1,1) acts transitively on intervals, so by covariance all the algebras A(I) are unitarily equivalent.
>   Needs: VonNeumannAlgebras (von Neumann algebras on a Hilbert space); QuantumFoundations §7.2 (projective unitary representations and multipliers); Mathlib: Diff₊(S¹) and PSU(1,1) acting on the circle.
> - Representation of a conformal net (papers 1). A representation of a conformal net A is a family π = (π_I) of normal unital *-representations of the algebras A(I) on one separable Hilbert space H_π, compatible with inclusions: π_{I₂}|A(I₁) = π_{I₁} for I₁ ⊂ I₂. Morphisms are bounded operators intertwining every π_I. The vacuum representation is the identity family on H₀.
>   Check 1. The vacuum representation and finite direct sums of representations are representations.
>   Check 2. For a unitary W: H_π → K, the family (Wπ_I(·)W*) is a representation isomorphic to π.
>   Check 3. The self-intertwiners form the von Neumann algebra ⋂_Iπ_I(A(I))′, and π is irreducible exactly when this algebra is ℂ1.
>   Needs: Conformal net; VonNeumannAlgebras Layer 4 (normal representations).
> - Representation category of a conformal net (papers 1). The representations of a conformal net A and their intertwiners form a C*-category Rep(A). Through Doplicher–Haag–Roberts localised endomorphisms, or equivalently Connes fusion, it carries a tensor product with unit the vacuum representation and a unitary braiding, making it a braided C*-tensor category. Rep^f(A) is its full subcategory of dualisable objects: the representations of finite statistical dimension d(ρ) = [A(I) : ρ(A(I))]^{1/2}, the square root of the minimal index of a localised endomorphism ρ. Rep^f(A) is rigid.
>   Check 1. The vacuum representation is the tensor unit and has statistical dimension 1.
>   Check 2. A localised automorphism ρ, with ρ(A(I)) = A(I), has d(ρ) = 1 and is invertible in Rep^f(A).
>   Check 3. For the trivial net, Rep(A) is the category of separable Hilbert spaces and Rep^f(A) that of finite-dimensional ones, with the trivial braiding.
>   Needs: Representation of a conformal net; Subfactors (Layer 1 Connes fusion; §2.4–2.5 statistical dimension and minimal index); RelativisticQuantumFieldTheory §4.6 (DHR categories); BraidedFusionAndModularData (braided and rigid tensor categories).
> - Split property (papers 1). A conformal net, or any net of von Neumann algebras with a vacuum, has the split property if for all intervals I, J with the closure of I contained in J there is a type I factor F with A(I) ⊂ F ⊂ A(J). Equivalently, A(I) ∨ A(J′) is naturally isomorphic to the von Neumann tensor product A(I) ⊗̄ A(J′), where J′ is the interior of the complement of J.
>   Check 1. The trivial net has the split property, with F = ℂ1 = B(ℂ).
>   Check 2. A type I factor that splits A(I) ⊂ A(J) also splits A(I₀) ⊂ A(J₀) for I₀ ⊂ I and J ⊂ J₀, by isotony.
>   Check 3. If F splits (I, J), then U(g)FU(g)* splits (gI, gJ), so the property is Möbius invariant.
>   Needs: Conformal net; VonNeumannAlgebras Layers 2–3 (tensor products, type I factors).
> - Strong additivity (papers 1). A conformal net is strongly additive if for every interval I and every point p ∈ I, splitting I∖{p} into two intervals I₁ and I₂, A(I) = A(I₁) ∨ A(I₂).
>   Check 1. Isotony always gives A(I₁) ∨ A(I₂) ⊂ A(I), so strong additivity is the reverse inclusion.
>   Check 2. PSU(1,1) acts transitively on positively oriented triples of points of S¹, so by covariance one interval with one removed point suffices.
>   Check 3. The trivial net is strongly additive.
>   Needs: Conformal net.
> - μ-index of a conformal net (papers 1). For a conformal net A and E = I₁ ∪ I₂ a union of two intervals with disjoint closures, let E′ be the interior of the complement of E and A(E) = A(I₁) ∨ A(I₂). The μ-index is the minimal (Jones–Kosaki) index of the two-interval inclusion A(E) ⊂ A(E′)′, a value in [1, ∞]. It is defined for each E; its independence of E for split, strongly additive nets is a theorem, recorded and not assumed.
>   Check 1. Locality gives A(E) ⊂ A(E′)′, so the inclusion whose index is taken exists.
>   Check 2. For the trivial net the μ-index is 1.
>   Check 3. By Möbius covariance, E and gE have the same index.
>   Needs: Conformal net; Subfactors §2.5 (index of a conditional expectation and minimal index).
> - Completely rational conformal net (papers 1). A conformal net is completely rational if it has the split property, is strongly additive and has finite μ-index.
>   Check 1. The trivial net is completely rational, with μ-index 1.
>   Check 2. If A and B are completely rational, so is A ⊗ B. Split property and strong additivity pass to tensor products (A(I₁) ⊗ B(I₁) ∨ A(I₂) ⊗ B(I₂) contains A(I) ⊗ 1 and 1 ⊗ B(I)), and μ_{A⊗B} = μ_A·μ_B, because (A ⊗ B)(E′)′ = A(E′)′ ⊗ B(E′)′ and indices of tensor products of subfactors multiply.
>   Needs: Split property; Strong additivity; μ-index of a conformal net.
> - Conformal net of a strongly local vertex operator algebra (papers 1). Let V be a unitary vertex operator algebra with energy bounds and Hilbert-space completion H₀. A_V(I) is the von Neumann algebra on H₀ generated by the closures of the smeared vertex operators Y(v, f), for v ∈ V homogeneous and f ∈ C_c^∞(I). V is strongly local when A_V(I₁) and A_V(I₂) commute for disjoint intervals. Then, with the positive-energy representation of Diff₊(S¹) integrating the Virasoro action and the vacuum Ω, I ↦ A_V(I) is the conformal net of V; that it satisfies the axioms is the Carpi–Kawahigashi–Longo–Weiner theorem.
>   Check 1. For the trivial VOA V = ℂ1 (c = 0), A_V is the trivial net.
>   Check 2. Isotony is immediate, since C_c^∞(I₁) ⊂ C_c^∞(I₂) for I₁ ⊂ I₂.
>   Check 3. The smeared vacuum field Y(1, f) is the scalar (2π)⁻¹∫f, so A_V(I) is unital.
>   Needs: Conformal net; VertexOperatorAlgebrasAndTensorCategories Layer 0 (conformal VOAs, Virasoro modes); OperatorTheory/UnboundedOperators (closures of unbounded operators).
>
> Layer 3: SU(N) coherent states, Husimi functions and Wehrl entropies
> - SU(N) coherent state (papers 1). In the symmetric tensor power H_M = ⊗^M_sym ℂ^N, carrying the irreducible representation R ↦ R^{⊗M} of SU(N), the coherent state of a unit vector v ∈ ℂ^N is the product vector v^{⊗M}, or the rank-one density operator |v^{⊗M}⟩⟨v^{⊗M}|; it depends only on [v] ∈ ℂP^{N−1}. Equivalently, e_R = (Rv₀)^{⊗M} for R ∈ SU(N): the orbit of the highest-weight vector v₀^{⊗M}. N = 2 gives the Bloch (spin M/2) coherent states.
>   Check 1. dim H_M = C(N + M − 1, M); for N = 2 it is M + 1, the spin-M/2 representation.
>   Check 2. ⟨v^{⊗M}, w^{⊗M}⟩ = ⟨v, w⟩^M, so |⟨e_v, e_w⟩|² = |⟨v, w⟩|^{2M}.
>   Check 3. Resolution of the identity: ∫_{SU(N)}|e_R⟩⟨e_R|dR = (dim H_M)⁻¹·1 for Haar probability measure, by Schur's lemma.
>   Check 4. For N = 2, M = 2, the symmetric vector (e₁⊗e₂ + e₂⊗e₁)/√2 is not of the form v⊗v, so not every unit vector of H_M is coherent.
>   Needs: QuantumFoundations §6.2 (the symmetric subspace); RepresentationTheory/CompactGroups (Haar measure, Schur's lemma); Mathlib: unitary groups and tensor powers.
> - Husimi function (papers 1). Let ρ be a density operator on a Hilbert space H, and (e_z)_{z∈Z} a family of unit coherent vectors with a resolution of the identity ∫_Z|e_z⟩⟨e_z|dμ(z) = 1. The Husimi function (lower or covariant symbol) of ρ is u_ρ(z) = ⟨e_z, ρe_z⟩ ∈ [0,1], a probability density for μ. For SU(N) coherent states in H_M it is the function R ↦ ⟨e_R, ρe_R⟩ on SU(N), constant on the fibres over ℂP^{N−1}, with integral 1/dim H_M against Haar probability measure. For Glauber coherent states it is the Husimi Q-function of SegalBargmannSpaceAndCoherentStates Layer 3.
>   Check 1. ∫u_ρ dμ = tr ρ = 1, by the resolution of the identity; in the SU(N) case, ∫u_ρ dR = 1/dim H_M.
>   Check 2. For ρ = |e_w⟩⟨e_w| in the SU(N) case, u_ρ(v) = |⟨v, w⟩|^{2M}, which equals 1 exactly at [v] = [w].
>   Check 3. Covariance: u_{R′ρR′*}(R) = u_ρ(R′⁻¹R).
>   Check 4. For a pure Glauber state |f⟩⟨f| and μ = π⁻¹d²α, the density against Lebesgue measure is π⁻¹|⟨ψ_α, f⟩|², the Example of SegalBargmannSpaceAndCoherentStates Layer 3.
>   Needs: SU(N) coherent state; QuantumFoundations §3.3 (density operators); SegalBargmannSpaceAndCoherentStates (pr 3282) Layer 3.
> - Wehrl entropy (papers 1). For a density operator ρ with Husimi function u_ρ on the coherent-state parameter space, and a measurable Φ: [0,1] → ℝ, the generalised Wehrl entropy in the SU(N) case is S_Φ(ρ) = ∫_{SU(N)}Φ(u_ρ(R))dR, against Haar probability measure. In general it is ∫_ZΦ(u_ρ)dμ. The Wehrl entropy is the case Φ(t) = −t log t, with μ normalised so that u_ρdμ is a probability measure; for SU(N) this is dim H_M times S_Φ.
>   Check 1. S_Φ(R′ρR′*) = S_Φ(ρ) for R′ ∈ SU(N), by invariance of Haar measure.
>   Check 2. For Φ(t) = t, S_Φ(ρ) = 1/dim H_M for every ρ.
>   Check 3. Qubit (N = 2, M = 1), ρ = |e₁⟩⟨e₁|: u_ρ(R) = |v₁|² is uniform on [0,1] under Haar measure, so the Wehrl entropy is 2∫_0^1(−t log t)dt = 1/2.
>   Check 4. For the maximally mixed state, u_ρ ≡ 1/dim H_M and S_Φ = Φ(1/dim H_M).
>   Needs: Husimi function; SU(N) coherent state; Mathlib: Haar measure and integration.
>
> Layer 4: Grassmann algebras, functions of even elements and Berezin integration
> - Function of an even element of a Grassmann algebra (papers 1). In a Grassmann algebra Λ = Λ_K(ξ₁, …, ξ_N), K = ℝ or ℂ, every element a splits as a = a₀ + n into its body a₀ ∈ K and its nilpotent soul n (n^{N+1} = 0). For an even element a and f smooth (or holomorphic) near a₀, f(a) = Σ_{k≥0} f^{(k)}(a₀)nᵏ/k!, a finite sum; for several commuting even elements one uses the multivariable Taylor expansion. This defines exponentials, square roots and inverses of even elements with suitable body.
>   Check 1. For odd generators ξ, η: √(1 − 2ξη) = 1 − ξη and (1 − ξη)⁻¹ = 1 + ξη, since (ξη)² = 0.
>   Check 2. exp(a + b) = exp(a)exp(b) for commuting even a, b; for instance exp(ξ₁η₁ + ξ₂η₂) = (1 + ξ₁η₁)(1 + ξ₂η₂).
>   Check 3. f ↦ f(a) is a K-algebra homomorphism from germs at a₀ to the even part of Λ, compatible with composition; an even element is invertible iff its body is nonzero.
>   Needs: Mathlib ExteriorAlgebra, Taylor polynomials, nilpotent elements.
> - Berezin integral (papers 1). For the Grassmann algebra generated by odd ξ_x, η_x (x in a finite ordered set Λ), the Berezin integral ∫∏_x dη_xdξ_x F is the linear functional returning the coefficient of the top monomial ∏_x ξ_xη_x of F, with the sign fixed by the chosen ordering of generators and differentials; equivalently it is the composite of the Grassmann derivatives ∂_{η_x}∂_{ξ_x} over all x. Integrands built from functions of even elements are integrated through their expansion in the generators.
>   Check 1. For one site, ∫dηdξ ξη = 1 and ∫dηdξ ηξ = −1, while 1, ξ and η integrate to 0.
>   Check 2. Gaussian integral: ∫∏_x dη_xdξ_x exp(Σ_{x,y} ξ_xA_{xy}η_y) = det A; for two sites the top coefficient is A₁₁A₂₂ − A₁₂A₂₁.
>   Check 3. Scaling: for one site, ∫dηdξ F(λξ, η) = λ∫dηdξ F(ξ, η), the inverse of the bosonic Jacobian rule; the integral of a Grassmann derivative ∂_{ξ_x}G vanishes.
>   Needs: Function of an even element of a Grassmann algebra; Mathlib ExteriorAlgebra (top degree, derivations); QuadraticMajoranaHamiltonians Layer 1 (Pfaffians, for real antisymmetric Gaussian integrals).
>
> Rules for this roadmap.
> - One place per notion: a notion that an existing roadmap or the library already defines is cited from there, with the section or declaration, and not defined again; where an existing section defines a narrower form, this roadmap states the general one and says so.
> - No gaps: if a definition here needs a notion that no roadmap and neither library states, the roadmap states that notion too, in a section of its own before the first use, with its own checks. Nothing is declared as missing.
> - Each definition is a numbered section with its own Needs line, so that a consumer can cite it alone.
> - Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short; a definition whose carriers are missing is a README target only.

### Why it matters for the library

> 6 research papers of the definitions census (872 papers of 2024 to 2026 in general and specialist journals) need these 21 definitions to state their main theorems, and no roadmap on main or in an open pull request states them (three independent readings of every roadmap). The most used: Pekar functional (2 papers), Fröhlich Hamiltonian (2 papers), Landau–Pekar effective mass (2 papers), Retarded Coulomb interaction (1 papers), Fröhlich polaron path measure (1 papers), Effective diffusion coefficient (1 papers).

### Known sources

> https://doi.org/10.1007/s00222-026-01407-7 — Bin Gui, Unbounded field operators in categorical extensions of conformal nets, Inventiones mathematicae 244 (2026), no. 3: uses Conformal net, Representation of a conformal net, Representation category of a conformal net, Split property, Strong additivity, μ-index of a conformal net
> https://doi.org/10.1007/s10240-024-00150-0 — Morris Brooks, Robert Seiringer, The Fröhlich polaron at strong coupling: Part II — Energy-momentum relation and effective mass, Publications mathématiques de l'IHÉS 140 (2024), no. 1: uses Pekar functional, Fröhlich Hamiltonian, Landau–Pekar effective mass, Pekar minimizer
> https://doi.org/10.1215/00127094-2023-0064 — Mark Sellke, Almost quartic lower bound for the Fröhlich polaron’s effective mass via Gaussian domination, Duke Mathematical Journal 173 (2024), no. 13: uses Retarded Coulomb interaction, Fröhlich polaron path measure, Effective diffusion coefficient, Effective mass of the Fröhlich polaron
> https://doi.org/10.1007/s00222-026-01440-6 — Morris Brooks, Proof of the Landau-Pekar formula for the effective mass of the polaron at strong coupling, Inventiones mathematicae 246 (2026), no. 3: uses Pekar functional, Fröhlich Hamiltonian, Landau–Pekar effective mass
> https://doi.org/10.1215/00127094-2025-0070 — Fabio Nicola, Federico Riccardi, Paolo Tilli, The Wehrl-type entropy conjecture for symmetric SU(N) coherent states: Cases of equality and stability, Duke Mathematical Journal 175 (2026), no. 12: uses SU(N) coherent state, Husimi function, Wehrl entropy
> https://doi.org/10.1007/s00222-024-01263-3 — Roland Bauerschmidt, Nicholas Crawford, Tyler Helmuth, Percolation transition for random forests in \(d\geqslant 3\), Inventiones mathematicae 237 (2024), no. 2: uses Function of an even element of a Grassmann algebra, Berezin integral

### Suggested name

> MathematicalQuantumTheoryDictionary

### Licence class of the sources

> Unknown
