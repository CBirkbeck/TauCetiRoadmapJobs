# Roadmap: realisation of matrix rank functionals, part II

**Summary.** This roadmap studies closed systems over a commutative ring R through families of one-coordinate subspaces that generate their lattices densely, and applies the results to the closed systems that realise shift-preorder functionals and column functionals. A closed system has a unit lattice o, a real scaling flow scale_t, truncations and a log index ind on its lattices. Lattice words are built from generators by direct sums, images under right-invertible matrices and intersections with preimages. A closed realisation of a shift-preorder datum (a base tag o, shifts sh_ϑ and numbers r_φ(v, l)) is a monotone map U from tags to closed one-coordinate subspaces of a closed system. U sends o to o and sh_ϑ to scale_(−ϑ), its truncations generate the lattices densely, and its truncated column spans have log index r_φ(v, l) − card(ρ)·φ.

The headline theorems:

- *Log indices of lattice words.* In every lattice system, if (g; k; p) are normal-form data of a lattice word e and U is a family of one-coordinate lattices, then ind(e(U)) = ind([k; p][U∘g]) − ind(k[U∘g]).
- *Comparison.* Let C and C′ be closed systems over R with families V and V′, indexed by one set, that generate their lattices densely. Suppose that some index carries o and o′, that for every index a and real t one index carries scale_t(V(a)) and scale′_t(V′(a)), and that ind′(v[V′∘α]) = ind(v[V∘α]) for every right-invertible matrix v and every labelling α. Then a unique isomorphism C → C′ carries V to V′.
- *Uniqueness and symmetries.* Two closed realisations of one shift-preorder datum are isomorphic by a unique isomorphism matching the realising maps. So are two closed realisations of a column functional f for a predicate Q that holds at the path zero, by a unique isomorphism matching the realising maps at the paths that satisfy Q. When moreover Q is stable under renamings and f satisfies move, the renaming group acts on each by automorphisms.
- *Scalar conditions at a prime.* If a prime ℓ acts on every closed subspace as scale_t for some t > 0, then every nonzero integer q acts as scale_(t·v_ℓ(q)). For a predicate Q that holds at zero, every closed realisation for Q of a column functional with the prime law at ℓ satisfies the scalar condition at ℓ.

RealisationOfMatrixRankFunctionals, the base, supplies column spans, lattice words with their normal forms, dense generation and shift-preorder functionals; it stops at the realisation of a shift-preorder functional in a measured system, and this part goes on to closed systems, maps between them and their realisations. LatticeSystemsWithRealScalingAndPlaces supplies lattice and closed systems, truncation, scalar conditions and actions. ContinuousRankLatticesAndFiltrations supplies measured systems and the distance δ. EntropyProfilesAndGaussianModels supplies column systems and their axioms, and its Part II the existence of closed realisations.

Guide to the layers below:

- Layer 1: relative size on direct sums, and its continuity.
- Layer 2: log indices of lattice words and their rigidity.
- Layers 3–4: morphisms of closed systems, the comparison theorem and actions from dense generation.
- Layer 5: closed realisations of shift-preorder data, their uniqueness and their symmetries.
- Layer 6: closed realisations of a column functional: appended unit columns, the tag form, uniqueness and the renaming group.
- Layer 7: scalar conditions at a prime.

## Conventions

- **Inherited notation.**
  - From RealisationOfMatrixRankFunctionals (the base): right-invertible matrices (1.2); column spans v[U] = Σ_i v_i·U_i, with [v v′] and [k; p] for matrices placed side by side and stacked (1.3, Conventions); lattice words, their values e(U) and the renaming of generators (2.1); normal-form data (g; k; p) (2.3); dense generation of a family 𝓛 by a family U, which includes that every member of U lies in 𝓛(1) (3.4); shift-preorder functionals (o, sh, r) and o_φ = sh_(−φ)(o) (9.1).
  - From ContinuousRankLatticesAndFiltrations: submodule systems over R, Sub(ι), A ⊕ B, products ∏_j A_j and powers U^ι (9.1, 9.2); measured, complete and strict systems, the relative size rel with values in [0, ∞] and the axioms (i)–(iv), and δ(A, B) = rel(A, B) + rel(B, A) (10.1).
  - From LatticeSystemsWithRealScalingAndPlaces: lattice systems with unit lattice o, lattices L(ι), shifts shift_s, the axioms (L1)–(L7), chain, tails and the log index ind (3.1, 3.2); the space X (3.4); closed systems with closed subspaces C(ι), scale_t, trunc_φ(S) = S + scale_φ(o^ι) and the axioms (C1)–(C7) (4.1); the v-scalar conditions, the scalar condition at a prime ℓ with v_ℓ the ℓ-adic valuation, and the trivial scalar condition (4.2); actions of a group (8.1).
  - From EntropyProfilesAndGaussianModels: coordinate alphabets, paths, finitely supported filtrations and zero (4.1, 4.2); the renaming group 𝒢 and transport g·x (2.1, 2.2, 4.2); common chains, d_I and ‖x‖ (5.3–5.5); column systems s = (v, x, β), the unit vectors e_j, the unit-column condition and Q-admissibility (8.1, Conventions); CA with add, diag, mono, triangular, move and raise (8.3); PD with (prime), pair and G(d, ϑ) = E max(dZ − ϑ, 0) (8.4); the closure conditions (8.5).
  - From EntropyProfilesAndGaussianModelsPartII: closed realisations of a column functional f for a predicate Q (6.4).
- **Notation introduced here.** Let U map paths to one-coordinate subspaces of a closed system over ℤ, and let s be a column system of shape ρ × κ.
  - The column span of s at U is U[s] = Σ_i s.v_i·scale_(−s.β_i)(U(s.x_i)), in ρ coordinates.
  - For real φ, s^φ is s with ρ further columns e_j, each labelled zero with shift −φ: its matrix is [s.v 1], its labels are those of s and then zero, its shifts those of s and then −φ. If U(zero) = o, then U[s^φ] = trunc_φ(U[s]).
  - Witness: for s = Id((zero), (β)) and U(zero) = o, U[s] = scale_(−β)(o) = shift_β(o), of log index β, and U[s^φ] = shift_(max(β, −φ))(o), of log index max(β, −φ).
- **Test systems.** The finite-length system of a module E of finite positive length (LatticeSystemsWithRealScalingAndPlaces 6.1), read over ℤ by restriction of scalars (4.5 there), supplies the Checks. The *ℚ system* is the one with R = E = ℚ, the *𝔽_p system* the one with R = ℤ and E = 𝔽_p, and the *ℚ² system* the one with R = ℚ and E = ℚ². In the ℚ system, o is ℚ on (−∞, 0] and 0 after, shift_c(o) is ℚ on (−∞, c] and 0 after, and ind(shift_c(o)) = c. Every Check that uses one of these systems rests on those two sections; the *Needs:* lines below list them only where a Check cites another statement about them.
- **Directions.** On lattices scale_t = shift_(−t), so scale_t shrinks for t ≥ 0 and ind(scale_t(o)) = −t. trunc_φ(S) decreases as φ increases.
- **Morphisms.** A morphism of closed systems (3.1) is defined on closed subspaces only. It is not a morphism of submodule systems in the sense of ContinuousRankLatticesAndFiltrations 9.3, which is defined on all distinguished subspaces and commutes with all preimages.
- **Values.** rel and δ take values in [0, ∞], with 0·∞ = 0; ind is real.
- **Generality.**
  - Layer 1 holds in every measured system, with strictness only for the closedness of inclusion. Layer 2 holds in every lattice system, and Layers 3–5 and 7.1 in closed systems over every commutative ring R.
  - Shift-preorder data in Layer 5 carry no axioms. For a shift-preorder functional over ℤ, EntropyProfilesAndGaussianModelsPartII 6.3 gives a closed realisation.
  - Layer 6 and 7.2 are over ℤ: column systems have integer matrices, and the closed realisations of EntropyProfilesAndGaussianModelsPartII 6.4 are closed systems over ℤ.
- **Partial objects.** A closed realisation of a column functional constrains U only at paths in Q. No statement depends on the values of U elsewhere.
- **Routes.** Every route below is complete from Mathlib, the cited sections of the supplier roadmaps and earlier sections. The existence clause of 7.2(c) rests on EntropyProfilesAndGaussianModelsPartII 6.4. Its route passes through 6.3 there and LatticeSystemsWithRealScalingAndPlaces 10.1, which outlines its own. Nothing else here rests on an existence statement.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. There:
  - the definitions of the suppliers that the statements use are restated with the same bodies, since the Lean file imports no roadmap: the matrix action (`matrixAct`), submodule, measured and complete strict systems (`IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem`), powers and direct sums (`coordPower`, `coordSum`), lattice and closed systems (`IsLatticeSystem`, `IsClosedSystem`), the log index (`latticeLogIndex`) and the v-scalar conditions (`IsScalarCondition`) of ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces; column spans (`colSpan`) of RealisationOfMatrixRankFunctionals; and coordinate alphabets with their sample spaces, the path zero, renamings, transport and the renaming group, column functionals, Q-admissibility, the unit-column condition and the scaling of one column (`Alphabet`, `Alphabet.Space`, `Alphabet.zeroPath`, `Alphabet.IsRenamingOn`, `Alphabet.pathTransport`, `Alphabet.IsFiniteRenaming`, `Alphabet.ColumnMap`, `Alphabet.IsAdmissibleSystem`, `HasUnitColumns`, `columnScaled`) of EntropyProfilesAndGaussianModels, as the companion file of its Part II states them;
  - three notions that the suppliers state in prose are formalised from that prose: lattice words and their values (`LatticeWord`, `LatticeWord.wordValue`; RealisationOfMatrixRankFunctionals 2.1), dense generation (`IsDenselyGenerating`; 3.4 there), and closed realisations of a column functional (`Alphabet.IsColumnRealisation`; EntropyProfilesAndGaussianModelsPartII 6.4);
  - submodule systems are indexed by all types in the lowest universe, with their axioms required for finite ones. A one-coordinate subspace is a submodule V of W, with power V^1 in one coordinate, and scale_t(V) is the submodule whose power is scale_t(V^1) (`oneCoordScale`). Morphisms of closed systems are families of maps on all submodules with their axioms required on closed subspaces, so every uniqueness statement is an equality on closed subspaces;
  - column systems have shape Fin m × Fin n, and the renaming group 𝒢 is the set of permutations that are renamings on some finite set of coordinates; a homomorphism from 𝒢 is a map from permutations that is multiplicative on that set.

  The headline statements in the Lean file are 2.1(b), 4.1, 5.2, 6.3, 6.4, 7.1 and 7.2(b), with the definitions 3.1 and 5.1 that they need. The other targets and their Checks are not restated there. Layer 1, 2.2, 3.2 and 4.2 serve the headlines and later roadmaps, and 5.1(a)–(c), 5.3, 6.1 and 6.2 are steps towards them. 7.2(a) is the law for a general t > 0, of which 7.2(b) is the case t = 1 reached through the prime law, and 7.2(c) composes 7.2(b) with 6.3, 6.4 and the existence statement of EntropyProfilesAndGaussianModelsPartII 6.4.
- **Sources.** AAC26 locates statements, with TFR = P/Framework/GaussianModelRealization/TaggedFunctionalRealization, SRI = P/Framework/GaussianModels/StepRankIntegrals, LSD = P/Framework/SubmoduleSystems/LatticeSystemsAndDegrees and MS = P/Framework/SubmoduleSystems/MeasuredSystems under its folder projects/11-abc-roth-subspace-class-groups/src/. The terms lattice system, closed system and tag are the source's. None of its machine-made identifiers is used, and the statements here are self-contained.

## Layer 1: Relative size on direct sums, and its continuity

Throughout, M is a measured system over R (ContinuousRankLatticesAndFiltrations 10.1).

### 1.1 Additivity on direct sums, products and powers

Prove: for A, B ∈ Sub(ι) and C, C′ ∈ Sub(κ),

rel(A ⊕ C, B ⊕ C′) = rel(A, B) + rel(C, C′) in [0, ∞].

Consequently:

- rel(∏_(j ∈ J) A_j, ∏_(j ∈ J) B_j) = Σ_j rel(A_j, B_j) for a finite type J and A_j, B_j ∈ Sub(ι);
- rel(U^ι, V^ι) = card(ι)·rel(U, V) for U, V ∈ Sub(1);
- δ(A ⊕ C, B ⊕ C′) = δ(A, B) + δ(C, C′), and rel(A ⊕ C, 0) = rel(A, 0) + rel(C, 0).

Route:

- *Reduction.* (A ⊕ C) ∩ (B ⊕ C′) = (A ∩ B) ⊕ (C ∩ C′). So axiom (ii), applied on both sides, reduces the identity to B ⊆ A and C′ ⊆ C.
- *Two blocks.* Axiom (iv) for the projection π onto the κ coordinates and D = C′ gives rel(C, C′) = rel(A ⊕ C, W^ι ⊕ C′), since π(A ⊕ C) + C′ = C. By (ii) this is rel(A ⊕ C, A ⊕ C′). The projection onto the ι coordinates, with D = B, gives rel(A, B) = rel(A ⊕ C′, B ⊕ C′) in the same way. Axiom (iii) along B ⊕ C′ ⊆ A ⊕ C′ ⊆ A ⊕ C adds the two.
- *Products and powers.* ∏_j A_j is an iterated direct sum followed by a permutation of coordinates. A permutation matrix and its inverse do not increase rel (10.1 there), so the permutation preserves rel. Induct on card(J); for J empty both sides are 0. U^ι is the product of card(ι) copies of U.

*Needs:* ContinuousRankLatticesAndFiltrations 9.2, 10.1.

**Checks.**

- *Field system.* In the field system of a field K (ContinuousRankLatticesAndFiltrations 10.1, Checks), rel(K ⊕ K, 0 ⊕ K) = 1 = rel(K, 0) + rel(K, K).
- *A sum, not a maximum.* rel(K ⊕ K, 0 ⊕ 0) = 2 = 1 + 1, while the maximum of rel(K, 0) and rel(K, 0) is 1.
- *Infinite values.* In the system on K[x] of infinite mass (10.1 there, Checks), rel(K[x] ⊕ 0, 0 ⊕ 0) = ∞ = ∞ + 0.
- *Empty powers.* For ι empty, U^ι = V^ι = 0, and both sides of the power formula are 0, also when rel(U, V) = ∞.

(AAC26, MS/RelIdentity.lean for products and powers; TFR/GenDirectSumSubmodules.lean, whose direct-sum step of the Lipschitz bound uses the additivity.)

### 1.2 Continuity of the relative size

Prove:

- (a) rel(A, B) ≤ rel(A′, B′) + δ(A, A′) + δ(B, B′) for all A, A′, B, B′ ∈ Sub(ι). Hence, if δ(A_n, A) → 0 and δ(B_n, B) → 0, then rel(A_n, B_n) → rel(A, B) in [0, ∞].
- (b) If M is strict, A_n ⊆ B_n for every n, δ(A_n, A) → 0 and δ(B_n, B) → 0, then A ⊆ B. So inclusion is a closed relation on Sub(ι) × Sub(ι).

Route:

- δ is an extended pseudometric on Sub(ι): it is symmetric, vanishes on the diagonal by axiom (i), and satisfies the triangle inequality because rel does (ContinuousRankLatticesAndFiltrations 10.1).
- (a) The triangle inequality for rel twice: rel(A, B) ≤ rel(A, A′) + rel(A′, B′) + rel(B′, B). Mathlib `continuous_of_le_add_edist`, with the maximum distance on pairs and the constant 2, turns this bound into continuity.
- (b) rel(A_n, B_n) = 0 by axiom (i), so rel(A, B) = 0 by (a), and A ⊆ B by strictness.

Completeness is used nowhere, and strictness only in (b).

*Needs:* ContinuousRankLatticesAndFiltrations 10.1; Mathlib `PseudoEMetricSpace`, `continuous_of_le_add_edist`.

**Checks.**

- *Strictness is needed in (b).* The relative size rel ≡ 0 is complete and not strict (ContinuousRankLatticesAndFiltrations 10.1, Checks). There δ ≡ 0, so the constant sequences A_n = B_n = 0 converge to A = W and to B = 0, and W ⊄ 0 when W ≠ 0.
- *A computation.* In the ℚ system, A_n = shift_(1/n)(o) has δ(A_n, o) = 1/n, and rel(A_n, scale_1(o)) = 1 + 1/n tends to 1 = rel(o, scale_1(o)).

(AAC26, TFR/InstCompleteSpaceSub.lean, which states both in a complete strict system.)

### Examples

The field system of K, where rel(K², 0) = 2; the system on K[x] of infinite mass; the shifted unit lattices of the ℚ system converging to o.

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations 9.2 and 10.1. 1.2 uses ContinuousRankLatticesAndFiltrations 10.1.

## Layer 2: Log indices of lattice words

Throughout, N is a lattice system over R (LatticeSystemsWithRealScalingAndPlaces 3.1), and U = (U(g))_(g ∈ Λ) is a family of one-coordinate lattices of N.

### 2.1 The log index of a lattice word

Prove:

- (a) The value e(U) of every lattice word e is a lattice.
- (b) Let ν, μ be finite types, k a μ × ν and p an ι × ν matrix over R with [k; p] right-invertible, U = (U_j)_(j ∈ ν) a family of one-coordinate lattices, and X = 1[U] = ∏_j U_j. Then k is right-invertible, the column spans [k; p][U] and k[U] and the subspace p(X ∩ ker k) are lattices, and

  ind(p(X ∩ ker k)) = ind([k; p][U]) − ind(k[U]).

- (c) Let (g; k; p) be normal-form data of a lattice word e in ι coordinates (RealisationOfMatrixRankFunctionals 2.3), with n symbols g_1, …, g_n and k of size m × n. Then [k; p] is right-invertible, e(U) = p(1[U∘g] ∩ ker k), and

  ind(e(U)) = ind([k; p][U∘g]) − ind(k[U∘g]).

Route:

- (a) The lattices of N contain every U(g), and by (L3) they are closed under ⊕, under images by right-invertible matrices and under (A, B) ↦ A ∩ t⁻¹B. RealisationOfMatrixRankFunctionals 2.2(b) applies.
- (b) If [k; p]·s = 1, then k times the μ columns of s is the μ × μ identity, so k is right-invertible.
- X = 1[U] is a lattice (LatticeSystemsWithRealScalingAndPlaces 3.3(c)), and so are Y = [k; p]X = [k; p][U] and kX = k[U], by (L3).
- Apply the split exact sequence of 3.3(b) there to Y, in the coordinates μ ⊔ ι. Its first map is the inclusion j of the ι coordinates and its second the projection onto the μ coordinates; the other two maps are the remaining projection and inclusion. The projection maps Y onto kX, and j⁻¹Y = p(X ∩ ker k), a lattice by (L3).
- (c) [k; p] is right-invertible and e(U) = p(1[U∘g] ∩ ker k) by 2.3 of the base; apply (b) to the family U∘g.

*Needs:* LatticeSystemsWithRealScalingAndPlaces 3.1–3.3; RealisationOfMatrixRankFunctionals 1.2, 1.3, 2.1–2.3.

**Checks.**

- *Modularity.* The lattice word g ∩ 1⁻¹g′ has data (g, g′; [1 −1]; [1 0]), and the stacked matrix [[1, −1], [1, 0]] has determinant 1. An invertible integer matrix fixes o² and preserves rel, so the formula reads ind(U ∩ U′) = ind(U) + ind(U′) − ind(U + U′). This is the modular law of LatticeSystemsWithRealScalingAndPlaces 3.2(b).
- *A computation.* In the ℚ system, with U(g) = shift_a(o) and U(g′) = shift_b(o), the value of g ∩ 1⁻¹g′ is shift_(min(a, b))(o), and the formula gives a + b − max(a, b) = min(a, b).
- *Right-invertibility is needed.* The subspace word 2·g is not a lattice word over ℤ. In the 𝔽_2 system with U(g) = o, its value is 2·o = 0, and rel(o, 0) = ∞, so 0 is not a lattice. In the form (b) these are the data with k having no rows and p = (2), whose stacked matrix (2) is not right-invertible over ℤ.
- *Constant families.* If U(g) = o for every g, every lattice word in ι coordinates has value o^ι (RealisationOfMatrixRankFunctionals 2.1, Checks), and both column spans of the formula are powers of o: all three log indices are 0.

(AAC26, LSD/GeneralPosition.lean, for the normal form with right-invertible stacked matrix and the identity in every lattice system; LSD/DirectSumSubmodules.lean, LSD/LatticeSystem.lean.) The form (b) for every pair k, p with [k; p] right-invertible is this roadmap's.

Lean: `IsLatticeSystem.latticeLogIndex_map_inf_ker` states (b), with the one-coordinate lattices U_j given by their powers in one coordinate; (c) is (b) at normal-form data.

### 2.2 Rigidity of log indices

Prove: let N and N′ be lattice systems over R, U and U′ families of one-coordinate lattices of N and N′ indexed by the same Λ, and c, b real numbers. Suppose that

ind′(v[U′∘g]) = c·ind(v[U∘g]) + b·card(ρ)

for every right-invertible ρ × κ matrix v over R and every g : κ → Λ. Then, for all lattice words e, e′ in ι coordinates:

- ind′(e(U′)) = c·ind(e(U)) + b·card(ι);
- rel′(e(U′), e′(U′)) = c·rel(e(U), e′(U));
- if c > 0, then e(U) ⊆ e′(U) exactly when e(U′) ⊆ e′(U′), so e(U) ↦ e(U′) is a well-defined injective map from the values at U to the values at U′ that preserves and reflects inclusion;
- if c < 0, then all values at U in ι coordinates are equal, and so are all values at U′.

Route:

- 2.1(b) in both systems, with the same data. The two terms have m + card(ι) and m rows, so the b-terms leave b·card(ι).
- For lattices, rel(A, B) = ind(A) − ind(A ∩ B) (LatticeSystemsWithRealScalingAndPlaces 3.2(a)). In both systems e(U) ∩ e′(U) is the value of the lattice word e ∩ 1⁻¹e′ (RealisationOfMatrixRankFunctionals 2.2(c)).
- Inclusion is rel = 0, by axiom (i) and strictness. For c < 0 both sides of the identity for rel are ≥ 0, so both vanish.

*Needs:* 2.1; LatticeSystemsWithRealScalingAndPlaces 3.2; RealisationOfMatrixRankFunctionals 2.2; ContinuousRankLatticesAndFiltrations 10.1.

**Checks.**

- *Shifted families.* For N′ = N and U′ = shift_s∘U, the hypothesis holds with c = 1 and b = s. Shifts commute with column spans by (L7), and ind(shift_s A) = ind(A) + s·card(ρ) (LatticeSystemsWithRealScalingAndPlaces 3.2(b)).
- *Rescaled systems.* For c > 0, the same subspaces with relative size c·rel and shifts shift_(s/c) form a lattice system N′, with ind′ = c·ind. U′ = U then satisfies the hypothesis with b = 0.
- *Collapse.* Constant families U(g) = o and U′(g) = o′ satisfy the hypothesis for every c, with b = 0, as all log indices vanish. Every value is then a power of o, which is the collapse that c < 0 forces.

(AAC26, LSD/GeneralPosition.lean, which states the comparison with a nonnegative constant and no b-term.)

### Examples

Modularity as the case of g ∩ 1⁻¹g′; the shifted unit lattices of the ℚ system, whose intersections have log index min(a, b); shifted and rescaled families, with c = 1, b = s and with b = 0.

### Dependencies

2.1 uses LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 and RealisationOfMatrixRankFunctionals 1.2, 1.3 and 2.1–2.3. 2.2 uses 2.1, LatticeSystemsWithRealScalingAndPlaces 3.2, RealisationOfMatrixRankFunctionals 2.2 and ContinuousRankLatticesAndFiltrations 10.1.

## Layer 3: Morphisms of closed systems

Throughout, C and C′ are closed systems over R (LatticeSystemsWithRealScalingAndPlaces 4.1), with unit lattices o and o′, lattices L(ι) and L′(ι), and closed subspaces C(ι) and C′(ι).

### 3.1 Morphisms and isomorphisms

Define a morphism Φ : C → C′ as a family of maps Φ : C(ι) → C′(ι), for all finite ι, such that:

- rel′(Φ S, Φ S′) = rel(S, S′);
- Φ(o^ι) = o′^ι;
- Φ commutes with +, with S ↦ tS and with (S, B) ↦ S ∩ t⁻¹B for every κ × ι matrix t over R and every B ∈ C(κ), with ⊕, and with every scale_t.

An isomorphism is a morphism that is bijective in every ι. The automorphisms of C form a group Aut(C).

Prove:

- (a) Identities are automorphisms, composites of morphisms are morphisms, and the inverse of an isomorphism is a morphism. Every morphism is injective, preserves and reflects inclusion, maps 0 to 0, commutes with ∩ and with every trunc_φ, and maps every scale_t(o^ι) to scale′_t(o′^ι).
- (b) A morphism maps L(ι) into L′(ι) and preserves ind. On L(1) it preserves ∩, ind, the shifts and o, so it maps X isometrically into X′.
- (c) If C′ satisfies the v-scalar condition and there is a morphism C → C′, then C satisfies the v-scalar condition.
- (d) An action of a group Γ on C (LatticeSystemsWithRealScalingAndPlaces 8.1), restricted to the closed subspaces, is a homomorphism Γ → Aut(C). Conversely, a homomorphism Γ → Aut(C), extended by the identity to the other distinguished subspaces, is an action. The two passages are inverse to each other on closed subspaces, the only place where an action is constrained.

Route:

- (a) By axiom (i) and strictness, S ⊆ S′ exactly when rel(S, S′) = 0. So Φ preserves and reflects inclusion and is injective. 0 = tS for the zero matrix t, and S ∩ S′ = S ∩ 1⁻¹S′. Φ(scale_φ(o^ι)) = scale_φ(Φ(o^ι)) = scale_φ(o′^ι), and trunc_φ(S) = S + scale_φ(o^ι). For an isomorphism, applying Φ⁻¹ to each identity for Φ gives the identity for Φ⁻¹.
- (b) A closed S is a lattice exactly when rel(o^ι, S) < ∞ (LatticeSystemsWithRealScalingAndPlaces 4.3(c)), and rel′(o′^ι, Φ S) = rel(o^ι, S). The same holds for rel(S, o^ι), so ind is preserved. On lattices shift_s = scale_(−s) by (C2), and LatticeSystemsWithRealScalingAndPlaces 1.5(b) applies on L(1), as in 8.2 there.
- (c) Φ(q·S) = q·Φ(S) = scale_(v(q))(Φ S) = Φ(scale_(v(q))(S)), and Φ is injective.
- (d) On closed subspaces, the axioms of LatticeSystemsWithRealScalingAndPlaces 8.1 are those of a morphism, together with a_1 = id and a_(gh) = a_g∘a_h. Then a_(g⁻¹) is an inverse of a_g.

*Needs:* LatticeSystemsWithRealScalingAndPlaces 1.5, 3.2, 3.4, 4.1–4.4, 8.1, 8.2; ContinuousRankLatticesAndFiltrations 10.1; and, used by the Checks only, LatticeSystemsWithRealScalingAndPlaces 6.1.

**Checks.**

- *Automorphisms of E.* In a finite-length system, an R-linear automorphism h of E acts by [V] ↦ [hV] (LatticeSystemsWithRealScalingAndPlaces 8.1, Checks), and this is an automorphism.
- *Fixing o is a condition.* For t ≠ 0, scale_t maps every C(ι) bijectively onto itself, preserves rel and commutes with the operations (LatticeSystemsWithRealScalingAndPlaces 4.4). But ind(scale_t(o)) = −t ≠ 0, so scale_t(o) ≠ o, and scale_t is not a morphism.
- *The ℚ and 𝔽_2 systems.* There is no morphism between them in either direction. In the ℚ system 2·o = o, so a morphism Φ to the 𝔽_2 system would give o′ = Φ(o) = Φ(2·o) = 2·o′ = 0. The ℚ system satisfies the trivial scalar condition (LatticeSystemsWithRealScalingAndPlaces 6.1, Checks), and the 𝔽_2 system does not, since 2·o = 0; so (c) excludes a morphism the other way.

(AAC26, SRI/ClosedSubmoduleSystemAction.lean, for actions by integer matrices on one closed system.) Morphisms and isomorphisms between two closed systems are this roadmap's.

Lean: `IsClosedSystemHom` for morphisms, which are asked to send closed subspaces to closed subspaces, and `IsClosedSystemIso` for isomorphisms.

### 3.2 Extension from the lattices

Prove:

- (a) For all finite ι, let λ_ι : L(ι) → L′(ι) be bijections with these properties: they preserve rel and map o^ι to o′^ι; they commute with every shift_s, with A ↦ tA for right-invertible matrices t over R, with (A, B) ↦ A ∩ t⁻¹B for all matrices t over R, and with ⊕. Then there is a unique isomorphism Φ : C → C′ that equals λ_ι on every L(ι).
- (b) Let N be a lattice system over R with chain and tails. Let (T, e) and (T′, e′) be closed systems with comparison maps from N as in LatticeSystemsWithRealScalingAndPlaces 10.1. Then there is a unique isomorphism Φ : T → T′ with Φ∘e_ι = e′_ι for every ι.

Route:

- *Operations on lattices.* A + B = [1 1](A ⊕ B), tA + B = [t 1](A ⊕ B) and A ∩ B = A ∩ 1⁻¹B, with [1 1] and [t 1] right-invertible (RealisationOfMatrixRankFunctionals 1.2). So λ commutes with these operations. It preserves and reflects inclusion, by axiom (i) and strictness, and it maps every scale_u(o^ι) = shift_(−u)(o^ι) to scale′_u(o′^ι).
- *Closed subspaces.* For closed S, the lattices S_n = trunc_n(S) satisfy S_n = S_(n+1) + scale_n(o^ι), and so do their images W_n = λ(S_n) in C′. (C6) gives a closed Φ(S) with trunc_n(Φ S) = W_n for every n ∈ ℕ, unique by LatticeSystemsWithRealScalingAndPlaces 4.3(b). For a lattice S, Φ(S) = λ(S); for every real u, trunc_u(Φ S) = λ(trunc_u S).
- *Laws.* By 4.3(a) there, rel on closed subspaces is the supremum over truncations, so Φ preserves rel. It preserves and reflects inclusion (4.3(b) there), and the same construction applied to the inverse bijections gives an inverse.
  - Φ commutes with + and ⊕, which act on truncations level by level.
  - It commutes with S ↦ tS, because t·scale_n(o^ι) ⊆ scale_n(o^κ) (4.4(b) there), so trunc_n(tS) = t·trunc_n(S) + scale_n(o^κ).
  - It commutes with scale_t by (C3).
  - Φ is an order isomorphism of closed subspaces that commutes with images, and S ∩ t⁻¹B is the greatest closed Y with Y ⊆ S and tY ⊆ B. So Φ commutes with (S, B) ↦ S ∩ t⁻¹B.
- *Uniqueness.* A morphism that equals λ on lattices commutes with truncations (3.1(a)), so it is Φ by 4.3(b) there.
- (b) The bijections e′_ι∘e_ι⁻¹ satisfy the hypotheses of (a).

*Needs:* 3.1; LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3, 4.4, 10.1; RealisationOfMatrixRankFunctionals 1.2.

**Checks.**

- *The identity.* For C′ = C and every λ_ι the identity, Φ is the identity.
- *Shifts are excluded by o.* shift_1 on lattices has every property of (a) except o^ι ↦ o^ι. A closed extension of it would be scale_(−1), which is not a morphism (3.1, Checks).
- *A closed system around itself.* For the lattice system of a finite-length system, take T = T′ that system and e = e′ the identity (LatticeSystemsWithRealScalingAndPlaces 10.1, Checks). Then Φ is the identity.

(AAC26, SRI/DirectSumSubmodules3.lean, for the passage through truncations over ℤ; TFR/Isomorphic.lean.) The uniqueness (b) complements the existence statement of LatticeSystemsWithRealScalingAndPlaces 10.1.

### Examples

Automorphisms of E on a finite-length system; the scaling flow, which commutes with everything but moves o; the absence of morphisms between the ℚ and 𝔽_2 systems.

### Dependencies

3.1 uses LatticeSystemsWithRealScalingAndPlaces 1.5, 3.2, 3.4, 4.1–4.4, 8.1 and 8.2, and ContinuousRankLatticesAndFiltrations 10.1; its Checks use LatticeSystemsWithRealScalingAndPlaces 6.1. 3.2 uses 3.1, LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3, 4.4 and 10.1, and RealisationOfMatrixRankFunctionals 1.2.

## Layer 4: Comparison through densely generating families

Throughout, C and C′ are closed systems over R, and dense generation is that of RealisationOfMatrixRankFunctionals 3.4, with 𝓛 the family of lattices.

### 4.1 The comparison theorem

Prove: let V = (V(a))_(a ∈ A) and V′ = (V′(a))_(a ∈ A) be families of one-coordinate subspaces that generate the lattices of C and of C′ densely. Suppose:

- (c1) ind′(v[V′∘α]) = ind(v[V∘α]) for every right-invertible ρ × κ matrix v over R and every α : κ → A;
- (c2) some a₀ ∈ A has V(a₀) = o and V′(a₀) = o′;
- (c3) for every a ∈ A and real t, some a′ ∈ A has V(a′) = scale_t(V(a)) and V′(a′) = scale′_t(V′(a)).

Then there is an isomorphism Φ : C → C′ with Φ(V(a)) = V′(a) for every a, and every morphism C → C′ that carries V to V′ equals Φ; in particular Φ is unique. Conversely, (c1) holds whenever some morphism carries V to V′.

Route:

- *Values of words.* By 2.2 with c = 1 and b = 0, applied in both directions, e(V) ↦ e(V′) is a well-defined bijection from the values of lattice words at V onto those at V′, and it preserves rel.
- *Lattices.* The values at V are δ-dense in L(ι). L′(ι) is δ-closed in Sub′(ι) by (L4), and Sub′(ι) is δ-complete (ContinuousRankLatticesAndFiltrations 10.1). The bijection is a δ-isometry, so it extends uniquely to a δ-isometry λ : L(ι) → L′(ι) (Mathlib `Isometry.isUniformInducing`, `uniformly_extend_spec`, `uniformContinuous_uniformly_extend`, `uniformly_extend_unique`). The extension of the inverse bijection is the inverse of λ, and λ preserves rel by 1.2(a).
- *Operations.* On values of words λ commutes with ⊕, with images under right-invertible matrices and with A ∩ t⁻¹B, the operations of lattice words. These operations are δ-Lipschitz, by the contraction inequalities (ContinuousRankLatticesAndFiltrations 10.1), so λ commutes with them on all lattices.
- *Unit lattice.* o^ι = V(a₀)^ι is the value of a lattice word (RealisationOfMatrixRankFunctionals 2.2(c)), so λ(o^ι) = o′^ι by (c2).
- *Shifts.* By (c3) there is, for each s, a map σ : A → A with shift_s∘V = V∘σ and shift′_s∘V′ = V′∘σ. Shifts commute with the operations of words (L7), so shift_s(e(V)) is the value at V of e with its generators renamed along σ (RealisationOfMatrixRankFunctionals 2.1), and likewise at V′. So λ commutes with the shifts.
- *Closed subspaces.* 3.2(a) extends λ to an isomorphism Φ.
- *Uniqueness and converse.* A morphism carrying V to V′ carries e(V) to e(V′). It preserves rel, so on lattices it agrees with λ by density, and it is Φ by 3.2(a). It preserves ind and commutes with column spans (3.1), which gives (c1).

*Needs:* 1.2, 2.2, 3.1, 3.2; RealisationOfMatrixRankFunctionals 2.1, 2.2, 3.4; LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1, 4.3; ContinuousRankLatticesAndFiltrations 10.1; Mathlib `Isometry.isUniformInducing`, `uniformly_extend_spec`, `uniformContinuous_uniformly_extend`, `uniformly_extend_unique`.

**Checks.**

- *The identity.* C′ = C and V′ = V give the identity.
- *A shifted family.* For C′ = C and V′ = shift_1∘V, (c1) fails: ind(v[V′∘α]) = ind(v[V∘α]) + card(ρ). (c2) fails as well, since V′(a₀) = shift_1(o) ≠ o.
- *(c1) separates the ℚ and 𝔽_2 systems.* In both, the family V(c) = shift_c(o), c ∈ ℝ, generates the lattices densely: every lattice is the value of a lattice word at it. (c2) holds with a₀ = 0 and (c3) with a′ = c − t. The matrix v = (1 2) is right-invertible over ℤ, with right inverse (1, 0)ᵀ. With labels (0, 1), v[V∘α] = o + 2·shift_1(o) is shift_1(o), of log index 1, in the ℚ system, and o, of log index 0, in the 𝔽_2 system. By 3.1, Checks, the two systems are not isomorphic.
- *Dense generation is needed.* In the ℚ² system the family V(c) = shift_c(o) has the same log indices of column spans as in the ℚ system: every level of every value is ℚ² ⊗ W for a subspace W of ℚ^ρ, and rel is divided by len E = 2. It does not generate densely. The lattice equal to ℚ² on (−∞, 0], to a line on (0, 1] and to 0 after is at distance at least 1/2 from every value. And the systems are not isomorphic: the closed one-coordinate subspaces of the ℚ system are totally ordered, while two distinct lines on (−∞, 0] are incomparable in the ℚ² system.

(AAC26, TFR/Isomorphic.lean, which compares two families in one complete system over a commutative ring and extends by completeness; SRI/DirectSumSubmodules3.lean, over ℤ.)

Lean: `IsClosedSystem.exists_iso_of_isDenselyGenerating`, with dense generation as `IsDenselyGenerating`, (c3) through `oneCoordScale`, and the uniqueness among all morphisms; the converse is not restated there.

### 4.2 Actions from dense generation

Prove: let V = (V(a))_(a ∈ A) generate the lattices of C densely, let Γ be a group, and let ψ_g : A → A, for g ∈ Γ, be maps such that:

- (a1) V∘ψ_1 = V and V∘ψ_(gh) = V∘ψ_g∘ψ_h for all g, h ∈ Γ;
- for every g, (c1)–(c3) of 4.1 hold for C′ = C and V′ = V∘ψ_g.

Then there is a unique homomorphism g ↦ Φ_g from Γ to Aut(C) with Φ_g(V(a)) = V(ψ_g(a)) for all g and a. The corresponding action (3.1(d)) gives an action of Γ on X by isometries fixing o (LatticeSystemsWithRealScalingAndPlaces 8.2). Conversely, every homomorphism g ↦ Φ_g from Γ to Aut(C) arises in this way: there are an index set, a family on it that generates the lattices of C densely and maps ψ_g satisfying (a1) and (c1)–(c3) whose homomorphism is g ↦ Φ_g.

Route:

- By (a1), V(a) = V(ψ_g(ψ_(g⁻¹)(a))). So every value of a lattice word at V is the value at V∘ψ_g of the word with generators renamed along ψ_(g⁻¹) (RealisationOfMatrixRankFunctionals 2.1), and V∘ψ_g generates densely.
- 4.1 gives Φ_g. Its uniqueness gives Φ_1 = id, from V∘ψ_1 = V, and Φ_g∘Φ_h = Φ_(gh), since both carry V(a) to V(ψ_(gh)(a)).
- *Enlargement.* Let A⁺ = (A ⊔ {∗}) × ℝ, V⁺((a, t)) = scale_t(V(a)) and V⁺((∗, t)) = scale_t(o). Its members are lattices: the V(a) are (RealisationOfMatrixRankFunctionals 3.4), and scale_t = shift_(−t) on lattices by (C2) of LatticeSystemsWithRealScalingAndPlaces 4.1. It contains V, as scale_0 is the identity on closed subspaces (4.4(a) there), so it generates densely. It carries o at (∗, 0), and the flow law scale_t∘scale_s = scale_(t+s) makes it closed under every scale_t.
- *Converse.* Given g ↦ Φ_g, take the index set A⁺ × Γ, the family V′(b, h) = Φ_h(V⁺(b)) and ψ_g(b, h) = (b, gh). V′ contains V⁺, so it generates densely, and (a1) is the group law. V′∘ψ_g = Φ_g∘V′, and Φ_g preserves ind, commutes with column spans and with scale_t, and fixes o. This gives (c1), (c2) with the index ((∗, 0), 1), and (c3) with the index ((c, s + t), h) for ((c, s), h). By uniqueness the homomorphism produced is g ↦ Φ_g.

*Needs:* 3.1, 4.1; RealisationOfMatrixRankFunctionals 2.1, 3.4; LatticeSystemsWithRealScalingAndPlaces 4.1, 4.4, 8.1, 8.2.

**Checks.**

- *The trivial group.* Γ = {1} with ψ_1 the identity gives Φ_1 = id.
- *Shifts are not actions.* In the ℚ system, take V(c) = shift_c(o) and ψ_s(c) = c + s for s ∈ ℝ. Then (a1) holds, but (c2) fails for s ≠ 0: it would need some c with shift_c(o) = o and shift_(c+s)(o) = o. This matches LatticeSystemsWithRealScalingAndPlaces 8.1, Checks.

(AAC26, SRI/ClosedSubmoduleSystemAction.lean, for the action theorem with integer matrices on one closed system over ℤ.)

### Examples

The ℚ and 𝔽_2 systems with the family of shifted unit lattices, separated by the column span of (1 2); the ℚ² system, where the same family does not generate densely; the action built from a given action on the index set A⁺ × Γ.

### Dependencies

4.1 uses 1.2, 2.2, 3.1, 3.2, RealisationOfMatrixRankFunctionals 2.1, 2.2 and 3.4, LatticeSystemsWithRealScalingAndPlaces 3.1, 3.2, 4.1 and 4.3, and ContinuousRankLatticesAndFiltrations 10.1. 4.2 uses 3.1, 4.1, RealisationOfMatrixRankFunctionals 2.1 and 3.4, and LatticeSystemsWithRealScalingAndPlaces 4.1, 4.4, 8.1 and 8.2.

## Layer 5: Closed realisations of shift-preorder data

Throughout, T is a preorder and ≈ is its equivalence: x ≈ y when x ≤ y and y ≤ x. A shift-preorder datum on T over R is a triple (o, sh, r) as in RealisationOfMatrixRankFunctionals 9.1: a base tag o ∈ T, maps sh_ϑ : T → T for real ϑ, and real numbers r_φ(v, l) for real φ, ρ × κ matrices v over R and labellings l : κ → T. None of the twelve axioms of 9.1 there is asked; a shift-preorder functional is a datum that satisfies them. As there, o_φ = sh_(−φ)(o).

### 5.1 Closed realisations

Define a closed realisation of a datum (o, sh, r) over R as a closed system C over R together with a map U from T to the closed one-coordinate subspaces of C such that:

- (1) U is monotone;
- (2) U(o) = o;
- (3) U(sh_ϑ(x)) = scale_(−ϑ)(U(x)) for every tag x and real ϑ;
- (4) the truncations trunc_φ(U(x)), over (x, φ) ∈ T × ℝ, generate the lattices of C densely;
- (5) for every real φ, every ρ × κ matrix v over R and every l : κ → T, trunc_φ(v[U∘l]) is a lattice of log index r_φ(v, l) − card(ρ)·φ.

For R = ℤ and a shift-preorder functional, these are (1)–(5) of EntropyProfilesAndGaussianModelsPartII 6.3, which constructs a closed realisation.

Prove, for every closed realisation (C, U):

- (a) equivalent tags have equal images, U(o_φ) = scale_φ(o), trunc_φ(U(x)) = U(x) + U(o_φ), and rel(v[U∘l], U(o_φ)^ρ) = r_φ(v, l);
- (b) r_φ(v, l) depends on l only through U∘l, and r_φ(v, l) = 0 when κ is empty;
- (c) for every isomorphism Φ : C → C′ (3.1), (C′, Φ∘U) is a closed realisation of the same datum.

Route:

- (a) Monotonicity gives the first claim, and (2) with (3) gives U(o_φ) = scale_φ(U(o)) = scale_φ(o). For the last claim, put B = scale_φ(o^ρ) and S = v[U∘l]. Axiom (iv) of ContinuousRankLatticesAndFiltrations 10.1 with the identity matrix gives rel(S, B) = rel(S + B, B). As B ⊆ S + B are lattices, this is ind(S + B) − ind(B) (LatticeSystemsWithRealScalingAndPlaces 3.2(a)), with ind(B) = −card(ρ)·φ. For a shift-preorder functional over ℤ these are the consequences stated in EntropyProfilesAndGaussianModelsPartII 6.3; the route uses neither the axioms nor a property of ℤ.
- (b) (5) expresses r_φ(v, l) through trunc_φ(v[U∘l]). For κ empty, v[U∘l] = 0, and trunc_φ(0) = scale_φ(o^ρ) has log index −card(ρ)·φ.
- (c) Φ is an order isomorphism of closed subspaces. It commutes with column spans, scale and truncation, preserves ind and rel, and maps L(ι) onto L′(ι) (3.1). So it carries values of lattice words at the truncations to values at their images, and preserves δ, which gives (4).

*Needs:* 3.1; LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.4; RealisationOfMatrixRankFunctionals 1.3, 3.4, 9.1; ContinuousRankLatticesAndFiltrations 10.1; and, for the comparison in the text and the Checks only, EntropyProfilesAndGaussianModelsPartII 6.3.

**Checks.**

- *The integral functional.* Take T = ℝ, o = 0, sh_ϑ(x) = x + ϑ and r the integral functional of RealisationOfMatrixRankFunctionals 9.1, Checks, with rank over ℚ. The ℚ system with U(x) = shift_x(o) is a closed realisation (EntropyProfilesAndGaussianModelsPartII 6.3, Checks): ind(trunc_0(U(x))) = max(x, 0) = r_0((1), (x)).
- *Realisation does not force the axioms.* With the discrete order on ℝ and the same o, sh, r and U, (1)–(5) still hold. But (s4) of RealisationOfMatrixRankFunctionals 9.1 fails, since 0 ≤ 1 is false in the discrete order.
- *No closed realisation on a point.* If T = {o}, then (2) and (3) give o = scale_(−ϑ)(o), so 0 = ind(o) = ϑ for every ϑ, which is false for ϑ ≠ 0.

(AAC26, TFR/ShiftPreorder.lean, TFR/SubEqApp.lean.)

Lean: `IsShiftPreorderRealisation`, with the datum in the form of RealisationOfMatrixRankFunctionals 9.1 and the truncations of (4) written U(x) + scale_φ(o).

### 5.2 Uniqueness

Prove: for two closed realisations (C, U) and (C′, U′) of the same datum over R, there is an isomorphism Φ : C → C′ with Φ(U(x)) = U′(x) for every tag x, and every morphism with this property equals Φ. In particular, for a shift-preorder functional over ℤ, the closed realisation of EntropyProfilesAndGaussianModelsPartII 6.3 is unique up to a unique isomorphism.

Route: apply 4.1 with A = T × ℝ, V(x, φ) = trunc_φ(U(x)), V′ defined from U′ in the same way, a₀ = (o, 0), and a′ = (sh_(−t)(x), φ + t) for a = (x, φ).

- Dense generation is (4). (c2) is (2). (c3) is (3) together with (C3) of LatticeSystemsWithRealScalingAndPlaces 4.1: scale_t(trunc_φ(U(x))) = trunc_(φ+t)(U(sh_(−t)(x))).
- *(c1).* For α = ((l_i, φ_i))_i, v[V∘α] = [v v][U∘(l ⊔ (o_(φ_i))_i)] by 5.1(a). It is a lattice, and its log index is the limit, as φ → +∞, of the log indices of its truncations (LatticeSystemsWithRealScalingAndPlaces 4.3(c)). By (5) these are r_φ([v v], l ⊔ (o_(φ_i))_i) − card(ρ)·φ, the same numbers in C′.
- 4.1 gives Φ with Φ(V(a)) = V′(a). Φ commutes with truncations, so trunc_n(Φ U(x)) = trunc_n(U′(x)) for every n, and Φ(U(x)) = U′(x) by 4.3(b) there. Conversely, a morphism Ψ with Ψ(U(x)) = U′(x) commutes with truncations (3.1(a)), so it carries V to V′, and Ψ = Φ by the uniqueness clause of 4.1.

*Needs:* 4.1, 5.1; LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3; EntropyProfilesAndGaussianModelsPartII 6.3.

**Checks.**

- *One realisation twice.* (C′, U′) = (C, U) gives the identity.
- *Dense generation is needed.* For the integral functional, the ℚ² system with U(x) = shift_x(o) satisfies (1)–(3) and (5), whose log indices are those of the ℚ system (4.1, Checks), but not (4). It is not isomorphic to the ℚ system.

(AAC26, TFR/SubEqApp.lean, for the comparison of realising families in one system.) The uniqueness is this roadmap's.

Lean: `IsShiftPreorderRealisation.exists_iso`.

### 5.3 Symmetries

Prove: let (C, U) be a closed realisation of a datum (o, sh, r) over R, Γ a group, and ψ_g : T → T, for g ∈ Γ, maps such that, for all g, h ∈ Γ, tags x, reals ϑ, φ, matrices v and labellings l:

- ψ_1(x) ≈ x and ψ_(gh)(x) ≈ ψ_g(ψ_h(x));
- ψ_g(o) ≈ o and ψ_g(sh_ϑ(x)) ≈ sh_ϑ(ψ_g(x));
- r_φ(v, ψ_g∘l) = r_φ(v, l).

Then there is a unique homomorphism g ↦ Φ_g from Γ to Aut(C) with Φ_g(U(x)) = U(ψ_g(x)) for every g and x. The corresponding action gives an action of Γ on X by isometries fixing o (LatticeSystemsWithRealScalingAndPlaces 8.2). Conversely, if such a homomorphism exists, then r_φ(v, ψ_g∘l) = r_φ(v, l) for all arguments.

Route: apply 4.2 with A = T × ℝ, V as in 5.2, and ψ_g(x, φ) = (ψ_g(x), φ).

- Equivalent tags have equal images (5.1(a)). With the first two conditions this gives (a1), and (c2) and (c3) as in 5.2.
- *(c1).* U(ψ_g(o_φ)) = U(o_φ), by the second condition and 5.1(a). So v[V∘ψ_g∘α] = [v v][U∘(ψ_g∘l ⊔ (o_(φ_i))_i)], whose truncations have the log indices r_φ([v v], ψ_g∘(l ⊔ (o_(φ_i))_i)) − card(ρ)·φ by 5.1(b). The third condition makes them those of 5.2.
- Φ_g matches the truncations of U(x) and U(ψ_g(x)), and LatticeSystemsWithRealScalingAndPlaces 4.3(b) concludes.
- *Converse.* Φ_g preserves ind and commutes with column spans and truncations, and 5.1(b) applies.

*Needs:* 4.2, 5.1, 5.2; LatticeSystemsWithRealScalingAndPlaces 4.3, 8.2.

**Checks.**

- *The trivial group.* Γ = {1} with ψ_1 the identity gives Φ_1 = id.
- *The integral functional has no other symmetry.* On T = ℝ, ψ(x + ϑ) = ψ(x) + ϑ and ψ(0) = 0 force ψ = id.
- *A translation moves o.* For the integral functional, ψ(x) = x + 1 commutes with sh, but r_0((1), (ψ(x))) = max(0, x + 1) ≠ max(0, x) = r_0((1), (x)) for x > −1. No automorphism carries every U(x) to U(x + 1).

(AAC26, TFR/SubEqApp.lean, for the action on a realising system.)

### Examples

The integral functional on ℝ, realised by the ℚ system, with the discrete order as a datum that is not a functional; the ℚ² system, which satisfies every condition but dense generation.

### Dependencies

5.1 uses 3.1, LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1 and 4.4, RealisationOfMatrixRankFunctionals 1.3, 3.4 and 9.1, and ContinuousRankLatticesAndFiltrations 10.1. 5.2 uses 4.1, 5.1, LatticeSystemsWithRealScalingAndPlaces 4.1 and 4.3, and EntropyProfilesAndGaussianModelsPartII 6.3. 5.3 uses 4.2, 5.1, 5.2 and LatticeSystemsWithRealScalingAndPlaces 4.3 and 8.2. The Checks of 5.1 use EntropyProfilesAndGaussianModelsPartII 6.3.

## Layer 6: Closed realisations of a column functional

Throughout, a coordinate alphabet is fixed, Q is a predicate on paths with Q(zero), f is a column functional (EntropyProfilesAndGaussianModels 8.1), and matrices are integer matrices. A closed realisation of f for Q is one in the sense of EntropyProfilesAndGaussianModelsPartII 6.4: a closed system C over ℤ and a map U from paths to one-coordinate subspaces with U(zero) = o, such that for Q(x), U(x) is closed and every scale_β(U(x)) is a lattice; these lattices generate the lattices of C densely; and for every Q-admissible s, U[s] is a lattice with ind(U[s]) = f(s) (the log index is defined on lattices).

Lean: `Alphabet.IsColumnRealisation`, on column systems of shape Fin m × Fin n (`Alphabet.ColumnMap`), with `Alphabet.IsAdmissibleSystem` for Q-admissibility.

### 6.1 Appended unit columns

Prove: suppose every x with Q(x) is finitely supported, J is a column functional with pair for Q, and f satisfies CA(Q, f) and f(s) ≤ J(s) for every Q-admissible s. Let s be a Q-admissible system of shape ρ × κ. For each row j, let c(j) be a column of s equal to e_j, with label x_(c(j)) and shift β_(c(j)). Then for every real φ

f(s) ≤ f(s^φ) ≤ f(s) + Σ_(j ∈ ρ) G(‖x_(c(j))‖, φ + β_(c(j))),

and f(s^φ) → f(s) as φ → +∞.

Route:

- *Lower bound.* mono, with p = 1 and q the inclusion of the columns of s.
- *The pair bound.* For a label x with Q(x), shift β and real φ, let P be the one-row system with matrix (1 1), labels x and zero, and shifts β and −φ. x and zero are on a common chain, with d_I(x, zero) = ‖x‖ (EntropyProfilesAndGaussianModels 5.3(d), 5.5). raise for f, f ≤ J and pair give f(P) = β + f(T(x, zero, −φ − β)) ≤ β + J(T(x, zero, −φ − β)) = β + E max(‖x‖Z, −φ − β). Since E Z = 0 and G(−d, ϑ) = G(d, ϑ), E max(dZ, −ϑ) = G(d, ϑ). So f(P) ≤ β + G(‖x‖, φ + β).
- *One appended column.* Let s′ be s with one column e_j appended, labelled zero with shift −φ. Write c = c(j), and let P be as above with x = x_c and β = β_c.
  - Let M have rows {0} ⊔ ρ and columns a ⊔ κ ⊔ a′. Row 0 of M is 1 at a and at a′ and 0 elsewhere. The rows in ρ are 0 at a, s.v on κ and e_j at a′. Column a has label x and shift β, and column a′ has label zero and shift −φ.
  - M is block upper-triangular, with diagonal blocks Id((x), (β)) and s′. So triangular, add and diag give β + f(s′) ≤ f(M).
  - M = p·(s ⊕ P)·q, where p adds row 0 to row j, and q is the identity on columns of the same name except for the entry −1 joining column c of s ⊕ P to column a of M. Those two columns carry the same label and shift, so mono gives f(M) ≤ f(s ⊕ P) = f(s) + f(P).
  - Hence f(s′) ≤ f(s) + G(‖x_c‖, φ + β_c).
- *All columns.* Append the columns one at a time. Column c(j) stays equal to e_j at each step.
- *Limit.* G(d, ϑ) = E max(dZ − ϑ, 0) decreases to 0 as ϑ → +∞, by dominated convergence.

Every system above is Q-admissible: its labels are labels of s or zero, and its unit columns are those of s, together with column a for row 0 of M.

*Needs:* EntropyProfilesAndGaussianModels 5.3, 5.5, 8.1, 8.3, 8.4; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- *Equality for J.* Let J satisfy CA(Q, J) and pair, and take f = J and s = Id((zero), (β)). Then f(s) = β, and pair with raise gives f(s^φ) = β + G(0, φ + β) = max(β, −φ). This is the upper bound, as ‖zero‖ = 0, and it tends to β.
- *No rows.* For ρ empty, s^φ = s, and the sum is empty.

(AAC26, SRI/PiecewiseReplicateCol.lean, SRI/UZeroMem.lean.)

### 6.2 The tag form

Define the tag datum of f for Q, over ℤ:

- the tags are the pairs (x, β) with Q(x) and β ∈ ℝ, with (x, β) ≤ (x′, β′) exactly when x = x′ and β ≤ β′;
- the base tag is (zero, 0), and sh_ϑ(x, β) = (x, β + ϑ);
- r_φ(v, l) = f(s(v, l)^φ) + card(ρ)·φ, where s(v, l) is the column system with matrix v whose column i carries the label and the shift of the tag l_i.

Each s(v, l)^φ is Q-admissible, and o_φ = (zero, −φ).

Prove:

- (a) If (C, U) is a closed realisation of f for Q, then V((x, β)) = scale_(−β)(U(x)) makes (C, V) a closed realisation of the tag datum (5.1). This uses nothing of f.
- (b) Under the hypotheses of 6.1, let (C, V) be a closed realisation of the tag datum. Put U(x) = V((x, 0)) for Q(x), and U(x) = 0 otherwise. Then (C, U) is a closed realisation of f for Q.
- (c) The two passages are inverse to each other, up to the values of U at paths outside Q.

Route:

- (a) (1) holds because scale_(−β)(S) ⊆ scale_(−β′)(S) for β ≤ β′ (LatticeSystemsWithRealScalingAndPlaces 4.4(a)). (2) is V((zero, 0)) = U(zero) = o, and (3) is the flow law of scale.
  - (4): trunc_φ(V(a)) is a lattice that tends to the lattice V(a) for δ as φ → +∞ (4.3(c) there). By the Lipschitz bound (RealisationOfMatrixRankFunctionals 3.3), every value of a lattice word at the generators scale_β(U(x)) is a δ-limit of values at their truncations.
  - (5): U[s(v, l)] = v[V∘l], so trunc_φ(v[V∘l]) = U[s(v, l)^φ], of log index f(s(v, l)^φ) = r_φ(v, l) − card(ρ)·φ.
- (b) U(zero) = o by (2), and scale_β(U(x)) = V((x, −β)) by (3).
  - Let s be Q-admissible. U[s] = v[V∘l] for the tags l_i = (s.x_i, s.β_i), so it is closed. Its truncations U[s^n] are lattices of log index f(s^n), which decrease to f(s) by 6.1.
  - By LatticeSystemsWithRealScalingAndPlaces 3.2(b), the decreasing lattices U[s^n] have a lattice lower bound B with ind(B) = f(s). B ⊆ U[s] by 4.3(b) there, and rel(U[s], B) ≤ rel(U[s^n], B) = ind(U[s^n]) − ind(B) → 0. So U[s] = B by strictness, a lattice of log index f(s).
  - With s = Id((x), (−β)) this makes scale_β(U(x)) a lattice.
  - *Dense generation.* trunc_φ(V(a)) = [1 1](V(a) ⊕ V((zero, −φ))) is the value of a lattice word at the generators, so RealisationOfMatrixRankFunctionals 2.2(b) carries (4) over.
- (c) scale_(−β)(V((x, 0))) = V((x, β)) by (3), and scale_0 is the identity on closed subspaces.

*Needs:* 5.1, 6.1; LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 4.4; RealisationOfMatrixRankFunctionals 2.2, 3.3; EntropyProfilesAndGaussianModels 8.1, 8.3; EntropyProfilesAndGaussianModelsPartII 6.4; and, used by the Checks only, RealisationOfMatrixRankFunctionals 9.1.

**Checks.**

- *The tag datum of J at zero.* For f = J with CA(Q, J) and pair, r_φ((1), ((zero, β))) = J(Id((zero), (β))^φ) + φ = max(β + φ, 0). This is the integral functional of RealisationOfMatrixRankFunctionals 9.1, Checks, at the tag β. And V(o_φ) = V((zero, −φ)) = scale_φ(o), as 5.1(a) requires.
- *Values off Q are free.* Changing U at a path outside Q changes no condition of a closed realisation, so (c) holds only on Q.

(AAC26, SRI/SubUZero.lean, SRI/UZeroMem.lean, SRI/PiecewiseReplicateCol.lean; SRI/CoordLeWithZero.lean, for the tag form of the existence statement.)

### 6.3 Uniqueness

Prove: for every column functional f, two closed realisations (C, U) and (C′, U′) of f for Q are isomorphic by an isomorphism Φ with Φ(U(x)) = U′(x) whenever Q(x), and every morphism with this property equals Φ.

Route: 6.2(a) makes both of them closed realisations of the tag datum, and 5.2 gives Φ with Φ(scale_(−β)(U(x))) = scale′_(−β)(U′(x)) for every tag (x, β), equal to every morphism with this property. A morphism commutes with scale (3.1), so these conditions are equivalent to Φ(U(x)) = U′(x) for Q(x).

*Needs:* 3.1, 5.2, 6.2.

**Checks.**

- *An automorphism moves a realisation.* For an automorphism Φ of C, (C, Φ∘U) is a closed realisation of the same f, and the isomorphism of 6.3 from (C, U) to it is Φ.
- *Rigid systems.* For Q = {zero}, the condition reads Φ(o) = o′, which every isomorphism satisfies. So between two closed realisations of the same f for {zero} there is exactly one isomorphism, and every automorphism of such a C is the identity. In the ℚ system with U(zero) = o, whose lattices are generated by the scale_β(o), the automorphisms of E = ℚ are scalars and act as the identity.

(AAC26, SRI/CoordLeWithZero.lean, for the setting.) The uniqueness is this roadmap's.

Lean: `Alphabet.IsColumnRealisation.exists_iso`, with Q(zero) as a hypothesis.

### 6.4 The renaming group

Prove: suppose Q(g·x) whenever g ∈ 𝒢 and Q(x), and f satisfies move (EntropyProfilesAndGaussianModels 8.3). For every closed realisation (C, U) of f for Q, there is a homomorphism g ↦ Φ_g from 𝒢 to Aut(C) with Φ_g(U(x)) = U(g·x) whenever Q(x), and every family of morphisms Ψ_g : C → C, g ∈ 𝒢, with this property equals it; in particular it is unique. The corresponding action gives an action of 𝒢 on X by isometries fixing o.

Route: apply 5.3 to the tag datum (6.2(a)), with ψ_g(x, β) = (g·x, β).

- ψ_g maps tags to tags, by the hypothesis on Q. ψ_1 = id and ψ_(gh) = ψ_g∘ψ_h, because transport is a left action (EntropyProfilesAndGaussianModels 2.1, 4.2). g·zero = zero, since transport preserves ⊥ and ⊤. And ψ_g commutes with sh_ϑ.
- s(v, ψ_g∘l)^φ = g·(s(v, l)^φ), as the appended labels are zero. So move gives r_φ(v, ψ_g∘l) = r_φ(v, l).
- The automorphisms of 5.3 carry scale_(−β)(U(x)) to scale_(−β)(U(g·x)), equivalently U(x) to U(g·x).
- *Uniqueness.* (C, x ↦ U(g·x)) is a closed realisation of f for Q: U(g·zero) = o, g permutes the paths in Q (with g⁻¹ ∈ 𝒢), and move gives ind(U[g·s]) = f(g·s) = f(s). So each Ψ_g equals Φ_g by 6.3.

*Needs:* 5.3, 6.2, 6.3; EntropyProfilesAndGaussianModels 2.1, 4.2, 8.3; LatticeSystemsWithRealScalingAndPlaces 8.2; and, used by the Checks only, EntropyProfilesAndGaussianModels 8.5.

**Checks.**

- *The identity.* g = 1 gives Φ_1 = id.
- *Stability of Q is needed.* Let Q be "filtration on {0}", which contains zero and is not stable under 𝒢 (EntropyProfilesAndGaussianModels 8.5, Checks). The swap g of the coordinates 0 and 1 moves x = F(π_({0})) outside Q, where U may be 0. Then Φ_g(U(x)) = U(g·x) = 0 would send the lattice U(x) to 0, which no automorphism does.

(AAC26, SRI/CoordLeWithZero.lean, for the action under the column axioms.) The route uses move alone among them.

Lean: `Alphabet.IsColumnRealisation.exists_renaming_action`, with 𝒢 as the permutations satisfying `Alphabet.IsFiniteRenaming`, transport as `Alphabet.pathTransport`, and move written out as a hypothesis; the action on X is LatticeSystemsWithRealScalingAndPlaces 8.2 applied to it and is not restated.

### Examples

The bound of 6.1 with equality for s = Id((zero), (β)); the tag datum of J at zero, which is the integral functional; closed realisations for Q = {zero}, which have no nontrivial automorphism.

### Dependencies

6.1 uses EntropyProfilesAndGaussianModels 5.3, 5.5, 8.1, 8.3 and 8.4. 6.2 uses 5.1, 6.1, LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3 and 4.4, RealisationOfMatrixRankFunctionals 2.2 and 3.3, EntropyProfilesAndGaussianModels 8.1 and 8.3, and EntropyProfilesAndGaussianModelsPartII 6.4. 6.3 uses 3.1, 5.2 and 6.2. 6.4 uses 5.3, 6.2, 6.3, EntropyProfilesAndGaussianModels 2.1, 4.2 and 8.3, and LatticeSystemsWithRealScalingAndPlaces 8.2. The Checks of 6.2 use RealisationOfMatrixRankFunctionals 9.1, and those of 6.4 EntropyProfilesAndGaussianModels 8.5.

## Layer 7: Scalar conditions at a prime

### 7.1 One prime acting by a positive scaling

Prove: let C be a closed system over R, ℓ a prime and t > 0 a real number. If ℓ·S = scale_t(S) for every closed S in every finite set of coordinates, then C satisfies the (t·v_ℓ)-scalar condition: q·S = scale_(t·v_ℓ(q))(S) for every closed S and every integer q ≠ 0. For t = 1 this is the scalar condition at ℓ.

Route:

- *Powers.* ℓ^k·S = scale_(kt)(S) by induction, since scale commutes with images under integer matrices (LatticeSystemsWithRealScalingAndPlaces 4.4(b)).
- *Integers prime to ℓ.* Let q be prime to ℓ. Then q·S ⊆ S, as S is a submodule. A Bézout identity aq + bℓ^k = 1 (Mathlib `IsCoprime.pow_right`) gives S ⊆ q·S + ℓ^k·S = q·S + scale_(kt)(S). By the contraction inequalities and 4.4(c) there,

  rel(S, trunc_φ(q·S)) ≤ rel(scale_(kt)(S), scale_φ(o^ι)) = rel(S, scale_(φ−kt)(o^ι)) ≤ rel(trunc_0(S), scale_(φ−kt)(o^ι)).

  The right side tends to 0 as k → ∞ by (C7), because t > 0. So S ⊆ trunc_φ(q·S) for every φ by strictness, and S ⊆ q·S by 4.3(b) there.
- *All integers.* q = ℓ^(v_ℓ(q))·q′ with q′ prime to ℓ (Mathlib `padicValInt_dvd`, `padicValInt_dvd_iff`, `Prime.coprime_iff_not_dvd`, `Nat.prime_iff_prime_int`). And t·v_ℓ is additive on nonzero integers (Mathlib `padicValInt.mul`), as the definition of the scalar condition asks (4.2 there).

*Needs:* LatticeSystemsWithRealScalingAndPlaces 4.1–4.4; ContinuousRankLatticesAndFiltrations 10.1; Mathlib `padicValInt`, `padicValInt_dvd`, `padicValInt_dvd_iff`, `padicValInt.mul`, `IsCoprime.pow_right`, `Prime.coprime_iff_not_dvd`, `Nat.prime_iff_prime_int`; and, used by the Checks only, LatticeSystemsWithRealScalingAndPlaces 6.1, 7.2.

**Checks.**

- *t > 0 is needed.* In the 𝔽_p system with a prime ℓ ≠ p, ℓ acts bijectively on 𝔽_p, so ℓ·S = S = scale_0(S) for every closed S. But p·o = 0, so no v-scalar condition holds (LatticeSystemsWithRealScalingAndPlaces 6.1(b)).
- *t < 0 never occurs.* ℓ·o ⊆ o gives scale_t(o) ⊆ o, so −t = ind(scale_t(o)) ≤ 0.
- *A computation.* For ℓ = 2 and t = 1, 12·S = scale_2(S). For S = o² and the matrix diag(2, 6), this agrees with rel(o², diag(2, 6)·o²) = v_2(12) = 2 (LatticeSystemsWithRealScalingAndPlaces 7.2).
- *Primality is needed.* For ℓ = 4, the integers 2 and 4^k are not coprime, and the multiplicity of 4 is not additive (LatticeSystemsWithRealScalingAndPlaces 4.2, Checks).

(AAC26, SRI/DirectSumSubmodules2.lean, for t = 1 over ℤ.)

Lean: `IsClosedSystem.isScalarCondition_of_prime`, with the conclusion as `IsScalarCondition` for v = t·v_ℓ.

### 7.2 Closed realisations with a prime law

Throughout, a coordinate alphabet is fixed, Q is a predicate on paths with Q(zero), f is a column functional, (C, U) is a closed realisation of f for Q (EntropyProfilesAndGaussianModelsPartII 6.4), and ℓ is a prime.

Prove:

- (a) Let t > 0. Suppose that f(P′) = f(P) for all paths x, x′ with Q(x) and Q(x′) and all reals β, β′. Here P is the one-row system with matrix (1 1), labels x, x′ and shifts β, β′, and P′ is the one with matrix (1 ℓ), the same labels, and shifts β, β′ + t. Then C satisfies the (t·v_ℓ)-scalar condition.
- (b) Suppose f has the prime law at ℓ for Q: f does not change when a column of a Q-admissible system is multiplied by ℓ and its shift raised by 1, whenever the new system is Q-admissible. This is what (prime) of EntropyProfilesAndGaussianModels 8.4 asks of Δ_ℓ. Then C satisfies the scalar condition at ℓ.
- (c) Let Q satisfy the closure conditions, J satisfy pair for Q, and PD(Q, J, Δ) hold. Then closed realisations of Δ_ℓ for Q exist. Any two are isomorphic by a unique isomorphism matching the realising maps on Q, each satisfies the scalar condition at ℓ, and 𝒢 acts on each as in 6.4.

Route:

- (a) EntropyProfilesAndGaussianModelsPartII 6.5(b), with q = ℓ, gives ℓ·S = scale_t(S) for every closed S. Then 7.1.
- (b) The prime law on the second column of P gives the hypothesis of (a) with t = 1. P′ is Q-admissible, since its first column is (1).
- (c) PD gives CA(Q, Δ_ℓ), (prime) for Δ_ℓ, and Δ_ℓ ≤ J. EntropyProfilesAndGaussianModelsPartII 6.4 gives existence; 6.3 gives uniqueness; (b) gives the scalar condition; 6.4 gives the action, with move from CA and the stability of Q under 𝒢 from the closure conditions.

*Needs:* 6.3, 6.4, 7.1; EntropyProfilesAndGaussianModels 8.1, 8.3–8.5; EntropyProfilesAndGaussianModelsPartII 6.4, 6.5; and, used by the Checks only, LatticeSystemsWithRealScalingAndPlaces 6.1.

**Checks.**

- *A functional without the prime law.* Take the ℚ system, Q = {zero} and U(zero) = o. The scale_β(o) generate the lattices densely, so (C, U) is a closed realisation of f(s) = ind(U[s]). With labels zero, zero, shifts 0, 0 and t = 1, U[P] = o has log index 0, while U[P′] = o + ℓ·scale_(−1)(o) = shift_1(o) has log index 1. So f(P′) ≠ f(P), in line with the failure of the scalar condition at ℓ in the ℚ system (LatticeSystemsWithRealScalingAndPlaces 6.1, Checks).
- *Under the scalar condition.* If C satisfies the scalar condition at ℓ, then ℓ·scale_(−1)(o) = scale_0(o) = o, and U[P′] = o has log index 0 = f(P).

(AAC26, SRI/CoordLeWithZero.lean, for the scalar conditions of closed realisations of J and of Δ_ℓ; SRI/DirectSumSubmodules2.lean.) The source assumes the Gaussian functional axioms; (a) and (b) use only the stated law and Q(zero).

Lean: `Alphabet.IsColumnRealisation.isScalarCondition_of_primeLaw` states (b), with the prime law written through `columnScaled`.

### Examples

12·S = scale_2(S) under the scalar condition at 2; the 𝔽_p system, where ℓ ≠ p acts as scale_0 and no scalar condition holds; the ℚ system as a closed realisation for {zero} without the prime law.

### Dependencies

7.1 uses LatticeSystemsWithRealScalingAndPlaces 4.1–4.4, ContinuousRankLatticesAndFiltrations 10.1 and Mathlib's p-adic valuation of integers. 7.2 uses 6.3, 6.4, 7.1, EntropyProfilesAndGaussianModels 8.1 and 8.3–8.5, and EntropyProfilesAndGaussianModelsPartII 6.4 and 6.5. The Checks of 7.1 use LatticeSystemsWithRealScalingAndPlaces 6.1 and 7.2, and those of 7.2 LatticeSystemsWithRealScalingAndPlaces 6.1.

## Downstream consumers

The consumers named here are planned roadmaps; none of them is stated, and nothing here rests on them.

- ArithmeticGaussianGeometries is planned to use the additivity of rel on products (1.1), rigidity with c = 1 (2.2), the uniqueness and the action of 𝒢 for closed realisations of a column functional (6.3, 6.4), and the scalar condition at ℓ for Δ_ℓ (7.2). Its closed realisation of Δ_ℓ is then canonical up to the unique isomorphism of 6.3.
- ArithmeticGaussianGeometriesPartII is planned to use 1.1, 6.4 and 7.2.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII is planned to use actions from dense generation (4.2) for its action of a group on X by isometries.

## Scope and ownership

This roadmap owns:

- the additivity of rel on direct sums, products and powers in every measured system, the continuity of rel for δ, and the closedness of inclusion in a strict system (Layer 1);
- the log index of the value of a lattice word, computed from normal-form data, and the rigidity of log indices and relative sizes of lattice words between two lattice systems (Layer 2);
- morphisms and isomorphisms of closed systems, their extension from the lattices, and the uniqueness of the closed system around a lattice system (Layer 3);
- the comparison theorem for closed systems with densely generating families, and actions from dense generation (Layer 4);
- closed realisations of shift-preorder data over a commutative ring, their uniqueness and their symmetries (Layer 5);
- the estimate for appended unit columns, the tag form of closed realisations of a column functional, their uniqueness and the action of 𝒢 on them (Layer 6);
- the passage from one prime acting by a positive scaling to a scalar condition, and the scalar conditions of closed realisations with a prime law, in particular of Δ_ℓ (Layer 7).

Stated elsewhere and used here, not restated:

- EntropyProfilesAndGaussianModelsPartII 6.1–6.5: flowing families and their lattice systems, the lattice system of a shift-preorder functional, the closed-system realisation of a shift-preorder functional over ℤ with its consequences, closed realisations of a column functional with their existence, and scalar laws from dense generation, including the law for (q, t) and the trivial condition under unit. These are the existence half of the theory. This roadmap adds uniqueness (5.2, 6.3), symmetries (5.3, 6.4) and the case of a prime (7.2).
- LatticeSystemsWithRealScalingAndPlaces: lattice systems and the log index (3.1–3.3), X (3.4), closed systems, scalar conditions, truncation and the scaling flow (4.1–4.5), the finite-length system (6.1), determinants (7.2), actions (8.1, 8.2), and the closed system around a lattice system (10.1).
- RealisationOfMatrixRankFunctionals: right-invertible matrices and column spans (1.2, 1.3), lattice words, their values and normal forms (2.1–2.3), Lipschitz bounds (3.3), dense generation (3.4) and shift-preorder functionals (9.1).
- ContinuousRankLatticesAndFiltrations: submodule systems, direct sums, products and powers (9.1, 9.2), and measured systems with δ (10.1).
- EntropyProfilesAndGaussianModels: renamings and 𝒢 (2.1, 2.2), paths and zero (4.1, 4.2), common chains and norms (5.3–5.5), column systems, CA, PD, pair and the closure conditions (8.1, 8.3–8.5).
- Mathlib: p-adic valuations of integers, Bézout identities, extension of uniformly continuous maps, extended pseudometric spaces and dominated convergence.

Not in this roadmap:

- the existence of closed realisations and the transport of scalar laws along dense families, which are EntropyProfilesAndGaussianModelsPartII 6.3–6.5;
- saturated realisations, local systems at primes and arithmetic Gaussian geometries, planned for ArithmeticGaussianGeometries and its Part II;
- Euclidean tag functionals, Gaussian charts and the reading of filtrations off a realisation, planned for GaussianModelsFromPlanarPricesPartII;
- the action of 𝒢 on a step-generated finite-mass system of mass 1, which is EntropyProfilesAndGaussianModelsPartII 8.5 and concerns another object;
- a closed system that satisfies a scalar condition at a prime. No supplier constructs one, so 7.1 and 7.2(a), (b) are conditional; 7.2(c) applies to every family Δ with the prime-defect axioms.

Boundaries with neighbours:

- *Morphisms.* ContinuousRankLatticesAndFiltrations 9.3 defines morphisms of submodule systems, which are lattice homomorphisms of all distinguished subspaces commuting with all images and preimages. 3.1 defines morphisms of closed systems, on closed subspaces only, preserving rel and fixing o. LatticeSystemsWithRealScalingAndPlaces 8.1 defines actions, and 3.1(d) identifies them with homomorphisms to Aut(C).
- *Rank and index formulas.* ContinuousRankLatticesAndFiltrations 10.2 gives the rank of direct sums and powers in a finite-mass system; 1.1 is the relative form in every measured system. RealisationOfMatrixRankFunctionals 3.1 is the rank formula for words in finite-mass systems; 2.1 is the log-index formula in lattice systems, possibly of infinite mass.
- *Convergence versus identities.* RealisationOfMatrixRankFunctionals 3.2 and EntropyProfilesAndGaussianModelsPartII 8.3 pass limits of ranks from column spans to words in finite-mass systems. 2.2 is an exact identity between two lattice systems.
- *Closed systems around lattice systems.* LatticeSystemsWithRealScalingAndPlaces 10.1 constructs one, and EntropyProfilesAndGaussianModelsPartII 6.3 uses it. 3.2(b) adds its uniqueness, and 4.1 compares two closed systems without assuming any map between them.
- *Scalar laws.* EntropyProfilesAndGaussianModelsPartII 6.5 passes from values of a functional to one law q·S = scale_t(S). 7.1 passes from one prime to all integers, and 7.2 composes the two. LatticeSystemsWithRealScalingAndPlaces Layer 7 takes scalar conditions as hypotheses.
- *Nearby names.* A closed realisation of an operator in operator theory, as in UnboundedOperators and SchrodingerOperatorsAndSpectralTypes, is a closed extension, another object.

## Exact supplier contracts

### From Mathlib

- `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`: `padicValInt`, `padicValInt_dvd`, `padicValInt_dvd_iff`, `padicValInt.mul`; used in 7.1.
- `Mathlib/RingTheory/Coprime/Lemmas.lean`: `IsCoprime.pow_right`; `Mathlib/RingTheory/PrincipalIdealDomain.lean`: `Prime.coprime_iff_not_dvd`; `Mathlib/Data/Nat/Prime/Int.lean`: `Nat.prime_iff_prime_int`; used in 7.1.
- `Mathlib/Topology/UniformSpace/UniformEmbedding.lean`: `uniformly_extend_spec`, `uniformContinuous_uniformly_extend`, `uniformly_extend_unique`; `Mathlib/Topology/MetricSpace/Isometry.lean`: `Isometry.isUniformInducing`; used in 4.1.
- `Mathlib/Topology/Instances/ENNReal/Lemmas.lean`: `continuous_of_le_add_edist`; `Mathlib/Topology/EMetricSpace/Defs.lean`: `PseudoEMetricSpace`, `EMetricSpace`; used in 1.2 and 4.1.
- `Mathlib/Data/Matrix/ColumnRowPartitioned.lean`: `Matrix.fromRows`, `Matrix.fromCols`, for stacked and juxtaposed matrices; used in 2.1, 3.2 and Layer 6.
- `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`: `Matrix.mulVec_surjective_iff_exists_right_inverse`; used in the Checks of 4.1.
- `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.tendsto_integral_of_dominated_convergence`; used in 6.1.
- `ENNReal`, `Filter.Tendsto`, `Equiv.Perm`.
- The companion Lean file imports `Mathlib.Data.Matrix.ColumnRowPartitioned`, `Mathlib.NumberTheory.Padics.PadicVal.Basic`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.SetTheory.Cardinal.Finite` and `Mathlib.Topology.Order.Real`, and states its definitions on `Submodule`, `LinearMap`, `Matrix`, `Setoid`, `Equiv.Perm`, `Set.MapsTo` and `Set.BijOn`.

### From Tau Ceti

Nothing is used from Tau Ceti: at the pinned revision it has no submodule, lattice or closed systems, and every object here comes from Mathlib and the supplier roadmaps.

### From TauCetiRoadmap.RealisationOfMatrixRankFunctionals

- 1.2: right-invertible matrices; used in 2.1, 3.2 and 4.1.
- 1.3: column spans and their API; used throughout.
- 2.1: lattice words, their values and the renaming of generators; used in 2.1, 4.1 and 4.2.
- 2.2: values of lattice words, the closure lemma (b) and the words for sums, intersections and powers (c); used in 2.1, 2.2, 4.1 and 6.2.
- 2.3: normal-form data with right-invertible stacked matrix; used in 2.1.
- 3.3: Lipschitz bounds; used in 6.2.
- 3.4: dense generation; used in Layers 4–6.
- 9.1: shift-preorder functionals, their data and o_φ, and the integral functional of its Checks; used in Layer 5 and in the Checks of 6.2.
- The companion Lean file restates the column span `colSpan` with the body of this roadmap's companion file, and formalises lattice words (2.1) and dense generation (3.4) from their prose.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- 1.5: maps of shift lattices that preserve ⊓, val, the shifts and the base preserve L² points and distances; used in 3.1.
- 3.1–3.3: lattice systems, chain, tails, the log index, split exact sequences, products and powers; used in Layers 2–4.
- 3.4: the space X; used in 3.1.
- 4.1–4.4: closed systems, scalar conditions, truncation and the scaling flow; used in Layers 3–7.
- 4.5: restriction of scalars; used for the test systems of the Checks.
- 6.1: the finite-length system; used for the test systems of the Checks.
- 7.2: determinants under a scalar condition; used in the Checks of 7.1.
- 8.1, 8.2: actions on closed systems and on X; used in 3.1, 4.2, 5.3 and 6.4.
- 10.1: the closed system around a lattice system; used in 3.2(b).
- The companion Lean file restates `coordPower`, `coordSum`, `IsLatticeSystem`, `latticeLogIndex`, `IsClosedSystem` and `IsScalarCondition` with the bodies of this roadmap's companion file.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- 9.2: direct sums, products and powers; used in Layer 1.
- 10.1: measured, complete and strict systems, the axioms (i)–(iv), the derived inequalities, the completeness of δ, and the systems of its Checks; used throughout.
- The companion Lean file restates `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsStrictCompleteSystem` with the bodies of this roadmap's companion file.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- 2.1, 2.2: renamings, 𝒢 and transport; used in 6.4.
- 4.1, 4.2: paths, filtrations, zero and the transport of paths; used in Layer 6.
- 5.3, 5.5: common chains and d_I(x, zero) = ‖x‖; used in 6.1.
- 8.1: column systems, the unit-column condition and Q-admissibility; used in Layers 6 and 7.
- 8.3: CA with add, diag, mono, triangular, move and raise; used in 6.1, 6.2 and 6.4.
- 8.4: PD with (prime), pair and G(d, ϑ); used in 6.1 and 7.2.
- 8.5: the closure conditions; used in 7.2 and in the Checks of 6.4.
- The companion Lean file restates coordinate alphabets, the path zero, renamings and transport, column functionals, Q-admissibility, the unit-column condition and the scaling of one column with the bodies of the companion file of EntropyProfilesAndGaussianModelsPartII.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII

- 6.3: the closed-system realisation of a shift-preorder functional over ℤ, its consequences and its Checks; used in 5.1 and 5.2.
- 6.4: closed realisations of a column functional and their existence; used in Layer 6 and 7.2.
- 6.5(b): the law q·S = scale_t(S) from equal values on one-row systems; used in 7.2.
- The companion Lean file formalises the closed realisations of 6.4 from its prose as `Alphabet.IsColumnRealisation`; that roadmap's companion file has no definition of them.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. The files named at each section, under the folders TFR, SRI, LSD and MS of the Conventions. Locators only.
