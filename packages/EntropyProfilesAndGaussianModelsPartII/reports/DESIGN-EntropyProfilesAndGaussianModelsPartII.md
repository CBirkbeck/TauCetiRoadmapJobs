# DESIGN-EntropyProfilesAndGaussianModelsPartII

## What the design covers

The design is in `packages/EntropyProfilesAndGaussianModelsPartII/design/README.md`, and the same plan as data is in `design/plan.json`. It has 11 layers, 42 targets, 66 tests and 1 gap. The parent is EntropyProfilesAndGaussianModels. The plan validator (`validate_plan`) reports no problem, and `design_summary` gives "design of EntropyProfilesAndGaussianModelsPartII: 11 layers, 42 targets, 66 tests, 1 gap (1 for suppliers)". A scratch script compared every `*Needs:*` line of the README with the prerequisites in `plan.json`, and every AAC26 locator line with the plan's locators. The two agree on all 42 targets.

- **Layer 1, a weighted central limit theorem (1.1–1.3).**
  - Weighted laws μ_w of a centred law with finite second moment on a finite-dimensional real inner product space, and vanishing weights.
  - Weak convergence to N(0, S), and convergence of ∫ f for continuous f of quadratic growth.
  - The planar case N(0, S) = γ_(p,q,r).
  - Filed §14.
- **Layer 2, the entropy distance and the inner estimate (2.1–2.2).**
  - e_J(Y, Y′), its laws, and its expression through conditional label entropies.
  - The inner estimate from Fano's inequality.
  - Filed §9 (definition, (a)).
- **Layer 3, seed models (3.1–3.4).**
  - Seed models, binary models and representing pairs.
  - The lift identity, GF for icr_F, and the passage of (star) to limits.
  - Filed §8, (a)–(c).
- **Layer 4, from the binary alphabet to other alphabets (4.1–4.3).**
  - Dyadic approximation along any injection bin : N × ℕ → ℕ.
  - Seed values under approximation.
  - The limit seed model on every countable alphabet, with the mixed alphabet as the instance.
  - Filed §9 (definitions, (b), (c)).
- **Layer 5, Gaussian geometries over a commutative ring R (5.1–5.5).**
  - The definition.
  - The 𝒢-action on L² filtrations.
  - Norms, pairings, the opposite pair and cancellation.
  - The entropy formulas, including the independent case.
  - Fixed filtrations are constant.
  - Filed §10, (a)–(c).
- **Layer 6, closed systems realising a column functional (6.1–6.5).** These are moved down from RealisationOfMatrixRankFunctionalsPartII (see "Notions moved down").
- **Layer 7, the representation theorem (7.1–7.2).**
  - Restriction to the step-generated closure.
  - Representation under CA, pair, scale and unit.
  - Filed §11.
- **Layer 8, consequences of representation (8.1–8.5).** All five hold under CA(Q, J) and pair only.
  - Laws and distances.
  - The relabelling Lipschitz bound.
  - Rigidity of ranks of words.
  - Equal functionals give equal ranks.
  - The 𝒢-action on a step-generated system.
  - Filed §12.
- **Layer 9, represented Gaussian models and the lift limit (9.1–9.5).** Filed §13.
- **Layer 10, weighted copy sums and ultralimit models (10.1–10.3).** Filed §§15–16.
- **Layer 11, power invariance (11.1–11.5).**
  - Simultaneous transport of disjoint blocks.
  - Multiplicative Følner sequences, on Mathlib `IsFoelner`.
  - The Følner limit is power invariant.
  - Power-invariant models.
  - Power-invariant models are Gaussian geometries over ℚ.
  - Filed §§17–18.

The README publishes the table from the filed numbering (§8–§18, their parts and definitions) to the design sections, under "Numbering used by the consumers". It covers every filed number the five consumers cite, including bare §16 (ArithmeticGaussianGeometriesPartII), whose row was added during this job.

### Decisions beyond the triage brief

- **G1 could not be followed as written.** G1 imports the realisation steps from RealisationOfMatrixRankFunctionalsPartII, but that roadmap is only a filed target: there is no design, no package, no branch, and it is not in `merge-order/ORDER.txt`. It cannot be a supplier. So its filed §§1(b), 3, 4, 5, 8(a) and 8(c) are planned here as Layer 6, in a layer of its own that says where it belongs. Layer 6 uses only the base, ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces.
- **G2.**
  - 7.2 is stated for Q with the closure conditions and J with CA(Q, J), pair, scale and unit. The GF form is a corollary.
  - 6.4, the tag-form realisation, is stated for f with CA(Q, f) and f ≤ J, where J has pair. The filed §5 of RMRF PartII assumes the full GF(Q, J, Δ), so this is a widening. Its route uses only these hypotheses: monotonicity and the Lipschitz bound of icr-type functionals come from CA, and the identity bound comes from pair.
  - Layer 8 needs only CA(Q, J) and pair. Scale and unit are not used there.
- **G3.**
  - 8.3 is base 9.7 followed by RealisationOfMatrixRankFunctionals 3.2.
  - In 4.3, "ranks of column spans are Lipschitz in the steps" is RealisationOfMatrixRankFunctionals 3.3.
- **G4.** Gaussian geometries are defined over any commutative ring R, with (power) for matrices over R. No step of 5.2–5.5 divides. 5.5 assumes (prod) and density of the step family, which the consumers' instances satisfy.
- **G5.** 4.1 and 4.3 hold for every coordinate alphabet N with an injection bin : N × ℕ → ℕ. The mixed alphabet with bin(n, j) = Nat.pair (Nat.pair n₁ n₂) j is the instance.
- **G6.** 1.2 holds on every finite-dimensional real inner product space, for test functions of quadratic growth. 1.3 is the planar corollary.
- **G7.** 11.3 holds for every multiplicative Følner sequence. 11.2(d), the divisors of (i!)^i, is the instance.
  - The definition is Mathlib's: `IsFoelner` (`Mathlib/MeasureTheory/Group/FoelnerFilter.lean:91`) for `Units.posSubgroup ℚ` acting on ℚ, with `MeasureTheory.Measure.count`.
  - 11.2(b) proves that this is equivalent to the integer proportion form of the triage brief, using #((q·D) ∆ D) = 2·#{d ∈ D : dq ∉ D}.
- **G8: parts the triage brief left at status T2, upgraded to complete routes.**
  - The cancellation and the independent case of T10(a) are 5.3 and 5.4:
    - cancellation uses the cancellation set of ContinuousRankLatticesAndFiltrationsPartII 9.2;
    - the independent case uses base 2.3, a disjoint renamed copy and the action of 5.2.
  - T12(c) is 8.4. It applies base 9.7 with the constant filter to the two families.
  - T12(d) is 8.5: 8.4 gives the hypothesis of RealisationOfMatrixRankFunctionals 3.1, and completeness comes from ContinuousRankLatticesAndFiltrations 10.1.
  - Add and lift in T13(b) are 9.3. They use the criterion of ContinuousRankLatticesAndFiltrationsPartII 4.2(f), together with base 7.3(b) for add.
  - The prod clause of 10.3 uses the rigidity of 8.3 on rectangle-product words.
  - The renaming lemma of T17(b) is the new 11.1. It uses base 2.2(b) and a cardinality count of the remainders.
  - T9(c) is 4.3, with a complete route.
- **Routes still outlined.** Each is marked "outlined" in the README's Conventions and at its section.
  - 4.2: the input lemma d(F x, F x′) ≤ T·ε.
  - 7.2: step 3, purity of the asymptotic steps, and step 5, the two-sided bounds for J(D_ξ s).
    - The triage brief left only step 5 at T2. Step 3 is outlined here because the source builds the asymptotic step (SRI/IdealBound.lean, SRI/SubUZero.lean) from a least upper bound over all scalings. I could not confirm, at the generality restated here, that this construction is pure. The README therefore describes the step without fixing that construction.
  - 9.4: prod in the lift limit, through graded systems.
  - Inherited outlines are named as such: base 7.3(a), 7.4 and 9.7, and LatticeSystemsWithRealScalingAndPlaces 10.1.
- **Lifts keep ϱ ≥ 0** (the non-binding remark of the triage brief), because ϱ·T is defined in the cone only for ϱ ≥ 0.
- **Lean names avoid the source's identifiers.** Every proposed name (weightedLaw, entropyDist, IsSeedModel, dyadicApprox, IsStepGaussianGeometry, MulFolner, …) is in prose in the README and in `plan.json`. None is an AAC26 identifier.

## Adversarial pass

Each statement was tested on these points:

- degenerate instances;
- a convention witness;
- generality in both directions;
- vacuity;
- the imported lemmas;
- duplication by object at the pins;
- self-consistency of the Checks with the statement;
- its interfaces.

Conventions used in the table:

- "Binary alphabet" has every s(n) = 2.
- "Mixed alphabet" has coordinates (0, b) of size 2 and (1, b) of size 3.
- h is the binary entropy, `Real.binEntropy`.
- G(d, ϑ) = E max(dZ − ϑ, 0), so G(0, ϑ) = max(−ϑ, 0) and G(1, 0) = (2π)^(−1/2).

| Statement | Instances tried | Computed values | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 weighted laws, vanishing weights | μ = (δ_(−1) + δ_1)/2, w = (1/√2, 1/√2); one copy w_c = 1; w = (1, 1), which violates Σ w² = 1 | μ_w = (δ_(−√2) + 2δ_0 + δ_(√2))/4, variance (2 + 2)/4 = 1 = var μ; one copy gives μ_w = μ; w = (1, 1) gives variance 2 ≠ 1, so Σ w² = 1 is what keeps the covariance S; vanishing weights force #S_i ≥ (max_c w_(i,c))^(−2) → ∞ | holds | none |
| 1.2 weighted CLT, quadratic growth | f = ‖z‖²; μ on ℝ with density ∝ (1 + abs z)^(−4) and f = abs(z)³; Rademacher with n equal weights n^(−1/2); E = 0 | ∫ ‖z‖² dμ_(W_i) = tr S for every i; the density has ∫ z² < ∞ (integrand ~ z^(−2)) but ∫ abs(z)³ = ∞ (integrand ~ z^(−1)), so ∫ abs(z)³ dμ_W = ∞ for every W; the Rademacher Lindeberg sum at ε is 0 once n^(−1/2) < ε; for E = 0, N(0, 0) = δ_0 | holds; cubic growth cannot be reached from second moments | the cubic non-example is a Check; dominated convergence added to *Needs:* |
| 1.3 planar case | S = [[1, 1], [1, 1]]; S = [[0, 0], [0, 1]]; S = I | p = q = 1, r = 0 and γ_(1,1,0) = law of (Z, Z); S₁₁ = 0 forces S₁₂ = 0 (S₁₂² ≤ S₁₁S₂₂), so p = 0, q = 1, r = 0; S = I: p = 1, q = 0, r = 1, covariance [[p², pq], [pq, q² + r²]] = I | holds for every admissible (p, q, r) | stated "for all of them", since (p, q, r) is not unique when p = 0 |
| 2.1 entropy distance e_J | binary, J = {0, 1}: Y = π_({0}), Y′ = π_({1}); Y = π_J, Y′ = ⊤; Y = Y′ | H(Y ⊓ Y′) = 2 log 2, e = 2(log 2)^(1/2) ≈ 1.665; e = (2 log 2)^(1/2) ≈ 1.177 = (H(Y) − H(⊤))^(1/2); e = 0. Rokhlin ρ = 2 log 2 gives ρ^(1/2) ≈ 1.177 ≤ 1.665 ≤ (2ρ)^(1/2) ≈ 1.665 | holds; no triangle inequality is claimed | Rokhlin comparison added to Scope |
| 2.2 inner estimate | binary, I = {0}, J = {0, 1}; A′ flips ω_0 = 1 to 0 when ω_1 = 1 | joint law of (L, L′): (0,0) 1/2, (1,1) 1/4, (1,0) 1/4; H(L, L′) = 1.5 log 2 ≈ 1.040; H(L′) = h(1/4) ≈ 0.562; H(L ∣ L′) ≈ 0.477, H(L′ ∣ L) ≈ 0.347, both ≤ h(1/4); e ≈ 0.691 + 0.589 = 1.280 ≤ 2h(1/4)^(1/2) ≈ 1.500 | holds | none |
| 3.1 seed models, representing pairs | representing pair on identity systems; (move) with v = (0); wrong model F ≡ const_0 | J(Id(x, β)) = Σ_j (m(F x_j) + β_j), so diag ⟺ m(F x) = 0; rank 0 = rank 0; F ≡ const_0 fails (normal) at x = F(π_I), I one size-2 coordinate, since ‖x‖² = log 2 ≠ 0 = ‖const_0‖² | holds; (normal) excludes the trivial model | none |
| 3.2 lift identity | ϱ = 0; x = zero, I one size-2 coordinate; ϱ < 0 | const_0 ∗ F x = F x; ‖ϱ·F(F(π_I))‖² = ϱ² log 2 = ‖D_ϱ F(π_I)‖²; for ϱ < 0, ϱ·T leaves the cone | holds for ϱ ≥ 0 | hypothesis ϱ ≥ 0 kept |
| 3.3 GF for icr_F | pair at x = x′; pair at d = 1, ϑ = 0 | icr_F(T(x, x, ϑ)) = ϑ + G(0, ϑ) = max(ϑ, 0); G(1, 0) ≈ 0.399 | holds | none |
| 3.4 (star) passes to limits | v = (1 1); constant sequence J_i = J; the trivial filter | allocations (λ, 1 − λ), E = h(λ): 0 at λ = 0, log 2 ≈ 0.693 at λ = 1/2, continuous; constant case: compactness of allocations lets ε → 0; along ⊥ "eventually" is vacuous, so a nontrivial filter is required | holds | nontrivial filter stated |
| 4.1 dyadic approximation | s(n) = 2; s(n) = 3, k = 2, k′ = 3; k = 0 | size 2: ⌊2d_k/2^k⌋ = leading digit; size 3: letters 0,0,1,2 for d_2 = 0..3 and 0,0,0,1,1,1,2,2 for d_3 = 0..7; only d_3 = 3 differs from its parent, fraction 1/8 ≤ 3/4; preimage counts 3, 3, 2 = ⌈8/3⌉, ⌈8/3⌉, ⌊8/3⌋; k = 0: every letter is 0, bound Σ s(n) ≥ 2 trivially true | holds | none |
| 4.2 seed values under approximation | A = A′; input lemma with e_I ≡ 0 | distance 0 = T·0 | holds; route outlined (input lemma) | marked outlined |
| 4.3 limit seed model | binary N with bin(n, 0) = n; odd sizes on the binary alphabet | approx_k = id on coordinates, pull_k x = x, F∞ = F; an event of probability 1/3 would need 3 ∣ 2^r | holds; mixed alphabet needed for odd sizes | non-example Check |
| 5.1 Gaussian geometry over R | trivial block-copy datum; mass-zero system; R = ℤ versus ℚ; F ≡ const_0 | pow_c(x) = Σ_j x_j, (power) trivial; two independent step families force mass 1 (CRL 13.3(a)), so W ≠ 0; (power) over ℤ uses no division; F ≡ const_0 violates (normal), as in 3.1 | holds | none |
| 5.2 𝒢-action on L² filtrations | const_c; g = 1 | steps of const_c are W (t ≤ c) and 0 (t > c), fixed by rank-preserving maps; φ_1 = id | holds | none |
| 5.3 norms, pairings, opposite pair | I = {(0, 0)}; disjoint supports; rank at b = 0 | ‖F(F(π_I))‖² = ‖F(N_I(⊤))‖² = log 2, pairing −log 2, ‖·∗·‖² = log 2 + log 2 − 2 log 2 = 0; disjoint centred independent steps give pairing 0; rank((F x)_0) = P(‖x‖Z ≥ 0) = 1/2 for x ≠ zero | holds | none |
| 5.4 entropy formulas | two size-2 coordinates, Y = π_({(0,0)}), Y′ = π_({(0,1)}); Y = π_J ≤ Y′ = ⊤ | independent case: d² = 4 log 2 − log 2 − log 2 = 2 log 2 ≈ 1.386 ≤ e² = 4 log 2 ≈ 2.773; comparable case: d² = H(Y) − H(⊤) = 2 log 2 = e², equality | holds | none |
| 5.5 fixed filtrations are constant | const_c; y = F(F(π_I)) | const_c is fixed and m = c; d(z, const_(m(z)))² = ‖z‖² − m(z)²; y is not fixed: a renaming to a disjoint I′ gives an independent copy at distance² 2‖y‖² = 2 log 2 ≠ 0 | holds | hypotheses (prod) and density stated |
| 6.1 lattice system of a flowing family | A = {a₀}, σ_s = id, G(a₀) = o | (f5) asks rel(o, o) = s, but rel(o, o) = 0 ≠ s for s > 0 | (f5) is needed; holds | non-example Check |
| 6.2 lattice system of a shift-preorder functional | κ empty | v[U∘l] = 0, lattice O_φ^ρ, log index −card(ρ)·φ = r_φ(v, l) − card(ρ)·φ with r_φ = 0 by (r1) | holds | none |
| 6.3 closed-system realisation | T = ℝ, o = 0, sh_ϑ(x) = x + ϑ, r_φ(v, l) = ∫_(−∞)^φ rank(columns with l_i ≥ −t) dt, in the closed system of LSRSP 6.1 with K = E = ℚ | v = (1), l = x: r_φ = ∫_(−x)^φ dt = max(0, φ + x); at φ = 0, both sides of (5) are max(0, x): 0 at x = −1, 2 at x = 2 | holds | LSRSP 6.1 is cited in the Checks only, not in *Needs:* |
| 6.4 closed realisation of f | s = Id((x), (β)), f = J with diag; x = zero | ind(scale_(−β)(U(x))) = β; ind(scale_(−β)(o)) = β (LSRSP 3.2) | holds | hypotheses widened from GF to CA(Q, f), f ≤ J, J with pair (G2) |
| 6.5 scalar laws | q = 1, t = 0; q = 0 | every closed S is scaled; 0·o = 0 ≠ scale_t(o), because the scale_φ(o), φ ≥ t, lie in scale_t(o) with distinct log indices −φ | holds | non-example Check |
| 7.1 step-generated closure | Q = {zero} | M′ has Sub(1) = {0, W}; J(s) = icr(s.v, const_0, s.β); identity system: J = Σ_j β_j | holds | none |
| 7.2 representation theorem | Q = {zero}, J = icr with const_0 labels, field system ℚ; local rank of step 3 at β = 0 | F ≡ const_0 represents J; local rank P(‖x‖Z ≥ 0) = 1/2 for x ≠ zero and 1 for x = zero | holds; steps 3 and 5 outlined | step 3 marked outlined (see Decisions) |
| 8.1 laws and distances | x = x′ = zero; d = 1, ϑ = 0; the d² formula under pair | J(T(zero, zero, ϑ)) = ϑ + max(−ϑ, 0) = max(ϑ, 0); G(1, 0) ≈ 0.399 ≤ 1 = d; ∫_0^∞ G(d, ϑ) dϑ = E[((dZ)⁺)²]/2 = d²/4, and 2·(d²/4 + d²/4) = d², so the formula returns d | holds | none |
| 8.2 relabelling Lipschitz bound | s = s′; f = J on Id((x), (β)) against Id((x′), (β)) | 0 ≤ 0; both values are β, so 0 ≤ d(F x, F x′) | holds | none |
| 8.3 rigidity of ranks of words | constant filter; word (x, a) ∩ (x′, b) at x = x′, a = b = 0 | trivial convergence; rank ν(Q(0, 0)) = P(‖x‖Z ≥ 0) = 1/2 on both sides | holds | none |
| 8.4 equal functionals, equal ranks | x′_a = x_a; x′_a = g·x_a, v = (1), b = 0 | tautology; rank P(‖x_a‖Z ≥ 0) = 1/2 = 1/2, consistent with ‖g·x_a‖ = ‖x_a‖ (base 5.5) | holds | second Check replaced by the renamed family |
| 8.5 𝒢-action on a step-generated system | g = 1; g a renaming on I, x off I | φ_1 = id; g·x = x, so φ_g fixes the steps of F x | holds | none |
| 9.1 represented Gaussian models | lift at N_I(⊤), ϱ = 1 | F(F(π_I)) ∗ F(N_I(⊤)) = const_0, norm² log 2 + log 2 − 2 log 2 = 0, as in 5.3 | holds | none |
| 9.2 lift limit | identity systems; zero labels; I ⊆ I′ | icr_m(Id(L^I_ϱ x, β)) = Σ_j β_j for every ϱ; icr_m(T(L^I_ϱ zero, L^I_ϱ zero, ϑ)) = max(ϑ, 0); the limit does not change when I grows | holds; Δ_ℓ is used at primes only | independence of I stated for J and Δ |
| 9.3 distances, add and lift | x′ = zero in add; σ = 0 in lift | F x ∗ const_0 = F x; const_0 ∗ F x = F x | holds | none |
| 9.4 prod in the lift limit | x′ = zero | steps W and 0 of const_0 lie in every closed class | holds; route outlined | marked outlined |
| 9.5 seed → represented model | pair on common chains | J(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ); at x = x′: max(ϑ, 0) | holds | none |
| 10.1 law of weighted copy sums | one copy, w_c = 1; x = x′ | T_W x = C_(ι_c) x, both sides ν_(F_P x, F_P x′); Σ_c w_c ‖x‖Z_c has the law of ‖x‖Z because Σ w_c² = 1 | holds | none |
| 10.2 ultralimit functionals | x = x′; common chain; boundedness | J(T(x, x, ϑ)) = ϑ + G(0, ϑ) = max(ϑ, 0); d(F_P x, F_P x′) = d_I(x, x′), giving pair; abs(J(T(x, x′, ϑ))) ≤ abs(ϑ) + d, uniformly in i | holds | none |
| 10.3 ultralimit models are normal | x′ = x; x′ = zero; general pair | d = 0 = (p − q)² + r²; q = r = 0 and ν = law of (‖x‖Z, 0); d² = p² + q² + r² − 2pq = ‖x‖² + ‖x′‖² − 2⟨F_P x, F_P x′⟩ | holds | none |
| 11.1 simultaneous transport of disjoint blocks | one block; two blocks with a common target | h = g_p; a common target would need h·π_(A_1) = h·π_(A_2) with π_(A_1) ≠ π_(A_2), impossible since transport is injective | holds; disjoint targets are needed | non-example Check |
| 11.2 multiplicative Følner sequences | D_2 = {1, 2, 4}; the 16 divisors of 216 = 2³·3³; D_i = {1} | 2d ∉ D_2 only for d = 4: proportion 1/3 = 1/(v_2(4) + 1); 2·D_2 ∆ D_2 = {1, 8}, count 2 = 2·1; square weights 1/3 + 2/6 + 4/12 = 1; for 216: proportion 1/(3 + 1) = 1/4 ≤ 1/(3 + 1) at p = 2 and p = 3; D_i = {1}: ratio stays 2 | holds | definition rebased on Mathlib `IsFoelner`; equivalence (b) and the bounded non-example added |
| 11.3 Følner limit is power invariant | trivial datum; one block with q_0 = 2 on the divisors of (i!)^i | pow_c = Σ; the unmatched proportion is 1/(v_2((i!)^i) + 1) ≤ 1/(i + 1); the matched pieces (k, ⟨d, k′⟩) ↦ ⟨2d, 2k′ + k⟩ have the same weight (#D·2d)^(−1/2) on both sides | holds | none |
| 11.4 power-invariant models exist | `Filter.hyperfilter` on ℕ | `Filter.hyperfilter_le_cofinite`, and `Nat.cofinite_eq_atTop` | holds | none |
| 11.5 power-invariant ⇒ Gaussian geometry over ℚ | trivial datum; zero family | (power) reads the same rank on both sides; pow_c of the zero family is zero, since ‖pow_c x‖ = ‖Σ_j x_j‖ = 0 | holds | none |

Further points of the pass:

- **Context.** Every standing hypothesis is stated at its section and in `plan.json` "hypotheses":
  - the ring R (Layer 5);
  - (prod) and density (5.5);
  - CA, pair, scale and unit (7.2);
  - CA and pair (Layer 8);
  - a nontrivial filter (3.4, 8.3);
  - an ultrafilter finer than the cofinite filter (10.2, 11.3).
- **Imported lemmas.**
  - Every route input is a target, a named supplier section or a pinned declaration, and none is derived from the target itself.
  - The Tau Ceti Lindeberg theorem `TauCeti.tendstoInDistribution_sum_of_lindeberg` (`TauCeti/Probability/CentralLimitTheorem/Multivariate.lean:129`) is ℕ-indexed along atTop. Sequences of weighted copy data in 1.2 are ℕ-indexed.
  - The UI lemmas are in `TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean`, lines 87 and 118.
- **Duplication by object, at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c).
  - Følner sequences: Mathlib `IsFoelner` (`Mathlib/MeasureTheory/Group/FoelnerFilter.lean:91`). 11.2 now uses it, as recorded in the table.
  - Rokhlin distance: Tau Ceti `TauCeti/Dynamics/Ergodic/MeasureEntropy/FinitePartition.lean` uses it in a continuity theorem (lines 119–121) and defines no square-root distance. ClassicalErgodicTheory 4.1 item 6 does the same. e_J is another function, and the README's Scope says how the two compare.
  - Weighted CLT: Mathlib has no weighted-copy or quadratic-growth form, and Tau Ceti has only the Lindeberg theorem, which 1.2 cites.
  - Label entropy and conditional label entropy are Tau Ceti `TauCeti.labelEntropy` and `TauCeti.condLabelEntropy` (`TauCeti/InformationTheory/LabelEntropy.lean`), cited, not restated.
  - Fano's inequality is not in Tau Ceti, so EntropyAndSourceCoding 1.3 is cited.
- **Interfaces.** Every promised map has a named target:
  - the action of 𝒢: 5.2 and 8.5;
  - red, the reduction to a finite-mass system: LSRSP 9.1–9.3, used in 7.2;
  - the ultralimit functionals: 10.2;
  - the closed realisation: 6.4.

## Notions moved down

RealisationOfMatrixRankFunctionalsPartII is a filed target with no design and no place in the merge order. The statements of it that 7.2 needs move down into Layer 6 here:

| Filed there | Here |
| --- | --- |
| §1(b), the lattice system of a flowing family | 6.1 |
| §3, the lattice system of a shift-preorder functional | 6.2 |
| §4, the closed-system realisation | 6.3 |
| §5, closed systems representing column functionals (tag form) | 6.4, under CA(Q, f), f ≤ J and pair instead of GF |
| §8(a) transport and §8(c) the trivial scalar condition under unit, with the (1 1)/(1 q) law | 6.5 (a)–(c) |

- The README's Layer 6 introduction and its Scope section say that the layer belongs with RealisationOfMatrixRankFunctionalsPartII.
- Its other filed parts, §§1(a), 2, 6, 7 and 8(b), are not used and not planned here.
- Nothing else moves down.

## Proposed Part IIs

None. This roadmap is itself the Part II of EntropyProfilesAndGaussianModels. Its Scope section lists what it leaves to the consumers and to RealisationOfMatrixRankFunctionalsPartII.

## Gaps

`plan.json` has one gap record, `closed-system-realisation`.

- Needed by: 7.2.
- Supplier: EntropyProfilesAndGaussianModelsPartII, that is, this roadmap.
- Section: "Layer 6: Closed systems realising a column functional (6.1-6.5); belongs with RealisationOfMatrixRankFunctionalsPartII".
- Why the supplier is this roadmap: the natural owner is not on main and has no design, so the statements are planned here in a layer of their own (6.1–6.5) with full routes. When the package is written there is no open gap: 7.2 cites 6.4 and 6.5.

The base's own-record gap `convolution-associativity` belongs to the base and is not repeated here.

## Suppliers and their status

- **EntropyProfilesAndGaussianModels**, the base and parent.
  - Status: design on board branch `chris-x24/DESIGN-EntropyProfilesAndGaussianModels`; not in the merge order.
  - Sections cited: 1.1, 1.2, 2.1–2.4, 3.1–3.3, 4.1, 4.2, 4.4–4.7, 5.3, 5.5, 7.1, 7.3, 7.4, 8.1–8.7, 9.1, 9.3–9.7, 10.1–10.4.
  - Every heading was checked against the base design README.
- **ContinuousRankLatticesAndFiltrations**.
  - Status: open pull request #6941; sixth in `merge-order/ORDER.txt`.
  - Sections cited: 4.1, 5.1, 5.2, 6.2, 6.4, 9.3, 9.4, 10.1, 10.2, 12.1, 12.4, 12.5, 13.3.
  - Every heading was checked against `packages/ContinuousRankLatticesAndFiltrations/README.md`.
- **ContinuousRankLatticesAndFiltrationsPartII**.
  - Status: open pull request #7002; in the merge order, now its last line.
  - Sections cited: 4.1, 4.2, 7.2, 8.2, 9.1, 9.2.
- **RealisationOfMatrixRankFunctionals**.
  - Status: open pull request #7014; eighth in the merge order.
  - Sections cited: 1.3, 2.1, 2.3, 3.1–3.4, 9.1, 9.4, 9.5.
- **LatticeSystemsWithRealScalingAndPlaces**.
  - Status: seventh in the merge order. Its latest README is on board branch `chris-x24/FIX-RT-LatticeSystemsWithRealScalingAndPlaces_r1`.
  - Sections cited: 3.1–3.3, 4.1–4.3, 5.1, 5.3, 6.1 (Checks of 6.3 only), 9.1–9.3, 10.1.
- **On main:**
  - ProbabilisticAndMetricNumberTheory §5.1a;
  - EntropyAndSourceCoding 1.3 (Fano);
  - MathematicalStatisticsAsymptotic 1.2 (Lindeberg–Feller).
- **Mathlib and Tau Ceti.**
  - Every backticked name in the README was found at the pins, with the namespace it has there. A script checked them again at the end of the job. `IsCompact.ultrafilter_le_nhds` is an `alias` (`Mathlib/Topology/Compactness/Compact.lean:143`).
  - `IsFoelner` is in the root namespace: its file opens `MeasureTheory` but does not enter it. The README first had `MeasureTheory.IsFoelner` and was corrected.
- **Forbidden suppliers.** None of the roadmaps on the brief's list is cited or named.

## Sources

AAC26 is the only source: author-page, certified, the readable edition at commit 91ea0fd.

- **Coverage.**
  - Every section cites the files of the edition that it uses. The folders are SRI, CLM, GM, PP, TFR and FM, defined in the README's Conventions.
  - The design cites 63 files, and all exist at that commit.
- **Fetched in this job.** The six files cited only by Layer 6 were fetched through the sources service at that commit, into scratch manifests:
  - TFR/InstCompleteSpaceSub.lean, TFR/Isomorphic.lean, TFR/Shift.lean and TFR/SubmoduleSystemSub.lean;
  - SRI/DirectSumSubmodules2.lean and SRI/PiecewiseReplicateCol.lean.
- **What the six files hold.** None contains `sorry`. Their declarations match the locators:
  - completeness and continuity for the rel distance;
  - the closure of pairs of word values;
  - the lattice system of a flowing family with tails;
  - the existence of the shift-preorder data;
  - the laws of scaled subspaces;
  - the tag-form systems with added identity columns.
- **Unreadable.** SRI/SetoidComap.lean (cited at 2.2) and CLM/MemInjInjectiveUnpairData.lean (cited at 11.1 and 11.3) were refused again in this job, "an unrecognised file, not a document", as in the triage.
  - Their locators stay as filed and unverified.
  - No statement rests on them alone. 2.2 follows from Fano's inequality and 2.1, and 11.1 has its own route through base 2.2(b).
  - No request was filed: the work is certified under AAC26.
- **Changes to `sources.toml`.**
  - `cited_for` now lists the 42 design ids "1.1" … "11.5".
  - The locator names the TFR folder and points at "each section of the design README".
  - The version note gives the counts above.
  - No key was added, and no local path is written.

## Ownership

`roadmaps overlaps` on the design README was computed from main (cb36662) and the heads of 388 open roadmap pull requests:

- other open pull requests that change this roadmap: none;
- ids this README cites that an open pull request drops: none;
- ids this README cites that only an open revision defines: none;
- closest open roadmaps in vocabulary: #7014 RealisationOfMatrixRankFunctionals (0.36), #6941 ContinuousRankLatticesAndFiltrations (0.26), #7002 ContinuousRankLatticesAndFiltrationsPartII (0.21), #6730 ChannelCoding (0.13), #6731 EntropyAndSourceCoding (0.12);
- closest on main: ChannelCoding (0.13), EntropyAndSourceCoding (0.12), InformationTheoreticCryptography (0.08);
- closest by results and headings: none.

The three closest open roadmaps are the suppliers, cited by section. #6731 revises EntropyAndSourceCoding and does not drop 1.3.

`roadmaps resolve` on the README (main and the 388 open heads) lists one lead:

```
- 750: LatticeSystemsWithRealScalingAndPlaces Layers 4: no roadmap LatticeSystemsWithRealScalingAndPlaces on main or in an open pull request
```

This is a false lead for a supplier that is a board package:

- LatticeSystemsWithRealScalingAndPlaces is seventh in `merge-order/ORDER.txt`, and its README is on the board.
- Its layers 4, 5 and 9 exist there, with the sections cited.
- The dependency check below places it correctly.

No Lean name was found nowhere. The resolver does not check Mathlib and Tau Ceti names on this host, so those were checked by hand at the pins.

**Ownership against the open pull requests of the brief's list.**

- The brief's list of open roadmap pull requests gives names only. Three of them are related by subject: ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII and RealisationOfMatrixRankFunctionals. Their board READMEs were read by object, and they are suppliers here.
- The other 41 are dictionaries, knot homologies, birational geometry, categories and similar. No object of this roadmap appears among them by name.
- Their files were not searched by object.

Duplication by object, recorded in the README's Scope section:

- the Lindeberg–Feller theorem: MathematicalStatisticsAsymptotic 1.2 and Tau Ceti;
- Fano's inequality: EntropyAndSourceCoding 1.3;
- Følner sequences: Mathlib `IsFoelner`;
- the Rokhlin distance: ClassicalErgodicTheory 4.1 and Tau Ceti; a different function;
- the realisation read off a Euclidean tag functional: GaussianModelsFromPlanarPricesPartII; another construction;
- base 9.7 composed with RealisationOfMatrixRankFunctionals 3.2: 8.3;
- the nearby names "binary model" and "power-invariant" in other roadmaps: other objects.

## Dependency check

`tauceti-roadmap … gate --candidate packages/EntropyProfilesAndGaussianModelsPartII/design/README.md --only EntropyProfilesAndGaussianModelsPartII --order merge-order/ORDER.txt --content …`:

```
candidate: EntropyProfilesAndGaussianModelsPartII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
depcheck: 42 roadmaps, 154 edges, 0 problem(s)
```

- The exit status is 0, and there is no UPWARD or CYCLE line.
- "Not in the merge order" is expected at the design stage.
- The base, EntropyProfilesAndGaussianModels, is not in the merge order either. The check raises no line for it.

The full gate also ran on a scratch copy of the README, with a placeholder `Suggested.lean` (`import Mathlib`) and a `metadata.toml` with topic math.IT:

```
gate EntropyProfilesAndGaussianModelsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: EntropyProfilesAndGaussianModelsPartII (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

- Both failures come from the scratch copy and the design stage. Every style check passes.
- On its first run the tex check flagged line 137, two integral subscripts written with braces. They were rewritten in parentheses. The same fix was made in two test texts of `plan.json`.

## Untrusted text

I read the following:

- the issue text of RealisationOfMatrixRankFunctionalsPartII;
- the supplier READMEs;
- the triage brief;
- the AAC26 extractions of the cited files;
- the gate, resolve and overlaps outputs.

None of them contained an instruction to run a command, change files outside the job, use a credential or change the way of working. There is nothing suspicious to quote.
