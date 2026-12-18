# DESIGN-PolynomialsInWittCoordinates: design report

Deliverables: `packages/PolynomialsInWittCoordinates/design/README.md`, `packages/PolynomialsInWittCoordinates/design/plan.json`, and `packages/PolynomialsInWittCoordinates/sources.toml` (updated). No `needs-references.toml` was written: every cited text was read legally.

## What the design covers

Five layers, 29 sections, one per lettered statement of the target (`design.validate_plan` returns no problems; `design_summary`: "5 layers, 29 targets, 66 tests, 0 gaps").

- **Layer 1.** The ring R(dep) = K[X_β : β ∈ Γ(dep)] over any commutative ring, with weights, reversed weights, heights, digit degrees and reversed digit degrees. Points and integer points. The Hopf structure of ∏_l W_dep(l), identified with Tau Ceti's carrier. D_I, τ_y and V_y(ω, θ), with the laws (a)–(g).
- **Layer 2.** ∇_β and their p-th powers, polynomials killed by ∇_(l,0), the ideals J_c(Q), the weight-one embedding Φ, and Frobenius twists, (a)–(f).
- **Layer 3.** The Artin–Hasse exponential as a homomorphism over every ℤ_(p)-algebra (a′), Artin–Hasse residue sequences with existence (a) and non-uniqueness (b), and point elements.
- **Layer 4.** Group-like families and polynomials (a)–(d), lift data, and their existence (e), with a full route outline.
- **Layer 5.** Ann_N and coordinate duality data (a)–(c).

### Filed numbering → README sections

The consumers cite the filed letters, so the README keeps each letter in the heading of its section and says so in Conventions ("Lettered statements"; Layer 1(c) is 1.5).

| Filed | README |
|---|---|
| §1(a) | 1.1 |
| §1 definitions (R(dep), weights, spans, points, Δ) | 1.2, 1.3 |
| §1(b) with D_I, τ_y, V_y | 1.4 |
| §1(c), (d), (e), (f), (g) | 1.5, 1.6, 1.7, 1.8, 1.9 |
| §2(a), (b), (c), (d), (e), (f) | 2.1, 2.2, 2.3, 2.4, 2.5, 2.6 |
| §3(a′), (a), (b) | 3.1, 3.2, 3.3 |
| §3 point elements | 3.4 |
| §4(a), (b), (c), (d) | 4.1, 4.2, 4.3, 4.4 |
| §4 lift data (definition), §4(e) | 4.5, 4.6 |
| §5 definitions, (a), (b), (c) | 5.1, 5.2, 5.3, 5.4 |

New statements: 4.3(c′), the p-th power identity D_(s·ε_(l,i))^p = D_(s·ε_(l,i+1)) for every s ≥ 1 over rings with p·1 = 0. 4.3(c) also gains the clause D_I(T) = T_I·T for every I, and the p-th power identities for the coefficients of a group-like polynomial.

### The triage decisions G1–G8

- **G1 (carriers), followed.** One carrier: the polynomial ring on Γ(dep), with Δ defined as evaluation at X ⊕ Y, by transport through points as Tau Ceti does for one factor. 1.3 proves the identification once:
  - for each l the coordinate inclusion is a Hopf map from `TauCeti.WittGroup.coordinateHopfAlgebra`;
  - for ι = ι₁ ⊔ ι₂ multiplication is a Hopf isomorphism R(dep|ι₁) ⊗ R(dep|ι₂) ≅ R(dep), compatible with `TauCeti.AffineGroup.Product.pointsMulEquiv`.

  τ_y is `TauCeti.HopfAlgebra.rightTranslationAlgHom` (1.4); ∇_β is `TauCeti.Bialgebra.leftInvariantDerivation` (2.1); group-like polynomials are `IsGroupLikeElem` (4.1); and ∇_β T = T_(ε_β)·T is `TauCeti.Bialgebra.leftInvariantDerivation_apply_of_isGroupLikeElem` (4.3). Mathlib's `restrictSupport`, `Finsupp.weight` and weighted homogeneity apply directly, because the carrier is a single `MvPolynomial`. The twist uses `WittVector.frobenius` on the generic point; with p·1 = 0 that is X ↦ X^(p^m), the formula of `TauCeti.WittGroup.iterateFrobenius`.
- **G2, followed.** 1.1 states weighted homogeneity of Mathlib's `wittStructureInt` (root namespace at the pin, not `WittVector.`), with the weight bounds for non-homogeneous Φ by the same ghost induction.
- **G3, followed.** 3.1 is the homomorphism over every ℤ_(p)-algebra, by the logarithmic-derivative route over the torsion-free ring ℤ_(p)[ξ, η], and 3.2 is its reduction. The big-Witt comparison is a Check stated with `TauCeti.BigWitt.truncatedPowerSeriesEquiv`, not a second route, so QWittVectors is no supplier. The source proves exactly the truncated form of this route over ℤ_p-algebras (AAC26 AH/RangeCoeff.lean line 77; AH/Isomorphic.lean line 71).
- **G4, followed.** 2.3 holds over rings with p·1 = 0; 2.4 over every commutative ring; 2.5 over every ring, with p·1 = 0 for the last clause; 2.6 over rings with p·1 = 0; 4.3 over every commutative ring, with p·1 = 0 for the p-th powers; 4.4 over rings with p·1 = 0, with the spans additive subgroups (they are 𝔽_p-spans, and their K-spans give the K-form). 4.1 goes further than G4: the polynomial form holds over every commutative ring (below).
- **G5, followed.** 5.2 and 5.3 hold over every field of characteristic p. The infinite field of AAC26 AH/ExistsDep.lean (line 19: `[Infinite K]`) enters only through 4.2. 4.1 replaces 4.2 for the family D_I: commutativity and the group-like identity of T_N are the composition law 1.8, coefficient by coefficient. 5.4 keeps the infinite field of 4.6.
- **G6, followed.** 4.6 has a five-step route and a clause-by-clause verification. The source's construction (AH/ExistsLift.lean lines 18–25) applies:
  1. 4.2;
  2. 4.4 for dep⁺ (AH/EvalEqZero.lean line 28, `rangeIdentity`);
  3. the second group-like polynomial G = ∏_β ∏_(k≤j(β)) χ_(dep(l(β)))(F^(dep(l(β))−1−k) X_(l(β)), n_(β,s₀+j(β)−k)) (AH/Shift.lean lines 106–108);
  4. its factorisation (AH/DepShift.lean lines 38–41);
  5. ϱ = f∘(X_(l,j) ↦ ν_(l,dep(l)−1−j)) and ν_β = f(n_(β,s₀)) (AH/EvalEqZero.lean lines 60–65).

  The clauses: 1 from the grading; 2 from the coefficient comparison at X_(l,0)^(p^i) (AH/Shift.lean lines 153–155, AH/DepShift.lean lines 45–46, AH/InrGt.lean line 182) and the height lemma (AH/AffineHeightCondition.lean lines 103–107 and 122–123); 3 and 4 from χ(⟨z⟩)·χ(⟨−z⟩) = 1, the cut-off and ⟨p^j⟩ = V^j(1) (AH/Shift.lean lines 44–91; AH/DepShift.lean lines 79–82). The README states where the difficulty lies.
- **G7, followed.** "Artin–Hasse residue sequence", "integer point", "lift datum", "weight-one embedding". The ownership search found two more clashes, and the README avoids both: "duality datum" (EtaleDualityAndPerverseSheaves, AdjointFunctorsAndLocalizations) became "coordinate duality datum"; "isobaric" (automorphic isobaric sums, 50+ roadmaps) is called weighted homogeneity, with a Conventions note. No identifier of the source is reused, in the README or in the plan's proposed names.
- **G8, followed.** Checks of 1.5 and 1.8 use `MvPolynomial.hasseDeriv`, `MvPolynomial.eval_add_eq_finsum_hasseDeriv`, `MvPolynomial.hasseDeriv_mul` and `MvPolynomial.weightedIndex`. The weighted index is stated only for θ ≥ 0, since `weightedIndex` lies in ℝ≥0∞ and uses the reciprocals of the weights, which are all 1 here.

The triage asked whether the pin has the Leibniz rule for p-th powers of derivations. It does: Tau Ceti `Derivation.iterate_leibniz_of_natCast_eq_zero` and `Derivation.pPow` (TauCeti/RingTheory/Derivation/PPow.lean lines 162 and 174). Together with `TauCeti.Bialgebra.eq_leftInvariantDerivation`, they give the route of 2.2 that the README uses.

## Corrections to the target's wording

Found by recomputing every Check of the triaged target:

- **Sign of S_1.** The target's depth-2 Check has S_1 = ξ_1 + η_1 + ξ_0η_0. Over ℤ (Mathlib's sign) it is ξ_1 + η_1 − ξ_0η_0; the + holds only in characteristic 2. The README states both (Conventions; 1.1; 1.3).
- **Integer points.** ⟨1⟩, ⟨2⟩, ⟨3⟩ = (1, 0), (0, 1), (1, 1) holds over 𝔽_2 only; over ℤ they are (1, 0), (2, −1), (3, −3) (ghost check: 4 + 2·(−1) = 2 and 9 + 2·(−3) = 3). Likewise τ_⟨1⟩(X_1) = X_1 − X_0 over ℤ, and X_0 + X_1 in characteristic 2 (1.4).
- **∇_0 in depth 2.** ∇_0 = ∂_0 + X_0∂_1 for p = 2 is the characteristic-2 form; over any K, ∇_0 = ∂_0 − X_0^(p−1)∂_1 (2.1).
- **Non-ideal Check.** ω = −1 makes V_⟨0⟩(−1, −1/2) = K only in depth 1. In depth 2 with p = 3 it is span{1, X_0}, since X_0 has weight 1/3 < 1/2 (1.9).
- **2.5.** The homogeneity of Φ(f) holds for every dep, depth-0 variables included; only the value formula needs dep ≥ 1. The README states it so, with a negative Check.
- **5.2 Check.** "g(e_c(z)) = τ_⟨z⟩ for z = 0, 1, 2, 3" restates the theorem. It is replaced by a computation: g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩ on P_<2.
- **Depth-1 lift Check.** t_i = t_1^i/i! needs the coefficient identity of 4.2, so K must be infinite there (4.5).

## Adversarial pass

One row per statement. Notation: "d2p2" means one variable of depth 2 with p = 2.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: weights | d2, p = 3, X_0²X_1 | d = 2 + 3 = 5, d^rev = 2·3 + 1 = 7, w_1 = 5/3, w′_1 = 7/3, ht = 1/3 | consistent with w = d/p^(dep−1) and w′ = d^rev/p^(dep−1) | witness added |
| Conventions: Witt sign | p = 2 over ℤ and 𝔽_2 | S_1 = ξ_1 + η_1 − ξ_0η_0; 2 = (2, −1) over ℤ, (0, 1) over 𝔽_2 | target's + only in char 2 | both stated |
| 1.1 weighted homogeneity | p = 2, Φ = X_0 + X_1, X_0X_1, 1 | S_1 weights 2, 2 (degrees 1, 2); product coordinate 1 = x_1y_0² + x_0²y_1 + 2x_1y_1, weights 4; Φ = 1 gives 1, 0, 0 | holds; fails for ordinary degree | Checks added |
| 1.2 weights, P_<N | d2p2, N = 2; ι empty | {w_1 < 2}: 1, X_0, X_0², X_0³, X_1, X_0X_1 (a_0 + 2a_1 < 4); {w′_1 < 2}: 1, X_1, X_1², X_1³, X_0, X_0X_1 (a_0 + a_1/2 < 2); R = K | 6 = 6, ρ bijective | none |
| 1.3 Hopf structure | d2p2 over ℤ; n = 1 | antipode X_1 ↦ −X_1 − X_0² (ghost −(x_0² + 2x_1) = x_0² + 2y_1); over 𝔽_2 the sum (2x_0, 2x_1 + 2x_0²) = 0 | holds | none |
| 1.4 D_I, τ_y | d2p2 over ℤ and 𝔽_2; coordinatewise addition | D_(ε_0)X_1 = −X_0; τ_⟨1⟩X_1 = X_1 − X_0 over ℤ, X_0 + X_1 over 𝔽_2; coordinatewise model gives X_1 | wrong model excluded | Check added |
| 1.5 expansion | d2p2 over 𝔽_2, P = X_0X_1, y = ⟨1⟩ | τ(P) = X_0X_1 + X_0² + X_1 + X_0; D_(ε_0)P = X_1 + X_0², D_(ε_1)P = X_0, D_(2ε_0)P = X_0, D_(ε_0+ε_1)P = 1, all 1 at (1, 0); P(⟨1⟩) = 0 | coefficients agree | none |
| 1.5 depth 1 vs weightedIndex | θ < 0, θ ≥ 0 | V(1, θ) = R for θ < 0; for θ ≥ 0, the infimum over a nonempty set of naturals is attained | iff holds for θ ≥ 0 | restricted to θ ≥ 0 |
| 1.6 digit-degree law | d2p2; w_1(I) ≥ N | d(X_0) + d(ε_0) = 1 + 1 = 2 = d(X_1); a monomial of D_I(X^b) on P_<N would have w_1 < N − w_1(I) ≤ 0 | holds | none |
| 1.7 translation | depth 1, ω = −1; 𝔽_2 d2, ⟨3⟩ | τ_y(X) = X + y: weight 0 > −1; τ_⟨1⟩τ_⟨3⟩(X_1) = X_1 + 2X_0 + 2 = X_1 | ω ≥ 0 needed | negative Check |
| 1.8 composition | depth 1; d2p2 over ℤ | D_iD_j = binom(i+j, i)·D_(i+j); D_(ε_0)² = 2D_(2ε_0) − D_(ε_1): on X_1 −1 = 0 − 1, on X_0² 2 = 2 − 0 | holds | Check added |
| 1.9 ideals, congruence | depth 1, ω = −1; d2, p = 3; ℚ, p = 2 | V_⟨0⟩(−1, −1/2) = K (depth 1), span{1, X_0} (d2, p = 3); τ_⟨2⟩X = X + 2 ≠ X over ℚ; τ_⟨5⟩ = τ_⟨1⟩ over 𝔽_2 | depth-1 only; p·1 = 0 needed | Checks corrected |
| 1.9 ω_l = 0 clause | y = y′ ⊕ u, u on {ω_l = 0} | τ_u keeps d_l at u_l = 0 (1.7), so it keeps w_ω of each monomial | holds | route added |
| 2.1 ∇_β | d2 over ℤ, p = 2, 3; ∂_0 | ∇_0X_1 = ∂_(Y_0)S_1 at Y = 0 = −X_0^(p−1); (id ⊗ ∂_0)ΔX_1 = −X_0 ⊗ 1 ≠ Δ(∂_0X_1) = 0 | coordinate partial not invariant | Check added |
| 2.2 p-th powers | 𝔽_2, 𝔽_3 in d2; ℚ, p = 2 | (∂_0 + X_0∂_1)²: X_1 ↦ 1, X_0 ↦ 0; ∇_0³X_1 = −2 = 1 in 𝔽_3; multilinear coefficient −(p−1)!: −1 for p = 2, −2 for p = 3, both ≡ 1; over ℚ ∇_0²(X_0²) = 2 | p·1 = 0 needed | negative Check |
| 2.3 kernel of ∇_(l,0) | ℤ, d2, ghost w_1; 𝔽_2, d2 | ∇_0(X_0^p + pX_1) = pX_0^(p−1) − pX_0^(p−1) = 0 with X_1 to the first power; ker ∇_0 = 𝔽_2[X_0², X_1²] | p·1 = 0 needed | negative Check |
| 2.4 J_c | c < 0, c = 0; d2 over 𝔽_2, Q = X_1 | J_c = 0 for c < 0; J_0 = (Q); J_(1/2)(X_1) = (X_1, X_0) ∌ 1 = D_(ε_1)X_1 ∈ J_1 | holds | none |
| 2.5 Φ | d2, p = 2, y = 2; dep(l) = 0 | Φ(x) = X_0², weight 2·(1/2) = 1; value 4 over ℤ vs 0 = 2 over 𝔽_2; dep 0 gives 0 ≠ y | value formula needs dep ≥ 1 and p·1 = 0 | homogeneity for every dep |
| 2.6 twist | dep′ = 1, dep = 2 over 𝔽_p; dep′ = dep | D_(pε_0)(X_0^p) = 1 = tw(D_(ε_0)X_0); D_(ε_0)(X_0^p) = 0; weight p·p^(−1) = 1 = weight of X_0 in depth 1 | holds | none |
| 3.1 b_m integral | p = 2, 3 | p = 2: 1, 1, 1, 2/3, 2/3, 7/15 (2b_2 = 2, 3b_3 = 2, 4b_4 = 8/3, 5b_5 = 7/3); p = 3: 1, 1, 1/2, 1/2 (3b_3 = 1/2 + 1) | denominators prime to p | none |
| 3.1 homomorphism | p = 2, [1] ⊕ [1] over ℤ_(2) | (2, −1); E_2(2t)E_2(−t²) = (1 + 2t + 4t²)(1 − t²) ≡ 1 + 2t + 3t² = E_2(t)²; coordinatewise (2, 0) gives 1 + 2t + 4t² | holds; wrong model excluded | Check added |
| 3.1 big Witt comparison | ghost series | t∂_t log ∏(1 − a_dt^d)^(−1) = Σ_n w_n(a)t^n; t∂_t log AH = Σ_m w_m(ξ)t^(p^m) | w_(p^m)(a) = w_m(ξ), others 0 | Check with Tau Ceti names |
| 3.2 residue sequence | p = 2 modulo ν⁴; c = 1, 1, 0, 0 | χ_2 = 1 + ξ_0ν + (ξ_0² + ξ_1)ν² + ξ_0ξ_1ν³; degree 3: s_0s_1 = ξ_0ξ_1 + ξ_0η_1 + ξ_0²η_0 + η_0ξ_1 + η_0η_1 + ξ_0η_0² equals the product; without c_2 the terms ξ_0²η_0 + ξ_0η_0² are missing | holds; non-example fails | Checks added |
| 3.2 API χ^(p^n) = 1 | char p, x^(p^n) = 0 | (Σ c_ix^i)^(p^n) = Σ c_i x^(ip^n) = c_0 = 1 | holds | none |
| 3.3 second sequence | p = 2 | E(X)E(X²): X² coefficient b_2 + b_0b_1 = 2, X³ coefficient b_3 + b_1b_1 = 5/3, so c′ = 1, 1, 0, 1; c′_p = c_p + 1 | differs at index 2 | none |
| 3.4 point elements | depth 1; d2p2, char 2, z = 2 | χ_2((0, 1), ν) = 1·(1 + ν² + ν⁴ + 0·ν⁶); e_c(2) = (1 + X_0² + X_0⁴)(1 + X_1² + X_1⁴) | holds | Check added |
| 4.1 D_I group-like | depth 1, N = 2; 1 + νX | val = 1 + y∂ = τ_y; (1 + νX)(1 + νY) − (1 + ν(X + Y)) = ν²XY | holds; ν² = 0 characterises | none |
| 4.2 infinite field | K = 𝔽_p, E = 𝔽_p[e], t = (1, e, −e at p) | val_t(y) = 1 + (y − y^p)e = 1 on 𝔽_p; T(X)T(Y) − T(X + Y) = e²(X − X^p)(Y − Y^p) | infinite K needed | negative Check |
| 4.3 grading, p-th powers | χ_2(X, ν), ν^(p²) = 0; ℚ[ν]/(ν²), T = 1 + ν·w_1 | T_(ε_0) = ν, T_(ε_1) = ν^p; over ℚ T_(ε_0) = 0, T_(ε_1) = pν | p·1 = 0 needed | negative Check |
| 4.4 factorisation | depth 1, M = 1; d2p2 on P_<2, M = 2 | ν_0 = ∇_0, ν_1 = D_(2ε_0) + ∂_1 (X_0² ↦ 1, X_0³ ↦ X_0, X_1 ↦ 1, X_0X_1 ↦ X_0 + X_0 = 0); X_0² coefficient ν_0² + ν_1 = D_(2ε_0); X_0X_1 coefficient ν_0³ = ∇_0∂_1 = D_(ε_0+ε_1) (both X_0X_1 ↦ 1, rest 0); ν_1² = 0, ν_1⁴ = 0 | holds; hypothesis M = 2 true since d ≥ 4 gives w_1 ≥ 2 | Check added |
| 4.5 lift data | every depth 0; depth 1, s₀ = 0 | clause 2: 1 − 1 = 0 ∈ empty sum; clause 3: J = e(z) ∈ K, difference 0 in Span(empty predicate) = 0; depth 1: c_i·t_1^i = c_i·i!·t_i = t_i | holds; depth-1 Check needs K infinite | hypothesis added |
| 4.6 existence | depth 1, s₀ = 0; clause 3 bound | T = G = χ_1(X, t_1); Σ_(i<s₀) (p^(j+1) − 1)p^i ≤ p^(s₀+j)·p/(p − 1) ≤ 2p^(s₀+j); s ≠ ε_(l,j) with d^rev(s) = d^rev(ε_(l,j)) forces support above j: an index j′ < j alone exceeds the total, and j′ = j forces s = ε_(l,j) | heights strictly larger | route written |
| 5.1 datum | N ≤ 0; depth 1 | P_<N = 0, all clauses trivial; w = w′ = total degree | holds | none |
| 5.2 duality map | depth 1, N ≤ p and N > p; d2p2, N = 2 | π(X^a)(Q) = a!·Q_a, a! ≠ 0 for a_l < p; p! = 0 kills X^p; π: 1, X_1, X_1², X_1³, X_0, X_0X_1 ↦ Q_1, Q_(X_0), Q_(X_1), Q_(X_0X_1), Q_(X_0²) + Q_(X_1), Q_(X_0³) (D_(2ε_0)∇_0 = D_(3ε_0) + D_(ε_0+ε_1), n = 3 and 1); X_0², X_0X_1², X_1⁴ ↦ 0; g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩ (X_1 ↦ X_1 + 1, X_0X_1 ↦ X_0X_1 + X_0) | degrees match (i); N ≤ p needed | Checks, Examples |
| 5.3 existence | d2p2, N = 2 | span{w′_1 < 2}: 1, X_0, X_1, X_0X_1, X_1², X_1³; P_<2 has six monomials | dimensions 6 = 6 | none |
| 5.4 with lifts | every depth 0 | π_N an isomorphism K → K* for 0 < N ≤ p; lift datum of 4.5 | holds | Check corrected |

Context and generality: every statement that needs p·1 = 0, an infinite field, a field, N ≤ p, ω ≥ 0 or dep ≥ 1 carries the hypothesis in its README sentence and in its plan `hypotheses`. The plan's names are proposals; no `Suggested.lean` exists at this stage, so the README backticks only library declarations. All 61 distinct backticked names were checked at the pins by a declaration grep (scratch `checknames.py`); this caught `wittStructureInt`, which is in the root namespace.

## Notions moved down, Part IIs, gaps

- **Moved down:** none. The only roadmap input is PadicDifferentialEquationsAndRigidCohomology §RD.1.63, on main.
- **Part IIs:** none proposed. Elimination and the zero estimate are PolynomialsInWittCoordinatesPartII, a separate target with its own triage.
- **Gaps:** none. `gaps: []`.

## Ownership against open work

The brief names 48 open roadmap pull requests; their titles are all far from this subject. `roadmaps grep -i --limit 100000` over main and the 412 open heads found no owner of these objects:

- "Artin.Hasse": only integrality uses, in PadicDifferentialEquationsAndRigidCohomology, PeriodsAndSpecialValues and two Lubin–Tate roadmaps;
- "group.like polynomial", "digit degree", "Witt structure polynomial": no hits;
- "invariant derivation": formal groups and Lie groups, unrelated;
- "duality datum", "residue sequence", "isobaric": other meanings, handled under G7;
- "Witt vector group": one passing mention in AdditivePolynomialsAndWoundUnipotentGroups.

The board package index lists no package under review. `roadmaps overlaps PadicDifferentialEquationsAndRigidCohomology` shows one open revision, #4629. At its head, RD.1.63 is unchanged (heading at line 3337 of `roadmaps show --pr 4629`), and it drops no id that this design cites.

## Sources

AAC26 only, at commit 91ea0fd. All 29 cited files are in the worker's cache, read through the sources service in the triage, and were re-read for this design. DIE/GrpOver.lean is the blob-page extraction, so its line numbers differ from the repository's. None has `sorry`. Witnesses (worker extraction lines):

- WCP/DepRestrictSupport.lean: weights line 38, digit degree line 42, Δ line 77, D_I line 81, τ_y line 85, V_y line 89.
- WGR/AffineHeight.lean: reversed weight line 18, height line 20, group-like family lines 31–36, duality datum lines 49–57, lift datum lines 60–71.
- AH/WittVectorRangeCoeffToZModData.lean: χ_n and the predicate, lines 17–25.
- AH/Submodule.lean: D_I T = T_I·T line 31, the coefficient p-th powers lines 43–53, the infinite-field passage line 73, D_(sε)^p over infinite fields lines 99–101.
- AH/DepExpand.lean: factorisation lines 207–210, point elements lines 250–252.
- AH/EndDep.lean: D_I = 0 on P_<N for N ≤ w_1(I), line 16; the duality map lines 65–71.

The manifest's `cited_for` now lists the 29 section ids, and its notes no longer refer to the brief. `sources check`: 0 problems; `gates.manifest_text_problems`: none. Nothing was requested and nothing is missing.

## Checks run

- Dependency gate, as in the brief:

  ```
  candidate: PolynomialsInWittCoordinates is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
  depcheck: 46 roadmaps, 152 edges, 0 problem(s)
  ```

  There is no UPWARD and no CYCLE line. The one roadmap supplier is on main.
- Full gate on a scratch copy, with a placeholder `Suggested.lean` and `metadata.toml`: every check is 0 except `git=1` (a scratch tree is not a repository) and `depcheck=1` ("NOT IN ORDER", expected at the design stage). The first run had `tex=3`, from `1_{l}` in 4.5 and 4.6; it was rewritten `1_(l)` in the README and the plan.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It does not check library names on this host, so they were grepped at the pins as above.
- Reader check of the `*Needs:*` and Dependencies lines, with `gen_umbrella.Tree.refs` on a scratch tree: 84 internal references, all to earlier sections, none forward or to itself. The only external edges are to PadicDifferentialEquationsAndRigidCohomology §RD.1.63. The Scope's comparison bullets (DiophantineApproximationAndTranscendence, QWittVectors, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ReductiveGroups) at first carried section numbers and so made reader edges to roadmaps this one does not use. They now name the roadmaps without section ids.
- `design.validate_plan`: no problems.

## Untrusted text

No fetched file, roadmap or issue text asked for any action outside the job. No suspicious passage was found.
