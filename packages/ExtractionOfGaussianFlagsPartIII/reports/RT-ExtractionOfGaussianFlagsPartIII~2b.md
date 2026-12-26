<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46671#issuecomment-8102015723 -->
Red team round 2 pass b (claude) of 13c47a1

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (the Comparison lines of 1.8, 2.13, 2.14 and 2.17 and the scope sentence against OAI26TSF §13, Theorem 13.5 and §§13.2.2–13.2.4; the statement of 1.7, the definition of a charge, 2.16(c) and the Lean docstring against OAI26lib Current/Power.lean, Current/Charge.lean and Empirical.lean), none shared beyond formulas and the title of Definition 13.10; largest share OAI26lib, 17 of 22 section-level locators; contents compared with OAI26TSF (three subsections against 17 sections): independent; against OAI26lib, which has a file list and no table of contents, the 17 sections group its files in import order, as the filed text fixes (see the human reviewers' section).

**Research link:** The power law is the witness form of a Poincaré inequality along a lazy walk for targets with the CN inequality (MetricPoincareInequalities §3.9(c)(iv)); 2.16(c) is the Lipton–Young and Althöfer sampling theorem in two-sided form (ApproximateNashEquilibria §3.1); the raw cube is a step of OAI26TSF Theorem 13.5 (OpenAI, 2026, unrefereed). Rests on the README's Comparison lines and OAI26TSF §13, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the power law, the charge theorem, the raw cube theorem and sampling, all carried by openai/math (Current/Power.lean, Current/Charge.lean, Kayak/Raw.lean, Empirical.lean, opened; unrefereed). Field: mathematics (metric geometry, nonstandard analysis). The sources' author is OpenAI, not the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 9 passages compared with 2 sources (the Comparison lines of 1.8, 2.13, 2.14 and 2.17 and the scope sentence against OAI26TSF §13, Theorem 13.5 and §§13.2.2–13.2.4; the statement of 1.7, the definition of a charge, 2.16(c) and the Lean docstring against OAI26lib Current/Power.lean, Current/Charge.lean and Empirical.lean), none shared beyond formulas and the title of Definition 13.10; largest share OAI26lib, 17 of 22 section-level locators; contents compared with OAI26TSF (three subsections against 17 sections): independent; against OAI26lib, which has a file list and no table of contents, the 17 sections group its files in import order, as the filed text fixes (see the human reviewers' section).

Research link: The power law is the witness form of a Poincaré inequality along a lazy walk for targets with the CN inequality (MetricPoincareInequalities §3.9(c)(iv)); 2.16(c) is the Lipton–Young and Althöfer sampling theorem in two-sided form (ApproximateNashEquilibria §3.1); the raw cube is a step of OAI26TSF Theorem 13.5 (OpenAI, 2026, unrefereed). Rests on the README's Comparison lines and OAI26TSF §13, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the power law, the charge theorem, the raw cube theorem and sampling, all carried by openai/math (Current/Power.lean, Current/Charge.lean, Kayak/Raw.lean, Empirical.lean, opened; unrefereed). Field: mathematics (metric geometry, nonstandard analysis). The sources' author is OpenAI, not the pull request's author.

**Summary.** Accepted; two small corrections and two format notes, none blocking. Every finding and correction of round 1 is repaired at this head, and no repair introduced an error. Every statement, route, constant and Check of 1.1–2.17 and of the section added to CATZeroSpaces was recomputed; every supplier section was opened where it stands today; every manuscript locator was read. Three questions for the human reviewers are at the end.

## The repairs of round 1

| Earlier remark | State at this head | Witness |
| --- | --- | --- |
| Pass b, F01 (P2): 1.7, 1.8 and 2.16 use supplier sections their needs do not list | repaired | 1.7 *Needs:* (line 205) reads "SamplingFromExpandingNets §§1.1 and 1.6", and its Dependencies entry (line 246) "ExtractionOfGaussianFlagsPartII §§1.2 and 4.15"; 1.8 (lines 229 and 246) reads "SamplingFromExpandingNets §§1.1, 1.2 and 1.6"; the entry of 2.16 (line 480) reads "HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12". Each section exists and states what is used (table below). |
| Pass a, C01: CATZeroSpaces §1.4 listed as used although the routes prove 1.3(c)–(d) directly | repaired | The Scope list (line 504) now reads "(the finite form of the third claim of 1.3(c) and of 1.3(d); the routes of 1.3 prove the residue-average forms directly)". True: §1.4(iii) at h² = 1, hg = gh is E(gh) ≤ E(g) + E(h). |
| Pass a, C02 and pass b, C03: the Comparison of 1.3 said that ArithmeticTensorProductFormulaPartV §4.1(a) uses clause (iv) of this unit | repaired | Line 116 now says that roadmap cites "the section on the averaged quadrilateral inequality for translations, with real values, that ArithmeticTensorProductFormulaPartV adds at the end of CATZeroSpaces Layer 1". Checked at that roadmap's head: its §4.1(a) cites that section, whose declaration has a finite abelian group and real values. Clause (iv) of the unit stays, as filed; nothing on main states it. |
| Pass a, C03: no needs for HyperfiniteLengthCategoriesPartIII and PartIV | repaired | The entries of 1.2, 1.3, 1.5 and 2.16 list "HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9" and "HyperfiniteLengthCategoriesPartIV §§1.2–1.4", and the closing clauses of those four *Needs:* lines name both roadmaps. Every other section that uses flags reaches one of these through its own needs. |
| Pass a, N01: one id, 1.4, for two additions to CATZeroSpaces | settled as not actionable; the reason holds | Main's Layer 1 of CATZeroSpaces still ends at 1.3, so 1.4 is the next free id today. One remark below (N01), as the rule on two adders asks. |
| Pass a, N02: needs omitted (2.15 ← 2.11, 2.12 and 2.14 ← 2.9, iterCap, the size facts) | repaired | 2.15 *Needs:* "§§2.10, 2.11, 2.12 and 2.13"; 2.12 "§§1.3, 2.9, 2.10 and 2.11"; 2.14 "§§1.3, 1.4, 1.8, 2.9, …"; the entries of 1.5–1.7 name "the constant iterCap of the Conventions of ExtractionOfGaussianFlags"; 2.11–2.15 and 2.17 list HyperfiniteLengthCategoriesPartII §5.14 (and §2.6 where (S3) is used). No cycle: every new edge points to an earlier section. |
| Pass b, C01: the status of 1.7 read as if clause (a) were proved in the library | repaired | Line 215: "the statement before (a) proved in the collection's Lean development". The library's power_law has the hypothesis that the dimension is 1 (OAI26lib Current/Power.lean, declaration power_law, read again). |
| Pass b, C02: the Euclidean model is on p. 359 | repaired | "§13.2.4 (pp. 358–359)" at line 470, in the References and in the manifest. The subsection begins at OAI26TSF line 17868 (p. 358) and the model at line 17891, under the running head of p. 359. |
| Pass b, N01: docstring and Summary state the power law at different generality | repaired | The docstring's bullet ends "README 1.7(a) states the same for every object, without `dim V = 1`". |

## C01 — The *Needs:* line of 1.3 cites the added section by its layer and a description, where every other place cites it by its id

A reader who follows the needs of 1.3 (line 107) finds "CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations)", a whole layer, while the Dependencies of Layer 1 (line 246), the Scope list (line 504) and the supplier contract (line 558) all cite "CATZeroSpaces §1.4". The description was the right form while the section was only planned; the package now writes the unit with the id 1.4 and cites it by that id elsewhere. Write "CATZeroSpaces §1.4" on the line, so that it follows the id with the other four citations if the id changes (N01).

## C02 — The Comparison of 1.8 describes the manuscript's cost bounds as "smaller powers of k", which names no comparison

Line 236 says that OAI26TSF §13.2.3 (p. 357) "bounds the costs of generators and of refreshes by smaller powers of k times the variance". Smaller than what is not said. At that place (OAI26TSF line 17799 to line 17800) the bounds are the variance times a negative power of k, of exponent −47 for a listed generator and −0.9 for the refresh of a column. Writing "by negative powers of k times the variance (exponents −47 and −0.9)" gives the reader the comparison with the roadmap's own r/cols⁸ and 2^80·r that the next sentence draws.

## N01 — Two additions give a new section of CATZeroSpaces the id 1.4

The open pull request of ArithmeticTensorProductFormulaPartV and this package each add a §1.4 at the end of Layer 1 of CATZeroSpaces: the second to merge renumbers its addition and its citations.

## N02 — The Scope list names HyperfiniteLengthCategories §3.6 and §§4.9–4.12 as used "by section", and no Dependencies entry lists them

The entries of the two Dependencies paragraphs list only §§2.5 and 3.8 of that roadmap, although internal maps and predicates (§3.6) and legal families (§§4.9–4.12) occur in most statements. The roadmap-level edge is unaffected. One clause in the entries of 1.1 and 1.3 would carry them.

## The adversarial pass

`Suggested.lean` has one declaration, in a namespace and no `variable` context.

| declaration | context | README statement | values on each side | result |
| --- | --- | --- | --- | --- |
| `exists_sample_abs_sub_tsum_le` | binders `{I J : Type*} [Fintype I] (P : PMF J) (hP : P.support.Finite) {b : ℝ} (hb : 10 ≤ b) (f : I → J → ℝ) (hf) (hI : Real.log (Fintype.card I) ≤ b) {n : ℕ} (hn : b ^ 8 ≤ n)` | 2.16(c) | README: finite I, finitely supported P, b ≥ 10, \|f\| ≤ b on the support, log\|I\| ≤ b, n ≥ b⁸. Lean: the same six hypotheses; the `tsum` is the finite sum over the support, the terms off it being 0; n ≥ 10⁸ > 0, so no division by 0; I empty: `Real.log 0 = 0 ≤ b` and the conclusion asks only for a supported tuple, which exists as the support of a `PMF` is nonempty. Derivation: ε = 1/(2b²), 2nε² = n/(2b⁴) ≥ b⁴/2 ≥ 5000 > log 2 + b ≥ log(2\|I\|); one-sided bounds for (b ± f)/(2b), times 2b, give 1/b each way | true as typed, at the README's generality |

The section added to CATZeroSpaces (two declarations):

| declaration | instance | values | result |
| --- | --- | --- | --- |
| `averaged_quadrilateral_of_commute` | the quadrilateral inequality at (x, gx, ghx, hx), summed over x | diagonals E(gh) and Σ D(gx, hx) = E(hg⁻¹) = E(gh⁻¹); sides E(g), E(h) (reindexed by g, with gh = hg), E(g) (reindexed by h), E(h) | holds |
| the same | corners of the unit square, g and h the coordinate flips | 2 + 2 ≤ 2·1 + 2·1 | equality, as the unit's Check says |
| the same | {0, 1, 2} ⊂ ℝ, g = (0 1), h = (1 2) | E(g) = E(h) = 2/3, E(gh) = 6/3 = 2 > 4/3 | commutation needed and assumed |
| `averaged_quadrilateral_prod_le_sum` | empty list with D ≡ 1; one factor; the step with h₁ split off | E(1) = 1 > 0, excluded by the disjunct on the diagonal; E(h₁) ≤ E(h₁); E(h₁·g) ≤ E(h₁) + E(g) for g = h₂⋯h_k, which commutes with the involution h₁ | holds |

README targets:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Γ | (x, y, y, x); (x, y, x, y) | D + 0 + D + 0 − D − D = 0; 4D − 0 − 0 = 4D | as stated | none |
| Sizes, (S1)–(S3) | β = Slack_700000000 against Slack_0, Slack_1, Slack_680000000 | HyperfiniteLengthCategoriesPartII §5.14(d): 1 ≺_(Slack_j) Slack_i for i < j, Slack_0 = Q_K with K = 510000000, Cloud_i below the horizon for i > 0; cols·chunks = β^100·2^60·β^1000 = 2^60·ℓ | as stated | none |
| Directions, ren | three columns, p = (0 1 2), a single 1 in column 0 | ren(p)x has it in column p(0) = 1; the other reading in column p⁻¹(0) = 2 | as stated | none |
| 1.1(a) | n ρ-moderate; a type small at ρ | n ≤ β^k ≤ Slack_1, 2^n ≤ exp(n) ≤ Cloud_1; \|I\|ₕ ≤ v(ρ)^k ≤ 2^(k⌈log₂ v(ρ)⌉) | holds | none |
| 1.1(b) | cardinalities | \|Gen\| = 2·cols!·2·cols·chunks·2^height ≤ 2^(2 + cols² + cols + 2·height) ≤ 2^(3·height); \|Seeds_ℓ(Gen)\| = \|Gen\|^ℓ·2^ℓ | holds | none |
| 1.1(c) | h, s | h = 2^60·β^1600, s ≤ 4β^1600, 2^40·s ≤ 2^42·β^1600 ≤ h; h^(km) < Q_K ≤ q^(km) | holds | none |
| 1.1 Checks | \|I\|ₕ = 2^(Slack_1); n = 2^20·ℓ | testable and no air; s > 2^20·β^1600, so 2^40·s > h | as stated | none |
| 1.2 | t = min(s, ⌊log₂\|J\|ₕ⌋ + 1); J = {a, b, c}, K = [4] | \|J\| ≤ 2^t ≤ 2\|J\|, 2^40·t ≤ h, and Port asks \|J\|ₕ = 2^s exactly (SamplingFromExpandingNets §1.6(c)); 1/3 ≤ 2·(1/4) and 1/3 > 1/4 | holds; factor 2 needed | none |
| 1.3(a) | a = d(x, y) ≤ 1, a − b ≤ ε | a² − b² ≤ 2a·max(a − b, 0) ≤ 2ε; then CN at mid(y, z) | holds | none |
| 1.3(b) | two points, swap, exact midpoints | variance(X) = 1/2, E = 1, variance(Y) = 0 = 1/2 − 1/2; in general variance(Y) ≤ variance(X) − 2(E/4 − 2ε) | equality in the instance | none |
| 1.3(c) | (0 1), (1 2) on const_0, const_1, const_2 | gh: 0 ↦ 1 ↦ 2 ↦ 0, E(gh) = 2 > 4/3, 2 ≤ 8/3; with h² = 1 and hg = gh both diagonals are E(gh) | as stated | none |
| 1.3(d), (e) | J empty; g = γ(πj)∘γ(j)⁻¹ | 0 ≤ 0; E(g) ≤ 2E(γ(πj)) + 2E(γ(j)), averaged: 4·avg | holds | none |
| 1.3(f) | dim V = 4, w = const_(1−t) | ε = 2t; 4 − 4(1 − t)² = 8t − 4t² > 4t for t < 1, ≤ 10t; 2√(dim V) ≤ 1 + dim V | as stated | none |
| 1.4(a)–(d) | A = ren p, B = cflip; one bit; translation by u | E(ABA⁻¹) ≤ 2E(AB) + 2E(A⁻¹) ≤ 6E(A) + 4E(B); e/2 = (0 + e)/2; Σ_j ≤ 4·res(chunks)·avg_j avg_u′ | holds | none |
| 1.4 Check (empty R or U) | U = ℕˢ with R empty; U empty with R = ℕˢ | one tape, every energy 0 | as stated | none |
| 1.5(a), (b), (c) | J = Bit, n = 1, f = [x₀ = j]; Y_t(i) = Z_t(m_t i); two transpositions | 1 against 1/2; Y_0(i) = X(m_0 m_0 i) = X(m_0 i), step at k = m_(t+1) i; rw(2): 2 ↦ 1 ↦ 0, the left walk 2 ↦ 2 ↦ 1 | holds | none |
| 1.6(a)–(e) | cap identities; identity seeds | Y_t(cap(x, t + 1), i) = Y_t(x, i) and cap(x, t + 1)_t = x_t give the step; (d) reads variance ≤ 4·variance + 12·res(n)·ε | holds | none |
| 1.7 and 1.7(a) | one step of the potential; the constant weight; ε = W/(5000(1 + dim V)N) | 20T ≤ NE/5 + W/50, −u(t + 1)E/2 ≤ −NE/2, 4ε·21N = 84W/10000; 21N·T(n) ≤ 2NW; 8/21 + 6/50 + 12/10000 = 0.502152; constant weight: 4.1228W; (a): the same two error terms | contradiction as stated | none |
| 1.8(a), (b) | weights 1/2, 1/4, 1/4; p = 100r/res(cols)^10 | A_ren ≤ 2p, A_gate, A_flip ≤ 4p; 8p; res(cols)·4p; 48p + 64·res(chunks)·p ≤ 200·res(chunks)·p; 800r/res(cols)^10, 400r/res(cols)⁹, 20000·2^60·r ≤ 2^80·r | holds | none |
| 2.9(b) | four columns, S = {0}, T = {1}, p = (0 1) | x₀, y₁, y₂, y₃ and y₁, x₀, y₂, y₃ with σ_T = (0 1); y₀, x₀, y₂, y₃ with σ_T = 1; in general q⁻¹ = p⁻¹ on p(S) and σ_S⁻¹σ_T off T, with images in S and outside S | holds; slot condition needed | none |
| 2.9(c) | g pure on S in each of its two forms | HyperfiniteLengthCategoriesPartVI §4.13(e): preserves S and fixes all coordinates in S, or all outside S | holds | none |
| 2.10 | const_0, const_0, const_1, const_(1+s); (0, 1, 0, 1) and (0, 0, 1, 1) | 2s + s² ≤ 3s + 2s² + s³ at t = 1/s; 0 ≤ 1 − 4/4 and 0 ≤ 0 − 0/4; quadGap(x, y, w, z) = 2e(x, y) + 2e(w, z) − quadGap(x, y, z, w) | holds, sharp | none |
| 2.10(a), (b) | Δ = T ∖ p(S) | δ and 4·res\|Δ\|·2^80·r, combined 2δ + 8·res\|Δ\|·2^80·r; (b): 0 or E_X(align f(c)) ≤ δ | holds | none |
| 2.11 and 2.11(a) | column budget; blank_S | off(rounds) = β³ + 2β^53 ≤ β^100; Y_t(cap(w, t + 1), S ∪ L, blank_S z) = Y_t(w, S ∪ L, z) as L misses the deck | holds | none |
| 2.12(a)–(d) | errors | res(rounds)·4φ = 4r/res(β)^950 ≤ δ; (b) 2δ + δ; (c) δ + δ; (d) 2δ + 8·res\|T ∖ S\|·2^80·r + δ | holds | none |
| 2.13(a)–(c) | the order of the four families in the bill | (S∪C∪L, T∪C∪L, T∪C∪R, S∪C∪R) is the Γ of the midpoint bound with x, y, z, w; pot(0) ≤ 12δ + 2^85·res(β)³·r ≤ res(β)⁴·r; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | holds | none |
| 2.14(b)–(d) | constants; T = S | 8δ + 2^84·res(β³ + 2β^53)·r ≤ res(cols)·r/1000; 0.092 + 0.02 = 0.112 < 1; (0.01 − 0.0006)/24 = 0.000391 ≥ 10⁻⁵; D = 0 at T = S; cflip(i, u) leaves Y_t(T) fixed because i is a deck column outside T | holds | none |
| 2.15(a) | \|A\| = \|L\|, \|B\| = \|R\|; {1, 2, 3} | the injection on A ∪ B ∪ (the complement of A ∪ B ∪ L ∪ R) extends, and the extension maps the rest of the union onto itself; (1 2) fixes 3 | holds | none |
| 2.15(b), (c) | t = res(cols)⁴; the family that is no run; x = res(β) ≥ 10 | 2r/res(cols)² + 6r/res(cols)⁴ ≤ r/res(cols); difference 1 > r/res(cols); (x³ + 1)² ≤ 4x⁶, 4/x^39 + 6/x^100 ≤ 1/x^38 | holds; run hypothesis needed | none |
| 2.16(a), (b) | W = Π_K V | b = max(10, c, log\|I\|ₕ, 1/val η) is g-moderate, K = [⌈b⁸⌉] small at g; dim W = res\|K\|ₕ ≥ 1 and e(Y_i, Y_i′)/dim W = avg_k | holds | none |
| 2.16(c) and its Checks | b = 10; P uniform on {0, 1}, every sample 1 | 5000 against 10.693; −1/2 ≤ 1/b and +1/2 > 1/b | holds; both signs needed | none |
| 2.17 Rect and shapes | the six admissible membership patterns of (a, b, c, d) at a column | 1111, 1001 ↦ S; 1111, 0110 ↦ T; 1100 ↦ A; 0011 ↦ B; so S ∪ A = a, T ∪ A = b, T ∪ B = c, S ∪ B = d, A ∩ B = ∅ and S, T miss A ∪ B | the shape is a shape | none |
| 2.17 orthonormal model | two columns | 1 + 1 + 1 + 1 − 2 − 2 = 0; 2 + 2 + 2 + 2 − 0 − 0 = 8 | as stated | none |
| 2.17(a), (b) | compatibility and balance of splice_deck; constants | avg_x avg_z e(Y♭(S)(splice(x, z)), Y♭(T)(act(π) splice(x, z))) = D(Y♭(S), Y♭(T)∘act π); r/10⁵ − δ ≥ r/10⁶; 13δ + 2^85·res\|S\|·r ≤ 2^100·r·(res\|S\| + 1); 3δ, 4δ, r/res(β)^38 + 6δ ≤ μ | holds | none |
| 1.7, 1.8, 2.16 against the library | OAI26lib Current/Power.lean (power_law), Current/Charge.lean (Charge, charge), Empirical.lean (both forms) | the same hypotheses and constants: 100, r/cols⁸, 2^80·r, b ≥ 10, n ≥ b⁸, 1/b | README and library agree | none |

## Headline theorems and padding

The headline theorems are the power law (1.7), the charge theorem (1.8(b)), the raw cube theorem (2.17(c)) and two-sided sampling (2.16(a) and 2.16(c)). The first three and 2.16(a) are about length categories at a scale, flags, nets, ports, stacks and residue averages, none of which is in the pinned Mathlib or the pinned Tau Ceti (searched for the sampling predicate of ApproximateNashEquilibria and for the two added names: no declaration); the module docstring names each as not statable, with its carriers. 2.16(c) is statable and stated. It is no padding: it does not follow in one step from the pinned library, its supplier statement being a roadmap target and not a pinned declaration, and the freeze and the raw cube theorem rest on it. No other roadmap states it: ObstructionToMixing cites the same supplier theorem directly and states no two-sided lemma.

## Supplier citations

The *Needs:* lines cite SamplingFromExpandingNets, ApproximateNashEquilibria and CATZeroSpaces directly and point to the Dependencies paragraph of the layer for the other roadmaps; the rows cover both. Read where each text stands today: ApproximateNashEquilibria and CATZeroSpaces on main; SamplingFromExpandingNets, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII at the heads of their open pull requests; HyperfiniteLengthCategories and its Parts II, III, IV and VI in their accepted designs on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §§1.1 and 1.2 | yes | yes | clocks with q = 2^L; decks |
| 1.1 | HyperfiniteLengthCategories §§2.5 and 3.8 | yes | yes | transfer; testable types |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 4.12 and 5.14 | yes | yes | 1.2(d), (e); 4.12(a); 5.14(a), (c), (d) |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | bits, packets and tapes, (e) |
| 1.2 | SamplingFromExpandingNets §§1.1 and 1.6 | yes | yes | Port asks \|J\|ₕ = 2^s; expansion with the constant 100 |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7 and 4.12 | yes | yes | laws of ≤ₐ, (b); internal approximation, (b); averages, (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 | yes | yes | length categories; objects and dim |
| 1.2 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes | yes | flags, within [a, b], const, + and scale |
| 1.3 | SamplingFromExpandingNets §2.8 | yes | yes | the display, (a) and (d) |
| 1.3 | CATZeroSpaces Layer 1, its added section (§1.4 in the Dependencies) | yes, as the unit this package adds | yes | finite form; the route proves the residue forms directly (C01, N01) |
| 1.3 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 4.13 | yes | yes | square roots, (c); reindexing, (d); exact telescoping over predicates, (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 | yes | yes | |
| 1.3 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes | yes | |
| 1.3 | HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13 | yes | yes | d; triangle (a), CN (b), quadGap ≥ 0 (c) |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Σ_s c = res(card s)·c, (b); averages, (d) |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | sew and align, (e) |
| 1.5 | SamplingFromExpandingNets §1.2 | yes | yes | write, cap and the refreshing law, (b) |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartVI §§3.10 and 4.13 | yes | yes | d and mid |
| 1.5 | ExtractionOfGaussianFlags, Conventions | yes | yes | iterCap = Slack_680000000 |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | Gossip, (c), for every object |
| 1.6 | SamplingFromExpandingNets §1.6 | yes | yes | nets, variance, edge |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | |
| 1.6 | ExtractionOfGaussianFlags, Conventions | yes | yes | iterCap |
| 1.6 | ExtractionOfGaussianFlagsPartII §§1.2 and 4.15 | yes | yes | propagation, 1.2(d), for G-moderate n |
| 1.7 | SamplingFromExpandingNets §§1.1 and 1.6 | yes | yes | 1 ≺ d, (a) |
| 1.7 | HyperfiniteLengthCategoriesPartII §§1.1 and 2.6 | yes | yes | |
| 1.7 | ExtractionOfGaussianFlags, Conventions | yes | yes | iterCap |
| 1.7 | ExtractionOfGaussianFlagsPartII §§1.2 and 4.15 | yes | yes | |
| 1.8 | SamplingFromExpandingNets §§1.1, 1.2 and 1.6 | yes | yes | |
| 1.8 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 | yes | yes | |
| 1.8 | ExtractionOfGaussianFlags §2.5 | yes | yes | NoPort, (c): dim 1, the clock with q moderate at ledgerD and v(ledgerD) ≼_q 1 |
| 1.8 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | |
| 2.9 | SamplingFromExpandingNets §1.2 | yes | yes | balanced maps, (a) |
| 2.9 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | preserves and pure, (e) |
| 2.10 | SamplingFromExpandingNets §2.8 | yes | yes | gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ), (a) |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | d(mid(X, Z), mid(Y, W))² ≤ quadGap(X, Y, Z, W)/4, (c) |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 2.11 | HyperfiniteLengthCategoriesPartII §§4.12 and 5.14 | yes | yes | |
| 2.11 | ExtractionOfGaussianFlags §2.5 | yes | yes | the constants; a filed citation |
| 2.11 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | the two-pair bound, (b) |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | |
| 2.13 | SamplingFromExpandingNets §1.2 | yes | yes | |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 2.13 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12, 4.13 and 5.14 | yes | yes | telescoping over [n], 4.13(e) |
| 2.14 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 | yes | yes | |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | |
| 2.15 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 2.15 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 | yes | yes | |
| 2.16 | SamplingFromExpandingNets §2.8 | yes | yes | d² ≤ dim V within [0, 1], (d) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes | yes | strict hypothesis log\|J\| < 2kε², support condition, one-sided bound |
| 2.16 | HyperfiniteLengthCategories §2.5 | yes | yes | |
| 2.16 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12 | yes | yes | 3.8(c); internal probabilities, 4.10(b); residue expectations, 4.11(c)–(d), for measures with testable support |
| 2.16 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 4.15 and 4.17 | yes | yes | dim Π_i A_i = Σ_i dim A_i, 4.17(d) |
| 2.16 | HyperfiniteLengthCategoriesPartIV §§1.2–1.4 | yes | yes | |
| 2.16 | HyperfiniteLengthCategoriesPartVI §§3.10 and 4.11 | yes | yes | pi within [a, b]; d(pi x, pi y)² = Σ_i d(x_i, y_i)², (b) |
| 2.16 | ExtractionOfGaussianFlags §2.4 | yes | yes | W^J is a stack for J small at ledgerD and at G, (b) |
| 2.17 | SamplingFromExpandingNets §1.2 | yes | yes | |
| 2.17 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 and 5.14 | yes | yes | |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | Rect, (d), with the two alternatives the Check uses |
| 2.17 | ExtractionOfGaussianFlags §§2.4 and 2.5 | yes | yes | |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | |

Pinned Mathlib declarations, each opened at the pin: `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`, a finite type and two injections), `Nat.card_prod`, `Nat.card_fun` (`Mathlib/SetTheory/Cardinal/Finite.lean`), `Fintype.card_finset` (`Mathlib/Data/Fintype/Powerset.lean`), `Nat.card_perm` (`Mathlib/Data/Finite/Perm.lean`), `Nat.factorial_le_pow` (`Mathlib/Data/Nat/Factorial/Basic.lean`), `PMF.support` (`Mathlib/Probability/ProbabilityMassFunction/Basic.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`).

The section added to CATZeroSpaces: Layer 1 on main ends at 1.3 and is followed by its Examples and Dependencies, so the unit stands at the end of the layer under the next free id, as a heading like the layer's other units, with a statement, a route, Checks and a needs line that cites 1.3 for clause (v) only. It is stated for any finite set, any commuting permutations and any linearly ordered field, not in this roadmap's terms; it carries no source line and its route derives it from the quadrilateral inequality it assumes; it has no record line and names no gap. Neither main, the open roadmaps, Mathlib nor Tau Ceti states clause (ii) or (iii); the open section of ArithmeticTensorProductFormulaPartV states the case of translations with real values, which clause (iv) contains.

## Dependency and section checks

```text
depcheck: 156 roadmaps, 827 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Every supplier is on main or earlier in the merge order; MetricPoincareInequalities and ArithmeticTensorProductFormulaPartV are compared only.

## Verified sound

- Declarations read: 1 in `Suggested.lean` and 2 in the added unit; the elaborated type of the first compared with 2.16(c), binder by binder. No Lean was run in this pass.
- Targets read: all 17 sections with their 51 lettered clauses, the Conventions, both Examples and both Dependencies paragraphs, the Scope and the contracts; the added unit with its five clauses.
- Checks tested: 37 in the README and 3 in the added unit, each recomputed; none false, vacuous or a restatement.
- Locators verified: all 6 of OAI26TSF (§13 on p. 348; Theorem 13.5 with its title on p. 350; Definition 13.10 with its title on p. 354; §13.2.2 on pp. 354–356; the cost bounds, the telescoping and the lower bound of §13.2.3 on p. 357; §13.2.4 on pp. 358–359); of OAI26lib, the declarations power_law, Charge, charge and both forms of empirical opened, the other files by their names.
- Supplier citations checked: 71 rows above, and 8 pinned Mathlib declarations.
- Ownership: searched the roadmaps on main and the open pull requests for the two-sided sampling lemma, the averaged inequality for commuting permutations and the three Lean names; no second owner and no shared name.
- The round-1 repairs: 9 remarks, 8 repaired and 1 settled, none reopened.
- Filed text: 17 sections compared, with the preliminary paragraphs on scope, statuses, notation and conventions; departures: none. Filed §15(b)–(c), board issue 42165, is carried as corrected: F02 of the design review (the run, time and stream hypotheses), and the counterexample that refuted the filed form was recomputed (the row of 2.15 above). The clauses 1.3(f), 1.6(e), 1.7(a), 2.10(c) and 2.16(c) are additions beside the filed statements, which all stay with their statuses and citations.

## Not verifiable

- The sections of HyperfiniteLengthCategories and its Parts II, III, IV and VI were read in their accepted designs on the board; those roadmaps are neither on main nor open pull requests yet, so their section ids can still change before they are.
- The files of OAI26lib other than the five declarations named above were compared by file and declaration name only in this pass; nothing was built, so "has a declaration with a closed term" rests on reading the source.
- That the added unit and `Suggested.lean` elaborate was not rerun here (no Lean is run in this pass); the package's reports record both.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_sample_abs_sub_tsum_le` has the hypotheses, the binder names `b`, `hb`, `f`, `n`, `hn`, `x` and the shape of the conclusion of `empirical` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Empirical.lean (Apache-2.0 per the manifest), with `PMF` for that library's own type.
- **Licence.** Sections 1.1–1.8 correspond in order to the files of that library's folder XTR/Current, and 2.9–2.17 to XTR/Kayak with Empirical.lean; the filed text, board issue 42165, fixes these sections.
- **Licence.** Both sources are machine-written and unrefereed, read from the publisher's repository at one commit and recorded with the licence class of an author's page; the repository's licence file was not opened in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "13c47a15442938eb05fc000372567c509fdafad2", "job": "RT-ExtractionOfGaussianFlagsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
