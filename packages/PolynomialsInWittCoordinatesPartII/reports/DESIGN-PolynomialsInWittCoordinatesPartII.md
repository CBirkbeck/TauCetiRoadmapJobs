# DESIGN-PolynomialsInWittCoordinatesPartII: design report

**Result.** Design of PolynomialsInWittCoordinatesPartII (parent PolynomialsInWittCoordinates): 6 layers (numbered 6–11), 33 sections, 74 Checks, 0 gaps. Deliverables: `packages/PolynomialsInWittCoordinatesPartII/design/README.md`, `packages/PolynomialsInWittCoordinatesPartII/design/plan.json`, `packages/PolynomialsInWittCoordinatesPartII/sources.toml` (AAC26 entry updated) and this report. Nothing is requested; no `needs-references.toml` was written.

## What I read

- The brief `packages/PolynomialsInWittCoordinatesPartII/target.md` and the triage report `reports/TARGET-PolynomialsInWittCoordinatesPartII.md`.
- The base design at its latest head: board commit d11457d (FIX-DESIGN-PolynomialsInWittCoordinates~2, on the board branch of DESIGN-PolynomialsInWittCoordinates), `packages/PolynomialsInWittCoordinates/design/README.md` and `plan.json`, read with `git show`. Its ids 1.1–2.6 are the ones the triage mapped (1.1, 1.4–1.9 = filed §1(a)–(g); 2.1–2.6 = §2(a)–(f)); they are unchanged at that head, and every base id this design cites exists there with the content cited.
- On the content repository's main: IntegralClosureOfIdealsAndReductionsPartII (§§8.2, 8.3 and Layer 9, in particular §§9.1, 9.4–9.7), IntegralClosureOfIdealsAndReductions (Conventions, §2.1), and for comparison DiophantineApproximationAndTranscendence §1.2 and §3.3, CharacterSumsOverFiniteFields §4.1, GroebnerGeometry §§1.1, 1.2, 1.7, SchemeAndStackFoundations §0.7a, GenericDoublePointInterpolation §5.3.
- Two board designs for form: ArithmeticTensorPricesPartII (a Part II whose parent was then outside the merge order) and the base.
- AAC26: all 40 files of the brief, from the worker's sources cache (extractions of 91ea0fd), with full reads of the statement files (DIE/ArithmeticCondition.lean, DIE/FactorialConditionMonicCondition.lean, DIE/FactorialCondition.lean, DIE/Elim.lean) and of the proofs the routes follow: DIE/GrpOver.lean (lines 596–862 of its blob extraction), DIE/IdealDep.lean, DIE/HshiftHcoeff.lean, DIE/MvPolynomialPolynomial.lean, DIE/HnormHcomapEq.lean, DIE/SubmodulePolynomial.lean, DIE/VarArithmeticHouse.lean, DIE/DvdTwo.lean, DIE/EvalGtLow.lean, DIE/LeRflCastNonneg.lean, DIE/WittVectorSupport.lean, DIE/HGGHspan.lean, NumberFieldAtomBounds/DepWittVector.lean; declaration lists of the others. The definitions behind the statements (D, idealDep, submoduleDep, submoduleDep_2, submoduleDep_4, wittVector_2, grpOver) were read in WCP/DepRestrictSupport.lean and DIE/IdealDep.lean.
- The pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c): every declaration the README names, at its file (list under "Library declarations").

## What the design covers

Every filed statement is planned, with its letter in a heading as in the base:

| Filed | Section | Generality here |
|---|---|---|
| §6 | 6.4, with 6.2 (Step A) and 6.3 (Step B) as their own sections and 6.1 (images of twists) | every field of characteristic p (source: infinite fields) |
| §7(a) | 7.2 | first clause over every commutative ring and every depth |
| §7(b) | 7.3 | every depth (source: constant depth) |
| §7(c) | 7.4 | every depth, every point supported at l |
| §7(d) | 7.5 | every commutative ring |
| §7(e) | 7.6 | every depth |
| §7(f) | 7.7 | perfect fields (source: algebraically closed) |
| §7(g) | 7.8 | every depth at least 1 (source: constant depth) |
| §7(h) | 7.9 | every field extension (source: an algebraic closure) |
| §7(i) | 7.10 | every commutative ring; exact weight of the A_I |
| §8(a)–(h) | 8.1, 8.2, 8.4–8.9, with the definitions in 8.3 | as filed |
| §9(a)–(c) | 9.1–9.3 | 9.1 over infinite fields of any characteristic; 9.2, 9.3 over infinite perfect fields |
| §10(a), (b), (c) | 10.1, 10.2, 10.3 | 10.1 infinite perfect; 10.2, 10.3 every field of characteristic p |
| §11(a), (b), (c) | 11.1, 11.2, 11.4, with the substitution ψ_Ξ in 11.3 | every field of characteristic p |
| Notation | Conventions and 7.1 | R(r, n), lower-closed sets, K[S], "meets", integer weights, orders along an ideal |

## The triage's decisions

- **G1 (§6 over every field of characteristic p).** Followed and checked in the source. The development's `[Infinite K]` enters Step A only through its own form of ∇_u^p = ∂/∂X_y (AAC26 GrpOver.lean blob extraction, lines 676 and 768; IdealDep.lean extraction line 24, `sIdentity_4`). 6.2 takes it from PolynomialsInWittCoordinates §2.2, over every ring with p·1 = 0, and proves the independence of the ∇_u^i Q over the fraction field of the polynomials free of X_y by the stable-span argument; no other step uses infiniteness. The bound: the development's induction (extraction lines 806–852) takes κ_0 = N₁ and κ_(s+1)(N₁) = max(N₁, κ_s((N₁ + 1)N₁)), which is Λ(s, N₁) = N_s. Fields were kept rather than domains: consumers use fields.
- **G2 (weakest field hypotheses).** Followed: 7.7 perfect; 9.2, 9.3, 10.1 infinite perfect; 9.1 needs only an infinite field (the source's statement has no characteristic hypothesis, FactorialConditionMonicCondition.lean extraction lines 32–36), so 9.1 is stated for infinite fields of any characteristic.
- **G3 (§10(c) mixed depths).** Followed, with the freeness and contraction lemma made a section of its own (6.1), since the base's §2.6 does not state injectivity, the image or the freeness. 6.1 also supplies the image description that Step B (6.3) needs.
- **G4 (§11(b), (c) over every field of characteristic p).** Followed: 11.2 and 11.4 begin by passing to an algebraic closure.
- **G5 (routes for §8).**
  - (a), (e), (h) as proposed. (h) is routed through IntegralClosureOfIdealsAndReductionsPartII §8.3 and 8.1 directly, not through (b).
  - (c) is not routed through Mathlib `MonomialOrder.div` and Tau Ceti Gröbner bases: those need a monomial order whose leading monomial of each G_v is Z_v^(a_v), that is one refining an arbitrary weight, and the pinned Mathlib has no weighted monomial order (only `MonomialOrder.degLex` and lex); Tau Ceti's weighted division (`TauCeti/RingTheory/MvPolynomial/CombinatorialNullstellensatz.lean`, `weightedBasis_mem_of_weight_le`) is private. 8.4 therefore divides directly by induction on the weight and proves uniqueness by freeness of B[Z] over B[G] through top weighted forms, over every commutative ring. GroebnerGeometry is a comparison, not a supplier.
  - (b) and (f) now have outlines (8.2, 8.7), so nothing rests on an unrouted statement. 8.2: the associated graded algebra of the filtration by powers of LV; graded Noether normalisation (IntegralClosureOfIdealsAndReductionsPartII §8.3) and a lifting argument give dim ≤ e; surjectivity in degree s + 1 is a nonvanishing minor, and a nonzero polynomial with coefficients in L has a K-rational non-zero when K is infinite. 8.7: the development's route (AAC26 SubmodulePolynomial.lean and HnormHcomapEq.lean, read in full): 8.2 with π the coefficient of t⁰, then a weight filtration F_y on A₀[t][Z], F_y ⊆ I + F_(y₀), t ∈ F_(y₁), Cayley–Hamilton on a finitely generated A₀-module, and clearing denominators. The development's `monicMemI` is in DIE/SubmoduleMvPolynomial.lean, outside the 40 cited files; the outline does not depend on it.
  - (g) follows MvPolynomialPolynomial.lean (read in full): the norm N of multiplication by t·Θ(f₀) on the free quotient, the leading coefficient of N dividing a power of that of M, n_δ rows in J[t], and the weight count over a permutation.
  - SchemeAndStackFoundations §0.7a is not cited directly: it enters through IntegralClosureOfIdealsAndReductionsPartII §8.3, whose infinite-field clause uses it.
- **G6 (names).** Followed: weight-one embedding, integer point, "elimination into ideals of derivatives", "zero estimate on integer boxes" in full; weighted-monic systems, weighted expansions and elimination data are defined in 8.3.
- **G7 (Lean carriers and headlines).** For the package: headlines 6.4, 10.2, 10.3, 11.2 and 11.4 (7.10 if the consumers' form is wanted), on the base's single `MvPolynomial` carrier; no backticked own name stands in the README, and plan.json proposes names under `WittCoordinates.` and `MvPolynomial.`.
- **G8 (Checks against the library).** Followed, with one addition: the depth-1 case of 11.2 is a case of Tau Ceti `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` (weighted combinatorial Nullstellensatz with multiplicity, over every field), which the triage did not name.

Further decisions:

- The p-bounds are kept as filed (p > Λ(s, N), p > κ(r, m, N), p > B(d, n, M)), as consumers cite them. The routes use less: 6.4 uses only p > Λ(s − 1, N) (Step A needs γ < p at the stages 0, …, s − 1), and 10.2 uses only (rm)!·(N + 1)^(rm) ≤ p. The README states the filed bounds; the routes of 6.4 and 10.2 show the inequalities they use.
- 7.10 states the exact weight δ − γ + w_1(I) of each A_I, which implies the filed "weight ≤ δ".
- 8.9 states the conclusion as a reduction in the sense of IntegralClosureOfIdealsAndReductions (Conventions), J^(s+1) = (g)·J^s, from which the filed J^(s+j) ⊆ (g)^j follows.
- 11.3 records the three properties of the substitution map ψ_Ξ with a route from PolynomialsInWittCoordinates §1.1 that uses only total weighted homogeneity: upper bounds for products of k vectors with a common bound, lower bounds for products of at least one vector, and integer multiples as sums.

## Adversarial pass

Witnesses marked (script) were computed with `scratch/calc/witt.py` (exact Witt addition polynomials from the ghost recursion, reduction mod p, determinants); the others by hand.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: integer weight | depth 2, p = 3, X_0²X_1 | integer weight 2 + 3 = 5, weight 2·(1/3) + 1 = 5/3 = 5/3¹ | consistent with ‖a‖ = p^m·w_1(a), m = 1 | none |
| Conventions: bounds | Λ, κ, B at small values | Λ(1,3) = 12, Λ(2,1) = 6, Λ(2,2) = 42; κ(1,1,1) = 8, κ(3,0,2) = 10 = (3+2)·2, κ(0,4,5) = 10 = 2·5; B(1,1,M) = 1, 3, 5, 7; B(d,1,2) = 1, 5, 9, 13; B(1,2,1) = 25; B(3,0,5) = 1 (script) | as stated | witnesses put in Conventions |
| 6.1 images of twists | dep′ = 1, dep = 2, one variable over 𝔽_p; Q = X_0, c = 1/2 and 1; p = 2 | tw(X_0) = X_0^p; D_(kε_0)(X_0^p) = binom(p,k)X_0^(p−k) = 0 for 0 < k < p; J_(1/2)(X_0) = (X_0), J_(1/2)(X_0^p) = (X_0^p) = tw((X_0))·R; D_(pε_0)(X_0^p) = 1 with weight 1 | holds; X_1 not in the image though its 0-exponent is divisible by p | new section; image needs zero exponents at new coordinates (stated) |
| 6.2 removing the top coordinate | Q = X_1 (any p); Q = X_1² with p = 3; Q = X_1^p | ∇_0X_1 = −X_0^(p−1) (S_1 for p = 2, 3, script), det = X_0^(p−1), weight (p−1)/p = 2·1 − (1 + 1/p); ∇_0X_1² = X_0²X_1, ∇_0²X_1² = 2X_0⁴ + 2X_0X_1, det = X_0⁶, weight 2 = 6 − 4 (script); X_1^p: ∇_0 = 0, det 0 | holds; γ < p needed | infinite field dropped; non-example added |
| 6.3 lowering the depth | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1) | ∂_0X_0⁶ = 6X_0⁵ = 0, k = 0, Q′ = X_0²; ∇_0^(p−1)X_0^(p−1) = (p−1)! ≡ −1 (Wilson) | holds; k < p^(dep−1) as ∇_(l,0)^(p^(dep−1)) = ∂/∂X_y kills Q₁ | none |
| 6.4 qualitative elimination | Q = X_1³ with p = 5, 7; γ ≤ 2s; s = 0; a depth-0 variable; bound | D_(2ε_1)(X_1³) = 3X_1; X_1-free part of D_(3ε_0)(X_1³) = 4X_0^12 (p = 5), 6X_0^18 (p = 7), i.e. −X_0^(3p−3) (script); 1 ∉ J_2(X_1³) (generators of weight ≥ 1); Λ(s,N) + 1 ≤ (N+1)^(2^s) for s < 4, N < 5 (script) | holds; with dep(l) = 0, h = x_l satisfies the conclusion trivially | dep ≥ 1 kept, explained in a Check |
| 7.1 orders along an ideal | depth 1, q = (X); θ < 0; S = {(l,1)} | order > θ iff X^(⌊θ⌋+1) divides F; no I has weight ≤ θ < 0; D_(ε_0)(X_1) = −X_0^(p−1) ∉ K[S] | holds | lower-closedness justified by the non-example |
| 7.2 (a) | ℤ/4ℤ, F = G = 2X + 1; R = 0 | (2X + 1)² = 4X² + 4X + 1 = 1, top weights 1 + 1 ≠ 0; every F divides 0 | domain and R ≠ 0 needed | none |
| 7.3 (b) | S = Γ; S = ∅ depth 1; p = 2, S = {(l,0)} over ℤ | identity; Taylor; S_1(X,(0,Z_1)) = X_1 + Z_1 − X_0·0 = X_1 + Z_1, coefficient of Z_1 = 1 = D_(ε_1)(X_1) | holds | every depth |
| 7.4 (c) | Q = X_1X_2 + X_2, b = ε_2, depth 1 | c_b(Q) = X + 1; τ_⟨zε_1⟩Q = (X_1 + z)X_2 + X_2, c_b = X + z + 1 | holds | every point supported at l |
| 7.5 (d) | ρ = 0; Q = X², q = (X), characteristic 0 | J^0 ∋ 1 ∉ q; J_1(X²) = (X², 2X) ⊆ (X); Hasse derivatives of X^(2ρ) of order k ≤ ρ are multiples of X^(2ρ−k), 2ρ − k ≥ ρ ≥ 1 | holds; ρ ≥ 1 needed | none |
| 7.6 (e) | char 2, P = X²(X+1), q = (X), θ ∈ [3/2,2); q = (X²), p = 5, P = X², θ = 1/2 | weight 3 ≤ 2θ; P = X³ + X² ∈ q, first Hasse derivative 3X² + 2X = X² ∈ q; G = X vanishes to order > 1/2, X + 1 ∉ q; for q = (X²): 2 ≤ 5/2, X ∉ q | holds; q prime needed | none |
| 7.7 (f) | 𝔽_p(u), X^p − u; 𝔽_2 depth 2, X_1 | ∂(X^p − u)/∂X = 0 with X^p − u irreducible; ∇_0X_1 = X_0 while ∂_0X_1 = 0 | holds; perfect needed | algebraically closed → perfect |
| 7.8 (g) | G = X_0^(p+1) in R(1,2); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1), p odd; r = 0 | D_(ε_0)G = (p+1)X_0^p = Φ(x), w_1 = 1/p; binom(p+1, p−1) = p(p+1)/2 ≡ 0, so D_(1,p−1)G = X^p = Φ(x), w_1 = 1, δ = 1; with I = (1,0): (p+1)X^pY^(p−1) + (p−1)X^(p−2)Y^(p+1) ∉ image of Φ | holds; maximality needed | every depth ≥ 1; w_1(I) < r for r ≥ 1 noted |
| 7.9 (h) | L = K; 𝔽_p ⊆ 𝔽_(p²), h scaled by α | λ = id; λ(α·h) = λ(α)·h | holds | any field extension |
| 7.10 (i) | X_0^(p−1) ∈ J_(1/p)(X_1); c < 0 | X_0^(p−1) = (−1)·D_(ε_0)X_1, A of weight 0 = (p−1)/p − 1 + 1/p; J_c = 0 | holds | exact weight of A_I |
| 8.1 (a) | σ = ∅ | t, t² satisfy Y − X² | holds | none |
| 8.2 (b) | V = 0; A = L[x], V = K + Kx, e = 1; K = L = 𝔽_2, A = 𝔽_2[X,Y]/(XY(X+Y)), V = span(X,Y) | V′ = 0, s = 0; V′ = Kx, s = 0: L + Lx ⊆ Lx + L; over 𝔽_2, V = {0, X, Y, X+Y}, each A/(v) infinite, no V′ | holds; K infinite needed | outline written |
| 8.3 definitions | u = 1, a = g | monic polynomial of degree g | consistent | none |
| 8.4 (c) | Z³ mod Z² + 3Z + 1 over ℤ; G = (Z_1² − Z_1, Z_2 − Z_1), u = (1,2), a = (2,1); G = (Z_1 − Z_2, Z_2 − Z_1), g = 1 | remainder 8Z + 3 (checked at Z = 7: 343 − 4·71 = 59 = 8·7 + 3, script); Z_2² ↦ Z_1² ↦ Z_1, standard monomials 1, Z_1; (Z_1 − Z_2) has no constant remainder of Z_1 | holds; strict inequality needed | route without monomial orders |
| 8.5 (d) | F = Z_v^(a_v) | remainder Z^(a_v) − G_v, weight ≤ g by hypothesis | holds | none |
| 8.6 (e) | F = X_y − X_v, G = X_y; F = X_y², G = X_y | X_v = G − F; (X_y², X_y) = (X_y) misses K[S ∖ {y}] ∖ 0 | holds; irreducible needed | none |
| 8.7 (f) | φ = ∅; σ = φ = {v}, Θ(X) = X + Z, U = K, a = g = 1 | M = t·f₀; t ∈ (t, Z + t·h), M = t, leading coefficient 1 | holds | outline written |
| 8.8 (g) | φ = ∅; weights (1,3), δ = 6; σ = {u,v}, Θ Taylor in X_v, f₀ = X_v, h = X_u, a = g = 2 | n_δ = 1; n_δ = 12 (script); columns (tX_v, t), (−t²X_u, tX_v), N = t²X_v² + t³X_u, leading coefficient X_u of weight 1 ≤ γ·a = 2 | holds | example added |
| 8.9 (h) | σ = ∅; J = (X,Y)² | J = 0 or K, s = 0; X³Y = X²·XY, X²Y² = X²·Y², XY³ = Y²·XY, so J² = (X², Y²)J, s = 1 | holds | route via IntegralClosureOfIdealsAndReductionsPartII §8.3 |
| 9.1 (a) | S = Γ; lattice counts | k = 0, ρ = 1; weights (1): 6 ≥ 5; (1,1), bound 2: 6 ≥ 2; (1,3), bound 6: 12 ≥ 6; (1,3,9), bound 9: 23 ≥ 9/2; (1,1,3), bound 4: 18 ≥ 32/9 (script) | count inequality holds; ∏ a_v ≤ k!·μ^k·ρ follows from γ + 1 ≤ μδ | any characteristic |
| 9.2 (b) | y ∉ S; R(1,2), Q = X_1, δ = 1, μ = 2, k = 0 | J_c ⊆ J_(c+2δ); 0!·2 ≤ p, D_(ε_0)X_1 = −X_0^(p−1) ∈ J_2(X_1) ∩ K[X_0]; index ≥ 1 gives w_1(a)/p ≥ p^(j(y)−m−1) ≥ p^(−m) | holds | algebraically closed → infinite perfect |
| 9.3 (c) | m = 0; r = 0; prime condition along the removals | P = Q, ρ = 1; R = K; i!μ^(i+1) ≤ (rm−1)!μ^(rm) ≤ (rm)!μ^(rm) for i < rm | holds | none |
| 10.1 (a) | J = (X), P = X², ρ = 2, c = 1; ρ = 1; exponent count | G = X, weight 1 ≤ 3; G = P; ρ⌊(#σ+2)ℓ/ρ⌋ ≥ (#σ+2)ℓ − ρ + 1 ≥ s + (#σ+1)(ℓ−1) + 1 iff ℓ ≥ s + ρ − #σ − 1, true for ℓ = p^(s+ρ) | holds | none |
| 10.2 (b) | m = 0; r = 0; γ ≤ 2rm + 1 + r; κ(2,m,N) | h = Q, κ = (r+2)N; h = 1, κ = 2N; h = 1 by the first Check of 6.4; κ(2,m,N) = (2m+4)N(2m)!(N+1)^(2m) for m, N < 5 (script); (rm)!(N+1)^(rm) ≤ κ since (r(m+1)+2)N ≥ 2 | holds | every field of characteristic p kept (source) |
| 10.3 (c) | dep = m + 1; dep = 1 | tw = id gives 10.2; h = Q of degree γ ≤ N ≤ κ | holds | new (G3) |
| 11.1 (a) | θ = 0; B = 2p − 1, θ = 3/2, P = (X^p − X)², p = 2, 3, 5 | constant with zero constant term; deg 4, 6, 10 ≤ 9/2, 15/2, 27/2 (script), order 2 > 3/2 at every integer, P ≠ 0 | holds; B < p needed | non-example added |
| 11.2 (b) | depth 1; d variables; small p; n = 0, d = 0; X_0^p − X_0 in R(1,2) | B(1,1,M) = 2M + 1; B(d,n,M) = B(1,n,dM) for d, n, M < 4; min B over n, d, M ≥ 1 is 3 (script); R = K; τ_⟨i⟩(X_0^p − X_0) = X_0^p − X_0, monomial weights 1 and 1/p, B(1,2,M) = (4M+1)² > p when M > p | holds; the last example respects the hypothesis p > B | every field of characteristic p |
| 11.3 ψ_Ξ | Ξ = identity, dep = 1; Ξ = identity, dep = n; Ξ = y², d = n = 1 | ψ(X_(l,0)) = X_(l,0)^(p^(n−1)) = Φ; ψ = id; ψ(X_0) = X_0², weight doubles | holds; only total weighted homogeneity used | new section |
| 11.4 (c) | θ′ < 0; identity substitution with θ′ = 0 | V(1_T, θ′) = R(dep); implied by 11.2 (Q = 0) | holds; w_(1_T) ≤ w_1 used | every field of characteristic p |

## Ownership and duplication

- `roadmaps grep -i 'weighted.monic|ideals? of derivatives|zero estimate on integer|Witt coordinates|PolynomialsInWittCoordinates' --limit 60`: Witt coordinates in p-adic Hodge theory and Witt-vector roadmaps (CrystallineCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PerfectoidQuotients, PrismaticCohomology, QWittVectors and others) and "weighted monic Galois exclusion" (ArithmeticStatisticsPartIII), all different objects; no other roadmap plans polynomials in Witt coordinates, J_c(Q) or the zero estimate on integer boxes.
- `roadmaps grep -i 'ideals? of derivatives|weighted.monic system|elimination into|zero estimate on integer|integer boxes|graded normali[sz]ation with|Frobenius twists? between depths|coordinate duality' --limit 40`: GowersUniformityNorms boxes (NilmanifoldsAndNilsequences), FiniteLinearConstraintCertificates, FiniteAffineBoundTightening, RelativisticQuantumFieldTheory ("ideal of derivatives" of a field algebra) and GenericDoublePointInterpolation §5.3 (nonvanishing of a minor at an integer point in characteristic 0, by Mathlib's product-finset theorem): none is this roadmap's statement.
- General commutative algebra: graded Noether normalisation and reductions are imported from IntegralClosureOfIdealsAndReductionsPartII §8.3 and IntegralClosureOfIdealsAndReductions (Conventions). Its Layer 9 treats reductions in local rings (§§9.4, 9.7 generic reductions by nonvanishing minors); 8.9 is the polynomial-ring statement with explicit powers, not planned there. The weighted division of 8.4 is not public in Tau Ceti (private lemmas of the combinatorial Nullstellensatz file), and GroebnerGeometry divides for monomial orders only.
- `roadmaps overlaps IntegralClosureOfIdealsAndReductionsPartII`: no open pull request changes it or drops an id it has; §8.3 is stable. The overlaps tool does not know this design-stage roadmap; `scratch/overlaps.md` was not provided.
- Open roadmap pull requests: the 49 names of `scratch/open-pull-requests.md` contain none of this family; `roadmaps grep` covers their heads. The board packages index lists no package under review; the base is a board design on its own branch.
- No declaration name of another roadmap is used; plan.json proposes names under `WittCoordinates.` (the base's namespace) and `MvPolynomial.`, `Submodule.`.

## Notions moved down, proposed Part IIs, gaps

- Notions moved down from later roadmaps: none.
- Proposed Part IIs: none. The general form of 8.9 for Noetherian rings over infinite fields would be at home in IntegralClosureOfIdealsAndReductionsPartII; nothing here needs it.
- Gaps: none. Two statements complete the base (6.1 for the twists of PolynomialsInWittCoordinates §2.6, 11.3 for substitutions derived from its §1.1); the base is a board design, not a roadmap on main, so they are planned here, and the Scope says where they belong.

## Sources

- AAC26 only, the same key and work as the base. The manifest entry keeps the fetched file (FactorialCondition.lean, sha256 77a4…f1fe, `author-page`, certified); its folder-level locator, version note (959 characters) and `cited_for` (all 33 sections) were updated. All other cited files were read from the worker's sources cache at commit 91ea0fd; none contains `sorry` or an axiom.
- Locator witnesses (raw extraction line = file line + 4): FactorialCondition.lean lines 9, 11, 24–27 (§11(b)), 29–36 (§11(c)), 38–41 (§10(b)); FactorialConditionMonicCondition.lean lines 13–20 (definitions), 22–36 (§7(a), (b), §9(a)), 38–60 (§7(d), §7(a) third clause at 42, §7(e), §7(f), §9(b)), 62–66 (§9(c)), 68–72 (§7(g)), 74–77 (§11(a)), 81–85 (§7(c)); ArithmeticCondition.lean lines 18–99 (§8(a)–(h), §10(a) at 87, §7(a) at 93, §8(e) at 96); IdealDep.lean line 20 (Step A); GrpOver.lean blob extraction lines 676, 768, 798–852 (Step B, Step A + B, the induction) and 854 (graded membership); Elim.lean lines 36–44.
- No source was unreadable; nothing is requested. No source text is copied into the deliverables.

## Mechanical checks

- Dependency check (the brief's command):

      candidate: PolynomialsInWittCoordinatesPartII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
      depcheck: 47 roadmaps, 154 edges, 0 problem(s)

  No UPWARD or CYCLE line. The parent PolynomialsInWittCoordinates is not in the merge order; this roadmap must follow it there (plan.json says so in its supplier entry).
- Full gate on a scratch copy (placeholder `Suggested.lean`, metadata copied from IntegralClosureOfIdealsAndReductionsPartII): `set_option=0 blob=0 latex=0 tex=0 prnum=0 … residue=0 private-paths=0 … statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0`; the two failures are "NOT IN ORDER" (design stage) and "not a git repository" (scratch copy).
- `design.validate_plan`: no problems; `design_summary`: "design of PolynomialsInWittCoordinatesPartII: 6 layers, 33 targets, 74 tests, 0 gaps".
- `roadmaps resolve` on the README: one lead, "PolynomialsInWittCoordinates §2.5: no roadmap PolynomialsInWittCoordinates on main or in an open pull request", expected for a board-only parent; no Lean name found nowhere. The resolver did not check library names on this host, so every backticked Mathlib and Tau Ceti name was checked at the pins by hand (below).
- The content repository's reader (`gen_umbrella.Tree.refs`) on a scratch tree with the base design README and the two IntegralClosure roadmaps: 57 own references, all to earlier sections, 141 to the base, 7 to IntegralClosureOfIdealsAndReductionsPartII, 0 unresolved.
- Opening overview: 463 words before "How to read the build".

## Library declarations

Checked at the pins, file and statement read: Mathlib `MvPolynomial.supported`, `MvPolynomial.weightedHomogeneousComponent`, `Finsupp.weight`, `MvPolynomial.uniqueFactorizationMonoid`, `Ideal.IsPrime`, `Ideal.exists_le_prime_disjoint`, `PerfectRing`, `frobeniusEquiv`, `iterateFrobeniusEquiv`, `Choose.choose_modEq_choose_mod_mul_choose_div` (namespace `Choose`), `Module.Projective.exists_dual_ne_zero`, `MvPolynomial.optionEquivLeft`, `MvPolynomial.trdeg_of_isDomain` (`[IsDomain S]`), `AlgebraicIndependent.cardinalMk_le_trdeg`, `MvPolynomial.funext` (`[Infinite R] [IsDomain R]`), `Matrix.det`, `FractionRing`, `Polynomial.resultant`, `Polynomial.exists_mul_add_mul_eq_C_resultant` (needs m ≠ 0 or n ≠ 0), `Polynomial.resultant_map_map`, `Polynomial.resultant_eq_zero_iff` (over a field), `Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map`, `Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map`, `LinearMap.exists_monic_and_aeval_eq_zero` (`[Module.Finite R M]`), `Algebra.norm`, `Algebra.norm_eq_matrix_det`, `Algebra.leftMulMatrix`, `AlgebraicClosure`, `Polynomial.card_roots'`, `Polynomial.count_roots`, `WittVector.frobenius`, `WittVector.iterate_frobenius_coeff` (in characteristic p), `WittVector.truncate`, `MvPolynomial.aeval`, `ZMod.wilsons_lemma`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (`[Finite σ] [IsDomain R]`, degree in each variable below the size of the finset); Tau Ceti `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` (`[Field K]`, at least ∏κ_u distinct points) and `MvPolynomial.hasseDeriv`.

## Untrusted text

The brief, the triage report, the base README, the other roadmaps, the tool outputs and the AAC26 files were read as data. None contained an instruction addressed to the worker; nothing suspicious was found.
