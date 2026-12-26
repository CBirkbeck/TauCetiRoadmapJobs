<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46584#issuecomment-8098130707 -->
Red team round 2 pass b (claude) of 357a3af

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources, none shared beyond one run of 8 consecutive words that the mathematics forces (the range of the number of copies, Comparison of 2.3, OAI26TSF line 17478); largest share OAI26lib, 14 of 26 locators; OAI26lib has no table of contents (files grouped here by subject); contents also compared with OAI26TSF Section 13 (13.1, 13.2 with 13.2.1–13.2.9, 13.3): independent, Layer 3 has no counterpart there.

**Research link:** The extraction theorem (2.8) is the Lean form of OAI26TSF Theorem 13.5 (OpenAI, 2026), an input of that manuscript's finiteness of Tate–Shafarevich groups and of OAI26BSD (OpenAI, 2026) on rank and order of vanishing for elliptic curves over ℚ; this rests on the README's Summary and Comparisons and on OAI26TSF pp. 348–352 and 383, read here.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: openai/math carries both headlines (ER/Flux/Solver.lean with X/Main.lean; ER/Desk/Score.lean with X/Music.lean) and the Gaussian hinge functions (RC/Leaf/Normal.lean), all opened. Field: mathematics (nonstandard analysis, modular lattices, probability). No refereed source; no author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and one format note, none blocking. Every line of `packages/ExtractionOfGaussianFlags/README.md`, `Suggested.lean`, the two units under `additions/`, `additions.json` and the filed text was read. Each remark of round 1 is repaired at this head, or settled with a reason that still holds, and no repair introduced an error (table below). The full pass was run again. This round the definitions and both headline statements were compared with 28 of the collection's Lean files, and the supplier sections with the designs and open heads that carry them: the statements agree, hypothesis for hypothesis.

Source independence: 12 passages compared with 3 sources, none shared beyond one run of 8 consecutive words that the mathematics forces (the range of the number of copies, Comparison of 2.3, OAI26TSF line 17478); largest share OAI26lib, 14 of 26 locators; OAI26lib has no table of contents (files grouped here by subject); contents also compared with OAI26TSF Section 13 (13.1, 13.2 with 13.2.1–13.2.9, 13.3): independent, Layer 3 has no counterpart there.

Research link: The extraction theorem (2.8) is the Lean form of OAI26TSF Theorem 13.5 (OpenAI, 2026), an input of that manuscript's finiteness of Tate–Shafarevich groups and of OAI26BSD (OpenAI, 2026) on rank and order of vanishing for elliptic curves over ℚ; this rests on the README's Summary and Comparisons and on OAI26TSF pp. 348–352 and 383, read here.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: openai/math carries both headlines (ER/Flux/Solver.lean with X/Main.lean; ER/Desk/Score.lean with X/Music.lean) and the Gaussian hinge functions (RC/Leaf/Normal.lean), all opened. Field: mathematics (nonstandard analysis, modular lattices, probability). No refereed source; no author matches the pull request's author.

## Round 1 at this head

Round 1 raised no finding; its small corrections and format notes are checked here one by one.

| Round-1 remark | Status | Witness at this head |
| --- | --- | --- |
| Pass a, C01: four theorems of `Suggested.lean` are the Gaussian case of StandardDistributions §1.13, a fifth a corollary | repaired (by the second settlement the remark offered) | `Suggested.lean` lines 66–67, 73–74, 81–82, 89–90: "This is StandardDistributions §1.13 (hinge moments of a real random variable) for the standard Gaussian, `h_1 = owe` and `h_2 = tail`"; lines 100–101: "from `gaussHinge_homogeneous` at `t = 1/b` and `gaussTail_le_exp`". Each docstring claim checked against the unit (its Gaussian paragraph and its homogeneity bullet). No statement, name or binder changed: the elaborated types are those of round 1. |
| Pass a, C02 and pass b, C02: "fails at (a, b) alone" in the third Check of 2.3 | repaired | README line 159: "and submodularity fails, for instance at (a, b), as 0 + 1 ≤ 0 + 0 is false". Recomputed: a ⊓ b = (⊥, ⊥), a ⊔ b = (⊥, P), slack 0 + 1 against 0 + 0; also at (⊥, ⊤), (U, P): 1 + 0 against 0 + 0. a, b tight, a ⊔ b not. |
| Pass a, C03: the clock size of the Check of 2.5 was not the q of a clock | repaired | README line 199: "take L = ⌊57·Qbits_K/1100000⌋ and q = 2^L". Recomputed against SamplingFromExpandingNets §1.1 (q = 2^L, 2^((2^L)^10) ≤ horizonN) and HyperfiniteLengthCategoriesPartII §5.14(b)–(c) (horizonN = ⌈exp(Q_K^(57/100000))⌉): q^10 ≤ Q_K^(57/110000) ≤ Q_K^(57/100000); q^20000 ≥ Q_K^(1140/1100)/2^20000 ≥ Q_K. The last sentence (a clock exists when 2^(L·g³) is moderate at G for an infinite g ≤ L) is the definition of §1.1. |
| Pass a, C04 and pass b, C01: uses missing from the Dependencies | repaired | Line 127: "HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 3.12, 3.13, 4.15 and 4.16 … and, in a Check only, HyperfiniteLengthCategoriesPartIII §2.22"; line 194: "*Needs:* §§1.1 and 2.3; …"; line 330: 2.5 lists "HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 and 3.13", 2.6 lists "HyperfiniteLengthCategoriesPartIV §1.2 … and, in a Check only, HyperfiniteLengthCategoriesPartVI §1.2", 2.7 lists "HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4". Every added id exists in its supplier and states what is used (table of citations below). A scan of the supplier sections cited in each section's body against its entry leaves only the three comparisons (HyperfiniteLengthCategoriesPartVI §2.7 and StochasticOrders §4.5 at 1.2, MetricPoincareInequalities §1.1 at 2.5). One residue of the same kind, at 3.10, is C03 below. |
| Pass a, C05: a second adder of a section at the end of StochasticOrders Layer 4 is planned | settled (not actionable in this package); the reason holds | Among the board's packages only this one adds a unit to StochasticOrders, and only this one adds to Layer 1 of StandardDistributions (ids 1.13 and 4.6 have one adder each today). Not raised again. |
| Pass a, N01 and pass b, N01: the *Needs:* lines of 1.2 and 2.6 cite the added units by layer and subject | settled (disputed with a reason); the reason holds | StandardDistributions on main ends Layer 1 at §1.12 and StochasticOrders ends Layer 4 at §4.5, so a signed id on a *Needs:* line cannot resolve before the units are applied; the ids stand in the Dependencies (lines 127, 330) and the contracts (lines 584, 588). Not raised again. |
| Pass a, N02: the locator of Slack_0 = Q_510000000 | repaired | Line 47: "(clause (d) of HyperfiniteLengthCategoriesPartII §5.14)"; §5.14(d) of that design states Slack_0 = Q_K. |
| Pass b, N02: name the library's submodularity | repaired | Line 137: "(the inequality of Tau Ceti's `TauCeti.IsSubmodular`)"; the declaration is `IsSubmodular` in namespace `TauCeti`, file `TauCeti/Order/Lattice/Submodular.lean`: f(a ⊔ b) + f(a ⊓ b) ≤ f(a) + f(b). Listed under "From Tau Ceti" as named and not applied, which is accurate. |

## C01 — The Check "Order of the entries" of 1.1 reads the matrix calculus in a category that has no hyperfinite products

The Check (line 84) says "Read the calculus in the vector spaces over a field k with their dimension (the algebraic length categories of HyperfiniteLengthCategoriesPartIII §2.22), take I = J = K = {1, 2}". A reader who opens §2.22 finds that an algebraic length category has binary products only and "no index types" (its clause (a)), and that the calculus which holds there is that of §§2.5–3.14 (HyperfiniteLengthCategoriesPartIII §3.23(a)), which stops before the hyperfinite products, Σ and copi of §§4.15–4.16; so matrix(m) and entry(f) of 1.1(b) are not defined there, and the Check tests the rule in a setting the cited section does not provide. The computation itself is right (g·f = [[0, 0], [0, 1]], f·g = [[1, 0], [0, 0]]).

The smallest change: present it as the case the rule must specialise to, the ordinary 2 × 2 matrices of linear maps k² → k² (the finite biproduct calculus the Comparison of 1.1 names, Mathlib's `CategoryTheory.Limits.biproduct.matrix`), without attributing hyperfinite products to §2.22. The Check "Injectivity of id + id" of 2.5 is sound as it stands, since sums and injectivity of maps of an algebraic length category are HyperfiniteLengthCategoriesPartIII §3.23(a); it could cite §3.23 beside §2.22, and so could the Dependencies entry for 2.5.

## C02 — "The zero family is no certificate" (Checks of 2.6) holds for a nonempty index set only

The Check (line 234) refutes F ≡ 0 at v = 1_({i}), which needs an i ∈ I. For I empty the only temperature is 0, σ ≡ 0, and (law) is the diagonal case that the preceding Check shows to hold when dim V > 0 and f ≤ G; (zero), (box), (cov), (keep+) and (keep−) hold as before. So on an empty index set the zero family is a ray certificate, and Output(P) at I = ∅ only asks for a W of positive dimension with P(W, ok), ok(⊤) and ok(⊥). An implementer who turns the Check's title into a lemma would state something false. Adding "for I nonempty" to the title, and the sentence "for I empty the zero family is a certificate whenever dim V > 0 and f ≤ G", makes it exact.

## C03 — The Dependencies entry for 3.10 omits the sections of the notions its statement uses

3.10 is the first section of Layer 3 and its *Needs:* line names no section of this roadmap, so its supplier sections are exactly those of its entry (line 460): HyperfiniteLengthCategories §4.12, HyperfiniteLengthCategoriesPartII §§3.8 and 4.12, HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5 and 2.6. Its statement uses more: "small at G" (HyperfiniteLengthCategoriesPartII §2.7(d)), "G-moderate" (§1.2(d)), res and R_G in mass(i) = res right(i) − res left(i) (§2.6), legal families of subobjects (HyperfiniteLengthCategoriesPartIII §3.9), the ceiling ⌈(b − a)/d⌉ on ℝˢ (HyperfiniteLengthCategories §3.7), and its route (a) is a transfer (HyperfiniteLengthCategories §2.5). They reach 3.10 only through the needs of HyperfiniteLengthCategoriesPartIV §1.1. This is the kind of omission round 1 corrected for Layer 2. Add them to the entry, and HyperfiniteLengthCategoriesPartIII to the closing clause of the *Needs:* line; all are earlier in the merge order and no cycle arises.

## N01 — In the Check "Order of the entries" of 1.1, k is the field, k is also the row index of entry(g)(k, j), and K is an index type; one letter each would help

## Questions for the author

- none

## Supplier citations of the sections

The HyperfiniteLengthCategories family has accepted designs on the board and no folder yet; "design" means the section was opened in that design at this round. The sections of each row are those the layer's Dependencies paragraph lists for the section, which the *Needs:* line points to.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.10, 4.11 | yes (design) | yes | §3.6(e): std(n) < idx, used by the fourth Check |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10, 4.11, 4.12, 5.14 | yes (design) | yes | §2.6(b): res is 0 off the moderate elements; §3.8(c)–(d) uniform bounds; §4.12(b) residue sums over light sets and small types; §5.14(f) internal bijections |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 3.12, 3.13, 4.15, 4.16 | yes (design) | yes | §4.15(c) block identities; §4.16(b)–(c) copi(f)∘single_i = f_i, Σ single_i∘eval_i = id, block f∘single_i = single_i∘f_i |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.22 (Check only) | yes (design) | partly | binary products only, no index types: C01 |
| 1.2 | StandardDistributions Layer 1 (§1.13) | yes (unit of this package; on main the layer ends at §1.12) | yes | bounds, Lipschitz, homogeneity, exponential bound, Gaussian values |
| 1.2 | HyperfiniteLengthCategories §§2.5, 3.7 | yes (design) | yes | |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 | yes (design) | yes | §2.6(a): val is the inclusion of a subfield, so distinct elements differ by a non-tiny amount; §2.7(c) legal maps of two variables |
| 2.3 | HyperfiniteLengthCategories §§2.4, 3.8, 4.9 | yes (design) | yes | |
| 2.3 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | yes (design) | yes | §1.2(d) closure of tiny elements |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.14 | yes (design) | yes | D is defined in §2.7 and, for subobjects, in §3.9(c) |
| 2.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | sectors form a bounded lattice; through(a, b) = (a.hi, b.lo ⊔ a.hi); dim obj(through(a, b)) = D(b.lo, a.hi), clause (a) |
| 2.4 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 | yes (design) | yes | products of small types are small, §4.12(a) |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 3.14, 4.15, 4.17 | yes (design) | yes | §3.13(a) injective with dim Y ≤ dim X is bijective; §4.15(c) kernels and ranges of blocks; §4.17(d) dim of a product |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | composite sectors |
| 2.5 | GlobalAndLocalRegisters §4.11 | yes (open head) | yes | depth complete at D ∈ ℕˢ |
| 2.5 | SamplingFromExpandingNets §§1.1 and 1.6 | yes (open head) | yes | Port(c, V): 2^50 ≤ h ≤ q, 2^40·s ≤ h, a net expanding at res q, as restated |
| 2.5 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7, 5.14 | yes (design) | yes | §5.14(b)–(c) for the Check on the clock |
| 2.5 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13 | yes (design) | yes | §3.12(a): the maps X → Y form an abelian group |
| 2.5 | HyperfiniteLengthCategoriesPartIII §2.22 (Check only) | yes (design) | yes | with §3.23(a), not listed: C01 |
| 2.6 | StochasticOrders Layer 4 (§4.6) | yes (unit of this package; on main the layer ends at §4.5) | yes | Remark only, at n = 2 |
| 2.6 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8 | yes (design) | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12, 5.14 | yes (design) | yes | (C1)–(C4) are clauses (b)–(d) of §5.14 |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 | yes (design) | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (design) | yes | flags, box, 0 = const_0 |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§2.5, 3.9, 3.10, 4.13 | yes (design) | yes | §2.5(d) is the identity of the Remark; §4.13(e): lanes are internal maps [n] → packets × bits |
| 2.6 | HyperfiniteLengthCategoriesPartVI §1.2 (Check only) | yes (design) | yes | clause (b): tail(Z, U, a)² integrates max(f − k + a, 0)² |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.10, 4.11, 4.12, 5.14 | yes (design) | yes | slim measures and §4.11(b), (d) for (g) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 | yes (design) | yes | X + Y = combine(X, Y, +), §1.4(d) |
| 2.7 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12, 4.13 | yes (design) | yes | integral flags on [a, b]; excess and flat at T against m in §4.13(d); tapes and align in (e) |
| 2.9 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 4.12 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.13, 4.15 | yes (design) | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartIV §1.2 | yes (design) | yes | |
| 3.10 | HyperfiniteLengthCategories §4.12 | yes (design) | yes | selection, clause (e) |
| 3.10 | HyperfiniteLengthCategoriesPartII §§3.8, 4.12 | yes (design) | yes | further sections used and not listed: C03 |
| 3.10 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.3, 1.4, 2.5, 2.6 | yes (design) | yes | §1.2(a): X_t = X_(ceil_s t); §2.5(e)–(f); §2.6(a) |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes (design) | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (design) | yes | join criterion, clause (d) |
| 3.11 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | closure under products, clause (c) |
| 3.12 | HyperfiniteLengthCategoriesPartII §§3.8, 4.11, 4.12, 5.14 | yes (design) | yes | legal extrema, §3.8(e) |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.16, 4.17 | yes (design) | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4, 2.7, 3.10 | yes (design) | yes | moves, §1.4(e); pair under moves, §3.10(e) |
| 3.12 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.11, 4.13 | yes (design) | yes | tail² and d² of products are residue sums, §4.11(b) |
| 3.13 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 | yes (design) | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 | yes (design) | yes | §2.7(a) monotonicity and shift rules of tail; §3.9(d) fine view of weight dim V |
| 3.14 | HyperfiniteLengthCategories §3.8 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.11, 4.12, 5.14 | yes (design) | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartIV §§1.2, 3.8, 3.9 | yes (design) | yes | codes of shift and ⊔, §3.8(d); the joint frame, §3.9 |
| 3.14 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12 | yes (design) | yes | tail(X, Y, a) = d(shift(X, val a) ⊔ Y, Y), §3.10(b); d² in a frame, §4.12(d) |
| StandardDistributions §1.13 (unit) | StandardDistributions §1.10 | yes (main) | yes | E|X − m| = √(2v/π) at n = 1; the pinned `TauCeti.Probability.integral_abs_gaussianReal` |
| StochasticOrders §4.6 (unit) | StochasticOrders §4.1 | yes (main) | yes | stop-loss form of the increasing convex order; antisymmetry on integrable laws |

2.8 cites this roadmap's 2.5–2.7 only. MetricPoincareInequalities §1.1(a) is compared at 2.5 and is on no *Needs:* line; the section exists at its open head, and that roadmap is earlier in the merge order.

## Declarations and targets

`Suggested.lean` has no `variable`, no `include`, no instance argument and no `set_option`; every binder is in the declaration's own signature.

| Declaration | Section | Context | README statement | Agreement |
| --- | --- | --- | --- | --- |
| `gaussOwe` (def) | 1.2 | σ a : ℝ; body ∫ max(σx + a, 0) d`gaussianReal 0 1` | owe(σ, a) | same; total (0 if not integrable, but the integrand is in L²) |
| `gaussTail` (def) | 1.2 | σ a : ℝ; body √∫ max(σx + a, 0)² | tail(σ, a) | same |
| `gaussHinge_bounds` | 1.2(d) | σ a : ℝ | 0 ≤ owe ≤ tail ≤ \|σ\| + \|a\| | same |
| `gaussHinge_lipschitz` | 1.2(d) | σ a τ b : ℝ | both 1-Lipschitz for \|σ − τ\| + \|a − b\| | same |
| `gaussHinge_homogeneous` | 1.2(d) | {t : ℝ}, 0 ≤ t, σ a : ℝ | tail(tσ, ta) = t·tail(σ, a), the same for owe, t ≥ 0 | same |
| `gaussTail_le_exp` | 1.2(d) | σ a : ℝ | tail(σ, a) ≤ exp(a + σ²) | same |
| `gaussHinge_zero_right` | 1.2(d) | σ : ℝ | owe(σ, 0) = \|σ\|/√(2π), tail(σ, 0)² = σ²/2 | same |
| `gaussTail_neg_le` | 1.2(d) | {b : ℝ}, 0 < b, σ a : ℝ | tail(σ, −a) ≤ b·exp(−a/b + (σ/b)²), every real a | same (`-a / b` is (−a)/b) |
| `TauCetiRoadmap.StochasticOrders.eq_of_integral_max_sub_pow_eq` (unit) | StochasticOrders §4.6 | μ ν probability measures on ℝ, 1 ≤ n, \|x\|ⁿ integrable under both | equal degree-n stop-loss transforms at every t give μ = ν | same |

README targets read: 1.1(a)–(d), 1.2(a)–(d), 2.3(a)–(d), 2.4(a)–(b), 2.5(a)–(c), 2.6(a)–(d) with its Remark, 2.7(a)–(g), 2.8, 2.9(a)–(e), 3.10(a)–(d), 3.11(a)–(c), 3.12(a)–(b), 3.13(a)–(d), 3.14(a)–(e).

## The adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `gaussHinge_bounds` | (σ, a) = (1, 0), (0, 2), (0, −2), (−1, 0) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; 2 ≤ 2 ≤ 2; 0 ≤ 0 ≤ 2; 0.39894 ≤ 0.70711 ≤ 1 | true (tail ≤ √(σ² + a²)) | none |
| `gaussHinge_lipschitz` | (1, 0) against (−1, 0); (0, 2) against (0, −2) | 0 ≤ 2 for both; 2 ≤ 4 for both | true (difference bounded by the L² norm of (σ − τ)x + (a − b)) | none |
| `gaussHinge_homogeneous` | t = 0; t = 2 at (1, 0); t = −1 | 0 = 0; 1.41421 = 2·0.70711; tail(−1, 0) = 0.70711 ≠ −0.70711 | true; t ≥ 0 needed and present | none |
| `gaussTail_le_exp` | (1, 0); (0, −5); (3, 0) | 0.70711 ≤ 2.71828; 0 ≤ 0.00674; 2.12132 ≤ e⁹ | true: E max(σx + a, 0)² ≤ e^(2a)·E e^(2σx) = e^(2a + 2σ²) | none |
| `gaussHinge_zero_right` | σ = 0, 1, −2 | 0 and 0; 0.39894 and 1/2; 0.79788 = 2/√(2π) and 2 = 4/2 | true; the absolute value is needed at σ = −2 | none |
| `gaussTail_neg_le` | (σ, a, b) = (0, −1, 1), (1, 1, 1), (1, 0, 1/100), (0, −2, 2) | 1 ≤ e; 0.27448 ≤ 1; 0.70711 ≤ e^10000/100; 2 ≤ 2e | true for every real a | none |
| 1.2 Check "A computed tail" | tail(1, −1)² | 2·0.158655 − 0.241971 = 0.075339; root 0.27448 | true | none |
| 1.2(c) | σ = a = b; b g-tiny | htail(b, −b) = 0.27448·b, not ≺ b; for g-tiny b, val σ ≼ b gives σ = 0 and rtail(0, −a) = res max(−val a, 0) = 0 ≺ b | b ≺ a needed and present; the tiny case of the route holds | none |
| 1.2(d) values, route | max(σx, 0) = (σx + \|σ\|\|x\|)/2 | (0 + \|σ\|·0.79788)/2 = 0.39894·\|σ\|; (σ²·1 + σ\|σ\|·0)/2 = σ²/2 | true | none |
| Conventions, spin | g = (1 2 3), v = 1_({1}) | v_(g⁻¹ i) is 1 at i = 2; v_(g(i)) is 1 at i = 3 | true | none |
| Conventions, order of the scales | 100 < 502900000 < 503000000 < 509999900; Slack_600000000; Slack_0 | (C1) three times; (C2) with Q_509999999 ≥ Q_509999900; Slack_0 = Q_510000000 by §5.14(d), then (C3) at 0 < 600000000 | locPrice < precision < accuracy < locTier < receipt < ledgerD | none |
| 1.1 Check "Order of the entries" | f = [[0, 1], [0, 0]], g = [[0, 0], [1, 0]] | g·f = [[0, 0], [0, 1]]; f·g = [[1, 0], [0, 0]] | the computation is right; the setting is not the cited one | C01, N01 |
| 1.1 Checks on Reps | k ≡ 0; k ≡ 1; I = {i₀}, k = 3; I = pt, k = idx at ⊥ | 0 = 0; Σ_p f(index p) = Σ_i f(i); 3f(i₀); card idx not finite, res(idx) = 0, hsum = idx·a(∗) | true; the collection's sum_reps has the hypothesis that the counts are moderate | none |
| 2.3 identity arrow | tight a = (u, u) ≤ b = (w, w), unit 1 | dim w − dim u against D(w, u) = dim w − dim(w ⊓ u) = dim w − dim u; through(a, b) = (u, w) | true, an equality | none |
| 2.3 second Check | a = (⊥, ⊥), b = (⊥, ⊤), pass = hi | dim V against D(⊥, ⊥) = 0 | the width bound fails, as stated | none |
| 2.3(d) | a, b tight | slack(a ⊔ b) ≤ slack(a) + slack(b) − slack(a ⊓ b) ≤ tiny − min(slack(a ⊓ b), 0); ≥ min(slack(a ⊔ b), 0) | tiny; val is exactly additive (R_H is a subfield of ℝˢ) | none |
| 2.4 Check | dim O = 1, sector of O^I | dim obj(s) ≤ res(\|I\|ₕ)·1; 2·res(\|I\|ₕ) + 1 > res(\|I\|ₕ) | true | none |
| 2.5 Check, clock size | L = ⌊57·Qbits_K/1100000⌋; q = Q_509999999 | Q_K^(57/1100000)/2 ≤ q ≤ Q_K^(57/1100000); q^10·log 2 ≤ Q_K^(57/100000); q^20000 ≥ Q_K; Q_510000000 exceeds every power of Q_509999999 | the first meets the size clause and the horizon clause; the second fails v(ledgerD) ≼_q 1 | none |
| 2.6 normalisation of σ | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1} | √(2·0.693147) = 1.17741; √0.693147 = 0.83255 | true | none |
| 2.6 (law) on the diagonal | v = w; f > G with a = v(f); dim V = 0, a = 1 | val max(res a, 0)² against max(a, 0)², difference G-tiny times moderate; 0 against v(f)²; 0 against 1 | holds iff dim V > 0 and f ≤ G, as stated | none |
| 2.6 zero family | I nonempty, v = 1_({i}); I empty | 0 against (log 2)/2 = 0.34657; for I = ∅ every clause holds | no certificate for I nonempty; a certificate for I = ∅ | C02 |
| 2.6(d) and its Check | \|I\|ₕ ≤ Q_503000000^k; \|I\|ₕ = 1 | lanes·(\|I\|ₕ + 1)·log 2 ≤ 2·Slack_690000000·Q^k ≤ Slack_690000000² ≤ Slack_689000000; (2·2)ⁿ = 4ⁿ | true by (C2), (C3), (C4) | none |
| 2.6 Remark | (law) at a = 0 in both orders | σ²/2 + σ²/2 = σ² against tail(X, Y, 0)² + tail(Y, X, 0)² = d(X, Y)² | true | none |
| 2.7 Checks | LocStep at i = 99, 100, 509999900; three lines of a plane | fails, holds, holds; apart 0 and 2; bad 0 with c = ⊤, 1 with c = ⊥ | true | none |
| 2.7(g)(ii) Check | weights ε and 1, f = (1, 0), g = (res(1/ε), 0) | ∫f = ε ≺ 1; ∫g = ε·(1/ε) = 1 | the bound on g is needed, as stated | none |
| 2.9 first Check | lines u ≠ u′ of a plane, y = (ℓ, ℓ) in a plane | 1/2 = 1/2 on the diagonal; 0 against 1/2 off it | y is not forwarded | none |
| 3.10(d) mesh | (0, 1, 3/10); (0, 1/5, 3/10); a = b; general x > 1 | n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3; n = 1, width 1/5 ∈ [3/20, 3/10]; n = 1, one point; x ≤ n < x + 1 ≤ 2x gives d/2 < (b − a)/n ≤ d | true | none |
| 3.11 grid and keys | halfGrid·step; count·step; x = 0, 1, −1, 1/3; x < −limit | Q_508000000 = certRadius; 2·limit; (x + limit)/step = count/2 + x·Q_508500000 ∈ ℕˢ; ⌊Q_508500000/3⌋·step ≤ 1/3; find = 0 | true; find is min(count, ⌊·⌋₊) in the collection, the same clamp | none |
| 3.12 queue; charges | \|I\|ₕ = 2, m = {1}; a product | 2 ≤ 1 + 4 = 5 ≤ 2e⁴ = 109.2; res(price)·\|Σδ_i\| − Σ dim A_i ≤ Σ (res(price)·\|δ_i\| − dim A_i) | true | none |
| 3.13(a) | X = c(S), Y = c(−S), a = S, b = S + Δ; general | (3S + 3Δ)² − 9S² = 18SΔ + 9Δ² ≤ 27SΔ; in general p − q ≤ 4Δ and max(p, 0) + max(q, 0) ≤ (3S − Δ) + (3S + 3Δ) ≤ 8S | true: at most 32SΔμ ≤ 40SΔμ | none |
| 3.13(b) | S = res certRadius, Δ = res step | Δ ≤ S; 80·Q_508000000/Q_508500000 below every power of 1/Q_503000000 by (C1) | accuracy-tiny | none |
| 3.14(a) corner identity | c ≤ a, d ≤ b in a modular lattice | (a ⊓ b) ⊓ (c ⊔ d) = (c ⊔ (d ⊓ a)) ⊓ b = (c ⊓ b) ⊔ (a ⊓ d), the modular law twice | true | none |
| 3.14 Checks | constant flags const_x, const_y; threshold | portion = ([row ≤ x] − [row⁺ ≤ x])·([col ≤ y] − [col⁺ ≤ y]), 1 at (x, y) only; res(price)·\|defect\| ≤ 1.01·dim V | true | none |
| 3.14(c)–(d) | scales of the approximations | accuracy-tiny ⇒ precision-tiny, receipt-tiny ⇒ precision-tiny, since precision < accuracy < receipt | the book's clauses hold at precision | none |
| StandardDistributions §1.13 | X Rademacher; X standard Gaussian at p = 2; σ = 0 | h₁(1, 0) = 1/2 < h₂(1, 0) = 0.70711; E e^(2σX) = e^(2σ²), h₂ ≤ e^(a + σ²); h_p(0, a) = max(a, 0) | true | none |
| StochasticOrders §4.6 | N(0, 1) against Rademacher at t = 0, 1; δ₂; two Cauchy laws | 1/2 = 1/2; 0.075339 ≠ 0; Φ₂′(1) = −2 = −2·Φ₁(1); both sides 0 by the convention, laws differ | true under n ≥ 1 and finite n-th moments, both in the signature | none |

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
3. The Gaussian hinge moments (1.2): the real clauses 1.2(d) are stated; the hyperreal clauses (a)–(c) are named as not statable.

No statable headline is absent and none is forced through a stand-in. The file has no sorry'd data, no `set_option`, no `lemma`, no `True` placeholder; the two definitions have real bodies on `ProbabilityTheory.gaussianReal 0 1`. The question whether the four Gaussian cases of StandardDistributions §1.13 belong in the file was settled in round 1 by the docstrings, and is not raised again.

## Verified sound

- Declarations read: 8 of `Suggested.lean` and 1 of `additions/stop-loss-determination-higher-degree.lean`, each against its README statement and the elaborated type. No Lean was run in this pass.
- Targets read: 14 sections with all clauses, and the 2 supplier units.
- Checks tested: 43 of the README and 6 of the units. All computations hold; C01 and C02 concern the setting of one Check and the generality of another.
- Locators verified: OAI26TSF Section 7.3 (p. 130, line 6413), Section 13 (p. 348), Definitions 13.2 and 13.3 (p. 349), Theorem 13.5 (p. 350), Definition 13.6 and Example 13.7 (p. 351), Section 13.2 (p. 352) with its five steps and Sections 13.2.1–13.2.9 (13.2.9 at line 18910, Section 13.3 at line 19079, on p. 382), Theorem 13.17 (p. 383, line 19114); OAI26BSD Definition 3.63 (p. 87, line 4263). The ten numbered differences of the Comparisons were read against these places.
- The collection's Lean, read at the commit: X/Vertical.lean (OAI26lib lines 20–81), X/BaseSpec.lean, X/Input.lean, X/Cert.lean, X/Output.lean, ER/Flux/Solver.lean, X/Main.lean, ER/Flux/Template.lean, ER/Desk/Concert.lean, ER/Desk/Score.lean, X/Music.lean, X/FirstSpec.lean, X/Located.lean, X/FlagTransfer.lean, X/Bad.lean, X/Cross.lean, M/Audition.lean, M/Grid.lean, RC/Leaf/Normal.lean, and the statements of RC/Leaf/NormalResidue.lean (htail_ui, rtail_ui), RC/Harp/Arity.lean (small_reps, hsum_reps, sum_reps), M/Tune.lean, M/Read.lean, M/Lift.lean, M/Echo.lean, X/Sigma.lean, X/Lanes.lean and RC/Flags/Mesh.lean. The README restates Band, Tight, Vertical, Window, Live, Stack, Recipient, Equipped, NoPort, Cert, Output, Solver, Template, Concert, Book, Forwards, Reads, SheetMusic, LocStep, Located, Produces, Writes, Carries, Fields, FlagTransfer, apart, bad, permitted, ideal, hear, report, defect, charge, fine and the constants with the same hypotheses, quantifiers and values (the constant 40 of shake_tail, the threshold 1/100 of plays_of_fine and read, the condition 1 ≤ dim V of Reads, receipt ≤ G of sheet_music). `solver` and `sheet_music` are declarations with closed terms, as the statuses of 2.8 and 3.14(e) say.
- Library names at the pins: `ProbabilityTheory.gaussianReal`, `integral_id_gaussianReal`, `variance_id_gaussianReal`, `gaussianReal_map_neg`, `mgf_gaussianReal`, `Real.add_one_le_exp`, `Finite.exists_max`, `Fintype.sum_sum_type`, `Finset.sum_sigma`, the four `CategoryTheory.Limits.biproduct` names, `MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `TauCeti.Probability.integral_abs_gaussianReal` and `TauCeti.IsSubmodular` exist where cited. The pinned Tau Ceti's Gaussian positive-part file has ∫ x·max(x − k, 0) only, no hinge moment.
- Sibling citations checked: 54 rows (table above); every cited id is a heading of its supplier. Parts II, III and IV of this roadmap have designs on the board whose sections 2.7, 3.11, 5.26, 2.17, 5.19 and 6.20 are the ones the README names as the family's §7(b), §11, §26(c), §17(c), §19(b) and §20.
- Supplier additions: ids 1.13 and 4.6 are the next free ids of their layers on main, and neither supplier mentions them; each unit has the form of its layer's last unit, a needs line, no record line, no source line and a route from what its needs line cites; `additions.json` gives the layers' headings as the suppliers write them. No roadmap on main or at an open head, and no other board package, states hinge moments of a random variable, a determination by stop-loss transforms of degree above one, ray certificates or the stackable test (search by object); StandardDistributions' `Suggested.lean` carries no Layer 1 signature and StochasticOrders' carries those of Layer 4, so the one added declaration is the right complement.
- Merge order: every supplier is on main or earlier in the order; no UPWARD or CYCLE line.
- Policy: no pull-request number, process word, machine path, extraction line number or hidden character in the README, the Lean file or the units; every section has a status and a locator.
- Filed text: 14 sections compared; departures: none. The hypothesis "if every k(i) is G-moderate" of 1.1(c) is the row `corrected: F02` of the package's and the repair's reports, borne out by the collection's sum_reps. The two filed additions are carried as new sections at the end of the layers of StandardDistributions §1.10 and StochasticOrders §4.1. Statuses are as filed (board issue 42163, "Statuses"); 2.8 keeps "proved in the collection's Lean development by a closed term".

## Not verifiable

- The collection's Lean was read as text and not built; "proved in the collection's Lean development" was checked as a declaration with a term.
- ER/HX/Matrix.lean, ER/HX/Biprod.lean, X/Stack.lean, RC/Flags/Cell.lean, Steps.lean and Round.lean, M/Write.lean and M/Stack.lean were not opened in this pass; 1.1(a), (b), (d), 2.4, 3.10(a)–(c), 3.11(c) and 3.12(b) were checked as mathematics and against the supplier sections, and round 1 reports their declaration names as found.
- That the collection has no Lean statement of OAI26TSF Theorem 13.17 (Comparison of 2.9): a search of the files of lean/OAI/NumberTheory available here found none; whether those are all the files of the folder was not established.
- The sections of the HyperfiniteLengthCategories family were read in designs; their ids can still change before those roadmaps have folders. Parts V and VI of this roadmap have targets and no design yet, so the sections named as the family's §16(c) and §17 of Part VI were not opened.
- Elaboration of `Suggested.lean` and of the StochasticOrders declaration inside that roadmap's file was taken from the elaborated signatures and the repair's report.

## Source issues

- none

## For the human reviewers

- Licence: `gaussOwe` and `gaussTail` have the bodies of `owe` and `tail` of openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean, and five theorems restate lemmas of that file under other names (Apache-2.0 per `sources.toml`).
- Licence: the three sources are machine-written, unrefereed texts of one repository whose licence file leaves the copyright line unfilled (filed text, board issue 42163, "Licence class of the sources").
- Topic label: `metadata.toml` gives the topic math.CO, while the sections are nonstandard analysis and probability; the two supplier units cite no source and derive their statements from Mathlib declarations. No test of the scope fails on this.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "357a3afdc34ed4536137791eb7e0e1e27978a2b0", "job": "RT-ExtractionOfGaussianFlags~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
