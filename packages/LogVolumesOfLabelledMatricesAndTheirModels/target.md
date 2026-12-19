Verdict: design
Name: LogVolumesOfLabelledMatricesAndTheirModels
Base: none
Owner: none

## Scope

This roadmap is the first part (filed §§1–5) of the family filed as LogVolumesOfLabelledMatricesAndTheirModels. Its Part II is the open target #39820. It owns log volumes of matrices whose columns carry labels. A label is a pair (x, β): x is a coordinate path in the orbit of the renaming group (called a "profile" in the filing), and β is a real shift. It also owns the counting probability on a product of finite alphabets that these labels rest on, row masses and sizes of integral matrices over a number field, and families of log volumes at all primes of a number field.

**Ids.** T1–T5 are the filed §§1–5 and keep the filed letters (a), (b), …. Part II (#39820) cites Part I §§1(g), 1(h), 1(j), 3, 3(b), 3(c), 4, 5, 5(a), 5(b) and 5(c). So the design must publish a table from the filed numbers to the design numbers.

**Main ownership correction.** The filing says the tree has nothing on its sample space. It searched for "local permutation" and "partition profile" and found nothing. But the same objects are planned, under other names, in EntropyProfilesAndGaussianModels (EPGM; open roadmap PR #7099, merge order 508), which the filing does not name:

| Filed object (§1) | Owner in the tree | Relation |
|---|---|---|
| sites (q, l), Ω, patterns pat_I | EPGM 1.1 (coordinate alphabets; the mixed alphabet ℕ × ℕ with s(a, b) = a + 2) | same space once the q = 1 sites are dropped (G1) |
| G_I and the group G of local permutations | EPGM 2.1–2.2 (renamings on I, the renaming group 𝒢) | G_I = renamings on I; G = 𝒢 |
| two uniform variables differ by some g ∈ G (§1(d)) | EPGM 2.3 (conjugacy of maps with supported kernels, given equal fibre counts) | the case of balanced maps |
| extending an injection of indices (§1(i)) | EPGM 2.4(b) and 4.7(a) (C_ι x = r·x with r ∈ 𝒢) | g_D is the r of 4.7(a), chosen uniformly for a finite family |
| zero profile, dilation c·x (c > 0), transport g·x, blocks | EPGM 4.2 (zero, D_c, transport, one-step paths F(Y)) | block(c, I) = D_c F(π_I) for c > 0 |
| copy_a | EPGM 4.7 (copy C_ι along a size-preserving injection) | ι_a(q, l) = (q, 2l + a) |
| rotation rot_c by a unit pair | EPGM 4.7 (weighted copy sum T_W, weights w > 0 with Σ w² = 1) | T_W on two copies; the filing also allows a zero weight |
| site variance Q(ξ) | EPGM 5.4–5.6 (norm of a finitely supported filtration; Gram formula) | Q(ξ) = ‖prof(ξ)‖² |

These are imported by name and section and not re-planned (G1).

**Owned here.** The roadmap owns the following:
- uniform and independent variables defined by counting: balanced maps, the moving and combining statements of §1(e)–(f), and their comparison with Mathlib's measure-theoretic notions (G2);
- profiles, as the 𝒢-orbit of the coefficient paths prof(ξ) inside EPGM's paths: unit pairs, rotations with a zero weight allowed, the monoid S of symmetries, labels, frame maps, convexity in the labels, and the exponential value L;
- row masses and sizes of matrices over 𝓞_K, the weights w_𝔭, and the weighted product inequality (route from Mathlib, G3);
- convex log volumes over a commutative ring: (C1)–(C3), homogeneity, the tail bounds (U) and (N), raising, pair values, and orders of scalars;
- families of log volumes at all primes of a number field and their two consequences (G4);
- the realisation of a convex log volume by lattices U(p), with the action of ℝ × S. This is the case T = labels of DimensionModulesAndDefinableSubspacesPartII 13.4–13.5 (G5).

**Not owned here.**
- Labelled formulas, completion, log-volume functions and their realisation: DimensionModulesAndDefinableSubspaces and its Part II.
- The existence of a family of log volumes at every number field. The source proves it (`LocalLogVolumeFamily.nonempty`, src/New/Model/Gaussian/Main.lean) as the main theorem of its third step, on top of its asymptotic-spectrum and Liouville machinery, so it belongs to a later part.
- The lattice system of a convex log volume, and steps: Part II (#39820).
- Lattice systems at a place: LatticeSystemsAtAPlaceAndIntegralStructures (#39807).
- The adelic model: a later part.

**Merge check (open board items).** There is no merge.
- #39820 is this roadmap's Part II and consumes it.
- #39807 is a supplier of Part II only. It cites no section of Part I.
- DESIGN-DimensionModulesAndDefinableSubspacesPartII (#39841) is a supplier (Layer 13). This target is not narrower than it.
- #39776 (filtrations of metric lattices) is unrelated.
- DESIGN-PrimePowerFiltrationSystems (#39298, blocked) defines "uniform local" variables and independence by the product rule in its T1. That is one definition, not a theory. G2 proves it agrees with the counting notions, and whichever design comes second cites the other.

None of the other listed targets treats these objects.

## Final targets

Notation. A coordinate alphabet is that of EPGM 1.1. Ω, Ω_I, π_I, paths, filtrations on I, 𝒢, transport g·x, D_c, zero, F(Y) and C_ι are EPGM's (1.1, 2.1, 4.1, 4.2, 4.7). A variable is a map from Ω. g·X = X∘g⁻¹. O is a commutative ring. K is a number field with d = [K:ℚ].

**T1. Counting probability, profiles, symmetries, labels (filed §1; status T1).**

- (a) The filed sample space, without its q = 1 sites, is EPGM's mixed alphabet under (q, l) ↦ (q − 2, l) (G1). Patterns and dependence on finitely many coordinates are as filed.
  - G_I is the group of renamings on I and G = 𝒢; both are imported from EPGM 2.2.
  - Own lemma: a permutation of Ω that fixes the coordinates off a finite I, and whose new values on I depend on finitely many coordinates, lies in 𝒢.
  - If X depends only on coordinates off I and g is a renaming on I, then g·X = X. If X depends on finitely many coordinates, so does g·X.
- (b), (c) Balanced maps, defined as filed: f : α → β with a bijection a ↦ (f a, r a) onto β × γ. The closure properties hold. On a finite nonempty α a balanced map is onto, has fibres of size #α/#β, any two balanced maps α → β differ by a permutation of α, and h is balanced when h∘f is.
- (d) Uniform variables: E = π∘pat_I with π balanced. Prove every property listed in the filing. The conjugacy g·E₁ = E₂ is EPGM 2.3, applied to equal fibre counts.
- (e), (f) Independence as filed, with the statements (e) and (f)(i)–(vii). The existence clauses need fresh coordinates of prescribed sizes. They hold on every alphabet in which every size class is empty or infinite, for α whose cardinality is a product of sizes of the alphabet. On the mixed alphabet they hold for all finite nonempty α.
- (G2, new) *Comparison with Mathlib.* Let μ be the product of the uniform laws of the coordinates (Mathlib `MeasureTheory.Measure.infinitePi`).
  - (i) E is uniform iff α is finite, E depends on finitely many coordinates, and the law of E under μ is the uniform law of α. This holds on every alphabet.
  - (ii) Z and Z′ are independent in the counting sense iff both depend on finitely many coordinates and are independent under μ (Mathlib `ProbabilityTheory.IndepFun`). This holds on every alphabet in which every finite set of coordinates has a size-preserving copy disjoint from any given finite set.
- (g) Profiles. prof(ξ) is the coefficient path of a finitely supported ξ, and a profile is a path g·prof(ξ) with g ∈ 𝒢. The pair (g, ξ) is not data.
  - Every profile is a finitely supported filtration (EPGM 4.1).
  - c·x = D_c x for c > 0, and 0·x = zero. All filed laws of dilation, zero and blocks hold.
  - Q(ξ) = Σ_n ξ_n²·log s(n) equals ‖prof(ξ)‖² (EPGM 5.5, or the Gram formula 5.6), for all real ξ.
- (h) Copies and rotations.
  - copy_a = C_(ι_a) for the size-preserving injections ι_0, ι_1 with disjoint images covering the alphabet. Such injections exist when every size class is empty or infinite.
  - rot_c = Σ_a D_(c_a) C_(ι_a), with D_0 read as zero. This is EPGM's T_W, extended to a zero weight.
  - S is the monoid generated by transports and rotations.
  - rot_c(prof ξ) = prof(R_c ξ), and Q(R_c ξ) = Q(ξ). Two renamings act as one on the two copies.
  - Every symmetry commutes with every dilation c ≥ 0 and fixes zero.
- (i) Relabelling along an injective e. g_D is EPGM 4.7(a) with 2.4(b), chosen for all D containing a finite D₀(x).
  - Own corollaries: one k serves finitely many pairs; the two copies can be exchanged; rot_c and rot_(c′) commute up to a renaming.
  - The variable statements as filed: copies of uniform variables are uniform, variables read on different copies are independent, and two independent variables can be moved together onto the two copies.
- (j) Labels, frames, and the exponential value.
  - A label is (x, β), with the action of S, dilations c ≥ 0 and raising, and the preorder "same profile, smaller or equal shift".
  - V is the space of pairs (ξ, β), and frame_g(ξ, β) = (g·prof ξ, β). Every label is a frame value, and frames commute with dilations.
  - A function of families of labels is "convex in the labels" if it is convex through every family of frames.
  - rot_c∘frame_g = frame_k∘(R_c × id).
  - The exponential value is L(ξ, β) = exp(β + Q(ξ)/2), and (Σ_j L(t·v_j) − #μ)/t → Σ_j β_j as t → 0⁺.

Locators: LSABC26, src/Lib/Probability/{SampleSpace, Balanced, Independent}.lean (`localPermsOn`, `localPerms`, `mem_localPerms`, `IsBalanced`, `Uniform`, `Independent`) and src/New/Model/Gaussian/Profile/{Basic, Copies, Frame}.lean (`siteVariance`, `PartitionProfile`, `ofCoeffs`, `block`, `relabelOn`, `UnitPair`, `rotate`, `Symmetry`, `Label`, `frame`, `laplace`).

**T2. Row masses, sizes, weights and the product inequality (filed §2; T1).**

- (a) The row mass of a finite family u in 𝓞_K is mass(u) = Σ_i house(u_i), with Mathlib's `NumberField.house`. All the filed rules hold, including the row masses of a product aw.
- (b) size(a) = Σ_j log(mass(a_j) + 1), with the filed rules: rows stack additively, the identity has size #κ·log 2, and size(a_f) ≤ size(a).
- (c) w_𝔭 = log N𝔭/d > 0, and ord_𝔭 is read from Mathlib's valuation. Orders of integers are ≥ 0 and nonzero for finitely many 𝔭, and z ∈ 𝔭^e iff e ≤ ord_𝔭 z.
- (d) For z ∈ 𝓞_K ∖ 0 and every finite set P of nonzero primes:
  - Σ_(𝔭∈P) w_𝔭·ord_𝔭(z) ≤ log abs(N(z))/d ≤ log house(z);
  - the first inequality is an equality when P contains every 𝔭 dividing z;
  - for a positive integer n, the sum is log n.

  The route is from Mathlib (G3).

Locators: LSABC26, src/Lib/AsymptoticSpectrum/Tensor/Mass.lean (`mass`), src/Lib/NumberField/House/RowNorm.lean (`hadamardSize`), src/Lib/NumberField/Prime/Weight.lean (`normalizedLogNorm`, the product formula), src/Lib/Valuation/Discrete/Dedekind.lean (`ord`).

**T3. Convex log volumes (filed §3; T1).**

- (a) A convex log volume over O is a log-volume function with labels in the labels (DimensionModulesAndDefinableSubspacesPartII 13.1). It satisfies:
  - (C1) f(1, p) = Σ β_i;
  - (C2) invariance under every symmetry on surjective matrices;
  - (C3) convexity in the labels on surjective matrices.
- (b) Pair values pair_f(p, r) = f((1 1), (p, (0, r))), and "a has order ≥ e" as filed.
- (c) A homogeneous convex log volume with tail bounds also satisfies:
  - (H) f(v, c·p) = c·f(v, p) for c > 0;
  - (U) pair_f(frame_g(ξ, β), 0) ≤ L(ξ, β);
  - (N) e^(−5) ≤ pair_f(frame_g(ξ, 1), 0) − pair_f(frame_g(ξ, 1), −5) whenever Q(ξ) = 12.
- Prove for every convex log volume:
  - (d) raising, f(v, p + c) = f(v, p) + #ρ·c on surjective v. It follows from (C1), (C3) and 13.1(b), and is not an axiom.
  - (e) f((u), (x, β)) = β for units u, and pair_f((x, β), r) ≥ max(β, r), with equality at x = zero.
  - (f) the order laws as filed: every a has order ≥ e for e ≤ 0, 0 has every order, orders are downward closed, and a unit has no positive order when O ≠ 0.
- Checks: J₀ over a field satisfies (H) and (U) but not (N). Δ_ℓ over ℤ is not homogeneous.

Locators: LSABC26, src/New/Model/Gaussian/LogVolume/Basic.lean (`pairLogVolume`, `HasOrderGE`, `ConvexLogVolume`, `ConvexLogVolume.raise`, `GaussianLogVolume`).

**T4. Families of log volumes at all primes (filed §4; T1).**

- Definition, as filed. J is a homogeneous convex log volume with tail bounds over K. For each nonzero prime 𝔭 of 𝓞_K, Δ_𝔭 is a convex log volume over 𝓞_K̄. They satisfy:
  - (O) every a ∈ 𝔭^e has order ≥ e for Δ_𝔭;
  - (B) 0 ≤ Σ_(𝔭∈P) w_𝔭·(J(v, p) − Δ_𝔭(v, p)) ≤ Σ_j log mass(v_j), for every finite P and every v surjective over 𝓞_K.

  No other condition is imposed.
- (a) In (B) the bound is ≥ 0, and the sum vanishes for P = ∅ or for v without rows. Moreover Δ_𝔭 ≤ J.
- (b) Given a family, Σ_(𝔭∈P) w_𝔭·ord_𝔭(a) ≤ log house(a) for nonzero a ∈ 𝓞_K. Apply the filed bound with log(house(a) + 1) to the powers aⁿ and let n → ∞ (G4).
- Statements (a) and (b) hold for convex log volumes Δ_𝔭 over any commutative 𝓞_K-algebras (G4). The definition keeps 𝓞_K̄, which the later residue constructions of the source need.

Locators: LSABC26, src/New/Model/Gaussian/ProductFormula/Defs.lean (`LocalLogVolumeFamily`).

**T5. Realisation by lattices (filed §5; T1).**

Let f be a convex log volume over O. Let Ĉ_f be the completion of its calculus of labelled formulas, and U(p) the image of the one-variable box formula labelled p (DimensionModulesAndDefinableSubspacesPartII 13.3–13.4, with T = the labels).

- (a) β ↦ U(x, β) is monotone, with val U(x, β) = β.
  - val(v(∏_i U(p_i)) + ∏_j U(q_j)) = f([v | 1], (p, q)), and in particular val(U(p) ⊔ U(0, r)) = pair_f(p, r) for every real r.
  - d(U(x, β), U(x, γ)) = abs(β − γ).
- (b) The realised value is convex on V^κ × V^ρ through frames.
- (c) There is exactly one monoid homomorphism Φ from ℝ × S to the exact maps Ĉ_f → Ĉ_f with Φ(c, φ)U(x, β) = U(φ·x, β + c). Moreover val Φ(c, φ)X = val X + #ι·c for X of arity ι. Existence, uniqueness and the value formula are DimensionModulesAndDefinableSubspacesPartII 13.5, with d(c, φ) = c (G5).
- The source's further structure on Ĉ_f (base lattice, the powers of π) belongs to Part II.

Locators: LSABC26, src/New/Model/Gaussian/LogVolume/Realization.lean (`labelAction`, `lattice`), src/New/Foundations/RankModule/LogVolume.lean.

**Generality decisions.**

- *G1 (the sample space is EPGM's).*
  - State T1(a)–(d) and (g) on every coordinate alphabet. Give the existence clauses of (e), (f) and (h)–(i) the hypotheses named above. The instance is the mixed alphabet.
  - Dropping the q = 1 sites changes nothing: a one-letter coordinate is a one-point factor, so Ω is unchanged up to a canonical bijection. The filing's own Check notes that such coordinates do not affect prof(ξ) or Q.
  - EPGM asks s(n) ≥ 2, so the design takes the alphabet without them and does not ask EPGM to relax this.
- *G2 (counting = measure).* The filing declines any comparison with Mathlib's independence. Both directions are short, so the design should state them.
  - (i): a balanced map from Ω_I is one with equal fibres.
  - (ii), forward: a uniform pair has the product law.
  - (ii), converse: let C_ab be the cells {Z = a, Z′ = b} in Ω_I, with N = #Ω_I, n_a = #{Z = a} and m_b = #{Z′ = b}. Independence gives #C_ab = n_a·m_b/N. Take a size-preserving copy J of I disjoint from I; then N divides #Ω_J. Split each C_ab × Ω_J into n_a·m_b blocks of #Ω_J/N points each, labelled by pairs in Z⁻¹(a) × Z′⁻¹(b) ⊆ Ω_I × Ω_I. The two labels E and E′ form a uniform pair, with Z = Z∘E and Z′ = Z′∘E′.
  - This links T1 to EPGM 3.x (entropy under uniform laws), to the T1 "uniform local" variables of PrimePowerFiltrationSystems, and to the counting form of InformationTheoreticCryptography 1.3, of which (f)(iii) is the counting form.
- *G3 (§2(d) from Mathlib).* The filed route passes through ArithmeticTensorPrices 2.1 in log₂, with the weights n_v and three adapters (DiophantineApproximationAndTranscendence 2.5, GlobalNumberFields' pinned conventions). Mathlib already gives the identity:
  - multiplicatively, ∏_𝔭 N𝔭^(ord_𝔭 z) = abs(N(z)), by `NumberField.FinitePlace.prod_eq_inv_abs_norm_int` with `IsDedekindDomain.HeightOneSpectrum.embedding_mul_absNorm`, or by `Ideal.absNorm_span_singleton` with the factorisation of z𝓞_K;
  - the second inequality, by `NumberField.InfinitePlace.prod_eq_abs_norm`, `NumberField.norm_embedding_le_house` and `NumberField.InfinitePlace.sum_mult_eq`.

  Use the Mathlib route. ArithmeticTensorPrices 2.1 may be recorded as an equivalent form in a Check.

  Masses may also be read with Tau Ceti's field-independent house (`TauCeti.house_eq_numberField_house`, `TauCeti.house_map`), so that row masses do not change when a matrix over 𝓞_K is read over a larger field.
- *G4 (§4).*
  - (a) and (b) hold for any commutative 𝓞_K-algebras in place of 𝓞_K̄. The route uses only right inverses mapped along ring maps, (O), and T3(f).
  - (b) is stated in the sharp form, with log house(a) on the right, which is the second inequality of T2(d). The filed log(house(a) + 1) is the case n = 1 of the route.
- *G5 (§5).* T5 is an application of DimensionModulesAndDefinableSubspacesPartII 13.3–13.5 and DimensionModulesAndDefinableSubspaces 4.1. Its uniqueness clause comes from 13.5. Keep it as one short layer.

**Name clashes the design must resolve.**
- "profile" clashes with EPGM's entropy profile (5.1); use another word for the coefficient paths.
- "local permutation" and "G": use EPGM's renamings and 𝒢.
- "mass" clashes with the mass of a finite-mass system (ContinuousRankLatticesAndFiltrations 10.2; DimensionModulesAndDefinableSubspaces 4.6); write "row mass".
- "label": in EPGM 8.1 a column's label is a path alone. Here it is a (path, shift) pair, as in a log-volume function with T = labels.
- "size" clashes with the size of an integer polynomial elsewhere (EffectiveCountsOfNumberFieldsAndClassGroupTorsion).
- Q clashes with EPGM's predicate Q and its quadrants Q(a, b).
- "frame" is not Mathlib's `Order.Frame`.

## Suppliers

- **EntropyProfilesAndGaussianModels** (open roadmap PR #7099; merge order 508). Used for:
  - 1.1: alphabets, the mixed alphabet;
  - 1.2: π_I, π^I;
  - 2.1–2.4: renamings, 𝒢, conjugacy, extension of injections;
  - 4.1–4.2: paths, filtrations, zero, D_c, transport, F(Y);
  - 4.7: copies C_ι, weighted copy sums T_W;
  - 5.4–5.6: the norm and the Gram formula, for Q.

  Layer 8 (column functionals with the axioms CA, PD, GF) is a neighbour, not a supplier; see Consumers and Risks.
- **DimensionModulesAndDefinableSubspaces** (merge order 10; cited by its accepted design numbers). Filed DM citations translate as follows:
  - DM §3 (subspaces, products, boxes, ⊔) → 3.1–3.4;
  - DM §4 (relative values, metric) → 4.1;
  - DM §6 (lax and exact maps) → 7.1–7.3;
  - DM §7 (labelled formulas) → 8.1–8.2.
- **DimensionModulesAndDefinableSubspacesPartII** (design DESIGN-DimensionModulesAndDefinableSubspacesPartII, #39841, submitted; not yet in the merge order). Filed DM citations translate as follows:
  - DM §8 (completion) → 10.1–10.2;
  - DM §12 (log-volume functions) → 13.1;
  - DM §12(a) → 13.1(b);
  - DM §12(d) → 13.3;
  - DM §12(e) → 13.4;
  - DM §12(f) → 13.5.

  This roadmap must come after it in the merge order.
- **RealisationOfMatrixRankFunctionals** 1.1: label-increasing matrices, the filed "respects labels". It is used through 13.1 of the previous supplier.
- **Mathlib**:
  - for T1: `ZMod`, `Finset`, `Equiv.Perm`, `Equiv.ofFiberEquiv`, `Set.MapsTo.exists_equiv_extend_of_card_eq`, `Finsupp`, `Setoid`, quotient groups, `ConvexOn`, `HasDerivAt`; for G2, `MeasureTheory.Measure.infinitePi`, `ProbabilityTheory.uniformOn` and `ProbabilityTheory.IndepFun`;
  - for T2: `NumberField.house` with `house_nonneg`, `house_add_le`, `house_mul_le`, `house_intCast`, `one_le_house_of_isIntegral` and `norm_embedding_le_house`; `NumberField.FinitePlace.prod_eq_inv_abs_norm_int`, `NumberField.InfinitePlace.prod_eq_abs_norm`, `sum_mult_eq`, `Ideal.absNorm_span_singleton`, `one_lt_absNorm`, `IsDedekindDomain.HeightOneSpectrum.intValuation_le_pow_iff_mem`, `Algebra.norm_algebraMap`;
  - for T3–T4: `Matrix.mulVec_surjective_iff_exists_right_inverse`, `Matrix.fromBlocks`, `AlgebraicClosure`.
- **Tau Ceti**: `TauCeti.house_eq_numberField_house` and `TauCeti.house_map` (field-independent house), for G3.
- **On main, optional (Checks or equivalent forms only)**:
  - ArithmeticTensorPrices, Conventions and 2.1;
  - DiophantineApproximationAndTranscendence 0.2 (the house is Mathlib's) and 2.5;
  - GlobalNumberFields, Pinned conventions.
- **Comparison only, no supply**:
  - InformationTheoreticCryptography 1.3 (one-time pad, with a counting form);
  - RandomMatrices 0.1 and 0.3;
  - Exchangeability, Layer 0;
  - ArithmeticTensorPrices, Layers 8 and 12;
  - RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles 1.1, 1.3 and 1.8;
  - EPGM Layer 8: the column axioms CA and the prime-defect axioms PD over ℤ, labels being paths. For K = ℚ, the upper bound Σ_j log mass(v_j) of (B) is the largest value of EPGM's allocation entropy E(v, w) over row allocations (EPGM 8.2). So EPGM's star axiom, letting ε → 0, gives the upper half of (B) for integer matrices with the unit-column condition. The converse is not claimed, and the two notions have different labels;
  - ArithmeticGaussianGeometries and its Part II, which build the prime-by-prime structure over ℚ for Gaussian geometries, a different object;
  - PrimePowerFiltrationSystems T1 (blocked design), which uses uniform local variables; see G2.

## Consumers

- **LogVolumesOfLabelledMatricesAndTheirModelsPartII** (#39820). It cites filed §§1(g), 1(h), 1(j), 3, 3(b), 3(c), 4, 5 and 5(a)–(c): frames, symmetries, pair values, orders, the realisation U(p), the action Φ, and the lattice system P(f) on Ĉ_f with base lattice U(0, 0).
- **Later parts of the source family (not yet filed)**:
  - the existence of a family at every number field (src/New/Model/Gaussian/Main.lean, `LocalLogVolumeFamily.nonempty`);
  - Gaussian models of a log volume (src/New/Model/Gaussian/Model);
  - the adelic model built from a family (src/New/Model/Adelic/Main.lean, `AdelicModel.nonempty`).
- **PrimePowerFiltrationSystems** (if designed after this roadmap). It may cite T1 and G2 for uniform variables on the mixed alphabet, instead of defining them again.

## Sources

- **LSABC26**: GitHub lsernau/abc-lean, the single commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16 (18 December 2026, still the head on 19 December 2026).
  - It is a rewriting, in Lean 4 over Mathlib, of the Lean proofs of the release of Alpöge et al. Apache-2.0; NOTICE: Anthropic, PBC.
  - Licence class: author-page. The README was fetched into this package's `sources.toml`.
  - 25 files were read through the sources service under scratch keys of this one work: the 24 that the sections and Instances cite, plus src/New/Model/Gaussian/Main.lean. Two were refused raw as "not a document" and were fetched from their GitHub blob pages: Profile/Copies.lean and Adelic/Lattices/BuiltFrom.lean.
  - Every filed declaration locator that was spot-checked holds at the cited declaration.
  - It is cited by file path and declaration name. The identifiers are locators, not names of notions.
  - It is machine-written and unrefereed. Its README says that Check.lean tests the top-level theorems. The declarations cited here are intermediate ones, which the filing says do not occur in Statements.lean or Check.lean.
- No book or paper is cited. The routes are the filing's or the design's own, from Mathlib and the supplier roadmaps.
- The release of Alpöge et al. also has the readable edition AAC26 (AndrewVSutherland/alpoge-anon-claude), which EPGM and its family cite. This roadmap does not need AAC26. If the design cites it for a comparison, it must reuse the key AAC26.
- Nothing is requested; no `needs-references.toml` is written.

## Risks

- **EPGM is still an open pull request** (#7099). Its numbering (1.1, 2.1–2.4, 4.1–4.2, 4.7, 5.4–5.6) may move before merge. Re-read its head before citing.
  - EPGM's weighted copy sums require positive weights. The zero-weight case (copy maps) is a one-line own lemma here, not an EPGM change.
  - EPGM states its mixed-alphabet copies through `Nat.pairEquiv`. The two-copy splitting (q, l) ↦ (q, 2l + a) is a size-preserving injection, so EPGM 4.7 applies as stated.
- **DimensionModulesAndDefinableSubspacesPartII** is a submitted design, not yet accepted or in the merge order. T3 and T5 rest on its 13.1–13.5. If its numbering changes, the translation table above must follow.
- **Inhabitants.**
  - No convex log volume with the lower tail bound (N), and no family of T4, is constructed in this roadmap.
  - The source proves that both exist: `GaussianLogVolume` via `gaussianMeanSlope` (src/New/Model/Gaussian/ProductFormula/MeanSlope.lean), and families via `LocalLogVolumeFamily.nonempty`. These deep results belong to later parts.
  - So the acceptance test must not consist only of statements quantified over families or over (N). Good headlines are:
    - T1(f)(ii), (iii) and (vii);
    - G2;
    - Q(R_c ξ) = Q(ξ);
    - T2(d);
    - T3(d);
    - T5(c).
  - T4(b) has a conclusion that is true unconditionally (T2(d)). It checks that (B) is consistent with the product inequality.
- **Second copies.** If the design re-plans renamings, copies or the path norm instead of importing EPGM, it creates second owners. Likewise if it defines uniform variables independently of PrimePowerFiltrationSystems T1 without G2.
- **Scale.** T1 is large: about 40 statements, mostly finite combinatorics on Ω_I. It must be split into layers by mathematics: counting on finite sets; variables; paths and symmetries; labels and frames. The filed letters must not become layer names.
- **Sources** are readable and certified. There is no paywall risk.
