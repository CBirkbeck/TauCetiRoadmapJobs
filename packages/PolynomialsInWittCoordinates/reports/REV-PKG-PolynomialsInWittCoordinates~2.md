<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39199#issuecomment-7861802775 -->
Review (claude) of ca7a1b9

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 1.6, 1.8, 3.2, 4.4, 4.6, 5.4. Headlines 1.1 (general Φ), 2.2 (operators over rings with p·1 = 0), 3.1 (every ℤ(p)-algebra) and 5.2–5.3 (finite fields) exceed it; no refereed source is cited and none was searched for. Field: algebra. Fit: directly on Tau Ceti's Witt-group Hopf algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 1 source (the README's statements and five definitions against the Lean declarations of AAC26, whose 21 files read carry no prose and no docstrings), none shared as prose; largest share AAC26, 29 of 29 sections with a source locator; contents compared with AAC26's four directories: independent (each layer draws on two or three of them).

**Research link:** the layers are the Witt-coordinate polynomial calculus of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace): 5.4 is the statement of its ArtinHasseExponentials/LiftIdentity.lean, and 2.5 is evaluated at integer points in its ExplicitBoundsAssembly. Rests on the AAC26 files read and the README's list of consumers.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and four headlines are stated beyond what it carries, with no refereed source. The package is accepted: the one finding of the first round (the factorisation Check of 4.4 that held for one residue sequence only) is repaired and the repaired values are correct for both sequences, the file elaborates with `sorry` as its only warning, no sorried theorem closes in one tactic, every headline is stated, and the fifteen sampled targets agree with the source. There are one small correction and one format note, none blocking.

Source independence: 20 passages compared with 1 source (the README's statements and five definitions against the Lean declarations of AAC26, whose 21 files read carry no prose and no docstrings), none shared as prose; largest share AAC26, 29 of 29 sections with a source locator; contents compared with AAC26's four directories: independent (each layer draws on two or three of them).

Research link: the layers are the Witt-coordinate polynomial calculus of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace): 5.4 is the statement of its ArtinHasseExponentials/LiftIdentity.lean, and 2.5 is evaluated at integer points in its ExplicitBoundsAssembly. Rests on the AAC26 files read and the README's list of consumers.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 1.6, 1.8, 3.2, 4.4, 4.6, 5.4. Headlines 1.1 (general Φ), 2.2 (operators over rings with p·1 = 0), 3.1 (every ℤ_(p)-algebra) and 5.2–5.3 (finite fields) exceed it; no refereed source is cited and none was searched for. Field: algebra. Fit: directly on Tau Ceti's Witt-group Hopf algebra.

## The findings of the first round

- **F01 (P2), the second Check of 4.4: repaired.** The Check now reads "the factors depend on c … ν_(l,1) = D_(2ε_0) − c_2·∇_0². For c of 3.2 (c_2 = 1), ν_(l,1) = D_(2ε_0) + ∇_0² … For c′ of 3.3 (c′_2 = 0), ν_(l,1) = D_(2ε_0)". The Examples of Layer 4 give both factorisations, and the third Check of 5.2 and the Examples of Layer 5 say "for c of 3.2". I recomputed all of it (rows below).
- **C01, the manifest's note: repaired.** `packages/PolynomialsInWittCoordinates/sources.toml` now says "no identifier is reused, and the Lean definitions of its formulas keep their shape", which is what I see (AAC26 ArtinHasseExponentials/WittVectorRangeCoeffToZModData.lean, lines 17–18 and 21–25, against `truncArtinHasse` and `IsArtinHasseResidueSeq`).
- **N01, the quantifier of 4.4 in Lean: repaired.** `exists_eq_prod_truncArtinHasse` ends `∀ l, ∀ i < M, ν l i ^ p ^ dep l = 0 ∧ ν l i ∈ gradingPiece p dep T (Pi.single l (p ^ i))`, as the README's "ν_(l,i) (l ∈ ι, i < M)".
- **N02, the universe of the predicate: repaired.** 3.2 has a new last API bullet ("One test ring for each n: …") which proves that the predicate is the same in every universe; I checked both directions (row below).

The repaired pattern (a value that depends on the residue sequence, stated without naming it) occurs nowhere else: the Checks of 3.2, 3.4 and 4.5 name their sequence, and those of 4.3, 4.6, 5.3 and 5.4 use only c_0 = c_1 = 1 or c_i·i! ≡ 1 for i < p.

## C01 — The definition of a group-like polynomial is located in a file that does not contain it

A reader who follows the locator of the first paragraph of 4.1 (README line 381, "AAC26, WGR/AffineHeight.lean") finds there the value val_t, the group-like families and the spans Span_t (AAC26 WittGroupRepresentations/AffineHeight.lean, lines 31–42), but not the group-like polynomials: that structure, with its two clauses (constant term 1, multiplicativity on points over every algebra), is in ArtinHasseExponentials/Submodule.lean (lines 20–22), together with the grading pieces of 4.3. Adding "AH/Submodule.lean for group-like polynomials" to the locator of 4.1 would make it exact. No statement changes.

## N01 — "One polynomial ring over 𝔽_p" in the Conventions is a quotient of one

The bullet on formal statements (README line 33) says that the multiplicativity of χ_n "is an identity in one polynomial ring over 𝔽_p", and points to the last API bullet of 3.2, where the test ring is U_n = 𝔽_p[ξ_k, η_k : k < n][ν]/(ν^(p^n)), one for each n. "For each n, an identity in one quotient of a polynomial ring over 𝔽_p" would say what 3.2 proves.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.4, second Check (repaired), c of 3.2 | depth 2, p = 2, 𝔽_2, T = T_2 on P_<2, basis 1, X_0, X_0², X_0³, X_1, X_0X_1 | product χ_2(X, ν_0)·χ_2(F X, ν_1): coefficient of X_0 is ν_0 = ∇_0; of X_0² is c_2ν_0² + ν_1, so ν_1 = D_(2ε_0) + ∂_1: X_0² ↦ 1, X_0³ ↦ X_0, X_1 ↦ 1, X_0X_1 ↦ X_0 + X_0 = 0; of X_1 is ν_0² = ∂_1 = D_(ε_1); of X_0X_1 is ν_0³ = (X_0X_1 ↦ 1) = D_(ε_0+ε_1); of X_0³ is c_3ν_0³ + ν_0ν_1 = ν_0ν_1 = (X_0³ ↦ 1) = D_(3ε_0) | true | none |
| 4.4, second Check, c′ of 3.3 | same, c′ = 1, 1, 0, 1 | ν_1 = D_(2ε_0); coefficient of X_0³ is c′_3ν_0³ + ν_0ν_1 = D_(ε_0+ε_1) + ∇_0D_(2ε_0), which sends X_0³ ↦ 1 and X_0X_1 ↦ 1 + 1 = 0, so it is D_(3ε_0); with ν_1 = D_(2ε_0) + ∂_1 the coefficient of X_0² would send X_1 ↦ 1, and D_(2ε_0)(X_1) = 0 | true; the control fails as stated | none |
| 4.4 (d), headline | M = 0; ι empty; a variable of depth 0; depth 1, M = 1 | M = 0: T_I = 0 for I ≠ 0, T = 1 = empty product; depth 0: the factor is χ_0 = 1 and ν = ν^(p^0) = 0 is allowed; depth 1: T = Σ_(i<p) ν^iX^i/i!, ν = T_1, ν^p = p!·T_p = 0 | true | none |
| 4.4, Lean `∀ i < M` | ν extended by 0 for i ≥ M | 0^(p^dep(l)) = 0 and 0 lies in every piece, so the old and the new statement are equivalent | equivalent | none |
| 3.2, new bullet (test rings) | n = 0; n = 1, p = 2; S arbitrary | U_0 = 𝔽_p, χ_0 = 1; U_1: (1 + ξ_0ν)(1 + η_0ν) = 1 + (ξ_0 + η_0)ν as ν² = 0; "if": the map U_n → S sends the generic vectors to (ξ_0, …, ξ_(n−1), 0, …), χ_n reads coordinates below n, and the first n coordinates of a Witt sum depend on those of the summands; "only if": p·1 = 0 and ν^(p^n) = 0 in U_n | true both ways | none |
| 3.2 (a), headline, with its Checks | p = 2, n = 2; p = 3, n = 1 | b = 1, 1, 1, 2/3, 2/3, 7/15 (p = 2), so c = 1, 1, 1, 0, 0, 1; χ_2 = 1 + ξ_0ν + (ξ_0² + ξ_1)ν² + ξ_0ξ_1ν³ mod ν⁴; degree 3 of both sides: ξ_0ξ_1 + ξ_0η_1 + ξ_0²η_0 + η_0ξ_1 + η_0η_1 + ξ_0η_0²; for 1, 1, 0, 0 the right side lacks ξ_0²η_0 + ξ_0η_0²; p = 3: b = 1, 1, 1/2, 1/2, c = 1, 1, 2, 2 | true | none |
| 5.2, third Check (repaired) | c of 3.2, N = 2 | ν_1² = 0 on P_<2 (X_0³ ↦ X_0 ↦ 0), ν_0² = ∂_1, ν_0⁴ = 0; g(e_c(2)) = 1 + ∂_1; τ_⟨2⟩ with ⟨2⟩ = (0, 1): X_1 ↦ X_1 + 1, X_0X_1 ↦ X_0X_1 + X_0 | equal | none |
| Layer 5 Examples (repaired) | c of 3.2 | π(1, X_1, X_1², X_1³, X_0, X_0X_1) = Q_1, Q_(X_0), Q_(X_1), Q_(X_0X_1), Q_(X_0²) + Q_(X_1), Q_(X_0³); D_(2ε_0)D_(ε_0) = 3D_(3ε_0) − D_(ε_0+ε_1) and D_(ε_1)D_(ε_0) = D_(ε_0+ε_1) over ℤ, sum D_(3ε_0) + 2D_(ε_0+ε_1) mod 2; g(X_0²) = ν_1² = 0, g(X_0X_1²) = ν_1∂_1 = 0, g(X_1⁴) = ∂_1² = 0 | true | none |
| 1.1 (a), sampled, headline | Φ = X_0X_1, p = 2, n = 1; Φ = X_0² + X_0; Φ = 1; Φ = 0 | X_(0,0)²X_(1,1) + X_(0,1)X_(1,0)² + 2X_(0,1)X_(1,1), weights 4, 4, 4 = 2·2; second: 2x_0²x_1 + 2x_1² + x_1 − x_0³, weights 4, 4, 2, 3, between p^n = 2 and deg Φ·p^n = 4; Φ = 1: (1, 0, …), weight 0 | true | none |
| 1.5 (c), sampled | P = X_0X_1 over 𝔽_2, y = ⟨1⟩ = (1, 0) | Δ(P) = X_0X_1 + X_0Y_1 + X_0²Y_0 + X_1Y_0 + Y_0Y_1 + X_0Y_0²; values at y of P, D_(ε_0)P = X_1 + X_0², D_(ε_1)P = X_0, D_(2ε_0)P = X_0, D_(ε_0+ε_1)P = 1: 0, 1, 1, 1, 1; sum X_0 + X_1 + X_0² + X_0X_1 = (X_0 + 1)(X_1 + X_0) | true | none |
| 1.6 (d), headline | D_(ε_0)X_1, p = 2; d(I) not ≤ d(b) | −X_0: 1 + 1 = 2 = d(X_1); D_I(X^b) = 0 | true | none |
| 1.8 (f), sampled, headline | depth 1; depth 2, p = 2 over ℤ; infinite ι | binom(i + j, i); D_(ε_0)² = 2D_(2ε_0) − D_(ε_1): on X_1 both −1, on X_0² both 2; d(L) = d(I) + d(J) has finitely many solutions L for every ι, so the Lean n is finitely supported | true | none |
| 1.9 (g), sampled | depth 1, ω = −1; depth 2, p = 3; ℚ, p = 2; 𝔽_2, z = 5, 1 | V_⟨0⟩(−1, −1/2): −deg > −1/2, the constants, not an ideal; depth 2: weights −1/3, −2/3, −1 of X_0, X_0², X_1, so span{1, X_0}; τ_⟨2⟩X = X + 2 ≠ X over ℚ; ⟨4⟩ = 0 in W_2(𝔽_2) = ℤ/4; third clause: τ_u keeps d_l at every l with u_l = 0, hence w_ω | true; ω ≥ 0 and p·1 = 0 needed where stated | none |
| 2.1 (a), sampled | depth 2, p = 2, 3; ∂_0 over ℤ | coefficient of Y_0 in S_1 is −X_0^(p−1): ∇_0 = ∂_0 − X_0^(p−1)∂_1, ∇_1 = ∂_1; (id ⊗ ∂_0)Δ(X_1) = −X_0 ⊗ 1 ≠ 0 = Δ(∂_0X_1); D_(ε_β)P = Σ P₍₁₎·(∂P₍₂₎/∂X_β)(0) | true | none |
| 2.2 (b), headline | p = 2, 3, depth 2; ℚ | ∇_0²X_1 = ∇_0(X_0) = 1; coefficient of y_1⋯y_p in (Σy_k^p − (Σy_k)^p)/p is −(p−1)! ≡ 1; over ℚ, ∇_0²(X_0²) = 2 while ∇_0²(X_0) = 0 | true, p·1 = 0 needed | none |
| 2.3 (c), sampled | X_0^p + pX_1 over ℤ; 𝔽_2 | ∇_0 kills it (pX_0^(p−1) − X_0^(p−1)·p), X_1 to the first power; kernel 𝔽_2[X_0², X_1²], ∇_0(X_1²) = 2X_1X_0 = 0 | true | none |
| 2.4 (d), sampled | c < 0, c = 0; X_1 over 𝔽_2 | J_c = 0; J_0 = (Q); J_(1/2)(X_1) = (X_1, X_0), J_1(X_1) ∋ D_(ε_1)X_1 = 1; closure: w_1(L) = w_1(I″) + w_1(I_k) ≤ w_1(I) + c | true | none |
| 3.1 (a′), sampled, headline | p = 2, 3; [1] ⊕ [1] over ℤ_(2); n = 0 in the Lean hypothesis | recursion m·b_m = Σ b_i[m − i a power of p]: 5b_5 = 2/3 + 2/3 + 1; E_2(2t)E_2(−t²) = (1 + 2t + 4t²)(1 − t²) = 1 + 2t + 3t² = E_2(t)² mod t³; t∂_t log of the k-th factor is Σ_j p^kξ_k^(p^j)t^(p^(k+j)), sum Σ_m w_m(ξ)t^(p^m); `Nat.Coprime 0 p` is false, so no unit condition on 0 | true | none |
| 3.3 (b) | p = 2 | E_2(X)E_2(X²) = 1 + X + 2X² + (5/3)X³, c′ = 1, 1, 0, 1; c′_p = c_p + c_0c_1 | true | none |
| 3.4, sampled | depth 2, p = 2, c of 3.2; z = 0 | ⟨2⟩ = (0, 1): factor k = 0 is 1, factor k = 1 is 1 + ν² + ν⁴ (c_3 = 0); e_c(2) = (1 + X_0² + X_0⁴)(1 + X_1² + X_1⁴); e_c(0) = 1 | true | none |
| 4.1 (a), sampled | depth 1, N = 2; 1 + νX | val_t(y) = 1 + y∂ = τ_y on span{1, X}; (1 + νX)(1 + νY) − (1 + ν(X + Y)) = ν²XY; Σ_L D_L(X ⊕ Y)^L = Σ_(I,J) D_ID_JX^IY^J by 1.8; Mathlib's `IsGroupLikeElem` at the pin is counit 1 and Δ(a) = a ⊗ a, the two clauses of the README | true | C01 (locator) |
| 4.2 (b), sampled | K = 𝔽_p, t = (1, e, −e at p) | val_t(y) = 1 + (y − y^p)e = 1 on 𝔽_p; T(X)T(Y) − T(X + Y) = e²(X − X^p)(Y − Y^p) ≠ 0 | true; infinite K needed | none |
| 4.3 (c) | T = χ_2(X, ν); 1 + ν(X_0^p + pX_1) over ℚ[ν]/(ν²) | T_(ε_0) = ν, T_(ε_1) = ν^p, T_(ε_1)^p = 0; second: T_(ε_1) = pν ≠ 0 = T_(ε_0)^p | true, p·1 = 0 needed | none |
| 4.5, sampled | every depth 0; depth 1, s₀ = 0 | clause 2: 1 − 1 = 0, clause 3: J = e(z), difference 0 in the zero span; depth 1: ϱ(e_c(z)) = Σ_(i<p) z^it_1^i/i! = val_t(⟨z⟩), J = 1, f = Σ_(i<p) X^i/i! | definition matches the source's four clauses | none |
| 4.6 (e), headline | depth 1 with s₀ = 1; the bound of clause 3 | T = e_p(n_0X)e_p(n_1X^p), ν = n_1 ∈ K·t_p, ϱ(X) = n_1; J = e_p(−zn_0), val_t(⟨z⟩)·J = e_p(zn_1) = ϱ(e_c(z)), using e_p(a)e_p(−a) = 1 for a^p = 0; Σ_(i<s₀)(p^(j+1) − 1)p^i ≤ p^(s₀+j)·p/(p − 1) ≤ 2p^(s₀+j) | consistent | none |
| 5.1, sampled | N ≤ 0; depth 1; the source's structure | P_<N = 0; clause 2 in depth 1: kernel = polynomials with all degrees ≥ N; surjectivity, kernel, the two image clauses and the constant term agree with the source's five fields | true | none |
| 5.2 (a), headline | depth 1, N ≤ p and N > p | π(X^a)(Q) = a!·Q_a, a! ≠ 0 for a_l < p; for N > p, p! = 0 kills X_l^p with w′_1 = p < N; ε(uu′) = u′*(ε(u)) | true, N ≤ p needed | none |
| 5.3 (b), sampled, headline | p = 2, N = 2; N ≤ 0 | both bases have 6 elements (1, X_0, X_1, X_0X_1, X_1², X_1³ and 1, X_0, X_0², X_0³, X_1, X_0X_1); predicate Σ_l ω_lw_l/p^(dep(l)−1) ≥ γ gives clause 4 | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes, on main, "RD.1.63 Artin–Hasse integrality" | yes: E_p and its inverse have coefficients in ℤ_p, for each prime p | used for 3.1(i) only; no section changed by the repair cites another roadmap |
| Layer 3, Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes | yes | same citation |

Dependency check: `depcheck: 48 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one supplier is immediately before this roadmap in the merge order.

Overlap check: read PrismaticCohomology, CoalgebraFiltrationsAndChevalley, QWittVectors, AdditivePolynomialsAndWoundUnipotentGroups, ArithmeticInterpolationDeterminants; nothing shared.

## Verified sound

- Elaboration: `packages/PolynomialsInWittCoordinates/Suggested.lean` elaborates at the pins; the only messages are the 11 `sorry` warnings. No `set_option`, no sorried data, no import of a roadmap module; 38 declarations, each with a docstring.
- One-tactic probe on all 11 sorried theorems, seven tactics (`rfl`, `simp`, `infer_instance`, `trivial`, `aesop`, `simp` with the roadmap's definitions unfolded, `exact ⟨_, rfl⟩`): every theorem fails under every tactic. No padding.
- Headlines of the Summary against the Lean file: digit degrees (`digitDegree_add_of_mem_support`, `exists_coeffOp_comp`), p-th powers (`coeffOp_single_pow`, `coeffOp_single_pow_eq_zero`), Artin–Hasse (`artinHasse_add`, `isArtinHasseResidueSeq_residues`, `exists_eq_prod_truncArtinHasse`), duality (`exists_dualityMap`, `exists_isCoordinateDualityDatum`), with 1.1 and 4.6. All statable and stated; 5.4 is named in the module docstring as their conjunction.
- Elaborated signatures compared with the README. The one that changed, `exists_eq_prod_truncArtinHasse`, was checked again with `#check`. Four definitions (`wittPoint`, `truncArtinHasse`, `familyValue`, `lowWeightAnn`) do not keep `[Fact p.Prime]`; their bodies do not use primality and no statement changes.
- All 38 backticked names the README gives as its own are declared in the Lean file.
- Library names: every backticked Mathlib and Tau Ceti name of the README (67) searched at the pins, and every file path of the supplier contracts exists. Opened and read: `TauCeti.HopfAlgebra.rightTranslationAlgHom_apply` (it is (id ⊗ g)∘Δ, as 1.4 uses it); `TauCeti.Bialgebra.leftInvariantDerivation_apply`, `TauCeti.Bialgebra.comul_leftInvariantDerivation` (left tensoring, as 2.1 says) and `TauCeti.Bialgebra.eq_leftInvariantDerivation` (the two hypotheses the route of 2.2 supplies); `Derivation.iterate_leibniz_of_natCast_eq_zero` (hypothesis `(p : A) = 0`); `TauCeti.WittGroup.coordinateHopfAlgebra_comul_X`; `MvPolynomial.hasseDeriv_mul` and `MvPolynomial.eval_add_eq_finsum_hasseDeriv` in `TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.lean`; `MvPolynomial.weightedIndex` (an infimum over the orders d with nonzero derivative at the point, so the Check of 1.5 holds); `IsGroupLikeElem` in `Mathlib/RingTheory/Coalgebra/GroupLike.lean`.
- Duplication by object: neither pinned library has an Artin–Hasse series, a weighted-homogeneity statement for `wittStructureInt`, or the coefficient operators; the roadmaps on main and the open ones state no Artin–Hasse homomorphism, no group-like polynomials on Witt coordinates and no digit degrees (searched by object). PadicDifferentialEquationsAndRigidCohomology owns only the integrality, which is cited.
- Sample of 15 targets against AAC26, each at its file: 1.1 (DepRestrictSupport.lean, lines 38–42, the two weights), 1.5 (PderivEqZero.lean, lines 146–147 and 172; MvPolynomialIffAeval.lean, line 201), 1.8 (PderivEqZero.lean, lines 175–176, 217 and 232; Submodule.lean, lines 110–111, in the section over infinite fields), 1.9 (MvPolynomialIffAeval.lean, lines 105–131, 209 and 236–237; PderivEqZero.lean, lines 67–68 and 263–264), 2.1 (PderivEqZero.lean, lines 298–301 and 321–322; Conj.lean, line 46), 2.3 (PderivEqZero.lean, lines 344–345; DerivativeIdealElimination/PderivEqZero.lean, line 43, with `CharP`, over fields), 2.4 (IdealDep.lean, line 18; Comp.lean, lines 17, 32, 52–53 and 66; GrpOver.lean, the two statements on derivatives and on nested ideals; all over fields), 3.1 (RangeCoeff.lean, lines 77–80, maps out of ℤ_p; Isomorphic.lean, lines 71–72; DecreasingBy.lean, lines 173–174), 3.4 (DepExpand.lean, lines 251–252; Gen.lean, lines 165–167 and 179), 4.1 (AffineHeight.lean, lines 31–42; WittGroupRepresentations/ExistsLift.lean, lines 123–149; see C01), 4.2 (Submodule.lean, lines 62 and 73–75; ExistsLift.lean, line 83, infinite field), 4.4 (DepExpand.lean, lines 207–210, a field of characteristic p and K-algebras), 4.5 (AffineHeight.lean, lines 60–71, clause for clause), 5.1 (AffineHeight.lean, lines 49–57; DepRestrictSupport.lean, lines 57–58), 5.3 (ExistsDep.lean, lines 19–20, with `Infinite K`). Every "over fields", "over infinite fields" and "this roadmap's" remark matches the hypotheses read. Also read: LiftIdentity.lean, lines 15–18, which is 5.4.
- No pull-request number, date, machine path, HTML comment or gap wording in the README, the Lean file or the manifest. `packages/PolynomialsInWittCoordinates/additions.json` is empty and the package adds nothing to a supplier. The roadmaps named as consumers are described as planned, not as owners of anything this roadmap uses.
- Downstream use: 5.4 (coordinate duality data with lift data, the statement of AAC26's LiftIdentity.lean), 6 clauses: infinite field of characteristic p → Lean binders; coordinate duality datum → 5.1 `IsCoordinateDualityDatum`; group-like family for dep⁺ → 4.1 `IsGroupLikeFamily` and 4.5 `depPlus`; cut-off → 1.2 `digitDegree`; lift datum → 4.5 `IsLiftDatum`; existence → 5.3 and 4.6 with 3.2(a). I wrote the statement against the file and derived it from `exists_isCoordinateDualityDatum`, `exists_isLiftDatum` and `isArtinHasseResidueSeq_residues`; it elaborates with K and E in one universe and needs no hypothesis the README lacks.
- Downstream use: the weight-one embedding at integer points (2.5, named by five of the planned consumers), 3 clauses: Φ → 2.5; homogeneity of weight δ → 1.2; value at ⟨y⟩ → 1.3 and Mathlib `WittVector.ghostComponent`. In the README only, as the Conventions say.

## Not verifiable

- AAC26, DerivativeIdealElimination/GrpOver.lean (2.4, and 2.5 and 2.6 outside the sample): the sources service could not read the raw file; I read the repository's page of the same commit through the service and checked the locators of 2.4 there.
- The route of 4.6 was checked on instances and on its bounds (row above), not step by step against the six source files it cites; they are outside the sample.
- The roadmaps planned as consumers, other than PolynomialsInWittCoordinatesPartII, are neither on main, nor open, nor on the board; what they need was not checked beyond the README's own list.
- Automatic checks set aside as false positives: the four definitions reported as having lost `[Fact p.Prime]`; their types and bodies do not need it.

## Source issues

- none

## For the human reviewers

- Scope: headlines 1.1 (general Φ), 2.2 (vanishing for operators, rings with p·1 = 0), 3.1(ii) and 5.2–5.3 (finite fields) are stated beyond AAC26's hypotheses; the README proves them by its own routes and cites no refereed source.
- Scope: decision 1 describes the repository as "arithmetic Gaussian geometry and what is built on it"; the source here is its project 11 (abc, Roth, subspace, class groups). Whether the decision reaches it was not settled from the files read.
- Scope: the manifest names Levent Alpöge and Andrew V. Sutherland as the source's authors; the package has no pull request yet, so no author's name was compared.
- Licence: seven definitions of `packages/PolynomialsInWittCoordinates/Suggested.lean` have the bodies and binder shapes of AAC26 (Apache-2.0, repository AndrewVSutherland/alpoge-anon-claude; AffineHeight.lean, DepRestrictSupport.lean, DepExpand.lean, WittVectorRangeCoeffToZModData.lean) under other names; the manifest now says so.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca7a1b933051b74e353fba8864bb2d46c189477f", "job": "REV-PKG-PolynomialsInWittCoordinates~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
