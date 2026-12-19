# Repair of RT-PolynomialsInWittCoordinatesPartII, round 2 (passes a and b)

Two red-team reviews of the head 6f315bd. Both have the verdict "accepted" and no finding:
- pass a has one small correction (C01) and one format note (N01);
- pass b has three small corrections (C01–C03) and one format note (N01).

No two items overlap. 2a/N01 and 2b/N01 are about the same pattern (a Check using a section that its `*Needs:*` line does not list), but in different sections, so each has its own section below. The pattern repair covers both.

Every item was checked against:
- the README itself;
- the base PolynomialsInWittCoordinates, at the head of its package after its second repair (ca7a1b9), whose section numbers agree with the text this roadmap cites;
- CharacterSumsOverFiniteFields on main;
- the pinned Mathlib and Tau Ceti.

All six hold. Five were applied as asked. One (2a/N01) was applied differently for its 7.1 half, because the suggested Needs entry would be a forward reference. Nothing was disputed. The "For the human reviewers" sections (scope, licence) ask nothing of this round. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-PolynomialsInWittCoordinatesPartII~2a/C01 (small correction) — applied

7.10 statement: "R ∈ J_c(Q) homogeneous of weight δ. Prove that R = Σ_I A_I·D_I(Q) …" → "c ∈ ℝ and R ∈ J_c(Q). Prove that every homogeneous component of R lies in J_c(Q), and that if R is homogeneous of weight δ, then R = Σ_I A_I·D_I(Q) …". The route derives the component clause and cites Mathlib `Ideal.homogeneous_span`. A new Check shows that Q must be homogeneous.

## RT-PolynomialsInWittCoordinatesPartII~2a/N01 (format note) — applied differently

- 11.3 *Needs:* adds "and for the first Check PolynomialsInWittCoordinates §2.5", as asked.
- 7.1: listing 7.2 would make 7.1 cite a later section. Instead, the second Check now treats 7.2 as a pointer ("This is why the first clause of 7.2 below assumes S lower-closed"). The *Needs:* line lists what the Check does use: "for the second Check PolynomialsInWittCoordinates §§1.1 and 2.1".

## RT-PolynomialsInWittCoordinatesPartII~2b/C01 (small correction) — applied

Fourth Check of 6.4: "and h = x_l would satisfy the conclusion for every Q." → "and once N ≥ 1, h = x_l, of degree 1 ≤ N ≤ Λ(s, N), would satisfy the conclusion for every Q. (For N = 0, Q is a nonzero constant and h = 1 works anyway.)"

## RT-PolynomialsInWittCoordinatesPartII~2b/C02 (small correction) — applied

8.7, step 4 of the route: "Since w(β′) < #φ·g" → "Since w(β′) ≤ Σ_v (a_v − 1)·w(v) ≤ #φ·g". The rest of the step is unchanged, because it only uses the weak inequality.

## RT-PolynomialsInWittCoordinatesPartII~2b/C03 (small correction) — applied

Scope and ownership, neighbouring material: "proves the root count with multiplicity through Hasse derivatives in one variable; the depth-1 case of 11.1 is an instance of it." → "… in one variable over its standing field, which is finite; for finite K the depth-1 case of 11.1 is an instance of it, and 11.1 makes the same count over every field of characteristic p, with Mathlib's root count."

## RT-PolynomialsInWittCoordinatesPartII~2b/N01 (format note) — applied

11.4 *Needs:* "11.2, 11.3; PolynomialsInWittCoordinates §§1.5 and 1.6." → "11.2, 11.3, and 6.1 for the third Check; PolynomialsInWittCoordinates §§1.5 and 1.6; for the third Check, Mathlib `WittVector.coeff_frobenius_charP`." The own id stands before the first roadmap name, so the content repository's reader takes it as this roadmap's (checked below).

## Evidence and the other places repaired

**2a/C01.** The step of 10.2 is "a nonzero homogeneous component G′ of G lies in J_(2rm+1)(Q) (7.10)". 7.10 used to cover only an R that is already homogeneous, so the citation did not cover the step. The repair adds the clause to 7.10 itself, the review's first option. 10.2's citation of 7.10 then holds as written, and 10.2 needs no edit.

The route already contained the proof. Write R = Σ_I B_I·D_I(Q). Each D_I(Q) is homogeneous of weight γ − w_1(I) (PolynomialsInWittCoordinates §1.6). So the component of R of weight δ is Σ_I (B_I)_(δ−γ+w_1(I))·D_I(Q), which lies in J_c(Q).

The general fact is Mathlib `Ideal.homogeneous_span` (`Mathlib/RingTheory/GradedAlgebra/Homogeneous/Ideal.lean`, line 153 at the pin). It applies to the grading `MvPolynomial.weightedGradedAlgebra` (`Mathlib/RingTheory/MvPolynomial/WeightedHomogeneous.lean`, line 696). That grading takes any `AddCommMonoid` of weights with decidable equality, so the rational weights p^(j+1−dep(l)) qualify. Both declarations are now:
- cited in the route;
- on the *Needs:* line of 7.10;
- on the Layer 7 Dependencies line;
- in a new bullet of the Mathlib supplier contracts.

The new clause is about this roadmap's own J_c(Q), so it stays a README lemma. It is not stated in `Suggested.lean`.

Witnesses, computed:
- Q = X_1 in depth 2, c = 1/p, R = X_1 − X_0^(p−1). The components are X_1 = D_0(Q), of weight 1, and −X_0^(p−1) = D_(ε_0)(Q), of weight (p − 1)/p. Both lie in J_(1/p)(Q).
- Negative control, added as a Check: Q = X_1 + X_0 is not homogeneous (weights 1 and 1/p), and J_0(Q) = (Q), since every nonzero I has w_1(I) > 0. Q's component X_1 is not a multiple of Q. So the hypothesis that Q is homogeneous is needed.
- The two old Checks of 7.10 still hold (A = −1 of weight 0; the empty sum for c < 0).

**2a/N01.** The second Check of 7.1 does not use 7.2. It computes D_(ε_0)(X_1) = ∇_0(X_1) = −X_0^(p−1), the value in the Check of PolynomialsInWittCoordinates §2.1, where ∇_β = D_(ε_β). It then says why 7.2 assumes S lower-closed. Two reasons not to list 7.2 on 7.1's *Needs:* line:
- it would be the only forward edge inside the roadmap;
- it would record a dependency that does not exist.

The Check's claim that the operators preserve K[S] *only* for lower-closed S now carries its reason. For j′ < j, the polynomial S_j has the monomial X_(j′)^(p^(j−j′)−1)·Y_(j′) with coefficient −1. To see this, set every variable except X_(j′), Y_(j′) to 0 in the ghost identity Σ_(i≤j) p^i·S_i^(p^(j−i)) = w_j(X) + w_j(Y). Comparing the parts linear in Y_(j′) gives p^j·X_(j′)^(p^(j−j′)−1) + p^j·t_j = 0. A scratch computation with the exact Witt addition polynomials over ℤ confirmed the monomial and its coefficient −1:
- p = 2 and 3, all j′ < j ≤ 3;
- p = 5, j ≤ 2.

**2b/C01.** Λ(s, N) ≥ N, since N_(i+1) = N_i(N_i + 1) ≥ N_i. So for N ≥ 1 the form x_l, of degree 1, is admitted, and Φ(x_l) = 0 lies in every ideal. For N = 0, Λ(s, 0) = 0 excludes x_l. Q is then a nonzero constant, all coordinates having positive weight, and h = 1 works. The Lean theorem (`hdep : ∀ l, 1 ≤ dep l`) is unchanged.

**2b/C02.** β′ < a means β′_v ≤ a_v − 1. So w(β′) ≤ Σ_v (a_v − 1)·w(v) = #φ·g − Σ_v w(v) ≤ #φ·g, using a_v·w(v) = g. For φ = ∅ (the first Check of 8.7), w(β′) = 0 = #φ·g, so the strict form failed. The step only needs n·g = y′ − w(β′) ≥ (s + 1 + #φ)·g − #φ·g = (s + 1)·g, that is n ≥ s + 1. Computed values:
- φ = ∅: 0 ≤ 0;
- φ = {v} with a_v = 2, w(v) = 1, g = 2: β′ ∈ {0, 1}, w(β′) ≤ 1 ≤ 2;
- w = (1, 2), a = (2, 1), g = 2: β′ ≤ (1, 0), w(β′) ≤ 1 = Σ(a_v − 1)·w(v) ≤ 4.

Pattern: no other step of Layer 8 states a strict inequality that fails at φ = ∅. 8.3 and 8.4 are vacuous there, and 8.8 has δ < g with δ ∈ ℕ.

**2b/C03.** The Conventions of CharacterSumsOverFiniteFields on main take its field to be `F` with `[Field F] [Finite F]`. Its §4.1 states the root-count inequality for that F. For K = 𝔽_p the depth-1 case of 11.1 is the count of §4.1 with S = {0, …, B} (distinct in K since B < p). For K = 𝔽_p(u) it is not an instance, and 11.1's route uses Mathlib `Polynomial.card_roots'` and `Polynomial.count_roots`. The sentence still names no section, so it creates no supplier edge to that roadmap; the dependency check is unchanged.

**2b/N01.** The third Check of 11.4 uses two things: that ψ_Ξ with Ξ_l = y_l is the twist, via Mathlib `WittVector.coeff_frobenius_charP` (`Mathlib/RingTheory/WittVector/Frobenius.lean`, line 266); and the injectivity of the twist (6.1). Layer 11's Dependencies already named both. The supplier contract of `WittVector.coeff_frobenius_charP` already says "in a Check of 11.4".

**Pattern: Check-only uses missing from *Needs:* lines.** Both N01 items found this pattern. A scan of every Check against its section's *Needs:* line found these further cases, all now repaired:
- 6.3: "6.1, and 6.2 for the Checks; … ; for the second Check, Mathlib `ZMod.wilsons_lemma`". The Checks continue those of 6.2, and the second uses Wilson's theorem.
- 7.2: "for the third Check, Mathlib `MvPolynomial.totalDegree_mul_of_isDomain`".
- 10.2: "… 10.1, and 6.4 for the third Check". That Check reuses the argument of the first Check of 6.4.
- 11.2: "for the second Check, Tau Ceti `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` and Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`".

The supplier contracts follow: PolynomialsInWittCoordinates §1.1 now lists "7.1 (a Check)" and §2.1 "6.2, 6.3 and 7.1 (a Check)". §2.5 already listed 11.3, and the Mathlib and Tau Ceti contracts already named their Check uses.

Every own id added is earlier than the section citing it: 6.2 → 6.3, 6.4 → 10.2, 6.1 → 11.4. No Layer Dependencies paragraph needed an edit except Layer 7's, for `Ideal.homogeneous_span`.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.10, clause on components | Q = X_1 (depth 2), c = 1/p, R = X_1 − X_0^(p−1); c < 0; Q = 0; K the zero ring | components X_1 = D_0(Q) (weight 1), −X_0^(p−1) = D_(ε_0)(Q) (weight (p−1)/p), both in J; J = 0 and R = 0; J_c(0) = 0; everything 0 | holds | clause added |
| 7.10, homogeneity of Q | Q = X_1 + X_0, c = 0 | weights 1 and 1/p; J_0(Q) = (Q); X_1 ∉ (Q), as X_1 = f·(X_1 + X_0) forces f = 1 | the hypothesis is needed | new Check |
| 7.10, weights of A_I | δ − γ + w_1(I) < 0 | the component of B_I of negative weight is 0, homogeneous of every weight | holds | none |
| 10.2, its use of 7.10 | G in the index-0 coordinates, weight ≤ κ | the components of G involve only the index-0 coordinates, of weight γ′ ≤ κ(r, m, N) | holds | none |
| 6.4, fourth Check | N = 0; N = 1, s = 0; N = 2, s = 1 | Λ(s, 0) = 0 < 1 = deg x_l, Q constant, h = 1; Λ(0, 1) = 1 ≥ 1; Λ(1, 2) = 6 ≥ 1 | holds once N ≥ 1 | applied |
| 8.7, step 4 | φ = ∅; φ = {v}, a = 2, w = 1, g = 2; w = (1, 2), a = (2, 1), g = 2 | 0 ≤ 0; w(β′) ≤ 1 ≤ 2; w(β′) ≤ 1 ≤ 4; n ≥ s + 1 in each | holds with ≤ | applied |
| 7.1, second Check | p = 2, 3, 5; j ≤ 3 | S_1 ∋ −X_0·Y_0 (p = 2); S_2 ∋ −X_0⁸·Y_0, −X_1²·Y_1 (p = 3); S_2 ∋ −X_0²⁴·Y_0, −X_1⁴·Y_1 (p = 5); ghost identity: t_j = −X_(j′)^(p^(j−j′)−1) | holds over every nonzero ring | reason added |
| Scope: CharacterSumsOverFiniteFields | K = 𝔽_p; K = 𝔽_p(u) | §4.1 with F = 𝔽_p and S = {0, …, B}: an instance; 𝔽_p(u) is infinite, so not an instance | holds as rephrased | applied |
| *Needs:* lines (6.3, 7.1, 7.2, 10.2, 11.2, 11.3, 11.4) | content repository reader on a scratch tree | 61 own edges (58 before, plus 6.2 → 6.3, 6.4 → 10.2, 6.1 → 11.4), all backward; 168 to the base, 7 to IntegralClosureOfIdealsAndReductionsPartII; 0 unresolved | read as written | applied |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | PolynomialsInWittCoordinates §1.1 | yes (its package on the board, head ca7a1b9) | yes | the Witt addition polynomials S_j and their structure; the coefficient −1 is derived in the Check from the ghost identity |
| 7.1 | PolynomialsInWittCoordinates §2.1 | yes (its package on the board, head ca7a1b9) | yes | ∇_β = D_(ε_β), and in its Check ∇_0 = ∂_0 − X_0^(p−1)·∂_1 |
| 7.1 | PolynomialsInWittCoordinates §1.5 | yes (its package on the board, head ca7a1b9) | yes | unchanged citation |
| 7.1 | PolynomialsInWittCoordinates §1.8 | yes (its package on the board, head ca7a1b9) | yes | unchanged citation |
| 7.10 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | D_I(Q) homogeneous of weight γ − w_1(I) |
| 7.10 | PolynomialsInWittCoordinates §2.4 | yes (its package on the board, head ca7a1b9) | yes | generators of J_c(Q) |
| 11.3 | PolynomialsInWittCoordinates §2.5 | yes (its package on the board, head ca7a1b9) | yes | value formula Φ(f)(⟨y⟩) = f(y) when every depth is ≥ 1 and p·1 = 0, used in the first Check |
| 11.4 | PolynomialsInWittCoordinates §1.5 | yes (its package on the board, head ca7a1b9) | yes | unchanged citation |
| 11.4 | PolynomialsInWittCoordinates §1.6 | yes (its package on the board, head ca7a1b9) | yes | unchanged citation |
| 6.3 | PolynomialsInWittCoordinates §§1.6, 2.1, 2.2, 2.3, 2.4, 2.6 | yes (its package on the board, head ca7a1b9) | yes | unchanged citations |
| 10.2 | PolynomialsInWittCoordinates §§1.3, 1.6, 2.4 | yes (its package on the board, head ca7a1b9) | yes | unchanged citations |
| 11.2 | PolynomialsInWittCoordinates §§1.3, 1.5, 1.7, 1.9 | yes (its package on the board, head ca7a1b9) | yes | unchanged citations |

These library names are new on *Needs:* lines, and each was checked at the pin:
- Mathlib `Ideal.homogeneous_span` (`RingTheory/GradedAlgebra/Homogeneous/Ideal.lean` line 153);
- Mathlib `MvPolynomial.weightedGradedAlgebra` (`RingTheory/MvPolynomial/WeightedHomogeneous.lean` line 696);
- Mathlib `MvPolynomial.totalDegree_mul_of_isDomain` (`Algebra/MvPolynomial/NoZeroDivisors.lean` line 81);
- Mathlib `ZMod.wilsons_lemma` (`NumberTheory/Wilson.lean` line 65);
- Mathlib `WittVector.coeff_frobenius_charP` (`RingTheory/WittVector/Frobenius.lean` line 266);
- Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (`Combinatorics/Nullstellensatz.lean` line 62);
- Tau Ceti `TauCeti.exists_le_weight_of_mem_vanishingIdeal_pow` (`TauCeti/RingTheory/MvPolynomial/CombinatorialNullstellensatz.lean` line 229, in `namespace TauCeti`).

## Checks

- **Elaboration.** `lake env lean packages/PolynomialsInWittCoordinatesPartII/Suggested.lean`: five "declaration uses `sorry`" warnings (lines 126, 142, 156, 170 and 184), no error, 0.9 s. The file is unchanged this round.
- **Signatures.** A scratch copy of the file with `#check @name` for all 17 declarations elaborates, and the types are those of the supplied signature list. The one binder the list flags as possibly dropped is `[Fact p.Prime]` on `wittPoint`. It is not needed (`WittVector.mk` uses no primality), as both reviews also note. No README statement of a Lean headline changed, so no Lean statement changes.
- **Dependency check** (the command of the brief):

      depcheck: 49 roadmaps, 172 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy** of README.md, Suggested.lean and metadata.toml: every check 0 except `git=1`. That failure is "not a git repository", which comes from the scratch copy.
- **Citations** (`roadmaps resolve`): the one lead is "PolynomialsInWittCoordinates §§1.2: no roadmap PolynomialsInWittCoordinates on main or in an open pull request". This is expected: the base is a board package earlier in the merge order, and its §1.2 exists at ca7a1b9. No Lean name was reported missing.
- **Ownership.** The only new statement is the component clause of 7.10. It concerns this roadmap's use of J_c(Q), and its general form is Mathlib's `Ideal.homogeneous_span`, which is cited. No other roadmap states it. No new carrier was introduced.

## For the maintainer

- No Lean name, section id or layer changed. The other roadmaps that cite this one (the planned consumers named under Downstream consumers) see 7.10 stated more generally, with its old clause intact.
- The base PolynomialsInWittCoordinates is still a board package. Every base section cited here (§§1.1, 1.5, 1.6, 1.8, 2.1, 2.4, 2.5) was resolved at its head ca7a1b9, whose headings agree with those of its first package head c198cb4.
