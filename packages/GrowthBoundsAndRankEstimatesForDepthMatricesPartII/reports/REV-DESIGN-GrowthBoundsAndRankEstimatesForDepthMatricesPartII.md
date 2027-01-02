<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50475#issuecomment-8309961332 -->
Review (claude) of bb3bb7a

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (7 bullets against OAI26SAC2 and OAI26SAC3, 5 definitions and statements against docstrings of OAI26lib); two share wording (R01), the rest at most eight words of formula or fixed terms; largest share OAI26lib, 17 of 25 locators; contents compared with OAI26lib's files: independent (sections draw on several files each, BSD/Depth/Chain.lean is split over seven sections, and the order is forced by the dependencies).

**Research link:** the chain estimate and the path sums are the multiplication of propagators of OpenAI (2026), Synthetic arithmetic cohomology II, Theorem 55.6, used there towards the leading-term statement for L-functions of abelian varieties; rests on the README's Summary and on OAI26SAC2 §55.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are closed declarations of the OpenAI collection's Lean library (read), which meets the tests of published and personal mathematics and of fit; the field is mathematics; no cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two bullets of "What the manuscripts state" reproduce the manuscript's wording, one of them with thirteen consecutive words.

   A roadmap is published under the project's licence and states its sources in its own words; these two bullets are the manuscript's sentences with a few words exchanged, so a reader comparing the texts would take them for quotation.

   The bullet on Corollary 55.13 (line 573) lists the four operations in the source's order and shares with it the run "tensoring the ambient coefficient matrices with a fixed tame idempotent of moderate format" (13 consecutive words; OAI26SAC2 lines 19323–19328, "persist" replaced by "survive"). The filed text (§18, board issue 50377) was further from the source here ("by one fixed tame idempotent … with entries commuting with the coefficient algebra"). The bullet on Theorem 55.6 (line 572) shares "for arbitrary selections of paths and intermediate depths" (8 words) and "propagators form an additive category under" (6 words), in the source's sentence order (OAI26SAC2 lines 19172–19183). The other five bullets share at most eight words, each time a formula or a fixed term ("a directed acyclic graph of moderate size with").

   The smallest change is to rewrite the two statements. For Corollary 55.13: "a change-of-coefficients statement: the estimates and identities for matrices stay valid when the coefficients are cut down to a closed invariant subspace or replaced by a closed subquotient, after complexifying, and after taking the tensor product with one tame idempotent, fixed and of moderate format, whose entries commute with the coefficient algebra." For Theorem 55.6, replace the clause on selections by "any subset of the paths, through any intermediate depths, may be summed, and the sum for each entry converges unconditionally", and open with "matrix multiplication makes the propagators an additive category". The comparison sentences that follow ("0.3 is formal only …", "Here 4.16 and 4.17 treat …") are the roadmap's own and stay.

**Summary.** The design needs changes, for one reason only: two bullets of the section that compares with the manuscripts follow the manuscript's sentences too closely (a run of thirteen consecutive words in one, eight in the other). The mathematics is sound: every sampled statement, the four headline theorems and the three statements the design adds were recomputed and agree with the formal library at the cited files, and every cited Mathlib and Tau Ceti declaration exists at the pins. There are six small corrections and two format notes, none blocking. The supplier GrowthBoundsAndRankEstimatesForDepthMatrices has no README anywhere yet, so its section ids could be checked only against its filed text.

## C01 — The supplier's section ids are expectations, and the rules for ℓ are cited to a clause that the supplier's filed text does not put them in.

GrowthBoundsAndRankEstimatesForDepthMatrices has no README on main, in an open pull request or in a package: it is a filed target. Its filed text (board package of that name) has §§1–6 in Layer 1 and §§13–15 in Layer 3, so 1.1, 1.3 and 3.13 are the ids its design will take if it follows the family's convention, and the clauses used exist there: §1(a), (b)(i)–(vi); §3(a), (c), (d); §13(a), (b), (c)(i)–(v). One pointer differs: the Conventions (line 24) cite the rules ℓ(s + t) ≤ ℓ(s) + ℓ(t), ℓ(st) ≤ ℓ(s) + ℓ(t), ℓ(eᵗ) ≤ 1 + |t| and monotonicity as "its 1.1(a)", and the supplier contract (line 616) lists them under 1.1(a); the supplier's filed §1 states them in its route, not in clause (a). Cite them as "its 1.1" and say in the supplier contract that the ids are those the supplier's design is expected to carry; the package stage makes them follow the supplier's README.

## C02 — The graph form is in the third sentence of Theorem 55.6, not the second.

The status line of 4.22 (line 553) sends the reader to "the second sentence of Theorem 55.6". In OAI26SAC2 the first sentence is the additive category, the second the composition rule (55.2) for two labels, and the third begins with the graph of Lemma 55.3 and the hull of the intervals (lines 19172–19180, printed page 391). Write "third sentence".

## C03 — Theorem 39.3 gives a functor into the mixed matrices, not between two categories of mixed matrices.

The bullet on OAI26SAC3, Theorem 39.3 (line 575) says the realization "is entrywise a functor between the two categories of mixed matrices". The theorem's functor goes from the category the manuscript calls H, the depth matrices over the coefficient category with rank control (its Theorem 38.3), to H∞, which alone is the category of mixed matrices (Lemma 39.2). Write "from the depth matrices over the coefficient category to the mixed matrices", as the filed text has it ("entrywise H → H∞").

## C04 — The Summary's definition of the depth weight omits two of its three conditions.

The second paragraph of the Summary (line 5) says a family has the depth weight D_S(u, l, r, w) "when every entry F_i(y, x) is S-good at the size … and the weight …". In 3.11(b) membership also requires that the shapes of the X_i and of the Y_i have format over u and that l is regular over u, and 3.13 and 4.16(c) use both. Add the clause "the shapes have format over u, the labels are regular over u, and".

## C05 — The scope hands rank bounds and the reconstruction of rows to two roadmaps that exist nowhere yet.

"Not treated here" (line 593) says rank bounds, projector counts and rank categories "belong to" GrowthBoundsAndRankEstimatesForDepthMatricesPartIII and the reconstruction of decaying rows "belongs to" GrowthBoundsAndRankEstimatesForDepthMatricesPartIV. Neither is on main, in an open pull request, in the merge order or among the packages. Say that they are outside this roadmap and planned as the later parts of the family, named in the filed text.

## C06 — The filed pointer to Part III §§2(c), (d) and 13 lost its section numbers.

The filed Relation of §2 (board issue 50377) cites GrowthBoundsAndRankEstimatesForDepthMatricesPartIII §§2(c), (d) and 13 for further instances of §2(e). The design moves the pointer to Downstream consumers (line 579), which is the right place for a later roadmap, but names no section. Add "(its §§2(c), (d) and 13 in the family's numbering)" there.

## N01 — The supplier's sections are cited without a section sign.

The `*Needs:*` lines and Dependencies paragraphs write "GrowthBoundsAndRankEstimatesForDepthMatrices 1.1", "… 1.3", "… 3.13". The house form is `GrowthBoundsAndRankEstimatesForDepthMatrices §1.1` and, for the three together, `§§1.1, 1.3 and 3.13`. (Each id follows the full name, and I confirmed on a copy that an id in this form is read as the named roadmap's, also for 3.13, which this roadmap has too; so no edge is lost.)

## N02 — "Index sets of any universe" in the titles of 1.20 and 3.21 means the universe of the weight system.

Both statements take the J_i in the universe w of the index sets, which is the largest for which the family over the pairs (i, j) is a family of S at all. "of the universe of the weight system" would say it.

## Questions for the author

- 4.22 assumes the format of the X_(i,t_i) over u. For the i with P_i nonempty it follows from the edge family; is the hypothesis kept only for the i with P_i empty? If so a clause saying that would help an implementer.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 (i)–(iv) | n = 0, 1; scalars 2, 3 | n = 0: 𝟙 = 1·𝟙; (2f) ≫ (3g) = 2·3·(f ≫ g) by `comp_smul` then `smul_comp`; library `chain` recurses on the first arrow (BSD/Chain.lean) | holds | none |
| 0.2(b) finite-support rule under (T) | a column with one nonzero entry | `tsum_eq_sum` and `hasSum_sum_of_ne_finset_zero` carry no separation hypothesis at the pin | holds | none |
| 0.2(b) associativity Check | F = column of ones, G(z, y) = [y ≥ z], H = difference | (G·H)(w, y) = [y ≥ w] − [y ≥ w − 1] = −[y = w − 1] for w ≥ 1, row 0 constant 1; F·(G·H) = (0, −1, −1, …); (F·G)·H = 0 | Check true; triple not summable | none |
| 0.2(e) | three factors (F, A, B), (A, F, B), (A, B, F) with A, B of the special kinds | in each the middle indices are determined by the end index, so one term or none | holds under (T) | none |
| 0.3(b) chosen sums | C not Hausdorff, D Hausdorff | `HasSum.map` then uniqueness in D only; `Summable.map_tsum` asks T2 of the target | holds | none |
| 0.4(b), (c) | u = 2, v = 4; gauge p = 1, q = 0 | (2·id) ≫ F ≫ (4⁻¹·id) = F/2; factor e; `Function.LeftInverse.map_tprod` asks T2 of the target and a continuous left inverse, no summability | holds | none |
| 0.5 Checks | ℤ with d = id; {1, …, a} at depth 0 | ℓ(2n + 1) = log 2 + ℓ(n) ≤ log 3 + ℓ(n); ℓ(a) ≤ a; at u = 0 the count a at radius 0 is unbounded | hold | none |
| 1.6 laws against the library | laws (2), (4), (12) | `mono` takes `Poly u' u`, that is u ∈ Pol(u′); `of_le_add` takes w ≤ w′ + p; `series` has J_i in the lowest universe and weight w − deg | as stated | none |
| 1.6 exponential system | law (12), A ≤ (2 + t)ᵏ | (2 + s + t)ᵏ ≤ 2^(k−1)((2 + s)ᵏ + tᵏ) by convexity; Σ_n exp(2^(k−1)ℓ(n)ᵏ − n) converges | lawful | none |
| 1.7(f) | I empty; I nonempty | I empty: conclusion trivial; else (j, n) ↦ f_(i_n) good at (|x| + ℓ(n), r, −n), count m + 1 | holds | none |
| 1.20 | J_i in universe w | Σ_i J′_i with J′_i ⊆ ℕ lies in universe w, so laws (1) and (12) apply | holds | none |
| 2.8(a) | l = (−1, 2, 1), y = ±1; p = −1 | s = e and −e^(−2); φ(5, 1) = −(5 − e) ≈ −2.282; at p = −1 both sides false | holds | none |
| 2.8(c) | (1,1,1)·(0,0,e) and reverse | (1, 1, max(1, e^(−1)e)) = (1,1,1); (1, 1, max(e, 1)) = (1,1,e); second components u·α_a(v)·α_(ab)(w) both ways | associative, not commutative | none |
| 2.9(b) penalty along a chain | ((−1,−1,1), β) at (e, 1, 0); β, β at (3, 1, 2); n = 0, m = (1,2,1) | 0 + (−1) = −1 = φ_(−1,−1,e)(e, 0); with budget 1: −e < −1; −2 ≤ −1; φ_m(1, 1) = −(1 − e^(−1)) < 0 and a_m > 0 | holds; budget factor and (B) needed | none |
| 2.10(c) excursion | u = 0, l = (0, i, 1), x = (0, −e^i, 0), p = 1 | s(−e^i) = max(−e^i, −1) = −1, penalties 1 and 0; ℓ(x_1) = log(1 + e^i) ≥ i; proof steps ε(x) ≤ ε(y) + T and ε(−y) ≤ ε(−x) + T recomputed | holds; regularity needed | none |
| 3.11 Checks | e^(−(x−y)₊) on ℤ; ones; doubling on ℕ | P = 0; m ≤ P(ℓ(m)) fails; φ_(log 2)(x, 2x) = 0, a_l ≥ log 3 gives φ ≤ −x/(3K_l) | hold | none |
| 3.12(a) nonnegative clause | l = (0,5,1), m = (0,0,1), (x, y) = (−1/2, −1) | s_l(−1) = −e^(−5), φ_l = 0; φ_m = −1/2 | nonnegativity needed | none |
| 3.13 against the library | `of_cover`, `of_finite`, `of_slices` | J any finite type, K_j in universe w, slice index in the lowest universe; p = −w(i) | as stated | none |
| 4.14 | ℤ, ℤ, ℤ from 0 to 0 | 2r + 1 paths of radius ≤ r, ≤ (2r + 1)³ | holds | none |
| 4.15 | β labels, depth 3 to 2, through 1, 0, −5; m = (1,1,1) through 3 | Φ = −1; π = −2, −3, −8; σ = 0, 1, 3; −8 ≤ −7; Φ ≈ −2.264, σ = 0, step 1 ≤ 4.264 | holds | none |
| 4.16(c) Check | n = 0, m = (1,2,1), ℕ with identity depths | weight −(1 − e^(−1))d, size 2ℓ(d): 1 ≤ exp(−0.632d + P(2ℓ(d))) fails | (B) needed | none |
| 4.17(b), (c), (d) against the library | `chain_bound`, `repeat_bound`, `Two.join` | hypotheses hn, hX, h, hm, hb; weight n_i·w_i; ΠF = F·(G·1) = F·G by 0.2(b) | as stated | none |
| 4.22 | path quiver; s = t; P_i empty; complete DAG on N vertices | one path: 4.17(b); empty path needs a_m ≤ 0 ≤ b_m, which (B) along it gives; G = 0; #P ≤ 2^(N−2), ℓ(2^N) ≤ (N + 1)log 2 | holds; route checked step by step | none |
| Summary, chain estimate | against 4.16(c), 4.17(b) | same hypotheses (N), (X), (H), (M), (B), and (TP) for the product | agrees | none |
| Summary, depth weight | against 3.11(b) | format and regularity missing | C04 | add the clause |

## Verified sound

- Sources: all 17 locator lines into OAI26lib resolved, every declaration name found in the file named (14 files read at commit 0364b3e through the sources service under the existing key; the manifest is unchanged). Statements compared in full for the sampled targets 0.1–0.5, 1.6, 2.8, 2.9, 3.13, 4.14–4.17. OAI26SAC2: Definition 55.2 and Lemma 55.3 on printed page 389, the entry convention and Definition 55.5 on 390, Theorem 55.6 on 391, Corollary 55.13 on 394. OAI26SAC3: Definition 39.1 on 273, Lemma 39.2 and Theorem 39.3 on 274. No locator was flagged as unverified by the author. 3.21, 1.20 and 4.22 are the design's own and were checked by their routes.
- Library at the pins (file and declaration opened): `CategoryTheory.ComposableArrows.hom`, `map'_comp`, `naturality'`, `homMk`, `mkOfObjOfMapSucc`, `Functor.mapComposableArrows` (CategoryTheory/ComposableArrows/Basic.lean); `Iso.homCongr` and its four rules (CategoryTheory/HomCongr.lean); `Linear.homCongr`, `Linear.units_smul_comp` (CategoryTheory/Linear/Basic.lean); `Mat_.Hom` and its composition Σ_j f i j ≫ g j k, `Functor.mapMat_` (CategoryTheory/Preadditive/Mat.lean); `Pi.hasSum`, `Pi.summable`, `Pi.tsum_apply`, `HasSum.sigma`, `HasSum.prod_fiberwise` (Topology/Algebra/InfiniteSum/Constructions.lean); `tsum_eq_sum`, `tsum_fintype`, `Function.LeftInverse.map_tprod`, `Summable.map_tsum` (…/Basic.lean); `hasSum_sum_of_ne_finset_zero` (…/Defs.lean); `IsTopologicalAddGroup.regularSpace`; `ConvexOn.le_max_of_mem_segment`; `NonemptyInterval.fst_sup`; `Prod.instSemilatticeSup`; `div_le_iff₀`, `div_le_div₀`; `Nat.floor_le`, `Nat.lt_floor_add_one`; `Quiver.Path.length`; Tau Ceti `CategoryTheory.Mat_.smul_apply`, `Set.realSupportFunction_segment`, `TauCeti.supportFunction_convexHull`. No name is missing.
- Duplication audit: no roadmap on main or open, and nothing in the pinned Tau Ceti, states matrices of arrows with a chosen-sum product, weight systems, labels with delay interval and rate budget, or depth weights ("depth weight" in ShortGRH names an unrelated integral weight). What Mathlib has (composable arrows, `Mat_`, `homCongr`, `SemidirectProduct`, unconditional sums) is cited, not restated. No planned supplier addition; the plan's `gaps` is empty.

Overlap check: read PressureLawsAndTaggedPacketsPartII, SamplingFromExpandingNets (the two closest; the other two lists are empty); nothing shared.

- Supplier order. Dependency check: `candidate: GrowthBoundsAndRankEstimatesForDepthMatricesPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV`; `depcheck: 158 roadmaps, 1110 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c36cd47df887`. No upward citation: the later parts appear only under Downstream consumers and in the scope.
- Completeness: 20 sections in 5 layers, each with a `*Needs:*` line, a status and (for the 17 filed ones) a locator; every Check recomputed for the sampled targets is true and can fail for a wrong variant. The layer order is forced where it matters (Layer 3 needs 0–2, Layer 4 all) and Layer 2 is independent, as the README says; no layer is named after a file or a chapter.
- Elaboration: not available in this lane, and a design has no `Suggested.lean`; nothing was elaborated.

Downstream use: chain estimate 4.17(b) (consumer RankTestsAndFrameConditionsPartIII, through 4.17(d)), 9 clauses: lawful S → 1.6; chains of matrices → 0.2(c); depth sequences and starting format → 0.5; n ∈ Pol(u) → GrowthBoundsAndRankEstimatesForDepthMatrices §1 (filed text only); edge family in D_S → 3.11(b); m regular → 2.10(a); chain bound → 2.9(a); iterated product → 0.2(c); (TP) → Conventions.


Downstream use: grading by slack 4.15(c) (consumer GrowthBoundsAndRankEstimatesForDepthMatricesPartIII), 6 clauses: paths → 0.2(c); slack grade → 4.15(a); (N), (E) → Conventions and GrowthBoundsAndRankEstimatesForDepthMatrices §1 (filed text only); regular labels → 2.10(a); vertex format → 0.5(b), (c); grading → GrowthBoundsAndRankEstimatesForDepthMatrices §13(a) (filed text only).


Source independence: 12 passages compared with 3 sources (7 bullets against OAI26SAC2 and OAI26SAC3, 5 definitions and statements against docstrings of OAI26lib); two share wording (R01), the rest at most eight words of formula or fixed terms; largest share OAI26lib, 17 of 25 locators; contents compared with OAI26lib's files: independent (sections draw on several files each, BSD/Depth/Chain.lean is split over seven sections, and the order is forced by the dependencies).


Research link: the chain estimate and the path sums are the multiplication of propagators of OpenAI (2026), Synthetic arithmetic cohomology II, Theorem 55.6, used there towards the leading-term statement for L-functions of abelian varieties; rests on the README's Summary and on OAI26SAC2 §55.


Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are closed declarations of the OpenAI collection's Lean library (read), which meets the tests of published and personal mathematics and of fit; the field is mathematics; no cited author matches the pull request's author.


Filed text: 19 sections compared, with the preamble, the end goal and the sources; departures: none (C06 restores section numbers of a consumer pointer that is carried by name; §19 is carried in the Conventions and 0.1(iv), §18 as "What the manuscripts state").


## Not verifiable

- The section ids 1.1, 1.3 and 3.13 of GrowthBoundsAndRankEstimatesForDepthMatrices: that roadmap has no README anywhere, so the citations were checked against its filed text only (C01). The package stage of this roadmap cannot resolve them before the supplier's design exists.
- GrowthBoundsAndRankEstimatesForDepthMatricesPartIII, RankTestsAndFrameConditionsPartIII, LeadingTermsOfLFunctionsOfAbelianVarieties and the other consumers named: none exists on main, in an open pull request or as a package, so what they use was read from the filed text alone.
- The library was read as text; nothing of it was built.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1: all three sources are machine-written and not refereed (OpenAI, github.com/openai/math, Apache-2.0, commit 0364b3e).
- The supplier GrowthBoundsAndRankEstimatesForDepthMatrices is still a filed target without a design; this design cites it by expected ids (C01). Whether Part II may proceed before Part I's design is accepted is a scheduling decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bb3bb7a476305dc4edfb02e831fecd372c986ad5", "job": "REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
