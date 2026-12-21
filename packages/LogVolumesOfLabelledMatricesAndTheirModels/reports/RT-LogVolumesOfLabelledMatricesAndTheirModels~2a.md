<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7907239350 -->
Red team round 2 pass a (claude) of d00c540

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: number theory and probability, mathematics. The headlines 6.2(b), 8.1, 8.3 and the notions convex log volume, coefficient path and family at all primes are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026, unrefereed, read from its files); no refereed source in the README. Decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; none of its 816 texts I could search names these notions, so it is not applied. 5.4 is classical. No author match.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 18 passages compared with 1 source (8 files of LSABC26), one sentence shares eight consecutive words (C02), none other shared; largest share LSABC26, 30 of 30 source lines; contents compared with LSABC26's files and reading order: independent.

**Research link:** the notions are those of the Gaussian-model step of LSABC26 (Sernau, with Claude; proof credited to Alpöge et al., 2026), an unrefereed Lean development of abc-type statements; 5.4 is the classical product-formula inequality, stated on main in ArithmeticTensorPrices §2.1. Rests on the README's Sources bullet and on LSABC26's file descriptions.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headlines of Layers 6–8 rest on one unrefereed GitHub Lean repository, which is not the repository the maintainers' decision names. No finding. Every repair of round 1 is in place and none introduced an error. Every statement, route and Check I recomputed holds; all 48 supplier citations of the needs lines resolve at the suppliers' current heads (three of the four open suppliers have moved since round 1) and state what is used; every pinned declaration named is in the file named. Three small corrections and three format notes, none blocking.

## Round 1: finding by finding

| earlier remark | state at this head | witness |
|---|---|---|
| pass b F01 (P2), pass a C01: the first inequality and the equality of 5.4 are ArithmeticTensorPrices §2.1 | repaired | 5.4 opens with what that section states and splits into (a) the dictionary and (b) the inequality: "The first inequality and the equality are those of ArithmeticTensorPrices §2.1 read through (a); the second inequality, the bound by the house, is this roadmap's." The needs line of 5.4, the Layer 5 Dependencies, the Summary, the scope lists and the contract ("used in 5.4(b), read through 5.4(a)") agree. Checked on main: §2.1 states the product formula and the inequality with n_v and log₂; its Conventions give the adapter to `TauCeti.GlobalNumberFields.normAbs`. Recomputed: ℚ(i), z = 1 + i: n_v·log abs(z)_v = −(log 2)/2 = −w_𝔭·ord_𝔭(z), and (log 2)/2 at the complex place = log abs(N(z))/2. |
| pass b F02 (P2): the second Check of 4.2 followed the source's description of `frame` | repaired | the Check is now *Labels without a common frame*, argued by counting: "the classes of ω(0) and of m meet in 3, 1, 1 and 3 of the 8 points". Set beside LSABC26, Profile/Frame.lean, lines 68–73 of its extraction: no clause in common beyond the majority of three bits, which the source line of 4.2 attributes. The Summary sentences on uniform and independent variables are reworded ("factor through E and E′ for one uniform pair"). Recomputed: m = 0 on 000, 001, 010, 100; cells 3, 1, 1, 3; ξ = 1_A is forced (⊥ at t ≤ 0 gives ξ ≥ 0, two classes on (0, 1] give one coordinate with ξ = 1). |
| pass a C02: 4.1(c) held by unfolding | repaired | now a sentence after the definition of the order: "So, by the definitions, a matrix over a ring is label-increasing from a to b … if and only if …"; 4.1 has (a) and (b) only. |
| pass a C03: two examples named the wrong alphabet | repaired | "A coordinate n of size 2 of any alphabet" (3.1, Checks); "on the coordinates 0, 1, 2 of the binary alphabet" (Layer 3, Examples). |
| pass a C04: a consumer cites 6.2(b) for the line lemma | no change here, as asked | 6.2(a) is still the line lemma and 6.2(b) raising. The consumer still has the wrong letter (N03). |
| pass a N01, pass b C02: "(planned)" | repaired | Downstream consumers name both roadmaps without a status word; "belong to LogVolumesOfLabelledMatricesAndTheirModelsPartII". |
| pass a N02, pass b C03: needs lines of 5.3 and 5.4 | repaired | 5.3 lists `Valuation.ord_pow`; 5.4 reads "§5.3; ArithmeticTensorPrices §2.1; …" without §5.1. |
| pass a N03: `Finite α` in `Alphabet.isCountingUniform_iff` | repaired | the docstring says the conjunct follows from the other two, and why; true at the pin (`uniformOn s` is `Measure.count[|s]`, zero on an infinite discrete type). |
| pass a N04: "any discrete ones" | repaired | "the σ-algebras of the values are the discrete σ-algebra, through Mathlib `DiscreteMeasurableSpace`". |
| pass b C01: the realisation is the supplier's theorem at T = Lab, G = ℝ × S | repaired | docstring of `ConvexLogVolumeFunction.exists_realisation`: "This is the realisation of DimensionModulesAndDefinableSubspacesPartII 13.4 and 13.5 … its hypothesis … is 3.4(b), 6.2(b) and (C2)"; the same in the module docstring and the Formal statements bullet. The supplier's §13.5 at its current head still states that hypothesis and conclusion. |
| pass b N01, N02 | no change asked | — |

No repair introduced a false sentence. One side effect of the rewritten Check of 4.2 is C03 below.

## Findings

None.

## C01 — As stated, 7.2 follows from 5.4(b) with the family ignored

The target of 7.2 is "for a family …, every nonzero a ∈ 𝓞_K and every finite P, Σ_(𝔭∈P) w_𝔭·ord_𝔭(a) ≤ log house(a)". Its conclusion does not mention the family, and 5.4(b) proves it for every nonzero a with no hypothesis, as the first Check of 7.2 says itself. So an implementer discharges 7.2 by quoting 5.4(b), and the route, which is the content, is not asked for by the statement.

What the route proves about a family, and what nothing else gives, is its two middle steps: for v = (a 1) and p = ((zero, 0), (zero, −R)) with R ≥ ord_𝔭(a) ≥ 0 for 𝔭 ∈ P, J(v, p) = 0 and Δ_𝔭(v, p) ≤ −ord_𝔭(a), so the loss at 𝔭 is at least ord_𝔭(a), and hence Σ_(𝔭∈P) w_𝔭·ord_𝔭(a) ≤ log(house(a) + 1) from (B). I recomputed both for J₀ and Δ_ℓ over ℤ with a = 12, P = {2, 3}, R = 2: J₀ = max(0, −2) = 0, Δ_2 = max(−2, −2) = −2, Δ_3 = max(−1, −2) = −1. The section would ask for something if these were the target (the loss bound, and the inequality as its consequence through the powers of a), or if 7.2 were marked as a consistency statement whose proof is to go through (O) and (B).

## C02 — One sentence of 1.1(c) is the source's sentence with two words exchanged

In 1.1(c), "For finite α this says that all fibres have the same number of elements" stands against "For finite sets this says that all fibres have the same size" in the head of LSABC26, Lib/Probability/Balanced.lean (line 16 of its extraction): eight consecutive words shared, eleven of twelve in the same order. It is a statement of a dozen words, so I do not grade it as copying, but it is the one sentence of the eighteen passages I set beside the source that tracks the source this closely, and round 1 repaired the same kind of thing in 4.2. In the roadmap's words, for instance: "When α is finite, f is balanced exactly when its fibres are equinumerous; then #α = #β·#γ, …".

## C03 — Two Checks use sections that neither their needs line nor the Dependencies name

The Check *Labels without a common frame* of 4.2, as rewritten, uses 2.1(c) (the majority is a transport of ω(0)) and 1.2(c) (k induces a permutation of Ω_J). The needs line of 4.2 lists §§3.1, 3.3, 3.4 and 4.1, the Layer 4 Dependencies say "4.2 uses 3.1, 3.3, 3.4 and 4.1", and "How to read the build" says that of Layers 1–2, Layers 3–4 need only 1.3. A reader takes Layer 4 to be readable without Layer 2, and then meets 2.1(c) in its Check. The same holds for the last Check of 2.6, which uses EntropyProfilesAndGaussianModels §3.1: the contracts list it under "In Checks only", the Layer 2 Dependencies do not. The README already has the form for this ("its Checks also use EntropyProfilesAndGaussianModels 4.4" for 3.5, and the last sentence of the Layer 6 Dependencies): one such clause in the Layer 4 Dependencies (1.2 and 2.1) and in the Layer 2 Dependencies would do. No cycle arises: 1.2 and 2.1 need nothing of Layers 3–4.

## N01 — Cauchy–Binet, named in the Check Δ_ℓ of 6.1, is not in the pinned Mathlib

The pinned Mathlib has `Matrix.det_mul` for square matrices only (a search for the name finds the cross-product identity and Fibonacci numbers). The Check stays true; a word that the formula is not a library declaration, or the supplier's argument by counting columns of label at least s (DimensionModulesAndDefinableSubspacesPartII §13.5, Checks), would spare an implementer the search.

## N02 — Two phrases are the source's

The heading of 8.1, "The lattices of a convex log volume", is the title of LSABC26, New/Model/Gaussian/LogVolume/Realization.lean (line 10 of its extraction), and "plays a centred Gaussian variable" in the Summary is the idiom of the head of LogVolume/Basic.lean (line 20). Both are short; "The subspaces U(p) of a convex log volume" and "stands for" would be the roadmap's own.

## N03 — The consumer's citation of 6.2 is still off by a letter

LogVolumesOfLabelledMatricesAndTheirModelsPartII, at its current head, cites `§6.2(b)` of this roadmap for the line lemma, in the route of its §9.2 and in its supplier contracts; here that is 6.2(a). Nothing to change in this package; the letters of 6.2 should not move at the port.

## Supplier citations

Each needs-line citation of another roadmap, opened at that roadmap's current state: ArithmeticTensorPrices on main; the other four at the heads of their open pull requests, which add new roadmap folders and precede this roadmap in the merge order. Sections read in full this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | Ω_I, restriction, bijection over disjoint sets |
| 1.2 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | the two conditions of a renaming on I, used in (d) |
| 1.2 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (a) larger sets, (b) permutations of Ω_I |
| 1.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | binary and mixed alphabets |
| 1.3 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | (b) extension fixing all off I ∪ ι(I); (a) r_σ⁻¹(ω) = ω∘σ, a renaming on the moved set |
| 2.1 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.3 | yes | yes | f′∘g = f for equal fibre counts, that is g·E_1 = E_2 |
| 2.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.6 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | restriction carries uniform laws to uniform laws |
| 3.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EntropyProfilesAndGaussianModels 1.3 | yes | yes | (a), (c) |
| 3.1 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | left action; g·ker f = ker(f∘g⁻¹) |
| 3.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (d) |
| 3.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | conditions (i)–(vii) |
| 3.1 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), zero, N_I(Y), D_ξ, sums of families |
| 3.1 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | laws for all paths |
| 3.2 | EntropyProfilesAndGaussianModels 5.2 | yes | yes | q = 1 and q = −1 |
| 3.2 | EntropyProfilesAndGaussianModels 5.4 | yes | yes | the norm |
| 3.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | ‖D_ξ x‖ = ξ‖x‖, invariance under 𝒢, additivity on disjoint sets |
| 3.3 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | C_ι for a size-preserving injection; T_W with w_c > 0, Σ w_c² = 1 |
| 3.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | finitely many filtrations on one finite set |
| 3.5 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | route of (a): r = r_σ depends on ι and I only |
| 4.1 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k |
| 5.4 | ArithmeticTensorPrices §2.1 | yes, on main | yes | product formula; inequality for nonzero algebraic integers over finite sets of finite places |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1)–(V3), (c) |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (b) with v := 1_ρ, θ := v, v′ := v |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 6.3 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 7.2 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 10.2 | yes | yes | strict, complete in every arity; A ↦ Â keeps values and hom |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.3 | yes | yes | T nonempty; Lab is |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.4 | yes | yes | (a)–(d) |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.1 | yes | yes | (a) A ⊔ A′ = A + A′ |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.2 | yes | yes | boxes, criterion (b) |
| 8.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes | yes | (c) |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII 13.5 | yes | yes | "no condition relating the action to the preorder"; hypothesis vol(v, g·a) = vol(v, a) + #κ·d(g) on surjective v |
| 8.3 | DimensionModulesAndDefinableSubspaces 7.3 | yes | yes | exact maps and their monoid, (c) |

Also opened: InformationTheoreticCryptography §1.3 and RandomMatrices §§0.1, 0.3 (main; the headings are the one-time pad, product extensions, independent copies), Exchangeability (completed), DimensionModulesAndDefinableSubspaces §8.2 and DimensionModulesAndDefinableSubspacesPartII §13.5 Checks (the largest label sum of a basis, with labels in ℤ).

Dependency check, output:

```text
depcheck: 60 roadmaps, 217 edges, 0 problem(s)
```

Needs of the sections, output:

```text
sections: 0 finding(s) against 57ac747d4222 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. No supplier addition is made (`additions.json` is empty) and none is needed: no gap is declared and none was found.

## The adversarial pass: README

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a)–(e) | 3 → 2; ℤ/6 → ℤ/3; fibres 3, 1; α = ∅ with β infinite; restriction with an empty factor off B | 3 ≠ 2·#γ; fibres 2, 2, 2; not balanced; γ = ∅ and 0 = 0·0; domain empty, γ empty | holds | C02 (wording) |
| 1.2 (d) | g fixing off I with values on I functions of finite sets | agreement on J passes to g(ω); injective on finite Ω_J, so bijective | holds | none |
| 1.3 (a)–(d) | N = ∅; one coordinate of size 3; class counts for σ | splitting by empty maps; none; #(e(D)∖D) = #(D∖e(D)) in each size class | holds | none |
| 2.1 (a)–(d) | ω(0) and ω(0)·ω(1); Ω_∅ | fibres 2, 2 and 3, 1; α a point | holds | none |
| 2.2 (a)–(c) | (ω(0), ω(0)); constant Z′; sizes all 4 and #α = 2 | fibres 1, 0, 0, 1; E′ into a point; uniform E exists though α is no alphabet product, and (c) assumes one | holds | none |
| 2.3 (a)–(e) | one coordinate of size 2; (b) with g·E = (·)\|_I and g·(·)\|_I = E | pair takes 2 of 4 values; g·(g·Z) = f∘(g·E) = Z | holds | none |
| 2.4 (a), (b) | ℤ/4, H = 2A, U = 2ω(1) and 2ω(0); ψ in general; Λ′ = 0 | 0, 1, 2, 3 once each; 0 and 3 only; ψ injective (z − z′ ∈ Λ ∩ Λ′) and onto (z + λ); υ a point | holds | none |
| 2.5 (a)–(c) | binary, X = ω(0) | X∘h_0 = ω(0), X∘h_1 = ω(1) = ω(τ_1(0)) | holds | none |
| 2.6 (a), (b) | E = ω(0) altered at one point; size 8 with h = 1_({4..7}), h′ = 1 off {0, 4}; N = ∅; α infinite | uniform law, no finite I; cells 1, 3, 1, 3 = n_a·m_b/8, times 8: 8, 24, 8, 24; both sides true; uniformOn univ = 0 | holds | none |
| 3.1 (a)–(e) | 1_n; 1_m − 1_n; c·1_n, c < 0; c = 0; join of the one-coordinate paths at t ≤ 0 | ⊥, π_({n}), ⊤; ⊥, π^({n}), π_({m}), ⊤; ⊥ (t ≤ c), π^({n}), ⊤; ⊥ then ⊤; only R_n lets n change, when t > ξ_n | holds | none |
| 3.2 | (3/2)·1_m − 2·1_n at sizes 2, 3; 1_m + 1_n | 1.5596 + 4.3944 = 5.954; log 6 | holds | none |
| 3.3 (a)–(d) | every path, t ≤ 0: join of R_0 × Eq and Eq × R_1; c = (1, 0); c = (1, 1); (d) through k with h_a∘k = g∘h_a | R_0 × R_1 (R_a reflexive); 0·C x = zero gives ⊥ then ⊤, so rot = C_(τ_0) x; variance doubles; h_a(k⁻¹ω) = g⁻¹(h_a ω) | holds | none |
| 3.4 (a)–(c) | rot_c′(c·x), c > 0 and c = 0; c′_a = 0; N = ∅ | both sides have h_a related by (c′_a·x)_(t/c); zero = zero; 0·(c·x) = c·(0·x) = zero; one path | holds | none |
| 3.5 (a)–(d) | C_e C_e′ at t ≤ 0; g_D·x against C_e x at t ≤ 0; c_0 = 0 in (d) | agree off e(e′(N)); both: agree off e(D), traces on D related; zero + Σ_b c′_b·C_(τ_1τ_b) x | holds | none |
| 4.1 (a), (b) | 0·(x, β); c·(p + c′) | (zero, 0); (c·x, cβ + cc′) | holds | none |
| 4.2 (a)–(c), Checks | flip at n; majority of three bits | same label; cells 3, 1, 1, 3 against 4, 0, 0, 4 and 2, 2, 2, 2 | holds | C03 |
| 4.3 (a), (b) | the family of the Check at t = 10⁻⁵ | 1.5 + 10⁻⁵·(0.5916 + 3.6970 + 2) = 1.50006 | holds | none |
| 5.1, 5.2 | (12, −5); (1 + i, 1); (1/2); (1 −1), (1 1) with f constant | 17; √2 + 1; 1/2; mass 0 < 2 and 2 = 2 | holds | none |
| 5.3 | 12, 3/4 at 2; 2 at (1 + i); 0; z⁰ | 2, −2; 2; 0; ord(1) = 0 | holds | none |
| 5.4 (a), (b) | 1 + i; 12 with {2, 3} and with {2}; 1 + √2; 2/3; positive integer n | −(log 2)/2 and (log 2)/2; log 12 = log 12, and 2·log 2 < log 12; 0 = 0 < log(1 + √2); log 2 > log(2/3); log n^d/d | holds | none |
| 6.1 (a), (b), Checks | zero ring; J₀ (V1) by a matching in θ; Δ_ℓ (V1) with det l = ±1, (V2), (V3) with rank 0; (ℓ) | 1 ≤ 0; Σ_(I′) β′ ≤ Σ_S β; least-order term; product minor; sizes forced, empty minor gives 0; β − 1 | holds | N01 |
| 6.2 (a), (b) | F = max(b, 0); (V1) with v := 1_ρ, θ := v between constant labellings; ρ = ∅ | F(0) = 0 ≠ 1; f(v, const) ≤ #ρ·tc for both signs of t; 0 = 0 | holds | none |
| 6.3 (a), (b) | x = zero, r ≤ β; x ≠ zero; unit u; ba | pair ≤ β by θ = (1 1); no comparison of (x, β) with (zero, ·), so only ≥; ≥ 0 > −e; diag(b, 1) increasing from p to p | holds | none |
| 6.4 | J₀ at ξ = √(12/log s(n))·1_n; Δ_ℓ at (ℓ 1); (H) against (U) | 0 < e⁻⁵; −1 and −1 ≠ −2; inf over c of exp(cβ + c²·var/2)/c ≥ β + c·var/2 ≥ β, no contradiction with pair ≥ max(β, 0) | holds | none |
| 7.1 (a), (b), Check | J₀ with Δ_ℓ over ℤ; P = {𝔭}; A_𝔭 = 0 | loss ≤ ord_ℓ(det v_I), Σ log ℓ·ord_ℓ ≤ log abs(det v_I) ≤ Σ_j log mass(v_j); Δ_𝔭 ≤ J; no Δ_𝔭 exists (6.1(b)) | holds | none |
| 7.2 | a = 12, P = {2, 3}, R = 2 | J₀ = 0, Δ_2 = −2, Δ_3 = −1; log 13, then log 12 | holds | C01 |
| 8.1 (a)–(c) | J₀; unbounded β | d = 2β − β − β = 0 and strictness; no X with val X ≤ β for all β | holds | N02 (heading) |
| 8.2, 8.3 | J₀, v = (1); (c, φ)(c′, φ′); d = −c | max(β, γ); (c + c′, φφ′); β + c ≠ β − c | holds | none |

## The adversarial pass: Suggested.lean

48 declarations (9 theorems; 39 definitions, structures and instances). Context: `universe u v w`; `variable {A}` in `Alphabet.Splitting`; `variable {O} [CommRing O] {A} {τ}` in `ConvexLogVolumeFunction`; every declaration there names its variables in its type. The elaborated types supplied to this pass were read beside the README statements for all 48; no binder is lost, and I ran no Lean.

| declaration | README | instances and values | result |
|---|---|---|---|
| the 8 restated definitions of EntropyProfilesAndGaussianModels, `IsLabelIncreasing`, `LogVolumeFunction`, `CalculusData` and its 6 predicates | Conventions | compared mechanically with the suppliers' companion files at their current heads, comments and white space removed: identical | sound |
| `Alphabet.pathTransport`, `Alphabet.copyPath` | Conventions | comap along g⁻¹; preimage under ω ↦ ω∘e, met with "agree off the range" at t ≤ 0, as §4.7 of the supplier | sound |
| `IsEquifibred` | 1.1 | β = ∅: α = ∅, γ empty in the universe of α; β ≠ ∅: γ a fibre | sound |
| `Alphabet.DependsOnFinitelyMany`, `Alphabet.HasInfiniteSizeClasses`, `Alphabet.Splitting` | 1.2, Conventions, 1.3 | N = ∅ satisfies both | sound |
| `Alphabet.IsCountingUniform`, `Alphabet.IsCountingIndependent` | 2.1, 2.2 | constant Z′: E′ into `PUnit` in the universe of the coordinates | sound |
| `Alphabet.exists_isRenamingOn_isCountingIndependent` | 2.3(b) | `hA`, `hZ` explicit; one coordinate of size 2 refutes it without `hA` | sound |
| `Alphabet.exists_isCountingUniform_quotient` | 2.4(b) | υ the kernel of A/Λ → A/(Λ + Λ′), in the universe of G | sound |
| `Alphabet.productLaw` | 2.6 | `uniformOn univ` on `Fin (card n)` is a probability measure by the instance for finite nonempty types; N = ∅ gives a point mass | sound |
| `Alphabet.isCountingUniform_iff` | 2.6(a) | right to left: fibres of h have #Ω_I/#α elements, γ = a fibre in `Type u`; E not measurable cannot occur under finite dependence | sound |
| `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` | 2.6(b) | N = ∅: both sides true; forward needs no `hA` | sound |
| `Alphabet.coeffPath`, `Alphabet.IsCoeffPath`, `Alphabet.pathScale`, `Alphabet.coeffVariance` | 3.1, 3.2 | `pathScale` at c < 0 is a junk value no statement uses | sound |
| `IsUnitPair`, `Alphabet.Splitting.rotatePath`, `.rotatedCoeffs`, `.rotatePath_coeffPath`, `.symmetries` | 3.3, 3.4 | levels recomputed at t ≤ 0 and t > 0, with c.1 = 0; variance (c_0² + c_1²)·var | sound |
| `Alphabet.PathLabel`, its order, `.addShift`, `Alphabet.frameLabel` | 4.1, 4.2 | every label is a `frameLabel` by proof irrelevance | sound |
| `primeWeight`, `primeOrder`, `sum_primeWeight_mul_primeOrder_le` | 5.3, 5.4(b) | 12: log 12 thrice; 1 + i: (log 2)/2 thrice; 2/3 excluded by z : 𝓞 K | sound |
| `ConvexLogVolumeFunction`, `.vol_addShift` | 6.1, 6.2(b) | J₀ inhabits it over every field and alphabet; zero matrix shows `hv` needed | sound |
| `ConvexLogVolumeFunction.exists_realisation` | 8.1, 8.3 | the supplier's statement at T = `Alphabet.PathLabel`, G = `Multiplicative ℝ × S`, universes `{v, max v u 1}`; J₀: Φ(c, φ) translates β | sound |

Headlines of the Summary: counting and measure (stated, three declarations); the product inequality (stated); raising (stated); the realisation with the action (stated in existence form; the uniqueness clause is named in the module docstring as not statable, with the missing construction). Nothing statable is absent, nothing is a stand-in. The one-tactic probe finds no padding: no theorem restates a definition, mirrors a Check or follows from one pinned lemma.

## Verified sound

- Read: 48 of 48 declarations; 30 of 30 sections with every clause, route and Check (76 Check items; every one with a value or a counterexample recomputed, the values above).
- Supplier citations: 48 on needs lines, each section read at the supplier's current state; 8 more in Checks and scope.
- Pinned declarations: 54 Mathlib and 13 Tau Ceti names of the contracts, each found in the file the contract gives; statements read for `TauCeti.GlobalNumberFields.Place`, `normAbs_inl`, `normAbs_inr`, `NumberField.HeightOneSpectrum.adicAbv_def`, `NumberField.abs_norm_le_pow`, `ProbabilityTheory.uniformOn` and its instance on finite nonempty types.
- Source locators: the 184 declaration names of the 30 source lines, each found in the file of LSABC26 the line names (19 files); (C1)–(C3), (H), (U), (N) with the constants e⁻⁵, 1, −5, 12, the order of a scalar, and (O), (B) read against `ConvexLogVolume`, `GaussianLogVolume`, `HasOrderGE` and `LocalLogVolumeFamily`.
- Ownership against open work: balanced maps, counting uniformity, Hadamard sizes, row masses and convex log volumes searched on main and at the open heads; the only other texts are the supplier DimensionModulesAndDefinableSubspacesPartII (cited) and the consumer. The pinned Tau Ceti has none of them. No declaration shares a fully qualified name with another roadmap's.
- Policy: the change touches only the package folder; no `set_option`, `lemma`, `#eval`, sorry'd data, pull-request number or machine path in the README or the Lean file; every section has a needs line and a source line.

## Not verifiable

- Elaboration: no Lean was run in this pass; the elaborated signatures supplied with it were compared with the file.
- The Sources bullet's claim that only three names of the Lean file occur in LSABC26 was not rechecked beyond the 19 files cited.
- The suppliers' own proofs (the completion, the realisation, the norm of a filtration) are taken as stated; four of the five suppliers are not on main, so their numbering can still move.
- The Check of 6.3 reports a computation for ℓ = 2, 3, abs(a) ≤ 40; I verified the closed formula max(−ord_ℓ(a), −e), not the run.

## Copyright, licences and scope

Wording. Eighteen passages set beside eight files of LSABC26: the definition, (c) and the first Check of 1.1 (Balanced.lean, head); the Summary's sentences on uniform and independent variables and the definition of 2.2 (Independent.lean, head); the definition of 3.1 (Profile/Basic.lean, head); the actions of 4.1, the definition of convexity in the labels and both Checks of 4.2 (Profile/Frame.lean, head and the description of `frame`); (C1)–(C3) and the Check Δ_ℓ of 6.1, the order of 6.3, (H), (U), (N) of 6.4 and the docstring of `vol_addShift` (LogVolume/Basic.lean); the definition of 7.1 and the route of 7.2 (ProductFormula/Defs.lean); the heading and statement of 8.1 (LogVolume/Realization.lean); the docstrings of `IsEquifibred` and `ConvexLogVolumeFunction`. One sentence shares eight consecutive words (C02); a heading and a five-word idiom are the source's (N02); the others share formulas and standard names only.

Arrangement. LSABC26 has all 30 source lines. Its files against the layers: Layer 1 draws on three files, Layer 3 on two, Layer 5 on six; Profile/Copies.lean is split over 1.3, 2.5, 3.3, 3.4 and 3.5; 2.6 has no counterpart; Layer 7 stands before Layer 8 against the source's reading order. Layers 4, 6, 7, 8 each draw on one file, in an order the needs force (6.1 needs 4.1 and 4.2; 7.1 needs 5.1, 5.3, 6.4; 8.1 needs 6.1). Not a one-to-one run.

Reuse. Seven Checks rework examples of the source's docstrings, each attributed in its source line; none is taken as it stands (reported to the human reviewers).

Source independence: 18 passages compared with 1 source (8 files of LSABC26), one sentence shares eight consecutive words (C02), none other shared; largest share LSABC26, 30 of 30 source lines; contents compared with LSABC26's files and reading order: independent.

Research link: the notions are those of the Gaussian-model step of LSABC26 (Sernau, with Claude; proof credited to Alpöge et al., 2026), an unrefereed Lean development of abc-type statements; 5.4 is the classical product-formula inequality, stated on main in ArithmeticTensorPrices §2.1. Rests on the README's Sources bullet and on LSABC26's file descriptions.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: number theory and probability, mathematics. The headlines 6.2(b), 8.1, 8.3 and the notions convex log volume, coefficient path and family at all primes are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, commit 6b1a33c, 2026, unrefereed, read from its files); no refereed source in the README. Decision 1 names github.com/AndrewVSutherland/alpoge-anon-claude; none of its 816 texts I could search names these notions, so it is not applied. 5.4 is classical. No author match.

## Source issues

- none

## For the human reviewers

- Scope: the sole source LSABC26 (lsernau/abc-lean) calls itself a rewriting of the Alpöge et al. release; decision 1 names that release's repository, not this one. Whether the decision covers this roadmap is yours (README, Sources bullet).
- Scope: a search of the 816 cached texts of the release's repository for "log volume", `ConvexLogVolume`, `IsBalanced`, `PartitionProfile` and `siteVariance` found none; the notions may be there under other names.
- Licence: `IsEquifibred`, `Alphabet.coeffVariance` and the fields of `ConvexLogVolumeFunction` agree with `Discrete.IsBalanced`, `siteVariance` and `Gaussian.ConvexLogVolume` of LSABC26 up to names and universes; `sources.toml` records Apache-2.0 with a NOTICE.
- Licence: seven Checks (1.1, 3.1, 3.3, 4.2 twice, 6.1, 7.1) rework examples of the source's docstrings, attributed in each source line.
- Licence: `sources.toml` classes the raw GitHub URL of LSABC26 as an author's page; the repository owner is a named author.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d00c54011c26ff12d74cc7019805d5a821103796", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModels~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
