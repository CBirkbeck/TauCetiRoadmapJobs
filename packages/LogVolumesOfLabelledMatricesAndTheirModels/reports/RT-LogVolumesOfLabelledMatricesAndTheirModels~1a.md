<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7905639588 -->
Red team round 1 pass a (claude) of 14c946f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: number theory and probability, mathematics. Every headline and central notion (convex log volume, family at all primes, coefficient path) is carried only by LSABC26, a GitHub repository (lsernau/abc-lean, 2026, "research artifact", machine-written, read at its commit); no refereed source found in the README. The maintainers' decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; LSABC26 is another repository that calls itself a rewriting of that release, so the decision is not applied. Personal-mathematics test: no author match.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 1 source, none shared beyond one run of eight words in a Check title; largest share LSABC26, 30 of 30 section locators; contents compared with LSABC26's file tree: independent.

**Research link:** the notions are those of the Gaussian-model step of LSABC26 (Sernau, with Claude; proof credited to Alpöge et al., 2026), an unrefereed Lean development that states abc and related theorems; 5.4 is the classical product formula for number fields. Rests on the README's Sources bullet and on LSABC26's own file descriptions.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed GitHub Lean repository, and it is not the repository the maintainers' decision names. No finding: every statement, Check and route I recomputed holds, every supplier citation resolves at the supplier's current head and states what is used, every pinned declaration exists, and the Lean file states the four headlines of the Summary. Four small corrections and four format notes, none blocking.

## Findings

None.

## C01 — The scope paragraph says that 5.4 is an equivalent form of ArithmeticTensorPrices §2.1, but only its first inequality is

A reader of "Scope and ownership" (the Neighbours bullet on ArithmeticTensorPrices, line 869) is told that 5.4 as a whole is that roadmap's statement in another normalisation, and the bullet stands under "with no statement taken from them". ArithmeticTensorPrices §2.1, which is on main, states for a nonzero algebraic integer x and a finite set s of finite places that Σ_(v∈s) n_v·log₂|x|_v ≥ −Σ_(w|∞) n_w·log₂|x|_w. Multiplied by −log 2 this is exactly the first inequality of 5.4 (for 1 + i in ℚ(i): −log 2·(−1/2) = (log 2)/2 = log abs(N(1 + i))/2). The second inequality of 5.4, log abs(N(z))/d ≤ log house(z), and the equality clause are not in that section: it has no house. The Check of 5.4 already says "the first inequality". Write the same in the scope bullet: "the first inequality of 5.4 is an equivalent form (Checks there); the bound by the house and the equality clause are this roadmap's". So one inequality has a statement on main and a second one here; the README is open about it, and the sentence above makes the division exact.

## C02 — Statement 4.1(c) holds by unfolding the definition of a label-increasing matrix

4.1(c) (line 441) says that a matrix is label-increasing from a to b exactly when each nonzero entry joins labels with the same coefficient path and with the shift of a_i at most that of b_k. With the preorder of 4.1, (x, β) ≤ (x′, β′) iff x = x′ and β ≤ β′, this is the definition of RealisationOfMatrixRankFunctionals §1.1 written out, so as a target it asks an implementer for nothing. If it is meant as a reading aid for the preorder, mark it as a remark rather than under "Prove".

## C03 — Two examples name an alphabet that is not the one they compute on

The Examples of Layer 3 (line 427) speak of "the binary alphabet with three coordinates", and the Check *The coin* of 3.1 (line 325) of "one coordinate n of size 2". The binary alphabet of the Conventions is (ℕ, all sizes 2), with infinitely many coordinates; what the example uses is three of its coordinates. In the Check, read as an alphabet with a single coordinate, π_({n}) = ⊥, so the three levels listed are ⊥, ⊥, ⊤: the description stays true, but the middle level the Check is there to show cannot be seen. Say "on the coordinates 0, 1, 2 of the binary alphabet" and "a coordinate n of size 2 of any alphabet".

## C04 — A consumer cites 6.2(b) for the convexity lemma, which is 6.2(a) here

LogVolumesOfLabelledMatricesAndTheirModelsPartII, an open roadmap, lists under what it uses from this roadmap "§6.2(b): a convex function F with F(t·w) ≤ t·γ for every real t is additive along w" (its supplier contracts, the block "From TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModels"). In this README that lemma is 6.2(a) (line 635) and 6.2(b) is raising (line 636). Nothing in this package is wrong; the letters of 6.2 should not change at the port, and the consumer's citation is to be corrected there.

## N01 — "(planned)" for two consumers that exist

"Downstream consumers" (lines 839–840) and the first bullet of "Outside this roadmap" (line 873) call LogVolumesOfLabelledMatricesAndTheirModelsPartII and PrimePowerFiltrationSystems planned. The first is an open roadmap pull request and the second a package on the board. The names alone, without "(planned)", stay true whatever their state.

## N02 — Needs lines of 5.3 and 5.4

The text of 5.3 names `Valuation.ord_pow` among the laws that are inputs, and its needs line (554) omits it; the needs line of 5.4 (580) lists §5.1, of which the route of 5.4 uses nothing (the inequalities of the house it uses are Mathlib's, listed there by name).

## N03 — `Finite α` in `Alphabet.isCountingUniform_iff` follows from the other two conjuncts

At the pin `ProbabilityTheory.uniformOn s` is `Measure.count[|s]`, that is (count s)⁻¹ • count.restrict s (`Mathlib/Probability/UniformOn.lean`, `Mathlib/Probability/ConditionalProbability.lean`), which is the zero measure on an infinite discrete α, while the law of a variable that depends on finitely many coordinates is a probability measure. The conjunct is harmless and matches 2.6(a); a remark in the docstring would save an implementer the question.

## N04 — "any discrete ones" in 2.6

Line 272 says the σ-algebras of the values are "any discrete ones (Mathlib `DiscreteMeasurableSpace`)". There is one: that class says every set is measurable. "the discrete σ-algebra, through Mathlib `DiscreteMeasurableSpace`" says it.

## Supplier citations

Every `*Needs:*` item that cites another roadmap, opened at that roadmap's current head (all four suppliers are open pull requests; none is on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | Ω_I, restriction, ext(a)|_I = a, splitting over disjoint sets |
| 1.2 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | renaming on I, the two conditions used in (d) |
| 1.2 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (a) subgroup and larger sets, (b) permutations of Ω_I |
| 1.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | (b) extension fixing everything off I ∪ ι(I); (a) r_σ(ω) = ω∘σ⁻¹ a renaming on the moved set |
| 2.1 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.3 | yes | yes | f′∘g = f for equal fibre counts; with f = E_1, f′ = E_2 it gives g·E_1 = E_2 |
| 2.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | bijection Ω_(I∪I′) → Ω_I × Ω_(I′) |
| 2.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.6 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 3.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EntropyProfilesAndGaussianModels 1.3 | yes | yes | (a) and (c) |
| 3.1 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | transport is a left action; g·ker f = ker(f∘g⁻¹) |
| 3.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (d) |
| 3.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | conditions (i)–(vii) |
| 3.1 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sums; N_({n})(⊤) has levels ⊥, π^({n}), ⊤ |
| 3.1 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | D_ξ D_ξ′ = D_ξξ′, g·D_ξ x = D_ξ(g·x), g·zero = zero |
| 3.2 | EntropyProfilesAndGaussianModels 5.2 | yes | yes | q = 1 for F(π_I), q = −1 for N_I(⊤) |
| 3.2 | EntropyProfilesAndGaussianModels 5.4 | yes | yes | the norm; ‖F(π_({0}))‖² = log 2 in its Checks |
| 3.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | ‖D_ξ x‖ = ξ‖x‖, additivity on disjoint sets, invariance under 𝒢 |
| 3.3 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | C_ι, T_W with weights w_c > 0, Σ w_c² = 1; (a) |
| 3.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | finitely many filtrations on one finite set |
| 3.5 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | the route of (a): r = r_σ depends on ι and I only |
| 4.1 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k, columns first |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1)–(V3), (c); zero ring in its Checks |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (b), with v := 1_ρ and θ := v |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 6.3 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | |
| 7.2 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 10.2 | yes | yes | strict, complete in every arity |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.3 | yes | yes | needs T nonempty; Lab is |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.4 | yes | yes | (a)–(d) |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.1 | yes | yes | A ⊔ A′ = A + A′ = 1A + A′ |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.2 | yes | yes | boxes, criterion (b) |
| 8.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes | yes | (c) d = val(A ⊔ B) − val(A ⊓ B) |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII 13.5 | yes | yes | hypothesis vol(v, g·a) = vol(v, a) + #κ·d(g) on surjective v; supplied by 6.2(b) and (C2) |
| 8.3 | DimensionModulesAndDefinableSubspaces 7.3 | yes | yes | exact maps and their monoid |

Citations in Checks and in the scope, also opened: EntropyProfilesAndGaussianModels §§2.2 (Checks), 3.1, 4.4, 5.1, 5.4 (Checks), 8.1; DimensionModulesAndDefinableSubspacesPartII §§13.1 and 13.5 (Checks); DimensionModulesAndDefinableSubspaces §8.2; ArithmeticTensorPrices §2.1 (main); InformationTheoreticCryptography §1.3 and RandomMatrices §§0.1, 0.3 (main, headings only); Exchangeability (completed, name only).

Dependency check, output: `depcheck: 59 roadmaps, 210 edges, 0 problem(s)`. Needs of the sections, output: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No UPWARD or CYCLE line. All five roadmaps cited (RealisationOfMatrixRankFunctionals, DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII, ArithmeticTensorPrices, EntropyProfilesAndGaussianModels) precede this roadmap in the merge order.

## The adversarial pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 balanced maps (a)–(e) | 3 → 2; ℤ/6 → ℤ/3; fibres {0,1,2},{3}; empty domain; finite α with f, h∘f balanced | no 3 = 2·#γ; kernel of order 2, fibres 2,2,2; sizes 3 ≠ 1; ∅ ≅ β × ∅; fibre of h∘f over c has #h⁻¹(c)·#α/#β, equal and positive, so #h⁻¹(c) constant | true | none |
| 1.2 variables, criterion (d) | flip at 0 on the binary alphabet; flip of every coordinate | g·ω(0) = 1 − ω(0), g·ω(1) = ω(1); second map moves every coordinate, no finite J | true | none |
| 1.3 splittings (a)–(d) | one coordinate of size 3 among size 2; mixed alphabet; N empty | τ_0, τ_1 both fix the size-3 coordinate, images not disjoint; τ_1(0,1) = (0,3), τ_0(1,2) = (1,4), h_1(ω)(0,1) = ω(0,3); empty maps split | true | none |
| 2.1 uniform variables | ω(0) against ω(0)·ω(1); ω(1,0) + ω(1,1) in ℤ/3; empty α; I = ∅ | fibres 2,2 against 3,1; fibres 3,3,3; Ω_I nonempty so no map to ∅; Ω_∅ a point, α a point | true | none |
| 2.2 independence | ω(0), ω(0) + ω(1); (ω(0), ω(0)); three values on the binary alphabet | bijection of (ℤ/2)²; fibres 1,0,0,1; 3 ∤ 2^#I | true | none |
| 2.3 (a)–(e) | one coordinate of size 2; E = ω(0), Y = ω(1); Z constant | pair (ω(0), g·ω(0)) takes 2 of 4 values; (ω(0) + ω(1), ω(1)) a bijection; g = 1 | true | none |
| 2.4 (a), (b) | A = ℤ/4, H = 2A, T = ω(0), U = 2ω(1) and U = 2ω(0); Λ = 2A, Λ′ = 0 | T + U takes 0,1,2,3 once each; 3ω(0) ∈ {0, 3}; ψ injective and onto checked in general, υ a point in the instance | true | none |
| 2.5 copies | binary, τ_a(n) = 2n + a, X = ω(0) | X∘h_0 = ω(0), X∘h_1 = ω(1), swap of 0 and 1 | true | none |
| 2.6 comparison | E = ω(0) changed at one point; size 8, h = 1_({4..7}), h′ = 1 off {0,4}; α infinite | law uniform, no finite I; n = (4,4), m = (2,6), cells 1,3,1,3 = n_a·m_b/8, times 8: 8,24,8,24; uniformOn univ = 0 on infinite α | true | none |
| 3.1 coefficient paths | ξ = 1_n; ξ = 1_m − 1_n; m = n; c = 0; c·1_n with c < 0 | ⊥, π_({n}), ⊤; ⊥, π^({n}), π_({m}), ⊤; zero; meet over all s is ⊥ at t ≤ 0, empty meet ⊤ at t > 0; levels ⊥ (t ≤ c), π^({n}), ⊤ = D_(−c)N_({n})(⊤) | true | none |
| 3.2 variance | 1_n at size 2; (3/2)·1_m − 2·1_n at sizes 2, 3; 1_m + 1_n | log 2; (9/4)log 2 + 4 log 3; log 6 | true | none |
| 3.3 rotations | x_(1_n); c = (1,1); c = (1,0) at t ≤ 0 and t > 0; join at t ≤ 0 | coefficients c_0, c_1 at τ_0(n), τ_1(n), var = (c_0² + c_1²)log 2; var doubles; 0·C x = zero gives ⊥ then ⊤; (R_0 × Δ) ⊔ (Δ × R_1) = R_0 × R_1 | true | none |
| 3.4 symmetries | copy_0∘copy_1 against copy_1∘copy_0 on x_(1_n); rot_c(zero); N empty | x_(1_(τ_0τ_1 n)) ≠ x_(1_(τ_1τ_0 n)); zero; one path, S trivial | true | none |
| 3.5 relabelling | binary: copy_0(x_(1_0)), copy_1(x_(1_0)); C_e C_e′ at t ≤ 0 | x_(1_0), x_(1_1), exchange n ↦ n + 1 − 2(n mod 2); agreement off e(e′(N)) | true | none |
| 4.1 labels | (1) from ((x,0)) to ((x,1)) and back; zero ring; 0·(x, β) | yes, no; (1) = (0); (zero, 0) | true | C02 |
| 4.2 frames | flip at n on x_(1_n); ω(0) against the majority of three bits | same label for g and 1; agree with probability 3/4, neither 1 nor 1/2 | true | none |
| 4.3 exponential value | (1_n, β); family (1_n, 0.7), (ξ, −1.2), (0, 2) at t = 10⁻⁵ | e^β·√2; 1.5 + 10⁻⁵·(2.965 + 3.324) = 1.50006 | true | none |
| 5.1 row masses | (12, −5) over ℚ; (1 + i, 1); (1/2) | 17; √2 + 1; 1/2 < 1 | true | none |
| 5.2 Hadamard sizes | (1 −1) and (1 1) with f constant; identity | mass 0 < 2; mass 2 = 2; #κ·log 2 | true | none |
| 5.3 weights and orders | 12 and 3/4 at 2; 2 at (1 + i); z = 0 | 2 and −2; 2, w = (log 2)/2; ord = 0 | true | none |
| 5.4 product inequality | 12 with {2, 3}; 1 + i; 1 + √2; 2/3 with {2}; z = 0 | 2 log 2 + log 3 = log 12; (log 2)/2 thrice; 0 = 0 < log(1 + √2); log 2 > log(2/3); terms 0 | true | C01 |
| 6.1 convex log volumes | J₀ over a field; Δ_ℓ over ℤ with (V1) by Cauchy–Binet, (V2), (V3); constants per row; zero ring; O any nonzero ring | a term of least order has Σ β′ ≤ Σ β by a matching in θ; block-triangular minor; minors of diag split, sizes forced; f((1), (x, β)) = C; 1 ≤ 0; J₀ through a residue field | true, and not vacuous | none |
| 6.2 raising | F = max(b, 0), w = γ = 1; zero matrix; ρ empty; η(s) ≤ F(2b)/2 | F(0) = 0 ≠ F(−1) + 1 = 1; J₀((0), ·) = 0; both sides equal; bounded above, so constant | true | none |
| 6.3 pair values, orders | J₀; Δ_ℓ at (a 1) with shifts 0, −e; Δ_2 at (1 1) with 0, −1; unit u | max(β, r); max(−ord_ℓ a, −e); 0 ≠ −1; θ = (u⁻¹, 0)ᵀ gives ≥ 0 > −e | true | none |
| 6.4 homogeneity, tails | J₀ with ξ = √(12/log s(n))·1_n; N empty; Δ_ℓ at (ℓ 1) with 0, −1 and 0, −2 | difference 0 < e⁻⁵; no ξ of variance 12; −1 and −1 ≠ −2 | true | none |
| 7.1 families | J₀ with Δ_ℓ over ℤ; P = {𝔭}; zero row | loss ≤ ord_ℓ(det v_I), Σ log ℓ·ord_ℓ ≤ log abs(det v_I) ≤ Σ_j log mass(v_j); Δ_𝔭 ≤ J; not surjective | true | none |
| 7.2 product inequality from a family | a = 12, P = {2, 3}; powers aⁿ | first step log 13, limit log 12; log(hⁿ + 1)/n ≤ log h + (log 2)/n | true | none |
| 8.1 lattices | J₀; Δ_ℓ; least subspace | d = 2β − 2β = 0; max(−ord_ℓ a, −e); val U(zero, β) = β unbounded below | true | none |
| 8.2 convexity | J₀, v = (1) | max(β, γ) | true | none |
| 8.3 action | J₀; d = −c at v = (1); (c, φ)(c′, φ′) | U(zero, β + c); β + c ≠ β − c; (c + c′, φφ′) | true | none |

## The adversarial pass: Suggested.lean

48 declarations. Context: `universe u v w`; one `variable {A : Alphabet.{u}}` in `Alphabet.Splitting`, one `variable {O : Type v} [CommRing O] {A} {τ : A.Splitting}` in `ConvexLogVolumeFunction`; every declaration in those sections mentions its variables in its type, so none is lost. No `set_option`, no sorry'd data (10 `sorry`, all in theorem bodies), `theorem` throughout.

| declaration | section and context | compared with | result |
|---|---|---|---|
| `Alphabet`, the `NeZero` instance, `Alphabet.Space`, `Alphabet.Block`, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation`, `Alphabet.pathSum` | suppliers' definitions | the companion file of EntropyProfilesAndGaussianModels at its head | bodies identical |
| `Alphabet.pathTransport`, `Alphabet.copyPath` | suppliers' definitions | EntropyProfilesAndGaussianModels §§2.1, 4.2, 4.7 | comap along g⁻¹; preimage under ω ↦ ω∘e, met with "agree off the range" at t ≤ 0: as there |
| `IsLabelIncreasing` | suppliers' definitions | RealisationOfMatrixRankFunctionals, companion file | identical |
| `LogVolumeFunction` (`vol` and three laws), `CalculusData.IsExactMap` | suppliers' definitions | DimensionModulesAndDefinableSubspacesPartII, companion file | identical after removing comments and white space |
| `CalculusData` (5 fields), `CalculusData.IsSubmoduleCalculus`, `CalculusData.objDist`, `CalculusData.IsComplete`, `CalculusData.IsStrict`, `CalculusData.IsBox` | suppliers' definitions | DimensionModulesAndDefinableSubspaces, companion file | identical after removing comments and white space |
| `IsEquifibred` | Layer 1 | 1.1; γ in the universe of α | as the README; for β empty, α is empty and γ = PEmpty serves |
| `Alphabet.DependsOnFinitelyMany`, `Alphabet.HasInfiniteSizeClasses`, `Alphabet.Splitting` (5 fields) | Layer 1 | 1.2, Conventions, 1.3 | as the README; N empty satisfies both |
| `Alphabet.IsCountingUniform`, `Alphabet.IsCountingIndependent` | Layer 2 | 2.1, 2.2 | as the README; E, E′ in `Type u`, enough as Ω_I : `Type u` |
| `Alphabet.exists_isRenamingOn_isCountingIndependent` | Layer 2 | 2.3(b) | `hA` and `hZ` explicit; g·Z = Z∘g⁻¹; route produces E, E′ with values in Ω_I |
| `Alphabet.exists_isCountingUniform_quotient` | Layer 2 | 2.4(b) | υ : `Type v`; Λ ⊓ Λ′, Λ ⊔ Λ′; ψ bijective recomputed |
| `Alphabet.productLaw` | Layer 2 | 2.6 | real body |
| `Alphabet.isCountingUniform_iff` | Layer 2 | 2.6(a) | true as typed; E measurable on both sides (finite dependence); N03 |
| `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` | Layer 2 | 2.6(b) | forward without `hA`, converse with it: as the README |
| `Alphabet.coeffPath`, `Alphabet.IsCoeffPath`, `Alphabet.pathScale`, `Alphabet.coeffVariance` | Layer 3 | 3.1, 3.2 | as the README; `pathScale 0` is `zeroPath` |
| `IsUnitPair`, `Alphabet.Splitting.rotatePath`, `Alphabet.Splitting.rotatedCoeffs` | Layer 3 | 3.3 | as the README; `mapDomain` along an injection |
| `Alphabet.Splitting.rotatePath_coeffPath` | Layer 3 | 3.3(c) | recomputed levelwise at t ≤ 0 and t > 0, with c_0 = 0 and c_0 > 0; variance (c_0² + c_1²)·var |
| `Alphabet.Splitting.symmetries` | Layer 3 | 3.4 | closure of transports by renamings and rotations by unit pairs in `Function.End` |
| `Alphabet.PathLabel` (3 fields), its `PartialOrder`, `Alphabet.PathLabel.addShift`, `Alphabet.frameLabel` | Layer 4 | 4.1, 4.2 | as the README; nonempty (zero path, shift 0) |
| `primeWeight`, `primeOrder` | Layer 5 | 5.3 | `[Field K] [NumberField K]` explicit; `Valuation.ord` of the pin |
| `sum_primeWeight_mul_primeOrder_le` | Layer 5 | 5.4 | z : 𝓞 K, z ≠ 0; both inequalities and the equality clause |
| `ConvexLogVolumeFunction` (3 fields) | Layer 6 | 6.1 | (C1)–(C3); one φ for all columns in (C2), a family of renamings in (C3) |
| `ConvexLogVolumeFunction.vol_addShift` | Layer 6 | 6.2(b) | surjectivity explicit; `Fintype.card ρ * c` |
| `ConvexLogVolumeFunction.exists_realisation` | Layer 8 | 8.1, 8.3 | the supplier's existence statement at T = labels, G = `Multiplicative ℝ × S`, d = the real part; hypothesis of the supplier is 6.2(b) with (C2); universes `{v, max v u 1}` match the supplier's `{u, max u v 1}` |

The elaborated types of the ten theorems were read in full beside the README statements, and each definition carries its binders in its own signature; no binder is lost, and nothing changed. No Lean was run in this pass.

Headline theorems of the README (Summary): counting and measure (2.6), stated; the product inequality (5.4), stated; raising (6.2(b)), stated; the realisation (8.1) with the action (8.3), stated in existence form, the uniqueness clause named in the module docstring as not statable (it needs the map from labelled formulas to the completion of their calculus, which the pins lack). Nothing statable is absent. Padding: none found by the one-tactic probe; the restated supplier definitions are each used by a headline.

## Verified sound

- Declarations read: 48 of 48. Targets read: 30 of 30 sections, every lettered clause, every route, every Check (76 Check items evaluated, all true; the instances are in the tables above).
- Pinned declarations opened at the pins: 54 of Mathlib and 9 of Tau Ceti, each in the file the README names (`Matrix.det_fromBlocks_zero₂₁` is in `LinearAlgebra/Matrix/Determinant/Basic.lean`, as stated). Statements read for `ConvexOn.eq_of_bddAbove`, `NumberField.abs_norm_le_pow`, `Valuation.ord`, `Valuation.ord_mul`, `Valuation.ord_pow`, `Valuation.valuation_eq_exp_neg_ord`, `TauCeti.house_map`, `NumberField.house_nat_mul`, `NumberField.house_intCast`, `NumberField.one_le_house_of_isIntegral`, `MeasureTheory.Measure.infinitePi_map_restrict`, `ProbabilityTheory.uniformOn`: each says what the README says of it.
- Duplication by object at the pins: Tau Ceti has `TauCeti.sum_log_absNorm_le_log_absNorm` (distinct prime divisors of an ideal, no multiplicities, no house) and `NumberField.RingOfIntegers.sum_mul_log_le_finrank_mul_log` (rational primes dividing the integral norm). Both are weaker and more special than 5.4, so 5.4 is not a statement the pin proves. No balanced maps, counting uniformity, coefficient paths or log-volume functions at the pins.
- Ownership against open work: searched the roadmaps on main, the open roadmap pull requests and the board's packages for balanced maps, uniform variables by counting, splittings of an alphabet, coefficient paths, row masses, Hadamard sizes and convex log volumes. The only other texts that state them are the supplier DimensionModulesAndDefinableSubspacesPartII (log-volume functions, cited) and the consumer LogVolumesOfLabelledMatricesAndTheirModelsPartII. No second owner; no declaration here has the fully qualified name of a declaration of a roadmap I could read (the restated definitions live in this roadmap's namespace).
- Supplier citations checked: 47 on needs lines (table above), 14 more in Checks and scope.
- Source locators verified: 188 declaration names of LSABC26 in 16 files, each found in the file the README names, and the three description-only citations (House/Bounds.lean, House/MeanLogNorm.lean, ProductFormula/LocalFunctional.lean). The README's four statements about what the source does not have were checked where they can be: its pair value for integers only (`val_lattice_sup_ball`, an integer exponent), its convexity for one renaming and four points (`convexOn_val_mapSup`), its examples behind the Checks of 1.1, 4.2 and 6.1, and the three shared names (`symmetries`, `vol`, `shift`), found where the README says.
- Definitions against the source: (C1)–(C3), (H), (U), (N) with the constants e⁻⁵, 1, −5 and 12, (O) and (B) agree with `ConvexLogVolume`, `GaussianLogVolume` and `LocalLogVolumeFamily` of LSABC26 (LogVolume/Basic.lean and ProductFormula/Defs.lean).
- Policy: no `set_option`, no `lemma`, no process words or pull-request numbers in the README or the docstrings, every section has a locator and a needs line, the change touches only the package folder, and `additions.json` declares no addition (none is needed: no gap).

## Not verifiable

- The claim of the Sources bullet that no other declaration name of the Lean file occurs in LSABC26 was tested against the 138 texts of that repository that I could read, by pattern; a clash in a file I could not read is not excluded.
- Two source files (Profile/Copies.lean and Adelic/Lattices/BuiltFrom.lean) were read from a page extraction, not the raw file: the declaration names were found, but line structure was not reliable enough to read their statements.
- The Check of 6.3 says the orders for Δ_ℓ were computed for ℓ = 2, 3, abs(a) ≤ 40 and e from −3 to 5; I verified the closed formula max(−ord_ℓ a, −e) that makes the computation unnecessary, not the computation.

## Copyright, licences and scope

Wording: twelve passages set beside the source: the definition of 1.1 and its first Check (Lib/Probability/Balanced.lean, file description and `IsBalanced`); the actions of 4.1 and the definition of convexity in the labels of 4.2 (Profile/Frame.lean, file description); the second Check of 4.2 (description of `frame`); the definition of 6.1 (description of `ConvexLogVolume`); 6.2(b) and its route (`ConvexLogVolume.raise`); orders in 6.3 (`HasOrderGE`); (H), (U), (N) of 6.4 (`GaussianLogVolume`); (O), (B) of 7.1 and the route of 7.2 (description of `LocalLogVolumeFamily`); and the docstrings of `IsEquifibred` and `ConvexLogVolumeFunction`. None reproduces a sentence. The longest shared run is eight words, the title of the second Check of 4.2, which is a statement of under a dozen words; the Check under it is worked out in the roadmap's own terms (levels k·π_A and k·π_B).

Arrangement: LSABC26 is the only source. Its files against the layers: Layer 1 ↔ Balanced.lean, SampleSpace.lean and part of Copies.lean; Layer 2 ↔ Independent.lean, part of Copies.lean, and 2.6 which has no file; Layer 3 ↔ Profile/Basic.lean and Copies.lean; Layer 4 ↔ Frame.lean; Layer 5 ↔ six files of Lib/NumberField, Lib/AsymptoticSpectrum and Lib/Valuation; Layer 6 ↔ LogVolume/Basic.lean; Layer 7 ↔ ProductFormula/Defs.lean; Layer 8 ↔ LogVolume/Realization.lean. Not one to one: Copies.lean is split over three layers, Layers 1 and 5 gather several files, Layer 7 stands before the realisation although the source's folder order has it after, and 2.6, 3.2, 6.3(a), (b) and the uniqueness in 8.3 have no counterpart. The order is the one the needs lines force (2 needs 1; 3.3 needs 1.3; 4 needs 3; 6 needs 4; 7 needs 5 and 6; 8 needs 6 and 3.4).

Reuse: six Checks rework an example of a source docstring (1.1, 3.1, 3.3, 4.2 twice, 6.1 and 7.1), each named as such in the README and none taken as it stands.

Source independence: 12 passages compared with 1 source, none shared beyond one run of eight words in a Check title; largest share LSABC26, 30 of 30 section locators; contents compared with LSABC26's file tree: independent.

Research link: the notions are those of the Gaussian-model step of LSABC26 (Sernau, with Claude; proof credited to Alpöge et al., 2026), an unrefereed Lean development that states abc and related theorems; 5.4 is the classical product formula for number fields. Rests on the README's Sources bullet and on LSABC26's own file descriptions.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: number theory and probability, mathematics. Every headline and central notion (convex log volume, family at all primes, coefficient path) is carried only by LSABC26, a GitHub repository (lsernau/abc-lean, 2026, "research artifact", machine-written, read at its commit); no refereed source found in the README. The maintainers' decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; LSABC26 is another repository that calls itself a rewriting of that release, so the decision is not applied. Personal-mathematics test: no author match.

## Source issues

- none

## For the human reviewers

- Scope: the sole source, LSABC26, is the repository lsernau/abc-lean, which describes itself as a rewriting of the Alpöge et al. release; decision 1 names another repository. Whether the decision covers this roadmap is yours (README, Sources bullet and References).
- Scope: the terms "convex log volume" and "log volume" occur in none of the texts of the Alpöge et al. release that I could search; EntropyProfilesAndGaussianModels, built on that release, has column systems instead (README line 865).
- Licence: the manifest records LSABC26 as Apache-2.0. In `Suggested.lean`, the body of `IsEquifibred` and the fields of `ConvexLogVolumeFunction` agree with `Discrete.IsBalanced` (src/Lib/Probability/Balanced.lean) and `Gaussian.ConvexLogVolume` (src/New/Model/Gaussian/LogVolume/Basic.lean) up to names and universes.
- Licence: six README Checks rework examples from docstrings of LSABC26, with attribution in each section's source line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "14c946fc12b4c6c7a305cfd1aa5a97bb6f9aae69", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModels~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
