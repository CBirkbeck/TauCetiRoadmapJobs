<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46671#issuecomment-8100445268 -->
Red team round 1 pass a (claude) of f074876

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (3 of OAI26TSF at §13.2.2–13.2.4, 6 docstrings and statements of OAI26lib), none shared; largest share OAI26lib, 17 of the 22 section-level locators; contents compared with OAI26lib's file list: each section corresponds to one to five files in import order, as the filed sections do, and the order is forced by the needs (1.2 ← 1.1; 1.4 ← 1.3; 1.6 ← 1.3, 1.5; 1.7 ← 1.2, 1.6; 1.8 ← 1.7; 2.10 ← 2.9; 2.12 ← 2.10, 2.11; 2.13 ← 2.12; 2.15 ← 2.13; 2.17 ← all); OAI26TSF's three subsections against 17 sections: independent.

**Research link:** The charge and raw cube theorems are the first steps of the formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), used there toward finiteness of Tate–Shafarevich groups; the power law is a Poincaré-type inequality along lazy walks for CN targets. Rests on the README's Summary and OAI26TSF §13.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection (OAI26lib `power_law`, `charge`, `raw`, `empirical`; OAI26TSF, unrefereed, read from openai/math), which meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics (metric geometry, nonstandard analysis). The cited authors (OpenAI) do not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and two format notes, none blocking. Every statement, route and Check of 1.1–2.17 and of the supplier addition was recomputed (table below); every supplier section cited was opened where it now stands; the headline statements were compared with the formal library's declarations.

## Small corrections

## C01 — The README lists CATZeroSpaces §1.4 among the sections "used above", but no route applies it, and its hypotheses would not cover the use

A reader of 1.3 is told twice that the section is used (the *Needs:* line of 1.3, line 107, and the Scope list "Stated by other roadmaps and used above", line 504) and once that it is not (the supplier contract, line 558: "the route of 1.3 proves those forms directly by the same argument"). The contract is the accurate one. The added section is about a function on a finite set with values in an ordered field and finite averages; 1.3(c)–(d) are about residue averages avg_i over a testable internal type, of the R_G-valued, non-internal function i ↦ e(X_i, X_(g i)), so the finite statement neither applies nor transfers as it stands. I checked that the route of 1.3(c) is complete without it: averaging quadGap(X_i, X_(g i), X_(gh i), X_(h i)) ≥ 0 and reindexing along g and h gives sides E(g), E(h), E(g), E(h) and both diagonals E(gh) (the second is E(hg⁻¹) = E(gh⁻¹) = E(gh)). The filed text (§3, board issue 42165) does put the addition on its Needs line, so the line may stay; the smallest change is in the Scope section: move the bullet on CATZeroSpaces §1.4 from "used above" to the paragraph "Compared only", or add to it "(the finite form of 1.3(c)–(d); the routes prove the residue-average forms directly)".

## C02 — Clauses (iv) and (v) of the added CATZeroSpaces section restate the section that the open pull request of ArithmeticTensorProductFormulaPartV adds to the same layer

That pull request (earlier in the merge order) adds to CATZeroSpaces Layer 1 a section "The averaged quadrilateral inequality": for a finite abelian group and a symmetric real function with the quadrilateral inequality, E(a + b) + E(b − a) ≤ 2E(a) + 2E(b), its exponent-2 form, and the case D = d(ψx, ψy)² for a map into a CAT(0) pseudometric space, with the declaration `averaged_quadrilateral_inequality`. Clause (iv) of this package's unit (`additions/catzero-averaged-quadrilateral-commuting-permutations.md`) states the same inequality (over K), and clause (v) the same CAT(0) remark. Once both are on main the layer states the translation inequality twice. Clause (ii) is the general statement and is new; nothing here is false. Likewise the sentence of 1.3's Comparison (line 116) that ArithmeticTensorProductFormulaPartV §4.1(a) uses "clause (iv) of that section" does not match that roadmap's text, which cites its own added section. Smallest change, when this unit is applied after the other: replace the body of (iv) by one sentence saying that the translation section of the layer is the case of (ii) for the translations of a finite abelian group with K = ℝ, and in line 116 cite that section instead of clause (iv).

## C03 — No *Needs:* line names HyperfiniteLengthCategoriesPartIV, and only 2.16 names HyperfiniteLengthCategoriesPartIII, although every statement is about flags of an object of a length category

Flags, "within [0, 1]", const_a, + and scale (HyperfiniteLengthCategoriesPartIV §§1.2–1.4) and objects with dim (HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9) occur in the statements of 1.2–1.8 and 2.10–2.17; the README cites them only in the Conventions (line 22), the Scope list (lines 497–498) and the supplier contracts (lines 528–534). Neither the *Needs:* lines nor the two `### Dependencies` paragraphs carry them, so the section-level record of what each target rests on omits two suppliers; the order is unaffected today only because SamplingFromExpandingNets, which every section names, itself needs both. Add "HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 and HyperfiniteLengthCategoriesPartIV §§1.2–1.4" to the Dependencies entry of the first section of each layer that uses flags (1.2 and 2.10), and name the two roadmaps in the closing clause of those *Needs:* lines.

## Format notes

## N01 — Two packages and one open pull request give a new CATZeroSpaces section the id 1.4

The open pull request of ArithmeticTensorProductFormulaPartV and this package each add a §1.4 to CATZeroSpaces Layer 1 (and the design of HyperfiniteLengthCategoriesPartVI plans a further section at the end of the same layer): the second to merge renumbers its addition and its citations. Here those are the four citations "CATZeroSpaces §1.4" (lines 116, 246, 504, 558, the first with the clause "(iii)"), the docstrings "1.4" and "1.4(iii)" of the two added declarations, and `additions.json`. The *Needs:* line of 1.3 names the section by its layer and subject instead of its id; it would then take the id too.

## N02 — Some *Needs:* lines and Dependencies entries omit what the section's statement or route uses, all reachable through sections they do list

2.15 uses the deck, Time, Lengths, left, right and past of 2.11 (listed: 2.10, 2.12, 2.13); 2.12 and 2.14 use pad of 2.9; 1.5, 1.6 and 1.7 use iterCap (ExtractionOfGaussianFlags, Conventions) without naming that roadmap; the sections of Layer 2 that invoke (S1) or (S3) (2.11–2.15, 2.17) do not list HyperfiniteLengthCategoriesPartII §§2.6 and 5.14, on which those facts rest; and the Dependencies entry of 2.11 lists ExtractionOfGaussianFlags §2.5, which neither its statement nor its route uses (the run theorem starts from a charge).

## The adversarial pass

Notation: c_a = const_a; values for dim V = 1 unless said.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Γ | (x, y, y, x); (x, y, x, y); c_0, c_1 | D + 0 + D + 0 − D − D = 0; 4D − 0 − 0 = 4D; 4 | as stated | none |
| Conventions, sizes | cols·chunks vs ℓ; h; off(rounds) | β^100·2^60·β^1000 = 2^60·β^1100; 2^60·β^1600; β³ + 2β^53 ≤ β^100 | as stated | none |
| Conventions, ren | 3 columns, cycle 0↦1↦2↦0, single 1 in column 0 | ren(p)x has it in column 1 = p(0); other reading gives column 2 | as stated | none |
| 1.1(b) cardinalities | Gen; Seeds_ℓ(Gen); Vertex | 2·cols!·2·cols·chunks·2^height ≤ 2^(2+cols²+cols+2·height) ≤ 2^(3·height); (2^(3·height))^ℓ·2^ℓ; 2^(cols·chunks·height) | as stated | none |
| 1.1(c) room | h, s; n = 2^20·ℓ | 2^40·s ≤ 2^40·4·height·ℓ = 2^42·β^1600 ≤ 2^60·β^1600 = h; at 2^20·ℓ: s > 2^20·β^1600, 2^40·s > h | holds; Check holds | none |
| 1.1 Check (air) | card 2^(Slack_1) | ≤ Cloud_1 below horizon (testable); Slack_1 above every β^k (no air) | as stated | none |
| 1.2 | J = {a, b, c}, K = [4], f = 1_b | avg_J = 1/3, avg_K = 1/4; 1/3 ≤ 1/2, 1/3 > 1/4; t = min(s, ⌊log₂ 3⌋ + 1) = 2 gives 3 ≤ 4 ≤ 6 | holds; factor 2 needed | none |
| 1.3(a) third, fourth | a = d(x, y) ≤ 1, a − b ≤ ε | a² − b² = 2a(a − b) − (a − b)² ≤ 2ε; then CN | holds | none |
| 1.3(b) | two points, swap, exact midpoints | variance(X) = (0+1+1+0)/4 = 1/2; E = 1; variance(Y) = 0 = 1/2 − 1/2; general: variance(Y) ≤ variance(X) − 2(E/4 − 2ε) | equality; holds | none |
| 1.3(c) | I = {0, 1, 2}, X = (c_0, c_1, c_2), g = (0 1), h = (1 2) | E(g) = E(h) = 2/3; gh: 0↦1↦2↦0, E = (1+1+4)/3 = 2 > 4/3; 2 ≤ 8/3 | third claim needs commutation; second holds | none |
| 1.3(c) third claim, route | commuting g, h = h⁻¹ | sides E(g), E(h), E(g), E(h); diagonals E(gh), E(hg⁻¹) = E(gh) | 2E(gh) ≤ 2E(g) + 2E(h) | none |
| 1.3(d), (e) | J = ∅; γ(πj) = g∘γ(j) | both sides 0; E(g) ≤ 2E(γ(πj)) + 2E(γ(j)), averaged: 4·avg | holds | none |
| 1.3(f) | dim V = 4, x = z = c_0, y = c_1, w = c_(1−t) | ε = 2t; e(x, y) − e(z, w) = 8t − 4t² > 4t for t < 1; ≤ 10t | (a) fails at dim 4, (f) holds | none |
| 1.4(a) | A = ren p, B = cflip(i, u) | 2E(AB) + 2E(A⁻¹) ≤ 6E(A) + 4E(B) | holds | none |
| 1.4(b), (c) | S = ∅; one bit; R = ∅ or U = ∅ | 0 ≤ res(0)·b = 0; variance = e/2 = (0 + e)/2; one tape, all energies 0 | hold | none |
| 1.4(d) | cflip as product over pieces | Σ_j E(pflip_j) ≤ 4·res(chunks)·avg_j avg_u′ | holds | none |
| 1.5(a) | J = Bit, n = 1, f = [x_0 = j] | 1 vs 1/2; f(cap(x, 0), j) = [j₀ = j] | hypothesis needed | none |
| 1.5(b) | Y_t(i) = Z_t(m_t i) | Y_t(m_t i) = Z_t(m_t m_t i) = Y_t(i); Y_0(i) = X(m_0 i); step as stated | holds | none |
| 1.5(c) | I = {0, 1, 2}, (0 1) then (1 2), both coins true | rw(2) = (0 1)∘(1 2): 2↦1↦0; left walk: 2↦2↦1 | right composition | none |
| 1.6(a)–(d) | identity seeds; general step | Y = X, errors 0; (b) from 1.3(b) and 1.5(a); (c) f(t+1, j) ≤ (f(t, j) + f(t, g(x_t)j))/2 + 2ε; (d) 4·variance + 6·(edge + res(n)·2ε) | hold | none |
| 1.6(e), 1.7(a), 2.10(c) | general dim V | errors (1 + dim V)ε, 2(1 + dim V)ε; with ε = W/(5000(1 + dim V)N): 84W/10000 and 12W/10000 | same bounds as dim 1 | none |
| 1.7 | u(t) = N + 20·res(min(t, n)), ε = W/(10000N); n = 1; u ≡ N | step: N·E/5 + W/50 − N·E/2 + 84W/10000 ≤ W; 21N·T(n) ≤ 2NW; 8/21 + 6/50 + 12/10000 = 0.502152 < 1; n = 1: 21·T(1) ≤ 2W; constant weight: 4.1228W | contradiction as claimed | none |
| 1.8(a) | equal energies a, b, c | a/2 + b/4 + c/4; 4A_ren ≤ 8p; res(cols)·4p; 48p + 64·res(chunks)·p ≤ 200·res(chunks)·p | holds | none |
| 1.8(b) | p = 100r/res(cols)^10; walk cols^10 | 800r/cols^10 ≤ r/cols⁸; 400r/cols⁹; 20000·2^60·r ≤ 2^80·r; shorter walk: 400r/cols⁸ > r/cols⁸ | holds | none |
| 2.9(a)–(c) | 4 columns, S = {0}, T = {1}, p = (0 1); σ_T = 1; S = Col, ∅ | (x_0, y_1, y_2, y_3) ↦ (y_1, x_0, y_2, y_3) with q = p; non-slot σ_T gives y_0; pad_Col = x | holds; slot condition needed | none |
| 2.10 midpoint bound | x = z = c_0, y = w = c_1; x = y = c_0, z = w = c_1 | 0 vs 1 − 4/4 = 0; 0 vs 0 − 0 = 0; quadGap(x, y, w, z) = 2e(x, y) + 2e(w, z) − quadGap(x, y, z, w) | sharp | none |
| 2.10 soft comparison | x = z = c_0, y = c_1, w = c_(1+s), t = 1/s | 2s + s² ≤ 3s + 2s² + s³; each term alone fails | holds | none |
| 2.10(a), (b) | Δ = T ∖ p(S) | δ + 4·res|Δ|·2^80·r, doubled: 2δ + 8·res|Δ|·2^80·r; 0 or E_X(align f(c)) ≤ δ | holds | none |
| 2.11 | blocks; w_t = (0, 0); blank_S | 2·short columns per round, 2β^53 in all; step is mid(Y, Y); blank_(S∪L) = blank_S for L off the deck | holds | none |
| 2.12 | res(rounds)·4φ | 4r/res(β)^950 ≤ r/res(β)^800; (b) 2δ + δ; (c) δ + δ; (d) 2δ + 8·res|T∖S|·2^80·r + δ | holds | none |
| 2.13 | road(rounds); (b) through Y_t(C); (c) | bulk; 2·(3δ + 8·res|Δ|·2^80·r)·2 = 12δ + 32·res|Δ|·2^80·r; 4r/β^46 + 16r/β^1000 ≤ r/β^45 | holds | none |
| 2.14 | (c), (d); T = S | 2·(4/100 + 6/1000) = 0.092, + 0.02 → 0.112 < 1; (0.01 − 0.0006)/24 = 0.000391 ≥ 10⁻⁵; T = S gives 0 | holds; i ∉ T needed | none |
| 2.15 | {1, 2, 3}, A = {1}, L = {2}; (b); (c); Y = c_1 at {u} only | transposition (1 2); 2r/cols² + 6r/cols⁴ ≤ r/cols; (β³ + 1)²·r/β^45 + 6r/β^100 ≤ r/β^38; difference 1 > r/cols | holds; run needed in (b) | none |
| 2.16(c) and `exists_sample_abs_sub_tsum_le` | b = 10; I empty; P uniform on {0, 1}, x ≡ 1; Hoeffding with a union bound | 2nε² ≥ 5000 > log 2 + 10; log 0 = 0 ≤ b and the support is nonempty; one-sided −1/2 ≤ 1/b but 1/2 > 1/b; 2e^b·e^(−b⁴/2) < 1 | true as typed; both signs needed | none |
| 2.16(a), (b) | b = max(10, c, log|I|ₕ, 1/val η), K = [⌈b⁸⌉] | 1/b ≤ val η; e(Y_i, Y_i′) = res|K|ₕ·avg_k; dim W = res|K|ₕ ≥ 1 | holds | none |
| 2.17 Rect and shapes | ({u, v}, {v}, ∅, {u}); ({u}, {v}, {u}, {v}); all eight membership patterns | second alternative at u, first at v; fails at u; a = S∪A, b = T∪A, c = T∪B, d = S∪B with S = a∩d, T = b∖(a∖d), A = a∖d, B = d∖a, and (S, T, A, B) a shape | as stated | none |
| 2.17(b) | constants; orthonormal model | r/10⁵ − δ ≥ r/10⁶; 13δ + 2^85·res|S|·r ≤ 2^100·r·(res|S| + 1); 3δ, 4δ, r/β^38 + 6δ ≤ μ; gaps 4 − 4 = 0 and 8 | holds | none |
| Addition (ii) | points x, gx, ghx, hx; unit square with the two flips | diagonals E(gh), E(hg⁻¹) = E(gh⁻¹); sides E(g), E(h), E(g), E(h); 2 + 2 ≤ 2 + 2 | holds, equality on the square | none |
| Addition (iii), Checks | three points of ℝ; D ≡ 1, k = 0 | 2 > 4/3 without commutation; E(1) = 1 > 0 | hypotheses needed | none |
| Addition, Lean | list form, `l ≠ [] ∨ ∀ x, D x x = 0`; S empty excluded | product of pairwise commuting involutions is an involution commuting with each factor; induction as in the route | agrees with (ii), (iii) | none |

`#check` was not run by me (no Lean in this pass); the elaborated type recorded for `exists_sample_abs_sub_tsum_le` was compared with 2.16(c) binder by binder: `[Fintype I]`, `P : PMF J`, `P.support.Finite`, `10 ≤ b`, the bound on the support, `Real.log ↑(Fintype.card I) ≤ b`, `b ^ 8 ≤ ↑n`, conclusion a supported `Fin n → J` with every empirical mean within `1 / b`. The file has no section variable, so no binder can be lost.

## Headline theorems and padding

Headlines (README Summary): the power law 1.7, the charge theorem 1.8(b), the raw cube theorem 2.17(c), two-sided sampling 2.16(a)/(c). The first three and 2.16(a) need scales, residue fields, length categories, flags, nets, ports, stacks and the gossip property, none of which is in the pinned Mathlib or Tau Ceti (a search of the pinned Tau Ceti for hyperreal scales, hyperfinite types and length categories finds no file; the suppliers that plan them are designs or open pull requests); the module docstring names each with its carriers. 2.16(c) is statable and stated. Nothing is padding: the one declaration is a concentration bound with a union bound, not a one-lemma consequence of the library. No sorry'd data, no `set_option`, `theorem` throughout.

## Supplier citations

Suppliers were read where they now stand: SamplingFromExpandingNets and ExtractionOfGaussianFlagsPartII at the heads of their open pull requests, ApproximateNashEquilibria and CATZeroSpaces on main (with the added unit), the others in their designs on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §1.1 | yes | yes | clocks, q = 2^L |
| 1.1 | SamplingFromExpandingNets §1.2 | yes | yes | (b) decks of length n over J |
| 1.1 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes | yes | testable types |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (d) moderate; (e) testable iff the cardinality is ≼_H 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) small at G implies small at G′ ≥ G |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | (a) log 2 ≤ 1; (c) Q_K and QS_K; (d) Slack_0 = Q_K, gaps, Cloud_1 below the horizon |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (e) bits, packets, tapes |
| 1.2 | SamplingFromExpandingNets §1.1 | yes | yes | d = res q |
| 1.2 | SamplingFromExpandingNets §1.6 | yes | yes | (c) Port with seed type of cardinality exactly 2^s; the padding of the route supplies it |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | (b) laws of ≤ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) internal lifts on testable types |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b), (d) sums and averages |
| 1.3 | SamplingFromExpandingNets §2.8 | yes | yes | display, (a), (d) |
| 1.3 | CATZeroSpaces Layer 1 (the added section, §1.4) | yes, the unit of this package | not used by the route | C01: finite averages; the route proves the residue forms directly |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (c) square roots, for (f) |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) reindexing |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (d) exact additive telescoping at F = G, index small at G |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (a) triangle; (b) CN; (c) quadGap ≥ 0 |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b) Σ_s c = res(card s)·c; (d) |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (e) sew moves the bit at u to g(u); align |
| 1.5 | SamplingFromExpandingNets §1.2 | yes | yes | (b) write, cap, refreshing, average over Bit |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | averages |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) Gossip, n ≤ iterCap, same quantifiers |
| 1.6 | SamplingFromExpandingNets §1.6 | yes | yes | (a) nets, variance, edge |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | averages |
| 1.6 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) propagation, same hypotheses |
| 1.6 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| 1.7 | SamplingFromExpandingNets §1.1 | yes | yes | (a) 1 ≺ d, so d ≥ 1000 |
| 1.7 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | (a) "≤ₐ_d 0 fails" gives a lower bound d^(−k) |
| 1.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | res |
| 1.7 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) |
| 1.8 | SamplingFromExpandingNets §1.2 | yes | yes | (b) |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (b) res multiplicative |
| 1.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b), (d) |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | (c), (d) |
| 1.8 | ExtractionOfGaussianFlags §2.5 | yes | yes | (c) NoPort as in the contract |
| 1.8 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| 2.9 | SamplingFromExpandingNets §1.2 | yes | yes | (a) balanced maps |
| 2.9 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (e) "preserves", "pure" as used in (c) |
| 2.10 | SamplingFromExpandingNets §2.8 | yes | yes | (a) both recalled inequalities |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 2.10 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (c) with the arguments in the order the route uses |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.11 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | averages |
| 2.11 | ExtractionOfGaussianFlags §2.5 | yes | not used | N02 |
| 2.11 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 2.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (b) two-pair bound |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) |
| 2.13 | SamplingFromExpandingNets §1.2 | yes | yes | (b) |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) exchange of averages |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (e) telescoping over [n] |
| 2.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b) |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) |
| 2.15 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b) f(i) ≤ Σ_s f for f ≥ 0 |
| 2.16 | SamplingFromExpandingNets §2.8 | yes | yes | (d) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes, main | yes | values in [0, 1] on the action type, strict log|J| < 2kε², support condition; the route takes the support of P as the action type |
| 2.16 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) |
| 2.16 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | (c) moderate bound |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.10 | yes | yes | (b) internal probabilities, unif |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.11 | yes | yes | (c), (d) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a), (b), (d) |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | yes | (d) |
| 2.16 | HyperfiniteLengthCategoriesPartVI §4.11 | yes | yes | (b); pi within [a, b] |
| 2.16 | ExtractionOfGaussianFlags §2.4 | yes | yes | (b) powers over types small at ledgerD and at G |
| 2.17 | SamplingFromExpandingNets §1.2 | yes | yes | (a) |
| 2.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (d) Rect, (e) |
| 2.17 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks |
| 2.17 | ExtractionOfGaussianFlags §2.5 | yes | yes | (c) |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| added unit (CATZeroSpaces) | CATZeroSpaces §1.3 | yes, main | yes | direction ⇒, for (v) |

Compared-only citations opened and found to say what the Comparison lines say: MetricPoincareInequalities §§2.5(b), 2.6(b), 2.7(a), 3.9(c)(iv) (constants 16 and n ≥ 3K); SamplingFromExpandingNets §§2.8(c), 2.9 (its walk composes on the left; its trails are decks over J × Bit); ArithmeticTensorProductFormulaPartV §4.1(a) (see C02).

## Dependency and section checks

```text
depcheck: 159 roadmaps, 834 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 9b5b2e35e192 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order; the consumers named (ExtractionOfGaussianFlagsPartIV and later) are later and are not cited as suppliers.

## Verified sound

- Declarations read: 1 in `Suggested.lean`, 2 in the addition. Targets read: all 17 sections with every clause, the Conventions, both Examples and Dependencies blocks, Scope, contracts, References; the addition's unit whole.
- Checks tested: 37 in the README and 3 in the addition, each recomputed; none false, vacuous or a restatement.
- Mathlib at the pin: `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`, a finite type and two injections), `Nat.card_prod`, `Nat.card_fun`, `Nat.card_perm`, `Fintype.card_finset`, `Nat.factorial_le_pow`, `PMF`, `Finset.expect` all exist as cited. No pinned declaration states 2.16(c).
- Locators verified: OAI26lib, every declaration name of the 17 locator lines found in the file named for it; statements opened and compared with the README for `Raw`, `raw`, `as_shape` (OAI26lib lines 27–43, 129–139, 175–181), and in the other files `Charge`, `charge`, `power_law`, `Room`, `Room.witness`, `Trail`, `Good`, `Print`, `compatible`, `freeze` and both `empirical`: hypotheses and constants agree. OAI26TSF: §13 on printed p. 348 (line 17357), Theorem 13.5 on p. 350 (line 17455), §13.2.2 and Definition 13.10 on p. 354 (lines 17673, 17676), the walk, truncation and matchings on p. 356, §13.2.3 on pp. 356–357 (line 17761; costs, retirements and the lower bound for one refresh on p. 357), §13.2.4 with claims (1)–(2) on p. 358 (line 17868).
- Sibling citations checked: 80 rows above, plus the compared-only ones.
- Ownership: no roadmap on main, open pull request or board package states the two-sided sampling lemma (ObstructionToMixing derives its own instance inline from ApproximateNashEquilibria §3.1 and states no target), air, charges, runs or raw cubes; the only shared object is the CATZeroSpaces addition (C02, N01).
- The addition: appended after the last unit of Layer 1 of CATZeroSpaces as on main, id 1.4 the next free one there, form and needs line as the layer's units, no source line, no record line, no gap wording; its two declarations are general (any linearly ordered field, any finite type).
- Policy: no pull-request number, process narrative, machine path or `set_option` in the README, the Lean file or the unit.
- Filed text: 17 sections compared (with the scope, notation, conventions, end-goal and sources paragraphs); departures: none. The general addition of filed §3 is carried as the supplier unit with every filed clause; filed §15 is carried with the run made explicit (the row `corrected: F02` of the package report, checked: the filed clauses (b), (c) name Y without introducing it).

Source independence: 9 passages compared with 2 sources (3 of OAI26TSF at §13.2.2–13.2.4, 6 docstrings and statements of OAI26lib), none shared; largest share OAI26lib, 17 of the 22 section-level locators; contents compared with OAI26lib's file list: each section corresponds to one to five files in import order, as the filed sections do, and the order is forced by the needs (1.2 ← 1.1; 1.4 ← 1.3; 1.6 ← 1.3, 1.5; 1.7 ← 1.2, 1.6; 1.8 ← 1.7; 2.10 ← 2.9; 2.12 ← 2.10, 2.11; 2.13 ← 2.12; 2.15 ← 2.13; 2.17 ← all); OAI26TSF's three subsections against 17 sections: independent.

Research link: The charge and raw cube theorems are the first steps of the formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), used there toward finiteness of Tate–Shafarevich groups; the power law is a Poincaré-type inequality along lazy walks for CN targets. Rests on the README's Summary and OAI26TSF §13.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection (OAI26lib `power_law`, `charge`, `raw`, `empirical`; OAI26TSF, unrefereed, read from openai/math), which meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics (metric geometry, nonstandard analysis). The cited authors (OpenAI) do not match the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II, III, IV and VI and ExtractionOfGaussianFlags exist only as designs on the board: their section ids and clause letters were checked there and may move when those roadmaps are packaged.
- Elaboration of `Suggested.lean` and of the addition's declarations inside CATZeroSpaces' file: no Lean was run in this pass; the earlier reports of the package record both as elaborating.
- The statuses "proved in the collection's Lean development": declarations with proof terms were read as text for the headlines; nothing was built.
- OAI26TSF's "Euclidean model" (Comparison of 2.17): the claims (1)–(2) on p. 358 were read; the model's construction on the following pages was not.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_sample_abs_sub_tsum_le` has the conclusion and several binder names (`hb`, `hn`, `f`, `x`) of `empirical` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Empirical.lean (Apache-2.0 per the filed text); the name and the carrier (`PMF`) differ.
- **Licence.** Both sources are recorded in `sources.toml` with licence class `author-page` for files fetched from the publisher's GitHub repository; the repository's LICENSE file was not read in this pass.
- **Arrangement.** Sections 1.1–2.17 correspond, in order, to groups of files of OAI26lib (Current/, then Kayak/), as the filed text sets them; whether that is acceptable for a roadmap of one formal development is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f074876657bd65f3708dff8fe037fac1cf2afeac", "job": "RT-ExtractionOfGaussianFlagsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
