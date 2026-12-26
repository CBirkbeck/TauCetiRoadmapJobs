<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46671#issuecomment-8101972058 -->
Red team round 2 pass a (claude) of 13c47a1

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (the Comparison lines of 1.8, 2.13, 2.14 and 2.17 and the Scope sentence against OAI26TSF §13; the statements of 1.7, 1.8, 2.16 and 2.17, the Lean docstring and two definitions against the declarations and docstrings of OAI26lib), and by word runs the whole package against the 7345 words of OAI26TSF §13 and the docstrings of the 30 library files: none shared beyond two runs of seven common words that the mathematics forces; largest share OAI26lib, 33 of 40 locators; contents compared with OAI26TSF (three subsections against 17 sections): independent; against OAI26lib the 17 sections group its 30 files in their import order, as the filed text fixes and as the needs force (1.2 ← 1.1, 1.4 ← 1.3, 1.6 ← 1.3 and 1.5, 1.7 ← 1.2 and 1.6, 1.8 ← 1.7, 2.10 ← 2.9, 2.12 ← 2.10 and 2.11, 2.13 ← 2.12, 2.15 ← 2.13, 2.17 ← all), see the human reviewers' section.

**Research link:** The charge and raw cube theorems are the first steps of the formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026, unrefereed), used there toward finiteness of Tate–Shafarevich groups; the power law is a Poincaré-type inequality along lazy walks. Rests on the README's Summary and on OAI26TSF §13, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection (OAI26lib `power_law`, `charge`, `raw`, `empirical`, opened; OAI26TSF, unrefereed, read from openai/math), which meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics (metric geometry, nonstandard analysis). The cited authors (OpenAI) do not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every finding and correction of round 1 is repaired at this head, or settled for a reason that I checked and that holds; no repair introduced an error. The full pass was run again: every statement, route and Check of 1.1–2.17 and of the unit added to CATZeroSpaces was recomputed, every supplier section was opened where it stands today (three of them have moved to new heads since round 1), all 244 declaration names of the locator lines were matched against the formal library's files, and the filed text was compared section by section. No finding (P1 or P2). One small correction and two format notes, none blocking.

## Round 1, finding by finding

| Round-1 remark | State at this head | Witness |
| --- | --- | --- |
| pass b, F01 (P2): 1.7, 1.8 and 2.16 leave out supplier sections their statements use and the filed text lists | repaired | 1.7 *Needs:* now reads "SamplingFromExpandingNets §§1.1 and 1.6" and its Dependencies entry "ExtractionOfGaussianFlagsPartII §§1.2 and 4.15"; 1.8 reads "SamplingFromExpandingNets §§1.1, 1.2 and 1.6" in both places; the entry of 2.16 reads "HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 4.10, 4.11 and 4.12". Each section exists and states what is used (table below). Filed §§7, 8, 16 of board issue 42165 list exactly these. |
| pass a, C01: CATZeroSpaces §1.4 listed as "used" though the routes prove the residue forms themselves | repaired | Scope list: "CATZeroSpaces §1.4 (the finite form of the third claim of 1.3(c) and of 1.3(d); the routes of 1.3 prove the residue-average forms directly)". True: clause (iii) at h² = 1 is E(gh) ≤ E(g) + E(h), and in 1.3(d) the η_j commute pairwise with γ(J) their product. |
| pass a, C02 and pass b, C03: the Comparison of 1.3 attributes "clause (iv)" to ArithmeticTensorProductFormulaPartV; clause (iv) of the unit restates that roadmap's own addition | repaired in the README; the unit is unchanged, for a reason that holds | The Comparison now says that ArithmeticTensorProductFormulaPartV §4.1(a) cites "the section on the averaged quadrilateral inequality for translations, with real values, that ArithmeticTensorProductFormulaPartV adds at the end of CATZeroSpaces Layer 1". Clause (iv) stays: it is a filed clause (§3), and CATZeroSpaces on main ends Layer 1 at 1.3 (I opened it), so nothing on main states it. What remains is N01 below. |
| pass a, C03: no needs name HyperfiniteLengthCategoriesPartIII and PartIV | repaired | The Dependencies entries of 1.2, 1.3, 1.5 and 2.16 now carry "HyperfiniteLengthCategoriesPartIII §§2.4 and 3.9" and "HyperfiniteLengthCategoriesPartIV §§1.2–1.4", and the closing clauses of those *Needs:* lines name both roadmaps. Every other section with flags reaches 1.3. |
| pass a, N01: two additions take CATZeroSpaces §1.4 | settled as not actionable; the reason holds | 1.4 is the next free id on main today; see N01. |
| pass a, N02: needs that omit what a section uses | repaired, one item of the same kind left | 2.12 and 2.14 now need 2.9, 2.15 needs 2.11, 1.5–1.7 name the constant iterCap, 2.11–2.15 and 2.17 list HyperfiniteLengthCategoriesPartII §§2.6 and 5.14. Left: N02 below (2.17 and 1.1). ExtractionOfGaussianFlags §2.5 stays in the entry of 2.11 as filed (§11). |
| pass b, C01: status line of 1.7 | repaired | "the statement before (a) proved in the collection's Lean development"; the library's `power_law` has the binder `dim : V.dim = 1` (OAI26lib Current/Power.lean, declaration power_law). |
| pass b, C02: page of the Euclidean model | repaired | "§13.2.4 (pp. 358–359)" in the Comparison of 2.17, in References and in the manifest; §13.2.4 begins at OAI26TSF line 17868 on p. 358 and the page marker of p. 359 is at line 17889. |
| pass b, N01: docstring and Summary at different generality | repaired | The module docstring now ends the power-law bullet with "README 1.7(a) states the same for every object, without `dim V = 1`". |

New errors from the repair: none. The 34 changed README lines are needs lines, Dependencies entries, the Comparison of 1.3, the status of 1.7, two page locators and one Scope parenthetical; every added citation is to a section that exists and states what is used, every added own edge points to an earlier section (2.9 → 2.12, 2.9 → 2.14, 2.11 → 2.15), and both checks below are clean.

## C01 — The Conventions say that the other parts cite this roadmap's sections as §1–§17, but the parts that can be read cite them as §k.N

The first sentence of the Numbering convention (line 20) reads "The other parts of the family cite this roadmap's sections as §1–§17 with clause letters". A reader who then looks for "§17(c)" in the neighbours does not find it: ExtractionOfGaussianFlags at its open head writes "ExtractionOfGaussianFlagsPartIII §2.17(c)" (its 2.7, Comparison, and its consumer entry), and ExtractionOfGaussianFlagsPartIV at its open head cites "ExtractionOfGaussianFlagsPartIII §§1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17", using "§17(c) of the third part" only as the family's short name in its own numbering note. The mapping the convention gives (section N is k.N, clause letters kept) is right and is what those roadmaps use. The sentence would be exact as "The family's short references number this roadmap's sections §1–§17, with clause letters; the other parts cite them as k.N".

## N01 — CATZeroSpaces §1.4 is the id of this package's unit and of the section that the open pull request of ArithmeticTensorProductFormulaPartV adds

Both add a section 1.4 to Layer 1 of CATZeroSpaces (that pull request's is "The averaged quadrilateral inequality", for translations of a finite abelian group with real values; I opened it at its head): the second to merge renumbers its addition and its citations. Here those are the citations "CATZeroSpaces §1.4" in the Comparison of 1.3, the Dependencies of Layer 1, the Scope list and the contracts, and the two docstrings of the unit's Lean file.

## N02 — The route of 2.17(a) uses 1.1(a), and §1.1 is not among the needs of 2.17

"I = masks × vertices (a type with air, 1.1(a))" stands in the route of 2.17(a); the *Needs:* line of 2.17 and its Dependencies entry list 1.8 and 2.9–2.16, while 2.11 lists 1.1 for the same use. It is reached through 1.8 and 2.16, so no order changes. Adding "1.1" to both would complete the round-1 repair of this kind.

## The adversarial pass

Declarations of `Suggested.lean` and of the unit's Lean file, with their context (no section `variable` in either file):

| declaration | binders and instances | README statement | compared |
| --- | --- | --- | --- |
| `exists_sample_abs_sub_tsum_le` | `{I J : Type*} [Fintype I] (P : PMF J) (hP : P.support.Finite) {b : ℝ} (hb : 10 ≤ b) (f : I → J → ℝ) (hf : ∀ i, ∀ j ∈ P.support, \|f i j\| ≤ b) (hI : Real.log (Fintype.card I) ≤ b) {n : ℕ} (hn : b ^ 8 ≤ n)`; conclusion `∃ x : Fin n → J, (∀ k, x k ∈ P.support) ∧ ∀ i, \|(∑ k, f i (x k)) / n − ∑' j, (P j).toReal * f i j\| ≤ 1 / b` | 2.16(c) | same hypotheses and conclusion; the elaborated type recorded for this head has every binder; I empty: `Real.log 0 = 0 ≤ b`, the conclusion asks only for points of the support, which is nonempty; n ≥ 10⁸ > 0, so no division by zero |
| `averaged_quadrilateral_of_commute` (unit) | `[Field K] [LinearOrder K] [IsStrictOrderedRing K] [Fintype S] [Nonempty S]`, `hsymm`, `hquad`, `Commute g h` | unit (ii) | same; `(g * h) x = g (h x)`, the points x, gx, ghx, hx of the route |
| `averaged_quadrilateral_prod_le_sum` (unit) | as above, a list `l` with `l.Pairwise Commute`, `∀ h ∈ l, h * h = 1`, `l ≠ [] ∨ ∀ x, D x x = 0` | unit (iii) | same; l = [h, h]: E(1) ≤ 2E(h) follows from (ii) at g = h; l = []: needs the diagonal, as the third Check shows |

Statements, with the instances tried and the values on each side:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Γ and its cyclic order | x = const_0, y = const_1, dim V = 1 | Γ(x, y, y, x) = 1 + 0 + 1 + 0 − 1 − 1 = 0; Γ(x, y, x, y) = 4·1 − 0 − 0 = 4 | true | none |
| Conventions, direction of ren | three columns, p = (0 1 2), a 1 in column 0 | column p(0) = 1; the other reading gives p⁻¹(0) = 2 | true | none |
| Sizes, (S1)–(S3) | the supplier's sequence: Slack_0 = Q_K, 1 ≺_(Slack_j) Slack_i for i < j, Cloud_i below the horizon for i > 0 | β = Slack_700000000 lies below Slack_680000000 = iterCap, Slack_1 and Slack_0 by the gap; cols·chunks = β^100·2^60·β^1000 = 2^60·ℓ | true | none |
| 1.1(a)–(c) | exponents of the cardinalities; the Check with n = 2^20·ℓ | \|Gen\|ₕ = 2·cols!·2·cols·chunks·2^height ≤ 2^(2 + cols² + cols + 2·height) ≤ 2^(3·height); h = 2^60·β^1600, s ≤ 4·β^1600, 2^40·s ≤ 2^42·β^1600 ≤ h; longer walk: 2^40·s > 2^60·β^1600 = h | true | none |
| 1.2 | \|J\| = 1 with s = 0 (t = 0, K = [1]); J of three points padded to [4] | t ≤ s, \|J\| ≤ 2^t ≤ 2\|J\|; avg_J f = 1/3 ≤ 2·(1/4); Port of the supplier asks \|seeds\| = 2^t with 2^40·t ≤ h, met | true | none |
| 1.3(a), third and fourth claims | a = d(x, y) ≤ 1, b = d(z, w); dim V = 4 with x = z = const_0, y = const_1, w = const_(1−t) | a² − b² = 2a(a − b) − (a − b)² ≤ 2ε; at dim V = 4: 8t − 4t² > 4t = 2ε, and ≤ 10t = (1 + 4)·ε | true; (f) needed and true | none |
| 1.3(b) | X = (const_0, const_1), g the swap, ε = 0 | variance(X) = 1/2, E_X(g) = 1, variance(Y) = 0 = 1/2 − 1/2; first claim 2A + 4·variance(Y) + 4A | true, sharp | none |
| 1.3(c)–(e) | three points on a line with the transpositions (0 1), (1 2); the square with two flips | E(g) = E(h) = 2/3, E(gh) = 2 > 4/3 and ≤ 8/3; square: 2 = 1 + 1; (e): E(g) ≤ 2E(γ(πj)) + 2E(γ(j)), averaged 4·avg | true | none |
| 1.4(a)–(d) | E(ABA⁻¹); one bit; S = ∅; U or R empty | 2(2E(A) + 2E(B)) + 2E(A) = 6E(A) + 4E(B); variance = e(X_0, X_1)/2 = avg_a E(flip a); res(0)·b = 0 | true | none |
| 1.5(a)–(c) | J = Bit, n = 1, f(x, j) = [x_0 = j]; I = {0, 1, 2} with two transpositions | 1 against 1/2 without the truncation hypothesis; rw(2) sends 2 ↦ 1 ↦ 0, the left walk 2 ↦ 2 ↦ 1; in (b), Y_t(i) = Z_t(m_t i) with gossip maps m_t∘a_t, m_t∘b_t gives the three clauses | true | none |
| 1.6(a)–(e) | identity seeds; the recursion for f(t, j) | (a): Y_t(cap(x, t + 1), ·) = Y_t(x, ·) and cap(x, t + 1)_t = x_t give the step; (d) at identity seeds: variance ≤ 4·variance + 12·res(n)·ε | true | none |
| 1.7 and 1.7(a) | the potential u(t) = N + 20t; n = 1; constant weight | step: W/50 + 84W/10000 ≤ W; 21N·T(n) ≤ 2NW; 8/21 + 6/50 + 12/10000 = 0.502152 < 1; (a): 2(1 + dim V)·ε·21N = 84W/10000 and 6N(1 + dim V)ε = 12W/10000 with ε = W/(5000(1 + dim V)N) | true | none |
| 1.8(a), (b) | constant energies a, b, c; the three bills | a/2 + b/4 + c/4; 8p = 800r/res(cols)^10; 400r/res(cols)⁹; 48p + 64·res(chunks)·p ≤ 200·res(chunks)·p = 20000·2^60·r ≤ 2^80·r | true | none |
| 2.9(a)–(c) | four columns, S = {0}, T = {1}, p = (0 1) | pad_S: x_0, y_1, y_2, y_3; pad_T∘act(ren p): y_1, x_0, y_2, y_3; q = p; with σ_T = 1: y_0 appears and no q exists | true | none |
| 2.10, soft comparison and midpoint bound | x = z = const_0, y = const_1, w = const_(1+s); the two sharpness instances; the Euclidean identity | 2s + s² ≤ 3s + 2s² + s³ at t = 1/s; 1 − 4/4 = 0 and 0 − 0 = 0; quadGap(x, y, w, z) = 2e(x, y) + 2e(w, z) − quadGap(x, y, z, w), term by term | true | none |
| 2.10(a), (b) | Δ = ∅; the factor in D(X∘u, X∘v) | 2 + 2 = 4 flips averages, then 2δ + 8·res(\|Δ\|ₕ)·2^80·r | true | none |
| 2.11 | w_t = (0, 0); column budget; blank_(S∪left) = blank_S | β³ + 2β^53 ≤ β^100; the step at empty blocks is a midpoint of a flag with itself | true | none |
| 2.12(a)–(d) | errors over t ≤ rounds | res(rounds)·4φ = 4r/res(β)^950 ≤ δ; (b) 2δ + δ; (c) δ + δ; (d) 2δ + 8·res·2^80·r + δ | true | none |
| 2.13(a)–(c) | the last road; the budget | bill is Γ at (S∪C∪L, T∪C∪L, T∪C∪R, S∪C∪R), the order the midpoint bound needs; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | true | none |
| 2.14(a)–(d) | T = S; the constants | 2(4/100 + 6/1000) = 0.092, plus at most 0.02; (0.01 − 0.0006)/24 = 0.000391 ≥ 10⁻⁵; at T = S the left side is 0 | true | none |
| 2.15(a)–(c) | {1, 2, 3} with A = {1}, L = {2}; the false run of the third Check | 2/x² + 6/x⁴ ≤ 1/x; (x³ + 1)²/x^45 + 6/x^100 ≤ 1/x^38 for x ≥ 10; false run: difference 1 > r/res(cols) | true | none |
| 2.16(c) and the Lean statement | b = 10, n = 10⁸, \|I\| = e^10; I empty; P uniform on {0, 1} with the constant sample 1 | log(2\|I\|) ≤ 10.693 < 5000 = b⁴/2 ≤ 2nε²; one-sided 1/2 − 1 ≤ 1/b, two-sided 1/2 > 1/b | true | none |
| 2.16(a), (b) | K = [n], dim V = 1 | dim W = res(\|K\|ₕ) ≥ 1; e(Y_i, Y_i′)/dim W = avg_k e(F(i, x_k), F(i′, x_k)); K small at ledgerD and at G, as the supplier's closure of stacks under powers asks | true | none |
| 2.17 (prints, raw cubes, (a)–(c)) | Rect({u, v}, {v}, ∅, {u}); the eight column patterns of a rectangle; the orthonormal model | shape S = {u}, T = ∅, A = {v}, B = ∅; for the patterns 1111, 1001, 0110, 1100, 0011 the four unions give back a, b, c, d; gaps 0 and 8; r/100000 − δ ≥ r/10⁶, 13δ + 2^85·res·r, 3δ, 4δ, r/res(β)^38 + 6δ ≤ μ | true | none |
| unit (i)–(v) and its Checks | three points; the square; D ≡ 1; l = [h, h] | the diagonal from gx to hx sums to E(hg⁻¹) = E(gh⁻¹); 2 > 4/3; 2 = 1 + 1; E(1) = 1 > 0 | true | none |

Wrong models excluded: the left-composed walk (1.5, second Check, used in 1.6(c)), the inverse reading of ren (Conventions), a non-slot σ_T (2.9, second Check), a one-sided sample (2.16, second Check), a non-rectangle quadruple (2.17, first two Checks), a run not started at X∘pad (2.15, third Check).

## Headline theorems and padding

Headlines: the power law (1.7, 1.7(a)), the charge theorem (1.8(b)), the raw cube theorem (2.17(c)), two-sided sampling (2.16(a), 2.16(c)). The first three and 2.16(a) need scales, residue fields, length categories, flags, nets, ports, stacks and the gossip property; none is in the pinned Mathlib or Tau Ceti, and the module docstring names each with its carriers. 2.16(c) is statable and stated. It is no padding: it needs a concentration bound and a union bound over 2|I| functions, and no pinned declaration states it. No definition, no `set_option`, no sorry'd data, `theorem` throughout, in the unit's Lean file too.

## Supplier citations

The *Needs:* lines name SamplingFromExpandingNets, ApproximateNashEquilibria and CATZeroSpaces with their sections and point to the layer's Dependencies entry for the others; the table has one row for each citation of each entry. SamplingFromExpandingNets, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartII were read at the heads of their open pull requests (the last two have moved since round 1, and ExtractionOfGaussianFlags is now an open pull request, no longer only a design); HyperfiniteLengthCategories and its Parts II, III, IV and VI in their designs on the board; ApproximateNashEquilibria and CATZeroSpaces on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes | clocks, q = 2^L, d = res q, 1 ≺ d (a) |
| 1.1 | SamplingFromExpandingNets §1.2 | yes, open head 095dbb5 | yes | balanced maps (a); decks, write, cap, refreshing, average over Bit (b) |
| 1.1 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes, design on the board | yes | the horizon and testable types |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes, design on the board | yes | moderate and tiny (d); testable iff below the horizon (e) |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 1.2 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes | clocks, q = 2^L, d = res q, 1 ≺ d (a) |
| 1.2 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes | nets, variance, edge (a); expansion (b); Port with |J| = 2^s (c) |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes, design on the board | yes | laws of the comparison relations, (b) |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | yes, design on the board | yes | lifts of legal families (b); small types (d) |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, design on the board | yes | length categories at a scale |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, design on the board | yes | objects, Sub, dim |
| 1.2 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, design on the board | yes | flags, within [a, b], const_a (c) |
| 1.2 | HyperfiniteLengthCategoriesPartIV §1.3 | yes, design on the board | yes | cutwise operations |
| 1.2 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, design on the board | yes | + and scale (d) |
| 1.3 | SamplingFromExpandingNets §2.8 | yes, open head 095dbb5 | yes | display; gap inequalities (a); d² ≤ dim V within [0, 1] (d) |
| 1.3 | CATZeroSpaces §1.4 | yes, this package's unit | yes | finite form of 1.3(c) third claim and 1.3(d); the route of 1.3 proves the residue forms itself |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes, design on the board | yes | exact telescoping over predicates (d, case F = G) and over [n] (e) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, design on the board | yes | length categories at a scale |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, design on the board | yes | objects, Sub, dim |
| 1.3 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, design on the board | yes | flags, within [a, b], const_a (c) |
| 1.3 | HyperfiniteLengthCategoriesPartIV §1.3 | yes, design on the board | yes | cutwise operations |
| 1.3 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, design on the board | yes | + and scale (d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, design on the board | yes | d(X, Y)² through pair (b) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 1.5 | SamplingFromExpandingNets §1.2 | yes, open head 095dbb5 | yes | balanced maps (a); decks, write, cap, refreshing, average over Bit (b) |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, design on the board | yes | length categories at a scale |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, design on the board | yes | objects, Sub, dim |
| 1.5 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, design on the board | yes | flags, within [a, b], const_a (c) |
| 1.5 | HyperfiniteLengthCategoriesPartIV §1.3 | yes, design on the board | yes | cutwise operations |
| 1.5 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, design on the board | yes | + and scale (d) |
| 1.5 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, design on the board | yes | d(X, Y)² through pair (b) |
| 1.5 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head 52c3d51 | yes | Gossip (c), n ≤ iterCap, as the contract |
| 1.5 | ExtractionOfGaussianFlags, Conventions | yes, open head 3e066a8 | yes | iterCap = Slack_680000000 in the table of constants |
| 1.6 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes | nets, variance, edge (a); expansion (b); Port with |J| = 2^s (c) |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.6 | ExtractionOfGaussianFlagsPartII §1.2 | yes, open head 52c3d51 | yes | propagation (d), same hypotheses as the contract |
| 1.6 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head 52c3d51 | yes | Gossip (c), n ≤ iterCap, as the contract |
| 1.6 | ExtractionOfGaussianFlags, Conventions | yes, open head 3e066a8 | yes | iterCap = Slack_680000000 in the table of constants |
| 1.7 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes | clocks, q = 2^L, d = res q, 1 ≺ d (a) |
| 1.7 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes | nets, variance, edge (a); expansion (b); Port with |J| = 2^s (c) |
| 1.7 | HyperfiniteLengthCategoriesPartII §1.1 | yes, design on the board | yes | laws of the comparison relations, (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 1.7 | ExtractionOfGaussianFlagsPartII §1.2 | yes, open head 52c3d51 | yes | propagation (d), same hypotheses as the contract |
| 1.7 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head 52c3d51 | yes | Gossip (c), n ≤ iterCap, as the contract |
| 1.7 | ExtractionOfGaussianFlags, Conventions | yes, open head 3e066a8 | yes | iterCap = Slack_680000000 in the table of constants |
| 1.8 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes | clocks, q = 2^L, d = res q, 1 ≺ d (a) |
| 1.8 | SamplingFromExpandingNets §1.2 | yes, open head 095dbb5 | yes | balanced maps (a); decks, write, cap, refreshing, average over Bit (b) |
| 1.8 | SamplingFromExpandingNets §1.6 | yes, open head 095dbb5 | yes | nets, variance, edge (a); expansion (b); Port with |J| = 2^s (c) |
| 1.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 1.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 1.8 | ExtractionOfGaussianFlags §2.5 | yes, open head 3e066a8 | yes | no port (c): dim 1, id + id injective, clock with q ledgerD-moderate, v(ledgerD) below a power of q |
| 1.8 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head 52c3d51 | yes | Gossip (c), n ≤ iterCap, as the contract |
| 2.9 | SamplingFromExpandingNets §1.2 | yes, open head 095dbb5 | yes | balanced maps (a); decks, write, cap, refreshing, average over Bit (b) |
| 2.9 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 2.9 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 2.10 | SamplingFromExpandingNets §2.8 | yes, open head 095dbb5 | yes | display; gap inequalities (a); d² ≤ dim V within [0, 1] (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.10 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 2.11 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 2.11 | ExtractionOfGaussianFlags §2.5 | yes, open head 3e066a8 | yes | no port (c): dim 1, id + id injective, clock with q ledgerD-moderate, v(ledgerD) below a power of q |
| 2.11 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head 52c3d51 | yes | Gossip (c), n ≤ iterCap, as the contract |
| 2.12 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 2.12 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | yes, open head 52c3d51 | yes | propagation (d), same hypotheses as the contract |
| 2.13 | SamplingFromExpandingNets §1.2 | yes, open head 095dbb5 | yes | balanced maps (a); decks, write, cap, refreshing, average over Bit (b) |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 2.13 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.13 | yes, design on the board | yes | exact telescoping over predicates (d, case F = G) and over [n] (e) |
| 2.13 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 2.14 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 2.14 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.14 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes, open head 52c3d51 | yes | propagation (d), same hypotheses as the contract |
| 2.15 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 2.15 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 2.16 | SamplingFromExpandingNets §2.8 | yes, open head 095dbb5 | yes | display; gap inequalities (a); d² ≤ dim V within [0, 1] (d) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes, main | yes | one-sided, values in [0, 1], strict log bound, support condition |
| 2.16 | HyperfiniteLengthCategories §2.5 | yes, design on the board | yes | transfer and the quotation |
| 2.16 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 2.16 | HyperfiniteLengthCategoriesPartII §2.7 | yes, design on the board | yes | lifts of legal families (b); small types (d) |
| 2.16 | HyperfiniteLengthCategoriesPartII §3.8 | yes, design on the board | yes | moderate bound of a legal family (c) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.10 | yes, design on the board | yes | internal measures (b) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.11 | yes, design on the board | yes | residue integrals (c), approximation (d) |
| 2.16 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.16 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, design on the board | yes | length categories at a scale |
| 2.16 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, design on the board | yes | objects, Sub, dim |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, design on the board | yes | hyperfinite products |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, design on the board | yes | dim of a product over a small type (d) |
| 2.16 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, design on the board | yes | flags, within [a, b], const_a (c) |
| 2.16 | HyperfiniteLengthCategoriesPartIV §1.3 | yes, design on the board | yes | cutwise operations |
| 2.16 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, design on the board | yes | + and scale (d) |
| 2.16 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, design on the board | yes | d(X, Y)² through pair (b) |
| 2.16 | HyperfiniteLengthCategoriesPartVI §4.11 | yes, design on the board | yes | d(pi x, pi y)² is the sum (b) |
| 2.16 | ExtractionOfGaussianFlags §2.4 | yes, open head 3e066a8 | yes | stacks; closure under powers over types small at ledgerD and G (b) |
| 2.17 | SamplingFromExpandingNets §1.2 | yes, open head 095dbb5 | yes | balanced maps (a); decks, write, cap, refreshing, average over Bit (b) |
| 2.17 | HyperfiniteLengthCategoriesPartII §2.6 | yes, design on the board | yes | R_G (a); res (b); square roots (c) |
| 2.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes, design on the board | yes | small types (a); sums (b)-(c); averages, reindexing (d) |
| 2.17 | HyperfiniteLengthCategoriesPartII §5.14 | yes, design on the board | yes | log 2 ≤ 1 (a); QS_i (c); Slack_0 = Q_K, Slack_i decreasing with gaps, Cloud_i (d); permutations (f) |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, design on the board | yes | pseudometric (a); mid, CN, two-pair bound (b); quadGap (c); Rect (d); tapes, sew, align, pure (e) |
| 2.17 | ExtractionOfGaussianFlags §2.4 | yes, open head 3e066a8 | yes | stacks; closure under powers over types small at ledgerD and G (b) |
| 2.17 | ExtractionOfGaussianFlags §2.5 | yes, open head 3e066a8 | yes | no port (c): dim 1, id + id injective, clock with q ledgerD-moderate, v(ledgerD) below a power of q |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes, open head 52c3d51 | yes | Gossip (c), n ≤ iterCap, as the contract |

Compared only, and read: SamplingFromExpandingNets §2.8(c) (one exact round, any V) and §2.9 with (b)(i)–(ii) (its walk applies the steps in increasing order, so it composes on the left, and its trail is a deck over seeds and bits, as the Conventions say); ArithmeticTensorProductFormulaPartV's added section at its open head; ExtractionOfGaussianFlags §§2.7(f), 2.8, 2.9(d) and 3.12, named in the Scope and the Conventions. The consumer's citations were read too: ExtractionOfGaussianFlagsPartIV at its open head cites §§1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17, with 1.1(a), 2.15(a), 2.16(a) and 2.17(c) by clause, as the consumer entry says; its use of 2.16(a) with I a power of the masks and of 2.15(a) with B = R = ∅ is covered by the statements.

## Dependency and section checks

```text
depcheck: 162 roadmaps, 858 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (pull request 9158 at 095dbb5)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. By script, for each of the 17 sections: the own sections of the *Needs:* line equal those of its Dependencies entry; the roadmaps named in its closing clause equal the roadmaps of the entry; every supplier section cited in the section's statement, route or Checks is in the entry, the compared-only ones aside. The one own section used and not listed is N02. Every supplier list carries its sign (`§` or `§§`) after the roadmap's full name; no shorthand for another roadmap stands on a *Needs:* line or in a Dependencies paragraph.

## Ownership

Searched by object in the open heads listed for this pass and on main: two-sided sampling, k-uniform strategies, types with air, raw cubes, the averaged quadrilateral inequality, the three Lean names. ObstructionToMixing (its 4.20) derives a two-sided bound inline from ApproximateNashEquilibria §3.1 and states no target; SamplingFromExpandingNetsPartII names the k-uniform strategies of ApproximateNashEquilibria only; the raw cube is named by ExtractionOfGaussianFlags, its Part II and MetricPoincareInequalities as this roadmap's. No second owner. The only shared object is the id of the CATZeroSpaces unit (N01).

## Beyond the filed text

As in round 1: the clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) (every object), 2.16(c) as a clause of its own with its Lean statement, the Checks, the Comparison lines, the convention on words with two meanings, clause (i) and the Checks of the unit; and, added by the repair, the Dependencies entries and own needs listed in the round-1 table above. All were recomputed or opened and are true.

## Doubts about the filed text

None.

## Verified sound

- Declarations read: 1 of `Suggested.lean` and 2 of the unit's Lean file, each compared with its README statement binder by binder; the elaborated type recorded for this head agrees with 2.16(c).
- Targets read: all 17 sections with every lettered clause, the Conventions, both Examples and both Dependencies blocks, the consumers, Scope, contracts and References; the unit with its five clauses.
- Checks tested: the 37 Checks of the README and the 3 of the unit, each recomputed (table above); none false, vacuous or a restatement.
- Locators verified: OAI26lib, 244 declaration names of the 17 locator lines, each found as a declaration of the file named for it (two under a namespace: `Air.log`, `Core.shift`); no `sorry`, `admit` or `axiom` in the 30 files; `power_law` (OAI26lib Current/Power.lean line 27 to line 34) and both forms of `empirical` (OAI26lib Empirical.lean line 67 and line 120) compared with 1.7 and 2.16 hypothesis by hypothesis. OAI26TSF, 7 locators: §13 on p. 348 (page marker at line 17322), Theorem 13.5 on p. 350 (after the marker at line 17421), §13.2.2 and Definition 13.10 on p. 354 (line 17673, line 17676), §13.2.3 from p. 356 (line 17761) with p. 357 from line 17784, §13.2.4 on p. 358 (line 17868) and p. 359 from line 17889.
- Pinned declarations: `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`: a finite source, two injections into any type), `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm`, `Nat.factorial_le_pow`, `PMF`, `PMF.support`, `Real.log`, and for the unit `Equiv.sum_comp` (made by the additive attribute on `Equiv.prod_comp`) and `Finset.expect`: all at the pin, in the files named.
- Sibling citations checked: 123 rows above, the compared-only citations, and the consumer's citations of this roadmap.
- The unit: CATZeroSpaces on main ends Layer 1 at 1.3, so the unit stands after its last section with the next free id; main's README names "1.4" only inside a source locator (a definition number of a cited paper), which is no reason to skip; heading, statement, route, Checks and needs line follow the form of 1.3; no source line, no record line, no gap wording; both declarations are general (any linearly ordered field, any finite nonempty type) and CATZeroSpaces' file imports all of Mathlib, so `Finset.expect` is in scope.
- Policy: no pull-request number, process narrative, machine path, `set_option`, gap or "must provide" in the README, the Lean files, the unit or the manifest; the pull request changes only the package folder with its addition.
- Merge order: every supplier is on main or earlier in the order; none is on the list of roadmaps never to cite.

The filed text by section (board issue 42165): §§1–17 are 1.1–2.17, statements, constants and statuses as filed, with the library's names route, walk, trail, single, grain, span, Pair, weight and toll written Seeds, right walk, smoothing, column flip, piece flip, Col[a, b), Lengths, potential and fare, each said in the Conventions; §3's general addition is the CATZeroSpaces unit with every filed clause; §15 is carried as corrected by the design repair (`corrected: F02`, the run made explicit in (b) and (c)); the filed needs are all carried, at the ids of the suppliers' layers.

Filed text: 17 sections compared (with the scope, notation, conventions, end-goal and sources paragraphs); departures: none

Source independence: 12 passages compared with 2 sources (the Comparison lines of 1.8, 2.13, 2.14 and 2.17 and the Scope sentence against OAI26TSF §13; the statements of 1.7, 1.8, 2.16 and 2.17, the Lean docstring and two definitions against the declarations and docstrings of OAI26lib), and by word runs the whole package against the 7345 words of OAI26TSF §13 and the docstrings of the 30 library files: none shared beyond two runs of seven common words that the mathematics forces; largest share OAI26lib, 33 of 40 locators; contents compared with OAI26TSF (three subsections against 17 sections): independent; against OAI26lib the 17 sections group its 30 files in their import order, as the filed text fixes and as the needs force (1.2 ← 1.1, 1.4 ← 1.3, 1.6 ← 1.3 and 1.5, 1.7 ← 1.2 and 1.6, 1.8 ← 1.7, 2.10 ← 2.9, 2.12 ← 2.10 and 2.11, 2.13 ← 2.12, 2.15 ← 2.13, 2.17 ← all), see the human reviewers' section.

Research link: The charge and raw cube theorems are the first steps of the formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026, unrefereed), used there toward finiteness of Tate–Shafarevich groups; the power law is a Poincaré-type inequality along lazy walks. Rests on the README's Summary and on OAI26TSF §13, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are carried by the OpenAI collection (OAI26lib `power_law`, `charge`, `raw`, `empirical`, opened; OAI26TSF, unrefereed, read from openai/math), which meets the published-mathematics, personal-mathematics and importance tests. Field: mathematics (metric geometry, nonstandard analysis). The cited authors (OpenAI) do not match the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II, III, IV and VI exist only as designs on the board: their section ids and clause letters are those of the designs and may move when they are packaged.
- No Lean was run in this pass. That `Suggested.lean` and the unit's two declarations elaborate rests on the repair's record and on the elaborated type recorded for this head.
- "Proved in the collection's Lean development" was checked as text (declarations with proof terms, no `sorry`, `admit` or `axiom` in the 30 files); nothing was built.
- Legality and internality of the families the routes construct (the maps m, a, b of 1.6 and 2.11, an internal g equal to gen_f) rest on the closure rules of HyperfiniteLengthCategories §§4.9–4.12, which I did not recheck clause by clause.
- ExtractionOfGaussianFlagsPartVI, VerticalFluxReduction and its Parts II and III, named as later consumers, were not opened; nothing in a statement or route depends on them.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_sample_abs_sub_tsum_le` has the hypotheses, the binder names b, hb, f, n, hn, x and the shape of the conclusion of `empirical` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Empirical.lean (Apache-2.0 per the filed text), with `PMF` for that library's `FProb`.
- **Licence.** Sections 1.1–1.8 correspond in order to the files of the library's folder XTR/Current and 2.9–2.17 to XTR/Kayak with Empirical.lean, one to five files each; the filed text fixes these sections.
- **Licence.** Both sources are recorded with licence class `author-page` for files fetched from the publisher's GitHub repository; the repository's LICENSE file was not read in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "13c47a15442938eb05fc000372567c509fdafad2", "job": "RT-ExtractionOfGaussianFlagsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
