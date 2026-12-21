<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7907426218 -->
Red team round 2 pass b (claude) of d00c540

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: number theory and probability, mathematics. The headlines 6.2(b), 8.1, 8.3 and the notions convex log volume and family at all primes are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, 2026, unrefereed, read at its commit). Decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; none of its 816 cached texts contains these notions under the source's names, so the decision is not applied. 5.4 is classical; 2.6 is the roadmap's own. No author match.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 1 source, none shared beyond two runs of eight and five words; largest share LSABC26, 30 of 30 source lines; contents compared with LSABC26's files and stated reading order: independent.

**Research link:** Layers 6–8 are the Gaussian-model step of LSABC26 (Sernau, with Claude; proof credited to Alpöge et al., 2026), an unrefereed Lean development that states abc-type theorems; 5.4 is the product formula for number fields, in the form of ArithmeticTensorPrices §2.1. The README names no published result that uses the headlines; this rests on the source's file descriptions.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: Layers 6–8 and their headlines rest only on an unrefereed GitHub Lean repository, which is not the repository the maintainers' decision names. Accepted; two small corrections and two format notes, none blocking. Every finding, correction and note of round 1 is repaired at this head, and the repairs introduced no false statement; one of them (the rewritten Check of 4.2) left the Layer 4 Dependencies paragraph one clause short (N01). The full pass was run again: every statement, route, Check and Lean signature I recomputed holds, all 48 supplier citations on the needs lines resolve to sections that state what is used, and every pinned declaration named in the contracts is in the file named.

## Round 1, finding by finding

| round-1 item | state at this head | witness |
|---|---|---|
| pass b F01 (P2) and pass a C01: 5.4 owned here although its first inequality is ArithmeticTensorPrices §2.1 | repaired | 5.4 now opens with what §2.1 states and has (a) the dictionary and (b) the inequality, with "The first inequality and the equality are those of ArithmeticTensorPrices §2.1 read through (a); the second inequality, the bound by the house, is this roadmap's" (line 572). The needs line reads `§5.3; ArithmeticTensorPrices §2.1; …` (line 583); the scope lists it under "Stated elsewhere and used here" (line 864); the contract reads "used in 5.4(b), read through 5.4(a)" (line 948); the Summary says whose inequality it is (line 8). Recomputed below. |
| pass b F02 (P2): second Check of 4.2 followed the source's docstring | repaired | The Check is now *Labels without a common frame* (line 472), argued by counting classes on Ω_J. Set beside LSABC26, Profile/Frame.lean, lines 68–73 of its extraction: no shared run above three words. The Summary sentences on uniform and independent variables are reworded (line 3). Recomputed below. |
| pass a C02: 4.1(c) held by unfolding | repaired | It is now the sentence "So, by the definitions, a matrix over a ring is label-increasing from a to b … if and only if …" before "Prove:" (line 437); the route reads "(b) from the definitions". |
| pass a C03: two examples named the wrong alphabet | repaired | "A coordinate n of size 2 of any alphabet" (line 325); "on the coordinates 0, 1, 2 of the binary alphabet" (line 427). |
| pass a C04: a consumer cites 6.2(b) for the line lemma | no change needed here | 6.2(a) is the line lemma and 6.2(b) raising (lines 638–639); the consumer's citation is the consumer's to correct. |
| pass a N01, pass b C02: "(planned)" for consumers that exist | repaired | Both names stand without a status word (lines 842–843, 876). Both exist: one as an open roadmap, one as a package on the board. |
| pass a N02, pass b C03: needs lines of 5.3 and 5.4 | repaired | 5.3 lists `Valuation.ord_pow` (line 553); 5.4 no longer lists §5.1 (line 583), nor does the Layer 5 Dependencies paragraph (line 601). |
| pass a N03: `Finite α` follows from the other conjuncts | repaired | Docstring of `Alphabet.isCountingUniform_iff`: "The conjunct `Finite α` follows from the other two: …". Checked: `uniformOn s` is `count[|s]`, and `(count univ)⁻¹ = ∞⁻¹ = 0` on an infinite type. |
| pass a N04: "any discrete ones" | repaired | "the σ-algebras of the values are the discrete σ-algebra, through Mathlib `DiscreteMeasurableSpace`" (line 272). |
| pass b C01: the realisation is the supplier's theorem at T = Lab, G = ℝ × S | repaired | Module docstring, the docstring of `ConvexLogVolumeFunction.exists_realisation` and the Formal statements bullet (line 40) each say "its hypothesis is 3.4(b), 6.2(b) and (C2)". Compared with `LogVolumeFunction.exists_realisation` at the supplier's head: same clauses, universes `{v, max v u 1}` against `{u, max u v 1}` with the roles of u and v exchanged, as O : Type v and the labels are in Type u. |
| pass b N01, N02 | no change asked | Each needs-line citation carries the supplier's full name, one id each. |

New text of the repairs, recomputed:

- *5.4(a), finite place.* K = ℚ(i), 𝔭 = (1 + i), z = 1 + i: n_v = 2/2 = 1, |z|_v = 2^(−1/2), so n_v·log|z|_v = −(log 2)/2; w_𝔭 = (log 2)/2, ord_𝔭(z) = 1, so −w_𝔭·ord_𝔭(z) = −(log 2)/2. K = ℚ, 𝔭 = (2), z = 3/4: log|3/4|_2 = log 4 = −(log 2)·(−2). At the pin, `normAbs_inl` is `adicAbv ^ (1/finrank)` and `adicAbv_def` is `toNNReal` of the valuation with base N𝔭: as the route says.
- *5.4(a), infinite places.* K = ℚ(√2), z = 1 + √2: (1/2)·(log(1 + √2) + log(√2 − 1)) = 0 = log abs(−1)/2.
- *5.4(b) through §2.1.* z = 12 over ℚ, P = {(2)}: §2.1 gives −2 ≥ −log₂ 12; times −log 2: 2·log 2 ≤ log 12, strict, and P = {(2), (3)} gives equality.
- *4.2, Labels without a common frame.* Majority of three bits has fibres 4, 4, so it is balanced; with ω(0): cells {000, 001, 010}, {011}, {100}, {101, 110, 111}, that is 3, 1, 1, 3 of 8. A common frame forces ξ = 1_A, η = 1_B (levels ⊥ for t ≤ 0 force ξ ≥ 0; two classes on (0, 1] and ⊤ after force one coefficient 1 and the rest 0), giving cells (1/2, 0, 0, 1/2) or (1/4, 1/4, 1/4, 1/4) of Ω_J. Neither is (3/8, 1/8, 1/8, 3/8).

## Findings

None.

## C01 — Statement 7.2 follows from 5.4(b) without the family, so as a target it does not test (O) and (B)

An implementer asked to prove 7.2 closes it in one line from 5.4(b), whose second and first inequalities give Σ_(𝔭∈P) w_𝔭·ord_𝔭(a) ≤ log house(a) for every nonzero a ∈ 𝓞_K with no family at all; the family, (O) and (B) are then never used, and the route written under 7.2 is never formalised. The README says as much in the Check *Consistency* of 7.2 (line 758) and in the Formal statements bullet (line 44). No other roadmap cites 7.2 (the open consumer cites 7.1 only).

What the section's route does prove from a family, and what 5.4 does not give, is its third step: for nonzero a ∈ 𝓞_K, a finite P and R ≥ ord_𝔭(a) for 𝔭 ∈ P, the row (a 1) with labels (zero, 0), (zero, −R) has J = 0 and Δ_𝔭 ≤ −ord_𝔭(a), so Σ_(𝔭∈P) w_𝔭·ord_𝔭(a) ≤ Σ_(𝔭∈P) w_𝔭·(J − Δ_𝔭) ≤ log(house(a) + 1). I checked it on a = 12, P = {(2), (3)} with J₀ and Δ_ℓ: losses 2 and 1, sum 2·log 2 + log 3 = log 12 ≤ log 13. The section would say what it asks for if that statement (the loss at 𝔭 of this row is at least ord_𝔭(a)) were the target and the present display were marked as its consequence and as a consistency check against 5.4; the statement and the route stay as they are.

## C02 — The weights n_v and the adapter to `normAbs` are in the Conventions of ArithmeticTensorPrices, not in its §2.1

5.4 opens with "ArithmeticTensorPrices (§2.1 there) weighs the place v … by n_v = [K_v : ℚ_p]/d, with |·|_v the absolute value on K that extends the usual one of ℚ_p" (line 565), and the contract bullet gives §2.1 "with n_v·log₂|x|_v = log₂ `TauCeti.GlobalNumberFields.normAbs` v x" (line 948). On main, §2.1 states the product formula and the inequality and uses n_v; the definition of n_v, of |·|_v and the adapter are in the bullet "Number fields" of that roadmap's Conventions (its line 22), which §2.1's route cites as "the adapter of the Conventions". A reader who opens §2.1 for the weights does not find them defined there. "its Conventions and §2.1" in both places says where they are. The needs line is right as it stands: what 5.4(b) uses is the inequality and the formula of §2.1.

## N01 — Four uses of other sections in Checks and Examples are not marked as such

The Dependencies paragraphs of Layers 3 and 6 say which sections only their Checks use; these do not: the Check *Labels without a common frame* of 4.2 uses 1.2(c) and 2.1(c) (new with the round-1 rewrite; "How to read the build" still says that Layers 3–4 need of Layers 1–2 only 1.3); the Layer 3 Examples use 2.1(c); the first Check of 3.4 uses 3.5(d), a later section; the Checks of 7.2 use 5.4. None creates a cycle. One clause each in the Dependencies paragraphs of Layers 3, 4 and 7 ("the Checks of 4.2 also use 1.2 and 2.1") would do.

## N02 — Two short runs of words are the source's

In 1.1(c), "For finite α this says that all fibres have the same number of elements" (line 54) shares eight consecutive words with the head of Lib/Probability/Balanced.lean (LSABC26, that file's extraction, line 16); in the Summary, "plays a centred Gaussian variable" (line 3) is five words of the head of LogVolume/Basic.lean (line 20 of its extraction). Each is a statement of under a dozen words, so neither is copying; "When α is finite, f is balanced exactly when its fibres are equinumerous" and "stands for a centred Gaussian variable" would remove the echo.

## Supplier citations

Every item of a `*Needs:*` line that cites another roadmap, opened this round at that roadmap's current text: ArithmeticTensorPrices on main, the other four at the heads of their open pull requests. All five precede this roadmap in the merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | Ω_I, restriction, bijection Ω_(I∪I′) → Ω_I × Ω_(I′) for disjoint sets |
| 1.2 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | renaming on I: fixes coordinates off I, maps agreement on I to agreement on I; the two conditions of 1.2(d) |
| 1.2 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (a) larger sets, subgroup; (b) permutations of Ω_I |
| 1.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | binary and mixed alphabets, sizes s(a, b) = a + 2 |
| 1.3 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | (a) r_σ(ω) = ω∘σ⁻¹ a renaming on the moved set; (b) extension fixing everything off I ∪ ι(I) |
| 2.1 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.3 | yes | yes | f′∘g = f for equal fibre counts on Ω_I; with f = E_1, f′ = E_2 this is g·E_1 = E_2 |
| 2.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.6 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | restriction carries the uniform law of Ω_(I′) to that of Ω_I |
| 3.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EntropyProfilesAndGaussianModels 1.3 | yes | yes | (a), (c) |
| 3.1 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | left action; g·ker f = ker(f∘g⁻¹) |
| 3.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (d): a renaming on I fixes π_J, π^J for J ⊇ I |
| 3.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | conditions (i)–(vii); checked on x_ξ, with (iii) left-constancy |
| 3.1 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y): ⊥, Y, ⊤; N_I(Y): ⊥ (t ≤ −1), Y ⊓ π^I, ⊤ (t > 0); sum: join at t ≤ 0, meet at t > 0 |
| 3.1 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | D_ξ D_ξ′ = D_ξξ′, g·D_ξ x = D_ξ(g·x), g·zero = zero, for all paths |
| 3.2 | EntropyProfilesAndGaussianModels 5.2 | yes | yes | q = 1 for F(π_I), q = −1 for N_I(⊤) |
| 3.2 | EntropyProfilesAndGaussianModels 5.4 | yes | yes | the norm of a finitely supported filtration |
| 3.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | ‖D_ξ x‖ = ξ‖x‖, invariance under 𝒢, additivity on pairwise disjoint sets |
| 3.3 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | C_ι: preimage under ω ↦ ω∘ι, met with "agree outside ι(N)" at t ≤ 0; T_W with weights w_c > 0, Σ w_c² = 1 |
| 3.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | finitely many finitely supported filtrations are filtrations on one finite set |
| 3.5 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | (a) and its route: r = r_σ depends on ι and I only |
| 4.1 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k, columns first; zero matrix, products |
| 5.4 | ArithmeticTensorPrices §2.1 | yes, on main | yes | product formula on K^×, and the inequality for nonzero algebraic integers over finite sets of finite places; n_v and the adapter are in its Conventions (C02) |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1)–(V3); (c); zero ring in its Checks: log-volume functions are C·#κ, which fail (C1) |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (b) with v := 1_ρ, θ := v, v′ := v; also (V1) directly with l = 1 |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 6.3 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 7.2 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 10.2 | yes | yes | (a) strict, complete in every arity; (b) dense image keeping values |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.3 | yes | yes | asks T nonempty; Lab contains (zero, 0) |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.4 | yes | yes | (a)–(d); (c) gives the value vol(1, b) of a box, Σ γ_j by (C1) |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.1 | yes | yes | (a): A ⊔ A′ = A + A′, A ≤ A′ iff 1 ∈ hom(A, A′) |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.2 | yes | yes | (b), (c): boxes and their criterion |
| 8.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes | yes | (a) val strictly increasing; (c) d = val(A ⊔ B) − val(A ⊓ B) |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII 13.5 | yes | yes | monoid acting on T with vol(v, g·a) = vol(v, a) + #κ·d(g) on surjective v; exactly one homomorphism; values shift by #ι·d(g) |
| 8.3 | DimensionModulesAndDefinableSubspaces 7.3 | yes | yes | exact maps, (c) their monoid |

Outside the needs lines, also opened: EntropyProfilesAndGaussianModels §2.2 (Checks), §§3.1, 4.4, 5.1 and 8.1; DimensionModulesAndDefinableSubspacesPartII §§13.1 and 13.5 (Checks); DimensionModulesAndDefinableSubspaces §8.2; InformationTheoreticCryptography §1.3 and RandomMatrices §§0.1 and 0.3 on main; the completed Exchangeability. Each says what the Check or the scope bullet that cites it says of it.

Direction of supply:

```text
depcheck: 60 roadmaps, 217 edges, 0 problem(s)
```

Needs of the sections:

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The package adds nothing to a supplier (its record of additions is empty) and states no gap.

## The adversarial pass: README

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, direction of the action | one coordinate of size 3, cycle 0 ↦ 1 ↦ 2, X = 1_(0) | g·X = 1_(1) (g(0) = 1); X∘g = 1_(2) | true | none |
| Conventions, alphabet products | mixed: #α = 1, #α = q ≥ 2; sizes all 6 with #α = 2 | J = ∅; J = {(q − 2, 0)}; 2 is no product 6^k although a uniform variable with two values exists | true; 2.2(c) keeps the hypothesis | none |
| 1.1(a)–(e) | 3 → 2; ℤ/6 → ℤ/3; fibres 3, 1; α = ∅; h∘f balanced | no γ with 3 = 2·#γ; fibres 2, 2, 2; not balanced; γ = ∅; fibre of h∘f over c is #h⁻¹(c)·#α/#β, equal and positive | true | none |
| 1.2(a)–(d) | flip at 0; flip of all coordinates; g fixing off-J with induced map on Ω_J | 1 − ω(0), ω(1); no finite set; induced map is bijective as g is on each slice | true | none |
| 1.3(a)–(d) | one coordinate of size 3 among size 2; N = ∅; g_0 = flip, g_1 = 1; e = τ_1, D = {0} binary | τ_0, τ_1 both fix it; empty maps split; k = g_0; σ = (0 1), g_D·ω(0) = ω(1) | true | none |
| 2.1(a)–(d) | ω(0) against ω(0)ω(1); α = ∅; shear by κ | fibres 2, 2 against 3, 1; no map from Ω; (E + κ∘E′, E′) a bijective image | true | none |
| 2.2(a)–(c) | (ω(0), ω(0)); constant; three values on binary | fibres 1, 0, 0, 1; E′ = (·)|_∅; 3 ∤ 2^#I | true | none |
| 2.3(a)–(e) | single coordinate of size 2; E = ω(0), Y = ω(1); route of (b) | pair takes 2 of 4 values, and f × f′ onto γ × δ would give 4; ω(0) + ω(1) with ω(1) a bijection of (ℤ/2)²; g·E = (·)|_I and g·(·)|_I = E give g·(g·Z) = Z | true | none |
| 2.4(a), (b) | ℤ/4, H = {0, 2}: U = 2ω(1), U = 2ω(0); Λ = H, Λ′ = 0; ψ in general | 0, 1, 2, 3 once each; values 0, 3 only; υ a point; ψ injective (z′ − z ∈ Λ ∩ Λ′) and onto (z + λ) | true | none |
| 2.5(a)–(c) | binary, X = ω(0) | X∘h_0 = ω(0), X∘h_1 = ω(1), swap of 0 and 1 | true | none |
| 2.6(a), (b) | E = ω(0) changed at the zero outcome; size 8 with h = 1_({4..7}), h′ = 1 off {0, 4}; α infinite | a point is measurable and null, law uniform, no finite I; cells 1, 3, 1, 3 = n_a·m_b/8 and 8, 24, 8, 24 = n_a·m_b after the copy; uniformOn univ = 0 | true | none |
| 3.1(a)–(e) | 1_n; 1_m − 1_n; m = n; c = 0; c·1_n, c < 0; block under a renaming on I | ⊥, π_({n}), ⊤; ⊥, π^({n}), π_({m}), ⊤; zero; meet ⊥ for t ≤ 0, empty meet ⊤ for t > 0; ⊥ (t ≤ c), π^({n}), ⊤ = D_(−c)N_({n})(⊤); π_I and π^I fixed | true | none |
| 3.2 | 1_n at size 2; (3/2)·1_m − 2·1_n at sizes 2, 3; ξ ≠ 0 | log 2; (9/4)·log 2 + 4·log 3; var ≥ ξ_n²·log 2 > 0 | true | none |
| 3.3(a)–(d) | c = (1, 0) at t ≤ 0 and t > 0; c = (1, 1); general path x in (b); k of 1.3(c) | join with ⊥ and meet with ⊤ give copy_0; variance doubles; (R_0 × =) ⊔ (= × R_1) = R_0 × R_1; h_a(k⁻¹ω) = g⁻¹(h_a ω) | true | none |
| 3.4(a)–(c) | rot_c(zero); c·x with c = 0; copy_0∘copy_1 on x_(1_n); N = ∅ | zero + zero = zero; both sides zero; τ_0τ_1(n) ≠ τ_1τ_0(n); one path, S trivial | true | none |
| 3.5(a)–(d) | C_e C_e′ at t ≤ 0 with e not injective; e = τ_1, D = {0}, x = F(π_({0})) and x = N_({0})(⊤) | fails without injectivity, holds with it; C_e x = F(π_({1})) = g_D·x; middle level π^({1}) = g_D·π^({0}) | true | none |
| 4.1(a), (b) | c·(p + c′); (1) over ℤ and over the zero ring | (c·x, cβ + cc′); increasing from ((x, 0)) to ((x, 1)) only; (1) = (0) | true | none |
| 4.2(a)–(c) | flip at n; majority of three bits | same label from two frames; 3, 1, 1, 3 of 8 | true | none |
| 4.3(a), (b) | (1_n, β); the family of the Check at t = 10⁻⁵ | e^β·√2; 1.5 + 10⁻⁵·(0.5916 + 3.697 + 2) = 1.50006 | true | none |
| 5.1, 5.2 | (12, −5); (1 + i, 1); (1/2); a = (1 −1), (1 1), f constant; a_f·x | 17; √2 + 1; 1/2 < 1; mass 0 < 2 and 2 = 2; Σ_m (Σ_(f(k)=m) a_jk)·x_m = (a·(x∘f))_j | true | none |
| 5.3(a), (b) | 12, 3/4 at (2); 2 at (1 + i); z = 0, e > 0 | 2, −2; 2; 0 ∈ 𝔭^e while ord = 0, hence z ≠ 0 in the criterion | true | none |
| 5.4(a), (b) | 12; 1 + i; 1 + √2; 2/3 with P = {(2)}; z = 0; positive n | log 12 thrice; (log 2)/2 thrice; 0 = 0 < log(1 + √2); log 2 > log(2/3); all terms 0; log n^d/d = log n | true | C02 (citation) |
| 6.1 (C1)–(C3), (a), (b) | J₀ over a field; Δ_ℓ over ℤ; C·#κ; zero ring; invertible u | (V1) by Cauchy–Binet and a matching in θ; lvθ surjective makes the square l invertible over ℤ, so det l = ±1 and both ranks are full; (V3): a nonzero minor of diag has block sizes r and r′; C ≠ β; 1 ≤ 0; (V1) with l = u and with l = u⁻¹ | true, not vacuous | none |
| 6.2(a), (b) | F = max(b, 0), w = γ = 1; zero 1 × 1 matrix; ρ = ∅ | F(0) = 0 ≠ 1; J₀ adds 0; both sides equal; η(s) ≤ F(2b)/2 | true | none |
| 6.3(a), (b) | J₀; Δ_ℓ at (a 1); Δ_2 at (1 1) with 0, −1; unit u; ba | max(β, r); max(−ord_ℓ a, −e); 0 ≠ −1; ≥ 0 > −e; diag(b, 1) increasing from the labelling to itself | true | none |
| 6.4 | J₀ with ξ = √(12/log s(n))·1_n; N = ∅; Δ_ℓ at (ℓ 1) with 0, −1 and 0, −2 | difference 0 < e⁻⁵; (N) vacuous; −1 and −1 ≠ −2 | true | none |
| 7.1 (O), (B), (a), (b) | J₀ with Δ_ℓ over ℤ; P = {𝔭}; zero row; A_𝔭 the zero ring | loss ≤ ord_ℓ(det v_I), Σ log ℓ·ord_ℓ ≤ log abs(det v_I) ≤ Σ_j log mass(v_j); Δ_𝔭 ≤ J; not surjective; no Δ_𝔭 exists | true | none |
| 7.2 | a = 12, P = {(2), (3)}; powers | J = 0 from both sides; Δ_𝔭 ≤ −ord_𝔭(a); log 13, then log(hⁿ + 1)/n ≤ log h + (log 2)/n | true; follows from 5.4(b) alone | C01 |
| 8.1(a)–(c) | J₀; Δ_ℓ; v = (1) | d(U(x, β), U(zero, β)) = 2β − 2β = 0; max(−ord_ℓ a, −e); [v \| 1] = (1 1) gives pair_f | true | none |
| 8.2 | J₀, v = (1) | max(β, γ) | true | none |
| 8.3(a)–(c) | (c, φ)·((c′, φ′)·p); d = −c at v = (1); φ(zero) | (c + c′, φφ′)·p; β + c ≠ β − c; zero | true | none |

## The adversarial pass: Suggested.lean

Context: `universe u v w`; `variable {A : Alphabet.{u}}` in `Alphabet.Splitting`; `variable {O : Type v} [CommRing O] {A : Alphabet.{u}} {τ : A.Splitting}` in `ConvexLogVolumeFunction`. Every declaration of those sections names its variables in its type; no instance argument or hypothesis is a section variable, so none can be lost. The elaborated types supplied with the review were read beside the README; no Lean was run in this pass.

| declaration | section and context | compared with | values and result |
|---|---|---|---|
| `Alphabet` (3 fields), `NeZero` instance, `Alphabet.Space`, `Alphabet.Block`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation`, `Alphabet.pathSum` | supplier definitions, explicit binders | companion file and §§1.1, 2.1, 4.2 of EntropyProfilesAndGaussianModels | `IsRenamingOn` and `pathSum` identical to the supplier's text; zero: ⊥ for t ≤ 0, ⊤ after; sound |
| `Alphabet.pathTransport`, `Alphabet.copyPath` | supplier definitions | §§2.1, 4.7 there | comap along g⁻¹: classes {0, 1}, {2} go to {1, 2}, {0} under the 3-cycle; copy of zero is zero (agreement on the range and off it); sound |
| `IsLabelIncreasing`, `LogVolumeFunction` (4 fields) | supplier definitions | RealisationOfMatrixRankFunctionals §1.1; DimensionModulesAndDefinableSubspacesPartII §13.1 | direction a′ ≤ a along θ, row counts equal in (V1), (V3) for all matrices; sound |
| `CalculusData` (5 fields), `.IsSubmoduleCalculus`, `.objDist`, `.IsComplete`, `.IsStrict`, `.IsBox`, `.IsExactMap` | supplier definitions | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 3.2, 7.3 | d = 2·val(1A + A′) − val A − val A′; box criterion is §3.2(b); exact: value differences and relative preimages; sound |
| `IsEquifibred` | Layer 1 | 1.1 | 3 → 2 false; ∅ → β true with γ = PEmpty; γ : Type u suffices (a fibre is a subtype of α); sound |
| `Alphabet.DependsOnFinitelyMany`, `Alphabet.HasInfiniteSizeClasses`, `Alphabet.Splitting` (5 fields) | Layer 1 | 1.2, Conventions, 1.3 | N = ∅ satisfies both; fields give size-preserving, injective, disjoint, covering; sound |
| `Alphabet.IsCountingUniform`, `Alphabet.IsCountingIndependent` | Layer 2 | 2.1, 2.2 | I = ∅ forces α a point; γ, δ : Type u hold Ω_I; sound |
| `Alphabet.exists_isRenamingOn_isCountingIndependent` | Layer 2; `hA`, `hZ` explicit | 2.3(b) | fails on one coordinate of size 2 without `hA`; `Z ∘ g.symm ∘ g.symm = Z` is g·(g·Z) = Z; true |
| `Alphabet.exists_isCountingUniform_quotient` | Layer 2 | 2.4(b) | υ : Type v is the kernel of A/Λ → A/(Λ + Λ′); ℤ/4 instance gives a point; true |
| `Alphabet.productLaw` | Layer 2 | 2.6 | real body: `infinitePi` of `uniformOn univ` |
| `Alphabet.isCountingUniform_iff` | Layer 2; discrete σ-algebra on α | 2.6(a) | N = ∅: both sides say α is a point; α infinite: both false; true |
| `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` | Layer 2; `hA` in the second only | 2.6(b) | forward without `hA`; converse route produces E, E′ with values in Ω_I : Type u; true |
| `Alphabet.coeffPath`, `Alphabet.IsCoeffPath`, `Alphabet.pathScale`, `Alphabet.coeffVariance` | Layer 3 | 3.1, 3.2 | 1_m − 1_n gives the four levels; `pathScale 0` is zero; (9/4)·log 2 + 4·log 3; sound |
| `IsUnitPair`, `Alphabet.Splitting.rotatePath`, `.rotatedCoeffs` | Layer 3; `{A}` | 3.3 | `mapDomain` along injections with disjoint ranges; sound |
| `Alphabet.Splitting.rotatePath_coeffPath` | Layer 3; `hc` explicit | 3.3(c) | c_0 > 0: level t ≤ 0 is "agree at τ_a(n) with t ≤ c_a·ξ_n", through t/c_0 ≤ 0 iff t ≤ 0; c_0 = 0: τ_0(n) has coefficient 0, compared exactly for t ≤ 0; variance (c_0² + c_1²)·var; true |
| `Alphabet.Splitting.symmetries` | Layer 3 | 3.4 | closure of transports by renamings and rotations by unit pairs; sound |
| `Alphabet.PathLabel` (3 fields), its `PartialOrder`, `.addShift`, `Alphabet.frameLabel` | Layer 4 | 4.1, 4.2 | (zero, 0) is a label; order by equal paths and shifts; sound |
| `primeWeight`, `primeOrder` | Layer 5; `[Field K] [NumberField K]` in the signature | 5.3 | (2) over ℚ: log 2; ord(12) = 2, ord(3/4) = −2, ord(0) = 0; sound |
| `sum_primeWeight_mul_primeOrder_le` | Layer 5; `z : 𝓞 K`, `hz` explicit | 5.4(b) | 12; 1 + i; 1 + √2; 2/3 excluded by the type; true |
| `ConvexLogVolumeFunction` (3 fields) | Layer 6; `{A}`, `(τ)` explicit | 6.1 | (C2) with one φ and the relation on labels; (C3) with a family of renamings; J₀ and Δ_ℓ are instances; sound |
| `ConvexLogVolumeFunction.vol_addShift` | Layer 6; `hv` explicit | 6.2(b) | zero 1 × 1 matrix shows `hv` is needed; no rows: 0 = 0; true |
| `ConvexLogVolumeFunction.exists_realisation` | Layer 8 | 8.1, 8.3 | the supplier's existence statement at T = labels, G = `Multiplicative ℝ × S`, d = the real part; left action, Φ(c, φ)U(p) = U(p′) for p′ = (φ(x), β + c); J₀: translation of the chain; true given the supplier |

Headline theorems of the README: counting and measure (2.6), the product inequality (5.4(b)), raising (6.2(b)), the realisation (8.1) with the action (8.3). Each is stated; the uniqueness clause of 8.3 is named in the module docstring as not statable, with the carrier that is missing (the map from labelled formulas to the completion of their calculus). No statable headline is absent. By the one-tactic probe no declaration is padding: none restates a definition, mirrors a Check or follows from one pinned lemma, and every restated supplier definition is used by a stated theorem.

## Verified sound

- Declarations read: 48 of 48 (9 theorems, the rest definitions, structures and instances). Targets read: 30 of 30 sections, with every lettered clause, route, Check and example; 76 Check items evaluated, all true.
- Supplier citations checked: 48 on needs lines (table above), each opened this round, and 12 more in Checks and in the scope.
- Pinned declarations: the 56 Mathlib and 13 Tau Ceti names of the contracts were each searched in the file the contract names at the pins and found there (for `HasDerivAt.exp`, `HasDerivAt.sum`, `WithZero.log` and `Fintype.card` the search shows only that the name occurs in the file); statements read for `Valuation.ord`, `Valuation.ord_zero`, `Valuation.ord_mul`, `Valuation.ord_pow`, `Valuation.valuation_eq_exp_neg_ord`, `NumberField.abs_norm_le_pow`, `ConvexOn.eq_of_bddAbove`, `TauCeti.GlobalNumberFields.Place`, `normAbs_inl`, `normAbs_inr`, `NumberField.HeightOneSpectrum.adicAbv_def`, `MeasureTheory.Measure.infinitePi_map_restrict`, `HasDerivAt.tendsto_slope_zero_right`, `NumberField.house_nat_mul`, `house_intCast`, `one_le_house_of_isIntegral`, `FinitePlace.prod_eq_inv_abs_norm_int`, `Cardinal.add_eq_self`: each says what the README says of it.
- Source locators: 167 distinct declaration names cited from LSABC26 searched in its 139 cached texts, all found; eight files read in place (LogVolume/Basic.lean, Profile/Frame.lean, ProductFormula/Defs.lean and Prime/Weight.lean in full; the heads of Balanced.lean, Independent.lean, Profile/Basic.lean and LogVolume/Realization.lean). (C1)–(C3), (H), (U), (N) with 12, 1, −5 and e⁻⁵, (O) and (B) agree with `ConvexLogVolume`, `GaussianLogVolume` and `LocalLogVolumeFamily`; the single-letter sites of the source (q ≥ 1) are as the Sources bullet says.
- Ownership against open work, by object: balanced maps, uniform and independent variables by counting, coefficient paths, row masses, Hadamard sizes, convex log volumes and the weights log N𝔭/d were searched on main and at the open heads. Other texts that name them: the supplier DimensionModulesAndDefinableSubspacesPartII (cited) and the consumer LogVolumesOfLabelledMatricesAndTheirModelsPartII. The pinned Tau Ceti has a `primeWeight` in another namespace and of another object (a weight of integers in a prime sum); no declaration here has the fully qualified name of a declaration I could read.
- Policy: the change touches only the package folder; no `set_option`, no `lemma`, no sorry'd data, no `#eval` or `#check`, no pull-request number or process word in the README or the docstrings; every section has a needs line and a source line; locators are files and declaration names.

## Not verifiable

- The suppliers' own proofs (the completion, the realisation and its action, the norm of a path) are taken as stated at their open heads; four of the five suppliers are not on main, so their numbering can still move.
- The claim of the Sources bullet that only three names of the Lean file occur in LSABC26 was not rechecked beyond the files read.
- Profile/Copies.lean and Adelic/Lattices/BuiltFrom.lean exist in the cache only as page extractions; their cited names were found, their statements were not read line by line.
- The stated computation in the second Check of 6.3 (ℓ = 2, 3, abs(a) ≤ 40) was not rerun; the closed form max(−ord_ℓ(a), −e) that it confirms was derived.

## Copyright, licences and scope

Wording: fourteen passages set beside LSABC26: the definition and the first Check of 1.1 and 1.1(c) (Balanced.lean, head); the definitions of 2.1 and 2.2 and the two Summary sentences on them (Independent.lean, head and `Uniform`); the definition of 3.1 (Profile/Basic.lean, head); the actions of 4.1, the definition of convexity in the labels and both Checks of 4.2 (Profile/Frame.lean, head and `frame`); the definition of 6.1, 6.2(b) with its route, the order of a scalar in 6.3 and (H), (U), (N) of 6.4 (LogVolume/Basic.lean); (O), (B) of 7.1 and the route of 7.2 (ProductFormula/Defs.lean, `LocalLogVolumeFamily`); 5.3 and 5.4 (Prime/Weight.lean). None reproduces a sentence or follows one clause by clause; the longest shared runs are of eight and five words (N02). The route of 7.2 has the steps of the example in the source's description of `LocalLogVolumeFamily`, which is the argument itself, written out here with its justifications.

Arrangement: LSABC26 has all 30 source lines. Its files against the layers: Layer 1 draws on Balanced.lean, SampleSpace.lean and part of Profile/Copies.lean; Layer 2 on Independent.lean and Copies.lean, with 2.6 from no file; Layer 3 on Profile/Basic.lean and Copies.lean; Layer 4 on Frame.lean; Layer 5 on six files of three folders; Layer 6 on LogVolume/Basic.lean; Layer 7 on ProductFormula/Defs.lean; Layer 8 on LogVolume/Realization.lean. Not one to one: Copies.lean is divided over five sections of three layers, Layers 1 and 5 gather several files, and Layer 7 stands before the realisation, against the reading order the source gives. The order 4 → 6 → 8 and 5, 6 → 7 is forced by the needs lines of 6.1, 8.1 and 7.1.

Reuse: seven Checks rework examples of the source's docstrings (1.1, 3.1, 3.3, 4.2 twice, 6.1, 7.1), each named as such in its source line and none taken as it stands.

Source independence: 14 passages compared with 1 source, none shared beyond two runs of eight and five words; largest share LSABC26, 30 of 30 source lines; contents compared with LSABC26's files and stated reading order: independent.

Research link: Layers 6–8 are the Gaussian-model step of LSABC26 (Sernau, with Claude; proof credited to Alpöge et al., 2026), an unrefereed Lean development that states abc-type theorems; 5.4 is the product formula for number fields, in the form of ArithmeticTensorPrices §2.1. The README names no published result that uses the headlines; this rests on the source's file descriptions.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: number theory and probability, mathematics. The headlines 6.2(b), 8.1, 8.3 and the notions convex log volume and family at all primes are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, 2026, unrefereed, read at its commit). Decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; none of its 816 cached texts contains these notions under the source's names, so the decision is not applied. 5.4 is classical; 2.6 is the roadmap's own. No author match.

## Source issues

- none

## For the human reviewers

- Scope: the only source, LSABC26 (lsernau/abc-lean), calls itself a rewriting of the Alpöge et al. release; decision 1 names that release's repository, not this one. Whether the decision covers it is yours (README, Sources bullet and References).
- Scope: `LogVolume`, `ConvexLogVolume`, `HasOrderGE` and `PartitionProfile` occur in none of the 816 cached texts of the named release; the README's Neighbours bullet says its convex log volumes are other objects than that release's column systems.
- Scope, authorship: the source's owners (L. Sernau; Alpöge et al.) do not match the pull request's author. The roadmap's own statements, with routes from Mathlib: 1.1(c), 1.3(a), 2.6, 5.4(a), 6.1(b), 6.3(a), (b).
- Licence: `IsEquifibred`, `Alphabet.IsCountingUniform` and the fields of `ConvexLogVolumeFunction` have the bodies of `IsBalanced`, `Uniform` and `ConvexLogVolume` of LSABC26 under other names; the manifest records Apache-2.0 with a NOTICE.
- Licence: the manifest classes the raw GitHub URL of LSABC26 as an author's page; the repository owner is one of the named authors.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d00c54011c26ff12d74cc7019805d5a821103796", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModels~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
