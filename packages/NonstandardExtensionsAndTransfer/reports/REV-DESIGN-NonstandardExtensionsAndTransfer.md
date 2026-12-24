<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44453#issuecomment-8022371418 -->
Review (claude) of 2d450b4

Verdict: accepted

**Source independence:** 13 passages compared with 3 sources (GN: proofs of Lemma 8.6, Theorems 8.11, 8.21, 8.24–8.28 and Theorems 1.9–1.11 beside the routes of 1.2(c), 2.3(b), 4.9, 3.4, 5.10; DGL: Propositions 2.41, 2.50, 2.55, 2.59, 2.66–2.67, Definition 2.64 with Remark 2.65, Notation, beside 1.2(d), 2.3(e), 3.5, 3.4, 3.6, 5.12; ADH: Lemmas 3.5.10–3.5.11 beside 0.13), none shared beyond forced phrases of at most five words; largest share GN, 19 of 37 printed-source citations (DGL 15, ADH 3); contents compared with GN §8 and DGL Chapter 2: independent (overspill stands before saturation and the standard part last, against both; 0.13, §1.1(d)–(e), 3.6, 4.8, 5.11, 5.12 match no section of either).

**Research link:** Layers 1–4 are the framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks; README Summary and both sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the fourth headline (§5.11, residues of hyperfinite sums at convex subrings), which no printed source states and OAI26lib carries (HMeasure.lean, REval.lean, read). Headlines 1–3: DGL (arXiv v2 read; the manifest names Springer LNM 2239, 2019, not opened); 0.13: ADH, Ann. of Math. Studies 195, Princeton 2017 (arXiv v7 read). Field: logic. No author match found.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no statement, Check, example or route was found false, every sampled locator (all fifteen sections) agrees with the text at its place, every cited supplier section and Mathlib declaration exists where it is cited and states what is used, and the twelve filed sections are carried as filed. There are two small corrections (a scope sentence that reads as excluding §1.1(e), and a sentence that understates what MetricUltraproductsOfNormedRings §3.6 proves) and three format notes, none blocking. This is a design: there is no `Suggested.lean`, and nothing was elaborated (this lane does not elaborate).

## C01 — The scope sentence "Not treated here: … iterations of ultrafilters" reads as excluding the products of ultrafilters that §1.1(e) states

A reader who knows the product of ultrafilters along a well-order under its usual names (the iterated, tensor or Fubini product) finds it stated in §1.1(e), used by the first downstream consumer, and then listed as not treated in "Scope and ownership" (the paragraph "Not treated here", third item). What the roadmap does leave out is the iteration of the extension itself: iterated ultrapowers and iterated nonstandard extensions (the subject of DGL, Chapter 4, and of MeasurableCardinalsAndUltrapowers Layer 4, which the preceding paragraph already names). The smallest change is to name that: "iterated ultrapowers and iterated nonstandard extensions (the products of ultrafilters of §1.1(e) are treated)". The filed text has the same words in its scope and also files §1(e), so this is a clarification of the filed sentence, not a departure from it.

## C02 — The source paragraph of 5.10 says MetricUltraproductsOfNormedRings §3.6 makes its identification "for ℝ along `Filter.hyperfilter ℕ`", but that section proves it for every ultrafilter

In the paragraph after the route of 5.10, the sentence "MetricUltraproductsOfNormedRings §3.6 identifies, for ℝ along `Filter.hyperfilter ℕ`, the finite elements modulo the infinitesimals with the metric ultrapower, through `ArchimedeanClass.stdPart`; (c) is that identification for every ultrafilter" attributes to §5.10(c) a generality the supplier already has. At its head, MetricUltraproductsOfNormedRings §3.6 proves `R*_fin/R*_inf ≅ ∏_U R_i` for every ultrafilter `U` and every family of seminormed rings with bounded norms of 1 (its first bullet); only its Check "Agreement with the hyperreals" is about `Filter.hyperfilter ℕ`, and that Check is where `ArchimedeanClass.stdPart` is named. What §5.10(c) adds is the equality of Mathlib's `stdPart` with `lim_U` for every ultrafilter. A wording that is true: "MetricUltraproductsOfNormedRings §3.6 identifies, for every ultrafilter, the finite elements modulo the infinitesimals of the algebraic ultrapower with the metric ultrapower, and checks for `Filter.hyperfilter ℕ` that the residue map is `ArchimedeanClass.stdPart`; (c) states that agreement for every ultrafilter." No statement changes.

## N01 — Two Check labels of 4.7 do not say what the Check shows

"Two internal conditions families" is garbled (two countable families of internal conditions), and "Countable completeness fails" labels a Check that shows the opposite thing: along a principal, hence countably complete, ultrafilter the conclusion of (a) fails ("Countable incompleteness is needed", as the parallel Checks of 3.4 and 5.10 are labelled).

## N02 — The Dependencies paragraph of Layer 0 carries a forward pointer

"It is used in §5.11(e)–(g) and §5.15" is a consumer note inside a paragraph the tools read as prerequisites; the other layers' Dependencies paragraphs hold needs only. The sentence can stand in the layer's opening text, which already says it.

## N03 — The convention on the standard part describes it as "the unique real infinitely close" in every ordered field

In "Finite and infinitesimal elements" (Conventions), "on finite elements the unique real infinitely close" presupposes an ordered embedding of ℝ into K, which §5.10 has (j = d_ℝ) and a general K of §0.13 or §5.11(g) need not (K = ℚ). Adding "when ℝ embeds in K" (or "the real number with the same cut") would make the sentence hold as widely as it is stated.

## Verified sound

**Fidelity.** Filed text: 12 sections compared, with the scope, neighbours, conventions, statuses, sources and the end-goal sentence of board issue 41519; departures: none. Each of §§1–12 is carried clause for clause in 1.1, 1.2, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11, 5.12, with the status "route complete" carried by the Routes convention. The filed citations of ValuationsOfOrderedFields (a board target with no design, not in the merge order, not on main, no open pull request: I read the board's package list and the open pull requests' list) are carried as the planned section 0.13 and, for the standard part, as the Mathlib declarations; the filed citations "MetricUltraproductsOfNormedRings §6, §6(a), §6(b), §3, §7" follow that text to the ids it has at its head (countable incompleteness in LengthSpacesAndPointedLimitsDictionary §1.7, which MetricUltraproductsOfNormedRings' own Conventions cite for it; diagonal choice §5.1; limits §3.1; countably complete ultrafilters §3.5; norm saturation §5.3). The last clause of filed §8(b) ("even on a hyperfinite set {0, …, N}") is in the route and the second Check of 4.8. Beyond the filed text and reviewed like the rest: 0.13, 1.14, 5.15, §3.6(d), §5.11(g), the Checks and examples listed in the design report.

**Sources (step 2): all fifteen sampled sections, every printed locator.** GN (printed pages equal the file's pages): Theorem 1.9 p. 6 (GN line 237), Exercise 1.10 pp. 6–7 (263), Theorem 1.11 p. 7 (270), the transfer principle as an elementary extension p. 4 (159–166), Theorem 2.19 p. 16 with its proof left as an exercise (669–673), §8.1 pp. 47–48 (2004–2063, properness at 2056), Lemma 8.6 (2079), Lemma 8.7 (2103), Definition 8.8 (2109) p. 49, Example 8.9 and Theorem 8.11 p. 50 (2114, 2133), Definitions 8.14–8.15 and Exercise 8.16 p. 51 (2166, 2179, 2181), Definition 8.17, Exercise 8.19, Theorem 8.21 p. 52 (2194, 2207, 2219; printed without the condition on Y, as the README says), Definition 8.22 and Corollary 8.23 p. 53, Theorems 8.24–8.27 pp. 53–54, Theorem 8.28 p. 54. DGL (printed page = file page − 9; "iv" printed under Notation): Notation p. iv (DGL line 116), Definition 2.1 p. 4, Theorem 2.6 p. 5 (416), Definitions 2.32, 2.34, 2.36, 2.37 and Proposition 2.33 pp. 11–12, Proposition 2.41 p. 14 (857), Definition 2.44 and Theorem 2.46 p. 15, Proposition 2.47, Definition 2.48, Example 2.49, Proposition 2.50 and §5.1 p. 16, Definitions 2.51–2.53 and Proposition 2.55 p. 17, Example 2.56, Definitions 2.57–2.58, Propositions 2.59–2.60 p. 18, Definition 2.64, Remark 2.65, Propositions 2.66–2.67 p. 19, Exercise 2.72 and Definition 2.73 p. 20, Proposition 2.75 p. 21, Theorem 2.80 p. 22 (proof referred to another text, as the README says), Theorem A.12 and Corollary A.13 p. 110 (5133, 5136; stated without proof). ADH: Lemma 3.5.10 (i)–(iii) and Lemma 3.5.11 (i) ⇔ (ii) ⇔ (iii) on printed p. 148 (ADH lines 8110–8128), the ordered residue field of a convex valuation on printed p. 149 (8131–8139). OAI26lib: every declaration the README names exists in the named file (Boot.lean `G`; Hull.lean `sequence_bound`; Runtime.lean `tr_eq`, `tr_and`, `tr_or`, `tr_not`, `tr_ex`, `tr_all`; Internal.lean `IPred`, `ipred_ext`, `IsHFinite`, `hcard`; Saturation.lean `extend_seq`, `overspill`, `saturation_ipred`, `saturation`; StrongSat.lean `strong_sat`; Extrema.lean `nearMax_exists`, `Legal.exists_mod_bound`, `Legal.exists_max`, `Legal.exists_min`; HMeasure.lean `heval_const` … `heval_comm`; REval.lean `reval`, `reval_res`, `reval_mono`, `reval_add`, `reval_cs`, `reval_comm`; StdPart.lean `HasSt` with `unique`, `add`, `mul`, `le`). The author flagged no locator as unverified.

**Adversarial pass (step 3).** N = [i ↦ i] along an ultrafilter W on ℕ that is not principal; ε = 1/N.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.13(a) convex ⇔ [0, 1] ⊆ A; valuation ring | ℤ_(2) ⊆ ℚ; finite elements of ℝ(t), t > ℝ; A = K | 1/2 ∈ [0, 1], 1/2 ∉ ℤ_(2): not convex, and 2 ∈ m with 2 ≥ 1; t ∉ A, t⁻¹ ∈ (0, 1) ⊆ A; route: x = a + (b − a)t with t ∈ [0, 1] | holds | none |
| 0.13(b), (d) | A = finite ⊆ A′ = ℝ(t) | m_(A′) = {0} ⊆ m_A = infinitesimals; reverse inclusion fails at t⁻¹; a/u ∈ m_A ⊆ (−1, 1) gives \|a\| < \|u\| | holds | none |
| 0.13(c) unique order, two characterisations | A = K; ℝ(t) with 0 < t < ℝ⁺, x = −t | A = K: π = id, so the order is the given one; π(−t) = π(0) since t ∈ m_A, while −t < 0: the rule "sign of x" would be wrong, the stated rule right | holds | none |
| 0.13(e) | Mathlib `ofArchimedean_stdPart` | its hypothesis is `0 ≤ mk x`, the README's "finite x"; with `ofArchimedean_injective` the map is bijective | holds | none |
| 1.1(a) Łoś | cofinite filter on ℕ, relation "even", x = id; one-point I | evens ∉ F and odds ∉ F: "not even" true at [id] in the reduced power, right side false, so an ultrafilter is needed; one point: M^U = M | holds | none |
| 1.1(d) | I′ a point; 𝒫 = {p}; p = r ∘ h | p_*U principal, embedding = diagonal; N_p ⊆ N_h from [y ∘ p] = [(y ∘ r) ∘ h]; constants: [c ∘ p] = d(c) | holds | none |
| 1.1(e) product along a well-order | C = {0 < 1}, X = ℕ, W_0 = W_1 = W; successor and limit c in the route | iterated form: for W-most a₂ (= x(1)), for W-most a₁ (= x(0)), a₁ > a₂ is cofinite in a₁: true, so x(0) > x(1) V-most and x(0) < x(1) not; (iii): for c′ > c, through(c′) ⇔ before(c′) by (ii), and the c″ ∈ [c, c′) form a tail, so (i) applies; successor c′: tail filter principal at the predecessor | holds; direction as the Check says | none |
| 1.2(c), (d) | S(i) = {0..i}, T(i) = {0..i+1}; U principal; A finite with k elements | x(i) = i + 1 separates ext[S], ext[T]; principal: [x] = d(x(i₀)); one of k fibres in U; N > *m for all m when n → ∞ along U | holds | none |
| 1.14 definitions, (a), (b) | identity of 𝔉; S = 2ℕ, ι(k) = 2k | internal = all subsets, \|X\| = #X, not proper; *ι(N) = e(2m) would give N = e(m) by transfer of injectivity | holds | none |
| 1.14(d), 5.15(d) | N = d(𝔉) ⊆ *𝔉 | elementary, contains d(𝔉), sort ℕ = d(ℕ): not proper, consistent with "proper exactly when …" | holds | none |
| 2.3(a)–(d) | S(i) = ∅ on a member of U; [S] ≠ ∅ = [T] | [S] = ∅; no map [S] → ∅ and no F_i : S(i) → ∅ for U-most i: both sides false | holds | none |
| 2.3(e) | U principal; infinitesimals with sup s | principal: every subset internal, (e) fails, hypothesis needed and stated; s ≥ ε > 0, 2ε′ ≤ s for ε′ infinitesimal gives s/2 an upper bound < s | holds | none |
| 3.4(a), (b) | B = ℕ, U principal; B = ∅; B = {M ≥ 5} | principal: no infinite element, (a) fails without the hypothesis; B = ∅: hypothesis of (b) fails because an infinite N exists; n = 5 | holds | none |
| 3.4(d), (e) | s(n) = n/N; X = ℕ, F(n) = n, U principal | s(n) ≈ 0 for n ≤ ⌊√N⌋, s(N) = 1; principal: finite values, no bound: countable incompleteness needed and stated | holds | none |
| 3.5(a)–(c) | N = M; X = ∅; X = [i ↦ {1..i}] | \|{N}\| = 1 = M − N + 1; \|∅\| = 0, {1..0} = ∅; \|X\| = N ∉ ℕ and X infinite | holds | none |
| 3.6(a)–(c) | g(n) = n², N = 3; E over {1..N} of n/N; F = G | 1 + 3 + 5 = 9 = 3²; N(N + 1)/2 / N² = (N + 1)/(2N), st = 1/2; Cauchy–Schwarz with equality | holds | none |
| 3.6(d) | Cauchy–Schwarz in an ordered commutative ring; telescoping in ℕ | (ΣwF²)(ΣwG²) − (ΣwFG)² = Σ_(i<j) w_i w_j (F_iG_j − F_jG_i)² ≥ 0, no division; in ℕ, 2 − 3 truncates, so groups only, as stated; Mathlib's lemma is for `CommSemiring`, `IsStrictOrderedRing`, `ExistsAddOfLE` | holds | none |
| 4.7(a), (b) | {x : 0 < x < 1/n}; U principal | ε is common; principal: {m ≥ n} has FIP, empty intersection; the hypotheses of MetricUltraproductsOfNormedRings §5.1 are met (A nonempty, P_m decreasing, nonempty for U-most i) | holds | none |
| 4.8 goodness, (a), (b) | f(s) = J_(#s) ∩ {…}; s ⊆ t; X = *ℕ | f(∅) = I, #s ≤ #t gives f(t) ⊆ f(s); i ∉ J_k gives #s_i < k; the definition equals "every monotone f has a multiplicative refinement" (g(s) = ⋂_(α∈s) G_α, g(∅) = f(∅)); the 𝔠 sets *ℕ ∖ {x} have FIP and empty intersection | holds | none |
| 4.9(a)–(d) | X ≠ ∅ = Y, X_0 = ∅; N_m = N − m | no map X → ∅: the condition is needed; {m ≤ N′ ≤ N_m}: min of finitely many N_m is infinite, so FIP | holds | none |
| 5.10(a)–(d) | x = N; x = ε; U principal with X = ℕ, F(n) = −1/(n + 1) | st N = 0 < 1 but N > 1: "finite x" is needed in the two implications and is stated (Mathlib: `hx : 0 ≤ mk x`); st ε = st 0, ε > 0; principal: sup 0 not attained | holds | none |
| 5.11(a)–(d) | w = 1, F = 1/N on {1..N}; w = 1/N, F(1) = N | I(F) = 1 with st F = 0: finite mass needed; I(F) = 1 with st F = 0 (junk value at N): real bound needed | holds | none |
| 5.11(e) monotonicity | π m(w) = 0; π m(w) > 0; A = *ℝ | a ≤ b + δ·0; a ≤ b + δM for all δ > 0 in an ordered field gives a ≤ b; A = *ℝ: π = id, laws of §3.6 | holds | none |
| 5.11(f)(1)–(4), (g) | w = 1/N, F = 1_{1}; A = finite, A′ = P_N; K = ℚ | c = 1/N, b = N^(−1/2) ∈ m_A, {F > b} = {1}, I(1_{1}) = 1/N ≤ b; 1/N is a unit of P_N, so {1} is null at A and not at A′; in ℚ no √c by transfer, so (2)–(3) need the stated hypothesis | holds | none |
| 5.12(a)–(c) | evens in {1..N}; r = 0, 1; A finite | ⌊N/2⌋/N within 1/N of 1/2; M = 0 gives ∅, M = \|X\| gives X; #(A ∩ X)/\|X\| infinitesimal | holds | none |
| 5.15(a)–(c) | identity of 𝔉; a λ-saturated 𝔐 | §3.4(a) fails at B = ℕ, clauses of (a) are finite statements; saturation gives #*ℕ > ℵ₀ by the first sentence of §4.8(b), so (c) needs no separate properness | holds | none |
| Headline 2 (properness, countable saturation) | U principal; U = W | *ℕ = ℕ and saturation fails; N ∉ d(ℕ) and saturation holds | holds | none |
| Headline 3 (overspill) | B = *ℕ; B = {0..N} | infinite N with {0..N} ⊆ B in both | holds | none |

**Library declarations opened at the pin.** `Mathlib/Algebra/Order/Ring/StandardPart.lean`: `FiniteElement`, `FiniteResidueField` (with its `LinearOrder` instance), `FiniteResidueField.mk` (an ordered ring map), `ofArchimedean`, `ofArchimedean_injective`, `ofArchimedean_stdPart`, `stdPart` (0 off the finite elements), `stdPart_eq_zero` (`stdPart x = 0 ↔ mk x ≠ 0`), `stdPart_monotoneOn`, `stdPart_add`, `stdPart_mul`, `stdPart_map_real`, `mk_sub_pos_iff`, `mk_sub_stdPart_pos`, `lt_of_stdPart_lt`, `stdPart_le_of_le`. `Mathlib/Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter.map`, `bind`, `of`; `Ultrafilter/Basic.lean`: `hyperfilter`. `Mathlib/Order/Filter/CountableInter.lean`: `CountableInterFilter`. `Mathlib/Order/Filter/Germ/Basic.lean`: `Germ`, `const`, `map`, `compTendsto`, `LiftPred`, `LiftRel`. `Mathlib/Order/Filter/FilterProduct.lean`: `instField`, `instLinearOrder`, `instIsStrictOrderedRing`, `const_lt_iff`. `Mathlib/Analysis/Real/Hyperreal.lean`: `Hyperreal` (the germ type along `hyperfilter ℕ`), `stdPart_coe`. `Mathlib/ModelTheory/Ultraproducts.lean`: `boundedFormula_realize_cast`, under `[∀ a, Nonempty (M a)]`. `Mathlib/ModelTheory/ElementarySubstructures.lean`: `Substructure.isElementary_of_exists`. `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (hypothesis `r i ^ 2 ≤ f i * g i`, so r = wFG, f = wF², g = wG² fits), `Finset.card_union_add_card_inter`, `Finset.card_product`, and the multiplicative originals of `sum_add_distrib`, `sum_const`, `sum_union_inter`, `sum_bij`, `sum_range_sub`, `sum_product`, `sum_comm`; `Finset.abs_sum_le_sum_abs`; `ValuationRing`; `IsLocalRing.ResidueField`. Nothing in the pinned Mathlib or Tau Ceti states convex subrings of an ordered field, internal or hyperfinite sets, overspill, or many-sorted semantics (searched by object).

**Cross-roadmap citations resolved.** MetricUltraproductsOfNormedRings at its open head: §3.1 (a real family bounded for U-most i has exactly one limit), §3.5 (countably complete: every family bounded, norm attained, class 0 exactly when the terms vanish for U-most i), §5.1 (the diagonal choice, for every filter with n → ∞), §3.6 and §5.3 (compared). LengthSpacesAndPointedLimitsDictionary at its open head: §1.7, the paragraph "Countably incomplete ultrafilters", with the three equivalent forms and the two facts on principal ultrafilters and countable sets. On main: SaturationAndQuantifierElimination §0.3 (κ-saturated elementary extensions by chains) and §0.4 (Keisler's theorem, for `¬ CountableInterFilter U` and a countable language), MeasurableCardinalsAndUltrapowers §2.1 (well-foundedness exactly for countably complete U) and Layer 4 (iterated ultrapowers). ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests, TateShafarevichFiniteness is on main; the consumers named as planned are board packages.

**Supplier order (step 5).** Dependency check:

```
candidate: NonstandardExtensionsAndTransfer is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 497 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every `*Needs:*` line was read against its statement and route; each cross-roadmap item carries the full name and a sign. The one planned statement, convex subrings of an ordered field with their ordered residue fields, is planned in this roadmap (its owner by subject, the valuation theory of ordered fields, has no roadmap on main, in an open pull request or in the merge order): it stands in a section of its own, 0.13, whose layer text and the scope say where it belongs; it is stated for every ordered field, not for *ℝ; and no roadmap, Mathlib or Tau Ceti states it (searched for convex subrings and convex valuation rings in the roadmaps on main and at the open heads, and in both libraries; Mathlib has the ring of finite elements only).

**Duplication and overlap (step 4).** No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision.

Overlap check: read MetricUltraproductsOfNormedRings, MeasurableCardinalsAndUltrapowers, SaturationAndQuantifierElimination; shared objects and owners: countable incompleteness of an ultrafilter (LengthSpacesAndPointedLimitsDictionary §1.7, cited by both), the diagonal choice and the finite part of the algebraic ultraproduct (MetricUltraproductsOfNormedRings §§5.1, 3.6, cited or compared here), Keisler's theorem (SaturationAndQuantifierElimination §0.4, compared), the ultrapower of the universe of sets (MeasurableCardinalsAndUltrapowers §2.1, compared); nothing is owned twice.

**Completeness and organisation (step 6).** Every section has hypotheses, a route, a source paragraph and a `*Needs:*` line; every Check was evaluated and is true, and each separates the statement from a named wrong variant. The layers are named by their mathematics; their order is forced by the dependency lines (2.3 needs 1.1 and 1.2; 3.4–3.6 need 2.3; 4.8 and 4.9 need 3.5; 5.10–5.12 need 3.4–3.6; 0.13 is used only by 5.11 and 5.15).

**Headline theorems and downstream use (step 7).** The four headlines of the Summary are §1.1(a)–(b), §§1.2(d) with 4.7(a)–(b), §3.4(a) and §5.11(a)–(f), each with the same hypotheses as its section. The statements taken for the downstream-use check are those of the first consumer's filed text and the fourth headline:

- Downstream use: the freshness property of HyperfiniteLengthCategories (if p(a, x) depends only on the coordinates below i and holds V-most for every a ⊇ s, then p(x(i), x) holds V-most), 5 clauses: well-ordered C → §1.1(e) hypothesis; ultrafilters W_i on X_i = Fin(K) → §1.1(e), Mathlib `Ultrafilter.of`; V on the product → §1.1(e); dependence on coordinates below i → §1.1(e), same wording; the implication → right-to-left of §1.1(e), the a ⊇ s forming a member of W.
- Downstream use: "the universe of HyperfiniteLengthCategories is a nonstandard extension to which the general results apply", 4 clauses: directed family of maps of the index set → §1.1(d); elementary substructure containing the diagonal → §1.1(d); nonstandard extension → §1.14(d); the results available there → §5.15(a)–(c), properness by §5.15(d).
- Downstream use: standard parts and residues of hyperfinite weighted sums, 6 clauses: hyperfinite X and internal F → §§2.3, 3.5; Σ_X wF → §3.6; st → Mathlib `ArchimedeanClass.stdPart`, §5.10; convex subring, m_A, π_A monotone → §0.13(a)–(c); null sets → §5.11(f); the laws → §5.11(a)–(f).

**Copyright, licences and scope (step 8).**

Source independence: 13 passages compared with 3 sources (GN: proofs of Lemma 8.6, Theorems 8.11, 8.21, 8.24–8.28 and Theorems 1.9–1.11 beside the routes of 1.2(c), 2.3(b), 4.9, 3.4, 5.10; DGL: Propositions 2.41, 2.50, 2.55, 2.59, 2.66–2.67, Definition 2.64 with Remark 2.65, Notation, beside 1.2(d), 2.3(e), 3.5, 3.4, 3.6, 5.12; ADH: Lemmas 3.5.10–3.5.11 beside 0.13), none shared beyond forced phrases of at most five words; largest share GN, 19 of 37 printed-source citations (DGL 15, ADH 3); contents compared with GN §8 and DGL Chapter 2: independent (overspill stands before saturation and the standard part last, against both; 0.13, §1.1(d)–(e), 3.6, 4.8, 5.11, 5.12 match no section of either).

Research link: Layers 1–4 are the framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks; README Summary and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the fourth headline (§5.11, residues of hyperfinite sums at convex subrings), which no printed source states and OAI26lib carries (HMeasure.lean, REval.lean, read). Headlines 1–3: DGL (arXiv v2 read; the manifest names Springer LNM 2239, 2019, not opened); 0.13: ADH, Ann. of Math. Studies 195, Princeton 2017 (arXiv v7 read). Field: logic. No author match found.

## Not verifiable

- The book version of DGL (Lecture Notes in Mathematics 2239, Springer, 2019) and the Princeton edition of ADH were not opened; the README cites the arXiv versions, which were read, so no locator depends on them.
- Chang and Keisler, *Model Theory*, §6.1, which DGL Theorem 2.80 and SaturationAndQuantifierElimination §0.4 cite: not read; the README cites it nowhere and takes nothing from it (the form of goodness and the route of §4.8(a) were checked directly).
- Elaboration: not available (this lane does not elaborate); a design has no `Suggested.lean`.
- Ownership against the open pull requests was checked through the search of their roadmap folders at their heads, not by reading each.

## Source issues

- **Error** in GN at Theorem 8.21, p. 52: the source says that in a κ-saturated extension every map from a subset of size below κ of an internal set A into an internal set B extends to an internal map A → B; it should assume B nonempty or A empty, since for A nonempty, B empty and the empty subset no map exists; affects a stated result.

## For the human reviewers

- Ownership: 0.13 states convex subrings of ordered fields here because ValuationsOfOrderedFields is only a board target (no design, not in the merge order); if that roadmap is designed, one of the two must cite the other.
- Licence: OAI26lib (openai/math at commit 25d68c0) is Apache-2.0 by the manifest's note, with the copyright line of its licence appendix unfilled per the filed text; the design cites it by file and declaration and copies no line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2d450b4f7ad02461ae928f1811614a0297b6dce5", "job": "REV-DESIGN-NonstandardExtensionsAndTransfer", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
