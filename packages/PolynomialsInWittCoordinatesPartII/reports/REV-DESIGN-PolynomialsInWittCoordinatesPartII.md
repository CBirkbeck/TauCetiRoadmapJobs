<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39167#issuecomment-7859439095 -->
Review (claude) of cd5611d

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 10.2 as stated. Headlines 6.4 (every field of characteristic p, explicit Λ), 10.3 (mixed depths) and 11.2, 11.4 (every field, where the source assumes algebraically closed) exceed its hypotheses, and no refereed source is cited; I searched for none. Field: algebra. Fit: one roadmap above Tau Ceti's Witt-group Hopf algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 30 passages compared with 1 source (the Lean statements of AAC26 against the README's prose), none shared; largest share AAC26, 33 of 33 sections with a locator; contents compared with AAC26's DerivativeIdealElimination directory (a flat set of files with machine-given names, no chapter order): independent.

**Research link:** Layers 6, 10 and 11 are the elimination and the zero estimate that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses in its abc, Roth and subspace arguments (its FactorialCondition.lean applies κ with r = 2); rests on the README's consumers and the AAC26 files read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and three of the four headline statements are stated beyond the hypotheses it carries. The design is accepted: I recomputed every statement, Check and worked example of the 15 sampled sections, of the headline theorems 6.4, 10.2, 10.3, 11.2 and 11.4 and of the routes they rest on, and found no false sentence; 31 of the 33 cited source files were read and every statement located in them is there with the hypotheses the README reports; all 37 cited library declarations exist at the pins and both supplier roadmaps state what is used. There are four small corrections and two format notes, none blocking.

## C01 — The Scope section says that Tau Ceti's weighted combinatorial Nullstellensatz "is the depth-1 case of 11.2"; the inclusion goes the other way.

A reader of the Scope section (the first bullet of "Neighbouring material") concludes that 11.2 generalises the library theorem and might cite 11.2 for it. `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` (`TauCeti/RingTheory/MvPolynomial/CombinatorialNullstellensatz.lean`) takes arbitrary exponents `κ u`, any injective family of at least `∏ κ u` points and any polynomials `g u` of weight below 1; the depth-1 case of 11.2 is its instance for the grid {0, …, B}^d with κ_u = B + 1, exactly as the second Check of 11.2 says ("this is a case of Tau Ceti …"). The same reversal stands in the last sentence of the Summary's fourth paragraph ("are the depth-1 cases that Checks compare with") and, more loosely, in the bullet on CharacterSumsOverFiniteFields.

The smallest change: "The depth-1 case of 11.2 is an instance of Tau Ceti's weighted combinatorial Nullstellensatz with multiplicity, and for multiplicity one of Mathlib's combinatorial Nullstellensatz (Checks of 11.2)."

## C02 — The statement of 8.9 uses the notion of a reduction from IntegralClosureOfIdealsAndReductions, which neither the *Needs:* line of 8.9, the Dependencies of Layer 8, nor the supplier list of `design/plan.json` names.

8.9 says that (g_0, …, g_(#σ)) "is a reduction of J in the sense of IntegralClosureOfIdealsAndReductions (Conventions)", and the supplier contracts list that roadmap; I opened it on main, and its Conventions define a reduction as J ⊆ I with I^(n+1) ⊆ J·I^n, which is what 8.9 proves. But the *Needs:* line of 8.9 reads "8.1; IntegralClosureOfIdealsAndReductionsPartII §8.3", the Dependencies paragraph of Layer 8 names only Part II, and the plan's suppliers are PolynomialsInWittCoordinates and Part II alone. The edge to the base roadmap of that pair is therefore visible only in prose. Since both are on main nothing breaks; add "IntegralClosureOfIdealsAndReductions (Conventions, used in the statement)" to the two lines and a third entry to the plan's suppliers.

## C03 — The parenthesis "(computed for p = 5 and 7)" in the second Check of 6.4 suggests that the congruence is unverified for the primes the Check is about.

The Check assumes p > Λ(1, 3) = 12, so p = 5 and 7 are outside it. The congruence D_(3ε_0)(X_1³) ≡ −X_0^(3p−3) modulo X_1 holds for every p: with c = S_1 − X_1 − Y_1 = −Σ_(0<i<p) (binom(p, i)/p)·X_0^i·Y_0^(p−i), the only term of c of degree 1 in Y_0 is −X_0^(p−1)·Y_0 (i = p − 1, binom(p, p − 1)/p = 1) and c has no term free of Y_0, so the coefficient of Y_0³ in c³ is (−X_0^(p−1))³. Replace the parenthesis by this reason ("since the only term of S_1 − X_1 − Y_1 linear in Y_0 is −X_0^(p−1)·Y_0").

## C04 — `design/plan.json` describes the parent as "not yet in the merge order"; the parent's design has since been accepted and stands in the board's merge order.

The sentence is in the first entry of the plan's `suppliers` ("The parent design, not yet in the merge order … This roadmap must follow it in the merge order"). On the board's main branch `merge-order/ORDER.txt` lists PolynomialsInWittCoordinates and `packages/PolynomialsInWittCoordinates/design/review.json` records its acceptance. Drop the clause; the dependency itself is right.

## N01 — The Conventions say that within each layer the principal statements carry letters, but Layer 6 has none (6.2, 6.3 and 6.4 are unlettered), so "Layer 6(a)" names nothing. Letter them or say that Layer 6 is cited by section number.

## N02 — In the second Check of 7.8 (two variables) "Φ(x)" stands for Φ(x_1); in 11.4 "reals N, θ > 0 and θ′" can be read as N > 0, which neither the route nor the source asks (the source has 0 < θ only; N < 0 forces Q = 0).

## Questions for the author

- 6.1, 6.3, 6.4, 7.10 and 8.2 cite DIE/GrpOver.lean and DIE/FiniteDimensionalIffFg.lean. The sources service returned "unrecognised file" for both at the manifest's commit, although the manifest's note says the cited files were read through it. Were they read at another path or in another form? In particular I could not check the sentence of 6.4 that the source "states over infinite fields … that some bound exists; its proof gives Λ".
- Layer 9 and 11.2 are stated in constant depth, R(r, m + 1) and R(d, n). 10.3 extends 10.2 to mixed depths through the twist of 6.1; the same two lines seem to extend 11.2 (the twist preserves weights and, since F fixes integers, commutes with τ_⟨ω⟩). Is there a reason 11.2 is not stated for dep ≤ n directly, rather than only through 11.4?

## Verified sound

**Principles.** No route-specific shortcut found: the three final statements are stated over every field of characteristic p and 10.3 for mixed depths; the constant-depth lemmas of Layer 9 are internal. The base roadmap is built on and not re-planned (everything of its Layers 1 and 2 is cited by section). No gap, no "must provide", no algorithm, no Lean file at this stage. The six layers are named by their mathematics and ordered by their dependency lines (7 → 8.3 through 7.3; 7, 8 → 9; 6, 7, 9, 8.9 → 10; 7, 9 → 11); Layer 6 is independent of 7–9 and stands first as the qualitative theorem.

**Dependency check** (output):

    candidate: PolynomialsInWittCoordinatesPartII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 154 edges, 0 problem(s)

No UPWARD or CYCLE line. The one automatic citation lead ("no roadmap PolynomialsInWittCoordinates on main or in an open pull request") is set aside: the base is a board package whose design is accepted (`packages/PolynomialsInWittCoordinates/design/README.md` and `review.json` on the board's main branch) and which the board's `merge-order/ORDER.txt` lists; I resolved every citation against that README.

**Supplier citations** (every section is new this round; each cited section was opened).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | PolynomialsInWittCoordinates Conventions, §§1.2–2.6, 1.3, 2.5 | yes | yes | notation, signs, base change, homogeneity of Φ |
| 6.1 | PolynomialsInWittCoordinates §§2.4, 2.6 | yes | yes | 2.6: tw(X_(l,j)), D_I∘tw = tw∘D_J or 0, weights preserved |
| 6.2 | PolynomialsInWittCoordinates §§1.6, 2.1, 2.2, 2.4 | yes | yes | 2.1: values of ∇_β on coordinates, ∇ = ∂ at the top; 2.2 over rings with p·1 = 0 |
| 6.3 | PolynomialsInWittCoordinates §§1.6, 2.1, 2.2, 2.3, 2.4, 2.6 | yes | yes | 2.3 gives divisibility at every coordinate of l |
| 6.4 | PolynomialsInWittCoordinates §§2.4, 2.5, 2.6 (Checks: 1.5, 1.6) | yes | yes | J_(c′)(R) ⊆ J_(c+c′)(Q); tw∘Φ_(dep′) = Φ_dep for dep′ ≥ 1 |
| 7.1 | PolynomialsInWittCoordinates §§1.5, 1.8 | yes | yes | Leibniz and composition laws with d(L) = d(I) + d(J) |
| 7.2 | PolynomialsInWittCoordinates §§1.1, 1.4 | yes | yes | S_j involves indices ≤ j |
| 7.3 | PolynomialsInWittCoordinates §§1.1, 1.4 | yes | yes | shape of S_n and S_n(ξ, 0) = ξ_n |
| 7.4 | PolynomialsInWittCoordinates §§1.1, 1.3, 1.4 | yes | yes | tensor decomposition over ι = ι₁ ⊔ ι₂ |
| 7.5 | PolynomialsInWittCoordinates §2.4 | yes | yes | |
| 7.6 | PolynomialsInWittCoordinates §§1.4, 1.8 | yes | yes | |
| 7.7 | PolynomialsInWittCoordinates §2.3 | yes | yes | over rings with p·1 = 0 |
| 7.8 | PolynomialsInWittCoordinates §§1.4, 1.5, 2.5 | yes | yes | |
| 7.9 | PolynomialsInWittCoordinates §§1.3, 2.4, 2.5 | yes | yes | base change |
| 7.10 | PolynomialsInWittCoordinates §§1.6, 2.4 | yes | yes | |
| 8.2 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes (main) | yes | A₀ = k, generated in degree one, k infinite ⇒ degree-one x_i, A integral over k[x], x_i independent; its Check is the 𝔽_2 example quoted |
| 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3; IntegralClosureOfIdealsAndReductions Conventions | yes (main) | yes | see C02 |
| 9.1 | PolynomialsInWittCoordinates §§1.2, 1.6, 2.4 | yes | yes | finiteness of {I : w_1(I) ≤ c} |
| 9.2 | PolynomialsInWittCoordinates §1.6 | yes | yes | |
| 10.2 | PolynomialsInWittCoordinates §§1.3, 1.6, 2.4 | yes | yes | |
| 10.3 | PolynomialsInWittCoordinates §§2.5, 2.6 | yes | yes | |
| 11.1 | PolynomialsInWittCoordinates §§1.1, 1.4, 2.5 | yes | yes | coordinate 0 of ⟨i⟩ |
| 11.2 | PolynomialsInWittCoordinates §§1.3, 1.5, 1.7, 1.9 | yes | yes | 1.7 needs ω ≥ 0, here ω = 1 |
| 11.3 | PolynomialsInWittCoordinates §§1.1, 1.3, 1.4, 1.9 | yes | yes | 1.1 bounds the weights of the structure polynomial of every Φ by deg Φ·p^n, and from below by p^n without constant term |
| 11.4 | PolynomialsInWittCoordinates §§1.5, 1.6 | yes | yes | D_I : V_y(ω, γ) → V_y(ω, γ − w_ω(I)) |

**Sources: the seeded sample** (statement files DIE/ArithmeticCondition.lean and DIE/FactorialConditionMonicCondition.lean read in full, DIE/FactorialCondition.lean in full, and for each cited proof file the theorem that discharges the named statement located).

- 6.2: DIE/IdealDep.lean `depDistinct`: infinite field of characteristic p, top coordinate of index ≠ 0, Q ≠ 0 homogeneous of weight γ < p; conclusion Q₁ ≠ 0, homogeneous of weight ≤ (γ + 1)γ, in J_1(Q), free of X_y. Holds; the determinant and its exact weight are the README's refinement.
- 6.3: DIE/PderivEqZero.lean `pderivEqZero_8`: the element R with γ′ ≤ γ, R ∈ J_1(Q), free of X_y and with vanishing partial derivatives in the variable. Holds for this half; the passage to a twist is cited to DIE/GrpOver.lean, not read.
- 7.1: the three definitions `ElimInrCondition`, `SupportedCondition`, `ArithmeticCondition_40`, in constant depth. Holds.
- 7.2: `PrimeSupportedCondition` (SupportedSubalgebra.lean), `MvPolynomialSupportedCondition` (LeftNeZeroOfMulRightNeZeroOfMul.lean), `IsDomainMvPolynomialCondition` (WeightBoundFinsuppIdentity.lean, domain, real weights). Holds.
- 7.3: `PrimeMvPolynomialCondition_13` (CoeffCMapDomainZero.lean): the three conditions and the coefficient D_β. Holds.
- 7.4: `PrimeSupportCondition` (AddMonoidAlgebraCoeffLinearEquiv.lean), for integer points, as the README says. Holds.
- 7.5: `PrimeIdealCondition` (BaseExistsEqAddOfLe.lean): 0 < ρ, real c, δ. Holds.
- 7.7: `PrimeIsAlgClosedCondition_4` (PushNot.lean), algebraically closed; the file's own auxiliary lemma assumes only `PerfectRing`, which supports the README's generality. Holds.
- 7.8: `PrimeCharPCondition_26` (DepMapRangeApply.lean): w_1(I) ≤ r, δ ≤ γ. Holds.
- 8.1: `PolynomialMvPolynomialCondition_7` (CardinalMkLeTrdegMvPolynomial.lean). Holds.
- 8.4: `MvPolynomialSupportCondition` (MvPolynomialMvPolynomial.lean): existence and uniqueness over every commutative ring. Holds.
- 8.5: `MvPolynomialPolynomialCondition_4` (AsSumSumMembership.lean), "for some remainder". Holds.
- 9.1: `PrimeInfiniteCondition_4` (HshiftHcoeff.lean): infinite field, bound γ·k!·e^k·ρ. Holds.
- 10.1: `PrimeIsAlgClosedCondition_6` (Slice.lean): bound (#σ + 2)·c. Holds.
- 11.1: `PrimeCharPCondition_64` (ElimInrPolynomial.lean): B < p, θ ≥ 0. Holds.
- Outside the sample: κ and B are the source's two functions in FactorialCondition.lean; 10.2 is its `FactorialMvPolynomialCondition` over every field of characteristic p; 11.2 and 11.4 are its two statements over algebraically closed fields; 7.6, 8.2, 8.6–8.9, 9.2, 9.3 agree with the statements of the two statement files; 11.3 (i)–(iii) are `evalIdentity_45`, `depMemMul`, `depMembership_17` of NumberFieldAtomBounds/DepWittVector.lean.

**Adversarial table** (values computed by me).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Bounds (Conventions) | Λ(1,3), Λ(2,2), κ(1,1,1), B(1,1,M), B(1,2,1), B(d,0,M) | 3·4 = 12; 2 → 6 → 42; 4·1·1·2 = 8; 0!·(2M+1); 1!·5² = 25; 0!·1⁰ = 1 | agree | none |
| Integer weight witness | p = 3, X_0²X_1, depth 2 | ‖·‖ = 2 + 3 = 5; w_1 = 2/3 + 1 = 5/3; 3·5/3 = 5 | agree | none |
| 6.1 contraction | dep′ = 1, dep = 2, Q = X_0, c = 1/2 and 1 | J_(1/2)(X_0^p): only kε_0, k ≤ p/2, binom(p,k) = 0 for 0 < k < p ⇒ (X_0^p) = tw((X_0)); c = 1: D_(pε_0) = 1 both sides unit | agree | none |
| 6.2 determinant | Q = X_1 (any p); Q = X_1² over 𝔽_3; Q = X_1^p | rows (0,1), (−X_0^(p−1),0): det = X_0^(p−1), weight 1 − 1/p = 2 − (1 + 1/p); rows (0,0,1), (0,X_0²,0), (2X_0⁴,2X_0,0): det = −2X_0⁶ = X_0⁶, weight 2 = 6 − 4; γ = p: ∇_0(Q) = 0, det = 0 | agree; γ < p needed | none |
| 6.2 weight formula | general d | Σ_i (γ − i/p − σ(i)) = (d+1)γ − (1 + 1/p)·d(d+1)/2 ≤ (d+1)γ ≤ (γ+1)γ as d ≤ γ | holds | none |
| 6.3 | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1) | ∇_0 = 6X_0⁵ = 0, k = 0, Q′ = X_0², weight 2; k = p − 1, ∇_0^(p−1) = (p−1)! = −1, weight (p−1)/p − (p−1)/p = 0 | agree | none |
| 6.4 induction | s ↦ s − 1 | γ ≤ N < p; weight of Q′ ≤ N(N+1) = N_1; Λ(s−1, N_1) = Λ(s, N); budget 2(s−1) + 1 + 1 = 2s | holds | none |
| 6.4 Check 2 | Q = X_1³ | D_(2ε_1) = 3X_1; D_(3ε_0) ≡ (−X_0^(p−1))³ mod X_1; generators have weight 3 − w(I) ≥ 1 so 1 ∉ J_2 | agree for every p | C03 |
| Layer 6 example | Q = X_1² over 𝔽_3 | generators X_1², 2X_1, X_1X_0², X_0⁴ − 2X_0X_1, 2X_0³ ⇒ (X_1, X_0³) | agree | none |
| 7.1 product law | s, t of either sign | w(I′) > s and w(I″) > t ⇒ w(I) > s + t | holds for all reals | none |
| 7.1 Check 1 | q = (X), depth 1 | constant term of D_k F is the coefficient of X^k ⇒ X^(⌊θ⌋+1) ∣ F | iff holds over every ring | none |
| 7.2 | ℤ/4: (2X+1)² | 4X² + 4X + 1 = 1, top weight 0 ≠ 2 | domain needed | none |
| 7.3 Check 2 | p = 2 over ℤ, S = {(l,0)} | S_1(X,(0,Z_1)) = X_1 + Z_1 − X_0·0 | agree | none |
| 7.4 Check | Q = X_1X_2 + X_2, b = ε_2 | c_b = X + 1; after τ: X + z + 1 | agree | none |
| 7.5 | ρ = 0; X², q = (X), characteristic 0 | 1 ∈ J⁰ not of order > 0; D_k X^(2ρ) ∈ (X^(2ρ−k)), 2ρ − k ≥ ρ ≥ 1 | ρ ≥ 1 needed; agree | none |
| 7.6 | P = X²(X+1), char 2, θ ∈ [3/2,2); q = (X²), p = 5 | weight 3 ≤ 2θ; D_1 P = X² ∈ q; G = X: order > 1/2. Non-prime q: X ∉ (X²) | agree; prime needed | none |
| 7.7 | X^p − u over 𝔽_p(u); X_1 over 𝔽_2 in depth 2 | ∂ kills it, irreducible; ∇_0(X_1) = −X_0 = X_0 ≠ 0 | perfect needed; agree | none |
| 7.8 | G = X_0^(p+1); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1), I = (1,p−1) and (1,0) | (p+1)X_0^p = X_0^p; binom(p+1,p−1) = p(p+1)/2 ≡ 0 ⇒ D_I G = X^p; I = (1,0): X^pY^(p−1) − X^(p−2)Y^(p+1), not in the image | agree; maximality needed | N02 |
| 7.10 | X_0^(p−1) ∈ J_(1/p)(X_1) | A = −1, weight (p−1)/p − 1 + 1/p = 0 | agree | none |
| 8.1 | σ = ∅ | t, t² dependent | agree | none |
| 8.2 negative control | 𝔽_2[X,Y]/(XY(X+Y)), V = ⟨X, Y⟩, e = 1 | A embeds in three copies of 𝔽_2[t], so no two independent elements; A/(v) = 𝔽_2[X,Y]/(v) infinite for v ∈ {X, Y, X+Y} | no V′; K infinite needed | none |
| 8.4 | Z³ mod Z²+3Z+1; u = (1,2), a = (2,1); G = (Z_1−Z_2, Z_2−Z_1) | −3Z² − Z = 8Z + 3; Z_2² ≡ Z_1² ≡ Z_1; weight of Z_2 is 1, not < 1 | agree; strictness needed | none |
| 8.5 | F = Z_v^(a_v) | remainder Z_v^(a_v) − G_v, weight ≤ g | agree | none |
| 8.7 steps 3–5 | general | Θ(X_v)^(a_v) − Z_v^(a_v) ∈ F_(g−1); w(β′) < #φ·g ⇒ n ≥ s + 1 at y′ ≥ (s+1+#φ)g; t·F_(y₀) ⊆ I + F_(y₀) | route closes | none |
| 8.8 | Layer 8 example; n_δ for weights (1,3), δ = 6 | columns (tX_v, t), (−t²X_u, tX_v): N = t²X_v² + t³X_u; 7 + 4 + 1 = 12 | agree | none |
| 8.9 | (X², XY, Y²) | (X²,Y²)·J = (X⁴, X³Y, X²Y², XY³, Y⁴) = J² | s = 1 | none |
| 9.1 | lattice counts; S = Γ | 12 ≥ 36/6; 10+7+4+1+1 = 23 ≥ 729/162; ∏a_v = (γ+1)^k·∏p^(m−j) ≤ μ^k·k!·ρ | agree | none |
| 9.2 | route inequality; Check 2 | γ·k!·μ^k·ρ < k!·μ^(k+1)·δρ ≤ pρδ; w(a)/p ≥ p^(j(y)−m−1) ≥ p^(−m); 0!·2 ≤ p | holds | none |
| 9.3 | step i | (i−1)!·μ^i ≤ (rm)!·μ^(rm) ≤ p; budget 2rmδ + δ | holds | none |
| 10.1 | exponent count; J = (X), P = X² | ρi ≥ (#σ+2)ℓ − ρ + 1 ≥ s + (#σ+1)(ℓ−1) + 1 as ℓ = p^(s+ρ) ≥ s + ρ; weight ≤ icρ/ℓ ≤ (#σ+2)c; G = X of weight 1 ≤ 3 | holds | none |
| 10.2 | parameters of 9.3 and 10.1; m = 0; r = 0 | δ = 1 ≤ N, N+1 ≤ μ, (rm)!(N+1)^(rm) ≤ κ < p; (r(m+1)+2)·c/p^m = κ; κ(r,0,N) = (r+2)N; κ(0,m,N) = 2N | holds | none |
| 10.3 | dep constant 1 or m + 1 | tw = id; h = Q read in x, δ = γ ≤ N ≤ κ | agree | none |
| 11.1 | θ = 0; B = 2p − 1, P = (X^p − X)² | (B+1)(⌊p^mθ⌋+1) > p^mBθ; 2p ≤ (2p−1)·3/2, order 2 > 3/2 at all integers, P ≠ 0 | holds; B < p needed | none |
| 11.2 | step 2 parameters; step 3; depth 1 | γ + 1 ≤ iMθ + 2 ≤ μδ for i large; m!μ^m ≤ B < p; weight ≤ m!μ^(m+1)ρδ; B(1,n,dM) = B(d,n,M); library theorem gives degree ≥ (B+1)(⌊θ⌋+1) > Mθ | holds | none |
| 11.2 example | Q = X_0^p − X_0 in R(1,2) | least weight 1/p; 1 ≤ Mθ < M/p ⇒ M > p ⇒ (4M+1)² > p | no contradiction | none |
| 11.3 | (ii) weights; Ξ = y, dep = 1; Ξ = y² | p^(n−dep)·p^j·e₀·p^(1−n) = e₀·p^(j+1−dep); X_0^(p^(n−1)); X_0² | agree | none |
| 11.4 | T = ∅; θ′ < 0 | hypothesis forces Q = 0 when θ′ + θ ≥ 0; conclusion empty for θ′ < 0 | holds | N02 |

**Library declarations opened at the pins** (file, declaration; all 37 exist in the files the supplier contracts give): `MvPolynomial.supported`, `MvPolynomial.weightedHomogeneousComponent`, `Finsupp.weight`, `MvPolynomial.uniqueFactorizationMonoid` (an instance), `Ideal.exists_le_prime_disjoint`, `PerfectRing`, `frobeniusEquiv`, `iterateFrobeniusEquiv`, `Choose.choose_modEq_choose_mod_mul_choose_div`, `Module.Projective.exists_dual_ne_zero`, `MvPolynomial.optionEquivLeft`, `MvPolynomial.trdeg_of_isDomain`, `AlgebraicIndependent.cardinalMk_le_trdeg`, `MvPolynomial.funext`, `Matrix.det`, `FractionRing`, `Polynomial.resultant`, `Polynomial.exists_mul_add_mul_eq_C_resultant` (needs one degree bound nonzero, which the route has), `Polynomial.resultant_map_map`, `Polynomial.resultant_eq_zero_iff` (over a field), the two `Polynomial.IsPrimitive.…fraction_map` lemmas, `LinearMap.exists_monic_and_aeval_eq_zero`, `Algebra.norm`, `Algebra.norm_eq_matrix_det`, `Algebra.leftMulMatrix`, `AlgebraicClosure`, `Polynomial.card_roots'`, `Polynomial.count_roots`, `WittVector.frobenius`, `WittVector.iterate_frobenius_coeff`, `WittVector.truncate`, `MvPolynomial.aeval`, `ZMod.wilsons_lemma`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`; Tau Ceti `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` and `MvPolynomial.hasseDeriv`.

**Duplication and ownership.** Searched by object in the pinned libraries, the roadmaps on main and the open heads: no roadmap states ideals of derivatives, weighted-monic systems or a zero estimate on integer boxes; the base's Scope hands exactly Layers 6–11 to this roadmap. The neighbours named in the Scope were opened and are described correctly apart from C01: DiophantineApproximationAndTranscendence §1.2 (divided derivatives and the weighted index), CharacterSumsOverFiniteFields §4.1 (Hasse derivatives and multiplicity), GroebnerGeometry (elimination theorem, §1.7), IntegralClosureOfIdealsAndReductionsPartII Layer 9 (reductions in local rings). 8.1 and 8.6 are short consequences of Mathlib lemmas that Mathlib does not state in this form; they are lemmas of the route, not headline targets. Ownership against the open pull requests was checked through the search of their heads.

Overlap check: read ExplicitConsequencesOfAbcPartII, ArithmeticGaussianGeometriesPartII, MultivariateResultantsAndDiscriminants, ZeroDimensionalIdeals, LocallyNilpotentDerivationsAndExponentialMaps, GroebnerEliminationAndBezout; nothing shared (MultivariateResultantsAndDiscriminants owns multivariate resultants, while 8.6 uses Mathlib's resultant of two polynomials in one variable).

**Completeness.** 33 sections, each with hypotheses, a locator or the statement that it is the roadmap's own, a route and a *Needs:* line; every layer has Examples and Dependencies. Every Check recomputed above is true and separates a wrong variant (γ < p in 6.2, perfectness in 7.7, maximality of I in 7.8, strictness in 8.4, K infinite in 8.2, B < p in 11.1). No LaTeX delimiters, no process words, no machine path. The design has no Lean file: this lane does not elaborate, and nothing was elaborated.

**Headline theorems.** 6.4 (qualitative elimination), 10.2 and 10.3 (explicit elimination), 11.2 and 11.4 (zero estimate). Their carriers R(dep), D_I, J_c(Q), Φ and V_y are defined by the base roadmap and exist in neither pinned library, so which of them is statable is for the package stage.

Downstream use: 10.2 with r = 2 (EffectiveAbcInequalities, EffectiveRothRidoutAndSubspaceTheorems, from the README's consumers), 6 clauses: field of characteristic p → Conventions; p > κ(2, m, N), N ≥ 1 → Conventions (Bounds); Q ∈ R(2, m + 1) nonzero homogeneous of weight ≤ N → base §1.2 and Conventions; nonzero form h of degree ≤ κ → Conventions (Forms); Φ → base §2.5; J_(4m+3)(Q) → base §2.4.
Downstream use: 11.4 (RankDimensionComparisonAndPrimeVanishingPartIII), 7 clauses: p > B(d, n, M) → Conventions; dep ≤ n → base Conventions; Ξ_l ∈ ℤ[y] of degree ≤ e₀ → Mathlib `MvPolynomial`; integer points ⟨Ξ(ω)⟩ → base Conventions (Points); weight ≤ N with e₀N ≤ Mθ → base §1.2; V_y(1_T, θ′ + θ) on the box → base §1.4; conclusion at every z ∈ ℤ^d → base §1.4.
Downstream use: 6.4 with s = 2(n − 1) (EffectiveRothRidoutAndSubspaceTheorems), 5 clauses: p > Λ(s, N) → Conventions; dep ≥ 1 with Σ(dep − 1) ≤ s → base Conventions; Q homogeneous of weight ≤ N → base §1.2; Φ(h), deg h ≤ Λ → base §2.5; J_(2s)(Q) → base §2.4.

Source independence: 30 passages compared with 1 source (the Lean statements of AAC26 against the README's prose), none shared; largest share AAC26, 33 of 33 sections with a locator; contents compared with AAC26's DerivativeIdealElimination directory (a flat set of files with machine-given names, no chapter order): independent.

Research link: Layers 6, 10 and 11 are the elimination and the zero estimate that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses in its abc, Roth and subspace arguments (its FactorialCondition.lean applies κ with r = 2); rests on the README's consumers and the AAC26 files read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 10.2 as stated. Headlines 6.4 (every field of characteristic p, explicit Λ), 10.3 (mixed depths) and 11.2, 11.4 (every field, where the source assumes algebraically closed) exceed its hypotheses, and no refereed source is cited; I searched for none. Field: algebra. Fit: one roadmap above Tau Ceti's Witt-group Hopf algebra.

## Not verifiable

- AAC26 DIE/GrpOver.lean (cited in 6.1, 6.3, 6.4 and 7.10) and DIE/FiniteDimensionalIffFg.lean (cited in 8.2): the sources service answered "returned an unrecognised file, not a document" for both at the manifest's commit, so their text was not read. The statement of 8.2 was checked instead against its formulation in DIE/ArithmeticCondition.lean (`FamAlgebraicIndependentCondition`), which agrees; for 6.1, 6.3 (the twist), 6.4 and 7.10 the mathematics was checked by computation and the locators were not.
- DIE/SubmodulePolynomial.lean and DIE/MvPolynomialPolynomial2.lean (second locators of 8.7) were not fetched; the statement of 8.7 was read in DIE/ArithmeticCondition.lean and its proof file DIE/HnormHcomapEq.lean located.
- The source is a Lean development: "verified against the text" means that the declaration with the stated hypotheses and conclusion stands in the cited file; its proofs were not re-checked, and nothing was elaborated in this lane.
- Automatic checks set aside as false positives: the lead that PolynomialsInWittCoordinates exists nowhere (it is an accepted design on the board, as said above).

## Source issues

- none

## For the human reviewers

- Scope: of the headlines, only 10.2 is stated as AAC26 states it; 6.4, 10.3, 11.2 and 11.4 are generalised by the README's own routes (base change, descent 7.9, twists 6.1), with no refereed source cited.
- Scope: decision 1 describes the repository as "arithmetic Gaussian geometry and what is built on it"; the source here is its project 11 (abc, Roth, subspace, class groups). Whether the decision reaches that project was not settled from the files read.
- Scope: the manifest names Levent Alpöge and Andrew V. Sutherland as the source's authors; a design has no pull request, so there is no author to compare with.
- Licence: the manifest records AAC26 as Apache-2.0 from the repository's NOTICE; the licence file was not read. The definitions of 8.3 restate in prose the three structures of DIE/ArithmeticCondition.lean.
- Not tested: two of the 33 cited files of AAC26 (DIE/GrpOver.lean, DIE/FiniteDimensionalIffFg.lean) could not be read through the sources service.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cd5611d28c16b4d06a8c1c7a66057e36c1f4e6b5", "job": "REV-DESIGN-PolynomialsInWittCoordinatesPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
