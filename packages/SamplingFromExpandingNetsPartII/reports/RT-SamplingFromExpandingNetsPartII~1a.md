<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45608#issuecomment-8076009880 -->
Red team round 1 pass a (claude) of 78b75b0

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (13 at the OAI26TSF locators above and 3 further: the setup of its §11.1.1, Definitions 11.3 and 11.4; the README's 4.18(c), 4.19(a) and 4.19(b) beside SAM/Sampling.lean), none shared beyond statements the mathematics forces; largest share OAI26lib, 19 Locator lines naming 40 files against 13 locators of OAI26TSF; contents compared with OAI26TSF §§11.1.1–11.1.5: independent (the README's Layers 2 and 3 use other methods than its §§11.1.4 and 11.1.5, as the Comparison of 4.19 says); OAI26lib is a folder of Lean files with no table of contents, and only one of its files could be read, so its wording and its import order were compared for that file alone.

**Research link:** The headline is the sampling theorem of the formal library accompanying OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (OAI26lib, SAM/Sampling.lean; OAI26TSF Theorem 11.6 is its manuscript counterpart); the collection's proofs of that result and of two statements on elliptic L-functions use it. Rests on the README's Summary and on both texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the sampling theorem is `sampling` in openai/math, lean/OAI/NumberTheory/EllipticRank/SAM/Sampling.lean (read), which meets the published-mathematics, personal-mathematics and importance tests; no refereed source exists. Field: mathematics (linear algebra in length categories, nonstandard methods). Authors: OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Three small corrections and one format note, none blocking. Every statement, route step and Check of the 19 sections was recomputed (table below); every supplier citation was opened in the supplier's design on the board; every manuscript locator was read at its printed page. The six suppliers are board designs that are not yet in the merge order: that is recorded under "Not verifiable" and for the human reviewers, since no change to this package can settle it.

## C01 — Four objects the statements use are defined in supplier sections that the README never cites

A reader who follows the Conventions to find what a scale is does not find it. "The framework" (README line 21) attributes "scales, G-moderate elements" to HyperfiniteLengthCategoriesPartII §§1.1, 2.6, 2.7, 3.8 and 4.11–4.13, but in that roadmap's design scales are defined in §1.2(b) and moderate and tiny elements in §1.2(d) ("The horizon and the scales"); §1.1 holds only the four relations. In the same way, the internal law cool(p, n, i) of 3.13 (line 437) is an internal probability with Dirac and bind laws, which are HyperfiniteLengthCategoriesPartII §4.10 (internal finitely supported measures); 3.13 cites §4.11 only. And "kx a signature at G, C a length category at G with signature kx" in 4.19(b) (line 608) are HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4, which only the docstring of `Suggested.lean` cites (§2.4). The smallest change: add HyperfiniteLengthCategoriesPartII §1.2 and §4.10 and HyperfiniteLengthCategoriesPartIII §§1.2 and 2.4 to the lists of "The framework", and §4.10 to the needs of 3.13 and to the supplier contracts.

## C02 — Three needs lines omit a section that the statement or the route of their section uses

An implementer who schedules a section from its needs line misses a prerequisite in three places; none creates a cycle. (i) The route of 2.7(d) (line 271) starts from "fee_i ≤ ρ_i·(‖warm_i‖ + ‖F‖) (1.2(d))", and the needs of 2.7 (line 273) list §§1.3, 1.4 and 2.6 only. (ii) The definition of a level in 2.12 (line 395) asks Room(c, B) and Pose(c, P, B, R_i), and 2.12(a) uses the seed rays and B = 10P², all of 2.6; the needs of 2.12 (line 414) list §§1.2, 1.3 and 2.7–2.11. (iii) "Ticketed" in 3.15 (line 499) is said of a draw (2.9(c)), of objects X^k embedding in V (SamplingFromExpandingNets §2.11(a)) and of rigs with lasers and choirs (SamplingFromExpandingNets §§1.4 and 1.5); the needs of 3.15 (line 514) list §§1.3, 3.13 and 3.14 and SamplingFromExpandingNets 1.2 only. The smallest change: add §1.2 to the needs of 2.7, §2.6 to those of 2.12, and §2.9 with SamplingFromExpandingNets 1.4, 1.5 and 2.11 to those of 3.15, and the same items to the Dependencies paragraphs of Layers 2 and 3 (lines 429 and 574).

## C03 — The sentence that every statement is proved in files with no sorry or axiom could be confirmed for one file of forty

"Sources and statuses" (line 32) says that every statement is proved by a declaration with a closed term in the files its Locator line names, "which contain no sorry or axiom". The filed text gives this status and it stays. What can be confirmed from the text held for the review is SAM/Sampling.lean alone: it has neither word, and its `Can.step`, `Can.powers`, `Can.run`, `Cue.cash` and `sampling` are closed terms whose hypotheses are those of 4.18(c), 4.19(a) and 4.19(b) (OAI26lib lines 32, 46, 51, 69 and 90). The manifest's `version_note` says the other files "were read at the same commit"; a sentence there saying who checked the absence of sorry and axiom in them, and how, would let a reader rely on the README's claim. No change to the README is asked.

## N01 — The paragraph "Letters" is not complete

It says p is a flag in 1.2 only, but p is a flag in 1.5 as well (the opposite pair (p, m)) and a mask in 3.14(b); q is a mask in 1.1 as well; e is a family of masks in 1.4(b), a permutation in 2.10 and an exponent in 4.19(b), not only a design; and the clock's t = L·g (used as such in 2.8(b) and 3.17) is also the cut level X_t everywhere. One sentence saying that the list covers the clashes inside a section would do.

## The adversarial pass

`Suggested.lean` declares nothing (a module docstring and an empty namespace), so there is no declaration row and no elaborated signature to compare. Every README target follows; "ok" stands beside the values computed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: return adds p first | plane witness | (1_w + 1_u) + M = const_1 + M = 1_v; 1_w + (1_u + M) = 1_w + 0 = 1_w | ok | none |
| Conventions: row order | q = 2, m = 3 | pinned `finProdFinEquiv` sends x to x.2 + n·x.1; index 4 = 1 + 3·1 | ok | none |
| Conventions: notes | wall at M − j | {c : M − j ≤ M − c − 1} = {c < j}; with M − j it is {c ≤ j} | ok | none |
| 1.1(b) painted flags | indicator of p; x = −indicator; b = 0 | cuts ⊤, s(p), ⊥ on t ≤ 0, (0, 1], t > 1; flag of −x is shift(1_(s(¬p)), −1); scale by 0 gives const_0, painted by 0 | ok | none |
| 1.1 Check "cuts use ≤" | t < x for an indicator | value s(p) at t = 0 but ⊤ just below 0: violates "grained" (HyperfiniteLengthCategoriesPartIV §1.2(i)–(ii)) unless s(p) = ⊤ | ok | none |
| 1.1(d) walls | n = 1, u = 1; u = 0 | pair(F, 1_(s(p))) = moment(F, s(p)); negative form moment(F, s(¬p)) − tr F equals the shift rule; u = 0 gives 0 = 0 | ok | none |
| 1.2(a)–(f) | plane witness X = 1_w, P = 1_u, M = shift(1_v, −1) | ret = 1_v; pair(1_w, P) = 0; pair(1_w, M) = −1; width 1; energy 1 + 1 − 0 = 2 = 2·width; (c): 0 ≤ 1 − 1 = 0; ‖P‖² = 1, ‖M‖² = 0 − (1 − 2) = 1; width 1 ≤ √2·2 | ok | none |
| 1.2 not opposite | p = m = const_1 | ret 0 = const_2 ≠ 0 | ok | none |
| 1.2(g) slope and bend | rederived | (e) + (c) + superadditivity give pair(F, Z) − pair(F, P) − ‖F‖²/2 + ‖Y‖²/2 ≤ pair(Y, W′); telescoped sum r_n − r_0 ≤ −pair(F, U) − pair(F, D) | ok | none |
| 1.3 fill | f = 0; f injective; rank-one map of a plane with kernel ℓ | 0; tr X; fill(1_ℓ) = 1 − 1 = 0, fill(1_w) = 1 − 0 = 1, fill(const_1) = 2 − 1 = 1 | ok | none |
| 1.3(b),(c) | constants | ‖1_U‖ ≤ dim U + 1/4; moment(U) + moment(K) ≤ dim(U ⊓ K) + tr X | ok | none |
| 1.4(a)–(c) | plane witness, F = 1_w and F = 1_u; b = 0, 1 in blackouts | mass({a}) = mass({b}) = 0, mass(A) = 1, toll 1, crossing 1; for 1_u: 1, 0, toll 0; b = 1 both sides 0; b = 0 monotonicity; crossing inequality = (a) at (p ∪ q, ¬q) plus (a) at (p, q) | ok | none |
| 1.4(d) price of a toll | k = 0; sliding sum | 0 ≤ width; Σ_(1≤t≤n+k) (f(t − k) − f(t)) = k·f(0) + Σ_(1..n) f − Σ_(1..n) f | ok | none |
| 1.4 Comparison (Lovász) | supermodular monotone f, f(∅) = 0 | L concave and homogeneous, so superadditive; Σ f(e_i) ≤ L(Σ 1_(e_i)) ≤ L(b·1_p) = b·f(p); MatroidOptimization §§4.2, 4.4 state the three facts | ok | none |
| 1.5 twist | zero pairs, k = η = 0, one tap at delay 0 | sees (0, 0, 0, 0): f(⊤) ≤ ⊤, f(⊥) = ⊥; both sides dim f(U); step 6: x ≤ y·N/T with x ≼_d 1 | ok | none |
| 2.6 seed rays | P = 2 | readings ≤ 6P²M = 24M ≤ 40M; law error 2P + 2 = 6 ≤ 40; offsets P, P give −2P²M = −8M; resolution 2PM(x_i − y_i) ≤ M + 1 | ok | none |
| 2.7 first payout | F = 0; algebra of (c), (d) | 0 ≤ h and 0 ≤ h + ε; p·z ≤ avg fill + h − κ + P²Σ fee and p(tr F − z) ≤ κ; a ≤ ε + a²/ε since a²/ε − a + ε = (a − ε/2)²/ε + 3ε/4 | ok | none |
| 2.8 merged rays | q = 2; bound of (c); temper | coefficients (b_0 + 1, t + 1); fee ≤ 2‖F‖‖warm‖ ≤ 2·res B·res P; average ≤ res P/res S + 2·res B·res P/res n | ok | none |
| 2.9 twisted plays | zero ray; signs of "sees" | Pose(c, P, 1), Room(c, 1); warm: unit·w₂(z) ≥ t − unit·i − unit·B; cold: −unit·w₂(z) ≥ t + unit·i − unit·B | ok | none |
| 2.10(a) hinge | weights; constant | 1/2, 1/4, 1/4 give 2, 1, 1; 200(6V₁ + 4D) + 2V₁ = 1202V₁ + 800D ≤ 2404(2a + b + D) = 9,616·edge | ok | none |
| 2.10(b) gates | flip of a lazy step, both bits | bit 1: vertex k moved to p_j(v), step lazy, vertex k + 1 = p_j(v); bit 0: p_j(p_j⁻¹ v) = v | ok | none |
| 2.10(c) bisection | L = 2, b = (1, 0); L = 1 | target 2; pivot(0) = 1 < 2; pivot(1) = 2, not < 2; L = 1: pivot 0, target b_0 | ok | none |
| 2.11 transfer | factor bounds; constants | ρ^L ≥ 2^(−L) gives factor ≥ 32/d; q < 2^(2,000,000(r+1)) ≤ (64/factor)^(2,000,000); 8·4 = 32 | ok | none |
| 2.12 levels, one row | U = ⊥; p = 0; ε split | 0 ≤ h + ε; −avg ≤ 0; ε/2 + factor^n·K·res P ≤ ε | ok | none |
| 3.13 decrement chain | one step; i ≥ n; stop 0 | (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p); E j² = (i − np)² + np(1 − p); max(0 − 1, 0) = 0 | ok | none |
| 3.14 columns | k = 2; cost at walls; second claim with j > i | dim left(1) = dim X, band(1, 2) = range key_1; res(S)·Σ cost = −pair(F, up) − pair(strum F, down) ≤ dim X^k/2; band = ⊥ and left side ≤ 0 | ok | none |
| 3.15 cues, heat | m = 1; j ≤ i and j > i | (1 − p)·0 + p·dim(band(i − 1, i) ⊓ U); dim Pt − stock_U(j) equal for j ≤ i, ≤ 0 = right side for j > i | ok | none |
| 3.16 tally | q = 0; q = 2, m = 3 | 0 − 0 ≤ₐ 0; row 4 = (1, 1); v(q) − v(0) bounds the cue | ok | none |
| 3.17 marches | rows | res(q)·res(m) = res(qm); consensus hypotheses of SamplingFromExpandingNets §2.15(d) met with ℓ = 3 + 3·dim X^k | ok | none |
| 4.18 rows | i = 0; i = j + 1 | −avg ≤ 0 ≤ h + ε; band(j, j + 1) ⊓ U = key_j(W) | ok | none |
| 4.19(a) cash | U = ⊤, i = k | (dim X^k − E res j·dim X) − (dim X^k − avg dim ker) ≤ₐ h | ok | none |
| 4.19(b) sampling | a = 0; k = 0; contradiction step | k ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ b·dim X; dim X^0 = 0; j·δ = ε/2; statement equals Sampling(c, V) of SamplingFromExpandingNets §1.7(a) clause by clause | ok | none |

## Supplier citations of the needs lines

None of the six suppliers is on main or in an open pull request of the roadmap repository; each was opened in its design on the board (packages/<Name>/design/README.md, the latest commit of that file in the board's history; for SamplingFromExpandingNets the design as repaired after the head the package report names, in which the cited ids and clauses are unchanged).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SamplingFromExpandingNets 1.3 | yes, in the board design | yes | (a) beats, locking, u-stable; (b) screens; (c) readers with at most P states and P steps |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in the board design | yes | (c) non-increasing, (d) additive telescoping over internal predicates; (e) telescoping over [n] |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, in the board design | yes | (c) U ≤ V with dim V ≤ dim U gives U = V; modularity of dim |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.1 | yes, in the board design | yes | grains and image grains |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, in the board design | yes | flags, within [a, b], boxes, const; (c) |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.3 | yes, in the board design | yes | (c) indicators 1_u |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, in the board design | yes | (d) +, shift, scale, seg and the cut criterion of the sum; + monotone |
| 1.1 | HyperfiniteLengthCategoriesPartIV 2.5 | yes, in the board design | yes | (e) pulses and stairs; (f) the levelwise comparison |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in the board design | yes | (a) tr additive; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, scale, shift, slope |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in the board design | yes | (a) cone identities; (c) over and pair bounds for boxes; (d) passing and subadditivity of leak_f |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 1.2 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, in the board design | yes | (d) +, shift, scale, seg and the cut criterion of the sum; + monotone |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.9 | yes, in the board design | yes | (b) X + 0 = X |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in the board design | yes | (a) tr additive; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, scale, shift, slope |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in the board design | yes | (a) cone identities; (c) over and pair bounds for boxes; (d) passing and subadditivity of leak_f |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.5 | yes, in the board design | yes | (a) d² = norm² + norm² − 2π; (e) box a gives norm² ≤ a²m |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in the board design | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds of the pairing |
| 1.2 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, in the board design | yes | fine points; (b) d² through pair, d(X, 0) = norm X |
| 1.2 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in the board design | yes | (a) pseudometric; (b) mid, CN inequality, midpoint pairing |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in the board design | yes | (c) rank–nullity on every subobject |
| 1.3 | HyperfiniteLengthCategoriesPartIV 1.3 | yes, in the board design | yes | (c) indicators 1_u |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.6 | yes, in the board design | yes | lifts, (b) linearity; Check lift(1_u, h) = h(u) − h(⊥) |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.7 | yes, in the board design | yes | tr, over, leak_f; (c) leak_f(X, Z) ≤ over(X, Y) + leak_f(Y, T) + over(T, Z) |
| 1.3 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in the board design | yes | (a) tr additive; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, scale, shift, slope |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in the board design | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds of the pairing |
| 1.3 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, in the board design | yes | fine points; (b) d² through pair, d(X, 0) = norm X |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in the board design | yes | (a) pseudometric; (b) mid, CN inequality, midpoint pairing |
| 1.4 | HyperfiniteLengthCategories 4.10 | yes, in the board design | yes | (c) a legal map on a testable type is internal |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.7 | yes, in the board design | yes | (d) small types at G and their testability |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in the board design | yes | (c) non-increasing, (d) additive telescoping over internal predicates; (e) telescoping over [n] |
| 1.4 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in the board design | yes | (a) tr additive; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, scale, shift, slope |
| 1.5 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 1.5 | SamplingFromExpandingNets 1.3 | yes, in the board design | yes | (a) beats, locking, u-stable; (b) screens; (c) readers with at most P states and P steps |
| 1.5 | SamplingFromExpandingNets 4.19 | yes, in the board design | yes | Time = [N] |
| 1.5 | SamplingFromExpandingNets 4.20 | yes, in the board design | yes | T = N − M², lanes, ray, conv, tuned(z), good data (δ_i ≤ M²); (a) Fourier bound; (c) lost lanes with x ≼_d 1 |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in the board design | yes | (c) non-increasing, (d) additive telescoping over internal predicates; (e) telescoping over [n] |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in the board design | yes | (c) rank–nullity on every subobject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, in the board design | yes | (c) Πf, blocks, single, kernels of blocks; (d) products and meets of subobjects |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, in the board design | yes | (d) joins, ΠU = ⋁ single_i(U_i), copi f(ΠU) = ⋁ f_i(U_i) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, in the board design | yes | (d) dim Π = Σ dim |
| 1.5 | HyperfiniteLengthCategoriesPartIV 2.7 | yes, in the board design | yes | tr, over, leak_f; (c) leak_f(X, Z) ≤ over(X, Y) + leak_f(Y, T) + over(T, Z) |
| 1.5 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in the board design | yes | (a) cone identities; (c) over and pair bounds for boxes; (d) passing and subadditivity of leak_f |
| 1.5 | HyperfiniteLengthCategoriesPartVI 4.11 | yes, in the board design | yes | pi of a legal family of flags, tr, moment, pair and d² additive |
| 2.6 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 2.6 | SamplingFromExpandingNets 1.3 | yes, in the board design | yes | (a) beats, locking, u-stable; (b) screens; (c) readers with at most P states and P steps |
| 2.6 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the board design | yes | (a) the four relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g, (b) their laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in the board design | yes | (a) R_G as an ordered field; (b) res, 0 off the moderate elements |
| 2.6 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in the board design | yes | (a) cone identities; (c) over and pair bounds for boxes; (d) passing and subadditivity of leak_f |
| 2.7 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 2.7 | SamplingFromExpandingNets 1.3 | yes, in the board design | yes | (a) beats, locking, u-stable; (b) screens; (c) readers with at most P states and P steps |
| 2.7 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the board design | yes | (a) the four relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g, (b) their laws |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 2.8 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 2.8 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 2.8 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the board design | yes | (a) the four relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g, (b) their laws |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 2.8 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, in the board design | yes | (a) norm of a sum; (c) d(X + Z, Y + Z) ≤ d(X, Y), Lipschitz and Cauchy–Schwarz bounds of the pairing |
| 2.9 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 2.9 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 2.9 | SamplingFromExpandingNets 1.3 | yes, in the board design | yes | (a) beats, locking, u-stable; (b) screens; (c) readers with at most P states and P steps |
| 2.9 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 2.9 | SamplingFromExpandingNets 1.5 | yes, in the board design | yes | (a) plays, choirs, eval, X^k, run_k; (b) menus; (c) solving |
| 2.9 | SamplingFromExpandingNets 2.8 | yes, in the board design | yes | the 2,2 inequality; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b) product inequality; (d) d² ≤ dim V within [0, 1] |
| 2.9 | SamplingFromExpandingNets 4.19 | yes, in the board design | yes | Time = [N] |
| 2.9 | SamplingFromExpandingNets 4.20 | yes, in the board design | yes | T = N − M², lanes, ray, conv, tuned(z), good data (δ_i ≤ M²); (a) Fourier bound; (c) lost lanes with x ≼_d 1 |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in the board design | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in the board design | yes | (c) residue expectations; (d) res of an integral; (e) Dirac, bind, exchange, Cauchy–Schwarz |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 2.9 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, in the board design | yes | (c) telescoping maps over internal predicates |
| 2.9 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, in the board design | yes | (a) cone identities; (c) over and pair bounds for boxes; (d) passing and subadditivity of leak_f |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, in the board design | yes | (a) pseudometric; (b) mid, CN inequality, midpoint pairing |
| 2.10 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 2.10 | SamplingFromExpandingNets 1.6 | yes, in the board design | yes | (a) nets, variance, edge; (b) expansion with the constant 100; (c) Port |
| 2.10 | SamplingFromExpandingNets 2.8 | yes, in the board design | yes | the 2,2 inequality; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b) product inequality; (d) d² ≤ dim V within [0, 1] |
| 2.10 | SamplingFromExpandingNets 2.9 | yes, in the board design | yes | trails as decks over J × Bit, walk(p, x, s) |
| 2.10 | SamplingFromExpandingNets 2.15 | yes, in the board design | yes | (a) gossip runs; (b) mild with 1,000,000, ρ, contraction for n ≼ t; (c) monotone costs; (d) consensus for walks of length t |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes, in the board design | yes | transfer |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 2.11 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 2.11 | SamplingFromExpandingNets 1.6 | yes, in the board design | yes | (a) nets, variance, edge; (b) expansion with the constant 100; (c) Port |
| 2.11 | SamplingFromExpandingNets 2.8 | yes, in the board design | yes | the 2,2 inequality; (a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ); (b) product inequality; (d) d² ≤ dim V within [0, 1] |
| 2.11 | SamplingFromExpandingNets 2.10 | yes, in the board design | yes | (b) res(a^L) ≺ 1, d ≼_(1/res(a^L)) 1, 1 ≼_d res(a^m) for m ≼ L |
| 2.11 | SamplingFromExpandingNets 2.14 | yes, in the board design | yes | held flags; (a) start ≺_(res S) 1 when n = L; (b) casts, held and within [0, 1] |
| 2.11 | SamplingFromExpandingNets 2.15 | yes, in the board design | yes | (a) gossip runs; (b) mild with 1,000,000, ρ, contraction for n ≼ t; (c) monotone costs; (d) consensus for walks of length t |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, in the board design | yes | (a) the four relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g, (b) their laws |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 2.12 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 2.12 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 2.12 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 2.12 | SamplingFromExpandingNets 1.5 | yes, in the board design | yes | (a) plays, choirs, eval, X^k, run_k; (b) menus; (c) solving |
| 2.12 | SamplingFromExpandingNets 2.9 | yes, in the board design | yes | trails as decks over J × Bit, walk(p, x, s) |
| 2.12 | SamplingFromExpandingNets 2.11 | yes, in the board design | yes | (a) embeddings; expansion passes to objects that embed |
| 2.12 | SamplingFromExpandingNets 3.18 | yes, in the board design | yes | (e) sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, in the board design | yes | transfer |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in the board design | yes | (a) R_G as an ordered field; (b) res, 0 off the moderate elements |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in the board design | yes | (c) residue expectations; (d) res of an integral; (e) Dirac, bind, exchange, Cauchy–Schwarz |
| 3.14 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 3.14 | SamplingFromExpandingNets 1.3 | yes, in the board design | yes | (a) beats, locking, u-stable; (b) screens; (c) readers with at most P states and P steps |
| 3.14 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 3.14 | SamplingFromExpandingNets 1.5 | yes, in the board design | yes | (a) plays, choirs, eval, X^k, run_k; (b) menus; (c) solving |
| 3.14 | SamplingFromExpandingNets 4.19 | yes, in the board design | yes | Time = [N] |
| 3.14 | SamplingFromExpandingNets 4.20 | yes, in the board design | yes | T = N − M², lanes, ray, conv, tuned(z), good data (δ_i ≤ M²); (a) Fourier bound; (c) lost lanes with x ≼_d 1 |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, in the board design | yes | (c) Πf, blocks, single, kernels of blocks; (d) products and meets of subobjects |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, in the board design | yes | (d) joins, ΠU = ⋁ single_i(U_i), copi f(ΠU) = ⋁ f_i(U_i) |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, in the board design | yes | (d) dim Π = Σ dim |
| 3.14 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in the board design | yes | (a) tr additive; (b) seg inequality; (c) moment, pair, supermodularity, superadditivity, scale, shift, slope |
| 3.15 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 3.15 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in the board design | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in the board design | yes | (c) residue expectations; (d) res of an integral; (e) Dirac, bind, exchange, Cauchy–Schwarz |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.5 | yes, in the board design | yes | (e) pulses and stairs; (f) the levelwise comparison |
| 3.16 | HyperfiniteLengthCategoriesPartII 3.8 | yes, in the board design | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.11 | yes, in the board design | yes | (c) residue expectations; (d) res of an integral; (e) Dirac, bind, exchange, Cauchy–Schwarz |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | yes, in the board design | yes | (b) residue sums; (c) reindexing and decomposition; (d) averages |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | yes, in the board design | yes | (c) non-increasing, (d) additive telescoping over internal predicates; (e) telescoping over [n] |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in the board design | yes | (c) rank–nullity on every subobject |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, in the board design | yes | (c) Πf, blocks, single, kernels of blocks; (d) products and meets of subobjects |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, in the board design | yes | (d) joins, ΠU = ⋁ single_i(U_i), copi f(ΠU) = ⋁ f_i(U_i) |
| 3.17 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 3.17 | SamplingFromExpandingNets 2.9 | yes, in the board design | yes | trails as decks over J × Bit, walk(p, x, s) |
| 3.17 | SamplingFromExpandingNets 2.11 | yes, in the board design | yes | (a) embeddings; expansion passes to objects that embed |
| 3.17 | SamplingFromExpandingNets 2.14 | yes, in the board design | yes | held flags; (a) start ≺_(res S) 1 when n = L; (b) casts, held and within [0, 1] |
| 3.17 | SamplingFromExpandingNets 2.15 | yes, in the board design | yes | (a) gossip runs; (b) mild with 1,000,000, ρ, contraction for n ≼ t; (c) monotone costs; (d) consensus for walks of length t |
| 3.17 | SamplingFromExpandingNets 3.18 | yes, in the board design | yes | (e) sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 4.18 | SamplingFromExpandingNets 1.2 | yes, in the board design | yes | (a) balanced maps; (b) decks, write, refresh; (c) slim and tiny types, testable decks |
| 4.18 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 4.18 | SamplingFromExpandingNets 2.11 | yes, in the board design | yes | (a) embeddings; expansion passes to objects that embed |
| 4.18 | SamplingFromExpandingNets 3.18 | yes, in the board design | yes | (e) sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 4.19 | SamplingFromExpandingNets 1.1 | yes, in the board design | yes | clocks, q, t, S, M, N, d, fast; (a) the growth chain; g ≤ L |
| 4.19 | SamplingFromExpandingNets 1.4 | yes, in the board design | yes | (a) rigs with the lock, plus, phase and momentum laws, bare maps; (b) lasers with 0 ≤ p ≤ 1, dim X ≤ res P, loss |
| 4.19 | SamplingFromExpandingNets 1.5 | yes, in the board design | yes | (a) plays, choirs, eval, X^k, run_k; (b) menus; (c) solving |
| 4.19 | SamplingFromExpandingNets 1.6 | yes, in the board design | yes | (a) nets, variance, edge; (b) expansion with the constant 100; (c) Port |
| 4.19 | SamplingFromExpandingNets 1.7 | yes, in the board design | yes | (a) Sampling(c, V), with the same hypotheses and order of choice as 4.19(b) |
| 4.19 | SamplingFromExpandingNets 3.18 | yes, in the board design | yes | (e) sites, Supply, and Port gives Supply for fast c with dim V ≼_d 1 |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, in the board design | yes | (c) rank–nullity on every subobject |

## Verified sound

- **Declarations read:** 0 in `Suggested.lean` (it declares nothing). Its docstring names six headline results as not statable and says what each lacks; I confirmed that the pinned Mathlib has `Hyperreal` as `Germ (hyperfilter ℕ) ℝ` (Mathlib/Analysis/Real/Hyperreal.lean) and nothing of internal types, scales or residue fields at a scale, and that the pinned Tau Ceti has no hyperfinite, ultrapower or length-category module. No headline is statable at the pins; none is forced through a stand-in; nothing in the file is padding. The finite bound 3.13(b) is statable but is a route step, as the docstring says.
- **Targets read:** all 19 sections (1.1–1.5, 2.6–2.12, 3.13–3.17, 4.18, 4.19) with every clause, every route and the Conventions; 739 lines of the README and 63 of `Suggested.lean`, none sampled. Headline theorems listed from the README: the sampling theorem 4.19(b), the twist inequality 1.5, the one-row theorem 2.12(c); the docstring adds the transfer theorem 2.11(b), marches with rows by induction (3.17, 4.18(c)) and cash 4.19(a).
- **Checks tested:** 34 Checks and the 5 convention witnesses, each recomputed (table above); none false, none vacuous, none a restatement of its definition.
- **Supplier citations checked:** 139 needs-line citations (table above), each section opened in the supplier's design and each clause the routes name read there; all exist and state what is used. The same for the clause-level citations inside the routes and the supplier contracts (for instance SamplingFromExpandingNets §§1.4(b), 2.8(a), 2.10(b), 2.14(a), 2.15(b)–(d), 3.18(e), 4.20(a) and (c); HyperfiniteLengthCategoriesPartIV §§1.4(d), 2.5(e)–(f), 2.7(c), 3.10(a)–(c), 3.11(a), (c), (d); HyperfiniteLengthCategoriesPartVI §§2.6(a), (c), 3.10(b), 4.11, 4.13(b)).
- **Comparison citations checked:** MetricPoincareInequalities §§2.5(c), 2.6(b), 2.6(f), 2.7(d), 3.8(b)–(d) at its open head (its 3.8(d) has the constant 96K + 16 and its Check gives 9,616 at K = 100); MatroidOptimization §§4.2 and 4.4, SamplingAndDiscreteFourierAnalysis §6.3, ApproximateNashEquilibria §3.1 and CATZeroSpaces §1.1 on main; ContinuousRankLatticesAndFiltrationsPartII §4.5 at its open head; the two sections that HyperfiniteLengthCategoriesPartIV and SamplingFromExpandingNets plan to add to MatroidOptimization Layer 4 and SamplingAndDiscreteFourierAnalysis Layer 2, in those designs (the second has the clause (i) with λ = 1 and the route through powers of s − λ). The eight homonym pointers of "Words with other meanings" into the supplier designs all hold.
- **Pinned declarations:** `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean, value x.2 + n·x.1), `Equiv.addLeft`, `Equiv.addRight` (Mathlib/Algebra/Group/Units/Equiv.lean), `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean): all present.
- **Locators verified:** OAI26TSF, 13 of 13 at their printed pages: §11.1 (p. 294, line 14648), the graph inequality (11.1) (p. 295, line 14707), the rank hypothesis and Theorem 11.6 (p. 296, lines 14724 and 14733), Definitions 11.11 and 11.12 (p. 301), 11.13 (p. 302), 11.14 and 11.15 (p. 305), Lemma 11.16 (p. 307), Definition 11.19 (p. 309), 11.20 (p. 312), 11.21 (p. 313). The seven differences (i)–(vii) of the Comparison of 4.19 agree with the text there (a seed of H fair bits and the bound in expectation; the threshold test; the tiled law; K² with K ≥ 10 for every length; |X| ≤ 10). OAI26lib: SAM/Sampling.lean read whole; the declarations its Locator lines name there exist, and the names of Start, March, Cue, Cool, Keyboard, Phase, SeedRay, Score, Rig and Spec that it uses (`first_row`, `Site.march`, `Site.trip_slim`, the march's `cue` and `out`, `Cue.base`, `Ticketed`, `cool`, `finalStop`, `index`, `cool_end`, `band`, `band_last`, `Short`, `OK`, `Draw`, `Choir`, `Sampling`, `Supply`) are the ones the README's Locator lines give.
- **Ownership:** no section restates a statement of a supplier design, of a roadmap on main or of an open roadmap; `Suggested.lean` declares no name. The closest roadmaps by vocabulary (the PressureLawsAndTaggedPackets parts, MetricPoincareInequalities, the SimultaneousFeasibilityOfPrices parts) own none of these objects.
- **Policy:** the pull request changes only the package folder and its report; no supplier addition (the additions record is empty); no gap, no "must provide"; `theorem` only; no `set_option`; no pull-request number, date or process narrative in the README or the docstring; Locator lines give files and declaration names without line numbers; no computational algorithm.
- **Dependency check** (run on the package README):

  ```
  depcheck: 136 roadmaps, 666 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line. The counts changed between two runs (136 and 666, then 138 and 677), with 0 problems each time.
- **Section check:**

  ```
  sections: 0 finding(s) against 3dadbbc7fd14 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

Filed text: 19 sections compared, with the four opening paragraphs (scope, statuses, owned elsewhere and notation, the manuscript) and the end goal; departures: none. Notes on the comparison, none a departure: the filed citations Part I §n and H.I–H.VI §n follow those texts to the ids k.n their designs give them; the filed needs "MPI §8", "MPI §§5–6", "MPI §7" and the two additions to MatroidOptimization and SamplingAndDiscreteFourierAnalysis are carried in the Comparison paragraphs of 2.10, 2.11, 3.17, 1.3 and 1.5 with their sections, the filed Classification lines themselves saying that the routes are not instances of those statements; the slip "minus b" in the route of the filed §16 (board issue 41559) is written "minus res(q)·b"; "[q^a] G-small" is written out in 4.18(c). The filed status (proved in the collection's Lean development, T1) is carried unchanged; the filed end goal is in the Summary in the README's own words.

Source independence: 16 passages compared with 2 sources (13 at the OAI26TSF locators above and 3 further: the setup of its §11.1.1, Definitions 11.3 and 11.4; the README's 4.18(c), 4.19(a) and 4.19(b) beside SAM/Sampling.lean), none shared beyond statements the mathematics forces; largest share OAI26lib, 19 Locator lines naming 40 files against 13 locators of OAI26TSF; contents compared with OAI26TSF §§11.1.1–11.1.5: independent (the README's Layers 2 and 3 use other methods than its §§11.1.4 and 11.1.5, as the Comparison of 4.19 says); OAI26lib is a folder of Lean files with no table of contents, and only one of its files could be read, so its wording and its import order were compared for that file alone.

Research link: The headline is the sampling theorem of the formal library accompanying OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (OAI26lib, SAM/Sampling.lean; OAI26TSF Theorem 11.6 is its manuscript counterpart); the collection's proofs of that result and of two statements on elliptic L-functions use it. Rests on the README's Summary and on both texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the sampling theorem is `sampling` in openai/math, lean/OAI/NumberTheory/EllipticRank/SAM/Sampling.lean (read), which meets the published-mathematics, personal-mathematics and importance tests; no refereed source exists. Field: mathematics (linear algebra in length categories, nonstandard methods). Authors: OpenAI; no match with the pull request's author.

## Not verifiable

- **The suppliers are not in the tree.** SamplingFromExpandingNets and HyperfiniteLengthCategories with its Parts II, III, IV and VI are designs on the board: none is on main, in an open pull request of the roadmap repository or in the merge order, and the board's records show the HyperfiniteLengthCategories designs under review with changes asked and the SamplingFromExpandingNets design after a second repair. The dependency check therefore sees none of the 139 supplier edges, and its "0 problems" says nothing about them; the citations hold against the designs as they stand, and their ids can still move. For the same reason I could not test how the repository's tools will read the unsigned form "Supplier k.n" of the needs lines once the suppliers exist; several of those ids (1.1–1.5, 2.6–2.11, 4.19) are also section numbers of this roadmap, so the form should be tested, and the section sign added, when the suppliers resolve.
- **Thirty-nine of the forty library files.** Only SAM/Sampling.lean is held for the review. The declaration names of the other Locator lines, the statement that those files contain no sorry or axiom (C03), and the wording and arrangement of the README against them were not checked.
- **The consumers.** ObstructionToMixingPartIII, ObstructionToMixing, ObstructionToMixingPartII, InterpolationAtRetainedPlacesPartV and RestrictionToSynchronizedIntervalsPartVIII exist as filed texts on the board only; what the README says of them agrees with those texts (the goal derived from the one hypothesis of Part III §21(e); the citations of §19(b)). For ExistenceOfInitialSquares I found the citation in its triage, not in its filed text.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries the largest share of the locators (40 files named); only SAM/Sampling.lean was readable, so wording, arrangement and the "no sorry or axiom" statement were checked for that file alone.
- **Merge order.** All six suppliers are board designs outside the merge order; whether the package waits for them before it is ported is a decision for the board (README, Exact supplier contracts).
- **Licence.** The References give Apache License 2.0 for openai/math at commit 25d68c0; the manifest records both texts as author-page; the repository's licence file was not among the texts held for this review.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "78b75b01ded57230ad49c4a3e2092e424faf9c2a", "job": "RT-SamplingFromExpandingNetsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
