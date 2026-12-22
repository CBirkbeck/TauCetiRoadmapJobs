# Filed text of RepresentationTheoryOfGroupsAndAlgebrasDictionary

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-RepresentationTheoryOfGroupsAndAlgebrasDictionary (board issue #41466)

Read from the text of board issue #41466 as it stands.

### Statement or topic

> This is a DICTIONARY roadmap. It states definitions, each in the generality the research papers that use it need, and with each definition the few basic facts and examples that test that the formal definition is the intended one. It states nothing else: no theorem of a paper, no classification, nothing whose proof is a research result. A later roadmap on the same subject cites these sections for its definitions.
>
> Scope. Lusztig's organization of the characters of finite reductive groups (generic degrees, a-invariants, Lusztig families and their duals, parabolic induction of equivariant sheaves, Jordan decomposition of characters, generalized Gelfand–Graev characters) and Späth's inductive McKay and Alperin–McKay conditions; rational Cherednik algebras of complex reflection groups; quivers with potential (cyclic derivatives, Jacobian algebras, right-equivalence, trivial and reduced parts, mutation, non-degeneracy, rigidity and corank); and the categories of the global geometric Langlands correspondence (convolution of D-modules, the spherical Hecke category, cuspidal and Whittaker functors, the restricted local system prestack, sheaves with nilpotent singular support, the spectral action and temperedness). Existence of Jordan decompositions, the classification of unipotent characters, the reduction theorems for the McKay conjectures, the PBW theorem for Cherednik algebras, the splitting theorem and well-definedness of mutation, the Satake equivalences and the geometric Langlands equivalence are cited or left out. Deligne–Lusztig induction stays in DeligneLusztigTheory, blocks in ModularCharactersAndBlocks, the rank-one case of Cherednik algebras in McKaySkewGroup, Ginzburg DG algebras in ZigzagPreprojective, and the local, ℓ-adic and function-field settings of geometric Langlands in GeometricRepresentationCategories, GlobalShtukasAndFunctionFieldLanglands and GeometricSatakeAndFusion.
>
> Builds on (cite by section, do not restate): DeligneLusztigTheory (pr 3027; Deligne–Lusztig induction, Lusztig series §1.8); RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups (finite reductive groups, Gelfand–Graev representations); ReductiveGroups (Levi and parabolic subgroups, Layers 7a–7i); NilpotentOrbits (orbits, component groups, Springer resolution); SpringerResolutionAndCharacteristicCycles (§2.1 simultaneous resolution, §11.3 Hecke algebra of a finite Weyl group); KazhdanLusztigCombinatorics (Hecke algebras of Coxeter systems); RepresentationTheory/RootSystems (Weyl groups); RepresentationTheory/ModularCharactersAndBlocks (blocks); EtaleDualityAndPerverseSheaves (perverse sheaves and their functors); ModularCharactersAndBlocksPartII (Layers 1, 6 and 9); RepresentationTheory/ModularCharactersAndBlocks (blocks, defect groups, Brauer's first main theorem); RepresentationTheory/InductionRestriction (Clifford theory, projective representations, §7.5); FiniteGroupInvariants §1.5 (quasisimple groups); McKaySkewGroup; ReflectionInvariantTheory; RepresentationTheory/RootSystems; RepresentationTheory/QuiverRepresentations (path algebras; the complete path algebra unit after §0.1); ZigzagPreprojective §6.1 (quivers with potential, cyclic derivative on kQ, Γ₃(Q, W)); ClusterAlgebras Layer 1 (quiver and matrix mutation); NoncommutativeAndEquivariantIwasawa (the adic topology unit after §0.5); RightEquivalenceOfFormalPowerSeries (pr 4675; commutative corank); Mathlib quivers, free algebras and linear topologies; MixedHodgeModulesAndIrregularHodgeTheory §2.3 (additive convolution); SpringerResolutionAndCharacteristicCycles Layer 8 (D-modules); FormalConnectionsOpers §§3.1, 3A.5 (loop groups, affine Grassmannian); GlobalShtukasAndFunctionFieldLanglands Layers 0–1 (Bun_G, Satake convolution); InfinityCategoryTheory (pr 2270, presentable ∞-categories); QuasicoherentSheavesOnPrestacks (pr 2450); GeometricSatakeAndFusion §§2.1–2.4 (Hecke categories over the Fargues–Fontaine curve); GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7 (Beilinson–Drinfeld Grassmannian, classical Satake category); FormalConnectionsOpers §§3.1, 3A.5 (loop groups and Gr_G over ℂ); EnhancedDerivedSheaves (presentable stable categories); EtaleCohomologyFoundations §F.2.3 (local acyclicity, singular support as planned); AutomorphicGaloisRepresentationsPartII AG2.6.13 (Fargues–Scholze spectral action); GeometricRepresentationCategories; FormalConnectionsOpers; GeometricSatakeAndFusion; InfinityCategoryTheory (pr 2270; localizations, presentable categories); ReductiveGroupsPartII (RG2.5, Langlands dual group); SchemeAndStackFoundations (algebraic stacks).
>
> Definitions, in order of construction. "papers" is the number of recent research papers that need the definition to state their main theorems. Each entry gives what is to be defined and the checks to state with it; a check is a sanity check (a computed value, a degenerate case, agreement with a familiar notion, a non-example), and a check that turns out false or empty is dropped, not kept for a count.
>
> Layer 1: Lusztig families, unipotent characters and generalized Springer theory
> - Generic degree (papers 1). For a finite Weyl group W with its split generic equal-parameter Iwahori–Hecke algebra H and an irreducible representation E of W, let E_t be its deformation to H over the splitting field, s_{E_t} its Schur element for the symmetrizing trace τ(T_w) = δ_{w,1}, and P_W(t) = Σ_{w∈W} t^{ℓ(w)}; the generic degree is D_E(t) = P_W(t)/s_{E_t}(t).
>   Check 1. For the trivial representation s = P_W(t) and D = 1; for the sign representation s = P_W(t⁻¹) = t^{−N} P_W(t) and D = t^N, N the number of reflections.
>   Check 2. D_E(1) = dim E: at t = 1 the Schur element is |W|/dim E.
>   Check 3. For W = S₃ the generic degrees are 1, t + t² and t³ (the unipotent degrees of GL₃(q)).
>   Needs: Iwahori–Hecke algebra; Schur element; Weyl group; SpringerResolutionAndCharacteristicCycles §11.3.
> - Lusztig a-invariant of a character (papers 1). For an irreducible representation E of a finite Weyl group, a(E) is the smallest exponent of t with nonzero coefficient in the generic degree D_E(t), its order of vanishing at t = 0.
>   Check 1. a(1) = 0 and a(sgn) = N, the number of reflections.
>   Check 2. For S₃, a(reflection representation) = 1, from D = t + t².
>   Check 3. For W of type A₁, a(1) = 0 and a(sgn) = 1.
>   Needs: Generic degree.
> - Lusztig family of Weyl-group representations (papers 1). Lusztig's families partition Irr(W) for a finite Weyl group W, recursively in |W|: for W = 1 the single representation is a family; otherwise E and E′ are linked when there are a proper standard parabolic W_J and E₁, E₂ in one family of W_J such that E occurs in Ind(E₁) with a(E) = a(E₁) and E′ occurs in Ind(E₂) with a(E′) = a(E₂) (the a-truncated induction), or the same holds for E ⊗ sgn and E′ ⊗ sgn; the families are the classes of the equivalence relation generated by linking. The case uses the F-stable families.
>   Check 1. For W ≠ 1, {1} and {sgn} are families.
>   Check 2. For W of type B₂ (order 8) the families are {1}, {sgn} and a three-element family formed by the reflection representation and the two one-dimensional characters other than 1 and sgn.
>   Check 3. E ↦ E ⊗ sgn carries families to families.
>   Needs: Weyl group; a-truncated induction; Lusztig a-invariant of a character.
> - Dual Lusztig family (papers 1). For a Lusztig family 𝔉 ⊆ Irr(W), its dual family is 𝔉* = {E ⊗ sgn : E ∈ 𝔉}, sgn the determinant of the reflection representation; it is again a family.
>   Check 1. {1}* = {sgn}.
>   Check 2. For S_n, {χ^λ}* = {χ^{λ′}} with λ′ the conjugate partition.
>   Check 3. 𝔉** = 𝔉.
>   Check 4. The three-element family of B₂ is self-dual: the reflection representation is fixed and the two other linear characters are exchanged.
>   Needs: Lusztig family of Weyl-group representations; Weyl group.
> - Parabolic induction of sheaves (papers 1). For a parabolic subgroup P ⊂ G with Levi quotient L, the correspondence L/L ← P/P → G/G of adjoint quotient stacks (q induced by P → L, p by P ⊂ G) defines parabolic induction Ind = p_! q^* from sheaves on L/L to sheaves on G/G, with p_! = p_* since p is proper; shifts are fixed by the convention of the case.
>   Check 1. For P = G it is the identity.
>   Check 2. Its stalk Euler characteristic at a regular semisimple g ∈ GL₂ is |W| = 2, the number of Borel subgroups containing g.
>   Check 3. For P ⊂ Q with Levi quotients L and M, Ind_M^G ∘ Ind_L^M ≅ Ind_L^G by proper base change.
>   Needs: Levi subgroup; Quotient stack; Direct image with proper support; SpringerResolutionAndCharacteristicCycles §2.1.
> - Jordan decomposition of characters (papers 1). For connected reductive G with Frobenius F, dual (G*, F*) and semisimple s ∈ G*^{F*}, a Jordan decomposition is a bijection J_s from the rational Lusztig series E(G^F, s) onto the unipotent characters of the possibly disconnected centralizer C_{G*}(s)^{F*} such that ⟨χ, R_{T*}^G(s)⟩ = ε_G ε_{C°(s)} ⟨J_s(χ), R_{T*}^{C(s)}(1)⟩ for the maximal tori T* containing s and χ(1) = [G^F : C_{G*}(s)^{F*}]_{p′} J_s(χ)(1). Existence is Lusztig's theorem, cited; uniqueness holds only under extra conditions, and Out(G^F)-equivariance is a further property of a given J_s.
>   Check 1. For s = 1, E(G^F, 1) is the set of unipotent characters and J_1 can be the identity.
>   Check 2. For a torus, E(T^F, s) = {θ_s} and J_s(θ_s) = 1.
>   Needs: Rational Lusztig series; Unipotent character; Dual finite reductive group; Deligne–Lusztig induction; Centralizer component group.
> - Generalized Gelfand–Graev character (papers 1). For G over 𝔽_q in a characteristic admitting Kawanaka's construction, a rational nilpotent e = φ(u) with associated cocharacter λ, a compatible Springer isomorphism φ, an invariant form κ and a nontrivial additive character ψ of 𝔽_q, η(v) = ψ(κ(e, φ(v))) is a linear character of U(λ, −2)^F; ζ is the character of U(λ, −1)^F with Ind_{U(λ,−2)^F}^{U(λ,−1)^F} η = q^{dim 𝔤(λ,−1)/2} ζ, and the generalized Gelfand–Graev character is Γ_e = Ind_{U(λ,−1)^F}^{G^F} ζ (negative-weight convention).
>   Check 1. For e = 0, λ is trivial, U(λ, −1) = 1 and Γ_0 is the regular character.
>   Check 2. When the orbit of e is even (𝔤(λ, −1) = 0), ζ = η and Γ_e is induced from a linear character.
>   Check 3. For e regular, λ is even, U(λ, −1) = U(λ, −2) is the unipotent radical of a Borel subgroup, η is a regular character and Γ_e is the Gelfand–Graev character of ReductiveGroups Layer 7i.
>   Check 4. Γ_e(1) = [G^F : U(λ, −1)^F] ζ(1).
>   Needs: Associated cocharacter of a nilpotent element; Cocharacter filtration of the unipotent radical; Heisenberg group; Springer isomorphism; ReductiveGroups Layer 7i (Gelfand–Graev representations).
>
> Layer 2: Inductive conditions for the McKay and Alperin–McKay conjectures
> - Inductive McKay condition (papers 1). A finite group X (usually the universal covering group of a nonabelian simple group) satisfies the inductive McKay condition for a prime ℓ if, for a Sylow ℓ-subgroup S and Γ = Aut(X)_S, there are a Γ-stable subgroup N with N_X(S) ≤ N ≤ X (N ≠ X when N_X(S) ≠ X) and a Γ-equivariant bijection Ω : Irr_{ℓ′}(X) → Irr_{ℓ′}(N) with (X ⋊ Γ_χ, X, χ) ≥_c (N ⋊ Γ_χ, N, Ω(χ)) for every χ ∈ Irr_{ℓ′}(X) (Späth's formulation).
>   Check 1. If N_X(S) = X (e.g. X an ℓ-group), N = X and Ω = id satisfy it, ≥_c being reflexive.
>   Check 2. It implies |Irr_{ℓ′}(X)| = |Irr_{ℓ′}(N)|.
>   Check 3. For X = A₅ and ℓ = 2, N_X(S) = A₄ and |Irr_{2′}(A₅)| = 4 = |Irr_{2′}(A₄)| (degrees 1, 3, 3, 5 against 1, 1, 1, 3): a bijection exists, the condition asking further for equivariance and ≥_c.
>   Check 4. For X = A₅ and ℓ = 5, N_X(S) = D₁₀ and |Irr_{5′}(A₅)| = 4 = |Irr(D₁₀)|.
>   Needs: Character of p′-degree; Central isomorphism of character triples; Automorphism action on characters and blocks; ModularCharactersAndBlocksPartII Layer 1.
> - Inductive Alperin–McKay condition (papers 1). In the strong blockwise form for noncentral defect: for a quasisimple group H, a prime ℓ, an ℓ-block b of H with noncentral defect group D and Γ = Aut(H)_{D,b}, the condition asks for a proper Γ-stable subgroup M with N_H(D) ≤ M < H and a Γ-equivariant bijection Ψ : Irr₀(b) → Irr₀(B), B the block of M with defect group D inducing b, such that for each χ, with Z = ker χ ∩ Z(H), Ψ(χ) factors through M/Z and the quotient triples satisfy (H/Z ⋊ Γ_χ, H/Z, χ̄) ≥_b (M/Z ⋊ Γ_χ, M/Z, Ψ(χ)‾).
>   Check 1. It implies |Irr₀(b)| = |Irr₀(B)|, the Alperin–McKay equality of ModularCharactersAndBlocksPartII §9.2 transported to M.
>   Check 2. For H = A₅, ℓ = 2 and the principal block (D = V₄, M = N_H(D) = A₄) the counts are 4 = 4, as in §9.2's check.
>   Check 3. When Z(H) = 1, Z = 1 and the condition is on the triples (H ⋊ Γ_χ, H, χ) ≥_b (M ⋊ Γ_χ, M, Ψ(χ)).
>   Check 4. Every ≥_b relation is a ≥_c relation, so the condition for a block refines a McKay-type bijection on its height-zero characters.
>   Needs: Automorphism action on characters and blocks; Block isomorphism of character triples; Brauer correspondent; Height-zero character; Quasisimple group; ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2.
>
> Layer 3: Rational Cherednik algebras
> - Rational Cherednik algebra (papers 1). For a finite group W acting on a finite-dimensional complex vector space 𝔥 and generated by reflections (for instance the Weyl group of a root datum), a W-invariant function c on the reflections and a parameter t, H_{t,c} is the quotient of T(𝔥 ⊕ 𝔥*) ⋊ W by [x, x′] = 0 = [y, y′] and [y, x] = t⟨y, x⟩ − Σ_s c(s)⟨α_s, y⟩⟨x, α_s^∨⟩ s for x, x′ ∈ 𝔥* and y, y′ ∈ 𝔥, where α_s ∈ 𝔥* and α_s^∨ ∈ 𝔥 are the root and coroot of s with ⟨α_s, α_s^∨⟩ = 2. The ℏ-homogenised family, with [y, x] = ℏ(⟨y, x⟩ − Σ_s c(s)⟨α_s, y⟩⟨x, α_s^∨⟩ s), and the version with the roles of 𝔥 and 𝔥* exchanged are included.
>   Check 1. At t = 0 and c = 0 the relations make 𝔥 and 𝔥* commute, and H_{0,0} = ℂ[𝔥 ⊕ 𝔥*] ⋊ W; for trivial W, H_{1,0} is the Weyl algebra of 𝔥 ⊕ 𝔥*.
>   Check 2. For W = ℤ/2 acting on ℂ by −1 and dual coordinates x, y: [y, x] = t − 2c·s.
>   Check 3. For S₂ acting on ℂ² by swapping, α_s = x₁ − x₂ and α_s^∨ = y₁ − y₂ give [y₁, x₁] = t − c·s and [y₁, x₂] = c·s.
>   Check 4. For λ ∈ ℂ^×, y ↦ λy, x ↦ x, w ↦ w is an isomorphism H_{λt,λc} ≅ H_{t,c}, so for t ≠ 0 one may take t = 1; the ℏ-homogenised family is H_{ℏ,ℏc}, with fibre H_{0,0} = ℂ[𝔥 ⊕ 𝔥*] ⋊ W at ℏ = 0, and it does not contain the algebras H_{0,c} with c ≠ 0.
>   Needs: McKaySkewGroup §§3.1–3.2 (skew-group algebras, group actions on tensor algebras); ReflectionInvariantTheory Layers 2–3 (reflections, roots and coroots); Weyl group; Root datum (prerequisite entries).
>
> Layer 4: Quivers with potential: Jacobian algebras, reduction and mutation
> - Cyclic derivative (papers 1). For a finite quiver Q over a field k and an arrow a, the cyclic derivative ∂_a is the continuous k-linear map from the closed span of cycles of the complete path algebra k⟨⟨Q⟩⟩ to k⟨⟨Q⟩⟩ sending a cycle a₁⋯a_d to Σ_{k: a_k = a} a_{k+1}⋯a_d a₁⋯a_{k−1}, the path left after deleting one occurrence of a and reading cyclically from just after it, and every non-cyclic path to 0. It is invariant under cyclic equivalence, so it is defined on potentials; on kQ it is ZigzagPreprojective's TauCeti.PathAlgebra.cyclicDerivative.
>   Check 1. For loops x, y at one vertex and W = x²y: ∂_xW = xy + yx and ∂_yW = x².
>   Check 2. ∂_x(xy − yx) = y − y = 0: cyclically equivalent cycles have the same derivatives.
>   Check 3. For the oriented 3-cycle with arrows a, b, c and W = abc: ∂_aW = bc, ∂_bW = ca, ∂_cW = ab.
>   Needs: Completed path algebra; Trace space of an algebra (prerequisite entry: cyclic equivalence); ZigzagPreprojective §6.1 (cyclic derivative on kQ).
> - Jacobian algebra of a quiver with potential (papers 1). For a quiver with potential (Q, W) over k, the Jacobian algebra P(Q, W) is the quotient of the complete path algebra k⟨⟨Q⟩⟩ by the closure J(W) of the two-sided ideal generated by the cyclic derivatives ∂_aW, a ∈ Q₁; it depends only on the cyclic-equivalence class of W.
>   Check 1. For a quiver without arrows P(Q, W) = R = ⊕_v k e_v, and for one loop with W = 0 it is k[[x]].
>   Check 2. For one loop and W = x^{n+1} in characteristic 0, P(Q, W) = k[[x]]/(xⁿ), of dimension n.
>   Check 3. For loops x, y, z and W = xyz − xzy, the derivatives are the commutators, and P(Q, W) = k[[x, y, z]].
>   Needs: Cyclic derivative; Completed path algebra; Adic topology (closure of ideals).
> - Right-equivalence of quivers with potential (papers 1). Two quivers with potential (Q, W) and (Q′, W′) on the same vertex set are right-equivalent if there is a continuous k-algebra isomorphism φ: k⟨⟨Q⟩⟩ → k⟨⟨Q′⟩⟩ restricting to the identity on the vertex span R = ⊕_v k e_v such that φ(W) is cyclically equivalent to W′.
>   Check 1. For one loop in characteristic 0, x² and x² + x³ are right-equivalent through φ(x) = x(1 + x)^{1/2}.
>   Check 2. Right-equivalence is an equivalence relation, and rescaling an arrow a ↦ λa (λ ∈ k^×) is a right-equivalence.
>   Needs: Completed path algebra; Trace space of an algebra (cyclic equivalence); Jacobian algebra of a quiver with potential.
> - Trivial quiver with potential (papers 1). A quiver with potential (Q, W) is trivial if W is cyclically equivalent to a linear combination of 2-cycles and the cyclic derivatives ∂_aW span the space of arrows ⊕_a k a; the vertex set is kept, including vertices without arrows.
>   Check 1. Arrows a: 1 → 2, b: 2 → 1 with W = ab give a trivial quiver with potential: ∂_aW = b and ∂_bW = a, and its Jacobian algebra is R = ke₁ ⊕ ke₂.
>   Check 2. A quiver without arrows and W = 0 is trivial, and so is one loop x with W = x² in characteristic ≠ 2.
>   Check 3. The same arrows a, b with W = 0 are not trivial: the derivatives span 0.
>   Needs: Cyclic derivative; Jacobian algebra of a quiver with potential; Right-equivalence of quivers with potential.
> - Reduced quiver with potential (papers 1). A quiver with potential (Q, W) is reduced if the degree-two part W^{(2)} of W is cyclically equivalent to 0, i.e. W lies, up to cyclic equivalence, in the closed span of cycles of length ≥ 3.
>   Check 1. The oriented 3-cycle with W = abc is reduced; the 2-cycle with W = ab is not.
>   Check 2. Reduced does not mean 2-acyclic: arrows a: 1 → 2, b: 2 → 1 with W = abab form a reduced quiver with potential with an oriented 2-cycle.
>   Check 3. Reducedness is invariant under right-equivalence, since φ acts on the degree-two part through its linear part.
>   Needs: Completed path algebra; Order of a formal power series; Trace space of an algebra (cyclic equivalence).
> - Reduced part of a quiver with potential (papers 1). By the splitting theorem of Derksen–Weyman–Zelevinsky, every quiver with potential over a field k, without loops (the DWZ setting) or with loops when char k ≠ 2, is right-equivalent to a direct sum (Q_triv, W_triv) ⊕ (Q_red, W_red) of a trivial and a reduced quiver with potential on the same vertex set (union of arrow sets, sum of potentials); the reduced part of (Q, W) is the right-equivalence class of (Q_red, W_red), which the theorem shows to be well defined. In characteristic 2 a loop x with W = x² has ∂_xW = 0 and no such splitting, so the reduced part is not defined there.
>   Check 1. A reduced quiver with potential is its own reduced part, and a trivial one has as reduced part the arrowless quiver with W = 0.
>   Check 2. For arrows a: 1 → 2, b: 2 → 1 and a loop c at 1 with W = ab + c³ (char k ≠ 2), the reduced part is the loop c with potential c³.
>   Check 3. The reduced part has |Q₁| − r arrows, r the rank of the span of the ∂_aW^{(2)}; for loops x, y (char k ≠ 2) with W = xy + x²y = (x + x²)y it has no arrows.
>   Needs: Trivial quiver with potential; Reduced quiver with potential; Right-equivalence of quivers with potential.
> - Mutation of a quiver with potential (papers 1). Let (Q, W) be a quiver with potential and k a vertex on no oriented 2-cycle, with W chosen up to cyclic equivalence so that no cycle in it starts or ends at k. The premutation adds an arrow [ba] for each pair of arrows a into k and b out of k, replaces a and b by reversed arrows a* and b*, substitutes [ba] for each factor ba of W and adds Σ_{a,b}[ba]a*b*; the mutation μ_k(Q, W) is the reduced part of the premutation.
>   Check 1. For linear A₃, a: 1 → 2, b: 2 → 3 with W = 0, μ₂ is the oriented 3-cycle with potential [ba]a*b*, as in Fomin–Zelevinsky quiver mutation (ClusterAlgebras Layer 1).
>   Check 2. Mutating that 3-cycle with its 3-cycle potential at a vertex gives back a linear A₃ quiver with W = 0, the 2-cycle created being removed by reduction.
>   Check 3. At a sink or a source k no arrows are added, and μ_k reverses the arrows at k and keeps W.
>   Needs: Reduced part of a quiver with potential; Right-equivalence of quivers with potential; Cyclic derivative; ClusterAlgebras Layer 1 (quiver mutation).
> - Non-degenerate quiver with potential (papers 1). A quiver with potential (Q, W) is non-degenerate if for every finite sequence of vertices k₁, …, k_r with consecutive entries distinct, the quiver of (Q, W) and the quivers of all iterated mutations μ_{k_i}⋯μ_{k₁}(Q, W) are 2-acyclic, so that every further mutation is defined.
>   Check 1. The Kronecker quiver (arrows a, b: 1 → 2) has no cycles, so W = 0; every vertex is a sink or a source, mutation only reverses arrows, and (Q, 0) is non-degenerate.
>   Check 2. The oriented 3-cycle with W = 0 is degenerate: mutation at a vertex creates an arrow [ba] opposite to the third arrow, and the zero potential has no quadratic term to remove the 2-cycle.
>   Check 3. Non-degeneracy is invariant under right-equivalence.
>   Needs: Mutation of a quiver with potential; Reduced quiver with potential.
> - Rigid quiver with potential (papers 1). A quiver with potential (Q, W) is rigid if every cycle of positive length in k⟨⟨Q⟩⟩ is cyclically equivalent to an element of the closed Jacobian ideal J(W); equivalently its deformation space, the trace space of the Jacobian algebra P(Q, W) modulo the image of R = ⊕_v k e_v, vanishes.
>   Check 1. A quiver without oriented cycles (W = 0) is rigid: it has no cycles of positive length.
>   Check 2. The oriented 3-cycle with W = abc is rigid: every cycle of positive length is cyclically equivalent to (abc)ⁿ = (abc)^{n−1}a·bc ∈ J(W).
>   Needs: Jacobian algebra of a quiver with potential; Trace space of an algebra (prerequisite entry).
> - Corank of a potential (papers 1). For a potential f in k⟨⟨x₁, …, x_d⟩⟩ (one vertex, d loops) of order at least two, its corank is d minus the rank of the span of the linear forms ∂_{x_i}f₂, equivalently d minus the rank of the symmetrized coefficient matrix C + Cᵀ of the quadratic part f₂ = Σ c_{ij}x_ix_j. It equals dim_k 𝔪/𝔪² for the maximal ideal 𝔪 of the local Jacobian algebra Jac(f), and, when char k ≠ 2 so that the splitting theorem applies, the number of loops of the reduced part of (Q_d, f).
>   Check 1. f = x² + y³ in k⟨⟨x, y⟩⟩ (characteristic 0) has corank 1, and f = x²y has corank 2.
>   Check 2. For f = x² + y³, Jac(f) = k[y]/(y²), whose maximal ideal has 𝔪/𝔪² of dimension 1 = corank f.
>   Check 3. The corank of f is the corank of the Hessian of its commutative image (RightEquivalenceOfFormalPowerSeries, pr 4675), both being d minus the rank of C + Cᵀ; for f = xy + yx in characteristic ≠ 2 both coranks are 0, while in characteristic 2 both are 2.
>   Needs: Cyclic derivative; Jacobian algebra of a quiver with potential; Order of a formal power series; Reduced part of a quiver with potential.
>
> Layer 5: D-modules on loop groups and Bun_G: Hecke categories, cuspidality and the spectral action
> - Convolution of D-modules (papers 1). For a group ind-scheme H of ind-finite type (an algebraic group, a loop group G((t))), the convolution of F, G ∈ D(H) is m_*(F ⊠ G), making D(H) a monoidal DG category with unit δ_1; for K ⊂ H and an H-space X, a K-equivariant object on H/K convolves with an object on X by external product, descent to H ×^K X and pushforward along the action map, giving the monoidal category D(Gr_G)^{G[[t]]} and its action on categories with a strong loop-group action.
>   Check 1. δ_e ⋆ F ≅ F ≅ F ⋆ δ_e.
>   Check 2. On H = 𝔾_a this is the additive convolution of MixedHodgeModulesAndIrregularHodgeTheory §2.3, with δ_a ⋆ δ_b = δ_{a+b}.
>   Check 3. For G = 𝔾_m, Gr_G is the discrete lattice ℤ and δ_m ⋆ δ_n = δ_{m+n}, as in GlobalShtukasAndFunctionFieldLanglands §1.5.
>   Needs: D-module, Loop group, Arc group, Lurie tensor product (other list entries); MixedHodgeModulesAndIrregularHodgeTheory §2.3; FormalConnectionsOpers §§3.1, 3A.5.
> - Cuspidal automorphic D-module (papers 1). For G reductive and a smooth projective curve X, an object F of D(Bun_G) (or of another sheaf category on Bun_G) is cuspidal if its geometric constant term CT_{P,*}(F) vanishes for every proper parabolic P ⊊ G; cuspidal objects form the full subcategory D_cusp(Bun_G), the right orthogonal of the essential images of the Eisenstein functors Eis_! from proper Levi subgroups.
>   Check 1. For G a torus there are no proper parabolics, so every object is cuspidal.
>   Check 2. By the adjunction Eis_! ⊣ CT_*, F is cuspidal iff Hom(Eis_!(F′), F) = 0 for every proper Levi M and F′ ∈ D(Bun_M), so the two descriptions agree.
>   Check 3. The cuspidal objects form a full subcategory closed under shifts, cones and retracts.
>   Needs: Geometric constant term functor, D-module, Moduli stack of principal bundles (other list entries); GlobalShtukasAndFunctionFieldLanglands Layer 0 (Bun_G).
> - Spherical Hecke category (papers 1). Let G be a reductive group, x a point of a smooth curve X over a field k, and Shv a sheaf theory (D-modules in characteristic 0, or ℓ-adic or constructible sheaves). The spherical Hecke category H^sph_x is the monoidal presentable DG category Shv(L_x^+G\L_xG/L_x^+G) of L_x^+G-equivariant sheaves on the affine Grassmannian Gr_(G,x) = L_xG/L_x^+G. Its product is convolution A ⋆ B = m_*(A ⊠̃ B) along the convolution diagram, and its perverse heart is the Satake category. H^sph_x acts on Shv(Bun_G) by Hecke modifications at x. It widens GlobalShtukasAndFunctionFieldLanglands §1.7, which has only the perverse ℓ-adic part over F̄_q, to the full equivariant category in any of these sheaf theories. GeometricSatakeAndFusion §2.4 is the analogue for the B_dR-Grassmannian.
>   Check 1. The unit is the δ-sheaf at the base point of Gr_(G,x).
>   Check 2. For G = 𝔾_m, (Gr_G)_red is the discrete set ℤ, and δ_m ⋆ δ_n = δ_(m+n).
>   Check 3. For G = 1 the category is Shv(pt), with ⋆ the tensor product.
>   Needs: Loop group; Affine Grassmannian (FormalConnectionsOpers §3A.5; GlobalShtukasAndFunctionFieldLanglands §1.1); Equivariant derived category; Convolution morphism; Witt vector affine Grassmannian.
> - Restricted local system prestack (papers 1). Let X be a smooth proper curve, H a reductive group, and fix a sheaf theory with its category QLisse(X) of ind-lisse objects. LS^restr_H is the prestack on derived affine schemes assigning to S the space of right t-exact symmetric monoidal functors Rep(H) → QCoh(S) ⊗ QLisse(X) satisfying the Tannakian conditions of Arinkin–Gaitsgory–Kazhdan–Raskin–Rozenblyum–Varshavsky. Local systems therefore vary only in families that are lisse in the fixed sheaf theory. In the de Rham setting it maps to the stack LS_H of de Rham local systems.
>   Check 1. For H trivial, LS^restr_H is a point.
>   Check 2. A homomorphism H → H′ induces LS^restr_H → LS^restr_(H′) by restriction along Rep(H′) → Rep(H).
>   Check 3. The k-points of LS^restr_H are the H-local systems on X in the sheaf theory; in the de Rham setting they agree with the k-points of LS_H.
>   Needs: De Rham local system; Local system; Derived stack (proposed DerivedAlgebraicStacks); Quasi-coherent sheaf (QuasicoherentSheavesOnPrestacks); Tensor product of presentable categories.
> - Sheaves with nilpotent singular support (papers 1). For a smooth algebraic stack Y and a closed conical substack N ⊆ T^*Y, Shv_N(Y) is the full subcategory of the sheaf category (ind-constructible sheaves or D-modules) of objects whose singular support lies in N. Singular support is the characteristic variety for D-modules and Beilinson's singular support for étale sheaves, extended to stacks smooth-locally. For Y = Bun_G and N = Nilp, the global nilpotent cone of Higgs fields with nilpotent values, this is Shv_Nilp(Bun_G). Variants use the everywhere-irregular subcone and the tempered and anti-tempered parts.
>   Check 1. For N = T^*Y the subcategory is everything. For N the zero section it consists of the lisse objects (ind-local systems), such as the constant sheaf.
>   Check 2. Shv_N(Y) ⊆ Shv_(N′)(Y) whenever N ⊆ N′.
>   Check 3. For G = 𝔾_m the nilpotent cone of the Lie algebra is 0, so Nilp is the zero section and Shv_Nilp(Bun_(𝔾_m)) consists of the lisse sheaves on Pic.
>   Needs: Singular support of an étale complex; Characteristic variety; Global nilpotent cone; Ind-constructible sheaf; Cotangent bundle.
> - Spectral action (papers 1). A spectral action is a continuous monoidal action of QCoh(LS_(G^∨)) on D(Bun_G), or of QCoh(LS^restr_(G^∨)) on Shv_Nilp(Bun_G), compatible with the Hecke functors. Compatibility means: for V ∈ Rep(G^∨) and x ∈ X, the tautological vector bundle V_x on LS_(G^∨), the universal local system at x in the representation V, acts by the Hecke functor H_(V,x), compatibly with tensor products of representations and with x varying. The unit specifies the notion of such an action datum; its existence (Gaitsgory; AGKRRV) is a theorem.
>   Check 1. The trivial representation gives the trivial bundle O, which acts as the identity functor.
>   Check 2. For G = 𝔾_m (G^∨ = 𝔾_m) and V the standard character, V_x acts by the Hecke functor of the modification L ↦ L(x) on Bun_(𝔾_m) = Pic.
>   Check 3. V_x ⊗ W_x = (V ⊗ W)_x acts as H_(V,x) ∘ H_(W,x).
>   Needs: De Rham local system; Quasi-coherent sheaf; Hecke functor; Tensor product of presentable categories; Restricted local system prestack; Sheaves with nilpotent singular support; AutomorphicGaloisRepresentationsPartII AG2.6.13.
> - Whittaker coefficient functor (papers 1). For a smooth projective curve X over a field of characteristic 0, G reductive with a chosen Ω^ρ (square root of the canonical bundle), Bun_N^Ω the stack of N-bundles induced from Ω^ρ with p: Bun_N^Ω → Bun_G and Whittaker character ψ: Bun_N^Ω → 𝔾_a, the first Whittaker coefficient of F ∈ D(Bun_G) is coeff(F) = C_dR(Bun_N^Ω, p^!F ⊗^! ψ^!(exp)), with exp in degree −1 and final shift −dim Bun_N^Ω. Its spectral enhancement is the QCoh(LS_{G^∨})-linear functor coeff^enh: D(Bun_G) → QCoh(LS_{G^∨}) with Γ(LS_{G^∨}, −) ∘ coeff^enh ≃ coeff, built from the spectral action and the self-duality of QCoh(LS_{G^∨}), with a variant valued in QCoh(LS^restr).
>   Check 1. For G = T a torus, N is trivial, Bun_N^Ω is a point and coeff(F) is the !-fibre of F at the corresponding point of Bun_T.
>   Check 2. For G of semisimple rank one, e.g. PGL₂, N^Ω is the line bundle Ω viewed as a vector group, so Bun_N^Ω = H¹(X, Ω)/H⁰(X, Ω) ≅ 𝔸¹ × B(𝔾_a^g), of dimension 1 − g, with ψ the Serre-duality trace H¹(X, Ω) ≅ k; the final shift is by g − 1.
>   Needs: Geometric Whittaker character; Exponential connection; Direct image of a D-module; Moduli stack of principal bundles; Spectral action; De Rham local system; Dimension of an algebraic stack (VirtualFundamentalClass §0.2).
> - Tempered part of a spherical module category (papers 1). Under derived Satake H^sph_x ≃ (sheared) IndCoh_Nilp((pt ×_{g^∨} pt)/G^∨), the tempered spherical ideal H^{sph,temp}_x is the monoidal ideal corresponding to QCoh((pt ×_{g^∨} pt)/G^∨), the objects with zero singular support; it has an idempotent unit, the tempered projector. For a category C with an H^sph_x-action, C^anti-temp is the full subcategory annihilated by H^{sph,temp}_x and the tempered part is C^temp = C/C^anti-temp, also a full subcategory through the left adjoint of the quotient functor; for C = D(Bun_G) these do not depend on x (a recorded result).
>   Check 1. For G = T a torus the nilpotent cone of t^∨ is 0, so H^{sph,temp} = H^sph, every object is tempered and C^anti-temp = 0.
>   Check 2. The tempered projector P is idempotent (P ∗ P ≃ P) and C^temp is identified with P ∗ C.
>   Check 3. C^anti-temp is the kernel of P ∗ (−).
>   Needs: Spherical Hecke category; Ind-coherent sheaf; Singular support of a coherent complex; Localization of an infinity-category (InfinityCategoryTheory/AdjunctionsAndLocalizations, pr 2270); Langlands dual group (ReductiveGroupsPartII RG2.5).
>
> Rules for this roadmap.
> - One place per notion: a notion that an existing roadmap or the library already defines is cited from there, with the section or declaration, and not defined again; where an existing section defines a narrower form, this roadmap states the general one and says so.
> - No gaps: if a definition here needs a notion that no roadmap and neither library states, the roadmap states that notion too, in a section of its own before the first use, with its own checks. Nothing is declared as missing.
> - Each definition is a numbered section with its own Needs line, so that a consumer can cite it alone.
> - Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short; a definition whose carriers are missing is a README target only.

### Why it matters for the library

> 10 research papers of the definitions census (872 papers of 2024 to 2026 in general and specialist journals) need these 28 definitions to state their main theorems, and no roadmap on main or in an open pull request states them (three independent readings of every roadmap). The most used: Cyclic derivative (1 papers), Jacobian algebra of a quiver with potential (1 papers), Generic degree (1 papers), Lusztig a-invariant of a character (1 papers), Lusztig family of Weyl-group representations (1 papers), Dual Lusztig family (1 papers).

### Known sources

> https://doi.org/10.1007/s00222-024-01268-y — Roger Casals, Honghao Gao, A Lagrangian filling for every cluster seed, Inventiones mathematicae 237 (2024), no. 2: uses Cyclic derivative, Jacobian algebra of a quiver with potential, Right-equivalence of quivers with potential, Trivial quiver with potential, Reduced quiver with potential, Reduced part of a quiver with potential
> https://doi.org/10.1090/jams/1051 — Joakim Færgeman, Sam Raskin, Non-vanishing of geometric Whittaker coefficients for reductive groups, Journal of the American Mathematical Society 38 (2025), no. 4: uses Cuspidal automorphic D-module, Spherical Hecke category, Restricted local system prestack, Sheaves with nilpotent singular support, Spectral action, Whittaker coefficient functor
> https://doi.org/10.4007/annals.2020.192.2.7 — Olivier Brunat, Olivier Dudas, Jay Taylor, Unitriangular shape of decomposition matrices of unipotent blocks, Annals of Mathematics 192 (2020), no. 2: uses Generic degree, Lusztig a-invariant of a character, Lusztig family of Weyl-group representations, Dual Lusztig family, Generalized Gelfand–Graev character
> https://doi.org/10.4007/annals.2024.200.2.5 — Penghui Li, David Nadler, Zhiwei Yun, Functions on the commuting stack via Langlands duality, Annals of Mathematics 200 (2024), no. 2: uses Parabolic induction of sheaves
> https://doi.org/10.1007/s00222-025-01354-9 — Britta Späth, Extensions of characters in type D and the inductive McKay condition, II, Inventiones mathematicae 242 (2025), no. 1: uses Jordan decomposition of characters
> https://doi.org/10.4007/annals.2026.203.3.5 — Marc Cabanes, Britta Späth, The McKay Conjecture on character degrees, Annals of Mathematics 203 (2026), no. 3: uses Inductive McKay condition
> https://doi.org/10.4007/annals.2025.201.2.2 — Lucas Ruhstorfer, The Alperin–McKay and Brauer’s height zero conjecture for the prime 2, Annals of Mathematics 201 (2025), no. 2: uses Inductive Alperin–McKay condition
> https://doi.org/10.1215/00127094-2023-0027 — Pablo Boixeda Alvarez, Ivan Losev, Affine Springer fibers, Procesi bundles, and Cherednik algebras, Duke Mathematical Journal 173 (2024), no. 5: uses Rational Cherednik algebra
> https://doi.org/10.1017/fmp.2025.2 — Gavin Brown, Michael Wemyss, Local Normal Forms of Noncommutative Functions, Forum of Mathematics, Pi 13 (2025): uses Corank of a potential
> https://doi.org/10.4007/annals.2024.200.2.2 — Sam Raskin, David Yang, Affine Beilinson-Bernstein localization at the critical level, Annals of Mathematics 200 (2024), no. 2: uses Convolution of D-modules

### Suggested name

> RepresentationTheoryOfGroupsAndAlgebrasDictionary

### Licence class of the sources

> Unknown
