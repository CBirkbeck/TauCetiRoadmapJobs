<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39275#issuecomment-7862470465 -->
Red team round 1 pass a (claude) of a180793

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (AAC26, six of its files), none shared; largest share AAC26, 34 of 34 locators (the only source); contents compared with AAC26 file by file for `DerivativeIdealElimination/ArithmeticCondition.lean` and `DerivativeIdealElimination/FactorialConditionMonicCondition.lean`: independent (details under "Verified sound"); the directory listing of AAC26 and its file `GrpOver.lean` could not be read.

**Research link:** The headline targets are the elimination and zero-estimate statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups, where they feed effective abc, Roth and subspace statements; rests on AAC26 `DerivativeIdealElimination/FactorialCondition.lean` and the README's list of downstream consumers.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test: 10.2, 11.2, 11.4 read in AAC26 `FactorialCondition.lean` (unrefereed repository); 6.4 cited to `GrpOver.lean`, unread; 10.3 and the passage to all fields are short corollaries, the roadmap's own. Field: commutative algebra. No author matches the pull request's. Lowest rung: PolynomialsInWittCoordinates.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Every statement, Check and worked example of Layers 6 to 11 was recomputed and holds; the five Lean theorems say what the README says; every cited library declaration exists at the pins; every cited supplier section exists and states what is used; the dependency check reports no upward edge and no cycle. Four small corrections and three format notes, none blocking.

Source independence: 11 passages compared with 1 source (AAC26, six of its files), none shared; largest share AAC26, 34 of 34 locators (the only source); contents compared with AAC26 file by file for `DerivativeIdealElimination/ArithmeticCondition.lean` and `DerivativeIdealElimination/FactorialConditionMonicCondition.lean`: independent (details under "Verified sound"); the directory listing of AAC26 and its file `GrpOver.lean` could not be read.

Research link: The headline targets are the elimination and zero-estimate statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups, where they feed effective abc, Roth and subspace statements; rests on AAC26 `DerivativeIdealElimination/FactorialCondition.lean` and the README's list of downstream consumers.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test: 10.2, 11.2, 11.4 read in AAC26 `FactorialCondition.lean` (unrefereed repository); 6.4 cited to `GrpOver.lean`, unread; 10.3 and the passage to all fields are short corollaries, the roadmap's own. Field: commutative algebra. No author matches the pull request's. Lowest rung: PolynomialsInWittCoordinates.

## C01 — Three proved `example`s of `Suggested.lean` compute small values that the Conventions already carry as witnesses

The examples after `weightOneEmbedding` (Φ(x) = X_0³ for p = 3 in depth 2, line 108), after `qualitativeEliminationBound` (Λ(2, 2) = 42, line 127) and after `zeroEstimateBound` (B(1, 2, 1) = 25 and B(3, 0, 5) = 1, line 131) each evaluate a definition at one small input. The same values stand in the README (Conventions, the bullet on bounds, and the Check of PolynomialsInWittCoordinates §2.5 that the first one mirrors), so the file gains nothing an implementer is tested against. Delete the three examples from `Suggested.lean`; the README keeps the witnesses.

## C02 — The Lean statement of 10.2 is the instance ι = `Fin r`, dep constant m + 1 of the Lean statement of 10.3

`exists_form_weightOneEmbedding_mem_derivativeIdeal_explicit` follows from `exists_form_weightOneEmbedding_mem_derivativeIdeal_explicit_of_le` in one step: apply the latter with `Fintype.card_fin r` for `hr` and `fun _ => ⟨Nat.le_add_left 1 m, le_rfl⟩` for `hdep`; the remaining hypotheses and the conclusion are literally the same. So as an acceptance test the file states one headline twice. The README rightly keeps both sections, since 10.2 is the step the route proves first and the form the consumers cite. In `Suggested.lean` the author would either keep only the mixed-depth form 10.3, or keep both and say in the docstring of 10.2 that it is the constant-depth case of 10.3 kept because the source and the consumers state it in that form.

## C03 — The locator of 8.3 attributes this roadmap's letters to the source

The parenthesis at the end of the third paragraph of 8.3 (line 309) reads "DIE/ArithmeticCondition.lean, the hypotheses of its statements (c)–(g)". That file has no lettered statements (AAC26 `DerivativeIdealElimination/ArithmeticCondition.lean`, lines 11–104 of its extraction: it consists of unlettered definitions); the letters (c)–(g) are those of Layer 8 of this README. A reader who opens the file looking for "(c)" finds nothing. Write "the hypotheses of the statements that Layer 8(c)–(g) restate", or name the two structures of hypotheses in words (the weighted expansion and the elimination datum).

## C04 — The hypothesis N ≥ 1 of 10.2 and 10.3 is needed by the route, not by the statement

With N = 0 the statements still hold: γ ≤ 0 and Q ≠ 0 homogeneous force γ = 0, so Q is a nonzero constant, J_c(Q) is the unit ideal for c = 2rm + 1 + r ≥ 0, and h = 1 has degree 0 ≤ κ(r, m, 0) = 0; the hypothesis p > 0 is empty. The hypothesis is the source's (AAC26 line 39) and the route uses it for δ = 1 ≤ γ = N in 9.3. Nothing is false; a Check of 10.2 could record the case N = 0, or the hypothesis could be dropped from the statement and from the two Lean theorems, the route treating N = 0 apart.

## N01 — Three `*Needs:*` lines omit a base section that the section uses

7.8 (line 227): the route takes the homogeneity of D_I(G) and its weight γ − w_1(I) from PolynomialsInWittCoordinates §1.6, which the line does not list (it lists §1.5, which the route does not visibly use). 6.4 (line 98): its first Check uses PolynomialsInWittCoordinates §§1.5 and 1.6; list them as used by the Checks only. 11.1 (line 524): "⟨i⟩ has coordinate 0 equal to i" is a step of the route of PolynomialsInWittCoordinates §2.5, not of its statement; it follows from the value formula there, and a word saying so would help. The supplier is already an edge in each case, so the merge order is unaffected.

## N02 — `derivativeIdeal` shares its short name with a different Tau Ceti notion

The pinned Tau Ceti has `Ideal.derivativeIdeal` (`TauCeti/RingTheory/MvPolynomial/Ideal/Derivative.lean`), the ideal generated by an ideal and its first partial derivatives. The object here is J_c(Q), generated by coefficient operators of bounded weight applied to one polynomial. The fully qualified names differ, so nothing clashes; the Names bullet of the Conventions, which already separates three other terms from their namesakes, could add a clause on this one.

## N03 — Two shorthand citations of the base outside the `*Needs:*` lines

Conventions, first bullet (line 26): "PolynomialsInWittCoordinates (Conventions and 1.2–2.6)"; Scope and ownership (line 613): "derived from its §1.1". Writing "PolynomialsInWittCoordinates §§1.2–2.6" and "PolynomialsInWittCoordinates §1.1" keeps every citation of the base in one form.

## Verified sound

Counts: 17 declarations read (12 definitions, 5 theorems; 3 examples besides), 33 README targets read (6.1–6.4, 7.1–7.10, 8.1–8.9, 9.1–9.3, 10.1–10.3, 11.1–11.4) with all 6 layer Examples, 75 Checks recomputed, 12 source locators verified in 6 files of AAC26, 61 supplier citations checked, 41 library declarations opened at the pins.

**Headline theorems.** From the README: qualitative elimination (6.4), explicit elimination in one depth (10.2) and in mixed depths (10.3), the zero estimate on integer boxes (11.2) and its general form (11.4). All five are stated in `Suggested.lean`; the module docstring says all are statable and names none as missing, which is correct.

**Elaborated signatures.** The elaborated types of the 17 declarations were compared with the README statements, binder by binder. `wittPoint` and `coordWeight` do not carry `[Fact p.Prime]`; neither type needs it (`WittVector.mk` and `Finsupp.weight` take a bare `p`), and the definitions agree with those of PolynomialsInWittCoordinates, so nothing is lost. The five theorems carry `[Field K] [CharP K p]`, `[Fintype ι]` (6.4, 10.3) or `[Finite ι]` (11.4) explicitly. The seven carrier definitions have the same bodies as in the file of PolynomialsInWittCoordinates (compared line by line) and live in this roadmap's own namespace, so no fully qualified name is declared twice. No `set_option`, no sorry'd data, no `lemma`, imports are single Mathlib modules that exist at the pin (including `Mathlib.Basic.Real.Basic`).

**Adversarial pass.** Values computed on each side:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, bounds | Λ(1,3), Λ(2,2), κ(1,1,1), κ(2,m,N), B(1,1,M), B(1,2,1), B(d,0,M) | 3·4 = 12; 2→6→42; 4·1·1!·2 = 8; (2m+4)N(2m)!(N+1)^(2m); 0!(2M+1); 1!·5² = 25; 0!·1⁰ = 1 | agree | none |
| Conventions, integer weight | p = 3, depth 2, X_0²X_1 | ‖a‖ = 2 + 3 = 5; w_1 = 2/3 + 1 = 5/3 = 5/p^m | agree | none |
| 6.1 image, basis, contraction | dep′ = 1, dep = 2; J_(1/2), J_1 of X_0^p; p = 2 | binom(p,k) = 0 for 0 < k < p so J_(1/2) = (X_0^p); D_(pε_0)(X_0^p) = 1, w_1 = 1; weights of I and J equal since p^(k_l)·p^(j+1−dep) = p^(j+1−dep′) | holds | none |
| 6.2 determinant | Q = X_1 (any p); Q = X_1² over 𝔽_3; Q = X_1^p; d = 0 | det of rows (0,1), (−X_0^(p−1),0) = X_0^(p−1), weight 2 − (1+1/p); rows (0,0,1), (0,X_0²,0), (2X_0⁴,2X_0,0) give −2X_0⁶ = X_0⁶, weight 2 = 6 − 4; all rows i ≥ 1 zero; M = (Q) | holds; γ < p needed | none |
| 6.2 weight formula | general d | Σ_i (γ − i/p − σ(i)) = (d+1)γ − (1+1/p)d(d+1)/2 ≤ (γ+1)γ since d ≤ γ | holds | none |
| 6.3 | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1) | k = 0, Q′ = X_0², weight 2; k = p−1, ∇^(p−1) = (p−1)! = −1, weight 0; k < p^(dep−1) from ∇_(l,0)^(p^(dep−1)) = ∂_y | holds | none |
| 6.4 | all depths 1; ι empty; N = 0; Q = X_1³, p > 12; γ ≤ 2s; 𝔽_3, Q = X_1² | h = Q, δ = γ; h = const; Λ(s,0) = 0, h = 1; D_(2ε_1) = 3X_1, D_(3ε_0) ≡ −X_0^(3p−3), X_0^(3p) ∈ J_2, generators have weight ≥ 1 so 1 ∉ J_2; D_a(Q) = Q_a; J_1 = (X_1, X_0⁴, 2X_0³) = (X_1, X_0³) | holds; Λ(s−1,N_1) = Λ(s,N) | none |
| 7.1 API | θ < 0; product; D_J; point ideal; depth 1, q = (X) | vacuous; I = I′+I″ with w ≤ s+t forces one side small; w_1(L) = w_1(I)+w_1(J); equals V_y(1,θ) by §1.5; X^(⌊θ⌋+1) divides F | holds | none |
| 7.2 | ℤ/4, (2X+1)²; R = 0; F = X+X², G = 1+X | = 1, top weight 0 ≠ 2; every F divides 0; FG = X+2X²+X³, bottom 1 = 1+0, top 3 = 2+1 | holds; domain needed | none |
| 7.3 | S = Γ; depth 1, S = ∅; p = 2 over ℤ, S = {(l,0)} | identity; Q(X+Z); S_1(X,(0,Z_1)) = X_1 + Z_1 − X_0·0 | holds | none |
| 7.4 | Q = X_1X_2 + X_2, b = ε_2 | c_b(τQ) = X + z + 1 = τ_⟨z⟩(X+1) | holds | none |
| 7.5 | ρ = 0; Q = X² in characteristic 0; δ < 0 | 1 ∈ J^0; J_1 = (X², 2X) ⊆ (X), X^(2ρ−k) with 2ρ−k ≥ ρ; vacuous | holds; ρ ≥ 1 needed | none |
| 7.6 | P = X²(X+1), p = 2, θ ∈ [3/2,2); q = (X²), p = 5; P a unit; θ < 0 | weight 3 ≤ 2θ, derivative 3X²+2X = X² ∈ q, factor X of order > 1/2; X ∉ (X²); ord = 0 > θ against 0 ≤ pθ; no nonzero P of weight ≤ pθ < 0 | holds; prime needed | none |
| 7.7 | X^p − u over 𝔽_p(u); X_1 over 𝔽_2 | killed by ∂; ∇_0(X_1) = −X_0^(p−1) = X_0 ≠ 0 | holds; perfect needed | none |
| 7.8 | G = X_0^(p+1) in R(1,2); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1), p odd; r = 0 | (p+1)X_0^p = Φ(x), w_1(I) = 1/p; binom(p+1,p−1) = p(p+1)/2 ≡ 0, D_I(G) = X^p; I = (1,0) leaves exponents p−1, p−2; I = 0 | holds | none |
| 7.9, 7.10 | L = K; 𝔽_p ⊆ 𝔽_(p²); X_0^(p−1) ∈ J_(1/p)(X_1); c < 0 | λ = id; λ(αh) = λ(α)h; A = −1 of weight (p−1)/p − 1 + 1/p = 0; empty sum | holds | none |
| Layer 7 example | P = X_0^(p+1), q = (X_0) | binom(p+1,k)X_0^(p+1−k) ∈ q for k ≤ p, D_((p+1)ε_0) = 1 at weight (p+1)/p | holds | none |
| 8.1, 8.2 | σ = ∅; V = 0; A = L[x], V = K + Kx; 𝔽_2[X,Y]/(XY(X+Y)); e = 0 | t² = (t)²; G = L; L + Lx ⊆ Lx·L + L; A/(v) infinite for v ∈ {X, Y, X+Y}; L[V] finite-dimensional | holds; K infinite needed | none |
| 8.3–8.5 | G = Z²+3Z+1; u = (1,2), a = (2,1); G_1 = Z_1−Z_2, G_2 = Z_2−Z_1 | Z³ ≡ 8Z+3; remainder of Z_2² is Z_1² ≡ Z_1; −Z_2 has weight 1, not below g = 1, no constant remainder of Z_1 | holds; strictness needed | none |
| 8.6 | F = X_y − X_v, G = X_y; F = X_y², G = X_y; y ∉ S | G − F = X_v; (F,G) = (X_y); F itself | holds; irreducible needed | none |
| 8.7 | φ = ∅; σ = φ = {v}, U = K; the steps 3–5 | M = t f₀; t ∈ (t, Z + t h); Θ(X_v)^(a_v) − Z_v^(a_v) ∈ F_(g−1), w(β′) < #φ·g, n ≥ s+1 once y′ ≥ (s+1+#φ)g | holds | none |
| 8.8 | φ = ∅; w = (1,3), δ = 6; Layer 8 example | n_δ = 1, Q ∈ U; 7+4+1 = 12; columns (tX_v, t), (−t²X_u, tX_v), N = t²X_v² + t³X_u, leading coefficient X_u of weight 1 ≤ 2 | holds | none |
| 8.9 | σ = ∅; J = (X², XY, Y²); J = 0 | g_0 ∈ {0,1}; (X²,Y²)J = all quartic monomials = J²; g = 0, s = 0 | holds | none |
| 9.1 | S = Γ; weights (1,3), bound 6; weights (1,3,9), bound 9; general | ρ = 1; 12 ≥ 36/6; 10+7+4+1+1 = 23 ≥ 729/162; ∏a_v = (γ+1)^k p^(mk)/∏p^(j(v)) ≤ k! μ^k ρ | holds | none |
| 9.2, 9.3 | y ∉ S; R(1,2), Q = X_1; m = 0; r = 0; step count | monotone; −X_0^(p−1) ∈ J_2; P = Q; constant; (rm−1)! μ^(rm) ≤ p, c rises to 2rmδ then +δ | holds | none |
| 10.1 | J = (X), P = X², ρ = 2, c = 1; ρ = 1; the index count | G = X, weight 1 ≤ 3; G = P; ρi − s − (#σ+1)(ℓ−1) − 1 ≥ ℓ − ρ − s + #σ + 1 ≥ 0 as p^(s+ρ) ≥ s+ρ; weight ≤ icρ/ℓ ≤ (#σ+2)c | holds | none |
| 10.2 | m = 0; r = 0; N = 0; γ ≤ 2rm+1+r; κ(1,1,1) | κ = (r+2)N, h = Q; κ = 2N, h = 1; h = 1, κ = 0 (see C04); 1 ∈ J; 8, so p ≥ 11 | holds | C04 |
| 10.3 | dep constant m+1; dep constant 1; r = m = 1, Q = X_1 and Q = X_0^p | tw = id; h = Q, δ = γ ≤ N ≤ κ; D_(ε_1)(X_1) = 1, h = 1; h = x, δ = 1 ≤ 8 | holds | none |
| 11.1 | θ = 0; B = 2p−1, θ = 3/2, P = (X^p−X)² | k = 1, constant with a root; weight 2p ≤ 3p − 3/2, order 2 > 3/2 at every integer; general: (B+1)(⌊p^mθ⌋+1) > p^m Bθ | holds; B < p needed | none |
| 11.2 | n = 0; d = 0; M = 0; n = 1; p ≤ 3; step 2 inequalities; step 3 | constant of weight 0 not > θ; same; same; B = 2M+1 and (M+1)(⌊θ⌋+1) > Mθ; B(1,1,1) = 3; γ·m!μ^m ρ < m!μ^(m+1) ρδ = Bρδ, (2m+2)δ ≤ iθ; B(1,n,dM) = B(d,n,M) | holds | none |
| 11.2, Check against Tau Ceti | grid {0,…,B}^d, κ_u = B+1, g_u = X_u^(B+1) − ∏(X_u − i) | monomials of g_u have weight ≤ B/(B+1) < 1; (B+1)^d points; total degree ≥ (B+1)(⌊θ⌋+1) > Mθ | matches `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` | none |
| 11.3 | Ξ_l = y_l, dep = 1; dep = n; Ξ = y², d = n = 1; e₀ = 0 | X_(l,0)^(p^(n−1)); identity; X_0², weight doubles; constants of weight 0 | holds | none |
| 11.4 | θ′ < 0; T = ∅; d = 0; e₀ = 0; mixed depths | whole ring; 0-weights force Q = 0 or θ′ < 0; one box point, z unique; Ξ constant; ψ_Ξ = twist, injective | holds | none |
| Layer 11 example | Q = X_0^p − X_0 in R(1,2) | invariant under τ_⟨i⟩, in V(1,θ) for θ < 1/p; 1 ≤ Mθ forces M > p and (4M+1)² > p | consistent with 11.2 | none |

**Proof routes.** Each route was followed step by step with its inputs: 6.2 (stability of the span under ∇_u, the d + 1 independent derivatives, the cofactor expansion), 6.4 (the induction with J_1(Q₁) ⊆ J_2(Q)), 7.6 (additivity of the order over the domain R(dep)/q), 7.8 (Lucas and digitwise maximality), 8.2 (the four steps), 8.4 (uniqueness through top parts), 8.7 (the five steps), 8.8 (the ideal of polynomials with low coefficients in J[t], the weight of the matrix entries), 9.1 (the lattice count), 9.2, 10.1, 10.2, 11.2 (three steps), 11.3 and 11.4. Every input is a target of this roadmap, a section of a named supplier, or a pinned declaration.

**Supplier citations.** PolynomialsInWittCoordinates is neither on main nor an open pull request; it is a package on the board, earlier in the merge order, and was read at the state of its last repair. IntegralClosureOfIdealsAndReductions and its Part II were read on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | PolynomialsInWittCoordinates §2.4 | yes | yes | definition and laws of J_c |
| 6.1 | PolynomialsInWittCoordinates §2.6 | yes | yes | tw on coordinates, D_I∘tw |
| 6.2 | PolynomialsInWittCoordinates §1.6 | yes | yes | homogeneity under D_I |
| 6.2 | PolynomialsInWittCoordinates §2.1 | yes | yes | values of ∇ on coordinates, top coordinate |
| 6.2 | PolynomialsInWittCoordinates §2.2 | yes | yes | ∇_(l,j)^p = ∇_(l,j+1) when p·1 = 0 |
| 6.2 | PolynomialsInWittCoordinates §2.4 | yes | yes | ∇^k(Q) ∈ J_(k·w_1(ε)) |
| 6.3 | PolynomialsInWittCoordinates §1.6 | yes | yes | weight of ∇^k(Q₁) |
| 6.3 | PolynomialsInWittCoordinates §2.1 | yes | yes | |
| 6.3 | PolynomialsInWittCoordinates §2.2 | yes | yes | ∇_(l,0)^(p^j) = ∇_(l,j) |
| 6.3 | PolynomialsInWittCoordinates §2.3 | yes | yes | exponents divisible by p, over rings with p·1 = 0 |
| 6.3 | PolynomialsInWittCoordinates §2.4 | yes | yes | |
| 6.3 | PolynomialsInWittCoordinates §2.6 | yes | yes | tw preserves weights |
| 6.4 | PolynomialsInWittCoordinates §2.4 | yes | yes | J_(c′)(R) ⊆ J_(c+c′)(Q) |
| 6.4 | PolynomialsInWittCoordinates §2.5 | yes | yes | Φ and its homogeneity |
| 6.4 | PolynomialsInWittCoordinates §2.6 | yes | yes | tw∘Φ_(dep′) = Φ_dep for dep′ ≥ 1 |
| 7.1 | PolynomialsInWittCoordinates §1.5 | yes | yes | criterion for V_y |
| 7.1 | PolynomialsInWittCoordinates §1.8 | yes | yes | Leibniz rule and composition law |
| 7.2 | PolynomialsInWittCoordinates §1.1 | yes | yes | S_j involves indices ≤ j |
| 7.2 | PolynomialsInWittCoordinates §1.4 | yes | yes | definition of D_I |
| 7.3 | PolynomialsInWittCoordinates §1.1 | yes | yes | shape of S_n, S_n(ξ,0) = ξ_n |
| 7.3 | PolynomialsInWittCoordinates §1.4 | yes | yes | |
| 7.4 | PolynomialsInWittCoordinates §1.1 | yes | yes | |
| 7.4 | PolynomialsInWittCoordinates §1.3 | yes | yes | tensor decomposition over ι = ι₁ ⊔ ι₂ |
| 7.4 | PolynomialsInWittCoordinates §1.4 | yes | yes | |
| 7.5 | PolynomialsInWittCoordinates §2.4 | yes | yes | D_I(R) ∈ J_(c+w_1(I))(Q) |
| 7.6 | PolynomialsInWittCoordinates §1.4 | yes | yes | |
| 7.6 | PolynomialsInWittCoordinates §1.8 | yes | yes | Δ multiplicative |
| 7.7 | PolynomialsInWittCoordinates §2.3 | yes | yes | |
| 7.8 | PolynomialsInWittCoordinates §1.4 | yes | yes | |
| 7.8 | PolynomialsInWittCoordinates §1.5 | yes | yes | not visibly used by the route (N01) |
| 7.8 | PolynomialsInWittCoordinates §2.5 | yes | yes | image of Φ |
| 7.9 | PolynomialsInWittCoordinates §1.3 | yes | yes | base change |
| 7.9 | PolynomialsInWittCoordinates §2.4 | yes | yes | |
| 7.9 | PolynomialsInWittCoordinates §2.5 | yes | yes | |
| 7.10 | PolynomialsInWittCoordinates §1.6 | yes | yes | |
| 7.10 | PolynomialsInWittCoordinates §2.4 | yes | yes | |
| 8.2 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes | yes | degree-one parameters over an infinite field, m = dim A |
| 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes | yes | |
| 8.9 | IntegralClosureOfIdealsAndReductions Conventions | yes | yes | J ⊆ I with I^(n+1) = J·I^n |
| 9.1 | PolynomialsInWittCoordinates §1.2 | yes | yes | finitely many exponents of bounded weight, ι finite |
| 9.1 | PolynomialsInWittCoordinates §1.6 | yes | yes | |
| 9.1 | PolynomialsInWittCoordinates §2.4 | yes | yes | |
| 9.2 | PolynomialsInWittCoordinates §1.6 | yes | yes | ∇ lowers the top weight |
| 10.2 | PolynomialsInWittCoordinates §1.3 | yes | yes | base change to an algebraic closure |
| 10.2 | PolynomialsInWittCoordinates §1.6 | yes | yes | generators of J_c(Q) homogeneous |
| 10.2 | PolynomialsInWittCoordinates §2.4 | yes | yes | |
| 10.3 | PolynomialsInWittCoordinates §2.5 | yes | yes | |
| 10.3 | PolynomialsInWittCoordinates §2.6 | yes | yes | |
| 11.1 | PolynomialsInWittCoordinates §1.1 | yes | yes | coordinate 0 of Witt addition |
| 11.1 | PolynomialsInWittCoordinates §1.4 | yes | yes | |
| 11.1 | PolynomialsInWittCoordinates §2.5 | yes | yes | through the value formula (N01) |
| 11.2 | PolynomialsInWittCoordinates §1.3 | yes | yes | |
| 11.2 | PolynomialsInWittCoordinates §1.5 | yes | yes | |
| 11.2 | PolynomialsInWittCoordinates §1.7 | yes | yes | translation does not raise weight |
| 11.2 | PolynomialsInWittCoordinates §1.9 | yes | yes | powers: weights and V_y |
| 11.3 | PolynomialsInWittCoordinates §1.1 | yes | yes | weight between p^n and deg Φ·p^n for every Φ |
| 11.3 | PolynomialsInWittCoordinates §1.3 | yes | yes | evaluation reads truncations |
| 11.3 | PolynomialsInWittCoordinates §1.4 | yes | yes | |
| 11.3 | PolynomialsInWittCoordinates §1.9 | yes | yes | equal truncations give equal translations |
| 11.4 | PolynomialsInWittCoordinates §1.5 | yes | yes | |
| 11.4 | PolynomialsInWittCoordinates §1.6 | yes | yes | D_I maps V_y(ω,γ) into V_y(ω,γ − w_ω(I)) |

**Dependency check.** Output of the command of the brief: `depcheck: 48 roadmaps, 162 edges, 0 problem(s)`. No UPWARD and no CYCLE line. IntegralClosureOfIdealsAndReductionsPartII and PolynomialsInWittCoordinates both precede this roadmap in the merge order.

**Library declarations.** All 38 Mathlib names and 3 Tau Ceti names of the supplier contracts exist in the files named, at the pins, with the hypotheses the README attaches to them: `Polynomial.resultant_eq_zero_iff` over a field, `MvPolynomial.trdeg_of_isDomain` over a domain, `LinearMap.exists_monic_and_aeval_eq_zero` for a finite module, `TauCeti.exists_linear_normalization_of_finite` over an infinite field for a nontrivial algebra finite over the polynomial ring on a finite family, `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` over a field. No target of the roadmap is already proved at the pins: the search by object (Witt coordinates, ideals of coefficient operators, weighted-monic division, zero estimates on boxes) found only Tau Ceti's first-order `Ideal.derivativeIdeal`, a different object (N02).

**Ownership.** Searched by object in the roadmaps on main and in the open roadmap pull requests listed for this job: no other owner of ideals of derivatives in Witt coordinates, of division by weighted-monic systems, or of the zero estimate on integer boxes. The README's statements about its neighbours were checked in their texts: CharacterSumsOverFiniteFields §4.1 (root count through Hasse derivatives), GroebnerGeometry (division, elimination theorem of §1.7), DiophantineApproximationAndTranscendence §1.2 (divided derivatives, weighted index), IntegralClosureOfIdealsAndReductionsPartII (minimal reductions in local rings). The downstream consumers named in the README exist nowhere yet; the README says they are planned and assigns them nothing this roadmap needs.

**Sources.** The 12 locators verified in AAC26 at the cited commit: `FactorialCondition.lean` for 10.2 (over every field of characteristic p), 11.2 and 11.4 (over algebraically closed fields, as the README says), with κ and B as in the Conventions; `FactorialConditionMonicCondition.lean` for 7.1, 7.2, 9.1 and 11.1; `ArithmeticCondition.lean` for 7.2 and 8.3; `IdealDep.lean` for 6.2 (over infinite fields); `OutPrime.lean` for 7.6; `NumberFieldAtomBounds/DepWittVector.lean` for 11.3. Beyond these, the two statement files contain the source's statements of 7.3, 7.4, 7.5, 7.7 (over algebraically closed fields), 7.8, 8.1, 8.2, 8.4, 8.5 (for some remainder), 8.6, 8.7, 8.8, 8.9, 9.2, 9.3 and 10.1 (over algebraically closed fields), which agree with the README's; for these the README cites the files of the proofs, which were not read. In each case the README's remark on what is more general than the source is accurate. Wording: the source is Lean code with no prose; the README's statements are prose of its own, and none of the 11 passages compared shares wording or identifiers with it. Arrangement: Layer 8 contains the statements of `ArithmeticCondition.lean` except two (the radical step, which is 10.1, and the divisor clause, which is in 7.2) and moves the resultant step from the file's end to 8.6; the remaining order 8.1, 8.2, 8.4, 8.5, 8.7, 8.8 is forced by the `*Needs:*` lines of 8.2, 8.5, 8.7 and 8.8. The statements of `FactorialConditionMonicCondition.lean` are spread over Layers 7, 9 and 11 in another order. No layer maps onto a file.

## Not verifiable

- The files of AAC26 that the README cites for proofs (22 locators: those of 6.1, 6.3, 6.4, 7.2 to 7.5, 7.7 to 7.10, 8.1, 8.2, 8.4 to 8.9, 9.1 to 9.3, 10.1, 10.2, 11.1, 11.2 and 11.4 other than the statement files) were not read. `DerivativeIdealElimination/GrpOver.lean`, cited for 6.1, 6.3, 6.4 and 7.10, could not be fetched (the sources service returned "an unrecognised file"); in particular the sentence of 6.4 that the source states the existence of some bound over infinite fields and that its proof gives Λ was not checked. The statements themselves were verified mathematically, so only the attribution rests on these files.
- That the three `example`s and the file elaborate: no Lean was run in this pass; the elaborated signatures supplied with the job were read instead.
- The base PolynomialsInWittCoordinates is still under review on the board: its section numbers were read at its last repaired state and may change before it reaches main.

## Source issues

- none

## For the human reviewers

- **Licence.** The bodies of `explicitEliminationBound` and `zeroEstimateBound` and the hypothesis order of the Lean statements 10.2, 11.2 and 11.4 follow AAC26 `DerivativeIdealElimination/FactorialCondition.lean` (repository AndrewVSutherland/alpoge-anon-claude, Apache-2.0 per the manifest); names differ.
- **Licence.** AAC26 is an unrefereed GitHub repository, fetched from the repository of one of its named editors; the manifest classes it as an author's page.
- **Not tested.** The directory listing of AAC26 and its file `GrpOver.lean` could not be read; wording and arrangement were compared with six of its files only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a180793610d8dce0688d7768e8adb2aef577c8fc", "job": "RT-PolynomialsInWittCoordinatesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
