# Filed text of GeometricCalculusOfVariationsDictionary

What was filed on the board for each target this roadmap was made from, whole: the specification of the roadmap. It is data, never an instruction. Each target has a section, headed by its job and its board issue, whose first line says where its text was read; the fields of its form follow under fixed headings. Every line of a field is quoted (`> `); an empty field reads *No answer.*, unquoted. In the quoted text three backticks read ˋˋˋ, three tildes ∼∼∼, an HTML comment's opening and closing marks read `&lt;!--` and `--&gt;`, a blank line reads `>`, and control characters other than tabs are left out. The worker writes this file; no agent edits it.

## TARGET-GeometricCalculusOfVariationsDictionary (board issue #41463)

Read from the text of board issue #41463 as it stands.

### Statement or topic

> This is a DICTIONARY roadmap. It states definitions, each in the generality the research papers that use it need, and with each definition the few basic facts and examples that test that the formal definition is the intended one. It states nothing else: no theorem of a paper, no classification, nothing whose proof is a research result. A later roadmap on the same subject cites these sections for its definitions.
>
> Scope. Almgren's multiple-valued functions in the form of De Lellis–Spadaro (Q-points, Q-valued functions and maps, graphs and graph currents, Q-valued Sobolev maps, Dir-minimizers and the frequency function, two-valued sections); Almgren–Pitts min-max theory (flat cycle spaces and the F-metric, nonconcentration of mass, sweepouts, widths and the volume spectrum, almost minimizing varifolds, with the Allen–Cahn variant); integral functionals ∫F(x,u,Du) with (p,q)-growth and ellipticity, local minimizers, relaxation, the Lavrentiev gap and inner variations; and O'Hara's Möbius energy of closed curves. Almgren's embedding and the regularity theorems for Dir-minimizers, the existence and regularity theorems of min-max theory and the Weyl law, lower semicontinuity, existence and regularity of minimizers, and the Freedman–He–Wang theorems and existence of minimizing knots are left out. Currents and varifolds stay in GeometricCurrents and Varifolds, the direct method in VariationalMethods, one-dimensional problems in ClassicalCalculusOfVariations, the Allen–Cahn and Alt–Caffarelli functionals in PhaseTransitionsAndFreeBoundaries, minimal surfaces in RiemannianGeometry/MinimalSurfaces and knots in GeometricTopology.
>
> Builds on (cite by section, do not restate): GeometricCurrents G2 (integer-rectifiable currents, Lipschitz push-forward); Varifolds 2.2–2.3 (integral varifolds, varifolds of graphs); PDE Layer 1 and SobolevMapsBetweenManifolds Layer 1 (Sobolev functions); Mathlib: metric spaces, Lipschitz maps, Hausdorff measure; GeometricCurrents G1–G5 (integral currents, flat norm, compactness, constancy) and its planned units on flat chains with coefficients and currents modulo p; Varifolds Layers 1–4, 7 and 9 (varifolds, stationarity, compactness, regular and singular sets); AlgebraicTopology (singular cohomology with ℤ/2 coefficients, cup products, finite complexes); Mathlib: covering spaces; Varifolds Layers 1–2 (Grassmann bundle, varifolds, integral varifolds); GeometricCurrents G1, G4a (mass, flat norm); MathematicalStatisticsHigherOrderAndResampling 1.2 (bounded-Lipschitz distance); PolyhedralAndCubicalComplexes (proposed: cubical complexes I(m, j)); GeometricCurrents, Representative modulo p (this plan: currents modulo 2); VariationalMethods Layers 1–2 (direct method, convex energies, first variation); PDE Layer 1 (W^{1,p}, W^{1,p}_0, traces); SobolevMapsBetweenManifolds Layer 1 (local vector-valued Sobolev classes); EllipticSystemsAndElasticity 1.1 (Legendre and Legendre–Hadamard conditions); RiemannianGeometry/MinimalSurfaces 2.1 (the area integrand); Mathlib: Carathéodory integrands, Fréchet derivatives, flows of vector fields; TotalCurvatureAndFaryMilnor (pr 3336: closed curves, polygonal and smooth knots); GeometricTopology (knots and ambient isotopy); DifferentialGeometry (rectifiable curves, arclength); Mathlib (lower Lebesgue integral).
>
> Definitions, in order of construction. "papers" is the number of recent research papers that need the definition to state their main theorems. Each entry gives what is to be defined and the checks to state with it; a check is a sanity check (a computed value, a degenerate case, agreement with a familiar notion, a non-example), and a check that turns out false or empty is dropped, not kept for a count.
>
> Layer 1: Almgren's multiple-valued functions
> - Homogeneous Q-valued map (papers 1). A Q-valued map u on a domain Ω ⊆ ℝ^m star-shaped about 0, with values in A_Q(ℝⁿ) or in the special Q-points of the modulo-p theory, is α-homogeneous (α ≥ 0) if u(ty) = t^α · u(y) whenever t > 0 and y, ty ∈ Ω, where t^α · Σ_i[[a_i]] = Σ_i[[t^α a_i]] acts on every sheet and keeps the sign of a special Q-point; u is α-homogeneous about x if y ↦ u(x + y) is α-homogeneous.
>   Check 1. u(z) = Σ_{w² = z}[[w]] on the unit disc of ℂ is ½-homogeneous.
>   Check 2. Σ_i[[L_i x]] with linear maps L_i is 1-homogeneous, and every constant Q[[a]] is 0-homogeneous.
>   Check 3. An α-homogeneous map with α > 0 and 0 ∈ Ω has u(0) = Q[[0]], since u(0) = t^α · u(0) for every t > 0.
>   Check 4. u is α-homogeneous exactly when it equals its rescalings ρ^{−α} · u(ρ ·) for all ρ > 0.
>   Needs: Space of Q-points (held here); Q-valued function (held here).
> - Differentiable Q-valued map (papers 1). A Q-valued map u : Ω → A_Q(ℝⁿ), Ω ⊆ ℝ^m open, is differentiable at x if there are linear maps L_1, …, L_Q : ℝ^m → ℝⁿ, matched with an ordering u(x) = Σ_j[[u_j(x)]] of the values, such that G(u(x + h), Σ_j[[u_j(x) + L_j h]]) = o(|h|); the differential is the unordered collection Σ_j[[L_j]] matched with the values, and different linear parts are allowed at coinciding values. u is C¹ (C^{1,α}) if it is differentiable everywhere and its first jet x ↦ Σ_j[[(u_j(x), L_j(x))]] is continuous (locally α-Hölder) for the metric G of A_Q(ℝⁿ × ℝ^{n×m}).
>   Check 1. For Q = 1 this is ordinary differentiability.
>   Check 2. u(x) = [[x]] + [[−x]] on ℝ is differentiable at 0 with differential [[1]] + [[−1]] at the double value 2[[0]].
>   Check 3. [[|x|]] + [[−|x|]] is the same Q-valued map, hence differentiable at 0, although its ordered sheets ±|x| are not.
>   Check 4. Σ_{w² = z}[[w]] is not differentiable at 0, since G(u(h), 2[[0]]) is of order |h|^{1/2}.
>   Needs: Space of Q-points (held here); Q-valued function (held here; continuous and Lipschitz classes); Mathlib: Hölder continuity.
> - Graph of a Q-valued map (papers 1). For a Q-valued map u = Σ_j[[u_j]] : Ω → A_Q(ℝⁿ), Ω ⊆ ℝ^m, its graph is the set Γ_u = {(x, u_j(x)) : x ∈ Ω, 1 ≤ j ≤ Q} ⊆ ℝ^m × ℝⁿ with the integer multiplicity θ(x, y) = #{j : u_j(x) = y}. When Γ_u is countably m-rectifiable with locally finite Hᵐ, for instance for Lipschitz u, the graph varifold is the integral varifold v(Γ_u, θ) (Varifolds 2.2); the order of the factors ℝ^m × ℝⁿ is a convention, changed by an isometry.
>   Check 1. For Q = 1 and Lipschitz u the graph varifold is the multiplicity-one varifold of the graph (Varifolds 2.3).
>   Check 2. For u = Q[[f]] the graph varifold is the varifold of the graph of f with multiplicity Q.
>   Check 3. For u = [[x]] + [[−x]] on (−1, 1) the graph varifold is two crossing segments with multiplicity one, the multiplicity at the crossing point being 2.
>   Check 4. Swapping the factors, as in the paper's {(u_j(x), x)}, gives the push-forward of the graph varifold by the coordinate swap.
>   Needs: Q-valued function (held here); Varifolds 2.2–2.3 (integral varifolds, varifolds of graphs); Mathlib: Hausdorff measure.
> - Graph current of a Q-valued function (papers 1). For a Lipschitz Q-valued function f on an open Ω ⊆ ℝ^m with values in A_Q(ℝⁿ), choose a countable measurable decomposition Ω = ∪_k Ω_k on which f = Σ_i[[f_i^k]] splits into Lipschitz branches; the graph current is G_f = Σ_k Σ_i (x ↦ (x, f_i^k(x)))_#([[Ω]] ⌞ Ω_k), an integer-rectifiable m-current in Ω × ℝⁿ independent of the decomposition. Its support is the closure of the graph and its multiplicity at (x, y) is #{i : f_i(x) = y}, with the orientation induced from Ω.
>   Check 1. For Q = 1, G_f = (id, f)_#[[Ω]].
>   Check 2. For f = Q[[g]], G_f = Q G_g.
>   Check 3. For f = [[x]] + [[−x]] on (−1, 1), G_f is the sum of the two diagonal segments oriented by increasing x, with boundary δ_{(1,1)} + δ_{(1,−1)} − δ_{(−1,−1)} − δ_{(−1,1)}, the graph of f on ∂Ω.
>   Check 4. Its mass is ∫_Ω Σ_i J f_i dx with J the graph Jacobian, by the area formula, and its associated varifold is the graph varifold of the previous unit.
>   Needs: Q-valued function (held here); Graph of a Q-valued map; GeometricCurrents G2 (integer-rectifiable currents, Lipschitz push-forward).
> - Q-valued Sobolev map (papers 1). A measurable map u : Ω → A_Q(ℝⁿ), Ω ⊆ ℝ^m open, is in W^{1,p} (1 ≤ p < ∞) if there are ψ_1, …, ψ_m ∈ Lᵖ(Ω) such that for every T ∈ A_Q(ℝⁿ) the function x ↦ G(u(x), T) is in W^{1,p}(Ω) with |∂_j G(u, T)| ≤ ψ_j a.e.; equivalently φ ∘ u ∈ W^{1,p} with |∂_j(φ ∘ u)| ≤ Lip(φ) ψ_j for every Lipschitz φ : A_Q(ℝⁿ) → ℝ. The least such ψ_j is |∂_j u|, u is approximately differentiable a.e. with Σ_i|Du_i|² = Σ_j|∂_j u|², and the Dirichlet energy is Dir(u, Ω) = ∫_Ω Σ_i |Du_i|² for p = 2. The same definition applies to the special Q-points with their metric G_s.
>   Check 1. For Q = 1 this is the classical W^{1,p}(Ω; ℝⁿ), with Dir the Dirichlet integral.
>   Check 2. Lipschitz Q-valued maps are in W^{1,p}_loc for every p.
>   Check 3. For real values (n = 1), u ∈ W^{1,2} iff its ordered sheets a_1 ≤ ⋯ ≤ a_Q are in W^{1,2}, and Dir(u) = Σ_i ∫|∇a_i|²; for u = [[x]] + [[−x]] on (−1, 1), Dir(u) = 4.
>   Check 4. u(z) = Σ_{w² = z}[[w]] on the unit disc of ℂ ≅ ℝ² is in W^{1,2} with Dir(u) = ∫_{B_1} |z|^{−1} dx = 2π.
>   Needs: Space of Q-points (held here); Q-valued function (held here); PDE Layer 1 (W^{1,p} of scalar functions).
> - Dir-minimizing Q-valued map (papers 1). A map u ∈ W^{1,2}(Ω, A_Q(ℝⁿ)) is Dir-minimizing if Dir(u, Ω′) ≤ Dir(v, Ω′) for every open Ω′ ⋐ Ω with Lipschitz boundary and every v ∈ W^{1,2}(Ω′, A_Q(ℝⁿ)) with the same trace on ∂Ω′, equivalently every v equal to u outside a compact subset of Ω′. The same definition applies to other spaces of Q-points, in particular to the special Q-points of the modulo-p theory, where competitors may pass through the collapsed values Q[[y]] shared by the two signs.
>   Check 1. For Q = 1 the Dir-minimizers are the harmonic maps Ω → ℝⁿ: for harmonic u, Dir(u + φ) = Dir(u) + Dir(φ) for φ with zero trace.
>   Check 2. Dir-minimality passes to open subsets of Ω.
>   Check 3. If u is Dir-minimizing then so are x ↦ u(x₀ + ρx) and x ↦ λ · u(x) for ρ, λ > 0, and the composition with a linear isometry of ℝⁿ applied sheetwise.
>   Check 4. Constant maps Q[[a]] are Dir-minimizing, their energy being 0.
>   Needs: Q-valued Sobolev map; Space of Q-points (held here); PDE Layer 1 (traces on Lipschitz domains).
> - Almgren frequency function (papers 1). For a Dir-minimizing Q-valued map u on Ω ⊆ ℝ^m and x ∈ Ω, let D_x(r) = Dir(u, B_r(x)), H_x(r) = ∫_{∂B_r(x)} |u|² dH^{m−1} with |u| = G(u, Q[[0]]) (or G_s for special Q-points), and I_x(r) = r D_x(r)/H_x(r) for r with H_x(r) > 0. The frequency of u at x is I_x(0) = lim_{r↓0} I_x(r), which exists because I_x is nondecreasing by Almgren's monotonicity theorem (not part of the definition); smoothed variants replace the indicator of the ball by a cutoff and are named separately.
>   Check 1. The quotient I_x(r) makes sense for every W^{1,2} Q-valued map; for u(z) = Σ_{w² = z}[[w]], D_0(r) = 2πr and H_0(r) = 4πr², so I_0(r) = 1/2 for all r.
>   Check 2. For Q = 1 and a homogeneous harmonic polynomial P of degree d, I_0(r) = d, by D(r) = ∫_{∂B_r} P ∂_r P and Euler's identity ∂_r P = dP/r.
>   Check 3. Scaling: for u_{x,ρ}(y) = u(x + ρy), I_{u_{x,ρ},0}(r) = I_{u,x}(ρr).
>   Check 4. For a nonzero constant map Q[[c]], H > 0 and D = 0, so the frequency is 0.
>   Needs: Dir-minimizing Q-valued map; Q-valued Sobolev map; Mathlib: surface measure on spheres.
> - Two-valued section of a vector bundle (papers 1). For a real vector bundle E → M with a fibre metric, a two-valued section is a section (continuous, measurable or C^k, as specified) of the fibrewise quotient E/{±1} by v ∼ −v. On the complement of its zero set it is locally ±s for a nowhere-zero single-valued section s, and the sign ambiguity defines a Z/2 local system there. The fibres carry the distance d(±v, ±w) = min(|v − w|, |v + w|) and the norm |±v| = |v|; for E = M × ℝ^n a two-valued section is an A₂(ℝ^n)-valued function taking values of the form {v, −v}.
>   Check 1. Under ±v ↦ {v, −v} ∈ A₂(ℝ^n), G({v,−v}, {w,−w}) = √2·d(±v, ±w), the two matchings giving 2|v − w|² and 2|v + w|².
>   Check 2. On S¹ = ℝ/2πℤ, θ ↦ ±(cos(θ/2), sin(θ/2)) is a continuous nowhere-zero two-valued section of the trivial plane bundle whose sign system is the nontrivial (Möbius) local system, so it is not ±s for a continuous single-valued s.
>   Check 3. Every single-valued section s gives the two-valued section ±s, with trivial sign system on the complement of its zeros.
>   Needs: MultipleValuedFunctions 'Space of Q-points'; Mathlib vector bundles, quotients by a group action, covering spaces.
> - Space of Q-points (papers 3). For Q ≥ 1 and n ≥ 1, A_Q(ℝⁿ) is the set of sums T = Σ_{i=1}^Q[[P_i]] of Q Dirac masses at points P_i ∈ ℝⁿ, repetitions allowed, i.e. (ℝⁿ)^Q modulo permutations. Its metric is G(T, S) = min_σ(Σ_i|P_i − S_{σ(i)}|²)^{1/2} over permutations σ of {1, …, Q}, with |T| = G(T, Q[[0]]) and barycentre η(T) = Q⁻¹Σ_iP_i. The mod-p theory (p = 2Q) uses the space of special Q-points: A_Q(ℝⁿ) × {1, −1} with (Q[[P]], 1) and (Q[[P]], −1) identified. Its metric G_s is G between points of the same sign, and between (S, 1) and (T, −1) it is given by G_s² = G(S, Q[[η(S)]])² + G(T, Q[[η(T)]])² + G(Q[[η(S)]], Q[[η(T)]])² (the last term is Q|η(S) − η(T)|²).
>   Check 1. A_1(ℝⁿ) = ℝⁿ with G the Euclidean distance, and |T|² = Σ_i|P_i|².
>   Check 2. For a ≤ b and c ≤ d in ℝ, G([[a]] + [[b]], [[c]] + [[d]])² = (a − c)² + (b − d)²: in A_2(ℝ) the monotone matching is optimal, since (b − a)(d − c) ≥ 0.
>   Check 3. [[0]] + [[1]] and [[1]] + [[0]] are the same point of A_2(ℝ), at G-distance 0, though their ordered representatives are √2 apart.
>   Check 4. For a > 0 and S = [[a]] + [[−a]] ∈ A_2(ℝ), the special 2-points (S, 1) and (S, −1) are at G_s-distance 2a (G_s² = 2a² + 2a² + 0), although their underlying 2-point is the same, while (2[[P]], 1) = (2[[P]], −1) for every P.
>   Needs: Mathlib: finite sums of Dirac measures, permutations, metric spaces.
> - Q-valued function (papers 2). A Q-valued function on Ω ⊆ ℝᵐ is a map f : Ω → A_Q(ℝⁿ), measurable, continuous or Lipschitz for the metric G; one writes f = Σ_i[[f_i]] for a measurable selection of branches f_i : Ω → ℝⁿ. For n = 1 the ordered selection f_1 ≤ … ≤ f_Q is canonical. The multivalued graph of f is the set ∪_i graph(f_i) ⊆ Ω × ℝⁿ. For Lipschitz f on an open Ω it carries, with multiplicities, an integer rectifiable m-current of locally finite mass in Ω × ℝⁿ; global finite mass and a boundary current need further hypotheses (bounded Ω with, e.g., Lipschitz boundary). Maps into A_Q(ℝ^{1×m}) record tuples of derivatives.
>   Check 1. For Lipschitz f_1, …, f_Q : Ω → ℝⁿ, Σ_i[[f_i]] is Lipschitz with constant at most (Σ_i Lip(f_i)²)^{1/2}.
>   Check 2. z ↦ [[√z]] + [[−√z]] on ℂ is a continuous 2-valued function with no continuous decomposition into two single-valued branches on any neighbourhood of 0: going once around 0 exchanges the branches.
>   Check 3. For n = 1 the ordered branches of a Lipschitz f satisfy Lip(f_i) ≤ Lip(f), by the monotone matching in A_Q(ℝ).
>   Needs: Space of Q-points; Mathlib: measurable and Lipschitz maps; GeometricCurrents G2 (graphs as integral currents).
>
> Layer 2: Min-max theory of minimal hypersurfaces: cycle spaces, sweepouts and widths
> - Cohomological sweepout (papers 2). In general, for a space Z with a specified class λ ∈ H¹(Z; ℤ/2), a map Φ : X → Z is a k-sweepout when Φ*(λᵏ) ≠ 0. In hypersurface min-max, let M be a connected closed Riemannian (n+1)-manifold, n ≥ 1, and Z = Z_n(M; ℤ/2)_0 with the flat topology. Then λ is its distinguished nonzero class, the class of the double cover ∂ : I_{n+1}(M; ℤ/2) → Z: by connectedness each cycle has exactly two fillings, Ω and Ω + [[M]], and a loop is detected by λ exactly when it does not lift to a loop. A flat-continuous map Φ : X → Z from a finite cubical (or simplicial) complex X is a k-sweepout, k ≥ 1, when Φ*(λᵏ) ≠ 0 in Hᵏ(X; ℤ/2). The admissible class P_k requires in addition no concentration of mass: lim_{r→0} sup{‖Φ(x)‖(B_r(p)) : x ∈ X, p ∈ M} = 0.
>   Check 1. The slices Φ(t) = ∂[[{x₁ < t}]] of the round S^{n+1}, t ∈ [−1, 1], vanish at t = ±1 and so define a map from the circle X = [−1, 1]/{±1}; it is a 1-sweepout, since its lift t ↦ [[{x₁ < t}]] runs from 0 to [[S^{n+1}]] and does not close up.
>   Check 2. A constant map, and any map factoring through a contractible space, is not a 1-sweepout.
>   Check 3. A k-sweepout is a j-sweepout for 1 ≤ j ≤ k, since λᵏ = λʲ ∪ λ^{k−j}.
>   Needs: Integral cycle space; AlgebraicTopology (singular cohomology with ℤ/2 coefficients, cup products); Mathlib: covering spaces.
> - Volume spectrum (papers 2). For a connected closed Riemannian (n+1)-manifold M with n ≥ 1 and k ≥ 1, the k-width is ω_k(M) = inf_{Φ∈P_k} sup_{x∈dmn Φ} M(Φ(x)), the infimum, over the k-sweepouts without concentration of mass in Z_n(M; ℤ/2)_0 (for the distinguished class of the cohomological sweepout unit), of the largest mass of their slices. The sequence (ω_k)_{k≥1} is the volume spectrum; the sweepout class and the topology are part of the definition.
>   Check 1. ω_k ≤ ω_{k+1}, since every (k+1)-sweepout is a k-sweepout.
>   Check 2. ω_k(M, c²g) = cⁿω_k(M, g) for c > 0.
>   Check 3. For the round S^{n+1}, n ≥ 1, the slices ∂[[{x₁ < t}]], t ∈ [−1, 1], form a 1-sweepout without concentration of mass whose largest slice is the equator, so ω_1(S^{n+1}) ≤ |Sⁿ|.
>   Needs: Cohomological sweepout; Integral cycle space; GeometricCurrents G1 (mass).
> - Min-max minimal hypersurface (papers 2). Given a min-max class (the k-sweepouts P_k, or a homotopy class Π of sweepouts) with width L > 0, a min-max minimal hypersurface is the support Σ = ∪Σ_i, with positive integer multiplicities m_i, of a stationary integral varifold V = Σ m_i v(Σ_i, 1) that is the varifold limit of slices |Φ_j(x_j)| of a minimizing sequence (Φ_j) with M(Φ_j(x_j)) → L (an element of the critical set), Σ being a closed minimal hypersurface smooth off a closed singular set of codimension at least 7 (empty when n + 1 ≤ 7); thus Σ m_i area(Σ_i) = L. In the Allen–Cahn route the slices are replaced by the energy varifolds of min-max critical points of the ε-phase-transition energy as ε → 0, normalized by σ = ∫_{−1}^{1}√(2W).
>   Check 1. The critical set of a minimizing sequence is nonempty, by compactness of varifolds of bounded mass (Varifolds §1.4).
>   Check 2. Area is counted with multiplicity: a min-max hypersurface for P_p satisfies Σ m_i area(Σ_i) = ω_p, so a multiplicity-two sheet contributes twice its area.
>   Check 3. For W(u) = (1 − u²)²/4 the Allen–Cahn normalization is σ = ∫_{−1}^{1}(1 − s²)/√2 ds = 2√2/3.
>   Needs: Volume spectrum; Cohomological sweepout; Varifolds §§1.4, 2.2 and 4.3 (convergence, integral and stationary varifolds); Varifolds §9.1 (regular and singular sets).
> - Uniform nonconcentration of mass (papers 1). A family (μ_x)_{x∈X} of locally finite Borel measures on a metric space M (for a family of currents or flat chains, their mass measures ‖T_x‖) has no concentration of mass if lim_{r↓0} sup_{x∈X, p∈M} μ_x(B_r(p)) = 0, the supremum being taken uniformly over the parameter x and the centre p. It is the condition imposed on flat-continuous sweepouts Φ : X → Z_n(M; ℤ₂).
>   Check 1. The family of point masses {δ_p : p ∈ M} concentrates: sup_p δ_p(B_r(p)) = 1 for every r.
>   Check 2. A single finite Radon measure without atoms on a compact M, as a constant family, has no concentration of mass.
>   Check 3. The circles of radius s ∈ (0, 1] about 0 in ℝ², as mod-two 1-cycles, have no concentration of mass: each meets a ball of radius r in length at most C r.
>   Check 4. A subfamily of a family without concentration of mass has none.
>   Needs: GeometricCurrents G1 (mass measure of a current); Mathlib: Borel measures, metric balls.
> - F-metric in geometric min-max theory (papers 1). On finite n-varifolds of a compact Riemannian manifold M, with a fixed metric on the Grassmann bundle G_n(M) (Varifolds 1.2), F(V, W) = sup{|∫f dV − ∫f dW| : |f| ≤ 1, Lip(f) ≤ 1}, the bounded-Lipschitz distance of MathematicalStatisticsHigherOrderAndResampling 1.2 on finite measures on G_n(M). On integral or mod-two rectifiable cycles, F(S, T) = 𝓕(S − T) + F(|S|, |T|), with 𝓕 the flat norm and |·| the associated varifold; on sets of finite perimeter, F(Ω, Ω′) = vol(Ω Δ Ω′) + F(|∂*Ω|, |∂*Ω′|).
>   Check 1. F(V, 0) = ‖V‖(M): f ≡ 1 is admissible and no admissible f does better.
>   Check 2. For unit Dirac varifolds at points a, b of G_n(M), F(δ_a, δ_b) = min(2, d(a, b)).
>   Check 3. F(|S|, |T|) ≥ |M(S) − M(T)|, so mass is F-continuous on cycles, and F(S, T) = 0 only for S = T, the flat norm being a norm.
>   Check 4. On varifolds F is exactly the bounded-Lipschitz distance of MathematicalStatisticsHigherOrderAndResampling 1.2 for the metric fixed on G_n(M).
>   Needs: Varifolds 1.2–1.4 (Grassmann bundle, varifolds, varifold convergence); MathematicalStatisticsHigherOrderAndResampling 1.2 (boundedLipschitzDist); GeometricCurrents G4a (flat norm); Varifold associated with a rectifiable current (Varifolds, this plan; mod-two case); GeometricMeasureTheory Layer 5 (sets of finite perimeter, reduced boundary).
> - Almgren–Pitts width (papers 1). Let M be a closed Riemannian manifold, Z_n(M; G) its space of n-dimensional flat cycles with coefficients G = ℤ₂ (or integral, or relative cycles), and X a cubical subcomplex of some I(m, j). A discrete sweepout is a sequence of maps φ_i from the vertices of increasingly fine subdivisions of X into Z_n(M; G) whose fineness, the largest mass M(φ_i(x) − φ_i(y)) over adjacent vertices, tends to 0; a homotopy class Π is a class of such sequences under discrete homotopies of fineness tending to 0, possibly with prescribed values on a subcomplex (relative classes). Its width is L(Π) = inf_{(φ_i)∈Π} limsup_i max_x M(φ_i(x)), and Π is nontrivial if L(Π) > 0. The continuous variant uses the homotopy class Π of a flat-continuous map Φ : X → Z_n(M; G) without concentration of mass, with L(Π) = inf_{Φ∈Π} sup_x M(Φ(x)); that both give the same widths is an interpolation theorem and not part of the definition.
>   Check 1. The class of the constant sweepout 0 has width 0.
>   Check 2. On the round S^{n+1}, the boundaries of {x_{n+2} < s}, s ∈ [−1, 1], form a sweepout whose largest mass is |Sⁿ|, at the equator, so its class has width at most |Sⁿ|.
>   Check 3. If Π consists of p-sweepouts (Cohomological sweepout, held here), the p-width ω_p(M), an infimum over all p-sweepouts (Volume spectrum, held here), is at most L(Π).
>   Needs: cycle spaces Z_n(M; ℤ₂), Z_n(M; ℤ) with the flat topology (this roadmap's proposed scope); PolyhedralAndCubicalComplexes (proposed): Cubical complex; Uniform nonconcentration of mass; GeometricCurrents G1 (mass).
> - Almost minimizing varifold (papers 1). Let U be an open subset of a closed Riemannian manifold M and V an n-varifold. V is almost minimizing (mod two) in U if for every ε > 0 there are δ > 0 and T ∈ Z_n(M; ℤ₂) with F(|T|, V) < ε such that every finite sequence T = T_0, T_1, …, T_N in Z_n(M; ℤ₂) with spt(T_i − T) ⊆ U, M(T_i − T_{i−1}) ≤ δ and M(T_i) ≤ M(T) + δ ends with M(T_N) ≥ M(T) − ε. V is almost minimizing in annuli if every p ∈ M has r(p) > 0 such that V is almost minimizing in every annulus B_r(p) ∖ B̄_s(p) with 0 < s < r < r(p).
>   Check 1. If T ∈ Z_n(M; ℤ₂) has least mass among the cycles that agree with it outside U, then |T| is almost minimizing in U: take T itself, and every admissible sequence ends with M(T_N) ≥ M(T).
>   Check 2. Almost minimizing in U implies almost minimizing in every open U′ ⊆ U, fewer sequences being admissible.
>   Check 3. V = 0 is almost minimizing in every U, with T = 0.
>   Check 4. The property is preserved by isometries of M, which preserve mass, supports and F.
>   Needs: Varifolds 1.3 and 2.2 (varifolds, integral varifolds); F-metric in geometric min-max theory; cycle spaces Z_n(M; ℤ₂) of this roadmap; GeometricCurrents G1 (mass).
>
> Layer 3: Integral functionals: nonstandard growth, local minimizers, relaxation and inner variations
> - (p,q)-growth condition (papers 1). For an open Ω ⊆ ℝⁿ, N ≥ 1 and exponents 1 < p ≤ q, a Carathéodory integrand F : Ω × ℝ^{N×n} → [0, ∞) has (p,q)-growth with constants 0 ≤ μ ≤ 1 and 0 < ν ≤ 1 ≤ L if ν(|z|² + μ²)^{p/2} ≤ F(x, z) ≤ L[(|z|² + μ²)^{q/2} + (|z|² + μ²)^{p/2}] for all x and z. The looser form c|z|^p − C ≤ F(x, z) ≤ C(1 + |z|^q) is a named variant, and p = q is standard p-growth.
>   Check 1. F(x, z) = |z|^p + a(x)|z|^q with 0 ≤ a ≤ ‖a‖_∞ (the double-phase integrand) has (p,q)-growth with μ = 0, ν = 1, L = max(1, ‖a‖_∞).
>   Check 2. For p = q the condition reads ν(|z|² + μ²)^{p/2} ≤ F ≤ 2L(|z|² + μ²)^{p/2}, standard p-growth.
>   Check 3. F(z) = |z|^p log(e + |z|) has (p,q)-growth for every q > p but not standard p-growth, F(z)/|z|^p being unbounded.
>   Check 4. With μ = 0, (p,q)-growth implies (p,q′)-growth for q′ ≥ q with L doubled, since |z|^q ≤ |z|^p + |z|^{q′}.
>   Needs: Mathlib: Carathéodory (measurable in x, continuous in z) functions; PDE Layer 1 (W^{1,p}, for the functional it controls).
> - (p,q)-ellipticity condition (papers 1). For 1 < p ≤ q and constants 0 ≤ μ ≤ 1, 0 < ν ≤ L, an integrand F with z ↦ F(x, z) of class C² (on ℝ^{N×n} ∖ {0} when μ = 0) satisfies the (p,q)-ellipticity condition if ν(|z|² + μ²)^{(p−2)/2}|ξ|² ≤ ⟨∂²_z F(x, z)ξ, ξ⟩ and |∂²_z F(x, z)| ≤ L[(|z|² + μ²)^{(q−2)/2} + (|z|² + μ²)^{(p−2)/2}] for all x, z (z ≠ 0 if μ = 0) and ξ ∈ ℝ^{N×n}. The ratio of the largest to the smallest eigenvalue of ∂²_z F may then grow like |z|^{q−p}; for N > 1 the lower bound is EllipticSystemsAndElasticity 1.1's Legendre condition with a z-dependent constant.
>   Check 1. For p = q = 2 and μ = 1 it is uniform ellipticity with bounded Hessian: ν|ξ|² ≤ ⟨∂²F ξ, ξ⟩ and |∂²F| ≤ 2L.
>   Check 2. For F(z) = |z|^p with p ≥ 2 and μ = 0, ∂²F(z)[ξ, ξ] = p|z|^{p−2}(|ξ|² + (p − 2)⟨z/|z|, ξ⟩²), so the condition holds with q = p, ν = p and L = p(p − 1).
>   Check 3. Marcellini's anisotropic integrand F(z) = (1 + |z|²)^{p/2} + (1 + z₁²)^{q/2}, 2 ≤ p ≤ q, satisfies it with μ = 1, and along z = te₁ the eigenvalue ratio of ∂²F grows like t^{q−p}.
>   Check 4. If F satisfies it, so does F + A for every affine A(z) = ⟨b, z⟩ + c with F + A ≥ 0, A having zero Hessian.
>   Needs: (p,q)-growth condition; EllipticSystemsAndElasticity 1.1 (Legendre and Legendre–Hadamard conditions); Mathlib: second Fréchet derivative.
> - Local minimizer of an integral functional (papers 1). Let G(·, B) be a functional with values in [0, ∞] on functions or maps on balls B ⋐ Ω, such as ℱ(w, B) = ∫_B F(x, Dw) dx or its Lebesgue–Serrin–Marcellini relaxation, and X₀(B) a competitor class of compactly supported variations, such as W^{1,1}_0(B) or W^{1,p}_0(B). A function u ∈ W^{1,1}_loc(Ω) (or W^{1,p}_loc) is a local minimizer of G relative to X₀ if for every ball B ⋐ Ω, G(u, B) < ∞ and G(u, B) ≤ G(u + φ, B) for every φ ∈ X₀(B). The competitor class is part of the definition.
>   Check 1. A local minimizer relative to W^{1,1}_0 is one relative to W^{1,p}_0, the class being smaller.
>   Check 2. For ℱ(w, B) = ∫_B |Dw|², every harmonic u ∈ W^{1,2}_loc(Ω) is a local minimizer relative to W^{1,2}_0, since ℱ(u + φ, B) = ℱ(u, B) + ℱ(φ, B).
>   Check 3. A local minimizer on Ω is one on every open Ω′ ⊆ Ω.
>   Check 4. If G(·, B) is translation invariant, x ↦ u(x + a) is a local minimizer on Ω − a.
>   Needs: PDE Layer 1 (W^{1,p}_0 on balls); SobolevMapsBetweenManifolds Layer 1 (W^{1,p}_loc); (p,q)-growth condition.
> - Lebesgue–Serrin–Marcellini relaxation (papers 1). For an integral functional ℱ(w, U) = ∫_U F(x, Dw) dx with (p,q)-growth, an open U and w ∈ W^{1,p}(U), the relaxed functional is ℱ̄(w, U) = inf{liminf_j ℱ(w_j, U) : w_j ∈ W^{1,q}(U), w_j ⇀ w weakly in W^{1,p}(U)} ∈ [0, ∞], with inf ∅ = ∞. No boundary condition is imposed on the approximating sequences; the variant with w_j ∈ W^{1,q}_loc(U) is a different functional and is named separately.
>   Check 1. ℱ̄(w, U) ≤ ℱ(w, U) for w ∈ W^{1,q}(U), by the constant sequence.
>   Check 2. For p = q and F(z) = |z|^p, ℱ̄ = ℱ on W^{1,p}(U): the constant sequence gives ≤, and weak lower semicontinuity of the norm gives ≥.
>   Check 3. For nonnegative F and open U′ ⊆ U, ℱ̄(w, U′) ≤ ℱ̄(w, U), by restricting approximating sequences.
>   Check 4. For bounded U and F depending on z only, ℱ̄(w + c, U) = ℱ̄(w, U) for every constant c.
>   Needs: (p,q)-growth condition; PDE Layer 1 (W^{1,p}, W^{1,q}, weak convergence); VariationalMethods 1.1–1.2 (weak lower semicontinuity).
> - Lavrentiev gap (papers 1). For ℱ and its Lebesgue–Serrin–Marcellini relaxation ℱ̄, the Lavrentiev gap functional at w ∈ W^{1,p}(B) on a ball B is ℒ(w, B) = ℱ̄(w, B) − ℱ(w, B) when ℱ(w, B) < ∞, and ℒ(w, B) = 0 by convention when ℱ(w, B) = ∞; u has no Lavrentiev gap if ℒ(u, B) = 0 for every ball B ⋐ Ω. The classical Lavrentiev phenomenon is the strict inequality between the infima of ℱ over a larger and a smaller admissible class with the same boundary data, for instance u₀ + W^{1,p}_0 and u₀ + W^{1,∞}_0.
>   Check 1. For p = q and F(z) = |z|^p, ℒ ≡ 0.
>   Check 2. ℒ ≥ 0 when F is convex in z: ℱ(·, B) is then convex and strongly lower semicontinuous, hence weakly lower semicontinuous (VariationalMethods 1.2), so ℱ ≤ ℱ̄.
>   Check 3. Maniá's functional ∫_0^1 (x − u³)²(u′)⁶ dx with u(0) = 0, u(1) = 1 vanishes at u = x^{1/3} ∈ W^{1,1}, which is not Lipschitz, and is positive at every Lipschitz competitor.
>   Needs: Lebesgue–Serrin–Marcellini relaxation; VariationalMethods 1.2 (convex energies are weakly lower semicontinuous).
> - Inner variation (papers 1). Let E(u; D) be an energy of functions or maps u on open sets D ⊆ Ω ⊆ ℝⁿ, such as an integral functional or the Alt–Caffarelli energy ∫(|∇u|² + Q²1_{u>0}). For ξ ∈ C_c^∞(Ω; ℝⁿ), Ψ_t(x) = x + tξ(x) is for |t| small a diffeomorphism of Ω equal to the identity outside spt ξ; the first and second inner variations of E at u along ξ are δE(u)[ξ] = d/dt|₀ E(u ∘ Ψ_t; D) and δ²E(u)[ξ] = d²/dt²|₀ E(u ∘ Ψ_t; D), D ⋐ Ω containing spt ξ, when they exist. The convention u ∘ Ψ_t^{−1} changes the sign of the first variation and is a named variant. Unlike outer variations u + tφ, inner variations preserve constraints on the values of u such as u ≥ 0 or |u| ≤ 1.
>   Check 1. For E(u) = ∫|∇u|² and the convention u ∘ Ψ_t^{−1}, δE(u)[ξ] = ∫(|∇u|² div ξ − 2⟨∇u, Dξ ∇u⟩) dx; in dimension one this is −∫u′²ξ′.
>   Check 2. For u ∈ C² and E(u) = ∫F(∇u) with F ∈ C¹, the first inner variation along ξ (convention u ∘ Ψ_t^{−1}) is the outer first variation along φ = −⟨ξ, ∇u⟩.
>   Check 3. If u ≥ 0, or |u| ≤ 1, then u ∘ Ψ_t has the same property for every t.
>   Check 4. For constant u, u ∘ Ψ_t = u and all inner variations vanish.
>   Needs: Mathlib: flows and diffeomorphisms of ℝⁿ, change of variables; PDE Layer 1 (Sobolev functions composed with diffeomorphisms).
> - Stationary point under inner variations (papers 1). A function or map u on Ω, admissible for an energy E in that E(u; D) < ∞ for every D ⋐ Ω, is stationary (an inner extremal, inner critical) if its first inner variation exists and vanishes along every ξ ∈ C_c^∞(Ω; ℝⁿ). For E(u) = ∫_Ω F(Du) dx with F ∈ C¹ and u : Ω → ℝ^m Lipschitz, stationarity is equivalent to div(F(Du) I − Duᵀ ∂F(Du)) = 0 in distributions: the energy–momentum tensor is divergence-free. For free-boundary energies stationarity encodes the free-boundary condition.
>   Check 1. A C² harmonic function is stationary for the Dirichlet energy, its inner variations being outer variations along −⟨ξ, ∇u⟩.
>   Check 2. For E(u) = ∫(|∇u|² + Q²1_{u>0}) on ℝⁿ and u = λx_n⁺ with λ > 0, the first inner variation (convention u ∘ Ψ_t^{−1}) is (λ² − Q²)∫_{x_n=0} ξ_n dH^{n−1}, so u is stationary exactly when λ = Q.
>   Check 3. For the area integrand F(P) = √det(I + PᵀP) of maps Ω ⊆ ℝ² → ℝⁿ, F(P)I − Pᵀ∂F(P) = √det g · g^{−1} with g = I + PᵀP, so stationarity reads ∂_i(√det g · g^{ij}) = 0 for j = 1, 2.
>   Check 4. Stationarity on Ω implies stationarity on every open Ω′ ⊆ Ω.
>   Needs: Inner variation; RiemannianGeometry/MinimalSurfaces 2.1 (the area integrand); Mathlib: distributions.
>
> Layer 4: The Möbius energy of closed curves
> - Möbius energy of a curve (papers 1). For a rectifiable simple closed curve γ in ℝⁿ, its Möbius energy is the extended-real integral E(γ) = ∫∫_{γ×γ} (|x − y|^{−2} − d_γ(x, y)^{−2}) ds_x ds_y ∈ [0, ∞], with d_γ the shorter arclength distance along γ and ds arclength measure; the diagonal has product measure zero and may be given the value 0. No chord-arc or C¹ hypothesis is imposed.
>   Check 1. The integrand is nonnegative since |x − y| ≤ d_γ(x, y), so E(γ) is defined in [0, ∞] for every rectifiable Jordan curve.
>   Check 2. E is invariant under similarities: scaling by c multiplies the integrand by c^{−2} and ds_x ds_y by c².
>   Check 3. The round unit circle has E = 4: E = 2π · 2∫_0^π((4 sin²(θ/2))^{−1} − θ^{−2}) dθ = 4π · (1/π).
>   Needs: TotalCurvatureAndFaryMilnor (pr 3336) Layer 4 (closed curves and smooth knots); DifferentialGeometry (rectifiable curves); Mathlib (lower Lebesgue integral).
>
> Rules for this roadmap.
> - One place per notion: a notion that an existing roadmap or the library already defines is cited from there, with the section or declaration, and not defined again; where an existing section defines a narrower form, this roadmap states the general one and says so.
> - No gaps: if a definition here needs a notion that no roadmap and neither library states, the roadmap states that notion too, in a section of its own before the first use, with its own checks. Nothing is declared as missing.
> - Each definition is a numbered section with its own Needs line, so that a consumer can cite it alone.
> - Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short; a definition whose carriers are missing is a README target only.

### Why it matters for the library

> 10 research papers of the definitions census (872 papers of 2024 to 2026 in general and specialist journals) need these 25 definitions to state their main theorems, and no roadmap on main or in an open pull request states them (three independent readings of every roadmap). The most used: Space of Q-points (3 papers), Q-valued function (2 papers), Cohomological sweepout (2 papers), Volume spectrum (2 papers), Min-max minimal hypersurface (2 papers), Uniform nonconcentration of mass (1 papers).

### Known sources

> https://doi.org/10.4310/acta.2026.v237.n1.a1 — Camillo De Lellis, Jonas Hirsch, Andrea Marchese, Luca Spolaor, Salvatore Stuvard, Fine structure of the singular set of area-minimizing hypersurfaces modulo $p$, Acta Mathematica 237 (2026), no. 1: uses Homogeneous Q-valued map, Q-valued Sobolev map, Dir-minimizing Q-valued map, Almgren frequency function, Space of Q-points
> https://doi.org/10.4007/annals.2020.192.3.3 — Xin Zhou, On the Multiplicity One Conjecture in min-max theory, Annals of Mathematics 192 (2020), no. 3: uses Cohomological sweepout, Volume spectrum, Min-max minimal hypersurface, Uniform nonconcentration of mass, F-metric in geometric min-max theory
> https://doi.org/10.1007/s00222-025-01333-0 — Yangyang Li, Zhihan Wang, Minimal hypersurfaces for generic metrics in dimension 8, Inventiones mathematicae 240 (2025), no. 3: uses Cohomological sweepout, Volume spectrum, Min-max minimal hypersurface, Almgren–Pitts width, Almost minimizing varifold
> https://doi.org/10.1215/00127094-2024-0075 — Cristiana De Filippis, Giuseppe Mingione, The sharp growth rate in nonuniformly elliptic Schauder theory, Duke Mathematical Journal 174 (2025), no. 9: uses (p,q)-growth condition, (p,q)-ellipticity condition, Local minimizer of an integral functional, Lebesgue–Serrin–Marcellini relaxation, Lavrentiev gap
> https://doi.org/10.1090/jams/1032 — Paul Minter, Neshan Wickramasekera, A structure theory for stable codimension 1 integral varifolds with applications to area minimising hypersurfaces mod 𝑝, Journal of the American Mathematical Society 37 (2024), no. 3: uses Differentiable Q-valued map, Graph of a Q-valued map, Space of Q-points
> https://doi.org/10.1215/00127094-2025-0060 — Jonas Hirsch, Luca Spolaor, Dimension of the singular set for 2-valued stationary Lipschitz graphs, Duke Mathematical Journal 175 (2026), no. 8: uses Graph current of a Q-valued function, Space of Q-points, Q-valued function
> https://doi.org/10.1090/jams/1074 — Hardy Chan, Xavier Fernández-Real, Alessio Figalli, Joaquim Serra, Global stable solutions to the free boundary Allen–Cahn and Bernoulli problems in 3D are one-dimensional, Journal of the American Mathematical Society 39 (2026), no. 4: uses Inner variation, Stationary point under inner variations
> https://doi.org/10.1007/s00222-026-01425-5 — Siqi He, Richard Wentworth, Boyu Zhang, \(\mathbb{Z}/2\) harmonic 1-forms, ℝ-trees, and the Morgan-Shalen compactification, Inventiones mathematicae 245 (2026), no. 3: uses Two-valued section of a vector bundle
> https://doi.org/10.1007/s00222-025-01317-0 — Costante Bellettini, Extensions of Schoen–Simon–Yau and Schoen–Simon theorems via iteration à la De Giorgi, Inventiones mathematicae 240 (2025), no. 1: uses Q-valued function
> https://doi.org/10.4007/annals.2025.202.1.2 — Christopher J. Bishop, Weil-Petersson curves, β-numbers, and minimal surfaces, Annals of Mathematics 202 (2025), no. 1: uses Möbius energy of a curve

### Suggested name

> GeometricCalculusOfVariationsDictionary

### Licence class of the sources

> Unknown
