Verdict: design
Name: ArakelovDegreesOnArithmeticGaussianGeometries
Base: none
Owner: none

# Arakelov degrees on arithmetic Gaussian geometries: image and join defects, the definition of a degree, elimination chains, domination by products of steps, a separation theorem over ℤ, consistency of the degree inequalities, and existence

Filed as board issue #37110: seven sections (§§1–7) in two layers. ArakelovDegreesOnArithmeticGaussianGeometriesPartII (board issue #37111, filed §§8–14) continues it and builds on it.

**Why `design`.** The target introduces a new structure, not an extension of an existing roadmap. An Arakelov degree is a real function on the distinguished subspaces of every power W^ι of an arithmetic Gaussian geometry. It is constrained on the step-generated subspaces by eight conditions. The target proves that such a function exists on every arithmetic Gaussian geometry. ArithmeticGaussianGeometriesPartII owns the geometries but defines no degree. Its Scope names "Arakelov degrees" as belonging to a later roadmap of the family, and its Downstream consumers list this roadmap. Part I is therefore a new roadmap with its own Part II (#37111). It is not a Part II of ArithmeticGaussianGeometriesPartII.

**Not planned elsewhere.**

- ArithmeticGaussianGeometriesPartII (#7255): "Not in this roadmap" lists "Arakelov degrees and the asymptotic place". Its Downstream consumers say that this roadmap uses 5.1, 3.2, 5.3(a) and 6.2. Its boundary paragraph assigns the cocycle identity of the image defect to this roadmap and keeps only subadditivity (its 3.2(b)).
- EntropyProfilesAndGaussianModelsPartII (#7129) lists "Arakelov degrees, planned for ArakelovDegreesOnArithmeticGaussianGeometries". LatticeSystemsWithRealScalingAndPlaces (#7030) and the accepted ArithmeticGaussianGeometries design leave Arakelov degrees to later roadmaps of the family.
- The only other "Arakelov degree" in the tree is the classical one: hermitian vector bundles over a ring of integers, with metrics at the infinite places. It is ArakelovGeometryAndAbelianHeights §1.3 on main, used by HeightsRationalPointsAndObstructions, SlopesOfHermitianVectorBundles, ShortGRH and others. That is a different object. The degree here has no infinite place: the archimedean absolute value enters only through the sizes of integer entries and the product formula. The design must keep the two apart in names (Risks).
- No roadmap on main, no open pull request, no board package and neither pinned library defines elimination chains, join defects, or the separation statements of T5. Mathlib's `riesz_extension` and `exists_extension_of_le_sublinear` are the real vector-space forms of T5(a). GaussianModelsFromPlanarPricesPartII 3.2 (#7258) is a different separation theorem (G3).

**No merge.** No open target or design plans the same objects.

- Part II (#37111) is the planned second half: it starts at §8 and takes §§1–7 as owned here.
- These targets consume this roadmap and list its objects as "owned elsewhere": HeightsOfFilteredBinaryForms and its Part II (#37138, #37139); PrimePowerFiltrationSystemsPartII (#37162, §13); RankDimensionComparisonAndPrimeVanishingPartIII (#37240, §10); FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662, §§3–4).
- The two open designs, EntireCurvesAndGeneralType and its Part IV, are unrelated.

The generality decisions G1–G7 below make these changes to the filed text:

- widen the defect calculus to every saturated realisation;
- widen the two-sided line estimate to every nonzero integer column;
- state the separation theorems with no Gaussian geometry in sight;
- state the induction principle behind §4 and close one gap in its route;
- allow every coordinate alphabet;
- make the existence of an arithmetic Gaussian geometry with an Arakelov degree unconditional;
- add the convexity of the set of degrees.

## Numbering used in this brief

T1–T7 are the filed §§1–7. The consumers cite these numbers (§§2, 2(a), 7), so the design keeps a filed→design correspondence in its report. Supplier sections are cited by the suppliers' own design numbers, at the heads named in Suppliers, not by the filed numbers in the issue text. The filed text cites the filed numbers of its suppliers' targets; this table translates them.

| Filed citation | Supplier section used here |
|---|---|
| ArithmeticGaussianGeometriesPartII §7: (A1)–(A21), ldef_ℓ, gdef | ArithmeticGaussianGeometriesPartII 5.1 |
| ArithmeticGaussianGeometriesPartII §7(c): left inverses, block sums, 𝒢-invariance, product formula | ArithmeticGaussianGeometriesPartII 3.1, 3.2, 5.3(a) |
| "kernel law", (A9) direct sums, (A11) t·r(S) ⊆ r(tS) | ArithmeticGaussianGeometries 2.1(a), (R2), (R4), through (A8)–(A11) of ArithmeticGaussianGeometriesPartII 5.1 |
| ArithmeticGaussianGeometriesPartII §8(b): a geometry from a binary model | ArithmeticGaussianGeometriesPartII 6.2(c) |
| ArithmeticGaussianGeometries §4: the prime defect bound | condition (A14) of ArithmeticGaussianGeometriesPartII 5.1; ArithmeticGaussianGeometries 6.3 proves it for the geometries of ArithmeticGaussianGeometriesPartII 6.1 |
| EntropyProfilesAndGaussianModels §1(a), §§1–2: 𝒢, local finiteness | EntropyProfilesAndGaussianModels 2.1, 2.2(c) |
| EntropyProfilesAndGaussianModels §2: finitely supported filtrations | EntropyProfilesAndGaussianModels 4.1, 4.3 |
| EntropyProfilesAndGaussianModels §4: row allocations, E(v, w) | EntropyProfilesAndGaussianModels 8.2 |
| EntropyProfilesAndGaussianModelsPartII §10: Gaussian geometries, the action of 𝒢 | EntropyProfilesAndGaussianModelsPartII 5.1, 5.2 |
| EntropyProfilesAndGaussianModelsPartII §10(b): the step family is 𝒢-stable | EntropyProfilesAndGaussianModelsPartII 5.2 (last clause), with ContinuousRankLatticesAndFiltrations 9.4 |
| EntropyProfilesAndGaussianModelsPartII §8: binary models | EntropyProfilesAndGaussianModelsPartII 3.1; existence GaussianModelsFromPlanarPricesPartII 11.3 |
| LatticeSystemsWithRealScalingAndPlaces §§3, 4: closed systems, o, scale_t, purity, local rank | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.2, 5.2–5.4 |
| LatticeSystemsWithRealScalingAndPlaces §4(e): o pure of local rank 1; rel(o, ℓ·o) = 1 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.3; 7.2 (Checks) |
| (no filed citation) integer matrices injective on ℤ^ι | LatticeSystemsWithRealScalingAndPlaces 7.1 |
| ContinuousRankLatticesAndFiltrations §3(c): generated families | ContinuousRankLatticesAndFiltrations 9.4 |
| ContinuousRankLatticesAndFiltrations §§3, 4: ⊕, products, axioms (i)–(iv) of rel, rank | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 10.1, 10.2 |

## Scope

This roadmap owns:

- the calculus of local and global image defects and of join defects of saturated realisations. This covers a kernel splitting of relative sizes in every measured system, the restriction law, the cocycle identity, invariance under bijections of coordinates, join defects as image defects, and their global forms on an arithmetic Gaussian geometry (T1). The image defect itself and its subadditivity, direct-sum, scalar and determinant laws are ArithmeticGaussianGeometriesPartII Layer 3 and are imported.
- the definition of an Arakelov degree on an arithmetic Gaussian geometry by (D1)–(D8), its first consequences, and the two-sided estimate for the degree of the line spanned by an integer column (T2);
- elimination chains and their bound through the prime defect bound (T3);
- domination of every step-generated subspace by a product of step subspaces, the induction principle for step-generated subspaces, and the finiteness of every global image defect on them (T4);
- the separation theorem over ℤ (an additive function above a submonoid of V × ℝ) and its invariant form for locally finite groups (T5);
- the consistency of the degree inequalities (T6);
- the existence of an Arakelov degree on every arithmetic Gaussian geometry, the existence of one geometry with a degree, and the convexity of the set of degrees (T7).

Placed here, with their natural home elsewhere:

- The kernel splitting T1(o) is a lemma about measured systems. It belongs with ContinuousRankLatticesAndFiltrations 10.1.
- T1(a)–(d) belong with ArithmeticGaussianGeometriesPartII Layer 3.
- T5 uses no Gaussian geometry and belongs with ordered abelian groups.

The design states each in a section or layer of its own, so that they can be cited without the rest.

Not in this roadmap:

- the degree calculus (integral and rational degree defects), changed integral structures, preimages, the three estimates for filtration heights and the asymptotic place. These are ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#37111), §§8–14.
- heights of filtered binary forms, prime-power filtration systems and the comparison of ranks with dimensions of polynomial spaces. These belong to later roadmaps of the family.
- uniqueness of an Arakelov degree. No statement compares two degrees of one geometry beyond the two-sided bound of T2(b), and the construction of T7 depends on choices.
- the classical Arakelov degree of hermitian bundles (ArakelovGeometryAndAbelianHeights §1.3), and any metric at an infinite place.
- statements about tensors.

## Final targets

Throughout:

- 𝔄 is an arithmetic Gaussian geometry (ArithmeticGaussianGeometriesPartII 5.1) on a coordinate alphabet (G5), with Gaussian geometry (M, F, ·) over ℚ.
- W is the module of M, of mass 1; Sub(ι) = Sub_M(ι) for finite ι; rank is the rank of M.
- At each prime ℓ: T_ℓ is the closed system over ℤ, o_ℓ its unit lattice, rel_ℓ its relative size and r_ℓ the saturated realisation.
- A step subspace is (F x)_a ∈ Sub(1), with x finitely supported and a real. In particular W = (F zero)_0 and 0 = (F zero)_1 (EntropyProfilesAndGaussianModelsPartII 5.3).
- S is step-generated if it lies in the family generated by the step subspaces (ContinuousRankLatticesAndFiltrations 9.4). That family contains 0 and every W^ι, and it is stable under ∩, +, ⊕, products, images and preimages under rational matrices, bijections of coordinates, and 𝒢 (EntropyProfilesAndGaussianModelsPartII 5.2).
- For S ∈ Sub(ι ⊔ κ): pr S ∈ Sub(ι) is the image under the projection, and flat S = {y : (0, y) ∈ S} ∈ Sub(κ). For a bijection e, e·S is the image under its matrix.
- For an integer κ × ι matrix g: max(g) is the largest |g_ki| (0 when g has no entries, with log 0 = 0), and cost(g) = Σ_k log(1 + n_k), where n_k is the number of nonzero entries in row k. g is "injective on integer vectors" if x ↦ gx is injective on ℤ^ι (LatticeSystemsWithRealScalingAndPlaces 7.1).
- h is the binary entropy (Mathlib `Real.binEntropy`).
- Relative sizes and defects lie in [0, ∞], and a sum over the primes is the supremum of its finite partial sums.

### T1. Image and join defects (filed §1; G1)

Setting:

- A is a commutative ring and K an A-algebra;
- M is a system over K of mass 1, read over A;
- T is a closed system over A;
- r is a saturated realisation of M in T (ArithmeticGaussianGeometries 2.1). This is the setting of ArithmeticGaussianGeometriesPartII Layer 3.

Write ldef_r(t, S) = rel_T(r(tS), t·r(S)) (3.2 there). Define the join defect jdef_r(S, S′) = rel_T(r(S + S′), r(S) + r(S′)) ∈ [0, ∞]; it is defined because r(S) + r(S′) ⊆ r(S + S′).

- (o) *Kernel splitting.* In every measured system, for X ⊆ Y in Sub(κ) and every μ × κ matrix s: rel(Y, X) = rel(sY, sX) + rel(Y ∩ ker s, X ∩ ker s). Route: axioms (ii)–(iv) of ContinuousRankLatticesAndFiltrations 10.1, and the modular identity Y ∩ s⁻¹(sX) = X + (Y ∩ ker s). No subtraction is used.
- (a) *Restriction.* If S ⊆ ker(t − t′), then ldef_r(t, S) = ldef_r(t′, S).
- (b) *Cocycle identity.* For an integer μ × κ matrix s and κ × ι matrix t: ldef_r(st, S) + ldef_r(t, S ∩ ker(st)) = ldef_r(s, tS) + ldef_r(t, S), in [0, ∞]. Route: (o) with Y = r(tS) and X = t·r(S), the kernel law r(S ∩ ker t) = r(S) ∩ ker t (ArithmeticGaussianGeometries 2.1(a)), (R4), and axiom (iii) along st·r(S) ⊆ s·r(tS) ⊆ r(stS). This identity implies the subadditivity of ArithmeticGaussianGeometriesPartII 3.2(b).
- (c) *Coordinates.* For bijections e, f of coordinates with matrices E, F: ldef_r(F t E⁻¹, e·S) = ldef_r(t, S). Route: (b) twice, and 3.2(a) there for matrices with integral left inverses.
- (d) *Joins.* jdef_r(S, S′) = ldef_r([1 1], S ⊕ S′), and jdef_r(S, S′) = 0 if S ⊆ S′. Route: (R2) and monotonicity.
- (e) *Global forms on 𝔄.* Put ldef_ℓ = ldef_(r_ℓ), jdef_ℓ = jdef_(r_ℓ), gdef(t, S) = Σ_ℓ log ℓ·ldef_ℓ(t, S) and jdef(S, S′) = Σ_ℓ log ℓ·jdef_ℓ(S, S′). Then (a)–(d) hold for gdef and jdef. Moreover gdef(q·t, S) = gdef(t, S) + rank(tS)·log|q| for integers q ≠ 0 (ArithmeticGaussianGeometriesPartII 5.3(a)), and gdef(t, S) = 0 when t has an integral left inverse. Where the terms are finite, these are identities of real numbers.

No step-generation is assumed in T1. Status T1.

Locators: AAC26, MDD/RedBound.lean (the local laws, the cocycle identity among them), MDD/LogSum.lean (the global forms and the product formula), LSD/ArakelovDegree.lean (the defects), SRI/ArithmeticGaussianGeometry.lean (the realisations).

### T2. Arakelov degrees (filed §2; G2, G7)

Define an *Arakelov degree* on 𝔄 as a family deg = (deg_ι : Sub(ι) → ℝ), one function for each finite ι, such that the following hold for all finite ι, κ and all step-generated S ∈ Sub(ι), S′ ∈ Sub(κ):

- (D1) gdef(t, S) < ∞ for every integer matrix t with ι columns.
- (D2) deg S ≤ 0.
- (D3) deg(S ⊕ S′) = deg S + deg S′.
- (D4) deg(e·S) = deg S for every bijection e : ι → κ.
- (D5) deg(g·S) = deg S for every g ∈ 𝒢.
- (D6) deg U ≥ −h(rank U) for every step subspace U.
- (D7) If g is an integer κ × ι matrix injective on integer vectors, then deg(gS) ≥ deg S + gdef(g, S) − rank S·log max(g) − cost(g).
- (D8) For step-generated S ∈ Sub(ι ⊔ κ): deg(flat S) + deg(pr S) ≥ deg S + gdef(pr, S) − card(ι ⊔ κ)·log 2.

Nothing is required off the step-generated subspaces, and no continuity is required.

- (a) deg 0 = deg W^ι = 0 in every Sub(ι), and deg ∏_(j ∈ J) S_j = Σ_j deg S_j for step-generated S_j ∈ Sub(ι), the product taken in Sub(ι × J).
- (b) *Lines (G2).* Let v ∈ ℤ^n be nonzero, with d the gcd of its entries, m = max_i |v_i| and z the number of its nonzero entries. Then

  −log(m/d) − z·log 2 ≤ deg(v·W) ≤ −log(m/d) + n·log 2.

  Route: v·W is step-generated, as an image of W.
  - Lower bound: (D7) with g = v and S = W, using gdef(v, W) = log d. Here v = d·v′ with v′ primitive, v′ has an integral left inverse by Bézout, and the product formula applies.
  - Upper bound: move a coordinate i₀ with |v_(i₀)| = m first (D4) and apply (D8) with ι = {i₀}. Then flat(v·W) = 0 and pr(v·W) = W. By T1(b), (e) with s = pr, t = v and S = W, gdef(pr, v·W) = log m − log d.

  Checks:
  - the filed line L_q, v = (q, 1), gives the filed two-sided bound ±2·log 2 around −log|q|;
  - coprime pairs give the filed bound around −log max(|a|, |b|);
  - for |q| ≥ 5 the zero function is not an Arakelov degree;
  - two Arakelov degrees of 𝔄 differ on v·W by at most (n + z)·log 2;
  - v and d·v give the same subspace and the same bounds.

Status T1. The estimate (b) is this roadmap's: the source development has no such statement.

Locators: AAC26, LSD/ArakelovDegree.lean (the definition, as a structure with eight fields), LSD/NonemptyArakelovDegree.lean, MDD/KerCongr.lean, MDD/AddBound.lean, MDD/RedBound.lean, MDD/LogSum.lean.

### T3. Elimination chains (filed §3)

Define elimination chains Ch(ι, S, a, c, X, y), for S ∈ Sub(ι), weights a ∈ ℝ^ι, counters c ∈ ℕ^ι, X ∈ [0, ∞] and y ∈ ℝ, as the least relation such that:

- (E0) Ch(∅, S, a, c, 0, 0);
- (E1) Suppose ι = {k} ⊔ ι′ and v ∈ ℤ^(ι′), with log|v_j| ≤ a_k − a_j whenever v_j ≠ 0. Let M_v : x ↦ (x_j − v_j·x_k)_(j ∈ ι′), and let c′ be c on ι′ raised by 1 where v_j ≠ 0. If Ch(ι′, M_v S, a|ι′, c′, X, y) holds, then so does Ch(ι, S, a, c, gdef(M_v, S) + X, y + a_k·(rank S − rank M_v S) − log(1 + c_k)).

For step subspaces U_j put E(U, a) = Σ_j (a_j·rank U_j + h(rank U_j)).

*Theorem.* If the U_j (j ∈ ι) are step subspaces and Ch(ι, ∏_j U_j, a, c, X, y), then X < ∞ and X + y ≤ E(U, a).

Route as filed:

- unfold the chain into a flag ending at W^ι, and the integer matrix [1 | v];
- condition (A14) of ArithmeticGaussianGeometriesPartII 5.1 gives a row allocation (EntropyProfilesAndGaussianModels 8.2) whose E bounds X;
- a convexity estimate for the entropy of a row spread over its nonzero entries compares that bound with E(U, a).

Status: T2 for the formula for X in terms of the flag (two transport identities for the elimination maps); T1 for the rest given that formula.

Locators: AAC26, MDD/Count.lean (the relation and the theorem), MDD/Index.lean, MDD/RelBound.lean, MDD/ArithmeticCondition.lean.

### T4. Domination by products of steps (filed §4; G4)

- (a) *Domination.* For every step-generated S ∈ Sub(ι) there are a real B, step subspaces U_1, …, U_n and weights a⁰ ∈ ℝ^n with the following property. For every finite μ, every S′ ∈ Sub(μ), all a′ ∈ ℝ^μ and every chain Ch(ι ⊔ μ, S ⊕ S′, (0, a′), 0, X, y), there is a chain Ch(n ⊔ μ, ∏_i U_i ⊕ S′, (a⁰, a′), 0, X′, y′) with X ≤ X′ and y − B + E(U, a⁰) ≤ y′. For S ⊆ W^∅ one may take B = 0.
- (b) *Consequences.* For S and B as in (a), step subspaces V_j and weights b, every chain Ch(ι ⊔ m, S ⊕ ∏_j V_j, (0, b), 0, X, y) has X < ∞ and X + y − E(V, b) ≤ B. In particular, gdef(t, S) < ∞ for every step-generated S and every integer matrix t: (D1) holds in every arithmetic Gaussian geometry.
- (c) *Induction principle (G4).* Let P be a property of step-generated subspaces that holds for step subspaces, and passes to S ⊕ S′, to e·S for bijections e, to gS for integer matrices g injective on integer vectors, and from S ∈ Sub(ι ⊔ κ) to flat S and to pr S. Then P holds for every step-generated subspace. Route as filed, through the normal form of ContinuousRankLatticesAndFiltrations 9.4(a). W^∅ is a flat, 0 is an image of W^∅, and tS = pr((t; 1)·S). S ∩ t⁻¹S′ is a flat of an injective integer image of S ⊕ S′. Rational matrices are cleared of denominators.

Status: (a) T2; (b) T1 given (a), T3 and the chain lemmas of (a); (c) T1.

The filed outline leaves two lemmas unoutlined. G4 settles one of them, the bound rel(Z, Z′) ≤ rel(tZ, tZ′) for t with a left inverse s: it is one line from the contraction rel(sA, sB) ≤ rel(A, B) of ContinuousRankLatticesAndFiltrations 10.1, and for closed subspaces and t injective on ℤ^ι it is LatticeSystemsWithRealScalingAndPlaces 7.1. The other, the transport of chains through bijections of coordinates, stays T2.

Locators: AAC26, MDD/Count.lean, MDD/Bound.lean, MDD/AddNeTopNeTopOfLeNeTop.lean, MDD/Matrix2.lean, MDD/ToFunElim2.lean, MDD/Reindex.lean, MDD/EvalDistinctElim.lean, MDD/MatrixMulApplyGt.lean, LSD/SubHI.lean, LSD/SubTopSumPermData.lean.

### T5. Separation over ℤ (filed §5; G3)

- (a) Let V be an abelian group and M₀ a submonoid of V × ℝ satisfying:
  - (H1) (0, t) ∈ M₀ implies t ≤ 0;
  - (H2) every v has some t with (v, t) ∈ M₀.

  Then there is a homomorphism f : V → ℝ with t ≤ f(v) for all (v, t) ∈ M₀.
- (b) Let G be a group whose finitely generated subgroups are finite, acting on sets 𝔄 and 𝔅, with G acting on ℤ^(𝔅) by permuting the basis. Let c : 𝔄 → ℤ^(𝔅) and γ : 𝔄 → ℝ be equivariant and invariant respectively, and assume:
  - (K) Σ_a n_a·c(a) = 0, for finitely supported n : 𝔄 → ℕ, implies Σ_a n_a·γ(a) ≤ 0;
  - (Sp) every e_b and every −e_b is an ℕ-combination of values of c.

  Then there is a G-invariant f : 𝔅 → ℝ with γ(a) ≤ Σ_b c(a)(b)·f(b) for every a.

Routes as filed:

- (a) A maximal submonoid satisfying (H1) exists by Zorn (Mathlib `zorn_le_nonempty₀`). The upper envelope of its fibres is additive.
- (b) Apply (a) to the pairs whose c-sums agree with x modulo the subgroup generated by the e_(gb) − e_b with g in a finite set s. (H1) for them follows by summing over the finite subgroup generated by s; this is the only use of local finiteness.

Checks as filed:

- V = ℤ with M₀ = ℕ(1, 0) + ℕ(−1, −1): the solutions are exactly f(n) = c·n, c ∈ [0, 1], and none is largest;
- V = ℤ/2: torsion needs no hypothesis;
- each of (H1), (H2) is needed.

Status T1. Locators: AAC26, LSD/AddSubmonoidMaximal.lean ((a)), LSD/GramEqDet.lean ((b), stated there for a group in which every finite subset generates a finite subgroup).

### T6. Consistency of the degree inequalities (filed §6)

Let 𝔅 be the set of classes [S] of step-generated S ∈ Sub(ι), over the finite sets ι = {1, …, n}, where S and e·S are in one class for every bijection e. It is a commutative monoid under [S] + [S′] = [S ⊕ S′], with zero [W^∅], and 𝒢 acts on it.

Let 𝔄 be the data (neg), (step), (add), (sub), (image) and (cut). Each comes with its pair (c, γ) ∈ ℤ^(𝔅) × ℝ, as in the filed text: the constants are those of (D2), (D6), (D3), (D7) and (D8). They are finite by T4(b).

*Theorem.* Every finitely supported n : 𝔄 → ℕ with Σ_a n_a·c(a) = 0 has Σ_a n_a·γ(a) ≤ 0.

*Amplification lemma (as filed).* Let S be step-generated, g an integer (κ₁ ⊔ κ₂) × ι matrix injective on integer vectors with log|g_ki| ≤ r on its nonzero entries, U_j step subspaces and T ∈ Sub(μ). Suppose (pr gS ⊕ flat gS) ⊕ ∏_j U_j is a coordinate permutation of S ⊕ T. Then gdef(g, S) + gdef(pr, gS) − r·rank S − cost(g) − Σ_j h(rank U_j) ≤ 0.

Route as filed:

1. composites;
2. a normal form in the group completion of 𝔅 (Mathlib `Algebra.GrothendieckAddGroup`);
3. scaling by k, without cancellation in 𝔅;
4. the lemma, by certificates on direct-sum powers S^(L^k) with L = 2k.

Status: T2 for steps 2 and 4 (step 4 uses T4(a), which is T2); T1 for steps 1 and 3 given the lemma and T4(b).

Locators: AAC26, MDD/IdealInclusion.lean, LSD/FinsuppLinearCombinationsInCompletion.lean, MDD/WordOneLe.lean, MDD/EvalDistinctIdentity.lean, MDD/GrothendieckAddGroupSuccNsmul.lean, MDD/MvPolynomial.lean, MDD/SumSumSumCommFlat.lean, MDD/AddNeTopNeTopOfLeNeTop.lean, MDD/SubS.lean, MDD/BlockDiagonalApplyToRealNatCast.lean.

### T7. Existence (filed §7; G5, G6, G7)

- (a) Every arithmetic Gaussian geometry, on every coordinate alphabet, has an Arakelov degree. Route as filed: apply T5(b) with G = 𝒢, which is locally finite by EntropyProfilesAndGaussianModels 2.2(c), and the data of T6.
  - Equivariance holds because 𝒢 acts by rank-preserving morphisms (EntropyProfilesAndGaussianModelsPartII 5.1, 5.2), and image defects are 𝒢-invariant (ArithmeticGaussianGeometriesPartII 3.2(d) with (A13)).
  - (K) is T6; (Sp) follows from the induction principle T4(c).
  - Put deg S = f([S]) on step-generated S and 0 elsewhere.
- (b) *Unconditional existence (G6).* There is an arithmetic Gaussian geometry on the mixed alphabet with an Arakelov degree. Route: a binary model exists (GaussianModelsFromPlanarPricesPartII 11.3). It is a binary seed model of EntropyProfilesAndGaussianModelsPartII 3.1, clause by clause. ArithmeticGaussianGeometriesPartII 6.2(c) gives an arithmetic Gaussian geometry, and (a) gives the degree. The filed form ("if a binary Gaussian model exists, …") is kept as the fallback (Risks).
- (c) *Convexity (G7).* The Arakelov degrees of 𝔄 form a convex set, closed under pointwise limits: (D1) does not involve deg, and (D2)–(D8) are linear equalities and non-strict inequalities in deg.

Remarks: the construction depends on a maximal submonoid chosen by Zorn's lemma. No uniqueness is asserted.

Status: (a) T1 given T4 and T6 (T2 there); (b) T1 given its suppliers, with the status of GaussianModelsFromPlanarPricesPartII 11.3 there; (c) T1.

Locators: AAC26, LSD/NonemptyArakelovDegree.lean (existence, on the mixed alphabet), LSD/FinsuppLinearCombinationsInCompletion.lean, LSD/SubHI.lean.

### Generality decisions

- **G1.** The defect calculus T1(a)–(d) holds for every saturated realisation over a commutative ring (the setting of ArithmeticGaussianGeometriesPartII Layer 3). The kernel splitting T1(o) holds in every measured system. Only the global forms T1(e) need 𝔄. The source states all of T1 for the realisations r_ℓ of an arithmetic Gaussian geometry.
- **G2.** The line estimate T2(b) is stated for every nonzero integer column v ∈ ℤ^n, with the gcd, rather than for (q, 1) and coprime pairs. The filed cases become Checks. The route uses only (D4), (D7), (D8), T1 and the product formula.
- **G3.** T5 is stated for every abelian group and every locally finite group, in a layer that imports nothing from the rest of the roadmap. It is distinct from two neighbours:
  - GaussianModelsFromPlanarPricesPartII 3.2: there B sits in M × ℝ for a commutative monoid M, between subadditive doubling majorants q_ℓ, with the domination hypothesis (H2) stated there. T5(a) has no majorant, and V is a group. Neither statement is a special case of the other on its face.
  - Mathlib's `riesz_extension`, for real vector spaces. The design may derive T5(a) from it through V ⊗ ℚ, or keep the direct maximal-submonoid route, which is complete.
- **G4.** The induction principle used inside the filed §4 outline is stated as T4(c), with status T1. The relative-size bound that the filed outline left unoutlined follows from ContinuousRankLatticesAndFiltrations 10.1 and LatticeSystemsWithRealScalingAndPlaces 7.1, so only the chain-transport lemma remains T2 in T4.
- **G5.** The definition and T7(a) hold on every coordinate alphabet. ArithmeticGaussianGeometriesPartII 5.1 defines arithmetic Gaussian geometries there, and 𝒢 is locally finite on every alphabet (EntropyProfilesAndGaussianModels 2.2(c)). The source works on the mixed alphabet, which T7(b) needs.
- **G6.** T7(b) is unconditional, because GaussianModelsFromPlanarPricesPartII (merge order 503, draft PR #7258) states that a binary model exists (11.3) and precedes ArithmeticGaussianGeometries (506) and its Part II (507). ArithmeticGaussianGeometriesPartII states only the conditional chain (its 6.2 ends with "as soon as a binary seed model does") and lists the existence of a binary seed model as outside its scope. Consumers then get a non-vacuous carrier from this roadmap.
- **G7.** (D1) stays a clause of the definition, although T4(b) makes it automatic, so that the definition and Layer 1 do not depend on the T2 sections. T7(c) records that the set of degrees is convex and closed.

### Status and order

T1, T2, T5 and T7(c) are T1. T3, T4(a) and T6 carry T2 parts, as the filed text says. The design's layers follow what the final targets need:

1. defects and the definition (T1, T2);
2. the separation theorems (T5), independent of the rest;
3. chains and domination (T3, T4);
4. consistency and existence (T6, T7).

Headline candidates for `Suggested.lean`:

- T1(b), the cocycle identity;
- the predicate of T2 with T2(b);
- the theorem of T3;
- T4(b), finiteness of the defects;
- T5(a) and T5(b);
- the theorem of T6;
- T7(a) and T7(b).

## Suppliers

All are earlier in the merge order, or on main. The heads were read for this triage.

- **ArithmeticGaussianGeometriesPartII** (merge order 507; PR #7255 at ebe5873, three review rounds accepted):
  - image defects and their laws, 3.1, 3.2;
  - arithmetic Gaussian geometries, (A1)–(A21), ldef_ℓ and gdef, 5.1;
  - consequences, 5.3(a);
  - the existence chain, 6.2(c).
- **ArithmeticGaussianGeometries** (merge order 506; accepted board design, package in revision, no PR yet): saturated realisations and the kernel law, 2.1; the prime defect bound, 6.3, which the geometries of ArithmeticGaussianGeometriesPartII 6.1 satisfy as (A14), cited in Checks.
- **EntropyProfilesAndGaussianModels** (501; PR #7099):
  - coordinate alphabets, 1.1;
  - the renaming group and its local finiteness, 2.1, 2.2(c);
  - finitely supported filtrations, 4.1, 4.3;
  - row allocations and E(v, w), 8.2.
- **EntropyProfilesAndGaussianModelsPartII** (504; PR #7129):
  - binary models, 3.1;
  - Gaussian geometries over a commutative ring, 5.1;
  - the action of 𝒢 and the stability of the step family, 5.2;
  - F(zero) = const_0, 5.3.
- **GaussianModelsFromPlanarPricesPartII** (503; draft PR #7258): existence of a binary model, 11.3, for T7(b) only.
- **LatticeSystemsWithRealScalingAndPlaces** (7; PR #7030):
  - closed systems and scalar conditions, 4.1, 4.2;
  - rate, purity and saturation, 5.2–5.4;
  - integer matrices injective on ℤ^ι, 7.1;
  - determinants, 7.2 (Checks).
- **ContinuousRankLatticesAndFiltrations** (6; PR #6941):
  - submodule systems, ⊕ and products, 9.1, 9.2;
  - generated families and their normal form, 9.4;
  - measured and finite-mass systems with rank, 10.1, 10.2.
- **Mathlib**:
  - `zorn_le_nonempty₀`;
  - `Finsupp`;
  - `Algebra.GrothendieckAddGroup`;
  - `Real.binEntropy` and `Real.binEntropy_le_log_two`;
  - `padicValInt` and `Real.log_nat_eq_sum_factorization`;
  - `Nat.Primes` and `tsum`;
  - `riesz_extension` (boundary of T5 only).

## Consumers

- **ArakelovDegreesOnArithmeticGaussianGeometriesPartII** (#37111): all of T1–T7, notably jdef, (D1)–(D8), max(g), cost(g), h and the lines.
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240, §10): degrees and their existence (filed §§2, 7). It needs one arithmetic Gaussian geometry with a degree, which T7(b) supplies.
- **PrimePowerFiltrationSystemsPartII** (#37162, §13, the residue log bound): filed §§2, 7.
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry** (#37662, §§3–4): the definition (filed §2), deg 0 = deg W = 0 (filed §2(a)), (D2), and existence (filed §7) for its condition (K2).
- **HeightsOfFilteredBinaryForms** and its Part II (#37138, #37139): filed §2 and (D2), mostly through Part II §§8–10.

## Sources

- **AAC26**: the readable edition of the Alpöge–Anonymous–Claude Lean proofs. GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, project 11-abc-roth-subspace-class-groups, under src/P/. Licence class `author-page`, Apache-2.0. It is the same key and work as in every supplier of the family.
  - All 31 files named in the filed text exist at that commit and were read through the sources service; none contains `sorry` or an axiom.
  - Abbreviations, all under Framework/: MDD = ArakelovDegreeBounds/MapDegreeDefects, LSD = SubmoduleSystems/LatticeSystemsAndDegrees, SRI = GaussianModels/StepRankIntegrals.
  - The per-target file lists are in the Locators lines above. The manifest gives a folder-level locator.
  - It is a machine-written development, unrefereed and not a pinned library. It is cited for definitions and routes; none of its identifiers is reused, and nothing is copied. The source's own name for the eight-field structure is `ArakelovDegree`; the design should name its predicate differently (Risks).
- **Mathlib**, at the pin, for the standard facts listed in Suppliers.
- No book or paper is cited, and the filed text cites none. Nothing is requested: no `needs-references.toml` is written.

## Risks

- **T2 parts.** T3 (the formula for X), T4(a) and T6 (steps 2 and 4, the amplification certificates) rest on the source's combinatorial Lean proofs, which are long and reindexing-heavy. The design must outline them further, or keep them T2 with exact file locators. The amplification lemma is the hardest point. Its route needs the constant B of T4(a) to be additive over direct-sum powers.
- **Supplier state.**
  - ArithmeticGaussianGeometries has an accepted design and a package in revision, with no pull request yet; its numbers 2.1 and 6.3 come from the design.
  - ArithmeticGaussianGeometriesPartII (#7255) is accepted.
  - GaussianModelsFromPlanarPricesPartII (#7258) is a draft.

  The design must re-read these heads before citing them. If GaussianModelsFromPlanarPricesPartII 11.3 moves or is not consumable when the design is written, T7(b) falls back to the filed conditional form.
- **Binary models.** T7(b) needs the binary model of GaussianModelsFromPlanarPricesPartII 11.3 to be a binary seed model of EntropyProfilesAndGaussianModelsPartII 3.1. Both READMEs say that the two are given by the same data and clauses. If their Lean carriers differ, the design states the identification as an explicit step.
- **Name clash.** Two names collide:
  - "Arakelov degree" is classical, ArakelovGeometryAndAbelianHeights §1.3 on main. The Lean predicate should be qualified, for instance in the namespace of arithmetic Gaussian geometries, and the Scope must say that the two notions are different.
  - The source's structure is called `ArakelovDegree`; use another identifier.
- **Formalisation.**
  - The degree is a dependent family over finite index types, and 𝔅 is a type of classes across all n; universes need care. The filed text indexes by the sets {1, …, n}.
  - Defects live in [0, ∞] and enter (D7), (D8) as reals through (D1).
  - Elimination chains are an inductive predicate.
- **No unreadable source.** Every cited text was read legally; nothing blocks the design on sources.
