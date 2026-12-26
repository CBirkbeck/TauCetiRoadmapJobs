<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46584#issuecomment-8098015055 -->
Red team round 2 pass a (claude) of 357a3af

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources, none shared beyond one run of 8 consecutive words in the Comparison of 2.3 (the range of the number of copies, OAI26TSF line 17478), which names a hypothesis that can be written in one way; largest share OAI26lib, all 14 Locator lines (the two manuscripts are cited in seven Comparison paragraphs and one Check); OAI26lib has no table of contents (a tree of Lean files, grouped here by subject); contents also compared with OAI26TSF Section 13 (13.1, 13.2 with 13.2.1–13.2.9, 13.3): independent, Layer 3 has no counterpart there and the manuscript's proof sections have none here.

**Research link:** The extraction theorem (2.8) is the Lean form of OAI26TSF Theorem 13.5 (OpenAI, 2026), which that manuscript and OAI26BSD (OpenAI, 2026) use towards finiteness of Tate–Shafarevich groups and rank equal to analytic rank for elliptic curves over ℚ; this rests on the README's Summary and Comparison paragraphs and on OAI26TSF pp. 348–352 and 383, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: both headlines are declarations of openai/math (ER/Flux/Solver.lean with X/Main.lean; ER/Desk/Score.lean with X/Music.lean), opened and compared. Field: mathematics (nonstandard analysis, modular lattices). No refereed source; no author's name matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one format note, not blocking. This is the second round. Each remark of the two first-round passes was checked against the head: of the eleven, eight are repaired as asked, one is settled as not actionable for a reason that holds, and two (the same note in both passes) are settled as disputed for a reason that holds; no repair introduced an error. The full pass was then run again on every line of `packages/ExtractionOfGaussianFlags/README.md`, `Suggested.lean`, the two units under `additions/` and the filed text, with the supplier sections reopened where they stand now. No stated result, Check, route or docstring was found false, and no new finding (S01, …) is raised.

Source independence: 13 passages compared with 3 sources, none shared beyond one run of 8 consecutive words in the Comparison of 2.3 (the range of the number of copies, OAI26TSF line 17478), which names a hypothesis that can be written in one way; largest share OAI26lib, all 14 Locator lines (the two manuscripts are cited in seven Comparison paragraphs and one Check); OAI26lib has no table of contents (a tree of Lean files, grouped here by subject); contents also compared with OAI26TSF Section 13 (13.1, 13.2 with 13.2.1–13.2.9, 13.3): independent, Layer 3 has no counterpart there and the manuscript's proof sections have none here.

Research link: The extraction theorem (2.8) is the Lean form of OAI26TSF Theorem 13.5 (OpenAI, 2026), which that manuscript and OAI26BSD (OpenAI, 2026) use towards finiteness of Tate–Shafarevich groups and rank equal to analytic rank for elliptic curves over ℚ; this rests on the README's Summary and Comparison paragraphs and on OAI26TSF pp. 348–352 and 383, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: both headlines are declarations of openai/math (ER/Flux/Solver.lean with X/Main.lean; ER/Desk/Score.lean with X/Music.lean), opened and compared. Field: mathematics (nonstandard analysis, modular lattices). No refereed source; no author's name matches the pull request's author.

## The first-round remarks at this head

| Remark | State | The repaired passage, and the check |
| --- | --- | --- |
| pass a, C01 (four theorems of the Lean file are the Gaussian case of StandardDistributions §1.13, a fifth a corollary) | repaired, by the second option the remark offered | The docstrings of `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous` and `gaussTail_le_exp` now end "This is StandardDistributions §1.13 … for the standard Gaussian, `h_1 = owe` and `h_2 = tail`" (`h_2 = tail` alone for the last); that of `gaussTail_neg_le` says "from `gaussHinge_homogeneous` at `t = 1/b` and `gaussTail_le_exp`". Each sentence was compared with the unit `additions/hinge-moments-real-random-variable.md` (its bullets and its Gaussian paragraph) and is true. No statement, name or binder changed. |
| pass a, C02 and pass b, C02 (third Check of 2.3, "at (a, b) alone") | repaired | The Check now reads "and submodularity fails, for instance at (a, b), as 0 + 1 ≤ 0 + 0 is false". Recomputed: a ⊓ b = (⊥, ⊥), a ⊔ b = (⊥, P), slack 0 + 1 against 0 + 0; a and b are tight, a ⊔ b is not. |
| pass a, C03 (the clock size of the Check of 2.5) | repaired | The witness is now L = ⌊57·Qbits_K/1100000⌋, q = 2^L. Recomputed: q ≤ Q_K^(57/1100000), so q^10·log 2 ≤ Q_K^(57/110000) ≤ Q_K^(57/100000) and 2^(q^10) ≤ exp(Q_K^(57/100000)) ≤ horizonN; q^20000 ≥ Q_K^(1140/1100)/2^20000 ≥ Q_K, as Q_K^(40/1100) ≥ 2^20000 once Qbits_K ≥ 550000. The clock's clauses were read again in SamplingFromExpandingNets §1.1 (1 ≺ g ≤ L, 2^(L·g³) moderate at G, 2^((2^L)^10) ≤ horizonN), and horizonN = ⌈exp(Q_K^c)⌉, c = 57/100000, in HyperfiniteLengthCategoriesPartII §5.14(c). |
| pass a, C04 and pass b, C01 (uses missing from the Dependencies) | repaired | The entry of 2.5 now reads "2.5 uses 1.1, 2.3, … HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13, and, in a Check only, HyperfiniteLengthCategoriesPartIII §2.22"; that of 1.1 lists HyperfiniteLengthCategoriesPartIII §1.1 and, for a Check, §2.22; that of 2.6 lists HyperfiniteLengthCategoriesPartIV §1.2 and, for a Check, HyperfiniteLengthCategoriesPartVI §1.2; that of 2.7 lists HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4. The repair also added HyperfiniteLengthCategoriesPartIV §1.2 to 2.9, 3.12, 3.13 (with §1.4) and 3.14. For all 14 sections the roadmaps named in the closing clause of the *Needs:* line were compared with the roadmaps of the section's Dependencies entry: they agree. Each added section exists and states what is used (table below). |
| pass a, C05 (a second adder of StochasticOrders §4.6) | settled: not actionable in this package | The reason holds. The other addition is planned in a design that has no unit, the overlap report lists no second adder of 4.6, and the order of two merges is not decided in this folder. Not raised again. |
| pass a, N01 and pass b, N01 (the *Needs:* lines of 1.2 and 2.6 cite the two added sections by layer and subject) | settled: disputed | The reason holds: StandardDistributions on main ends its Layer 1 at 1.12 and StochasticOrders its Layer 4 at 4.5, so a *Needs:* citation by id cannot resolve before the units are applied; the ids stand in the Dependencies, the routes and the contracts, and the Conventions say so. Not raised again. |
| pass a, N02 (locator of Slack_0 = Q_510000000) | repaired | "as Slack_0 = Q_510000000 (clause (d) of HyperfiniteLengthCategoriesPartII §5.14) exceeds every power of Slack_600000000". §5.14(d) of that design states Slack_0 = Q_K. |
| pass b, N02 (name the library's submodularity) | repaired | 2.3(a): "slack(a ⊓ b) + slack(a ⊔ b) ≤ slack(a) + slack(b) for all sectors a, b (the inequality of Tau Ceti's `TauCeti.IsSubmodular`)". At the pin, `TauCeti.IsSubmodular` (file `TauCeti/Order/Lattice/Submodular.lean`) is `∀ a b, f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b` for `f : L → K` on a lattice `L`; sectors form a bounded lattice (HyperfiniteLengthCategoriesPartVI §4.14). The contract "From Tau Ceti" says that nothing of it is applied, which is so. |

## N01 — The Summary lists three headline theorems, while its last paragraph and the title of Layer 2 speak of "the two headlines"

A reader who counts finds three under "The headline theorems" (lines 7–11) and "the two headlines" in line 15 and in the heading of Layer 2 (line 129). The two of Layer 2 are meant. Writing "its two headlines" there, or "the two headlines of this layer", would remove the doubt.

## Questions for the author

- none

## Declarations and targets, with their context

`Suggested.lean` has no `variable`, no `include` and no instance argument: every binder is in the declaration's own signature. The elaborated types were compared with 1.2(d).

| Declaration | Context | README statement | Agreement |
| --- | --- | --- | --- |
| `gaussOwe (σ a : ℝ) : ℝ` | none; body `∫ x, max (σ * x + a) 0 ∂gaussianReal 0 1` | 1.2, owe(σ, a) | same; the integrand is integrable for all σ, a, so no junk value |
| `gaussTail (σ a : ℝ) : ℝ` | none; body `Real.sqrt (∫ x, max (σ * x + a) 0 ^ 2 ∂gaussianReal 0 1)` | 1.2, tail(σ, a) | same |
| `gaussHinge_bounds (σ a : ℝ)` | none | 1.2(d), first clause | same |
| `gaussHinge_lipschitz (σ a τ b : ℝ)` | none | 1.2(d), Lipschitz for tail and for owe | same |
| `gaussHinge_homogeneous {t : ℝ} (ht : 0 ≤ t) (σ a : ℝ)` | `0 ≤ t` explicit | 1.2(d), t ≥ 0 | same |
| `gaussTail_le_exp (σ a : ℝ)` | none | 1.2(d), tail(σ, a) ≤ exp(a + σ²) | same |
| `gaussHinge_zero_right (σ : ℝ)` | none | 1.2(d), owe(σ, 0) = \|σ\|/√(2π), tail(σ, 0)² = σ²/2 | same |
| `gaussTail_neg_le {b : ℝ} (hb : 0 < b) (σ a : ℝ)` | `0 < b` explicit | 1.2(d), every real a | same |
| `TauCetiRoadmap.StochasticOrders.eq_of_integral_max_sub_pow_eq` (unit of StochasticOrders §4.6) | two probability measures on ℝ, `1 ≤ n`, `Integrable (fun x => \|x\| ^ n)` for both | the unit's Target | same |

The bold targets of the README are the 14 sections 1.1–3.14 with their clauses; their instances are in the next table.

## The adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `gaussHinge_bounds` | (σ, a) = (1, 0); (0, −2); (0, 2); (−1, 0) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; 0 ≤ 0 ≤ 0 ≤ 2; 2 ≤ 2 ≤ 2; 0.39894 ≤ 0.70711 ≤ 1 | true, sharp at σ = 0, a > 0 | none |
| `gaussHinge_lipschitz` | (1, 0) against (0, 0); (0, 2) against (0, −2) | 0.70711 ≤ 1 and 0.39894 ≤ 1; 2 ≤ 4 twice | true (‖X‖₂ = 1, ‖X‖₁ = 0.79788) | none |
| `gaussHinge_homogeneous` | t = 0; t = 2 at (1, 0); t = −1 at (0, 1) | 0 = 0; 1.41421 = 2·0.70711; tail(0, −1) = 0 against −1 | true; t ≥ 0 needed and present | none |
| `gaussTail_le_exp` | (1, 0); (0, 2); (0, −5) | 0.70711 ≤ 2.71828; 2 ≤ 7.38906; 0 ≤ 0.00674 | true: E max(y, 0)² ≤ E e^(2y) = e^(2a + 2σ²) | none |
| `gaussHinge_zero_right` | σ = 0, 1, −2 | 0 and 0; 0.39894 and 1/2; 0.79788 = 2/√(2π) and 2 = 4/2 | true; the absolute value is needed (σ = −2) | none |
| `gaussTail_neg_le` | (σ, a, b) = (0, −1, 1); (1, 1, 1); (0, −2, 2); (1, 0, 1/100) | 1 ≤ 2.71828; 0.27448 ≤ 1; 2 ≤ 2e = 5.43656; 0.70711 ≤ e^10000/100 | true for every real a | none |
| 1.2 Checks | tail(1, −1)²; b = a = σ in (c); σ = 0 in the scaled bound | 2·0.158655 − 0.241971 = 0.075339, root 0.27448; htail(b, −b) = 0.27448·b, not ≺ b; max(−a, 0) ≤ b·e^(−a/b), at a = −1, b = 1: 1 ≤ 2.71828 | true | none |
| 1.2(c), the two branches for rtail | b tiny at g; b not tiny | val σ ≼ b tiny gives σ = 0 and htail(0, −val a) = 0; a tiny t has \|t\| < v(g)^(−n−k) ≤ 2^(−k)·v(g)^(−n) ≤ 2^(−k)·b when b ≥ v(g)^(−n), so t ≺ b | true; val is the inclusion of a subfield (HyperfiniteLengthCategoriesPartII §2.6(a)), so exactly additive | none |
| 1.1 Checks | I = pt; I empty; k ≡ 0, k ≡ 1, k = 3 on a point; k = idx at ⊥; f = [[0, 1], [0, 0]], g = [[0, 0], [1, 0]] | one entry; all maps 0; 0 = 0, Σ f, 3f; right side res(idx)·f = 0 and Reps(k) not small; g·f = [[0, 0], [0, 1]], f·g = [[1, 0], [0, 0]] | true; the moderateness hypothesis of the residue sum is needed and stated | none |
| Conventions, spin and the order of the scales | cycle 1 ↦ 2 ↦ 3 on 1_({1}); the indices 100 < 502900000 < 503000000 < 509999900; Slack_600000000; Slack_0 | 1_({2}) against 1_({3}); (C1) three times; (C2) with Q_509999900 ≤ Q_509999999; Slack_0 = Q_510000000 then (C3) at 0 < 600000000 | locPrice < precision < accuracy < locTier < receipt < ledgerD | none |
| 2.3(d) and its Checks | a, b tight; identity arrow, (u, u) ≤ (w, w); slack ≡ 0 with pass = hi, a = (⊥, ⊥), b = (⊥, ⊤); two lines in a plane of a 3-dimensional object | val slack(a ⊔ b) ≤ tiny − val min(slack(a ⊓ b), 0), and ≥ val min(slack(a ⊔ b), 0); dim w − dim u = D(w, u), through((u, u), (w, w)) = (u, w); dim V against D(⊥, ⊥) = 0; 0 + 1 ≤ 0 + 0 false | true | none |
| 2.4 | I = pt; dim O = 1 | O^pt ≅ O; dim obj(s) ≤ res(\|I\|ₕ) | true | none |
| 2.5 Checks | 𝔽₂-vector spaces; the new clock size; q = Q_509999999; G = H | id + id = 0; values in the table above; v(ledgerD) exceeds every power of q; equipment asks G < H | true. Every clock at G has 1 ≺_q v(G) (SamplingFromExpandingNets §1.1(a)), so "no port" forces ledgerD < G; this agrees with ledgerD ≤ G in equipment | none |
| 2.6 (a)–(d), Remark, Checks | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1}; v = w; f > G; dim V = 0; F ≡ 0; \|I\|ₕ = 1 | √(2·0.693147) = 1.17741; 0.83255; max(res a, 0)² against max(a, 0)²; 0 against a²; 0 against 1; 0 against 0.34657; 4ⁿ lanes | true; scales are linearly ordered (HyperfiniteLengthCategoriesPartII §1.2(c)), so "needs f ≤ G" is the negation of f > G | none |
| 2.6(d) | \|I\|ₕ ≤ Q_503000000^k | lanes·(\|I\|ₕ + 1)·log 2 ≤ 2·Slack_690000000·Q_503000000^k ≤ Slack_690000000² ≤ Slack_689000000 | true by (C2), (C3), (C4) | none |
| 2.7 Checks and (g) | LocStep at (100, 102), (509999900, 509999902), (99, 101), (100, 101); three lines of a plane; Y = X; weights ε and 1 | hold, hold, fail, fail; apart 0 and 2, bad 0 and 1; factor 1; ∫f = ε, ∫g = 1 | true; in the route of (ii), c·a′_i ≥ s^m·s^(−n) for all m | none |
| 2.8 against 2.5–2.7 | the hypotheses force accuracy ≤ H | H > G ≥ ledgerD > accuracy, so the certificates of Output(P) can exist (2.6, Check on f ≤ G) | consistent | none |
| 2.9 Checks | two lines of a plane sent to one line; W at receipt | 1/2, 1/2 on the diagonal, 0 against 1/2 off it; equal right sides give equal elements of R_receipt | true where dim V > 0 and dim W > 0, the case of the Conventions on division | none |
| 3.10 | {0, 1/2, 1}; mesh(0, 1, 3/10); mesh(0, 1/5, 3/10); a = b | two cells of mass 1/2; n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3 points; n = 1, width 1/5; the grain {a} | true; shift(X, d)_t = X_(t − d) (HyperfiniteLengthCategoriesPartIV §1.4(d)) gives round ≤ shift(X, d) from snap(t) ≥ t − d | none |
| 3.11 | halfGrid·step; count·step; x = 0, ±1, 1/3; x < −limit; t ≤ −certRadius, t > certRadius | certRadius; 2·limit; count/2 + x·Q_508500000 a hypernatural; ⌊Q_508500000/3⌋·step ≤ 1/3; key 0; cuts ⊤ and ⊥ on both sides of X_(level(set t)) = X_t | true | none |
| 3.12 | (off, 1, v, w); (off, sew f); (on, 1, v, v); \|I\|ₕ = 2, m = {1}; empty product; a trial that is not permitted | permitted; not; permitted through f = id; 2 ≤ 5 ≤ 109.2; 0 = 0; −dim V = Σ(−dim A_i) | true | none |
| 3.13 | X = c(S), Y = c(−S), a = S, shifts by Δ; Δ = 0; the route's constants | 18SΔ + 9Δ² ≤ 27SΔ ≤ 40SΔ; 0 ≤ 0; p − q ≤ 3Δ ≤ 4Δ and max(p, 0) + max(q, 0) ≤ 3S + 6S ≤ 10S | true; 80 = 2·40 for d² | none |
| 3.14 | constant flags on grid points; top of the grid; threshold 1/100; reading at v = round 0 | one tile of portion 1, max(x − y + c, 0)² and (x − y)²; cut ⊥ at certRadius + 1; 1.01/Q_502925000 precision-tiny; ⊤ and ⊥ are forwarded, so Y(round 0, l) = 0 | true | none |
| StandardDistributions §1.13 (unit) | X Gaussian; X Rademacher; p = 2 without the root at σ = 0, a = 2 | 0.39894 ≤ 0.70711 ≤ 1 and E e^(2σX) = e^(2σ²); 1/2 < 0.70711; 4 against 2 | true | none |
| StochasticOrders §4.6 (unit) | N(0, 1) against Rademacher at t = 0, 1; δ₂; two Cauchy laws | 1/2 = 1/2; 0.075339 against 0; Φ₂′(1) = −2 = −2·Φ₁(1); both sides 0 | true with the moment hypothesis, which the Lean statement carries | none |

## Supplier citations of the sections

HyperfiniteLengthCategories and its Parts II, III, IV and VI are accepted designs on the board, unchanged since the first round; SamplingFromExpandingNets and GlobalAndLocalRegisters are read at their open heads; StandardDistributions and StochasticOrders on main, with this package's units. The sections of each row are those the layer's Dependencies paragraph lists for the section. "reopened" names the clauses read again in this round; for the sections not named, the heading was found again and the first round's reading stands.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.10, 4.11 | yes (design) | yes | reopened: §3.6(e), std(n) < idx |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10, 4.11, 4.12, 5.14 | yes (design) | yes | reopened: §1.2(d), §2.6(b) (res is 0 off the moderate elements), §2.7(d), §3.8(c)–(d), §4.12(a)–(b), §5.14(f) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 3.12, 3.13, 4.15, 4.16; §2.22 for a Check | yes (design) | yes | reopened: the Check of §4.15 on the empty index |
| 1.2 | StandardDistributions Layer 1 (§1.13) | yes (unit of this package; on main the layer ends at 1.12) | yes | every clause 1.2(d) uses is in the unit |
| 1.2 | HyperfiniteLengthCategories §§2.5, 3.7 | yes (design) | yes | |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 | yes (design) | yes | reopened: §1.1(a) (x ≺_g y), §2.6(a)–(b), §2.7(c) |
| 2.3 | HyperfiniteLengthCategories §§2.4, 3.8, 4.9 | yes (design) | yes | |
| 2.3 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | yes (design) | yes | reopened: val preserves the field operations and the order |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.14 | yes (design) | yes | reopened: §2.7 defines D(U, V) = dim U − dim(U ⊓ V); §3.9(c) |
| 2.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | reopened: through(a, b) = (a.hi, b.lo ⊔ a.hi), dim obj(through(a, b)) = D(b.lo, a.hi), sectors a bounded lattice |
| 2.4 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 | yes (design) | yes | |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 3.14, 4.15, 4.17 | yes (design) | yes | reopened: §3.14(a), §4.17(d) |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | composite sectors |
| 2.5 | GlobalAndLocalRegisters §4.11 | yes (open head) | yes | reopened: depth complete at D ∈ ℕˢ |
| 2.5 | SamplingFromExpandingNets §§1.1, 1.6 | yes (open head) | yes | reopened: the clock; Port(c, V) with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q |
| 2.5 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7, 5.14 | yes (design) | yes | reopened: §5.14(b)–(d) |
| 2.5 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13; §2.22 for a Check | yes (design) | yes | |
| 2.6 | StochasticOrders Layer 4 (§4.6) | yes (unit of this package; on main the layer ends at 4.5) | yes | Remark only, at n = 2 |
| 2.6 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8 | yes (design) | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12, 5.14 | yes (design) | yes | (C1)–(C4) are clauses (b)–(d) of §5.14, log 2 ≤ 1 its clause (a) |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 | yes (design) | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (design) | yes | reopened: flags, box, 0 = const_0 |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§2.5, 3.9, 3.10, 4.13; §1.2 for a Check | yes (design) | yes | reopened: §2.5(d), §3.9(d), §3.10(b), §4.13(e) (lanes are internal maps [n] → packets × bits; menus are sets of permutations of packets), §1.2(b) |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.10, 4.11, 4.12, 5.14 | yes (design) | yes | reopened: §3.8(a), §4.10(c), §4.11(b), (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 | yes (design) | yes | reopened: §1.4(d), X + Y |
| 2.7 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12, 4.13 | yes (design) | yes | reopened: §4.12 (flags on [a, b], integers), §4.13(d) (excess, flat at T against m) |
| 2.9 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 4.12 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.13, 4.15 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategories §4.12 | yes (design) | yes | reopened: selection, clause (e) |
| 3.10 | HyperfiniteLengthCategoriesPartII §§3.8, 4.12 | yes (design) | yes | reopened: §3.8(f) |
| 3.10 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.3, 1.4, 2.5, 2.6 | yes (design) | yes | reopened: §1.2(a) (X_t = X_(ceil_s t) for t ≤ hi s), §1.4(d), §2.6(a) (the formula for cross) |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | reopened: closure, clause (c) |
| 3.12 | HyperfiniteLengthCategoriesPartII §§3.8, 4.11, 4.12, 5.14 | yes (design) | yes | reopened: §3.8(e) |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.16, 4.17 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4, 2.7, 3.10 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.11, 4.13 | yes (design) | yes | reopened: §4.11(b), tail² and d² of products |
| 3.13 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 | yes (design) | yes | reopened: §2.7(a), monotonicity and shift rules of tail |
| 3.14 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.11, 4.12, 5.14 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartIV §§1.2, 3.8, 3.9 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12 | yes (design) | yes | reopened: §3.10(b), §4.12(d) |

2.8 cites this roadmap's 2.5–2.7 only. MetricPoincareInequalities §1.1(a) and StochasticOrders §4.5 (Checks: the stop-loss value 1/√(2π) ≈ 0.39894 of N(0, 1) at 0, read on main) are compared only. The sections of the later parts that the README names in prose were opened where a design exists: flag addition, Writes and Carries in the sections with minor ids 7(b), 11(b) and 26(c) of ExtractionOfGaussianFlagsPartII; the raw cube in the section with minor id 17 of ExtractionOfGaussianFlagsPartIII; Produces and the first half in those with minor ids 19(b) and 20 of ExtractionOfGaussianFlagsPartIV.

## The two supplier units

StandardDistributions on main ends its Layer 1 with `### 1.12` and mentions 1.13 nowhere as a section; StochasticOrders ends its Layer 4 with `### 4.5` and mentions 4.6 nowhere: both ids are the next free ones, and the layer names in `additions.json` are the suppliers' headings. Each unit has the form of the last unit of its layer (a `###` heading; a needs line written as that layer writes it; Checks), carries no record line, no source line and no gap, and derives its statement from pinned declarations and from sections of its supplier: §1.10 on main gives E|X − m| = √(2v/π) at n = 1; §4.1 on main has the stop-loss form and antisymmetry on integrable laws, under the name `IncreasingConvexOrderLE` that the unit uses. Layer 1 of StandardDistributions carries no signatures in its Lean file, so the first unit rightly has none; the targets of StochasticOrders Layer 4 carry Lean names, and the second unit has its declaration. No roadmap on main or at an open head, and neither pinned library, states hinge moments of a random variable or a determination by stop-loss transforms of degree above one (searched by object). The nearest library statement, `TauCeti.Probability.integral_mul_max_sub_gaussianReal` (∫ x·max(x − k, 0) under the standard Gaussian equals P(X > k)), is a different identity.

## Dependency check

```text
depcheck: 157 roadmaps, 819 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 7114d100160e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems

1. The extraction theorem for Gaussian flags (2.8): not statable at the pins; the module docstring names it and the carriers it lacks.
2. The stackable test (2.9(e), proved in 3.14(e)): not statable; named in the docstring.
3. The Gaussian hinge moments (1.2): the real form 1.2(d) is stated; the hyperreal clauses (a)–(c) are named as not statable.

No statable headline is absent and none is forced through a stand-in. No declaration follows from one library lemma at the pins. The file has no `set_option`, no `lemma`, no sorry'd data, no `variable`, and one Mathlib import.

## Verified sound

- Declarations read: 8 of `Suggested.lean` (2 definitions, 6 theorems) and 1 of `additions/stop-loss-determination-higher-degree.lean`. No Lean was run in this pass.
- Targets read: 14 sections (1.1–3.14) with all clauses, the Conventions, and the 2 supplier units.
- Checks tested: 43 of the README and 6 of the units; all hold.
- Locators verified: 11 of OAI26TSF (Section 7.3, p. 130; Section 13, p. 348; Definitions 13.2 and 13.3, p. 349; Theorem 13.5, p. 350; Definition 13.6 and Example 13.7, p. 351; Section 13.2 with its five steps, p. 352; Section 13.2.1; the end of the proof on p. 382; Theorem 13.17, p. 383), 1 of OAI26BSD (Definition 3.63, p. 87, with lists of ⌈d^0.000003⌉ packets), and the six declarations of X/Vertical.lean in OAI26lib (Band, Band.Tight, Vertical, Window, Window.obj, Window.Live), which 2.3(a)–(c) restates field by field. The ten numbered differences of the Comparison paragraphs describe the manuscript correctly.
- Library names at the pins: `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.gaussianReal_map_neg`, `ProbabilityTheory.mgf_gaussianReal`, `Real.add_one_le_exp`, `Finite.exists_max`, the four `CategoryTheory.Limits.biproduct` names, `MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `TauCeti.Probability.integral_abs_gaussianReal` (∫|x| under `gaussianReal 0 v` is √(2v/π)) and `TauCeti.IsSubmodular` exist where cited.
- Sibling citations checked: 49 rows (table above); the consumers named under Downstream consumers and the three end goals exist (packages on the board, the merge order, or main).
- Merge order: every supplier is on main or earlier in the order; no UPWARD or CYCLE line.
- Policy: the pull request changes only the package folder with its units, record and reports; no pull-request number, process narrative, machine path or extraction line number in the README, the Lean file or the units; every section has a locator and a status.
- Ownership against the open pull requests and the roadmaps on main: no other owner of ray certificates, vertical arrows, the stackable test or the Gaussian hinge functions (searched by object); no declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I could read.
- Filed text: 14 sections compared; departures: none. The hypothesis "if every k(i) is G-moderate" in 1.1(c) is the row `corrected: F02` of the package's and the repair's reports, checked against that finding (at ⊥ with k = idx the right side is 0 and the left side is not defined). The two filed additions "to StandardDistributions §1.10" and "to StochasticOrders §4.1" are carried, statement and route, as new sections at the end of the layers of those sections. Statuses are as filed; 2.8 keeps "proved in the collection's Lean development by a closed term". The end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- OAI26lib beyond X/Vertical.lean: the other 34 files named in the Locator lines were not opened in this round; the first round found their declaration names, and that reading was not repeated.
- The proofs of the collection's Lean development were not built; "proved in the collection's Lean development" was not checked by compilation.
- The sections of HyperfiniteLengthCategories and its Parts II, III, IV and VI were read in designs on the board; their ids and clause letters can still change before those roadmaps have folders.
- The sections the family cites as §16(c) and §17 of ExtractionOfGaussianFlagsPartVI: that part has a filed text on the board, which has both sections, and no design yet.
- Elaboration of `Suggested.lean` and of the StochasticOrders declaration was taken from the elaborated signatures and the repair's report.

## Source issues

- none

## For the human reviewers

- Licence: the two definitions and four statements of `Suggested.lean` agree in body and statement, under other names, with owe, tail and lemmas of openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean (Apache-2.0 per `sources.toml`), as the first round reported.
- Licence: the three sources are machine-written, unrefereed texts of one repository, whose Apache-2.0 licence file has an unfilled copyright line (filed text, board issue 42163, "Licence class of the sources").
- Scope: `metadata.toml` gives the topic math.CO; the sections are nonstandard analysis (hyperfinite length categories) and probability (Gaussian hinge moments).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "357a3afdc34ed4536137791eb7e0e1e27978a2b0", "job": "RT-ExtractionOfGaussianFlags~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
