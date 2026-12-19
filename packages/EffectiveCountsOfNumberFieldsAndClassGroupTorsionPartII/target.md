Verdict: part-ii
Name: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII
Base: EffectiveCountsOfNumberFieldsAndClassGroupTorsion
Owner: none

# Effective counts of number fields and class-group torsion, Part II: derivative minors and the velocity of a root, relative minima, discriminants and Kummer extensions, the count of fields unramified outside m, and the ten counting and torsion statements given Part I §3

Filed as board issue #39221. It is the second entry of a family of three:

- EffectiveCountsOfNumberFieldsAndClassGroupTorsion (Part I, §§1–6): open target #39220, triaged `design`; its design job is #39503;
- this roadmap (§§7–13), which holds the ten final statements (§13);
- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (open target #39222, §14), which compares them with the tree.

It is one layer, Layer 3 of the family (§§7–13):

- §7: derivative minors of an algebraic number and the velocity of a root;
- §8: the rigid point of a relative minimum, and, given Part I §3, the count of numbers with such a point;
- §9: a relative minimum of small height that generates a field;
- §10: discriminant bounds under restricted ramification, Kummer extensions, subfield counts;
- §11: the count of fields unramified outside m, and the written constant A(d, n);
- §12: the deductions from a count of fields unramified outside m;
- §13: the ten statements.

**Why `part-ii`.** The target continues Part I in its own direction and starts where Part I stops:

- It uses Part I's vocabulary throughout: places and their normalisation, sizes, relation tangent spaces T_g, the log tangent lattice Λ_x, rigid points R(g, C, e, H), growth scales and σ_X, U(d, m), Ind(a), A(d, n), B(d, l, n).
- It uses Part I's input (§3) and its count of rigid points (§6(c)).
- It restates none of Part I.

Part I's triage already fixed this split. Part I is the base, and this entry is its Part II.

**Not planned elsewhere.** These searches found no owner (details in the report):

- `roadmaps grep`, on main and at the heads of the open roadmap pull requests, for: derivative minor, root velocity, arithmetic derivation, relative minimum (in Voronoi's sense), small generator, primitive element of small height, Ruppert, Vaaler; Kummer with unramified; class-group torsion in four spellings, Brumer, Ellenberg; index condition; counts of fields unramified outside a set; subfield counts.
- Every hit names another object:
  - "relative minimal" polynomials and relatively minimal models;
  - the trace-zero small element of ArithmeticStatisticsPartV §3.28;
  - Kummer theory of local and global class field theory;
  - finiteness, not counts, of fields unramified outside S (ArithmeticGaloisDuality R02.3.1, FaltingsFinitenessAndIsogenyTheorems R28.1.4).
- The board's open issues, by the phrases derivative minors, relative minimum, velocity of a root, slow evaluation, unramified outside m, l-th root, Cl(K)[l], class-group torsion. Only #39220, #39221, #39222 and the Part I design job #39503 use them.
- The pinned libraries. Mathlib has every declaration the filed text cites. Mathlib and Tau Ceti have no relative minima, derivative minors or field counts with a power of m. Tau Ceti has three neighbours, which C6 and C7 below settle:
  - a discriminant bound from the ramified primes;
  - Hermite's finiteness;
  - the local Kummer criterion for discrete valuation rings.

**No merge.**

- Part I (#39220, and its design #39503) plans §§1–6 only. Its target states that Parts II and III restate nothing of it, and it restates nothing of them.
- Part III (#39222) compares statements and plans no theory.
- The other open targets and designs share at most an area:
  - HeightBoundsForVarietiesWithGoodReductionPartIV §15 states, as an input of another development, a polynomial bound in M for extensions with good reduction outside M. Part III §14(b) compares it. It is not this roadmap's statement or theory.
  - EffectiveVojtaInequalities has no slow evaluations, dual numbers or derivative minors.

## Numbering used in this brief

The filed numbering is kept: §§7–13 with their letters, the items (i)–(ii) of §7(c), and the route lemmas (S1)–(S3) and (L1)–(L6) of §7.

- Part III cites §§9, 10(a), 13(a)–(e) and (a′)–(e′) by these numbers.
- Part I's triage fixed Part I's numbering (§§1–6; §2(h)(iii)–(v); §6(c)). This roadmap cites Part I by it.
- The design may add letters but must not renumber.

## Generality decisions

**G1. Growth scales (§§8(c), 11(a), 11(b)).**

- The development states these for every growth scale (UnramifiedOutside.lean, `variable {σ : GrowthScale}`).
- The filed text restates them for σ = σ_X only, which is an instance. Part I's G1 already states Part I §§5–6 for every growth scale.
- So §8(c) and §11(a), (b) are stated for every growth scale σ, with G_d < σ(s) (resp. G_d ≤ σ(s), G_(2d) ≤ σ(s)) as filed.
- §11(c) is the instance σ = σ_X with X = (n+1)^(2^((d+1)(d+79))) and s = 0, as filed.
- The filed routes use only the scale facts that Part I's G1 lists, together with Part I §2(h)(iv). σ_X's item (iii) is used only in §11(c).

**G2. §9 for any infinite place and a subfield that separates its two embeddings.** The filed route proves more than the filed statement:

> Let K be a number field of degree n, w₀ an infinite place of K, φ : K → ℂ an embedding that defines w₀, and k ⊆ K a subfield such that w₀ is real or φ(k) is not contained in ℝ. Then K has a relative minimum α with k(α) = K, w(α) ≤ e^(−1) at every infinite place w ≠ w₀, and h(α) ≤ 1 + log|disc K|/(2n).

- The filed form follows at k = ℚ(i): φ(i) = ±i is not real.
- Its bound 8·(1 + log n) + log|disc K|/n + 1 is at least the one above. The development states the filed form (SmallGenerator.lean, `NumberField.exists_isRelativeMinimum`) with the weaker constant of its own Minkowski lemma.
- The route needs no change:
  - Minkowski's box f(w₀) = exp((n + (1/2)·log|disc K|)/m₀), f(w) = e^(−1) elsewhere, through Mathlib `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`;
  - the least element at w₀ of the finite set B, through `NumberField.Embeddings.finite_of_norm_le`;
  - the separation of φ from its conjugate by k;
  - Mathlib `Field.primitive_element_iff_algHom_eq_of_eval` over k.
- This triage checked the volume condition: ∏_w f(w)^(mult w) = e^(m₀)·|disc K|^(1/2) > (2/π)^(r₂)·|disc K|^(1/2).
- A field with a real place is thus ℚ(α). §11(a) applies the filed form.

**G3. §10(a) relative.** The development states the bound for an extension, not over ℚ (Bounds.lean, `NumberField.IsUnramifiedOutside.log_rootDiscr_le`):

> Let L/K be an extension of number fields of degree n, unramified at every prime of K outside a finite set S. Then log rd(L) ≤ log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + 6n, where rd is Mathlib's `NumberField.rootDiscr`.

- The filed §10(a) is the case K = ℚ, S = the primes dividing m, together with 1 + log n ≤ n and e < 3.
- The design states the relative form and keeps the filed lines as its corollary.
- The route is the filed one, with no new input:
  - NumberFieldArithmetic §6.4 is stated for L/K;
  - the tower formula is Tau Ceti `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`;
  - the wild part is bounded by [L:ℚ]·ψ(n) ≤ 6n·[L:ℚ] through Mathlib `Chebyshev.psi_eq_log_lcmUpto` and `Chebyshev.psi_le_const_mul_self`;
  - the tame part by (n − 1)·Σ_(v∈S) log N(v).
- This triage checked the computation.
- The filed "Not in this roadmap" line excludes this form. Under the brief's rule on one base field it is the target.

**G4. §10(b) local and relative.** The general statement is the local Kummer criterion:

> Let K be a number field, E ⊇ K a field, l ≥ 1, z ∈ K nonzero, and θ ∈ E with θ^l = z. Then [K(θ):K] ≤ l, and K(θ)/K is unramified at every prime v of K whose residue characteristic does not divide l and at which l divides ord_v(z).

- The filed form (K unramified outside N, conclusion "unramified outside l·N" over ℚ, degree at most l·[K:ℚ]) follows by the multiplicativity of ramification indices.
- The development states the filed form (Kummer.lean, `NumberField.IsUnramifiedOutside.adjoin_of_pow_eq`).
- Route: the filed different argument works locally. Tau Ceti's `TauCeti.IsDiscreteValuationRing.isUnramifiedWRT_adjoin_of_pow_eq_of_isUnit`, applied at the localisation of 𝓞_K at v, is a ready alternative.

**G5. §10(c) relative.** A finite extension L/k inside a Galois extension (equivalently, L/k finite separable) has at most 2^([L:k]) intermediate fields. This is the development's form (Kummer.lean, `IntermediateField.cardLE_Iic`). The filed count for embedded fields is its case k = ℚ.

- Mathlib has only the finiteness (`Field.finite_intermediateField_of_exists_primitive_element`, FieldTheory/PrimitiveElement.lean). Tau Ceti has the subfield multiset (`IntermediateField.subfieldMultiset`). Neither library has a bound.

**G6. §12(c) with the exact count.** The development's reduction (FieldCounts.lean, `NumberField.card_classGroup_torsion_le`) needs no Cnt:

> For every number field K and l ≥ 1, #Cl(K)[l] ≤ l^l·#U([K:ℚ]·l, l·|disc K|).

- The right side is finite by Hermite (Part I C3).
- The filed Cnt form follows, and so does the development's `NumberField.card_classGroup_torsion_le_rpow`.
- Cl(K)[l] is Part I's import of ArithmeticStatisticsPartIV §3.1 h_l(K).

**G7. The ambient closure (§§11–13; conditional on Part I's design).** Part I's G2 states §1(a) over any algebraically closed A of characteristic 0, with Q̄ = AlgebraicClosure ℚ as the case "Part II counts in".

- If Part I's design states U(d, m) and Ind(a) for such an A, §13(a)–(d) and §11 hold for A verbatim.
- The reason: every subfield of finite degree of A lies in the algebraic closure of ℚ in A, and an isomorphism of that closure with Q̄ carries embedded fields bijectively. It preserves degree, discriminant, ramification and the index (Part I F1: isomorphisms of embedded fields extend to automorphisms).
- The design then adds this one transfer lemma and states the headlines for A.
- If Part I keeps U(d, m) over Q̄, so does this roadmap.
- §13(e) is already for every number field K.

## Corrections the design must make

- **C1 (the set 𝒟_d is chosen).**
  - The development defines its set of derivative minors by a choice (`Abc.Relative.genericDerivativeMinors`, through `.choose` of `Abc.Relative.exists_hasSlowEvaluation_pair`). The board's gate rejects `.choose` in definitions.
  - The filed text already words it as existence ("there is a finite set 𝒟_d … From here on 𝒟_d is such a set").
  - The design makes the properties a predicate on a finite set 𝒟 ⊆ ℤ[a_0, …, a_d]:
    - it contains the a_i;
    - #𝒟 ≤ g_d;
    - every member has size t^6;
    - the conclusion of §7(b) holds.
  - §7(b) is the existence. §7(c)–(e), the point P_m(α) and §8 are stated for every 𝒟 with the predicate.
  - §§9–13 do not depend on 𝒟.
- **C2 (letters).** The filed text reuses many letters.
  - σ: a growth scale (§§8, 11), and an automorphism in Gal (§12(a)).
  - e: Euler's number, and a degree (§11(d), "l ≤ e").
  - m: the modulus, d!/e_w (route of (b)), and the parameter of (L3).
  - C: a matrix (L1), the constant of §§12–13, and Part I's set C of rigid points.
  - A: a matrix (L5), the sets A_i (L3), and the constant A(d, n).
  - D: a degree bound (L2), and a discriminant (§13(b)).
  - T: a matrix (L6), the finite sets of fields (§12(b)), and the towers T_k.
  - S: a set of polynomials (L5), and a set of primes (G3).
  - g: g_d, the size in (L3)–(L6), and Part I's g in R(g, C, e, H).
  - p: a column map (L1), a polynomial (L6), and a prime.
  - B: the box set of §9, and B(d, l, n).
  - Also f, τ, κ, t versus t₀, λ versus Λ_x, and X (variable, real bound, σ_X).

  Every letter that a statement uses has one meaning in the README. Route-local letters are declared where they are used. Part I's C7 policy applies: rename all but Euler's number.
- **C3 (locators).** As in Part I's C8:
  - The development is cited by file and declaration name at the pinned commit (list under Final targets).
  - The filed abbreviations with line ranges (RV, TL, UO, FCS, …) are not used in the README, Suggested.lean or the manifest.
- **C4 (status).** The filed status split is kept exactly.
  - §§8(c), 11(a)–(c) and 13 are T1 given Part I §3. Each says "Given Part I §3", and the route uses it only through Part I §6(c).
  - §7, §8(a), (b), §§9, 10, 11(d) and 12 are T1 and do not use it.
  - In Suggested.lean the hypothesis is Part I's §3 `Prop` (Part I F3). It is never an axiom or sorry'd data.
  - The routes the filed text labels "this roadmap's" keep that label: §7(e); the steps of §7(b) that differ; §§9, 10(a), 10(b), 12(a).
- **C5 (heights of tuples, §7(e)).** The filed route defines h(c) of a tuple by hand, with (H1)–(H3). Mathlib has `Height.logHeight` of a tuple relative to a field (NumberTheory/Height/Basic.lean), and bounds for the heights of polynomial images (NumberTheory/Height/MvPolynomial.lean). The design checks whether h(c_1, …, c_m) is Mathlib's height of (1, c_1, …, c_m), normalised by [K:ℚ]. If it is, the design uses that and adds no definition.
- **C6 (§10(a) and the tree's discriminant bounds).** The same quantity is bounded elsewhere with other constants:
  - Tau Ceti's `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`: |disc L| divides (N([L:K]!·∏𝔭)·|disc K|)^([L:K]);
  - ExplicitNumberFields §0.7, Serre's bound for Galois E/K, with the non-Galois form as a Check;
  - Tau Ceti's `TauCeti.NumberField.rootDiscr_mem_Icc_of_natCast_mem_differentIdeal`, the route of ThetaChainsOnDefiniteUnitaryGroups §2.6.

  §10(a)'s constant 6n, from ψ(n) ≤ 6n, is the one §11(a)'s numerics use: h(α) + 1 ≤ 32σ(s)·log m. So the design keeps §10(a), cites these as related, and restates none of them. Part III §14(h) owns the comparison.
- **C7 (library carriers to use, not rebuild).**
  - Mathlib's `NumberField.rootDiscr`.
  - Hermite's finiteness `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`, which is Part I's C3 import.
  - For G4's route, `TauCeti.IsDiscreteValuationRing.isUnramifiedWRT_adjoin_of_pow_eq_of_isUnit`.
  - For §12(a), NumberFieldArithmetic §1.4: the double-coset law, with e as an inertia index. It gives the count of inertia orbits on the embeddings, Σ_(𝔭|p) f_𝔭. It is an alternative to the filed residue-map count; either route is complete.
- **C8 (Checks of §13).** This triage recomputed the quadratic data with exact integer arithmetic:
  - the counts 6, 61, 607, 6086, 60786, 607925 of fundamental discriminants with abs(D) ≤ 10, …, 10⁶;
  - 0, 3, 1, 7, 15, 31, 63 fields unramified outside m = 1, 2, 3, 6, 30, 210, 2310;
  - 2^r − 1 (m odd) and 2^(r+2) − 1 (m even) for every m ≤ 3000;
  - at most two fields per abs(D), first at 8;
  - 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)) for d ≤ 60, with 62 bits to spare at d = 0.

  The tower exponents (d+40)² = 1681, 1764, 1849, 2116, 1600 and 2025, 2209 for B(2, 2, n), B(2, 3, n) were checked by hand. The class-group data are classical: genus theory for Cl[2]; h(−23) = 3; Cl(−3299) ≅ ℤ/3 × ℤ/9; the nine class-number-one discriminants. The design keeps them as Checks, labelled as no evidence for Part I §3.

## Scope

The roadmap owns Layer 3 of the family:

- **§7.**
  - g_d, G_d, derivative minors, the arithmetic derivation δ(x, u), and the predicate of C1.
  - Dual numbers with position and velocity, the rescaling [a], slow sets, and slow evaluations. These are route notions, stated as definitions because (b) uses them.
  - The statements (b)–(e) with complete routes, including (S1)–(S3) and (L1)–(L6).
- **§8.** The point P_m(α), relative minima, (a) integrality of δ, (b) rigidity, and (c), given Part I §3, the count (G1).
- **§9.** The generator lemma (G2).
- **§10.** (a) (G3), (b) (G4), (c) (G5).
- **§11.** (a), (b) given Part I §3 (G1); (c) given Part I §3, with A(d, n) written out; (d) the absorption of l^(l+1).
- **§12.** Cnt(d, C, ε); (a) the index lemma; (b) the three deductions; (c) the torsion reduction (G6).
- **§13.** The ten statements, given Part I §3, with the Checks.

Boundaries:

- *Imported, not restated:*
  - all of Part I: §§1–6, its conventions, and its imports C1–C5;
  - NumberFieldArithmetic §6.4 (and optionally §1.4);
  - the library carriers of C6 and C7.
- *Not owned here:*
  - the proof of Part I §3 (T3 there);
  - the comparison with the tree (Part III);
  - Serre's bound (ExplicitNumberFields §0.7);
  - the development's further statements on derivative minors, which no route uses (the filed "Not in this roadmap" list: a lower bound for their heights, the velocity of a coordinate along a tangent vector, short derivations);
  - the reduction from a Galois group to the index condition, which is Part III §14(f).

## Final targets

Constants: t = 2d + 4, g_d = t^(4(d+2)), G_d = 2^(2·g_d). Unless a file is named, locators are in the source repository, under src/ except Statements.lean.

### F7. Derivative minors and the velocity of a root (§7; C1, C5)

**(a) Definitions.** Let k ⊆ F be number fields, x ∈ F with minimal polynomial μ = Σ μ_i X^i over k, and 𝒟 ⊆ ℤ[a_0, …, a_d] finite with every a_i ∈ 𝒟.

- The derivative minors are z_s = s(μ_0, …, μ_d) ∈ k, for s ∈ 𝒟.
- The arithmetic derivation along u ∈ k^𝒟 is δ(x, u) = −(d!)²·(Σ_(i≤d) u_(a_i)·x^i)/μ′(x).

**(b) Existence.** There is a set 𝒟_d with the predicate of C1, such that for all number fields k ⊆ F with [F:k] ≤ d, every place w of F over q of k, every real r and every c ∈ k with |c|_q ≤ e^(step_w)·r, there is c′ ∈ F such that:

- |c′|_w ≤ e^(arch_w·G_d)·|c|_q;
- for every x ∈ F and every u ∈ T_(g_d)(z) with |u_s/z_s − c·ord_q(z_s)|_q ≤ r for all s, the set {(x − j) + ε·δ(x, u)} is slow for (w, c′, e^(arch_w·G_d)·r), for j ∈ {0, 1}.

**(c)** Let k, F, w, q be as in (b), x ∈ F, j ∈ {0, 1}, u ∈ T_(g_d)(z) and δ = δ(x, u).

- (i) If r ≥ 0 and |u_s/z_s|_q ≤ r for all s, then |δ/(x − j)|_w ≤ e^(arch_w·G_d)·r when x ≠ j, and δ = 0 when x = j.
- (ii) Let w be a prime, and let c ∈ k and r satisfy |c|_q ≤ e^(step_w)·r and |u_s/z_s − c·ord_q(z_s)|_q ≤ r for all s. If |x − j|_w ≤ 1, then |δ|_w ≤ r.

**(d)** For any number fields k ⊆ F, δ(x, u) = 0 with u ∈ T_(g_d)(z) forces u = 0.

**(e)** If [F:k] ≤ d, g ≥ g_d and h(x) ≤ H with H ≥ 1, then h(z_s) ≤ g·(2d+1)·H.

Locators, New/Vojta/RootVelocity/Main.lean:

- `Abc.Relative.derivativeMinorBound` (g_d), `Abc.Relative.velocityLoss` (G_d);
- `Abc.Relative.genericDerivativeMinors`, `Abc.Relative.card_genericDerivativeMinors_le`, `Abc.Relative.polySizeLE_genericDerivativeMinors`;
- `Abc.Relative.derivativeMinor`, `Abc.Relative.absLogHeight₁_derivativeMinor_le` ((e));
- `Vojta.arithmeticDerivation`, `Vojta.exists_isSlow_arithmeticDerivation` ((b)), `Vojta.abs_arithmeticDerivation_le` ((c)(i)), `Vojta.eq_zero_of_arithmeticDerivation_eq_zero` ((d)).

Route notions and lemmas, New/Vojta/TangentLifting/:

- Defs.lean: `Vojta.TangentLift.withLogDeriv` ([a]), `Vojta.TangentLift.IsSlow`, `Vojta.TangentLift.isSlow_singleton_iff` ((S3));
- MovingSpaces.lean: `Vojta.TangentLift.HasSlowEvaluation`, `Vojta.TangentLift.IsSlow.exists_isSlow_vecMul` ((L1)), `Vojta.TangentLift.exists_dual_isSlow` ((L2));
- SlowFamilies.lean: `Vojta.TangentLift.exists_isSlow` ((L4));
- ScalingFactors.lean: `Vojta.TangentLift.exists_hasSlowEvaluation_of_card` ((L5));
- OneVariable.lean: `Vojta.TangentLift.isSlow_of_newtonStep_le` and `Vojta.TangentLift.exists_forall_isSlow` ((L6)).

Further route files:

- Lib/Elimination/Arithmetic/FewCombinations.lean, `Size.exists_sums_forall_abs_le` ((L3));
- Lib/Valuation/Polynomial/TaylorRelation.lean ((L6));
- New/Vojta/RootVelocity/ShortOverSubfield.lean and Lib/NumberField/Order.lean (m and c′).

Status: (a) definitions; (b)–(e) T1; the routes of (c) and (d) are the development's.

This triage checked against the development's definitions:

- the unfolding of "slow" in (b) (`IsSlow`, `withLogDeriv`);
- the definition of a slow evaluation;
- (d), (e) and the route of (e).

The routes of (L1)–(L6) were read in outline, not line by line. The design re-derives them.

### F8. The point of derivative minors (§8; G1, C1)

For d, m ∈ ℕ and an algebraic number α, P_m(α) ∈ ℚ^({∗} ⊔ 𝒟_d) has m at ∗ and the derivative minors of α over ℚ elsewhere.

A relative minimum of K is a nonzero algebraic integer α such that every algebraic integer β ∈ K with w(β) < w(α) at every infinite place is 0.

- **(a)** Let K be of degree ≤ d and unramified outside a squarefree m, α ∈ 𝓞_K, z = P_m(α), and u with u_∗ = 0, (u_s) ∈ T_(g_d)((z_s)) and u/z ∈ Λ_z. Then δ(α, (u_s)) is an algebraic integer.
- **(b)** With K and m as in (a), α a relative minimum, R₀ > G_d, H ≥ log m and H ≥ G_d·(2d+1)·(h(α) + 1): P_m(α) ∈ R(R₀, {m}, (R₀)_l, H).
- **(c)** Given Part I §3: let σ be a growth scale with G_d < σ(s), and H ≥ 0. Then at most T₄(σ(s+27))·e^(H/σ(s)) numbers α ∈ Q̄ of degree ≤ d have P_m(α) ∈ R(σ(s), {m}, (σ(s))_l, H).

Locators:

- New/Corollaries/FieldCount/RelativeMinimum.lean: `FieldCount.derivativeMinorPoint`, `FieldCount.isIntegral_arithmeticDerivation`, `FieldCount.derivativeMinorPoint_mem_rigidPoints`;
- New/Corollaries/FieldCount/UnramifiedOutside.lean: `FieldCount.cardLE_setOf_derivativeMinorPoint_mem_rigidPoints`;
- Lib/NumberField/House/SmallGenerator.lean: `NumberField.IsRelativeMinimum`.

Status: (a), (b) T1; (c) T1 given Part I §3.

### F9. A relative minimum that generates (§9; G2)

The statement of G2. Its corollary is the filed one: if i ∈ K with i² = −1, then K = ℚ(i, α) for a relative minimum α with h(α) ≤ 8·(1 + log n) + log|disc K|/n + 1.

- Locators: Lib/NumberField/House/SmallGenerator.lean, `NumberField.adjoin_pair_eq_top` and `NumberField.exists_isRelativeMinimum`. The development uses its own Minkowski form, Lib/NumberField/Approximation/Covering.lean; this roadmap's route uses Mathlib's.
- Status: T1; the route is this roadmap's.

### F10. Discriminants, Kummer extensions, subfields (§10; G3–G5, C6, C7)

- **(a)** G3. Corollary as filed: for K of degree n unramified outside m ≥ 1:
  - log|disc K|/n ≤ Σ_(p|m) log p + 6n;
  - 8·(1 + log n) + log|disc K|/n ≤ log m + 14n;
  - |disc K| ≤ (m·3^(6n))^n.
- **(b)** G4. Corollary as filed: if K is unramified outside N ≥ 1, θ^l = z ∈ K and l | ord_v(z) at every prime v with residue characteristic not dividing N, then K(θ) has degree ≤ l·[K:ℚ] and is unramified outside l·N.
- **(c)** G5. Corollary as filed: an embedded field L has at most 2^([L:ℚ]) subfields.

Locators:

- Lib/NumberField/Discriminant/Bounds.lean: `NumberField.IsUnramifiedOutside`, `NumberField.IsUnramifiedOutside.log_rootDiscr_le`, `NumberField.IsUnramifiedOutside.logDegreeRootDiscr_le`, `NumberField.IsUnramifiedOutside.natAbs_discr_le`;
- Lib/NumberField/Discriminant/Different.lean (the development's different bound);
- Lib/NumberField/Ideal/Kummer.lean: `NumberField.IsUnramifiedOutside.adjoin_of_pow_eq`, `IntermediateField.finrank_adjoin_le_of_pow_eq`, `IntermediateField.cardLE_Iic`.

Status: T1. The routes of (a) and (b) are this roadmap's: (a) from NumberFieldArithmetic §6.4 and Mathlib's Chebyshev bound, (b) from Mathlib's different. (c) is the development's.

### F11. Fields unramified outside m (§11; G1, G7)

- **(a)** Given Part I §3: for a growth scale σ, i ∈ Q̄ with i² = −1, G_d ≤ σ(s) and m ≥ 2: at most T₄(σ(s+37))·m^(1/σ(s)) embedded fields of degree ≤ d contain i and are unramified outside m.
- **(b)** Given Part I §3: for a growth scale σ with G_(2d) ≤ σ(s) and m ≥ 1: #U(d, m) ≤ T₄(σ(s+38))·m^(1/σ(s)).
- **(c)** Given Part I §3: for n, m ≥ 1, #U(d, m) ≤ A(d, n)·m^(1/n), with A(d, n) = T₄((n+1)^(2^((d+40)²))).
- **(d)** For n ≥ 1 and l ≤ e: l^(l+1)·A(e, n) ≤ A(e + 1, n). Hence l^(l+1)·A(d·l, n) ≤ B(d, l, n) for d ≥ 1.

Locators, New/Corollaries/FieldCount/UnramifiedOutside.lean: `FieldCount.cardLE_unramifiedOutside_containing`, `FieldCount.cardLE_unramifiedOutside`, `FieldCount.cardLE_unramifiedOutside_explicit`, `FieldCount.exists_cardLE_unramifiedOutside`, `FieldCount.pow_mul_tower_le`. Scales: Lib/Growth/Scale.lean.

Status: (a)–(c) T1 given Part I §3; (d) T1.

This triage checked the numerics of (c):

- (d+1)(d+79) + 39² = (d+40)²;
- G_(2d) ≤ 2^(2^((d+1)(d+79))) ≤ X ≤ σ_X(0);
- σ_X(38) ≤ X^(2^(39²)).

### F12. The deductions (§12; G6)

Cnt(d, C, ε) means: for every m ≥ 1, #U(d, m) ≤ C·m^ε.

- **(a)** If a ≥ 1 and K satisfies Ind(a), then K is unramified outside the largest r with r^a | disc K (Mathlib's `Nat.floorRoot`). The key claim is that for p | disc K some σ ∈ Gal has ind(K, σ) ≠ 0 and p^(ind(K, σ)) | disc K.
- **(b)** Given Cnt(d, C, ε), each of these finite sets T of embedded fields of degree ≤ d has the stated bound:
  - all discriminant primes dividing m: #T ≤ C·m^ε;
  - abs(disc K) = D: #T ≤ C·D^ε;
  - for ε ≥ 0, a ≥ 1, X ≥ 1: abs(disc K) ≤ X and Ind(a): #T ≤ C·X^(1/a + ε).
- **(c)** G6. Corollary as filed: Cnt(d·l, C, ε) and [K:ℚ] ≤ d give #Cl(K)[l] ≤ l^l·l^ε·C·|disc K|^ε.

Locators:

- Lib/NumberField/Discriminant/FieldCounts.lean: `NumberField.unramifiedOutside`, `NumberField.isUnramifiedOutside_floorRoot`, `NumberField.card_le_of_prime_dvd_discr`, `NumberField.card_le_of_natAbs_discr_eq`, `NumberField.card_le_of_discr_le_of_index`, `NumberField.card_le_of_discr_le`, `NumberField.card_classGroup_torsion_le`, `NumberField.card_classGroup_torsion_le_rpow`;
- Lib/NumberField/Discriminant/Index.lean: `NumberField.pow_sum_cycleType_sub_one_dvd_discr`;
- Lib/NumberField/Galois/Inertia.lean;
- Lib/Group/PermutationIndex.lean.

Status: T1. The route of (a) is this roadmap's; (b) and (c) are the development's.

### F13. The ten statements (§13) — the headlines

Every count is of embedded fields: the set is finite with at most that many elements, read as finite subsets T, as in Part I's conventions. All ten are given Part I §3.

- **(a)** For n, m ≥ 1: at most A(d, n)·m^(1/n) fields of degree ≤ d have all discriminant primes dividing m.
- **(b)** For n, D ≥ 1: at most A(d, n)·D^(1/n) have abs(disc K) = D.
- **(c)** For n ≥ 1 and real X ≥ 1: at most A(d, n)·X^(1+1/n) have abs(disc K) ≤ X.
- **(d)** For a, n ≥ 1 and X ≥ 1: at most A(d, n)·X^(1/a+1/n) have abs(disc K) ≤ X and satisfy Ind(a).
- **(e)** For l, n ≥ 1 and every number field K with [K:ℚ] ≤ d: #Cl(K)[l] ≤ B(d, l, n)·|disc K|^(1/n), with B(d, l, n) = T₄((n+1)^(2^((d·l+41)²))).
- **(a′)–(e′)** For every ε > 0 (and a ≥ 1, l ≥ 1) there is C, chosen after d, ε, a, l and before m, D, X, K, with the bounds C·m^ε, C·D^ε, C·X^(1+ε), C·X^(1/a+ε), C·|disc K|^ε. In (d′), C does not depend on a.

Locators:

- Statements.lean, namespace `Statements`, the ten propositions:
  - `classGroup_torsion_le` and `classGroup_torsion_le_explicit`;
  - `card_numberFields_discr_le` and `card_numberFields_discr_le_explicit`;
  - `malle_upper_bound` and `malle_upper_bound_explicit`;
  - `card_numberFields_discr_eq` and `card_numberFields_discr_eq_explicit`;
  - `card_numberFields_unramified_outside` and `card_numberFields_unramified_outside_explicit`.
- Theorems/NumberFields.lean: the theorems of the same names, namespace `Theorems`.

These are the forms (e′), (e), (c′), (c), (d′), (d), (b′), (b), (a′), (a).

This triage compared the ten filed statements with the development's propositions term by term: quantifiers, the finite-set reading, the tower and exponent shapes. They agree.

Status: T1 given Part I §3 (T3).

## Suppliers

| Roadmap / library | Where | Merge order | Used for |
|---|---|---|---|
| EffectiveCountsOfNumberFieldsAndClassGroupTorsion (Part I, the base) | open target #39220; design job #39503 | not placed | §§1, 2(a)–(c), 2(e), 2(g), 2(h)(iii)–(v), 3 (as the hypothesis), 6(c); conventions; its imports (ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1, ArithmeticGaloisDuality R02.3.1, Tau Ceti heights and towers) |
| NumberFieldArithmetic | Completed | — | §6.4, v_P(𝔇) ≤ e − 1 + v_P(e) for L/K (§10(a), G3); optionally §1.4 (§12(a), C7) |
| ExplicitNumberFields | main | 306 | §0.7, Serre's bound: related owner, cited and not restated (C6) |
| ArithmeticStatisticsPartV | main | 64 | §3.3, count of quadratic fields (Checks of §13) |
| ImaginaryQuadraticClassNumber | main | not placed | §1.3, forms and ideal classes; §2.3, h(D) ≤ √(abs D)·(1 + log abs D)/π (Checks of §13) |

- Part I is the base. Every other supplier is on main or completed.
- None of these suppliers cites this roadmap, so there is no cycle.
- The design must wait for Part I's design (#39503) to fix Part I's names and anchors. The numbering is already fixed.

Library carriers:

- **Mathlib.**
  - Dual numbers: `DualNumber`, `TrivSqZeroExt.fst`, `TrivSqZeroExt.snd`.
  - Linear algebra and polynomials: `Matrix.adjugate`, `Matrix.cramer_eq_adjugate_mulVec`, `Polynomial.taylor`, `minpoly`, `Polynomial.Separable`, `MvPolynomial`.
  - Places and ramification: `NumberField.InfinitePlace.sum_mult_eq`, `Ideal.sum_ramification_inertia_eq_finrank`.
  - The different: `differentIdeal`, `aeval_derivative_mem_differentIdeal`, `dvd_differentIdeal_iff`, `pow_sub_one_dvd_differentIdeal`, `NumberField.absNorm_differentIdeal`.
  - Inertia and Frobenius: `Ideal.card_inertia_eq_ramificationIdxIn`, `IsArithFrobAt.exists_of_isInvariant`.
  - Chebyshev: `Chebyshev.psi_eq_log_lcmUpto`, `Chebyshev.psi_le_const_mul_self`.
  - Geometry of numbers: `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`, `NumberField.mixedEmbedding.minkowskiBound`, `NumberField.Embeddings.finite_of_norm_le`, `Field.primitive_element_iff_algHom_eq_of_eval`.
  - Heights: `NumberField.logHeight₁_eq`, `NumberField.absLogHeight₁`, `Height.logHeight`.
  - Discriminants: `NumberField.rootDiscr`, `NumberField.abs_discr_gt_two`.
  - Roots: `Nat.floorRoot`, `Nat.pow_dvd_iff_dvd_floorRoot`.
  - Class groups: `ClassGroup`.
- **Tau Ceti.**
  - Discriminant towers: `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal` (Discriminant/Tower.lean).
  - Hermite: `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`.
  - Local Kummer: `TauCeti.IsDiscreteValuationRing.isUnramifiedWRT_adjoin_of_pow_eq_of_isUnit`.
  - Related, not restated (C6): `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`, `TauCeti.NumberField.rootDiscr_mem_Icc_of_natCast_mem_differentIdeal`.
  - Part I's Tau Ceti carriers: heights and `Nat.tower`.

## Consumers

- **EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII** (#39222). Its §14 compares:
  - §13(a)–(e) and (a′)–(e′), in items (b)–(g);
  - the middle statements of §§9–10, in item (h): §10(a) against ExplicitNumberFields §0.7 and ThetaChainsOnDefiniteUnitaryGroups §2.6;
  - §13(d) against ArithmeticStatisticsPartV §3.9 (MalleWeak), in item (f).
- **ArithmeticStatisticsPartV §3.9** (why only). §13(d), given Part I §3, gives the upper clause of MalleWeak(ℚ, G) for every transitive G ≠ 1 with an explicit constant. Part III §14(f) writes the implication.
- A future roadmap that proves Part I §3 would turn §§8(c), 11(a)–(c) and 13 into unconditional T1. §§7, 9, 10 and 12 stand on their own, and the explicit discriminant and Kummer lemmas of §10 are reusable by any roadmap on restricted ramification.

## Sources

**LSABC26**, the only source. It is the same work and key as Part I's manifest: GitHub repository lsernau/abc-lean at commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, its single commit ("Initial release", 18 December 2026).

- **Licence.** Apache-2.0; NOTICE gives the copyright as Anthropic, PBC.
- **Licence class: author-page.** The repository belongs to Luke Sernau, whom the README names as an author of the rewriting.
- **Use.** The work is machine-written and unrefereed. It is cited for definitions, statements and proof routes only.
- **What was read.**
  - All 45 files the filed text names for §§7–13 were read through the sources service, under scratch keys of this one work.
  - 16 of them had been read for Part I. 29 were fetched here.
  - New/Corollaries/FieldCount/UnramifiedOutside.lean is refused raw as "not a document". It was read from its GitHub blob page.
  - No file contains sorry or an axiom.
  - The statements restated above agree with the declarations listed under Final targets. The filed line locators are working references only, and C3 drops them.
- **Manifest.** The package manifest holds the one key, with a folder-level locator.

No book or paper is cited, and no text is missing: nothing is requested.

- The docstrings attribute the ten statements to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle. These attributions are for Part III's comparison.
- The tree's statements that §13's Checks use are on main (ArithmeticStatisticsPartV §3.3; ImaginaryQuadraticClassNumber §§1.3, 2.3).

## Risks

- **Everything final rests on Part I §3 (T3).** The ten statements are long-standing open problems in the literature: the ℓ-torsion conjecture, the discriminant-multiplicity conjecture, the Malle upper bound, and N_d(X) ≪ X^(1+ε). The tree may state them only given Part I §3. Every "Given Part I §3" and every Status line must stay exact (C4).
- **The base is not designed yet.** Part I's design (#39503) is available, not done. This design cites Part I by the filed numbering, which Part I's triage froze, and by Part I's names once its package exists. If Part I's design renames a notion (C7 of Part I: e, the index, "rigid"), this design follows it.
- **Suggested.lean carriers.** The headlines need Part I's carriers:
  - embedded fields;
  - U(d, m), Ind(a) and A(d, n), B(d, l, n);
  - §3 as a `Prop`, with places, sizes, relation tangent spaces, the log tangent norm and short families.

  None of these is in either library. Suggested.lean must copy them verbatim from Part I's Suggested.lean, or keep only headlines that need fewer of them. §13's ten headlines need §3's `Prop` and the counting notions. The rigid-point notions are needed only for §8. That is heavy, and the design should state the minimum.
- **The chosen 𝒟_d (C1).** If the predicate is worded differently from the development's choice, §8's rigidity must still go through. The predicate must include every property §§7(c)–(e) and 8 use: membership of the a_i, the size t^6, the bound on #𝒟, and the property of (b).
- **Length of §7's route.** (L1)–(L6) are long explicit arguments: determinants over dual numbers, the few-sums lemma (L3), and the Taylor-relation determinant (L6). They are T1 claims. The design must re-derive each step, in particular the numerical inequalities of (L3)(i), (L5) and the choice b = t^5, rather than copy them.
- **Source quality.** The development is machine-written, with machine-made names, junk values (ord 0 = 0, quotients 0 where z_s = 0, log 0 = 0), and constants that are towers of height 4. The README must state each convention, and no statement may depend on a junk value except as the conventions say.
- **Names.** "Relative minimum" (Voronoi's sense) collides with relative minimal models and polynomials. "Derivative minor" and "velocity" are the development's coinages. "Slow" collides with "short" of Part I. The design defines each at first use (C2).
