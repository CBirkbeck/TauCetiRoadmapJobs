<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39275#issuecomment-7862533899 -->
Red team round 1 pass b (claude) of a180793

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (commutative algebra of Witt coordinates). Only source: AAC26, a GitHub repository of machine-written Lean, unrefereed (verified from the fetched files); no refereed source found. Maintainers' decision 1 covers what it carries: 10.2 as stated, 6.4 over infinite fields with an unnamed bound, 11.2 and 11.4 over algebraically closed fields. Headline 10.3 and the every-field forms of 6.4, 11.2, 11.4 are the roadmap's own derivations. The brief names no pull-request author to compare.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 33 statements compared with 1 source (39 files of AAC26, Lean code without prose or docstrings), none shared; largest share AAC26, 32 of 32 locators; contents compared with the declaration order of DIE/ArithmeticCondition.lean and DIE/FactorialConditionMonicCondition.lean: independent (their statements are regrouped over Layers 7 to 11 by subject).

**Research link:** README, Downstream consumers: the eliminations and the zero estimate are inputs of planned roadmaps on effective abc inequalities, Roth–Ridout and subspace theorems and prime vanishing; the source is the Alpöge–Anonymous–Claude development (2026), project on abc, Roth, subspace and class groups. Rests on the README and the source's file paths.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: one headline (10.3) and the every-field forms of 6.4, 11.2 and 11.4 are the roadmap's own derivations from an unrefereed Lean source. No finding; three small corrections and two format notes, none blocking. All 33 sections were recomputed (routes, Checks, examples, witnesses), the five formal statements were compared with their sections and with the source's statements, and every supplier citation and pinned declaration was opened.

## C01 — In 8.8 the bound δ has no type, and the Check for φ = ∅ is true only for δ ≥ 0

The statement of 8.8 (line 382) introduces δ only by "δ < g". For δ < 0 no exponent β has w(β) ≤ δ, so n_δ = 0 and the conclusion is about J⁰; the first Check then says "n_δ = 1", which holds exactly when δ ≥ 0 (β = 0 is the one exponent of ℕ^∅). The source states it for a natural number δ (AAC26, DIE/ArithmeticCondition.lean, the statement with the hypothesis δ < g), and 9.1 uses it with δ·p^m ∈ ℕ. Writing "δ ∈ ℕ with δ < g" in the statement makes the Check true as written.

## C02 — "its statements (c)–(g)" in 8.3 attributes letters to the source, and the range does not match the uses

The locator of 8.3 (line 309) reads "AAC26, DIE/ArithmeticCondition.lean, the hypotheses of its statements (c)–(g)". The file has no lettered statements; the letters are this roadmap's (Layer 8 (c)–(g) are 8.4–8.8). Of these, 8.4 and 8.5 use the weighted-monic systems, 8.7 and 8.8 the elimination data, and 8.6 (e) uses neither. A reader looking for lettered statements in the file finds none. "the hypotheses of the statements this roadmap gives as 8.4, 8.5, 8.7 and 8.8" says what is meant.

## C03 — Two proved examples of `Suggested.lean` recompute the witnesses of the Conventions

`example : qualitativeEliminationBound 2 2 = 42` and `example : zeroEstimateBound 1 2 1 = 25 ∧ zeroEstimateBound 3 0 5 = 1` (lines 126–131) evaluate the two bounds at the values the Conventions already give as witnesses (line 31: Λ(2, 2) = 42, B(1, 2, 1) = 25, B(d, 0, M) = 1). They follow by `decide` and test nothing about the five theorems. The README keeps the witnesses; the two examples would be deleted from `Suggested.lean`. The example on `weightOneEmbedding` pins the exponent p^(dep − 1) of a definition the headlines rest on and can stay.

## N01 — One citation of the base in the Conventions lists sections without a sign

Line 26: "PolynomialsInWittCoordinates (Conventions and 1.2–2.6)" would read "PolynomialsInWittCoordinates, Conventions and §§1.2–2.6", like every other citation of the base.

## N02 — The abbreviation AH is defined and never used, while the manifest lists a file no section cites

The Conventions (line 35) define AH = ArtinHasseExponentials, and `sources.toml` lists ArtinHasseExponentials/SaturationNatDegreeSmulLe.lean in the locator, but no section cites an AH file. That file holds the lemmas on spans stable under a semilinear operator, which is step 3 of 6.2: cite it there, or drop the abbreviation and the file from the locator.

## The pass: formal statements

Declarations of `Suggested.lean` (17), with context `variable (p : ℕ) [Fact p.Prime] {ι : Type*}`. I ran no Lean (this pass has no Lean command); the elaborated types are those the worker produced for this head, read against the README.

| declaration | kind, binders that matter | README | compared values | result |
|---|---|---|---|---|
| `Coord` | abbrev, `dep : ι → ℕ` | Γ(dep), Conventions | Σ-type over `Fin (dep l)`; body identical to the base's file | agrees |
| `wittPoint` | def; `[Fact p.Prime]` not in its type (`WittVector p S` needs none) | generic point, Conventions | coordinates below dep, 0 beyond; identical to the base | agrees |
| `wittComul` | def, `K` commutative ring | Δ, base §1.3 | X in coefficients, Y outer; p = 2, depth 2: X_1 ↦ X_1 + Y_1 − X_0Y_0 | agrees |
| `coeffOp` | def | D_I, base §1.4 | coefficient of the outer monomial Y^I; D_(ε_0)(X_1) = −X_0^(p−1) | agrees |
| `wittTranslate` | def | τ_y(P) = P(y ⊕ X) | depth 1: X ↦ X + y | agrees |
| `coordWeight` | def, `zpow` exponent j + 1 − dep | w_ω | depth 2, p = 3: 1/3 and 1 | agrees |
| `vanishingSubspace` | def | V_y(ω, θ), strict | preimage of span{w_ω > θ} under τ_y | agrees |
| `derivativeIdeal` | def, c : ℝ | J_c(Q), base §2.4 | J_0(Q) = (Q); c < 0 gives 0 | agrees |
| `weightOneEmbedding` | def | Φ, base §2.5 | depth 2: x ↦ X_0^p; depth 0: x ↦ 0 | agrees |
| `qualitativeEliminationBound` | def | Λ | Λ(1, 3) = 12, Λ(2, 2) = 42, Λ(0, N) = N | agrees |
| `explicitEliminationBound` | def | κ | κ(1, 1, 1) = 8, κ(0, m, N) = 2N, κ(r, 0, N) = (r + 2)N | agrees |
| `zeroEstimateBound` | def, truncated `n - 1` | B | B(1, 2, 1) = 25, B(d, 0, M) = 1, B(1, 1, M) = 2M + 1 | agrees |
| `exists_form_weightOneEmbedding_mem_derivativeIdeal` | `[Fintype ι]`, `[Field K] [CharP K p]`, `hdep`, `hs` with truncated `dep l - 1` under `hdep`, bound `2 * ↑s` | 6.4 | ι empty: Q constant, h = Q; all depths 1: h = Q, δ = γ ≤ N | agrees, true |
| `…_explicit` | `Fin r`, depth `m + 1`, `hN : 1 ≤ N` | 10.2 | r = 0: h = 1; m = 0: h = Q; budget cast from ℕ | agrees, true |
| `…_explicit_of_le` | `[Fintype ι]`, `hr`, `hdep : 1 ≤ dep l ∧ dep l ≤ m + 1` | 10.3 | dep constant m + 1 gives 10.2; dep constant 1: h = Q | agrees, true |
| `eq_zero_of_forall_mem_vanishingSubspace_box` | `Fin d`, depth n, `hθ : 0 < θ` | 11.2 | d = 0, n = 0, M = 0: Q constant, 0 > θ fails unless Q = 0; Q = X_0^p − X_0 in R(1, 2): needs M > p, then B = (4M + 1)² > p | agrees, true |
| `mem_vanishingSubspace_of_forall_mem_vanishingSubspace_box` | `[Finite ι]`, `hdep`, `T.indicator 1`, `hN : e₀ * N ≤ M * θ` | 11.4 | e₀ = 0: same point for all ω, conclusion by monotonicity in θ; T = ∅: both sides empty or Q = 0; N < 0: Q = 0 | agrees, true |

Headline theorems of the README: 6.4, 10.2, 10.3, 11.2, 11.4. All five are stated; the module docstring says all are statable. No statement uses a stand-in, a `True`, sorry'd data or a `set_option`; every `def` has a body.

## The pass: README targets

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions, bounds and integer weights | Λ(1,3), Λ(2,2), κ(1,1,1), κ(2,m,N), B(1,1,M), B(1,2,1), X_0²X_1 with p = 3 | 12, 42, 8, (2m+4)N(2m)!(N+1)^(2m), 2M+1, 25, ‖·‖ = 5 and weight 5/3 | all as printed |
| 6.1 image of twists, contraction | dep′ = 1, dep = 2 over 𝔽_p; Q = X_0 | tw(X_0) = X_0^p; J_(1/2)(X_0^p) = (X_0^p), J_1 = unit ideal on both sides; w_1(p^k·J) = w_1(J) | true |
| 6.2 determinant | Q = X_1; Q = X_1² over 𝔽_3; Q = X_1^p | X_0^(p−1) of weight 1 − 1/p; rows (0,0,1), (0,X_0²,0), (2X_0⁴,2X_0,0), det = X_0⁶ of weight 2; zero rows when γ = p | true; no step needs K infinite |
| 6.3 lowering the depth | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1) | k = 0, Q′ = X_0²; k = p − 1, Q′ = −1 | true |
| 6.4 | all depths 1; γ ≤ 2s; Q = X_1³, s = 1; Q = X_1² over 𝔽_3 | h = Q; h = 1; X_1 and X_0^(3p−3) in J_2, 1 ∉ J_2; J_1(X_1²) = (X_1, X_0³); Λ(s−1, N(N+1)) = Λ(s, N) | true |
| 7.1 orders along an ideal | depth 1, q = (X); θ < 0; product rule | X^(⌊θ⌋+1) ∣ F; all F; w(I′) ≤ s or w(I″) ≤ t | true |
| 7.2 supports and extreme weights | ℤ/4: (2X+1)²; R = 0; (X + X²)(1 + X) | 1, of top weight 0 ≠ 2; every F divides 0; bottom 1, top 3 | true, hypotheses needed |
| 7.3 expansion off S | S = Γ; S = ∅ in depth 1; p = 2, S = {(l,0)} | identity; Q(X + Z); τ_S(X_1) = X_1 + Z_1 | true |
| 7.4 coefficients in one variable | Q = X_1X_2 + X_2, b = ε_2 | X + 1 and X + z + 1 | true |
| 7.5 multiplicity transfer | ρ = 0; Q = X², c = 0, δ = 1; δ < 0 | 1 ∈ J⁰ fails; X^(2ρ) to order > ρ; empty condition | true |
| 7.6 factor statement | P = X²(X+1), char 2, θ ∈ [3/2, 2); q = (X²), p = 5; P constant | factor X to order > 1/2; fails for non-prime q; hypotheses inconsistent | true |
| 7.7 | X^p − u over 𝔽_p(u); X_1 over 𝔽_2 | killed by ∂; ∇_0(X_1) = X_0 | true for perfect K |
| 7.8 extracting a form | G = X_0^(p+1); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1); mixed depths, a depth 1 | (p+1)X_0^p = Φ(x); I = (1,p−1) gives X^p since binom(p+1,2) ≡ 0, I = (1,0) fails; I_l = 0 where dep(l) = 1 | true |
| 7.9, 7.10 | L = K; X_0^(p−1) = −D_(ε_0)(X_1); c < 0 | h′ = h; A = −1 of weight 0; empty sum | true |
| 8.1, 8.2 | σ = ∅; V = 0; A = L[x], V = K + Kx; 𝔽_2[X,Y]/(XY(X+Y)); e = 0 | t, t² dependent; V′ = 0, s = 0; V′ = Kx, s = 0; A/(v) infinite for the three v; L[V] finite-dimensional | true, K infinite needed |
| 8.3, 8.4, 8.5 | G = Z² + 3Z + 1; u = (1,2), a = (2,1); G_1 = Z_1 − Z_2, G_2 = Z_2 − Z_1 | remainder of Z³ is 8Z + 3; of Z_2² is Z_1; no remainder for Z_1 | true over every commutative ring |
| 8.6 resultant step | F = X_y − X_v, G = X_y; F = X_y², G = X_y; y ∉ S | X_v; (X_y) ∩ K[S∖{y}] = 0; G itself | true |
| 8.7 | φ = ∅; σ = φ = {v}, U = K | M = t·f₀; M = t; steps 3–5 recomputed (F_y filtration, y₀ = (s+1+#φ)g, Cayley–Hamilton, two clearings of denominators) | true |
| 8.8 eliminant | Layer 8 example; φ = ∅; weights (1,3), δ = 6 | columns (tX_v, t), (−t²X_u, tX_v), N = t²X_v² + t³X_u; n_δ = 1 for δ ≥ 0 (C01); 12 points | true |
| 8.9 | σ = ∅; J = (X², XY, Y²) | g_0 ∈ {0, 1}; (X², Y²)·J = J² | true |
| 9.1 power statement | S = Γ; weights (1,3) bound 6; (1,3,9) bound 9 | ρ = 1; 12 ≥ 6; 23 ≥ 9/2; ∏a_v ≤ k!μ^kρ from (γ+1) ≤ μδ | true |
| 9.2, 9.3 | y ∉ S; R(1,2), Q = X_1; m = 0; r = 0 | trivial; −X_0^(p−1) ∈ J_2; P = Q, ρ = 1; weights w_1(a)/p ≥ p^(−m) for a monomial with X_y | true |
| 10.1 radical with weights | J = (X), P = X²; σ = ∅; ρ = 1 | G = X; G = 1; ρi − s ≥ (#σ+1)(ℓ−1)+1 since ℓ ≥ s + ρ | true |
| 10.2, 10.3 | m = 0; r = 0; γ ≤ 2rm+1+r; r = m = N = 1 | κ = (r+2)N; κ = 2N; h = 1; p ≥ 11; c·(r(m+1)+2)/p^m = κ | true |
| 11.1 | θ = 0; B = 2p − 1, P = (X^p − X)² | constant term 0; 2p ≤ (2p−1)·3/2 and P ≠ 0 | true, B < p needed |
| 11.2 | depth 1; d, n or M = 0; Q = X_0^p − X_0; Q = X_1 − f(X_0) interpolating ⟨0⟩, …, ⟨p−1⟩ | 2M+1 points versus M+1; constants; both need M > p, so B > p; step 2 inequalities and B(1,n,dM) = B(d,n,M) | true |
| 11.3 substitution | Ξ_l = y_l, dep = 1; dep = n; Ξ = y² | Φ; identity; X_0 ↦ X_0², weight doubles; bounds p^(1−n)·p^k·p^j = weight of X_(l,j) | true |
| 11.4 | θ′ < 0; identity substitution; mixed depths | empty; 11.2; ψ_Ξ is the twist, injective | true |

## Supplier citations

Every citation of a `*Needs:*` line was opened: PolynomialsInWittCoordinates in its accepted package on the board (it is in the merge order before this roadmap; neither on main nor an open pull request, which is why one citation is reported as found nowhere), the two integral-closure roadmaps on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 6.1 | PolynomialsInWittCoordinates §2.6 | yes (accepted board package) | yes | twists, tw∘Φ, D_I∘tw, J_c under tw |
| 6.2 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |
| 6.2 | PolynomialsInWittCoordinates §2.1 | yes (accepted board package) | yes | ∇_β a derivation, values on coordinates, top coordinate |
| 6.2 | PolynomialsInWittCoordinates §2.2 | yes (accepted board package) | yes | ∇^p identities when p·1=0 |
| 6.2 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 6.3 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |
| 6.3 | PolynomialsInWittCoordinates §2.1 | yes (accepted board package) | yes | ∇_β a derivation, values on coordinates, top coordinate |
| 6.3 | PolynomialsInWittCoordinates §2.2 | yes (accepted board package) | yes | ∇^p identities when p·1=0 |
| 6.3 | PolynomialsInWittCoordinates §2.3 | yes (accepted board package) | yes | kernel of ∇_(l,0) over rings with p·1=0 |
| 6.3 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 6.3 | PolynomialsInWittCoordinates §2.6 | yes (accepted board package) | yes | twists, tw∘Φ, D_I∘tw, J_c under tw |
| 6.4 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 6.4 | PolynomialsInWittCoordinates §2.5 | yes (accepted board package) | yes | Φ, homogeneity, values at integer points |
| 6.4 | PolynomialsInWittCoordinates §2.6 | yes (accepted board package) | yes | twists, tw∘Φ, D_I∘tw, J_c under tw |
| 7.1 | PolynomialsInWittCoordinates §1.5 | yes (accepted board package) | yes | expansion of a translate, criterion for V_y, constant term of D_I |
| 7.1 | PolynomialsInWittCoordinates §1.8 | yes (accepted board package) | yes | Leibniz rule and composition law |
| 7.2 | PolynomialsInWittCoordinates §1.1 | yes (accepted board package) | yes | weighted homogeneity of the structure polynomials, S_n(ξ,0)=ξ_n, lower bound without constant term |
| 7.2 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 7.3 | PolynomialsInWittCoordinates §1.1 | yes (accepted board package) | yes | weighted homogeneity of the structure polynomials, S_n(ξ,0)=ξ_n, lower bound without constant term |
| 7.3 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 7.4 | PolynomialsInWittCoordinates §1.1 | yes (accepted board package) | yes | weighted homogeneity of the structure polynomials, S_n(ξ,0)=ξ_n, lower bound without constant term |
| 7.4 | PolynomialsInWittCoordinates §1.3 | yes (accepted board package) | yes | points, tensor decomposition, base change |
| 7.4 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 7.5 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 7.6 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 7.6 | PolynomialsInWittCoordinates §1.8 | yes (accepted board package) | yes | Leibniz rule and composition law |
| 7.7 | PolynomialsInWittCoordinates §2.3 | yes (accepted board package) | yes | kernel of ∇_(l,0) over rings with p·1=0 |
| 7.8 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 7.8 | PolynomialsInWittCoordinates §1.5 | yes (accepted board package) | yes | expansion of a translate, criterion for V_y, constant term of D_I |
| 7.8 | PolynomialsInWittCoordinates §2.5 | yes (accepted board package) | yes | Φ, homogeneity, values at integer points |
| 7.9 | PolynomialsInWittCoordinates §1.3 | yes (accepted board package) | yes | points, tensor decomposition, base change |
| 7.9 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 7.9 | PolynomialsInWittCoordinates §2.5 | yes (accepted board package) | yes | Φ, homogeneity, values at integer points |
| 7.10 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |
| 7.10 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 8.2 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes (main) | yes | graded Noether normalisation, degree-one parameters over an infinite field |
| 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes (main) | yes | graded Noether normalisation, degree-one parameters over an infinite field |
| 8.9 | IntegralClosureOfIdealsAndReductions Conventions | yes (main) | yes | definition of a reduction; main states I^(n+1) ⊆ J·I^n, equal to the equality since J ⊆ I |
| 9.1 | PolynomialsInWittCoordinates §1.2 | yes (accepted board package) | yes | finitely many exponents of weight ≤ γ (finite ι) |
| 9.1 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |
| 9.1 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 9.2 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |
| 10.2 | PolynomialsInWittCoordinates §1.3 | yes (accepted board package) | yes | points, tensor decomposition, base change |
| 10.2 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |
| 10.2 | PolynomialsInWittCoordinates §2.4 | yes (accepted board package) | yes | laws of J_c(Q) |
| 10.3 | PolynomialsInWittCoordinates §2.5 | yes (accepted board package) | yes | Φ, homogeneity, values at integer points |
| 10.3 | PolynomialsInWittCoordinates §2.6 | yes (accepted board package) | yes | twists, tw∘Φ, D_I∘tw, J_c under tw |
| 11.1 | PolynomialsInWittCoordinates §1.1 | yes (accepted board package) | yes | weighted homogeneity of the structure polynomials, S_n(ξ,0)=ξ_n, lower bound without constant term |
| 11.1 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 11.1 | PolynomialsInWittCoordinates §2.5 | yes (accepted board package) | yes | Φ, homogeneity, values at integer points |
| 11.2 | PolynomialsInWittCoordinates §1.3 | yes (accepted board package) | yes | points, tensor decomposition, base change |
| 11.2 | PolynomialsInWittCoordinates §1.5 | yes (accepted board package) | yes | expansion of a translate, criterion for V_y, constant term of D_I |
| 11.2 | PolynomialsInWittCoordinates §1.7 | yes (accepted board package) | yes | translation does not raise weight |
| 11.2 | PolynomialsInWittCoordinates §1.9 | yes (accepted board package) | yes | weights and V_y under products and powers |
| 11.3 | PolynomialsInWittCoordinates §1.1 | yes (accepted board package) | yes | weighted homogeneity of the structure polynomials, S_n(ξ,0)=ξ_n, lower bound without constant term |
| 11.3 | PolynomialsInWittCoordinates §1.3 | yes (accepted board package) | yes | points, tensor decomposition, base change |
| 11.3 | PolynomialsInWittCoordinates §1.4 | yes (accepted board package) | yes | D_I, τ_y, V_y and their laws |
| 11.3 | PolynomialsInWittCoordinates §1.9 | yes (accepted board package) | yes | weights and V_y under products and powers |
| 11.4 | PolynomialsInWittCoordinates §1.5 | yes (accepted board package) | yes | expansion of a translate, criterion for V_y, constant term of D_I |
| 11.4 | PolynomialsInWittCoordinates §1.6 | yes (accepted board package) | yes | digit-degree law, D_I on weights and on V_y |

The dependency check printed `depcheck: 48 roadmaps, 162 edges, 0 problem(s)`: no UPWARD or CYCLE line.

Ownership: no roadmap on main, no open roadmap pull request and no pinned declaration states lower-closed sets of Witt coordinates, weighted-monic systems, ideals of derivatives or the zero estimate on integer boxes (searched by object). The package adds nothing to a supplier (`additions.json` is empty) and changes nothing outside its folder. The seven carrier definitions of `Suggested.lean` have the bodies of the base's file, in another namespace, so no fully qualified name is declared twice.

## Verified sound

- 17 declarations read, each against its README statement and the elaborated type; the 7 carrier definitions compared body by body with the base's file.
- 33 README targets read and recomputed (table above), with their 75 Checks and 6 layer examples; no Check is false, and each tests a hypothesis or a convention.
- 32 source locators: all 39 cited files exist at the cited commit. The statements of 6.2, 6.3, 6.4, 7.1–7.8, 8.1–8.9, 9.1–9.3, 10.1, 10.2, 11.1, 11.2 and 11.4 were matched with the source's statements (hypotheses on the field, the bounds κ and B, the budgets 2rm + 1 + r and (2rm + 1)δ, the weight bounds), and each cited proof file proves the statement it is cited for. Every "over infinite fields" or "over algebraically closed fields" remark agrees with the source.
- 61 supplier citations checked (table above); 27 Mathlib and 3 Tau Ceti declarations found at the pins with the cited files and hypotheses.
- Every generalisation the README calls its own (6.4, 11.2 and 11.4 over every field of characteristic p; 7.7, 9.2, 9.3, 10.1 over infinite perfect fields; 10.3; 6.1; 11.3) was rederived; none uses the dropped hypothesis.
- No identifier of the source occurs in `Suggested.lean` (searched in the 39 files).

## Not verifiable

- The contents of DIE/Comp.lean (7.10), DIE/PderivEqZero.lean (6.3), DIE/SubmodulePolynomial.lean and DIE/MvPolynomialPolynomial2.lean (8.7) and the part of DIE/GrpOver.lean cited for 6.1 and 7.9 were not matched line by line with the README: the files exist and hold no `sorry`, and the statements were checked by computation instead.
- NumberFieldAtomBounds/DepWittVector.lean (11.3): the Frobenius-twist coordinate lemma was found; clauses (i)–(iii) were checked by derivation, not against the file.
- Elaboration of `Suggested.lean` and of its three `example`s: not run here.
- The downstream consumers named as planned exist nowhere yet, so their uses could not be checked.

## Source issues

- none

Source independence: 33 statements compared with 1 source (39 files of AAC26, Lean code without prose or docstrings), none shared; largest share AAC26, 32 of 32 locators; contents compared with the declaration order of DIE/ArithmeticCondition.lean and DIE/FactorialConditionMonicCondition.lean: independent (their statements are regrouped over Layers 7 to 11 by subject).

Research link: README, Downstream consumers: the eliminations and the zero estimate are inputs of planned roadmaps on effective abc inequalities, Roth–Ridout and subspace theorems and prime vanishing; the source is the Alpöge–Anonymous–Claude development (2026), project on abc, Roth, subspace and class groups. Rests on the README and the source's file paths.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (commutative algebra of Witt coordinates). Only source: AAC26, a GitHub repository of machine-written Lean, unrefereed (verified from the fetched files); no refereed source found. Maintainers' decision 1 covers what it carries: 10.2 as stated, 6.4 over infinite fields with an unnamed bound, 11.2 and 11.4 over algebraically closed fields. Headline 10.3 and the every-field forms of 6.4, 11.2, 11.4 are the roadmap's own derivations. The brief names no pull-request author to compare.

## For the human reviewers

- **Scope.** Headline 10.3 (mixed depths) and the forms of 6.4, 11.2, 11.4 over every field of characteristic p are not in AAC26 (README lines 94, 497, 533, 572); they follow from its statements by twists and base change.
- **Licence.** The five theorems of `Suggested.lean` follow the hypotheses, their order and the binder letters of the Apache-2.0 repository AndrewVSutherland/alpoge-anon-claude, files DerivativeIdealElimination/FactorialCondition.lean and GrpOver.lean; the declaration names differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a180793610d8dce0688d7768e8adb2aef577c8fc", "job": "RT-PolynomialsInWittCoordinatesPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
