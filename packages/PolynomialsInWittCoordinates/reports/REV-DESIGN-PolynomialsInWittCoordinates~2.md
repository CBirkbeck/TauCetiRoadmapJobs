<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39107#issuecomment-7857965642 -->
Review (claude) of d11457d

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: the digit-degree headline and the factorisation 4.4. Headlines 2.2 (rings with p·1 = 0), 3.1 (power series over every ℤ(p)-algebra) and 5.2–5.3 (finite fields) exceed its hypotheses, and no refereed source is cited; I searched for none. Field: algebra. Fit: directly on Tau Ceti's Witt-group Hopf algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 1 source (Lean declarations of AAC26 against the README's prose), none shared; largest share AAC26, 29 of 29 sections with a locator; contents compared with AAC26's four directories: independent.

**Research link:** the layers are the Witt-coordinate polynomial calculus that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses in its abc, Roth and subspace arguments (ExplicitBoundsAssembly/HradNotLt.lean applies the weight-one embedding at integer points); rests on the README's consumers and the AAC26 files read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and three headline statements are stated beyond the hypotheses it carries, with no refereed source. The design is accepted: both findings of round 1 and its four small corrections are repaired, the repaired passages and the 15 sampled targets hold against the source files and under recomputation, and no statement, Check or route sentence I tested is false. There are two small corrections (both about what the source file states, not about the mathematics) and one format note, none blocking.

## C01 — The source file cited in 2.2 and 4.3(c′) proves the step identity for the operators, but states the vanishing at the top coordinate only for coefficients of a group-like polynomial.

A reader who opens AAC26 AH/Submodule.lean for "∇_(l,dep(l)−1)^p = 0" (2.2) or "D_(s·ε_(l,dep(l)−1))^p = 0" (4.3(c′)) does not find it. The file has ten theorems. For the operators D it has `finsuppIdentity_21` (AAC26 AH/Submodule.lean line 99: D_(s·ε_(l,i))^p = D_(s·ε_(l,i+1)) under i + 1 < dep(l), K an infinite field with `CharP K p`) and the power lemma `powMemSubmodule_3`. The vanishing is `coeffEqZero_16` (line 52), a statement about T_(s·ε_v)^p for a group-like polynomial T over a ring A with p·1 = 0 and s ≠ 0. A search of the 28 cited files of the development for an identity "D … ^ p = 0" found none; AH/Conj.lean `sIdentity_4` uses only the step identity.

Both README statements are true: the route of 2.2 gives the value 0 at the identity when j + 1 = dep(l), and 4.3(c′) follows from 4.3(c) applied to T_N of 4.1. The smallest change is in the two locators: in 2.2, "which proves the step ∇^p ↦ next coordinate for every s over infinite fields of characteristic p, and the vanishing at the top coordinate for coefficients of group-like polynomials; the vanishing for the operators is this roadmap's"; the same clause in 4.3(c′).

## C02 — The manifest lists 4.4 among this roadmap's generalisations "over commutative rings", but the source's statement already has that generality.

A commutative ring A with p·1 = 0 is an algebra over the field 𝔽_p. AAC26 AH/DepExpand.lean `DepConstantCoeffDepData.appIdentity_2` (line 207) takes any field K with `CharP K p` (no infinitude) and any commutative K-algebra A, with ν_(l,i) in the K-span of the coefficients of digit degree p^i·ε_l; at K = 𝔽_p the K-span is the additive subgroup, which is the statement of 4.4 word for word (the zero ring is trivial). So the `version_note` of `sources.toml` credits to the roadmap a generality the source has; the README's own locator for 4.4 ("over K-algebras for a field K of characteristic p; the route through 2.3 and 4.3 is this roadmap's") is accurate. Remove 4.4 from the list of generalisations in the note; a clause in the 4.4 locator that K = 𝔽_p gives every ring with p·1 = 0 would help the reader. This matters to the humans who read the scope: of the four headlines, the factorisation is carried by the source as stated.

## N01 — The third headline of the Summary writes χ_(dep(l))(F^i X_l, ν_(l,i)) before χ, F^i X_l or the residue sequence c are introduced; "for any Artin–Hasse residue sequence c (defined in Layer 3)" would let it be read cold.

## Round 1, item by item

- **F01 (1.9, powers and strict bounds): repaired.** The clause now reads "A k-th power multiplies the bound by k, for ≤, ≥ and homogeneity with every k ≥ 0 and for < and > with k ≥ 1", with the negative-control Check added. Recomputed: X has weight 1; X⁰ = 1 has weight 0, not < 0 and not > 0; X² has weight 2 < 4 and > 1.
- **F02 (3.4, first Check): repaired.** It now begins "For an Artin–Hasse residue sequence c, in depth 1 and characteristic p" and carries the control c = (1, 0, 0, …) with e_c(z) = 1. The first Check of 3.2 was restricted the same way.
- **C01 (locator of 1.6): repaired.** "WCP/PderivEqZero.lean for the law; …" The law is `addIdentity_12` there (line 180), over a commutative ring.
- **C02 (primed letters): repaired.** "A primed letter, as in (a′) or (c′), marks a statement added next to the one with the same letter."
- **C03 (needs lines): repaired.** 4.5: "*Needs:* 1.2; 4.1."; 5.1: "*Needs:* 1.2; 1.4; Mathlib `Module.Dual`, `Submodule.dualAnnihilator`."; 2.2 and 4.3 now list `WittVector.verschiebung` and `WittVector.teichmuller`.
- **C04 (generality notes): repaired** for 4.3(c), 1.8, 2.5 and 4.5 ("over every commutative ring A, with p·1 = 0 in A for the p-th powers"; "over infinite fields, so that the powers over every commutative ring are this roadmap's"; "over fields"; "over a field K"). Each was checked against the `variable` lines of the cited file. What is left of this pattern is C01 and C02 above.
- **N01: applied** (4.4 names `TauCeti.WittGroup.iterateFrobenius`, with a contract entry). **N02: applied** (the plan's 4.5 has "K a commutative ring"). **N03: declined** by the author with reasons; it was an offer.

The pattern of F01 (a clause at exponent or index 0) was looked for again: (D_I)^0 = D_0 with d(0) = 0·d(I); ∇^0 Q = Q ∈ J_0(Q); χ_n = χ_m at m = 0 reads χ_n(ξ, 0) = 1; 4.3 says s ≥ 1 where s = 0 would fail for the top coordinate. The pattern of F02 (a Check under the weaker of two hypotheses on c) was looked for in every Check that uses 1/i!: 4.4, 4.5, 4.6 and 5.2 all stand under "Artin–Hasse residue sequence" or "c of 3.2".

## Verified sound

**Principles.** No route-specific shortcut: statements are over commutative rings where the proofs allow, and the infinite-field hypothesis stays only in 4.2, 4.6 and 5.4 (the Check of 4.2 over 𝔽_p shows it is needed there). No re-planned roadmap, one supplier on main, no algorithm, no copied passage. A design has no Lean file: this lane does not elaborate and nothing was elaborated.

**Dependency check.**

    candidate: PolynomialsInWittCoordinates is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 154 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap, no "must provide" line, no supplier addition; the plan's `gaps` is empty.

**Supplier citations.** No section changed by the repair cites another roadmap; the one citation was resolved again on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes, on main (`### RD.1.63 Artin–Hasse integrality`) | yes | E_p and its inverse lie in ℤ_p[[X]] for every prime p; 3.1(i) uses the integrality of E_p only |

**Library declarations at the pins.** All 62 backticked declaration names of the README were resolved again. Opened this round, with what was read: `TauCeti.WittGroup.iterateFrobenius` (TauCeti/Algebra/AlgebraicGroup/WittGroup/Frobenius.lean: a morphism of `coordinateHopfAlgebra p n R` under `[CommRing R]` and `[CharP R p]`, with X_i ↦ X_i^(p^m) by `iterateFrobenius_hom_X`, as 4.4 says); `TauCeti.WittGroup.coordinateHopfAlgebra`, `coordinateHopfAlgebra_comul_X`, `pointsMulEquiv` (WittGroup/Basic.lean); `TauCeti.Bialgebra.eq_leftInvariantDerivation` (hypotheses: the value at the counit and Δ∘D = (id ⊗ D)∘Δ, which is how the route of 2.2 uses it), `comul_iterate_leftInvariantDerivation`, `leftInvariantDerivation_apply`; `Derivation.iterate_leibniz_of_natCast_eq_zero` (hypothesis `(p : A) = 0`), `Derivation.pPow` (under `ExpChar A p`); `TauCeti.Bialgebra.leftInvariantDerivation_apply_of_isGroupLikeElem` (D g = d(g)·g, the form of 4.3); `TauCeti.HopfAlgebra.rightTranslationAlgHom_apply` (the point applied to the second tensor factor); `TruncatedWittVector.algHomEquiv`; `TauCeti.Bialgebra.TensorProduct.includeLeft`, `includeRight`; `TauCeti.AffineGroup.Product.pointsMulEquiv`; `MvPolynomial.hasseDeriv`, `hasseDeriv_mul`, `eval_add_eq_finsum_hasseDeriv`, `MvPolynomial.weightedIndex` (an infimum in ℝ≥0∞ over the orders d with nonzero Hasse jet of the weight Σ d_j/r_j, so with r = 1 it exceeds θ exactly when every jet of order ≤ θ vanishes, as the Check of 1.5 says); Mathlib `IsGroupLikeElem` (counit 1 and Δ a = a ⊗ a, matching "T(0) = 1 and T(X ⊕ Y) = T(X)·T(Y)" of 4.1). The README has no backticked name of its own.

**Sources: the seeded sample.** No locator is flagged as unverified. All 28 cited AAC26 files are available at the manifest's commit; I read the files of the 15 sampled targets. Declarations found, by target:

- 1.1: WCP/DepRestrictSupport.lean `natDegreeBound` (line 38), `mapDomainEqDegree` (line 42): the weights p^(j+1)/p^dep and the digit degree with weights p^j. The file has no weighted-homogeneity statement, as the README says ("the weighted form is this roadmap's").
- 1.4: DepRestrictSupport.lean `D` (line 81, the coefficient of Y^I of the evaluation at X ⊕ Y), the translation (line 85, evaluation at y ⊕ X), the vanishing subspace (line 89, the preimage of the strict span), integer points (line 93); WCP/PderivEqZero.lean `depEqOne` (D_0 = 1), `depEqAlgHom` (τ_0 = id), `trdegIdentity_2` (τ_(y+y′) = τ_y∘τ_(y′)), `depIdentity_38` (τ_y∘D_I = D_I∘τ_y). K a commutative ring. Holds.
- 1.7: PderivEqZero.lean `existsSupport` (line 281): d(a) ≤ d(b) with equality where y_l = 0. Holds.
- 1.8: PderivEqZero.lean `mulEqHasAntidiagonal` (Leibniz), `mulEqDepIdentity` (line 217: the sum over d(L) = d(I) + d(J) with coefficient the I-coefficient of D_J(X^L)), `commuteInProof_19`; AH/Submodule.lean `powMemSubmodule_3` under `[Field K] [Infinite K]`, as the repaired locator says. Holds.
- 1.9: PderivEqZero.lean `depIdentity_27` (equal truncations give equal translations), `wittVectorIdentity_5` (congruent integers, `CharP`). Holds.
- 2.1: PderivEqZero.lean `finsuppIdentity_18` (line 298: value 1 at u = v, 0 in another variable or at lower index, otherwise supported on lower coordinates of the same variable), `finsuppEqElimInr` (the triangular sum); AH/Conj.lean `finsuppEqPderiv` (the top coordinate). K a commutative ring. Holds.
- 2.2: AH/Submodule.lean `finsuppIdentity_21`. Holds for the step identity; see C01 for the top coordinate.
- 2.4: DIE/IdealDep.lean `idealDep`; DIE/Comp.lean `idealDepBound`, `qMemIdealDep`, `idealDepMembership`, `powMemIdealDep`; DIE/GrpOver.lean `idealDepBound_2`. `[Field K]`, as the README says. Holds.
- 2.5: DIE/GrpOver.lean `grpOver` (line 602), `grpOverMemSubmoduleDep` (homogeneous of degree δ gives 1-weight δ, with every depth ≥ 1); ExplicitBoundsAssembly/HradNotLt.lean (line 14: the value f((z_l^(p^m))_l) at integer points for constant depth m + 1). Holds; the README's depth-0 convention Φ(x_l) = 0 agrees with the source's definition (0^(p^0) at a missing coordinate).
- 2.6: GrpOver.lean, the twist (line 598), its value on coordinates (line 620, `CharP`), `depEqGrpOver` (tw∘Φ = Φ with dep′ ≥ 1), `depMemIdealDep` (the ideal clause). Holds. The third bullet (D_I∘tw) is not a named statement of the file; it was checked by computation (table).
- 3.3: AH/WittVectorRangeCoeffToZModData.lean has the product (line 17) and the predicate (line 21: c_0 = c_1 = 1 and multiplicativity for p·1 = 0, ν^(p^n) = 0), and existence; the non-uniqueness is the README's, as it says. Holds.
- 4.5: WGR/AffineHeight.lean, the structure at line 60, compared field by field with clauses 1 to 4 (the ordering as a duplicate-free list of all β; equal reversed weights for every l and strictly larger height; the bounds 2p^(s₀+j(β)) and Σ d_β/p^(s₀+j(β)) ≥ p; f with constant coefficient 1 evaluated at ν_β^(p^(j(β)))). Agrees. `[Field K]`, as the repaired locator says.
- 5.2: AH/EndDep.lean `submoduleEqDep` (line 65: `[CharP K p] [Infinite K]`, N ≤ p, both clauses as in (i) and (ii)); AH/Gen.lean `gen` (the reversal in g), `genEqDep`; AH/DepRestrictSupportEqSpan.lean `depEqSubmodule` (annihilator of a monomial span), `linearMapEqDep` (the kernel from two images). Holds.
- 5.3: AH/ExistsDep.lean `existsDep` (infinite field). Holds; the five fields of the duality structure (AffineHeight.lean line 49) agree with 5.1.
- 5.4: AH/LiftIdentity.lean `liftIdentity_5`: one pair (π, e) for all E, s₀ and t with the cut-off p^(s₀+j(β)+1). Holds.

**Adversarial pass.** Values computed on each side; "depth 2" means one variable of depth 2.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, general Φ | p = 2, Φ = X + X², n = 1 | 2φ_1 = Φ(x_0² + 2x_1) − (x_0 + x_0²)², so φ_1 = x_1 + 2x_0²x_1 + 2x_1² − x_0³, weights 2, 4, 4, 3, all in [p^n, deg Φ·p^n] = [2, 4] | agrees | none |
| 1.1, Φ = 1 and S_n | n = 1 | φ = (1, 0, …), weight 0; a weight-p^n monomial containing an index-n variable is that variable alone, and S_n(ξ, 0) = ξ_n removes pure-ξ monomials | agrees | none |
| 1.4 (b) | p = 2, depth 2, over ℤ and 𝔽_2 | ghost: ⟨2⟩: 4 + 2x_1 = 2, x_1 = −1; ⟨3⟩: 9 + 2x_1 = 3, x_1 = −3; τ_⟨1⟩(X_1) = X_1 − X_0; over 𝔽_2 X_1 + X_0; Δ(D_I P) = coefficient of Z^I in P(X ⊕ Y ⊕ Z) = Σ_J D_I(D_J P)·Y^J | agrees; Δ∘D_I = (D_I ⊗ id)∘Δ | none |
| 1.7 (e) | ω = −1, depth 1; 𝔽_2 depth 2 | τ_y(X) = X + y has the monomial 1 of weight 0 > −1; ⟨3⟩ = (1, 1); τ_⟨1⟩(X_1 + X_0 + 1) = X_1 + X_0 + X_0 + 1 + 1 = X_1 | agrees | none |
| 1.8 (f) | p = 2, depth 2, ℤ; depth 1 | d(L) = 2 only for 2ε_0, ε_1; n = 2, −1; on X_1: −1 = −1; on X_0²: 2 = 2; depth 1: binom(i + j, i) | agrees | none |
| 1.9 (g), repaired clause | X, γ = 2 and 1/2, k = 0, 1, 2; ω = −1 with p = 3 | k = 0: weight 0 ≮ 0, ≯ 0; k = 2: 2 < 4, 2 > 1; (−1)-weights of 1, X_0, X_0², X_1 are 0, −1/3, −2/3, −1, so V_⟨0⟩(−1, −1/2) = span{1, X_0}; ⟨4⟩ = V²F²(1) = (0, 0, 1, …) | agrees | none |
| 1.9, third clause | any real ω | τ_u keeps d_l where u_l = 0, so keeps w_ω of each monomial; τ_(−u) inverts it; τ_y = τ_u∘τ_(y′) | holds without ω ≥ 0 | none |
| 2.1 (a) | depth 2, any p | coefficient of η_0 in S_1 at i = p − 1: −(binom(p, p−1)/p)·ξ_0^(p−1) = −ξ_0^(p−1); (id ⊗ ∂_0)Δ(X_1) = −X_0 ⊗ 1 ≠ 0 | agrees | none |
| 2.2 (b) | p = 2, 3; ℚ; top coordinate | p = 3: −X_0², −2X_0, −2 ≡ 1; coefficient of y_1⋯y_p in (Σy^p − (Σy)^p)/p is −(p − 1)! ≡ 1; ℚ: ∇_0²(X_0²) = 2, ∇_0²(X_0) = 0; depth 2, 𝔽_2: ∇_1² = ∂_1² = 0 | agrees | C01 (locator) |
| 2.4 (d) | 𝔽_2, depth 2; c < 0 | D_I(A·D_K Q) = Σ D_(I′)(A)·D_(I″)D_K(Q) with w_1(L) = w_1(I″) + w_1(K); J_(1/2)(X_1) = (X_1, X_0); J_1(X_1) ∋ 1; no I has w_1 < 0 | agrees | none |
| 2.5 (e) | depth 2, y = 2; depth 0 | weight p·p^(−1) = 1; 4 ≠ 2 over ℤ, 0 = 0 over 𝔽_2; Φ(x_l) = 0 keeps homogeneity | agrees | none |
| 2.6 (f) | dep′ = 1, dep = 2, 𝔽_p | weight p^(dep−dep′)·p^(j+1−dep) = p^(j+1−dep′); Δ(X_0^p) = X_0^p + Y_0^p, so D_(pε_0) gives 1 and D_(ε_0) gives 0; Δ(tw P) = Σ_J tw(D_J P)·(F^m Y)^J | agrees | none |
| 3.1 (a′) | p = 2, 3 | b = 1, 1, 1, 2/3, 2/3, 7/15 (5b_5 = 2/3 + 2/3 + 1); p = 3: 1, 1, 1/2, 1/2; (1 + 2t + 4t²)(1 − t²) ≡ 1 + 2t + 3t² ≡ (1 + t + t²)²; Σ_k p^k ξ_k^(p^(m−k)) = w_m | agrees | none |
| 3.2 Check 1, repaired | p = 3; c = (1, 0, 0, …) | coefficient of x^(m−1)yν^m: m·c_m = c_(m−1); 2·2 ≡ 1; control gives χ_1 = 1 | agrees | none |
| 3.3 (b) | p = 2 | (j, k) with j + 2k = 2: (2, 0), (0, 1), so c′_2 = c_2 + 1; E_2(X)E_2(X²) = 1 + X + 2X² + (5/3)X³; product identity uses only x^(p^n) = 0 | agrees; c′ ≠ c | none |
| 3.4, repaired Check | p = 3, z = 2; p = 2, z = 2 | 1 + 2X + 2·4X² ≡ 1 + 2X + 2X² = Σ (2X)^i/i!; χ_2((0, 1), ν) = 1 + ν² + ν⁴ (c_2 = 1, c_3 = 0) | agrees | none |
| 4.1 (a) | general; N ≤ 0 | T_N(X ⊕ Y) = Σ_L D_L·Σ n_L^(I,J) X^I Y^J = T_N(X)·T_N(Y) by 1.8; End of the zero module is the zero ring | agrees | none |
| 4.3 (c), (c′) | T(V^i[x]); ℚ[ν]/(ν²) | p·V^i[x] = V^(i+1)[x^p]; Σ T_(sε_i)^p x^(ps) = Σ T_(sε_(i+1)) x^(ps); T_(ε_1) = pν ≠ 0 = T_(ε_0)^p | agrees; p·1 = 0 needed | C01 (locator) |
| 4.4 (d) | induction step; 𝔽_2, T_2 on P_<2; M = 0; dep(l) = 0 | coefficient of X_(l,j) in χ(X_l, ν): c_1ν^(p^j); G^(−1) = G^(p^n − 1) keeps the grading; U′_I = U_(pI) ∈ A_(p·d(I)); ν_1 = D_(2ε_0) + ∂_1 sends X_0X_1 ↦ X_0 + X_0 = 0; ν_0³ = D_(ε_0)D_(ε_1) = D_(ε_0+ε_1); M = 0 forces T = 1; depth 0 gives ν = 0 | agrees over every ring with p·1 = 0 | C02 (manifest) |
| 4.4 route, new sentence | p = 2, m = 1 | X_1 + Y_1 + X_0Y_0 ↦ X_1² + Y_1² + X_0²Y_0², its square over 𝔽_2 and not over ℤ | a Hopf map in characteristic p only, as written | none |
| 4.5 | every depth 0; depth 1, s₀ = 0 | clause 2: 1 − 1 = 0 in the empty sum; clause 3 with J = e(z)·t_0; t_1^i = i!·t_i, ϱ(e_c(z)) = Σ z^i t_1^i/i! = val_t(⟨z⟩), ν = t_1 ∈ Span_t(d = 1) | agrees | none |
| 4.6 route | clause 2; clause 3 bound | d^rev(s) = p^(dep−1−j) with s ≠ ε_(l,j) forces support at j′ > j, so ht(s) = Σ j′p^(−j′)s_(j′) > j·p^(−j); (p^(j+1) − 1)(p^(s₀) − 1)/(p − 1) ≤ 2p^(s₀+j) since p/(p − 1) ≤ 2 | agrees | none |
| 5.2 (a) | 𝔽_2, depth 2, N = 2; depth 1 | ε(uu′) = u′*(ε(u)); g(X^a) ∈ A_(d^rev(a)); images of 1, X_1, X_1², X_1³, X_0, X_0X_1: functionals at 1, X_0, X_1, X_0X_1, X_0² + X_1, X_0³; D_(2ε_0)D_(ε_0) = 3D_(3ε_0) + D_(ε_0+ε_1), so g(X_0X_1) = D_(3ε_0); g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩; depth 1: a!·Q_a | holds over a finite field | none |
| 5.3 (b) | predicates < N, ≥ N; p = 2, N = 2 | π(span{w′_1 < N}) = Ann(span{w_1 ≥ N}) = everything; π(span{w′_1 ≥ N}) = Ann(P_<N) = 0; both monomial sets have 6 elements | agrees | none |
| 5.4 (c) | every depth 0 | R = K, P_<N = K for 0 < N ≤ p, π_N an isomorphism K → K* | agrees | none |
| Summary, four headlines | against 1.6 and 1.8, 2.2, 3.1(ii) and 4.4, 5.2 and 5.3 | same hypotheses in each (every commutative ring; p·1 = 0; integers prime to p units, and p·1 = 0 for the factorisation; a field of characteristic p and N ≤ p) | agrees | N01 |

The worked examples of Layers 1, 3 and 5 were recomputed in full (the three operators on the six basis vectors of P_<2; c = 1, 1, 2, 2 for p = 3; the six images under π and the three monomials of reversed weight 2).

**Duplication and ownership.** Searched again by object in the pinned libraries and in all roadmaps on main and at the open heads: neither library declares an Artin–Hasse series or exponential; among roadmaps the series occurs as the integrality lemma §RD.1.63 and in uses of it (PeriodsAndSpecialValues cites it), never as a homomorphism from W(A). Digit degrees, coordinate duality data and lift data occur nowhere else. The four neighbouring roadmaps the Scope describes were opened and are described correctly: DiophantineApproximationAndTranscendence (weighted index on `MvPolynomial.hasseDeriv`), QWittVectors (§1.4a power-series comparison, realised by `TauCeti.BigWitt.truncatedPowerSeriesEquiv`), FiniteFlatGroupsAndIntegralPadicHodgeTheory (§R07.2.4, finite Witt group schemes over a perfect field), ReductiveGroups (§9C, distributions at the identity of the groups it constructs). The overlap facts list no pull request changing this roadmap, no dropped id and no second copy; the folder is not on main. The planned consumers are neither on main, nor open, nor board packages; the README calls them planned and hands them nothing it needs.

Overlap check: read QWittVectors, ArithmeticInterpolationDeterminants, AdditivePolynomialsAndWoundUnipotentGroups, PrismaticCohomology, CoalgebraFiltrationsAndChevalley; the big Witt power-series comparison is owned by QWittVectors §1.4a and only compared with in a Check of 3.1; nothing else shared.

**Completeness and style.** Every theorem carries its hypotheses and a locator, every section a needs line, every layer its Examples and Dependencies. The layers are the roadmap's own (see the arrangement below). No LaTeX delimiter, process word, pull-request number or machine path in the README, the plan or the manifest. The plan agrees with the README on the repaired targets (1.9, 2.2, 3.4, 4.3, 4.4, 4.5, 5.2 were compared).

**Headline theorems, for the package stage.** The four headlines are 1.6 with 1.8, 2.2, 3.1(ii) with 4.4, and 5.2 with 5.3. Their carriers are Mathlib's and Tau Ceti's plus definitions with real bodies (weights as `Finsupp.weight`, D_I as a coefficient of an evaluation, χ_n as a finite product, the annihilator), so all four should be statable.

Downstream use: 5.4 (taken from the plan's consumers), 7 clauses: infinite field of characteristic p → Mathlib; R(dep), P_<N, w′, ht → 1.2; V_⟨z⟩ and integer points → 1.4, Conventions; Ann_N and the four conditions → 5.1; group-like family for dep⁺ with cut-off → 4.1, 4.5; lift datum → 4.5; existence → 3.2, 4.6, 5.3.

Downstream use: 2.2 (p-th powers of invariant derivations), 3 clauses: ∇_β → 2.1 on 1.3, 1.4; p·1 = 0 in K → hypothesis; the identity → 2.2 with Tau Ceti `Derivation.pPow`, `TauCeti.Bialgebra.eq_leftInvariantDerivation`.

Downstream use: 2.5 with 1.9 (the weight-one embedding at integer points, and congruent points), 4 clauses: Φ → 2.5; ⟨y⟩ → Conventions, Mathlib's integer cast into `WittVector`; dep(l) ≥ 1 and p·1 = 0 → hypotheses; τ_⟨z⟩ = τ_⟨z′⟩ → 1.9.

**Copyright and arrangement.** The source is Lean code without prose or docstrings, so the comparison is statement against code: 26 README passages (the 15 sampled statements, the definitions of 1.2, 3.2, 4.1 and 5.1, and seven route paragraphs) were set beside the declarations named above; none reproduces the source's text, and the README uses none of its identifiers. Definitions 4.5 and 5.1 list the fields of two source structures in mathematical prose; the content admits no other list. Arrangement: the source's four directories against the five layers give Layer 1 ↔ WCP with WGR, Layer 2 ↔ WCP, AH and DIE, Layer 3 ↔ AH, Layer 4 ↔ WGR and AH, Layer 5 ↔ WGR, AH and WCP: no one-to-one run. No table, figure or data is taken over.

Source independence: 26 passages compared with 1 source (Lean declarations of AAC26 against the README's prose), none shared; largest share AAC26, 29 of 29 sections with a locator; contents compared with AAC26's four directories: independent.

Research link: the layers are the Witt-coordinate polynomial calculus that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses in its abc, Roth and subspace arguments (ExplicitBoundsAssembly/HradNotLt.lean applies the weight-one embedding at integer points); rests on the README's consumers and the AAC26 files read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: the digit-degree headline and the factorisation 4.4. Headlines 2.2 (rings with p·1 = 0), 3.1 (power series over every ℤ_(p)-algebra) and 5.2–5.3 (finite fields) exceed its hypotheses, and no refereed source is cited; I searched for none. Field: algebra. Fit: directly on Tau Ceti's Witt-group Hopf algebra.

## Not verifiable

- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- Of the 28 cited AAC26 files, those cited only by unsampled targets (AH/EvalEqZero.lean, AH/DepShift.lean, AH/Shift.lean, AH/InrGt.lean, AH/AffineHeightCondition.lean for 4.6; AH/RangeCoeff.lean, AH/Isomorphic.lean, AH/DecreasingBy.lean for 3.1) were not read again this round; the routes of 3.1 and 4.6 were recomputed mathematically instead.
- Ownership against open pull requests was checked through the search over their READMEs at their heads and the two closest open roadmaps, not by reading each open pull request in full.

## Source issues

- none

## For the human reviewers

- Scope: three of four headlines (2.2, 3.1, 5.2–5.3) are stated more generally than AAC26 proves them; the README proves the extensions by its own routes and cites no refereed source. The author was asked in round 1 and added none.
- Scope: decision 1 describes the repository as "arithmetic Gaussian geometry and what is built on it"; the source here is its project 11 (abc, Roth, subspace, class groups). Whether the decision reaches that project was not settled from the files read.
- Scope: the manifest names Levent Alpöge and Andrew V. Sutherland as the source's authors; the design has no pull request and so no named author to compare with.
- Licence: the manifest records AAC26 as Apache-2.0 from the repository's NOTICE; the licence file was not read. Definitions 4.5 and 5.1 restate, field for field in prose, two structures of WittGroupRepresentations/AffineHeight.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d11457d3702e9e41d43cc62d05707b86f83e09a2", "job": "REV-DESIGN-PolynomialsInWittCoordinates~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
