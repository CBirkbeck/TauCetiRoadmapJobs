# Review of PolynomialsInWittCoordinatesPartII (pull request #7273 at ed11d4f)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests for AAC26, the unrefereed alpoge-anon-claude repository, read at 91ea0fd: 10.2, 11.2 and 11.4 are in `FactorialCondition.lean`, 6.4 in `GrpOver.lean`; 10.3 and the every-field forms are README corollaries (twist, base change). Field: commutative algebra. No author matches.

**Summary.** Accepted, with no findings. The head is the one the previous review read, so this is an independent second pass: the 15 sampled sections agree with the AAC26 files at their locators, the five headline theorems of `Suggested.lean` say what the README says and elaborate with `sorry` as the only warning, and every Check and worked example I recomputed is correct. There are three small corrections and no format notes: the description's Dependencies paragraph (raised before, unchanged), the locator of 2.2, and one inference in the route of 11.3. The earlier remark on the two homes of Layers 1 and 2 is not repeated: a layer that belongs in a roadmap not yet on main is stated here with a sentence saying where it belongs, which is what the README does. One licence question is left for the human reviewers.

## C01 — The description's Dependencies paragraph names no supplier, and its last sentence is contradicted by the README

A reader of the description cannot tell what the roadmap rests on. The paragraph that begins "Dependencies (the roadmaps the README cites by name and section, …)" lists no roadmap, while the README cites two suppliers on main: IntegralClosureOfIdealsAndReductionsPartII §8.3 (in 8.2 and 8.9) and IntegralClosureOfIdealsAndReductions (Conventions, in 8.9). It closes with "everything else named in the README is a consumer, not a prerequisite", but the README also names PolynomialsInWittCoordinates (the planned first part) and the five roadmaps under "Neighbouring material", none of which is a consumer or a prerequisite.

Text that would be right: "Suppliers: IntegralClosureOfIdealsAndReductionsPartII §8.3 and IntegralClosureOfIdealsAndReductions (Conventions), both on main. PolynomialsInWittCoordinates, the planned first part, and the roadmaps the README compares with are neither suppliers nor consumers; the roadmaps under Downstream consumers are planned consumers." In the summary block, "Over a field of characteristic p, it develops the calculus…" would match the head as "Over a commutative ring, and in its main theorems over a field of characteristic p, …", since Layers 1 and 2 are stated over every commutative ring.

## C02 — The locator of 2.2 describes the source as proving the step ∇_(l,j)^p = ∇_(l,j+1), but the cited file proves it for every multiple of the unit vector

A reader takes from the parenthesis of 2.2 (line 222) that AAC26 has only the first-order identity, and an implementer who needs p-th powers of the higher operators will not look there. The file `AH/Submodule.lean` proves `D_(s·ε_(l,j))^p = D_(s·ε_(l,j+1))` for every s and j + 1 < dep(l), over infinite fields of characteristic p (AAC26 lines 99–101 of that file); 2.2 is its case s = 1, generalised to rings with p·1 = 0. I checked s = 2 by hand for p = 2 in depth 2 over 𝔽_2: `D_(2ε_0)(X_1²) = X_0²` and `D_(2ε_0)(X_0²) = 1`, so `D_(2ε_0)²(X_1²) = 1 = D_(2ε_1)(X_1²)`.

The smallest change is in the locator: "which proves D_(sε_(l,j))^p = D_(sε_(l,j+1)) for every s over infinite fields of characteristic p; the case s = 1 over every ring with p·1 = 0, and the vanishing for the operators, are this roadmap's statement". If the general identity is wanted in the library, it would be a further clause of 2.2 with the source's hypotheses, since the route through derivations only reaches s = 1.

## C03 — In the route of 11.3, the bound kγ for a product of k Witt vectors does not follow from the weight 2p^j of the multiplication polynomials alone

An implementer who follows the route by induction on k gets a weaker bound and (ii) with a worse constant. The route (line 827) says that the structure polynomials of multiplication are weighted homogeneous of weight 2p^j, "so … a product of k vectors bounded above by γ is bounded above by kγ". For two factors with different bounds γ₁ and γ₂, total weight 2p^j gives only 2p^j·max(γ₁, γ₂); for k = 3 the induction therefore gives 4γ, not 3γ. What gives kγ is that the multiplication polynomial has weight p^j in each argument separately, which 1.1 does not state.

Statement (ii) and (iii) are unaffected, and 1.1 as written already gives both bounds in one step: apply its clause "for every Ψ, every monomial of the n-th structure polynomial has weight at most deg Ψ·p^n, and at least p^n when Ψ has no constant term" to Ψ = Ξ_l for the upper bound, and to Ψ(y) = Ξ_l(ω + y) − Ξ_l(ω), which has no constant term, for the lower bound. Replacing the sentence on sums and products by this application repairs the route. (Check: d = n = dep = 1 and Ξ = y³ give ψ_Ξ(X_0) = X_0³, of weight 3 = e₀.)

## Verified sound

Source independence: 24 passages compared with 1 source (AAC26, 17 files of the repository at commit 91ea0fd; the source is Lean code without prose), none shared. Largest share: AAC26, 47 of 47 locators. Contents compared with AAC26's statement files `ArithmeticCondition.lean` and `FactorialConditionMonicCondition.lean`: independent. Layer 8 shares the order of `ArithmeticCondition.lean` for 8.1–8.5 and 8.7–8.9, an order the needs lines force (8.4 after 8.3, 8.5 after 8.4, 8.7 after 8.1–8.3, 8.8 after 8.4, 8.5 and 8.7); 8.6, 10.1 and the divisor clause of 7.2 come from the same file and stand in other layers. Layers 6, 7, 9, 10 and 11 regroup items from several files.

Research link: the headline targets are the polynomial-method inputs of the effective abc, Roth–Ridout and subspace applications in the Alpöge–Anonymous–Claude Lean development (AAC26, 2026): elimination into ideals of derivatives (`FactorialCondition.lean`, `GrpOver.lean`) and the zero estimate. This rests on the README's Downstream consumers and the AAC26 files read.

Overlap check: read ArithmeticInterpolationDeterminants (main, the only roadmap of the three closest-roadmap lists), and IntegralClosureOfIdealsAndReductions with its Part II; nothing shared. Hermite jets belong to ArithmeticInterpolationDeterminants and are not restated; reductions belong to IntegralClosureOfIdealsAndReductions and 8.9 cites its definition. Searching main and the open pull requests for Witt coordinates, ideals of derivatives, the weight-one embedding, the zero estimate on integer boxes, weighted-monic systems and Witt structure polynomials found no other owner. PolynomialsInWittCoordinates is a package on the board, earlier in the merge order, neither on main nor open; this roadmap states 1.1–2.6, 6.1 and 11.3 itself and says where they belong, and cites that roadmap in no needs line. `Suggested.lean` reuses no fully qualified name of a readable roadmap.

Previous review: it had no findings. Its C02 (description) is unchanged and is C01 above. Its C01 (two homes of Layers 1 and 2) is not held: lines 46, 205 and 881 say in which roadmap the layers belong, and line 873 that they are stated and owned here until then. Its one item under "Not verifiable", `DIE/GrpOver.lean`, is now read: the existence statement of 6.4 is there over infinite fields of characteristic p, with the bound built as max(N, bound(S, (N+1)N)), which equals Λ(S + 1, N).

| statement | instances tried | values computed (README / mine) | result | change |
|---|---|---|---|---|
| 1.3 points and Hopf structure | p = 2, depth 2, ℤ and 𝔽₂ | Δ(X_1) = X_1 + Y_1 − X_0Y_0; antipode X_1 ↦ −X_1 − X_0² (ghost −(X_0² + 2X_1)); 𝔽₂ sum (0, 2x_1) = 0 | holds | none |
| 1.6 (d) digit-degree law | D_(ε_0) on X_1 and on X_0X_1, p = 2 | −X_0: d = 1, 1 + 1 = 2; X_1 + X_0², weight 3/2 − 1/2 = 1 | holds | none |
| 1.7 (e) translation and weight | 𝔽₂ depth 2; ω = −1 depth 1 | τ_⟨3⟩X_1 = X_1 + X_0 + 1, then τ_⟨1⟩ gives X_1; X + y has a monomial of (−1)-weight 0 > −1 | holds | none |
| 1.9 (g) products, congruent points | ω = −1; p = 3 depth 2; ℚ, p = 2; 𝔽₂ ⟨5⟩ | V_⟨0⟩(−1, −1/2) = K; span{1, X_0}; τ_⟨2⟩X = X + 2; ⟨4⟩ truncates to (0, 0) | holds | none |
| 2.2 (b) p-th powers | 𝔽₂, 𝔽₃ depth 2; ℚ; s = 2 | ∇_0²X_1 = 1; ∇_0³X_1 = −2 = 1; over ℚ ∇_0²(X_0²) = 2; D_(2ε_0)²(X_1²) = 1 = D_(2ε_1)(X_1²) | holds | C02 |
| 7.1 orders along an ideal | q = (X) depth 1; linear parts of S_2 | order > θ iff X^(⌊θ⌋+1) divides F; −X_1^(p−1)Y_1 and −X_0^(p²−1)Y_0, coefficient −1 | holds | none |
| 7.2 (a) supports, extreme weights | ℤ/4; X + X² times 1 + X | (2X + 1)² = 1, top 0 ≠ 2; bottom 1 + 0 = 1, top 2 + 1 = 3 | holds | none |
| 7.5 (d) multiplicity transfer | Q = X², c = 0, δ = 1, q = (X); ρ = 0 | binom(2ρ, k)X^(2ρ−k) ∈ (X) for k ≤ ρ; J^0 ∋ 1 fails | holds | none |
| 7.8 (g) extracting a form | X_0^(p+1); X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1) | (p + 1)X_0^p = Φ(x), w_1(I) = 1/p; binom(p+1, 2) ≡ 0, D_I G = X^p | holds | none |
| 8.3 weighted-monic systems | u = 1, a = g; the Layer 8 example | monic of degree g; γ = 1 < g = 2, a·w = 2, N = t²X_v² + t³X_u | holds | none |
| 8.4 (c) division | Z² + 3Z + 1; u = (1,2), a = (2,1); G_1 = Z_1 − Z_2 | Z³ ≡ 8Z + 3; Z_2² ≡ Z_1; lower term of weight 1 = g, not a system | holds | none |
| 8.6 (e) resultant step | F = X_y − X_v, G = X_y; F = X_y² | X_v = G − F; (X_y², X_y) = (X_y) meets K[S ∖ y] in 0 | holds | none |
| 9.1 (a) power statement | weights (1,3) bound 6; (1,3,9) bound 9; S = Γ | 12 ≥ 6; 23 ≥ 9/2; ∏a_v ≤ μ^k·k!·ρ from ρ ≥ (δp^m)^k/(k!∏p^j); k = 0, ρ = 1 | holds | none |
| 9.2 (b) one-coordinate drop | the two inequalities; R(1,2), Q = X_1 | γk!μ^kρ < k!μ^(k+1)δρ ≤ pρδ; w_1(a)/p ≥ p^(−m); −X_0^(p−1) ∈ J_2(X_1) | holds | none |
| 6.4 qualitative elimination (headline) | Λ(1,3), Λ(2,2); Q = X_1³; 𝔽₃, Q = X_1²; N = 0 | 12, 42 (`decide`); X_1, X_0^(3p−3) ∈ J_2; det M = X_0⁶, J_1 = (X_1, X_0³); Q constant, h = 1 | holds | none |
| 10.2 explicit, one depth (headline) | κ(1,1,1); m = 0; r = 0; N = 0; budget | 8 (`decide`); (r+2)N; 2N; h = 1; 10.1 with #σ = r(m+1) gives κ, 7.8 adds r to 2rm + 1 | holds | none |
| 10.3 mixed depths (headline) | dep ≡ m + 1; dep ≡ 1; exponents | tw = id; δ = γ ≤ κ; (X^(p^(dep−1)))^(p^(m+1−dep)) = X^(p^m); w_1(I) = w_1(J) under scaling | holds | none |
| 11.2 zero estimate (headline) | n = 0 or d = 0; depth 1; X_0^p − X_0 in R(1,2); step 3 | constant with θ > 0 is 0; (B+1)(⌊θ⌋+1) > Mθ; needs M > p, so B = (4M+1)² > p; B(1,n,dM) = B(d,n,M) | holds | none |
| 11.4 general form (headline) | N < 0; e₀ = 0; d = 0; Ξ = y², R = (X − 4)² | Q = 0; constant point, V shrinks with θ; one point; ψR = (X² − 4)², order 2 at ω = 2 | holds | none |
| 11.3 substitution (C03) | Ξ = y³, d = n = dep = 1; k = 3 by induction | ψ(X_0) = X_0³, weight 3 = e₀; total weight 2p^j gives 4γ, 1.1 on Ψ = Ξ gives 3γ | statement holds, route step loose | C03 |
| Description, Dependencies paragraph (C01) | the README's supplier citations | names no roadmap; README cites two suppliers and six roadmaps that are neither consumer nor prerequisite | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes, on main | yes: graded Noether normalization, degree-one parameters over an infinite field for algebras generated in degree one | applied over L to the associated graded algebra G, generated by G_1 |
| 8.2 (Check) | IntegralClosureOfIdealsAndReductionsPartII §8.3, Checks | yes | yes: the 𝔽₂[X, Y]/(XY(X+Y)) example | — |
| 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes | yes | applied over K to K[tU] |
| 8.9 | IntegralClosureOfIdealsAndReductions (Conventions) | yes | yes: J ⊆ I is a reduction when I^(n+1) ⊆ J·I^n for some n | equality follows from J ⊆ I |
| Layer 8 Dependencies | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes | yes | — |

- Downstream use: 10.2 with r = 2 (EffectiveAbcInequalities, README Downstream consumers), 7 clauses: field of characteristic p → Mathlib `Field`, `CharP`; κ → `explicitEliminationBound`; R(2, m+1) → §1.2 `Coord`; homogeneous of weight γ ≤ N → §1.2 `coordWeight`; nonzero form of degree δ → Mathlib `MvPolynomial.IsHomogeneous`; Φ → §2.5 `weightOneEmbedding`; J_(4m+3)(Q) → §2.4 `derivativeIdeal` through §1.4 `coeffOp` and §1.3 `wittComul`.
- Downstream use: 11.4 (RankDimensionComparisonAndPrimeVanishingPartIII), 8 clauses: dep ≤ n → hypothesis; Ξ_l of degree ≤ e₀ → Mathlib `MvPolynomial.totalDegree`; ⟨Ξ(ω)⟩ → Conventions, integer cast into `WittVector`; 1_T → `Set.indicator`; V_y(ω, θ) → §1.4 `vanishingSubspace`, `wittTranslate`; weight ≤ N → `coordWeight`; B → `zeroEstimateBound`; box → hypothesis on ω.
- Downstream use: 6.4 with s = 2(n − 1) (EffectiveRothRidoutAndSubspaceTheorems), 6 clauses: Λ → `qualitativeEliminationBound`; dep ≥ 1 and Σ(dep − 1) ≤ s → hypotheses; weight → `coordWeight`; form → `IsHomogeneous`; Φ → `weightOneEmbedding`; J_(2s) → `derivativeIdeal`; the size bound → fifth Check of 6.4.
- Source locators checked against the text: the 15 sampled sections and 6.4, in 17 AAC26 files, among them `FactorialCondition.lean` (AAC26 lines 24–43), `FactorialConditionMonicCondition.lean` (7.1, 7.2, 7.5, 7.8, 9.1, 9.2, 11.1), `ArithmeticCondition.lean` (8.1–8.9, 10.1), `WCP/PderivEqZero.lean` (1.6, 1.7, 1.9), `WCP/MvPolynomialIffAeval.lean` (1.9), `AH/Submodule.lean` (2.2) and `GrpOver.lean` (6.3, 6.4). Each file read contains no `sorry` and no `axiom`.
- Library declarations: all 151 backticked library names and file paths of the README exist at the pins; opened in full `TauCeti.exists_linear_normalization_of_finite` (TauCeti/RingTheory/NoetherNormalization.lean), `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow`, `Ideal.derivativeIdeal`, `MvPolynomial.weightedIndex`, `TauCeti.HopfAlgebra.rightTranslationAlgHom_apply` and `TauCeti.Bialgebra.eq_leftInvariantDerivation`; their hypotheses are as the supplier contracts say.
- Cross-roadmap citations resolved: 2 supplier sections on main (table above). The prose pointers to PolynomialsInWittCoordinates are not supplier citations.
- Automatic checks: all passed. Dependency check: "depcheck: 49 roadmaps, 171 edges, 0 problem(s)", no UPWARD or CYCLE line. Section check: "sections: 0 finding(s)". No change outside the folder. `metadata.toml` has `core = true` under `math.NT`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 warnings, all `sorry`. `#check @` of the headline theorems matches the README statements (`CharP K p`, `Fintype ι` or `Finite ι` present). `decide` confirms Λ(1,3) = 12, Λ(2,2) = 42, κ(1,1,1) = 8, B(1,2,1) = 25, B(1,0,5) = 1. One-tactic probes (`simp` on 6.4, `exact?` on 10.2, `simp_all` on 11.2) fail: no padding.
- Signatures: `wittPoint` does not carry `[Fact p.Prime]`, which its body does not need. No hypothesis is lost elsewhere.

## Not verifiable

- The proof bodies of the source files behind 8.7 and 8.8 (`DIE/HnormHcomapEq.lean`, `DIE/MvPolynomialPolynomial.lean`) were not compared step by step with the README's routes; their statements in `ArithmeticCondition.lean` agree with 8.7 and 8.8.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s definitions and the statements of 11.2 and 11.4 (formulas, binder names `d n M`, `Ξ`, `e₀`, `T`, `N θ θ'`) follow `WittCoordinatePolynomials/DepRestrictSupport.lean` and `DerivativeIdealElimination/FactorialCondition.lean` of AndrewVSutherland/alpoge-anon-claude under new names; the README's reference calls it Apache-2.0.
