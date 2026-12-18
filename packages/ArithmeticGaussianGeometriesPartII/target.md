Verdict: part-ii
Name: ArithmeticGaussianGeometriesPartII
Base: ArithmeticGaussianGeometries
Owner: none

# Arithmetic Gaussian geometries, Part II: base change of finite-mass systems, residue Gaussian geometries, arithmetic Gaussian geometries and their existence, and Galois invariance of residue ranks

Filed as board issue #37072, with five sections (§§5–9) in two layers. It continues ArithmeticGaussianGeometries (board issue #37071, filed §§1–4). That target was triaged with verdict `design`; its brief is `packages/ArithmeticGaussianGeometries/target.md` on the branch of its triage job, and it lists §§5–9 as owned here.

**Why `part-ii`.** The two targets were filed as one development cut in two. The base builds the integral structure of a Gaussian model at every prime: pure subspaces, saturated realisations, local data and the prime defect bound. This target turns that structure into the object the later roadmaps of the family work on, an arithmetic Gaussian geometry, and builds its residue geometries over finite fields and their algebraic closures. It goes in the base's direction and starts where the base stops. The base's §§1–4 are imported by number, never restated.

**Not planned elsewhere.**

- ContinuousRankLatticesAndFiltrations (#6941) assigns "base change of finite-mass systems along algebraic field extensions" to this roadmap by name, in its Scope and ownership section.
- EntropyProfilesAndGaussianModelsPartII (#7129) plans its existence chain and its Gaussian geometries over F_P and F̄_P for this roadmap's use.
- RealisationOfMatrixRankFunctionalsPartII (accepted board design) leaves arithmetic Gaussian geometries to the base and this Part II.
- No roadmap on main, no open pull request, no board package and neither pinned library defines base change of submodule systems, residue Gaussian geometries or arithmetic Gaussian geometries (report: searches).

**No merge.** The open targets that name this roadmap all consume it: Arakelov degrees (#37110, #37111), heights of filtered binary forms (#37138, #37139), prime-power filtration systems (#37161, #37162), RankDimensionComparisonAndPrimeVanishingPartIII (#37240) and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662, #37663). Each lists this roadmap's objects as "owned elsewhere". Two boundaries are recorded under Scope: #37110 §1(b) and #37662 §3.

The generality decisions G1–G7 below widen five filed statements and add three:

- the transport lemma holds over commutative rings;
- base change of a whole Gaussian geometry gets a statement of its own;
- residue data are defined relative to a saturated realisation, and are built from four hypotheses over every algebraic extension of F_P;
- Frobenius rank invariance becomes invariance under every automorphism of an algebraic extension, for every base change;
- base change along a finite extension is explicit, and base change is unique;
- existence holds from every stage of the chain of models, and unconditionally;
- the rank identity and the pairing bound hold one prime at a time.

## Numbering used in this brief

- **Targets.** T5–T9 are the filed §§5–9, with the filed parts (a), (b), … kept; parts added by a generality decision are marked with the decision. The consumers cite the filed numbers. As the family's other designs do, the design publishes a table from filed § to design section ("Numbering used by the consumers").
- **The base.** ArithmeticGaussianGeometries is cited as AGG, by its triage numbering T1–T4, which is the filed §§1–4. Its design does not exist yet, and the design here re-translates when it does.
- **Suppliers.** The filed text cites suppliers by their filed numbers. Each supplier now has a design or a package with its own numbering. The table translates every filed citation of this target. It was built from the suppliers' design and package reports and checked against the README headings at the open pull-request heads (CRL #6941, CRL2 #7002, LSRSP #7030, EPGM #7099, EPGM2 #7129), against the accepted board design of RMRF2, and against the submitted design of GMFPP.

Abbreviations: CRL = ContinuousRankLatticesAndFiltrations, CRL2 = its Part II, LSRSP = LatticeSystemsWithRealScalingAndPlaces, RMRF2 = RealisationOfMatrixRankFunctionalsPartII, EPGM = EntropyProfilesAndGaussianModels, EPGM2 = its Part II, GMFPP = GaussianModelsFromPlanarPrices, GMFPP2 = its Part II.

| Filed citation | Supplier section |
| --- | --- |
| AGG §1(a), its form for joins | AGG T1(a), join form (G4 of the AGG brief) |
| AGG §2, §2(a) | AGG T2, T2(a) |
| AGG §3(e), (f), (g); asymptotic steps A_β(x) | AGG T3(e), (f), (g); T3(b) |
| AGG §4, the prime defect bound | AGG T4 |
| CRL §1: real-valued lattices, rd | CRL 1.1–1.3 |
| CRL §3, §3(a): submodule systems, ⊕, products | CRL 9.1, 9.2 |
| CRL §3(b): morphisms commute with images | CRL 9.3 |
| CRL §3(c): generated families, step-generated | CRL 9.4 |
| CRL §4, §4(a): measured and finite-mass systems, axioms (iii), (iv), images do not increase rel | CRL 10.1 |
| CRL §4(b): rank–nullity, rel = rank − rank of the meet | CRL 10.2 |
| CRL §5(b): completion | CRL 11.6 |
| CRL §6(a), (g): rank-preserving morphisms and actions | CRL 12.1 |
| CRL §6(d): lax morphisms | CRL 12.4 |
| CRL §9: L² filtrations, steps, shifts, truncation, discretisation | CRL 3.1–3.4 |
| CRL §10: joint rank measures | CRL 4.1–4.3 |
| CRL §12(c): density of finite-step filtrations | CRL 6.4 |
| CRL §14(a): the formula for M(1_S, x) | CRL 8.1(b) |
| CRL2 §16: cones, pairing, norm, ⊞ | CRL2 4.1–4.4 |
| CRL2 §17: the cone of L² filtrations | CRL2 7.1–7.3 |
| CRL2 §18(b): maps of lattices | CRL2 8.2 ((a) norms, Lipschitz, pairing; (b) ⊞ of a pair at preserved distance) |
| LSRSP §3, §3(e): lattice systems, the space X | LSRSP 3.1–3.4 |
| LSRSP §4: closed systems, o, scale, trunc, purity, lr, sat, scalar conditions | LSRSP 4.1–4.4 |
| LSRSP §4(d), (f): rate, saturation | LSRSP 5.2, 5.4 |
| LSRSP §5, §5(a): actions on closed systems | LSRSP 8.1 |
| LSRSP §5(b): the induced action on X | LSRSP 8.2 |
| LSRSP §6, §6(b), §6(f): realisations, n(s), Λ | LSRSP 11.1, 11.2(a), 11.4(c) |
| LSRSP §7, §7(a): places, ev | LSRSP 12.2 ((a), (b)) |
| LSRSP §7(c): the pairing b | LSRSP 12.3 |
| LSRSP §7(d): equivariance | LSRSP 12.4 |
| LSRSP §8(a), (b), (h): local heights | LSRSP 13.1, 13.2, 13.5 |
| LSRSP §9(b): determinants | LSRSP 7.2 |
| LSRSP §10(a), (b), (c): the reduction (e, ρ) over F_P, its laws, induced actions | LSRSP 9.1 with 9.3(a); 9.2; 9.4 |
| RMRF2 §1(a): rel additive on ⊕ | RMRF2 1.1 |
| RMRF2 §8: scalar laws | RMRF2 7.1 |
| EPGM §1: the mixed alphabet, 𝒢 | EPGM 1.1, 2.1, 2.2 |
| EPGM §2: paths, finitely supported filtrations, block copies, pow_c | EPGM 4.1–4.6 |
| EPGM §4: row allocations, E(v, w) | EPGM 8.2 |
| EPGM §5: independent closed classes | EPGM 7.1 |
| EPGM §7: the Gaussian chain law | EPGM 10.1 |
| EPGM2 §8: binary and seed models, prod | EPGM2 3.1 |
| EPGM2 §9(c): the limit seed model | EPGM2 4.3 |
| EPGM2 §10, §10(b), §10(c): Gaussian geometries, 𝒢 on L² filtrations, fixed filtrations are constant | EPGM2 5.1, 5.2, 5.5 |
| EPGM2 §11: the representation theorem | EPGM2 7.1, 7.2 |
| EPGM2 §12(c), (d): equal functionals give equal ranks; 𝒢 on a step-generated system | EPGM2 8.4, 8.5 |
| EPGM2 §13, §13(b)–(d): represented models; every seed model yields one | EPGM2 9.1, 9.3–9.5 |
| EPGM2 §§16–17, §16(c), §17(c): ultralimit models, power-invariant models | EPGM2 10.2–10.3, 11.3, 11.4 |
| EPGM2 §18: power-invariant models are Gaussian geometries | EPGM2 11.5 |
| GMFPP §6: certificates; their existence | GMFPP 6.2; 6.5 |
| GMFPP §8: a certificate from an arithmetic geometric price | GMFPP 6.4 |
| GMFPP2 §22(a)–(c): a binary model from a certificate; existence | GMFPP2 T22(a)–(c) (triage numbering; no design yet) |

## Scope

The roadmap owns:

- *Layer 3, base change and residue geometries.*
  - Base change of finite-mass systems along field extensions: the definition (B1)–(B5), the explicit base change along a finite extension, existence along algebraic extensions, and compatibility with sums, products, relative sizes, ranks of column spans, morphisms and actions. Also uniqueness up to unique isomorphism, and invariance of base-changed ranks under automorphisms of the extension.
  - The transport lemma for Gaussian geometries along rank-preserving maps, and base change of Gaussian geometries.
  - Residue data of a Gaussian geometry over ℚ relative to a saturated realisation, their construction over F_P and over every algebraic extension of F_P, and the residue geometries of a power-invariant model at a prime.
- *Layer 4, arithmetic Gaussian geometries.*
  - The definition, condition by condition, with image defects, reduced filtrations and finitely step-generated filtrations.
  - Equivariance at primes, fixed filtrations, local and residue consequences of the conditions, the rank identity and the pairing bound at a prime.
  - The theorem that every power-invariant model gives an arithmetic Gaussian geometry, existence from the chain of models and unconditionally, and geometries with exact two-step joins and Galois-invariant residue ranks.

Boundaries:

- *Imported from the base, not restated.* AGG T1–T4. Three of them are used heavily:
  - the first line of filed §7(c), which is AGG T2(a) applied to r_ℓ (the design cites it and states only products, split-injective images and the defect laws);
  - the local data of AGG T3(e)–(g), which are the instance of T6(b);
  - the prime defect bound AGG T4, whose conclusion is condition (A14).
- *Imported from the suppliers, not restated.* Everything in the table above. In particular:
  - Gaussian geometries over a commutative ring and the action of 𝒢 on L² filtrations (EPGM2 5.1, 5.2);
  - the reduction (e, ρ) of a closed system and its changes of coefficient ring (LSRSP 9.1–9.4), which change the ring of one module and are not base change;
  - completion (CRL 11.6);
  - maps of lattices (CRL2 8.2);
  - places, ev and b (LSRSP 12.2–12.4);
  - local heights (LSRSP 13.1–13.5).
- *Fixed filtrations.* Filed §7(b) is EPGM2 5.5 for the geometry of an arithmetic Gaussian geometry, whose hypotheses are (A1) and (A2) in one coordinate. The design states it as a corollary citing 5.5 and gives it no route of its own.
- *Lax morphisms.* red_P is not a lax morphism (CRL 12.4): the two systems are over different fields, and no law for preimages is a condition.
- *ArakelovDegreesOnArithmeticGaussianGeometries (#37110).* Its §1(b) is the cocycle identity ldef_ℓ(st, S) + ldef_ℓ(t, S ∩ ker(st)) = ldef_ℓ(s, tS) + ldef_ℓ(t, S). That identity implies the subadditivity of filed §7(c). This roadmap keeps the subadditivity, which its routes use; #37110 owns the identity and cites §7(c) for the rest. No statement is shared.
- *FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662).* Its §3 builds, for a number field L with integral basis b, a system M_L over L. The module of M_L is W^(n_L), its distinguished subspaces are the L-subspaces whose underlying ℚ-subspace is distinguished in M, and its rank is rank_M/n_L. That #37662 calls this restriction of scalars and not base change. Under G5, M_L with U ↦ U^(n_L) is the explicit base change of T5(a′) along the finite extension L/ℚ. This roadmap owns that system (CRL assigns base change here). Whether #37662 imports it is for its own triage and design to decide; the design here states T5(a′) so that it can.
- *Not in this roadmap.* These belong to the family's later roadmaps:
  - Arakelov degrees and the asymptotic place (#37110, #37111);
  - heights of filtered binary forms (#37138, #37139);
  - prime-power filtration systems and the residue-side structures on Gaussian geometries over F̄_p (#37161, #37162);
  - the comparison of ranks with dimensions of polynomial spaces (#37238–#37240);
  - Gaussian geometries over number fields built from an arithmetic Gaussian geometry (#37662).

  The source's replacement of the residue data of a given arithmetic Gaussian geometry (its projects 01, 02, 06, 13, 15) is not stated either. T6(b) gives such data wherever its four hypotheses hold.
- No statement is about tensors. Primes enter through the scalar conditions, the places, the prime defect bound and the residue fields.

## Final targets

Throughout:

- K, K′ are fields and R, R′ commutative rings.
- "System" means finite-mass system (CRL 10.1). Sub_M(ι) is the lattice of distinguished subspaces in ι coordinates, rank and rel are as in CRL 10.1–10.2, and rd is the rank distance.
- For a field extension K′ of K, a matrix t over K acts on systems over K′ as t′, its image under K → K′.
- Integer matrices act on systems over ℚ through ℤ → ℚ, on closed systems over ℤ directly, and on systems over a field of characteristic P as t̄.
- λ_b(t): for an intermediate field E of K′/K with a finite K-basis b = (b_m), m ∈ n, and a κ × ι matrix t over E, λ_b(t) is the (κ × n) × (ι × n) matrix over K whose (k, i) block is the matrix of multiplication by t_ki on E in the basis b (Mathlib `Algebra.leftMulMatrix`). A^n ⊆ W^(ι × n) is the product of n copies of A.
- A Gaussian geometry (M, F, ·) is as in EPGM2 5.1. A step subspace is (F x)_a with x finitely supported and a real, and step-generated means lying in the family generated by the step subspaces (CRL 9.4).
- Relative sizes and defects lie in [0, ∞]. A sum over all primes of terms in [0, ∞] is the supremum of its finite partial sums.
- Base changes, residue data and the choices made at every prime are asserted to exist under the hypotheses stated. A formalisation may give junk values elsewhere, and no statement depends on them.

### T5. Base change of finite-mass systems (filed §5; G4, G5)

**Definition.** Let K′ be a field extension of K, M a system over K and N a system over K′. A base change from M to N is a family of maps B_ι : Sub_M(ι) → Sub_N(ι), for finite ι, such that:

- (B1) each B_ι preserves ∩ and +, and sends 0 to 0 and W^ι to W^ι;
- (B2) rank(B(A)) = rank(A);
- (B3) B(tA) = t′·B(A) and B(t⁻¹C) = t′⁻¹B(C), for κ × ι matrices t over K, A ∈ Sub_M(ι) and C ∈ Sub_M(κ);
- (B4) for every intermediate field E with a finite K-basis b of n elements, every κ × ι matrix t over E and every A ∈ Sub_M(ι): card(n)·rank(t·B(A)) = rank(λ_b(t)·A^n);
- (B5) every C ∈ Sub_N(ι) is an rd-limit of subspaces t·B(A), with A ∈ Sub_M(κ) for some finite κ and t an ι × κ matrix over K′.

**(a) Existence.** If K′/K is algebraic, every system M over K has a base change to some system N over K′.

**(a′) Finite extensions (G5).** Let E/K be finite with a K-basis b of n elements. Let M_E have:

- module W^n, read as E ⊗_K W through b;
- as distinguished subspaces in ι coordinates, the distinguished X ⊆ W^(ι × n) of M that are stable under λ_b(c·1_ι) for every c ∈ E, read as E-subspaces;
- rank_M/n as its rank.

Then M_E is a system over E, and A ↦ A^n is a base change from M to M_E, with t·B(A) in (B5) attained exactly. Two bases give canonically isomorphic systems.

**(b) Compatibilities.** For a base change B:

- B(A ⊕ C) = B(A) ⊕ B(C);
- B(∏_j A_j) = ∏_j B(A_j);
- rel_N(B(A), B(A′)) = rel_M(A, A′);
- N has the mass of M.

**(c) Congruence.** Let K′/K be algebraic, and let B : M → N and B′ : M′ → N′ be base changes, with M and M′ over K. Let (U_a) and (U′_a), a ∈ 𝒜, be one-coordinate subspaces of M and M′ such that rank(Σ_i t_i·U_(α_i)) = rank(Σ_i t_i·U′_(α_i)) for all matrices t over K and all maps α from the columns of t to 𝒜. Then the same equality holds for B(U_a) and B′(U′_a), for all matrices t over K′.

**(d) Morphisms.** Let K′/K be algebraic and B, B′ be as in (c). Every rank-preserving morphism ψ : M → M′ (CRL 12.1) has exactly one rank-preserving morphism χ : N → N′ with χ∘B = B′∘ψ. Hence:

- an action of a group Γ on M by rank-preserving morphisms extends uniquely to N, with B(γ·A) = γ·B(A);
- *(G5) uniqueness:* two base changes of M along K′/K are related by exactly one rank-preserving isomorphism compatible with them (apply (d) to ψ = id in both directions).

**(e) Galois invariance (G4).** Let K′/K be algebraic, B : M → N a base change and σ a K-automorphism of K′. Then rank(σ(t)·B(X)) = rank(t·B(X)) for every κ′ × κ matrix t over K′ and every X ∈ Sub_M(κ), where σ(t) applies σ to each entry.

Checks:

- For K′ = K the identity is a base change: the only E is K, every basis is b = (c) with c ≠ 0, and λ_b(t) = t.
- (a′) for E = K is the identity.
- For E = ℚ(i) with b = (1, i), λ_b(i·1) is the block-diagonal matrix with blocks [[0, −1], [1, 0]]. The distinguished subspaces of M_E in one coordinate are the X ⊆ W² stable under (w₁, w₂) ↦ (−w₂, w₁).
- In (e), with K = F_P and σ the Frobenius c ↦ c^P (Mathlib `FiniteField.frobeniusAlgEquivOfAlgebraic`), σ(t) is t^(P), the matrix of P-th powers. If t has entries in F_P, then σ(t) = t and (e) is trivial.

Route:

- (b), (c), and uniqueness in (d): as filed.
  - (b) by (B1)–(B3): ⊕ is an intersection of coordinate preimages, and rel = rank − rank of the meet (CRL 10.2).
  - (c) by (B4): the entries of t generate a finite intermediate field (Mathlib `IntermediateField.finiteDimensional_adjoin`).
  - Uniqueness in (d) by density (B5) and CRL 9.3.
- Existence in (d), as filed: the relation R_ι of pairs (t·B(A), t·B′(ψ(A))) has equal ranks by the argument of (c). It is closed under sums, through A ⊕ A₁ and [t | t₁], and its first members are dense. The join form of AGG T1(a) extends it. Intersections follow by modularity, and preimages by a rank count.
- (e) (G4): let E be generated by the entries of t, with a K-basis b. Then σ(E) is an intermediate field with basis σ∘b (Mathlib `IntermediateField.equivMap`, `Module.Basis.map`), and σ(t) is a matrix over σ(E). Multiplication by σ(c) on σ(E) has, in the basis σ∘b, the matrix of multiplication by c on E in the basis b, because σ fixes K. So λ_(σ∘b)(σ(t)) = λ_b(t), and (B4), applied to E and to σ(E), gives card(n)·rank(σ(t)·B(X)) = rank(λ_b(t)·X^n) = card(n)·rank(t·B(X)). This replaces both the source's lemma and the filed change-of-basis route of §9(ii).
- (a′) (G5):
  - E-matrix images and preimages are λ_b-images and preimages, so M_E is closed under the operations.
  - The λ_b(c)-stable subspaces form an rd-closed set, since images under matrices do not increase rd (CRL 10.2). So M_E is complete, and its measured axioms are those of M divided by n.
  - (B4) for an intermediate field E₀ ⊆ E with basis b₀ holds because, for t over E₀, λ_b(t) is conjugate over K to the d-fold block sum of λ_(b₀)(t), with d = [E : E₀].
  - (B5) holds exactly: a λ_b-stable X equals t·X^n for the ι × (ι × n) matrix t with entries b_m.
- (a) (G5): base-change M to every finite intermediate field E (a′), and form the directed union of the E-spans inside K′ ⊗_K W. The towers E ⊆ E′ are compatible by the conjugation used in (a′). Complete the resulting measured system over K′ (CRL 11.6), and let B(A) be the image of K′ ⊗ A. (B4) and (B5) hold at the finite stages, and pass to the completion by its density.
  - The development builds the same system in one step: subspaces described over some finite intermediate field, with size rank(X)/n, shown independent of the description by passing to a compositum, then completed.
  - *Fallback:* if the design cannot write this passage, (a) for infinite algebraic extensions keeps filed status T3, with the development's construction.

Locators: AAC26:

- FMS/BaseChange.lean: the definition, (a), (b), (c), (d) and actions;
- FMS/Length.lean and FMS/ComapSubmodule.lean: the construction of (a);
- FH/Matrix.lean, FH/AppIdentity.lean: the extension lemma in join form;
- SRI/AppEqRel.lean: rel preserved;
- P14 GGG/BaseGeometryExistence/AppRange.lean: the Frobenius case of (e), for base changes from F_P to F̄_P.

Status:

- the definition, (a′), (b), (c), (e) and uniqueness in (d): T1;
- existence in (d): T1 given AGG T1(a) in join form. It was filed as T2 only because no roadmap stated the join form; the AGG brief now plans it (its G4);
- (a): T1 given (a′) and CRL 11.6 under G5, else T3 as filed.

### T6. Transport, base change of Gaussian geometries and residue data (filed §6; G1, G2, G3)

**(a) Transport (G1).** Let:

- (M, F, ·) be a Gaussian geometry over a commutative ring R;
- N a system over a commutative ring R′, with an action b of 𝒢 by rank-preserving morphisms;
- f : Sub_M(1) → Sub_N(1) monotone, with rank(f(S)) = rank(S), f(W) = W and b_g(f(S)) = f(g·S).

Suppose:

- *(pair)* rank(f((F x)_a) ∩ f((F x′)_(a′))) = rank((F x)_a ∩ (F x′)_(a′)) for finitely supported x, x′ and reals a, a′;
- *(power)* rank Σ_i v_i·f((F(pow_c(x_i)))_(a_i)) = rank Σ_i v_i·f((F(Σ_j x_ij))_(a_i)), for every block-copy datum c with m blocks (EPGM 4.6), every ρ × κ matrix v over R′, filtrations x_ij on I_j and reals a_i.

Then N, x ↦ f∘F(x) and b form a Gaussian geometry over R′.

The filed statement is over fields K, K′. Its instances are ℚ → F_P (T6(b)), F_P → F̄_P (T6(a″)) and ℚ → L for a number field L (#37662 §3).

**(a″) Base change of a Gaussian geometry (G2).** Let K′/K be algebraic, (M, F, ·) a Gaussian geometry over K and B : M → N a base change, with the action of T5(d). Then (N, x ↦ B∘F(x), ·) is a Gaussian geometry over K′, and B((F x)_a) is its step at (x, a).

**Residue data (G3).** Let (M, F, ·) be a Gaussian geometry over ℚ, T a closed system over ℤ (LSRSP 4.1), r a saturated realisation of M in T (AGG T2), and K′ a field. Residue data of (M, F, ·; T, r) over K′ are a Gaussian geometry (N, Φ, ·) over K′ and monotone maps red_ι : Sub_M(ι) → Sub_N(ι) such that, for all finite ι, κ, S ∈ Sub_M(ι), S′ ∈ Sub_M(κ), integer κ × ι matrices t, finitely supported x, reals a and g ∈ 𝒢 (acting on M as in EPGM2 8.5):

- rank(red(S)) = rank(S);
- red((F x)_a) = (Φ x)_a;
- red(g·S) = g·red(S);
- red(S ⊕ S′) = red(S) ⊕ red(S′);
- t̄·red(S) ⊆ red(tS) and rel_N(red(tS), t̄·red(S)) ≤ rel_T(r(tS), t·r(S)).

**(b) Residue data exist (G3).** Let (M, F, ·), T and r be as above, and P a prime, such that:

- (H1) T satisfies the scalar condition at P (LSRSP 4.2);
- (H2) an action a of 𝒢 on T (LSRSP 8.1) has a_g(r(S)) = r(g·S) in all coordinates;
- (H3) r(U + U′) = r(U) + r(U′) for step subspaces U, U′ in one coordinate;
- (H4) rel_T(Σ_i v_i·r((F pow_c(x_i))_(a_i)), scale_1(o^ρ)) = rel_T(Σ_i v_i·r((F Σ_j x_ij)_(a_i)), scale_1(o^ρ)), for block-copy data c, integer ρ × κ matrices v, filtrations x_ij on I_j and reals a_i.

Then residue data over F_P exist, with red = ρ∘r for the reduction ρ of LSRSP 9.2. Residue data over a field K extend along every algebraic extension K′ of K, with red′ = B∘red for a base change B. So residue data exist over every algebraic extension of F_P.

**(b), filed instance.** Let Z = (J, Δ, M, F) be a power-invariant Gaussian model, P a prime, and (T, U, a, r) local data of Z at P (AGG T3(e)). Then (H1)–(H4) hold:

- (H1) and (H2) by AGG T3(e);
- (H3) by AGG T3(f);
- (H4) by AGG T3(g) with r((F x)_b) = A_b(x).

The geometry of Z is EPGM2 11.5. So the residue geometries over F_P and over F̄_P of filed §6(b) exist.

Checks:

- Under the trivial scalar condition in place of (H1), LSRSP 9.3(b) gives a system over ℚ and no residue geometry. (H1) is what makes the residue system one of characteristic P.
- For K′ = F_P, take the identity base change in the extension step.

Route:

- (a) as filed:
  - mass rank(f(W)) = 1;
  - each f∘F(x) is an L² filtration (CRL2 8.2);
  - (pair) gives the joint rank measures (CRL 4.2–4.3), hence chain, normal and preserved distances;
  - CRL2 8.2(b) gives ⊞ at preserved distance, hence scale, add, lift (with ϱ = 0 separately) and dist lift;
  - equivariance by hypothesis.

  Nothing divides, so R and R′ may be rings (EPGM2 5.1 is over rings).
- (a″): apply (a) to f = B in one coordinate. (pair) holds because B preserves ∩ and rank. (power) holds by T5(c), applied with M′ = M and B′ = B to the two families of steps.
- (b): the filed steps 1–3, with (H1)–(H4) in place of the local-data citations:
  - ρ∘r has ranks lr = rank (LSRSP 9.2, AGG T2), ⊕, images and the defect bound (LSRSP 9.2), and equivariance (LSRSP 9.4 with (H2));
  - (pair) from (H3), additivity of ρ and modularity of rank;
  - (power) from (H4), since every matrix over F_P lifts to ℤ and rank ρ(Y) = rel_T(Y, scale_1(o^μ));
  - the extension step: (a″), with ranks (B2), ⊕ by T5(b), images by (B3), and the defect bound since B preserves rel.

Locators: AAC26:

- SRI/CardIdentity2.lean: the transport lemma, over two fields;
- SRI/NumberFieldFinrankCondition.lean: residue data relative to a saturated realisation, over any field, the source's own form of G3;
- SRI/IntCastSurjectiveAct.lean, SRI/DepSubalgebraEndDegreeDepData.lean: the construction over F_P;
- SRI/AppEqRel.lean: base change of a Gaussian geometry and extension of residue data along any algebraic extension;
- SRI/SurjectiveEqCone.lean: F̄_P.

Status:

- (a): T1 given CRL2 8.2;
- (a″): T1 given (a) and T5(c), (d);
- (b): T1 given (a), (a″), T5(a), the existence in T5(d), and LSRSP 9.1–9.4. The filed instance adds AGG T3(e)–(g), which are T2 there through T3(b), (d), (f), (g).

### T7. Arithmetic Gaussian geometries (filed §7; G7)

**Definition.** An arithmetic Gaussian geometry A is a Gaussian geometry (M, F, ·) over ℚ with the following data and conditions; ℓ and P range over the primes.

- *On (M, F).*
  - (A1) For disjoint finite sets of coordinates, the families generated by the steps of F(x) for x on each are independent closed classes (EPGM 7.1). This is prod of EPGM2 3.1 for finitely supported filtrations.
  - (A2) The step-generated subspaces are rd-dense in every Sub_M(ι).
- *The place at ℓ.*
  - (A3) A place 𝔓_ℓ = (T_ℓ, 𝔯_ℓ, B_ℓ, Λ_ℓ) for the continuous rank lattice Sub_M(1) of total rank 1 (LSRSP 12.2). It has unit subspace o_ℓ, relative size rel_ℓ, space X_ℓ, point map ev_ℓ and pairing b^ℓ (LSRSP 12.3).
  - (A4) B_ℓ = X_ℓ.
  - (A5) T_ℓ satisfies the scalar condition at ℓ: q·C = scale_(v_ℓ(q))(C) for closed C and integers q ≠ 0 (Mathlib `padicValInt`).
- *The local realisation at ℓ.*
  - (A6)–(A11) Monotone maps r_ℓ that form a saturated realisation of M in T_ℓ (AGG T2), with (A7) r_ℓ = 𝔯_ℓ in one coordinate.
  - (A12) An action a^ℓ of 𝒢 on T_ℓ (LSRSP 8.1).
  - (A13) a^ℓ_g(r_ℓ(S)) = r_ℓ(g·S).
  - (A14) The conclusion of AGG T4 for the r_ℓ: for its data (ρ, n, U_j, v, S_0, …, S_n), one row allocation w of [1 | v], with the column sums stated there, satisfies Σ_ℓ log ℓ·Σ_(i<n) rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w).
- *The residue geometry at P.* (A15)–(A21) Residue data (Res_P = (N_P, Φ_P, ·), red_P) of (M, F, ·; T_P, r_P) over F̄_P, in the sense of T6. F̄_P is an algebraic closure of F_P (Mathlib `AlgebraicClosure`, `ZMod`).

Nothing ties the place to r_ℓ beyond (A7).

**Derived notions.**

- The local image defect ldef_ℓ(t, S) = rel_ℓ(r_ℓ(tS), t·r_ℓ(S)) and the global image defect gdef(t, S) = Σ_ℓ log ℓ·ldef_ℓ(t, S), both in [0, ∞]. The development also has their real parts; here they stay in [0, ∞].
- The reduced filtration red_P∘y of an L² filtration y of Sub_M(1).
- Finitely step-generated filtrations: finitely many values, all step-generated.
- 𝒢 acts on X_ℓ by isometries fixing o_ℓ (LSRSP 8.2), and on L² filtrations (EPGM2 5.2).

**(a) Equivariance at primes.** ev_ℓ(g·y) = g·ev_ℓ(y), and b^ℓ_(g·z)(g·n) = b^ℓ_z(n).

**(b) Fixed filtrations.** A 𝒢-fixed L² filtration of Sub_M(1) is const_(m(y)). This is EPGM2 5.5, cited.

**(c) Local consequences.**

- r_ℓ(W^ι) = o_ℓ^ι. The rest of the filed first line is AGG T2(a) for r_ℓ, cited.
- r_ℓ(∏_j V_j) = ∏_j r_ℓ(V_j).
- r_ℓ(tS) = t·r_ℓ(S) if st = 1 for an integer matrix s.
- Subadditivity: ldef_ℓ(st, S) ≤ ldef_ℓ(s, tS) + ldef_ℓ(t, S).
- ldef_ℓ(t, S) = 0 if st = 1.
- ldef_ℓ(q·t, S) = ldef_ℓ(t, S) + v_ℓ(q)·rank(tS), and gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q), for integers q ≠ 0.
- If tS = W^κ and det p ≠ 0, then ldef_ℓ(p·t, S) = ldef_ℓ(t, S) + v_ℓ(det p).
- ldef_ℓ(diag(t, t₁), S ⊕ S₁) = ldef_ℓ(t, S) + ldef_ℓ(t₁, S₁).
- ldef_ℓ(t, g·S) = ldef_ℓ(t, S).

**(d) Residue consequences.**

- red_P(W^ι) = W^ι and red_P(0) = 0.
- red_P(∏_j V_j) = ∏_j red_P(V_j).
- red_P(S ∩ t⁻¹S″) ⊆ red_P(S) ∩ t̄⁻¹red_P(S″).
- If ldef_P(t, S) < ∞, then rd(red_P(tS), t̄·X) + rd(red_P(S ∩ ker t), X ∩ ker t̄) ≤ rd(red_P(S), X) + 2·ldef_P(t, S) for every X.
- y ↦ red_P∘y maps L² filtrations to L² filtrations, and:
  - it preserves rank measures, first moments, norms and scaling;
  - it commutes with shifts, centring, truncation, discretisation and 𝒢;
  - it sends 1_V to 1_(red_P(V)) and F(x) to Φ_P(x);
  - it is 1-Lipschitz, and ⟨y, z⟩ ≤ ⟨red_P∘y, red_P∘z⟩.

**(e) Rank identity (projects 14–15; G7).**

- rank(t̄·red_P(S)) = rel_P(t·r_P(S), scale_1(o_P^κ)) for every integer κ × ι matrix t;
- hence rank(red_P(S) ∩ red_P(S‴)) = rel_P(trunc_1 r_P(S) ∩ trunc_1 r_P(S‴), scale_1(o_P^ι)).

**(f) Pairing bound (projects 14–15; G7).** Let y, z be L² filtrations of Sub_M(1), where z has finitely many values and z_a = z_⌈a⌉ for every real a. Then b^P_y(ev_P(z)) ≤ ⟨(red_P∘y)°, (red_P∘z)°⟩. With LSRSP 12.3(d) this is a sandwich: ⟨y°, z°⟩ ≤ b^P_y(ev_P(z)) ≤ ⟨(red_P∘y)°, (red_P∘z)°⟩.

**(g) Power-invariant models.** Every power-invariant Gaussian model Z (EPGM2 11.4) gives an arithmetic Gaussian geometry with the same M and F and the action of EPGM2 8.5.

G7: (e) and (f) use, at the one prime P, only (A3)–(A11), the scalar condition at P and the residue laws. So the design states them for residue data over any field of characteristic P (T6) of a saturated realisation r into a closed system satisfying the scalar condition at P, with the place of r's one-coordinate part (LSRSP 12.2(a)). For A they hold at every P.

Checks:

- (A5) excludes q = 0.
- For ι empty every condition holds trivially.
- In (e), t = 1 gives rank(red_P(S)) = rank(S), and t = 0 gives 0 = 0.
- In (f), z = 0 gives 0 ≤ 0. For y = z, both ends of the sandwich equal ‖y°‖², by (d) and LSRSP 12.3.
- In (c), ldef_ℓ(ℓ·1, S) = rank(S) for S in one coordinate, since ldef_ℓ(1, S) = 0 and v_ℓ(ℓ) = 1.

Route: as filed.

- (a): LSRSP 12.4 with γ(y) = g·y.
- (c):
  - products through the block projections and (A10);
  - the defect laws through CRL 10.1, LSRSP 5.2, 5.4, 7.2 and RMRF2 1.1.
- (d):
  - products by the first half of (A21) for block inclusions and projections;
  - distances by rank–nullity (CRL 10.2) and the triangle inequality;
  - filtrations by CRL2 8.2 and CRL 3.1–3.4.
- (e):
  - "≥" from (A21) for u = [t | P·1] on S ⊕ W^κ;
  - "≤" by rank–nullity and the modular law, using the subspace (S ⊕ W^κ) ∩ ker[t | −P·1];
  - then [1 1] on S ⊕ S‴ for the meet.
- (f):
  - the local bound h(S, n) ≤ Σ_b rel(trunc_1 S ∩ trunc_1 U_b, scale_1(o)) for a lattice n squeezed by z (LSRSP 13.1, 13.2);
  - then (e), CRL 8.1(b) and LSRSP 13.5;
  - integrate over β, and conclude by density (CRL 6.4) and continuity (LSRSP 12.3(c), CRL2 8.2).
- (g): condition by condition:
  - EPGM2 11.5 and 9.1 for (M, F, ·), (A1), (A2);
  - AGG T3(e) at every prime, with the place of LSRSP 12.2(a), for (A3)–(A13);
  - AGG T4 for (A14);
  - T6(b) at every P for (A15)–(A21).

  The choices at all primes use the axiom of choice.

Locators:

- AAC26:
  - SRI/ArithmeticGaussianGeometry.lean: definition, derived notions, (a), (b);
  - SRI/SurjectiveIffValuation.lean: the place;
  - MDD/RedBound.lean, LSD/SubHI.lean: (c), (d).
- Projects 14–15 only:
  - P14 ISS/PrimeIdealComponents/ResRed.lean and SupIdem.lean: (e);
  - P14 RPA/StepIntegrals/PrimesSubCondition.lean and IntegralIdentityRes.lean, P14 GRE/PrimeDigitCones/DigitsCore.lean: (f).

Status:

- the definition and (a)–(e): T1. The filtration statements of (d) are given CRL2 8.2;
- (f): T1 given LSRSP 12.3, 13.1, 13.2, 13.5 and CRL2 8.2;
- (g): T1 given AGG T3(e), T4 and T6(b), whose inputs of status T2 and T3 are named there.

### T8. Existence (filed §8; G6)

**(a)** Each of the following gives an arithmetic Gaussian geometry:

- a represented Gaussian model, via EPGM2 11.4 and T7(g) (G6);
- a seed model on the mixed alphabet, via EPGM2 9.5 (G6);
- a binary seed model, via EPGM2 4.3 (the filed statement).

The system and F are rebuilt on the way. The passages take limits along chosen ultrafilters, and T7(g) chooses data at every prime, so the geometry is not canonical.

**(b)** An arithmetic Gaussian geometry exists (G6: stated unconditionally). It is T8(a) applied to the binary model of GMFPP2 T22(c).

The source development builds arithmetic Gaussian geometries only from a power-invariant model (T7(g), T9) and by replacing residue data. None is built from explicit lattices, and this roadmap gives no example.

**Inputs, as filed (re-checked by the design at the then-current heads).**

- GMFPP 6.5, the existence of a certificate. The GMFPP design makes it T1 given ArithmeticTensorPricesPartII 9.2(b). It was filed as T3 there, and §8 there is 6.4.
- GMFPP2 T22(a)–(c).
- EPGM2 4.3, 7.2, 9.5, 10.3, 11.4 and 11.5, and through them RMRF2 and LSRSP 10.1.
- AGG T3, T4.
- CRL2 8.2.
- T5(a), T5(d) and T6(b).

Locators:

- AAC26 SRI/SurjectiveIffValuation.lean;
- P/GaussianGeometryExistence/Diophantine/BinaryGaussianModel.lean;
- P14 P/GaussianGeometryExistence/Analytic/BinaryGaussianModel.lean. In projects 14–15, (b) is stated without hypotheses.

Status:

- (a): T1 given EPGM2 4.3, 9.5, 11.4 and T7(g);
- (b): T1 given (a) and GMFPP2 T22(c), which is T1 there given its T22(b) and GMFPP 6.5.

### T9. Exact two-step joins and Galois-invariant residue ranks (filed §9, projects 14–15; G4)

Every power-invariant Gaussian model gives an arithmetic Gaussian geometry A such that:

- (i) for every prime ℓ and step subspaces U, U′ in one coordinate, r_ℓ(U + U′) = r_ℓ(U) + r_ℓ(U′);
- (ii) for every prime P, every σ ∈ Gal(F̄_P/F_P), every κ′ × κ matrix t over F̄_P and every S ∈ Sub_M(κ), rank(σ(t)·red_P(S)) = rank(t·red_P(S)). The Frobenius σ(c) = c^P is the filed case, rank(t^(P)·red_P(S)) = rank(t·red_P(S)).

Every geometry built by T7(g) with the residue data of T6(b) has (i) and (ii). By T8(b), such an A exists.

(ii) is about the subspaces red_P(S) only, not about all of Sub_(N_P)(κ). Neither (i) nor (ii) is among the conditions of T7.

Checks:

- If t has entries in F_P, (ii) is trivial.
- If U ⊆ U′ in (i), (i) is trivial.

Route:

- (i) is AGG T3(f) for the local data used in T7(g).
- (ii): by T6(b), red_P(S) = B(red_0(S)) for a base change B from a system over F_P. Then apply T5(e).

Locators: P14 GGG/BaseGeometryExistence/ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean, PrimesEqRed.lean, Pair.lean and AppRange.lean.

Status:

- (ii): T1 given T5(e), T6(b) and T7(g), whose inputs of status T2 and T3 are named there;
- (i): T1 given AGG T3(f) (T2 there);
- the existence clause: T1 given T8(b).

### Generality decisions

- **G1. The transport lemma over commutative rings.** T6(a) is stated for a Gaussian geometry over a commutative ring R and a system over a commutative ring R′. EPGM2 5.1 defines Gaussian geometries over rings, and the route uses joint rank measures and CRL2 8.2 only. The source states it for two fields. The instances the consumers use are ℚ → F_P, F_P → F̄_P and ℚ → L.
- **G2. Base change of Gaussian geometries.** T6(a″) gives a statement of its own to a step of the filed §6(b) route. The source has it as a separate lemma (SRI/AppEqRel.lean). It is what makes residue data extend along algebraic extensions.
- **G3. Residue data relative to a saturated realisation, and their construction from (H1)–(H4).** The residue laws (A16)–(A21) mention only (M, F, ·), T_P and r_P, and the source defines its residue data relative to exactly that triple, over any field (SRI/NumberFieldFinrankCondition.lean). The filed §6(b) route uses the local data of a power-invariant model only through (H1)–(H4). So T6(b) is stated from (H1)–(H4), over every algebraic extension of F_P, and the local data of AGG T3(e)–(g) are its instance. The source extends residue data along any algebraic extension (SRI/AppEqRel.lean); the field generality is the source's own.
- **G4. Galois invariance of base-changed ranks.** T5(e) holds for every base change along an algebraic extension and every automorphism over the base field. The route is (B4) for the image field σ(E) with the image basis. It needs no change-of-basis matrix and replaces both the source's lemma (Frobenius, F_P → F̄_P only) and the filed route. T9(ii) then holds for all of Gal(F̄_P/F_P), and Frobenius is the filed case.
- **G5. The explicit base change along a finite extension, existence through it, and uniqueness.** T5(a′) is elementary and is the system that #37662 §3 builds for a number field. T5(a) is then the completion of a directed union, which can bring the filed T3 down to T1 given CRL 11.6 (fallback: T3). Uniqueness of base change up to unique isomorphism is (d) with ψ = id.
- **G6. Existence from every stage, and unconditionally.** T8(a) is stated for represented, mixed-alphabet seed and binary seed models. Each form is one composition with EPGM2 11.4, 9.5 and 4.3. T8(b) is unconditional, with GMFPP2 T22(c) as a supplier. The filed Needs already name GMFPP2 §22 and GMFPP §§6, 8.
- **G7. The rank identity and the pairing bound one prime at a time.** T7(e), (f) are stated for residue data at one prime P of a saturated realisation into a closed system with the scalar condition at P. Their routes use nothing else. For an arithmetic Gaussian geometry they hold at every prime.

### Status and order

The layers follow the dependencies:

- Layer 3: T5, then T6. T6(a) uses only the suppliers; T6(a″) and T6(b) use T5(a), (c), (d).
- Layer 4: T7, then T8 and T9. T7's definition uses T6's residue data, T7(g) uses T6(b), T8 uses T7(g), and T9 uses T5(e), T6(b), T7(g) and T8(b).

## Suppliers

All are earlier in the merge order, or open targets, pull requests or board designs that the merge order will place before this roadmap. Of those already in ORDER.txt, the last is RMRF2 (entry 503). The base and GMFPP2 are not in ORDER.txt yet. This roadmap goes after AGG and GMFPP2.

- ArithmeticGaussianGeometries (the base; target #37071, triaged as `design`, not yet designed): T1(a) in join form, T2, T2(a), T3(b), (e), (f), (g), T4.
- ContinuousRankLatticesAndFiltrations (#6941): 1.1–1.3, 3.1–3.4, 4.1–4.3, 6.4, 8.1, 9.1–9.4, 10.1–10.3, 11.6, 12.1 (12.4 for a boundary remark).
- ContinuousRankLatticesAndFiltrationsPartII (#7002): 4.1–4.4, 7.1–7.3, 8.2.
- LatticeSystemsWithRealScalingAndPlaces (#7030): 3.1–3.4, 4.1–4.4, 5.2, 5.4, 7.2, 8.1, 8.2, 9.1–9.4, 11.1–11.4, 12.2–12.4, 13.1, 13.2, 13.5.
- RealisationOfMatrixRankFunctionalsPartII (accepted board design; package job in progress): 1.1, 7.1.
- EntropyProfilesAndGaussianModels (#7099): 1.1, 2.1, 2.2, 4.1–4.6, 7.1, 8.2, 10.1.
- EntropyProfilesAndGaussianModelsPartII (#7129): 3.1, 4.3, 5.1, 5.2, 5.5, 7.2, 8.4, 8.5, 9.1, 9.5, 11.4, 11.5.
- GaussianModelsFromPlanarPricesPartII (target #37051, triaged as `part-ii`): T22(c), with (a), (b) for the input list of T8.
- GaussianModelsFromPlanarPrices (design submitted on the board, review asked for changes): 6.4, 6.5, for the input list of T8 only.
- Mathlib:
  - fields: `IntermediateField`, `IntermediateField.finiteDimensional_adjoin`, `IntermediateField.equivMap`, `Algebra.IsAlgebraic`;
  - bases and matrices: `Module.Basis`, `Module.Basis.map`, `Algebra.leftMulMatrix`;
  - closures and finite fields: `AlgebraicClosure`, `IsAlgClosure`, `ZMod`, `FiniteField.frobeniusAlgEquivOfAlgebraic`;
  - valuations: `padicValInt`;
  - tensor products of modules, for the module K′ ⊗_K W.
- Tau Ceti: nothing beyond what the suppliers use. No pinned declaration states any of T5–T9 (searched for submodule systems, Gaussian geometries and closed systems).

No supplier README at its head has a supplier-statement line that names this roadmap or its base. This was checked with the worker's `depgraph.supplier_edges` on the six heads and on the board designs of RMRF2 and GMFPP. The CRL Scope line that assigns base change here, and the EPGM2 consumer lines, are not supplier statements. So no false cycle is expected. The design should declare its consumers under `## Downstream consumers`, and should keep the word "supplier" out of any Scope line that names a consumer.

## Consumers

They cite the filed numbers:

- ArakelovDegreesOnArithmeticGaussianGeometries (#37110): §7 (the definition, (A14), ldef and gdef), §7(c), §8(b).
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#37111): §7, §7(a)–(d).
- HeightsOfFilteredBinaryForms (#37138) and its Part II (#37139): §7, §7(c), §7(d).
- PrimePowerFiltrationSystems (#37161) and its Part II (#37162): §7: residue geometries as Gaussian geometries at P, (A2), reduced filtrations.
- RankDimensionComparisonAndPrimeVanishingPartIII (#37240): §§6–8, §8(a), (b).
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662): §5 (λ_b of (B4)), §6(a) with K′ = L (G1 covers it), §7, §7(c), §7(e), §8, §9, §9(i). Its Part II (#37663) names §9(ii) in a route only.
- Through the above: FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometryPartIII (#37664) and the roadmaps that take its bound as a hypothesis.

## Sources

| Key | Work | Where read | Licence class | Status |
| --- | --- | --- | --- | --- |
| AAC26 | Readable edition of the Alpöge–Anonymous–Claude Lean proofs (Levent Alpöge; edition by Andrew V. Sutherland), 2026: projects 11-abc-roth-subspace-class-groups and 14-l-function-zeros | GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd (still the head on 2026-12-18), through the sources service | author-page (Apache-2.0) | certified |

The filed target names 26 files. All were read through the service at that commit, and none contains sorry or an axiom. Paths are relative to `projects/11-abc-roth-subspace-class-groups/src/P/`, or to `projects/14-l-function-zeros/src/P/` where marked P14:

- Framework/SubmoduleSystems/FiniteMassSystems (FMS): BaseChange.lean, Length.lean, ComapSubmodule.lean.
- Framework/ArakelovDegreeBounds/FiltrationHeights (FH): Matrix.lean, AppIdentity.lean.
- Framework/GaussianModels/StepRankIntegrals (SRI): AppEqRel.lean, CardIdentity2.lean, NumberFieldFinrankCondition.lean, IntCastSurjectiveAct.lean, SurjectiveEqCone.lean, DepSubalgebraEndDegreeDepData.lean, ArithmeticGaussianGeometry.lean, SurjectiveIffValuation.lean.
- Framework/ArakelovDegreeBounds/MapDegreeDefects (MDD): RedBound.lean.
- Framework/SubmoduleSystems/LatticeSystemsAndDegrees (LSD): SubHI.lean.
- GaussianGeometryExistence/Diophantine: BinaryGaussianModel.lean.
- P14, files in projects 14 and 15 only:
  - IntegralSubmoduleSystems/PrimeIdealComponents (ISS): ResRed.lean, SupIdem.lean;
  - RationalPointApproximation/StepIntegrals (RPA): PrimesSubCondition.lean, IntegralIdentityRes.lean;
  - GaloisReductionEstimates/PrimeDigitCones (GRE): DigitsCore.lean;
  - GaloisGaussianGeometry/BaseGeometryExistence (GGG): ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean, PrimesEqRed.lean, Pair.lean, AppRange.lean;
  - GaussianGeometryExistence/Analytic: BinaryGaussianModel.lean.

The manifest records the one key AAC26, with a folder-level locator; files are cited by name only. No identifier of the development is used as a mathematical name. The development is unrefereed, machine-written Lean, cited for definitions and proof routes. G4's route is this roadmap's own; the transport lemma over rings, G5's explicit finite base change and the unconditional T8(b) are this roadmap's statements. No book or paper is cited, and no text was requested: `needs-references.toml` is not written.

## Risks

- *T5(a).* Existence of base change is load-bearing: T6(b) over F̄_P, T7(g), T8 and T9 all rest on it. G5 gives a route through the explicit finite base change, a directed union and CRL 11.6. CRL 11.6 itself rests on an outlined ultraproduct quotient there. If the design cannot write the union step, (a) for infinite algebraic extensions stays T3, as filed.
- *Existence in T5(d).* It needs the join form of AGG T1(a), which the AGG brief plans (its G4) but no design has stated yet.
- *T2 inputs from the base.* T6(b) in the filed instance, T7(g), T8 and T9(i) inherit T2 from AGG T3(b), (d), (f), (g).
- *Suppliers in flux.*
  - The base and GMFPP2 are triaged targets without designs.
  - GMFPP's design was sent back for changes.
  - RMRF2's package is in progress.
  - CRL, CRL2, LSRSP, EPGM and EPGM2 are open pull requests.

  The design should re-check every translated number at the then-current heads, and wait for the base's design numbering or translate it when it appears.
- *G3's hypotheses.* (H4) must be read with r((F x)_b) = A_b(x) to match AGG T3(g). If the base's design states T3(g) in another form, the instance check of T6(b) must follow it.
- *Lean carriers.* `Suggested.lean` needs:
  - finite-mass systems over a field (CRL);
  - Gaussian geometries over a ring (EPGM2 5.1);
  - closed systems, places and the reduction (LSRSP);
  - saturated realisations and local data (the base);
  - a new base-change structure and residue-data structure;
  - `AlgebraicClosure (ZMod P)` for F̄_P.

  Following the family convention, supplier carriers are restated with bodies identical to the suppliers' companion files. The base has no package yet, so its carriers may have to be restated first. No foundations far above the library are needed.
- *Size.* T7 has 21 conditions and seven parts. The design may split it into a layer for the definition with its local and residue consequences, and a layer for (e)–(g).
