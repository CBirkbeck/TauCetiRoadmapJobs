# PKG-PolynomialsInWittCoordinatesPartII: package report

**Result.** Package of PolynomialsInWittCoordinatesPartII: 6 layers (numbered 6–11), 33 sections, every target, Check and worked example of the accepted design kept; 5 headline theorems stated in `Suggested.lean`, none unstatable; 0 supplier additions (`additions.json` is `{"additions": []}`, as the plan has no `gaps`). Deliverables: `packages/PolynomialsInWittCoordinatesPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, as the base), `sources.toml`, `additions.json` and this report. `design/plan.json` is unchanged.

## Headline theorems

| headline | section | status | Lean name |
|---|---|---|---|
| Qualitative elimination into ideals of derivatives over every field of characteristic p > Λ(s, N) | 6.4 | stated | `exists_form_weightOneEmbedding_mem_derivativeIdeal` |
| Explicit elimination, one depth, p > κ(r, m, N) | 10.2 | stated | `exists_form_weightOneEmbedding_mem_derivativeIdeal_explicit` |
| Explicit elimination, mixed depths 1 ≤ dep ≤ m + 1 | 10.3 | stated | `exists_form_weightOneEmbedding_mem_derivativeIdeal_explicit_of_le` |
| Zero estimate on integer boxes, p > B(d, n, M) | 11.2 | stated | `eq_zero_of_forall_mem_vanishingSubspace_box` |
| General form with integer polynomials substituted | 11.4 | stated | `mem_vanishingSubspace_of_forall_mem_vanishingSubspace_box` |

All five are statable at the pins. The other 28 sections are lemmas of the routes (twist images, determinants, orders along ideals, weighted division, Noether normalisation with rational choices, the eliminant, the weighted elimination of coordinates, the radical with weights, the substitution map) and stay in the README.

**Definitions in `Suggested.lean`** (12, all with real bodies, no `sorry`'d data):

- the carrier of PolynomialsInWittCoordinates, written again because a roadmap's file imports no other roadmap's module: `Coord`, `wittPoint`, `wittComul`, `coeffOp`, `wittTranslate`, `coordWeight`, `vanishingSubspace`. I compared their bodies mechanically with the base package's `Suggested.lean` (board commit c198cb4): all 7 are identical; only the docstrings point to the base's sections;
- `derivativeIdeal` (J_c(Q), the ideal spanned by the D_I(Q) with w_1(I) ≤ c, base §2.4) and `weightOneEmbedding` (Φ, base §2.5), which the base README defines and its Lean file does not;
- the three bounds of the Conventions, `qualitativeEliminationBound`, `explicitEliminationBound` and `zeroEstimateBound`.

Three proved `example`s test the definitions: Λ(2, 2) = 42 (the iteration), B(1, 2, 1) = 25 and B(3, 0, 5) = 1 (the truncated subtraction), and Φ(x) = X_0³ in one variable of depth 2 at p = 3 (the exponent p^(dep − 1), not p^dep). The fully qualified names live under `TauCetiRoadmap.PolynomialsInWittCoordinatesPartII`, so none coincides with a declaration of the base (`TauCetiRoadmap.PolynomialsInWittCoordinates`).

## What the README could not support, and notions moved down

- Nothing the README states is beyond the pins; no headline is left unstated.
- Notions moved down from later roadmaps: none. Proposed Part IIs: none.

## The accepted review's non-blocking notes

| note | what it asked | disposition |
|---|---|---|
| C01 | the inclusion with Tau Ceti's weighted combinatorial Nullstellensatz is the other way | applied in the Summary ("the zero estimate in depth 1 is an instance of Tau Ceti's weighted combinatorial Nullstellensatz"), in the Scope bullet on 11.2, and in the Scope bullet on CharacterSumsOverFiniteFields ("the depth-1 case of 11.1 is an instance of its root count") |
| C02 | cite IntegralClosureOfIdealsAndReductions (Conventions) where 8.9 uses "reduction" | applied to the *Needs:* line of 8.9 and to the Dependencies of Layer 8; the supplier contract already listed it. `design/plan.json` stays as accepted, so its `suppliers` list is not extended |
| C03 | replace "(computed for p = 5 and 7)" in the second Check of 6.4 by the reason | applied: modulo X_1 the operator reads the coefficient of Y_0³ in (S_1 − X_1 − Y_1)³, whose only term of Y_0-degree at most 1 is −X_0^(p−1)·Y_0; recomputed at p = 13 and 17 (table below) |
| C04 | the plan's supplier entry says the base is "not yet in the merge order" | not applied: the brief keeps `design/plan.json` as the accepted design has it. The README says nothing of the kind; the base stands in the merge order before this roadmap |
| N01 | Layer 6 has no letters | applied: the Conventions say that Layer 6 has no lettered statements and is cited by section number |
| N02 | "Φ(x)" for Φ(x_1) in 7.8; "reals N, θ > 0 and θ′" in 11.4 | applied: "Φ(x_1)", and "reals N and θ′, and a real θ > 0" (the Lean statement has no sign condition on N or θ′) |
| Question 1 | DIE/GrpOver.lean and DIE/FiniteDimensionalIffFg.lean refused raw | both are readable at the same commit from the repository's blob pages, as the design report says it read them; no locator changed |
| Question 2 | why 11.2 is stated in constant depth | answered by a new Check of 11.4: for Ξ_l = y_l, ψ_Ξ is the twist of R(dep) into constant depth n (Mathlib `WittVector.coeff_frobenius_charP`), injective by 6.1, so the route of 11.4 at I = 0, θ′ = 0 gives Q = 0 for every dep ≤ n. The statement 11.2 itself stays as accepted |

Other changes to the design README: the Conventions gain a "Formal statements" bullet naming every Lean declaration, and the Bounds bullet names the three bound functions; each headline section ends with "Lean: `name`."; the library citations of the duplication sweep below.

## Duplication sweep

Searched by object in the pinned Mathlib and Tau Ceti, on main and at the heads of the open roadmap pull requests (`roadmaps grep` for ideals of derivatives, weighted-monic systems, eliminants, zero estimates on integer boxes, integer boxes, the weight-one embedding; the hits are GowersUniformityNorms boxes, ZeroDimensionalIdeals §4.2 (the univariate eliminant of a zero-dimensional ideal, another object), ArithmeticStatisticsPartI and PartIII (height boxes, a weighted monic Galois count), GenericDoublePointInterpolation §5.3 and RelativisticQuantumFieldTheory, none of them this roadmap's statements).

- **Removals:** none. No definition or theorem of this roadmap is stated in the pinned libraries or in another roadmap.
- **Citations added** (the routes now name what the pins already have):
  - Tau Ceti `TauCeti.exists_linear_normalization_of_finite` (`TauCeti/RingTheory/NoetherNormalization.lean`, infinite field, nontrivial algebra module-finite over the polynomial ring on a finite family; gives algebraically independent linear combinations and the Krull dimension) in step 2 of 8.2 and in 8.9, next to IntegralClosureOfIdealsAndReductionsPartII §8.3: for an algebra generated in degree one, a basis of the degree-one part is such a family and the linear combinations are again of degree one. Added to the *Needs:* lines of 8.2 and 8.9, the Dependencies of Layer 8, the Scope and the Tau Ceti contract.
  - Mathlib `MvPolynomial.degreeOf_mul_eq` (`Mathlib/Algebra/MvPolynomial/NoZeroDivisors.lean`, `[NoZeroDivisors R]`) in the route of 7.2 (divisors of an element of K[S]), and `MvPolynomial.totalDegree_mul_of_isDomain` in a new Check of 7.2 (the top-weight clause with all weights 1).
- **Ownership:** this roadmap owns J_c(Q)-elimination, weighted-monic systems, the eliminant, the weighted elimination of coordinates and the zero estimate on integer boxes; the base's Scope hands Layers 6–11 to it. Ownership against the open pull requests was checked through the search of their heads above; `scratch/overlaps.md` lists no open pull request that changes this roadmap and no dropped id.

## Supplier citations

Checked against the supplier as it is now: the base at its package head (board commit c198cb4; the section reader resolves all 143 references to its ids 1.1–2.6), IntegralClosureOfIdealsAndReductionsPartII §8.3 on main (graded Noether normalisation; degree-one parameters when the field is infinite and the algebra generated in degree one), IntegralClosureOfIdealsAndReductions on main (its Conventions define J ⊆ I to be a reduction when I^(n+1) ⊆ J·I^n for some n). Every library declaration added in this package was opened at the pin (file and hypotheses above); the 37 of the design were opened at the pins by the accepted review.

## Adversarial pass

Values computed by me; those marked (script) with an exact Witt-addition computation (ghost recursion over ℚ, reduction mod p) in the job's scratch directory, those marked (Lean) by `decide` or `simp` in the elaborated file.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: integer weights | depth 2, p = 3, X_0²X_1 | ‖a‖ = 2 + 3 = 5; w_1 = 2/3 + 1 = 5/3; p^m·w_1 = 3·5/3 = 5 | agree | none |
| Conventions: bounds | Λ(1,3), Λ(2,2), Λ(s,0); κ(1,1,1), κ(r,0,N), κ(0,m,N); B(1,1,M), B(1,2,1), B(3,0,5) | 12; 2 → 6 → 42 (Lean); 0; 4·1·1!·2 = 8; (r+2)N; 2N; 2M + 1; 1!·5² = 25 (Lean); 0!·1⁰ = 1 (Lean) | agree | Lean witnesses |
| Conventions: formal statements | carrier bodies against the base file; Φ in depth 2 | 7 of 7 bodies identical; Φ(x) = X_0³ at p = 3 (Lean), not X_0⁹ | agree | new bullet |
| 6.1 twist images | dep′ = 1, dep = 2 over 𝔽_p; Q = X_0, c = 1/2 and 1 | tw(X_0) = X_0^p; D_(kε_0)(X_0^p) = binom(p,k)·X_0^(p−k) = 0 for 0 < k < p; J_(1/2)(X_0) = (X_0), J_(1/2)(X_0^p) = (X_0^p); D_(pε_0)(X_0^p) = 1 at weight 1; X_1 not in the image | agree | none |
| 6.2 removing the top coordinate | Q = X_1 at p = 13; Q = X_1² at p = 3; Q = X_1⁵ at p = 5 | ∇_0X_1 = 12·X_0^12, det M = X_0^12, weight 12/13 = 2 − 14/13 (script); ∇Q = X_0²X_1, ∇²Q = 2X_0⁴ + 2X_0X_1, det M = X_0⁶, weight 2 = 6 − (4/3)·3 (script); ∇_0(X_1⁵) = 0 (script), det 0 | agree; γ < p needed | none |
| 6.3 lowering the depth | X_0⁶ at p = 3; X_0^(p−1) | ∇_0(X_0⁶) = 0 (script), k = 0, Q′ = X_0² of weight 2; ∇_0^(p−1)(X_0^(p−1)) = (p−1)! ≡ −1 | agree | none |
| 6.4 and its Lean statement | s = 0; N = 0; ι empty; a depth-0 variable | all depths 1, h = Q read in x_l, δ = γ; Λ(s,0) = 0, Q a nonzero constant, J_(2s)(Q) = R(dep), h constant; R(dep) = K, h = 1; Φ(x_l) = 0 would make h = x_l a junk solution, excluded by dep ≥ 1 (Lean `hdep`) | holds | Lean name |
| 6.4, second Check | Q = X_1³ at p = 13 and 17 | D_(2ε_1)Q = 3X_1; D_(3ε_0)Q ≡ 12·X_0^36 = −X_0^36 and 16·X_0^48 = −X_0^48 modulo X_1 (script) | agree for every p | C03 |
| 6.4, last Check | Λ(s,N) + 1 ≤ (N+1)^(2^s) | s = 1, N = 3: 13 ≤ 16; s = 2, N = 2: 43 ≤ 81 | holds | none |
| Layer 6 example | J_1(X_1²) over 𝔽_3 | generators X_1², X_0²X_1, X_0⁴ + X_0X_1, 2X_0³, 2X_1 (script), so (X_1, X_0³); Φ(x) = X_0³ | agree | none |
| 7.1 orders along an ideal | depth 1, q = (X); θ < 0; S = {(l,1)} | order > θ iff X^(⌊θ⌋+1) divides F; vacuous for θ < 0; D_(ε_0)X_1 = −X_0^(p−1) ∉ K[S] | agree | none |
| 7.2 (a) | ℤ/4ℤ; R = 0; F = X + X², G = 1 + X | (2X + 1)² = 1, top weight 0 ≠ 2; every F divides 0; FG = X + 2X² + X³, bottom 1 = 1 + 0, top 3 = 2 + 1 | domain and R ≠ 0 needed | library citations, new Check |
| 7.3 (b) | S = Γ; S = ∅ in depth 1; p = 2 over ℤ, S = {(l,0)} | identity; Taylor expansion; S_1(X, (0, Z_1)) = X_1 + Z_1, coefficient of Z_1 is 1 = D_(ε_1)X_1 | agree | none |
| 7.4 (c) | Q = X_1X_2 + X_2, b = ε_2 | c_b(Q) = X + 1; c_b(τ_⟨zε_1⟩Q) = X + z + 1 = τ_⟨z⟩(X + 1) | agree | none |
| 7.5 (d) | ρ = 0; characteristic 0, Q = X², q = (X) | 1 ∈ J^0, 1 ∉ q; J_1(X²) = (X², 2X) ⊆ (X); order-k Hasse derivative of X^(2ρ) is binom(2ρ,k)·X^(2ρ−k), 2ρ − k ≥ ρ ≥ 1 for k ≤ ρ | agree; ρ ≥ 1 needed | none |
| 7.6 (e) | characteristic 2, P = X²(X+1), q = (X); q = (X²), p = 5, P = X² | weight 3 ≤ 2θ for θ ≥ 3/2; D_1P = X² ∈ q, D_2P = X + 1 ∉ q, so θ < 2; G = X of order > 1/2; weight 2 ≤ 5/2 but X ∉ (X²) | agree; q prime needed | none |
| 7.7 (f) | 𝔽_p(u), X^p − u; 𝔽_2, X_1 in depth 2 | ∂(X^p − u)/∂X = 0, irreducible; ∇_0X_1 = X_0 (script) | agree; perfect needed | none |
| 7.8 (g) | G = X_0^(p+1); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1) at p = 5 | D_(ε_0)G = 6X_0⁵ = X_0⁵ = Φ(x); binom(6,4) = 15 ≡ 0, D_(1,4)G = 6X⁵ = X⁵ = Φ(x_1); I = (1,0): X⁵Y⁴ + 4X³Y⁶, not in the image of Φ | agree; maximality needed | N02 |
| 7.9 (h) | L = K; 𝔽_p ⊆ 𝔽_(p²) | λ = id, h′ = h; λ(α·h) = λ(α)·h | agree | none |
| 7.10 (i) | X_0^(p−1) ∈ J_(1/p)(X_1); c < 0 | A = −1 of weight 0 = (p−1)/p − 1 + 1/p; J_c = 0, empty sum | agree | none |
| 8.1 (a) | σ = ∅ | t, t² satisfy Y − X² | agree | none |
| 8.2 (b) | V = 0; A = L[x], V = K + Kx, e = 1; K = L = 𝔽_2, A = 𝔽_2[X,Y]/(XY(X+Y)) | V′ = 0, s = 0; L + Lx ⊆ Lx + L; A/(X) = 𝔽_2[Y], A/(Y) = 𝔽_2[X], A/(X+Y) = 𝔽_2[X], all infinite, so no v gives G_(s+1) = v·G_s; Tau Ceti's linear normalisation applies to G (G_0 = L ≠ 0, generated by a finite basis of G_1) | agree; K infinite needed | Tau Ceti citation |
| 8.3 definitions | one variable, u = 1, a = g | a monic polynomial of degree g; a_v·u_v = g > 0 forces u_v, a_v ≥ 1 | agree | none |
| 8.4 (c) | Z³ mod Z² + 3Z + 1; u = (1,2), a = (2,1); G = (Z_1 − Z_2, Z_2 − Z_1), g = 1 | Z³ = −3Z² − Z = 8Z + 3; standard monomials 1, Z_1, and Z_2² ≡ Z_1² ≡ Z_1; Z_2 has weight 1, not < 1, and Z_1 − c ∉ (Z_1 − Z_2) | agree; strictness needed | none |
| 8.5 (d) | F = Z_v^(a_v) | remainder Z_v^(a_v) − G_v, of weight ≤ g by hypothesis | agree | none |
| 8.6 (e) | F = X_y − X_v, G = X_y; F = X_y², G = X_y | X_v = G − F; (X_y², X_y) = (X_y) meets K[S ∖ {y}] only in 0 | agree; F irreducible needed | none |
| 8.7 (f) | φ = ∅; σ = φ = {v}, Θ(X) = X + Z, U = K, a = g = 1 | M = t·f₀ with f₀ ≠ 0; M = t, leading coefficient 1 | agree | none |
| 8.8 (g) | φ = ∅; weights (1,3), δ = 6; Layer 8 example | n_δ = 1; 7 + 4 + 1 = 12; columns (tX_v, t) and (−t²X_u, tX_v), N = t²X_v² + t³X_u, leading coefficient X_u of weight 1 ≤ γ·a = 2 | agree | none |
| 8.9 (h) | σ = ∅; J = (X², XY, Y²) | J = 0 or K, s = 0; J² = (X⁴, X³Y, X²Y², XY³, Y⁴) = (X², Y²)·J, s = 1 | agree | C02, Tau Ceti citation |
| 9.1 (a) | S = Γ; weights (1,3), bound 6; weights (1,3,9), bound 9 | k = 0, ρ = 1; 12 ≥ 36/6 = 6; 23 ≥ 729/162 = 4.5; ∏a_v = (γ+1)^k·p^(mk−Σj) ≤ μ^k·δ^k·p^(mk−Σj) ≤ μ^k·k!·ρ | agree | none |
| 9.2 (b) | y ∉ S; R(1,2), Q = X_1, δ = 1, μ = 2, S = Γ | J_c ⊆ J_(c+2δ); 0!·2¹ = 2 ≤ p; D_(ε_0)X_1 = −X_0^(p−1) ∈ J_2(X_1) ∩ K[X_0], w = 1/p ≤ 2 | agree | none |
| 9.3 (c) | m = 0; r = 0; Layer 9 example | P = Q, ρ = 1; R = K; D_(ε_1)X_1 = 1 ∈ J_3(X_1), P = 1 of weight 0 ≤ 1·1!·2·1 = 2 | agree | none |
| 10.1 (a) | J = (X), P = X², ρ = 2, c = 1; ρ = 1 | G = X of weight 1 ≤ 3; G = P | agree | none |
| 10.2 (b) and its Lean statement | m = 0; r = 0 (Fin 0); γ ≤ 2rm+1+r; r = m = N = 1 | κ = (r+2)N, h = Q; κ = 2N, R = K, h = 1; 1 ∈ J_(2rm+1+r)(Q); κ(1,1,1) = 8 so p ≥ 11; elaborated type: c = ↑(2rm+1+r), h over Fin r, `CharP K p` | holds | Lean name |
| 10.3 (c) and its Lean statement | dep constant m + 1; dep constant 1 with m ≥ 1 | tw = id gives 10.2; h = Q read in x_l, δ = γ ≤ N ≤ κ; Lean has card ι = r and 1 ≤ dep ≤ m + 1 | holds | Lean name |
| 11.1 (a) | θ = 0; B = 2p − 1, θ = 3/2, P = (X^p − X)² | constant with zero constant term; weight 2p ≤ 3p − 3/2, τ_⟨i⟩P = P with monomials of weights 2p, p + 1, 2, all > 3/2 | agree; B < p needed | none |
| 11.2 (b) and its Lean statement | d = 0; n = 0; M = 0; depth 1; Layer 11 example | R = K, a constant in V(1, θ) is 0; B(d,0,M) = 1; weight ≤ 0 gives a constant, hence 0; B(1,1,M) = 2M + 1; X_0^p − X_0 has weights 1 and 1/p, is fixed by τ_⟨i⟩, θ < 1/p forces M > p and B(1,2,M) = (4M+1)² > p | holds | Lean name |
| 11.2, second Check | grid {0,…,B}^d, κ_u = B + 1 | (B+1)^d points, distinct as B < p; g_u = X_u^(B+1) − ∏_(i≤B)(X_u − i) of degree ≤ B, weight ≤ B/(B+1) < 1; a monomial of total degree ≥ (B+1)(⌊θ⌋+1) > Mθ | agrees with the Tau Ceti hypotheses | C01 (Summary, Scope) |
| 11.3 ψ_Ξ | Ξ = y, dep = 1; Ξ = y, dep = n; d = n = 1, Ξ = y² | ψ(X_(l,0)) = X_(l,0)^(p^(n−1)) = Φ; identity; ψ(X_0) = X_0², e₀ = 2 | agree | none |
| 11.4 (c) and its Lean statement | e₀ = 0; θ′ < 0; M = 0 with Q a constant c; N < 0 | Ξ constant and V(1_T, θ′+θ) ⊆ V(1_T, θ′) as θ > 0; conclusion R(dep); c lies in V iff c = 0 or θ′ + θ < 0, which gives θ′ < 0; Q = 0 | holds with N, θ′ unrestricted | N02, Lean name |
| 11.4, new Check (mixed depths) | Ξ_l = y_l, dep ≤ n; dep = 1, n = 2, Q = X_0 | coordinate j of F^(n−dep(l))(v_l) is X_(l,j)^(p^(n−dep(l))) = tw(X_(l,j)); ψ(X_0) = X_0^p; route at I = 0, θ′ = 0 gives ψ(Q) = 0, tw injective (6.1), Q = 0 | holds | new Check |

Context of the Lean statements: every theorem carries its binders in its own signature (`[Fintype ι]` for 6.4 and 10.3, `[Finite ι]` for 11.4, `[Field K] [CharP K p]` everywhere; `p` and `[Fact p.Prime]` are the only section variables, and every statement mentions `p`). I put `#check @name` for the five theorems, the five new definitions and `coordWeight` in one scratch copy (the six other carrier definitions are the base's, compared body for body), elaborated it once and compared each type with the README statement: every hypothesis is present (the bound, the depth conditions, nonvanishing, homogeneity of weight γ ≤ N or weight ≤ Mθ, the box 0 ≤ ω_i ≤ B, the degree bound on Ξ, θ > 0, e₀N ≤ Mθ) and nothing changed.

## Elaboration

`lake env lean` on `packages/PolynomialsInWittCoordinatesPartII/Suggested.lean`, run from the content repository: exactly 5 warnings, each "declaration uses `sorry`" (lines 139, 153, 167, 181, 195, the five headline theorems), and no other message. The draft's import `Mathlib.Data.Real.Basic` gave a deprecation warning and was replaced by `Mathlib.Basic.Real.Basic`, the module the base imports. `#min_imports` reported "Imports are minimal". The file imports five Mathlib modules and no Tau Ceti module; its first line is `module`.

## Mechanical checks

- Dependency check (the brief's command):

      depcheck: 48 roadmaps, 162 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- Full gate on a scratch copy of the three files: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`; the one failure is "not a git repository", an artefact of the scratch copy.
- Worker checks: `board.file_problems` returns `[]` for each of the five package files; `additions.package_problems` returns `[]`; `gates.manifest_text_problems` returns `[]` for `sources.toml`.
- `roadmaps resolve`: one lead, "PolynomialsInWittCoordinates §2.5: no roadmap PolynomialsInWittCoordinates on main or in an open pull request", set aside: the base is a board package whose design is accepted, standing in the board's merge order before this roadmap. No Lean name found nowhere; the resolver does not check library names on this host, so `WittVector.coeff_frobenius_charP`, `MvPolynomial.degreeOf_mul_eq`, `MvPolynomial.totalDegree_mul_of_isDomain` and `TauCeti.exists_linear_normalization_of_finite` were opened at the pins by hand.
- The content repository's section reader (`gen_umbrella.Tree.refs`) on a scratch tree with this README, the base package README and the two IntegralClosure roadmaps: 143 references to the base, 58 own references, 7 to IntegralClosureOfIdealsAndReductionsPartII, 0 unresolved; every own reference points to an earlier section (0 forward or self references).
- The opening overview has no Lean identifier and no section locator.

## Sources

AAC26 only, the same key as the base. Its locators were rechecked for the three statements whose shape the Lean file follows (AAC26 FactorialCondition.lean, lines 24–27 for 11.2, 29–36 for 11.4, 38–41 for 10.2 of the worker's extraction): hypotheses as the README states them, over algebraically closed fields for 11.2 and 11.4 (this roadmap generalises to every field of characteristic p, as the sections say). The manifest's `version_note` now says that no identifier is reused and that the Lean definitions stating the source's formulas (the bounds, the ideal of derivatives) have its shape; it is 994 characters. Nothing is requested; no `needs-references.toml` was written. No source text is copied into the deliverables.

## Untrusted text

Nothing suspicious in the files read.
