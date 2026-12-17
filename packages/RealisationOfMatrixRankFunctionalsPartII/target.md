Verdict: part-ii
Name: RealisationOfMatrixRankFunctionalsPartII
Base: RealisationOfMatrixRankFunctionals
Owner: none

# Realisation of matrix rank functionals, Part II: log indices of lattice words, comparison and uniqueness of closed realisations, their symmetries, and scalar laws at a prime

Filed as board issue #36931. The filed text has eight sections (§§1–8). Six of its statements are already planned elsewhere on the board, and this brief does not plan them again:

- filed §1(b) (flowing families), §3 (the lattice system of a shift-preorder functional), §4 (the closed-system realisation, the filed main theorem), §5 (closed realisations of a column functional), §8(a) (transport of a scalar law along a densely generating family) and §8(c) in its general form and its trivial case are EntropyProfilesAndGaussianModelsPartII 6.1–6.5. That roadmap is a package accepted on the board, and it is the last entry of the merge order (position 501). Its README says that the layer "belongs with" this roadmap, and its Scope leaves two things to this roadmap: the action of the renaming group on a closed realisation and the scalar condition at a prime.
- filed §1(a) is mostly owned by suppliers: the distance δ(A, B) = rel(A, B) + rel(B, A), its completeness and the contraction inequalities are ContinuousRankLatticesAndFiltrations 10.1; rank–nullity for nested subspaces is LatticeSystemsWithRealScalingAndPlaces 3.3(a); the δ-bounds for ∩, +, images, preimages and words are RealisationOfMatrixRankFunctionals 3.3.

What is left is not planned anywhere, and three open targets cite it (Consumers): additivity of rel on direct sums and the continuity of rel (filed §1(a), remainder), log indices of lattice words and their rigidity (§2), actions from dense generation (§6), symmetries of closed realisations (§7) and the scalar condition at a prime (§8(b), and §8(c) at a prime). It continues RealisationOfMatrixRankFunctionals in that roadmap's own direction: lattice words, their normal forms and dense generation (base Layers 2–3) are carried from finite-mass systems to lattice and closed systems, and the realisations of shift-preorder functionals (base Layer 9) are studied in closed systems. The base's own Scope assigns "the closed-system realisation of shift-preorder functionals, the rigidity of log indices of lattice words, and actions and scalar laws from dense generation" to this Part II. So the verdict is `part-ii`, with the filed name.

The generality catches (G1–G8 below) add one theorem the filed text does not have: a comparison theorem between two closed systems (T4), which makes the closed realisations of EntropyProfilesAndGaussianModelsPartII 6.3 and 6.4 unique up to a unique isomorphism (T5(a), T6(b)).

## Numbering used in this brief

- **Targets.** T1–T8 are this brief's own numbers. The filed sections map to owners as follows.

| Filed section | Owner |
| --- | --- |
| §1(a): δ is a complete metric; contraction bounds for ∩, +, images, preimages | ContinuousRankLatticesAndFiltrations 10.1; RealisationOfMatrixRankFunctionals 3.3 |
| §1(a): rank–nullity for D ⊆ Y | LatticeSystemsWithRealScalingAndPlaces 3.3(a) |
| §1(a): additivity of rel on ⊕ and powers; continuity of rel; closed inclusion | T1 (here) |
| §1(b): flowing families | EntropyProfilesAndGaussianModelsPartII 6.1 |
| §2(a): log index of a lattice word | T2 (here) |
| §2(b): rigidity | T3 (here) |
| §3: the lattice system of a shift-preorder functional | EntropyProfilesAndGaussianModelsPartII 6.2 |
| §4: the closed-system realisation | EntropyProfilesAndGaussianModelsPartII 6.3; its uniqueness is T5(a) (here) |
| §5: closed realisations of a column functional | EntropyProfilesAndGaussianModelsPartII 6.4; tag form T6(a), uniqueness T6(b) (here) |
| §6: actions from dense generation | T4 (here), generalised |
| §7(a): symmetries of a closed realisation | T5(b) (here) |
| §7(b): the renaming group on a closed realisation | T6(c) (here) |
| §8(a): transport of a scalar law | EntropyProfilesAndGaussianModelsPartII 6.5(a) |
| §8(b): powers of a prime | T7 (here), generalised |
| §8(c): general (q, t) law; trivial condition for J | EntropyProfilesAndGaussianModelsPartII 6.5(b), 6.5(c) |
| §8(c): the scalar condition at ℓ for Δ_ℓ | T8 (here) |
| §8 Checks: 0·o is never scale_t(o) | EntropyProfilesAndGaussianModelsPartII 6.5, Checks |

The consumers cite the filed numbers. The design must publish this table (in its report, as LatticeSystemsWithRealScalingAndPlaces did after its red-team round) and say in its Scope where filed §§1(b), 3, 4, 5 and 8(a) live.

- **Suppliers are cited by their design numbers**, as their packages publish them: ContinuousRankLatticesAndFiltrations (CRL, roadmap pull request #6941), RealisationOfMatrixRankFunctionals (RMRF, #7014), LatticeSystemsWithRealScalingAndPlaces (LSRSP, #7030), EntropyProfilesAndGaussianModels (EPGM, board package; base 8.3 = CA, 8.4 = PD and GF, 8.5 = closure conditions) and EntropyProfilesAndGaussianModelsPartII (EPGM2, board package, branch `PKG-EntropyProfilesAndGaussianModelsPartII`, head c15407798). The filed citations translate as: CRL §§3–4 → CRL 9.1–9.3, 10.1–10.2; RMRF §5 → RMRF 9.1–9.2, §5(c) → 9.4, §5(d) → 9.5, §6 → 2.1–2.3, §6(e) → 3.3, §6(f) → 3.4, Notation → 1.2–1.3; LSRSP §3 → 3.1–3.3, §4 → 4.1–4.4, §4(a) → 4.4, §4(b) → 4.3, §5 → 8.1, §5(b) → 8.2, §11 → 10.1, §12 → 6.1; EPGM §§1–4 → EPGM Layers 1–2, 4.1–4.2, 8.1–8.6.

## Scope

**Owned here.**

- Additivity of relative size on direct sums and powers in every measured system, the continuity of rel for the distance δ, and the closedness of inclusion in a strict system (T1).
- The log index of the value of a lattice word at a family of one-coordinate lattices of a lattice system, computed from normal-form data (T2), and the rigidity of log indices and relative sizes of lattice words between two lattice systems (T3).
- Morphisms and isomorphisms of closed systems over a commutative ring, and the comparison theorem: two closed systems with densely generating families whose column spans have equal log indices are isomorphic by a unique isomorphism matching the families; group actions from dense generation are its corollary (T4).
- Uniqueness up to unique isomorphism of the closed realisation of a shift-preorder functional (EPGM2 6.3), and actions of groups of symmetries of the functional on it (T5).
- The tag form of a closed realisation of a column functional, as an equivalence with closed realisations of the tag functional; uniqueness up to unique isomorphism of the closed realisations of EPGM2 6.4; the action of the renaming group on them (T6).
- The passage from one prime acting by a positive scaling to a full scalar condition (T7), and the scalar condition at ℓ for every closed realisation of a column functional with the prime law at ℓ, in particular of Δ_ℓ (T8).

**Imported, not restated.**

- From CRL: submodule systems, ⊕, products, powers, morphisms (9.1–9.3); measured, complete, strict and finite-mass systems, δ as a complete extended metric, the contraction inequalities (10.1); rank–nullity (10.2).
- From RMRF: right-invertible matrices and column spans (1.2, 1.3); subspace and lattice words, their values and normal forms (2.1–2.3); the rank formula (3.1, as the finite-mass model of T2); Lipschitz bounds (3.3); dense generation (3.4); shift-preorder functionals, their laws and the consequences in every realisation (9.1, 9.2, 9.5).
- From LSRSP: lattice systems, chain, tails, the log index, split exact sequences, products and powers (3.1–3.3); closed systems, the v-scalar conditions, truncation and the scaling flow (4.1–4.4); the finite-length system (6.1), for Checks; actions on closed systems and on X (8.1, 8.2).
- From EPGM: renamings and the group 𝒢 (2.1, 2.2), paths and zero (4.1, 4.2), column systems (8.1), CA with move (8.3), PD with prime and GF with unit (8.4), the closure conditions (8.5).
- From EPGM2: flowing families (6.1), the lattice system of a shift-preorder functional (6.2), the closed-system realisation with its consequences (6.3), closed realisations of a column functional with their existence (6.4), and scalar laws from dense generation with the general (q, t) law and the trivial condition (6.5).
- From Mathlib: `ENNReal`, `EMetricSpace`, `Filter.Tendsto`, `padicValInt` with `padicValInt_dvd` and `padicValInt.mul`, `IsCoprime` with `IsCoprime.pow_right` (Bézout).

**Not here.**

- Everything listed under Imported, in particular the existence of closed realisations (EPGM2 6.3, 6.4) and the transport of scalar laws (EPGM2 6.5).
- Saturated realisations, local systems at primes, arithmetic Gaussian geometries and their places: ArithmeticGaussianGeometries and its Part II (open targets #37071, #37072).
- Euclidean tag functionals, Gaussian charts and the reading of filtrations off a realisation: GaussianModelsFromPlanarPricesPartII (open target #37051).
- The action of 𝒢 on a step-generated finite-mass system: EPGM2 8.5, another object (a system over ℚ of mass 1, not a closed system).

**Boundaries.** EPGM2 8.3 (rigidity of ranks of words along a filter, in mass-one systems) and RMRF 3.2 (convergence of ranks) are not T3: T3 is an exact identity between log indices in two lattice systems, possibly of infinite mass. LSRSP 10.1 (order isomorphisms from the lattices of a lattice system onto those of a closed system) is used by EPGM2 6.3, not here; T4's isomorphisms are between two closed systems and are constructed, not assumed.

## Final targets

Throughout, R is a commutative ring and integers act through ℤ → R. A family V = (V(a))_(a ∈ A) of one-coordinate subspaces "generates the lattices densely" in the sense of RMRF 3.4, with 𝓛 the lattices of the system; this includes that every V(a) is a lattice.

### T1. Relative size on direct sums, and continuity (filed §1(a), remainder)

Let M be a measured system over R (CRL 10.1).

- (a) For A, B ∈ Sub(ι) and C, C′ ∈ Sub(κ), rel(A ⊕ C, B ⊕ C′) = rel(A, B) + rel(C, C′) in [0, ∞]. Hence rel(∏_j A_j, ∏_j B_j) = Σ_j rel(A_j, B_j) for a finite index set, rel(U^ι, V^ι) = card(ι)·rel(U, V), and δ(A ⊕ C, B ⊕ C′) = δ(A, B) + δ(C, C′).
- (b) If δ(A_n, A) → 0 and δ(B_n, B) → 0, then rel(A_n, B_n) → rel(A, B) in [0, ∞]. If M is strict and A_n ⊆ B_n for all n, then A ⊆ B: inclusion is a closed relation on Sub(ι).

Route: (a) by axiom (ii) reduce to B ⊆ A and C′ ⊆ C; axiom (iv) for the coordinate projection onto each block gives rel(A ⊕ C, A ⊕ C′) = rel(C, C′) and rel(A ⊕ C′, B ⊕ C′) = rel(A, B), and axiom (iii) adds them; induction for finite products, and a permutation of coordinates for powers. (b) The triangle inequality of CRL 10.1 in both directions; strictness for the inclusion. T1, complete.

Generality (G1): the filed text states (b) in a complete strict measured system; only the last clause needs strictness, and nothing needs completeness. Rank–nullity for nested subspaces, which the filed §1(a) also states, is LSRSP 3.3(a) and is imported.

Source: AAC26, TFR/GenDirectSumSubmodules.lean (the ⊕ step of the Lipschitz induction uses the additivity) and TFR/InstCompleteSpaceSub.lean (continuity of rel and closedness of inclusion, stated there for complete systems).

### T2. The log index of a lattice word (filed §2(a))

Let N be a lattice system over R (LSRSP 3.1) and U = (U(g))_(g ∈ Λ) a family of one-coordinate lattices.

- (a) The value e(U) of every lattice word e is a lattice.
- (b) If (g_1, …, g_n; k; p) are normal-form data of e (RMRF 2.3), then [k; p] and k are right-invertible, the column spans [k; p][U∘g] and k[U∘g] are lattices, and ind(e(U)) = ind([k; p][U∘g]) − ind(k[U∘g]).

Route: (a) RMRF 2.2(b) for the family of lattices, which is closed under the three operations by (L3). (b) The rows of k are rows of [k; p], so k inherits a right inverse. X = ∏_j U(g_j) is a lattice (LSRSP 3.3(c)); apply the split exact sequence of LSRSP 3.3(b) to Y = [k; p]X, with j the inclusion of the ι coordinates and p′ the projection onto the rows of k: j⁻¹Y = e(U) and p′Y = kX. T1, complete.

Check: for the word g ∩ 1⁻¹g′, with data (g, g′; [1 −1]; [1 0]), [k; p] is invertible over ℤ, and (b) is the modularity of ind (LSRSP 3.2(b)). This is the lattice-system form of RMRF 3.1, which needs finite mass.

Source: AAC26, LSD/GeneralPosition.lean (the normal form with right-invertible stacked matrix and the log-index identity, for every lattice system over a commutative ring), LSD/DirectSumSubmodules.lean, LSD/LatticeSystem.lean.

### T3. Rigidity of log indices of lattice words (filed §2(b))

Let N, N′ be lattice systems over R, U, U′ families of one-coordinate lattices of N and N′ indexed by the same Λ, and c ≥ 0 and b real numbers. Suppose that ind′(v[U′∘g]) = c·ind(v[U∘g]) + b·card(ρ) for every right-invertible ρ × κ matrix v over R and every labelling g : κ → Λ. Then for all lattice words e, e′ in ι coordinates:

- ind′(e(U′)) = c·ind(e(U)) + b·card(ι), and rel′(e(U′), e′(U′)) = c·rel(e(U), e′(U));
- if c > 0, then e(U) ↦ e(U′) is a well-defined injective map from the values at U to the values at U′ that preserves and reflects inclusion.

Route: T2(b) in both systems with the same data; the two terms of T2(b) have m + card(ι) and m rows, so the b-terms leave b·card(ι). For lattices rel(A, B) = ind(A) − ind(A ∩ B) (LSRSP 3.2(a)), and e(U) ∩ e′(U) is the value of the word e ∩ 1⁻¹e′ (RMRF 2.2(c)). The last clause is strictness. T1, complete.

Generality (G2): the filed statement is b = 0. The b-term costs nothing and covers a change of unit lattice by a shift; the order-embedding clause is what T4 uses. The route uses no sign of c, but for c < 0 the conclusion forces all values in the same coordinates to coincide, so c ≥ 0 is kept.

Source: AAC26, LSD/GeneralPosition.lean (the two-system statement with a nonnegative constant and no b-term).

### T4. Comparison of closed systems, and actions from dense generation (filed §6, generalised)

A *morphism* of closed systems Φ : C → C′ over R (LSRSP 4.1) is a family of maps C(ι) → C′(ι), for all finite ι, that preserve rel, send o^ι to o′^ι, and commute with +, with S ↦ tS and (S, B) ↦ S ∩ t⁻¹B for matrices t over R, with ⊕ and with every scale_t. An *isomorphism* is a morphism that is bijective in every ι. An action of a group Γ on C in the sense of LSRSP 8.1 is the same as a homomorphism from Γ to the automorphisms of C.

- (a) *Comparison.* Let C, C′ be closed systems over R and V = (V(a))_(a ∈ A), V′ = (V′(a))_(a ∈ A) families of one-coordinate subspaces that generate the lattices of C and of C′ densely. Suppose: (ii) ind′(v[V′∘α]) = ind(v[V∘α]) for every right-invertible matrix v over R and every α; (iii) some a₀ has V(a₀) = o and V′(a₀) = o′; (iv) for every real t and every a, some a′ has V(a′) = scale_t(V(a)) and V′(a′) = scale′_t(V′(a)). Then there is a unique isomorphism Φ : C → C′ with Φ(V(a)) = V′(a) for every a. It maps lattices onto lattices and preserves ind.
- (b) *Actions (the filed §6).* Let V generate the lattices of C densely, Γ be a group and ψ_g : A → A (g ∈ Γ) maps with (i) V∘ψ_1 = V and V∘ψ_(gh) = V∘ψ_g∘ψ_h, and (ii)–(iv) of (a) for V′ = V∘ψ_g, every g. Then there is a unique action g ↦ a_g of Γ on C with a_g(V(a)) = V(ψ_g(a)); by LSRSP 8.2, Γ acts on X by isometries fixing o.

Route: (a) T3 with c = 1, b = 0 makes e(V) ↦ e(V′) a δ-isometry on values of lattice words. By density, completeness (CRL 10.1) and (L4), it extends to a bijection between the lattices of C and C′ that preserves rel, and it is compatible with ⊕, right-invertible images and S ∩ t⁻¹B, hence with tS + B = [t 1](S ⊕ B), by continuity (RMRF 3.3, T1(b)). It fixes o^ι by (iii) and commutes with scale_t on lattices by (iv) and LSRSP 4.4. On closed S, the partners W_n of trunc_n(S) satisfy W_n = W_(n+1) + scale′_n(o′^ι), so (C6) in C′ gives a closed Φ(S) with these truncations. rel on closed subspaces is the supremum over truncations (LSRSP 4.3(a)), so Φ preserves rel, is injective by strictness and preserves and reflects inclusion; the inverse is built the same way from V′, which gives bijectivity, and S ∩ t⁻¹B, the greatest closed Y with Y ⊆ S and tY ⊆ B, is then preserved. Uniqueness: a morphism with Φ(V(a)) = V′(a) is fixed on values of words, hence on lattices by density, hence on closed subspaces by truncations (LSRSP 4.3(b)). (b) By (i), V∘ψ_g contains every V(a) = V(ψ_g(ψ_(g⁻¹)(a))), so it generates densely; (a) with C′ = C gives a_g, and uniqueness gives a_1 = id and a_(gh) = a_g∘a_h. T1, complete.

Generality (G3): the source compares two families inside one closed system over ℤ, and its action uses integer matrices. Nothing uses ℤ, and the two-family argument never uses that the systems coincide: (a) holds for two closed systems over any commutative ring. The definition of a morphism of closed systems is new (LSRSP 8.1 defines only actions); the design either states it here or proposes it as an addition to LSRSP 8.1.

Checks: an action of LSRSP 8.1 restricted to one g with V′ = V∘ψ_g is the isomorphism of (a). In the finite-length system of LSRSP 6.1, an R-automorphism h of E acts (LSRSP 8.1, Checks); with V the family of all one-coordinate lattices and ψ_h(V) = hV, (b) recovers that action.

Source: AAC26, TFR/Isomorphic.lean (the closure of pairs of values at two families in one complete system, and the extension by completeness), SRI/DirectSumSubmodules3.lean (pair data on closed subspaces through truncations), SRI/ClosedSubmoduleSystemAction.lean (actions, and the action theorem).

### T5. Closed realisations of a shift-preorder functional: uniqueness and symmetries (filed §7(a), with a new uniqueness)

Let (o, sh, r) be a shift-preorder functional on a preorder T (RMRF 9.1), and call (C, U) a closed realisation of it if C is a closed system over ℤ and U a map from T to the closed one-coordinate subspaces of C with (1)–(5) of EPGM2 6.3.

- (a) *Uniqueness.* For two closed realisations (C, U) and (C′, U′) there is a unique isomorphism Φ : C → C′ with Φ(U(x)) = U′(x) for every tag x.
- (b) *Symmetries (the filed §7(a)).* Let Γ be a group and ψ_g : T → T maps with ψ_1(x) ≈ x, ψ_(gh)(x) ≈ ψ_g(ψ_h(x)), ψ_g(o) ≈ o, ψ_g(sh_ϑ(x)) ≈ sh_ϑ(ψ_g(x)) and r_φ(v, ψ_g∘l) = r_φ(v, l) for all arguments. Then there is a unique action of Γ on C with a_g(U(x)) = U(ψ_g(x)), and Γ acts on X by isometries fixing o (LSRSP 8.2).

Route: T4 with A = T × ℝ, V(x, φ) = trunc_φ(U(x)), a₀ = (o, 0) and a′ = (sh_(−t)(x), φ + t). Dense generation is (4) of EPGM2 6.3. For (ii): with α_i = (l_i, φ_i), v[V∘α] = [v v][U∘(l ⊔ (o_(φ_i))_i)], since U(o_φ) = scale_φ(o) (EPGM2 6.3, consequences); it is a lattice, its truncation at φ has log index r_φ([v v], l ⊔ (o_(φ_i))_i) − card(ρ)·φ by (5), and ind is the limit of the log indices of the truncations (LSRSP 4.3(c)). In (a) the same computation holds in C′; in (b) for ψ_g, using equivalent tags have equal images (EPGM2 6.3). Φ, respectively a_g, then matches the truncations of U(x) and U′(x), respectively U(ψ_g(x)), and closed subspaces are determined by their truncations. T1, complete; (a) uses no existence statement.

Generality (G4): the filed text has only (b). (a) follows from T4(a) by the route the filed text uses for (b), and makes the closed realisation of EPGM2 6.3 canonical.

Source: AAC26, TFR/SubEqApp.lean (the action on a realising closed system), TFR/ShiftPreorder.lean.

### T6. Closed realisations of a column functional: tag form, uniqueness and the renaming group (filed §§5 tag form, 7(b))

Fix a coordinate alphabet and a predicate Q on paths with Q(zero), and let f be a column functional. A closed realisation of f for Q is a pair (C, U) with the four properties of EPGM2 6.4 (U(zero) = o; U(x) closed and every scale_β(U(x)) a lattice for Q(x); these lattices generate densely; ind(Σ_i s.v_i·scale_(−s.β_i)(U(s.x_i))) = f(s) for every Q-admissible s).

Let the tag data of f be the tags (x, β) with Q(x), ordered by (x, β) ≤ (x, β′) for β ≤ β′, with base tag (zero, 0), sh_ϑ(x, β) = (x, β + ϑ) and r_φ(v, l) = f(s_φ(v, l)) + card(ρ)·φ, where s_φ(v, l) has matrix [v 1], labels x_i and then zero, and shifts β_i and then −φ (as in the route of EPGM2 6.4).

- (a) *Tag form.* If (C, U) is a closed realisation of f for Q, then V((x, β)) = scale_(−β)(U(x)) satisfies (1)–(5) of EPGM2 6.3 for the tag data. Conversely, under the hypotheses of EPGM2 6.4 (closure conditions, pair for J, CA(Q, f), f ≤ J on Q-admissible systems), every (C, V) with (1)–(5) for the tag data gives a closed realisation U(x) = V((x, 0)) (Q(x)), U(x) = 0 otherwise. The two constructions are inverse to each other.
- (b) *Uniqueness.* For every column functional f, two closed realisations (C, U), (C′, U′) of f for Q are isomorphic by a unique Φ with Φ(U(x)) = U′(x) whenever Q(x).
- (c) *The renaming group (the filed §7(b)).* If Q satisfies the closure conditions (EPGM 8.5) and f satisfies move (EPGM 8.3), then for every closed realisation (C, U) of f for Q there is a unique action of 𝒢 on C with a_g(U(x)) = U(g·x) whenever Q(x).

Route: (a) Forward: V is monotone because scale is decreasing (LSRSP 4.4(a)); V((zero, 0)) = o; V(sh_ϑ(x, β)) = scale_(−ϑ)(V((x, β))); the truncations of the lattices scale_(−β)(U(x)) tend to them (LSRSP 4.3(c)), so by continuity (RMRF 3.3) the truncations generate densely; and v[V∘l] + scale_φ(o^ρ) is the column span of the Q-admissible system s_φ(v, l), of log index f(s_φ(v, l)) = r_φ(v, l) − card(ρ)·φ. Backward: the log-index and dense-generation steps of the route of EPGM2 6.4, which apply to every (C, V) with (1)–(5), not only to the constructed one. (b) T4(a) with A = {x : Q(x)} × ℝ, V(x, β) = scale_β(U(x)), V′ likewise, a₀ = (zero, 0) and a′ = (x, β + t). For (ii), v[V∘α] is a lattice whose truncation at φ is the column span of the Q-admissible system s′_φ obtained by appending unit columns labelled zero with shift −φ, so ind(v[V∘α]) = lim_φ f(s′_φ) (LSRSP 4.3(c)), and the same limit computes ind′(v[V′∘α]). (c) T4(b) with the same A and V and ψ_g(x, β) = (g·x, β): Q(g·x) by the closure conditions, (gh)·x = g·(h·x) and g·zero = zero (EPGM 2.1, 4.2), and f(g·s′_φ) = f(s′_φ) by move, where g·s′_φ has labels g·x_i and zero. T1, complete.

Generality (G5): the filed §5 states only the backward direction of (a), for the constructed system, and the filed §7(b) only (c), under CA(Q, f). The forward direction of (a) and the uniqueness (b) are new; (b) needs nothing of f (only Q(zero)), and (c) needs only move from CA.

Caveat: the laws of the tag data (that r is a shift-preorder functional under the hypotheses of EPGM2 6.4) are a step of the route of EPGM2 6.4, not a statement there; see Risks. (b) and (c) do not use them.

Source: AAC26, SRI/CoordLeWithZero.lean (the renaming action on a closed realisation, and the tag form of its existence statement), SRI/SubUZero.lean, SRI/UZeroMem.lean, SRI/PiecewiseReplicateCol.lean (the tag form).

### T7. One prime acting by a positive scaling gives a scalar condition (filed §8(b), generalised)

Let C be a closed system over R, ℓ a prime and t > 0 a real number. If ℓ·S = scale_t(S) for every closed S, then C satisfies the (t·v_ℓ)-scalar condition of LSRSP 4.2: q·S = scale_(t·v_ℓ(q))(S) for every closed S and every integer q ≠ 0. For t = 1 this is the scalar condition at ℓ.

Route: by induction ℓ^k·S = scale_(kt)(S). For q prime to ℓ, q·S ⊆ S, and Bézout (Mathlib `IsCoprime.pow_right`) gives S ⊆ q·S + ℓ^k·S = q·S + scale_(kt)(S). So rel(S, trunc_φ(q·S)) ≤ rel(scale_(kt)(S), scale_φ(o^ι)) = rel(S, scale_(φ−kt)(o^ι)) ≤ rel(trunc_0(S), scale_(φ−kt)(o^ι)), which tends to 0 as k → ∞ by (C7), as t > 0. Hence S ⊆ trunc_φ(q·S) for every φ, and S ⊆ q·S (LSRSP 4.3(b)). Write q = ℓ^(v_ℓ(q))·q′ with q′ prime to ℓ (Mathlib `padicValInt_dvd`). T1, complete.

Generality (G6): the filed statement is t = 1 over ℤ; any commutative R and any t > 0 cost nothing.

Checks: t < 0 never occurs, since ℓ·o ⊆ o forces scale_t(o) ⊆ o, so t ≥ 0 (LSRSP 3.2(b), 4.2). *t > 0 is needed:* in the finite-length system of LSRSP 6.1 with R = ℤ, E = 𝔽_p and ℓ ≠ p, ℓ acts invertibly on E, so ℓ·S = S = scale_0(S) for every closed S, while p·S = 0 for every S, so no v-scalar condition holds (LSRSP 6.1(b)).

Source: AAC26, SRI/DirectSumSubmodules2.lean (the passage at scale 1 over the integers).

### T8. The scalar condition at ℓ for closed realisations (filed §8(c) at a prime)

Fix a coordinate alphabet, a predicate Q with Q(zero), a prime ℓ and a column functional f with the prime law at ℓ for Q: f is unchanged when one column of a Q-admissible system is multiplied by ℓ and its shift raised by 1, whenever the new system is Q-admissible (the axiom (prime) of EPGM 8.4, asked of f).

- (a) Every closed realisation (C, U) of f for Q satisfies the scalar condition at ℓ.
- (b) In particular, let Q satisfy the closure conditions, J satisfy pair for Q and PD(Q, J, Δ) hold (EPGM 8.4). Then closed realisations of Δ_ℓ for Q exist (EPGM2 6.4, from CA(Q, Δ_ℓ) and Δ_ℓ ≤ J), every one of them satisfies the scalar condition at ℓ, any two are uniquely isomorphic (T6(b)), and 𝒢 acts on each (T6(c)).

Route: (prime), applied to the second column of the one-row system with matrix (1 1), labels x, x′ and shifts β, β′, gives the hypothesis of EPGM2 6.5(b) with q = ℓ and t = 1 (the new system keeps the unit column (1), so it is Q-admissible). EPGM2 6.5(b) gives ℓ·S = scale_1(S) for every closed S, and T7 concludes. T1, complete; the existence clause of (b) rests on EPGM2 6.4 and through it on EPGM2 6.3 and LSRSP 10.1, whose route is outlined there.

Generality (G7): the filed statement assumes GF(Q, J, Δ); the route uses only (prime) at ℓ and Q(zero), as does the source's own proof. More generally, the hypothesis of EPGM2 6.5(b) for a prime q = ℓ and some t > 0 gives the (t·v_ℓ)-scalar condition. The trivial scalar condition for J under unit is EPGM2 6.5(c) and is not restated.

Source: AAC26, SRI/CoordLeWithZero.lean (the scalar conditions for closed realisations of J and of Δ_ℓ), SRI/DirectSumSubmodules2.lean.

### Status and order

Every route above is complete from the suppliers and earlier targets (T1). T1–T3 come first; T4 uses T1 and T3; T5 and T6 use T4; T7 uses only LSRSP; T8 uses T7 and EPGM2 6.5. The suppliers' own outlined statements enter only through the existence clauses of T6(c) and T8(b) (EPGM2 6.3, 6.4 and LSRSP 10.1); T4, T5(a), T6(a)(b) and T7 use no existence statement.

Generality (G8), on the generality of the whole: T1–T4 and T7 hold over every commutative ring. T5, T6 and T8 stay over ℤ, because the closed realisations of EPGM2 6.3 and 6.4 are closed systems over ℤ. The filed §§4 and 5 are not restated, and the filed "Check" of §4 (the real filtrations of ℚ realise the functional of ∫ rank) is EPGM2 6.3, Checks.

## Suppliers

All are earlier in the merge order (positions: CRL 6, LSRSP 7, RMRF 8, EPGM 500, EPGM2 501); this roadmap comes after EPGM2.

- **RealisationOfMatrixRankFunctionals** (the base; roadmap pull request #7014, head e4af498): 1.2, 1.3, 2.1–2.3, 3.1 (comparison), 3.3, 3.4, 9.1, 9.2, 9.5.
- **LatticeSystemsWithRealScalingAndPlaces** (#7030, head 2a3a659): 3.1–3.3, 4.1–4.4, 6.1 (Checks), 8.1, 8.2; 10.1 only through EPGM2 6.3.
- **ContinuousRankLatticesAndFiltrations** (#6941, head 6bd1b31): 9.1–9.3, 10.1, 10.2.
- **EntropyProfilesAndGaussianModels** (board package, accepted; listed among the open roadmap pull requests of this job): 2.1, 2.2, 4.1, 4.2, 8.1, 8.3–8.5.
- **EntropyProfilesAndGaussianModelsPartII** (board package, accepted, red-teamed; no roadmap pull request yet): 6.1–6.5. Their README text lives on the board branch `PKG-EntropyProfilesAndGaussianModelsPartII`.
- **Mathlib**: `ENNReal`, `EMetricSpace`, `CompleteSpace`, `Filter.Tendsto`, `padicValInt`, `padicValInt_dvd`, `padicValInt.mul`, `IsCoprime`, `IsCoprime.pow_right`. Tau Ceti has no submodule, lattice or closed systems; the Lean carriers are those restated in the sibling packages (CRL, RMRF, LSRSP, EPGM, EPGM2), with bodies kept identical.

## Consumers

All three cite this target by its filed numbers, so they need the table of the Numbering section.

- **ArithmeticGaussianGeometries** (open target #37071): filed §1(a) (additivity of rel on products) → T1(a); §2(b), with c = 1 → T3; §5 for Δ_ℓ → EPGM2 6.4 (and T8(b)); §7(b) → T6(c); §8(c) at ℓ → T8. Its §3 fixes a closed realisation of Δ_ℓ by a choice; T6(b) makes it canonical up to unique isomorphism.
- **ArithmeticGaussianGeometriesPartII** (open target #37072): §1(a) (additivity on ⊕) → T1(a); §8, Checks (0·o) → EPGM2 6.5, Checks; §§5, 7(b), 8(c) → EPGM2 6.4, T6(c), T8.
- **ArakelovDegreesOnArithmeticGaussianGeometriesPartII** (open target #37111, §14): §4 → EPGM2 6.3, and §6 → T4(b), for its homomorphism from sequences in 𝒢 to isometries of X.

EntropyProfilesAndGaussianModelsPartII, which the filed text names as a user of §§4, 5, 8(c), states what it needs itself (its Layer 6) and is a supplier, not a consumer.

## Sources

- **AAC26**: the readable edition of the Alpöge–Anonymous–Claude Lean proofs, GitHub AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, folder projects/11-abc-roth-subspace-class-groups/src/, Apache-2.0, recorded as `author-page` (the URL names Andrew V. Sutherland, the edition's author) and certified. Same key and work as in the sibling roadmaps. Cited for definitions and proof routes only; no identifier or line is reused. Files, relative to that folder, with TFR = P/Framework/GaussianModelRealization/TaggedFunctionalRealization, SRI = P/Framework/GaussianModels/StepRankIntegrals, LSD = P/Framework/SubmoduleSystems/LatticeSystemsAndDegrees:
  - T1: TFR/GenDirectSumSubmodules.lean, TFR/InstCompleteSpaceSub.lean.
  - T2, T3: LSD/GeneralPosition.lean, LSD/DirectSumSubmodules.lean, LSD/LatticeSystem.lean.
  - T4: TFR/Isomorphic.lean, SRI/DirectSumSubmodules3.lean, SRI/ClosedSubmoduleSystemAction.lean.
  - T5: TFR/SubEqApp.lean, TFR/ShiftPreorder.lean.
  - T6: SRI/CoordLeWithZero.lean, SRI/SubUZero.lean, SRI/UZeroMem.lean, SRI/PiecewiseReplicateCol.lean.
  - T7: SRI/DirectSumSubmodules2.lean. T8: SRI/CoordLeWithZero.lean, SRI/DirectSumSubmodules2.lean.
  - For the imported statements (report only): TFR/Shift.lean, TFR/IsomRelIdentity.lean, TFR/SubmoduleSystemSub.lean, TFR/MonoLevel.lean, SRI/LocalResolutionDataNeZero.lean, SRI/AevalIffMonotone.lean, SRI/SubEqApp.lean.
  All 26 files were read through the sources service at 91ea0fd; all exist there and none contains `sorry`. The manifest locator is folder-level.
- No book or paper is cited, and none is needed: the theory exists only in this development and its sibling roadmaps. No text was requested.

## Risks

- **Ownership of the closed-system realisation.** RMRF (#7014) and LSRSP (#7030) still say that the closed-system realisation is planned for this roadmap, while EPGM2 6.1–6.5 plan it and EPGM2 is fixed earlier in the merge order. This brief imports EPGM2 and states nothing of 6.1–6.5 again. If the board instead moves Layer 6 of EPGM2 here, this roadmap must be placed before EPGM2 in the merge order and EPGM2 repaired to import it; T1–T8 are unaffected either way. The stale sentences in RMRF and LSRSP are theirs to repair; the design should name them in its report.
- **The tag functional's laws are a route step.** T6(a) needs "the tag functional of f is a shift-preorder functional", which EPGM2 6.4 proves in its route but does not state. The design cites that route step; if a reviewer requires a statement, the fix is a supplier addition to EPGM2 6.4, not a restatement here.
- **A new definition.** Morphisms and isomorphisms of closed systems are defined nowhere; T4 introduces them. The design must check that LSRSP 8.1's actions are exactly the homomorphisms into the automorphism group, and keep the field names of the restated LSRSP definitions identical.
- **Conditional statements.** No closed system that satisfies a scalar condition at a prime is constructed by any supplier (LSRSP Layer 7 says the same). T7 and T8(a) are conditional; the instances of T8(b) need a column functional with PD, whose existence rests on the existence chain of EPGM2 and on a binary model that GaussianModelsFromPlanarPricesPartII is to construct.
- **Lean.** The carriers (measured, lattice and closed systems, words, column systems) are far above Mathlib and Tau Ceti and must be restated from the sibling packages; a `Suggested.lean` for T4–T8 will be long. T4(a) and T7 are the natural headlines and are statable on those carriers; T6 needs EPGM's column systems and EPGM2's closed realisations restated.
- **The source** is a machine-written, unrefereed Lean development. Its files were read and contain no `sorry`, but it is not a pinned library.
- **Consumer numbering.** The consumers cite filed numbers; without the published table their citations of §§4, 5, 8(a) would point at statements this roadmap does not own.
