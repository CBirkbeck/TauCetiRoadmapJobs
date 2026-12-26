<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46671#issuecomment-8100526219 -->
Red team round 1 pass b (claude) of f074876

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (the Comparison lines of 1.8, 2.13, 2.14 and 2.17 and the scope sentence against OAI26TSF §§13.1–13.2.4; the definitions of a charge and a raw cube, the statements of 1.7, 2.16 and 2.17(c) and the Lean docstring against the docstrings and statements of OAI26lib), none shared beyond formulas and the three-word title of Definition 13.10; largest share OAI26lib, 17 of 26 locators; contents compared with OAI26TSF (3 subsections against 17 sections): independent; against OAI26lib the 17 sections group its 30 files in their import order, as the filed text's §§1–17 fix and as the needs force except for the places of 1.3, 1.5, 2.14 and 2.16 (see the human reviewers' section).

**Research link:** The power law is the witness form of a metric Poincaré inequality along a lazy walk (MetricPoincareInequalities §3.9(c)(iv)); 2.16(c) is the sampling theorem of Lipton–Young and Althöfer in two-sided form (ApproximateNashEquilibria §3.1); the raw cube is a step toward OAI26TSF Theorem 13.5 (OpenAI, 2026, unrefereed). Rests on the README's Comparison lines and on OAI26TSF §13, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the power law, charge theorem, raw cube theorem and sampling, all carried by openai/math (Power.lean, Charge.lean, Kayak/Raw.lean, Empirical.lean, opened; unrefereed). Field: mathematics (metric geometry, nonstandard analysis). The sources' author is OpenAI, not the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 1.7, 1.8 and 2.16 use supplier sections that their needs do not list, and that the filed text lists for them

   A reader who builds from the needs of a section (its *Needs:* line together with the entry of its layer's Dependencies paragraph, to which the line points) does not find where three notions of these sections come from, and the filed text's citations for them are not carried.

   - 1.7 (the *Needs:* line at line 205, and "1.7 uses …" in the Dependencies of Layer 1, line 246): the statement has the hypothesis Gossip(V), defined in ExtractionOfGaussianFlagsPartII §4.15(c), and speaks of Port(c, V) and of a net, defined in SamplingFromExpandingNets §1.6. The needs give SamplingFromExpandingNets §1.1 and ExtractionOfGaussianFlagsPartII §1.2 only. The filed text, §7, board issue 42165, lists "Part II §§2(d), 15(c)".
   - 1.8 (line 229, and "1.8 uses …" at line 246): the route of (b) takes the clock of NoPort with its q and d ("variance(X) ≥ d^(−k)", "q and cols are ledgerD-moderate": SamplingFromExpandingNets §1.1) and says "is a net" and "edge(g, X) = avg_z E_X(gen_f(z))" (SamplingFromExpandingNets §1.6(a)). The needs give SamplingFromExpandingNets §1.2 only. The filed text, §8, lists "SEN §§1–2, 6".
   - 2.16 (line 430, and "2.16 uses …" in the Dependencies of Layer 2, line 480): the statements of (a) and (b) are about R_G with val and res ("every val f(i, j) g-moderate", "1/val η", "dim W = res(|K|ₕ)"), which are HyperfiniteLengthCategoriesPartII §2.6. The needs give §§2.7, 3.8, 4.10, 4.11 and 4.12 of that roadmap. The filed text, §16, lists "HLC-II §§6–8, 10–12".

   I compared the needs of all 17 sections with the filed lists and with what each statement and route names; these three are the only gaps. All four sections exist where cited and state what is used (table below), and each of these roadmaps is already a supplier of an earlier section, so no new edge and no cycle arises. Smallest repair: in 1.7 write "SamplingFromExpandingNets §§1.1 and 1.6" and add ExtractionOfGaussianFlagsPartII §4.15 to its Dependencies entry ("§§1.2 and 4.15"); in 1.8 write "SamplingFromExpandingNets §§1.1, 1.2 and 1.6" on the *Needs:* line and in the Dependencies entry; in the Dependencies entry of 2.16 write "HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12".

**Summary.** One finding (R01, P2): three sections leave out of their needs supplier sections that their statements or routes use directly and that the filed text lists for them. Three small corrections and one format note, none blocking. Every statement, route, constant and Check of 1.1–2.17 and of the supplier addition was recomputed and found true; every supplier citation resolves; every source locator was opened.

## C01 — The status line of 1.7 reads as if clause (a) were proved in the formal library

Line 215 reads "Status: T1; (a) written here. Locator: OAI26lib, Current/Power.lean (edge_nonneg, power_law); proved in the collection's Lean development." The library's `power_law` has the hypothesis `dim : V.dim = 1` (OAI26lib, Current/Power.lean, declaration power_law), so it is the statement before (a); clause (a), for every object, is this roadmap's. The Conventions (line 47) say so, and the status lines of 1.3, 1.6 and 2.10 qualify the phrase ("(a)–(e) proved …", "the statements before (c) proved …"). Write here too "the statement before (a) proved in the collection's Lean development".

## C02 — The Euclidean model compared at 2.17 is on p. 359 of the manuscript, not p. 358

The Comparison of 2.17 (line 470) and the References give "§13.2.4 (p. 358)". The subsection begins on p. 358 with the padding, the barycentre and the claims (1)–(2) (OAI26TSF line 17868 to line 17885), but the Euclidean model through which the squared distances are compared is on p. 359 (OAI26TSF line 17891). Write "(pp. 358–359)" in both places and in the manifest's locator.

## C03 — The section this package adds to CATZeroSpaces takes an id that another addition also takes, and its clause (iv) is that other addition's statement

The open pull request of ArithmeticTensorProductFormulaPartV adds a CATZeroSpaces §1.4, "The averaged quadrilateral inequality" (a finite abelian group, real values), and this package adds §1.4, "The averaged quadrilateral inequality for commuting permutations": the second to merge renumbers its addition and its citations (here the Comparison of 1.3, the Dependencies of Layer 1, the Scope list and the contracts). The accepted design of HyperfiniteLengthCategoriesPartVI plans a further section at the end of the same layer.

When the other unit is on main first, clause (iv) of this unit (translations of a finite abelian group) and clause (v) for them state again, at K = ℝ, what that section states. It would then read better as one sentence saying that the earlier section is the case of translations, with its section number, and the Comparison of 1.3 (line 116), which now says that ArithmeticTensorProductFormulaPartV §4.1(a) uses "clause (iv) of that section", would cite the section that roadmap itself cites. Nothing is false as it stands: main's Layer 1 ends at 1.3, so 1.4 is the next free id today.

## N01 — The Lean file's docstring and the README's Summary state the power law at different generality

The module docstring of `Suggested.lean` states the power law with dim V = 1 (1.7 as filed); the Summary states it for every object (1.7(a)). Both are true; one word in either ("with dim V = 1; 1.7(a) removes it") would make them agree.

## Questions for the author

- 2.11 lists ExtractionOfGaussianFlags §2.5 in its Dependencies entry (as the filed text does, §11). The run theorem assumes a charge and Gossip(V); what of §2.5 does it use beyond the constant ledgerD inside the definition of a charge, which is in that roadmap's Conventions? I could not find a use; it is harmless.

## The adversarial pass

Suggested.lean has one declaration, in no `variable` context.

| declaration | context | README statement | compared | result |
| --- | --- | --- | --- | --- |
| `exists_sample_abs_sub_tsum_le` | namespace only; binders `{I J : Type*} [Fintype I] (P : PMF J) (hP : P.support.Finite) {b} (hb : 10 ≤ b) (f : I → J → ℝ) (hf) (hI : Real.log (Fintype.card I) ≤ b) {n : ℕ} (hn : b ^ 8 ≤ n)` | 2.16(c) | every hypothesis present; conclusion `∃ x : Fin n → J`, all `x k` in the support, `|(∑ k, f i (x k)) / n − ∑' j, (P j).toReal * f i j| ≤ 1 / b`; the `tsum` is the finite sum over the support since `(P j).toReal = 0` off it. I empty: `Real.log 0 = 0 ≤ b`, conclusion needs only a supported tuple, and the support of a `PMF` is nonempty. n ≥ 10⁸ > 0, so no division by zero | true as typed, at the README's generality |

Supplier addition (two declarations, checked as statements):

| declaration | instance | values | result |
| --- | --- | --- | --- |
| `averaged_quadrilateral_of_commute` | quadrilateral at (x, gx, ghx, hx), summed | diagonals: E(gh) and Σ D(gx, hx) = E(hg⁻¹) = E(gh⁻¹); sides: E(g), E(h) (reindex by g, gh = hg), E(g) (reindex by h), E(h) | holds; D(x, x) = 0 not needed |
| the same | unit square, g, h the coordinate flips | 2 + 2 ≤ 2·1 + 2·1 | equality, as its Check says |
| the same | S = {0, 1, 2} ⊂ ℝ, g = (0 1), h = (1 2), not commuting | E(g) = E(h) = 2/3, E(gh) = 2 > 4/3 | hypothesis needed |
| `averaged_quadrilateral_prod_le_sum` | k = 0, D ≡ 1 | E(1) = 1 > 0 = empty sum; quadrilateral 2 ≤ 4 | the disjunct `l ≠ [] ∨ ∀ x, D x x = 0` is needed and present |
| the same | k = 1; induction step with g = h₂⋯h_k, h = h₁ | E(h₁) ≤ E(h₁); 2E(gh₁) ≤ 2E(g) + 2E(h₁) needs only h₁² = 1 and h₁g = gh₁ | holds |

README targets (every bold or lettered target; computed values on each side):

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Γ | (x, y, y, x); (x, y, x, y) | D + 0 + D + 0 − D − D = 0; 4D − 0 − 0 = 4D; = 4 at const_0, const_1, dim V = 1 | as stated | none |
| Sizes | cols·chunks | β^100·2^60·β^1000 = 2^60·β^1100 = 2^60·ℓ | as stated | none |
| Directions, ren | 3 columns, p = (0 1 2), 1 in column 0 | ren(p)x(r, p(0)) = x(r, 0): column 1; other reading: column p⁻¹(0) = 2 | as stated | none |
| 1.1(b) | cardinalities | \|Vertex\| = 2^(cols·chunks·height); \|Gen\| = 2·cols!·2·cols·chunks·2^height ≤ 2^(2 + cols² + cols + 2·height) ≤ 2^(3·height) as cols⁵ ≥ 2 + cols² + cols and 2^60·β^1000 ≤ 2^(β^500) | holds | none |
| 1.1(c) | h, s | h = 2^60·β^1600; s ≤ 4β^1600; 2^40·s ≤ 2^42·β^1600 ≤ h; h^(km) < Q_510000000 ≤ q^(km) | holds | none |
| 1.1 Check (longer walk) | n = 2^20·ℓ | s > 2^20·β^1600, 2^40·s > 2^60·β^1600 = h | Room fails, as stated | none |
| 1.1 Check (air) | \|I\| = 2^(Slack_1) | ≤ exp(Slack_1) = Cloud_1, below the horizon; Slack_1 > β^k for every standard k | testable, no air | none |
| 1.2 | t = min(s, ⌊log₂\|J\|⌋ + 1) | \|J\| ≤ 2^t ≤ 2\|J\|; 2^40·t ≤ h; Port asks \|J\| = 2^s exactly (SamplingFromExpandingNets §1.6(c)), which K = [2^t] meets | holds | none |
| 1.2 Check | J = {a, b, c}, K = [4] | 1/3 ≤ 2·(1/4); 1/3 > 1/4 | factor 2 needed | none |
| 1.3(a) third claim | a = d(x, y) ≤ 1, a − b ≤ ε | a² − b² = 2a(a − b) − (a − b)² ≤ 2ε | holds | none |
| 1.3(b) | I = {0, 1}, const_0, const_1, swap, exact midpoints | variance(X) = 1/2, E = 1, variance(Y) = 0 = 1/2 − 1/2 | equality | none |
| 1.3(b) route | c = E/4 − 2ε, applied twice | variance(Y) ≤ variance(X) − 2c | holds | none |
| 1.3(c) third claim | quadGap(X_i, X_gi, X_ghi, X_hi) | sides E(g), E(h), E(g), E(h); diagonals E(gh), E(hg⁻¹) = E(gh) at h² = 1 | holds | none |
| 1.3(c) Check | (0 1), (1 2) on const_0, const_1, const_2 | gh = 0 ↦ 1 ↦ 2 ↦ 0; E(gh) = 6/3 = 2 > 4/3; 2 ≤ 8/3 | as stated | none |
| 1.3(d), (e) | J = ∅; g = γ(πj)γ(j)⁻¹ | 0 ≤ 0; E(g) ≤ 2E(γ(πj)) + 2E(γ(j)), averaged: 4·avg | holds | none |
| 1.3(f) Check | dim V = 4, w = const_(1−t) | ε = 2t; 4 − 4(1 − t)² = 8t − 4t² > 4t for t < 1; ≤ 10t | as stated | none |
| 1.4(a) | A = ren p, B = cflip | E(ABA⁻¹) ≤ 2E(AB) + 2E(A⁻¹) ≤ 6E(A) + 4E(B) | holds | none |
| 1.4(c) Check | one bit | e/2 = (0 + e)/2 | equality | none |
| 1.4(d) | γ = pflip(i, j, ·), π = translation by u | E ≤ 4·avg; Σ_j ≤ 4·res(chunks)·avg_j avg_u′ | holds | none |
| 1.5(a) Check | J = Bit, n = 1, f = [x₀ = j] | 1 against 1/2 | hypothesis needed | none |
| 1.5(b) | Y_t(i) = Z_t(m_t i) | Y_0(i) = X(m_0 m_0 i) = X(m_0 i); Y_t(m_t i) = Y_t(i); step at k = m_(t+1) i | holds | none |
| 1.5(c) Check | (0 1) then (1 2), both coins true | rw(2) = g(x₀)∘g(x₁): 2 ↦ 1 ↦ 0; left walk: 2 ↦ 2 ↦ 1 | as stated | none |
| 1.6(a)–(d) | identity seeds | (b): variance ≤ variance + 4ε; (d): variance ≤ 4·variance + 12·res(n)·ε | holds | none |
| 1.6(e), 1.7(a) | ε = W/(5000(1 + dim V)N) | 2(1 + dim V)ε·21N = 84W/10000; 6N(1 + dim V)ε = 12W/10000 | same budget as dim V = 1 | none |
| 1.7 | one step of the potential | 20T ≤ NE/5 + W/50; −u(t+1)E/2 ≤ −NE/2; 4ε·21N = 84W/10000; total ≤ u(t)T(t) + W; 21N·T(n) ≤ 2NW; 8/21 + 6/50 + 12/10000 = 0.502152 | contradiction, as stated | none |
| 1.7 Check (constant weight) | u ≡ N | 4·1.0004 + 0.12 + 0.0012 = 4.1228 | no contradiction, as stated | none |
| 1.8(a) | weights 1/2, 1/4, 1/4 | A_ren ≤ 2p, A_gate ≤ 4p, A_flip ≤ 4p; 8p; res(cols)·4p; 48p + 64·res(chunks)·p ≤ 200·res(chunks)·p | holds | none |
| 1.8(b) | p = 100r/res(cols)^10 | 800r/res(cols)^10 ≤ r/res(cols)⁸; 400r/res(cols)⁹; 20000·2^60·r ≤ 2^80·r; with cols^10 steps the gate bill is 400r/res(cols)⁸ | holds; Check right | none |
| 2.9(b) | 4 columns, S = {0}, T = {1}, p = (0 1) | pad_S: x₀, y₁, y₂, y₃; pad_T(ren(p)x, y): y₁, x₀, y₂, y₃ with σ_T = (0 1); y₀, x₀, y₂, y₃ with σ_T = 1 | q = p works; slot condition needed | none |
| 2.9(b) route | i ∈ p(S); i ∉ T | x(r, p⁻¹i); σ_T(i) ≥ \|T\| ≥ \|S\| so σ_S⁻¹σ_T(i) ∉ S and the entry is y(r, σ_T i) | holds | none |
| 2.10 soft comparison | const_0, const_0, const_1, const_(1+s) | 2s + s² ≤ (2 + 2s + s²)s + s = 3s + 2s² + s³ at t = 1/s | holds | none |
| 2.10 midpoint bound | (0, 1, 0, 1) and (0, 0, 1, 1) | 0 ≤ 1 − 4/4; 0 ≤ 0 − 0/4; quadGap(x, y, w, z) = 2e(x, y) + 2e(w, z) − quadGap(x, y, z, w) | sharp | none |
| 2.10(a) | Δ = T ∖ p(S) | δ and 4·res\|Δ\|·2^80·r, combined: 2δ + 8·res\|Δ\|·2^80·r | holds | none |
| 2.11 | budget | off(rounds) = β³ + 2β^53 ≤ β^100; blocks in [off t, off t + short) and [off t + short, off(t + 1)) | disjoint, as stated | none |
| 2.11(a) | blank_(S∪L) = blank_S for L off the deck | Y_t(cap(w, t + 1), S ∪ L, blank_S z) = Y_t(w, S ∪ L, z) | step and reading clauses hold | none |
| 2.12 | errors | res(rounds)·4φ = 4r/res(β)^950 ≤ δ; (b) 2δ + δ; (c) δ + δ; (d) 2δ + 8·res\|T ∖ S\|·2^80·r + δ | holds | none |
| 2.13(a)–(c) | bill ordering | (S∪C∪L, T∪C∪L, T∪C∪R, S∪C∪R) is the Γ of the midpoint bound; pot(0) ≤ 12δ + 2^85·res(β)³·r ≤ res(β)⁴·r; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | holds | none |
| 2.14(b)–(d) | constants | 8δ + 2^84·res(β³ + 2β^53)·r ≤ res(cols)·r/1000; 2(4/100 + 6/1000) + 0.02 = 0.112 < 1; (0.01 − 0.0006)/24 = 0.000391 ≥ 10⁻⁵ | holds | none |
| 2.14(d) | T = S | D = 0 | i ∉ T needed | none |
| 2.15(a) | {1, 2, 3}, A = {1}, L = {2} | (1 2) fixes 3 | holds | none |
| 2.15(b) | t = res(cols)⁴; non-run Y | 2r/res(cols)² + 6r/res(cols)⁴ ≤ r/res(cols); counterexample difference 1 > r/res(cols) | holds; run hypothesis needed | none |
| 2.15(c) | x = res(β) ≥ 10 | (x³ + 1)² ≤ 4x⁶; 4/x^39 + 6/x^100 ≤ 1/x^38 | holds | none |
| 2.16(c) | b = 10 | ε = 1/200, 2nε² ≥ 5000 = b⁴/2 > log 2 + 10; one-sided bounds times 2b give 1/b | follows from ApproximateNashEquilibria §3.1 | none |
| 2.16(c) Check | P uniform on {0, 1}, all samples 1 | −1/2 ≤ 1/b, +1/2 > 1/b | both signs needed | none |
| 2.16(b) | W = Π_K V | dim W = res\|K\| ≥ 1; e(Y_i, Y_i′)/dim W = avg_k | holds | none |
| 2.17 Rect and shapes | ({u, v}, {v}, ∅, {u}); all four cases of membership in a, d | S = {u}, T = ∅, A = {v}, B = ∅; in general a∖d ⊆ b, b ∩ (d∖a) = ∅ and c = T ∪ B follow from Rect (HyperfiniteLengthCategoriesPartVI §4.13(d)) | the shape is a shape | none |
| 2.17 orthonormal model | two columns | 1 + 1 + 1 + 1 − 2 − 2 = 0; 2 + 2 + 2 + 2 − 0 − 0 = 8 | as stated | none |
| 2.17(b) | constants | r/10⁵ − δ ≥ r/10⁶; 13δ + 2^85·res\|S\|·r ≤ 2^100·r·(res\|S\| + 1); 3δ, 4δ, r/res(β)^38 + 6δ ≤ μ | holds | none |
| 2.17(c) against the library | OAI26lib line 27 to line 43 (structure Raw) and line 175 to line 181 (raw) | the same nine fields and the same hypotheses ledgerD ≤ G, Gossip, NoPort | README and library agree | none |

## Supplier citations

HyperfiniteLengthCategories and its Parts II, III, IV and VI and ExtractionOfGaussianFlags are read in their accepted designs on the board (`packages/<Name>/design/README.md`); SamplingFromExpandingNets and ExtractionOfGaussianFlagsPartII at the heads of their open pull requests; ApproximateNashEquilibria on main; CATZeroSpaces §1.4 is this package's addition.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §1.1 | yes | yes | clocks, q = 2^L |
| 1.1 | SamplingFromExpandingNets §1.2 | yes | yes | (b) decks |
| 1.1 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes | yes | testable: internally finite with \|A\|ₕ ≤ H^n |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | (d) moderate, (e) testable as \|I\|ₕ ≼_H 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) small at G implies small at G′ ≥ G |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | (a) log 2 ≤ 1; (c) v(QS_i) equivalent to Q_i; (d) Slack_0 = Q_K, 1 ≺_(Slack_j) Slack_i for i < j, Cloud_i below the horizon for i > 0; (f) HPerm |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (e) bits, packets, tapes |
| 1.2 | SamplingFromExpandingNets §1.1 | yes | yes | d = res q |
| 1.2 | SamplingFromExpandingNets §1.6 | yes | yes | (a)–(c); Port with \|J\|ₕ = 2^s |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | (b) laws of ≤ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) lifts |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b), (d) |
| 1.3 | SamplingFromExpandingNets §2.8 | yes | yes | the display; (d) d² ≤ dim V within [0, 1] |
| 1.3 | CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations) | yes, the unit this package adds as §1.4 | yes | (ii)–(iii); 1.3 proves its residue forms directly |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | (c) square roots |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) reindexing |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (d) exact additive telescoping over internal predicates |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (a) triangle, (b) CN, (c) quadGap ≥ 0 |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b) Σ_s c = res(card s)·c, (c), (d) |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (e) sew, align |
| 1.5 | SamplingFromExpandingNets §1.2 | yes | yes | (b) write, cap, the refreshing law, the average over Bit |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) Gossip, same quantifiers as the contract |
| 1.6 | SamplingFromExpandingNets §1.6 | yes | yes | (a) nets, variance, edge |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 1.6 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) propagation, as the contract states it |
| 1.6 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| 1.7 | SamplingFromExpandingNets §1.1 | yes | yes | (a) 1 ≺ d, so d ≥ 1000 |
| 1.7 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | ≤ₐ_d |
| 1.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | res |
| 1.7 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d); see R01 for what is missing |
| 1.8 | SamplingFromExpandingNets §1.2 | yes | yes | (b) the average over Bit; see R01 |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes | yes | res multiplicative on moderate elements |
| 1.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b), (d) |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | (c)–(d) |
| 1.8 | ExtractionOfGaussianFlags §2.5 | yes | yes | (c) NoPort, the three clauses used |
| 1.8 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| 2.9 | SamplingFromExpandingNets §1.2 | yes | yes | (a) balanced maps |
| 2.9 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (e) "preserves", "pure" |
| 2.10 | SamplingFromExpandingNets §2.8 | yes | yes | (a) both recalled inequalities, with the constants 2, 2 and 6, 4 |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 2.10 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (a), (c) d(mid(X, Z), mid(Y, W))² ≤ quadGap(X, Y, Z, W)/4 |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.11 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a) |
| 2.11 | ExtractionOfGaussianFlags §2.5 | yes | see the question above | as the filed text lists it |
| 2.11 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 2.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (b) the two-pair bound |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) |
| 2.13 | SamplingFromExpandingNets §1.2 | yes | yes | (b) |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) exchange of averages |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (e) telescoping over [n] |
| 2.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b)–(d) |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | (d) |
| 2.15 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (b) f(i) ≤ Σ_s f for f ≥ 0 |
| 2.16 | SamplingFromExpandingNets §2.8 | yes | yes | (d) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes, on main | yes | values in [0, 1], strict `Real.log \|J\| < 2kε²`, support condition, one-sided bound: exactly what the route of (c) uses |
| 2.16 | HyperfiniteLengthCategories §2.5 | yes | yes | transfer |
| 2.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | (b) |
| 2.16 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | (c) moderate bound |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.10 | yes | yes | (b) internal measures |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.11 | yes | yes | (c)–(d) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (a), (b), (d) avg = uniform residue expectation; see R01 for §2.6 |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.17 | yes | yes | (d) dim Π = Σ dim over a G-small index |
| 2.16 | HyperfiniteLengthCategoriesPartVI §4.11 | yes | yes | (b) d(pi x, pi y)² = Σ_i d(x_i, y_i)², G-small index |
| 2.16 | ExtractionOfGaussianFlags §2.4 | yes | yes | (b) W^J for J small at ledgerD and at G |
| 2.17 | SamplingFromExpandingNets §1.2 | yes | yes | (a) |
| 2.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | (d) |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | (d) Rect, (e) |
| 2.17 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks |
| 2.17 | ExtractionOfGaussianFlags §2.5 | yes | yes | (c) |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | (c) |

Compared-only citations, opened and found to say what the Comparison lines say: MetricPoincareInequalities §§2.5(b), 2.6(b), 2.7(a) and 3.9(c)(iv) (constants 16 and 3); SamplingFromExpandingNets §§2.8(c) and 2.9(b)(i)–(ii) (its walk applies the steps in increasing order); ArithmeticTensorProductFormulaPartV §4.1(a).

The dependency check:

```text
depcheck: 158 roadmaps, 830 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Neither check reads the notions a statement names, which is why R01 does not show in them.

## Headline theorems and padding

Headlines: the power law (1.7), the charge theorem (1.8(b)), the raw cube theorem (2.17(c)), two-sided sampling (2.16(a), 2.16(c)). The first three and 2.16(a) need scales, residue fields, length categories, flags, nets, ports, stacks and the gossip property, none of which is in the pinned Mathlib or Tau Ceti (the suppliers are designs and open pull requests); the module docstring names each with its carriers. 2.16(c) is statable and stated. It is not padding: it does not follow by one tactic or one library lemma (it needs ApproximateNashEquilibria §3.1, itself a roadmap target absent from the pinned Tau Ceti, applied to 2\|I\| rescaled functions). No definition, no `set_option`, no sorry'd data, `theorem` throughout, also in the addition's Lean file.

## Ownership

Two-sided sampling: ObstructionToMixing §4.20 derives a two-sided bound inline from ApproximateNashEquilibria §3.1 and states no such target; no roadmap on main or open states 2.16(c). The averaged inequality for commuting permutations: stated nowhere on main or in an open roadmap; the abelian case is the addition of ArithmeticTensorProductFormulaPartV (C03). The Lean names `exists_sample_abs_sub_tsum_le`, `averaged_quadrilateral_of_commute` and `averaged_quadrilateral_prod_le_sum` are declared in no other roadmap I could read.

## Beyond the filed text

The clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) (every object), 2.16(c) as a clause of its own with its Lean statement, the Checks, the Comparison lines, the Conventions on words with two meanings, and clauses (i) and the Checks of the supplier addition. All were checked as above and are true.

## Doubts about the filed text

None.

## Verified sound

- Declarations read: 1 of `Suggested.lean` and 2 of the addition; elaborated type of the first compared with 2.16(c).
- Targets read: all 17 sections with every lettered clause (51 lettered clauses), the Conventions, both Examples and Dependencies blocks, the consumers, scope and contracts, and the addition's unit with its five clauses and three Checks.
- Checks tested: 37 README Checks and 3 of the addition, each recomputed (table above); none false, none vacuous.
- Locators verified: 9 of OAI26TSF (Section 13 on p. 348, OAI26TSF line 17357; Theorem 13.5 with its title on p. 350, OAI26TSF line 17455; §13.2.2 and Definition 13.10 on p. 354, OAI26TSF line 17673 and line 17676; the walk, truncation and matchings on p. 356, OAI26TSF line 17742 to line 17758; §13.2.3 from p. 356, cost bounds, telescoping and the lower bound E(1) ≳ V/k on p. 357, OAI26TSF line 17799, line 17823 and line 17835; §13.2.4 on p. 358, OAI26TSF line 17868), one of them off by a page (C02); and all 17 OAI26lib locators: each of the roughly 200 declaration names the sections list occurs as a declaration in the file named for it, and the statements of raw, Raw, charge, Charge, power_law, the two forms of empirical and freeze agree with 2.17, 1.8, 1.7 and 2.16 hypothesis by hypothesis.
- Pinned declarations: `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`; finite source, any target, as the contract says), `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm`, `Nat.factorial_le_pow`, `Finset.expect`, `PMF.support`: all present at the pin in the files named.
- Sibling citations checked: 79 rows above and 7 compared-only citations; the consumers' use of this roadmap (ExtractionOfGaussianFlagsPartIV cites §§1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17, as the consumer entry says).
- Merge order: every supplier is on main or earlier in the order; no cited roadmap is on the list of roadmaps never to cite.
- Policy: no pull-request number, process narrative, machine path, gap or "must provide" in the README, the Lean files, the unit or the manifest; the pull request changes only the package folder and its addition.
- Filed text: 17 sections compared (with the scope, conventions and sources paragraphs); departures: R01.

## Not verifiable

- No Lean was run in this pass. That `Suggested.lean` and the addition's two declarations elaborate rests on the package's own record; I read the binders and the pinned instances (`IsStrictOrderedRing.toCharZero`, `DivisionSemiring.toNNRatAlgebra`) only.
- HyperfiniteLengthCategories, its Parts II, III, IV and VI and ExtractionOfGaussianFlags exist only as accepted designs on the board, neither on main nor as open pull requests. Their section ids and clause letters are those of the designs and may still move when they are packaged.
- That the library's declarations are "proved with closed terms" was checked textually only (no `sorry` or `axiom` in Raw.lean, Power.lean, Charge.lean and Empirical.lean); nothing was built.
- Legality and internality of the families the routes construct (the maps m, a, b of 1.6 and 2.11, an internal g equal to gen_f) rest on the closure rules of HyperfiniteLengthCategories §§4.9–4.12, which I did not recheck clause by clause.

## Source issues

- none

Source independence: 16 passages compared with 2 sources (the Comparison lines of 1.8, 2.13, 2.14 and 2.17 and the scope sentence against OAI26TSF §§13.1–13.2.4; the definitions of a charge and a raw cube, the statements of 1.7, 2.16 and 2.17(c) and the Lean docstring against the docstrings and statements of OAI26lib), none shared beyond formulas and the three-word title of Definition 13.10; largest share OAI26lib, 17 of 26 locators; contents compared with OAI26TSF (3 subsections against 17 sections): independent; against OAI26lib the 17 sections group its 30 files in their import order, as the filed text's §§1–17 fix and as the needs force except for the places of 1.3, 1.5, 2.14 and 2.16 (see the human reviewers' section).
Research link: The power law is the witness form of a metric Poincaré inequality along a lazy walk (MetricPoincareInequalities §3.9(c)(iv)); 2.16(c) is the sampling theorem of Lipton–Young and Althöfer in two-sided form (ApproximateNashEquilibria §3.1); the raw cube is a step toward OAI26TSF Theorem 13.5 (OpenAI, 2026, unrefereed). Rests on the README's Comparison lines and on OAI26TSF §13, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the power law, charge theorem, raw cube theorem and sampling, all carried by openai/math (Power.lean, Charge.lean, Kayak/Raw.lean, Empirical.lean, opened; unrefereed). Field: mathematics (metric geometry, nonstandard analysis). The sources' author is OpenAI, not the pull request's author.

## For the human reviewers

- **Licence.** `exists_sample_abs_sub_tsum_le` in `Suggested.lean` has the hypotheses, several binder names (b, hb, f, n, hn, x) and the conclusion's shape of `empirical` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Empirical.lean (Apache-2.0 per the manifest), with `PMF` for the library's `FProb`.
- **Licence.** Sections 1.1–1.8 correspond in order to the files of the library's folder XTR/Current and 2.9–2.17 to XTR/Kayak with Empirical.lean, one to three files each; the filed text fixes these sections, so a reviewer cannot ask for another arrangement without departing from it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f074876657bd65f3708dff8fe037fac1cf2afeac", "job": "RT-ExtractionOfGaussianFlagsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
