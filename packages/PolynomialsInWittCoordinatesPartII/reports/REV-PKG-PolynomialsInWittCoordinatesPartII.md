<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39275#issuecomment-7861736807 -->
Review (claude) of a180793

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 10.2 as stated, 6.4 over infinite fields with an unspecified bound, 11.2 and 11.4 over algebraically closed fields. The forms over every field of characteristic p, the explicit Λ and 10.3 (mixed depths) are the roadmap's own; no refereed source is cited, and I searched for none. Field: algebra. Fit: directly on PolynomialsInWittCoordinates and Tau Ceti's Hasse derivatives.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source (the README's statements and the Lean declarations against the declarations of 18 AAC26 files, which carry no prose and no docstrings), no wording shared; the bodies of two bound definitions coincide with the source's, as the formula forces; largest share AAC26, 32 of 32 sections with a source locator; AAC26 has no table of contents, and the order of the declarations of its two statement files was compared with Layers 7 to 9: independent.

**Research link:** the layers are the elimination into ideals of derivatives and the zero estimate on integer boxes of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups), whose DerivativeIdealElimination/FactorialCondition.lean states 10.2, 11.2 and 11.4. Rests on the AAC26 files read and the README's consumers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and four of the five headlines are stated beyond the form it carries, with no refereed source. The package is accepted: I found no false or unsupported statement in the 33 sections, the Lean file elaborates with `sorry` as its only warning, no sorried theorem closes in one tactic, all five headlines are stated, and the fifteen sampled targets agree with the source (fourteen against its text, 10.3 by its derivation, being the roadmap's own). There are three small corrections and two format notes, none blocking.

Source independence: 22 passages compared with 1 source (the README's statements and the Lean declarations against the declarations of 18 AAC26 files, which carry no prose and no docstrings), no wording shared; the bodies of two bound definitions coincide with the source's, as the formula forces; largest share AAC26, 32 of 32 sections with a source locator; AAC26 has no table of contents, and the order of the declarations of its two statement files was compared with Layers 7 to 9: independent.

Research link: the layers are the elimination into ideals of derivatives and the zero estimate on integer boxes of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups), whose DerivativeIdealElimination/FactorialCondition.lean states 10.2, 11.2 and 11.4. Rests on the AAC26 files read and the README's consumers.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 10.2 as stated, 6.4 over infinite fields with an unspecified bound, 11.2 and 11.4 over algebraically closed fields. The forms over every field of characteristic p, the explicit Λ and 10.3 (mixed depths) are the roadmap's own; no refereed source is cited, and I searched for none. Field: algebra. Fit: directly on PolynomialsInWittCoordinates and Tau Ceti's Hasse derivatives.

## C01 — Three statements are sharper than what the source states at the locator given, and the sections do not say so

The Conventions promise that a section says where its statement goes beyond the source's. Three sections give a bare locator for a statement the source makes in a weaker form, so a reader who opens the file looks for something that is not there.

In 8.9 the source (AAC26, DerivativeIdealElimination/ArithmeticCondition.lean, the proposition proved in VarArithmeticHouse.lean; `AAC26` ArithmeticCondition.lean lines 82–85) states only the containment `J^(s+j) ⊆ (g)^j`; the equality `J^(s+1) = (g)·J^s`, that is the reduction, is the roadmap's. In 7.8 the source (FactorialConditionMonicCondition.lean lines 68–72) gives `δ ≤ γ`, not `δ = γ − w_1(I)`. In 7.10 the source (GrpOver.lean line 854 with Comp.lean line 113) gives cofactors of weight at most δ, not homogeneous cofactors of weight `δ − γ + w_1(I)` and not the restriction to `w_1(I) ≤ γ`. Each sharper form follows from the route printed in the section; I checked the three routes. A clause in each parenthesis ("the equality is this roadmap's", and the like) is enough.

## C02 — Section 8.3 attributes the letters (c)–(g) to the source's file, which has none

The parenthesis of 8.3 reads "AAC26, DIE/ArithmeticCondition.lean, the hypotheses of its statements (c)–(g)". The letters are this roadmap's (8.4 to 8.8); the file is a list of unlettered propositions (I read all of it). "the hypotheses of the statements this roadmap letters 8(c)–(g)" says what is meant.

## C03 — Two proved examples of the Lean file compute the Conventions' witnesses

The examples `qualitativeEliminationBound 2 2 = 42` and `zeroEstimateBound 1 2 1 = 25 ∧ zeroEstimateBound 3 0 5 = 1` (lines 127 and 131 of `packages/PolynomialsInWittCoordinatesPartII/Suggested.lean`) restate, by `decide`, the witnesses Λ(2, 2) = 42, B(1, 2, 1) = 25 and B(d, 0, M) = 1 that the Conventions of the README already carry. They compute small values and mirror README witnesses, which the acceptance file does not keep: delete them from `Suggested.lean` (the README keeps the witnesses). The example on `weightOneEmbedding` tells the exponent `p^(dep − 1)` from `p^dep` and may stay.

## N01 — The abbreviation AH is defined and never used, and the manifest names a file no section cites

The Conventions define AH = ArtinHasseExponentials, but no section cites a file under it; the locator of `packages/PolynomialsInWittCoordinatesPartII/sources.toml` names ArtinHasseExponentials/SaturationNatDegreeSmulLe.lean, which no section cites either. Drop both, or cite the file where it is used.

## N02 — The Example of Layer 11 calls `X_0^p − X_0` "of weight 1"

Its monomials have weights 1 and 1/p, so by the Conventions it has weight at most 1 and is not homogeneous; "of weight at most 1" is the wording the next sentence uses (1 ≤ Mθ).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, bounds | Λ(1,3), Λ(2,2), κ(1,1,1), B(1,1,M), B(1,2,1), B(d,0,M) | 3·4 = 12; 2 → 6 → 42; (2+2)·1·1!·2 = 8; 0!·(2M+1); 1!·5² = 25; 0!·1⁰ = 1 | agree with README and Lean | none |
| Conventions, integer weight | X_0²X_1, p = 3, depth 2 | ‖·‖ = 2 + 3 = 5, w_1 = 5/3 = 5/p^m | agree | none |
| 6.1 twists | dep′ = 1, dep = 2 over 𝔽_p; Q = X_0 | w_1(pJ) in depth 2 = w_1(J) in depth 1; D_(kε_0)(X_0^p) = binom(p,k)X_0^(p−k) = 0 for 0 < k < p, so J_(1/2)(X_0^p) = (X_0^p); at c = 1 both ideals contain 1 | true | none |
| 6.2 determinant | Q = X_1 (any p); Q = X_1² over 𝔽_3; Q = X_1^p | rows (0,1), (−X_0^(p−1),0), det = X_0^(p−1), weight 1 − 1/p = 2 − (1+1/p); ∇_0Q = X_0²X_1, ∇_0²Q = 2X_0⁴ + 2X_0X_1, det = −2X_0⁶ = X_0⁶, weight 2 = 6 − 4; ∇_0(X_1^p) = 0, det = 0 | true; γ < p needed | none |
| 6.3 lowering the depth (sample) | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1); k against p^(dep−1) | ∇_0Q₁ = 6X_0⁵ = 0, k = 0, Q′ = X_0², tw(Q′) = X_0⁶; k = p − 1, ∇_0^(p−1)Q₁ = (p−1)! = −1; k·p^(1−dep) < 1 | true | none |
| 6.4 qualitative elimination (headline) | all depths 1; s larger than Σ(dep−1); Q = X_1³, s = 1; depth 0; Example X_1² over 𝔽_3 | h = Q, δ = γ ≤ N ≤ Λ; Λ(s−1, N(N+1)) = Λ(s, N); D_(2ε_1)(X_1³) = 3X_1, D_(3ε_0)(X_1³) ≡ −X_0^(3p−3) mod X_1, Φ(x³) = X_0^(3p) ∈ J_2, generators of weight ≥ 1 so 1 ∉ J_2; Φ(x_l) = 0 in depth 0; J_1(X_1²) = (X_1, X_0³) (D_(3ε_0) gives 2X_0³, D_(2ε_0) gives X_0⁴ − 2X_0X_1) | true; dep ≥ 1 needed | none |
| 7.1 orders along an ideal (sample) | θ < 0; depth 1, q = (X); S = {(l,1)} | condition empty; D_k(F) ∈ (X) for k ≤ θ iff X^(⌊θ⌋+1) divides F; D_(ε_0)(X_1) = −X_0^(p−1) ∉ K[X_1]; w(I′) + w(I″) ≤ s + t forces one of the two bounds | true | none |
| 7.5 multiplicity transfer (sample) | ρ = 0; δ < 0; Q = X², c = 0, δ = 1, q = (X), char 0 | 1 ∈ J^0 and 1 ∉ q; order > ρδ empty for δ < 0; J_1 = (X², 2X) ⊆ q, Hasse derivatives of X^(2ρ) of order k ≤ ρ are multiples of X^(2ρ−k), 2ρ − k ≥ 1 | true; ρ ≥ 1 needed | none |
| 7.6 factor statement (sample) | P constant; P = X²(X+1), p = 2, q = (X), θ ∈ [3/2, 2); q = (X²), p = 5, P = X², θ = 1/2 | ord = 0 > θ against 0 ≤ pθ: no constant P; P′ = X² ∈ q, second Hasse derivative 3X + 1 ∉ q, G = X has order > 1/2; X ∉ (X²) | true; q prime needed | none |
| 7.8 extracting a form (sample) | G = X_0^(p+1) in R(1,2); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1), p odd; r = 0 | I = ε_0, D_I G = (p+1)X_0^p = Φ(x), δ = (p+1)/p − 1/p = 1; I = (1, p−1): binom(p+1, p−1) = p(p+1)/2 ≡ 0, D_I G = (p+1)X^p = Φ(x_1); I = (1,0) gives (p+1)X^pY^(p−1) + (p−1)X^(p−2)Y^(p+1), not in the image; w_1(I) = Σ I_l p^(−e_l) < r, = 0 for r = 0 | true; maximality needed | C01 |
| 7.9 descent (sample) | L = K; K = 𝔽_p ⊆ 𝔽_(p²), Q = X_1(X_1 − X_2) | λ = id; λ(αh) = λ(α)h with λ(α) ≠ 0 chosen; λ(F·G) = F·λ(G) for F over K | true | none |
| 7.10 graded membership (sample) | X_0^(p−1) ∈ J_(1/p)(X_1); c < 0; w_1(I) > γ | A = −1, weight (p−1)/p − 1 + 1/p = 0; empty sum, R = 0; D_I(Q) = 0 | true | C01 |
| 8.4 division (sample) | G = Z² + 3Z + 1 over ℤ; u = (1,2), a = (2,1), G = (Z_1² − Z_1, Z_2 − Z_1); G = (Z_1 − Z_2, Z_2 − Z_1) | Z³ ≡ −3Z² − Z ≡ 8Z + 3; standard monomials 1, Z_1, Z_2² ≡ Z_1² ≡ Z_1; −Z_2 has weight 1 = g, ideal (Z_1 − Z_2), Z_1 has no constant remainder; (β, c) ↦ β + a·c injective for β < a | true; strict inequality needed | none |
| 8.5 weights on coefficients (sample) | F = Z_v^(a_v) | remainder Z_v^(a_v) − G_v: u-weight < g forces every exponent below a, weight ≤ g | true | none |
| 8.8 eliminant (sample) | φ = ∅; weights (1,3), δ = 6; Layer 8 Example | n_δ = 1, any nonzero Q ∈ U; 7 + 4 + 1 = 12; columns (tX_v, t), (−t²X_u, tX_v), N = t²X_v² + t³X_u, leading coefficient X_u of weight 1 ≤ 2; rows with w(β′) ≤ δ < g have β′ < a; Σ_β (γ + w(β) − w(πβ)) = γ·∏a_v | true | none |
| 8.9 few generators (sample) | σ = ∅; J = (X², XY, Y²) | g_0 ∈ {0, 1}, s = 0; X³Y = X²·XY, X²Y² = X²·Y², XY³ = Y²·XY, so J² = (X², Y²)J | true | C01 |
| 9.1 power statement (sample) | S = Γ; weights (1,3) bound 6; weights (1,3,9) bound 9 | k = 0, ρ = 1; 12 ≥ 36/6; 22 + 1 = 23 ≥ 729/162; a_v·p^(j(v)) = (γ+1)p^m; k!μ^kρ ≥ (μδ)^k p^(mk)/∏p^(j(v)) ≥ ∏a_v | true | none |
| 10.1 radical with weights | J = (X), P = X², ρ = 2, c = 1 | ρi ≥ (#σ+2)ℓ − ρ + 1 ≥ s + (#σ+1)(ℓ−1) + 1 since ℓ = p^(s+ρ) ≥ s + ρ; G = X of weight 1 ≤ 3 | true | none |
| 10.2 explicit, one depth (headline) | m = 0; r = 0; γ ≤ 2rm+1+r; N ≥ 1 | κ(r,0,N) = (r+2)N ≥ γ; κ(0,m,N) = 2N, h = 1; 1 ∈ J; (rm)!(N+1)^(rm) ≤ κ needs N ≥ 1; c = p^m·N(rm)!(N+1)^(rm), (r(m+1)+2)c = p^m·κ | true | none |
| 10.3 explicit, mixed depths (sample, headline) | dep constant m+1; dep constant 1, m ≥ 1 | tw = id; δ = γ ≤ N ≤ 2N ≤ κ; Φ_(m+1)(h) = tw(Φ_dep h) ∈ J(tw Q) ∩ im tw = tw(J(Q)) | true | none |
| 11.1 one variable | θ = 0; B = 2p − 1, P = (X^p − X)², θ = 3/2 | constant with zero constant term; weight 2p ≤ 3p − 3/2, vanishes to order 2 at every integer, P ≠ 0; (B+1)(⌊p^mθ⌋+1) > p^mBθ | true; B < p needed | none |
| 11.2 zero estimate on integer boxes (sample, headline) | n = 0; d = 0; M = 0; depth 1; p ≤ 3; Example X_0^p − X_0 | constant, weight 0 not > θ; one box point; constant; B(1,n,dM) = B(d,n,M); γ + 1 ≤ μδ for iθ/(2m+2) ≥ μ + 2; (M+1)(⌊θ⌋+1) > Mθ; B ≥ 3; θ < 1/p forces M > p and (4M+1)² > p | true | N02 |
| 11.3 substitution (sample) | Ξ_l = y_l, dep = 1; dep = n; Ξ = y², d = n = dep = 1 | ψ(X_(l,0)) = X_(l,0)^(p^(n−1)) = Φ; identity; ψ(X_0) = X_0², weight doubles; p^k·p^j·p^(1−n) = p^(j+1−dep(l)) for k = n − dep(l) | true | none |
| 11.4 general form (headline) | θ′ < 0; e₀ = 0; M = 0; Ξ_l = y_l with dep ≤ n | V is everything; constants Ξ, conclusion is the hypothesis weakened; N = 0, Q constant; ψ_Ξ is the twist, injective, Q = 0 | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2, 7.3, 7.4, 11.1, 11.3 | PolynomialsInWittCoordinates §1.1 | yes | yes | weighted homogeneity for every Φ, the bounds between p^n and deg Φ·p^n, S_n(ξ, 0) = ξ_n |
| 9.1 | PolynomialsInWittCoordinates §1.2 | yes | yes | finitely many exponent vectors of weight ≤ γ for finite ι |
| 7.4, 7.9, 10.2, 11.2, 11.3 | PolynomialsInWittCoordinates §1.3 | yes | yes | tensor decomposition, base change of the Hopf algebra (D_I is read off Δ), truncations |
| 7.2, 7.3, 7.4, 7.6, 7.8, 11.1, 11.3 | PolynomialsInWittCoordinates §1.4 | yes | yes | D_I, τ_y, V_y and their laws |
| 7.1, 7.8, 11.2, 11.4 | PolynomialsInWittCoordinates §1.5 | yes | yes | expansion of a translate, the criterion for V_y, constant terms |
| 6.2, 6.3, 7.10, 9.1, 9.2, 10.2, 11.4 | PolynomialsInWittCoordinates §1.6 | yes | yes | weights drop by w_ω(I), homogeneity kept, V_y(ω, γ) → V_y(ω, γ − w_ω(I)) |
| 11.2 | PolynomialsInWittCoordinates §1.7 | yes | yes | translation does not raise weights, ω ≥ 0 |
| 7.1, 7.6 | PolynomialsInWittCoordinates §1.8 | yes | yes | Leibniz rule; composition law with d(L) = d(I) + d(J) |
| 11.2, 11.3 | PolynomialsInWittCoordinates §1.9 | yes | yes | products of vanishing subspaces; equal truncations give equal translations |
| 6.2, 6.3 | PolynomialsInWittCoordinates §2.1 | yes | yes | values of ∇_β on coordinates; ∇_β = ∂/∂X_β at the top coordinate |
| 6.2, 6.3 | PolynomialsInWittCoordinates §2.2 | yes | yes | ∇_(l,j)^p = ∇_(l,j+1) for p·1 = 0 |
| 6.3, 7.7 | PolynomialsInWittCoordinates §2.3 | yes | yes | exponents divisible by p, over rings with p·1 = 0 |
| 6.1, 6.2, 6.3, 6.4, 7.5, 7.9, 7.10, 9.1, 10.2 | PolynomialsInWittCoordinates §2.4 | yes | yes | the laws of J_c(Q) over every commutative ring |
| 6.4, 7.8, 7.9, 10.3, 11.1 | PolynomialsInWittCoordinates §2.5 | yes | yes | Φ, homogeneity, values at integer points |
| 6.1, 6.3, 6.4, 10.3 | PolynomialsInWittCoordinates §2.6 | yes | yes | twists for p·1 = 0, tw∘Φ, D_I∘tw, J_c under tw |
| 8.2, 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes, on main | yes | integral over k[x] with m = dim A, degree-one parameters for infinite k and generation in degree one |
| 8.9 | IntegralClosureOfIdealsAndReductions, Conventions | yes, on main | yes | J ⊆ I with I^(n+1) = J·I^n |

PolynomialsInWittCoordinates is a package on the board (head c198cb4), earlier in the merge order; its review asked for one change, in its Layer 4, which no section here cites. Layers 1 and 2 were read in full at that head.

## Duplication and ownership

No statement of this roadmap is in the pinned Mathlib or Tau Ceti: the library search returned no declaration with the conclusion of any of the five theorems, and Tau Ceti's weighted Nullstellensatz with multiplicity gives only the depth-1 case of 11.2, as the Check says (I matched its hypotheses: κ_u = B + 1, grid of ∏κ_u points, g_u of weight ≤ B/(B+1) < 1). Searches of the open roadmaps and of main for the ideals of derivatives, weighted-monic systems, the weight-one embedding and the zero estimate on integer boxes found no other owner. The Lean file writes the carrier definitions of PolynomialsInWittCoordinates again, with bodies identical to that package's file (compared line by line), in its own namespace; `derivativeIdeal` and `weightOneEmbedding` are declared in no other file. The consumers named in the README (RankDimensionComparisonAndPrimeVanishing and the others) exist nowhere yet; the README says "planned", which is accurate.

Overlap check: read ExplicitConsequencesOfAbcPartII, ArithmeticGaussianGeometriesPartII, MultivariateResultantsAndDiscriminants, ZeroDimensionalIdeals, GroebnerEliminationAndBezout, ArithmeticInterpolationDeterminants; nothing shared.

Dependency check output: `depcheck: 48 roadmaps, 162 edges, 0 problem(s)`.

## Verified sound

- Elaboration: `Suggested.lean` elaborates at the pins; the only warnings are the five `declaration uses sorry`. No `set_option`, no sorried data, no `lemma`, 208 lines.
- Padding probe: each of the five sorried theorems tried with `simp`, `rfl`, `trivial`, `simp_all` and `exact?`; none closes.
- Headlines: 6.4, 10.2, 10.3, 11.2, 11.4 are the README's headline theorems; all five are stated, each at the README's generality (binders compared: `Fintype ι`, `CharP K p`, `dep ≥ 1`, `Fintype.card ι = r`, the box `0 ≤ ω i ≤ B`, `T.indicator 1`). Elaborated types compared with the README statements; `wittPoint` does not carry `Fact p.Prime`, which its type does not need.
- All 17 backticked names the README gives as this roadmap's are declared in the Lean file.
- Library names: 37 cited Mathlib declarations and 3 Tau Ceti declarations opened by name at the pins, in the files the supplier contracts give, and the files of `Matrix.det`, `FractionRing` and `MvPolynomial.aeval` confirmed to exist (among them `MvPolynomial.degreeOf_mul_eq` and `MvPolynomial.totalDegree_mul_of_isDomain` in Mathlib/Algebra/MvPolynomial/NoZeroDivisors.lean, `Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map` in Mathlib/RingTheory/Polynomial/GaussLemma.lean, which asks primitivity of the divisor only, `Module.Projective.exists_dual_ne_zero`, `TauCeti.exists_linear_normalization_of_finite` in TauCeti/RingTheory/NoetherNormalization.lean, `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow`). All exist with the stated hypotheses.
- Sources: 18 AAC26 files read; for the sampled targets 6.3, 7.1, 7.5, 7.6, 7.8, 7.9, 7.10, 8.4, 8.5, 8.8, 8.9, 9.1, 11.2, 11.3 the file named contains the statement or its proof, with the field hypotheses the README reports (infinite for 6.3 and 6.4, algebraically closed for 11.2 and 11.4, every field of characteristic p for 10.2); 10.3 has no source and its derivation from 6.1 and 10.2 was checked. No file read contains `sorry` or an axiom.
- Routes: every route of Layers 6 to 11 was followed step by step, including the Wronskian argument of 6.2, the filtration argument of 8.7 and the inequalities of 10.1 and 11.2; every Check was recomputed.
- Downstream use: 11.4 (RankDimensionComparisonAndPrimeVanishingPartIII), 9 clauses: prime and characteristic → Mathlib `CharP`; R(dep) → `Coord`, base §1.2; weight ≤ N → `coordWeight`; Ξ_l → Mathlib `MvPolynomial (Fin d) ℤ`; integer points → integer casts into `WittVector`; V_y(1_T, θ) → `vanishingSubspace`; T → `Set.indicator`; B → `zeroEstimateBound`; e₀N ≤ Mθ → hypothesis.
- Downstream use: 10.2 with r = 2 (EffectiveAbcInequalities, EffectiveRothRidoutAndSubspaceTheorems), 6 clauses: R(2, m+1) → `Coord` of a constant depth; homogeneous of weight γ ≤ N → `coordWeight` on the support; form of degree δ → Mathlib `MvPolynomial.IsHomogeneous`; Φ → `weightOneEmbedding`, base §2.5; J_(4m+3) → `derivativeIdeal`, base §2.4; κ(2, m, N) → `explicitEliminationBound`.
- Downstream use: 6.4 with s = 2(n − 1), 5 clauses: depths ≥ 1 with Σ(dep − 1) ≤ s → hypotheses; Λ → `qualitativeEliminationBound`, with Λ + 1 ≤ (N + 1)^(2^s) from the Check; the rest as for 10.2.
- No machine path, pull-request number or process narrative in the README, the Lean file or the manifest; `additions.json` is empty and no supplier gap is declared.

## Not verifiable

- The remaining AAC26 files the README cites (for example IdealDep.lean, SupportedSubalgebra.lean, HnormHcomapEq.lean, Slice.lean, EvalGtLow.lean) were not opened: they are outside the sample.
- The NOTICE and licence files of the AAC26 repository were not read; the Apache-2.0 statement is the manifest's.

Automatic checks set aside as false positives: the lead that no roadmap PolynomialsInWittCoordinates exists on main or in an open pull request (it is a package on the board, earlier in the merge order); the lead that `wittPoint` lost a section binder (`Fact p.Prime` is not needed to form the Witt vector).

## Source issues

- none

## For the human reviewers

- Scope: the only source is AAC26 (unrefereed Lean development, 2026). It carries 10.2 as stated; 6.4, 11.2 and 11.4 only over infinite or algebraically closed fields; 10.3 and the explicit Λ are the roadmap's own.
- Licence: in `packages/PolynomialsInWittCoordinatesPartII/Suggested.lean` the bodies of `explicitEliminationBound` and `zeroEstimateBound`, and the binder names and hypothesis order of 10.2 and 11.4, agree with AAC26 DerivativeIdealElimination/FactorialCondition.lean (lines 9, 11, 29–41).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a180793610d8dce0688d7768e8adb2aef577c8fc", "job": "REV-PKG-PolynomialsInWittCoordinatesPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
