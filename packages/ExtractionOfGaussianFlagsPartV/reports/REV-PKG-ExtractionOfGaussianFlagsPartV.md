<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47465#issuecomment-8111502189 -->
Review (claude) of 140b771

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources, none shared beyond a seven-word name of an object; largest share OAI26lib, 26 of 43 locators; contents compared with OAI26lib (its folders Lookup, Dither, Lab and the file Taylor): the four layers are the four subjects and coincide with the folders except that Lookup/Activate is split between 3.11(f) and 3.23 and that 3.12 and 3.13 draw on Lab/Projector, Lab/Parse, Lab/Bits and Lab/Slice; the order of the layers is forced by 3.22 needing 2.9 and 3.23 needing 1.4, Layer 4 being one section with no need in Layers 1–3: independent, reported to the human reviewers as a fact.

**Research link:** The sections are the tools of the proof of the extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5), which the README's Summary says three arithmetic results rest on; 4.24 is the one-step estimate of a Lindeberg replacement, compared with Chatterjee 2006, Theorem 1.1. Rests on the README and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26TSF, OAI26BSD and OAI26lib (unrefereed, read in openai/math), whose Lean files carry the headlines 1.3, 2.7, 3.12 and 4.24. Field: mathematics (combinatorics, probability). No source author matches the pull request's. The lowest rungs are statable in Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every sampled statement agrees with the declaration of the formal library it restates, the statements the package wrote itself (2.5(b), 2.7(d), the Checks, the six Lean theorems and the unit added to RandomMatrices) survive the computations below, `Suggested.lean` elaborates with `sorry` as its only warning, and no theorem in it closes in one tactic. There are two small corrections and one format note, none blocking.

## C01 — The Check "Degenerate families" of 2.7 says the bound is negative, which fails when dim V = 0

A reader who tests the Check at the zero object gets 0 < 0. In the Check of 2.7 (line 219) the constant family T ≡ ⊤ is said to be semistable only at ε ≥ dim V/2, "where the bound of (b) is M(dim V − 2·dim V) − 4B·dim V < 0". At dim V = 0 that expression is 0, and the family T ≡ ⊤ = ⊥ is then semistable at every ε ≥ 0. The next sentence of the same Check treats dim V = 0 correctly, so the intended reading is clear. Write "< 0 when dim V > 0" (or "≤ 0"): at dim V = 2, b = 4 the expression is 20·(−2) − 32 = −72, at dim V = 0 it is 0.

## C02 — The sections of the five HyperfiniteLengthCategories roadmaps are cited on the lines of needs without a section sign

On every line of needs and in every Dependencies list the five roadmaps HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited as `HyperfiniteLengthCategoriesPartIII 2.7`, the name before each id and no sign (the Conventions say so, line 30), while every other roadmap carries `§`. Several of those ids are also ids of this roadmap (2.5, 2.6, 2.7, 2.8, 1.1–1.4), which is the situation in which an unsigned id can be read as this roadmap's own. I tested what is read today: with HyperfiniteLengthCategoriesPartIII placed after this roadmap in a copy of the merge order, the dependency check reports the edge as upward at the lines of needs of 2.6, 2.7, 2.8 and 2.9, so the supplier edge is kept; and the section check reports no cycle, although 2.6 lists `HyperfiniteLengthCategoriesPartIII 2.7` and 2.7 needs 2.6, so the id is not read as this roadmap's. What is lost is the check of the ids themselves: those sections are compared with nothing mechanically. I compared them by hand with the five accepted designs on the board (table below): every cited section exists there under the cited id. When the five roadmaps have folders, write the sign (`HyperfiniteLengthCategoriesPartIII §§2.7, 2.8 and 3.9`) and drop the sentence of the Conventions that describes the bare form.

## N01 — "written with this roadmap" in Scope and ownership is a sentence about how the text came to be

In Scope and ownership (line 628), RandomMatrices §2.7 is called "a section of RandomMatrices written with this roadmap". A reader a year on needs only that RandomMatrices owns §2.7 and that this roadmap compares it at 4.24 and uses it on no route; the same paragraph already says both.

## Supplier additions

The package adds one unit, RandomMatrices §2.7 (replacement for martingale differences of constant conditional variance). RandomMatrices is on main; its Layer 2 ends at `### 2.6`, a heading followed by one statement paragraph that closes with an inline needs clause and a Checks list, and the unit has that form and the next free id (the README of RandomMatrices has no heading 2.7 and no bare `§2.7`; its `V §§2.7–2.8` and `T §2.7.3` follow source keys). The statement is the filed one. It is not stated already: RandomMatrices §2.5 is the replacement for independent coordinates, MartingaleCentralLimitTheorem states convergence theorems and no finite replacement bound, and the pinned Tau Ceti has `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (independent coordinates) only. The unit cites no source and derives its statement from its needs; the derivation is in its route and I checked it step by step (adversarial table, last rows). MartingaleCentralLimitTheorem is on main and does not cite RandomMatrices, so the new need creates no cycle. The unit carries no record line and no gap.

## Supplier citations

Notes. (a) the five HyperfiniteLengthCategories roadmaps are accepted designs on the board, earlier in the merge order, with no folder on main and no open pull request; I read the statements of HyperfiniteLengthCategoriesPartVI §§2.5, 2.6, 2.7, 4.12, 4.13 and 4.14, HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 4.17, HyperfiniteLengthCategoriesPartIV §1.4 and HyperfiniteLengthCategoriesPartII §1.1 against the clauses this README cites, and the other sections by their headings and opening definitions. (b) Statements of ControlledPermutationNetworks §§1.3, 1.4, 5.3, 5.7, 5.8, 6.2, 7.3 and 7.4 read; §§1.1, 2.3, 5.1, 6.1 and 7.2 by heading and opening sentence. (c) ExtractionOfGaussianFlags §1.2 (owe, tail and clause (d) with owe(σ, 0) = abs(σ)/√(2π), tail(σ, 0)² = σ²/2) and §2.7(d), (g) (apart, bad, flag transfers with factor L, residue integrals at two scales) read; ExtractionOfGaussianFlagsPartIV §0.21 clauses (i)–(iii) read. (d) ContinuousRankLatticesAndFiltrationsPartIII §2.2(e) (sorting inequality for rd) read; §§2.1, 3.1 and 3.2 by heading.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §§5.1, 5.3, 5.7, 5.8 | head of the open pull request that adds it | yes | b |
| 1.2 | ControlledPermutationNetworks §§2.3, 6.1, 6.2, 7.2, 7.3 | head of the open pull request that adds it | yes | b |
| 1.3 | ControlledPermutationNetworks §§1.1, 1.3, 1.4, 6.1, 7.4 | head of the open pull request that adds it | yes | b |
| 1.4 | HyperfiniteLengthCategories 2.5, 3.6 | board design of that roadmap (accepted), heading present | yes | a |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | board design of that roadmap (accepted), heading present | yes | a |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 2.5 | HyperfiniteLengthCategories 4.9, 4.10, 4.11 | board design of that roadmap (accepted), heading present | yes | a |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6, 2.7, 4.12, 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7, 2.8, 3.9, 3.12, 4.15, 4.16, 4.17 | board design of that roadmap (accepted), heading present | yes | a |
| 2.7 | HyperfiniteLengthCategories 3.6, 3.8, 4.9, 4.10, 4.11 | board design of that roadmap (accepted), heading present | yes | a |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | board design of that roadmap (accepted), heading present | yes | a |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7, 3.9, 4.17 | board design of that roadmap (accepted), heading present | yes | a |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8, 3.9, 3.12, 3.14 | board design of that roadmap (accepted), heading present | yes | a |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.14 | board design of that roadmap (accepted), heading present | yes | a |
| 2.9 | HyperfiniteLengthCategories 3.6, 3.8, 4.9, 4.10, 4.11 | board design of that roadmap (accepted), heading present | yes | a |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8, 4.12 | board design of that roadmap (accepted), heading present | yes | a |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | board design of that roadmap (accepted), heading present | yes | a |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.14 | board design of that roadmap (accepted), heading present | yes | a |
| 3.10 | HyperfiniteLengthCategories 3.6, 3.8, 4.9, 4.10, 4.11 | board design of that roadmap (accepted), heading present | yes | a |
| 3.10 | HyperfiniteLengthCategoriesPartII 4.12 | board design of that roadmap (accepted), heading present | yes | a |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.2, 1.3, 1.4, 2.7, 3.9, 3.10 | board design of that roadmap (accepted), heading present | yes | a |
| 3.10 | HyperfiniteLengthCategoriesPartVI 2.7, 3.10, 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1, 2.6, 4.12, 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.9, 3.10, 3.11 | board design of that roadmap (accepted), heading present | yes | a |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.6, 2.7, 3.10, 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | head of the open pull request that adds it | yes | c |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1, 3.2 | head of the open pull request that adds it | yes | d |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | board design of that roadmap (accepted), heading present | yes | a |
| 3.12 | HyperfiniteLengthCategoriesPartIII 0.21, 2.7, 2.8 | board design of that roadmap (accepted), heading present | yes | a |
| 3.14 | HyperfiniteLengthCategoriesPartIV 1.4 | board design of that roadmap (accepted), heading present | yes | a |
| 3.14 | HyperfiniteLengthCategoriesPartVI 4.12 | board design of that roadmap (accepted), heading present | yes | a |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 3.15 | HyperfiniteLengthCategoriesPartIV 1.4, 2.7, 3.9 | board design of that roadmap (accepted), heading present | yes | a |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12, 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.17 | board design of that roadmap (accepted), heading present | yes | a |
| 3.16 | HyperfiniteLengthCategoriesPartIV 1.4 | board design of that roadmap (accepted), heading present | yes | a |
| 3.16 | HyperfiniteLengthCategoriesPartVI 4.12 | board design of that roadmap (accepted), heading present | yes | a |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12, 5.14 | board design of that roadmap (accepted), heading present | yes | a |
| 3.18 | HyperfiniteLengthCategoriesPartII 1.1 | board design of that roadmap (accepted), heading present | yes | a |
| 3.19 | HyperfiniteLengthCategoriesPartVI 4.12 | board design of that roadmap (accepted), heading present | yes | a |
| 3.20 | ExtractionOfGaussianFlags §2.7 | head of the open pull request that adds it | yes | c |
| 3.20 | HyperfiniteLengthCategoriesPartII 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 3.21 | HyperfiniteLengthCategoriesPartVI 4.14 | board design of that roadmap (accepted), heading present | yes | a |
| 3.23 | HyperfiniteLengthCategories 3.6, 3.8 | board design of that roadmap (accepted), heading present | yes | a |
| 3.23 | HyperfiniteLengthCategoriesPartVI 4.13 | board design of that roadmap (accepted), heading present | yes | a |
| 4.24 | ExtractionOfGaussianFlags §1.2 | head of the open pull request that adds it | yes | c |
| 4.24 | StandardDistributions §1.10 | main | yes | E abs(X − m)ⁿ = (2v)^(n/2)Γ((n + 1)/2)/√π read; n = 3, v = 1 gives 2√(2/π) |
| RandomMatrices 2.7 | MartingaleCentralLimitTheorem §1.1 | main | yes | the unit the package adds; §1.1 defines a martingale difference array (each term measurable for the next σ-algebra, integrable, conditional mean 0 given the previous one), which is the unit's hypothesis on one row |

Sections 1.2–1.4, 2.6–2.9 and 3.11–3.23 also cite sections of this roadmap; the section check finds no cycle among them. The unit RandomMatrices §2.7 cites RandomMatrices §§0.1 and 2.5 (main, read) and MartingaleCentralLimitTheorem §1.1 (main: martingale difference arrays, `IsMartingaleDiffArray`, read). Compared only and resolved: RandomMatrices §10.1 (main), ContinuousRankLatticesAndFiltrationsPartII §4.5 and ContinuousRankLatticesAndFiltrationsPartIII §3.3 (open heads).

## Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 additive layers, keeping and respecting | one layer on a 3-cycle; (1 2 3) = (1 3)(1 2) with the last factor first; fibres {1, 2}, {3, 4} | f(δ)² = f(2δ) = f(0) = 1, a 3-cycle has order 3; (1 3)∘(1 2): 1→2, 2→3, 3→1; (1 3)(2 4) sends fibre to fibre and moves both | holds; library: `factors` gives 2n, `factors_keeps` 2n, `factors_respects` 4n | none |
| 1.2(b) length hlength(m, n) | n = 3, m = 2; m = 0 | 5·3·5 = 75, 2·75 = 150, 4·3·3·5 = 180; hlength(0, n) = 4n; library `length m n = 4n·((m+1)(m+1+m))` | holds | none |
| 1.3 short menu and `short_menu` | abs(I) = 0; I = {1}, ℱ = {NOT}, m = 1, s = {1} and s = ∅; σ a 3-cycle; CNOT with s = {1}; product order | abs(I) = 0: L = 0, empty product, left side x(σ⁻¹σu) = x(u), right side `Function.extend` with no preimage = x(u). NOT: L = 24, Γ = {1, NOT at one place} works for both s. σ♯x has its 1 at σ(1) = 2, x∘σ at 3. CNOT: 00, 01 agree on {1}, images 00, 11 do not. `(List.ofFn w).prod = w 0 * ⋯`, so the last letter acts first | holds; agrees clause by clause with the library's `small_menu` | none |
| 1.4 Scripts and the scripts theorem | abs(I)ₕ = 0; the library's structure | L = 0, empty word; `Scripts` has the size clause, the same six hypotheses, purity on himage(σ, r) and the read identity; `scripts` has the two cardinality hypotheses | holds | none |
| 2.5(a), (b) profile lemma | r(i, j) = iΔ, η = 0, b = 4; r ≡ 0; b = 1, 2, 3; the route recomputed | step: Δ/2 + Δ/2 ≤ Δ + 0; bound (20 − 16)Δ = 4Δ ≤ 20Δ; r ≡ 0: (b² − 3b)Δ ≤ 0 fails at b = 4 (4Δ > 0) and the step fails (Δ/2 ≤ 0); bounds −2Δ, −2Δ, 0. Route: two steps add to Δ − 2η ≤ [r(b+i+1, 2i+j+2) − r(b+i, 2i+j)] + v(j+1)/2 + v(j+2) − (3/2)v(j) = [...] + w(j+1) − w(j); largest column 2b² + b − 1 < 2m; M(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη | holds; (a) is the library's `cone` hypothesis by hypothesis; (b) follows by the same sums over a field | none |
| 2.6 fill, prof, slab, corner | dim V = 1, m = 2, X the second row; (b) rederived | prof(X, 0) = 0, prof(X, 1) = 1 − 1 = 0, prof(X, 2) = 1; slab(X, 0) = ⊥, slab(X, 1) = V; with rows below i instead: 1 and 0. (b): dim slab(X⊔Y, i) ≤ prof(X⊔Y, i+1) − prof(X, i) and the modular law at X⊔T, Y⊔T | holds; library `cross`, `corner` | none |
| 2.7(a)–(c) | Z = ⊥, ⊤; the identity of (c) | ε ≥ 0; avg dim T ≤ dim V/2 + ε; 2M(dim V/2 + ε) + M·dim V − 2(M(dim V − 4ε) − 4B·dim V) = 8B·dim V + 10Mε | holds; library `Stable.rank` (written with 2·(2ε)), `Stable.cost_bound` | none |
| 2.7(d), `expected_rank_zeroOneMap`, `expected_cost_zeroOneMap` | two axes of k², ε = 0, b = 4 and 16; dim V = 0; b = 0 | m·C(2m, m)/4^m = 2.5074 at m = 20 and 9.3006 at m = 272, against √(m/π) = 2.523 and 9.305; mean ≤ 37.49 ≥ bound 40 − 32 = 8; dim V = 0: 0 ≥ −4mε; the Lean means divide by 2^(2m·m)·abs(Ω)^(2m) > 0 | holds | C01 (wording of the Check) |
| 2.8 leakage through a map | f = id; s = (⊥, ⊥) on dim V = 2 | cost(id, U) = dim V − dim U; (d): 2 ≤ 0 + 0 + 2, and 2 ≤ 0 without the last term | holds; library `cost_bounds`, `leak_send`, `leak_image`, `leak_send_lower` | none |
| 2.9 codecs | a key with c sources; deal(T, T) | c + (2m − c) = 2m; δ = 4(8B·dim V + 10Mε) | holds; library `Codec` (fields many, few, size, upper, lower), `freeze`, `codec` | none |
| 3.10 means | Ω of two samples, dims 1 and 3, a = (⊤, ⊥) | mass 2, dim a = (1/2)/2 = 1/4; mean of ratios 1/2 | definitions determine the normalisation | none |
| 3.11 metric laws and the chain lemma | three lines in a plane; const_c; the chain route | pair 0 + 0 < 1/2; tr² = 1/4 < 1/2 = energy; (tr const_c)² = c² = energy; c(n) − c(0) = d/(1 + d), d/(1 + d)² ≤ 1/4 | holds; library `Ray.chain` has no mildness hypothesis | none |
| 3.12 the wall | two lines; ℓ₃ against (ℓ₁, ℓ₂) | leak(ℓ₁, ℓ₂) = 1/2 with equal dims 1/2; (x ⊔ b) ⊓ a = ℓ₁ ≠ ⊥ = x ⊓ a | holds; ExtractionOfGaussianFlagsPartIV §0.21(ii), (iii) give lattice, order criterion, modularity | none |
| 3.15 steps and literal bits | integer x in [−r, r]; r = 1, x = 0; non-integer c | Σ h = (x + r)/2 − (r − x)/2 = x; 1/2 − 1/2 = 0; energy of a step ray 1/4; flip(h_i)(c) = 1/2, h_(1−i)(c) = −1/2 | holds; library `pair`, `over`, `spin_pair`, `spin_flip`, `Opp.bits`, `spin_iff`, `beam_bits`, `split_of_bits` | none |
| 3.16 Horn and waves | const_1, const_2, const_3; the zero wave | i ≤ 1, j ≤ 2 give i + j ≤ 3; at i = 1, j = 2: ⊤ ⊓ ⊤ ≰ ⊥ | holds; library `horn`, `Horn.high`, `Wave.add_iff`, `Wave.bend` | none |
| 3.17 pullbacks | g = (1 2), h = (2 3) on {1, 2, 3} | gh(1) = g(1) = 2, pull(pull(X, g), h)(1) = X(g(h(1))) = X(2); other order X(3) | holds | none |
| 3.19 glasses | the identity glass; dim show(⊥) | leak(⊤, ⊥) = 1 gives dim show ⊤ − dim show ⊥ =ₐ 1 with dim show ⊤ ≤ 1 | holds; library `Glass`, `parse`, `cable` with budget 1, `pair`, `emit`, `zbox` | none |
| 3.22 projectors | b = 4; complements; a = b = ⊤ | δ = 4(8B·dim V + 10M·ε·dim V/2) = (32B + 20Mε)·dim V; B/M = 1/5 ≤ 1/4; Half(⊤, ⊤, ε) at z = ⊤: 2 ≤ 1 + ε | holds; library `Half`, `Half.stable`, `Packed`, `Follows` | none |
| 3.23 keyed families | s = ∅; the library's `Keyed` | three clauses reads, key, perm as in the README; `Ray.word` needs n p-moderate only | holds | none |
| 3.18 Check, the Horn clause | the cable linking ℓ₁ to ℓ₁ and ℓ₂ | only (⊤, ⊥) are complementary among linked cuts, so Go is carried; Horn(0, bit ℓ₁, bit ℓ₂) fails at i = 0, j = 1 | Check true | none |
| 3.20(c) | three lines, c = ⊤ and c = ⊥ | join ⊤, bad 0; join ℓ₂, bad 2 − 1 = 1; bad ≤ 2 + 2 + 1 times dim V | holds | none |
| 4.24(a), `hingeSq_expansion` | s ∈ {0.05, 0.3, 1, 2.5, 40}, x ∈ {−30, …, 30}, y ∈ {−50, …, 60} (280 cases); s = 1, x = 10, y = 0.1 | worst left/right ratio 0.9933; remainder = ∫₀^y (y − u)·2(Φ((x+u)/s) − Φ(x/s)) du, at most min(1, abs(y)/(s√(2π)))·y²; with the weight reversed the left side is 0.0100 > 0.002 | holds | none |
| 4.24(b), `hingeSq_heat` | (s, t) = (1, 0.5), (0.6, 0.8), (0, 1.3), (2, 0), (−1, 0.7), u = −√(s² + t²), x ∈ {−1, 0.2, 1.5} | largest difference 1.1·10⁻¹² (quadrature against (s² + x²)Φ(x/s) + s·x·ϕ(x/s)); φ_1(0.3) = 0.787940 | holds for all signs of s, t, u | none |
| 4.24(c), `hingeSq_heat_step` | s ∈ {0.05, 0.5, 1, 3}, t ∈ {−5, …, 2.5}, x ∈ {−10, …, 10} | worst ratio 0.0160; c₃ = 3.191538 = 4√(2/π); x = 0: (u² − s²)/2 − t²/2 = 0 | holds | none |
| RandomMatrices §2.7 (unit) | Taylor remainder; telescoping; n = 1 Gaussian; φ = x²; Rademacher with cos | ∫₀¹(1 − t)·min(2α, κt·abs(y))·y² dt = min(αy², κ·abs(y)³/6); E hⱼ(Sⱼ) − E hⱼ₋₁(Sⱼ₋₁) = E[hⱼ(Sⱼ₋₁ + ξⱼ) − hⱼ(Sⱼ₋₁ + σⱼZⱼ)]; abs(cos 1 − e^(−1/2)) = 0.06623 ≤ 0.43263 | holds | none |
| 4.24 Comparison with Cha06 Theorem 1.1 | the theorem at its locator | bound Σ(AᵢL₁ + BᵢL₂/2) + n·L₃·M₃/6 with M₃ a bound on maxᵢ(E abs(Xᵢ)³ + E abs(Yᵢ)³); Aᵢ = Bᵢ = 0 for a row as in the unit | comparison as written | none |
| Conventions, Words | NOT of bit 1, CNOT of bit 2 by bit 1 | gh(00) = g(00) = 10; hg(00) = h(10) = 11 | holds | none |

Library declarations opened at the pin: `Finset.prod_range_div` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean, whose additive form is `Finset.sum_range_sub`), `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean), `Module.finrank_pi_fintype` (Mathlib/LinearAlgebra/Dimension/Constructions.lean), `Submodule.pi` (Mathlib/LinearAlgebra/Pi.lean), `discrim_le_zero` (Mathlib/Algebra/QuadraticDiscriminant.lean), `sup_inf_assoc_of_le` (Mathlib/Order/ModularLattice.lean), `Function.extend` (Mathlib/Logic/Function/Basic.lean), `ProbabilityTheory.gaussianPDFReal_def`, `gaussianReal_map_const_mul`, `gaussianReal_conv_gaussianReal`, `integral_id_gaussianReal`, `variance_id_gaussianReal` (Mathlib/Probability/Distributions/Gaussian/Real.lean), `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (TauCeti/Probability/Distributions/Gaussian/Moments.lean: the integral of abs(x)³ against the centred Gaussian of variance v is 2v√(2v/π)), `TauCeti.RankDegree.Semistable` (TauCeti/Order/HarderNarasimhan/Basic.lean: slope a c ≤ slope a b for a < c ≤ b), `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (TauCeti/Probability/Moments/Lindeberg.lean). All exist under the cited names and files.

## Duplication and ownership

Nothing the package states is in Mathlib or Tau Ceti at the pins: the pinned Tau Ceti has the replacement for independent coordinates and the moments of the Gaussian, both cited; it has no squared-hinge expansion, no rank bound for 0/1 maps, no menu theorem. ControlledPermutationNetworks §7.4 states the fixed sequence on D ∪ I and, in its Downstream consumers and Scope, hands the padded, relabelled and internal forms to this roadmap; 1.2(a) is cited to its §7.2 and not restated. ExtractionOfGaussianFlagsPartIV §0.21 owns the quotient by an isotone valuation and says this roadmap cites it; 3.12(a) is stated as its case. ExtractionOfGaussianFlags §1.2 owns owe and tail (its Lean names are `gaussOwe`, `gaussTail`); this file's `owe` and `hingeSq` are the definitions `Suggested.lean` needs to state 4.24, since it cannot import a roadmap's module, and no fully qualified name coincides. ExtractionOfGaussianFlagsPartVI lists in its Scope the sections of this roadmap it takes (1.4, 2.5, 2.9, 3.10–3.23, 4.24), all of which exist here. No open pull request changes this roadmap, drops an id it cites, or adds RandomMatrices §2.7.

Overlap check: read ExtractionOfGaussianFlagsPartVI, SamplingFromExpandingNetsPartII, ExtractionOfGaussianFlagsPartIV, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlags; nothing shared (the words ray, wave and room of SamplingFromExpandingNetsPartII name other objects, as the Conventions say; the quotient of 3.12 is owned by ExtractionOfGaussianFlagsPartIV §0.21 and cited).

## Dependency and section checks

    depcheck: 169 roadmaps, 960 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks; ContinuousRankLatticesAndFiltrationsPartIII; ExtractionOfGaussianFlagsPartIV; ExtractionOfGaussianFlags
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line. Every supplier is on main (StandardDistributions, RandomMatrices, MartingaleCentralLimitTheorem) or earlier in the merge order.

## Headline theorems and padding

Headlines of the Summary: the short menu (1.3), stated as `short_menu`; the rank and cost of a random 0/1 map (2.7), stated over a division ring as `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap`, its form at a scale named in the module docstring as not statable; the wall (3.12(a)), named there as not statable; the one-step Gaussian expansions (4.24), stated as `hingeSq_expansion`, `hingeSq_heat`, `hingeSq_heat_step`. The docstring's reason holds at the pins: neither library has internal types, scales, residue fields at a scale, length categories or flags, and the five roadmaps that define them have no Lean file. One-tactic probe on all six theorems (`rfl`, `simp`, `infer_instance`, `simp` with the eight definitions unfolded, `norm_num`, `positivity`): none closes. The eight definitions have real bodies; no `set_option`, no sorry'd data, no `example`. Elaboration: six warnings, all `declaration uses 'sorry'`, no other message. The elaborated types of the 14 declarations were compared with the README statements; no binder is lost (there is no `variable` block).

## Copyright, licences and scope

Passages compared: the paraphrases of OAI26TSF §13.2.2 with Definition 13.10, §13.2.6 with Definition 13.14 (OAI26TSF line 18321: seven consecutive words shared, "legal famil… of pairwise orthogonal idempotents", the name of the object), §13.2.7 (line 18537, 18560) and §13.2.9 (line 18993); of OAI26BSD Definition 4.46 and Lemma 4.47 (line 8563–8575: "description length at most L", five words); of Cha06 Theorem 1.1 (line 56–67); and, against OAI26lib, the definitions of semistability, cost, codec, Scripts and keyed families and the route of 2.5. The library's files carry almost no prose (one-line docstrings); the README's sentences are its own. The route of 2.5 uses the same auxiliary quantities as the library's proof of `cone`, which is the idea of the proof and was filed so.

Source independence: 12 passages compared with 4 sources, none shared beyond a seven-word name of an object; largest share OAI26lib, 26 of 43 locators; contents compared with OAI26lib (its folders Lookup, Dither, Lab and the file Taylor): the four layers are the four subjects and coincide with the folders except that Lookup/Activate is split between 3.11(f) and 3.23 and that 3.12 and 3.13 draw on Lab/Projector, Lab/Parse, Lab/Bits and Lab/Slice; the order of the layers is forced by 3.22 needing 2.9 and 3.23 needing 1.4, Layer 4 being one section with no need in Layers 1–3: independent, reported to the human reviewers as a fact.

Research link: The sections are the tools of the proof of the extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5), which the README's Summary says three arithmetic results rest on; 4.24 is the one-step estimate of a Lindeberg replacement, compared with Chatterjee 2006, Theorem 1.1. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26TSF, OAI26BSD and OAI26lib (unrefereed, read in openai/math), whose Lean files carry the headlines 1.3, 2.7, 3.12 and 4.24. Field: mathematics (combinatorics, probability). No source author matches the pull request's. The lowest rungs are statable in Mathlib.

## Verified sound

- Sources sample: the 15 sampled targets (1.1, 1.4, 2.5, 2.6, 2.7, 2.8, 2.9, 3.10, 3.11, 3.15, 3.16, 3.17, 3.19, 3.22, 3.23) were compared with the files of OAI26lib they name, read as text at the cited commit: every declaration named in their locators exists in the named file, and the statements of `factors`, `factors_keeps`, `factors_respects`, `lookup`, `small_menu`, `Scripts`, `scripts`, `echo_off`, `echo_at`, `echo_word`, `Tilt`, `cone`, `through`, `line`, `cross`, `corner`, `Stable`, `Stable.rank`, `Stable.cost_bound`, `cost`, `send`, `cost_bounds`, `leak_send`, `leak_image`, `leak_send_lower`, `stable_deal`, `freeze`, `Codec`, `codec`, `Ray.chain`, `Keyed`, `Ray.word`, `Reel`, `mark`, `spin`, `spin_pair`, `Horn`, `Wave`, `Glass`, `Half`, `Packed`, `Projector`, `Follows` agree with the README. No `sorry`, `axiom` or `native_decide` in the 41 files of Lookup, Dither, Lab and Taylor. The author flagged no locator as unverified.
- Manuscript locators: OAI26TSF Theorem 13.5 on printed p. 350, §13.2.2 and Definition 13.10 on p. 354, §13.2.6 on p. 365, Definition 13.14 on p. 367, §13.2.7 on p. 371, §13.2.9 on p. 379; OAI26BSD Definition 4.46 and Lemma 4.47 on p. 173; Cha06 Theorem 1.1. All read from the running heads; all correct. The manifest records all four cited works.
- All 24 sections have a line of needs; every input of a route that I traced (all sections of Layers 1, 2 and 4, and 3.10–3.17) is a cited section, a pinned declaration or an earlier section. The one Check that uses a section outside its section's needs (3.13, opposed constants) says so.
- Backticked names of this roadmap in the README: the 14 declarations of `Suggested.lean`, each declared. No machine path, pull-request number or round label in the README, the Lean file, the manifest or the unit. `metadata.toml` has `core = true` for a roadmap in combinatorics and probability.
- Downstream use: the short menu on a read set (ExtractionOfGaussianFlagsPartVI's compiled menu), 7 clauses: finite I, U and menu ℱ → Mathlib `Fintype`, `Finset`, `Equiv.Perm`; the two size hypotheses → 1.3; copy along an injection → ControlledPermutationNetworks §1.3 (`Function.extend` in Lean); descent → ControlledPermutationNetworks §1.4 (`DescendsTo`); relabelling σ♯ → ControlledPermutationNetworks §1.3; letters within σ(r) → 1.3; the read identity → 1.3; internal form → 1.4 with HyperfiniteLengthCategoriesPartVI 4.13.
- Downstream use: a projector on a packed tray (ExtractionOfGaussianFlagsPartVI's sampling and transport), 6 clauses: tilt → 2.5; semistability of the two deals → 2.9(a) through 3.22(c); expected cost → 2.7(c); codec → 2.9(c); glass and its cable → 3.19, 3.18; walls and rd → 3.12 with ExtractionOfGaussianFlagsPartIV §0.21.
- Downstream use: the replacement step for the squared hinge (ExtractionOfGaussianFlagsPartVI), 4 clauses: owe and tail → ExtractionOfGaussianFlags §1.2; second-order expansion → 4.24(a); heat identity → 4.24(b), Mathlib `ProbabilityTheory.gaussianReal_conv_gaussianReal`; heat step with c₃ → 4.24(c), Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal`. The statement written for this check is the package's own `hingeSq_heat_step`, which elaborates with the binders `0 < s` and `t ^ 2 + s ^ 2 = u ^ 2` and nothing the README omits.
- Filed text: 25 sections compared, with the preamble, "Why it matters" and "Known sources" of board issue 42167; departures: none. The family's short references are followed to the ids the board gave those texts (the filed "Part IV §12" is ExtractionOfGaussianFlagsPartIV §0.21, "HLC Part III §8" for values in a group is HyperfiniteLengthCategoriesPartIII 0.21, "CPN §§4, 5, 7, 8" are ControlledPermutationNetworks §§5.1–7.4). The filed addition "to RandomMatrices §2.5" is the unit §2.7 at the end of the same layer, with the filed statement and route; the filed need MartingaleCentralLimitTheorem §1.1 of §24 is the unit's need. The filed citation "HLC Part VI §13(a)" for d(X + Z, Y + Z) ≤ d(X, Y) is given as HyperfiniteLengthCategoriesPartVI §2.6(c), which states it. Beyond the filed text: 2.5(b), 2.7(d), 1.4(c) as a clause, prof(X, 0) = 0 in 2.6(a), the Checks, the Lean file, the comparison with Cha06; all checked above.

## Not verifiable

- The sections of the five HyperfiniteLengthCategories roadmaps are read from accepted designs on the board, not from packaged or merged texts; their ids can still change before those roadmaps have folders.
- OAI26lib was read as text; nothing of it was built, so "proved in the collection's Lean development" rests on the absence of `sorry` and `axiom` in the files read and on the filed status.
- The sections 3.12–3.14, 3.18, 3.20 and 3.21 were not in the sample: their statements were compared with the filed text and their Checks computed, and their library files were opened for the declarations named, not statement by statement.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and the two manuscripts are Apache-2.0 in openai/math with the copyright placeholder unfilled; `short_menu` has the shape of that library's `small_menu` (Lookup/Local.lean) with other names and binders, and 4.24 that of Taylor.lean.
- Arrangement: Layers 1–4 coincide with the library's folders Lookup, Dither, Lab and the file Taylor, except Lookup/Activate (3.11(f), 3.23); the filed text fixes these layers.
- Not refereed: every headline rests on the machine-written collection; in scope by the maintainers' decision 1 only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "140b77191845cf807686d7bcd216b85cc7ba8db0", "job": "REV-PKG-ExtractionOfGaussianFlagsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
