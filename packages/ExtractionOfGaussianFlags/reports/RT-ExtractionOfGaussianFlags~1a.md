<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46584#issuecomment-8096338489 -->
Red team round 1 pass a (claude) of a4185b1

Verdict: accepted

**Source independence:** 7 passages compared with 3 sources, none shared beyond one run of 8 consecutive words that the mathematics forces (the range of the number of copies in the Comparison of 2.3, OAI26TSF line 17478); largest share OAI26lib, 14 of 25 locator lines (245 declaration names); OAI26lib has no table of contents (35 files in 8 directories, grouped here by subject, three directories feeding Layer 1); contents also compared with OAI26TSF Section 13 (13.1, 13.2.1–13.2.9, 13.3): independent, Layer 3 has no counterpart there and the manuscript's proof sections have none here.

**Research link:** The extraction theorem (2.8) is the Lean form of OAI26TSF Theorem 13.5 (OpenAI, 2026), which that manuscript and OAI26BSD (OpenAI, 2026) use towards finiteness of Tate–Shafarevich groups and rank equal to analytic rank for elliptic curves over ℚ; this rests on the README's Summary and Comparison paragraphs and on OAI26TSF pp. 348–352 and 383, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: both headlines are declarations of openai/math (ER/Flux/Solver.lean with X/Main.lean; ER/Desk/Score.lean with X/Music.lean), opened and compared. Field: mathematics (nonstandard analysis, modular lattices). No refereed source; no author's name matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; five small corrections and two format notes, none blocking. Every line of `packages/ExtractionOfGaussianFlags/README.md`, `Suggested.lean`, the two units under `additions/` and the filed text was read. The six Lean statements are true as typed; the Checks were recomputed; the supplier sections exist where cited; all 245 declaration names of the Locator lines were found in the collection's files; the manuscript locators agree with the printed pages.

Source independence: 7 passages compared with 3 sources, none shared beyond one run of 8 consecutive words that the mathematics forces (the range of the number of copies in the Comparison of 2.3, OAI26TSF line 17478); largest share OAI26lib, 14 of 25 locator lines (245 declaration names); OAI26lib has no table of contents (35 files in 8 directories, grouped here by subject, three directories feeding Layer 1); contents also compared with OAI26TSF Section 13 (13.1, 13.2.1–13.2.9, 13.3): independent, Layer 3 has no counterpart there and the manuscript's proof sections have none here.

Research link: The extraction theorem (2.8) is the Lean form of OAI26TSF Theorem 13.5 (OpenAI, 2026), which that manuscript and OAI26BSD (OpenAI, 2026) use towards finiteness of Tate–Shafarevich groups and rank equal to analytic rank for elliptic curves over ℚ; this rests on the README's Summary and Comparison paragraphs and on OAI26TSF pp. 348–352 and 383, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: both headlines are declarations of openai/math (ER/Flux/Solver.lean with X/Main.lean; ER/Desk/Score.lean with X/Music.lean), opened and compared. Field: mathematics (nonstandard analysis, modular lattices). No refereed source; no author's name matches the pull request's author.

## C01 — Four of the six theorems of `Suggested.lean` are the Gaussian case of the supplier section this package adds, and a fifth is a two-line corollary of two of them

A reader of the file takes `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous` and `gaussTail_le_exp` for results this roadmap owns. The unit `additions/hinge-moments-real-random-variable.md` (StandardDistributions §1.13) states each of them for every real random variable and then, in its second paragraph, for the law `gaussianReal 0 1` itself ("so `h_1 ≤ h_2 ≤ |σ| + |a|`, both … 1-Lipschitz …, and `h_2(σ, a) ≤ e^(a + σ²)`"); the README says so in the route of 1.2(d), line 105. Once §1.13 is in the library each of the four is one application of it, and `gaussTail_neg_le` is `gaussHinge_homogeneous` at t = 1/b followed by `gaussTail_le_exp` (the README's own route, same line). The filed text names two headlines (board issue 42163, "Statement or topic", first paragraph), neither statable at the pins, and the README's Scope section (line 475) calls 1.2 a tool.

Would the author either keep in the file only what is written here and not in §1.13 (`gaussHinge_zero_right`, with the two definitions), or say in the four docstrings that the statement is StandardDistributions §1.13 for the standard Gaussian? A file that states nothing, its docstring saying why, is also correct here. The README keeps every statement of 1.2(d) either way.

## C02 — The third Check of 2.3 says that submodularity fails "at (a, b) alone"; it fails at other pairs of sectors as well

Read as "only at (a, b)", the clause in line 159 is false, and a reader who tries to use the instance as a band that is submodular away from one pair is misled. With slack equal to 1 at (⊥, P) and 0 elsewhere, take c = (⊥, ⊤) and d = (U, P): c ⊓ d = (⊥, P) and c ⊔ d = (U, ⊤), so the inequality reads 1 + 0 ≤ 0 + 0. Any two distinct lines of P other than the pair U, W fail in the same way as a, b do. The intended sentence, that submodularity is the only condition of (a) that fails, is true, and the conclusion of the Check (a and b tight, a ⊔ b not) stands. Smallest change: "and submodularity fails, for instance at (a, b), as 0 + 1 ≤ 0 + 0 is false".

## C03 — The positive example of the Check "The size of the clock" in 2.5 is not shown to be the q of any clock

The Check (line 199) offers q = v(ledgerD)² as a size that meets the condition of 2.5(c). The size condition holds for it, but a clock's q is 2^L with 2^(q^10) ≤ horizonN (SamplingFromExpandingNets §1.1), and horizonN = ⌈exp(Q_K^c)⌉ with K = 510000000 and c = 57/100000 (HyperfiniteLengthCategoriesPartII §5.14(c)); so every clock has q^10·log 2 ≤ Q_K^c + 1, which excludes q = Q_K² and decides nothing for v(ledgerD)², v(ledgerD) being max(2, |r|) for a chosen representative r of the class of Q_K (HyperfiniteLengthCategoriesPartII §1.2(b)). A reader cannot tell from the Check that "no port" is satisfiable in its size clause.

A witness that is a clock size: q = 2^L with L = ⌊c·Qbits_K/11⌋. Then q ≤ Q_K^(c/11), so q^10·log 2 ≤ Q_K^(10c/11) ≤ Q_K^c; q is moderate at ledgerD; and q ≥ Q_K^(c/11)/2 gives q^20000 ≥ Q_K^(1.036)/2^20000 ≥ Q_K, so v(ledgerD) ≼_q 1. The negative example q = Q_509999999 is correct as it stands.

## C04 — Five uses are missing from the Dependencies paragraphs that the *Needs:* lines point to

An implementer who builds a section from its listed needs does not find these. 2.5(b) uses the power O^I of 1.1(a), and the *Needs:* line of 2.5 (line 194) and the Dependencies of Layer 2 (line 330) list 2.3 only. 1.1(b) quantifies over "elements at a precision s", HyperfiniteLengthCategoriesPartIII §1.1, which the entry for 1.1 (line 127) does not list. The Checks of 1.1 and 2.5 use the algebraic length categories of HyperfiniteLengthCategoriesPartIII §2.22, listed for neither. The Check "(law) on the diagonal" of 2.6 cites HyperfiniteLengthCategoriesPartVI §1.2(b), not listed for 2.6. Flags, their boxes and the zero flag (HyperfiniteLengthCategoriesPartIV §1.2) enter the definitions 2.6(a) and 2.7(a) and reach those sections only through HyperfiniteLengthCategoriesPartVI. None creates a cycle: add each to its entry, the Check-only ones marked as such.

## C05 — StochasticOrders §4.6 will have a second adder

The contracts of the design of HyperfiniteLengthCategoriesPartVI (its section "From TauCetiRoadmap.StochasticOrders") plan another section at the end of the same Layer 4 of StochasticOrders, a stop-loss comparison on a half-line or a window. That roadmap is earlier in the merge order and has no unit yet. The second to merge renumbers its addition and its citations.

## N01 — The *Needs:* lines of 1.2 and 2.6 cite the two added sections by layer and description, and the family's sections through a pointer to the Dependencies

The exact ids (StandardDistributions §1.13, StochasticOrders §4.6, and the signed ids of the HyperfiniteLengthCategories family) stand in the Dependencies, the routes and the contracts. When the units are applied and the family has folders, the *Needs:* lines should carry those signed ids themselves.

## N02 — "Slack_0 = Q_510000000" in the witness of the order of the scales (line 47) is clause (d) of HyperfiniteLengthCategoriesPartII §5.14, and could say so beside (C3)

## Supplier citations of the sections

The HyperfiniteLengthCategories family has accepted designs on the board and no folder yet; "design" below means the section was opened in that design. The sections of each row are those the layer's Dependencies paragraph lists for the section.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.10, 4.11 | yes (design) | yes | §3.6(e) has std(n) < idx, used by the fourth Check |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10, 4.11, 4.12, 5.14 | yes (design) | yes | §2.6(b): res is 0 off the moderate elements; §5.14(f) internal bijections |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.12, 3.13, 4.15, 4.16 | yes (design) | yes | §§1.1 and 2.22 are used and not listed (C04) |
| 1.2 | StandardDistributions Layer 1 (§1.13) | yes (unit of this package; on main the layer ends at §1.12) | yes | bounds, Lipschitz, homogeneity, exponential bound, Gaussian values |
| 1.2 | HyperfiniteLengthCategories §§2.5, 3.7 | yes (design) | yes | |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 | yes (design) | yes | §2.7(c) legal maps of R_G |
| 2.3 | HyperfiniteLengthCategories §§2.4, 3.8, 4.9 | yes (design) | yes | |
| 2.3 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | yes (design) | yes | §1.2(d) closure of tiny elements |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.14 | yes (design) | yes | §2.7 defines the leakage D; its laws are §2.8 |
| 2.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | through(a, b) = (a.hi, b.lo ⊔ a.hi) and dim obj(through(a, b)) = D(b.lo, a.hi), clause (a) |
| 2.4 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 | yes (design) | yes | |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 3.14, 4.15, 4.17 | yes (design) | yes | |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | composite sectors |
| 2.5 | GlobalAndLocalRegisters §4.11 | yes (open head) | yes | depth complete at D ∈ ℕˢ |
| 2.5 | SamplingFromExpandingNets §§1.1, 1.6 | yes (open head) | yes | Port(c, V) with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q, as restated |
| 2.5 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7, 5.14 | yes (design) | yes | |
| 2.6 | StochasticOrders Layer 4 (§4.6) | yes (unit of this package; on main the layer ends at §4.5) | yes | Remark only, at n = 2 |
| 2.6 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8 | yes (design) | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12, 5.14 | yes (design) | yes | (C1)–(C4) are clauses (b)–(d) of §5.14 |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 | yes (design) | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§2.5, 3.9, 3.10, 4.13 | yes (design) | yes | §2.5(d) is the identity of the Remark; §1.2 used by a Check, not listed (C04) |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.10, 4.11, 4.12, 5.14 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12, 4.13 | yes (design) | yes | excess and flatness in §4.13(d), tapes and align in (e) |
| 2.9 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 4.12 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.13, 4.15 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategories §4.12 | yes (design) | yes | selection, clause (e) |
| 3.10 | HyperfiniteLengthCategoriesPartII §§3.8, 4.12 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.3, 1.4, 2.5, 2.6 | yes (design) | yes | the levelwise comparison is §2.5(f) |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (design) | yes | join criterion, clause (d) |
| 3.11 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartII §§3.8, 4.11, 4.12, 5.14 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.16, 4.17 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartIV §§1.4, 2.7, 3.10 | yes (design) | yes | moves, §1.4(e); pairing under moves, §3.10(e) |
| 3.12 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.11, 4.13 | yes (design) | yes | tail² and d² of products, §4.11(b) |
| 3.13 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 | yes (design) | yes | fine view of weight dim V, §3.9(d) |
| 3.14 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.11, 4.12, 5.14 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartIV §§3.8, 3.9 | yes (design) | yes | codes, §3.8(d) |
| 3.14 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12 | yes (design) | yes | tail(X, Y, a) = d(shift(X, val a) ⊔ Y, Y), §3.10(b); d² in a frame, §4.12(d) |

2.8 cites this roadmap's 2.5–2.7 only. MetricPoincareInequalities §1.1(a) is compared at 2.5, on no *Needs:* line; the section exists at its open head, and SamplingFromExpandingNets §1.6 makes the same comparison.

## The adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `gaussHinge_bounds` | (σ, a) = (1, 0), (0, 0), (0, −2), (0, 2) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; 0 ≤ 0 ≤ 0 ≤ 0; 0 ≤ 0 ≤ 0 ≤ 2; 2 ≤ 2 ≤ 2 (equality on the right) | true | none |
| `gaussHinge_lipschitz` | (1, 0) against (0, 0); (0, 2) against (0, −2) | 0.70711 ≤ 1 and 0.39894 ≤ 1; |2 − 0| = 2 ≤ 4 for both | true (owe has the constant √(2/π) = 0.79788 < 1 in σ) | none |
| `gaussHinge_homogeneous` | t = 0, 2 at (1, 0); t = −1 | 0 = 0·0.70711; 1.41421 = 2·0.70711; tail(−1, 0) = 0.70711 ≠ −0.70711 | true, t ≥ 0 needed and present | none |
| `gaussTail_le_exp` | (1, 0); (0, −5); (1, −10) | 0.70711 ≤ 2.71828; 0 ≤ 0.00674; about 4·10⁻¹³ ≤ e⁻⁹ = 1.23·10⁻⁴ | true (E max(σx + a, 0)² ≤ e^(2a)·E e^(2σx) = e^(2a + 2σ²)) | none |
| `gaussHinge_zero_right` | σ = 0, 1, −2 | 0 = 0 and 0 = 0; 0.39894 and 1/2; 0.79788 = |−2|/√(2π) and 2 = 4/2 | true, the absolute value is needed | none |
| `gaussTail_neg_le` | (σ, a, b) = (0, −1, 1), (0, −100, 1), (1, 0, 1/100), (1, 1, 1) | 1 ≤ 2.71828; 100 ≤ e¹⁰⁰; 0.70711 ≤ e^(10000)/100; 0.27448 ≤ 1 | true for every real a | none |
| 1.2 Check "A computed tail" | tail(1, −1)² | 2·0.1586553 − 0.2419707 = 0.0753398; square root 0.27448 | true | none |
| 1.2(c), b ≺ a | σ = a = b | htail(b, −b) = 0.27448·b, not ≺ b | hypothesis needed, stated | none |
| 1.1 Check "Order of the entries" | f = [[0, 1], [0, 0]], g = [[0, 0], [1, 0]] | g·f = [[0, 0], [0, 1]], f·g = [[1, 0], [0, 0]] | true | none |
| Conventions, spin | g = (1 2 3), v = 1_({1}) | spin(g, v)_i = v_(g⁻¹ i) is 1 at i = 2; v_(g(i)) is 1 at i = 3 | true | none |
| Conventions, order of the scales | indices 100 < 502900000 < 503000000 < 509999900; Slack_600000000; Slack_0 | (C1) three times; (C2) with 509999900 ≤ 509999999; Slack_0 = Q_K by §5.14(d), then (C3) at 0 < 600000000 | true | N02 |
| 2.3 identity arrow | tight a = (u, u) ≤ b = (w, w) | dim w − dim u on the left; D(w, u) = dim w − dim(w ⊓ u) = dim w − dim u on the right; through((u, u), (w, w)) = (u, w) | true | none |
| 2.3 second Check | a = (⊥, ⊥), b = (⊥, ⊤), pass = hi | dim V against D(⊥, ⊥) = 0 | true | none |
| 2.3 third Check | c = (⊥, ⊤), d = (U, P) | slack(c ⊓ d) + slack(c ⊔ d) = 1 + 0; slack(c) + slack(d) = 0 | "alone" fails | C02 |
| 2.3(d) | a, b tight | slack(a ⊔ b) ≤ slack(a) + slack(b) − slack(a ⊓ b) ≤ tiny − min(slack(a ⊓ b), 0), tiny; ≥ min(slack(a ⊔ b), 0), tiny | true | none |
| 2.5(c), existence of the clock size | q = Q_K²; q = 2^⌊c·Qbits_K/11⌋ | q^10 = Q_K^20 > Q_K^c; q^10 ≤ Q_K^(10c/11) ≤ Q_K^c and q^20000 ≥ Q_K | the size clause is satisfiable; the Check's example is not shown to be | C03 |
| 2.6 normalisation of σ | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1} | √(2·0.693147) = 1.17741; √0.693147 = 0.83255 | true | none |
| 2.6 Remark | (law) at a = 0 in both orders | σ²/2 + σ²/2 = σ² against tail(X, Y, 0)² + tail(Y, X, 0)² = d(X, Y)² | true | none |
| 2.6 Checks | diagonal; F ≡ 0 at v = 1_({i}); lanes for |I|ₕ = 1 | max(res a, 0)² against max(a, 0)²; 0 against 0.34657; (2·2)ⁿ = 4ⁿ | true; F ≡ 0 is a certificate when I is empty, dim V > 0 and f ≤ G, which the Check does not deny | none |
| 2.6(d) | |I|ₕ ≤ Q_503000000^k | lanes·(|I|ₕ + 1)·log 2 ≤ 2·Slack_690000000·Q^k ≤ Slack_690000000² ≤ Slack_689000000 | true by (C2), (C3), (C4) | none |
| 2.7 Checks | three lines of a plane | apart 0 and 2; bad 0 with c = ⊤ and 1 with c = ⊥ | true | none |
| 2.7(g)(ii) Check | weights ε and 1, g(i₀) = res(1/ε) | ∫f = ε, ∫g = ε·(1/ε) = 1 | true | none |
| 2.9 first Check | lines u ≠ u′ of a plane, y = (ℓ, ℓ) | 1/2 and 1/2 on the diagonal; 0 against 1/2 off it | true | none |
| 3.10(d) mesh | (0, 1, 3/10); (0, 1/5, 3/10); a = b | n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3 points; n = 1, width 1/5; n = 1, one point, no cell | true | none |
| 3.11 grid and keys | halfGrid·step; count·step; x = 0, ±1 | Q_508000000 = certRadius; 2·limit; (x + limit)/step = count/2 + x·Q_508500000, a hypernatural | true | none |
| 3.12 queue | |I|ₕ = 2, m = {1} | 2 ≤ 1 + 4 = 5 ≤ 2·e⁴ = 109.2 | true | none |
| 3.13(a) | X = c(S), Y = c(−S), a = S, b = S + Δ; general constants | (3S + 3Δ)² − (3S)² = 18SΔ + 9Δ² ≤ 27SΔ; p − q ≤ 3Δ and max(p, 0) + max(q, 0) ≤ 9S, so 27SΔ ≤ 40SΔ in general | true | none |
| 3.14 threshold | fine ≤ dim V/100 | res(price)·|defect| ≤ 1.01·dim V | true | none |
| StandardDistributions §1.13 | X Rademacher; X standard Gaussian, p = 2 | h₁(1, 0) = 1/2 ≤ h₂(1, 0) = 0.70711; E e^(2σX) = e^(2σ²), so h₂ ≤ e^(a + σ²) | true | none |
| StochasticOrders §4.6 and its declaration | N(0, 1) against Rademacher at t = 0, 1; δ₂; n = 0 | 1/2 = 1/2; 0.07534 ≠ 0; Φ₂′(1) = −2 = −2·Φ₁(1); at n = 0 both sides are 1 for all laws | true under n ≥ 1 and finite n-th moments, both in the Lean signature | none |

## Dependency check

```text
depcheck: 156 roadmaps, 816 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 1eae76ee5fab (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems

1. The extraction theorem for Gaussian flags (2.8): not statable at the pins, named in the module docstring with the carriers it lacks.
2. The stackable test (2.9(e), 3.14(e)): not statable, named in the docstring.
3. The Gaussian hinge moments (1.2): the real form 1.2(d) is stated; the hyperreal clauses (a)–(c) are named as not statable. See C01.

No statable headline is absent, and none is forced through a stand-in. The file has no `set_option`, no `lemma`, no sorry'd data and no `variable`; the two definitions have real bodies on `ProbabilityTheory.gaussianReal 0 1`.

## Verified sound

- Declarations read: 8 of `Suggested.lean` (2 definitions, 6 theorems) and 1 of `additions/stop-loss-determination-higher-degree.lean`; each compared with its README statement and with its elaborated type. No Lean was run in this pass.
- Targets read: 14 sections (1.1–3.14) with all clauses, and the 2 supplier units.
- Checks tested: 43 of the README and 6 of the units; all hold except the clause of C02; C03 concerns an example that is true as a statement about sizes.
- Locators verified: OAI26TSF Section 7.3 (p. 130), Section 13 (p. 348), Definitions 13.2 and 13.3 (p. 349), Theorem 13.5 (p. 350), Definition 13.6 and Example 13.7 (p. 351), Section 13.2 (p. 352) with its five steps and Sections 13.2.1–13.2.9 ending on p. 382, Theorem 13.17 (p. 383); OAI26BSD Definition 3.63 (p. 87). The ten numbered differences of the Comparison paragraphs were each read against those places. OAI26lib: all 35 files exist at the commit, and the 245 declaration names of the 14 Locator lines occur in the files named (239 by search, the 6 of X/Vertical.lean read at OAI26lib lines 20–81).
- Definitions compared with the collection's: Band, Vertical, Window (OAI26lib lines 20–81); Stack, Recipient, Equipped; NoPort; Cert; Output; LocStep, Produces, Writes, Carries, Fields; Located; Solver and its closed term; Template; Concert, Book; Forwards, Reads, SheetMusic; the constants of the Conventions and of 3.11; permitted and charge; the statements shake_tail (constant 40), plays_of_fine (threshold 1/100), read, reval_cross, reval_imp, the five lemmas of X/Sigma.lean, small_reps, hsum_reps and sum_reps (which has the hypothesis that the counts are moderate), htail_ui and rtail_ui. The README restates each with the same hypotheses and quantifiers.
- Library names at the pins: the 12 Mathlib names and `TauCeti.Probability.integral_abs_gaussianReal` of the README, and the 5 further Mathlib names of the units, exist where cited.
- Sibling citations checked: 44 rows (table above). StandardDistributions Layer 1 ends at §1.12 on main and StochasticOrders Layer 4 at §4.5, so the units' ids 1.13 and 4.6 are the next free ones; each unit has the form of the last unit of its layer, a needs line, no record line, no source line, and a route from the sections and declarations its needs line cites. No roadmap on main or at an open head states hinge moments of a random variable, a determination by stop-loss transforms of degree above one, or ray certificates (search by object); neither pinned library does.
- Merge order: every supplier is on main or earlier in the order; no cycle (dependency check above).
- Policy: no pull-request number, process narrative, machine path or extraction line number in the README or the docstrings; every section has a locator and a status.
- Filed text: 14 sections compared; departures: none. The hypothesis "if every k(i) is G-moderate" in 1.1(c) is the row `corrected: F02` of the package's report, checked against that finding (the collection's sum_reps carries the same hypothesis). The two filed additions "to StandardDistributions §1.10" and "to StochasticOrders §4.1" are carried as new sections at the end of the layers of those sections. Statuses are as filed; 2.8 keeps "proved in the collection's Lean development by a closed term", which X/Main.lean bears out.

## Not verifiable

- The proofs in the collection's Lean development were read as text and not built; "proved in the collection's Lean development" was checked as the presence of a declaration with a term, not by compilation.
- The sections of HyperfiniteLengthCategories and its Parts II, III, IV and VI were read in designs on the board; their ids and clause letters can still change before those roadmaps have folders.
- The sections of ExtractionOfGaussianFlagsPartII to PartVI that the family cites as §7(b), §11, §26(c), §17(c), §19(b), §20, §16(c) and §17 are consumers' sections, named in prose; they were not opened.
- Elaboration of `Suggested.lean` and of the StochasticOrders declaration was taken from the elaborated signatures and the package's report.

## Source issues

- none

## For the human reviewers

- Licence: the two definitions and four statements of `Suggested.lean` agree in body, binder names and statement, under other names, with owe, tail, tail_le, tail_lip, owe_scale and tail_exp of openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean (Apache-2.0 per `sources.toml`).
- Licence: the three sources are machine-written, unrefereed texts of one repository, whose Apache-2.0 licence file has an unfilled copyright line (filed text, board issue 42163, "Licence class of the sources").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a4185b1d4681303eb11962bf722437ab6994c51e", "job": "RT-ExtractionOfGaussianFlags~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
