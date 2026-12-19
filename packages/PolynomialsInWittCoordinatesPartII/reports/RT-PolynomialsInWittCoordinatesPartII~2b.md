<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39275#issuecomment-7863164457 -->
Red team round 2 pass b (claude) of 6f315bd

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (commutative algebra of Witt coordinates). Only source: AAC26, a GitHub repository of machine-written Lean, unrefereed (verified from the fetched files); no refereed source found. Maintainers' decision 1 covers what it carries: 10.2 as stated, 6.4 over infinite fields with an unnamed bound, 11.2 and 11.4 over algebraically closed fields. Headline 10.3 and the every-field forms of 6.4, 11.2, 11.4 are the roadmap's own derivations. The source's authors do not match the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 33 statements compared with 1 source (AAC26: its three statement files in full, 28 proof files by the theorem proved, 3 further files in part; Lean code without prose or docstrings), none shared; largest share AAC26, 32 of 32 locators; contents compared with the declaration order of DIE/ArithmeticCondition.lean and DIE/FactorialConditionMonicCondition.lean: independent (their statements are regrouped by subject over Layers 7 to 11; inside Layer 8 the order is the one the Needs lines force, 8.3 → 8.4 → 8.5 → 8.8 and 8.1, 8.2 → 8.7 → 8.8).

**Research link:** README, Downstream consumers: the two eliminations and the zero estimate are inputs of planned roadmaps on effective abc inequalities, Roth–Ridout and subspace theorems and prime vanishing; the source is the Alpöge–Anonymous–Claude Lean development (readable edition Sutherland, 2026), project on abc, Roth, subspace and class groups. Rests on the README and the source's file paths.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline 10.3 and the every-field forms of 6.4, 11.2 and 11.4 are the roadmap's own derivations from an unrefereed Lean source. No finding; three small corrections and one format note, none blocking. All nine remarks of round 1 are repaired at this head and no repair introduced an error. The full pass was run again: all 33 sections, their 77 Checks and 6 layer examples were recomputed, the five formal statements were compared with their sections and with the source's statements, and every supplier citation was resolved again, the base roadmap at the newer head of its package.

## Round 1 remarks at this head

| round 1 remark | repaired passage at 6f315bd | state |
|---|---|---|
| 1a/C01, 1b/C03: proved examples compute Convention witnesses | `Suggested.lean` holds no `example`; 12 definitions and 5 theorems remain | repaired |
| 1a/C02: Lean 10.2 is an instance of Lean 10.3 | docstring of `exists_form_weightOneEmbedding_mem_derivativeIdeal_explicit`: "It is the case `ι = Fin r`, `dep` constant `m + 1` of 10.3 below, and is stated in its own right because the route proves it first and its consumers cite it in this form." | repaired |
| 1a/C03, 1b/C02: letters attributed to the source in 8.3 | "(AAC26, DIE/ArithmeticCondition.lean: the hypotheses of the statements that 8.4, 8.5, 8.7 and 8.8 restate, weighted-monic systems in the first two and weighted expansions with elimination data in the last two.)"; checked against the file (AAC26 DIE/ArithmeticCondition.lean lines 32–44 and 46–80) | repaired |
| 1a/C04: N ≥ 1 is the route's hypothesis | new Checks of 10.2 and 10.3 ("N = 0: the conclusion still holds, since γ = 0 makes Q a nonzero constant … h = 1 has degree 0 = κ(r, m, 0)"); recomputed: κ(r, m, 0) = 0, J contains D_0(Q) = Q | repaired |
| 1b/C01: δ untyped in 8.8 | "an elimination datum along φ ⊆ σ, δ ∈ ℕ with δ < g"; the Check φ = ∅ (n_δ = 1) now holds, and the source has δ : ℕ (same file, line 77) | repaired |
| 1a/N01: three Needs lines | 7.8 lists base §§1.1, 1.4, 1.6, 2.5; 6.4 adds "for the first Check, PolynomialsInWittCoordinates §§1.5 and 1.6"; 11.1 cites the value formula of base §2.5 | repaired |
| 1a/N02: `derivativeIdeal` against Tau Ceti's `Ideal.derivativeIdeal` | Names bullet: "is a different object from Tau Ceti's `Ideal.derivativeIdeal` … the two agree in depth 1 for 1 ≤ c < 2"; checked on (Q): I ⊔ span D(I) = (Q, ∂_iQ) = J_1(Q) in depth 1 | repaired |
| 1a/N03, 1b/N01: citations without a sign | "the Conventions of PolynomialsInWittCoordinates and in PolynomialsInWittCoordinates §§1.2–2.6"; "derived from PolynomialsInWittCoordinates §1.1" | repaired |
| 1b/N02: AH unused | locator of 6.2 takes the nonvanishing of det M from AH/SaturationNatDegreeSmulLe.lean; its hypotheses (a map with the Leibniz rule sending constants and the variable to constants, p-th iterate the derivative, degree below p, a domain of characteristic p) are at lines 105–108, 167 and 193–205 of that file, and DIE/IdealDep.lean line 20 has the infinite field | repaired |

No repair changed a statement of a section or a Lean signature; the new sentences were recomputed (rows 6.2, 8.8, 10.2, 10.3 and Names of the table below).

## C01 — The fourth Check of 6.4 says that h = x_l meets the conclusion "for every Q", which fails when N = 0

The Check on the hypothesis dep ≥ 1 (line 105) argues that for a variable of depth 0, Φ(x_l) = 0 and so h = x_l satisfies the conclusion for every Q. The conclusion also asks for deg h ≤ Λ(s, N), and Λ(s, 0) = 0: for N = 0 the form x_l, of degree 1, is not admitted (there Q is a nonzero constant and h = 1 works for another reason). The point of the Check stands for N ≥ 1. Writing "for every Q once N ≥ 1" makes the sentence true.

## C02 — "Since w(β′) < #φ·g" in step 4 of 8.7 is false for φ = ∅, the case of the section's first Check

In step 4 of the route of 8.7 (line 370) the reduced exponent β′ < a is said to have w(β′) < #φ·g. For φ = ∅ this reads 0 < 0. The bound that holds for every φ is w(β′) ≤ Σ_v (a_v − 1)·w(v) ≤ #φ·g, and the step only uses the weak form: w(β′) + n·g ≥ (s + 1 + #φ)·g with w(β′) ≤ #φ·g gives n ≥ s + 1. Replace "<" by "≤".

## C03 — The depth-1 case of 11.1 is an instance of CharacterSumsOverFiniteFields §4.1 only over finite fields

Scope and ownership (line 628) says that the depth-1 case of 11.1 is an instance of the root count with multiplicity of CharacterSumsOverFiniteFields. That roadmap's §4.1 states the root-count inequality for its standing field F, which its Conventions take finite (`[Field F] [Finite F]`), while 11.1 holds over every field of characteristic p. The comparison is exact for finite K; for the rest it is the same count, proved in 11.1 from Mathlib's `Polynomial.card_roots'` and `Polynomial.count_roots`. "for finite K an instance of it" would say what holds.

## N01 — The third Check of 11.4 uses 6.1 and `WittVector.coeff_frobenius_charP`, which the section's Needs line does not list

The layer's Dependencies paragraph marks both as used in a Check; the Needs line of 11.4 (line 578) could carry the same words ("for the third Check, 6.1 and Mathlib `WittVector.coeff_frobenius_charP`"), as the Needs line of 6.4 does for its first Check.

## The pass: formal statements

Context of every declaration: `variable (p : ℕ) [Fact p.Prime] {ι : Type*}`. No Lean was run in this pass; the elaborated types are those produced for this head, read line by line against the README. Three definitions have types without `[Fact p.Prime]`: `wittPoint`, `coordWeight` and `weightOneEmbedding`. None of the three uses the primality (a Witt vector with given coordinates, a weight, a map of polynomial rings), and every definition that adds Witt vectors keeps it.

| declaration | binders that matter | README | values computed | result |
|---|---|---|---|---|
| `Coord` | `dep : ι → ℕ` | Γ(dep) | Σ-type over `Fin (dep l)`; text identical to the base's file | agrees |
| `wittPoint` | `S` commutative ring | generic point | coordinates below dep, 0 beyond; identical to the base | agrees |
| `wittComul` | `K` commutative ring | Δ, base §1.3 | X in the coefficients, Y outside; p = 3, depth 2: X_1 ↦ X_1 + Y_1 − X_0²Y_0 − X_0Y_0² | agrees |
| `coeffOp` | — | D_I, base §1.4 | coefficient of the outer Y^I: D_(ε_0)(X_1) = −X_0^(p−1), D_(ε_1)(X_1) = 1 | agrees |
| `wittTranslate` | point over K | τ_y(P) = P(y ⊕ X) | depth 1: X ↦ X + y | agrees |
| `coordWeight` | integer exponent j + 1 − dep | w_ω | p = 3, depth 2: 1/3 and 1; X_0²X_1 ↦ 5/3 | agrees |
| `vanishingSubspace` | strict inequality | V_y(ω, θ) | Q = X_0^p − X_0 at ⟨i⟩ in depth 2: member exactly for θ < 1/p | agrees |
| `derivativeIdeal` | `c : ℝ` | J_c(Q), base §2.4 | J_0(Q) = (Q); c < 0 gives 0; J_1(X_1²) over 𝔽_3 = (X_1, X_0³) | agrees |
| `weightOneEmbedding` | junk value 0 at depth 0 | Φ, base §2.5 | depth 2: x ↦ X_0^p; depth 0: x ↦ 0 | agrees |
| `qualitativeEliminationBound` | — | Λ | Λ(1, 3) = 12, Λ(2, 2) = 42, Λ(s, 0) = 0 | agrees |
| `explicitEliminationBound` | — | κ | κ(1, 1, 1) = 8, κ(0, m, N) = 2N, κ(r, m, 0) = 0 | agrees |
| `zeroEstimateBound` | truncated `n - 1` | B | B(1, 2, 1) = 25, B(d, 0, M) = 1, B(1, 1, M) = 2M + 1 | agrees |
| `exists_form_weightOneEmbedding_mem_derivativeIdeal` | `[Fintype ι]`, `[Field K] [CharP K p]`, `hdep`, `hs` (truncated `dep l - 1`, harmless under `hdep`), budget `2 * ↑s` | 6.4 | ι empty: Q constant, h = 1, δ = 0; all depths 1: h = Q, δ = γ ≤ N; N = 0: Q constant, J the unit ideal | agrees, true |
| `…_explicit` | `Fin r`, depth `m + 1`, `hN`, budget `↑(2 * r * m + 1 + r)` | 10.2 | r = 0: h = 1, κ = 2N; m = 0: h = Q, κ = (r + 2)N; r = m = N = 1: p ≥ 11 | agrees, true |
| `…_explicit_of_le` | `[Fintype ι]`, `hr`, `hdep : 1 ≤ dep l ∧ dep l ≤ m + 1` | 10.3 | dep constant m + 1: 10.2; dep constant 1: h = Q, δ = γ ≤ N ≤ κ | agrees, true |
| `eq_zero_of_forall_mem_vanishingSubspace_box` | `Fin d`, depth n, `hθ : 0 < θ`, box of integers cast to `WittVector p K` | 11.2 | d = 0, n = 0 or M = 0: Q constant, weight 0 > θ fails; n = 2, d = M = 1, θ = 1: B = 25, p ≥ 29, Q = f(X_0) + cX_1 forces c = 0 (D_(ε_1)(Q) = c, w_1(ε_1) = 1 ≤ θ) and then f = 0 (f(X_0 + i) of degree ≤ p has no monomial of weight > 1); Q = X_0^p − X_0 needs M > p and then B = (4M + 1)² > p | agrees, true |
| `mem_vanishingSubspace_of_forall_mem_vanishingSubspace_box` | `[Finite ι]`, `hdep`, `T.indicator 1`, `hN : ↑e₀ * N ≤ ↑M * θ` | 11.4 | d = 0: one box point, conclusion by monotonicity in θ; e₀ = 0: the same; N < 0: Q = 0; identity substitution with θ′ = 0: 11.2 | agrees, true |

Headline theorems of the README: 6.4, 10.2, 10.3, 11.2, 11.4. All five are stated, on the carriers the README names, and the module docstring says that all are statable. Nothing is a stand-in; no `set_option`, no sorry'd data, no `example`, no `lemma`. Nothing is padding: the twelve definitions are the carriers and bounds the five statements need.

## The pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: weights, bounds | p = 3, X_0²X_1; Λ(1, 3), Λ(2, 2), κ(1, 1, 1), B(1, 2, 1), B(d, 0, M) | ‖·‖ = 5, weight 5/3; 12, 42, 8, 25, 1 | as printed | none |
| Names: J_c against `Ideal.derivativeIdeal` | depth 1, Q = X², c = 1 | (X², 2X) on both sides | agree in depth 1, 1 ≤ c < 2 | none |
| 6.1 | dep′ = 1, dep = 2 over 𝔽_p; Q = X_0; a variable with dep′ = 0 | tw(X_0) = X_0^p; J_(1/2)(X_0^p) = (X_0^p) since binom(p, k) = 0, both unit at c = 1; all exponents of the new variable free in the basis | true over rings with p·1 = 0 | none |
| 6.2 | Q = X_1; Q = X_1² over 𝔽_3; Q = X_1^p | det = X_0^(p−1), weight 1 − 1/p = 2 − (1 + 1/p); rows (0, 0, 1), (0, X_0², 0), (2X_0⁴, 2X_0, 0), det = −2X_0⁶ = X_0⁶, weight 2 = 6 − 4; zero rows | true over every field of characteristic p | none |
| 6.3 | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1) | k = 0, Q′ = X_0²; k = p − 1, Q′ = (p − 1)! = −1, weight 0 ≤ (p − 1)/p | true | none |
| 6.4 | all depths 1; γ ≤ 2s; Q = X_1³, s = 1; N = 0 with a depth-0 variable | h = Q; h = 1; 3X_1 and −X_0^(3p−3) mod X_1 in J_2, 1 ∉ J_2; Λ(s − 1, N(N + 1)) = Λ(s, N); deg x_l = 1 > Λ(s, 0) = 0 | theorem true; one Check sentence fails at N = 0 | C01 |
| Layer 6 example | Q = X_1² over 𝔽_3 | D_(ε_1) = 2X_1, D_(2ε_0) ≡ X_0⁴, D_(3ε_0) ≡ 2X_0³ mod X_1; J_1 = (X_1, X_0³) | as printed | none |
| 7.1 | depth 1, q = (X); θ < 0; products; composition | X^(⌊θ⌋+1) ∣ F; every F; w(I′) ≤ s or w(I″) ≤ t; w(L) = w(I) + w(J) | true | none |
| 7.2 | (2X + 1)² over ℤ/4; R = 0; (X + X²)(1 + X) | 1, top weight 0 ≠ 2; every F divides 0; bottom 1, top 3, also in characteristic 2 | true | none |
| 7.3 | S = Γ; depth 1, S = ∅; p = 2, S = {(l, 0)} | identity; Q(X + Z); τ_S(X_1) = X_1 + Z_1 | true | none |
| 7.4 | Q = X_1X_2 + X_2, b = ε_2 | X + 1 and X + z + 1 | true | none |
| 7.5 | ρ = 0; Q = X², c = 0, δ = 1; δ < 0 | 1 ∈ J⁰ fails; X^(2ρ) to order > ρ; empty | true | none |
| 7.6 | P = X²(X + 1), p = 2, θ ∈ [3/2, 2); q = (X²), p = 5, θ = 1/2; ord_q(P) = ∞ | factor X to order > 1/2; fails; excluded, since D_a(P) = P_a for a of top weight is a unit | true | none |
| 7.7 | X^p − u over 𝔽_p(u); X_1 over 𝔽_2; ι empty | killed by ∂; ∇_0(X_1) = X_0; no irreducible element | true for perfect K | none |
| 7.8 | G = X_0^(p+1); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1) | (p + 1)X_0^p = Φ(x), w_1(I) = 1/p; I = (1, p − 1): (p + 1)X^p + (p − 1)·binom(p + 1, 2)·X^(p−2)Y² = X^p, δ = 2 − 1; I = (1, 0) leaves the image | true | none |
| 7.9, 7.10 | L = K; 𝔽_p ⊆ 𝔽_(p²); X_0^(p−1) = −D_(ε_0)(X_1); c < 0 | h′ = h; λ(α)·h; A = −1 of weight 0; empty sum | true | none |
| Layer 7 example | P = X_0^(p+1), q = (X_0) | D_(kε_0)(P) ∈ q for k ≤ p, D_((p+1)ε_0)(P) = 1 of weight (p + 1)/p | as printed | none |
| 8.1, 8.2 | σ = ∅; V = 0; A = L[x], V = K + Kx; 𝔽_2[X, Y]/(XY(X + Y)) | t, t² dependent; V′ = 0, s = 0; L + Lx ⊆ Lx + L; A/(v) infinite for v = X, Y, X + Y | true, K infinite needed | none |
| 8.3, 8.4, 8.5 | Z² + 3Z + 1; u = (1, 2), a = (2, 1); G_1 = Z_1 − Z_2, G_2 = Z_2 − Z_1 | Z³ ↦ 8Z + 3; Z_2² ↦ Z_1; no constant remainder of Z_1 | true | none |
| 8.6 | F = X_y − X_v, G = X_y; F = X_y², G = X_y | X_v; (X_y) ∩ K[S ∖ {y}] = 0 | true | none |
| 8.7 | φ = ∅; σ = φ = {v}, U = K; steps 3 to 5 | M = t·f₀; M = t; Ψ(P^(s+1)) ⊆ I + F_((s+1)g−1), F_y ⊆ I + F_(y₀), monic annihilator; w(β′) = 0 against #φ·g = 0 for φ = ∅ | true; one inequality of the route is strict where it must be weak | C02 |
| 8.8 | Layer 8 example; φ = ∅, δ = 0; weights (1, 3), δ = 6 | columns (tX_v, t), (−t²X_u, tX_v), N = t²X_v² + t³X_u; n_0 = 1; 7 + 4 + 1 = 12 | true | none |
| 8.9 | σ = ∅; J = (X², XY, Y²); J = 0 | g_0 ∈ {0, 1}; (X², Y²)·J = J²; A = K, e = 0 | true | none |
| 9.1 | S = Γ; weights (1, 3), bound 6; (1, 3, 9), bound 9 | ρ = 1; 12 ≥ 6; 22 + 1 = 23 ≥ 9/2; ∏a_v = (γ + 1)^k·p^(mk)/∏p^(j(v)) ≤ k!·μ^k·ρ | true | none |
| 9.2, 9.3 | y ∉ S; R(1, 2), Q = X_1; m = 0; r = 0 | trivial; −X_0^(p−1) ∈ J_2; P = Q, ρ = 1; γ·k!·μ^k·ρ < k!·μ^(k+1)·δρ ≤ pρδ; w_1(a)/p ≥ p^(−m) | true | none |
| 10.1 | J = (X), P = X², ρ = 2, c = 1; ρ = 1 | G = X of weight 1 ≤ 3; G = P; ρi − s − (#σ + 1)(ℓ − 1) − 1 ≥ ℓ − ρ − s + #σ ≥ 0, as ℓ = p^(s+ρ) ≥ s + ρ | true | none |
| 10.2, 10.3 | m = 0; r = 0; N = 0; r = m = N = 1; dep constant 1 | κ = (r + 2)N; 2N; 0 with h = 1; 8, p ≥ 11; c·(r(m + 1) + 2)/p^m = κ; δ = γ ≤ N ≤ κ | true | none |
| 11.1 | θ = 0; B = 2p − 1, θ = 3/2, P = (X^p − X)² | constant term 0; 2p ≤ 3p − 3/2 and P ≠ 0 | true, B < p needed | none |
| 11.2 | depth 1 in d variables against `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow`; step 2; step 3 | κ_u = B + 1, weight of g_u at most B/(B + 1) < 1, a monomial of degree ≥ (B + 1)(⌊θ⌋ + 1) > Mθ; γ + 1 < iMθ + 2 ≤ μδ for large i, γ·m!·μ^m·ρ ≤ Bρδ; B(1, n, dM) = B(d, n, M) | true | none |
| 11.3 | Ξ_l = y_l, dep = 1; dep = n; Ξ = y² | Φ; identity; R((X + ω)²) = R(ω² + (2ωX + X²)), no constant term; upper bound e₀·p^(j+1−dep(l)) and lower bound p^(j+1−dep(l)) from base §1.1 applied to Ξ_l and to Ξ_l(ω + y) − Ξ_l(ω) | true | none |
| 11.4 | θ′ < 0; identity substitution; mixed depths; N < 0 | empty; 11.2; ψ_Ξ is the twist, injective; Q = 0 | true | none |
| Layer 11 example | Q = X_0^p − X_0 in R(1, 2) | invariant under every τ_⟨i⟩; M > p forces B > p | as printed | none |
| Scope: neighbours | CharacterSumsOverFiniteFields §4.1; GroebnerGeometry; DiophantineApproximationAndTranscendence §1.2 | root count over a finite field; elimination theorem of Gröbner bases; divided derivatives and weighted index | one comparison holds only for finite K | C03 |

## Supplier citations

PolynomialsInWittCoordinates is a package on the board, earlier in the merge order (line 135, this roadmap at line 445); it is neither on main nor an open pull request of the roadmap repository, which is why the tools report one citation as found nowhere. It was read at the head of its package after its second repair round (commit ca7a1b9), newer than the head the round 1 repair read: Layers 1 and 2 keep their section numbers and every statement used here. The two integral-closure roadmaps are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 6.1 | PolynomialsInWittCoordinates §2.6 | yes (its package on the board, head ca7a1b9) | yes | twists, tw∘Φ_(dep′) = Φ_dep, D_I∘tw, J_c under tw |
| 6.2 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 6.2 | PolynomialsInWittCoordinates §2.1 | yes (its package on the board, head ca7a1b9) | yes | ∇_β a derivation, its values on coordinates, ∇ = ∂ at the top coordinate |
| 6.2 | PolynomialsInWittCoordinates §2.2 | yes (its package on the board, head ca7a1b9) | yes | ∇_(l,j)^p = ∇_(l,j+1) when p·1 = 0, hence ∇_(l,0)^(p^j) = ∇_(l,j) |
| 6.2 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 6.3 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 6.3 | PolynomialsInWittCoordinates §2.1 | yes (its package on the board, head ca7a1b9) | yes | ∇_β a derivation, its values on coordinates, ∇ = ∂ at the top coordinate |
| 6.3 | PolynomialsInWittCoordinates §2.2 | yes (its package on the board, head ca7a1b9) | yes | ∇_(l,j)^p = ∇_(l,j+1) when p·1 = 0, hence ∇_(l,0)^(p^j) = ∇_(l,j) |
| 6.3 | PolynomialsInWittCoordinates §2.3 | yes (its package on the board, head ca7a1b9) | yes | kernel of ∇_(l,0): exponents at the coordinates of l divisible by p, over rings with p·1 = 0 |
| 6.3 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 6.3 | PolynomialsInWittCoordinates §2.6 | yes (its package on the board, head ca7a1b9) | yes | twists, tw∘Φ_(dep′) = Φ_dep, D_I∘tw, J_c under tw |
| 6.4 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 6.4 | PolynomialsInWittCoordinates §2.5 | yes (its package on the board, head ca7a1b9) | yes | Φ, homogeneity of Φ(f), value at integer points |
| 6.4 | PolynomialsInWittCoordinates §2.6 | yes (its package on the board, head ca7a1b9) | yes | twists, tw∘Φ_(dep′) = Φ_dep, D_I∘tw, J_c under tw |
| 6.4 | PolynomialsInWittCoordinates §1.5 | yes (its package on the board, head ca7a1b9) | yes | τ_y(P) = Σ (D_a P)(y)·X^a, criterion for V_y, constant term of D_I(P) |
| 6.4 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 7.1 | PolynomialsInWittCoordinates §1.5 | yes (its package on the board, head ca7a1b9) | yes | τ_y(P) = Σ (D_a P)(y)·X^a, criterion for V_y, constant term of D_I(P) |
| 7.1 | PolynomialsInWittCoordinates §1.8 | yes (its package on the board, head ca7a1b9) | yes | Leibniz rule; D_I∘D_J = Σ n_L·D_L with d(L) = d(I) + d(J) |
| 7.2 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | weighted homogeneity of structure polynomials, shape of S_n, S_n(ξ, 0) = ξ_n, bounds p^n and deg Φ·p^n |
| 7.2 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 7.3 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | weighted homogeneity of structure polynomials, shape of S_n, S_n(ξ, 0) = ξ_n, bounds p^n and deg Φ·p^n |
| 7.3 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 7.4 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | weighted homogeneity of structure polynomials, shape of S_n, S_n(ξ, 0) = ξ_n, bounds p^n and deg Φ·p^n |
| 7.4 | PolynomialsInWittCoordinates §1.3 | yes (its package on the board, head ca7a1b9) | yes | points, tensor decomposition over ι = ι₁ ⊔ ι₂, base change as Hopf algebras |
| 7.4 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 7.5 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 7.6 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 7.6 | PolynomialsInWittCoordinates §1.8 | yes (its package on the board, head ca7a1b9) | yes | Leibniz rule; D_I∘D_J = Σ n_L·D_L with d(L) = d(I) + d(J) |
| 7.7 | PolynomialsInWittCoordinates §2.3 | yes (its package on the board, head ca7a1b9) | yes | kernel of ∇_(l,0): exponents at the coordinates of l divisible by p, over rings with p·1 = 0 |
| 7.8 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | weighted homogeneity of structure polynomials, shape of S_n, S_n(ξ, 0) = ξ_n, bounds p^n and deg Φ·p^n |
| 7.8 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 7.8 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 7.8 | PolynomialsInWittCoordinates §2.5 | yes (its package on the board, head ca7a1b9) | yes | Φ, homogeneity of Φ(f), value at integer points |
| 7.9 | PolynomialsInWittCoordinates §1.3 | yes (its package on the board, head ca7a1b9) | yes | points, tensor decomposition over ι = ι₁ ⊔ ι₂, base change as Hopf algebras |
| 7.9 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 7.9 | PolynomialsInWittCoordinates §2.5 | yes (its package on the board, head ca7a1b9) | yes | Φ, homogeneity of Φ(f), value at integer points |
| 7.10 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 7.10 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 8.2 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes (main) | yes | graded Noether normalisation; degree-one parameters for infinite k and generation in degree one |
| 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes (main) | yes | graded Noether normalisation; degree-one parameters for infinite k and generation in degree one |
| 8.9 | IntegralClosureOfIdealsAndReductions, Conventions | yes (main) | yes | J ⊆ I with I^(n+1) = J·I^n; used in the statement only |
| 9.1 | PolynomialsInWittCoordinates §1.2 | yes (its package on the board, head ca7a1b9) | yes | finitely many exponent vectors of weight ≤ γ for finite ι |
| 9.1 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 9.1 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 9.2 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 10.2 | PolynomialsInWittCoordinates §1.3 | yes (its package on the board, head ca7a1b9) | yes | points, tensor decomposition over ι = ι₁ ⊔ ι₂, base change as Hopf algebras |
| 10.2 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |
| 10.2 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | J_c(Q) and its laws (monotone, D_I(R) ∈ J_(c+w_1(I)), J_(c′)(R) ⊆ J_(c+c′), ∇_β^k) |
| 10.3 | PolynomialsInWittCoordinates §2.5 | yes (its package on the board, head ca7a1b9) | yes | Φ, homogeneity of Φ(f), value at integer points |
| 10.3 | PolynomialsInWittCoordinates §2.6 | yes (its package on the board, head ca7a1b9) | yes | twists, tw∘Φ_(dep′) = Φ_dep, D_I∘tw, J_c under tw |
| 11.1 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | weighted homogeneity of structure polynomials, shape of S_n, S_n(ξ, 0) = ξ_n, bounds p^n and deg Φ·p^n |
| 11.1 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 11.1 | PolynomialsInWittCoordinates §2.5 | yes (its package on the board, head ca7a1b9) | yes | Φ, homogeneity of Φ(f), value at integer points |
| 11.2 | PolynomialsInWittCoordinates §1.3 | yes (its package on the board, head ca7a1b9) | yes | points, tensor decomposition over ι = ι₁ ⊔ ι₂, base change as Hopf algebras |
| 11.2 | PolynomialsInWittCoordinates §1.5 | yes (its package on the board, head ca7a1b9) | yes | τ_y(P) = Σ (D_a P)(y)·X^a, criterion for V_y, constant term of D_I(P) |
| 11.2 | PolynomialsInWittCoordinates §1.7 | yes (its package on the board, head ca7a1b9) | yes | τ_y does not raise ω-weight for ω ≥ 0 |
| 11.2 | PolynomialsInWittCoordinates §1.9 | yes (its package on the board, head ca7a1b9) | yes | weight bounds and V_y under products and powers; truncations |
| 11.3 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | weighted homogeneity of structure polynomials, shape of S_n, S_n(ξ, 0) = ξ_n, bounds p^n and deg Φ·p^n |
| 11.3 | PolynomialsInWittCoordinates §1.3 | yes (its package on the board, head ca7a1b9) | yes | points, tensor decomposition over ι = ι₁ ⊔ ι₂, base change as Hopf algebras |
| 11.3 | PolynomialsInWittCoordinates §1.4 | yes (its package on the board, head ca7a1b9) | yes | D_I, τ_y, V_y(ω, θ), τ_(y⊕y′) = τ_y∘τ_(y′), D_I∘τ_y = τ_y∘D_I |
| 11.3 | PolynomialsInWittCoordinates §1.9 | yes (its package on the board, head ca7a1b9) | yes | weight bounds and V_y under products and powers; truncations |
| 11.4 | PolynomialsInWittCoordinates §1.5 | yes (its package on the board, head ca7a1b9) | yes | τ_y(P) = Σ (D_a P)(y)·X^a, criterion for V_y, constant term of D_I(P) |
| 11.4 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I lowers ω-weight by w_ω(I), keeps homogeneity, maps V_y(ω, γ) into V_y(ω, γ − w_ω(I)) |

The dependency check, run as the brief gives it, printed one line:

    depcheck: 49 roadmaps, 172 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Ownership. Searched by object in the roadmaps on main and in the open roadmap pull requests: weighted-monic systems, lower-closed sets of Witt coordinates, ideals of derivatives, the zero estimate on integer boxes, few generators up to powers. No other roadmap states any of them (the two hits are a Young-diagram remark and a sentence on field algebras, both unrelated). The seven carrier definitions of `Suggested.lean` are, character for character, those of the base's file, in this roadmap's namespace, so no fully qualified name is declared twice; the base's file declares neither `derivativeIdeal` nor `weightOneEmbedding`. The package adds nothing to a supplier (`additions.json` is empty), states no gap, and the pull request changes only the package folder and its reports. Statements that Mathlib or Tau Ceti already has are cited, not restated: 8.1 is a count from three Mathlib declarations used with the shape 8.7 and 8.9 need, and the depth-1 cases are compared with the library in Checks.

## Verified sound

- 17 declarations read against their sections and their elaborated types (12 definitions, 5 theorems); 7 carrier definitions compared with the base's file by text.
- 33 sections read and recomputed, with 77 Checks and 6 layer examples. No Check is false as a test of its statement apart from the sentence of C01; each tests a hypothesis, a convention or a boundary case, and none restates a definition.
- Source locators: 32 locator clauses naming 39 files of AAC26, all present at the cited commit. Statements matched with the source's statement files: 7.1 to 7.8, 9.1 to 9.3 and 11.1 with DIE/FactorialConditionMonicCondition.lean (lines 13–85); 8.1 to 8.9 and 10.1 with DIE/ArithmeticCondition.lean (lines 21–99); 10.2, 11.2 and 11.4 with DIE/FactorialCondition.lean (lines 24–43); 6.4 with DIE/GrpOver.lean (lines 798–804, an unnamed bound over infinite fields, as the README says). For 28 proof files the theorem each proves was matched with the section that cites it. Every "over infinite fields", "over algebraically closed fields" and "in constant depth" remark agrees with the source.
- 64 supplier citations checked (table above). the 38 Mathlib and 3 Tau Ceti declarations of the contracts found at the pins in the files the contracts name; `TauCeti.exists_linear_normalization_of_finite` and `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` read with their hypotheses, and the second applied by hand to the grid of the Check of 11.2.
- Every generalisation the README calls its own was rederived without the dropped hypothesis: 6.2 and 6.4 over every field of characteristic p with the bound Λ; 7.7, 9.2, 9.3 and 10.1 over infinite perfect fields; 7.3, 7.4 and 7.8 in every depth; 6.1; 7.9; 10.3; 11.2 and 11.4 over every field of characteristic p; 11.3 from the two bounds of base §1.1.
- Needs lines against routes: every section a route cites is on its Needs line (N01 is the one Check that goes beyond it); no forward reference, no cycle between layers; cross-roadmap citations all carry the roadmap's name and a section sign.
- Policy: no pull-request number, no process narrative, no machine path, no `lemma`, no `set_option`, no algorithm; every section has a locator or says that the statement is the roadmap's.

## Not verifiable

- Elaboration of `Suggested.lean`: not run in this pass (no Lean command is given to it); the elaborated types supplied for this head were read instead.
- The proofs inside DIE/FiniteDimensionalIffFg.lean (8.2), DIE/HnormHcomapEq.lean, DIE/SubmodulePolynomial.lean and DIE/MvPolynomialPolynomial2.lean (8.7) were not followed line by line; the theorems they prove were matched, and the routes of 8.2 and 8.7 were checked by derivation.
- APM/NumberFieldAtomBounds/DepWittVector.lean (11.3): the file exists and HGGHspan.lean uses its three lemmas in the roles of (i), (ii) and (iii); the clauses were checked by derivation, not against the file's statements.
- The base roadmap is still under review as a package; its section numbers were resolved at its present head and can change in its later rounds.
- The downstream consumers are named as planned and exist nowhere yet.

## Source issues

- none

Source independence: 33 statements compared with 1 source (AAC26: its three statement files in full, 28 proof files by the theorem proved, 3 further files in part; Lean code without prose or docstrings), none shared; largest share AAC26, 32 of 32 locators; contents compared with the declaration order of DIE/ArithmeticCondition.lean and DIE/FactorialConditionMonicCondition.lean: independent (their statements are regrouped by subject over Layers 7 to 11; inside Layer 8 the order is the one the Needs lines force, 8.3 → 8.4 → 8.5 → 8.8 and 8.1, 8.2 → 8.7 → 8.8).

Research link: README, Downstream consumers: the two eliminations and the zero estimate are inputs of planned roadmaps on effective abc inequalities, Roth–Ridout and subspace theorems and prime vanishing; the source is the Alpöge–Anonymous–Claude Lean development (readable edition Sutherland, 2026), project on abc, Roth, subspace and class groups. Rests on the README and the source's file paths.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (commutative algebra of Witt coordinates). Only source: AAC26, a GitHub repository of machine-written Lean, unrefereed (verified from the fetched files); no refereed source found. Maintainers' decision 1 covers what it carries: 10.2 as stated, 6.4 over infinite fields with an unnamed bound, 11.2 and 11.4 over algebraically closed fields. Headline 10.3 and the every-field forms of 6.4, 11.2, 11.4 are the roadmap's own derivations. The source's authors do not match the pull request's author.

## For the human reviewers

- **Scope.** Headline 10.3 (mixed depths) and the forms of 6.4, 11.2 and 11.4 over every field of characteristic p are not in AAC26 (README lines 94, 498, 535, 574); each follows from its statements by twists or base change. Does decision 1 extend to them?
- **Licence.** The five theorems of `Suggested.lean` keep the hypotheses, their order and several binder names (Ξ, e₀, T, N, θ, θ') of the Apache-2.0 repository AndrewVSutherland/alpoge-anon-claude, files DerivativeIdealElimination/FactorialCondition.lean and GrpOver.lean; declaration names differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6f315bdc7e96217486b485b62ac860c047ca4df4", "job": "RT-PolynomialsInWittCoordinatesPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
